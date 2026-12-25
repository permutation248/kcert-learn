"builtin.module"() ({
  "gpu.module"() <{sym_name = "device"}> ({
    "gpu.func"() <{arg_attrs = [{llvm.noalias}, {llvm.noalias}, {}], function_type = (memref<4xi32>, memref<4xi32>, index) -> ()}> ({
    ^bb0(%v0: memref<4xi32>, %v1: memref<4xi32>, %v2: index):
      %__kcert_upper_2 = "arith.constant"() <{value = 5 : index}> : () -> index
      %__kcert_in_range_2 = "arith.cmpi"(%v2, %__kcert_upper_2) <{predicate = 6 : i64}> : (index, index) -> i1
      "llvm.intr.assume"(%__kcert_in_range_2) <{op_bundle_sizes = array<i32>}> : (i1) -> ()
      %v3 = "arith.constant"() <{value = 0 : index}> : () -> (index)
      %v4 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v5 = "arith.constant"() <{value = 1 : i32}> : () -> (i32)
      %v9 = "gpu.block_id"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v10 = "gpu.thread_id"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v11 = "gpu.block_dim"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v12 = "gpu.grid_dim"() <{dimension = #gpu<dim x>}> : () -> (index)
      %v13 = "arith.muli"(%v9, %v11) : (index, index) -> (index)
      %v14 = "arith.addi"(%v13, %v10) : (index, index) -> (index)
      %v15 = "arith.muli"(%v12, %v11) : (index, index) -> (index)
      %v16 = "arith.constant"() <{value = 0 : index}> : () -> (index)
      %v17 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v18 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v19 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v20 = "arith.constant"() <{value = 4 : index}> : () -> (index)
      %v21 = "arith.divui"(%v2, %v20) : (index, index) -> (index)
      %v22 = "arith.muli"(%v21, %v20) : (index, index) -> (index)
      %v23 = "arith.addi"(%v22, %v14) : (index, index) -> (index)
      "scf.for"(%v14, %v21, %v15) ({
      ^bb0(%v24: index):
      %v25 = "arith.muli"(%v24, %v20) : (index, index) -> (index)
      %v32 = "arith.addi"(%v25, %v16) : (index, index) -> (index)
      %v48 = "arith.addi"(%v25, %v17) : (index, index) -> (index)
      %v64 = "arith.addi"(%v25, %v18) : (index, index) -> (index)
      %v80 = "arith.addi"(%v25, %v19) : (index, index) -> (index)
      %v90 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v91 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v92 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v93 = "arith.addi"(%v25, %v90) : (index, index) -> (index)
      %v94 = "arith.addi"(%v25, %v91) : (index, index) -> (index)
      %v95 = "arith.addi"(%v25, %v92) : (index, index) -> (index)
      %kvec90_zero = arith.constant 0 : index
      %kvec90_four = arith.constant 4 : index
      %kvec90_mask = arith.constant 15 : index
      %kvec90_ptr = memref.extract_aligned_pointer_as_index %v0 : memref<4xi32> -> index
      %kvec90_byte_offset = arith.muli %v25, %kvec90_four : index
      %kvec90_address = arith.addi %kvec90_ptr, %kvec90_byte_offset : index
      %kvec90_residue = arith.andi %kvec90_address, %kvec90_mask : index
      %kvec90_aligned = arith.cmpi eq, %kvec90_residue, %kvec90_zero : index
      %kvec90_extent = memref.dim %v0, %kvec90_zero : memref<4xi32>
      %kvec90_upper = arith.subi %kvec90_extent, %kvec90_four : index
      %kvec90_nonnegative = arith.cmpi sge, %v25, %kvec90_zero : index
      %kvec90_four_fit = arith.cmpi sge, %kvec90_extent, %kvec90_four : index
      %kvec90_last_fit = arith.cmpi sle, %v25, %kvec90_upper : index
      %kvec90_bounds0 = arith.andi %kvec90_nonnegative, %kvec90_four_fit : i1
      %kvec90_bounds = arith.andi %kvec90_bounds0, %kvec90_last_fit : i1
      %kvec90_guard = arith.andi %kvec90_bounds, %kvec90_aligned : i1
      %kvec90_packet = scf.if %kvec90_guard -> (vector<4xi32>) {
      %kvec90_wide = vector.load %v0[%v25] {alignment = 16 : i64} : memref<4xi32>, vector<4xi32>
      scf.yield %kvec90_wide : vector<4xi32>
      } else {
      %kvec90_lane0 = memref.load %v0[%v25] : memref<4xi32>
      %kvec90_lane1 = memref.load %v0[%v93] : memref<4xi32>
      %kvec90_lane2 = memref.load %v0[%v94] : memref<4xi32>
      %kvec90_lane3 = memref.load %v0[%v95] : memref<4xi32>
      %kvec90_wide = vector.from_elements %kvec90_lane0, %kvec90_lane1, %kvec90_lane2, %kvec90_lane3 : vector<4xi32>
      scf.yield %kvec90_wide : vector<4xi32>
      }
      %v33 = vector.extract %kvec90_packet[0] : i32 from vector<4xi32>
      %v49 = vector.extract %kvec90_packet[1] : i32 from vector<4xi32>
      %v65 = vector.extract %kvec90_packet[2] : i32 from vector<4xi32>
      %v81 = vector.extract %kvec90_packet[3] : i32 from vector<4xi32>
      %v34 = "arith.addi"(%v5, %v33) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> (i32)
      %v50 = "arith.addi"(%v5, %v49) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> (i32)
      %v66 = "arith.addi"(%v5, %v65) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> (i32)
      %v82 = "arith.addi"(%v5, %v81) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> (i32)
      %v96 = "arith.constant"() <{value = 1 : index}> : () -> (index)
      %v97 = "arith.constant"() <{value = 2 : index}> : () -> (index)
      %v98 = "arith.constant"() <{value = 3 : index}> : () -> (index)
      %v99 = "arith.addi"(%v25, %v96) : (index, index) -> (index)
      %v100 = "arith.addi"(%v25, %v97) : (index, index) -> (index)
      %v101 = "arith.addi"(%v25, %v98) : (index, index) -> (index)
      %kvec96_zero = arith.constant 0 : index
      %kvec96_four = arith.constant 4 : index
      %kvec96_mask = arith.constant 15 : index
      %kvec96_ptr = memref.extract_aligned_pointer_as_index %v1 : memref<4xi32> -> index
      %kvec96_byte_offset = arith.muli %v25, %kvec96_four : index
      %kvec96_address = arith.addi %kvec96_ptr, %kvec96_byte_offset : index
      %kvec96_residue = arith.andi %kvec96_address, %kvec96_mask : index
      %kvec96_aligned = arith.cmpi eq, %kvec96_residue, %kvec96_zero : index
      %kvec96_extent = memref.dim %v1, %kvec96_zero : memref<4xi32>
      %kvec96_upper = arith.subi %kvec96_extent, %kvec96_four : index
      %kvec96_nonnegative = arith.cmpi sge, %v25, %kvec96_zero : index
      %kvec96_four_fit = arith.cmpi sge, %kvec96_extent, %kvec96_four : index
      %kvec96_last_fit = arith.cmpi sle, %v25, %kvec96_upper : index
      %kvec96_bounds0 = arith.andi %kvec96_nonnegative, %kvec96_four_fit : i1
      %kvec96_bounds = arith.andi %kvec96_bounds0, %kvec96_last_fit : i1
      %kvec96_guard = arith.andi %kvec96_bounds, %kvec96_aligned : i1
      scf.if %kvec96_guard {
      %kvec96_wide = vector.from_elements %v34, %v50, %v66, %v82 : vector<4xi32>
      vector.store %kvec96_wide, %v1[%v25] {alignment = 16 : i64} : memref<4xi32>, vector<4xi32>
      scf.yield
      } else {
      memref.store %v34, %v1[%v25] : memref<4xi32>
      memref.store %v50, %v1[%v99] : memref<4xi32>
      memref.store %v66, %v1[%v100] : memref<4xi32>
      memref.store %v82, %v1[%v101] : memref<4xi32>
      scf.yield
      }
      "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "scf.for"(%v23, %v2, %v15) ({
      ^bb0(%v6: index):
      %v7 = "memref.load"(%v0, %v6) : (memref<4xi32>, index) -> (i32)
      %v8 = "arith.addi"(%v5, %v7) <{overflowFlags = #arith.overflow<none>}> : (i32, i32) -> (i32)
      "memref.store"(%v8, %v1, %v6) : (i32, memref<4xi32>, index) -> ()
      "scf.yield"() : () -> ()
      }) : (index, index, index) -> ()
      "gpu.return"() : () -> ()
    }) {sym_name = "increment", workgroup_attributions = 0 : i64, known_grid_size = array<i32: 2, 1, 1>, known_block_size = array<i32: 8, 1, 1>, gpu.kernel} : () -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
