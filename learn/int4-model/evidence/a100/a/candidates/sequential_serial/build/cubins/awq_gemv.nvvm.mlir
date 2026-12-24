module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.func @awq_gemv(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr, %arg4: !llvm.ptr {llvm.noalias}, %arg5: i64, %arg6: i64) attributes {gpu.kernel, nvvm.kernel} {
      %0 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %1 = llvm.insertvalue %arg4, %0[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %2 = llvm.insertvalue %arg4, %1[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %3 = llvm.mlir.constant(0 : index) : i64
      %4 = llvm.insertvalue %3, %2[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %5 = llvm.mlir.constant(4096 : index) : i64
      %6 = llvm.insertvalue %5, %4[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %7 = llvm.mlir.constant(1 : index) : i64
      %8 = llvm.insertvalue %7, %6[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %9 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %10 = llvm.insertvalue %arg3, %9[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %11 = llvm.insertvalue %arg3, %10[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %12 = llvm.mlir.constant(0 : index) : i64
      %13 = llvm.insertvalue %12, %11[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %14 = llvm.mlir.constant(4096 : index) : i64
      %15 = llvm.insertvalue %14, %13[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %16 = llvm.mlir.constant(1 : index) : i64
      %17 = llvm.insertvalue %16, %15[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %18 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %19 = llvm.insertvalue %arg2, %18[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %20 = llvm.insertvalue %arg2, %19[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %21 = llvm.mlir.constant(0 : index) : i64
      %22 = llvm.insertvalue %21, %20[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %23 = llvm.mlir.constant(131072 : index) : i64
      %24 = llvm.insertvalue %23, %22[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %25 = llvm.mlir.constant(1 : index) : i64
      %26 = llvm.insertvalue %25, %24[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %27 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %28 = llvm.insertvalue %arg1, %27[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %29 = llvm.insertvalue %arg1, %28[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %30 = llvm.mlir.constant(0 : index) : i64
      %31 = llvm.insertvalue %30, %29[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %32 = llvm.mlir.constant(16384 : index) : i64
      %33 = llvm.insertvalue %32, %31[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %34 = llvm.mlir.constant(1 : index) : i64
      %35 = llvm.insertvalue %34, %33[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %36 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %37 = llvm.insertvalue %arg0, %36[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %38 = llvm.insertvalue %arg0, %37[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %39 = llvm.mlir.constant(0 : index) : i64
      %40 = llvm.insertvalue %39, %38[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %41 = llvm.mlir.constant(2097152 : index) : i64
      %42 = llvm.insertvalue %41, %40[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %43 = llvm.mlir.constant(1 : index) : i64
      %44 = llvm.insertvalue %43, %42[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %45 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %46 = llvm.mlir.constant(15 : i32) : i32
      %47 = llvm.mlir.constant(128 : index) : i64
      %48 = llvm.mlir.constant(512 : index) : i64
      %49 = llvm.mlir.constant(4096 : index) : i64
      %50 = llvm.mlir.constant(8 : index) : i64
      %51 = llvm.mlir.constant(4 : index) : i64
      %52 = llvm.mlir.constant(1 : index) : i64
      %53 = llvm.mlir.constant(0 : index) : i64
      %54 = llvm.mlir.constant(2 : index) : i64
      %55 = llvm.mlir.constant(4097 : index) : i64
      %56 = llvm.icmp "ult" %arg5, %55 : i64
      llvm.intr.assume %56 : i1
      %57 = llvm.icmp "ult" %arg6, %54 : i64
      llvm.intr.assume %57 : i1
      llvm.br ^bb1(%53 : i64)
    ^bb1(%58: i64):  // 2 preds: ^bb0, ^bb8
      %59 = llvm.icmp "slt" %58, %arg6 : i64
      llvm.cond_br %59, ^bb2, ^bb9
    ^bb2:  // pred: ^bb1
      %60 = llvm.mul %58, %49 : i64
      %61 = llvm.mul %58, %49 : i64
      llvm.br ^bb3(%53 : i64)
    ^bb3(%62: i64):  // 2 preds: ^bb2, ^bb7
      %63 = llvm.icmp "slt" %62, %49 : i64
      llvm.cond_br %63, ^bb4, ^bb8
    ^bb4:  // pred: ^bb3
      %64 = llvm.udiv %62, %50 : i64
      %65 = llvm.urem %62, %50 : i64
      %66 = llvm.urem %65, %54 : i64
      %67 = llvm.udiv %65, %54 : i64
      %68 = llvm.mul %66, %51 : i64
      %69 = llvm.mul %67, %50 : i64
      %70 = llvm.add %68, %69 : i64
      %71 = llvm.trunc %70 : i64 to i32
      llvm.br ^bb5(%53, %45 : i64, f32)
    ^bb5(%72: i64, %73: f32):  // 2 preds: ^bb4, ^bb6
      %74 = llvm.icmp "slt" %72, %arg5 : i64
      llvm.cond_br %74, ^bb6, ^bb7
    ^bb6:  // pred: ^bb5
      %75 = llvm.udiv %72, %47 : i64
      %76 = llvm.mul %72, %48 : i64
      %77 = llvm.add %76, %64 : i64
      %78 = llvm.mul %75, %48 : i64
      %79 = llvm.add %78, %64 : i64
      %80 = llvm.mul %75, %49 : i64
      %81 = llvm.add %80, %62 : i64
      %82 = llvm.add %60, %72 : i64
      %83 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %84 = llvm.getelementptr inbounds|nuw %83[%77] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %85 = llvm.load %84 : !llvm.ptr -> i32
      %86 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %87 = llvm.getelementptr inbounds|nuw %86[%79] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %88 = llvm.load %87 : !llvm.ptr -> i32
      %89 = llvm.lshr %85, %71 : i32
      %90 = llvm.lshr %88, %71 : i32
      %91 = llvm.and %89, %46 : i32
      %92 = llvm.and %90, %46 : i32
      %93 = llvm.sub %91, %92 : i32
      %94 = llvm.sitofp %93 : i32 to f16
      %95 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %96 = llvm.getelementptr inbounds|nuw %95[%81] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %97 = llvm.load %96 : !llvm.ptr -> f16
      %98 = llvm.fmul %94, %97 : f16
      %99 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %100 = llvm.getelementptr inbounds|nuw %99[%82] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %101 = llvm.load %100 : !llvm.ptr -> f16
      %102 = llvm.fpext %98 : f16 to f32
      %103 = llvm.fpext %101 : f16 to f32
      %104 = llvm.fmul %103, %102 : f32
      %105 = llvm.fadd %73, %104 : f32
      %106 = llvm.add %72, %52 : i64
      llvm.br ^bb5(%106, %105 : i64, f32)
    ^bb7:  // pred: ^bb5
      %107 = llvm.fptrunc %73 : f32 to f16
      %108 = llvm.add %61, %62 : i64
      %109 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %110 = llvm.getelementptr inbounds|nuw %109[%108] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %107, %110 : f16, !llvm.ptr
      %111 = llvm.add %62, %52 : i64
      llvm.br ^bb3(%111 : i64)
    ^bb8:  // pred: ^bb3
      %112 = llvm.add %58, %52 : i64
      llvm.br ^bb1(%112 : i64)
    ^bb9:  // pred: ^bb1
      llvm.return
    }
  }
}

