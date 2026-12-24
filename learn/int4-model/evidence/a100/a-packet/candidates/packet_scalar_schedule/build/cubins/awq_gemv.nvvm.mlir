#loop_unroll = #llvm.loop_unroll<count = 16 : i32>
#loop_unroll1 = #llvm.loop_unroll<count = 32 : i32>
#loop_annotation = #llvm.loop_annotation<unroll = #loop_unroll>
#loop_annotation1 = #llvm.loop_annotation<unroll = #loop_unroll1>
module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.mlir.global internal @__wg_awq_gemv_0() {addr_space = 3 : i32} : !llvm.array<2048 x f32>
    llvm.mlir.global internal @__wg_awq_gemv_1() {addr_space = 3 : i32} : !llvm.array<2048 x i32>
    llvm.func @awq_gemv(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr, %arg4: !llvm.ptr {llvm.noalias}, %arg5: i64, %arg6: i64) attributes {gpu.kernel, gpu.known_block_size = array<i32: 1024, 1, 1>, gpu.known_grid_size = array<i32: 64, 1, 1>, nvvm.kernel, nvvm.maxntid = array<i32: 1024, 1, 1>} {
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
      %45 = llvm.mlir.addressof @__wg_awq_gemv_0 : !llvm.ptr<3>
      %46 = llvm.getelementptr %45[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<2048 x f32>
      %47 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %48 = llvm.insertvalue %46, %47[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %49 = llvm.insertvalue %46, %48[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %50 = llvm.mlir.constant(0 : index) : i64
      %51 = llvm.insertvalue %50, %49[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %52 = llvm.mlir.constant(2048 : index) : i64
      %53 = llvm.insertvalue %52, %51[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %54 = llvm.mlir.constant(1 : index) : i64
      %55 = llvm.insertvalue %54, %53[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %56 = llvm.mlir.addressof @__wg_awq_gemv_1 : !llvm.ptr<3>
      %57 = llvm.getelementptr %56[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<2048 x i32>
      %58 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %59 = llvm.insertvalue %57, %58[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %60 = llvm.insertvalue %57, %59[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %61 = llvm.mlir.constant(0 : index) : i64
      %62 = llvm.insertvalue %61, %60[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %63 = llvm.mlir.constant(2048 : index) : i64
      %64 = llvm.insertvalue %63, %62[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %65 = llvm.mlir.constant(1 : index) : i64
      %66 = llvm.insertvalue %65, %64[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %67 = llvm.mlir.constant(12 : i32) : i32
      %68 = llvm.mlir.constant(240 : i32) : i32
      %69 = llvm.mlir.constant(255 : i32) : i32
      %70 = llvm.mlir.constant(16 : index) : i64
      %71 = llvm.mlir.constant(8.000000e+00 : f32) : f32
      %72 = llvm.mlir.constant(-8.000000e+00 : f32) : f32
      %73 = llvm.mlir.constant(1 : i32) : i32
      %74 = llvm.mlir.constant(32 : index) : i64
      %75 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %76 = llvm.mlir.constant(15 : i32) : i32
      %77 = llvm.mlir.constant(128 : index) : i64
      %78 = llvm.mlir.constant(512 : index) : i64
      %79 = llvm.mlir.constant(4096 : index) : i64
      %80 = llvm.mlir.constant(4 : index) : i64
      %81 = llvm.mlir.constant(1 : index) : i64
      %82 = llvm.mlir.constant(0 : index) : i64
      %83 = llvm.mlir.constant(true) : i1
      %84 = llvm.mlir.constant(8 : index) : i64
      %85 = llvm.mlir.constant(2 : index) : i64
      %86 = llvm.mlir.constant(4097 : index) : i64
      %87 = llvm.icmp "ult" %arg5, %86 : i64
      llvm.intr.assume %87 : i1
      %88 = llvm.icmp "ult" %arg6, %85 : i64
      llvm.intr.assume %88 : i1
      %89 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 1024> : i32
      %90 = llvm.sext %89 : i32 to i64
      %91 = llvm.urem %90, %84 : i64
      llvm.cond_br %83, ^bb1, ^bb54
    ^bb1:  // pred: ^bb0
      llvm.cond_br %83, ^bb2, ^bb2
    ^bb2:  // 2 preds: ^bb1, ^bb1
      %92 = llvm.udiv %90, %84 : i64
      %93 = llvm.mul %92, %85 : i64
      %94 = llvm.urem %93, %84 : i64
      %95 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %96 = llvm.sext %95 : i32 to i64
      %97 = llvm.mul %96, %79 : i64
      %98 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %99 = llvm.sext %98 : i32 to i64
      %100 = llvm.mul %99, %84 : i64
      %101 = llvm.add %100, %91 : i64
      %102 = llvm.mul %101, %84 : i64
      %103 = llvm.add %102, %94 : i64
      %104 = llvm.udiv %103, %84 : i64
      %105 = llvm.urem %103, %84 : i64
      %106 = llvm.urem %105, %85 : i64
      %107 = llvm.udiv %105, %85 : i64
      %108 = llvm.mul %106, %80 : i64
      %109 = llvm.mul %107, %84 : i64
      %110 = llvm.mul %108, %80 : i64
      %111 = llvm.trunc %110 : i64 to i32
      %112 = llvm.udiv %93, %84 : i64
      llvm.br ^bb3
    ^bb3:  // pred: ^bb2
      llvm.br ^bb4
    ^bb4:  // pred: ^bb3
      llvm.cond_br %83, ^bb5, ^bb5
    ^bb5:  // 2 preds: ^bb4, ^bb4
      %113 = llvm.udiv %90, %84 : i64
      %114 = llvm.mul %113, %85 : i64
      %115 = llvm.add %114, %81 : i64
      %116 = llvm.urem %115, %84 : i64
      %117 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %118 = llvm.sext %117 : i32 to i64
      %119 = llvm.mul %118, %79 : i64
      %120 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %121 = llvm.sext %120 : i32 to i64
      %122 = llvm.mul %121, %84 : i64
      %123 = llvm.add %122, %91 : i64
      %124 = llvm.mul %123, %84 : i64
      %125 = llvm.add %124, %116 : i64
      %126 = llvm.udiv %125, %84 : i64
      %127 = llvm.urem %125, %84 : i64
      %128 = llvm.urem %127, %85 : i64
      %129 = llvm.udiv %127, %85 : i64
      %130 = llvm.mul %128, %80 : i64
      %131 = llvm.mul %129, %84 : i64
      %132 = llvm.mul %130, %80 : i64
      %133 = llvm.trunc %132 : i64 to i32
      %134 = llvm.udiv %115, %84 : i64
      llvm.br ^bb6
    ^bb6:  // pred: ^bb5
      llvm.br ^bb7
    ^bb7:  // pred: ^bb6
      %135 = llvm.icmp "eq" %112, %134 : i64
      llvm.cond_br %135, ^bb8, ^bb39
    ^bb8:  // pred: ^bb7
      llvm.br ^bb9(%112, %75, %83, %75, %83 : i64, f32, i1, f32, i1)
    ^bb9(%136: i64, %137: f32, %138: i1, %139: f32, %140: i1):  // 2 preds: ^bb8, ^bb25
      %141 = llvm.icmp "slt" %136, %74 : i64
      llvm.cond_br %141, ^bb10, ^bb26
    ^bb10:  // pred: ^bb9
      %142 = llvm.udiv %arg5, %78 : i64
      %143 = llvm.mul %142, %78 : i64
      %144 = llvm.add %112, %143 : i64
      llvm.br ^bb11(%82, %137, %138, %139, %140 : i64, f32, i1, f32, i1)
    ^bb11(%145: i64, %146: f32, %147: i1, %148: f32, %149: i1):  // 2 preds: ^bb10, ^bb18
      %150 = llvm.icmp "slt" %145, %142 : i64
      llvm.cond_br %150, ^bb12, ^bb19
    ^bb12:  // pred: ^bb11
      llvm.br ^bb13(%82, %146, %147, %148, %149 : i64, f32, i1, f32, i1)
    ^bb13(%151: i64, %152: f32, %153: i1, %154: f32, %155: i1):  // 2 preds: ^bb12, ^bb17
      %156 = llvm.icmp "slt" %151, %70 : i64
      llvm.cond_br %156, ^bb14, ^bb18
    ^bb14:  // pred: ^bb13
      %157 = llvm.mul %145, %78 : i64
      %158 = llvm.add %112, %157 : i64
      %159 = llvm.mul %151, %74 : i64
      %160 = llvm.add %158, %159 : i64
      llvm.cond_br %83, ^bb15, ^bb15
    ^bb15:  // 2 preds: ^bb14, ^bb14
      llvm.br ^bb16
    ^bb16:  // pred: ^bb15
      llvm.br ^bb17
    ^bb17:  // pred: ^bb16
      %161 = llvm.udiv %160, %77 : i64
      %162 = llvm.udiv %160, %77 : i64
      %163 = llvm.mul %160, %78 : i64
      %164 = llvm.mul %160, %78 : i64
      %165 = llvm.add %163, %104 : i64
      %166 = llvm.add %164, %126 : i64
      %167 = llvm.mul %161, %78 : i64
      %168 = llvm.mul %162, %78 : i64
      %169 = llvm.add %167, %104 : i64
      %170 = llvm.add %168, %126 : i64
      %171 = llvm.mul %161, %79 : i64
      %172 = llvm.mul %162, %79 : i64
      %173 = llvm.add %171, %103 : i64
      %174 = llvm.add %172, %125 : i64
      %175 = llvm.add %97, %160 : i64
      %176 = llvm.add %119, %160 : i64
      %177 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %178 = llvm.getelementptr inbounds|nuw %177[%165] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %179 = llvm.load %178 : !llvm.ptr -> i32
      %180 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %181 = llvm.getelementptr inbounds|nuw %180[%166] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %182 = llvm.load %181 : !llvm.ptr -> i32
      %183 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %184 = llvm.getelementptr inbounds|nuw %183[%169] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %185 = llvm.load %184 : !llvm.ptr -> i32
      %186 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %187 = llvm.getelementptr inbounds|nuw %186[%170] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %188 = llvm.load %187 : !llvm.ptr -> i32
      %189 = llvm.trunc %109 : i64 to i32
      %190 = llvm.trunc %131 : i64 to i32
      %191 = llvm.lshr %179, %189 : i32
      %192 = llvm.lshr %182, %190 : i32
      %193 = llvm.and %191, %69 : i32
      %194 = llvm.and %192, %69 : i32
      %195 = llvm.and %193, %76 : i32
      %196 = llvm.and %194, %76 : i32
      %197 = llvm.and %193, %68 : i32
      %198 = llvm.and %194, %68 : i32
      %199 = llvm.shl %197, %67 : i32
      %200 = llvm.shl %198, %67 : i32
      %201 = llvm.or %195, %199 : i32
      %202 = llvm.or %196, %200 : i32
      %203 = llvm.lshr %201, %111 : i32
      %204 = llvm.lshr %202, %133 : i32
      %205 = llvm.lshr %185, %189 : i32
      %206 = llvm.lshr %188, %190 : i32
      %207 = llvm.and %205, %69 : i32
      %208 = llvm.and %206, %69 : i32
      %209 = llvm.and %207, %76 : i32
      %210 = llvm.and %208, %76 : i32
      %211 = llvm.and %207, %68 : i32
      %212 = llvm.and %208, %68 : i32
      %213 = llvm.shl %211, %67 : i32
      %214 = llvm.shl %212, %67 : i32
      %215 = llvm.or %209, %213 : i32
      %216 = llvm.or %210, %214 : i32
      %217 = llvm.lshr %215, %111 : i32
      %218 = llvm.lshr %216, %133 : i32
      %219 = llvm.and %203, %76 : i32
      %220 = llvm.and %204, %76 : i32
      %221 = llvm.and %217, %76 : i32
      %222 = llvm.and %218, %76 : i32
      %223 = llvm.sub %219, %221 : i32
      %224 = llvm.sub %220, %222 : i32
      %225 = llvm.sitofp %223 : i32 to f16
      %226 = llvm.sitofp %224 : i32 to f16
      %227 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %228 = llvm.getelementptr inbounds|nuw %227[%173] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %229 = llvm.load %228 : !llvm.ptr -> f16
      %230 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %231 = llvm.getelementptr inbounds|nuw %230[%174] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %232 = llvm.load %231 : !llvm.ptr -> f16
      %233 = llvm.fmul %225, %229 : f16
      %234 = llvm.fmul %226, %232 : f16
      %235 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %236 = llvm.getelementptr inbounds|nuw %235[%175] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %237 = llvm.load %236 : !llvm.ptr -> f16
      %238 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %239 = llvm.getelementptr inbounds|nuw %238[%176] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %240 = llvm.load %239 : !llvm.ptr -> f16
      %241 = llvm.fpext %233 : f16 to f32
      %242 = llvm.fpext %234 : f16 to f32
      %243 = llvm.fpext %237 : f16 to f32
      %244 = llvm.fpext %240 : f16 to f32
      %245 = llvm.fmul %243, %241 : f32
      %246 = llvm.fmul %244, %242 : f32
      %247 = llvm.fcmp "ole" %72, %245 : f32
      %248 = llvm.fcmp "ole" %72, %246 : f32
      %249 = llvm.fcmp "ole" %245, %71 : f32
      %250 = llvm.fcmp "ole" %246, %71 : f32
      %251 = llvm.and %247, %249 : i1
      %252 = llvm.and %248, %250 : i1
      %253 = llvm.and %153, %251 : i1
      %254 = llvm.and %155, %252 : i1
      %255 = llvm.fadd %152, %245 : f32
      %256 = llvm.fadd %154, %246 : f32
      %257 = llvm.add %151, %81 : i64
      llvm.br ^bb13(%257, %255, %253, %256, %254 : i64, f32, i1, f32, i1) {loop_annotation = #loop_annotation}
    ^bb18:  // pred: ^bb13
      %258 = llvm.add %145, %81 : i64
      llvm.br ^bb11(%258, %152, %153, %154, %155 : i64, f32, i1, f32, i1)
    ^bb19:  // pred: ^bb11
      llvm.br ^bb20(%144, %146, %147, %148, %149 : i64, f32, i1, f32, i1)
    ^bb20(%259: i64, %260: f32, %261: i1, %262: f32, %263: i1):  // 2 preds: ^bb19, ^bb24
      %264 = llvm.icmp "slt" %259, %arg5 : i64
      llvm.cond_br %264, ^bb21, ^bb25
    ^bb21:  // pred: ^bb20
      llvm.cond_br %83, ^bb22, ^bb22
    ^bb22:  // 2 preds: ^bb21, ^bb21
      llvm.br ^bb23
    ^bb23:  // pred: ^bb22
      llvm.br ^bb24
    ^bb24:  // pred: ^bb23
      %265 = llvm.udiv %259, %77 : i64
      %266 = llvm.udiv %259, %77 : i64
      %267 = llvm.mul %259, %78 : i64
      %268 = llvm.mul %259, %78 : i64
      %269 = llvm.add %267, %104 : i64
      %270 = llvm.add %268, %126 : i64
      %271 = llvm.mul %265, %78 : i64
      %272 = llvm.mul %266, %78 : i64
      %273 = llvm.add %271, %104 : i64
      %274 = llvm.add %272, %126 : i64
      %275 = llvm.mul %265, %79 : i64
      %276 = llvm.mul %266, %79 : i64
      %277 = llvm.add %275, %103 : i64
      %278 = llvm.add %276, %125 : i64
      %279 = llvm.add %97, %259 : i64
      %280 = llvm.add %119, %259 : i64
      %281 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %282 = llvm.getelementptr inbounds|nuw %281[%269] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %283 = llvm.load %282 : !llvm.ptr -> i32
      %284 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %285 = llvm.getelementptr inbounds|nuw %284[%270] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %286 = llvm.load %285 : !llvm.ptr -> i32
      %287 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %288 = llvm.getelementptr inbounds|nuw %287[%273] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %289 = llvm.load %288 : !llvm.ptr -> i32
      %290 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %291 = llvm.getelementptr inbounds|nuw %290[%274] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %292 = llvm.load %291 : !llvm.ptr -> i32
      %293 = llvm.trunc %109 : i64 to i32
      %294 = llvm.trunc %131 : i64 to i32
      %295 = llvm.lshr %283, %293 : i32
      %296 = llvm.lshr %286, %294 : i32
      %297 = llvm.and %295, %69 : i32
      %298 = llvm.and %296, %69 : i32
      %299 = llvm.and %297, %76 : i32
      %300 = llvm.and %298, %76 : i32
      %301 = llvm.and %297, %68 : i32
      %302 = llvm.and %298, %68 : i32
      %303 = llvm.shl %301, %67 : i32
      %304 = llvm.shl %302, %67 : i32
      %305 = llvm.or %299, %303 : i32
      %306 = llvm.or %300, %304 : i32
      %307 = llvm.lshr %305, %111 : i32
      %308 = llvm.lshr %306, %133 : i32
      %309 = llvm.lshr %289, %293 : i32
      %310 = llvm.lshr %292, %294 : i32
      %311 = llvm.and %309, %69 : i32
      %312 = llvm.and %310, %69 : i32
      %313 = llvm.and %311, %76 : i32
      %314 = llvm.and %312, %76 : i32
      %315 = llvm.and %311, %68 : i32
      %316 = llvm.and %312, %68 : i32
      %317 = llvm.shl %315, %67 : i32
      %318 = llvm.shl %316, %67 : i32
      %319 = llvm.or %313, %317 : i32
      %320 = llvm.or %314, %318 : i32
      %321 = llvm.lshr %319, %111 : i32
      %322 = llvm.lshr %320, %133 : i32
      %323 = llvm.and %307, %76 : i32
      %324 = llvm.and %308, %76 : i32
      %325 = llvm.and %321, %76 : i32
      %326 = llvm.and %322, %76 : i32
      %327 = llvm.sub %323, %325 : i32
      %328 = llvm.sub %324, %326 : i32
      %329 = llvm.sitofp %327 : i32 to f16
      %330 = llvm.sitofp %328 : i32 to f16
      %331 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %332 = llvm.getelementptr inbounds|nuw %331[%277] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %333 = llvm.load %332 : !llvm.ptr -> f16
      %334 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %335 = llvm.getelementptr inbounds|nuw %334[%278] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %336 = llvm.load %335 : !llvm.ptr -> f16
      %337 = llvm.fmul %329, %333 : f16
      %338 = llvm.fmul %330, %336 : f16
      %339 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %340 = llvm.getelementptr inbounds|nuw %339[%279] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %341 = llvm.load %340 : !llvm.ptr -> f16
      %342 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %343 = llvm.getelementptr inbounds|nuw %342[%280] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %344 = llvm.load %343 : !llvm.ptr -> f16
      %345 = llvm.fpext %337 : f16 to f32
      %346 = llvm.fpext %338 : f16 to f32
      %347 = llvm.fpext %341 : f16 to f32
      %348 = llvm.fpext %344 : f16 to f32
      %349 = llvm.fmul %347, %345 : f32
      %350 = llvm.fmul %348, %346 : f32
      %351 = llvm.fcmp "ole" %72, %349 : f32
      %352 = llvm.fcmp "ole" %72, %350 : f32
      %353 = llvm.fcmp "ole" %349, %71 : f32
      %354 = llvm.fcmp "ole" %350, %71 : f32
      %355 = llvm.and %351, %353 : i1
      %356 = llvm.and %352, %354 : i1
      %357 = llvm.and %261, %355 : i1
      %358 = llvm.and %263, %356 : i1
      %359 = llvm.fadd %260, %349 : f32
      %360 = llvm.fadd %262, %350 : f32
      %361 = llvm.add %259, %74 : i64
      llvm.br ^bb20(%361, %359, %357, %360, %358 : i64, f32, i1, f32, i1)
    ^bb25:  // pred: ^bb20
      %362 = llvm.add %136, %74 : i64
      llvm.br ^bb9(%362, %260, %261, %262, %263 : i64, f32, i1, f32, i1)
    ^bb26:  // pred: ^bb9
      llvm.cond_br %83, ^bb27, ^bb31
    ^bb27:  // pred: ^bb26
      llvm.cond_br %83, ^bb28, ^bb28
    ^bb28:  // 2 preds: ^bb27, ^bb27
      llvm.br ^bb29
    ^bb29:  // pred: ^bb28
      llvm.br ^bb30
    ^bb30:  // pred: ^bb29
      %363 = llvm.zext %138 : i1 to i32
      %364 = llvm.mul %112, %84 : i64
      %365 = llvm.add %364, %94 : i64
      %366 = llvm.mul %365, %84 : i64
      %367 = llvm.add %366, %91 : i64
      %368 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %369 = llvm.getelementptr inbounds|nuw %368[%367] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %137, %369 : f32, !llvm.ptr<3>
      %370 = llvm.mul %112, %84 : i64
      %371 = llvm.add %370, %94 : i64
      %372 = llvm.mul %371, %84 : i64
      %373 = llvm.add %372, %91 : i64
      %374 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %375 = llvm.getelementptr inbounds|nuw %374[%373] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %363, %375 : i32, !llvm.ptr<3>
      llvm.br ^bb32
    ^bb31:  // pred: ^bb26
      llvm.br ^bb32
    ^bb32:  // 2 preds: ^bb30, ^bb31
      llvm.cond_br %83, ^bb33, ^bb37
    ^bb33:  // pred: ^bb32
      llvm.cond_br %83, ^bb34, ^bb34
    ^bb34:  // 2 preds: ^bb33, ^bb33
      llvm.br ^bb35
    ^bb35:  // pred: ^bb34
      llvm.br ^bb36
    ^bb36:  // pred: ^bb35
      %376 = llvm.zext %140 : i1 to i32
      %377 = llvm.mul %134, %84 : i64
      %378 = llvm.add %377, %116 : i64
      %379 = llvm.mul %378, %84 : i64
      %380 = llvm.add %379, %91 : i64
      %381 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %382 = llvm.getelementptr inbounds|nuw %381[%380] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %139, %382 : f32, !llvm.ptr<3>
      %383 = llvm.mul %134, %84 : i64
      %384 = llvm.add %383, %116 : i64
      %385 = llvm.mul %384, %84 : i64
      %386 = llvm.add %385, %91 : i64
      %387 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %388 = llvm.getelementptr inbounds|nuw %387[%386] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %376, %388 : i32, !llvm.ptr<3>
      llvm.br ^bb38
    ^bb37:  // 4 preds: ^bb32, ^bb47, ^bb52, ^bb53
      llvm.br ^bb38
    ^bb38:  // 2 preds: ^bb36, ^bb37
      llvm.br ^bb54
    ^bb39:  // pred: ^bb7
      llvm.cond_br %83, ^bb40, ^bb46
    ^bb40:  // pred: ^bb39
      %389 = llvm.udiv %90, %84 : i64
      %390 = llvm.mul %389, %85 : i64
      llvm.cond_br %83, ^bb41, ^bb45
    ^bb41:  // pred: ^bb40
      %391 = llvm.urem %390, %84 : i64
      %392 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %393 = llvm.sext %392 : i32 to i64
      %394 = llvm.mul %393, %79 : i64
      %395 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %396 = llvm.sext %395 : i32 to i64
      %397 = llvm.mul %396, %84 : i64
      %398 = llvm.add %397, %91 : i64
      %399 = llvm.mul %398, %84 : i64
      %400 = llvm.add %399, %391 : i64
      %401 = llvm.udiv %400, %84 : i64
      %402 = llvm.urem %400, %84 : i64
      %403 = llvm.urem %402, %85 : i64
      %404 = llvm.udiv %402, %85 : i64
      %405 = llvm.mul %403, %80 : i64
      %406 = llvm.mul %404, %84 : i64
      %407 = llvm.mul %405, %80 : i64
      %408 = llvm.trunc %407 : i64 to i32
      %409 = llvm.udiv %390, %84 : i64
      llvm.br ^bb42(%409, %75, %83 : i64, f32, i1)
    ^bb42(%410: i64, %411: f32, %412: i1):  // 2 preds: ^bb41, ^bb43
      %413 = llvm.icmp "slt" %410, %arg5 : i64
      llvm.cond_br %413, ^bb43, ^bb44
    ^bb43:  // pred: ^bb42
      %414 = llvm.udiv %410, %77 : i64
      %415 = llvm.mul %410, %78 : i64
      %416 = llvm.add %415, %401 : i64
      %417 = llvm.mul %414, %78 : i64
      %418 = llvm.add %417, %401 : i64
      %419 = llvm.mul %414, %79 : i64
      %420 = llvm.add %419, %400 : i64
      %421 = llvm.add %394, %410 : i64
      %422 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %423 = llvm.getelementptr inbounds|nuw %422[%416] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %424 = llvm.load %423 : !llvm.ptr -> i32
      %425 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %426 = llvm.getelementptr inbounds|nuw %425[%418] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %427 = llvm.load %426 : !llvm.ptr -> i32
      %428 = llvm.trunc %406 : i64 to i32
      %429 = llvm.lshr %424, %428 : i32
      %430 = llvm.and %429, %69 : i32
      %431 = llvm.and %430, %76 : i32
      %432 = llvm.and %430, %68 : i32
      %433 = llvm.shl %432, %67 : i32
      %434 = llvm.or %431, %433 : i32
      %435 = llvm.lshr %434, %408 : i32
      %436 = llvm.lshr %427, %428 : i32
      %437 = llvm.and %436, %69 : i32
      %438 = llvm.and %437, %76 : i32
      %439 = llvm.and %437, %68 : i32
      %440 = llvm.shl %439, %67 : i32
      %441 = llvm.or %438, %440 : i32
      %442 = llvm.lshr %441, %408 : i32
      %443 = llvm.and %435, %76 : i32
      %444 = llvm.and %442, %76 : i32
      %445 = llvm.sub %443, %444 : i32
      %446 = llvm.sitofp %445 : i32 to f16
      %447 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %448 = llvm.getelementptr inbounds|nuw %447[%420] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %449 = llvm.load %448 : !llvm.ptr -> f16
      %450 = llvm.fmul %446, %449 : f16
      %451 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %452 = llvm.getelementptr inbounds|nuw %451[%421] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %453 = llvm.load %452 : !llvm.ptr -> f16
      %454 = llvm.fpext %450 : f16 to f32
      %455 = llvm.fpext %453 : f16 to f32
      %456 = llvm.fmul %455, %454 : f32
      %457 = llvm.fcmp "ole" %72, %456 : f32
      %458 = llvm.fcmp "ole" %456, %71 : f32
      %459 = llvm.and %457, %458 : i1
      %460 = llvm.and %412, %459 : i1
      %461 = llvm.fadd %411, %456 : f32
      %462 = llvm.add %410, %74 : i64
      llvm.br ^bb42(%462, %461, %460 : i64, f32, i1)
    ^bb44:  // pred: ^bb42
      %463 = llvm.zext %412 : i1 to i32
      %464 = llvm.mul %409, %84 : i64
      %465 = llvm.add %464, %391 : i64
      %466 = llvm.mul %465, %84 : i64
      %467 = llvm.add %466, %91 : i64
      %468 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %469 = llvm.getelementptr inbounds|nuw %468[%467] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %411, %469 : f32, !llvm.ptr<3>
      %470 = llvm.mul %409, %84 : i64
      %471 = llvm.add %470, %391 : i64
      %472 = llvm.mul %471, %84 : i64
      %473 = llvm.add %472, %91 : i64
      %474 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %475 = llvm.getelementptr inbounds|nuw %474[%473] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %463, %475 : i32, !llvm.ptr<3>
      llvm.br ^bb46
    ^bb45:  // pred: ^bb40
      llvm.br ^bb46
    ^bb46:  // 3 preds: ^bb39, ^bb44, ^bb45
      llvm.br ^bb47
    ^bb47:  // pred: ^bb46
      llvm.cond_br %83, ^bb48, ^bb37
    ^bb48:  // pred: ^bb47
      %476 = llvm.udiv %90, %84 : i64
      %477 = llvm.mul %476, %85 : i64
      %478 = llvm.add %477, %81 : i64
      llvm.cond_br %83, ^bb49, ^bb53
    ^bb49:  // pred: ^bb48
      %479 = llvm.urem %478, %84 : i64
      %480 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %481 = llvm.sext %480 : i32 to i64
      %482 = llvm.mul %481, %79 : i64
      %483 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %484 = llvm.sext %483 : i32 to i64
      %485 = llvm.mul %484, %84 : i64
      %486 = llvm.add %485, %91 : i64
      %487 = llvm.mul %486, %84 : i64
      %488 = llvm.add %487, %479 : i64
      %489 = llvm.udiv %488, %84 : i64
      %490 = llvm.urem %488, %84 : i64
      %491 = llvm.urem %490, %85 : i64
      %492 = llvm.udiv %490, %85 : i64
      %493 = llvm.mul %491, %80 : i64
      %494 = llvm.mul %492, %84 : i64
      %495 = llvm.mul %493, %80 : i64
      %496 = llvm.trunc %495 : i64 to i32
      %497 = llvm.udiv %478, %84 : i64
      llvm.br ^bb50(%497, %75, %83 : i64, f32, i1)
    ^bb50(%498: i64, %499: f32, %500: i1):  // 2 preds: ^bb49, ^bb51
      %501 = llvm.icmp "slt" %498, %arg5 : i64
      llvm.cond_br %501, ^bb51, ^bb52
    ^bb51:  // pred: ^bb50
      %502 = llvm.udiv %498, %77 : i64
      %503 = llvm.mul %498, %78 : i64
      %504 = llvm.add %503, %489 : i64
      %505 = llvm.mul %502, %78 : i64
      %506 = llvm.add %505, %489 : i64
      %507 = llvm.mul %502, %79 : i64
      %508 = llvm.add %507, %488 : i64
      %509 = llvm.add %482, %498 : i64
      %510 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %511 = llvm.getelementptr inbounds|nuw %510[%504] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %512 = llvm.load %511 : !llvm.ptr -> i32
      %513 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %514 = llvm.getelementptr inbounds|nuw %513[%506] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %515 = llvm.load %514 : !llvm.ptr -> i32
      %516 = llvm.trunc %494 : i64 to i32
      %517 = llvm.lshr %512, %516 : i32
      %518 = llvm.and %517, %69 : i32
      %519 = llvm.and %518, %76 : i32
      %520 = llvm.and %518, %68 : i32
      %521 = llvm.shl %520, %67 : i32
      %522 = llvm.or %519, %521 : i32
      %523 = llvm.lshr %522, %496 : i32
      %524 = llvm.lshr %515, %516 : i32
      %525 = llvm.and %524, %69 : i32
      %526 = llvm.and %525, %76 : i32
      %527 = llvm.and %525, %68 : i32
      %528 = llvm.shl %527, %67 : i32
      %529 = llvm.or %526, %528 : i32
      %530 = llvm.lshr %529, %496 : i32
      %531 = llvm.and %523, %76 : i32
      %532 = llvm.and %530, %76 : i32
      %533 = llvm.sub %531, %532 : i32
      %534 = llvm.sitofp %533 : i32 to f16
      %535 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %536 = llvm.getelementptr inbounds|nuw %535[%508] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %537 = llvm.load %536 : !llvm.ptr -> f16
      %538 = llvm.fmul %534, %537 : f16
      %539 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %540 = llvm.getelementptr inbounds|nuw %539[%509] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %541 = llvm.load %540 : !llvm.ptr -> f16
      %542 = llvm.fpext %538 : f16 to f32
      %543 = llvm.fpext %541 : f16 to f32
      %544 = llvm.fmul %543, %542 : f32
      %545 = llvm.fcmp "ole" %72, %544 : f32
      %546 = llvm.fcmp "ole" %544, %71 : f32
      %547 = llvm.and %545, %546 : i1
      %548 = llvm.and %500, %547 : i1
      %549 = llvm.fadd %499, %544 : f32
      %550 = llvm.add %498, %74 : i64
      llvm.br ^bb50(%550, %549, %548 : i64, f32, i1)
    ^bb52:  // pred: ^bb50
      %551 = llvm.zext %500 : i1 to i32
      %552 = llvm.mul %497, %84 : i64
      %553 = llvm.add %552, %479 : i64
      %554 = llvm.mul %553, %84 : i64
      %555 = llvm.add %554, %91 : i64
      %556 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %557 = llvm.getelementptr inbounds|nuw %556[%555] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %499, %557 : f32, !llvm.ptr<3>
      %558 = llvm.mul %497, %84 : i64
      %559 = llvm.add %558, %479 : i64
      %560 = llvm.mul %559, %84 : i64
      %561 = llvm.add %560, %91 : i64
      %562 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %563 = llvm.getelementptr inbounds|nuw %562[%561] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %551, %563 : i32, !llvm.ptr<3>
      llvm.br ^bb37
    ^bb53:  // pred: ^bb48
      llvm.br ^bb37
    ^bb54:  // 2 preds: ^bb0, ^bb38
      llvm.br ^bb55
    ^bb55:  // pred: ^bb54
      nvvm.barrier0
      llvm.cond_br %83, ^bb56, ^bb70
    ^bb56:  // pred: ^bb55
      %564 = llvm.udiv %90, %84 : i64
      %565 = llvm.mul %564, %85 : i64
      llvm.cond_br %83, ^bb57, ^bb69
    ^bb57:  // pred: ^bb56
      %566 = llvm.urem %565, %84 : i64
      %567 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %568 = llvm.sext %567 : i32 to i64
      %569 = llvm.mul %568, %79 : i64
      %570 = llvm.mul %568, %79 : i64
      %571 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %572 = llvm.sext %571 : i32 to i64
      %573 = llvm.mul %572, %84 : i64
      %574 = llvm.add %573, %91 : i64
      %575 = llvm.mul %574, %84 : i64
      %576 = llvm.add %575, %566 : i64
      %577 = llvm.udiv %576, %84 : i64
      %578 = llvm.urem %576, %84 : i64
      %579 = llvm.urem %578, %85 : i64
      %580 = llvm.udiv %578, %85 : i64
      %581 = llvm.mul %579, %80 : i64
      %582 = llvm.mul %580, %84 : i64
      %583 = llvm.mul %581, %80 : i64
      %584 = llvm.trunc %583 : i64 to i32
      %585 = llvm.udiv %565, %84 : i64
      %586 = llvm.icmp "eq" %585, %82 : i64
      %587 = llvm.icmp "ult" %568, %arg6 : i64
      %588 = llvm.icmp "ult" %576, %79 : i64
      %589 = llvm.and %586, %587 : i1
      %590 = llvm.and %589, %588 : i1
      llvm.cond_br %590, ^bb58, ^bb68
    ^bb58:  // pred: ^bb57
      llvm.br ^bb59(%82, %75, %73 : i64, f32, i32)
    ^bb59(%591: i64, %592: f32, %593: i32):  // 2 preds: ^bb58, ^bb60
      %594 = llvm.icmp "slt" %591, %74 : i64
      llvm.cond_br %594, ^bb60, ^bb61
    ^bb60:  // pred: ^bb59
      %595 = llvm.mul %591, %84 : i64
      %596 = llvm.add %595, %566 : i64
      %597 = llvm.mul %596, %84 : i64
      %598 = llvm.add %597, %91 : i64
      %599 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %600 = llvm.getelementptr inbounds|nuw %599[%598] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %601 = llvm.load %600 : !llvm.ptr<3> -> f32
      %602 = llvm.mul %591, %84 : i64
      %603 = llvm.add %602, %566 : i64
      %604 = llvm.mul %603, %84 : i64
      %605 = llvm.add %604, %91 : i64
      %606 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %607 = llvm.getelementptr inbounds|nuw %606[%605] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %608 = llvm.load %607 : !llvm.ptr<3> -> i32
      %609 = llvm.and %593, %608 : i32
      %610 = llvm.fadd %592, %601 : f32
      %611 = llvm.add %591, %81 : i64
      llvm.br ^bb59(%611, %610, %609 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb61:  // pred: ^bb59
      %612 = llvm.icmp "eq" %593, %73 : i32
      llvm.cond_br %612, ^bb62(%592 : f32), ^bb63
    ^bb62(%613: f32):  // 2 preds: ^bb61, ^bb64
      %614 = llvm.fptrunc %613 : f32 to f16
      llvm.br ^bb66
    ^bb63:  // pred: ^bb61
      llvm.br ^bb64(%82, %75 : i64, f32)
    ^bb64(%615: i64, %616: f32):  // 2 preds: ^bb63, ^bb65
      %617 = llvm.icmp "slt" %615, %arg5 : i64
      llvm.cond_br %617, ^bb65, ^bb62(%616 : f32)
    ^bb65:  // pred: ^bb64
      %618 = llvm.udiv %615, %77 : i64
      %619 = llvm.mul %615, %78 : i64
      %620 = llvm.add %619, %577 : i64
      %621 = llvm.mul %618, %78 : i64
      %622 = llvm.add %621, %577 : i64
      %623 = llvm.mul %618, %79 : i64
      %624 = llvm.add %623, %576 : i64
      %625 = llvm.add %569, %615 : i64
      %626 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %627 = llvm.getelementptr inbounds|nuw %626[%620] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %628 = llvm.load %627 : !llvm.ptr -> i32
      %629 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %630 = llvm.getelementptr inbounds|nuw %629[%622] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %631 = llvm.load %630 : !llvm.ptr -> i32
      %632 = llvm.trunc %582 : i64 to i32
      %633 = llvm.lshr %628, %632 : i32
      %634 = llvm.and %633, %69 : i32
      %635 = llvm.and %634, %76 : i32
      %636 = llvm.and %634, %68 : i32
      %637 = llvm.shl %636, %67 : i32
      %638 = llvm.or %635, %637 : i32
      %639 = llvm.lshr %638, %584 : i32
      %640 = llvm.lshr %631, %632 : i32
      %641 = llvm.and %640, %69 : i32
      %642 = llvm.and %641, %76 : i32
      %643 = llvm.and %641, %68 : i32
      %644 = llvm.shl %643, %67 : i32
      %645 = llvm.or %642, %644 : i32
      %646 = llvm.lshr %645, %584 : i32
      %647 = llvm.and %639, %76 : i32
      %648 = llvm.and %646, %76 : i32
      %649 = llvm.sub %647, %648 : i32
      %650 = llvm.sitofp %649 : i32 to f16
      %651 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %652 = llvm.getelementptr inbounds|nuw %651[%624] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %653 = llvm.load %652 : !llvm.ptr -> f16
      %654 = llvm.fmul %650, %653 : f16
      %655 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %656 = llvm.getelementptr inbounds|nuw %655[%625] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %657 = llvm.load %656 : !llvm.ptr -> f16
      %658 = llvm.fpext %654 : f16 to f32
      %659 = llvm.fpext %657 : f16 to f32
      %660 = llvm.fmul %659, %658 : f32
      %661 = llvm.fadd %616, %660 : f32
      %662 = llvm.add %615, %81 : i64
      llvm.br ^bb64(%662, %661 : i64, f32)
    ^bb66:  // pred: ^bb62
      llvm.br ^bb67
    ^bb67:  // pred: ^bb66
      %663 = llvm.add %570, %576 : i64
      %664 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %665 = llvm.getelementptr inbounds|nuw %664[%663] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %614, %665 : f16, !llvm.ptr
      llvm.br ^bb69
    ^bb68:  // pred: ^bb57
      llvm.br ^bb69
    ^bb69:  // 3 preds: ^bb56, ^bb67, ^bb68
      llvm.br ^bb70
    ^bb70:  // 2 preds: ^bb55, ^bb69
      llvm.br ^bb71
    ^bb71:  // pred: ^bb70
      llvm.cond_br %83, ^bb72, ^bb86
    ^bb72:  // pred: ^bb71
      %666 = llvm.udiv %90, %84 : i64
      %667 = llvm.mul %666, %85 : i64
      %668 = llvm.add %667, %81 : i64
      llvm.cond_br %83, ^bb73, ^bb85
    ^bb73:  // pred: ^bb72
      %669 = llvm.urem %668, %84 : i64
      %670 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %671 = llvm.sext %670 : i32 to i64
      %672 = llvm.mul %671, %79 : i64
      %673 = llvm.mul %671, %79 : i64
      %674 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 64> : i32
      %675 = llvm.sext %674 : i32 to i64
      %676 = llvm.mul %675, %84 : i64
      %677 = llvm.add %676, %91 : i64
      %678 = llvm.mul %677, %84 : i64
      %679 = llvm.add %678, %669 : i64
      %680 = llvm.udiv %679, %84 : i64
      %681 = llvm.urem %679, %84 : i64
      %682 = llvm.urem %681, %85 : i64
      %683 = llvm.udiv %681, %85 : i64
      %684 = llvm.mul %682, %80 : i64
      %685 = llvm.mul %683, %84 : i64
      %686 = llvm.mul %684, %80 : i64
      %687 = llvm.trunc %686 : i64 to i32
      %688 = llvm.udiv %668, %84 : i64
      %689 = llvm.icmp "eq" %688, %82 : i64
      %690 = llvm.icmp "ult" %671, %arg6 : i64
      %691 = llvm.icmp "ult" %679, %79 : i64
      %692 = llvm.and %689, %690 : i1
      %693 = llvm.and %692, %691 : i1
      llvm.cond_br %693, ^bb74, ^bb84
    ^bb74:  // pred: ^bb73
      llvm.br ^bb75(%82, %75, %73 : i64, f32, i32)
    ^bb75(%694: i64, %695: f32, %696: i32):  // 2 preds: ^bb74, ^bb76
      %697 = llvm.icmp "slt" %694, %74 : i64
      llvm.cond_br %697, ^bb76, ^bb77
    ^bb76:  // pred: ^bb75
      %698 = llvm.mul %694, %84 : i64
      %699 = llvm.add %698, %669 : i64
      %700 = llvm.mul %699, %84 : i64
      %701 = llvm.add %700, %91 : i64
      %702 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %703 = llvm.getelementptr inbounds|nuw %702[%701] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %704 = llvm.load %703 : !llvm.ptr<3> -> f32
      %705 = llvm.mul %694, %84 : i64
      %706 = llvm.add %705, %669 : i64
      %707 = llvm.mul %706, %84 : i64
      %708 = llvm.add %707, %91 : i64
      %709 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %710 = llvm.getelementptr inbounds|nuw %709[%708] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %711 = llvm.load %710 : !llvm.ptr<3> -> i32
      %712 = llvm.and %696, %711 : i32
      %713 = llvm.fadd %695, %704 : f32
      %714 = llvm.add %694, %81 : i64
      llvm.br ^bb75(%714, %713, %712 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb77:  // pred: ^bb75
      %715 = llvm.icmp "eq" %696, %73 : i32
      llvm.cond_br %715, ^bb78(%695 : f32), ^bb79
    ^bb78(%716: f32):  // 2 preds: ^bb77, ^bb80
      %717 = llvm.fptrunc %716 : f32 to f16
      llvm.br ^bb82
    ^bb79:  // pred: ^bb77
      llvm.br ^bb80(%82, %75 : i64, f32)
    ^bb80(%718: i64, %719: f32):  // 2 preds: ^bb79, ^bb81
      %720 = llvm.icmp "slt" %718, %arg5 : i64
      llvm.cond_br %720, ^bb81, ^bb78(%719 : f32)
    ^bb81:  // pred: ^bb80
      %721 = llvm.udiv %718, %77 : i64
      %722 = llvm.mul %718, %78 : i64
      %723 = llvm.add %722, %680 : i64
      %724 = llvm.mul %721, %78 : i64
      %725 = llvm.add %724, %680 : i64
      %726 = llvm.mul %721, %79 : i64
      %727 = llvm.add %726, %679 : i64
      %728 = llvm.add %672, %718 : i64
      %729 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %730 = llvm.getelementptr inbounds|nuw %729[%723] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %731 = llvm.load %730 : !llvm.ptr -> i32
      %732 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %733 = llvm.getelementptr inbounds|nuw %732[%725] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %734 = llvm.load %733 : !llvm.ptr -> i32
      %735 = llvm.trunc %685 : i64 to i32
      %736 = llvm.lshr %731, %735 : i32
      %737 = llvm.and %736, %69 : i32
      %738 = llvm.and %737, %76 : i32
      %739 = llvm.and %737, %68 : i32
      %740 = llvm.shl %739, %67 : i32
      %741 = llvm.or %738, %740 : i32
      %742 = llvm.lshr %741, %687 : i32
      %743 = llvm.lshr %734, %735 : i32
      %744 = llvm.and %743, %69 : i32
      %745 = llvm.and %744, %76 : i32
      %746 = llvm.and %744, %68 : i32
      %747 = llvm.shl %746, %67 : i32
      %748 = llvm.or %745, %747 : i32
      %749 = llvm.lshr %748, %687 : i32
      %750 = llvm.and %742, %76 : i32
      %751 = llvm.and %749, %76 : i32
      %752 = llvm.sub %750, %751 : i32
      %753 = llvm.sitofp %752 : i32 to f16
      %754 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %755 = llvm.getelementptr inbounds|nuw %754[%727] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %756 = llvm.load %755 : !llvm.ptr -> f16
      %757 = llvm.fmul %753, %756 : f16
      %758 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %759 = llvm.getelementptr inbounds|nuw %758[%728] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %760 = llvm.load %759 : !llvm.ptr -> f16
      %761 = llvm.fpext %757 : f16 to f32
      %762 = llvm.fpext %760 : f16 to f32
      %763 = llvm.fmul %762, %761 : f32
      %764 = llvm.fadd %719, %763 : f32
      %765 = llvm.add %718, %81 : i64
      llvm.br ^bb80(%765, %764 : i64, f32)
    ^bb82:  // pred: ^bb78
      llvm.br ^bb83
    ^bb83:  // pred: ^bb82
      %766 = llvm.add %673, %679 : i64
      %767 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %768 = llvm.getelementptr inbounds|nuw %767[%766] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %717, %768 : f16, !llvm.ptr
      llvm.br ^bb85
    ^bb84:  // pred: ^bb73
      llvm.br ^bb85
    ^bb85:  // 3 preds: ^bb72, ^bb83, ^bb84
      llvm.br ^bb86
    ^bb86:  // 2 preds: ^bb71, ^bb85
      llvm.br ^bb87
    ^bb87:  // pred: ^bb86
      llvm.return
    }
  }
}

