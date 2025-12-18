# 1. Base image (Node.js)
FROM node:18

# 2. Create app directory
WORKDIR /app

# 3. Copy package files
COPY package*.json ./

# 4. Install dependencies
RUN npm install

# 5. Copy app source code
COPY . .

# 6. Expose app port
EXPOSE 3000

# 7. Start the app
CMD ["npm", "start"]