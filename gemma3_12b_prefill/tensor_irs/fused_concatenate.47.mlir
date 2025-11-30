nv_tensor_ir.graph @fused_concatenate_47_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,11,128)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,1,11,8,256)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1,11,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,11,8,256)">) {
  %bitcast_143_29 = reshape %arg1 : <bf16, "(1,1,11,8,256)"> -> <bf16, "(1,11,8,256)">
  %convert_1188_29 = convert %bitcast_143_29 : <bf16, "(1,11,8,256)"> -> <f32, "(1,11,8,256)">
  %slice_13_15 = slice %convert_1188_29 starts = [0, 0, 0, 0] limits = [1, 11, 8, 128] strides = [1, 1, 1, 1] : <f32, "(1,11,8,256)"> -> <f32, "(1,11,8,128)">
  %bitcast_145_720 = reshape %arg2 : <f32, "(1,11,128)"> -> <f32, "(11,128)">
  %broadcast_920_399_reshape = reshape %bitcast_145_720 : <f32, "(11,128)"> -> <f32, "(1,11,1,128)">
  %broadcast_920_399 = broadcast %broadcast_920_399_reshape : <f32, "(1,11,1,128)"> -> <f32, "(1,11,8,128)">
  %multiply_921_7 = mul %slice_13_15, %broadcast_920_399 : <f32, "(1,11,8,128)">
  %slice_15_11 = slice %convert_1188_29 starts = [0, 0, 0, 128] limits = [1, 11, 8, 256] strides = [1, 1, 1, 1] : <f32, "(1,11,8,256)"> -> <f32, "(1,11,8,128)">
  %bitcast_146_880 = reshape %arg0 : <f32, "(1,11,128)"> -> <f32, "(11,128)">
  %broadcast_925_399_reshape = reshape %bitcast_146_880 : <f32, "(11,128)"> -> <f32, "(1,11,1,128)">
  %broadcast_925_399 = broadcast %broadcast_925_399_reshape : <f32, "(1,11,1,128)"> -> <f32, "(1,11,8,128)">
  %multiply_926_5 = mul %slice_15_11, %broadcast_925_399 : <f32, "(1,11,8,128)">
  %subtract_927_5 = sub %multiply_921_7, %multiply_926_5 : <f32, "(1,11,8,128)">
  %convert_1134_3 = convert %subtract_927_5 : <f32, "(1,11,8,128)"> -> <bf16, "(1,11,8,128)">
  %multiply_932_5 = mul %slice_15_11, %broadcast_920_399 : <f32, "(1,11,8,128)">
  %multiply_937_7 = mul %slice_13_15, %broadcast_925_399 : <f32, "(1,11,8,128)">
  %add_938_5 = add %multiply_932_5, %multiply_937_7 : <f32, "(1,11,8,128)">
  %convert_1135_3 = convert %add_938_5 : <f32, "(1,11,8,128)"> -> <bf16, "(1,11,8,128)">
  %concatenate_96_1 = concatenate %convert_1134_3, %convert_1135_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,11,8,128)">, !nv_tensor_ir.tensor<bf16, "(1,11,8,128)">) -> !nv_tensor_ir.tensor<bf16, "(1,11,8,256)">
  results %concatenate_96_1 : !nv_tensor_ir.tensor<bf16, "(1,11,8,256)">
}