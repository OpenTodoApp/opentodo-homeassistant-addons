# Written by scripts/deploy.mjs.
# The app's own image has no shell, and the options of an add-on are read by one.
FROM ghcr.io/opentodoapp/opentodofamily:0.6.0 AS app

FROM ghcr.io/home-assistant/base:3.24
COPY --from=app /opentodofamily /usr/bin/opentodofamily
COPY run.sh /run.sh
ENV OTF_ADDR=:8080 OTF_DATA_DIR=/data
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["/usr/bin/opentodofamily", "healthcheck"]
CMD ["/run.sh"]
