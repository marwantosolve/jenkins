FROM node:24-alpine AS check
COPY server.js /app/server.js
RUN node --check /app/server.js

FROM node:24-alpine
WORKDIR /app
COPY --from=check /app/server.js .
USER node
EXPOSE 3000
CMD ["node", "server.js"]
