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
      %45 = llvm.mlir.constant(12 : i32) : i32
      %46 = llvm.mlir.constant(240 : i32) : i32
      %47 = llvm.mlir.constant(255 : i32) : i32
      %48 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %49 = llvm.mlir.constant(15 : i32) : i32
      %50 = llvm.mlir.constant(128 : index) : i64
      %51 = llvm.mlir.constant(512 : index) : i64
      %52 = llvm.mlir.constant(4096 : index) : i64
      %53 = llvm.mlir.constant(8 : index) : i64
      %54 = llvm.mlir.constant(4 : index) : i64
      %55 = llvm.mlir.constant(1 : index) : i64
      %56 = llvm.mlir.constant(0 : index) : i64
      %57 = llvm.mlir.constant(2 : index) : i64
      %58 = llvm.mlir.constant(4097 : index) : i64
      %59 = llvm.icmp "ult" %arg5, %58 : i64
      llvm.intr.assume %59 : i1
      %60 = llvm.icmp "ult" %arg6, %57 : i64
      llvm.intr.assume %60 : i1
      llvm.br ^bb1(%56 : i64)
    ^bb1(%61: i64):  // 2 preds: ^bb0, ^bb8
      %62 = llvm.icmp "slt" %61, %arg6 : i64
      llvm.cond_br %62, ^bb2, ^bb9
    ^bb2:  // pred: ^bb1
      %63 = llvm.mul %61, %52 : i64
      %64 = llvm.mul %61, %52 : i64
      llvm.br ^bb3(%56 : i64)
    ^bb3(%65: i64):  // 2 preds: ^bb2, ^bb7
      %66 = llvm.icmp "slt" %65, %52 : i64
      llvm.cond_br %66, ^bb4, ^bb8
    ^bb4:  // pred: ^bb3
      %67 = llvm.udiv %65, %53 : i64
      %68 = llvm.urem %65, %53 : i64
      %69 = llvm.urem %68, %57 : i64
      %70 = llvm.udiv %68, %57 : i64
      %71 = llvm.mul %69, %54 : i64
      %72 = llvm.mul %70, %53 : i64
      %73 = llvm.mul %71, %54 : i64
      %74 = llvm.trunc %73 : i64 to i32
      llvm.br ^bb5(%56, %48 : i64, f32)
    ^bb5(%75: i64, %76: f32):  // 2 preds: ^bb4, ^bb6
      %77 = llvm.icmp "slt" %75, %arg5 : i64
      llvm.cond_br %77, ^bb6, ^bb7
    ^bb6:  // pred: ^bb5
      %78 = llvm.udiv %75, %50 : i64
      %79 = llvm.mul %75, %51 : i64
      %80 = llvm.add %79, %67 : i64
      %81 = llvm.mul %78, %51 : i64
      %82 = llvm.add %81, %67 : i64
      %83 = llvm.mul %78, %52 : i64
      %84 = llvm.add %83, %65 : i64
      %85 = llvm.add %63, %75 : i64
      %86 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %87 = llvm.getelementptr inbounds|nuw %86[%80] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %88 = llvm.load %87 : !llvm.ptr -> i32
      %89 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %90 = llvm.getelementptr inbounds|nuw %89[%82] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %91 = llvm.load %90 : !llvm.ptr -> i32
      %92 = llvm.trunc %72 : i64 to i32
      %93 = llvm.lshr %88, %92 : i32
      %94 = llvm.and %93, %47 : i32
      %95 = llvm.and %94, %49 : i32
      %96 = llvm.and %94, %46 : i32
      %97 = llvm.shl %96, %45 : i32
      %98 = llvm.or %95, %97 : i32
      %99 = llvm.lshr %98, %74 : i32
      %100 = llvm.lshr %91, %92 : i32
      %101 = llvm.and %100, %47 : i32
      %102 = llvm.and %101, %49 : i32
      %103 = llvm.and %101, %46 : i32
      %104 = llvm.shl %103, %45 : i32
      %105 = llvm.or %102, %104 : i32
      %106 = llvm.lshr %105, %74 : i32
      %107 = llvm.and %99, %49 : i32
      %108 = llvm.and %106, %49 : i32
      %109 = llvm.sub %107, %108 : i32
      %110 = llvm.sitofp %109 : i32 to f16
      %111 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %112 = llvm.getelementptr inbounds|nuw %111[%84] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %113 = llvm.load %112 : !llvm.ptr -> f16
      %114 = llvm.fmul %110, %113 : f16
      %115 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %116 = llvm.getelementptr inbounds|nuw %115[%85] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %117 = llvm.load %116 : !llvm.ptr -> f16
      %118 = llvm.fpext %114 : f16 to f32
      %119 = llvm.fpext %117 : f16 to f32
      %120 = llvm.fmul %119, %118 : f32
      %121 = llvm.fadd %76, %120 : f32
      %122 = llvm.add %75, %55 : i64
      llvm.br ^bb5(%122, %121 : i64, f32)
    ^bb7:  // pred: ^bb5
      %123 = llvm.fptrunc %76 : f32 to f16
      %124 = llvm.add %64, %65 : i64
      %125 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %126 = llvm.getelementptr inbounds|nuw %125[%124] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %123, %126 : f16, !llvm.ptr
      %127 = llvm.add %65, %55 : i64
      llvm.br ^bb3(%127 : i64)
    ^bb8:  // pred: ^bb3
      %128 = llvm.add %61, %55 : i64
      llvm.br ^bb1(%128 : i64)
    ^bb9:  // pred: ^bb1
      llvm.return
    }
  }
}

