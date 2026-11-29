FROM docker.io/library/rust:1.100.0-bookworm@sha256:75d26c23c24cc6ea1cdabf0714a6bff8fd7bf3248716043fd7ae86dac7f41b94
ENV CARGO_BUILD_JOBS=2
COPY --from=verification-tools /usr/local/cargo/bin/cargo-kani /usr/local/cargo/bin/cargo-kani
COPY --from=verification-tools /usr/local/cargo/bin/kani /usr/local/cargo/bin/kani
COPY --from=verification-tools /usr/local/cargo/bin/cargo-mutants /usr/local/cargo/bin/cargo-mutants
COPY --from=verification-tools /root/.kani /root/.kani
COPY --from=verification-tools /usr/local/rustup/toolchains/nightly-2026-08-21-x86_64-unknown-linux-gnu /usr/local/rustup/toolchains/nightly-2026-08-21-x86_64-unknown-linux-gnu
RUN cargo kani --version && cargo mutants --version
RUN cargo install --locked cargo-fuzz --version 0.13.1
WORKDIR /source
COPY Cargo.toml Cargo.lock ./
COPY crates ./crates
COPY fuzz ./fuzz
COPY xtask ./xtask
RUN cargo fetch --locked
