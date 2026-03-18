export DOCKER_REGISTRY="ubn.mydomain.local"
export REGISTRY_PROJECT="dev-ops"
export BRANCH_NAME=$(git rev-parse --abbrev-ref HEAD)
export GIT_SHORT_SHA=$(git rev-parse --short HEAD)
