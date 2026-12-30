FROM ghcr.io/toktok/bazel:base AS base
# Build the base image in a single layer instead of 100 as done by arion.
FROM scratch
# hadolint ignore=DL3022,DL3067
COPY --from=base / /
# Reinstate the CMD and STOPSIGNAL directives from the squashed image so
# `docker stop` shuts systemd down cleanly instead of waiting for SIGKILL.
CMD ["/usr/sbin/init"]
STOPSIGNAL SIGRTMIN+3

# /bin/bash is symlinked by arion-compose.nix so SHELL works before /usr/sbin/init creates /bin/sh.
ENV NIXOS_VERSION="f4b8fa8a823ecf1d03837dc35ddc407cd65b441e"
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Run activation script (init knows where it is).
RUN /usr/sbin/init || true
ENV PATH="/etc/profiles/per-user/builder/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"

# Create suid/sgid wrappers so sudo works in the rest of the docker build.
WORKDIR /run/wrappers
RUN "$(grep -o '/nix/store/.*/suid-sgid-wrappers-start' /etc/systemd/system/suid-sgid-wrappers.service)"

WORKDIR /home/builder
# hadolint ignore=DL3066
USER builder
ENV USER="builder" PATH="/run/wrappers/bin:$PATH"

# Test whether the suid/sgid wrapper script worked.
RUN ["sudo", "true"]
RUN ["bazel", "--version"]
