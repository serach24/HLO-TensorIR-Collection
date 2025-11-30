
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.1555 -> p0
    # param_1.1786 -> p1
    # param_2.880 -> p2
    broadcast_1806_1 = nv_tensor_ir.broadcast(output.type, p2)
    bitcast_472_5 = p0
    transpose_135_5 = nv_tensor_ir.transpose(output.type, bitcast_472_5, permutation=[1, 0, 2])
    bitcast_473_1 = transpose_135_5
    broadcast_1804_3 = nv_tensor_ir.broadcast(output.type, p1)
    divide_1805_3 = nv_tensor_ir.div(bitcast_473_1, broadcast_1804_3)
    select_1807_1 = nv_tensor_ir.binary_select(broadcast_1806_1, bitcast_473_1, divide_1805_3)
    return select_1807_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1,), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((1,), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((1,), dtype=torch.bool, device="cuda")
    output_gpu = torch.zeros((5376, 62, 32, 128), dtype=torch.float32, device="cuda")
    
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
