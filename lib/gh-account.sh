# gh acts as its active account wherever it runs, but a repo owned by another account signed in
# to gh, such as a personal one beside a work one, has to be acted on as its owner: the active
# account may not see it, and @me would mean someone else there.
gh_as_owner_of() {
  local url="$1" owner token
  [ -z "${GH_TOKEN:-}" ] || return 0
  case "$url" in
    *github.com[:/]*) ;;
    *) return 0 ;;
  esac
  owner="${url#*github.com[:/]}"
  owner="${owner%%/*}"
  if token="$(gh auth token --user "$owner" 2>/dev/null)"; then
    export GH_TOKEN="$token"
  fi
}
