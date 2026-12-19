FROM golang:1.27@sha256:4e7a11d248b16260caa034237b6215aeafa85cb8014fd8617b09f3456fd332ad

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .
RUN go build -o bin/cloudflare-dynamic-dns main.go

ENTRYPOINT ["/app/bin/cloudflare-dynamic-dns"]
