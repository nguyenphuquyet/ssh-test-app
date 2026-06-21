FROM golang:1.22-alpine AS build
WORKDIR /app
COPY . .
RUN go build -o server main.go

FROM alpine:latest
COPY --from=build /app/server /server
EXPOSE 8080
CMD ["/server"]
