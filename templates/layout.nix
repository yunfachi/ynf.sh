{ templates, ... }: { content, ... }: ''
  <div class="text">${templates.nav { }}

  ${templates.frame {
    name = "YUNFACHI WEBSITE";
    inherit content;
  }}

  ${templates.footer { }}
  </div>

  <div class="logo"></div>

  <script type="speculationrules">
  { "prerender": [{ "where": { "href_matches": "/*" }, "eagerness": "moderate" }] }
  </script>
''
