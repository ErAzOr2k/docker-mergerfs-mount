# Docker mergerfs mount

Combines several directories into one with mergerfs.

## Docker image

    ghcr.io/erazor2k/docker-mergerfs-mount:latest

Dated tags are published as well and can be used for rollbacks.
AMD64 only. The image was previously published on Docker Hub as
`erazor/mergerfs-mount`.

## Installation

See `compose.yaml` for an example.

    docker compose up -d

## Environment variables

| Variable | Description | Default |
|---|---|---|
| FILESYSTEMS | Source paths, separated by colons | Required |
| OPTIONS | mergerfs mount options | See Dockerfile |

The combined file system is mounted at `/mnt` in the container.

## Updates

GitHub Actions rebuilds and tests the image regularly.

    docker compose pull
    docker compose up -d
