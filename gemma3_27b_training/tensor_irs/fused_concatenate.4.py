
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, p4: torch.Tensor, p5: torch.Tensor, output: torch.Tensor):
    # param_0.631 -> p0
    # param_1.714 -> p1
    # param_2.355 -> p2
    # param_3.212 -> p3
    # param_4.110 -> p4
    # param_5.53 -> p5
    bitcast_695_11 = p1
    convert_232_11 = nv_tensor_ir.convert(output.type, bitcast_695_11)
    bitcast_85_3 = p2
    broadcast_274_3 = nv_tensor_ir.broadcast(output.type, bitcast_85_3)
    multiply_110_3 = nv_tensor_ir.mul(convert_232_11, broadcast_274_3)
    concatenate_4_4 = nv_tensor_ir.concatenate(output.type, [p4, p5], dimension=3)
    bitcast_43_11 = p3
    broadcast_115_11 = nv_tensor_ir.broadcast(output.type, bitcast_43_11)
    multiply_105_3 = nv_tensor_ir.mul(concatenate_4_4, broadcast_115_11)
    convert_63_6 = nv_tensor_ir.convert(output.type, multiply_105_3)
    bitcast_42_9 = p0
    broadcast_111_9 = nv_tensor_ir.broadcast(output.type, bitcast_42_9)
    multiply_111_5 = nv_tensor_ir.mul(convert_63_6, broadcast_111_9)
    add_33_3 = nv_tensor_ir.add(multiply_110_3, multiply_111_5)
    convert_64_1 = nv_tensor_ir.convert(output.type, add_33_3)
    return convert_64_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192, 16), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((131072, 2048), dtype=torch.bfloat16, device="cuda")
    p2_gpu = torch.randn((1, 16, 8192, 16), dtype=torch.float32, device="cuda")
    p3_gpu = torch.randn((1, 128), dtype=torch.bfloat16, device="cuda")
    p4_gpu = torch.randn((16, 8192, 16, 64), dtype=torch.bfloat16, device="cuda")
    p5_gpu = torch.randn((16, 8192, 16, 64), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 16, 128), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu, p5_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu, p5_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
