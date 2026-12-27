Capture live config changes into the dotfiles repo.

Steps:
1. Run `dotfiles-drift --diff` and summarize what differs. If everything is linked and the repo is clean, stop there.
2. Ask whether to keep the live versions (`dotfiles-drift --adopt`) or the repo versions (`dotfiles-drift --restore`), then run it.
3. Show `git diff --stat`. The repo is public, so flag anything private in the diff.
4. Ask if the user wants to commit.
