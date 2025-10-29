FROM golang:1.22-alpine AS builder
WORKDIR /src

RUN apk add --no-cache upx

COPY go.mod ./
RUN --mount=type=cache,target=/go/pkg/mod go mod download

COPY . .

RUN --mount=type=cache,target=/go/pkg/mod \
    CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -trimpath -ldflags="-s -w" -o /out/app . \
 && upx -9 /out/app

FROM scratch
COPY --from=builder /out/app /app
ENTRYPOINT ["/app"]
