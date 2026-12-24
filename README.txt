just use
stow -t ~ kde
stow -t (destination folder) (origin folder)

fish auto-fetch (on by default)

git-auto-fetch                       # toggle for this repo
set -U GIT_AUTO_FETCH_INTERVAL 300   # seconds between fetches for all repos (0 = every prompt)
set -eU GIT_AUTO_FETCH_INTERVAL      # reset to 180 seconds
