; RUN: opt -mtriple=riscv64-unknown-linux-gnu -mattr=+v -vector-library=LIBMVEC -replace-with-veclib -S < %s | FileCheck %s
;
; Check intrinsic replacement independently from scalar-call TLI injection.
; Every public scalable non-masked family uses the exact LMUL shape and CC.

define <vscale x 1 x double> @log_m1(<vscale x 1 x double> %x) {
; CHECK-LABEL: @log_m1(
; CHECK: call riscv_vector_cc <vscale x 1 x double> @_ZGV1Nxv_log(
  %r = call <vscale x 1 x double> @llvm.log.nxv1f64(<vscale x 1 x double> %x)
  ret <vscale x 1 x double> %r
}
define <vscale x 2 x double> @log_m2(<vscale x 2 x double> %x) {
; CHECK-LABEL: @log_m2(
; CHECK: call riscv_vector_cc <vscale x 2 x double> @_ZGV2Nxv_log(
  %r = call <vscale x 2 x double> @llvm.log.nxv2f64(<vscale x 2 x double> %x)
  ret <vscale x 2 x double> %r
}
define <vscale x 1 x double> @exp_m1(<vscale x 1 x double> %x) {
; CHECK-LABEL: @exp_m1(
; CHECK: call riscv_vector_cc <vscale x 1 x double> @_ZGV1Nxv_exp(
  %r = call <vscale x 1 x double> @llvm.exp.nxv1f64(<vscale x 1 x double> %x)
  ret <vscale x 1 x double> %r
}
define <vscale x 2 x double> @exp_m2(<vscale x 2 x double> %x) {
; CHECK-LABEL: @exp_m2(
; CHECK: call riscv_vector_cc <vscale x 2 x double> @_ZGV2Nxv_exp(
  %r = call <vscale x 2 x double> @llvm.exp.nxv2f64(<vscale x 2 x double> %x)
  ret <vscale x 2 x double> %r
}
define <vscale x 1 x double> @sin_m1(<vscale x 1 x double> %x) {
; CHECK-LABEL: @sin_m1(
; CHECK: call riscv_vector_cc <vscale x 1 x double> @_ZGV1Nxv_sin(
  %r = call <vscale x 1 x double> @llvm.sin.nxv1f64(<vscale x 1 x double> %x)
  ret <vscale x 1 x double> %r
}
define <vscale x 2 x double> @sin_m2(<vscale x 2 x double> %x) {
; CHECK-LABEL: @sin_m2(
; CHECK: call riscv_vector_cc <vscale x 2 x double> @_ZGV2Nxv_sin(
  %r = call <vscale x 2 x double> @llvm.sin.nxv2f64(<vscale x 2 x double> %x)
  ret <vscale x 2 x double> %r
}
define <vscale x 1 x double> @cos_m1(<vscale x 1 x double> %x) {
; CHECK-LABEL: @cos_m1(
; CHECK: call riscv_vector_cc <vscale x 1 x double> @_ZGV1Nxv_cos(
  %r = call <vscale x 1 x double> @llvm.cos.nxv1f64(<vscale x 1 x double> %x)
  ret <vscale x 1 x double> %r
}
define <vscale x 2 x double> @cos_m2(<vscale x 2 x double> %x) {
; CHECK-LABEL: @cos_m2(
; CHECK: call riscv_vector_cc <vscale x 2 x double> @_ZGV2Nxv_cos(
  %r = call <vscale x 2 x double> @llvm.cos.nxv2f64(<vscale x 2 x double> %x)
  ret <vscale x 2 x double> %r
}
define <vscale x 1 x double> @pow_m1(<vscale x 1 x double> %x, <vscale x 1 x double> %y) {
; CHECK-LABEL: @pow_m1(
; CHECK: call riscv_vector_cc <vscale x 1 x double> @_ZGV1Nxvv_pow(
  %r = call <vscale x 1 x double> @llvm.pow.nxv1f64(<vscale x 1 x double> %x, <vscale x 1 x double> %y)
  ret <vscale x 1 x double> %r
}
define <vscale x 2 x double> @pow_m2(<vscale x 2 x double> %x, <vscale x 2 x double> %y) {
; CHECK-LABEL: @pow_m2(
; CHECK: call riscv_vector_cc <vscale x 2 x double> @_ZGV2Nxvv_pow(
  %r = call <vscale x 2 x double> @llvm.pow.nxv2f64(<vscale x 2 x double> %x, <vscale x 2 x double> %y)
  ret <vscale x 2 x double> %r
}
define <vscale x 2 x float> @logf_m1(<vscale x 2 x float> %x) {
; CHECK-LABEL: @logf_m1(
; CHECK: call riscv_vector_cc <vscale x 2 x float> @_ZGV1Nxv_logf(
  %r = call <vscale x 2 x float> @llvm.log.nxv2f32(<vscale x 2 x float> %x)
  ret <vscale x 2 x float> %r
}
define <vscale x 4 x float> @logf_m2(<vscale x 4 x float> %x) {
; CHECK-LABEL: @logf_m2(
; CHECK: call riscv_vector_cc <vscale x 4 x float> @_ZGV2Nxv_logf(
  %r = call <vscale x 4 x float> @llvm.log.nxv4f32(<vscale x 4 x float> %x)
  ret <vscale x 4 x float> %r
}
define <vscale x 2 x float> @expf_m1(<vscale x 2 x float> %x) {
; CHECK-LABEL: @expf_m1(
; CHECK: call riscv_vector_cc <vscale x 2 x float> @_ZGV1Nxv_expf(
  %r = call <vscale x 2 x float> @llvm.exp.nxv2f32(<vscale x 2 x float> %x)
  ret <vscale x 2 x float> %r
}
define <vscale x 4 x float> @expf_m2(<vscale x 4 x float> %x) {
; CHECK-LABEL: @expf_m2(
; CHECK: call riscv_vector_cc <vscale x 4 x float> @_ZGV2Nxv_expf(
  %r = call <vscale x 4 x float> @llvm.exp.nxv4f32(<vscale x 4 x float> %x)
  ret <vscale x 4 x float> %r
}

declare <vscale x 1 x double> @llvm.log.nxv1f64(<vscale x 1 x double>)
declare <vscale x 2 x double> @llvm.log.nxv2f64(<vscale x 2 x double>)
declare <vscale x 1 x double> @llvm.exp.nxv1f64(<vscale x 1 x double>)
declare <vscale x 2 x double> @llvm.exp.nxv2f64(<vscale x 2 x double>)
declare <vscale x 1 x double> @llvm.sin.nxv1f64(<vscale x 1 x double>)
declare <vscale x 2 x double> @llvm.sin.nxv2f64(<vscale x 2 x double>)
declare <vscale x 1 x double> @llvm.cos.nxv1f64(<vscale x 1 x double>)
declare <vscale x 2 x double> @llvm.cos.nxv2f64(<vscale x 2 x double>)
declare <vscale x 1 x double> @llvm.pow.nxv1f64(<vscale x 1 x double>, <vscale x 1 x double>)
declare <vscale x 2 x double> @llvm.pow.nxv2f64(<vscale x 2 x double>, <vscale x 2 x double>)
declare <vscale x 2 x float> @llvm.log.nxv2f32(<vscale x 2 x float>)
declare <vscale x 4 x float> @llvm.log.nxv4f32(<vscale x 4 x float>)
declare <vscale x 2 x float> @llvm.exp.nxv2f32(<vscale x 2 x float>)
declare <vscale x 4 x float> @llvm.exp.nxv4f32(<vscale x 4 x float>)
