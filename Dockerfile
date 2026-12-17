ARG BUILDPLATFORM=linux/x86_64
# 6.0.x patch releases layer on 6.0.0 so its R and Python packages stay as they are.
# requirements.txt is not read here. The next minor or major release rebuilds from
# rocker/verse (see the v6.0.0 Dockerfile) and must keep the ca-certificates upgrade
# unless its base already ships 20261130ubuntu0.22.04.1 or later.
FROM --platform=${BUILDPLATFORM} civisanalytics/datascience-r:6.0.0@sha256:8a9845f29e105f73040376c806b4788a889637913ab4f3d3269330730b37f064

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends --only-upgrade ca-certificates && \
    dpkg --compare-versions "$(dpkg-query -W -f='${Version}' ca-certificates)" ge 20261130ubuntu0.22.04.1 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

COPY ./requirements-python.txt /requirements-python.txt
RUN pip3 install -r requirements-python.txt && \
    rm -rf ~/.cache/pip

ENV VERSION=6.0.1 \
    VERSION_MAJOR=6 \
    VERSION_MINOR=0 \
    VERSION_MICRO=1
