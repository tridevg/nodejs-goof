# FROM node:6-stretch
FROM node:18.20.8@sha256:c6ae79e38498325db67193d391e6ec1d224d96c693a8a4d943498556716d3783
RUN apt-get update && apt-get -y upgrade --no-install-recommends && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN mkdir /usr/src/goof
RUN mkdir /tmp/extracted_files
COPY . /usr/src/goof
WORKDIR /usr/src/goof

RUN npm update
RUN npm install
RUN npm install -g npm@10.9.11 && npm cache clean --force
EXPOSE 3001
EXPOSE 9229
ENTRYPOINT ["npm", "start"]
