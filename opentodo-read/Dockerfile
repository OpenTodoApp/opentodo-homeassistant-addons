# Home Assistant builds this on the machine that installs it: the server from its released image, on the base image
# whose bashio reads the add-on's options (run.sh).
FROM ghcr.io/opentodoapp/opentodoread:0.11.0 AS read

FROM ghcr.io/home-assistant/base:3.24
COPY --from=read /opentodoread /usr/bin/opentodoread
COPY run.sh /run.sh
RUN chmod 0755 /run.sh
ENV OTR_DATA_DIR=/data
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["/usr/bin/opentodoread", "healthcheck"]
CMD ["/run.sh"]
