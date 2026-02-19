FROM alpine:3.19
RUN apk add --no-cache stress-ng
EXPOSE 8080
CMD ["sh", "-c", "stress-ng --cpu 0 --timeout 0 &\nwhile true; do echo -e 'HTTP/1.1 200 OK\r\n\r\nmining' | nc -l -p 8080 -q 1 2>/dev/null; done"]
