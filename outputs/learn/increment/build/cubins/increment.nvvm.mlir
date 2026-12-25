module attributes {gpu.container_module} {
  gpu.module @device [#nvvm.target<O = 3, chip = "sm_80", features = "+ptx80">] {
    llvm.func @increment(%arg0: !llvm.ptr {llvm.noalias}, %arg1: !llvm.ptr {llvm.noalias}, %arg2: i64) attributes {gpu.kernel, gpu.known_block_size = array<i32: 8, 1, 1>, gpu.known_grid_size = array<i32: 2, 1, 1>, nvvm.kernel, nvvm.maxntid = array<i32: 8, 1, 1>} {
      %0 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %1 = llvm.insertvalue %arg1, %0[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %2 = llvm.insertvalue %arg1, %1[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %3 = llvm.mlir.constant(0 : index) : i64
      %4 = llvm.insertvalue %3, %2[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %5 = llvm.mlir.constant(4 : index) : i64
      %6 = llvm.insertvalue %5, %4[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %7 = llvm.mlir.constant(1 : index) : i64
      %8 = llvm.insertvalue %7, %6[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %9 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)>
      %10 = llvm.insertvalue %arg0, %9[0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %11 = llvm.insertvalue %arg0, %10[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %12 = llvm.mlir.constant(0 : index) : i64
      %13 = llvm.insertvalue %12, %11[2] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %14 = llvm.mlir.constant(4 : index) : i64
      %15 = llvm.insertvalue %14, %13[3, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %16 = llvm.mlir.constant(1 : index) : i64
      %17 = llvm.insertvalue %16, %15[4, 0] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %18 = llvm.mlir.constant(15 : index) : i64
      %19 = llvm.mlir.constant(4 : index) : i64
      %20 = llvm.mlir.constant(3 : index) : i64
      %21 = llvm.mlir.constant(2 : index) : i64
      %22 = llvm.mlir.constant(1 : i32) : i32
      %23 = llvm.mlir.constant(1 : index) : i64
      %24 = llvm.mlir.constant(0 : index) : i64
      %25 = llvm.mlir.constant(5 : index) : i64
      %26 = llvm.icmp "ult" %arg2, %25 : i64
      llvm.intr.assume %26 : i1
      %27 = nvvm.read.ptx.sreg.ctaid.x range <i32, 0, 2> : i32
      %28 = llvm.sext %27 : i32 to i64
      %29 = nvvm.read.ptx.sreg.tid.x range <i32, 0, 8> : i32
      %30 = llvm.sext %29 : i32 to i64
      %31 = nvvm.read.ptx.sreg.ntid.x range <i32, 1, 9> : i32
      %32 = llvm.sext %31 : i32 to i64
      %33 = nvvm.read.ptx.sreg.nctaid.x range <i32, 1, 3> : i32
      %34 = llvm.sext %33 : i32 to i64
      %35 = llvm.mul %28, %32 : i64
      %36 = llvm.add %35, %30 : i64
      %37 = llvm.mul %34, %32 : i64
      %38 = llvm.udiv %arg2, %19 : i64
      %39 = llvm.mul %38, %19 : i64
      %40 = llvm.add %39, %36 : i64
      llvm.br ^bb1(%36 : i64)
    ^bb1(%41: i64):  // 2 preds: ^bb0, ^bb9
      %42 = llvm.icmp "slt" %41, %38 : i64
      llvm.cond_br %42, ^bb2, ^bb10
    ^bb2:  // pred: ^bb1
      %43 = llvm.mul %41, %19 : i64
      %44 = llvm.add %43, %23 : i64
      %45 = llvm.add %43, %21 : i64
      %46 = llvm.add %43, %20 : i64
      %47 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %48 = llvm.ptrtoint %47 : !llvm.ptr to i64
      %49 = llvm.mul %43, %19 : i64
      %50 = llvm.add %48, %49 : i64
      %51 = llvm.and %50, %18 : i64
      %52 = llvm.icmp "eq" %51, %24 : i64
      %53 = llvm.icmp "sge" %43, %24 : i64
      %54 = llvm.icmp "sle" %43, %24 : i64
      %55 = llvm.and %53, %54 : i1
      %56 = llvm.and %55, %52 : i1
      llvm.cond_br %56, ^bb3, ^bb4
    ^bb3:  // pred: ^bb2
      %57 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %58 = llvm.getelementptr %57[%43] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %59 = llvm.load %58 {alignment = 16 : i64} : !llvm.ptr -> vector<4xi32>
      llvm.br ^bb5(%59 : vector<4xi32>)
    ^bb4:  // pred: ^bb2
      %60 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %61 = llvm.getelementptr inbounds|nuw %60[%43] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %62 = llvm.load %61 : !llvm.ptr -> i32
      %63 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %64 = llvm.getelementptr inbounds|nuw %63[%44] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %65 = llvm.load %64 : !llvm.ptr -> i32
      %66 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %67 = llvm.getelementptr inbounds|nuw %66[%45] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %68 = llvm.load %67 : !llvm.ptr -> i32
      %69 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %70 = llvm.getelementptr inbounds|nuw %69[%46] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %71 = llvm.load %70 : !llvm.ptr -> i32
      %72 = llvm.mlir.poison : vector<4xi32>
      %73 = llvm.mlir.constant(0 : i64) : i64
      %74 = llvm.insertelement %62, %72[%73 : i64] : vector<4xi32>
      %75 = llvm.mlir.constant(1 : i64) : i64
      %76 = llvm.insertelement %65, %74[%75 : i64] : vector<4xi32>
      %77 = llvm.mlir.constant(2 : i64) : i64
      %78 = llvm.insertelement %68, %76[%77 : i64] : vector<4xi32>
      %79 = llvm.mlir.constant(3 : i64) : i64
      %80 = llvm.insertelement %71, %78[%79 : i64] : vector<4xi32>
      llvm.br ^bb5(%80 : vector<4xi32>)
    ^bb5(%81: vector<4xi32>):  // 2 preds: ^bb3, ^bb4
      llvm.br ^bb6
    ^bb6:  // pred: ^bb5
      %82 = llvm.mlir.constant(0 : i64) : i64
      %83 = llvm.extractelement %81[%82 : i64] : vector<4xi32>
      %84 = llvm.mlir.constant(1 : i64) : i64
      %85 = llvm.extractelement %81[%84 : i64] : vector<4xi32>
      %86 = llvm.mlir.constant(2 : i64) : i64
      %87 = llvm.extractelement %81[%86 : i64] : vector<4xi32>
      %88 = llvm.mlir.constant(3 : i64) : i64
      %89 = llvm.extractelement %81[%88 : i64] : vector<4xi32>
      %90 = llvm.add %83, %22 : i32
      %91 = llvm.add %85, %22 : i32
      %92 = llvm.add %87, %22 : i32
      %93 = llvm.add %89, %22 : i32
      %94 = llvm.add %43, %23 : i64
      %95 = llvm.add %43, %21 : i64
      %96 = llvm.add %43, %20 : i64
      %97 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %98 = llvm.ptrtoint %97 : !llvm.ptr to i64
      %99 = llvm.mul %43, %19 : i64
      %100 = llvm.add %98, %99 : i64
      %101 = llvm.and %100, %18 : i64
      %102 = llvm.icmp "eq" %101, %24 : i64
      %103 = llvm.icmp "sge" %43, %24 : i64
      %104 = llvm.icmp "sle" %43, %24 : i64
      %105 = llvm.and %103, %104 : i1
      %106 = llvm.and %105, %102 : i1
      llvm.cond_br %106, ^bb7, ^bb8
    ^bb7:  // pred: ^bb6
      %107 = llvm.mlir.poison : vector<4xi32>
      %108 = llvm.mlir.constant(0 : i64) : i64
      %109 = llvm.insertelement %90, %107[%108 : i64] : vector<4xi32>
      %110 = llvm.mlir.constant(1 : i64) : i64
      %111 = llvm.insertelement %91, %109[%110 : i64] : vector<4xi32>
      %112 = llvm.mlir.constant(2 : i64) : i64
      %113 = llvm.insertelement %92, %111[%112 : i64] : vector<4xi32>
      %114 = llvm.mlir.constant(3 : i64) : i64
      %115 = llvm.insertelement %93, %113[%114 : i64] : vector<4xi32>
      %116 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %117 = llvm.getelementptr %116[%43] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %115, %117 {alignment = 16 : i64} : vector<4xi32>, !llvm.ptr
      llvm.br ^bb9
    ^bb8:  // pred: ^bb6
      %118 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %119 = llvm.getelementptr inbounds|nuw %118[%43] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %90, %119 : i32, !llvm.ptr
      %120 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %121 = llvm.getelementptr inbounds|nuw %120[%94] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %91, %121 : i32, !llvm.ptr
      %122 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %123 = llvm.getelementptr inbounds|nuw %122[%95] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %92, %123 : i32, !llvm.ptr
      %124 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %125 = llvm.getelementptr inbounds|nuw %124[%96] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %93, %125 : i32, !llvm.ptr
      llvm.br ^bb9
    ^bb9:  // 2 preds: ^bb7, ^bb8
      %126 = llvm.add %41, %37 : i64
      llvm.br ^bb1(%126 : i64)
    ^bb10:  // pred: ^bb1
      llvm.br ^bb11(%40 : i64)
    ^bb11(%127: i64):  // 2 preds: ^bb10, ^bb12
      %128 = llvm.icmp "slt" %127, %arg2 : i64
      llvm.cond_br %128, ^bb12, ^bb13
    ^bb12:  // pred: ^bb11
      %129 = llvm.extractvalue %17[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %130 = llvm.getelementptr inbounds|nuw %129[%127] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      %131 = llvm.load %130 : !llvm.ptr -> i32
      %132 = llvm.add %131, %22 : i32
      %133 = llvm.extractvalue %8[1] : !llvm.struct<(ptr, ptr, i64, array<1 x i64>, array<1 x i64>)> 
      %134 = llvm.getelementptr inbounds|nuw %133[%127] : (!llvm.ptr, i64) -> !llvm.ptr, i32
      llvm.store %132, %134 : i32, !llvm.ptr
      %135 = llvm.add %127, %37 : i64
      llvm.br ^bb11(%135 : i64)
    ^bb13:  // pred: ^bb11
      llvm.return
    }
  }
}

