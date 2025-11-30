
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, p4: torch.Tensor, output: torch.Tensor):
    # param_0.2177 -> p0
    # param_1.2520 -> p1
    # param_2.1370 -> p2
    # param_3.969 -> p3
    # param_4.612 -> p4
    bitcast_695_32 = p4
    convert_232_32 = nv_tensor_ir.convert(output.type, bitcast_695_32)
    bitcast_42_23 = p3
    broadcast_111_23 = nv_tensor_ir.broadcast(output.type, bitcast_42_23)
    multiply_47_15 = nv_tensor_ir.mul(convert_232_32, broadcast_111_23)
    convert_38_13 = nv_tensor_ir.convert(output.type, multiply_47_15)
    bitcast_43_19 = p2
    broadcast_115_19 = nv_tensor_ir.broadcast(output.type, bitcast_43_19)
    multiply_48_11 = nv_tensor_ir.mul(convert_38_13, broadcast_115_19)
    slice_6_5 = nv_tensor_ir.slice(output.type, multiply_48_11, starts=[0, 0, 0, 0], limits=[16, 8192, 16, 64], strides=[1, 1, 1, 1])
    bitcast_37_36 = p1
    broadcast_127_19 = nv_tensor_ir.broadcast(output.type, bitcast_37_36)
    multiply_50_5 = nv_tensor_ir.mul(slice_6_5, broadcast_127_19)
    slice_7_5 = nv_tensor_ir.slice(output.type, multiply_48_11, starts=[0, 0, 0, 64], limits=[16, 8192, 16, 128], strides=[1, 1, 1, 1])
    bitcast_38_44 = p0
    broadcast_131_23 = nv_tensor_ir.broadcast(output.type, bitcast_38_44)
    multiply_51_7 = nv_tensor_ir.mul(slice_7_5, broadcast_131_23)
    subtract_3_5 = nv_tensor_ir.sub(multiply_50_5, multiply_51_7)
    multiply_52_5 = nv_tensor_ir.mul(slice_7_5, broadcast_127_19)
    multiply_53_7 = nv_tensor_ir.mul(slice_6_5, broadcast_131_23)
    add_16_5 = nv_tensor_ir.add(multiply_52_5, multiply_53_7)
    concatenate_3_3 = nv_tensor_ir.concatenate(output.type, [subtract_3_5, add_16_5], dimension=3)
    return concatenate_3_3


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192, 64), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((1, 16, 8192, 64), dtype=torch.bfloat16, device="cuda")
    p2_gpu = torch.randn((1, 128), dtype=torch.bfloat16, device="cuda")
    p3_gpu = torch.randn((1, 16, 8192, 16), dtype=torch.float32, device="cuda")
    p4_gpu = torch.randn((131072, 2048), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 16, 128), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
