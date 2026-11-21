# Make the current branch match its upstream. Local commits not on the upstream are discarded
# (recoverable via reflog; the old SHA is printed). Uncommitted changes are kept; if they conflict
# with the upstream, reset --keep refuses and nothing changes.
git-pull-force() {
	git fetch || return
	local old
	old=$(git rev-parse HEAD)
	git reset --keep '@{u}' || return
	[ "$old" = "$(git rev-parse HEAD)" ] || echo "was $old"
}


cp() {
    if [[ ! -t 0 && $# -eq 0 ]]; then
        pbcopy
    else
        command cp "$@"
    fi
}

delta-toggle() {
    eval "export DELTA_FEATURES='$(-delta-features-toggle $1 | tee /dev/stderr)'"
}

git77() {
    if [[ -t 1 ]] && [[ ! "$*" =~ (^|[[:space:]])(-U[0-9]*|--unified(=[0-9]*)?)([[:space:]]|$) ]]; then
        GIT_DIFF_OPTS=--unified=77 command git "$@"
    else
        command git "$@"
    fi
}

prc() {
    gh pr create --web --head "$(git pr-branch)" "$@"
}
