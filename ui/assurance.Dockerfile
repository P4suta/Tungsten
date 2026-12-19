FROM node:26.15.0-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3
WORKDIR /project/ui
COPY ui/package.json ui/package-lock.json ./
RUN npm ci --ignore-scripts
COPY ui/assurance/package.json ui/assurance/package-lock.json assurance/
RUN npm --prefix assurance ci --ignore-scripts
COPY ui/ ./
RUN npm run build
ENTRYPOINT ["timeout", "-s", "TERM", "-k", "10", "890"]
CMD ["npm", "run", "test:mutations"]
