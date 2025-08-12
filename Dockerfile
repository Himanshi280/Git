# Stage 1: build & install dependencies
FROM node:20-alpine AS builder

WORKDIR /app

# Copy only package.json & package-lock.json first (cache-friendly)
COPY package*.json ./

# Install dependencies (including dev if needed)
RUN npm install

# Copy the rest of the application code
COPY . .

# Optional: run tests, lint, or build here if needed
# RUN npm test
# RUN npm run build


# Stage 2: runtime
FROM node:20-alpine AS runner

WORKDIR /app

# Copy only the installed node_modules & app code from builder
COPY --from=builder /app /app

# Expose app port
EXPOSE 10000

# Run the app
CMD ["node", "index.js"]
