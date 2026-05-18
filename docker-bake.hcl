
target "docker-metadata-action" {
  tags = ["aboutdevops/promptfoo:latest", "aboutdevops/promptfoo:v1.0.0"]
}

group "default" {
  targets = ["promptfoo"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  contexts = {
    node20alpine = "docker-image://node:20-alpine"
    distroless   = "docker-image://gcr.io/distroless/nodejs20-debian11"
  }
  cache-to   = ["type=inline"]
  dockerfile  = "promptfoo.Dockerfile"
  output      = ["type=registry"]
}

target "promptfoo" {
  inherits  = ["image"]
  platforms = ["linux/amd64", "linux/arm64"]
  output    = ["type=registry"]
}
