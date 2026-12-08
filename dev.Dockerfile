FROM golang:1.27@sha256:45a63811b083527861ca094c776af896eba8e071db662f16be72e4b0d5aa4c40

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .
RUN go build -o bin/cloudflare-dynamic-dns main.go

ENTRYPOINT ["/app/bin/cloudflare-dynamic-dns"]
