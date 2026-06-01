; ModuleID = 'bench_cl/cfd/Kernels.cl'
source_filename = "bench_cl/cfd/Kernels.cl"
target datalayout = "e-p:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx"

%struct.FLOAT3 = type { float, float, float }

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: write)
define dso_local spir_kernel void @memset_kernel(ptr addrspace(1) nocapture noundef writeonly align 1 %mem_d, i16 noundef signext %val, i32 noundef %ct) local_unnamed_addr #0 !kernel_arg_addr_space !9 !kernel_arg_access_qual !10 !kernel_arg_type !11 !kernel_arg_base_type !11 !kernel_arg_type_qual !12 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #4
  %cmp.not = icmp slt i32 %call, %ct
  br i1 %cmp.not, label %if.end, label %cleanup

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8, ptr addrspace(1) %mem_d, i32 %call
  %conv = trunc i16 %val to i8
  store i8 %conv, ptr addrspace(1) %arrayidx, align 1, !tbaa !13
  br label %cleanup

cleanup:                                          ; preds = %entry, %if.end
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local i32 @_Z13get_global_idj(i32 noundef) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: write)
define dso_local spir_kernel void @initialize_variables(ptr addrspace(1) nocapture noundef writeonly align 4 %variables, ptr addrspace(4) nocapture noundef readonly align 4 %ff_variable, i32 noundef %nelr) local_unnamed_addr #0 !kernel_arg_addr_space !16 !kernel_arg_access_qual !10 !kernel_arg_type !17 !kernel_arg_base_type !17 !kernel_arg_type_qual !18 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #4
  %cmp.not = icmp slt i32 %call, %nelr
  br i1 %cmp.not, label %for.cond.preheader, label %cleanup

for.cond.preheader:                               ; preds = %entry
  %0 = getelementptr float, ptr addrspace(1) %variables, i32 %call
  %1 = load float, ptr addrspace(4) %ff_variable, align 4, !tbaa !19
  store float %1, ptr addrspace(1) %0, align 4, !tbaa !19
  %arrayidx.1 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 1
  %2 = load float, ptr addrspace(4) %arrayidx.1, align 4, !tbaa !19
  %arrayidx2.1 = getelementptr float, ptr addrspace(1) %0, i32 %nelr
  store float %2, ptr addrspace(1) %arrayidx2.1, align 4, !tbaa !19
  %arrayidx.2 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 2
  %3 = load float, ptr addrspace(4) %arrayidx.2, align 4, !tbaa !19
  %mul.2 = shl nsw i32 %nelr, 1
  %arrayidx2.2 = getelementptr float, ptr addrspace(1) %0, i32 %mul.2
  store float %3, ptr addrspace(1) %arrayidx2.2, align 4, !tbaa !19
  %arrayidx.3 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 3
  %4 = load float, ptr addrspace(4) %arrayidx.3, align 4, !tbaa !19
  %mul.3 = mul nsw i32 %nelr, 3
  %arrayidx2.3 = getelementptr float, ptr addrspace(1) %0, i32 %mul.3
  store float %4, ptr addrspace(1) %arrayidx2.3, align 4, !tbaa !19
  %arrayidx.4 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 4
  %5 = load float, ptr addrspace(4) %arrayidx.4, align 4, !tbaa !19
  %mul.4 = shl nsw i32 %nelr, 2
  %arrayidx2.4 = getelementptr float, ptr addrspace(1) %0, i32 %mul.4
  store float %5, ptr addrspace(1) %arrayidx2.4, align 4, !tbaa !19
  br label %cleanup

cleanup:                                          ; preds = %for.cond.preheader, %entry
  ret void
}

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite)
define dso_local spir_kernel void @compute_step_factor(ptr addrspace(1) nocapture noundef readonly align 4 %variables, ptr addrspace(1) nocapture noundef readonly align 4 %areas, ptr addrspace(1) nocapture noundef writeonly align 4 %step_factors, i32 noundef %nelr) local_unnamed_addr #2 !kernel_arg_addr_space !21 !kernel_arg_access_qual !22 !kernel_arg_type !23 !kernel_arg_base_type !23 !kernel_arg_type_qual !24 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #4
  %cmp.not = icmp slt i32 %call, %nelr
  br i1 %cmp.not, label %if.end, label %cleanup

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %call
  %0 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !19
  %arrayidx3 = getelementptr float, ptr addrspace(1) %arrayidx, i32 %nelr
  %1 = load float, ptr addrspace(1) %arrayidx3, align 4, !tbaa !19
  %mul4 = shl nsw i32 %nelr, 1
  %arrayidx6 = getelementptr float, ptr addrspace(1) %arrayidx, i32 %mul4
  %2 = load float, ptr addrspace(1) %arrayidx6, align 4, !tbaa !19
  %mul7 = mul nsw i32 %nelr, 3
  %arrayidx9 = getelementptr float, ptr addrspace(1) %arrayidx, i32 %mul7
  %3 = load float, ptr addrspace(1) %arrayidx9, align 4, !tbaa !19
  %mul10 = shl nsw i32 %nelr, 2
  %arrayidx12 = getelementptr float, ptr addrspace(1) %arrayidx, i32 %mul10
  %4 = load float, ptr addrspace(1) %arrayidx12, align 4, !tbaa !19
  %div.i = fdiv float %1, %0, !fpmath !25
  %div2.i = fdiv float %2, %0, !fpmath !25
  %div4.i = fdiv float %3, %0, !fpmath !25
  %mul3.i = fmul float %div2.i, %div2.i
  %5 = tail call float @llvm.fmuladd.f32(float %div.i, float %div.i, float %mul3.i)
  %6 = tail call float @llvm.fmuladd.f32(float %div4.i, float %div4.i, float %5)
  %neg.i = fmul float %0, -5.000000e-01
  %7 = tail call float @llvm.fmuladd.f32(float %neg.i, float %6, float %4)
  %mul2.i = fmul float %7, 0x3FD9999980000000
  %mul.i = fmul float %mul2.i, 0x3FF6666660000000
  %div.i45 = fdiv float %mul.i, %0, !fpmath !25
  %call.i = tail call float @_Z4sqrtf(float noundef %div.i45) #4, !fpmath !26
  %arrayidx16 = getelementptr inbounds float, ptr addrspace(1) %areas, i32 %call
  %8 = load float, ptr addrspace(1) %arrayidx16, align 4, !tbaa !19
  %call17 = tail call float @_Z4sqrtf(float noundef %8) #4, !fpmath !26
  %call18 = tail call float @_Z4sqrtf(float noundef %6) #4, !fpmath !26
  %add19 = fadd float %call.i, %call18
  %mul20 = fmul float %call17, %add19
  %div = fdiv float 5.000000e-01, %mul20, !fpmath !25
  %arrayidx21 = getelementptr inbounds float, ptr addrspace(1) %step_factors, i32 %call
  store float %div, ptr addrspace(1) %arrayidx21, align 4, !tbaa !19
  br label %cleanup

cleanup:                                          ; preds = %entry, %if.end
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local float @_Z4sqrtf(float noundef) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite)
define dso_local spir_kernel void @compute_flux(ptr addrspace(1) nocapture noundef readonly align 4 %elements_surrounding_elements, ptr addrspace(1) nocapture noundef readonly align 4 %normals, ptr addrspace(1) nocapture noundef readonly align 4 %variables, ptr addrspace(4) nocapture noundef readonly align 4 %ff_variable, ptr addrspace(1) nocapture noundef writeonly align 4 %fluxes, ptr addrspace(4) nocapture noundef readonly align 4 %ff_flux_contribution_density_energy, ptr addrspace(4) nocapture noundef readonly align 4 %ff_flux_contribution_momentum_x, ptr addrspace(4) nocapture noundef readonly align 4 %ff_flux_contribution_momentum_y, ptr addrspace(4) nocapture noundef readonly align 4 %ff_flux_contribution_momentum_z, i32 noundef %nelr) local_unnamed_addr #2 !kernel_arg_addr_space !27 !kernel_arg_access_qual !28 !kernel_arg_type !29 !kernel_arg_base_type !29 !kernel_arg_type_qual !30 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #4
  %cmp.not = icmp slt i32 %call, %nelr
  br i1 %cmp.not, label %if.end, label %cleanup

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %call
  %0 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !19
  %add2 = add nsw i32 %call, %nelr
  %arrayidx3 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add2
  %1 = load float, ptr addrspace(1) %arrayidx3, align 4, !tbaa !19
  %mul4 = shl nsw i32 %nelr, 1
  %add5 = add nsw i32 %call, %mul4
  %arrayidx6 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add5
  %2 = load float, ptr addrspace(1) %arrayidx6, align 4, !tbaa !19
  %mul7 = mul nsw i32 %nelr, 3
  %add8 = add nsw i32 %call, %mul7
  %arrayidx9 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add8
  %3 = load float, ptr addrspace(1) %arrayidx9, align 4, !tbaa !19
  %mul10 = shl nsw i32 %nelr, 2
  %add11 = add nsw i32 %call, %mul10
  %arrayidx12 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add11
  %4 = load float, ptr addrspace(1) %arrayidx12, align 4, !tbaa !19
  %div.i = fdiv float %1, %0, !fpmath !25
  %div2.i = fdiv float %2, %0, !fpmath !25
  %div4.i = fdiv float %3, %0, !fpmath !25
  %mul3.i = fmul float %div2.i, %div2.i
  %5 = tail call float @llvm.fmuladd.f32(float %div.i, float %div.i, float %mul3.i)
  %6 = tail call float @llvm.fmuladd.f32(float %div4.i, float %div4.i, float %5)
  %call14 = tail call float @_Z4sqrtf(float noundef %6) #4, !fpmath !26
  %neg.i = fmul float %0, -5.000000e-01
  %7 = tail call float @llvm.fmuladd.f32(float %neg.i, float %6, float %4)
  %mul2.i = fmul float %7, 0x3FD9999980000000
  %mul.i = fmul float %mul2.i, 0x3FF6666660000000
  %div.i472 = fdiv float %mul.i, %0, !fpmath !25
  %call.i = tail call float @_Z4sqrtf(float noundef %div.i472) #4, !fpmath !26
  %8 = tail call float @llvm.fmuladd.f32(float %div.i, float %1, float %mul2.i)
  %mul.i476 = fmul float %div.i, %2
  %mul6.i = fmul float %div.i, %3
  %9 = tail call float @llvm.fmuladd.f32(float %div2.i, float %2, float %mul2.i)
  %mul16.i = fmul float %3, %div2.i
  %10 = tail call float @llvm.fmuladd.f32(float %div4.i, float %3, float %mul2.i)
  %add.i = fadd float %4, %mul2.i
  %mul27.i = fmul float %div.i, %add.i
  %mul30.i = fmul float %div2.i, %add.i
  %mul33.i = fmul float %div4.i, %add.i
  %11 = getelementptr float, ptr addrspace(1) %normals, i32 %call
  %arrayidx188 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 1
  %arrayidx217 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 2
  %y222 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_density_energy, i32 0, i32 1
  %y227 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_x, i32 0, i32 1
  %y233 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_y, i32 0, i32 1
  %y239 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_z, i32 0, i32 1
  %arrayidx246 = getelementptr inbounds float, ptr addrspace(4) %ff_variable, i32 3
  %z251 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_density_energy, i32 0, i32 2
  %z256 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_x, i32 0, i32 2
  %z262 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_y, i32 0, i32 2
  %z268 = getelementptr inbounds %struct.FLOAT3, ptr addrspace(4) %ff_flux_contribution_momentum_z, i32 0, i32 2
  %arrayidx23 = getelementptr inbounds i32, ptr addrspace(1) %elements_surrounding_elements, i32 %call
  %12 = load i32, ptr addrspace(1) %arrayidx23, align 4, !tbaa !31
  %13 = load float, ptr addrspace(1) %11, align 4, !tbaa !19
  %mul30 = shl nsw i32 %nelr, 2
  %arrayidx32 = getelementptr float, ptr addrspace(1) %11, i32 %mul30
  %14 = load float, ptr addrspace(1) %arrayidx32, align 4, !tbaa !19
  %mul35 = shl nsw i32 %nelr, 3
  %arrayidx37 = getelementptr float, ptr addrspace(1) %11, i32 %mul35
  %15 = load float, ptr addrspace(1) %arrayidx37, align 4, !tbaa !19
  %mul44 = fmul float %14, %14
  %16 = tail call float @llvm.fmuladd.f32(float %13, float %13, float %mul44)
  %17 = tail call float @llvm.fmuladd.f32(float %15, float %15, float %16)
  %call48 = tail call float @_Z4sqrtf(float noundef %17) #4, !fpmath !26
  %cmp49 = icmp sgt i32 %12, -1
  br i1 %cmp49, label %if.then50, label %if.else

if.then50:                                        ; preds = %if.end
  %arrayidx53 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %12
  %18 = load float, ptr addrspace(1) %arrayidx53, align 4, !tbaa !19
  %arrayidx56 = getelementptr float, ptr addrspace(1) %arrayidx53, i32 %nelr
  %19 = load float, ptr addrspace(1) %arrayidx56, align 4, !tbaa !19
  %arrayidx60 = getelementptr float, ptr addrspace(1) %arrayidx53, i32 %mul4
  %20 = load float, ptr addrspace(1) %arrayidx60, align 4, !tbaa !19
  %arrayidx64 = getelementptr float, ptr addrspace(1) %arrayidx53, i32 %mul7
  %21 = load float, ptr addrspace(1) %arrayidx64, align 4, !tbaa !19
  %arrayidx68 = getelementptr float, ptr addrspace(1) %arrayidx53, i32 %mul10
  %22 = load float, ptr addrspace(1) %arrayidx68, align 4, !tbaa !19
  %div.i479 = fdiv float %19, %18, !fpmath !25
  %div2.i481 = fdiv float %20, %18, !fpmath !25
  %div4.i484 = fdiv float %21, %18, !fpmath !25
  %mul3.i488 = fmul float %div2.i481, %div2.i481
  %23 = tail call float @llvm.fmuladd.f32(float %div.i479, float %div.i479, float %mul3.i488)
  %24 = tail call float @llvm.fmuladd.f32(float %div4.i484, float %div4.i484, float %23)
  %neg.i490 = fmul float %18, -5.000000e-01
  %25 = tail call float @llvm.fmuladd.f32(float %neg.i490, float %24, float %22)
  %mul2.i491 = fmul float %25, 0x3FD9999980000000
  %mul.i492 = fmul float %mul2.i491, 0x3FF6666660000000
  %div.i493 = fdiv float %mul.i492, %18, !fpmath !25
  %call.i494 = tail call float @_Z4sqrtf(float noundef %div.i493) #4, !fpmath !26
  %26 = tail call float @llvm.fmuladd.f32(float %div.i479, float %19, float %mul2.i491)
  %mul.i498 = fmul float %div.i479, %20
  %mul6.i501 = fmul float %div.i479, %21
  %27 = tail call float @llvm.fmuladd.f32(float %div2.i481, float %20, float %mul2.i491)
  %mul16.i505 = fmul float %21, %div2.i481
  %28 = tail call float @llvm.fmuladd.f32(float %div4.i484, float %21, float %mul2.i491)
  %add.i510 = fadd float %22, %mul2.i491
  %mul27.i511 = fmul float %div.i479, %add.i510
  %mul30.i512 = fmul float %div2.i481, %add.i510
  %mul33.i514 = fmul float %div4.i484, %add.i510
  %mul72 = fmul float %call48, 0xBFC99999A0000000
  %mul73 = fmul float %mul72, 5.000000e-01
  %call74 = tail call float @_Z4sqrtf(float noundef %24) #4, !fpmath !26
  %add75 = fadd float %call14, %call74
  %add76 = fadd float %call.i, %add75
  %add77 = fadd float %call.i494, %add76
  %mul78 = fmul float %mul73, %add77
  %sub = fsub float %0, %18
  %29 = tail call float @llvm.fmuladd.f32(float %mul78, float %sub, float 0.000000e+00)
  %sub80 = fsub float %4, %22
  %30 = tail call float @llvm.fmuladd.f32(float %mul78, float %sub80, float 0.000000e+00)
  %sub84 = fsub float %1, %19
  %31 = tail call float @llvm.fmuladd.f32(float %mul78, float %sub84, float 0.000000e+00)
  %sub89 = fsub float %2, %20
  %32 = tail call float @llvm.fmuladd.f32(float %mul78, float %sub89, float 0.000000e+00)
  %sub94 = fsub float %3, %21
  %33 = tail call float @llvm.fmuladd.f32(float %mul78, float %sub94, float 0.000000e+00)
  %mul98 = fmul float %13, 5.000000e-01
  %add101 = fadd float %1, %19
  %34 = tail call float @llvm.fmuladd.f32(float %mul98, float %add101, float %29)
  %add105 = fadd float %mul27.i, %mul27.i511
  %35 = tail call float @llvm.fmuladd.f32(float %mul98, float %add105, float %30)
  %add109 = fadd float %8, %26
  %36 = tail call float @llvm.fmuladd.f32(float %mul98, float %add109, float %31)
  %add114 = fadd float %mul.i476, %mul.i498
  %37 = tail call float @llvm.fmuladd.f32(float %mul98, float %add114, float %32)
  %add119 = fadd float %mul6.i, %mul6.i501
  %38 = tail call float @llvm.fmuladd.f32(float %mul98, float %add119, float %33)
  %mul123 = fmul float %14, 5.000000e-01
  %add126 = fadd float %2, %20
  %39 = tail call float @llvm.fmuladd.f32(float %mul123, float %add126, float %34)
  %add130 = fadd float %mul30.i, %mul30.i512
  %40 = tail call float @llvm.fmuladd.f32(float %mul123, float %add130, float %35)
  %41 = tail call float @llvm.fmuladd.f32(float %mul123, float %add114, float %36)
  %add139 = fadd float %9, %27
  %42 = tail call float @llvm.fmuladd.f32(float %mul123, float %add139, float %37)
  %add144 = fadd float %mul16.i, %mul16.i505
  %43 = tail call float @llvm.fmuladd.f32(float %mul123, float %add144, float %38)
  %mul148 = fmul float %15, 5.000000e-01
  %add151 = fadd float %3, %21
  %44 = tail call float @llvm.fmuladd.f32(float %mul148, float %add151, float %39)
  %add155 = fadd float %mul33.i, %mul33.i514
  %45 = tail call float @llvm.fmuladd.f32(float %mul148, float %add155, float %40)
  %46 = tail call float @llvm.fmuladd.f32(float %mul148, float %add119, float %41)
  %47 = tail call float @llvm.fmuladd.f32(float %mul148, float %add144, float %42)
  %add169 = fadd float %10, %28
  %48 = tail call float @llvm.fmuladd.f32(float %mul148, float %add169, float %43)
  br label %for.inc

if.else:                                          ; preds = %if.end
  switch i32 %12, label %for.inc [
    i32 -1, label %if.then173
    i32 -2, label %if.then185
  ]

if.then173:                                       ; preds = %if.else
  %49 = tail call float @llvm.fmuladd.f32(float %13, float %mul2.i, float 0.000000e+00)
  %50 = tail call float @llvm.fmuladd.f32(float %14, float %mul2.i, float 0.000000e+00)
  %51 = tail call float @llvm.fmuladd.f32(float %15, float %mul2.i, float 0.000000e+00)
  br label %for.inc

if.then185:                                       ; preds = %if.else
  %mul187 = fmul float %13, 5.000000e-01
  %52 = load float, ptr addrspace(4) %arrayidx188, align 4, !tbaa !19
  %add190 = fadd float %1, %52
  %53 = tail call float @llvm.fmuladd.f32(float %mul187, float %add190, float 0.000000e+00)
  %54 = load float, ptr addrspace(4) %ff_flux_contribution_density_energy, align 4, !tbaa !33
  %add195 = fadd float %mul27.i, %54
  %55 = tail call float @llvm.fmuladd.f32(float %mul187, float %add195, float 0.000000e+00)
  %56 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_x, align 4, !tbaa !33
  %add200 = fadd float %8, %56
  %57 = tail call float @llvm.fmuladd.f32(float %mul187, float %add200, float 0.000000e+00)
  %58 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_y, align 4, !tbaa !33
  %add206 = fadd float %mul.i476, %58
  %59 = tail call float @llvm.fmuladd.f32(float %mul187, float %add206, float 0.000000e+00)
  %60 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_z, align 4, !tbaa !33
  %add212 = fadd float %mul6.i, %60
  %61 = tail call float @llvm.fmuladd.f32(float %mul187, float %add212, float 0.000000e+00)
  %mul216 = fmul float %14, 5.000000e-01
  %62 = load float, ptr addrspace(4) %arrayidx217, align 4, !tbaa !19
  %add219 = fadd float %2, %62
  %63 = tail call float @llvm.fmuladd.f32(float %mul216, float %add219, float %53)
  %64 = load float, ptr addrspace(4) %y222, align 4, !tbaa !35
  %add224 = fadd float %mul30.i, %64
  %65 = tail call float @llvm.fmuladd.f32(float %mul216, float %add224, float %55)
  %66 = load float, ptr addrspace(4) %y227, align 4, !tbaa !35
  %add229 = fadd float %mul.i476, %66
  %67 = tail call float @llvm.fmuladd.f32(float %mul216, float %add229, float %57)
  %68 = load float, ptr addrspace(4) %y233, align 4, !tbaa !35
  %add235 = fadd float %9, %68
  %69 = tail call float @llvm.fmuladd.f32(float %mul216, float %add235, float %59)
  %70 = load float, ptr addrspace(4) %y239, align 4, !tbaa !35
  %add241 = fadd float %mul16.i, %70
  %71 = tail call float @llvm.fmuladd.f32(float %mul216, float %add241, float %61)
  %mul245 = fmul float %15, 5.000000e-01
  %72 = load float, ptr addrspace(4) %arrayidx246, align 4, !tbaa !19
  %add248 = fadd float %3, %72
  %73 = tail call float @llvm.fmuladd.f32(float %mul245, float %add248, float %63)
  %74 = load float, ptr addrspace(4) %z251, align 4, !tbaa !36
  %add253 = fadd float %mul33.i, %74
  %75 = tail call float @llvm.fmuladd.f32(float %mul245, float %add253, float %65)
  %76 = load float, ptr addrspace(4) %z256, align 4, !tbaa !36
  %add258 = fadd float %mul6.i, %76
  %77 = tail call float @llvm.fmuladd.f32(float %mul245, float %add258, float %67)
  %78 = load float, ptr addrspace(4) %z262, align 4, !tbaa !36
  %add264 = fadd float %mul16.i, %78
  %79 = tail call float @llvm.fmuladd.f32(float %mul245, float %add264, float %69)
  %80 = load float, ptr addrspace(4) %z268, align 4, !tbaa !36
  %add270 = fadd float %10, %80
  %81 = tail call float @llvm.fmuladd.f32(float %mul245, float %add270, float %71)
  br label %for.inc

for.inc:                                          ; preds = %if.else, %if.then50, %if.then185, %if.then173
  %flux_i_momentum.sroa.20.1 = phi float [ %47, %if.then50 ], [ %50, %if.then173 ], [ %79, %if.then185 ], [ 0.000000e+00, %if.else ]
  %flux_i_momentum.sroa.0.1 = phi float [ %46, %if.then50 ], [ %49, %if.then173 ], [ %77, %if.then185 ], [ 0.000000e+00, %if.else ]
  %flux_i_density_energy.1 = phi float [ %45, %if.then50 ], [ 0.000000e+00, %if.then173 ], [ %75, %if.then185 ], [ 0.000000e+00, %if.else ]
  %flux_i_momentum.sroa.38.1 = phi float [ %48, %if.then50 ], [ %51, %if.then173 ], [ %81, %if.then185 ], [ 0.000000e+00, %if.else ]
  %flux_i_density.1 = phi float [ %44, %if.then50 ], [ 0.000000e+00, %if.then173 ], [ %73, %if.then185 ], [ 0.000000e+00, %if.else ]
  %arrayidx23.1 = getelementptr inbounds i32, ptr addrspace(1) %elements_surrounding_elements, i32 %add2
  %82 = load i32, ptr addrspace(1) %arrayidx23.1, align 4, !tbaa !31
  %arrayidx27.1 = getelementptr inbounds float, ptr addrspace(1) %normals, i32 %add2
  %83 = load float, ptr addrspace(1) %arrayidx27.1, align 4, !tbaa !19
  %mul30.1 = mul nsw i32 %nelr, 5
  %arrayidx32.1 = getelementptr float, ptr addrspace(1) %11, i32 %mul30.1
  %84 = load float, ptr addrspace(1) %arrayidx32.1, align 4, !tbaa !19
  %mul35.1 = mul nsw i32 %nelr, 9
  %arrayidx37.1 = getelementptr float, ptr addrspace(1) %11, i32 %mul35.1
  %85 = load float, ptr addrspace(1) %arrayidx37.1, align 4, !tbaa !19
  %mul44.1 = fmul float %84, %84
  %86 = tail call float @llvm.fmuladd.f32(float %83, float %83, float %mul44.1)
  %87 = tail call float @llvm.fmuladd.f32(float %85, float %85, float %86)
  %call48.1 = tail call float @_Z4sqrtf(float noundef %87) #4, !fpmath !26
  %cmp49.1 = icmp sgt i32 %82, -1
  br i1 %cmp49.1, label %if.then50.1, label %if.else.1

if.else.1:                                        ; preds = %for.inc
  switch i32 %82, label %for.inc.1 [
    i32 -1, label %if.then173.1
    i32 -2, label %if.then185.1
  ]

if.then185.1:                                     ; preds = %if.else.1
  %mul187.1 = fmul float %83, 5.000000e-01
  %88 = load float, ptr addrspace(4) %arrayidx188, align 4, !tbaa !19
  %add190.1 = fadd float %1, %88
  %89 = tail call float @llvm.fmuladd.f32(float %mul187.1, float %add190.1, float %flux_i_density.1)
  %90 = load float, ptr addrspace(4) %ff_flux_contribution_density_energy, align 4, !tbaa !33
  %add195.1 = fadd float %mul27.i, %90
  %91 = tail call float @llvm.fmuladd.f32(float %mul187.1, float %add195.1, float %flux_i_density_energy.1)
  %92 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_x, align 4, !tbaa !33
  %add200.1 = fadd float %8, %92
  %93 = tail call float @llvm.fmuladd.f32(float %mul187.1, float %add200.1, float %flux_i_momentum.sroa.0.1)
  %94 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_y, align 4, !tbaa !33
  %add206.1 = fadd float %mul.i476, %94
  %95 = tail call float @llvm.fmuladd.f32(float %mul187.1, float %add206.1, float %flux_i_momentum.sroa.20.1)
  %96 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_z, align 4, !tbaa !33
  %add212.1 = fadd float %mul6.i, %96
  %97 = tail call float @llvm.fmuladd.f32(float %mul187.1, float %add212.1, float %flux_i_momentum.sroa.38.1)
  %mul216.1 = fmul float %84, 5.000000e-01
  %98 = load float, ptr addrspace(4) %arrayidx217, align 4, !tbaa !19
  %add219.1 = fadd float %2, %98
  %99 = tail call float @llvm.fmuladd.f32(float %mul216.1, float %add219.1, float %89)
  %100 = load float, ptr addrspace(4) %y222, align 4, !tbaa !35
  %add224.1 = fadd float %mul30.i, %100
  %101 = tail call float @llvm.fmuladd.f32(float %mul216.1, float %add224.1, float %91)
  %102 = load float, ptr addrspace(4) %y227, align 4, !tbaa !35
  %add229.1 = fadd float %mul.i476, %102
  %103 = tail call float @llvm.fmuladd.f32(float %mul216.1, float %add229.1, float %93)
  %104 = load float, ptr addrspace(4) %y233, align 4, !tbaa !35
  %add235.1 = fadd float %9, %104
  %105 = tail call float @llvm.fmuladd.f32(float %mul216.1, float %add235.1, float %95)
  %106 = load float, ptr addrspace(4) %y239, align 4, !tbaa !35
  %add241.1 = fadd float %mul16.i, %106
  %107 = tail call float @llvm.fmuladd.f32(float %mul216.1, float %add241.1, float %97)
  %mul245.1 = fmul float %85, 5.000000e-01
  %108 = load float, ptr addrspace(4) %arrayidx246, align 4, !tbaa !19
  %add248.1 = fadd float %3, %108
  %109 = tail call float @llvm.fmuladd.f32(float %mul245.1, float %add248.1, float %99)
  %110 = load float, ptr addrspace(4) %z251, align 4, !tbaa !36
  %add253.1 = fadd float %mul33.i, %110
  %111 = tail call float @llvm.fmuladd.f32(float %mul245.1, float %add253.1, float %101)
  %112 = load float, ptr addrspace(4) %z256, align 4, !tbaa !36
  %add258.1 = fadd float %mul6.i, %112
  %113 = tail call float @llvm.fmuladd.f32(float %mul245.1, float %add258.1, float %103)
  %114 = load float, ptr addrspace(4) %z262, align 4, !tbaa !36
  %add264.1 = fadd float %mul16.i, %114
  %115 = tail call float @llvm.fmuladd.f32(float %mul245.1, float %add264.1, float %105)
  %116 = load float, ptr addrspace(4) %z268, align 4, !tbaa !36
  %add270.1 = fadd float %10, %116
  %117 = tail call float @llvm.fmuladd.f32(float %mul245.1, float %add270.1, float %107)
  br label %for.inc.1

if.then173.1:                                     ; preds = %if.else.1
  %118 = tail call float @llvm.fmuladd.f32(float %83, float %mul2.i, float %flux_i_momentum.sroa.0.1)
  %119 = tail call float @llvm.fmuladd.f32(float %84, float %mul2.i, float %flux_i_momentum.sroa.20.1)
  %120 = tail call float @llvm.fmuladd.f32(float %85, float %mul2.i, float %flux_i_momentum.sroa.38.1)
  br label %for.inc.1

if.then50.1:                                      ; preds = %for.inc
  %arrayidx53.1 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %82
  %121 = load float, ptr addrspace(1) %arrayidx53.1, align 4, !tbaa !19
  %arrayidx56.1 = getelementptr float, ptr addrspace(1) %arrayidx53.1, i32 %nelr
  %122 = load float, ptr addrspace(1) %arrayidx56.1, align 4, !tbaa !19
  %arrayidx60.1 = getelementptr float, ptr addrspace(1) %arrayidx53.1, i32 %mul4
  %123 = load float, ptr addrspace(1) %arrayidx60.1, align 4, !tbaa !19
  %arrayidx64.1 = getelementptr float, ptr addrspace(1) %arrayidx53.1, i32 %mul7
  %124 = load float, ptr addrspace(1) %arrayidx64.1, align 4, !tbaa !19
  %arrayidx68.1 = getelementptr float, ptr addrspace(1) %arrayidx53.1, i32 %mul10
  %125 = load float, ptr addrspace(1) %arrayidx68.1, align 4, !tbaa !19
  %div.i479.1 = fdiv float %122, %121, !fpmath !25
  %div2.i481.1 = fdiv float %123, %121, !fpmath !25
  %div4.i484.1 = fdiv float %124, %121, !fpmath !25
  %mul3.i488.1 = fmul float %div2.i481.1, %div2.i481.1
  %126 = tail call float @llvm.fmuladd.f32(float %div.i479.1, float %div.i479.1, float %mul3.i488.1)
  %127 = tail call float @llvm.fmuladd.f32(float %div4.i484.1, float %div4.i484.1, float %126)
  %neg.i490.1 = fmul float %121, -5.000000e-01
  %128 = tail call float @llvm.fmuladd.f32(float %neg.i490.1, float %127, float %125)
  %mul2.i491.1 = fmul float %128, 0x3FD9999980000000
  %mul.i492.1 = fmul float %mul2.i491.1, 0x3FF6666660000000
  %div.i493.1 = fdiv float %mul.i492.1, %121, !fpmath !25
  %call.i494.1 = tail call float @_Z4sqrtf(float noundef %div.i493.1) #4, !fpmath !26
  %129 = tail call float @llvm.fmuladd.f32(float %div.i479.1, float %122, float %mul2.i491.1)
  %mul.i498.1 = fmul float %div.i479.1, %123
  %mul6.i501.1 = fmul float %div.i479.1, %124
  %130 = tail call float @llvm.fmuladd.f32(float %div2.i481.1, float %123, float %mul2.i491.1)
  %mul16.i505.1 = fmul float %124, %div2.i481.1
  %131 = tail call float @llvm.fmuladd.f32(float %div4.i484.1, float %124, float %mul2.i491.1)
  %add.i510.1 = fadd float %125, %mul2.i491.1
  %mul27.i511.1 = fmul float %div.i479.1, %add.i510.1
  %mul30.i512.1 = fmul float %div2.i481.1, %add.i510.1
  %mul33.i514.1 = fmul float %div4.i484.1, %add.i510.1
  %mul72.1 = fmul float %call48.1, 0xBFC99999A0000000
  %mul73.1 = fmul float %mul72.1, 5.000000e-01
  %call74.1 = tail call float @_Z4sqrtf(float noundef %127) #4, !fpmath !26
  %add75.1 = fadd float %call14, %call74.1
  %add76.1 = fadd float %call.i, %add75.1
  %add77.1 = fadd float %call.i494.1, %add76.1
  %mul78.1 = fmul float %mul73.1, %add77.1
  %sub.1 = fsub float %0, %121
  %132 = tail call float @llvm.fmuladd.f32(float %mul78.1, float %sub.1, float %flux_i_density.1)
  %sub80.1 = fsub float %4, %125
  %133 = tail call float @llvm.fmuladd.f32(float %mul78.1, float %sub80.1, float %flux_i_density_energy.1)
  %sub84.1 = fsub float %1, %122
  %134 = tail call float @llvm.fmuladd.f32(float %mul78.1, float %sub84.1, float %flux_i_momentum.sroa.0.1)
  %sub89.1 = fsub float %2, %123
  %135 = tail call float @llvm.fmuladd.f32(float %mul78.1, float %sub89.1, float %flux_i_momentum.sroa.20.1)
  %sub94.1 = fsub float %3, %124
  %136 = tail call float @llvm.fmuladd.f32(float %mul78.1, float %sub94.1, float %flux_i_momentum.sroa.38.1)
  %mul98.1 = fmul float %83, 5.000000e-01
  %add101.1 = fadd float %1, %122
  %137 = tail call float @llvm.fmuladd.f32(float %mul98.1, float %add101.1, float %132)
  %add105.1 = fadd float %mul27.i, %mul27.i511.1
  %138 = tail call float @llvm.fmuladd.f32(float %mul98.1, float %add105.1, float %133)
  %add109.1 = fadd float %8, %129
  %139 = tail call float @llvm.fmuladd.f32(float %mul98.1, float %add109.1, float %134)
  %add114.1 = fadd float %mul.i476, %mul.i498.1
  %140 = tail call float @llvm.fmuladd.f32(float %mul98.1, float %add114.1, float %135)
  %add119.1 = fadd float %mul6.i, %mul6.i501.1
  %141 = tail call float @llvm.fmuladd.f32(float %mul98.1, float %add119.1, float %136)
  %mul123.1 = fmul float %84, 5.000000e-01
  %add126.1 = fadd float %2, %123
  %142 = tail call float @llvm.fmuladd.f32(float %mul123.1, float %add126.1, float %137)
  %add130.1 = fadd float %mul30.i, %mul30.i512.1
  %143 = tail call float @llvm.fmuladd.f32(float %mul123.1, float %add130.1, float %138)
  %144 = tail call float @llvm.fmuladd.f32(float %mul123.1, float %add114.1, float %139)
  %add139.1 = fadd float %9, %130
  %145 = tail call float @llvm.fmuladd.f32(float %mul123.1, float %add139.1, float %140)
  %add144.1 = fadd float %mul16.i, %mul16.i505.1
  %146 = tail call float @llvm.fmuladd.f32(float %mul123.1, float %add144.1, float %141)
  %mul148.1 = fmul float %85, 5.000000e-01
  %add151.1 = fadd float %3, %124
  %147 = tail call float @llvm.fmuladd.f32(float %mul148.1, float %add151.1, float %142)
  %add155.1 = fadd float %mul33.i, %mul33.i514.1
  %148 = tail call float @llvm.fmuladd.f32(float %mul148.1, float %add155.1, float %143)
  %149 = tail call float @llvm.fmuladd.f32(float %mul148.1, float %add119.1, float %144)
  %150 = tail call float @llvm.fmuladd.f32(float %mul148.1, float %add144.1, float %145)
  %add169.1 = fadd float %10, %131
  %151 = tail call float @llvm.fmuladd.f32(float %mul148.1, float %add169.1, float %146)
  br label %for.inc.1

for.inc.1:                                        ; preds = %if.then50.1, %if.then173.1, %if.then185.1, %if.else.1
  %flux_i_momentum.sroa.20.1.1 = phi float [ %150, %if.then50.1 ], [ %119, %if.then173.1 ], [ %115, %if.then185.1 ], [ %flux_i_momentum.sroa.20.1, %if.else.1 ]
  %flux_i_momentum.sroa.0.1.1 = phi float [ %149, %if.then50.1 ], [ %118, %if.then173.1 ], [ %113, %if.then185.1 ], [ %flux_i_momentum.sroa.0.1, %if.else.1 ]
  %flux_i_density_energy.1.1 = phi float [ %148, %if.then50.1 ], [ %flux_i_density_energy.1, %if.then173.1 ], [ %111, %if.then185.1 ], [ %flux_i_density_energy.1, %if.else.1 ]
  %flux_i_momentum.sroa.38.1.1 = phi float [ %151, %if.then50.1 ], [ %120, %if.then173.1 ], [ %117, %if.then185.1 ], [ %flux_i_momentum.sroa.38.1, %if.else.1 ]
  %flux_i_density.1.1 = phi float [ %147, %if.then50.1 ], [ %flux_i_density.1, %if.then173.1 ], [ %109, %if.then185.1 ], [ %flux_i_density.1, %if.else.1 ]
  %mul21.2 = shl nsw i32 %nelr, 1
  %add22.2 = add nsw i32 %mul21.2, %call
  %arrayidx23.2 = getelementptr inbounds i32, ptr addrspace(1) %elements_surrounding_elements, i32 %add22.2
  %152 = load i32, ptr addrspace(1) %arrayidx23.2, align 4, !tbaa !31
  %arrayidx27.2 = getelementptr inbounds float, ptr addrspace(1) %normals, i32 %add22.2
  %153 = load float, ptr addrspace(1) %arrayidx27.2, align 4, !tbaa !19
  %mul30.2 = mul nsw i32 %nelr, 6
  %arrayidx32.2 = getelementptr float, ptr addrspace(1) %11, i32 %mul30.2
  %154 = load float, ptr addrspace(1) %arrayidx32.2, align 4, !tbaa !19
  %mul35.2 = mul nsw i32 %nelr, 10
  %arrayidx37.2 = getelementptr float, ptr addrspace(1) %11, i32 %mul35.2
  %155 = load float, ptr addrspace(1) %arrayidx37.2, align 4, !tbaa !19
  %mul44.2 = fmul float %154, %154
  %156 = tail call float @llvm.fmuladd.f32(float %153, float %153, float %mul44.2)
  %157 = tail call float @llvm.fmuladd.f32(float %155, float %155, float %156)
  %call48.2 = tail call float @_Z4sqrtf(float noundef %157) #4, !fpmath !26
  %cmp49.2 = icmp sgt i32 %152, -1
  br i1 %cmp49.2, label %if.then50.2, label %if.else.2

if.else.2:                                        ; preds = %for.inc.1
  switch i32 %152, label %for.inc.2 [
    i32 -1, label %if.then173.2
    i32 -2, label %if.then185.2
  ]

if.then185.2:                                     ; preds = %if.else.2
  %mul187.2 = fmul float %153, 5.000000e-01
  %158 = load float, ptr addrspace(4) %arrayidx188, align 4, !tbaa !19
  %add190.2 = fadd float %1, %158
  %159 = tail call float @llvm.fmuladd.f32(float %mul187.2, float %add190.2, float %flux_i_density.1.1)
  %160 = load float, ptr addrspace(4) %ff_flux_contribution_density_energy, align 4, !tbaa !33
  %add195.2 = fadd float %mul27.i, %160
  %161 = tail call float @llvm.fmuladd.f32(float %mul187.2, float %add195.2, float %flux_i_density_energy.1.1)
  %162 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_x, align 4, !tbaa !33
  %add200.2 = fadd float %8, %162
  %163 = tail call float @llvm.fmuladd.f32(float %mul187.2, float %add200.2, float %flux_i_momentum.sroa.0.1.1)
  %164 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_y, align 4, !tbaa !33
  %add206.2 = fadd float %mul.i476, %164
  %165 = tail call float @llvm.fmuladd.f32(float %mul187.2, float %add206.2, float %flux_i_momentum.sroa.20.1.1)
  %166 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_z, align 4, !tbaa !33
  %add212.2 = fadd float %mul6.i, %166
  %167 = tail call float @llvm.fmuladd.f32(float %mul187.2, float %add212.2, float %flux_i_momentum.sroa.38.1.1)
  %mul216.2 = fmul float %154, 5.000000e-01
  %168 = load float, ptr addrspace(4) %arrayidx217, align 4, !tbaa !19
  %add219.2 = fadd float %2, %168
  %169 = tail call float @llvm.fmuladd.f32(float %mul216.2, float %add219.2, float %159)
  %170 = load float, ptr addrspace(4) %y222, align 4, !tbaa !35
  %add224.2 = fadd float %mul30.i, %170
  %171 = tail call float @llvm.fmuladd.f32(float %mul216.2, float %add224.2, float %161)
  %172 = load float, ptr addrspace(4) %y227, align 4, !tbaa !35
  %add229.2 = fadd float %mul.i476, %172
  %173 = tail call float @llvm.fmuladd.f32(float %mul216.2, float %add229.2, float %163)
  %174 = load float, ptr addrspace(4) %y233, align 4, !tbaa !35
  %add235.2 = fadd float %9, %174
  %175 = tail call float @llvm.fmuladd.f32(float %mul216.2, float %add235.2, float %165)
  %176 = load float, ptr addrspace(4) %y239, align 4, !tbaa !35
  %add241.2 = fadd float %mul16.i, %176
  %177 = tail call float @llvm.fmuladd.f32(float %mul216.2, float %add241.2, float %167)
  %mul245.2 = fmul float %155, 5.000000e-01
  %178 = load float, ptr addrspace(4) %arrayidx246, align 4, !tbaa !19
  %add248.2 = fadd float %3, %178
  %179 = tail call float @llvm.fmuladd.f32(float %mul245.2, float %add248.2, float %169)
  %180 = load float, ptr addrspace(4) %z251, align 4, !tbaa !36
  %add253.2 = fadd float %mul33.i, %180
  %181 = tail call float @llvm.fmuladd.f32(float %mul245.2, float %add253.2, float %171)
  %182 = load float, ptr addrspace(4) %z256, align 4, !tbaa !36
  %add258.2 = fadd float %mul6.i, %182
  %183 = tail call float @llvm.fmuladd.f32(float %mul245.2, float %add258.2, float %173)
  %184 = load float, ptr addrspace(4) %z262, align 4, !tbaa !36
  %add264.2 = fadd float %mul16.i, %184
  %185 = tail call float @llvm.fmuladd.f32(float %mul245.2, float %add264.2, float %175)
  %186 = load float, ptr addrspace(4) %z268, align 4, !tbaa !36
  %add270.2 = fadd float %10, %186
  %187 = tail call float @llvm.fmuladd.f32(float %mul245.2, float %add270.2, float %177)
  br label %for.inc.2

if.then173.2:                                     ; preds = %if.else.2
  %188 = tail call float @llvm.fmuladd.f32(float %153, float %mul2.i, float %flux_i_momentum.sroa.0.1.1)
  %189 = tail call float @llvm.fmuladd.f32(float %154, float %mul2.i, float %flux_i_momentum.sroa.20.1.1)
  %190 = tail call float @llvm.fmuladd.f32(float %155, float %mul2.i, float %flux_i_momentum.sroa.38.1.1)
  br label %for.inc.2

if.then50.2:                                      ; preds = %for.inc.1
  %arrayidx53.2 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %152
  %191 = load float, ptr addrspace(1) %arrayidx53.2, align 4, !tbaa !19
  %arrayidx56.2 = getelementptr float, ptr addrspace(1) %arrayidx53.2, i32 %nelr
  %192 = load float, ptr addrspace(1) %arrayidx56.2, align 4, !tbaa !19
  %arrayidx60.2 = getelementptr float, ptr addrspace(1) %arrayidx53.2, i32 %mul4
  %193 = load float, ptr addrspace(1) %arrayidx60.2, align 4, !tbaa !19
  %arrayidx64.2 = getelementptr float, ptr addrspace(1) %arrayidx53.2, i32 %mul7
  %194 = load float, ptr addrspace(1) %arrayidx64.2, align 4, !tbaa !19
  %arrayidx68.2 = getelementptr float, ptr addrspace(1) %arrayidx53.2, i32 %mul10
  %195 = load float, ptr addrspace(1) %arrayidx68.2, align 4, !tbaa !19
  %div.i479.2 = fdiv float %192, %191, !fpmath !25
  %div2.i481.2 = fdiv float %193, %191, !fpmath !25
  %div4.i484.2 = fdiv float %194, %191, !fpmath !25
  %mul3.i488.2 = fmul float %div2.i481.2, %div2.i481.2
  %196 = tail call float @llvm.fmuladd.f32(float %div.i479.2, float %div.i479.2, float %mul3.i488.2)
  %197 = tail call float @llvm.fmuladd.f32(float %div4.i484.2, float %div4.i484.2, float %196)
  %neg.i490.2 = fmul float %191, -5.000000e-01
  %198 = tail call float @llvm.fmuladd.f32(float %neg.i490.2, float %197, float %195)
  %mul2.i491.2 = fmul float %198, 0x3FD9999980000000
  %mul.i492.2 = fmul float %mul2.i491.2, 0x3FF6666660000000
  %div.i493.2 = fdiv float %mul.i492.2, %191, !fpmath !25
  %call.i494.2 = tail call float @_Z4sqrtf(float noundef %div.i493.2) #4, !fpmath !26
  %199 = tail call float @llvm.fmuladd.f32(float %div.i479.2, float %192, float %mul2.i491.2)
  %mul.i498.2 = fmul float %div.i479.2, %193
  %mul6.i501.2 = fmul float %div.i479.2, %194
  %200 = tail call float @llvm.fmuladd.f32(float %div2.i481.2, float %193, float %mul2.i491.2)
  %mul16.i505.2 = fmul float %194, %div2.i481.2
  %201 = tail call float @llvm.fmuladd.f32(float %div4.i484.2, float %194, float %mul2.i491.2)
  %add.i510.2 = fadd float %195, %mul2.i491.2
  %mul27.i511.2 = fmul float %div.i479.2, %add.i510.2
  %mul30.i512.2 = fmul float %div2.i481.2, %add.i510.2
  %mul33.i514.2 = fmul float %div4.i484.2, %add.i510.2
  %mul72.2 = fmul float %call48.2, 0xBFC99999A0000000
  %mul73.2 = fmul float %mul72.2, 5.000000e-01
  %call74.2 = tail call float @_Z4sqrtf(float noundef %197) #4, !fpmath !26
  %add75.2 = fadd float %call14, %call74.2
  %add76.2 = fadd float %call.i, %add75.2
  %add77.2 = fadd float %call.i494.2, %add76.2
  %mul78.2 = fmul float %mul73.2, %add77.2
  %sub.2 = fsub float %0, %191
  %202 = tail call float @llvm.fmuladd.f32(float %mul78.2, float %sub.2, float %flux_i_density.1.1)
  %sub80.2 = fsub float %4, %195
  %203 = tail call float @llvm.fmuladd.f32(float %mul78.2, float %sub80.2, float %flux_i_density_energy.1.1)
  %sub84.2 = fsub float %1, %192
  %204 = tail call float @llvm.fmuladd.f32(float %mul78.2, float %sub84.2, float %flux_i_momentum.sroa.0.1.1)
  %sub89.2 = fsub float %2, %193
  %205 = tail call float @llvm.fmuladd.f32(float %mul78.2, float %sub89.2, float %flux_i_momentum.sroa.20.1.1)
  %sub94.2 = fsub float %3, %194
  %206 = tail call float @llvm.fmuladd.f32(float %mul78.2, float %sub94.2, float %flux_i_momentum.sroa.38.1.1)
  %mul98.2 = fmul float %153, 5.000000e-01
  %add101.2 = fadd float %1, %192
  %207 = tail call float @llvm.fmuladd.f32(float %mul98.2, float %add101.2, float %202)
  %add105.2 = fadd float %mul27.i, %mul27.i511.2
  %208 = tail call float @llvm.fmuladd.f32(float %mul98.2, float %add105.2, float %203)
  %add109.2 = fadd float %8, %199
  %209 = tail call float @llvm.fmuladd.f32(float %mul98.2, float %add109.2, float %204)
  %add114.2 = fadd float %mul.i476, %mul.i498.2
  %210 = tail call float @llvm.fmuladd.f32(float %mul98.2, float %add114.2, float %205)
  %add119.2 = fadd float %mul6.i, %mul6.i501.2
  %211 = tail call float @llvm.fmuladd.f32(float %mul98.2, float %add119.2, float %206)
  %mul123.2 = fmul float %154, 5.000000e-01
  %add126.2 = fadd float %2, %193
  %212 = tail call float @llvm.fmuladd.f32(float %mul123.2, float %add126.2, float %207)
  %add130.2 = fadd float %mul30.i, %mul30.i512.2
  %213 = tail call float @llvm.fmuladd.f32(float %mul123.2, float %add130.2, float %208)
  %214 = tail call float @llvm.fmuladd.f32(float %mul123.2, float %add114.2, float %209)
  %add139.2 = fadd float %9, %200
  %215 = tail call float @llvm.fmuladd.f32(float %mul123.2, float %add139.2, float %210)
  %add144.2 = fadd float %mul16.i, %mul16.i505.2
  %216 = tail call float @llvm.fmuladd.f32(float %mul123.2, float %add144.2, float %211)
  %mul148.2 = fmul float %155, 5.000000e-01
  %add151.2 = fadd float %3, %194
  %217 = tail call float @llvm.fmuladd.f32(float %mul148.2, float %add151.2, float %212)
  %add155.2 = fadd float %mul33.i, %mul33.i514.2
  %218 = tail call float @llvm.fmuladd.f32(float %mul148.2, float %add155.2, float %213)
  %219 = tail call float @llvm.fmuladd.f32(float %mul148.2, float %add119.2, float %214)
  %220 = tail call float @llvm.fmuladd.f32(float %mul148.2, float %add144.2, float %215)
  %add169.2 = fadd float %10, %201
  %221 = tail call float @llvm.fmuladd.f32(float %mul148.2, float %add169.2, float %216)
  br label %for.inc.2

for.inc.2:                                        ; preds = %if.then50.2, %if.then173.2, %if.then185.2, %if.else.2
  %flux_i_momentum.sroa.20.1.2 = phi float [ %220, %if.then50.2 ], [ %189, %if.then173.2 ], [ %185, %if.then185.2 ], [ %flux_i_momentum.sroa.20.1.1, %if.else.2 ]
  %flux_i_momentum.sroa.0.1.2 = phi float [ %219, %if.then50.2 ], [ %188, %if.then173.2 ], [ %183, %if.then185.2 ], [ %flux_i_momentum.sroa.0.1.1, %if.else.2 ]
  %flux_i_density_energy.1.2 = phi float [ %218, %if.then50.2 ], [ %flux_i_density_energy.1.1, %if.then173.2 ], [ %181, %if.then185.2 ], [ %flux_i_density_energy.1.1, %if.else.2 ]
  %flux_i_momentum.sroa.38.1.2 = phi float [ %221, %if.then50.2 ], [ %190, %if.then173.2 ], [ %187, %if.then185.2 ], [ %flux_i_momentum.sroa.38.1.1, %if.else.2 ]
  %flux_i_density.1.2 = phi float [ %217, %if.then50.2 ], [ %flux_i_density.1.1, %if.then173.2 ], [ %179, %if.then185.2 ], [ %flux_i_density.1.1, %if.else.2 ]
  %arrayidx23.3 = getelementptr inbounds i32, ptr addrspace(1) %elements_surrounding_elements, i32 %add8
  %222 = load i32, ptr addrspace(1) %arrayidx23.3, align 4, !tbaa !31
  %arrayidx27.3 = getelementptr inbounds float, ptr addrspace(1) %normals, i32 %add8
  %223 = load float, ptr addrspace(1) %arrayidx27.3, align 4, !tbaa !19
  %mul30.3 = mul nsw i32 %nelr, 7
  %arrayidx32.3 = getelementptr float, ptr addrspace(1) %11, i32 %mul30.3
  %224 = load float, ptr addrspace(1) %arrayidx32.3, align 4, !tbaa !19
  %mul35.3 = mul nsw i32 %nelr, 11
  %arrayidx37.3 = getelementptr float, ptr addrspace(1) %11, i32 %mul35.3
  %225 = load float, ptr addrspace(1) %arrayidx37.3, align 4, !tbaa !19
  %mul44.3 = fmul float %224, %224
  %226 = tail call float @llvm.fmuladd.f32(float %223, float %223, float %mul44.3)
  %227 = tail call float @llvm.fmuladd.f32(float %225, float %225, float %226)
  %call48.3 = tail call float @_Z4sqrtf(float noundef %227) #4, !fpmath !26
  %cmp49.3 = icmp sgt i32 %222, -1
  br i1 %cmp49.3, label %if.then50.3, label %if.else.3

if.else.3:                                        ; preds = %for.inc.2
  switch i32 %222, label %for.inc.3 [
    i32 -1, label %if.then173.3
    i32 -2, label %if.then185.3
  ]

if.then185.3:                                     ; preds = %if.else.3
  %mul187.3 = fmul float %223, 5.000000e-01
  %228 = load float, ptr addrspace(4) %arrayidx188, align 4, !tbaa !19
  %add190.3 = fadd float %1, %228
  %229 = tail call float @llvm.fmuladd.f32(float %mul187.3, float %add190.3, float %flux_i_density.1.2)
  %230 = load float, ptr addrspace(4) %ff_flux_contribution_density_energy, align 4, !tbaa !33
  %add195.3 = fadd float %mul27.i, %230
  %231 = tail call float @llvm.fmuladd.f32(float %mul187.3, float %add195.3, float %flux_i_density_energy.1.2)
  %232 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_x, align 4, !tbaa !33
  %add200.3 = fadd float %8, %232
  %233 = tail call float @llvm.fmuladd.f32(float %mul187.3, float %add200.3, float %flux_i_momentum.sroa.0.1.2)
  %234 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_y, align 4, !tbaa !33
  %add206.3 = fadd float %mul.i476, %234
  %235 = tail call float @llvm.fmuladd.f32(float %mul187.3, float %add206.3, float %flux_i_momentum.sroa.20.1.2)
  %236 = load float, ptr addrspace(4) %ff_flux_contribution_momentum_z, align 4, !tbaa !33
  %add212.3 = fadd float %mul6.i, %236
  %237 = tail call float @llvm.fmuladd.f32(float %mul187.3, float %add212.3, float %flux_i_momentum.sroa.38.1.2)
  %mul216.3 = fmul float %224, 5.000000e-01
  %238 = load float, ptr addrspace(4) %arrayidx217, align 4, !tbaa !19
  %add219.3 = fadd float %2, %238
  %239 = tail call float @llvm.fmuladd.f32(float %mul216.3, float %add219.3, float %229)
  %240 = load float, ptr addrspace(4) %y222, align 4, !tbaa !35
  %add224.3 = fadd float %mul30.i, %240
  %241 = tail call float @llvm.fmuladd.f32(float %mul216.3, float %add224.3, float %231)
  %242 = load float, ptr addrspace(4) %y227, align 4, !tbaa !35
  %add229.3 = fadd float %mul.i476, %242
  %243 = tail call float @llvm.fmuladd.f32(float %mul216.3, float %add229.3, float %233)
  %244 = load float, ptr addrspace(4) %y233, align 4, !tbaa !35
  %add235.3 = fadd float %9, %244
  %245 = tail call float @llvm.fmuladd.f32(float %mul216.3, float %add235.3, float %235)
  %246 = load float, ptr addrspace(4) %y239, align 4, !tbaa !35
  %add241.3 = fadd float %mul16.i, %246
  %247 = tail call float @llvm.fmuladd.f32(float %mul216.3, float %add241.3, float %237)
  %mul245.3 = fmul float %225, 5.000000e-01
  %248 = load float, ptr addrspace(4) %arrayidx246, align 4, !tbaa !19
  %add248.3 = fadd float %3, %248
  %249 = tail call float @llvm.fmuladd.f32(float %mul245.3, float %add248.3, float %239)
  %250 = load float, ptr addrspace(4) %z251, align 4, !tbaa !36
  %add253.3 = fadd float %mul33.i, %250
  %251 = tail call float @llvm.fmuladd.f32(float %mul245.3, float %add253.3, float %241)
  %252 = load float, ptr addrspace(4) %z256, align 4, !tbaa !36
  %add258.3 = fadd float %mul6.i, %252
  %253 = tail call float @llvm.fmuladd.f32(float %mul245.3, float %add258.3, float %243)
  %254 = load float, ptr addrspace(4) %z262, align 4, !tbaa !36
  %add264.3 = fadd float %mul16.i, %254
  %255 = tail call float @llvm.fmuladd.f32(float %mul245.3, float %add264.3, float %245)
  %256 = load float, ptr addrspace(4) %z268, align 4, !tbaa !36
  %add270.3 = fadd float %10, %256
  %257 = tail call float @llvm.fmuladd.f32(float %mul245.3, float %add270.3, float %247)
  br label %for.inc.3

if.then173.3:                                     ; preds = %if.else.3
  %258 = tail call float @llvm.fmuladd.f32(float %223, float %mul2.i, float %flux_i_momentum.sroa.0.1.2)
  %259 = tail call float @llvm.fmuladd.f32(float %224, float %mul2.i, float %flux_i_momentum.sroa.20.1.2)
  %260 = tail call float @llvm.fmuladd.f32(float %225, float %mul2.i, float %flux_i_momentum.sroa.38.1.2)
  br label %for.inc.3

if.then50.3:                                      ; preds = %for.inc.2
  %arrayidx53.3 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %222
  %261 = load float, ptr addrspace(1) %arrayidx53.3, align 4, !tbaa !19
  %arrayidx56.3 = getelementptr float, ptr addrspace(1) %arrayidx53.3, i32 %nelr
  %262 = load float, ptr addrspace(1) %arrayidx56.3, align 4, !tbaa !19
  %arrayidx60.3 = getelementptr float, ptr addrspace(1) %arrayidx53.3, i32 %mul4
  %263 = load float, ptr addrspace(1) %arrayidx60.3, align 4, !tbaa !19
  %arrayidx64.3 = getelementptr float, ptr addrspace(1) %arrayidx53.3, i32 %mul7
  %264 = load float, ptr addrspace(1) %arrayidx64.3, align 4, !tbaa !19
  %arrayidx68.3 = getelementptr float, ptr addrspace(1) %arrayidx53.3, i32 %mul10
  %265 = load float, ptr addrspace(1) %arrayidx68.3, align 4, !tbaa !19
  %div.i479.3 = fdiv float %262, %261, !fpmath !25
  %div2.i481.3 = fdiv float %263, %261, !fpmath !25
  %div4.i484.3 = fdiv float %264, %261, !fpmath !25
  %mul3.i488.3 = fmul float %div2.i481.3, %div2.i481.3
  %266 = tail call float @llvm.fmuladd.f32(float %div.i479.3, float %div.i479.3, float %mul3.i488.3)
  %267 = tail call float @llvm.fmuladd.f32(float %div4.i484.3, float %div4.i484.3, float %266)
  %neg.i490.3 = fmul float %261, -5.000000e-01
  %268 = tail call float @llvm.fmuladd.f32(float %neg.i490.3, float %267, float %265)
  %mul2.i491.3 = fmul float %268, 0x3FD9999980000000
  %mul.i492.3 = fmul float %mul2.i491.3, 0x3FF6666660000000
  %div.i493.3 = fdiv float %mul.i492.3, %261, !fpmath !25
  %call.i494.3 = tail call float @_Z4sqrtf(float noundef %div.i493.3) #4, !fpmath !26
  %269 = tail call float @llvm.fmuladd.f32(float %div.i479.3, float %262, float %mul2.i491.3)
  %mul.i498.3 = fmul float %div.i479.3, %263
  %mul6.i501.3 = fmul float %div.i479.3, %264
  %270 = tail call float @llvm.fmuladd.f32(float %div2.i481.3, float %263, float %mul2.i491.3)
  %mul16.i505.3 = fmul float %264, %div2.i481.3
  %271 = tail call float @llvm.fmuladd.f32(float %div4.i484.3, float %264, float %mul2.i491.3)
  %add.i510.3 = fadd float %265, %mul2.i491.3
  %mul27.i511.3 = fmul float %div.i479.3, %add.i510.3
  %mul30.i512.3 = fmul float %div2.i481.3, %add.i510.3
  %mul33.i514.3 = fmul float %div4.i484.3, %add.i510.3
  %mul72.3 = fmul float %call48.3, 0xBFC99999A0000000
  %mul73.3 = fmul float %mul72.3, 5.000000e-01
  %call74.3 = tail call float @_Z4sqrtf(float noundef %267) #4, !fpmath !26
  %add75.3 = fadd float %call14, %call74.3
  %add76.3 = fadd float %call.i, %add75.3
  %add77.3 = fadd float %call.i494.3, %add76.3
  %mul78.3 = fmul float %mul73.3, %add77.3
  %sub.3 = fsub float %0, %261
  %272 = tail call float @llvm.fmuladd.f32(float %mul78.3, float %sub.3, float %flux_i_density.1.2)
  %sub80.3 = fsub float %4, %265
  %273 = tail call float @llvm.fmuladd.f32(float %mul78.3, float %sub80.3, float %flux_i_density_energy.1.2)
  %sub84.3 = fsub float %1, %262
  %274 = tail call float @llvm.fmuladd.f32(float %mul78.3, float %sub84.3, float %flux_i_momentum.sroa.0.1.2)
  %sub89.3 = fsub float %2, %263
  %275 = tail call float @llvm.fmuladd.f32(float %mul78.3, float %sub89.3, float %flux_i_momentum.sroa.20.1.2)
  %sub94.3 = fsub float %3, %264
  %276 = tail call float @llvm.fmuladd.f32(float %mul78.3, float %sub94.3, float %flux_i_momentum.sroa.38.1.2)
  %mul98.3 = fmul float %223, 5.000000e-01
  %add101.3 = fadd float %1, %262
  %277 = tail call float @llvm.fmuladd.f32(float %mul98.3, float %add101.3, float %272)
  %add105.3 = fadd float %mul27.i, %mul27.i511.3
  %278 = tail call float @llvm.fmuladd.f32(float %mul98.3, float %add105.3, float %273)
  %add109.3 = fadd float %8, %269
  %279 = tail call float @llvm.fmuladd.f32(float %mul98.3, float %add109.3, float %274)
  %add114.3 = fadd float %mul.i476, %mul.i498.3
  %280 = tail call float @llvm.fmuladd.f32(float %mul98.3, float %add114.3, float %275)
  %add119.3 = fadd float %mul6.i, %mul6.i501.3
  %281 = tail call float @llvm.fmuladd.f32(float %mul98.3, float %add119.3, float %276)
  %mul123.3 = fmul float %224, 5.000000e-01
  %add126.3 = fadd float %2, %263
  %282 = tail call float @llvm.fmuladd.f32(float %mul123.3, float %add126.3, float %277)
  %add130.3 = fadd float %mul30.i, %mul30.i512.3
  %283 = tail call float @llvm.fmuladd.f32(float %mul123.3, float %add130.3, float %278)
  %284 = tail call float @llvm.fmuladd.f32(float %mul123.3, float %add114.3, float %279)
  %add139.3 = fadd float %9, %270
  %285 = tail call float @llvm.fmuladd.f32(float %mul123.3, float %add139.3, float %280)
  %add144.3 = fadd float %mul16.i, %mul16.i505.3
  %286 = tail call float @llvm.fmuladd.f32(float %mul123.3, float %add144.3, float %281)
  %mul148.3 = fmul float %225, 5.000000e-01
  %add151.3 = fadd float %3, %264
  %287 = tail call float @llvm.fmuladd.f32(float %mul148.3, float %add151.3, float %282)
  %add155.3 = fadd float %mul33.i, %mul33.i514.3
  %288 = tail call float @llvm.fmuladd.f32(float %mul148.3, float %add155.3, float %283)
  %289 = tail call float @llvm.fmuladd.f32(float %mul148.3, float %add119.3, float %284)
  %290 = tail call float @llvm.fmuladd.f32(float %mul148.3, float %add144.3, float %285)
  %add169.3 = fadd float %10, %271
  %291 = tail call float @llvm.fmuladd.f32(float %mul148.3, float %add169.3, float %286)
  br label %for.inc.3

for.inc.3:                                        ; preds = %if.then50.3, %if.then173.3, %if.then185.3, %if.else.3
  %flux_i_momentum.sroa.20.1.3 = phi float [ %290, %if.then50.3 ], [ %259, %if.then173.3 ], [ %255, %if.then185.3 ], [ %flux_i_momentum.sroa.20.1.2, %if.else.3 ]
  %flux_i_momentum.sroa.0.1.3 = phi float [ %289, %if.then50.3 ], [ %258, %if.then173.3 ], [ %253, %if.then185.3 ], [ %flux_i_momentum.sroa.0.1.2, %if.else.3 ]
  %flux_i_density_energy.1.3 = phi float [ %288, %if.then50.3 ], [ %flux_i_density_energy.1.2, %if.then173.3 ], [ %251, %if.then185.3 ], [ %flux_i_density_energy.1.2, %if.else.3 ]
  %flux_i_momentum.sroa.38.1.3 = phi float [ %291, %if.then50.3 ], [ %260, %if.then173.3 ], [ %257, %if.then185.3 ], [ %flux_i_momentum.sroa.38.1.2, %if.else.3 ]
  %flux_i_density.1.3 = phi float [ %287, %if.then50.3 ], [ %flux_i_density.1.2, %if.then173.3 ], [ %249, %if.then185.3 ], [ %flux_i_density.1.2, %if.else.3 ]
  %arrayidx278 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %call
  store float %flux_i_density.1.3, ptr addrspace(1) %arrayidx278, align 4, !tbaa !19
  %arrayidx282 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add2
  store float %flux_i_momentum.sroa.0.1.3, ptr addrspace(1) %arrayidx282, align 4, !tbaa !19
  %arrayidx286 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add5
  store float %flux_i_momentum.sroa.20.1.3, ptr addrspace(1) %arrayidx286, align 4, !tbaa !19
  %arrayidx290 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add8
  store float %flux_i_momentum.sroa.38.1.3, ptr addrspace(1) %arrayidx290, align 4, !tbaa !19
  %arrayidx293 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add11
  store float %flux_i_density_energy.1.3, ptr addrspace(1) %arrayidx293, align 4, !tbaa !19
  br label %cleanup

cleanup:                                          ; preds = %entry, %for.inc.3
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite)
define dso_local spir_kernel void @time_step(i32 noundef %j, i32 noundef %nelr, ptr addrspace(1) nocapture noundef readonly align 4 %old_variables, ptr addrspace(1) nocapture noundef writeonly align 4 %variables, ptr addrspace(1) nocapture noundef readonly align 4 %step_factors, ptr addrspace(1) nocapture noundef readonly align 4 %fluxes) local_unnamed_addr #2 !kernel_arg_addr_space !37 !kernel_arg_access_qual !38 !kernel_arg_type !39 !kernel_arg_base_type !39 !kernel_arg_type_qual !40 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #4
  %cmp.not = icmp slt i32 %call, %nelr
  br i1 %cmp.not, label %if.end, label %cleanup

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds float, ptr addrspace(1) %step_factors, i32 %call
  %0 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !19
  %sub = sub nsw i32 4, %j
  %conv = sitofp i32 %sub to float
  %div = fdiv float %0, %conv, !fpmath !25
  %arrayidx1 = getelementptr inbounds float, ptr addrspace(1) %old_variables, i32 %call
  %1 = load float, ptr addrspace(1) %arrayidx1, align 4, !tbaa !19
  %arrayidx4 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %call
  %2 = load float, ptr addrspace(1) %arrayidx4, align 4, !tbaa !19
  %3 = tail call float @llvm.fmuladd.f32(float %div, float %2, float %1)
  %arrayidx8 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %call
  store float %3, ptr addrspace(1) %arrayidx8, align 4, !tbaa !19
  %mul9 = shl nsw i32 %nelr, 2
  %add10 = add nsw i32 %call, %mul9
  %arrayidx11 = getelementptr inbounds float, ptr addrspace(1) %old_variables, i32 %add10
  %4 = load float, ptr addrspace(1) %arrayidx11, align 4, !tbaa !19
  %arrayidx14 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add10
  %5 = load float, ptr addrspace(1) %arrayidx14, align 4, !tbaa !19
  %6 = tail call float @llvm.fmuladd.f32(float %div, float %5, float %4)
  %arrayidx18 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add10
  store float %6, ptr addrspace(1) %arrayidx18, align 4, !tbaa !19
  %add20 = add nsw i32 %call, %nelr
  %arrayidx21 = getelementptr inbounds float, ptr addrspace(1) %old_variables, i32 %add20
  %7 = load float, ptr addrspace(1) %arrayidx21, align 4, !tbaa !19
  %arrayidx24 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add20
  %8 = load float, ptr addrspace(1) %arrayidx24, align 4, !tbaa !19
  %9 = tail call float @llvm.fmuladd.f32(float %div, float %8, float %7)
  %arrayidx28 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add20
  store float %9, ptr addrspace(1) %arrayidx28, align 4, !tbaa !19
  %mul29 = shl nsw i32 %nelr, 1
  %add30 = add nsw i32 %call, %mul29
  %arrayidx31 = getelementptr inbounds float, ptr addrspace(1) %old_variables, i32 %add30
  %10 = load float, ptr addrspace(1) %arrayidx31, align 4, !tbaa !19
  %arrayidx34 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add30
  %11 = load float, ptr addrspace(1) %arrayidx34, align 4, !tbaa !19
  %12 = tail call float @llvm.fmuladd.f32(float %div, float %11, float %10)
  %arrayidx38 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add30
  store float %12, ptr addrspace(1) %arrayidx38, align 4, !tbaa !19
  %mul39 = mul nsw i32 %nelr, 3
  %add40 = add nsw i32 %call, %mul39
  %arrayidx41 = getelementptr inbounds float, ptr addrspace(1) %old_variables, i32 %add40
  %13 = load float, ptr addrspace(1) %arrayidx41, align 4, !tbaa !19
  %arrayidx44 = getelementptr inbounds float, ptr addrspace(1) %fluxes, i32 %add40
  %14 = load float, ptr addrspace(1) %arrayidx44, align 4, !tbaa !19
  %15 = tail call float @llvm.fmuladd.f32(float %div, float %14, float %13)
  %arrayidx48 = getelementptr inbounds float, ptr addrspace(1) %variables, i32 %add40
  store float %15, ptr addrspace(1) %arrayidx48, align 4, !tbaa !19
  br label %cleanup

cleanup:                                          ; preds = %entry, %if.end
  ret void
}

attributes #0 = { convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" }
attributes #2 = { convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { convergent nounwind willreturn memory(none) }

!nvvm.annotations = !{!0, !1, !2, !3, !4}
!llvm.module.flags = !{!5, !6}
!opencl.ocl.version = !{!7}
!llvm.ident = !{!8}

!0 = !{ptr @memset_kernel, !"kernel", i32 1}
!1 = !{ptr @initialize_variables, !"kernel", i32 1}
!2 = !{ptr @compute_step_factor, !"kernel", i32 1}
!3 = !{ptr @compute_flux, !"kernel", i32 1}
!4 = !{ptr @time_step, !"kernel", i32 1}
!5 = !{i32 1, !"wchar_size", i32 4}
!6 = !{i32 7, !"frame-pointer", i32 2}
!7 = !{i32 1, i32 2}
!8 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!9 = !{i32 1, i32 0, i32 0}
!10 = !{!"none", !"none", !"none"}
!11 = !{!"char*", !"short", !"int"}
!12 = !{!"", !"", !""}
!13 = !{!14, !14, i64 0}
!14 = !{!"omnipotent char", !15, i64 0}
!15 = !{!"Simple C/C++ TBAA"}
!16 = !{i32 1, i32 2, i32 0}
!17 = !{!"float*", !"float*", !"int"}
!18 = !{!"", !"const", !""}
!19 = !{!20, !20, i64 0}
!20 = !{!"float", !14, i64 0}
!21 = !{i32 1, i32 1, i32 1, i32 0}
!22 = !{!"none", !"none", !"none", !"none"}
!23 = !{!"float*", !"float*", !"float*", !"int"}
!24 = !{!"", !"", !"", !""}
!25 = !{float 2.500000e+00}
!26 = !{float 3.000000e+00}
!27 = !{i32 1, i32 1, i32 1, i32 2, i32 1, i32 2, i32 2, i32 2, i32 2, i32 0}
!28 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!29 = !{!"int*", !"float*", !"float*", !"float*", !"float*", !"FLOAT3*", !"FLOAT3*", !"FLOAT3*", !"FLOAT3*", !"int"}
!30 = !{!"", !"", !"", !"const", !"", !"const", !"const", !"const", !"const", !""}
!31 = !{!32, !32, i64 0}
!32 = !{!"int", !14, i64 0}
!33 = !{!34, !20, i64 0}
!34 = !{!"", !20, i64 0, !20, i64 4, !20, i64 8}
!35 = !{!34, !20, i64 4}
!36 = !{!34, !20, i64 8}
!37 = !{i32 0, i32 0, i32 1, i32 1, i32 1, i32 1}
!38 = !{!"none", !"none", !"none", !"none", !"none", !"none"}
!39 = !{!"int", !"int", !"float*", !"float*", !"float*", !"float*"}
!40 = !{!"", !"", !"", !"", !"", !""}
