FROM nvidia/cuda:12.1.1-cudnn8-devel-ubuntu22.04

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC
ENV PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Update and install basic dependencies
RUN apt-get update && apt-get install -y \
    python3.11 \
    python3.11-dev \
    python3-pip \
    git \
    wget \
    cmake \
    build-essential \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Make python3.11 the default
RUN update-alternatives --install /usr/bin/python python /usr/bin/python3.11 1 \
    && update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1

# Upgrade pip
RUN python -m pip install --upgrade pip

# Install PyTorch with CUDA 12.1 support
RUN pip install torch==2.5.0 torchvision==0.20.0 torchaudio==2.5.0 --index-url https://download.pytorch.org/whl/cu121

# Copy SLAM3R source code
COPY . /app/

# Install SLAM3R dependencies
RUN pip install -r requirements.txt

# Install optional dependencies including XFormers
RUN pip install -r requirements_optional.txt
RUN pip install xformers==0.0.28.post2

# Try to compile CUDA kernels for RoPE (optional, may fail)
WORKDIR /app/slam3r/pos_embed/curope/
RUN python setup.py build_ext --inplace || true
WORKDIR /app

# Expose the port for Gradio
EXPOSE 7862

# Set the entrypoint to run the Gradio app
CMD ["python", "app.py", "--server_port", "7862", "--local_network"]