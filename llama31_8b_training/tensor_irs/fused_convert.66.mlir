nv_tensor_ir.graph @fused_convert_66_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,2,8192,128)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1,2,8192,128)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(2,8192,8,128)">,
  %arg3: !nv_tensor_ir.tensor<i1, "(128)">,
  %arg4: !nv_tensor_ir.tensor<si32, "(2)">
) -> (!nv_tensor_ir.tensor<bf16, "(2,8192,8,128)">) {
  %convert_element_type_3359_3 = convert %arg2 : <bf16, "(2,8192,8,128)"> -> <f32, "(2,8192,8,128)">
  %bitcast_1599_22 = reshape %arg1 : <f32, "(1,2,8192,128)"> -> <f32, "(2,8192,128)">
  %mul_5952_9_reshape = reshape %bitcast_1599_22 : <f32, "(2,8192,128)"> -> <f32, "(2,8192,1,128)">
  %mul_5952_9 = broadcast %mul_5952_9_reshape : <f32, "(2,8192,1,128)"> -> <f32, "(2,8192,8,128)">
  %mul_5953_3 = mul %convert_element_type_3359_3, %mul_5952_9 : <f32, "(2,8192,8,128)">
  %reshape_7639_66_reshape = reshape %arg3 : <i1, "(128)"> -> <i1, "(1,1,1,128)">
  %reshape_7639_66 = broadcast %reshape_7639_66_reshape : <i1, "(1,1,1,128)"> -> <i1, "(2,8192,8,128)">
  %slice_830_3 = slice %arg2 starts = [0, 0, 0, 1] limits = [2, 8192, 8, 128] strides = [1, 1, 1, 1] : <bf16, "(2,8192,8,128)"> -> <bf16, "(2,8192,8,127)">
  %slice_831_1 = slice %arg2 starts = [0, 0, 0, 0] limits = [2, 8192, 8, 1] strides = [1, 1, 1, 1] : <bf16, "(2,8192,8,128)"> -> <bf16, "(2,8192,8,1)">
  %concatenate_381_3 = concatenate %slice_830_3, %slice_831_1 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(2,8192,8,127)">, !nv_tensor_ir.tensor<bf16, "(2,8192,8,1)">) -> !nv_tensor_ir.tensor<bf16, "(2,8192,8,128)">
  %slice_832_1 = slice %arg2 starts = [0, 0, 0, 127] limits = [2, 8192, 8, 128] strides = [1, 1, 1, 1] : <bf16, "(2,8192,8,128)"> -> <bf16, "(2,8192,8,1)">
  %slice_833_1 = slice %arg2 starts = [0, 0, 0, 0] limits = [2, 8192, 8, 127] strides = [1, 1, 1, 1] : <bf16, "(2,8192,8,128)"> -> <bf16, "(2,8192,8,127)">
  %concatenate_382_3 = concatenate %slice_832_1, %slice_833_1 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(2,8192,8,1)">, !nv_tensor_ir.tensor<bf16, "(2,8192,8,127)">) -> !nv_tensor_ir.tensor<bf16, "(2,8192,8,128)">
  %select_n_2688_3 = binary_select %reshape_7639_66, %concatenate_381_3, %concatenate_382_3 : <bf16, "(2,8192,8,128)">
  %convert_element_type_3364_5 = convert %select_n_2688_3 : <bf16, "(2,8192,8,128)"> -> <f32, "(2,8192,8,128)">
  %bitcast_1600_28 = reshape %arg0 : <f32, "(1,2,8192,128)"> -> <f32, "(2,8192,128)">
  %mul_5957_11_reshape = reshape %bitcast_1600_28 : <f32, "(2,8192,128)"> -> <f32, "(2,8192,1,128)">
  %mul_5957_11 = broadcast %mul_5957_11_reshape : <f32, "(2,8192,1,128)"> -> <f32, "(2,8192,8,128)">
  %mul_5958_5 = mul %convert_element_type_3364_5, %mul_5957_11 : <f32, "(2,8192,8,128)">
  %broadcast_in_dim_657_5_reshape = reshape %arg4 : <si32, "(2)"> -> <si32, "(1,2)">
  %broadcast_in_dim_657_5 = broadcast %broadcast_in_dim_657_5_reshape : <si32, "(1,2)"> -> <si32, "(64,2)">
  %bitcast_1602_5 = reshape %broadcast_in_dim_657_5 : <si32, "(64,2)"> -> <si32, "(128)">
  %convert_element_type_3366_5 = convert %bitcast_1602_5 : <si32, "(128)"> -> <f32, "(128)">
  %mul_5961_4_reshape = reshape %convert_element_type_3366_5 : <f32, "(128)"> -> <f32, "(1,1,1,128)">
  %mul_5961_4 = broadcast %mul_5961_4_reshape : <f32, "(1,1,1,128)"> -> <f32, "(2,8192,8,128)">
  %mul_5966_3 = mul %mul_5958_5, %mul_5961_4 : <f32, "(2,8192,8,128)">
  %add_2970_1 = add %mul_5953_3, %mul_5966_3 : <f32, "(2,8192,8,128)">
  %convert_element_type_3367_1 = convert %add_2970_1 : <f32, "(2,8192,8,128)"> -> <bf16, "(2,8192,8,128)">
  results %convert_element_type_3367_1 : !nv_tensor_ir.tensor<bf16, "(2,8192,8,128)">
}