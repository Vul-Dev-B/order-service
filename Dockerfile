# Test image for runtime (container image) scanning. Deliberately based on an old Debian release
# so that its operating system packages have known vulnerabilities.
FROM node:18.12-bullseye-slim
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev --ignore-scripts || true
CMD ["node", "-e", "setInterval(() => {}, 60000)"]
