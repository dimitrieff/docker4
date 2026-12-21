FROM docker:latest

#RUN apk add --no-cache bash git docker-cli

WORKDIR /app

COPY builder.sh .

RUN chmod +x builder.sh

ENTRYPOINT ["/bin/sh", "/app/builder.sh"]
