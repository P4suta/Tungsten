FROM node:26.14.0-alpine@sha256:454d0b047f8c94058fee4e5c4c05c6ff84eb61989321c334cbb6f343f295a9eb
WORKDIR /project/ui
COPY ui/package.json ui/package-lock.json ./
RUN npm ci --ignore-scripts
COPY ui/assurance/package.json ui/assurance/package-lock.json assurance/
RUN npm --prefix assurance ci --ignore-scripts
COPY ui/ ./
RUN npm run build
ENTRYPOINT ["timeout", "-s", "TERM", "-k", "10", "890"]
CMD ["npm", "run", "test:mutations"]
