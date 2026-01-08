FROM node:20-alpine

# Install global nodemon
RUN npm install -g nodemon

WORKDIR /usr/src/app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000

# Development command
CMD ["nodemon", "src/app.js"]