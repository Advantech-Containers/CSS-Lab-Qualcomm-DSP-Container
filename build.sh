docker pull harbor.edgesync.cloud/nycu-css-lab/qualcomm-dsp-container

docker run -it -d \
--device /dev/dri/card0 \
--device /dev/dri/renderD128 \
--device /dev/kgsl-3d0 \
--device /dev/dma_heap/system \
--device /dev/fastrpc-cdsp \
--device /dev/fastrpc-cdsp-secure \
--device /dev/fastrpc-adsp-secure \
-v /usr/lib/libCB.so:/usr/lib/libCB.so \
-v /usr/lib/libOpenCL.so:/usr/lib/libOpenCL.so \
-v /usr/lib/libOpenCL_adreno.so:/usr/lib/libOpenCL_adreno.so \
-v /usr/lib/libcdsprpc.so:/usr/lib/libcdsprpc.so \
-v /usr/lib/libdmabufheap.so.0:/usr/lib/libdmabufheap.so.0 \
-v /usr/lib/libglib-2.0.so.0:/usr/lib/libglib-2.0.so.0 \
-v /usr/lib/libgsl.so:/usr/lib/libgsl.so \
-v /usr/lib/libgthread-2.0.so.0:/usr/lib/libgthread-2.0.so.0 \
-v /usr/lib/libllvm-qcom.so:/usr/lib/libllvm-qcom.so \
-v /usr/lib/libpcre.so.1:/usr/lib/libpcre.so.1 \
-v /usr/lib/libvmmem.so.0:/usr/lib/libvmmem.so.0 \
-v /usr/lib/libatomic.so.1:/usr/lib/libatomic.so.1 \
-v /usr/lib/libadsprpc.so:/usr/lib/libadsprpc.so \
-v /usr/lib/libpropertyvault.so.0:/usr/lib/libpropertyvault.so.0 \
-v /usr/lib/libadreno_utils.so:/usr/lib/libadreno_utils.so \
-v /usr/lib/dsp/:/usr/lib/dsp/ \
-v /lib/librt.so.1:/lib/librt.so.1 \
-h nycu-css-lab-qualcomm-dsp \
--name nycu-css-lab-qualcomm-dsp harbor.edgesync.cloud/nycu-css-lab/qualcomm-dsp-container

docker exec -it nycu-css-lab-qualcomm-dsp bash
