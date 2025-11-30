nv_tensor_ir.graph @fused_transpose_95_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,11,128)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,11,16,256)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1,11,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(8,256,11,2)">) {
  %convert_50_30 = convert %arg1 : <bf16, "(1,11,16,256)"> -> <f32, "(1,11,16,256)">
  %slice_17_15 = slice %convert_50_30 starts = [0, 0, 0, 0] limits = [1, 11, 16, 128] strides = [1, 1, 1, 1] : <f32, "(1,11,16,256)"> -> <f32, "(1,11,16,128)">
  %bitcast_145_882 = reshape %arg2 : <f32, "(1,11,128)"> -> <f32, "(11,128)">
  %broadcast_874_481_reshape = reshape %bitcast_145_882 : <f32, "(11,128)"> -> <f32, "(1,11,1,128)">
  %broadcast_874_481 = broadcast %broadcast_874_481_reshape : <f32, "(1,11,1,128)"> -> <f32, "(1,11,16,128)">
  %multiply_875_5 = mul %slice_17_15, %broadcast_874_481 : <f32, "(1,11,16,128)">
  %slice_19_15 = slice %convert_50_30 starts = [0, 0, 0, 128] limits = [1, 11, 16, 256] strides = [1, 1, 1, 1] : <f32, "(1,11,16,256)"> -> <f32, "(1,11,16,128)">
  %bitcast_146_1042 = reshape %arg0 : <f32, "(1,11,128)"> -> <f32, "(11,128)">
  %broadcast_879_641_reshape = reshape %bitcast_146_1042 : <f32, "(11,128)"> -> <f32, "(1,11,1,128)">
  %broadcast_879_641 = broadcast %broadcast_879_641_reshape : <f32, "(1,11,1,128)"> -> <f32, "(1,11,16,128)">
  %multiply_880_7 = mul %slice_19_15, %broadcast_879_641 : <f32, "(1,11,16,128)">
  %subtract_881_5 = sub %multiply_875_5, %multiply_880_7 : <f32, "(1,11,16,128)">
  %convert_1132_3 = convert %subtract_881_5 : <f32, "(1,11,16,128)"> -> <bf16, "(1,11,16,128)">
  %multiply_886_5 = mul %slice_19_15, %broadcast_874_481 : <f32, "(1,11,16,128)">
  %multiply_891_7 = mul %slice_17_15, %broadcast_879_641 : <f32, "(1,11,16,128)">
  %add_892_5 = add %multiply_886_5, %multiply_891_7 : <f32, "(1,11,16,128)">
  %convert_1133_3 = convert %add_892_5 : <f32, "(1,11,16,128)"> -> <bf16, "(1,11,16,128)">
  %concatenate_95_1 = concatenate %convert_1132_3, %convert_1133_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,11,16,128)">, !nv_tensor_ir.tensor<bf16, "(1,11,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(1,11,16,256)">
  %constant_696_2_scalar = constant 0.0625 : bf16
  %constant_696_2 = splat %constant_696_2_scalar : <bf16, "(1)">
  %broadcast_697_144_reshape = reshape %constant_696_2 : <bf16, "(1)"> -> <bf16, "(1,1,1,1)">
  %broadcast_697_144 = broadcast %broadcast_697_144_reshape : <bf16, "(1,1,1,1)"> -> <bf16, "(1,11,16,256)">
  %multiply_895_3 = mul %concatenate_95_1, %broadcast_697_144 : <bf16, "(1,11,16,256)">
  %bitcast_5039_1 = reshape %multiply_895_3 : <bf16, "(1,11,16,256)"> -> <bf16, "(11,8,2,256)">
  %transpose_1155_1 = transpose %bitcast_5039_1 permutation = [1, 3, 0, 2] : <bf16, "(11,8,2,256)"> -> <bf16, "(8,256,11,2)">
  results %transpose_1155_1 : !nv_tensor_ir.tensor<bf16, "(8,256,11,2)">
}