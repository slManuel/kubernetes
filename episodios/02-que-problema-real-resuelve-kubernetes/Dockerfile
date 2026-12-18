FROM node:20-alpine

WORKDIR /app

COPY app/server.js ./server.js

USER node

EXPOSE 8080

CMD ["node", "server.js"]
