FROM node:lts-alpine

WORKDIR /app

ENV NODE_ENV production
COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000

CMD [ "npm", "run", "start:prod" ]