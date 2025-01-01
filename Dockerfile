FROM alpine:3.20 AS builder

WORKDIR /src
COPY . .
RUN echo "artifact" > /src/out.txt

FROM alpine:3.20

WORKDIR /app
COPY --from=builder /src/out.txt .

CMD ["cat", "out.txt"]
