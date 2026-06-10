# base image of node js
FROM node:current-alpine3.23

# Working directory of the container
WORKDIR /app

# Copy all the packages into the current directory
COPY package*.json ./

# Install the packages
RUN npm install

# Copy the source code
COPY . .

# Run the test suite
run npm test

# expose the port of node js application
EXPOSE 8000

# run this command to run the nodejs application
CMD ["node","app.js"]

