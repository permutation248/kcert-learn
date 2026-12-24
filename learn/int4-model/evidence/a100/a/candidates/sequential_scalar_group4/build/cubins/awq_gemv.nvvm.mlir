#loop_unroll = #llvm.loop_unroll<count = 16 : i32>
#loop_unroll1 = #llvm.loop_unroll<count = 32 : i32>
#loop_annotation = #llvm.loop_annotation<unroll = #loop_unroll>
#loop_annotation1 = #llvm.loop_annotation<unroll = #loop_unroll1>
module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.mlir.global internal @__wg_awq_gemv_0() {addr_space = 3 : i32} : !llvm.array<1024 x f32>
    llvm.mlir.global internal @__wg_awq_gemv_1() {addr_space = 3 : i32} : !llvm.array<1024 x i32>
    llvm.func @awq_gemv(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr, %arg4: !llvm.ptr {llvm.noalias}, %arg5: i64, %arg6: i64) attributes {gpu.kernel, gpu.known_block_size = array<i32: 512, 1, 1>, gpu.known_grid_size = array<i32: 128, 1, 1>, nvvm.kernel, nvvm.maxntid = array<i32: 512, 1, 1>} {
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
      %46 = llvm.getelementptr %45[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<1024 x f32>
      %47 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %48 = llvm.insertvalue %46, %47[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %49 = llvm.insertvalue %46, %48[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %50 = llvm.mlir.constant(0 : index) : i64
      %51 = llvm.insertvalue %50, %49[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %52 = llvm.mlir.constant(1024 : index) : i64
      %53 = llvm.insertvalue %52, %51[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %54 = llvm.mlir.constant(1 : index) : i64
      %55 = llvm.insertvalue %54, %53[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %56 = llvm.mlir.addressof @__wg_awq_gemv_1 : !llvm.ptr<3>
      %57 = llvm.getelementptr %56[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<1024 x i32>
      %58 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %59 = llvm.insertvalue %57, %58[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %60 = llvm.insertvalue %57, %59[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %61 = llvm.mlir.constant(0 : index) : i64
      %62 = llvm.insertvalue %61, %60[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %63 = llvm.mlir.constant(1024 : index) : i64
      %64 = llvm.insertvalue %63, %62[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %65 = llvm.mlir.constant(1 : index) : i64
      %66 = llvm.insertvalue %65, %64[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %67 = llvm.mlir.constant(16 : index) : i64
      %68 = llvm.mlir.constant(8.000000e+00 : f32) : f32
      %69 = llvm.mlir.constant(-8.000000e+00 : f32) : f32
      %70 = llvm.mlir.constant(1 : i32) : i32
      %71 = llvm.mlir.constant(32 : index) : i64
      %72 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %73 = llvm.mlir.constant(15 : i32) : i32
      %74 = llvm.mlir.constant(128 : index) : i64
      %75 = llvm.mlir.constant(512 : index) : i64
      %76 = llvm.mlir.constant(4096 : index) : i64
      %77 = llvm.mlir.constant(1 : index) : i64
      %78 = llvm.mlir.constant(8 : index) : i64
      %79 = llvm.mlir.constant(0 : index) : i64
      %80 = llvm.mlir.constant(true) : i1
      %81 = llvm.mlir.constant(4 : index) : i64
      %82 = llvm.mlir.constant(2 : index) : i64
      %83 = llvm.mlir.constant(4097 : index) : i64
      %84 = llvm.icmp "ult" %arg5, %83 : i64
      llvm.intr.assume %84 : i1
      %85 = llvm.icmp "ult" %arg6, %82 : i64
      llvm.intr.assume %85 : i1
      %86 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 512> : i32
      %87 = llvm.sext %86 : i32 to i64
      %88 = llvm.urem %87, %81 : i64
      llvm.cond_br %80, ^bb1, ^bb54
    ^bb1:  // pred: ^bb0
      llvm.cond_br %80, ^bb2, ^bb2
    ^bb2:  // 2 preds: ^bb1, ^bb1
      %89 = llvm.udiv %87, %81 : i64
      %90 = llvm.mul %89, %82 : i64
      %91 = llvm.urem %90, %78 : i64
      %92 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %93 = llvm.sext %92 : i32 to i64
      %94 = llvm.mul %93, %76 : i64
      %95 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %96 = llvm.sext %95 : i32 to i64
      %97 = llvm.mul %96, %81 : i64
      %98 = llvm.add %97, %88 : i64
      %99 = llvm.mul %98, %78 : i64
      %100 = llvm.add %99, %91 : i64
      %101 = llvm.udiv %100, %78 : i64
      %102 = llvm.urem %100, %78 : i64
      %103 = llvm.urem %102, %82 : i64
      %104 = llvm.udiv %102, %82 : i64
      %105 = llvm.mul %103, %81 : i64
      %106 = llvm.mul %104, %78 : i64
      %107 = llvm.add %105, %106 : i64
      %108 = llvm.trunc %107 : i64 to i32
      %109 = llvm.udiv %90, %78 : i64
      llvm.br ^bb3
    ^bb3:  // pred: ^bb2
      llvm.br ^bb4
    ^bb4:  // pred: ^bb3
      llvm.cond_br %80, ^bb5, ^bb5
    ^bb5:  // 2 preds: ^bb4, ^bb4
      %110 = llvm.udiv %87, %81 : i64
      %111 = llvm.mul %110, %82 : i64
      %112 = llvm.add %111, %77 : i64
      %113 = llvm.urem %112, %78 : i64
      %114 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %115 = llvm.sext %114 : i32 to i64
      %116 = llvm.mul %115, %76 : i64
      %117 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %118 = llvm.sext %117 : i32 to i64
      %119 = llvm.mul %118, %81 : i64
      %120 = llvm.add %119, %88 : i64
      %121 = llvm.mul %120, %78 : i64
      %122 = llvm.add %121, %113 : i64
      %123 = llvm.udiv %122, %78 : i64
      %124 = llvm.urem %122, %78 : i64
      %125 = llvm.urem %124, %82 : i64
      %126 = llvm.udiv %124, %82 : i64
      %127 = llvm.mul %125, %81 : i64
      %128 = llvm.mul %126, %78 : i64
      %129 = llvm.add %127, %128 : i64
      %130 = llvm.trunc %129 : i64 to i32
      %131 = llvm.udiv %112, %78 : i64
      llvm.br ^bb6
    ^bb6:  // pred: ^bb5
      llvm.br ^bb7
    ^bb7:  // pred: ^bb6
      %132 = llvm.icmp "eq" %109, %131 : i64
      llvm.cond_br %132, ^bb8, ^bb39
    ^bb8:  // pred: ^bb7
      llvm.br ^bb9(%109, %72, %80, %72, %80 : i64, f32, i1, f32, i1)
    ^bb9(%133: i64, %134: f32, %135: i1, %136: f32, %137: i1):  // 2 preds: ^bb8, ^bb25
      %138 = llvm.icmp "slt" %133, %71 : i64
      llvm.cond_br %138, ^bb10, ^bb26
    ^bb10:  // pred: ^bb9
      %139 = llvm.udiv %arg5, %75 : i64
      %140 = llvm.mul %139, %75 : i64
      %141 = llvm.add %109, %140 : i64
      llvm.br ^bb11(%79, %134, %135, %136, %137 : i64, f32, i1, f32, i1)
    ^bb11(%142: i64, %143: f32, %144: i1, %145: f32, %146: i1):  // 2 preds: ^bb10, ^bb18
      %147 = llvm.icmp "slt" %142, %139 : i64
      llvm.cond_br %147, ^bb12, ^bb19
    ^bb12:  // pred: ^bb11
      llvm.br ^bb13(%79, %143, %144, %145, %146 : i64, f32, i1, f32, i1)
    ^bb13(%148: i64, %149: f32, %150: i1, %151: f32, %152: i1):  // 2 preds: ^bb12, ^bb17
      %153 = llvm.icmp "slt" %148, %67 : i64
      llvm.cond_br %153, ^bb14, ^bb18
    ^bb14:  // pred: ^bb13
      %154 = llvm.mul %142, %75 : i64
      %155 = llvm.add %109, %154 : i64
      %156 = llvm.mul %148, %71 : i64
      %157 = llvm.add %155, %156 : i64
      llvm.cond_br %80, ^bb15, ^bb15
    ^bb15:  // 2 preds: ^bb14, ^bb14
      llvm.br ^bb16
    ^bb16:  // pred: ^bb15
      llvm.br ^bb17
    ^bb17:  // pred: ^bb16
      %158 = llvm.udiv %157, %74 : i64
      %159 = llvm.udiv %157, %74 : i64
      %160 = llvm.mul %157, %75 : i64
      %161 = llvm.mul %157, %75 : i64
      %162 = llvm.add %160, %101 : i64
      %163 = llvm.add %161, %123 : i64
      %164 = llvm.mul %158, %75 : i64
      %165 = llvm.mul %159, %75 : i64
      %166 = llvm.add %164, %101 : i64
      %167 = llvm.add %165, %123 : i64
      %168 = llvm.mul %158, %76 : i64
      %169 = llvm.mul %159, %76 : i64
      %170 = llvm.add %168, %100 : i64
      %171 = llvm.add %169, %122 : i64
      %172 = llvm.add %94, %157 : i64
      %173 = llvm.add %116, %157 : i64
      %174 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %175 = llvm.getelementptr inbounds|nuw %174[%162] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %176 = llvm.load %175 : !llvm.ptr -> i32
      %177 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %178 = llvm.getelementptr inbounds|nuw %177[%163] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %179 = llvm.load %178 : !llvm.ptr -> i32
      %180 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %181 = llvm.getelementptr inbounds|nuw %180[%166] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %182 = llvm.load %181 : !llvm.ptr -> i32
      %183 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %184 = llvm.getelementptr inbounds|nuw %183[%167] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %185 = llvm.load %184 : !llvm.ptr -> i32
      %186 = llvm.lshr %176, %108 : i32
      %187 = llvm.lshr %179, %130 : i32
      %188 = llvm.lshr %182, %108 : i32
      %189 = llvm.lshr %185, %130 : i32
      %190 = llvm.and %186, %73 : i32
      %191 = llvm.and %187, %73 : i32
      %192 = llvm.and %188, %73 : i32
      %193 = llvm.and %189, %73 : i32
      %194 = llvm.sub %190, %192 : i32
      %195 = llvm.sub %191, %193 : i32
      %196 = llvm.sitofp %194 : i32 to f16
      %197 = llvm.sitofp %195 : i32 to f16
      %198 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %199 = llvm.getelementptr inbounds|nuw %198[%170] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %200 = llvm.load %199 : !llvm.ptr -> f16
      %201 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %202 = llvm.getelementptr inbounds|nuw %201[%171] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %203 = llvm.load %202 : !llvm.ptr -> f16
      %204 = llvm.fmul %196, %200 : f16
      %205 = llvm.fmul %197, %203 : f16
      %206 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %207 = llvm.getelementptr inbounds|nuw %206[%172] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %208 = llvm.load %207 : !llvm.ptr -> f16
      %209 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %210 = llvm.getelementptr inbounds|nuw %209[%173] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %211 = llvm.load %210 : !llvm.ptr -> f16
      %212 = llvm.fpext %204 : f16 to f32
      %213 = llvm.fpext %205 : f16 to f32
      %214 = llvm.fpext %208 : f16 to f32
      %215 = llvm.fpext %211 : f16 to f32
      %216 = llvm.fmul %214, %212 : f32
      %217 = llvm.fmul %215, %213 : f32
      %218 = llvm.fcmp "ole" %69, %216 : f32
      %219 = llvm.fcmp "ole" %69, %217 : f32
      %220 = llvm.fcmp "ole" %216, %68 : f32
      %221 = llvm.fcmp "ole" %217, %68 : f32
      %222 = llvm.and %218, %220 : i1
      %223 = llvm.and %219, %221 : i1
      %224 = llvm.and %150, %222 : i1
      %225 = llvm.and %152, %223 : i1
      %226 = llvm.fadd %149, %216 : f32
      %227 = llvm.fadd %151, %217 : f32
      %228 = llvm.add %148, %77 : i64
      llvm.br ^bb13(%228, %226, %224, %227, %225 : i64, f32, i1, f32, i1) {loop_annotation = #loop_annotation}
    ^bb18:  // pred: ^bb13
      %229 = llvm.add %142, %77 : i64
      llvm.br ^bb11(%229, %149, %150, %151, %152 : i64, f32, i1, f32, i1)
    ^bb19:  // pred: ^bb11
      llvm.br ^bb20(%141, %143, %144, %145, %146 : i64, f32, i1, f32, i1)
    ^bb20(%230: i64, %231: f32, %232: i1, %233: f32, %234: i1):  // 2 preds: ^bb19, ^bb24
      %235 = llvm.icmp "slt" %230, %arg5 : i64
      llvm.cond_br %235, ^bb21, ^bb25
    ^bb21:  // pred: ^bb20
      llvm.cond_br %80, ^bb22, ^bb22
    ^bb22:  // 2 preds: ^bb21, ^bb21
      llvm.br ^bb23
    ^bb23:  // pred: ^bb22
      llvm.br ^bb24
    ^bb24:  // pred: ^bb23
      %236 = llvm.udiv %230, %74 : i64
      %237 = llvm.udiv %230, %74 : i64
      %238 = llvm.mul %230, %75 : i64
      %239 = llvm.mul %230, %75 : i64
      %240 = llvm.add %238, %101 : i64
      %241 = llvm.add %239, %123 : i64
      %242 = llvm.mul %236, %75 : i64
      %243 = llvm.mul %237, %75 : i64
      %244 = llvm.add %242, %101 : i64
      %245 = llvm.add %243, %123 : i64
      %246 = llvm.mul %236, %76 : i64
      %247 = llvm.mul %237, %76 : i64
      %248 = llvm.add %246, %100 : i64
      %249 = llvm.add %247, %122 : i64
      %250 = llvm.add %94, %230 : i64
      %251 = llvm.add %116, %230 : i64
      %252 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %253 = llvm.getelementptr inbounds|nuw %252[%240] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %254 = llvm.load %253 : !llvm.ptr -> i32
      %255 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %256 = llvm.getelementptr inbounds|nuw %255[%241] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %257 = llvm.load %256 : !llvm.ptr -> i32
      %258 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %259 = llvm.getelementptr inbounds|nuw %258[%244] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %260 = llvm.load %259 : !llvm.ptr -> i32
      %261 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %262 = llvm.getelementptr inbounds|nuw %261[%245] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %263 = llvm.load %262 : !llvm.ptr -> i32
      %264 = llvm.lshr %254, %108 : i32
      %265 = llvm.lshr %257, %130 : i32
      %266 = llvm.lshr %260, %108 : i32
      %267 = llvm.lshr %263, %130 : i32
      %268 = llvm.and %264, %73 : i32
      %269 = llvm.and %265, %73 : i32
      %270 = llvm.and %266, %73 : i32
      %271 = llvm.and %267, %73 : i32
      %272 = llvm.sub %268, %270 : i32
      %273 = llvm.sub %269, %271 : i32
      %274 = llvm.sitofp %272 : i32 to f16
      %275 = llvm.sitofp %273 : i32 to f16
      %276 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %277 = llvm.getelementptr inbounds|nuw %276[%248] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %278 = llvm.load %277 : !llvm.ptr -> f16
      %279 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %280 = llvm.getelementptr inbounds|nuw %279[%249] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %281 = llvm.load %280 : !llvm.ptr -> f16
      %282 = llvm.fmul %274, %278 : f16
      %283 = llvm.fmul %275, %281 : f16
      %284 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %285 = llvm.getelementptr inbounds|nuw %284[%250] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %286 = llvm.load %285 : !llvm.ptr -> f16
      %287 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %288 = llvm.getelementptr inbounds|nuw %287[%251] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %289 = llvm.load %288 : !llvm.ptr -> f16
      %290 = llvm.fpext %282 : f16 to f32
      %291 = llvm.fpext %283 : f16 to f32
      %292 = llvm.fpext %286 : f16 to f32
      %293 = llvm.fpext %289 : f16 to f32
      %294 = llvm.fmul %292, %290 : f32
      %295 = llvm.fmul %293, %291 : f32
      %296 = llvm.fcmp "ole" %69, %294 : f32
      %297 = llvm.fcmp "ole" %69, %295 : f32
      %298 = llvm.fcmp "ole" %294, %68 : f32
      %299 = llvm.fcmp "ole" %295, %68 : f32
      %300 = llvm.and %296, %298 : i1
      %301 = llvm.and %297, %299 : i1
      %302 = llvm.and %232, %300 : i1
      %303 = llvm.and %234, %301 : i1
      %304 = llvm.fadd %231, %294 : f32
      %305 = llvm.fadd %233, %295 : f32
      %306 = llvm.add %230, %71 : i64
      llvm.br ^bb20(%306, %304, %302, %305, %303 : i64, f32, i1, f32, i1)
    ^bb25:  // pred: ^bb20
      %307 = llvm.add %133, %71 : i64
      llvm.br ^bb9(%307, %231, %232, %233, %234 : i64, f32, i1, f32, i1)
    ^bb26:  // pred: ^bb9
      llvm.cond_br %80, ^bb27, ^bb31
    ^bb27:  // pred: ^bb26
      llvm.cond_br %80, ^bb28, ^bb28
    ^bb28:  // 2 preds: ^bb27, ^bb27
      llvm.br ^bb29
    ^bb29:  // pred: ^bb28
      llvm.br ^bb30
    ^bb30:  // pred: ^bb29
      %308 = llvm.zext %135 : i1 to i32
      %309 = llvm.mul %109, %78 : i64
      %310 = llvm.add %309, %91 : i64
      %311 = llvm.mul %310, %81 : i64
      %312 = llvm.add %311, %88 : i64
      %313 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %314 = llvm.getelementptr inbounds|nuw %313[%312] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %134, %314 : f32, !llvm.ptr<3>
      %315 = llvm.mul %109, %78 : i64
      %316 = llvm.add %315, %91 : i64
      %317 = llvm.mul %316, %81 : i64
      %318 = llvm.add %317, %88 : i64
      %319 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %320 = llvm.getelementptr inbounds|nuw %319[%318] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %308, %320 : i32, !llvm.ptr<3>
      llvm.br ^bb32
    ^bb31:  // pred: ^bb26
      llvm.br ^bb32
    ^bb32:  // 2 preds: ^bb30, ^bb31
      llvm.cond_br %80, ^bb33, ^bb37
    ^bb33:  // pred: ^bb32
      llvm.cond_br %80, ^bb34, ^bb34
    ^bb34:  // 2 preds: ^bb33, ^bb33
      llvm.br ^bb35
    ^bb35:  // pred: ^bb34
      llvm.br ^bb36
    ^bb36:  // pred: ^bb35
      %321 = llvm.zext %137 : i1 to i32
      %322 = llvm.mul %131, %78 : i64
      %323 = llvm.add %322, %113 : i64
      %324 = llvm.mul %323, %81 : i64
      %325 = llvm.add %324, %88 : i64
      %326 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %327 = llvm.getelementptr inbounds|nuw %326[%325] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %136, %327 : f32, !llvm.ptr<3>
      %328 = llvm.mul %131, %78 : i64
      %329 = llvm.add %328, %113 : i64
      %330 = llvm.mul %329, %81 : i64
      %331 = llvm.add %330, %88 : i64
      %332 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %333 = llvm.getelementptr inbounds|nuw %332[%331] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %321, %333 : i32, !llvm.ptr<3>
      llvm.br ^bb38
    ^bb37:  // 4 preds: ^bb32, ^bb47, ^bb52, ^bb53
      llvm.br ^bb38
    ^bb38:  // 2 preds: ^bb36, ^bb37
      llvm.br ^bb54
    ^bb39:  // pred: ^bb7
      llvm.cond_br %80, ^bb40, ^bb46
    ^bb40:  // pred: ^bb39
      %334 = llvm.udiv %87, %81 : i64
      %335 = llvm.mul %334, %82 : i64
      llvm.cond_br %80, ^bb41, ^bb45
    ^bb41:  // pred: ^bb40
      %336 = llvm.urem %335, %78 : i64
      %337 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %338 = llvm.sext %337 : i32 to i64
      %339 = llvm.mul %338, %76 : i64
      %340 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %341 = llvm.sext %340 : i32 to i64
      %342 = llvm.mul %341, %81 : i64
      %343 = llvm.add %342, %88 : i64
      %344 = llvm.mul %343, %78 : i64
      %345 = llvm.add %344, %336 : i64
      %346 = llvm.udiv %345, %78 : i64
      %347 = llvm.urem %345, %78 : i64
      %348 = llvm.urem %347, %82 : i64
      %349 = llvm.udiv %347, %82 : i64
      %350 = llvm.mul %348, %81 : i64
      %351 = llvm.mul %349, %78 : i64
      %352 = llvm.add %350, %351 : i64
      %353 = llvm.trunc %352 : i64 to i32
      %354 = llvm.udiv %335, %78 : i64
      llvm.br ^bb42(%354, %72, %80 : i64, f32, i1)
    ^bb42(%355: i64, %356: f32, %357: i1):  // 2 preds: ^bb41, ^bb43
      %358 = llvm.icmp "slt" %355, %arg5 : i64
      llvm.cond_br %358, ^bb43, ^bb44
    ^bb43:  // pred: ^bb42
      %359 = llvm.udiv %355, %74 : i64
      %360 = llvm.mul %355, %75 : i64
      %361 = llvm.add %360, %346 : i64
      %362 = llvm.mul %359, %75 : i64
      %363 = llvm.add %362, %346 : i64
      %364 = llvm.mul %359, %76 : i64
      %365 = llvm.add %364, %345 : i64
      %366 = llvm.add %339, %355 : i64
      %367 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %368 = llvm.getelementptr inbounds|nuw %367[%361] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %369 = llvm.load %368 : !llvm.ptr -> i32
      %370 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %371 = llvm.getelementptr inbounds|nuw %370[%363] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %372 = llvm.load %371 : !llvm.ptr -> i32
      %373 = llvm.lshr %369, %353 : i32
      %374 = llvm.lshr %372, %353 : i32
      %375 = llvm.and %373, %73 : i32
      %376 = llvm.and %374, %73 : i32
      %377 = llvm.sub %375, %376 : i32
      %378 = llvm.sitofp %377 : i32 to f16
      %379 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %380 = llvm.getelementptr inbounds|nuw %379[%365] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %381 = llvm.load %380 : !llvm.ptr -> f16
      %382 = llvm.fmul %378, %381 : f16
      %383 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %384 = llvm.getelementptr inbounds|nuw %383[%366] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %385 = llvm.load %384 : !llvm.ptr -> f16
      %386 = llvm.fpext %382 : f16 to f32
      %387 = llvm.fpext %385 : f16 to f32
      %388 = llvm.fmul %387, %386 : f32
      %389 = llvm.fcmp "ole" %69, %388 : f32
      %390 = llvm.fcmp "ole" %388, %68 : f32
      %391 = llvm.and %389, %390 : i1
      %392 = llvm.and %357, %391 : i1
      %393 = llvm.fadd %356, %388 : f32
      %394 = llvm.add %355, %71 : i64
      llvm.br ^bb42(%394, %393, %392 : i64, f32, i1)
    ^bb44:  // pred: ^bb42
      %395 = llvm.zext %357 : i1 to i32
      %396 = llvm.mul %354, %78 : i64
      %397 = llvm.add %396, %336 : i64
      %398 = llvm.mul %397, %81 : i64
      %399 = llvm.add %398, %88 : i64
      %400 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %401 = llvm.getelementptr inbounds|nuw %400[%399] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %356, %401 : f32, !llvm.ptr<3>
      %402 = llvm.mul %354, %78 : i64
      %403 = llvm.add %402, %336 : i64
      %404 = llvm.mul %403, %81 : i64
      %405 = llvm.add %404, %88 : i64
      %406 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %407 = llvm.getelementptr inbounds|nuw %406[%405] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %395, %407 : i32, !llvm.ptr<3>
      llvm.br ^bb46
    ^bb45:  // pred: ^bb40
      llvm.br ^bb46
    ^bb46:  // 3 preds: ^bb39, ^bb44, ^bb45
      llvm.br ^bb47
    ^bb47:  // pred: ^bb46
      llvm.cond_br %80, ^bb48, ^bb37
    ^bb48:  // pred: ^bb47
      %408 = llvm.udiv %87, %81 : i64
      %409 = llvm.mul %408, %82 : i64
      %410 = llvm.add %409, %77 : i64
      llvm.cond_br %80, ^bb49, ^bb53
    ^bb49:  // pred: ^bb48
      %411 = llvm.urem %410, %78 : i64
      %412 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %413 = llvm.sext %412 : i32 to i64
      %414 = llvm.mul %413, %76 : i64
      %415 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %416 = llvm.sext %415 : i32 to i64
      %417 = llvm.mul %416, %81 : i64
      %418 = llvm.add %417, %88 : i64
      %419 = llvm.mul %418, %78 : i64
      %420 = llvm.add %419, %411 : i64
      %421 = llvm.udiv %420, %78 : i64
      %422 = llvm.urem %420, %78 : i64
      %423 = llvm.urem %422, %82 : i64
      %424 = llvm.udiv %422, %82 : i64
      %425 = llvm.mul %423, %81 : i64
      %426 = llvm.mul %424, %78 : i64
      %427 = llvm.add %425, %426 : i64
      %428 = llvm.trunc %427 : i64 to i32
      %429 = llvm.udiv %410, %78 : i64
      llvm.br ^bb50(%429, %72, %80 : i64, f32, i1)
    ^bb50(%430: i64, %431: f32, %432: i1):  // 2 preds: ^bb49, ^bb51
      %433 = llvm.icmp "slt" %430, %arg5 : i64
      llvm.cond_br %433, ^bb51, ^bb52
    ^bb51:  // pred: ^bb50
      %434 = llvm.udiv %430, %74 : i64
      %435 = llvm.mul %430, %75 : i64
      %436 = llvm.add %435, %421 : i64
      %437 = llvm.mul %434, %75 : i64
      %438 = llvm.add %437, %421 : i64
      %439 = llvm.mul %434, %76 : i64
      %440 = llvm.add %439, %420 : i64
      %441 = llvm.add %414, %430 : i64
      %442 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %443 = llvm.getelementptr inbounds|nuw %442[%436] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %444 = llvm.load %443 : !llvm.ptr -> i32
      %445 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %446 = llvm.getelementptr inbounds|nuw %445[%438] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %447 = llvm.load %446 : !llvm.ptr -> i32
      %448 = llvm.lshr %444, %428 : i32
      %449 = llvm.lshr %447, %428 : i32
      %450 = llvm.and %448, %73 : i32
      %451 = llvm.and %449, %73 : i32
      %452 = llvm.sub %450, %451 : i32
      %453 = llvm.sitofp %452 : i32 to f16
      %454 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %455 = llvm.getelementptr inbounds|nuw %454[%440] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %456 = llvm.load %455 : !llvm.ptr -> f16
      %457 = llvm.fmul %453, %456 : f16
      %458 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %459 = llvm.getelementptr inbounds|nuw %458[%441] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %460 = llvm.load %459 : !llvm.ptr -> f16
      %461 = llvm.fpext %457 : f16 to f32
      %462 = llvm.fpext %460 : f16 to f32
      %463 = llvm.fmul %462, %461 : f32
      %464 = llvm.fcmp "ole" %69, %463 : f32
      %465 = llvm.fcmp "ole" %463, %68 : f32
      %466 = llvm.and %464, %465 : i1
      %467 = llvm.and %432, %466 : i1
      %468 = llvm.fadd %431, %463 : f32
      %469 = llvm.add %430, %71 : i64
      llvm.br ^bb50(%469, %468, %467 : i64, f32, i1)
    ^bb52:  // pred: ^bb50
      %470 = llvm.zext %432 : i1 to i32
      %471 = llvm.mul %429, %78 : i64
      %472 = llvm.add %471, %411 : i64
      %473 = llvm.mul %472, %81 : i64
      %474 = llvm.add %473, %88 : i64
      %475 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %476 = llvm.getelementptr inbounds|nuw %475[%474] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %431, %476 : f32, !llvm.ptr<3>
      %477 = llvm.mul %429, %78 : i64
      %478 = llvm.add %477, %411 : i64
      %479 = llvm.mul %478, %81 : i64
      %480 = llvm.add %479, %88 : i64
      %481 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %482 = llvm.getelementptr inbounds|nuw %481[%480] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %470, %482 : i32, !llvm.ptr<3>
      llvm.br ^bb37
    ^bb53:  // pred: ^bb48
      llvm.br ^bb37
    ^bb54:  // 2 preds: ^bb0, ^bb38
      llvm.br ^bb55
    ^bb55:  // pred: ^bb54
      nvvm.barrier0
      llvm.cond_br %80, ^bb56, ^bb70
    ^bb56:  // pred: ^bb55
      %483 = llvm.udiv %87, %81 : i64
      %484 = llvm.mul %483, %82 : i64
      llvm.cond_br %80, ^bb57, ^bb69
    ^bb57:  // pred: ^bb56
      %485 = llvm.urem %484, %78 : i64
      %486 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %487 = llvm.sext %486 : i32 to i64
      %488 = llvm.mul %487, %76 : i64
      %489 = llvm.mul %487, %76 : i64
      %490 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %491 = llvm.sext %490 : i32 to i64
      %492 = llvm.mul %491, %81 : i64
      %493 = llvm.add %492, %88 : i64
      %494 = llvm.mul %493, %78 : i64
      %495 = llvm.add %494, %485 : i64
      %496 = llvm.udiv %495, %78 : i64
      %497 = llvm.urem %495, %78 : i64
      %498 = llvm.urem %497, %82 : i64
      %499 = llvm.udiv %497, %82 : i64
      %500 = llvm.mul %498, %81 : i64
      %501 = llvm.mul %499, %78 : i64
      %502 = llvm.add %500, %501 : i64
      %503 = llvm.trunc %502 : i64 to i32
      %504 = llvm.udiv %484, %78 : i64
      %505 = llvm.icmp "eq" %504, %79 : i64
      %506 = llvm.icmp "ult" %487, %arg6 : i64
      %507 = llvm.icmp "ult" %495, %76 : i64
      %508 = llvm.and %505, %506 : i1
      %509 = llvm.and %508, %507 : i1
      llvm.cond_br %509, ^bb58, ^bb68
    ^bb58:  // pred: ^bb57
      llvm.br ^bb59(%79, %72, %70 : i64, f32, i32)
    ^bb59(%510: i64, %511: f32, %512: i32):  // 2 preds: ^bb58, ^bb60
      %513 = llvm.icmp "slt" %510, %71 : i64
      llvm.cond_br %513, ^bb60, ^bb61
    ^bb60:  // pred: ^bb59
      %514 = llvm.mul %510, %78 : i64
      %515 = llvm.add %514, %485 : i64
      %516 = llvm.mul %515, %81 : i64
      %517 = llvm.add %516, %88 : i64
      %518 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %519 = llvm.getelementptr inbounds|nuw %518[%517] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %520 = llvm.load %519 : !llvm.ptr<3> -> f32
      %521 = llvm.mul %510, %78 : i64
      %522 = llvm.add %521, %485 : i64
      %523 = llvm.mul %522, %81 : i64
      %524 = llvm.add %523, %88 : i64
      %525 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %526 = llvm.getelementptr inbounds|nuw %525[%524] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %527 = llvm.load %526 : !llvm.ptr<3> -> i32
      %528 = llvm.and %512, %527 : i32
      %529 = llvm.fadd %511, %520 : f32
      %530 = llvm.add %510, %77 : i64
      llvm.br ^bb59(%530, %529, %528 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb61:  // pred: ^bb59
      %531 = llvm.icmp "eq" %512, %70 : i32
      llvm.cond_br %531, ^bb62(%511 : f32), ^bb63
    ^bb62(%532: f32):  // 2 preds: ^bb61, ^bb64
      %533 = llvm.fptrunc %532 : f32 to f16
      llvm.br ^bb66
    ^bb63:  // pred: ^bb61
      llvm.br ^bb64(%79, %72 : i64, f32)
    ^bb64(%534: i64, %535: f32):  // 2 preds: ^bb63, ^bb65
      %536 = llvm.icmp "slt" %534, %arg5 : i64
      llvm.cond_br %536, ^bb65, ^bb62(%535 : f32)
    ^bb65:  // pred: ^bb64
      %537 = llvm.udiv %534, %74 : i64
      %538 = llvm.mul %534, %75 : i64
      %539 = llvm.add %538, %496 : i64
      %540 = llvm.mul %537, %75 : i64
      %541 = llvm.add %540, %496 : i64
      %542 = llvm.mul %537, %76 : i64
      %543 = llvm.add %542, %495 : i64
      %544 = llvm.add %488, %534 : i64
      %545 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %546 = llvm.getelementptr inbounds|nuw %545[%539] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %547 = llvm.load %546 : !llvm.ptr -> i32
      %548 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %549 = llvm.getelementptr inbounds|nuw %548[%541] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %550 = llvm.load %549 : !llvm.ptr -> i32
      %551 = llvm.lshr %547, %503 : i32
      %552 = llvm.lshr %550, %503 : i32
      %553 = llvm.and %551, %73 : i32
      %554 = llvm.and %552, %73 : i32
      %555 = llvm.sub %553, %554 : i32
      %556 = llvm.sitofp %555 : i32 to f16
      %557 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %558 = llvm.getelementptr inbounds|nuw %557[%543] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %559 = llvm.load %558 : !llvm.ptr -> f16
      %560 = llvm.fmul %556, %559 : f16
      %561 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %562 = llvm.getelementptr inbounds|nuw %561[%544] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %563 = llvm.load %562 : !llvm.ptr -> f16
      %564 = llvm.fpext %560 : f16 to f32
      %565 = llvm.fpext %563 : f16 to f32
      %566 = llvm.fmul %565, %564 : f32
      %567 = llvm.fadd %535, %566 : f32
      %568 = llvm.add %534, %77 : i64
      llvm.br ^bb64(%568, %567 : i64, f32)
    ^bb66:  // pred: ^bb62
      llvm.br ^bb67
    ^bb67:  // pred: ^bb66
      %569 = llvm.add %489, %495 : i64
      %570 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %571 = llvm.getelementptr inbounds|nuw %570[%569] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %533, %571 : f16, !llvm.ptr
      llvm.br ^bb69
    ^bb68:  // pred: ^bb57
      llvm.br ^bb69
    ^bb69:  // 3 preds: ^bb56, ^bb67, ^bb68
      llvm.br ^bb70
    ^bb70:  // 2 preds: ^bb55, ^bb69
      llvm.br ^bb71
    ^bb71:  // pred: ^bb70
      llvm.cond_br %80, ^bb72, ^bb86
    ^bb72:  // pred: ^bb71
      %572 = llvm.udiv %87, %81 : i64
      %573 = llvm.mul %572, %82 : i64
      %574 = llvm.add %573, %77 : i64
      llvm.cond_br %80, ^bb73, ^bb85
    ^bb73:  // pred: ^bb72
      %575 = llvm.urem %574, %78 : i64
      %576 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %577 = llvm.sext %576 : i32 to i64
      %578 = llvm.mul %577, %76 : i64
      %579 = llvm.mul %577, %76 : i64
      %580 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %581 = llvm.sext %580 : i32 to i64
      %582 = llvm.mul %581, %81 : i64
      %583 = llvm.add %582, %88 : i64
      %584 = llvm.mul %583, %78 : i64
      %585 = llvm.add %584, %575 : i64
      %586 = llvm.udiv %585, %78 : i64
      %587 = llvm.urem %585, %78 : i64
      %588 = llvm.urem %587, %82 : i64
      %589 = llvm.udiv %587, %82 : i64
      %590 = llvm.mul %588, %81 : i64
      %591 = llvm.mul %589, %78 : i64
      %592 = llvm.add %590, %591 : i64
      %593 = llvm.trunc %592 : i64 to i32
      %594 = llvm.udiv %574, %78 : i64
      %595 = llvm.icmp "eq" %594, %79 : i64
      %596 = llvm.icmp "ult" %577, %arg6 : i64
      %597 = llvm.icmp "ult" %585, %76 : i64
      %598 = llvm.and %595, %596 : i1
      %599 = llvm.and %598, %597 : i1
      llvm.cond_br %599, ^bb74, ^bb84
    ^bb74:  // pred: ^bb73
      llvm.br ^bb75(%79, %72, %70 : i64, f32, i32)
    ^bb75(%600: i64, %601: f32, %602: i32):  // 2 preds: ^bb74, ^bb76
      %603 = llvm.icmp "slt" %600, %71 : i64
      llvm.cond_br %603, ^bb76, ^bb77
    ^bb76:  // pred: ^bb75
      %604 = llvm.mul %600, %78 : i64
      %605 = llvm.add %604, %575 : i64
      %606 = llvm.mul %605, %81 : i64
      %607 = llvm.add %606, %88 : i64
      %608 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %609 = llvm.getelementptr inbounds|nuw %608[%607] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %610 = llvm.load %609 : !llvm.ptr<3> -> f32
      %611 = llvm.mul %600, %78 : i64
      %612 = llvm.add %611, %575 : i64
      %613 = llvm.mul %612, %81 : i64
      %614 = llvm.add %613, %88 : i64
      %615 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %616 = llvm.getelementptr inbounds|nuw %615[%614] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %617 = llvm.load %616 : !llvm.ptr<3> -> i32
      %618 = llvm.and %602, %617 : i32
      %619 = llvm.fadd %601, %610 : f32
      %620 = llvm.add %600, %77 : i64
      llvm.br ^bb75(%620, %619, %618 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb77:  // pred: ^bb75
      %621 = llvm.icmp "eq" %602, %70 : i32
      llvm.cond_br %621, ^bb78(%601 : f32), ^bb79
    ^bb78(%622: f32):  // 2 preds: ^bb77, ^bb80
      %623 = llvm.fptrunc %622 : f32 to f16
      llvm.br ^bb82
    ^bb79:  // pred: ^bb77
      llvm.br ^bb80(%79, %72 : i64, f32)
    ^bb80(%624: i64, %625: f32):  // 2 preds: ^bb79, ^bb81
      %626 = llvm.icmp "slt" %624, %arg5 : i64
      llvm.cond_br %626, ^bb81, ^bb78(%625 : f32)
    ^bb81:  // pred: ^bb80
      %627 = llvm.udiv %624, %74 : i64
      %628 = llvm.mul %624, %75 : i64
      %629 = llvm.add %628, %586 : i64
      %630 = llvm.mul %627, %75 : i64
      %631 = llvm.add %630, %586 : i64
      %632 = llvm.mul %627, %76 : i64
      %633 = llvm.add %632, %585 : i64
      %634 = llvm.add %578, %624 : i64
      %635 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %636 = llvm.getelementptr inbounds|nuw %635[%629] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %637 = llvm.load %636 : !llvm.ptr -> i32
      %638 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %639 = llvm.getelementptr inbounds|nuw %638[%631] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %640 = llvm.load %639 : !llvm.ptr -> i32
      %641 = llvm.lshr %637, %593 : i32
      %642 = llvm.lshr %640, %593 : i32
      %643 = llvm.and %641, %73 : i32
      %644 = llvm.and %642, %73 : i32
      %645 = llvm.sub %643, %644 : i32
      %646 = llvm.sitofp %645 : i32 to f16
      %647 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %648 = llvm.getelementptr inbounds|nuw %647[%633] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %649 = llvm.load %648 : !llvm.ptr -> f16
      %650 = llvm.fmul %646, %649 : f16
      %651 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %652 = llvm.getelementptr inbounds|nuw %651[%634] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %653 = llvm.load %652 : !llvm.ptr -> f16
      %654 = llvm.fpext %650 : f16 to f32
      %655 = llvm.fpext %653 : f16 to f32
      %656 = llvm.fmul %655, %654 : f32
      %657 = llvm.fadd %625, %656 : f32
      %658 = llvm.add %624, %77 : i64
      llvm.br ^bb80(%658, %657 : i64, f32)
    ^bb82:  // pred: ^bb78
      llvm.br ^bb83
    ^bb83:  // pred: ^bb82
      %659 = llvm.add %579, %585 : i64
      %660 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %661 = llvm.getelementptr inbounds|nuw %660[%659] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %623, %661 : f16, !llvm.ptr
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

