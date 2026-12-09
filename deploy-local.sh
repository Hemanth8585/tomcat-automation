#!/usr/bin/env bash

kubectl --context docker-desktop set image deployment/tomcat-lab tomcat=tomcat-automation:v1
kubectl --context docker-desktop rollout status deployment/tomcat-lab --timeout=120s