
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.169 -> p0
    # param_1.169 -> p1
    # param_2.122 -> p2
    slice_14_1 = nv_tensor_ir.slice(output.type, p2, starts=[0, 0, 0, 0], limits=[16, 8192, 16, 64], strides=[1, 1, 1, 1])
    bitcast_5_18 = p1
    broadcast_368_9 = nv_tensor_ir.broadcast(output.type, bitcast_5_18)
    multiply_253_3 = nv_tensor_ir.mul(slice_14_1, broadcast_368_9)
    slice_15_1 = nv_tensor_ir.slice(output.type, p2, starts=[0, 0, 0, 64], limits=[16, 8192, 16, 128], strides=[1, 1, 1, 1])
    bitcast_6_26 = p0
    broadcast_370_13 = nv_tensor_ir.broadcast(output.type, bitcast_6_26)
    multiply_254_5 = nv_tensor_ir.mul(slice_15_1, broadcast_370_13)
    subtract_7_3 = nv_tensor_ir.sub(multiply_253_3, multiply_254_5)
    multiply_255_3 = nv_tensor_ir.mul(slice_15_1, broadcast_368_9)
    multiply_256_5 = nv_tensor_ir.mul(slice_14_1, broadcast_370_13)
    add_51_3 = nv_tensor_ir.add(multiply_255_3, multiply_256_5)
    concatenate_7_1 = nv_tensor_ir.concatenate(output.type, [subtract_7_3, add_51_3], dimension=3)
    return concatenate_7_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((16, 8192, 1, 64), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((16, 8192, 1, 64), dtype=torch.bfloat16, device="cuda")
    p2_gpu = torch.randn((16, 8192, 16, 128), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 16, 128), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
