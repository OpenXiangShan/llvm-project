; RUN: llc -mtriple=riscv64 -mattr=+v -o - %s | FileCheck %s --check-prefix=ASM
; RUN: llc -mtriple=riscv64 -mattr=+v -filetype=obj -o - %s \
; RUN:   | llvm-readobj --symbols - | FileCheck %s --check-prefix=OBJ

; Referenced vector-call declarations need STO_RISCV_VARIANT_CC too. A
; dynamic linker must not enter a lazy resolver that clobbers their arguments.
; ASM: .variant_cc vector_callee
; ASM-NOT: .variant_cc scalar_callee
; ASM-NOT: .variant_cc unused_vector_callee
; OBJ-LABEL: Name: vector_callee
; OBJ: Other [ (0x80)
; OBJ-LABEL: Name: scalar_callee
; OBJ: Other: 0

declare riscv_vector_cc <vscale x 1 x double> @vector_callee(<vscale x 1 x double>)
declare double @scalar_callee(double)
declare riscv_vector_cc void @unused_vector_callee()

define <vscale x 1 x double> @caller(<vscale x 1 x double> %x) {
  %r = call riscv_vector_cc <vscale x 1 x double> @vector_callee(<vscale x 1 x double> %x)
  ret <vscale x 1 x double> %r
}

define double @scalar_caller(double %x) {
  %r = call double @scalar_callee(double %x)
  ret double %r
}
