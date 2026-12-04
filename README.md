# Engineering Portfolio

[Published portfolio](https://apollocasino.github.io/Portfolio/) · [Projects](https://apollocasino.github.io/Portfolio/projects/) · [CV](https://apollocasino.github.io/Portfolio/cv/)

## Updating the site

- **Projects:** Copy `_templates/project-template.md` into `_projects/YYYY-project-slug.md`. Set the title, unique permalink, description, technologies and optional image; fill in the sections. Keep the first `---` on line 1. The template itself is not published.
- **CV:** Replace `assets/CV.pdf` with your updated PDF (same filename and capitalization). The CV page embeds that file and provides a direct link. Remove private contact details before uploading.
- **Homepage:** Edit `index.md` to add an About Me section. Upload a real portrait as `assets/images/profile-pic.jpg` if desired; the site hides the portrait when no file is present.
- **Images:** Upload your own project photos in `assets/images/` and reference them in project front matter with paths such as `/assets/images/project-photo.jpg`.
- **Settings:** `_config.yml` controls site metadata and theme. Layouts, CSS and build files are required for the site; keep them.

Commit changes to `main` to publish. Check the [Actions tab](https://github.com/apollocasino/Portfolio/actions) for the GitHub Pages deployment. For local preview, run `bundle install` then `bundle exec jekyll serve`. The site is public; do not commit sensitive files.

Built from the [Cornell MAE undergraduate portfolio template](https://github.com/Cornell-MAE-UG/portfolio), where the original detailed setup instructions remain available.
