#!/usr/bin/env bash
set -e

version="${1:?Provide v1 or v2}"

kubectl --context docker-desktop set image deployment/tomcat-lab tomcat=tomcat-automation:"$version"
kubectl --context docker-desktop rollout status deployment/tomcat-lab --timeout=120s    