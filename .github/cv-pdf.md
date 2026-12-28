# The CV as a PDF

`CV.md` at the root is the source. `build-cv.sh` and the files in `cv/` turn it into `Alex-Radu-CV.pdf`.

## On this machine

    ./build-cv.sh    # build the PDF once
    ./check-cv.sh    # check it: valid A4, the sections, the five employers, the links

Both need only Nix, and install nothing system-wide.

To rebuild while editing, on every save:

    ls CV.md build-cv.sh portrait.svg cv/* fonts/* | nix shell nixpkgs#entr -c entr ./build-cv.sh

## On GitHub

The `CV PDF` workflow builds and checks the PDF when `CV.md`, the build scripts, `cv/`, `fonts/`, `portrait.svg` or the workflow itself change, on a push to `main` or in a pull request. It runs after a push, not while editing.

To download the PDF, open the run under the repository's Actions tab: the link is in the run's summary, and the file is under Artifacts as `alex-radu-cv-<commit>`. It is kept for 30 days. The workflow does not commit the PDF and does not publish it on the site.
