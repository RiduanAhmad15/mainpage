// ListedIn main page worker
// - listedin.org/*  -> 301 redirect to https://www.listedin.org/* (path + query kept)
// - everything else -> static files from ./public
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.hostname === "listedin.org") {
      url.hostname = "www.listedin.org";
      url.protocol = "https:";
      return Response.redirect(url.toString(), 301);
    }
    return env.ASSETS.fetch(request);
  },
};
