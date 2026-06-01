; ModuleID = 'bench_cl/hotspot3D/hotspotKernel.cl'
source_filename = "bench_cl/hotspot3D/hotspotKernel.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: noinline nounwind
define void @hotspotOpt1(float addrspace(1)* nocapture readonly %p, float addrspace(1)* nocapture readonly %tIn, float addrspace(1)* nocapture %tOut, float %sdc, i32 %nx, i32 %ny, i32 %nz, float %ce, float %cw, float %cn, float %cs, float %ct, float %cb, float %cc) local_unnamed_addr #0 !kernel_arg_addr_space !2 !kernel_arg_access_qual !3 !kernel_arg_type !4 !kernel_arg_base_type !4 !kernel_arg_type_qual !5 {
entry:
  %call = tail call i32 @get_global_id(i32 0) #3
  %call1 = tail call i32 @get_global_id(i32 1) #3
  %mul = mul nsw i32 %call1, %nx
  %add = add nsw i32 %mul, %call
  %mul2 = mul nsw i32 %ny, %nx
  %not.cmp = icmp ne i32 %call, 0
  %sub = sext i1 %not.cmp to i32
  %cond = add nsw i32 %add, %sub
  %sub3 = add nsw i32 %nx, -1
  %not.cmp4 = icmp ne i32 %call, %sub3
  %add7 = zext i1 %not.cmp4 to i32
  %cond9 = add nsw i32 %add, %add7
  %cmp10 = icmp eq i32 %call1, 0
  %sub13 = select i1 %cmp10, i32 0, i32 %nx
  %cond15 = sub nsw i32 %add, %sub13
  %sub16 = add nsw i32 %ny, -1
  %cmp17 = icmp eq i32 %call1, %sub16
  %add20 = select i1 %cmp17, i32 0, i32 %nx
  %cond22 = add nsw i32 %add, %add20
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %add
  %0 = load float, float addrspace(1)* %arrayidx, align 4, !tbaa !6
  %add23 = add nsw i32 %add, %mul2
  %arrayidx24 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %add23
  %1 = load float, float addrspace(1)* %arrayidx24, align 4, !tbaa !6
  %arrayidx26 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %cond
  %2 = load float, float addrspace(1)* %arrayidx26, align 4, !tbaa !6
  %mul27 = fmul float %2, %cw
  %3 = tail call float @llvm.fmuladd.f32(float %cc, float %0, float %mul27)
  %arrayidx28 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %cond9
  %4 = load float, float addrspace(1)* %arrayidx28, align 4, !tbaa !6
  %5 = tail call float @llvm.fmuladd.f32(float %ce, float %4, float %3)
  %arrayidx30 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %cond22
  %6 = load float, float addrspace(1)* %arrayidx30, align 4, !tbaa !6
  %7 = tail call float @llvm.fmuladd.f32(float %cs, float %6, float %5)
  %arrayidx32 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %cond15
  %8 = load float, float addrspace(1)* %arrayidx32, align 4, !tbaa !6
  %9 = tail call float @llvm.fmuladd.f32(float %cn, float %8, float %7)
  %10 = tail call float @llvm.fmuladd.f32(float %cb, float %0, float %9)
  %11 = tail call float @llvm.fmuladd.f32(float %ct, float %1, float %10)
  %arrayidx36 = getelementptr inbounds float, float addrspace(1)* %p, i32 %add
  %12 = load float, float addrspace(1)* %arrayidx36, align 4, !tbaa !6
  %13 = tail call float @llvm.fmuladd.f32(float %sdc, float %12, float %11)
  %14 = tail call float @llvm.fmuladd.f32(float %ct, float 8.000000e+01, float %13)
  %arrayidx39 = getelementptr inbounds float, float addrspace(1)* %tOut, i32 %add
  store float %14, float addrspace(1)* %arrayidx39, align 4, !tbaa !6
  %S.0197 = add nsw i32 %cond22, %mul2
  %N.0198 = add nsw i32 %cond15, %mul2
  %E.0199 = add nsw i32 %cond9, %mul2
  %W.0200 = add nsw i32 %cond, %mul2
  %sub45 = add nsw i32 %nz, -1
  %cmp46201 = icmp sgt i32 %sub45, 1
  br i1 %cmp46201, label %for.body.preheader, label %for.cond.cleanup

for.body.preheader:                               ; preds = %entry
  %15 = mul i32 %sub45, %ny
  %16 = add i32 %call1, %15
  %17 = mul i32 %16, %nx
  %18 = add i32 %call, %17
  %19 = add i32 %add20, %call
  %20 = add i32 %19, %17
  %21 = add i32 %18, %add7
  br label %for.body

for.cond.cleanup.loopexit:                        ; preds = %for.body
  %22 = sub i32 %18, %sub13
  %23 = add i32 %18, %sub
  br label %for.cond.cleanup

for.cond.cleanup:                                 ; preds = %for.cond.cleanup.loopexit, %entry
  %c.0.lcssa = phi i32 [ %add23, %entry ], [ %18, %for.cond.cleanup.loopexit ]
  %temp2.0.lcssa = phi float [ %0, %entry ], [ %temp3.0204, %for.cond.cleanup.loopexit ]
  %temp3.0.lcssa = phi float [ %1, %entry ], [ %37, %for.cond.cleanup.loopexit ]
  %S.0.lcssa = phi i32 [ %S.0197, %entry ], [ %20, %for.cond.cleanup.loopexit ]
  %N.0.lcssa = phi i32 [ %N.0198, %entry ], [ %22, %for.cond.cleanup.loopexit ]
  %E.0.lcssa = phi i32 [ %E.0199, %entry ], [ %21, %for.cond.cleanup.loopexit ]
  %W.0.lcssa = phi i32 [ %W.0200, %entry ], [ %23, %for.cond.cleanup.loopexit ]
  %arrayidx70 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %W.0.lcssa
  %24 = load float, float addrspace(1)* %arrayidx70, align 4, !tbaa !6
  %mul71 = fmul float %24, %cw
  %25 = tail call float @llvm.fmuladd.f32(float %cc, float %temp3.0.lcssa, float %mul71)
  %arrayidx72 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %E.0.lcssa
  %26 = load float, float addrspace(1)* %arrayidx72, align 4, !tbaa !6
  %27 = tail call float @llvm.fmuladd.f32(float %ce, float %26, float %25)
  %arrayidx74 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %S.0.lcssa
  %28 = load float, float addrspace(1)* %arrayidx74, align 4, !tbaa !6
  %29 = tail call float @llvm.fmuladd.f32(float %cs, float %28, float %27)
  %arrayidx76 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %N.0.lcssa
  %30 = load float, float addrspace(1)* %arrayidx76, align 4, !tbaa !6
  %31 = tail call float @llvm.fmuladd.f32(float %cn, float %30, float %29)
  %32 = tail call float @llvm.fmuladd.f32(float %cb, float %temp2.0.lcssa, float %31)
  %33 = tail call float @llvm.fmuladd.f32(float %ct, float %temp3.0.lcssa, float %32)
  %arrayidx80 = getelementptr inbounds float, float addrspace(1)* %p, i32 %c.0.lcssa
  %34 = load float, float addrspace(1)* %arrayidx80, align 4, !tbaa !6
  %35 = tail call float @llvm.fmuladd.f32(float %sdc, float %34, float %33)
  %36 = tail call float @llvm.fmuladd.f32(float %ct, float 8.000000e+01, float %35)
  %arrayidx83 = getelementptr inbounds float, float addrspace(1)* %tOut, i32 %c.0.lcssa
  store float %36, float addrspace(1)* %arrayidx83, align 4, !tbaa !6
  ret void

for.body:                                         ; preds = %for.body, %for.body.preheader
  %W.0209 = phi i32 [ %W.0, %for.body ], [ %W.0200, %for.body.preheader ]
  %E.0208 = phi i32 [ %E.0, %for.body ], [ %E.0199, %for.body.preheader ]
  %N.0207 = phi i32 [ %N.0, %for.body ], [ %N.0198, %for.body.preheader ]
  %S.0206 = phi i32 [ %S.0, %for.body ], [ %S.0197, %for.body.preheader ]
  %k.0205 = phi i32 [ %inc, %for.body ], [ 1, %for.body.preheader ]
  %temp3.0204 = phi float [ %37, %for.body ], [ %1, %for.body.preheader ]
  %temp2.0203 = phi float [ %temp3.0204, %for.body ], [ %0, %for.body.preheader ]
  %c.0202 = phi i32 [ %add47, %for.body ], [ %add23, %for.body.preheader ]
  %add47 = add nsw i32 %c.0202, %mul2
  %arrayidx48 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %add47
  %37 = load float, float addrspace(1)* %arrayidx48, align 4, !tbaa !6
  %arrayidx50 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %W.0209
  %38 = load float, float addrspace(1)* %arrayidx50, align 4, !tbaa !6
  %mul51 = fmul float %38, %cw
  %39 = tail call float @llvm.fmuladd.f32(float %cc, float %temp3.0204, float %mul51)
  %arrayidx52 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %E.0208
  %40 = load float, float addrspace(1)* %arrayidx52, align 4, !tbaa !6
  %41 = tail call float @llvm.fmuladd.f32(float %ce, float %40, float %39)
  %arrayidx54 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %S.0206
  %42 = load float, float addrspace(1)* %arrayidx54, align 4, !tbaa !6
  %43 = tail call float @llvm.fmuladd.f32(float %cs, float %42, float %41)
  %arrayidx56 = getelementptr inbounds float, float addrspace(1)* %tIn, i32 %N.0207
  %44 = load float, float addrspace(1)* %arrayidx56, align 4, !tbaa !6
  %45 = tail call float @llvm.fmuladd.f32(float %cn, float %44, float %43)
  %46 = tail call float @llvm.fmuladd.f32(float %cb, float %temp2.0203, float %45)
  %47 = tail call float @llvm.fmuladd.f32(float %ct, float %37, float %46)
  %arrayidx60 = getelementptr inbounds float, float addrspace(1)* %p, i32 %c.0202
  %48 = load float, float addrspace(1)* %arrayidx60, align 4, !tbaa !6
  %49 = tail call float @llvm.fmuladd.f32(float %sdc, float %48, float %47)
  %50 = tail call float @llvm.fmuladd.f32(float %ct, float 8.000000e+01, float %49)
  %arrayidx63 = getelementptr inbounds float, float addrspace(1)* %tOut, i32 %c.0202
  store float %50, float addrspace(1)* %arrayidx63, align 4, !tbaa !6
  %inc = add nuw nsw i32 %k.0205, 1
  %S.0 = add nsw i32 %S.0206, %mul2
  %N.0 = add nsw i32 %N.0207, %mul2
  %E.0 = add nsw i32 %E.0208, %mul2
  %W.0 = add nsw i32 %W.0209, %mul2
  %exitcond = icmp eq i32 %inc, %sub45
  br i1 %exitcond, label %for.cond.cleanup.loopexit, label %for.body
}

declare i32 @get_global_id(i32) local_unnamed_addr #1

; Function Attrs: nounwind readnone
declare float @llvm.fmuladd.f32(float, float, float) #2

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (float addrspace(1)*, float addrspace(1)*, float addrspace(1)*, float, i32, i32, i32, float, float, float, float, float, float, float)* @hotspotOpt1, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0}
!3 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!4 = !{!"float*", !"float*", !"float*", !"float", !"int", !"int", !"int", !"float", !"float", !"float", !"float", !"float", !"float", !"float"}
!5 = !{!"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !""}
!6 = !{!7, !7, i64 0}
!7 = !{!"float", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
