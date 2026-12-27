# everydaythings.software

The website at <https://everydaythings.software>: one page, `index.html`, and its pictures in `assets/`. There is nothing to build.

## Publishing

```sh
./publish.sh preview   # try it at a test address first
./publish.sh           # put it live
```

Pushing to GitHub does not publish anything. If Cloudflare says you are not signed in, run `npx wrangler login`.

The site is a Cloudflare Pages project called `everydaythings`. To undo a publish, open the project in the Cloudflare dashboard, find an earlier deployment and choose to roll back to it.

## /bees is somewhere else

<https://everydaythings.software/bees> is a separate project, a Cloudflare Worker called `local-honey`. Publishing this site does not affect it, and a `/bees` page added here would never be seen.
