#!/usr/bin/env bash
set -e

version="${1:?Provide v1 or v2}"

case "$version" in
  v1|v2) ;;
  *)
    echo "Invalid version: $version. Use v1 or v2." >&2
    exit 2
    ;;
esac

kubectl --context docker-desktop set image deployment/tomcat-lab tomcat=tomcat-automation:"$version"
kubectl --context docker-desktop rollout status deployment/tomcat-lab --timeout=120s    
kubectl --context docker-desktop port-forward service/tomcat-lab 8085:8080 > /tmp/tomcat-port-forward.log 2>&1 &
forward_pid=$!
trap 'kill "$forward_pid" 2>/dev/null || true' EXIT
for attempt in {1..10}; do
  if grep -q 'Forwarding from' /tmp/tomcat-port-forward.log; then
    break
  fi
  sleep 1
done

grep -q 'Forwarding from' /tmp/tomcat-port-forward.log
bash smoke-test.sh http://127.0.0.1:8085/ "${version#v}"
