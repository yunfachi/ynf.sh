{ templates, ... }: { title, content, ... }: ''
  <!DOCTYPE html>
  <html>
  <head>${templates.head { inherit title; }}</head>
  <body>${templates.layout { inherit content; }}</body>
  </html>
''
