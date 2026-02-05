FROM pytorch/pytorch:2.8.0-cuda12.6-cudnn9-devel
WORKDIR /app

# Install Requirements
RUN conda install ffmpeg
COPY docker_requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
RUN python -m ipykernel install --user --name pytorch280 --display-name "Camel6000 (2.8.0)"

RUN apt-get update
RUN apt-get install -y git curl neovim unzip libglib2.0-0

WORKDIR /workspace

