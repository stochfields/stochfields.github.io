<TeXmacs|2.1.4>

<style|source>

<\body>
  <\active*>
    <\src-title>
      <src-package|stochfields|1.0>

      <src-purpose|Customizations for the stochfields website>
    </src-title>
  </active*>

  <use-package|html-font-size>

  <\active*>
    <\src-comment>
      Style parameters.
    </src-comment>
  </active*>

  <assign|full-screen-mode|false>

  <\active*>
    <\src-comment>
      Macro definitions.
    </src-comment>
  </active*>

  <assign|I|I>

  <assign|html-title|StochFields>

  <assign|notes-header-name|StochFields>

  <assign|notes-header-links|<macro|[<hlink|home|main.tm>]
  [<hlink|programme|programme/programme.tm>]
  [<hlink|people|people/people.tm>]>>

  <\active*>
    <\src-comment>
      Semantic markup for the home page.  The ordinary definitions keep the
      source editable and typeset sensibly in TeXmacs; the tmhtml-* definitions
      below are the sole owners of the website's CSS classes.
    </src-comment>
  </active*>

  <assign|sf-home-hero|<\macro|kicker|title|lead|logo>
    <small|<arg|kicker>>

    <\wide-tabular>
      <tformat|<cwith|1|1|1|-1|cell-valign|c>|<cwith|1|1|2|2|cell-halign|r>|<table|<row|<cell|<with|font-series|bold|font-size|1.68|<arg|title>><new-line><arg|lead>>|<cell|<arg|logo>>>>>
    </wide-tabular>
  </macro>>

  <assign|sf-home-figure|<\macro|body|caption>
    <\wide-tabular>
      <tformat|<cwith|1|-1|1|1|cell-halign|c>|<table|<row|<cell|<arg|body>>>|<row|<cell|<small|<arg|caption>>>>>>
    </wide-tabular>
  </macro>>

  <assign|sf-home-grid|<\macro|left|right>
    <\wide-tabular>
      <tformat|<cwith|1|1|1|-1|cell-valign|t>|<table|<row|<cell|<arg|left>>|<cell|<arg|right>>>>>
    </wide-tabular>
  </macro>>

  <assign|sf-home-card|<macro|body|<with|par-left|1fn|par-right|1fn|<arg|body>>>>

  <assign|sf-home-callout|<macro|body|<with|par-left|1fn|par-right|1fn|font-shape|italic|<arg|body>>>>

  <assign|sf-research-directions|<macro|body|<arg|body>>>

  <assign|tmhtml-sf-home-hero|<\macro|kicker|title|lead|logo>
    <\html-div-class|sf-hero>
      <html-div-class|sf-kicker|<arg|kicker>>

      <\html-div-class|sf-hero-copy>
        <html-class|sf-title|<html-tag|h1|<arg|title>>>

        <html-div-class|sf-lead|<arg|lead>>
      </html-div-class>

      <html-div-class|sf-logo|<arg|logo>>
    </html-div-class>
  </macro>>

  <assign|tmhtml-sf-home-figure|<macro|body|caption|<html-div-class|sf-slide-figure|<arg|body><html-div-class|sf-slide-caption|<arg|caption>>>>>

  <assign|tmhtml-sf-home-grid|<macro|left|right|<html-div-class|sf-grid|<arg|left><arg|right>>>>

  <assign|tmhtml-sf-home-card|<macro|body|<html-div-class|sf-card|<arg|body>>>>

  <assign|tmhtml-sf-home-callout|<macro|body|<html-div-class|sf-callout|<arg|body>>>>

  <assign|tmhtml-sf-research-directions|<macro|body|<html-div-class|sf-research-directions|<arg|body>>>>

  <\active*>
    <\src-comment>
      Shared semantic website components.  Native definitions below provide a
      useful TeXmacs editing and typesetting view.  Only the tmhtml-* renderers
      know about CSS classes.
    </src-comment>
  </active*>

  <assign|sf-native-centered|<macro|body|<block|<tformat|<twith|table-width|1par>|<twith|table-hmode|exact>|<cwith|1|1|1|1|cell-halign|c>|<cwith|1|1|1|1|cell-hyphen|t>|<table|<row|<cell|<arg|body>>>>>>>>

  <assign|sf-native-panel|<macro|body|<block|<tformat|<twith|table-width|1par>|<twith|table-hmode|exact>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|1|1|cell-background|#f4f5fb>|<cwith|1|1|1|1|cell-lsep|0.75spc>|<cwith|1|1|1|1|cell-rsep|0.75spc>|<cwith|1|1|1|1|cell-bsep|0.5spc>|<cwith|1|1|1|1|cell-tsep|0.5spc>|<table|<row|<cell|<arg|body>>>>>>>>

  <assign|sf-accessible-image|<macro|description|body|<arg|body>>>

  <assign|tmhtml-sf-accessible-image|<macro|description|body|<html-attr|alt|<arg|description>|<arg|body>>>>

  <assign|sf-contents|<macro|body|<small|<with|font-series|bold|On this page:> <arg|body>>>>

  <assign|tmhtml-sf-contents|<macro|body|<html-attr|aria-label|On this page|<html-tag|nav|<html-div-class|sf-contents|<arg|body>>>>>>

  <assign|sf-review-date|<macro|<small|Editorial review: 16 September 2026. Historical snapshots and manuscript versions are identified in the text.>>>

  <assign|sf-image-source|<macro|native|web|<arg|native>>>

  <assign|sf-wide-banner|<macro|body|<sf-native-centered|<arg|body>>>>

  <assign|sf-callout|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-wide-lede|<macro|body|<with|font-size|1.19|par-left|1fn|par-right|1fn|<arg|body>>>>

  <assign|sf-slide-gallery|<macro|body|<arg|body>>>

  <assign|sf-slide-figure|<macro|body|<sf-native-centered|<arg|body>>>>

  <assign|sf-slide-caption|<macro|body|<with|font-size|0.84|font-shape|italic|par-mode|center|<arg|body>>>>

  <assign|sf-grid|<macro|body|<arg|body>>>

  <assign|sf-card|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-message-grid|<macro|body|<arg|body>>>

  <assign|sf-message-card|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-message-number|<macro|body|<with|font-series|bold|color|dark blue|<arg|body>>>>

  <assign|sf-wide-equation|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-wide-principle|<macro|body|<arg|body>>>

  <assign|sf-wide-principle-part|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-wide-principle-label|<macro|body|<with|font-series|bold|color|dark blue|<arg|body>>>>

  <assign|sf-connection-grid|<macro|body|<arg|body>>>

  <assign|sf-connection-card|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-figure-pair|<macro|body|<arg|body>>>

  <assign|sf-status-grid|<macro|body|<arg|body>>>

  <assign|sf-status-card-rigorous|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-status-card-programmatic|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-status-label|<macro|body|<with|font-series|bold|color|dark blue|<arg|body>>>>

  <assign|sf-wide-closing|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-pi-profile|<macro|body|<sf-native-panel|<arg|body>>>>

  <assign|sf-pi-name|<macro|body|<with|font-series|bold|font-size|1.19|<arg|body>><new-line>>>

  <assign|sf-pi-role|<macro|body|<with|font-series|bold|<arg|body>><new-line>>>

  <assign|sf-pi-bio|<macro|body|<arg|body>>>

  <assign|sf-people-grid|<macro|body|<arg|body>>>

  <assign|sf-person-card|<macro|body|<surround|<vspace*|0.5fn>|<vspace|0.5fn>|<sf-native-panel|<arg|body>>>>>

  <assign|sf-person-photo|<macro|body|<sf-native-centered|<arg|body>><new-line>>>

  <assign|sf-person-copy|<macro|body|<arg|body>>>

  <assign|sf-person-name|<macro|body|<with|font-series|bold|<arg|body>><new-line>>>

  <assign|sf-person-role|<macro|body|<with|font-shape|italic|<arg|body>><new-line>>>

  <assign|sf-person-bio|<macro|body|<arg|body>>>

  <assign|sf-paper-findings|<\macro|body>
    <with|font-series|bold|Major findings.> <arg|body>
  </macro>>

  <assign|sf-paper-outlook|<\macro|body>
    <with|font-series|bold|Why it matters; limits and next questions.>
    <arg|body>
  </macro>>

  <assign|tmhtml-sf-image-source|<macro|native|web|<arg|web>>>

  <assign|tmhtml-sf-wide-banner|<macro|body|<html-div-class|sf-wide-banner|<arg|body>>>>

  <assign|tmhtml-sf-callout|<macro|body|<html-div-class|sf-callout|<arg|body>>>>

  <assign|tmhtml-sf-wide-lede|<macro|body|<html-div-class|sf-wide-lede|<arg|body>>>>

  <assign|tmhtml-sf-slide-gallery|<macro|body|<html-div-class|sf-slide-gallery|<arg|body>>>>

  <assign|tmhtml-sf-slide-figure|<macro|body|<html-div-class|sf-slide-figure|<arg|body>>>>

  <assign|tmhtml-sf-slide-caption|<macro|body|<html-div-class|sf-slide-caption|<arg|body>>>>

  <assign|tmhtml-sf-grid|<macro|body|<html-div-class|sf-grid|<arg|body>>>>

  <assign|tmhtml-sf-card|<macro|body|<html-div-class|sf-card|<arg|body>>>>

  <assign|tmhtml-sf-message-grid|<macro|body|<html-div-class|sf-message-grid|<arg|body>>>>

  <assign|tmhtml-sf-message-card|<macro|body|<html-div-class|sf-message-card|<arg|body>>>>

  <assign|tmhtml-sf-message-number|<macro|body|<html-div-class|sf-message-number|<arg|body>>>>

  <assign|tmhtml-sf-wide-equation|<macro|body|<html-div-class|sf-wide-equation|<arg|body>>>>

  <assign|tmhtml-sf-wide-principle|<macro|body|<html-div-class|sf-wide-principle|<arg|body>>>>

  <assign|tmhtml-sf-wide-principle-part|<macro|body|<html-div-class|sf-wide-principle-part|<arg|body>>>>

  <assign|tmhtml-sf-wide-principle-label|<macro|body|<html-div-class|sf-wide-principle-label|<arg|body>>>>

  <assign|tmhtml-sf-connection-grid|<macro|body|<html-div-class|sf-connection-grid|<arg|body>>>>

  <assign|tmhtml-sf-connection-card|<macro|body|<html-div-class|sf-connection-card|<arg|body>>>>

  <assign|tmhtml-sf-figure-pair|<macro|body|<html-div-class|sf-figure-pair|<arg|body>>>>

  <assign|tmhtml-sf-status-grid|<macro|body|<html-div-class|sf-status-grid|<arg|body>>>>

  <assign|tmhtml-sf-status-card-rigorous|<macro|body|<html-div-class|sf-status-card sf-status-rigorous|<arg|body>>>>

  <assign|tmhtml-sf-status-card-programmatic|<macro|body|<html-div-class|sf-status-card sf-status-programmatic|<arg|body>>>>

  <assign|tmhtml-sf-status-label|<macro|body|<html-div-class|sf-status-label|<arg|body>>>>

  <assign|tmhtml-sf-wide-closing|<macro|body|<html-div-class|sf-wide-closing|<arg|body>>>>

  <assign|tmhtml-sf-pi-profile|<macro|body|<html-div-class|sf-pi-profile|<arg|body>>>>

  <assign|tmhtml-sf-pi-name|<macro|body|<html-div-class|sf-pi-name|<arg|body>>>>

  <assign|tmhtml-sf-pi-role|<macro|body|<html-div-class|sf-pi-role|<arg|body>>>>

  <assign|tmhtml-sf-pi-bio|<macro|body|<html-div-class|sf-pi-bio|<arg|body>>>>

  <assign|tmhtml-sf-people-grid|<macro|body|<html-div-class|sf-people-grid|<arg|body>>>>

  <assign|tmhtml-sf-person-card|<macro|body|<html-div-class|sf-person-card|<arg|body>>>>

  <assign|tmhtml-sf-person-photo|<macro|body|<html-div-class|sf-person-photo|<arg|body>>>>

  <assign|tmhtml-sf-person-copy|<macro|body|<html-div-class|sf-person-copy|<arg|body>>>>

  <assign|tmhtml-sf-person-name|<macro|body|<html-div-class|sf-person-name|<arg|body>>>>

  <assign|tmhtml-sf-person-role|<macro|body|<html-div-class|sf-person-role|<arg|body>>>>

  <assign|tmhtml-sf-person-bio|<macro|body|<html-div-class|sf-person-bio|<arg|body>>>>

  <assign|tmhtml-sf-paper-findings|<macro|body|<html-div-class|sf-paper-findings|<arg|body>>>>

  <assign|tmhtml-sf-paper-outlook|<macro|body|<html-div-class|sf-paper-outlook|<arg|body>>>>
</body>

<initial|<\collection>
</collection>>
