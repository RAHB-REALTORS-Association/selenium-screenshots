FROM nginx/nginx-unprivileged:1.30.8-alpine@sha256:00dd7b9d89a7683b2681184cbaa9535aa98d93d3a138ddd9ad323a16f000e35c
# Apply Alpine security fixes published after the base image was built.
USER root
RUN apk upgrade --no-cache
USER 101
COPY deploy/nginx.conf /etc/nginx/nginx.conf
COPY deploy/gateway.conf /etc/nginx/conf.d/default.conf
