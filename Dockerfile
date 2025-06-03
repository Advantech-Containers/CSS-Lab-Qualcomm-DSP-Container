FROM ubuntu:22.04

WORKDIR /workspace
RUN mkdir -p /workspace && chown -R root:root /workspace
COPY ./SDK /workspace
COPY ./SDK/lib /lib
RUN chmod +x /workspace/check.sh
RUN echo 'export ADSP_LIBRARY_PATH=/workspace/lib' >> /etc/bash.bashrc
RUN echo 'export LD_LIBRARY_PATH=/workspace/lib' >> /etc/bash.bashrc
ENV ADSP_LIBRARY_PATH=/workspace/lib
ENV LD_LIBRARY_PATH=/workspace/lib

RUN apt-get update && apt-get install python-is-python3 python3-pip -y
RUN pip install ai-edge-litert pillow numpy

RUN chmod -R 755 /workspace

CMD ["/bin/bash"]