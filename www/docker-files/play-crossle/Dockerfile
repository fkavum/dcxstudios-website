# Crossle WebGL host. The build is NOT in this repo: it is fetched from our RustFS bucket while the
# image is built. Deploy = Deploy in Dokploy. See dcm-manager/implementations/webgl-auto-deploy/
FROM nginx:alpine

# prod | dev — picks latest-<env>.txt and the zip name
ARG WEBGL_ENV=prod
# latest | <build number> — a number is used for rollback
ARG WEBGL_BUILD=latest
ARG WEBGL_SOURCE_URL=https://s3.dcxstudios.org/webgl/crossle

# Downloaded on every build. When the number inside changes, every layer below is rebuilt.
ADD ${WEBGL_SOURCE_URL}/latest-${WEBGL_ENV}.txt /tmp/latest.txt

COPY ./docker-files/play-crossle/fetch-build.sh /tmp/fetch-build.sh
RUN sh /tmp/fetch-build.sh && rm /tmp/fetch-build.sh /tmp/latest.txt

# .unityweb gzip headers, html no-cache, Build/ immutable — required, the stock conf breaks the loader
COPY ./docker-files/play-crossle/config/default.conf /etc/nginx/conf.d/default.conf
