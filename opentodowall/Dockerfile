# Written by scripts/deploy.mjs.
# The app's own image has no shell, and the options of an add-on are read by one.
FROM ghcr.io/opentodoapp/opentodowall:0.1.0 AS app

FROM ghcr.io/home-assistant/base:3.24
COPY --from=app /opentodowall /usr/bin/opentodowall
COPY run.sh /run.sh
ENV OTW_ADDR=:8080 OTW_DATA_DIR=/data
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["/usr/bin/opentodowall", "healthcheck"]
CMD ["/run.sh"]
