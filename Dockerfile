# Lightweight Node.js base image
FROM node:20-alpine

# App ka working directory container ke andar
WORKDIR /usr/src/app

# Pehle sirf package.json copy karo (Docker layer caching ke liye)
COPY package*.json ./

# Dependencies install karo
RUN npm install --production

# Ab baaki poora code copy karo
COPY . .

# App jis port pe chalti hai use expose karo
EXPOSE 3000

# Container start hote hi ye command chalegi
CMD ["node", "app.js"]
