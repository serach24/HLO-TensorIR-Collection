nv_tensor_ir.graph @fused_multiply_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(4096)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1,2,8192)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(2,8192,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(2,8192,4096)">) {
  %convert_element_type_1871_16 = convert %arg2 : <bf16, "(2,8192,4096)"> -> <f32, "(2,8192,4096)">
  %bitcast_495_13 = reshape %arg1 : <f32, "(1,2,8192)"> -> <f32, "(2,8192)">
  %mul_2896_13_reshape = reshape %bitcast_495_13 : <f32, "(2,8192)"> -> <f32, "(2,8192,1)">
  %mul_2896_13 = broadcast %mul_2896_13_reshape : <f32, "(2,8192,1)"> -> <f32, "(2,8192,4096)">
  %mul_2897_5 = mul %convert_element_type_1871_16, %mul_2896_13 : <f32, "(2,8192,4096)">
  %convert_element_type_1872_3 = convert %mul_2897_5 : <f32, "(2,8192,4096)"> -> <bf16, "(2,8192,4096)">
  %mul_2900_1_reshape = reshape %arg0 : <bf16, "(4096)"> -> <bf16, "(1,1,4096)">
  %mul_2900_1 = broadcast %mul_2900_1_reshape : <bf16, "(1,1,4096)"> -> <bf16, "(2,8192,4096)">
  %mul_2901_1 = mul %convert_element_type_1872_3, %mul_2900_1 : <bf16, "(2,8192,4096)">
  results %mul_2901_1 : !nv_tensor_ir.tensor<bf16, "(2,8192,4096)">
}