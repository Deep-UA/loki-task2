FROM golang:1.20-alpine AS build

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -o /webapp .

FROM alpine:3.20

WORKDIR /app

COPY --from=build /webapp ./webapp
COPY public ./public

ENV PORT=8080
EXPOSE 8080

CMD ["./webapp"]
