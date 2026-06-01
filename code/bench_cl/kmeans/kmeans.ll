; ModuleID = 'bench_cl/kmeans/kmeans.cl'
source_filename = "bench_cl/kmeans/kmeans.cl"
target datalayout = "e-p:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx"

; Function Attrs: convergent nofree noinline norecurse nounwind memory(argmem: readwrite)
define dso_local spir_kernel void @kmeans_kernel_c(ptr addrspace(1) nocapture noundef readonly align 4 %feature, ptr addrspace(1) nocapture noundef readonly align 4 %clusters, ptr addrspace(1) nocapture noundef writeonly align 4 %membership, i32 noundef %npoints, i32 noundef %nclusters, i32 noundef %nfeatures, i32 noundef %offset, i32 noundef %size) local_unnamed_addr #0 !kernel_arg_addr_space !6 !kernel_arg_access_qual !7 !kernel_arg_type !8 !kernel_arg_base_type !8 !kernel_arg_type_qual !9 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #3
  %cmp = icmp ult i32 %call, %npoints
  br i1 %cmp, label %for.cond.preheader, label %if.end23

for.cond.preheader:                               ; preds = %entry
  %cmp147 = icmp sgt i32 %nclusters, 0
  br i1 %cmp147, label %for.cond2.preheader.lr.ph, label %for.cond.cleanup

for.cond2.preheader.lr.ph:                        ; preds = %for.cond.preheader
  %invariant.gep = getelementptr float, ptr addrspace(1) %feature, i32 %call
  %cmp344 = icmp sgt i32 %nfeatures, 0
  %xtraiter = and i32 %nfeatures, 7
  %0 = icmp ult i32 %nfeatures, 8
  %unroll_iter = and i32 %nfeatures, 2147483640
  %lcmp.mod.not = icmp eq i32 %xtraiter, 0
  br label %for.cond2.preheader

for.cond2.preheader:                              ; preds = %for.cond2.preheader.lr.ph, %for.cond.cleanup4
  %i.050 = phi i32 [ 0, %for.cond2.preheader.lr.ph ], [ %inc20, %for.cond.cleanup4 ]
  %min_dist.049 = phi float [ 0x47EFFFFFE0000000, %for.cond2.preheader.lr.ph ], [ %min_dist.1, %for.cond.cleanup4 ]
  %index.048 = phi i32 [ 0, %for.cond2.preheader.lr.ph ], [ %index.1, %for.cond.cleanup4 ]
  br i1 %cmp344, label %for.body5.lr.ph, label %for.cond.cleanup4

for.body5.lr.ph:                                  ; preds = %for.cond2.preheader
  %mul6 = mul nsw i32 %i.050, %nfeatures
  %1 = getelementptr float, ptr addrspace(1) %clusters, i32 %mul6
  br i1 %0, label %for.cond.cleanup4.loopexit.unr-lcssa, label %for.body5

for.cond.cleanup:                                 ; preds = %for.cond.cleanup4, %for.cond.preheader
  %index.0.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %index.1, %for.cond.cleanup4 ]
  %arrayidx22 = getelementptr inbounds i32, ptr addrspace(1) %membership, i32 %call
  store i32 %index.0.lcssa, ptr addrspace(1) %arrayidx22, align 4, !tbaa !10
  br label %if.end23

for.cond.cleanup4.loopexit.unr-lcssa:             ; preds = %for.body5, %for.body5.lr.ph
  %.lcssa.ph = phi float [ undef, %for.body5.lr.ph ], [ %28, %for.body5 ]
  %l.046.unr = phi i32 [ 0, %for.body5.lr.ph ], [ %inc.7, %for.body5 ]
  %ans.045.unr = phi float [ 0.000000e+00, %for.body5.lr.ph ], [ %28, %for.body5 ]
  br i1 %lcmp.mod.not, label %for.cond.cleanup4, label %for.body5.epil

for.body5.epil:                                   ; preds = %for.cond.cleanup4.loopexit.unr-lcssa, %for.body5.epil
  %l.046.epil = phi i32 [ %inc.epil, %for.body5.epil ], [ %l.046.unr, %for.cond.cleanup4.loopexit.unr-lcssa ]
  %ans.045.epil = phi float [ %4, %for.body5.epil ], [ %ans.045.unr, %for.cond.cleanup4.loopexit.unr-lcssa ]
  %epil.iter = phi i32 [ %epil.iter.next, %for.body5.epil ], [ 0, %for.cond.cleanup4.loopexit.unr-lcssa ]
  %mul.epil = mul nsw i32 %l.046.epil, %npoints
  %gep.epil = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.epil
  %2 = load float, ptr addrspace(1) %gep.epil, align 4, !tbaa !14
  %arrayidx8.epil = getelementptr float, ptr addrspace(1) %1, i32 %l.046.epil
  %3 = load float, ptr addrspace(1) %arrayidx8.epil, align 4, !tbaa !14
  %sub.epil = fsub float %2, %3
  %4 = tail call float @llvm.fmuladd.f32(float %sub.epil, float %sub.epil, float %ans.045.epil)
  %inc.epil = add nuw nsw i32 %l.046.epil, 1
  %epil.iter.next = add i32 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i32 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %for.cond.cleanup4, label %for.body5.epil, !llvm.loop !16

for.cond.cleanup4:                                ; preds = %for.cond.cleanup4.loopexit.unr-lcssa, %for.body5.epil, %for.cond2.preheader
  %ans.0.lcssa = phi float [ 0.000000e+00, %for.cond2.preheader ], [ %.lcssa.ph, %for.cond.cleanup4.loopexit.unr-lcssa ], [ %4, %for.body5.epil ]
  %cmp17 = fcmp olt float %ans.0.lcssa, %min_dist.049
  %index.1 = select i1 %cmp17, i32 %i.050, i32 %index.048
  %min_dist.1 = select i1 %cmp17, float %ans.0.lcssa, float %min_dist.049
  %inc20 = add nuw nsw i32 %i.050, 1
  %exitcond52.not = icmp eq i32 %inc20, %nclusters
  br i1 %exitcond52.not, label %for.cond.cleanup, label %for.cond2.preheader

for.body5:                                        ; preds = %for.body5.lr.ph, %for.body5
  %l.046 = phi i32 [ %inc.7, %for.body5 ], [ 0, %for.body5.lr.ph ]
  %ans.045 = phi float [ %28, %for.body5 ], [ 0.000000e+00, %for.body5.lr.ph ]
  %niter = phi i32 [ %niter.next.7, %for.body5 ], [ 0, %for.body5.lr.ph ]
  %mul = mul nsw i32 %l.046, %npoints
  %gep = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul
  %5 = load float, ptr addrspace(1) %gep, align 4, !tbaa !14
  %arrayidx8 = getelementptr float, ptr addrspace(1) %1, i32 %l.046
  %6 = load float, ptr addrspace(1) %arrayidx8, align 4, !tbaa !14
  %sub = fsub float %5, %6
  %7 = tail call float @llvm.fmuladd.f32(float %sub, float %sub, float %ans.045)
  %inc = or disjoint i32 %l.046, 1
  %mul.1 = mul nsw i32 %inc, %npoints
  %gep.1 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.1
  %8 = load float, ptr addrspace(1) %gep.1, align 4, !tbaa !14
  %arrayidx8.1 = getelementptr float, ptr addrspace(1) %1, i32 %inc
  %9 = load float, ptr addrspace(1) %arrayidx8.1, align 4, !tbaa !14
  %sub.1 = fsub float %8, %9
  %10 = tail call float @llvm.fmuladd.f32(float %sub.1, float %sub.1, float %7)
  %inc.1 = or disjoint i32 %l.046, 2
  %mul.2 = mul nsw i32 %inc.1, %npoints
  %gep.2 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.2
  %11 = load float, ptr addrspace(1) %gep.2, align 4, !tbaa !14
  %arrayidx8.2 = getelementptr float, ptr addrspace(1) %1, i32 %inc.1
  %12 = load float, ptr addrspace(1) %arrayidx8.2, align 4, !tbaa !14
  %sub.2 = fsub float %11, %12
  %13 = tail call float @llvm.fmuladd.f32(float %sub.2, float %sub.2, float %10)
  %inc.2 = or disjoint i32 %l.046, 3
  %mul.3 = mul nsw i32 %inc.2, %npoints
  %gep.3 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.3
  %14 = load float, ptr addrspace(1) %gep.3, align 4, !tbaa !14
  %arrayidx8.3 = getelementptr float, ptr addrspace(1) %1, i32 %inc.2
  %15 = load float, ptr addrspace(1) %arrayidx8.3, align 4, !tbaa !14
  %sub.3 = fsub float %14, %15
  %16 = tail call float @llvm.fmuladd.f32(float %sub.3, float %sub.3, float %13)
  %inc.3 = or disjoint i32 %l.046, 4
  %mul.4 = mul nsw i32 %inc.3, %npoints
  %gep.4 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.4
  %17 = load float, ptr addrspace(1) %gep.4, align 4, !tbaa !14
  %arrayidx8.4 = getelementptr float, ptr addrspace(1) %1, i32 %inc.3
  %18 = load float, ptr addrspace(1) %arrayidx8.4, align 4, !tbaa !14
  %sub.4 = fsub float %17, %18
  %19 = tail call float @llvm.fmuladd.f32(float %sub.4, float %sub.4, float %16)
  %inc.4 = or disjoint i32 %l.046, 5
  %mul.5 = mul nsw i32 %inc.4, %npoints
  %gep.5 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.5
  %20 = load float, ptr addrspace(1) %gep.5, align 4, !tbaa !14
  %arrayidx8.5 = getelementptr float, ptr addrspace(1) %1, i32 %inc.4
  %21 = load float, ptr addrspace(1) %arrayidx8.5, align 4, !tbaa !14
  %sub.5 = fsub float %20, %21
  %22 = tail call float @llvm.fmuladd.f32(float %sub.5, float %sub.5, float %19)
  %inc.5 = or disjoint i32 %l.046, 6
  %mul.6 = mul nsw i32 %inc.5, %npoints
  %gep.6 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.6
  %23 = load float, ptr addrspace(1) %gep.6, align 4, !tbaa !14
  %arrayidx8.6 = getelementptr float, ptr addrspace(1) %1, i32 %inc.5
  %24 = load float, ptr addrspace(1) %arrayidx8.6, align 4, !tbaa !14
  %sub.6 = fsub float %23, %24
  %25 = tail call float @llvm.fmuladd.f32(float %sub.6, float %sub.6, float %22)
  %inc.6 = or disjoint i32 %l.046, 7
  %mul.7 = mul nsw i32 %inc.6, %npoints
  %gep.7 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul.7
  %26 = load float, ptr addrspace(1) %gep.7, align 4, !tbaa !14
  %arrayidx8.7 = getelementptr float, ptr addrspace(1) %1, i32 %inc.6
  %27 = load float, ptr addrspace(1) %arrayidx8.7, align 4, !tbaa !14
  %sub.7 = fsub float %26, %27
  %28 = tail call float @llvm.fmuladd.f32(float %sub.7, float %sub.7, float %25)
  %inc.7 = add nuw nsw i32 %l.046, 8
  %niter.next.7 = add i32 %niter, 8
  %niter.ncmp.7 = icmp eq i32 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %for.cond.cleanup4.loopexit.unr-lcssa, label %for.body5

if.end23:                                         ; preds = %for.cond.cleanup, %entry
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local i32 @_Z13get_global_idj(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: convergent nofree noinline norecurse nounwind memory(argmem: readwrite)
define dso_local spir_kernel void @kmeans_swap(ptr addrspace(1) nocapture noundef readonly align 4 %feature, ptr addrspace(1) nocapture noundef writeonly align 4 %feature_swap, i32 noundef %npoints, i32 noundef %nfeatures) local_unnamed_addr #0 !kernel_arg_addr_space !18 !kernel_arg_access_qual !19 !kernel_arg_type !20 !kernel_arg_base_type !20 !kernel_arg_type_qual !21 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #3
  %cmp = icmp ult i32 %call, %npoints
  br i1 %cmp, label %for.cond.preheader, label %if.end

for.cond.preheader:                               ; preds = %entry
  %invariant.gep = getelementptr float, ptr addrspace(1) %feature_swap, i32 %call
  %cmp112 = icmp sgt i32 %nfeatures, 0
  br i1 %cmp112, label %for.body.lr.ph, label %if.end

for.body.lr.ph:                                   ; preds = %for.cond.preheader
  %mul = mul i32 %call, %nfeatures
  %0 = getelementptr float, ptr addrspace(1) %feature, i32 %mul
  %xtraiter = and i32 %nfeatures, 7
  %1 = icmp ult i32 %nfeatures, 8
  br i1 %1, label %if.end.loopexit.unr-lcssa, label %for.body.lr.ph.new

for.body.lr.ph.new:                               ; preds = %for.body.lr.ph
  %unroll_iter = and i32 %nfeatures, 2147483640
  br label %for.body

for.body:                                         ; preds = %for.body, %for.body.lr.ph.new
  %i.013 = phi i32 [ 0, %for.body.lr.ph.new ], [ %inc.7, %for.body ]
  %niter = phi i32 [ 0, %for.body.lr.ph.new ], [ %niter.next.7, %for.body ]
  %arrayidx = getelementptr float, ptr addrspace(1) %0, i32 %i.013
  %2 = load float, ptr addrspace(1) %arrayidx, align 4, !tbaa !14
  %mul2 = mul nsw i32 %i.013, %npoints
  %gep = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2
  store float %2, ptr addrspace(1) %gep, align 4, !tbaa !14
  %inc = or disjoint i32 %i.013, 1
  %arrayidx.1 = getelementptr float, ptr addrspace(1) %0, i32 %inc
  %3 = load float, ptr addrspace(1) %arrayidx.1, align 4, !tbaa !14
  %mul2.1 = mul nsw i32 %inc, %npoints
  %gep.1 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.1
  store float %3, ptr addrspace(1) %gep.1, align 4, !tbaa !14
  %inc.1 = or disjoint i32 %i.013, 2
  %arrayidx.2 = getelementptr float, ptr addrspace(1) %0, i32 %inc.1
  %4 = load float, ptr addrspace(1) %arrayidx.2, align 4, !tbaa !14
  %mul2.2 = mul nsw i32 %inc.1, %npoints
  %gep.2 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.2
  store float %4, ptr addrspace(1) %gep.2, align 4, !tbaa !14
  %inc.2 = or disjoint i32 %i.013, 3
  %arrayidx.3 = getelementptr float, ptr addrspace(1) %0, i32 %inc.2
  %5 = load float, ptr addrspace(1) %arrayidx.3, align 4, !tbaa !14
  %mul2.3 = mul nsw i32 %inc.2, %npoints
  %gep.3 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.3
  store float %5, ptr addrspace(1) %gep.3, align 4, !tbaa !14
  %inc.3 = or disjoint i32 %i.013, 4
  %arrayidx.4 = getelementptr float, ptr addrspace(1) %0, i32 %inc.3
  %6 = load float, ptr addrspace(1) %arrayidx.4, align 4, !tbaa !14
  %mul2.4 = mul nsw i32 %inc.3, %npoints
  %gep.4 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.4
  store float %6, ptr addrspace(1) %gep.4, align 4, !tbaa !14
  %inc.4 = or disjoint i32 %i.013, 5
  %arrayidx.5 = getelementptr float, ptr addrspace(1) %0, i32 %inc.4
  %7 = load float, ptr addrspace(1) %arrayidx.5, align 4, !tbaa !14
  %mul2.5 = mul nsw i32 %inc.4, %npoints
  %gep.5 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.5
  store float %7, ptr addrspace(1) %gep.5, align 4, !tbaa !14
  %inc.5 = or disjoint i32 %i.013, 6
  %arrayidx.6 = getelementptr float, ptr addrspace(1) %0, i32 %inc.5
  %8 = load float, ptr addrspace(1) %arrayidx.6, align 4, !tbaa !14
  %mul2.6 = mul nsw i32 %inc.5, %npoints
  %gep.6 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.6
  store float %8, ptr addrspace(1) %gep.6, align 4, !tbaa !14
  %inc.6 = or disjoint i32 %i.013, 7
  %arrayidx.7 = getelementptr float, ptr addrspace(1) %0, i32 %inc.6
  %9 = load float, ptr addrspace(1) %arrayidx.7, align 4, !tbaa !14
  %mul2.7 = mul nsw i32 %inc.6, %npoints
  %gep.7 = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.7
  store float %9, ptr addrspace(1) %gep.7, align 4, !tbaa !14
  %inc.7 = add nuw nsw i32 %i.013, 8
  %niter.next.7 = add i32 %niter, 8
  %niter.ncmp.7 = icmp eq i32 %niter.next.7, %unroll_iter
  br i1 %niter.ncmp.7, label %if.end.loopexit.unr-lcssa, label %for.body

if.end.loopexit.unr-lcssa:                        ; preds = %for.body, %for.body.lr.ph
  %i.013.unr = phi i32 [ 0, %for.body.lr.ph ], [ %inc.7, %for.body ]
  %lcmp.mod.not = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod.not, label %if.end, label %for.body.epil

for.body.epil:                                    ; preds = %if.end.loopexit.unr-lcssa, %for.body.epil
  %i.013.epil = phi i32 [ %inc.epil, %for.body.epil ], [ %i.013.unr, %if.end.loopexit.unr-lcssa ]
  %epil.iter = phi i32 [ %epil.iter.next, %for.body.epil ], [ 0, %if.end.loopexit.unr-lcssa ]
  %arrayidx.epil = getelementptr float, ptr addrspace(1) %0, i32 %i.013.epil
  %10 = load float, ptr addrspace(1) %arrayidx.epil, align 4, !tbaa !14
  %mul2.epil = mul nsw i32 %i.013.epil, %npoints
  %gep.epil = getelementptr float, ptr addrspace(1) %invariant.gep, i32 %mul2.epil
  store float %10, ptr addrspace(1) %gep.epil, align 4, !tbaa !14
  %inc.epil = add nuw nsw i32 %i.013.epil, 1
  %epil.iter.next = add i32 %epil.iter, 1
  %epil.iter.cmp.not = icmp eq i32 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp.not, label %if.end, label %for.body.epil, !llvm.loop !22

if.end:                                           ; preds = %if.end.loopexit.unr-lcssa, %for.body.epil, %for.cond.preheader, %entry
  ret void
}

attributes #0 = { convergent nofree noinline norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { convergent nounwind willreturn memory(none) }

!nvvm.annotations = !{!0, !1}
!llvm.module.flags = !{!2, !3}
!opencl.ocl.version = !{!4}
!llvm.ident = !{!5}

!0 = !{ptr @kmeans_kernel_c, !"kernel", i32 1}
!1 = !{ptr @kmeans_swap, !"kernel", i32 1}
!2 = !{i32 1, !"wchar_size", i32 4}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{i32 1, i32 2}
!5 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!6 = !{i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0}
!7 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!8 = !{!"float*", !"float*", !"int*", !"int", !"int", !"int", !"int", !"int"}
!9 = !{!"", !"", !"", !"", !"", !"", !"", !""}
!10 = !{!11, !11, i64 0}
!11 = !{!"int", !12, i64 0}
!12 = !{!"omnipotent char", !13, i64 0}
!13 = !{!"Simple C/C++ TBAA"}
!14 = !{!15, !15, i64 0}
!15 = !{!"float", !12, i64 0}
!16 = distinct !{!16, !17}
!17 = !{!"llvm.loop.unroll.disable"}
!18 = !{i32 1, i32 1, i32 0, i32 0}
!19 = !{!"none", !"none", !"none", !"none"}
!20 = !{!"float*", !"float*", !"int", !"int"}
!21 = !{!"", !"", !"", !""}
!22 = distinct !{!22, !17}
