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
      "scf.for"(%v14, %v2, %v15) ({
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
