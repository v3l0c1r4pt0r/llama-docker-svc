FROM nvidia/cuda:13.5.1-tensorrt-devel-ubuntu26.04

RUN apt update && apt install -y git build-essential cmake

RUN git clone https://github.com/ggml-org/llama.cpp.git

RUN mkdir /llama.cpp/build
WORKDIR /llama.cpp/build

RUN cmake .. -DLLAMA_BUILD_TESTS=Off -DCMAKE_CUDA_ARCHITECTURES="75;120" -DGGML_CUDA=ON
RUN make -j127
RUN make install

#RUN find / -name libcuda.so.1 && false
RUN LD_LIBRARY_PATH=/usr/local/bin:/usr/local/lib:/usr/local/cuda-13.5/compat llama-server --list-devices
ENV LD_LIBRARY_PATH=/usr/local/lib

ENTRYPOINT ["/usr/local/bin/llama-server"]
