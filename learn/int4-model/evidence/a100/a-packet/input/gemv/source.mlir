module attributes {kcert.schema = "kcert.program/v1"} {
  func.func @pipeline(%qweight: memref<2097152xi32>, %qzeros: memref<16384xi32>, %scales: memref<131072xf16>, %activations: memref<4096xf16>, %output: memref<4096xf16>, %rows: index, %vectors: index) {
    func.call @awq_gemv(%qweight, %qzeros, %scales, %activations, %output, %rows, %vectors) {kcert.stage = "awq_gemv"} : (memref<2097152xi32>, memref<16384xi32>, memref<131072xf16>, memref<4096xf16>, memref<4096xf16>, index, index) -> ()
    return
  }

  func.func @awq_gemv(%qweight: memref<2097152xi32>, %qzeros: memref<16384xi32>, %scales: memref<131072xf16>, %activations: memref<4096xf16>, %output: memref<4096xf16>, %rows: index, %vectors: index) {
    %zero = arith.constant 0 : index
    %one = arith.constant 1 : index
    %two = arith.constant 2 : index
    %four = arith.constant 4 : index
    %eight = arith.constant 8 : index
    %pair_stride = arith.constant 8 : index
    %columns = arith.constant 4096 : index
    %matrix_columns = arith.constant 4096 : index
    %packed_columns = arith.constant 512 : index
    %group_size = arith.constant 128 : index
    %rows_capacity = arith.constant 4096 : index
    %mask = arith.constant 15 : i32
    %initial = arith.constant 0.0 : f32
    scf.for %batch = %zero to %vectors step %one {
      %activation_base = arith.muli %batch, %rows_capacity : index
      %output_base = arith.muli %batch, %columns : index
      scf.for %column = %zero to %columns step %one {
        %packed_column = arith.divui %column, %eight : index
        %lane = arith.remui %column, %eight : index
        %parity = arith.remui %lane, %two : index
        %half_lane = arith.divui %lane, %two : index
        %high_shift = arith.muli %parity, %four : index
        %low_shift = arith.muli %half_lane, %pair_stride : index
        %shift_index = arith.muli %high_shift, %four : index
        %shift = arith.index_castui %shift_index : index to i32
        %sum = scf.for %row = %zero to %rows step %one iter_args(%acc = %initial) -> (f32) {
          %group = arith.divui %row, %group_size : index
          %weight_base = arith.muli %row, %packed_columns : index
          %weight_index = arith.addi %weight_base, %packed_column : index
          %zero_base = arith.muli %group, %packed_columns : index
          %zero_index = arith.addi %zero_base, %packed_column : index
          %scale_base = arith.muli %group, %matrix_columns : index
          %scale_index = arith.addi %scale_base, %column : index
          %activation_index = arith.addi %activation_base, %row : index
          %packed_weight = memref.load %qweight[%weight_index] : memref<2097152xi32>
          %packed_zero = memref.load %qzeros[%zero_index] : memref<16384xi32>
          %packet_shift = arith.index_castui %low_shift : index to i32
          %packet_255 = arith.constant 255 : i32
          %packet_240 = arith.constant 240 : i32
          %packet_12 = arith.constant 12 : i32
          %raw_byte_weight = arith.shrui %packed_weight, %packet_shift : i32
          %byte_weight = arith.andi %raw_byte_weight, %packet_255 : i32
          %lo_weight = arith.andi %byte_weight, %mask : i32
          %hi_weight = arith.andi %byte_weight, %packet_240 : i32
          %high_at16_weight = arith.shli %hi_weight, %packet_12 : i32
          %packet_weight = arith.ori %lo_weight, %high_at16_weight : i32
          %shifted_weight = arith.shrui %packet_weight, %shift : i32
          %raw_byte_zero = arith.shrui %packed_zero, %packet_shift : i32
          %byte_zero = arith.andi %raw_byte_zero, %packet_255 : i32
          %lo_zero = arith.andi %byte_zero, %mask : i32
          %hi_zero = arith.andi %byte_zero, %packet_240 : i32
          %high_at16_zero = arith.shli %hi_zero, %packet_12 : i32
          %packet_zero = arith.ori %lo_zero, %high_at16_zero : i32
          %shifted_zero = arith.shrui %packet_zero, %shift : i32
          %weight = arith.andi %shifted_weight, %mask : i32
          %zero_point = arith.andi %shifted_zero, %mask : i32
          %difference = arith.subi %weight, %zero_point : i32
          %converted = arith.sitofp %difference : i32 to f16
          %scale = memref.load %scales[%scale_index] : memref<131072xf16>
          %dequantized = arith.mulf %converted, %scale : f16
          %activation = memref.load %activations[%activation_index] : memref<4096xf16>
          %weight32 = arith.extf %dequantized : f16 to f32
          %activation32 = arith.extf %activation : f16 to f32
          %product = arith.mulf %activation32, %weight32 : f32
          %next = arith.addf %acc, %product : f32
          scf.yield %next : f32
        } {kcert.id = "k"}
        %result = arith.truncf %sum : f32 to f16
        %output_index = arith.addi %output_base, %column : index
        memref.store %result, %output[%output_index] : memref<4096xf16>
      } {kcert.id = "col"}
    } {kcert.id = "row"}
    return
  }
}
