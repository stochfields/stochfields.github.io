#!/bin/zsh
# build or update the website
# pass 'build' or 'update' as first argument
# 'update' is default

# Use the UTF-8 C locale so dates remain uniform while Qt receives the UTF-8
# locale it requires.  On macOS the offscreen backend avoids GUI teardown
# failures after an otherwise successful batch export.

op=${1:='update'}

if [[ -n "$TEXMACS_BIN" && -x "$TEXMACS_BIN" ]]; then
    tm_bin="$TEXMACS_BIN"
    tm_path="${TEXMACS_PATH:-/Applications/TeXmacs.app/Contents/Resources/share/TeXmacs}"
elif [[ -x "$HOME/t/svn-src/TeXmacs/bin/texmacs.bin" ]]; then
    tm_path="$HOME/t/svn-src/TeXmacs"
    tm_bin="$tm_path/bin/texmacs.bin"
elif [[ -x "/Applications/TeXmacs.app/Contents/MacOS/TeXmacs" ]]; then
    tm_path="/Applications/TeXmacs.app/Contents/Resources/share/TeXmacs"
    tm_bin="/Applications/TeXmacs.app/Contents/MacOS/TeXmacs"
else
    echo "TeXmacs was not found. Set TEXMACS_BIN to the executable path." >&2
    exit 1
fi

cmd='(begin (display* "$LC_ALL :" (getenv "LC_ALL") "\n" "$PWD    :" (getenv "PWD") "\n") \
            (load (url->unix "$PWD/notes-tools.scm")) \
            (style-clear-cache) \
            (notes-'$op') \
            (quit))'

echo "I'm going to perform : "$op
if [[ "$OSTYPE" == darwin* ]]; then
    export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-offscreen}"
    export QT_LOGGING_RULES="${QT_LOGGING_RULES:-qt.qpa.*=false}"
fi

LC_ALL=C.UTF-8 TEXMACS_HOME_PATH="$PWD" TEXMACS_PATH="$tm_path" "$tm_bin" -x "$cmd"
