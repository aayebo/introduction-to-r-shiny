# GitHub publishing guide

1. Extract this archive into a folder named `introduction-to-r-shiny`.
2. In GitHub Desktop, sign into `aayebo`. Choose File > Add Local Repository and select the extracted folder. If prompted that it is not a Git repository, create a repository there (do not create a nested folder). Commit all files, including `.github/workflows/build-book.yml`.
3. Choose Publish repository, name it `introduction-to-r-shiny`, and uncheck Keep this code private if public publication is desired. Do not publish if the name already exists; clone the existing repository and copy the project files into it instead.
4. Open the repository on GitHub, select Actions, and open Build and validate book. If no run appears, select Run workflow on the main branch. A failed step must be investigated before publishing.
5. On a successful run, download the artifact `introduction-to-r-shiny-website` from the run summary. Extract it and serve it over HTTP (for example, `python -m http.server 8000` from the extracted website folder). Visit http://localhost:8000 and test navigation, downloads and the three browser demonstrations.

## Browser-only GitHub upload alternative
Create an empty repository and upload the extracted project contents, not the ZIP itself. Verify that `_quarto.yml` is at the repository root. Hidden folders may be omitted by file pickers: create `.github/workflows/build-book.yml` using Add file > Create new file and paste the workflow contents if necessary. GitHub Desktop is preferable for preserving the full directory tree.

## Scope and limitations
The workflow builds and uploads a downloadable artifact; it does not deploy GitHub Pages or Cloudflare Pages. No personal access token is needed. GitHub Actions uses read-only repository permissions. Dependencies are installed from current package repositories, not a locked environment. Browser exports are limited to three candidate apps. A successful build is not proof of browser compatibility or clinical validity. Review all source and confirm publication rights before making the repository public. No license has been assigned on the author's behalf.
