nv_tensor_ir.graph @fused_convert_34_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,2,8192,128)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(128)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1,2,8192,128)">,
  %arg3: !nv_tensor_ir.tensor<bf16, "(2,8192,32,128)">,
  %arg4: !nv_tensor_ir.tensor<i1, "(128)">
) -> (!nv_tensor_ir.tensor<bf16, "(2,8192,32,128)">) {
  %convert_element_type_1891_1 = convert %arg3 : <bf16, "(2,8192,32,128)"> -> <f32, "(2,8192,32,128)">
  %bitcast_512_12 = reshape %arg0 : <f32, "(1,2,8192,128)"> -> <f32, "(2,8192,128)">
  %mul_2951_11_reshape = reshape %bitcast_512_12 : <f32, "(2,8192,128)"> -> <f32, "(2,8192,1,128)">
  %mul_2951_11 = broadcast %mul_2951_11_reshape : <f32, "(2,8192,1,128)"> -> <f32, "(2,8192,32,128)">
  %mul_2956_5 = mul %convert_element_type_1891_1, %mul_2951_11 : <f32, "(2,8192,32,128)">
  %reshape_7631_128_reshape = reshape %arg4 : <i1, "(128)"> -> <i1, "(1,1,1,128)">
  %reshape_7631_128 = broadcast %reshape_7631_128_reshape : <i1, "(1,1,1,128)"> -> <i1, "(2,8192,32,128)">
  %slice_299_3 = slice %arg3 starts = [0, 0, 0, 1] limits = [2, 8192, 32, 128] strides = [1, 1, 1, 1] : <bf16, "(2,8192,32,128)"> -> <bf16, "(2,8192,32,127)">
  %slice_300_1 = slice %arg3 starts = [0, 0, 0, 0] limits = [2, 8192, 32, 1] strides = [1, 1, 1, 1] : <bf16, "(2,8192,32,128)"> -> <bf16, "(2,8192,32,1)">
  %concatenate_193_3 = concatenate %slice_299_3, %slice_300_1 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(2,8192,32,127)">, !nv_tensor_ir.tensor<bf16, "(2,8192,32,1)">) -> !nv_tensor_ir.tensor<bf16, "(2,8192,32,128)">
  %slice_301_1 = slice %arg3 starts = [0, 0, 0, 127] limits = [2, 8192, 32, 128] strides = [1, 1, 1, 1] : <bf16, "(2,8192,32,128)"> -> <bf16, "(2,8192,32,1)">
  %slice_302_1 = slice %arg3 starts = [0, 0, 0, 0] limits = [2, 8192, 32, 127] strides = [1, 1, 1, 1] : <bf16, "(2,8192,32,128)"> -> <bf16, "(2,8192,32,127)">
  %concatenate_194_3 = concatenate %slice_301_1, %slice_302_1 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(2,8192,32,1)">, !nv_tensor_ir.tensor<bf16, "(2,8192,32,127)">) -> !nv_tensor_ir.tensor<bf16, "(2,8192,32,128)">
  %select_n_1725_3 = binary_select %reshape_7631_128, %concatenate_193_3, %concatenate_194_3 : <bf16, "(2,8192,32,128)">
  %convert_element_type_1898_1 = convert %select_n_1725_3 : <bf16, "(2,8192,32,128)"> -> <f32, "(2,8192,32,128)">
  %bitcast_513_12 = reshape %arg2 : <f32, "(1,2,8192,128)"> -> <f32, "(2,8192,128)">
  %mul_2963_11_reshape = reshape %bitcast_513_12 : <f32, "(2,8192,128)"> -> <f32, "(2,8192,1,128)">
  %mul_2963_11 = broadcast %mul_2963_11_reshape : <f32, "(2,8192,1,128)"> -> <f32, "(2,8192,32,128)">
  %mul_2964_5 = mul %convert_element_type_1898_1, %mul_2963_11 : <f32, "(2,8192,32,128)">
  %mul_2965_8_reshape = reshape %arg1 : <f32, "(128)"> -> <f32, "(1,1,1,128)">
  %mul_2965_8 = broadcast %mul_2965_8_reshape : <f32, "(1,1,1,128)"> -> <f32, "(2,8192,32,128)">
  %mul_2966_3 = mul %mul_2964_5, %mul_2965_8 : <f32, "(2,8192,32,128)">
  %add_2395_3 = add %mul_2956_5, %mul_2966_3 : <f32, "(2,8192,32,128)">
  %convert_element_type_1900_1 = convert %add_2395_3 : <f32, "(2,8192,32,128)"> -> <bf16, "(2,8192,32,128)">
  results %convert_element_type_1900_1 : !nv_tensor_ir.tensor<bf16, "(2,8192,32,128)">
}