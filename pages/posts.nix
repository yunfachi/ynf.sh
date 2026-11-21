{
  templates,
  slib,
  lib,
  data,
  ...
}:
{
  index = templates.base {
    title = "yunfachi blog posts";
    content = ''
      <p>This is my blog, mostly about weird things built with Nix and security vulnerabilities that I can publicly disclose.</p>

      ${lib.concatMapStringsSep "" (post: ''
        <p>${slib.anchor "/posts/${post.name}" "[${post.value.date}] ${post.value.title}"}</p>
      '') (builtins.sort (a: b: a.value.date > b.value.date) (lib.attrsToList data.posts))}
    '';
  };
}
// lib.mapAttrs (_id: post: {
  index = templates.base {
    title = post.title;
    content = ''
      <p>${post.title} - ${post.date}<br>${slib.anchor "/posts" "[back to posts]"} ${slib.anchor post.editURL "[edit]"}</p>
      ${templates.frame {
        name = "POST CONTENT";
        content = ''<pre class="chroma">${post.content}</pre>'';
      }}
    '';
  };
}) data.posts
