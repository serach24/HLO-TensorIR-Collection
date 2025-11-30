"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(524288,64,64,1)"}, {nv_tensor_ir.stride = "(524288,64,64,1)"}, {nv_tensor_ir.stride = "(16777216,2048,128,1)"}], function_type = (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, res_attrs = [{nv_tensor_ir.stride = "(16777216,2048,128,1)"}], sym_name = "kernel_generated_kernel_2"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, %arg1: !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, %arg2: !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">):
    %0 = "nv_tensor_ir.slice"(%arg2) <{limits = array<i64: 16, 8192, 16, 64>, starts = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %1 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %2 = "nv_tensor_ir.mul"(%0, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %3 = "nv_tensor_ir.slice"(%arg2) <{limits = array<i64: 16, 8192, 16, 128>, starts = array<i64: 0, 0, 0, 64>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %4 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %5 = "nv_tensor_ir.mul"(%3, %4) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %6 = "nv_tensor_ir.sub"(%2, %5) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %7 = "nv_tensor_ir.mul"(%3, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %8 = "nv_tensor_ir.mul"(%0, %4) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %9 = "nv_tensor_ir.add"(%7, %8) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %10 = "nv_tensor_ir.concatenate"(%6, %9) <{dimension = 3 : i64}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    "nv_tensor_ir.results"(%10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
