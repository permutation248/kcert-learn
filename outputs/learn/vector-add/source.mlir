
module attributes {kcert.schema = "kcert.program/v1"} {
  func.func @pipeline(%a: memref<256xf32>, %b: memref<256xf32>, %out: memref<256xf32>, %n: index) {
    func.call @add(%a, %b, %out, %n) {kcert.stage = "add"}
      : (memref<256xf32>, memref<256xf32>, memref<256xf32>, index) -> ()
    return
  }
  func.func @add(%a: memref<256xf32>, %b: memref<256xf32>, %out: memref<256xf32>, %n: index) {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    scf.for %i = %c0 to %n step %c1 {
      %x = memref.load %a[%i] : memref<256xf32>
      %y = memref.load %b[%i] : memref<256xf32>
      %z = arith.addf %x, %y : f32
      memref.store %z, %out[%i] : memref<256xf32>
    }
    return
  }
}
