; ModuleID = 'bench_cl/gaussian/gaussianElim_kernels.cl'
source_filename = "bench_cl/gaussian/gaussianElim_kernels.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: noinline nounwind
define void @Fan1(float addrspace(1)* nocapture %m_dev, float addrspace(1)* nocapture readonly %a_dev, float addrspace(1)* nocapture readnone %b_dev, i32 %size, i32 %t) local_unnamed_addr #0 !kernel_arg_addr_space !3 !kernel_arg_access_qual !4 !kernel_arg_type !5 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_global_id(i32 0) #3
  %sub = add nsw i32 %size, -1
  %sub1 = sub i32 %sub, %t
  %cmp = icmp slt i32 %call, %sub1
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %add = add i32 %t, 1
  %add2 = add i32 %add, %call
  %mul = mul nsw i32 %add2, %size
  %add.ptr = getelementptr inbounds float, float addrspace(1)* %a_dev, i32 %mul
  %add.ptr3 = getelementptr inbounds float, float addrspace(1)* %add.ptr, i32 %t
  %0 = load float, float addrspace(1)* %add.ptr3, align 4, !tbaa !7
  %mul4 = mul nsw i32 %t, %size
  %add.ptr5 = getelementptr inbounds float, float addrspace(1)* %a_dev, i32 %mul4
  %add.ptr6 = getelementptr inbounds float, float addrspace(1)* %add.ptr5, i32 %t
  %1 = load float, float addrspace(1)* %add.ptr6, align 4, !tbaa !7
  %div = fdiv float %0, %1, !fpmath !11
  %add.ptr10 = getelementptr inbounds float, float addrspace(1)* %m_dev, i32 %mul
  %add.ptr11 = getelementptr inbounds float, float addrspace(1)* %add.ptr10, i32 %t
  store float %div, float addrspace(1)* %add.ptr11, align 4, !tbaa !7
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  ret void
}

declare i32 @get_global_id(i32) local_unnamed_addr #1

; Function Attrs: noinline nounwind
define void @Fan2(float addrspace(1)* nocapture readonly %m_dev, float addrspace(1)* nocapture %a_dev, float addrspace(1)* nocapture %b_dev, i32 %size, i32 %t) local_unnamed_addr #0 !kernel_arg_addr_space !3 !kernel_arg_access_qual !4 !kernel_arg_type !5 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_global_id(i32 0) #3
  %call1 = tail call i32 @get_global_id(i32 0) #3
  %call2 = tail call i32 @get_global_id(i32 1) #3
  %sub = add nsw i32 %size, -1
  %sub3 = sub i32 %sub, %t
  %cmp = icmp slt i32 %call1, %sub3
  %sub4 = sub nsw i32 %size, %t
  %cmp5 = icmp slt i32 %call2, %sub4
  %or.cond = and i1 %cmp, %cmp5
  br i1 %or.cond, label %if.then, label %if.end33

if.then:                                          ; preds = %entry
  %add = add i32 %t, 1
  %add6 = add i32 %add, %call1
  %mul = mul nsw i32 %add6, %size
  %add7 = add nsw i32 %mul, %t
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %m_dev, i32 %add7
  %0 = load float, float addrspace(1)* %arrayidx, align 4, !tbaa !7
  %mul8 = mul nsw i32 %t, %size
  %add9 = add nsw i32 %call2, %t
  %add10 = add nsw i32 %add9, %mul8
  %arrayidx11 = getelementptr inbounds float, float addrspace(1)* %a_dev, i32 %add10
  %1 = load float, float addrspace(1)* %arrayidx11, align 4, !tbaa !7
  %add17 = add nsw i32 %mul, %add9
  %arrayidx18 = getelementptr inbounds float, float addrspace(1)* %a_dev, i32 %add17
  %2 = load float, float addrspace(1)* %arrayidx18, align 4, !tbaa !7
  %neg = fsub float -0.000000e+00, %0
  %3 = tail call float @llvm.fmuladd.f32(float %neg, float %1, float %2)
  store float %3, float addrspace(1)* %arrayidx18, align 4, !tbaa !7
  %cmp19 = icmp eq i32 %call2, 0
  br i1 %cmp19, label %if.then20, label %if.end33

if.then20:                                        ; preds = %if.then
  %arrayidx26 = getelementptr inbounds float, float addrspace(1)* %m_dev, i32 %add17
  %4 = load float, float addrspace(1)* %arrayidx26, align 4, !tbaa !7
  %arrayidx27 = getelementptr inbounds float, float addrspace(1)* %b_dev, i32 %t
  %5 = load float, float addrspace(1)* %arrayidx27, align 4, !tbaa !7
  %arrayidx31 = getelementptr inbounds float, float addrspace(1)* %b_dev, i32 %add6
  %6 = load float, float addrspace(1)* %arrayidx31, align 4, !tbaa !7
  %neg32 = fsub float -0.000000e+00, %4
  %7 = tail call float @llvm.fmuladd.f32(float %neg32, float %5, float %6)
  store float %7, float addrspace(1)* %arrayidx31, align 4, !tbaa !7
  br label %if.end33

if.end33:                                         ; preds = %if.then, %if.then20, %entry
  ret void
}

; Function Attrs: nounwind readnone
declare float @llvm.fmuladd.f32(float, float, float) #2

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{void (float addrspace(1)*, float addrspace(1)*, float addrspace(1)*, i32, i32)* @Fan1, !"kernel", i32 1}
!1 = !{void (float addrspace(1)*, float addrspace(1)*, float addrspace(1)*, i32, i32)* @Fan2, !"kernel", i32 1}
!2 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!3 = !{i32 1, i32 1, i32 1, i32 0, i32 0}
!4 = !{!"none", !"none", !"none", !"none", !"none"}
!5 = !{!"float*", !"float*", !"float*", !"int", !"int"}
!6 = !{!"", !"", !"", !"const", !"const"}
!7 = !{!8, !8, i64 0}
!8 = !{!"float", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{float 2.500000e+00}
