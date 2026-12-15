#!/usr/bin/env bash
set -euo pipefail

version="${1:?Provide v1 or v2}"

case "$version" in
  v1|v2) ;;
  *)
    echo "Invalid version: $version. Use v1 or v2." >&2
    exit 2
    ;;
esac

cd "$(dirname "${BASH_SOURCE[0]}")"

profile="tomcat-lab"
region="eu-west-2"
cluster="tomcat-eks-lab"
image="905418019718.dkr.ecr.eu-west-2.amazonaws.com/tomcat-automation:$version"

work_dir=$(mktemp -d)
forward_pid=""

cleanup() {
  if [[ -n "$forward_pid" ]]; then
    kill "$forward_pid" 2>/dev/null || true
    wait "$forward_pid" 2>/dev/null || true
  fi
  rm -rf "$work_dir"
}
trap cleanup EXIT

export KUBECONFIG="$work_dir/kubeconfig"

aws eks update-kubeconfig \
  --region "$region" \
  --name "$cluster" \
  --profile "$profile" \
  --alias "$cluster" \
  --kubeconfig "$KUBECONFIG"

sed "s|^\([[:space:]]*image:\).*|\1 $image|" \
  k8s/tomcat-eks.yaml > "$work_dir/tomcat.yaml"

kubectl --context "$cluster" --namespace default apply \
  -f "$work_dir/tomcat.yaml"

kubectl --context "$cluster" --namespace default rollout status \
  deployment/tomcat-lab --timeout=180s

kubectl --context "$cluster" --namespace default port-forward \
  service/tomcat-lab 8086:8080 > "$work_dir/port-forward.log" 2>&1 &
forward_pid=$!

forward_ready=false

for attempt in {1..20}; do
  if ! kill -0 "$forward_pid" 2>/dev/null; then
    cat "$work_dir/port-forward.log" >&2
    exit 1
  fi

  if grep -q 'Forwarding from' "$work_dir/port-forward.log"; then
    forward_ready=true
    break
  fi

  sleep 1
done

if [[ "$forward_ready" != true ]]; then
  cat "$work_dir/port-forward.log" >&2
  echo "Port-forward did not become ready." >&2
  exit 1
fi

bash smoke-test.sh http://127.0.0.1:8086/ "${version#v}"
