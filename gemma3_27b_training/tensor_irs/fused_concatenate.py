
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, output: torch.Tensor):
    # param_0.193 -> p0
    # param_1.181 -> p1
    # param_2.134 -> p2
    # param_3.67 -> p3
    bitcast_4_9 = p3
    broadcast_360_9 = nv_tensor_ir.broadcast(output.type, bitcast_4_9)
    multiply_244_6 = nv_tensor_ir.mul(p2, broadcast_360_9)
    slice_12_3 = nv_tensor_ir.slice(output.type, multiply_244_6, starts=[0, 0, 0, 0], limits=[16, 8192, 32, 64], strides=[1, 1, 1, 1])
    bitcast_5_10 = p1
    broadcast_361_9 = nv_tensor_ir.broadcast(output.type, bitcast_5_10)
    multiply_245_3 = nv_tensor_ir.mul(slice_12_3, broadcast_361_9)
    slice_13_3 = nv_tensor_ir.slice(output.type, multiply_244_6, starts=[0, 0, 0, 64], limits=[16, 8192, 32, 128], strides=[1, 1, 1, 1])
    bitcast_6_14 = p0
    broadcast_362_13 = nv_tensor_ir.broadcast(output.type, bitcast_6_14)
    multiply_246_5 = nv_tensor_ir.mul(slice_13_3, broadcast_362_13)
    subtract_6_3 = nv_tensor_ir.sub(multiply_245_3, multiply_246_5)
    multiply_247_3 = nv_tensor_ir.mul(slice_13_3, broadcast_361_9)
    multiply_248_5 = nv_tensor_ir.mul(slice_12_3, broadcast_362_13)
    add_49_3 = nv_tensor_ir.add(multiply_247_3, multiply_248_5)
    concatenate_6_1 = nv_tensor_ir.concatenate(output.type, [subtract_6_3, add_49_3], dimension=3)
    constant_114_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_363_1 = nv_tensor_ir.broadcast(output.type, constant_114_1)
    multiply_249_1 = nv_tensor_ir.mul(concatenate_6_1, broadcast_363_1)
    return multiply_249_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((16, 8192, 1, 64), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((16, 8192, 1, 64), dtype=torch.bfloat16, device="cuda")
    p2_gpu = torch.randn((16, 8192, 32, 128), dtype=torch.bfloat16, device="cuda")
    p3_gpu = torch.randn((1, 128), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 32, 128), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu, p3_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, p3_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
