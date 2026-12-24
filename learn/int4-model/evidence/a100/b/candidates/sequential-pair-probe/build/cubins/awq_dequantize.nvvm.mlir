module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.func @awq_dequantize(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr {llvm.noalias}, %arg4: i64) attributes {gpu.kernel, gpu.known_block_size = array<i32: 64, 1, 1>, gpu.known_grid_size = array<i32: 4, 1, 1>, nvvm.kernel, nvvm.maxntid = array<i32: 64, 1, 1>} {
      %0 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %1 = llvm.insertvalue %arg3, %0[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %2 = llvm.insertvalue %arg3, %1[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %3 = llvm.mlir.constant(0 : index) : i64
      %4 = llvm.insertvalue %3, %2[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %5 = llvm.mlir.constant(2048 : index) : i64
      %6 = llvm.insertvalue %5, %4[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %7 = llvm.mlir.constant(1 : index) : i64
      %8 = llvm.insertvalue %7, %6[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %9 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %10 = llvm.insertvalue %arg2, %9[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %11 = llvm.insertvalue %arg2, %10[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %12 = llvm.mlir.constant(0 : index) : i64
      %13 = llvm.insertvalue %12, %11[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %14 = llvm.mlir.constant(16 : index) : i64
      %15 = llvm.insertvalue %14, %13[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %16 = llvm.mlir.constant(1 : index) : i64
      %17 = llvm.insertvalue %16, %15[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %18 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %19 = llvm.insertvalue %arg1, %18[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %20 = llvm.insertvalue %arg1, %19[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %21 = llvm.mlir.constant(0 : index) : i64
      %22 = llvm.insertvalue %21, %20[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %23 = llvm.mlir.constant(2 : index) : i64
      %24 = llvm.insertvalue %23, %22[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %25 = llvm.mlir.constant(1 : index) : i64
      %26 = llvm.insertvalue %25, %24[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %27 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %28 = llvm.insertvalue %arg0, %27[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %29 = llvm.insertvalue %arg0, %28[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %30 = llvm.mlir.constant(0 : index) : i64
      %31 = llvm.insertvalue %30, %29[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %32 = llvm.mlir.constant(256 : index) : i64
      %33 = llvm.insertvalue %32, %31[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %34 = llvm.mlir.constant(1 : index) : i64
      %35 = llvm.insertvalue %34, %33[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %36 = llvm.mlir.constant(28 : i32) : i32
      %37 = llvm.mlir.constant(7 : index) : i64
      %38 = llvm.mlir.constant(24 : i32) : i32
      %39 = llvm.mlir.constant(6 : index) : i64
      %40 = llvm.mlir.constant(20 : i32) : i32
      %41 = llvm.mlir.constant(5 : index) : i64
      %42 = llvm.mlir.constant(16 : i32) : i32
      %43 = llvm.mlir.constant(4 : index) : i64
      %44 = llvm.mlir.constant(12 : i32) : i32
      %45 = llvm.mlir.constant(3 : index) : i64
      %46 = llvm.mlir.constant(8 : i32) : i32
      %47 = llvm.mlir.constant(2 : index) : i64
      %48 = llvm.mlir.constant(4 : i32) : i32
      %49 = llvm.mlir.constant(15 : i32) : i32
      %50 = llvm.mlir.constant(128 : index) : i64
      %51 = llvm.mlir.constant(8 : index) : i64
      %52 = llvm.mlir.constant(1 : index) : i64
      %53 = llvm.mlir.constant(257 : index) : i64
      %54 = llvm.icmp "ult" %arg4, %53 : i64
      llvm.intr.assume %54 : i1
      %55 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 4> : i32
      %56 = llvm.sext %55 : i32 to i64
      %57 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 64> : i32
      %58 = llvm.sext %57 : i32 to i64
      %59 = nvvm.read.ptx.sreg.ntid.x range <i32, 1, 65> : i32
      %60 = llvm.sext %59 : i32 to i64
      %61 = nvvm.read.ptx.sreg.nctaid.x range <i32, 1, 5> : i32
      %62 = llvm.sext %61 : i32 to i64
      %63 = llvm.mul %56, %60 : i64
      %64 = llvm.add %63, %58 : i64
      %65 = llvm.mul %62, %60 : i64
      llvm.br ^bb1(%64 : i64)
    ^bb1(%66: i64):  // 2 preds: ^bb0, ^bb2
      %67 = llvm.icmp "slt" %66, %arg4 : i64
      llvm.cond_br %67, ^bb2, ^bb3
    ^bb2:  // pred: ^bb1
      %68 = llvm.udiv %66, %50 : i64
      %69 = llvm.mul %68, %51 : i64
      %70 = llvm.mul %66, %51 : i64
      %71 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %72 = llvm.getelementptr inbounds|nuw %71[%66] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %73 = llvm.load %72 : !llvm.ptr -> i32
      %74 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %75 = llvm.getelementptr inbounds|nuw %74[%68] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %76 = llvm.load %75 : !llvm.ptr -> i32
      %77 = llvm.and %73, %49 : i32
      %78 = llvm.and %76, %49 : i32
      %79 = llvm.sub %77, %78 : i32
      %80 = llvm.lshr %73, %48 : i32
      %81 = llvm.lshr %76, %48 : i32
      %82 = llvm.and %80, %49 : i32
      %83 = llvm.and %81, %49 : i32
      %84 = llvm.sub %82, %83 : i32
      %85 = llvm.sitofp %79 : i32 to f16
      %86 = llvm.sitofp %84 : i32 to f16
      %87 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %88 = llvm.getelementptr inbounds|nuw %87[%69] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %89 = llvm.load %88 : !llvm.ptr -> f16
      %90 = llvm.fmul %85, %89 : f16
      %91 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %92 = llvm.getelementptr inbounds|nuw %91[%70] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %90, %92 : f16, !llvm.ptr
      %93 = llvm.add %69, %52 : i64
      %94 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %95 = llvm.getelementptr inbounds|nuw %94[%93] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %96 = llvm.load %95 : !llvm.ptr -> f16
      %97 = llvm.fmul %86, %96 : f16
      %98 = llvm.add %70, %52 : i64
      %99 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %100 = llvm.getelementptr inbounds|nuw %99[%98] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %97, %100 : f16, !llvm.ptr
      %101 = llvm.lshr %73, %46 : i32
      %102 = llvm.lshr %76, %46 : i32
      %103 = llvm.and %101, %49 : i32
      %104 = llvm.and %102, %49 : i32
      %105 = llvm.sub %103, %104 : i32
      %106 = llvm.lshr %73, %44 : i32
      %107 = llvm.lshr %76, %44 : i32
      %108 = llvm.and %106, %49 : i32
      %109 = llvm.and %107, %49 : i32
      %110 = llvm.sub %108, %109 : i32
      %111 = llvm.sitofp %105 : i32 to f16
      %112 = llvm.sitofp %110 : i32 to f16
      %113 = llvm.add %69, %47 : i64
      %114 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %115 = llvm.getelementptr inbounds|nuw %114[%113] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %116 = llvm.load %115 : !llvm.ptr -> f16
      %117 = llvm.fmul %111, %116 : f16
      %118 = llvm.add %70, %47 : i64
      %119 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %120 = llvm.getelementptr inbounds|nuw %119[%118] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %117, %120 : f16, !llvm.ptr
      %121 = llvm.add %69, %45 : i64
      %122 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %123 = llvm.getelementptr inbounds|nuw %122[%121] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %124 = llvm.load %123 : !llvm.ptr -> f16
      %125 = llvm.fmul %112, %124 : f16
      %126 = llvm.add %70, %45 : i64
      %127 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %128 = llvm.getelementptr inbounds|nuw %127[%126] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %125, %128 : f16, !llvm.ptr
      %129 = llvm.lshr %73, %42 : i32
      %130 = llvm.lshr %76, %42 : i32
      %131 = llvm.and %129, %49 : i32
      %132 = llvm.and %130, %49 : i32
      %133 = llvm.sub %131, %132 : i32
      %134 = llvm.lshr %73, %40 : i32
      %135 = llvm.lshr %76, %40 : i32
      %136 = llvm.and %134, %49 : i32
      %137 = llvm.and %135, %49 : i32
      %138 = llvm.sub %136, %137 : i32
      %139 = llvm.sitofp %133 : i32 to f16
      %140 = llvm.sitofp %138 : i32 to f16
      %141 = llvm.add %69, %43 : i64
      %142 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %143 = llvm.getelementptr inbounds|nuw %142[%141] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %144 = llvm.load %143 : !llvm.ptr -> f16
      %145 = llvm.fmul %139, %144 : f16
      %146 = llvm.add %70, %43 : i64
      %147 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %148 = llvm.getelementptr inbounds|nuw %147[%146] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %145, %148 : f16, !llvm.ptr
      %149 = llvm.add %69, %41 : i64
      %150 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %151 = llvm.getelementptr inbounds|nuw %150[%149] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %152 = llvm.load %151 : !llvm.ptr -> f16
      %153 = llvm.fmul %140, %152 : f16
      %154 = llvm.add %70, %41 : i64
      %155 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %156 = llvm.getelementptr inbounds|nuw %155[%154] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %153, %156 : f16, !llvm.ptr
      %157 = llvm.lshr %73, %38 : i32
      %158 = llvm.lshr %76, %38 : i32
      %159 = llvm.and %157, %49 : i32
      %160 = llvm.and %158, %49 : i32
      %161 = llvm.sub %159, %160 : i32
      %162 = llvm.lshr %73, %36 : i32
      %163 = llvm.lshr %76, %36 : i32
      %164 = llvm.and %162, %49 : i32
      %165 = llvm.and %163, %49 : i32
      %166 = llvm.sub %164, %165 : i32
      %167 = llvm.sitofp %161 : i32 to f16
      %168 = llvm.sitofp %166 : i32 to f16
      %169 = llvm.add %69, %39 : i64
      %170 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %171 = llvm.getelementptr inbounds|nuw %170[%169] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %172 = llvm.load %171 : !llvm.ptr -> f16
      %173 = llvm.fmul %167, %172 : f16
      %174 = llvm.add %70, %39 : i64
      %175 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %176 = llvm.getelementptr inbounds|nuw %175[%174] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %173, %176 : f16, !llvm.ptr
      %177 = llvm.add %69, %37 : i64
      %178 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %179 = llvm.getelementptr inbounds|nuw %178[%177] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %180 = llvm.load %179 : !llvm.ptr -> f16
      %181 = llvm.fmul %168, %180 : f16
      %182 = llvm.add %70, %37 : i64
      %183 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %184 = llvm.getelementptr inbounds|nuw %183[%182] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %181, %184 : f16, !llvm.ptr
      %185 = llvm.add %66, %65 : i64
      llvm.br ^bb1(%185 : i64)
    ^bb3:  // pred: ^bb1
      llvm.return
    }
  }
}

