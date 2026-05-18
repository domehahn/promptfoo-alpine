# promptfoo (Alpine-based Docker Image)

A minimal, secure Docker image with [promptfoo](https://www.promptfoo.dev/) based on Alpine Linux.

## Features
- Installs the latest promptfoo globally
- Very small image size (Alpine base)
- Runs as non-root user for security
- Ideal for CI/CD, local development, and automated prompt evaluation

## Usage

```sh
docker run --rm -v "$PWD":/workspace -w /workspace yourname/promptfoo:latest eval --config promptfooconfig.yaml
```

## Example: Interactive Shell

```sh
docker run --rm -it --entrypoint /bin/sh yourname/promptfoo:latest
```

## Environment Variables

- For LLM providers (e.g., OpenAI):
  Mount a `.env` file or set `-e OPENAI_API_KEY=...` as needed.

## Source

- [promptfoo.dev](https://www.promptfoo.dev/)
- [GitHub](https://github.com/promptfoo/promptfoo)
