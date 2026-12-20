# 82nd Westminster Scouts website (draft)

A simple static website built with [Jekyll](https://jekyllrb.com) and hosted free on GitHub Pages.

## Editing a page

Each page is a plain text Markdown file in this folder:

| Page | File |
|---|---|
| Home | `index.md` |
| New to Scouts | `new-to-scouts.md` |
| Our Adventures | `adventures.md` |
| Costs & Support | `costs-and-support.md` |
| Volunteer | `volunteer.md` |
| Support the 82nd | `support.md` |
| Families Hub | `families.md` |

On github.com, open the file, click the pencil icon, make your change, and choose
"Create a new branch and start a pull request". An adult reviewer approves it, and
the site rebuilds by itself a minute after it's merged.

- Menu links: `_data/nav.yml`
- Contact email, Instagram, Zeffy link, address: `_config.yml`
- Look and feel: `assets/css/style.css`
- Page frame (header, footer): `_layouts/default.html`

## Photos

Only use photos of youth whose families have given photo consent. Put photos in
`assets/img/` and replace a placeholder like
`{% include photo.html idea="..." %}` with `![What the photo shows](/assets/img/name.jpg)`.
Always write a short description in the square brackets for screen readers.

## Draft notes

Yellow "To confirm" boxes (`{% include todo.html text="..." %}`) mark things that
still need an answer. They and the draft banner only show in the local preview
(`bundle exec jekyll serve`); the live site on GitHub Pages hides them
automatically. Remove a box from the page once it's resolved.

## Preview on your own computer (optional)

One-time setup (Ubuntu/Zorin): `sudo apt install ruby-full build-essential zlib1g-dev libssl-dev libffi-dev libyaml-dev`

    ./preview.sh

Then open http://localhost:4000. The page refreshes by itself a moment after you
save a file. Use `./preview.sh lan` to view it from a phone on your home network.
Private review files and photo option folders are excluded and never served.
