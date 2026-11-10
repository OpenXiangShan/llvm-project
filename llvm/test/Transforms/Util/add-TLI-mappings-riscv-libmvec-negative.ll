; RUN: opt -vector-library=LIBMVEC -passes=inject-tli-mappings -S < %s | FileCheck %s

; The RISC-V libmvec mappings are limited to little-endian Linux with a GNU
; environment. Bare-metal targets must not inject any mapping, even though the
; scalar function name is otherwise known to the TLI.

target triple = "riscv64-unknown-elf"

define double @log_f64(double %x) {
; CHECK-LABEL: @log_f64(
; CHECK:         %r = call double @log(double %x)
; CHECK-NOT:     vector-function-abi-variant
  %r = call double @log(double %x)
  ret double %r
}

declare double @log(double)

; CHECK-NOT: @_ZGV
