
FROM node:22-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY appointment-service.js .

EXPOSE 3001

USER node

CMD ["npm", "start"]
