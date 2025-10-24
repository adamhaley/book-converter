FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget \
    xz-utils \
    python3 \
    python3-pip \
    pandoc \
    ca-certificates \
    libegl1 \
    libopengl0 \
    libxcomposite1 \
    libxrandr2 \
    libxdamage1 \
    libfontconfig1 \
    libxkbcommon-x11-0 \
    libxcb-cursor0 \
    && rm -rf /var/lib/apt/lists/*

# Install Calibre CLI
RUN wget -nv -O- https://download.calibre-ebook.com/linux-installer.sh | sh /dev/stdin

# Fix library path
RUN echo "/opt/calibre/lib" > /etc/ld.so.conf.d/calibre.conf && ldconfig

# Add Calibre to PATH
ENV PATH="/opt/calibre/bin:${PATH}"

# Python libraries for EPUB post-processing
RUN pip install --no-cache-dir beautifulsoup4 ebooklib lxml

# Default working dir
WORKDIR /data

# Simple test on container start
CMD ["bash", "-c", "ebook-convert --version && echo && pandoc --version"]

