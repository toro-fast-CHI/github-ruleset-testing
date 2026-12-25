FROM buildpack-deps:trixie-scm@sha256:89616a31658cb4824ce7265ae639c9240d91662ac28a88538e644b5ae277e02f
COPY probe.sh /probe.sh
USER 1001:1001
ENTRYPOINT ["/probe.sh"]
