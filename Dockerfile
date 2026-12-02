# Builder runs on the build host's arch and cross-compiles for the target,
# so no stage compiles under QEMU emulation.
FROM --platform=$BUILDPLATFORM golang:1.27.4-bookworm
ARG TARGETOS TARGETARCH
WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o exporter

FROM scratch
COPY --from=0 /app/exporter /exporter
ENTRYPOINT ["/exporter"]
