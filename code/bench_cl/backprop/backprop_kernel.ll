; ModuleID = 'bench_cl/backprop/backprop_kernel.cl'
source_filename = "bench_cl/backprop/backprop_kernel.cl"
target datalayout = "e-p:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx"

; Function Attrs: convergent noinline norecurse nounwind
define dso_local spir_kernel void @bpnn_layerforward_ocl(ptr addrspace(1) nocapture noundef readonly align 4 %input_cuda, ptr addrspace(1) nocapture noundef readnone align 4 %output_hidden_cuda, ptr addrspace(1) nocapture noundef align 4 %input_hidden_cuda, ptr addrspace(1) nocapture noundef writeonly align 4 %hidden_partial_sum, ptr addrspace(3) nocapture noundef align 4 %input_node, ptr addrspace(3) nocapture noundef align 4 %weight_matrix, i32 noundef %in, i32 noundef %hid) local_unnamed_addr #0 !kernel_arg_addr_space !6 !kernel_arg_access_qual !7 !kernel_arg_type !8 !kernel_arg_base_type !8 !kernel_arg_type_qual !9 {
entry:
  %call = tail call i32 @_Z12get_group_idj(i32 noundef 1) #4
  %call1 = tail call i32 @_Z12get_local_idj(i32 noundef 0) #4
  %call2 = tail call i32 @_Z12get_local_idj(i32 noundef 1) #4
  %add = add nsw i32 %hid, 1
  %mul = shl nsw i32 %add, 4
  %mul3 = mul nsw i32 %mul, %call
  %mul5 = mul nsw i32 %call2, %add
  %cmp = icmp eq i32 %call1, 0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %arrayidx14 = getelementptr inbounds float, ptr addrspace(3) %input_node, i32 %call2
  %mul11 = shl nsw i32 %call, 4
  %0 = getelementptr float, ptr addrspace(1) %input_cuda, i32 %mul11
  %1 = getelementptr float, ptr addrspace(1) %0, i32 %call2
  %arrayidx = getelementptr float, ptr addrspace(1) %1, i32 1
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !10
  store float %2, ptr addrspace(3) %arrayidx14, align 4, !tbaa !10
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %3 = getelementptr float, ptr addrspace(1) %input_hidden_cuda, i32 %mul3
  %4 = getelementptr float, ptr addrspace(1) %3, i32 %mul5
  %5 = getelementptr float, ptr addrspace(1) %4, i32 %call1
  %6 = getelementptr float, ptr addrspace(1) %5, i32 1
  %arrayidx15 = getelementptr float, ptr addrspace(1) %6, i32 %add
  %7 = load float, ptr addrspace(1) %arrayidx15, align 4, !tbaa !10
  %mul16 = shl nsw i32 %call2, 4
  %8 = getelementptr float, ptr addrspace(3) %weight_matrix, i32 %mul16
  %arrayidx18 = getelementptr float, ptr addrspace(3) %8, i32 %call1
  store float %7, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %9 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %arrayidx22 = getelementptr inbounds float, ptr addrspace(3) %input_node, i32 %call2
  %10 = load float, ptr addrspace(3) %arrayidx22, align 4, !tbaa !10
  %mul23 = fmul float %9, %10
  store float %mul23, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %invariant.gep = getelementptr float, ptr addrspace(3) %weight_matrix, i32 %call1
  %11 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %add37 = fadd float %11, %11
  store float %add37, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %12 = and i32 %call2, 1
  %cmp28.1 = icmp eq i32 %12, 0
  br i1 %cmp28.1, label %if.then29.1, label %if.end41.1

if.then29.1:                                      ; preds = %if.end
  %add33.1 = shl i32 %call2, 4
  %mul34.1 = or disjoint i32 %add33.1, 16
  %gep.1 = getelementptr float, ptr addrspace(3) %invariant.gep, i32 %mul34.1
  %13 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %14 = load float, ptr addrspace(3) %gep.1, align 4, !tbaa !10
  %add37.1 = fadd float %13, %14
  store float %add37.1, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  br label %if.end41.1

if.end41.1:                                       ; preds = %if.then29.1, %if.end
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %15 = and i32 %call2, 3
  %cmp28.2 = icmp eq i32 %15, 0
  br i1 %cmp28.2, label %if.then29.2, label %if.end41.2

if.then29.2:                                      ; preds = %if.end41.1
  %add33.2 = shl i32 %call2, 4
  %mul34.2 = or disjoint i32 %add33.2, 32
  %gep.2 = getelementptr float, ptr addrspace(3) %invariant.gep, i32 %mul34.2
  %16 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %17 = load float, ptr addrspace(3) %gep.2, align 4, !tbaa !10
  %add37.2 = fadd float %16, %17
  store float %add37.2, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  br label %if.end41.2

if.end41.2:                                       ; preds = %if.then29.2, %if.end41.1
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %18 = and i32 %call2, 7
  %cmp28.3 = icmp eq i32 %18, 0
  br i1 %cmp28.3, label %if.then29.3, label %if.end41.3

if.then29.3:                                      ; preds = %if.end41.2
  %add33.3 = shl i32 %call2, 4
  %mul34.3 = or disjoint i32 %add33.3, 64
  %gep.3 = getelementptr float, ptr addrspace(3) %invariant.gep, i32 %mul34.3
  %19 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %20 = load float, ptr addrspace(3) %gep.3, align 4, !tbaa !10
  %add37.3 = fadd float %19, %20
  store float %add37.3, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  br label %if.end41.3

if.end41.3:                                       ; preds = %if.then29.3, %if.end41.2
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %21 = and i32 %call2, 15
  %cmp28.4 = icmp eq i32 %21, 0
  br i1 %cmp28.4, label %if.then29.4, label %if.end41.4

if.then29.4:                                      ; preds = %if.end41.3
  %add33.4 = shl i32 %call2, 4
  %mul34.4 = or disjoint i32 %add33.4, 128
  %gep.4 = getelementptr float, ptr addrspace(3) %invariant.gep, i32 %mul34.4
  %22 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  %23 = load float, ptr addrspace(3) %gep.4, align 4, !tbaa !10
  %add37.4 = fadd float %22, %23
  store float %add37.4, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  br label %if.end41.4

if.end41.4:                                       ; preds = %if.then29.4, %if.end41.3
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %24 = load float, ptr addrspace(3) %arrayidx18, align 4, !tbaa !10
  store float %24, ptr addrspace(1) %arrayidx15, align 4, !tbaa !10
  tail call void @_Z7barrierj(i32 noundef 1) #5
  br i1 %cmp, label %if.then48, label %if.end55

if.then48:                                        ; preds = %if.end41.4
  %mul52 = mul nsw i32 %call, %hid
  %25 = getelementptr float, ptr addrspace(1) %hidden_partial_sum, i32 %mul52
  %arrayidx54 = getelementptr float, ptr addrspace(1) %25, i32 %call2
  %arrayidx51 = getelementptr inbounds float, ptr addrspace(3) %weight_matrix, i32 %call2
  %26 = load float, ptr addrspace(3) %arrayidx51, align 4, !tbaa !10
  store float %26, ptr addrspace(1) %arrayidx54, align 4, !tbaa !10
  br label %if.end55

if.end55:                                         ; preds = %if.then48, %if.end41.4
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local i32 @_Z12get_group_idj(i32 noundef) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local i32 @_Z12get_local_idj(i32 noundef) local_unnamed_addr #1

; Function Attrs: convergent nounwind
declare dso_local void @_Z7barrierj(i32 noundef) local_unnamed_addr #2

; Function Attrs: convergent noinline norecurse nounwind
define dso_local spir_kernel void @bpnn_adjust_weights_ocl(ptr addrspace(1) nocapture noundef readonly align 4 %delta, i32 noundef %hid, ptr addrspace(1) nocapture noundef readonly align 4 %ly, i32 noundef %in, ptr addrspace(1) nocapture noundef align 4 %w, ptr addrspace(1) nocapture noundef align 4 %oldw) local_unnamed_addr #0 !kernel_arg_addr_space !14 !kernel_arg_access_qual !15 !kernel_arg_type !16 !kernel_arg_base_type !16 !kernel_arg_type_qual !17 {
entry:
  %call = tail call i32 @_Z12get_group_idj(i32 noundef 1) #4
  %call1 = tail call i32 @_Z12get_local_idj(i32 noundef 0) #4
  %call2 = tail call i32 @_Z12get_local_idj(i32 noundef 1) #4
  %add = add nsw i32 %hid, 1
  %mul3 = shl i32 %call, 4
  %reass.add = add i32 %call2, %mul3
  %reass.mul = mul i32 %reass.add, %add
  %add7 = add i32 %call1, 1
  %add8 = add i32 %add7, %add
  %add10 = add i32 %add8, %reass.mul
  %arrayidx = getelementptr inbounds float, ptr addrspace(1) %delta, i32 %add7
  %0 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !10
  %mul15 = fmul float %0, 0x3FD3333340000000
  %1 = getelementptr float, ptr addrspace(1) %ly, i32 %mul3
  %2 = getelementptr float, ptr addrspace(1) %1, i32 %call2
  %arrayidx16 = getelementptr float, ptr addrspace(1) %2, i32 1
  %3 = load float, ptr addrspace(1) %arrayidx16, align 4, !tbaa !10
  %arrayidx18 = getelementptr inbounds float, ptr addrspace(1) %oldw, i32 %add10
  %4 = load float, ptr addrspace(1) %arrayidx18, align 4, !tbaa !10
  %mul19 = fmul float %4, 0x3FD3333340000000
  %5 = tail call float @llvm.fmuladd.f32(float %mul15, float %3, float %mul19)
  %arrayidx20 = getelementptr inbounds float, ptr addrspace(1) %w, i32 %add10
  %6 = load float, ptr addrspace(1) %arrayidx20, align 4, !tbaa !10
  %add21 = fadd float %6, %5
  store float %add21, ptr addrspace(1) %arrayidx20, align 4, !tbaa !10
  %7 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !10
  %mul23 = fmul float %7, 0x3FD3333340000000
  %8 = load float, ptr addrspace(1) %arrayidx16, align 4, !tbaa !10
  %9 = load float, ptr addrspace(1) %arrayidx18, align 4, !tbaa !10
  %mul27 = fmul float %9, 0x3FD3333340000000
  %10 = tail call float @llvm.fmuladd.f32(float %mul23, float %8, float %mul27)
  store float %10, ptr addrspace(1) %arrayidx18, align 4, !tbaa !10
  tail call void @_Z7barrierj(i32 noundef 1) #5
  %11 = or i32 %call2, %call
  %or.cond = icmp eq i32 %11, 0
  br i1 %or.cond, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %12 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !10
  %arrayidx32 = getelementptr inbounds float, ptr addrspace(1) %oldw, i32 %add7
  %13 = load float, ptr addrspace(1) %arrayidx32, align 4, !tbaa !10
  %mul33 = fmul float %13, 0x3FD3333340000000
  %14 = tail call float @llvm.fmuladd.f32(float %12, float 0x3FD3333340000000, float %mul33)
  %arrayidx34 = getelementptr inbounds float, ptr addrspace(1) %w, i32 %add7
  %15 = load float, ptr addrspace(1) %arrayidx34, align 4, !tbaa !10
  %add35 = fadd float %15, %14
  store float %add35, ptr addrspace(1) %arrayidx34, align 4, !tbaa !10
  %16 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !10
  %17 = load float, ptr addrspace(1) %arrayidx32, align 4, !tbaa !10
  %mul39 = fmul float %17, 0x3FD3333340000000
  %18 = tail call float @llvm.fmuladd.f32(float %16, float 0x3FD3333340000000, float %mul39)
  store float %18, ptr addrspace(1) %arrayidx32, align 4, !tbaa !10
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #3

attributes #0 = { convergent noinline norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" }
attributes #2 = { convergent nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { convergent nounwind willreturn memory(none) }
attributes #5 = { convergent nounwind }

!nvvm.annotations = !{!0, !1}
!llvm.module.flags = !{!2, !3}
!opencl.ocl.version = !{!4}
!llvm.ident = !{!5}

!0 = !{ptr @bpnn_layerforward_ocl, !"kernel", i32 1}
!1 = !{ptr @bpnn_adjust_weights_ocl, !"kernel", i32 1}
!2 = !{i32 1, !"wchar_size", i32 4}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{i32 1, i32 2}
!5 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!6 = !{i32 1, i32 1, i32 1, i32 1, i32 3, i32 3, i32 0, i32 0}
!7 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!8 = !{!"float*", !"float*", !"float*", !"float*", !"float*", !"float*", !"int", !"int"}
!9 = !{!"", !"", !"", !"", !"", !"", !"", !""}
!10 = !{!11, !11, i64 0}
!11 = !{!"float", !12, i64 0}
!12 = !{!"omnipotent char", !13, i64 0}
!13 = !{!"Simple C/C++ TBAA"}
!14 = !{i32 1, i32 0, i32 1, i32 0, i32 1, i32 1}
!15 = !{!"none", !"none", !"none", !"none", !"none", !"none"}
!16 = !{!"float*", !"int", !"float*", !"int", !"float*", !"float*"}
!17 = !{!"", !"", !"", !"", !"", !""}
