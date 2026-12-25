module attributes {gpu.container_module, kcert.schema = "kcert.program/v1"} {
  func.func @pipeline(%a: memref<256xf32>, %b: memref<256xf32>, %out: memref<256xf32>, %n: index) {
    %c65535 = arith.constant 65535 : index
    %c1 = arith.constant 1 : index
    %c256 = arith.constant 256 : index
    gpu.launch_func @device::@add blocks in (%c65535, %c1, %c1) threads in (%c256, %c1, %c1) args(%a : memref<256xf32>, %b : memref<256xf32>, %out : memref<256xf32>, %n : index) {kcert.stage = "add"}
    return
  }

  gpu.module @device {
    "gpu.func"() <{arg_attrs = [{}, {}, {llvm.noalias}, {}], function_type = (memref<256xf32>, memref<256xf32>, memref<256xf32>, index) -> ()}> ({
    ^bb0(%v0: memref<256xf32>, %v1: memref<256xf32>, %v2: memref<256xf32>, %v3: index):
      %__kcert_upper_3 = "arith.constant"() <{value = 257 : index}> : () -> index
      %__kcert_in_range_3 = "arith.cmpi"(%v3, %__kcert_upper_3) <{predicate = 6 : i64}> : (index, index) -> i1
      "llvm.intr.assume"(%__kcert_in_range_3) <{op_bundle_sizes = array<i32>}> : (i1) -> ()
      %v4 = "arith.constant"() <{value = 0 : index}> : () -> (index)
      %v5 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v10 = "gpu.block_id"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v11 = "gpu.thread_id"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v12 = "gpu.block_dim"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v13 = "gpu.grid_dim"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v14 = "arith.muli"(%v10, %v12) : (index, index) -> (index)
      %v15 = "arith.addi"(%v14, %v11) : (index, index) -> (index)
      %v16 = "arith.muli"(%v13, %v12) : (index, index) -> (index)
      %v17 = "arith.constant"() <{value = 0 : index}> : () -> (index)
      %v18 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v19 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v20 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v21 = "arith.constant"() <{value = 4 : index}> : () -> (index)
      %v22 = "arith.divui"(%v3, %v21) : (index, index) -> (index)
      %v23 = "arith.muli"(%v22, %v21) : (index, index) -> (index)
      %v24 = "arith.addi"(%v23, %v15) : (index, index) -> (index)
      "scf.for"(%v15, %v22, %v16) ({
      ^bb0(%v25: index):
      %v26 = "arith.muli"(%v25, %v21) : (index, index) -> (index)
      %v33 = "arith.addi"(%v26, %v17) : (index, index) -> (index)
      %v50 = "arith.addi"(%v26, %v18) : (index, index) -> (index)
      %v67 = "arith.addi"(%v26, %v19) : (index, index) -> (index)
      %v84 = "arith.addi"(%v26, %v20) : (index, index) -> (index)
      %v95 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v96 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v97 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v98 = "arith.addi"(%v26, %v95) : (index, index) -> (index)
      %v99 = "arith.addi"(%v26, %v96) : (index, index) -> (index)
      %v100 = "arith.addi"(%v26, %v97) : (index, index) -> (index)
      %kvec95_zero = arith.constant 0 : index
      %kvec95_four = arith.constant 4 : index
      %kvec95_mask = arith.constant 15 : index
      %kvec95_ptr = memref.extract_aligned_pointer_as_index %v0 : memref<256xf32> -> index
      %kvec95_byte_offset = arith.muli %v26, %kvec95_four : index
      %kvec95_address = arith.addi %kvec95_ptr, %kvec95_byte_offset : index
      %kvec95_residue = arith.andi %kvec95_address, %kvec95_mask : index
      %kvec95_aligned = arith.cmpi eq, %kvec95_residue, %kvec95_zero : index
      %kvec95_extent = memref.dim %v0, %kvec95_zero : memref<256xf32>
      %kvec95_upper = arith.subi %kvec95_extent, %kvec95_four : index
      %kvec95_nonnegative = arith.cmpi sge, %v26, %kvec95_zero : index
      %kvec95_four_fit = arith.cmpi sge, %kvec95_extent, %kvec95_four : index
      %kvec95_last_fit = arith.cmpi sle, %v26, %kvec95_upper : index
      %kvec95_bounds0 = arith.andi %kvec95_nonnegative, %kvec95_four_fit : i1
      %kvec95_bounds = arith.andi %kvec95_bounds0, %kvec95_last_fit : i1
      %kvec95_guard = arith.andi %kvec95_bounds, %kvec95_aligned : i1
      %kvec95_packet = scf.if %kvec95_guard -> (vector<4xf32>) {
      %kvec95_wide = vector.load %v0[%v26] {alignment = 16 : i64} : memref<256xf32>, vector<4xf32>
      scf.yield %kvec95_wide : vector<4xf32>
      } else {
      %kvec95_lane0 = memref.load %v0[%v26] : memref<256xf32>
      %kvec95_lane1 = memref.load %v0[%v98] : memref<256xf32>
      %kvec95_lane2 = memref.load %v0[%v99] : memref<256xf32>
      %kvec95_lane3 = memref.load %v0[%v100] : memref<256xf32>
      %kvec95_wide = vector.from_elements %kvec95_lane0, %kvec95_lane1, %kvec95_lane2, %kvec95_lane3 : vector<4xf32>
      scf.yield %kvec95_wide : vector<4xf32>
      }
      %v34 = vector.extract %kvec95_packet[0] : f32 from vector<4xf32>
      %v51 = vector.extract %kvec95_packet[1] : f32 from vector<4xf32>
      %v68 = vector.extract %kvec95_packet[2] : f32 from vector<4xf32>
      %v85 = vector.extract %kvec95_packet[3] : f32 from vector<4xf32>
      %v101 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v102 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v103 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v104 = "arith.addi"(%v26, %v101) : (index, index) -> (index)
      %v105 = "arith.addi"(%v26, %v102) : (index, index) -> (index)
      %v106 = "arith.addi"(%v26, %v103) : (index, index) -> (index)
      %kvec101_zero = arith.constant 0 : index
      %kvec101_four = arith.constant 4 : index
      %kvec101_mask = arith.constant 15 : index
      %kvec101_ptr = memref.extract_aligned_pointer_as_index %v1 : memref<256xf32> -> index
      %kvec101_byte_offset = arith.muli %v26, %kvec101_four : index
      %kvec101_address = arith.addi %kvec101_ptr, %kvec101_byte_offset : index
      %kvec101_residue = arith.andi %kvec101_address, %kvec101_mask : index
      %kvec101_aligned = arith.cmpi eq, %kvec101_residue, %kvec101_zero : index
      %kvec101_extent = memref.dim %v1, %kvec101_zero : memref<256xf32>
      %kvec101_upper = arith.subi %kvec101_extent, %kvec101_four : index
      %kvec101_nonnegative = arith.cmpi sge, %v26, %kvec101_zero : index
      %kvec101_four_fit = arith.cmpi sge, %kvec101_extent, %kvec101_four : index
      %kvec101_last_fit = arith.cmpi sle, %v26, %kvec101_upper : index
      %kvec101_bounds0 = arith.andi %kvec101_nonnegative, %kvec101_four_fit : i1
      %kvec101_bounds = arith.andi %kvec101_bounds0, %kvec101_last_fit : i1
      %kvec101_guard = arith.andi %kvec101_bounds, %kvec101_aligned : i1
      %kvec101_packet = scf.if %kvec101_guard -> (vector<4xf32>) {
      %kvec101_wide = vector.load %v1[%v26] {alignment = 16 : i64} : memref<256xf32>, vector<4xf32>
      scf.yield %kvec101_wide : vector<4xf32>
      } else {
      %kvec101_lane0 = memref.load %v1[%v26] : memref<256xf32>
      %kvec101_lane1 = memref.load %v1[%v104] : memref<256xf32>
      %kvec101_lane2 = memref.load %v1[%v105] : memref<256xf32>
      %kvec101_lane3 = memref.load %v1[%v106] : memref<256xf32>
      %kvec101_wide = vector.from_elements %kvec101_lane0, %kvec101_lane1, %kvec101_lane2, %kvec101_lane3 : vector<4xf32>
      scf.yield %kvec101_wide : vector<4xf32>
      }
      %v35 = vector.extract %kvec101_packet[0] : f32 from vector<4xf32>
      %v52 = vector.extract %kvec101_packet[1] : f32 from vector<4xf32>
      %v69 = vector.extract %kvec101_packet[2] : f32 from vector<4xf32>
      %v86 = vector.extract %kvec101_packet[3] : f32 from vector<4xf32>
      %v36 = "arith.addf"(%v34, %v35) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> (f32)
      %v53 = "arith.addf"(%v51, %v52) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> (f32)
      %v70 = "arith.addf"(%v68, %v69) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> (f32)
      %v87 = "arith.addf"(%v85, %v86) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> (f32)
      %v107 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v108 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v109 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v110 = "arith.addi"(%v26, %v107) : (index, index) -> (index)
      %v111 = "arith.addi"(%v26, %v108) : (index, index) -> (index)
      %v112 = "arith.addi"(%v26, %v109) : (index, index) -> (index)
      %kvec107_zero = arith.constant 0 : index
      %kvec107_four = arith.constant 4 : index
      %kvec107_mask = arith.constant 15 : index
      %kvec107_ptr = memref.extract_aligned_pointer_as_index %v2 : memref<256xf32> -> index
      %kvec107_byte_offset = arith.muli %v26, %kvec107_four : index
      %kvec107_address = arith.addi %kvec107_ptr, %kvec107_byte_offset : index
      %kvec107_residue = arith.andi %kvec107_address, %kvec107_mask : index
      %kvec107_aligned = arith.cmpi eq, %kvec107_residue, %kvec107_zero : index
      %kvec107_extent = memref.dim %v2, %kvec107_zero : memref<256xf32>
      %kvec107_upper = arith.subi %kvec107_extent, %kvec107_four : index
      %kvec107_nonnegative = arith.cmpi sge, %v26, %kvec107_zero : index
      %kvec107_four_fit = arith.cmpi sge, %kvec107_extent, %kvec107_four : index
      %kvec107_last_fit = arith.cmpi sle, %v26, %kvec107_upper : index
      %kvec107_bounds0 = arith.andi %kvec107_nonnegative, %kvec107_four_fit : i1
      %kvec107_bounds = arith.andi %kvec107_bounds0, %kvec107_last_fit : i1
      %kvec107_guard = arith.andi %kvec107_bounds, %kvec107_aligned : i1
      scf.if %kvec107_guard {
      %kvec107_wide = vector.from_elements %v36, %v53, %v70, %v87 : vector<4xf32>
      vector.store %kvec107_wide, %v2[%v26] {alignment = 16 : i64} : memref<256xf32>, vector<4xf32>
      scf.yield
      } else {
      memref.store %v36, %v2[%v26] : memref<256xf32>
      memref.store %v53, %v2[%v110] : memref<256xf32>
      memref.store %v70, %v2[%v111] : memref<256xf32>
      memref.store %v87, %v2[%v112] : memref<256xf32>
      scf.yield
      }
      "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "scf.for"(%v24, %v3, %v16) ({
      ^bb0(%v6: index):
      %v7 = "memref.load"(%v0, %v6) : (memref<256xf32>, index) -> (f32)
      %v8 = "memref.load"(%v1, %v6) : (memref<256xf32>, index) -> (f32)
      %v9 = "arith.addf"(%v7, %v8) <{fastmath = #arith.fastmath<none>}> : (f32, f32) -> (f32)
      "memref.store"(%v9, %v2, %v6) : (f32, memref<256xf32>, index) -> ()
      "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "gpu.return"() : () -> ()
    }) {sym_name = "add", workgroup_attributions = 0 : i64, known_grid_size = array<i32: 65535, 1, 1>, known_block_size = array<i32: 256, 1, 1>, gpu.kernel} : () -> ()
  }
}
