# --- Build stage: minimal Node.js Alpine ---
FROM node:20-alpine AS build

WORKDIR /workspace

# Install promptfoo globally
RUN npm install -g --omit=dev --no-audit --no-fund promptfoo@latest \
    && npm audit fix -g || true \
    && npm cache clean --force \
    && rm -rf /root/.npm /tmp/*

# --- Final stage: distroless/node20 ---
FROM gcr.io/distroless/nodejs20-debian11 AS final

# Use non-root user (UID:GID 1001)
USER 1001:1001

ENV HOME=/workspace
WORKDIR /workspace

# Copy promptfoo and all binaries from build stage
COPY --from=build /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=build /usr/local/bin/ /usr/local/bin/

# Minimal entrypoint
ENTRYPOINT ["/usr/local/bin/promptfoo"]
CMD ["--help"]

# --- Debug stage: Shell für Inspektion ---
FROM node:20-alpine AS debug
WORKDIR /workspace
COPY --from=build /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=build /usr/local/bin/ /usr/local/bin/
USER 0:0
ENV HOME=/workspace
CMD ["sh"]
