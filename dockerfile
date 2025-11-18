# Use official node runtime
FROM node:18-alpine

# Create app dir
WORKDIR /usr/src/app

# Install production dependencies
COPY app/package*.json ./
RUN npm ci --only=production

# Copy app source
COPY app/ .

# Use a non-root user (best practice)
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

ENV PORT=3000
EXPOSE 3000

CMD ["node", "server.js"]

