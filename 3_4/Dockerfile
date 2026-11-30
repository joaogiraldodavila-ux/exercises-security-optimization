FROM docker:latest

WORKDIR /usr/src/app

COPY builder.sh ./builder.sh
RUN chmod +x ./builder.sh

ENTRYPOINT ["./builder.sh"]