# CSS-Lab-Qualcomm-DSP-Container

**Version:** 1.0
**Release Date:** May 2025  
**Copyright:** © 2025 Advantech Corporation. All rights reserved.

## Overview

The CSS-Lab-Qualcomm-DSP-Container provides a comprehensive environment for building and deploying AI applications on Qualcomm DSP hardware. This container features full hardware acceleration support, optimized AI frameworks, and industrial-grade reliability.

### Key Features

- **Complete AI Framework Stack:** QNN SDK(QNN, SNPE), LiteRT
- **Edge AI Capabilities:** Support for computer vision, object detection


## Hardware Specifications

| Component       | Specification      |
|-----------------|--------------------|
| Target Hardware | ADVANTECH AOM-2721 |
| SoC             | Qualcomm QCS6490   |
| GPU             | Adreno™ 643        |
| DSP             | Hexagon™ 770       |
| Memory          | 8GB LPDDR5         |


## Software Components

| Component | Version | Description |
|-----------|---------|-------------|
| LiteRT    | 1.2.0   | GPU/DSP acceleration require QNN TFLite Delegate Library |
| SNPE      | 2.31.0  |             |
| QNN       | 2.31.0  |             |


## Supported AI Capabilities

### Vision Models

| Model Family   | Versions | Quantization Support |
|----------------|----------|----------------------|
| YOLO           | Testing  | INT8                 |
| Classification | ResNet 50, MobileNet V2, Inception V3 | INT8 |


## Supported AI Model Formats

| Runtime | Format  | Support Level    | Compatible Versions | Notes |
|---------|---------|------------------|---------------------|-------|
| QNN     | .so     | CNN Model        | 1.2.0               |       |
| SNPE    | .dlc    | CNN Model        | 2.31.0 above        |       |
| LiteRT  | .tflite | CNN Model, YOLO  | 2.31.0 above        |       |

## Hardware Acceleration Support

| Accelerator | Support Level | Compatible Libraries | Notes       |
|-------------|---------------|----------------------|-------------|
| GPU         |  FP32         | QNN, SNPE, LiteRT    |             |
| DSP         |  INT8         | QNN, SNPE, LiteRT    |             |


### Precision Support

| Precision  | Support Level | Notes |
|------------|---------------|-------|
| FP32       | CPU, GPU      | Baseline precision, highest accuracy  |
| INT8       | CPU, DSP      | Faster inference time, lower accuracy |



## Quick Start Guide

### Installation

```bash
# Clone the repository
git clone https://github.com/Advantech-EdgeSync-Containers/advantech-xchip-ai.git
cd CSSLab-Qualcomm-DSP-Container

# Make the build script executable
chmod +x build.sh

# Launch the container
./build.sh

# Verifying AI Accelerator and Software Stack Inside Docker Container
./verify.sh
```
#### Outputs

For QNN Runtime
```
# *********** Results Summary ***********
# Backend = GPU
# {
#   Backend Hardware  : Supported
#   Backend Libraries : Found
#   Library Version   : OpenCL 3.0 Adreno(TM) 643
#   Core Version      : Adreno(TM) 642
#   Unit Test         : Passed
# }
# Backend = DSP
# {
#   Backend Hardware  : Supported
#   Backend Libraries : Found
#   Library Version   : Not Found
#   Core Version      : Hexagon Architecture V68
#   Unit Test         : Passed
# }

```

For SNPE Runtime
```
# ...
# Unit Test on the runtime GPU: Passed.
# ...
# Unit Test on the runtime DSP: Passed.
# ...
```

For LiteRT Runtime
```
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:42:dummy call to rpcmem_deinit, rpcmem APIs will be used from libxdsprpc
QNN TFLiteDelagate loaded
```
### Inference on device
QNN: `./QNN_Inception_v3.sh`
```
qnn-net-run pid:129
qnn-net-run build version: v2.31.0.250130151446_114721
Processing inference input(s):
./images/chairs.raw
./images/notice_sign.raw
./images/plastic_cup.raw
./images/trash_bin.raw
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:38:dummy call to rpcmem_init, rpcmem APIs will be used from libxdsprpc
Composing Graphs
Finalizing Graphs
Executing Graphs
Finished Executing Graphs
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:42:dummy call to rpcmem_deinit, rpcmem APIs will be used from libxdsprpc

Classification results
./images/chairs.raw      0.265625 832 studio couch
./images/notice_sign.raw 0.160156 459 brass
./images/plastic_cup.raw 0.988281 648 measuring cup
./images/trash_bin.raw   0.789062 413 ashcan
```

SNPE: `./SNPE_Inception_v3.sh `
```
-------------------------------------------------------------------------------
Model String: N/A
SNPE v2.31.0.250130151446_114721
-------------------------------------------------------------------------------

Processing graph : Inception_v3
Processing DNN input(s):
./images/chairs.raw
Processing DNN input(s):
./images/notice_sign.raw
Processing DNN input(s):
./images/plastic_cup.raw
Processing DNN input(s):
./images/trash_bin.raw
Successfully executed graph Inception_v3

Classification results
./images/chairs.raw      0.265625 832 studio couch
./images/notice_sign.raw 0.160156 459 brass
./images/plastic_cup.raw 0.988281 648 measuring cup
./images/trash_bin.raw   0.789062 413 ashcan
```

LiteRT: `./LiteRT_ResNet_50.sh`
```
QNN TFLiteDelagate loaded
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:38:dummy call to rpcmem_init, rpcmem APIs will be used from libxdsprpc
Inferencing images/cup.jpg...
Top-5 cagetory
        1.neck brace: 4.97
        2.can opener: 4.91
        3.microwave: 4.03
        4.spatula: 4.01
        5.clog: 4.01
Inferencing images/chairs.jpg...
Top-5 cagetory
        1.studio couch: 4.97
        2.folding chair: 4.43
        3.rocking chair: 3.77
        4.pedestal: 3.37
        5.toilet tissue: 3.34
Inferencing images/notice_sign.jpg...
Top-5 cagetory
        1.toilet tissue: 4.59
        2.switch: 4.22
        3.paper towel: 4.14
        4.hamper: 3.69
        5.microwave: 3.61
Inferencing images/plastic_cup.jpg...
Top-5 cagetory
        1.theater curtain: 3.71
        2.wall clock: 3.50
        3.corkscrew: 3.10
        4.window shade: 3.10
        5.can opener: 3.07
Inferencing images/trash_bin.jpg...
Top-5 cagetory
        1.binder: 3.82
        2.fire screen: 3.82
        3.envelope: 3.79
        4.ballpoint: 2.80
        5.web site: 2.78
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:42:dummy call to rpcmem_deinit, rpcmem APIs will be used from libxdsprpc
```

LiteRT: `./LiteRT_MobileNet_V2.sh`
```
QNN TFLiteDelagate loaded
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:38:dummy call to rpcmem_init, rpcmem APIs will be used from libxdsprpc
models/MobileNet_V2.tflite
Inferencing images/cup.jpg...
Top-5 cagetory
        1.mixing bowl: 3.99
        2.cup: 3.99
        3.water jug: 3.99
        4.pitcher: 3.99
        5.coffee mug: 3.99
Inferencing images/chairs.jpg...
Top-5 cagetory
        1.studio couch: 3.99
        2.rocking chair: 3.66
        3.barber chair: 3.39
        4.buckle: 3.29
        5.folding chair: 3.26
Inferencing images/notice_sign.jpg...
Top-5 cagetory
        1.doormat: 3.99
        2.wool: 3.99
        3.brass: 3.99
        4.face powder: 3.70
        5.mitten: 3.51
Inferencing images/plastic_cup.jpg...
Top-5 cagetory
        1.vase: 3.99
        2.cup: 3.99
        3.eggnog: 3.99
        4.beaker: 3.99
        5.measuring cup: 3.99
Inferencing images/trash_bin.jpg...
Top-5 cagetory
        1.ashcan: 3.99
        2.cocktail shaker: 3.99
        3.soap dispenser: 3.99
        4.vase: 3.99
        5.bucket: 3.99
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:42:dummy call to rpcmem_deinit, rpcmem APIs will be used from libxdsprpc
```

LiteRT: `./LiteRT_Yolov7.sh`
```
QNN TFLiteDelagate loaded
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:38:dummy call to rpcmem_init, rpcmem APIs will be used from libxdsprpc
[2] WARNING: no properties registered for q::Add_flat
models/yolov7.tflite
Inferencing horses.jpg...
horse 0.96
horse 0.95
horse 0.77
horse 0.62
horse 0.56
/prj/qct/webtech_scratch20/mlg_user_admin/qaisw_source_repo/rel/2.31.0/release/snpe_src/avante-tools/prebuilt/dsp/hexagon-sdk-4.2.0/ipc/fastrpc/rpcmem/src/rpcmem_android.c:42:dummy call to rpcmem_deinit, rpcmem APIs will be used from libxdsprpc
```

### Model Optimization Workflows

For optimal performance, follow these recommended model conversion paths:

#### PyTorch Models

```
PyTorch → ONNX → TensorFlow → LiteRT
```

#### TensorFlow Models
```
TensorFlow → SavedModel → QNN(.cpp, .bin) → QNN Model Library(.so)
```

```
TensorFlow → SavedModel → SNPE(.dlc)
```

```
TensorFlow → LiteRT
```


## Best Practices

### Precision Selection
- Quantize to INT8 for DSP accleration.


## Known Limitations

1. **LiteRT Runtime**: Limited DSP acceleration for complex operators.
2. Fixing the models' batch size is required for DSP accleration before model conversion stage.



Copyright © 2025 Advantech Corporation. All rights reserved.
