# SLAM3R Docker Setup

## Overview
This Docker setup provides a containerized environment for running SLAM3R with the Gradio interface.

## Features
- Base image: `nvidia/cuda:12.1.1-cudnn8-devel-ubuntu22.04`
- PyTorch 2.5.0 with CUDA 12.1 support
- XFormers acceleration
- Gradio interface on port 7862
- Mounts Replica dataset from `../Replica`
- GPU support enabled

## Quick Start

### Using the startup script:
```bash
./start-slam3r.sh
```

### Using docker-compose:
```bash
docker-compose up -d
```

### Using docker run:
```bash
docker run --rm -d \
  --gpus all \
  -p 7862:7862 \
  -v /home/gregor/countless/Replica:/data/Replica:ro \
  -v $(pwd)/results:/app/results \
  --name slam3r-gradio \
  slam3r:patched
```

## Access
Once running, access the Gradio interface at: http://localhost:7862

## Managing the Container

View logs:
```bash
docker-compose logs -f
# or
docker logs -f slam3r-gradio
```

Stop the container:
```bash
docker-compose down
# or
docker stop slam3r-gradio
```

## Build Details
The Dockerfile includes:
1. CUDA 12.1.1 with cuDNN 8
2. Python 3.11
3. PyTorch 2.5.0 with CUDA 12.1 support
4. All SLAM3R dependencies
5. XFormers for acceleration
6. OpenGL libraries for visualization

## Troubleshooting
If you encounter issues:
1. Ensure NVIDIA Docker runtime is installed
2. Check that port 7862 is not in use
3. Verify the Replica dataset path exists at `../Replica`
4. Check container logs for detailed error messages