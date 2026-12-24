#loop_unroll = #llvm.loop_unroll<count = 32 : i32>
#loop_annotation = #llvm.loop_annotation<unroll = #loop_unroll>
module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.mlir.global internal @__wg_awq_gemv_0() {addr_space = 3 : i32} : !llvm.array<256 x f32>
    llvm.mlir.global internal @__wg_awq_gemv_1() {addr_space = 3 : i32} : !llvm.array<256 x i32>
    llvm.func @awq_gemv(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: !llvm.ptr, %arg3: !llvm.ptr, %arg4: !llvm.ptr {llvm.noalias}, %arg5: i64, %arg6: i64) attributes {gpu.kernel, gpu.known_block_size = array<i32: 128, 1, 1>, gpu.known_grid_size = array<i32: 512, 1, 1>, nvvm.kernel, nvvm.maxntid = array<i32: 128, 1, 1>} {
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
      %46 = llvm.getelementptr %45[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<256 x f32>
      %47 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %48 = llvm.insertvalue %46, %47[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %49 = llvm.insertvalue %46, %48[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %50 = llvm.mlir.constant(0 : index) : i64
      %51 = llvm.insertvalue %50, %49[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %52 = llvm.mlir.constant(256 : index) : i64
      %53 = llvm.insertvalue %52, %51[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %54 = llvm.mlir.constant(1 : index) : i64
      %55 = llvm.insertvalue %54, %53[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %56 = llvm.mlir.addressof @__wg_awq_gemv_1 : !llvm.ptr<3>
      %57 = llvm.getelementptr %56[0, 0] : (!llvm.ptr<3>) -> !llvm.ptr<3>, !llvm.array<256 x i32>
      %58 = llvm.mlir.poison : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)>
      %59 = llvm.insertvalue %57, %58[0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %60 = llvm.insertvalue %57, %59[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %61 = llvm.mlir.constant(0 : index) : i64
      %62 = llvm.insertvalue %61, %60[2] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %63 = llvm.mlir.constant(256 : index) : i64
      %64 = llvm.insertvalue %63, %62[3, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %65 = llvm.mlir.constant(1 : index) : i64
      %66 = llvm.insertvalue %65, %64[4, 0] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %67 = llvm.mlir.constant(8.000000e+00 : f32) : f32
      %68 = llvm.mlir.constant(-8.000000e+00 : f32) : f32
      %69 = llvm.mlir.constant(1 : i32) : i32
      %70 = llvm.mlir.constant(32 : index) : i64
      %71 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %72 = llvm.mlir.constant(15 : i32) : i32
      %73 = llvm.mlir.constant(128 : index) : i64
      %74 = llvm.mlir.constant(512 : index) : i64
      %75 = llvm.mlir.constant(4096 : index) : i64
      %76 = llvm.mlir.constant(4 : index) : i64
      %77 = llvm.mlir.constant(1 : index) : i64
      %78 = llvm.mlir.constant(8 : index) : i64
      %79 = llvm.mlir.constant(0 : index) : i64
      %80 = llvm.mlir.constant(true) : i1
      %81 = llvm.mlir.constant(2 : index) : i64
      %82 = llvm.mlir.constant(4097 : index) : i64
      %83 = llvm.icmp "ult" %arg5, %82 : i64
      llvm.intr.assume %83 : i1
      %84 = llvm.icmp "ult" %arg6, %81 : i64
      llvm.intr.assume %84 : i1
      llvm.cond_br %80, ^bb1, ^bb42
    ^bb1:  // pred: ^bb0
      llvm.cond_br %80, ^bb2, ^bb2
    ^bb2:  // 2 preds: ^bb1, ^bb1
      %85 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %86 = llvm.sext %85 : i32 to i64
      %87 = llvm.mul %86, %81 : i64
      %88 = llvm.urem %87, %78 : i64
      %89 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %90 = llvm.sext %89 : i32 to i64
      %91 = llvm.mul %90, %75 : i64
      %92 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %93 = llvm.sext %92 : i32 to i64
      %94 = llvm.mul %93, %78 : i64
      %95 = llvm.add %94, %88 : i64
      %96 = llvm.udiv %95, %78 : i64
      %97 = llvm.urem %95, %78 : i64
      %98 = llvm.urem %97, %81 : i64
      %99 = llvm.udiv %97, %81 : i64
      %100 = llvm.mul %98, %76 : i64
      %101 = llvm.mul %99, %78 : i64
      %102 = llvm.add %100, %101 : i64
      %103 = llvm.trunc %102 : i64 to i32
      %104 = llvm.udiv %87, %78 : i64
      llvm.br ^bb3
    ^bb3:  // pred: ^bb2
      llvm.br ^bb4
    ^bb4:  // pred: ^bb3
      llvm.cond_br %80, ^bb5, ^bb5
    ^bb5:  // 2 preds: ^bb4, ^bb4
      %105 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %106 = llvm.sext %105 : i32 to i64
      %107 = llvm.mul %106, %81 : i64
      %108 = llvm.add %107, %77 : i64
      %109 = llvm.urem %108, %78 : i64
      %110 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %111 = llvm.sext %110 : i32 to i64
      %112 = llvm.mul %111, %75 : i64
      %113 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %114 = llvm.sext %113 : i32 to i64
      %115 = llvm.mul %114, %78 : i64
      %116 = llvm.add %115, %109 : i64
      %117 = llvm.udiv %116, %78 : i64
      %118 = llvm.urem %116, %78 : i64
      %119 = llvm.urem %118, %81 : i64
      %120 = llvm.udiv %118, %81 : i64
      %121 = llvm.mul %119, %76 : i64
      %122 = llvm.mul %120, %78 : i64
      %123 = llvm.add %121, %122 : i64
      %124 = llvm.trunc %123 : i64 to i32
      %125 = llvm.udiv %108, %78 : i64
      llvm.br ^bb6
    ^bb6:  // pred: ^bb5
      llvm.br ^bb7
    ^bb7:  // pred: ^bb6
      %126 = llvm.icmp "eq" %104, %125 : i64
      llvm.cond_br %126, ^bb8, ^bb27
    ^bb8:  // pred: ^bb7
      llvm.br ^bb9(%104, %71, %80, %71, %80 : i64, f32, i1, f32, i1)
    ^bb9(%127: i64, %128: f32, %129: i1, %130: f32, %131: i1):  // 2 preds: ^bb8, ^bb13
      %132 = llvm.icmp "slt" %127, %arg5 : i64
      llvm.cond_br %132, ^bb10, ^bb14
    ^bb10:  // pred: ^bb9
      llvm.cond_br %80, ^bb11, ^bb11
    ^bb11:  // 2 preds: ^bb10, ^bb10
      llvm.br ^bb12
    ^bb12:  // pred: ^bb11
      llvm.br ^bb13
    ^bb13:  // pred: ^bb12
      %133 = llvm.udiv %127, %73 : i64
      %134 = llvm.udiv %127, %73 : i64
      %135 = llvm.mul %127, %74 : i64
      %136 = llvm.mul %127, %74 : i64
      %137 = llvm.add %135, %96 : i64
      %138 = llvm.add %136, %117 : i64
      %139 = llvm.mul %133, %74 : i64
      %140 = llvm.mul %134, %74 : i64
      %141 = llvm.add %139, %96 : i64
      %142 = llvm.add %140, %117 : i64
      %143 = llvm.mul %133, %75 : i64
      %144 = llvm.mul %134, %75 : i64
      %145 = llvm.add %143, %95 : i64
      %146 = llvm.add %144, %116 : i64
      %147 = llvm.add %91, %127 : i64
      %148 = llvm.add %112, %127 : i64
      %149 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %150 = llvm.getelementptr inbounds|nuw %149[%137] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %151 = llvm.load %150 : !llvm.ptr -> i32
      %152 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %153 = llvm.getelementptr inbounds|nuw %152[%138] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %154 = llvm.load %153 : !llvm.ptr -> i32
      %155 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %156 = llvm.getelementptr inbounds|nuw %155[%141] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %157 = llvm.load %156 : !llvm.ptr -> i32
      %158 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %159 = llvm.getelementptr inbounds|nuw %158[%142] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %160 = llvm.load %159 : !llvm.ptr -> i32
      %161 = llvm.lshr %151, %103 : i32
      %162 = llvm.lshr %154, %124 : i32
      %163 = llvm.lshr %157, %103 : i32
      %164 = llvm.lshr %160, %124 : i32
      %165 = llvm.and %161, %72 : i32
      %166 = llvm.and %162, %72 : i32
      %167 = llvm.and %163, %72 : i32
      %168 = llvm.and %164, %72 : i32
      %169 = llvm.sub %165, %167 : i32
      %170 = llvm.sub %166, %168 : i32
      %171 = llvm.sitofp %169 : i32 to f16
      %172 = llvm.sitofp %170 : i32 to f16
      %173 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %174 = llvm.getelementptr inbounds|nuw %173[%145] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %175 = llvm.load %174 : !llvm.ptr -> f16
      %176 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %177 = llvm.getelementptr inbounds|nuw %176[%146] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %178 = llvm.load %177 : !llvm.ptr -> f16
      %179 = llvm.fmul %171, %175 : f16
      %180 = llvm.fmul %172, %178 : f16
      %181 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %182 = llvm.getelementptr inbounds|nuw %181[%147] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %183 = llvm.load %182 : !llvm.ptr -> f16
      %184 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %185 = llvm.getelementptr inbounds|nuw %184[%148] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %186 = llvm.load %185 : !llvm.ptr -> f16
      %187 = llvm.fpext %179 : f16 to f32
      %188 = llvm.fpext %180 : f16 to f32
      %189 = llvm.fpext %183 : f16 to f32
      %190 = llvm.fpext %186 : f16 to f32
      %191 = llvm.fmul %189, %187 : f32
      %192 = llvm.fmul %190, %188 : f32
      %193 = llvm.fcmp "ole" %68, %191 : f32
      %194 = llvm.fcmp "ole" %68, %192 : f32
      %195 = llvm.fcmp "ole" %191, %67 : f32
      %196 = llvm.fcmp "ole" %192, %67 : f32
      %197 = llvm.and %193, %195 : i1
      %198 = llvm.and %194, %196 : i1
      %199 = llvm.and %129, %197 : i1
      %200 = llvm.and %131, %198 : i1
      %201 = llvm.fadd %128, %191 : f32
      %202 = llvm.fadd %130, %192 : f32
      %203 = llvm.add %127, %70 : i64
      llvm.br ^bb9(%203, %201, %199, %202, %200 : i64, f32, i1, f32, i1)
    ^bb14:  // pred: ^bb9
      llvm.cond_br %80, ^bb15, ^bb19
    ^bb15:  // pred: ^bb14
      llvm.cond_br %80, ^bb16, ^bb16
    ^bb16:  // 2 preds: ^bb15, ^bb15
      llvm.br ^bb17
    ^bb17:  // pred: ^bb16
      llvm.br ^bb18
    ^bb18:  // pred: ^bb17
      %204 = llvm.zext %129 : i1 to i32
      %205 = llvm.mul %104, %78 : i64
      %206 = llvm.add %205, %88 : i64
      %207 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %208 = llvm.getelementptr inbounds|nuw %207[%206] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %128, %208 : f32, !llvm.ptr<3>
      %209 = llvm.mul %104, %78 : i64
      %210 = llvm.add %209, %88 : i64
      %211 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %212 = llvm.getelementptr inbounds|nuw %211[%210] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %204, %212 : i32, !llvm.ptr<3>
      llvm.br ^bb20
    ^bb19:  // pred: ^bb14
      llvm.br ^bb20
    ^bb20:  // 2 preds: ^bb18, ^bb19
      llvm.cond_br %80, ^bb21, ^bb25
    ^bb21:  // pred: ^bb20
      llvm.cond_br %80, ^bb22, ^bb22
    ^bb22:  // 2 preds: ^bb21, ^bb21
      llvm.br ^bb23
    ^bb23:  // pred: ^bb22
      llvm.br ^bb24
    ^bb24:  // pred: ^bb23
      %213 = llvm.zext %131 : i1 to i32
      %214 = llvm.mul %125, %78 : i64
      %215 = llvm.add %214, %109 : i64
      %216 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %217 = llvm.getelementptr inbounds|nuw %216[%215] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %130, %217 : f32, !llvm.ptr<3>
      %218 = llvm.mul %125, %78 : i64
      %219 = llvm.add %218, %109 : i64
      %220 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %221 = llvm.getelementptr inbounds|nuw %220[%219] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %213, %221 : i32, !llvm.ptr<3>
      llvm.br ^bb26
    ^bb25:  // 4 preds: ^bb20, ^bb35, ^bb40, ^bb41
      llvm.br ^bb26
    ^bb26:  // 2 preds: ^bb24, ^bb25
      llvm.br ^bb42
    ^bb27:  // pred: ^bb7
      llvm.cond_br %80, ^bb28, ^bb34
    ^bb28:  // pred: ^bb27
      %222 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %223 = llvm.sext %222 : i32 to i64
      %224 = llvm.mul %223, %81 : i64
      llvm.cond_br %80, ^bb29, ^bb33
    ^bb29:  // pred: ^bb28
      %225 = llvm.urem %224, %78 : i64
      %226 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %227 = llvm.sext %226 : i32 to i64
      %228 = llvm.mul %227, %75 : i64
      %229 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %230 = llvm.sext %229 : i32 to i64
      %231 = llvm.mul %230, %78 : i64
      %232 = llvm.add %231, %225 : i64
      %233 = llvm.udiv %232, %78 : i64
      %234 = llvm.urem %232, %78 : i64
      %235 = llvm.urem %234, %81 : i64
      %236 = llvm.udiv %234, %81 : i64
      %237 = llvm.mul %235, %76 : i64
      %238 = llvm.mul %236, %78 : i64
      %239 = llvm.add %237, %238 : i64
      %240 = llvm.trunc %239 : i64 to i32
      %241 = llvm.udiv %224, %78 : i64
      llvm.br ^bb30(%241, %71, %80 : i64, f32, i1)
    ^bb30(%242: i64, %243: f32, %244: i1):  // 2 preds: ^bb29, ^bb31
      %245 = llvm.icmp "slt" %242, %arg5 : i64
      llvm.cond_br %245, ^bb31, ^bb32
    ^bb31:  // pred: ^bb30
      %246 = llvm.udiv %242, %73 : i64
      %247 = llvm.mul %242, %74 : i64
      %248 = llvm.add %247, %233 : i64
      %249 = llvm.mul %246, %74 : i64
      %250 = llvm.add %249, %233 : i64
      %251 = llvm.mul %246, %75 : i64
      %252 = llvm.add %251, %232 : i64
      %253 = llvm.add %228, %242 : i64
      %254 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %255 = llvm.getelementptr inbounds|nuw %254[%248] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %256 = llvm.load %255 : !llvm.ptr -> i32
      %257 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %258 = llvm.getelementptr inbounds|nuw %257[%250] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %259 = llvm.load %258 : !llvm.ptr -> i32
      %260 = llvm.lshr %256, %240 : i32
      %261 = llvm.lshr %259, %240 : i32
      %262 = llvm.and %260, %72 : i32
      %263 = llvm.and %261, %72 : i32
      %264 = llvm.sub %262, %263 : i32
      %265 = llvm.sitofp %264 : i32 to f16
      %266 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %267 = llvm.getelementptr inbounds|nuw %266[%252] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %268 = llvm.load %267 : !llvm.ptr -> f16
      %269 = llvm.fmul %265, %268 : f16
      %270 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %271 = llvm.getelementptr inbounds|nuw %270[%253] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %272 = llvm.load %271 : !llvm.ptr -> f16
      %273 = llvm.fpext %269 : f16 to f32
      %274 = llvm.fpext %272 : f16 to f32
      %275 = llvm.fmul %274, %273 : f32
      %276 = llvm.fcmp "ole" %68, %275 : f32
      %277 = llvm.fcmp "ole" %275, %67 : f32
      %278 = llvm.and %276, %277 : i1
      %279 = llvm.and %244, %278 : i1
      %280 = llvm.fadd %243, %275 : f32
      %281 = llvm.add %242, %70 : i64
      llvm.br ^bb30(%281, %280, %279 : i64, f32, i1)
    ^bb32:  // pred: ^bb30
      %282 = llvm.zext %244 : i1 to i32
      %283 = llvm.mul %241, %78 : i64
      %284 = llvm.add %283, %225 : i64
      %285 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %286 = llvm.getelementptr inbounds|nuw %285[%284] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %243, %286 : f32, !llvm.ptr<3>
      %287 = llvm.mul %241, %78 : i64
      %288 = llvm.add %287, %225 : i64
      %289 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %290 = llvm.getelementptr inbounds|nuw %289[%288] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %282, %290 : i32, !llvm.ptr<3>
      llvm.br ^bb34
    ^bb33:  // pred: ^bb28
      llvm.br ^bb34
    ^bb34:  // 3 preds: ^bb27, ^bb32, ^bb33
      llvm.br ^bb35
    ^bb35:  // pred: ^bb34
      llvm.cond_br %80, ^bb36, ^bb25
    ^bb36:  // pred: ^bb35
      %291 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %292 = llvm.sext %291 : i32 to i64
      %293 = llvm.mul %292, %81 : i64
      %294 = llvm.add %293, %77 : i64
      llvm.cond_br %80, ^bb37, ^bb41
    ^bb37:  // pred: ^bb36
      %295 = llvm.urem %294, %78 : i64
      %296 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %297 = llvm.sext %296 : i32 to i64
      %298 = llvm.mul %297, %75 : i64
      %299 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %300 = llvm.sext %299 : i32 to i64
      %301 = llvm.mul %300, %78 : i64
      %302 = llvm.add %301, %295 : i64
      %303 = llvm.udiv %302, %78 : i64
      %304 = llvm.urem %302, %78 : i64
      %305 = llvm.urem %304, %81 : i64
      %306 = llvm.udiv %304, %81 : i64
      %307 = llvm.mul %305, %76 : i64
      %308 = llvm.mul %306, %78 : i64
      %309 = llvm.add %307, %308 : i64
      %310 = llvm.trunc %309 : i64 to i32
      %311 = llvm.udiv %294, %78 : i64
      llvm.br ^bb38(%311, %71, %80 : i64, f32, i1)
    ^bb38(%312: i64, %313: f32, %314: i1):  // 2 preds: ^bb37, ^bb39
      %315 = llvm.icmp "slt" %312, %arg5 : i64
      llvm.cond_br %315, ^bb39, ^bb40
    ^bb39:  // pred: ^bb38
      %316 = llvm.udiv %312, %73 : i64
      %317 = llvm.mul %312, %74 : i64
      %318 = llvm.add %317, %303 : i64
      %319 = llvm.mul %316, %74 : i64
      %320 = llvm.add %319, %303 : i64
      %321 = llvm.mul %316, %75 : i64
      %322 = llvm.add %321, %302 : i64
      %323 = llvm.add %298, %312 : i64
      %324 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %325 = llvm.getelementptr inbounds|nuw %324[%318] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %326 = llvm.load %325 : !llvm.ptr -> i32
      %327 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %328 = llvm.getelementptr inbounds|nuw %327[%320] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %329 = llvm.load %328 : !llvm.ptr -> i32
      %330 = llvm.lshr %326, %310 : i32
      %331 = llvm.lshr %329, %310 : i32
      %332 = llvm.and %330, %72 : i32
      %333 = llvm.and %331, %72 : i32
      %334 = llvm.sub %332, %333 : i32
      %335 = llvm.sitofp %334 : i32 to f16
      %336 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %337 = llvm.getelementptr inbounds|nuw %336[%322] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %338 = llvm.load %337 : !llvm.ptr -> f16
      %339 = llvm.fmul %335, %338 : f16
      %340 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %341 = llvm.getelementptr inbounds|nuw %340[%323] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %342 = llvm.load %341 : !llvm.ptr -> f16
      %343 = llvm.fpext %339 : f16 to f32
      %344 = llvm.fpext %342 : f16 to f32
      %345 = llvm.fmul %344, %343 : f32
      %346 = llvm.fcmp "ole" %68, %345 : f32
      %347 = llvm.fcmp "ole" %345, %67 : f32
      %348 = llvm.and %346, %347 : i1
      %349 = llvm.and %314, %348 : i1
      %350 = llvm.fadd %313, %345 : f32
      %351 = llvm.add %312, %70 : i64
      llvm.br ^bb38(%351, %350, %349 : i64, f32, i1)
    ^bb40:  // pred: ^bb38
      %352 = llvm.zext %314 : i1 to i32
      %353 = llvm.mul %311, %78 : i64
      %354 = llvm.add %353, %295 : i64
      %355 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %356 = llvm.getelementptr inbounds|nuw %355[%354] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %313, %356 : f32, !llvm.ptr<3>
      %357 = llvm.mul %311, %78 : i64
      %358 = llvm.add %357, %295 : i64
      %359 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %360 = llvm.getelementptr inbounds|nuw %359[%358] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %352, %360 : i32, !llvm.ptr<3>
      llvm.br ^bb25
    ^bb41:  // pred: ^bb36
      llvm.br ^bb25
    ^bb42:  // 2 preds: ^bb0, ^bb26
      llvm.br ^bb43
    ^bb43:  // pred: ^bb42
      nvvm.barrier0
      llvm.cond_br %80, ^bb44, ^bb58
    ^bb44:  // pred: ^bb43
      %361 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %362 = llvm.sext %361 : i32 to i64
      %363 = llvm.mul %362, %81 : i64
      llvm.cond_br %80, ^bb45, ^bb57
    ^bb45:  // pred: ^bb44
      %364 = llvm.urem %363, %78 : i64
      %365 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %366 = llvm.sext %365 : i32 to i64
      %367 = llvm.mul %366, %75 : i64
      %368 = llvm.mul %366, %75 : i64
      %369 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %370 = llvm.sext %369 : i32 to i64
      %371 = llvm.mul %370, %78 : i64
      %372 = llvm.add %371, %364 : i64
      %373 = llvm.udiv %372, %78 : i64
      %374 = llvm.urem %372, %78 : i64
      %375 = llvm.urem %374, %81 : i64
      %376 = llvm.udiv %374, %81 : i64
      %377 = llvm.mul %375, %76 : i64
      %378 = llvm.mul %376, %78 : i64
      %379 = llvm.add %377, %378 : i64
      %380 = llvm.trunc %379 : i64 to i32
      %381 = llvm.udiv %363, %78 : i64
      %382 = llvm.icmp "eq" %381, %79 : i64
      %383 = llvm.icmp "ult" %366, %arg6 : i64
      %384 = llvm.icmp "ult" %372, %75 : i64
      %385 = llvm.and %382, %383 : i1
      %386 = llvm.and %385, %384 : i1
      llvm.cond_br %386, ^bb46, ^bb56
    ^bb46:  // pred: ^bb45
      llvm.br ^bb47(%79, %71, %69 : i64, f32, i32)
    ^bb47(%387: i64, %388: f32, %389: i32):  // 2 preds: ^bb46, ^bb48
      %390 = llvm.icmp "slt" %387, %70 : i64
      llvm.cond_br %390, ^bb48, ^bb49
    ^bb48:  // pred: ^bb47
      %391 = llvm.mul %387, %78 : i64
      %392 = llvm.add %391, %364 : i64
      %393 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %394 = llvm.getelementptr inbounds|nuw %393[%392] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %395 = llvm.load %394 : !llvm.ptr<3> -> f32
      %396 = llvm.mul %387, %78 : i64
      %397 = llvm.add %396, %364 : i64
      %398 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %399 = llvm.getelementptr inbounds|nuw %398[%397] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %400 = llvm.load %399 : !llvm.ptr<3> -> i32
      %401 = llvm.and %389, %400 : i32
      %402 = llvm.fadd %388, %395 : f32
      %403 = llvm.add %387, %77 : i64
      llvm.br ^bb47(%403, %402, %401 : i64, f32, i32) {loop_annotation = #loop_annotation}
    ^bb49:  // pred: ^bb47
      %404 = llvm.icmp "eq" %389, %69 : i32
      llvm.cond_br %404, ^bb50(%388 : f32), ^bb51
    ^bb50(%405: f32):  // 2 preds: ^bb49, ^bb52
      %406 = llvm.fptrunc %405 : f32 to f16
      llvm.br ^bb54
    ^bb51:  // pred: ^bb49
      llvm.br ^bb52(%79, %71 : i64, f32)
    ^bb52(%407: i64, %408: f32):  // 2 preds: ^bb51, ^bb53
      %409 = llvm.icmp "slt" %407, %arg5 : i64
      llvm.cond_br %409, ^bb53, ^bb50(%408 : f32)
    ^bb53:  // pred: ^bb52
      %410 = llvm.udiv %407, %73 : i64
      %411 = llvm.mul %407, %74 : i64
      %412 = llvm.add %411, %373 : i64
      %413 = llvm.mul %410, %74 : i64
      %414 = llvm.add %413, %373 : i64
      %415 = llvm.mul %410, %75 : i64
      %416 = llvm.add %415, %372 : i64
      %417 = llvm.add %367, %407 : i64
      %418 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %419 = llvm.getelementptr inbounds|nuw %418[%412] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %420 = llvm.load %419 : !llvm.ptr -> i32
      %421 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %422 = llvm.getelementptr inbounds|nuw %421[%414] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %423 = llvm.load %422 : !llvm.ptr -> i32
      %424 = llvm.lshr %420, %380 : i32
      %425 = llvm.lshr %423, %380 : i32
      %426 = llvm.and %424, %72 : i32
      %427 = llvm.and %425, %72 : i32
      %428 = llvm.sub %426, %427 : i32
      %429 = llvm.sitofp %428 : i32 to f16
      %430 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %431 = llvm.getelementptr inbounds|nuw %430[%416] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %432 = llvm.load %431 : !llvm.ptr -> f16
      %433 = llvm.fmul %429, %432 : f16
      %434 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %435 = llvm.getelementptr inbounds|nuw %434[%417] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %436 = llvm.load %435 : !llvm.ptr -> f16
      %437 = llvm.fpext %433 : f16 to f32
      %438 = llvm.fpext %436 : f16 to f32
      %439 = llvm.fmul %438, %437 : f32
      %440 = llvm.fadd %408, %439 : f32
      %441 = llvm.add %407, %77 : i64
      llvm.br ^bb52(%441, %440 : i64, f32)
    ^bb54:  // pred: ^bb50
      llvm.br ^bb55
    ^bb55:  // pred: ^bb54
      %442 = llvm.add %368, %372 : i64
      %443 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %444 = llvm.getelementptr inbounds|nuw %443[%442] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %406, %444 : f16, !llvm.ptr
      llvm.br ^bb57
    ^bb56:  // pred: ^bb45
      llvm.br ^bb57
    ^bb57:  // 3 preds: ^bb44, ^bb55, ^bb56
      llvm.br ^bb58
    ^bb58:  // 2 preds: ^bb43, ^bb57
      llvm.br ^bb59
    ^bb59:  // pred: ^bb58
      llvm.cond_br %80, ^bb60, ^bb74
    ^bb60:  // pred: ^bb59
      %445 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 128> : i32
      %446 = llvm.sext %445 : i32 to i64
      %447 = llvm.mul %446, %81 : i64
      %448 = llvm.add %447, %77 : i64
      llvm.cond_br %80, ^bb61, ^bb73
    ^bb61:  // pred: ^bb60
      %449 = llvm.urem %448, %78 : i64
      %450 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %451 = llvm.sext %450 : i32 to i64
      %452 = llvm.mul %451, %75 : i64
      %453 = llvm.mul %451, %75 : i64
      %454 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 512> : i32
      %455 = llvm.sext %454 : i32 to i64
      %456 = llvm.mul %455, %78 : i64
      %457 = llvm.add %456, %449 : i64
      %458 = llvm.udiv %457, %78 : i64
      %459 = llvm.urem %457, %78 : i64
      %460 = llvm.urem %459, %81 : i64
      %461 = llvm.udiv %459, %81 : i64
      %462 = llvm.mul %460, %76 : i64
      %463 = llvm.mul %461, %78 : i64
      %464 = llvm.add %462, %463 : i64
      %465 = llvm.trunc %464 : i64 to i32
      %466 = llvm.udiv %448, %78 : i64
      %467 = llvm.icmp "eq" %466, %79 : i64
      %468 = llvm.icmp "ult" %451, %arg6 : i64
      %469 = llvm.icmp "ult" %457, %75 : i64
      %470 = llvm.and %467, %468 : i1
      %471 = llvm.and %470, %469 : i1
      llvm.cond_br %471, ^bb62, ^bb72
    ^bb62:  // pred: ^bb61
      llvm.br ^bb63(%79, %71, %69 : i64, f32, i32)
    ^bb63(%472: i64, %473: f32, %474: i32):  // 2 preds: ^bb62, ^bb64
      %475 = llvm.icmp "slt" %472, %70 : i64
      llvm.cond_br %475, ^bb64, ^bb65
    ^bb64:  // pred: ^bb63
      %476 = llvm.mul %472, %78 : i64
      %477 = llvm.add %476, %449 : i64
      %478 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %479 = llvm.getelementptr inbounds|nuw %478[%477] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %480 = llvm.load %479 : !llvm.ptr<3> -> f32
      %481 = llvm.mul %472, %78 : i64
      %482 = llvm.add %481, %449 : i64
      %483 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %484 = llvm.getelementptr inbounds|nuw %483[%482] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %485 = llvm.load %484 : !llvm.ptr<3> -> i32
      %486 = llvm.and %474, %485 : i32
      %487 = llvm.fadd %473, %480 : f32
      %488 = llvm.add %472, %77 : i64
      llvm.br ^bb63(%488, %487, %486 : i64, f32, i32) {loop_annotation = #loop_annotation}
    ^bb65:  // pred: ^bb63
      %489 = llvm.icmp "eq" %474, %69 : i32
      llvm.cond_br %489, ^bb66(%473 : f32), ^bb67
    ^bb66(%490: f32):  // 2 preds: ^bb65, ^bb68
      %491 = llvm.fptrunc %490 : f32 to f16
      llvm.br ^bb70
    ^bb67:  // pred: ^bb65
      llvm.br ^bb68(%79, %71 : i64, f32)
    ^bb68(%492: i64, %493: f32):  // 2 preds: ^bb67, ^bb69
      %494 = llvm.icmp "slt" %492, %arg5 : i64
      llvm.cond_br %494, ^bb69, ^bb66(%493 : f32)
    ^bb69:  // pred: ^bb68
      %495 = llvm.udiv %492, %73 : i64
      %496 = llvm.mul %492, %74 : i64
      %497 = llvm.add %496, %458 : i64
      %498 = llvm.mul %495, %74 : i64
      %499 = llvm.add %498, %458 : i64
      %500 = llvm.mul %495, %75 : i64
      %501 = llvm.add %500, %457 : i64
      %502 = llvm.add %452, %492 : i64
      %503 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %504 = llvm.getelementptr inbounds|nuw %503[%497] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %505 = llvm.load %504 : !llvm.ptr -> i32
      %506 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %507 = llvm.getelementptr inbounds|nuw %506[%499] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %508 = llvm.load %507 : !llvm.ptr -> i32
      %509 = llvm.lshr %505, %465 : i32
      %510 = llvm.lshr %508, %465 : i32
      %511 = llvm.and %509, %72 : i32
      %512 = llvm.and %510, %72 : i32
      %513 = llvm.sub %511, %512 : i32
      %514 = llvm.sitofp %513 : i32 to f16
      %515 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %516 = llvm.getelementptr inbounds|nuw %515[%501] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %517 = llvm.load %516 : !llvm.ptr -> f16
      %518 = llvm.fmul %514, %517 : f16
      %519 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %520 = llvm.getelementptr inbounds|nuw %519[%502] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %521 = llvm.load %520 : !llvm.ptr -> f16
      %522 = llvm.fpext %518 : f16 to f32
      %523 = llvm.fpext %521 : f16 to f32
      %524 = llvm.fmul %523, %522 : f32
      %525 = llvm.fadd %493, %524 : f32
      %526 = llvm.add %492, %77 : i64
      llvm.br ^bb68(%526, %525 : i64, f32)
    ^bb70:  // pred: ^bb66
      llvm.br ^bb71
    ^bb71:  // pred: ^bb70
      %527 = llvm.add %453, %457 : i64
      %528 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %529 = llvm.getelementptr inbounds|nuw %528[%527] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %491, %529 : f16, !llvm.ptr
      llvm.br ^bb73
    ^bb72:  // pred: ^bb61
      llvm.br ^bb73
    ^bb73:  // 3 preds: ^bb60, ^bb71, ^bb72
      llvm.br ^bb74
    ^bb74:  // 2 preds: ^bb59, ^bb73
      llvm.br ^bb75
    ^bb75:  // pred: ^bb74
      llvm.return
    }
  }
}

