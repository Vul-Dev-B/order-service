# Test image for runtime (container image) scanning. Deliberately based on an old Debian release
# so that its operating system packages have known vulnerabilities.
# package-lock.json is copied into the image so the SBOM tool can read the dependency tree.
FROM node:18.12-bullseye-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts
CMD ["node", "-e", "setInterval(() => {}, 60000)"]
