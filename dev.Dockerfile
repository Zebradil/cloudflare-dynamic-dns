FROM golang:1.27@sha256:7e640138cb2c2135ae4b584f492baf015bcb1430e1442a115ea4cb88fa6e6e43

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .
RUN go build -o bin/cloudflare-dynamic-dns main.go

ENTRYPOINT ["/app/bin/cloudflare-dynamic-dns"]
