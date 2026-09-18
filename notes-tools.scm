;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; MODULE      : notes-tools.scm
;; DESCRIPTION : Tools to maintain a static website
;; COPYRIGHT   : (C) 2023 Massimiliano Gubinelli
;;
;; This software falls under the GNU general public license version 3 or later.
;; It comes WITHOUT ANY WARRANTY WHATSOEVER. For details, see the file LICENSE
;; in the root directory or <http://www.gnu.org/licenses/gpl-3.0.html>.
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;(texmacs-module (notes-tools))

(use-modules (ice-9 popen)) ;; for open-pipe*
(use-modules (ice-9 rdelim)) ;; for read-line
(use-modules (text text-drd)) ;; list-tag registration during batch style loading
(use-modules (bibtex publist))

;; Register the native, DOI/arXiv-aware bibliography style before batch
;; compilation.  Loading it here is important: bibliography compilation runs
;; before the individual page styles are evaluated.
(tm-define (bib-standard-styles)
  (let ((styles (former)))
    (if (member "tm-publist" styles)
        styles
        (append styles '("tm-publist")))))

;; Feed date tracking, stable entry IDs, and plain-text metadata adapted from
;; mgubi/mgubi.github.io, commit 6d119d80cb1942c5f1d5de143aafd828dbf0030b.

(define notes-url "https://stochfields.github.io/")

(if (not (getenv "NOTES")) 
  (setenv "NOTES" (getenv "PWD")))

(define src-dir (url->string (url-expand "$NOTES/src")))
(define dest-dir (url->string (url-expand "$NOTES/docs")))

;; Match TeXmacs documents recursively.  The source directory is also the
;; site hierarchy, so root-only wildcards would omit branch pages from the
;; article index, Atom feed, and bibliography compilation pass.
;; Walk one directory at a time instead of relying on recursive URL wildcard
;; completion. Skip hidden entries and symlinks: they may contain scratch data,
;; escape the source tree, duplicate pages, or create directory cycles.
(define (notes-directory-entries dir)
  (let ((port (opendir dir)))
    (dynamic-wind
      (lambda () #t)
      (lambda ()
        (let loop ((names '()))
          (let ((name (readdir port)))
            (cond ((eof-object? name) (sort names string<?))
                  ((char=? (string-ref name 0) #\.)
                   (loop names))
                  (else (loop (cons name names)))))))
      (lambda () (closedir port)))))

(define (notes-texmacs-paths dir)
  (append-map
    (lambda (name)
      (let* ((path (string-append dir "/" name))
             (kind (stat:type (lstat path))))
        (cond ((eq? kind 'directory) (notes-texmacs-paths path))
              ((and (eq? kind 'regular) (string-suffix? ".tm" name))
               (list path))
              (else '()))))
    (notes-directory-entries dir)))

(define (notes-texmacs-files dir)
  (map system->url (notes-texmacs-paths (url->system dir))))

;; A checkout, copy, or restore changes filesystem timestamps without changing
;; content. Use Git author dates for clean tracked pages; consult mtime only
;; for dirty/new pages. Unix ctime is not a publication date.
(define (read-lines port)
  (let loop ((lines '()))
    (let ((line (read-line port)))
      (if (eof-object? line)
          (reverse lines)
          (loop (cons line lines))))))

(define (command-lines program . args)
  (let* ((port (apply open-pipe* (append (list OPEN_READ program) args)))
         (lines (read-lines port))
         (status (close-pipe port)))
    (if (equal? status 0) lines '())))

(define (git-lines . args)
  (apply command-lines
         (append (list "git" "-C" (getenv "NOTES")) args)))

(define (numeric-lines lines)
  (filter number? (map string->number lines)))

(define (git-dirty? repo-file)
  (not (null? (git-lines "status" "--porcelain=v1"
                         "--untracked-files=normal" "--" repo-file))))

(define (article-dates fname repo-file)
  (let* ((fdate (stat:mtime (stat fname)))
         (history (numeric-lines
                    (git-lines "log" "--follow" "--format=%at"
                               "--" repo-file))))
    (if (null? history)
        ;; New pages and source archives without Git history use mtime.
        `(,fdate ,fdate)
        (let* ((last-committed (car history))
               (first-committed (apply min history))
               (updated (if (git-dirty? repo-file)
                            (max fdate last-committed)
                            last-committed)))
          `(,updated ,first-committed)))))

(define (collect-articles dir)
  (map
    (lambda (furl)
        (let* ((fname (url->system furl))
               (file (url->string
                       (url-delta (url-append dir "./") furl)))
               (repo-file (string-append "src/" file))
               (dates (article-dates fname repo-file))
               (doc (tmfile-extract (tree-import fname "texmacs") 'body))
               (title (select doc '(:* chapter* :%1)))
               (abs (select doc '(:* notes-abstract :%1))))
          `(,(car dates) ,(second dates) ,file ,title ,abs)))
  (filter 
    (lambda (furl)
        (let ((fname (url->string (url-delta (url-append dir "./") furl)))) 
          (not (or (equal? fname "main.tm") 
                   (equal? fname "list-articles.tm")
                   (equal? fname "template.tm")))))
    (notes-texmacs-files dir))))

(define (make-article-list-entry mdate cdate file title abs)
    `(notes-entry ,file 
        ,(if (null? title) "(no title)" (car title))
        ,(if (null? abs) "(no abstract)" (car abs))
        ,(strftime "%c %Z"  (localtime mdate "UTC"))))

;;(car (collect-articles "/Users/mgubi/t/git-notes/src"))

(define (make-article-list dir)
  (sort (collect-articles dir)
        (lambda (x y)
          (if (= (car x) (car y))
              (string<? (third x) (third y))
              (> (car x) (car y))))))

(define (output-article-list-doc articles)
    (tree-export (tm->tree 
        `(document 
            (TeXmacs ,(texmacs-version)) 
            (style (tuple "notes")) 
            (body (document  
                (notes-header) 
                (chapter* "List of all the articles")
                (notes-abstract "A list of all the articles in the website, ordered by the most recent modification time.")
                (hrule)
                ,@(map (lambda (entry) (apply make-article-list-entry entry)) 
                        articles)
                (hrule))))) 
        (string-append src-dir "/list-articles.tm") "texmacs"))

;; Convert content, not the serialized XML: TeXmacs structural control bytes
;; are not Cork text. Verbatim export flattens formatting and math in metadata.
;; serialize-tmml writes text verbatim, so escape XML metacharacters ourselves.
(define (feed-xml-escape text)
  (apply string-append
    (map (lambda (c)
           (case c
             ((#\&) "&amp;")
             ((#\<) "&lt;")
             ((#\>) "&gt;")
             (else (string c))))
         (string->list text))))

(define (feed-text selection fallback)
  (if (null? selection)
      fallback
      (let ((content (car selection)))
        (cork->utf8
          (if (string? content)
              content
              (convert (stree->tree content) "texmacs-tree" "verbatim-snippet"
                       (cons "texmacs->verbatim:encoding" "cork")))))))

(define (make-atom-entry mdate cdate file title abs)
    `(entry 
        (!document 
            (title ,(feed-xml-escape (feed-text title "(no title)")))
            (link (@ (rel "alternate") (type "text/html") (hreflang "en") (href 
                ,(string-append notes-url "docs/" 
                                (string-drop-right file 3) ".html" ))))
            (id ,(string-append "tag:stochfields.github.io,2026:" file))
            (updated   ,(strftime "%Y-%m-%dT%H:%M:%SZ" (gmtime mdate)))
            (published ,(strftime "%Y-%m-%dT%H:%M:%SZ" (gmtime cdate)))
            ,@(if (null? abs) '()
                  `((summary ,(feed-xml-escape (feed-text abs "")))))
            )))

(define (output-article-feed articles)
    (let ((feed-date (if (null? articles)
                         (current-time)
                         (apply max (map car articles)))))
      (string-save (serialize-tmml
        `(*TOP* (!document 
            (*PI* xml "version=\"1.0\" encoding=\"utf-8\"") 
            (feed (@ (xmlns "http://www.w3.org/2005/Atom") (xml:lang "en")) (!document
                (title "StochFields")
                (link (@ (rel "alternate") (type "text/html") 
                         (href ,notes-url)))
                (link (@ (rel "self") (type "application/atom+xml") 
                         (href ,(string-append notes-url "docs/notes.atom"))))
                (updated ,(strftime "%Y-%m-%dT%H:%M:%SZ" (gmtime feed-date)))
                (author (!document
                    (name "StochFields")
                    (uri ,notes-url)))
                (id "tag:stochfields.github.io,2026:notes")
                (icon ,(string-append notes-url "resources/favicon-32x32.png"))
                ,@(map (lambda (entry) (apply make-atom-entry entry)) articles))))))
        (string-append dest-dir "/notes.atom"))))

;; Compile bibliographies with TeXmacs' native database and bibliography
;; tools.  This keeps the source pages self-contained enough for batch HTML
;; export: both the rendered bib-list and the citation-number references are
;; materialized in the .tm document.

(define (notes-node-arguments nodes)
  (append-map
    (lambda (node) (map tree->string (tree-children node)))
    nodes))

(define (notes-all-bib-keys bib-url)
  (let* ((raw (string-load bib-url))
         (doc (convert raw "bibtex-document" "texmacs-stree"))
         (tree-doc (stree->tree doc))
         (entries (select tree-doc '(:* bib-entry))))
    (map (lambda (entry) (tree->string (tree-ref entry 1))) entries)))

(define (notes-reference-associations labels n)
  (if (null? labels) '()
      (cons `(associate ,(car labels) (tuple ,(number->string n) "?"))
            (notes-reference-associations (cdr labels) (+ n 1)))))

(define (notes-set-references! doc labels)
  (let* ((refs (select doc '(:* references)))
         (collection `(collection ,@(notes-reference-associations labels 1))))
    (if (null? refs)
        (tree-insert doc (tree-arity doc) `((references ,collection)))
        (tree-set! (car refs) 0 (stree->tree collection)))))

(define (notes-save-if-changed doc fname)
  (let* ((tmp (url-temp))
         (old (string-load fname)))
    (tree-export doc tmp "texmacs")
    (let ((new (string-load tmp)))
      (when (not (equal? old new)) (string-save new fname)))
    (system-remove tmp)))

(define (notes-compile-bibliography fname)
  (let* ((doc (tree-import fname "texmacs"))
         (bibliographies (select doc '(:* bibliography))))
    (when (not (null? bibliographies))
      (for-each
        (lambda (bib)
          (let* ((prefix (tree->string (tree-ref bib 0)))
                 (style (tree->string (tree-ref bib 1)))
                 (bib-name (tree->string (tree-ref bib 2)))
                 (bib-url (url-append (url-head (string->url fname)) bib-name))
                 (cites (notes-node-arguments (select doc '(:* cite))))
                 (nocites (notes-node-arguments (select doc '(:* nocite))))
                 (requested (append cites nocites))
                 (names (if (member "*" requested)
                            (notes-all-bib-keys bib-url)
                            (list-remove-duplicates requested)))
                 (compiled (bib-compile prefix style names bib-url))
                 (labels (map tree->string
                              (select compiled '(:* label :%1)))))
            (display* "TeXmacs] Compiling " (length names)
                      " references in " fname "\n")
            (tree-set! bib 3 compiled)
            (notes-set-references! doc labels)))
        bibliographies)
      (notes-save-if-changed doc fname))))

(define (notes-compile-bibliographies)
  (set-preference "database tool" "on")
  (for-each
    (lambda (furl) (notes-compile-bibliography (url->system furl)))
    (notes-texmacs-files src-dir)))

(define (notes-run update?)
    ;; Keep mathematical content textual and accessible in HTML.  TeXmacs'
    ;; MathJax exporter works with .html output, unlike the MathML mode which
    ;; requires .xhtml, and avoids anonymous raster images for formulas.
    (set-preference "texmacs->html:mathjax" "on")
    (set-preference "texmacs->html:mathml" "off")
    (set-preference "texmacs->html:images" "off")
    (display* "Source dir :" src-dir "\n")
    (display* "Dest dir   :" dest-dir "\n")
    (let ((articles (make-article-list src-dir)))
         (display* "* Making article list\n")
         (output-article-list-doc articles)
         (display* "* Making article feed\n")
         (output-article-feed articles))
    (display* "* Compiling bibliographies\n")
    (notes-compile-bibliographies)
    (display* "* Updating website\n")
    (if update? 
        (begin
            (display* "* Updating website\n")
            (tmweb-update-dir src-dir dest-dir))
        (begin 
            (display* "* Building website\n")
            (tmweb-convert-dir src-dir dest-dir)))
    (display* "Done."))

(define (notes-update) (notes-run #t))
(define (notes-build)  (notes-run #f))
