; RUN: opt -mattr=+v -force-vector-interleave=1 \
; RUN:   -force-tail-folding-style=none -passes=loop-vectorize -S < %s | FileCheck %s

; Unmasked-only vector function ABI mappings that do not use the RISC-V vector
; calling convention (here the legacy SLEEF RISC-V mangling, which has no
; `riscv_vector_cc`) must keep their previous behavior: the loop is still
; if-converted and vectorized, and the unmasked SLEEF variant is called
; unconditionally while the store stays masked. Only the new RISC-V libmvec
; mappings reject predication/if-conversion.

target triple = "riscv64-unknown-linux-gnu"

define void @sleef_unmasked_guarded(ptr nocapture %out, ptr nocapture %in) {
; CHECK-LABEL: @sleef_unmasked_guarded(
; CHECK:       vector.ph:
; CHECK:       vector.body:
; CHECK:       [[X:%.*]] = load <vscale x 2 x double>, ptr
; CHECK:       [[CMP:%.*]] = fcmp ogt <vscale x 2 x double> [[X]], zeroinitializer
; CHECK:       [[LOG:%.*]] = call <vscale x 2 x double> @Sleef_logd_rvvm2(<vscale x 2 x double> [[X]])
; CHECK:       call void @llvm.masked.store.nxv2f64.p0(<vscale x 2 x double> [[LOG]], ptr align 8 {{%.*}}, <vscale x 2 x i1> [[CMP]])
; CHECK:       middle.block:
; CHECK:       scalar.ph:
; CHECK:       if.then:
; CHECK:       call double @log(
entry:
  br label %for.body

for.body:
  %iv = phi i64 [ 0, %entry ], [ %iv.next, %if.end ]
  %arrayidx = getelementptr inbounds double, ptr %in, i64 %iv
  %x = load double, ptr %arrayidx, align 8
  %cmp = fcmp ogt double %x, 0.000000e+00
  br i1 %cmp, label %if.then, label %if.end

if.then:
  %call = call double @log(double %x) #0
  %outidx = getelementptr inbounds double, ptr %out, i64 %iv
  store double %call, ptr %outidx, align 8
  br label %if.end

if.end:
  %iv.next = add nuw nsw i64 %iv, 1
  %exitcond = icmp eq i64 %iv.next, 1000
  br i1 %exitcond, label %for.end, label %for.body, !llvm.loop !0

for.end:
  ret void
}

declare double @log(double) readnone nounwind

declare <vscale x 2 x double> @Sleef_logd_rvvm2(<vscale x 2 x double>)

; CHECK-NOT: riscv_vector_cc

attributes #0 = { nounwind "vector-function-abi-variant"="_ZGVrNxv_log(Sleef_logd_rvvm2)" }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.vectorize.width", i32 2}
!2 = !{!"llvm.loop.vectorize.scalable.enable", i1 true}
