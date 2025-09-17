# Build stage
FROM golang:1.22-alpine AS builder

WORKDIR /app

#enable debugger for dev
#RUN apk add --no-cache git
#RUN go install github.com/go-delve/delve/cmd/dlv@latest

COPY . .
RUN go mod init fieldstorm || true
RUN go mod tidy
#RUN go build -gcflags="all=-N -l" -o fieldstorm main.go

#RUN go mod init fieldstorm || true
#RUN go mod tidy
RUN go build -o fieldstorm main.go

#CMD ["dlv", "exec", "./fieldstorm", "--headless", "--listen=:5556", "--api-version=2"]
CMD ["./fieldstorm"]

# Runtime stage
#FROM alpine:3.20
#WORKDIR /app
#COPY --from=builder /app/fieldstorm .
#EXPOSE 8080
#enable debugger for dev
#RUN apk add --no-cache git
#RUN go install github.com/go-delve/delve/cmd/dlv@latest
