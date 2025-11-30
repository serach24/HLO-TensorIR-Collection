
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.2149 -> p0
    # param_1.2499 -> p1
    # param_2.1366 -> p2
    convert_622_21 = nv_tensor_ir.convert(output.type, p2)
    bitcast_124_15 = p1
    broadcast_638_15 = nv_tensor_ir.broadcast(output.type, bitcast_124_15)
    multiply_639_9 = nv_tensor_ir.mul(convert_622_21, broadcast_638_15)
    convert_640_7 = nv_tensor_ir.convert(output.type, multiply_639_9)
    broadcast_645_8 = nv_tensor_ir.broadcast(output.type, p0)
    multiply_646_3 = nv_tensor_ir.mul(convert_640_7, broadcast_645_8)
    return multiply_646_3


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((5376,), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((1, 16, 8192), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((16, 8192, 5376), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 5376), dtype=torch.bfloat16, device="cuda")
    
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
