nv_tensor_ir.graph @fused_slice_clone(
  %arg0: !nv_tensor_ir.tensor<ui32, "(2)">,
  %arg1: !nv_tensor_ir.tensor<ui32, "(2)">
) -> (!nv_tensor_ir.tensor<ui32, "(1,2)">) {
  %bitcast_2194_3 = reshape %arg1 : <ui32, "(2)"> -> <ui32, "(2,1)">
  %bitcast_2195_3 = reshape %arg0 : <ui32, "(2)"> -> <ui32, "(2,1)">
  %concatenate_293_3 = concatenate %bitcast_2194_3, %bitcast_2195_3 dimension = 1 : (!nv_tensor_ir.tensor<ui32, "(2,1)">, !nv_tensor_ir.tensor<ui32, "(2,1)">) -> !nv_tensor_ir.tensor<ui32, "(2,2)">
  %slice_1188_1 = slice %concatenate_293_3 starts = [0, 0] limits = [1, 2] strides = [1, 1] : <ui32, "(2,2)"> -> <ui32, "(1,2)">
  results %slice_1188_1 : !nv_tensor_ir.tensor<ui32, "(1,2)">
}