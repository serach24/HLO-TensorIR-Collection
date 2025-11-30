
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, p4: torch.Tensor, output: torch.Tensor):
    # param_0.492 -> p0
    # param_1.562 -> p1
    # param_2.263 -> p2
    # param_3.146 -> p3
    # param_4.72 -> p4
    convert_233_8 = nv_tensor_ir.convert(output.type, p2)
    bitcast_76_5 = p1
    broadcast_271_5 = nv_tensor_ir.broadcast(output.type, bitcast_76_5)
    multiply_99_3 = nv_tensor_ir.mul(convert_233_8, broadcast_271_5)
    bitcast_51_9 = p4
    broadcast_151_9 = nv_tensor_ir.broadcast(output.type, bitcast_51_9)
    multiply_94_3 = nv_tensor_ir.mul(p3, broadcast_151_9)
    convert_61_6 = nv_tensor_ir.convert(output.type, multiply_94_3)
    bitcast_50_7 = p0
    broadcast_147_7 = nv_tensor_ir.broadcast(output.type, bitcast_50_7)
    multiply_100_3 = nv_tensor_ir.mul(convert_61_6, broadcast_147_7)
    add_30_1 = nv_tensor_ir.add(multiply_99_3, multiply_100_3)
    convert_62_1 = nv_tensor_ir.convert(output.type, add_30_1)
    return convert_62_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1,), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((1,), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((1,), dtype=torch.bfloat16, device="cuda")
    p3_gpu = torch.randn((1,), dtype=torch.bfloat16, device="cuda")
    p4_gpu = torch.randn((1,), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 5376), dtype=torch.bfloat16, device="cuda")
    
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
