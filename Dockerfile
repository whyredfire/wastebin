FROM rust:1.100 AS builder

WORKDIR /app

COPY . .

ENV RUSTFLAGS="-C target-feature=+crt-static"

RUN cargo build --locked --release --target "$(uname -m)-unknown-linux-gnu" \
    --bin wastebin --bin wastebin-ctl

RUN adduser \
    --disabled-password \
    --gecos "" \
    --home "/nonexistent" \
    --shell "/sbin/nologin" \
    --no-create-home \
    --uid "10001" \
    "app"

FROM scratch

COPY --from=builder /etc/passwd /etc/passwd
COPY --from=builder /etc/group /etc/group

WORKDIR /app
COPY --from=builder /app/target/*/release/wastebin /app/target/*/release/wastebin-ctl ./
USER app:app
CMD ["/app/wastebin"]
