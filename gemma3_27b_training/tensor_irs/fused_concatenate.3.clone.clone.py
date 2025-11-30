
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, p4: torch.Tensor, output: torch.Tensor):
    # param_0.2184 -> p0
    # param_1.2525 -> p1
    # param_2.1372 -> p2
    # param_3.971 -> p3
    # param_4.614 -> p4
    bitcast_692_32 = p4
    convert_231_32 = nv_tensor_ir.convert(output.type, bitcast_692_32)
    bitcast_35_21 = p3
    broadcast_67_21 = nv_tensor_ir.broadcast(output.type, bitcast_35_21)
    multiply_38_15 = nv_tensor_ir.mul(convert_231_32, broadcast_67_21)
    convert_30_13 = nv_tensor_ir.convert(output.type, multiply_38_15)
    bitcast_36_19 = p2
    broadcast_71_19 = nv_tensor_ir.broadcast(output.type, bitcast_36_19)
    multiply_39_11 = nv_tensor_ir.mul(convert_30_13, broadcast_71_19)
    slice_4_5 = nv_tensor_ir.slice(output.type, multiply_39_11, starts=[0, 0, 0, 0], limits=[16, 8192, 32, 64], strides=[1, 1, 1, 1])
    bitcast_37_38 = p1
    broadcast_89_19 = nv_tensor_ir.broadcast(output.type, bitcast_37_38)
    multiply_41_5 = nv_tensor_ir.mul(slice_4_5, broadcast_89_19)
    slice_5_5 = nv_tensor_ir.slice(output.type, multiply_39_11, starts=[0, 0, 0, 64], limits=[16, 8192, 32, 128], strides=[1, 1, 1, 1])
    bitcast_38_46 = p0
    broadcast_93_23 = nv_tensor_ir.broadcast(output.type, bitcast_38_46)
    multiply_42_7 = nv_tensor_ir.mul(slice_5_5, broadcast_93_23)
    subtract_2_5 = nv_tensor_ir.sub(multiply_41_5, multiply_42_7)
    multiply_43_5 = nv_tensor_ir.mul(slice_5_5, broadcast_89_19)
    multiply_44_7 = nv_tensor_ir.mul(slice_4_5, broadcast_93_23)
    add_14_5 = nv_tensor_ir.add(multiply_43_5, multiply_44_7)
    concatenate_2_3 = nv_tensor_ir.concatenate(output.type, [subtract_2_5, add_14_5], dimension=3)
    constant_20_2_2 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_103_16 = nv_tensor_ir.broadcast(output.type, constant_20_2_2)
    multiply_45_3 = nv_tensor_ir.mul(concatenate_2_3, broadcast_103_16)
    return multiply_45_3


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192, 64), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((1, 16, 8192, 64), dtype=torch.bfloat16, device="cuda")
    p2_gpu = torch.randn((1, 128), dtype=torch.bfloat16, device="cuda")
    p3_gpu = torch.randn((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    p4_gpu = torch.randn((131072, 4096), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 32, 128), dtype=torch.bfloat16, device="cuda")
    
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
