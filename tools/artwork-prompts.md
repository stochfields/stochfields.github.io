# Artwork generation record

## Papers and preprints hero

- Asset: `resources/stochfields-publications-hero.png`
- Created: 18 September 2026.
- Method: built-in `image_gen` tool; a new illustration, not an edit.
- Role: decorative panoramic banner above the page heading, using the existing
  `sf-wide-banner` and `sf-accessible-image` TeXmacs components.
- Style: the muted watercolour palette of the existing website banners.

### Final prompt

Use case: stylized-concept.
Asset type: a finished panoramic website hero illustration for the StochFields "Papers and preprints" page.
Primary request: a sober, elegant mathematical-publications illustration matching this website's existing pale watercolour banners. Create a new standalone image, not a mockup of a webpage.
Scene and subject: a restrained arrangement of an open cream-paper research notebook and two overlapping loose manuscript sheets, seen at a shallow oblique angle. Fine drawn stochastic paths and contour diagrams on the paper gently continue into a low, flowing translucent landscape of random fields across the composition. The image should suggest mathematical ideas becoming written research and circulating between papers. The sheets must remain visibly the main subject, with only a few subtle trajectories and scattered points.
Style and medium: sophisticated editorial watercolour and fine pencil linework on ivory textured paper; soft transparent washes, subtle paper grain, calm academic mood. Match the established StochFields visual family: dusty lavender, muted teal, warm peach, a few pale ochre accents, blue-grey ink, plenty of luminous off-white space.
Composition: very wide, approximately 3:1 panoramic banner (around 2172 by 724 pixels), a complete balanced horizontal composition with comfortably inset subjects and no essential content near the edges. The paper objects occupy the lower-middle portion, while the delicate flowing field extends horizontally. Avoid strong perspective distortion; keep the composition sober and uncluttered, detailed but not busy.
Text: none. No letters, headings, fake tiny manuscript text, pseudo-equations, logos, watermarks, arrows or labels. Use small graphical curves and contour drawings on the sheets, not rows of fake writing. No people, hands, pens, coffee cups, stacks of books, buildings, rockets, neon light or glossy 3D effects. Not a photo. The title is supplied separately by the website.

## Homepage topic cards — initial versions

- Assets: `resources/stochfields-programme-square.png` and
  `resources/stochfields-people-square.png`.
- Created: 18 September 2026.
- Method: built-in `image_gen` tool; two new square illustrations.
- Role: decorative artwork in matching `sf-home-topic` cards with linked
  headings. Initially, the Papers and preprints card reused the publications
  hero in a square frame. The refinement below replaces that crop with a
  purpose-composed square and simplifies the People artwork.
- The people illustration depicts fictional mathematicians, not group portraits.

### Programme — final prompt

Use case: stylized-concept.
Asset type: a square 1024 by 1024 pixel editorial illustration for the StochFields homepage Programme and research topics card.
Primary request: a sober, beautiful watercolour depiction of stochastic analysis of quantum fields, matching the website's existing pale watercolour banners.
Scene and subject: a flowing random-field surface with gentle hills, delicate contour lines and a small mesh, with fine irregular stochastic trajectories and scattered points gathering into the field. Layer two or three translucent contour surfaces to suggest observation at different scales. This is evocative artwork, not a labelled scientific diagram.
Style and medium: sophisticated editorial watercolour with fine pencil linework on luminous ivory paper, subtle paper grain, calm mathematical atmosphere. Muted dusty lavender, teal, peach, pale ochre and blue-grey ink. Restrained contrast but clear silhouette at thumbnail size.
Composition: a complete balanced square composition, centred subject occupying most of the image with comfortable open margins; no panoramic composition or tiny focal object. Curves and washes form one coherent landscape.
Text: none. No letters, numerals, labels, equations, arrows, logos, watermark, cosmic imagery, atoms or glossy 3D. No people. Finished standalone image, not a webpage mockup.

### People — final prompt

Use case: stylized-concept.
Asset type: a square 1024 by 1024 pixel editorial illustration for the StochFields homepage People and collaborations card.
Primary request: a sober, warm watercolour scene of mathematicians exchanging ideas, matching the site's pale watercolour banners.
Scene and subject: three fictional adult mathematicians of varied appearances gathered around a light table, one explaining a small contour drawing on paper while the other two listen thoughtfully. Include a woman and men, natural gestures, simple contemporary clothing. A few fine curves lightly connect the papers, suggesting shared ideas; keep the setting minimal and human. These are generic illustrative figures, not portraits of actual group members.
Style and medium: sophisticated editorial watercolour with fine pencil linework on luminous ivory paper, subtle paper grain. Dusty lavender, muted teal, warm peach, pale ochre, blue-grey ink; quiet academic mood, no cartoon exaggeration.
Composition: a complete balanced square composition, half-length figures and tabletop comfortably within the frame, readable at thumbnail size, gentle open background, restrained detail.
Text: none. No letters, numbers, equations, labels, logos, watermark, arrows, floating holograms, handshakes, graduation caps, corporate stock-art or glossy 3D. Natural anatomy. Finished standalone image, not a webpage mockup.

## Homepage topic cards — smaller artwork refinement

- Created: 18 September 2026, using built-in `image_gen`.
- People asset: `resources/stochfields-people-square-stylised.png`, a style edit
  of the original square illustration. The figures remain fictional.
- Papers asset: `resources/stochfields-publications-square.png`, newly generated
  for the homepage. The separate publications-page panoramic hero is unchanged.
- Programme asset: `resources/stochfields-programme-square.png`, unchanged.
- All three homepage illustrations were initially shown at half their previous width
  and height, in centred square frames. Native TeXmacs widths change from 12em
  to 6em; web frames use 50% of their previous containing column.
- A subsequent sizing adjustment enlarges those compact illustrations by 1.25:
  the current native width is 7.5em and the web frame is 62.5% of its column.
  The square artwork files themselves are unchanged.
- The project style supplies a versioned stylesheet URL so existing previews
  also load the new card sizes instead of retaining cached CSS.

### People — refinement prompt

Use case: style-transfer.
Asset type: square homepage illustration, 1:1 aspect ratio.
Input image: the current People and collaborations card artwork, edit target.
Primary request: make this image markedly less realistic: a restrained, semi-abstract editorial illustration of the same three fictional mathematicians collaborating over papers. Keep the square framing, the calm collegiate scene and the dusty lavender, muted teal, peach and ivory watercolour palette.
Change the rendering: simplify the people into graceful, clearly drawn silhouettes and broad flat translucent colour shapes; faces have only a few minimal expressive marks, hair is a simple mass, hands are simplified, clothing has no realistic fabric texture or anatomical modelling. Use fine delicate pencil outlines, visible watercolour paper grain, a little controlled gouache, and generous pale background. This should look deliberately illustrated, not like a photograph painted in watercolour.
Keep the shared table and a few papers with simple contour curves to communicate mathematical conversation; reduce incidental decoration so the main group reads clearly at approximately 150 pixels square.
Text: none. No letters, equations, logos, arrows, watermark, realistic portraits or glossy 3D. Do not add people. Not corporate stock art or a comic caricature. Finished standalone square illustration.

### Papers — square illustration prompt

Use case: stylized-concept.
Asset type: a new square 1024 by 1024 pixel illustration for the StochFields homepage Papers and preprints card.
Primary request: a sober, deliberately stylised watercolour illustration of mathematical research papers, composed natively for a square, not cropped from a panoramic banner.
Scene and subject: one small open research notebook with two loose manuscript sheets gently overlapping it, arranged compactly and seen at a shallow oblique angle. A few delicate contour lines, a fine mesh patch and one irregular stochastic path on the pages suggest research on random fields. All paper edges and the whole notebook must fit comfortably inside the frame.
Style: elegant semi-abstract editorial watercolour with simple paper shapes and fine pencil outlines, broad translucent washes, subtle ivory paper grain. Match StochFields' muted dusty lavender, teal, warm peach, pale ochre and blue-grey ink. Restrained detail, generous pale background, calm academic mood; readable at approximately 150 pixels square.
Composition: balanced square 1:1, a single clear central grouping occupying most of the image with open margins. No large surrounding landscape; the notebook and papers are the subject.
Text: none. No letters, numerals, fake manuscript writing, pseudo-equations, labels, arrows, logos, watermark, people, hands, cups or pens. No photorealistic rendering, dramatic shadows or glossy 3D. A finished standalone image, not a webpage mockup.
