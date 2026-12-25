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
      %67 = llvm.mlir.constant(8.000000e+00 : f32) : f32
      %68 = llvm.mlir.constant(-8.000000e+00 : f32) : f32
      %69 = llvm.mlir.constant(1 : i32) : i32
      %70 = llvm.mlir.constant(32 : index) : i64
      %71 = llvm.mlir.constant(0.000000e+00 : f32) : f32
      %72 = llvm.mlir.constant(15 : i32) : i32
      %73 = llvm.mlir.constant(128 : index) : i64
      %74 = llvm.mlir.constant(512 : index) : i64
      %75 = llvm.mlir.constant(4096 : index) : i64
      %76 = llvm.mlir.constant(16 : index) : i64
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
      %94 = llvm.mul %93, %75 : i64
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
      %105 = llvm.mul %103, %76 : i64
      %106 = llvm.mul %104, %81 : i64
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
      %116 = llvm.mul %115, %75 : i64
      %117 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %118 = llvm.sext %117 : i32 to i64
      %119 = llvm.mul %118, %81 : i64
      %120 = llvm.add %119, %88 : i64
      %121 = llvm.mul %120, %78 : i64
      %122 = llvm.add %121, %113 : i64
      %123 = llvm.udiv %112, %78 : i64
      llvm.br ^bb6
    ^bb6:  // pred: ^bb5
      llvm.br ^bb7
    ^bb7:  // pred: ^bb6
      %124 = llvm.icmp "eq" %109, %123 : i64
      llvm.cond_br %124, ^bb8, ^bb39
    ^bb8:  // pred: ^bb7
      llvm.br ^bb9(%109, %71, %80, %71, %80 : i64, f32, i1, f32, i1)
    ^bb9(%125: i64, %126: f32, %127: i1, %128: f32, %129: i1):  // 2 preds: ^bb8, ^bb25
      %130 = llvm.icmp "slt" %125, %70 : i64
      llvm.cond_br %130, ^bb10, ^bb26
    ^bb10:  // pred: ^bb9
      %131 = llvm.udiv %arg5, %74 : i64
      %132 = llvm.mul %131, %74 : i64
      %133 = llvm.add %109, %132 : i64
      llvm.br ^bb11(%79, %126, %127, %128, %129 : i64, f32, i1, f32, i1)
    ^bb11(%134: i64, %135: f32, %136: i1, %137: f32, %138: i1):  // 2 preds: ^bb10, ^bb18
      %139 = llvm.icmp "slt" %134, %131 : i64
      llvm.cond_br %139, ^bb12, ^bb19
    ^bb12:  // pred: ^bb11
      llvm.br ^bb13(%79, %135, %136, %137, %138 : i64, f32, i1, f32, i1)
    ^bb13(%140: i64, %141: f32, %142: i1, %143: f32, %144: i1):  // 2 preds: ^bb12, ^bb17
      %145 = llvm.icmp "slt" %140, %76 : i64
      llvm.cond_br %145, ^bb14, ^bb18
    ^bb14:  // pred: ^bb13
      %146 = llvm.mul %134, %74 : i64
      %147 = llvm.add %109, %146 : i64
      %148 = llvm.mul %140, %70 : i64
      %149 = llvm.add %147, %148 : i64
      llvm.cond_br %80, ^bb15, ^bb15
    ^bb15:  // 2 preds: ^bb14, ^bb14
      llvm.br ^bb16
    ^bb16:  // pred: ^bb15
      llvm.br ^bb17
    ^bb17:  // pred: ^bb16
      %150 = llvm.udiv %149, %73 : i64
      %151 = llvm.udiv %149, %73 : i64
      %152 = llvm.mul %149, %74 : i64
      %153 = llvm.add %152, %101 : i64
      %154 = llvm.mul %150, %74 : i64
      %155 = llvm.add %154, %101 : i64
      %156 = llvm.mul %150, %75 : i64
      %157 = llvm.mul %151, %75 : i64
      %158 = llvm.add %156, %100 : i64
      %159 = llvm.add %157, %122 : i64
      %160 = llvm.add %94, %149 : i64
      %161 = llvm.add %116, %149 : i64
      %162 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %163 = llvm.getelementptr inbounds|nuw %162[%153] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %164 = llvm.load %163 : !llvm.ptr -> i32
      %165 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %166 = llvm.getelementptr inbounds|nuw %165[%155] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %167 = llvm.load %166 : !llvm.ptr -> i32
      %168 = llvm.inline_asm "{ .reg .b32 a, b, d; shr.u32 a, $2, $4; and.b32 a, a, 0x000f000f; or.b32 a, a, 0x64006400; shr.u32 b, $3, $4; and.b32 b, b, 0x000f000f; or.b32 b, b, 0xe400e400; add.rn.f16x2 d, a, b; mov.b32 {$0, $1}, d; }", "=h,=h,r,r,r" %164, %167, %108 : (i32, i32, i32) -> !llvm.struct<(f16, f16)>
      %169 = llvm.extractvalue %168[0] : !llvm.struct<(f16, f16)> 
      %170 = llvm.extractvalue %168[1] : !llvm.struct<(f16, f16)> 
      %171 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %172 = llvm.getelementptr inbounds|nuw %171[%158] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %173 = llvm.load %172 : !llvm.ptr -> f16
      %174 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %175 = llvm.getelementptr inbounds|nuw %174[%159] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %176 = llvm.load %175 : !llvm.ptr -> f16
      %177 = llvm.fmul %169, %173 : f16
      %178 = llvm.fmul %170, %176 : f16
      %179 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %180 = llvm.getelementptr inbounds|nuw %179[%160] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %181 = llvm.load %180 : !llvm.ptr -> f16
      %182 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %183 = llvm.getelementptr inbounds|nuw %182[%161] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %184 = llvm.load %183 : !llvm.ptr -> f16
      %185 = llvm.fpext %177 : f16 to f32
      %186 = llvm.fpext %178 : f16 to f32
      %187 = llvm.fpext %181 : f16 to f32
      %188 = llvm.fpext %184 : f16 to f32
      %189 = llvm.fmul %187, %185 : f32
      %190 = llvm.fmul %188, %186 : f32
      %191 = llvm.fcmp "ole" %68, %189 : f32
      %192 = llvm.fcmp "ole" %68, %190 : f32
      %193 = llvm.fcmp "ole" %189, %67 : f32
      %194 = llvm.fcmp "ole" %190, %67 : f32
      %195 = llvm.and %191, %193 : i1
      %196 = llvm.and %192, %194 : i1
      %197 = llvm.and %142, %195 : i1
      %198 = llvm.and %144, %196 : i1
      %199 = llvm.fadd %141, %189 : f32
      %200 = llvm.fadd %143, %190 : f32
      %201 = llvm.add %140, %77 : i64
      llvm.br ^bb13(%201, %199, %197, %200, %198 : i64, f32, i1, f32, i1) {loop_annotation = #loop_annotation}
    ^bb18:  // pred: ^bb13
      %202 = llvm.add %134, %77 : i64
      llvm.br ^bb11(%202, %141, %142, %143, %144 : i64, f32, i1, f32, i1)
    ^bb19:  // pred: ^bb11
      llvm.br ^bb20(%133, %135, %136, %137, %138 : i64, f32, i1, f32, i1)
    ^bb20(%203: i64, %204: f32, %205: i1, %206: f32, %207: i1):  // 2 preds: ^bb19, ^bb24
      %208 = llvm.icmp "slt" %203, %arg5 : i64
      llvm.cond_br %208, ^bb21, ^bb25
    ^bb21:  // pred: ^bb20
      llvm.cond_br %80, ^bb22, ^bb22
    ^bb22:  // 2 preds: ^bb21, ^bb21
      llvm.br ^bb23
    ^bb23:  // pred: ^bb22
      llvm.br ^bb24
    ^bb24:  // pred: ^bb23
      %209 = llvm.udiv %203, %73 : i64
      %210 = llvm.udiv %203, %73 : i64
      %211 = llvm.mul %203, %74 : i64
      %212 = llvm.add %211, %101 : i64
      %213 = llvm.mul %209, %74 : i64
      %214 = llvm.add %213, %101 : i64
      %215 = llvm.mul %209, %75 : i64
      %216 = llvm.mul %210, %75 : i64
      %217 = llvm.add %215, %100 : i64
      %218 = llvm.add %216, %122 : i64
      %219 = llvm.add %94, %203 : i64
      %220 = llvm.add %116, %203 : i64
      %221 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %222 = llvm.getelementptr inbounds|nuw %221[%212] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %223 = llvm.load %222 : !llvm.ptr -> i32
      %224 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %225 = llvm.getelementptr inbounds|nuw %224[%214] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %226 = llvm.load %225 : !llvm.ptr -> i32
      %227 = llvm.inline_asm "{ .reg .b32 a, b, d; shr.u32 a, $2, $4; and.b32 a, a, 0x000f000f; or.b32 a, a, 0x64006400; shr.u32 b, $3, $4; and.b32 b, b, 0x000f000f; or.b32 b, b, 0xe400e400; add.rn.f16x2 d, a, b; mov.b32 {$0, $1}, d; }", "=h,=h,r,r,r" %223, %226, %108 : (i32, i32, i32) -> !llvm.struct<(f16, f16)>
      %228 = llvm.extractvalue %227[0] : !llvm.struct<(f16, f16)> 
      %229 = llvm.extractvalue %227[1] : !llvm.struct<(f16, f16)> 
      %230 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %231 = llvm.getelementptr inbounds|nuw %230[%217] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %232 = llvm.load %231 : !llvm.ptr -> f16
      %233 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %234 = llvm.getelementptr inbounds|nuw %233[%218] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %235 = llvm.load %234 : !llvm.ptr -> f16
      %236 = llvm.fmul %228, %232 : f16
      %237 = llvm.fmul %229, %235 : f16
      %238 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %239 = llvm.getelementptr inbounds|nuw %238[%219] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %240 = llvm.load %239 : !llvm.ptr -> f16
      %241 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %242 = llvm.getelementptr inbounds|nuw %241[%220] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %243 = llvm.load %242 : !llvm.ptr -> f16
      %244 = llvm.fpext %236 : f16 to f32
      %245 = llvm.fpext %237 : f16 to f32
      %246 = llvm.fpext %240 : f16 to f32
      %247 = llvm.fpext %243 : f16 to f32
      %248 = llvm.fmul %246, %244 : f32
      %249 = llvm.fmul %247, %245 : f32
      %250 = llvm.fcmp "ole" %68, %248 : f32
      %251 = llvm.fcmp "ole" %68, %249 : f32
      %252 = llvm.fcmp "ole" %248, %67 : f32
      %253 = llvm.fcmp "ole" %249, %67 : f32
      %254 = llvm.and %250, %252 : i1
      %255 = llvm.and %251, %253 : i1
      %256 = llvm.and %205, %254 : i1
      %257 = llvm.and %207, %255 : i1
      %258 = llvm.fadd %204, %248 : f32
      %259 = llvm.fadd %206, %249 : f32
      %260 = llvm.add %203, %70 : i64
      llvm.br ^bb20(%260, %258, %256, %259, %257 : i64, f32, i1, f32, i1)
    ^bb25:  // pred: ^bb20
      %261 = llvm.add %125, %70 : i64
      llvm.br ^bb9(%261, %204, %205, %206, %207 : i64, f32, i1, f32, i1)
    ^bb26:  // pred: ^bb9
      llvm.cond_br %80, ^bb27, ^bb31
    ^bb27:  // pred: ^bb26
      llvm.cond_br %80, ^bb28, ^bb28
    ^bb28:  // 2 preds: ^bb27, ^bb27
      llvm.br ^bb29
    ^bb29:  // pred: ^bb28
      llvm.br ^bb30
    ^bb30:  // pred: ^bb29
      %262 = llvm.zext %127 : i1 to i32
      %263 = llvm.mul %109, %78 : i64
      %264 = llvm.add %263, %91 : i64
      %265 = llvm.mul %264, %81 : i64
      %266 = llvm.add %265, %88 : i64
      %267 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %268 = llvm.getelementptr inbounds|nuw %267[%266] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %126, %268 : f32, !llvm.ptr<3>
      %269 = llvm.mul %109, %78 : i64
      %270 = llvm.add %269, %91 : i64
      %271 = llvm.mul %270, %81 : i64
      %272 = llvm.add %271, %88 : i64
      %273 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %274 = llvm.getelementptr inbounds|nuw %273[%272] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %262, %274 : i32, !llvm.ptr<3>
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
      %275 = llvm.zext %129 : i1 to i32
      %276 = llvm.mul %123, %78 : i64
      %277 = llvm.add %276, %113 : i64
      %278 = llvm.mul %277, %81 : i64
      %279 = llvm.add %278, %88 : i64
      %280 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %281 = llvm.getelementptr inbounds|nuw %280[%279] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %128, %281 : f32, !llvm.ptr<3>
      %282 = llvm.mul %123, %78 : i64
      %283 = llvm.add %282, %113 : i64
      %284 = llvm.mul %283, %81 : i64
      %285 = llvm.add %284, %88 : i64
      %286 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %287 = llvm.getelementptr inbounds|nuw %286[%285] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %275, %287 : i32, !llvm.ptr<3>
      llvm.br ^bb38
    ^bb37:  // 4 preds: ^bb32, ^bb47, ^bb52, ^bb53
      llvm.br ^bb38
    ^bb38:  // 2 preds: ^bb36, ^bb37
      llvm.br ^bb54
    ^bb39:  // pred: ^bb7
      llvm.cond_br %80, ^bb40, ^bb46
    ^bb40:  // pred: ^bb39
      %288 = llvm.udiv %87, %81 : i64
      %289 = llvm.mul %288, %82 : i64
      llvm.cond_br %80, ^bb41, ^bb45
    ^bb41:  // pred: ^bb40
      %290 = llvm.urem %289, %78 : i64
      %291 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %292 = llvm.sext %291 : i32 to i64
      %293 = llvm.mul %292, %75 : i64
      %294 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %295 = llvm.sext %294 : i32 to i64
      %296 = llvm.mul %295, %81 : i64
      %297 = llvm.add %296, %88 : i64
      %298 = llvm.mul %297, %78 : i64
      %299 = llvm.add %298, %290 : i64
      %300 = llvm.udiv %299, %78 : i64
      %301 = llvm.urem %299, %78 : i64
      %302 = llvm.urem %301, %82 : i64
      %303 = llvm.udiv %301, %82 : i64
      %304 = llvm.mul %302, %76 : i64
      %305 = llvm.mul %303, %81 : i64
      %306 = llvm.add %304, %305 : i64
      %307 = llvm.trunc %306 : i64 to i32
      %308 = llvm.udiv %289, %78 : i64
      llvm.br ^bb42(%308, %71, %80 : i64, f32, i1)
    ^bb42(%309: i64, %310: f32, %311: i1):  // 2 preds: ^bb41, ^bb43
      %312 = llvm.icmp "slt" %309, %arg5 : i64
      llvm.cond_br %312, ^bb43, ^bb44
    ^bb43:  // pred: ^bb42
      %313 = llvm.udiv %309, %73 : i64
      %314 = llvm.mul %309, %74 : i64
      %315 = llvm.add %314, %300 : i64
      %316 = llvm.mul %313, %74 : i64
      %317 = llvm.add %316, %300 : i64
      %318 = llvm.mul %313, %75 : i64
      %319 = llvm.add %318, %299 : i64
      %320 = llvm.add %293, %309 : i64
      %321 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %322 = llvm.getelementptr inbounds|nuw %321[%315] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %323 = llvm.load %322 : !llvm.ptr -> i32
      %324 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %325 = llvm.getelementptr inbounds|nuw %324[%317] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %326 = llvm.load %325 : !llvm.ptr -> i32
      %327 = llvm.lshr %323, %307 : i32
      %328 = llvm.lshr %326, %307 : i32
      %329 = llvm.and %327, %72 : i32
      %330 = llvm.and %328, %72 : i32
      %331 = llvm.sub %329, %330 : i32
      %332 = llvm.sitofp %331 : i32 to f16
      %333 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %334 = llvm.getelementptr inbounds|nuw %333[%319] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %335 = llvm.load %334 : !llvm.ptr -> f16
      %336 = llvm.fmul %332, %335 : f16
      %337 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %338 = llvm.getelementptr inbounds|nuw %337[%320] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %339 = llvm.load %338 : !llvm.ptr -> f16
      %340 = llvm.fpext %336 : f16 to f32
      %341 = llvm.fpext %339 : f16 to f32
      %342 = llvm.fmul %341, %340 : f32
      %343 = llvm.fcmp "ole" %68, %342 : f32
      %344 = llvm.fcmp "ole" %342, %67 : f32
      %345 = llvm.and %343, %344 : i1
      %346 = llvm.and %311, %345 : i1
      %347 = llvm.fadd %310, %342 : f32
      %348 = llvm.add %309, %70 : i64
      llvm.br ^bb42(%348, %347, %346 : i64, f32, i1)
    ^bb44:  // pred: ^bb42
      %349 = llvm.zext %311 : i1 to i32
      %350 = llvm.mul %308, %78 : i64
      %351 = llvm.add %350, %290 : i64
      %352 = llvm.mul %351, %81 : i64
      %353 = llvm.add %352, %88 : i64
      %354 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %355 = llvm.getelementptr inbounds|nuw %354[%353] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %310, %355 : f32, !llvm.ptr<3>
      %356 = llvm.mul %308, %78 : i64
      %357 = llvm.add %356, %290 : i64
      %358 = llvm.mul %357, %81 : i64
      %359 = llvm.add %358, %88 : i64
      %360 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %361 = llvm.getelementptr inbounds|nuw %360[%359] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %349, %361 : i32, !llvm.ptr<3>
      llvm.br ^bb46
    ^bb45:  // pred: ^bb40
      llvm.br ^bb46
    ^bb46:  // 3 preds: ^bb39, ^bb44, ^bb45
      llvm.br ^bb47
    ^bb47:  // pred: ^bb46
      llvm.cond_br %80, ^bb48, ^bb37
    ^bb48:  // pred: ^bb47
      %362 = llvm.udiv %87, %81 : i64
      %363 = llvm.mul %362, %82 : i64
      %364 = llvm.add %363, %77 : i64
      llvm.cond_br %80, ^bb49, ^bb53
    ^bb49:  // pred: ^bb48
      %365 = llvm.urem %364, %78 : i64
      %366 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %367 = llvm.sext %366 : i32 to i64
      %368 = llvm.mul %367, %75 : i64
      %369 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %370 = llvm.sext %369 : i32 to i64
      %371 = llvm.mul %370, %81 : i64
      %372 = llvm.add %371, %88 : i64
      %373 = llvm.mul %372, %78 : i64
      %374 = llvm.add %373, %365 : i64
      %375 = llvm.udiv %374, %78 : i64
      %376 = llvm.urem %374, %78 : i64
      %377 = llvm.urem %376, %82 : i64
      %378 = llvm.udiv %376, %82 : i64
      %379 = llvm.mul %377, %76 : i64
      %380 = llvm.mul %378, %81 : i64
      %381 = llvm.add %379, %380 : i64
      %382 = llvm.trunc %381 : i64 to i32
      %383 = llvm.udiv %364, %78 : i64
      llvm.br ^bb50(%383, %71, %80 : i64, f32, i1)
    ^bb50(%384: i64, %385: f32, %386: i1):  // 2 preds: ^bb49, ^bb51
      %387 = llvm.icmp "slt" %384, %arg5 : i64
      llvm.cond_br %387, ^bb51, ^bb52
    ^bb51:  // pred: ^bb50
      %388 = llvm.udiv %384, %73 : i64
      %389 = llvm.mul %384, %74 : i64
      %390 = llvm.add %389, %375 : i64
      %391 = llvm.mul %388, %74 : i64
      %392 = llvm.add %391, %375 : i64
      %393 = llvm.mul %388, %75 : i64
      %394 = llvm.add %393, %374 : i64
      %395 = llvm.add %368, %384 : i64
      %396 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %397 = llvm.getelementptr inbounds|nuw %396[%390] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %398 = llvm.load %397 : !llvm.ptr -> i32
      %399 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %400 = llvm.getelementptr inbounds|nuw %399[%392] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %401 = llvm.load %400 : !llvm.ptr -> i32
      %402 = llvm.lshr %398, %382 : i32
      %403 = llvm.lshr %401, %382 : i32
      %404 = llvm.and %402, %72 : i32
      %405 = llvm.and %403, %72 : i32
      %406 = llvm.sub %404, %405 : i32
      %407 = llvm.sitofp %406 : i32 to f16
      %408 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %409 = llvm.getelementptr inbounds|nuw %408[%394] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %410 = llvm.load %409 : !llvm.ptr -> f16
      %411 = llvm.fmul %407, %410 : f16
      %412 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %413 = llvm.getelementptr inbounds|nuw %412[%395] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %414 = llvm.load %413 : !llvm.ptr -> f16
      %415 = llvm.fpext %411 : f16 to f32
      %416 = llvm.fpext %414 : f16 to f32
      %417 = llvm.fmul %416, %415 : f32
      %418 = llvm.fcmp "ole" %68, %417 : f32
      %419 = llvm.fcmp "ole" %417, %67 : f32
      %420 = llvm.and %418, %419 : i1
      %421 = llvm.and %386, %420 : i1
      %422 = llvm.fadd %385, %417 : f32
      %423 = llvm.add %384, %70 : i64
      llvm.br ^bb50(%423, %422, %421 : i64, f32, i1)
    ^bb52:  // pred: ^bb50
      %424 = llvm.zext %386 : i1 to i32
      %425 = llvm.mul %383, %78 : i64
      %426 = llvm.add %425, %365 : i64
      %427 = llvm.mul %426, %81 : i64
      %428 = llvm.add %427, %88 : i64
      %429 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %430 = llvm.getelementptr inbounds|nuw %429[%428] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      llvm.store %385, %430 : f32, !llvm.ptr<3>
      %431 = llvm.mul %383, %78 : i64
      %432 = llvm.add %431, %365 : i64
      %433 = llvm.mul %432, %81 : i64
      %434 = llvm.add %433, %88 : i64
      %435 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %436 = llvm.getelementptr inbounds|nuw %435[%434] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      llvm.store %424, %436 : i32, !llvm.ptr<3>
      llvm.br ^bb37
    ^bb53:  // pred: ^bb48
      llvm.br ^bb37
    ^bb54:  // 2 preds: ^bb0, ^bb38
      llvm.br ^bb55
    ^bb55:  // pred: ^bb54
      nvvm.barrier0
      llvm.cond_br %80, ^bb56, ^bb70
    ^bb56:  // pred: ^bb55
      %437 = llvm.udiv %87, %81 : i64
      %438 = llvm.mul %437, %82 : i64
      llvm.cond_br %80, ^bb57, ^bb69
    ^bb57:  // pred: ^bb56
      %439 = llvm.urem %438, %78 : i64
      %440 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %441 = llvm.sext %440 : i32 to i64
      %442 = llvm.mul %441, %75 : i64
      %443 = llvm.mul %441, %75 : i64
      %444 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %445 = llvm.sext %444 : i32 to i64
      %446 = llvm.mul %445, %81 : i64
      %447 = llvm.add %446, %88 : i64
      %448 = llvm.mul %447, %78 : i64
      %449 = llvm.add %448, %439 : i64
      %450 = llvm.udiv %449, %78 : i64
      %451 = llvm.urem %449, %78 : i64
      %452 = llvm.urem %451, %82 : i64
      %453 = llvm.udiv %451, %82 : i64
      %454 = llvm.mul %452, %76 : i64
      %455 = llvm.mul %453, %81 : i64
      %456 = llvm.add %454, %455 : i64
      %457 = llvm.trunc %456 : i64 to i32
      %458 = llvm.udiv %438, %78 : i64
      %459 = llvm.icmp "eq" %458, %79 : i64
      %460 = llvm.icmp "ult" %441, %arg6 : i64
      %461 = llvm.icmp "ult" %449, %75 : i64
      %462 = llvm.and %459, %460 : i1
      %463 = llvm.and %462, %461 : i1
      llvm.cond_br %463, ^bb58, ^bb68
    ^bb58:  // pred: ^bb57
      llvm.br ^bb59(%79, %71, %69 : i64, f32, i32)
    ^bb59(%464: i64, %465: f32, %466: i32):  // 2 preds: ^bb58, ^bb60
      %467 = llvm.icmp "slt" %464, %70 : i64
      llvm.cond_br %467, ^bb60, ^bb61
    ^bb60:  // pred: ^bb59
      %468 = llvm.mul %464, %78 : i64
      %469 = llvm.add %468, %439 : i64
      %470 = llvm.mul %469, %81 : i64
      %471 = llvm.add %470, %88 : i64
      %472 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %473 = llvm.getelementptr inbounds|nuw %472[%471] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %474 = llvm.load %473 : !llvm.ptr<3> -> f32
      %475 = llvm.mul %464, %78 : i64
      %476 = llvm.add %475, %439 : i64
      %477 = llvm.mul %476, %81 : i64
      %478 = llvm.add %477, %88 : i64
      %479 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %480 = llvm.getelementptr inbounds|nuw %479[%478] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %481 = llvm.load %480 : !llvm.ptr<3> -> i32
      %482 = llvm.and %466, %481 : i32
      %483 = llvm.fadd %465, %474 : f32
      %484 = llvm.add %464, %77 : i64
      llvm.br ^bb59(%484, %483, %482 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb61:  // pred: ^bb59
      %485 = llvm.icmp "eq" %466, %69 : i32
      llvm.cond_br %485, ^bb62(%465 : f32), ^bb63
    ^bb62(%486: f32):  // 2 preds: ^bb61, ^bb64
      %487 = llvm.fptrunc %486 : f32 to f16
      llvm.br ^bb66
    ^bb63:  // pred: ^bb61
      llvm.br ^bb64(%79, %71 : i64, f32)
    ^bb64(%488: i64, %489: f32):  // 2 preds: ^bb63, ^bb65
      %490 = llvm.icmp "slt" %488, %arg5 : i64
      llvm.cond_br %490, ^bb65, ^bb62(%489 : f32)
    ^bb65:  // pred: ^bb64
      %491 = llvm.udiv %488, %73 : i64
      %492 = llvm.mul %488, %74 : i64
      %493 = llvm.add %492, %450 : i64
      %494 = llvm.mul %491, %74 : i64
      %495 = llvm.add %494, %450 : i64
      %496 = llvm.mul %491, %75 : i64
      %497 = llvm.add %496, %449 : i64
      %498 = llvm.add %442, %488 : i64
      %499 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %500 = llvm.getelementptr inbounds|nuw %499[%493] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %501 = llvm.load %500 : !llvm.ptr -> i32
      %502 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %503 = llvm.getelementptr inbounds|nuw %502[%495] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %504 = llvm.load %503 : !llvm.ptr -> i32
      %505 = llvm.lshr %501, %457 : i32
      %506 = llvm.lshr %504, %457 : i32
      %507 = llvm.and %505, %72 : i32
      %508 = llvm.and %506, %72 : i32
      %509 = llvm.sub %507, %508 : i32
      %510 = llvm.sitofp %509 : i32 to f16
      %511 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %512 = llvm.getelementptr inbounds|nuw %511[%497] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %513 = llvm.load %512 : !llvm.ptr -> f16
      %514 = llvm.fmul %510, %513 : f16
      %515 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %516 = llvm.getelementptr inbounds|nuw %515[%498] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %517 = llvm.load %516 : !llvm.ptr -> f16
      %518 = llvm.fpext %514 : f16 to f32
      %519 = llvm.fpext %517 : f16 to f32
      %520 = llvm.fmul %519, %518 : f32
      %521 = llvm.fadd %489, %520 : f32
      %522 = llvm.add %488, %77 : i64
      llvm.br ^bb64(%522, %521 : i64, f32)
    ^bb66:  // pred: ^bb62
      llvm.br ^bb67
    ^bb67:  // pred: ^bb66
      %523 = llvm.add %443, %449 : i64
      %524 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %525 = llvm.getelementptr inbounds|nuw %524[%523] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %487, %525 : f16, !llvm.ptr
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
      %526 = llvm.udiv %87, %81 : i64
      %527 = llvm.mul %526, %82 : i64
      %528 = llvm.add %527, %77 : i64
      llvm.cond_br %80, ^bb73, ^bb85
    ^bb73:  // pred: ^bb72
      %529 = llvm.urem %528, %78 : i64
      %530 = nvvm.read.ptx.sreg.ctaid.y range <i32, 0, 1> : i32
      %531 = llvm.sext %530 : i32 to i64
      %532 = llvm.mul %531, %75 : i64
      %533 = llvm.mul %531, %75 : i64
      %534 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 128> : i32
      %535 = llvm.sext %534 : i32 to i64
      %536 = llvm.mul %535, %81 : i64
      %537 = llvm.add %536, %88 : i64
      %538 = llvm.mul %537, %78 : i64
      %539 = llvm.add %538, %529 : i64
      %540 = llvm.udiv %539, %78 : i64
      %541 = llvm.urem %539, %78 : i64
      %542 = llvm.urem %541, %82 : i64
      %543 = llvm.udiv %541, %82 : i64
      %544 = llvm.mul %542, %76 : i64
      %545 = llvm.mul %543, %81 : i64
      %546 = llvm.add %544, %545 : i64
      %547 = llvm.trunc %546 : i64 to i32
      %548 = llvm.udiv %528, %78 : i64
      %549 = llvm.icmp "eq" %548, %79 : i64
      %550 = llvm.icmp "ult" %531, %arg6 : i64
      %551 = llvm.icmp "ult" %539, %75 : i64
      %552 = llvm.and %549, %550 : i1
      %553 = llvm.and %552, %551 : i1
      llvm.cond_br %553, ^bb74, ^bb84
    ^bb74:  // pred: ^bb73
      llvm.br ^bb75(%79, %71, %69 : i64, f32, i32)
    ^bb75(%554: i64, %555: f32, %556: i32):  // 2 preds: ^bb74, ^bb76
      %557 = llvm.icmp "slt" %554, %70 : i64
      llvm.cond_br %557, ^bb76, ^bb77
    ^bb76:  // pred: ^bb75
      %558 = llvm.mul %554, %78 : i64
      %559 = llvm.add %558, %529 : i64
      %560 = llvm.mul %559, %81 : i64
      %561 = llvm.add %560, %88 : i64
      %562 = llvm.extractvalue %55[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %563 = llvm.getelementptr inbounds|nuw %562[%561] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, f32
      %564 = llvm.load %563 : !llvm.ptr<3> -> f32
      %565 = llvm.mul %554, %78 : i64
      %566 = llvm.add %565, %529 : i64
      %567 = llvm.mul %566, %81 : i64
      %568 = llvm.add %567, %88 : i64
      %569 = llvm.extractvalue %66[1] : !llvm.struct<(ptr<3>, ptr<3>, i64, array<1 x i64>, array<1 x i64>)> 
      %570 = llvm.getelementptr inbounds|nuw %569[%568] : (!llvm.ptr<3>, i64) -> !llvm.ptr<3>, i32
      %571 = llvm.load %570 : !llvm.ptr<3> -> i32
      %572 = llvm.and %556, %571 : i32
      %573 = llvm.fadd %555, %564 : f32
      %574 = llvm.add %554, %77 : i64
      llvm.br ^bb75(%574, %573, %572 : i64, f32, i32) {loop_annotation = #loop_annotation1}
    ^bb77:  // pred: ^bb75
      %575 = llvm.icmp "eq" %556, %69 : i32
      llvm.cond_br %575, ^bb78(%555 : f32), ^bb79
    ^bb78(%576: f32):  // 2 preds: ^bb77, ^bb80
      %577 = llvm.fptrunc %576 : f32 to f16
      llvm.br ^bb82
    ^bb79:  // pred: ^bb77
      llvm.br ^bb80(%79, %71 : i64, f32)
    ^bb80(%578: i64, %579: f32):  // 2 preds: ^bb79, ^bb81
      %580 = llvm.icmp "slt" %578, %arg5 : i64
      llvm.cond_br %580, ^bb81, ^bb78(%579 : f32)
    ^bb81:  // pred: ^bb80
      %581 = llvm.udiv %578, %73 : i64
      %582 = llvm.mul %578, %74 : i64
      %583 = llvm.add %582, %540 : i64
      %584 = llvm.mul %581, %74 : i64
      %585 = llvm.add %584, %540 : i64
      %586 = llvm.mul %581, %75 : i64
      %587 = llvm.add %586, %539 : i64
      %588 = llvm.add %532, %578 : i64
      %589 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %590 = llvm.getelementptr inbounds|nuw %589[%583] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %591 = llvm.load %590 : !llvm.ptr -> i32
      %592 = llvm.extractvalue %35[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %593 = llvm.getelementptr inbounds|nuw %592[%585] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %594 = llvm.load %593 : !llvm.ptr -> i32
      %595 = llvm.lshr %591, %547 : i32
      %596 = llvm.lshr %594, %547 : i32
      %597 = llvm.and %595, %72 : i32
      %598 = llvm.and %596, %72 : i32
      %599 = llvm.sub %597, %598 : i32
      %600 = llvm.sitofp %599 : i32 to f16
      %601 = llvm.extractvalue %26[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %602 = llvm.getelementptr inbounds|nuw %601[%587] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %603 = llvm.load %602 : !llvm.ptr -> f16
      %604 = llvm.fmul %600, %603 : f16
      %605 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %606 = llvm.getelementptr inbounds|nuw %605[%588] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      %607 = llvm.load %606 : !llvm.ptr -> f16
      %608 = llvm.fpext %604 : f16 to f32
      %609 = llvm.fpext %607 : f16 to f32
      %610 = llvm.fmul %609, %608 : f32
      %611 = llvm.fadd %579, %610 : f32
      %612 = llvm.add %578, %77 : i64
      llvm.br ^bb80(%612, %611 : i64, f32)
    ^bb82:  // pred: ^bb78
      llvm.br ^bb83
    ^bb83:  // pred: ^bb82
      %613 = llvm.add %533, %539 : i64
      %614 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %615 = llvm.getelementptr inbounds|nuw %614[%613] : (!llvm.ptr, i64) -> !llvm.ptr, f16
      llvm.store %577, %615 : f16, !llvm.ptr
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

