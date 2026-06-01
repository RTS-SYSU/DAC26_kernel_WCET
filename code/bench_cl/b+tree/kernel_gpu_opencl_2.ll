; ModuleID = 'bench_cl/b+tree/kernel_gpu_opencl_2.cl'
source_filename = "bench_cl/b+tree/kernel_gpu_opencl_2.cl"
target datalayout = "e-p:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx"

%struct.knode = type { i32, [257 x i32], [257 x i32], i8, i32 }

; Function Attrs: noinline nounwind
define void @findRangeK(i64 %height, %struct.knode addrspace(1)* nocapture readonly %knodesD, i64 %knodes_elem, i64 addrspace(1)* nocapture %currKnodeD, i64 addrspace(1)* nocapture %offsetD, i64 addrspace(1)* nocapture %lastKnodeD, i64 addrspace(1)* nocapture %offset_2D, i32 addrspace(1)* nocapture readonly %startD, i32 addrspace(1)* nocapture readonly %endD, i32 addrspace(1)* nocapture %RecstartD, i32 addrspace(1)* nocapture %ReclenD) local_unnamed_addr #0 !kernel_arg_addr_space !2 !kernel_arg_access_qual !3 !kernel_arg_type !4 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_local_id(i32 0) #2
  %call1 = tail call i32 @get_group_id(i32 0) #2
  %cmp179 = icmp sgt i64 %height, 0
  %arrayidx = getelementptr inbounds i64, i64 addrspace(1)* %currKnodeD, i32 %call1
  %0 = load i64, i64 addrspace(1)* %arrayidx, align 8, !tbaa !7
  %idxprom180 = trunc i64 %0 to i32
  %arrayidx4181 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom180, i32 2, i32 %call
  %1 = load i32, i32 addrspace(1)* %arrayidx4181, align 4, !tbaa !11
  %arrayidx5 = getelementptr inbounds i32, i32 addrspace(1)* %startD, i32 %call1
  %2 = load i32, i32 addrspace(1)* %arrayidx5, align 4, !tbaa !11
  br i1 %cmp179, label %for.body.lr.ph, label %for.end

for.body.lr.ph:                                   ; preds = %entry
  %arrayidx32 = getelementptr inbounds i64, i64 addrspace(1)* %lastKnodeD, i32 %call1
  %arrayidx37 = getelementptr inbounds i32, i32 addrspace(1)* %endD, i32 %call1
  %cmp69 = icmp eq i32 %call, 0
  %arrayidx74 = getelementptr inbounds i64, i64 addrspace(1)* %offset_2D, i32 %call1
  %arrayidx72 = getelementptr inbounds i64, i64 addrspace(1)* %offsetD, i32 %call1
  %add41 = add nsw i32 %call, 1
  br i1 %cmp69, label %for.body.us.preheader, label %for.body.preheader

for.body.preheader:                               ; preds = %for.body.lr.ph
  br label %for.body

for.body.us.preheader:                            ; preds = %for.body.lr.ph
  br label %for.body.us

for.body.us:                                      ; preds = %for.body.us.preheader, %if.end68.us
  %3 = phi i32 [ %16, %if.end68.us ], [ %2, %for.body.us.preheader ]
  %4 = phi i32 [ %15, %if.end68.us ], [ %1, %for.body.us.preheader ]
  %idxprom183.us = phi i32 [ %idxprom.us, %if.end68.us ], [ %idxprom180, %for.body.us.preheader ]
  %i.0182.us = phi i32 [ %inc.us, %if.end68.us ], [ 0, %for.body.us.preheader ]
  %cmp6.us = icmp sgt i32 %4, %3
  br i1 %cmp6.us, label %if.end31.us, label %land.lhs.true.us

land.lhs.true.us:                                 ; preds = %for.body.us
  %arrayidx12.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom183.us, i32 2, i32 %add41
  %5 = load i32, i32 addrspace(1)* %arrayidx12.us, align 4, !tbaa !11
  %cmp14.us = icmp sgt i32 %5, %3
  br i1 %cmp14.us, label %if.then.us, label %if.end31.us

if.then.us:                                       ; preds = %land.lhs.true.us
  %arrayidx19.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom183.us, i32 1, i32 0
  %6 = load i32, i32 addrspace(1)* %arrayidx19.us, align 4, !tbaa !11
  %conv20.us = sext i32 %6 to i64
  %cmp21.us = icmp slt i64 %conv20.us, %knodes_elem
  br i1 %cmp21.us, label %if.then23.us, label %if.end31.us

if.then23.us:                                     ; preds = %if.then.us
  store i64 %conv20.us, i64 addrspace(1)* %arrayidx72, align 8, !tbaa !7
  br label %if.end31.us

if.end31.us:                                      ; preds = %if.then23.us, %if.then.us, %land.lhs.true.us, %for.body.us
  %7 = load i64, i64 addrspace(1)* %arrayidx32, align 8, !tbaa !7
  %idxprom33.us = trunc i64 %7 to i32
  %arrayidx36.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33.us, i32 2, i32 0
  %8 = load i32, i32 addrspace(1)* %arrayidx36.us, align 4, !tbaa !11
  %9 = load i32, i32 addrspace(1)* %arrayidx37, align 4, !tbaa !11
  %cmp38.us = icmp sgt i32 %8, %9
  br i1 %cmp38.us, label %if.end68.us, label %land.lhs.true40.us

land.lhs.true40.us:                               ; preds = %if.end31.us
  %arrayidx46.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33.us, i32 2, i32 %add41
  %10 = load i32, i32 addrspace(1)* %arrayidx46.us, align 4, !tbaa !11
  %cmp48.us = icmp sgt i32 %10, %9
  br i1 %cmp48.us, label %if.then50.us, label %if.end68.us

if.then50.us:                                     ; preds = %land.lhs.true40.us
  %arrayidx55.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33.us, i32 1, i32 0
  %11 = load i32, i32 addrspace(1)* %arrayidx55.us, align 4, !tbaa !11
  %conv56.us = sext i32 %11 to i64
  %cmp57.us = icmp slt i64 %conv56.us, %knodes_elem
  br i1 %cmp57.us, label %if.then59.us, label %if.end68.us

if.then59.us:                                     ; preds = %if.then50.us
  store i64 %conv56.us, i64 addrspace(1)* %arrayidx74, align 8, !tbaa !7
  br label %if.end68.us

if.end68.us:                                      ; preds = %if.then59.us, %if.then50.us, %land.lhs.true40.us, %if.end31.us
  tail call void @barrier(i32 1) #2
  %12 = load i64, i64 addrspace(1)* %arrayidx72, align 8, !tbaa !7
  store i64 %12, i64 addrspace(1)* %arrayidx, align 8, !tbaa !7
  %13 = load i64, i64 addrspace(1)* %arrayidx74, align 8, !tbaa !7
  store i64 %13, i64 addrspace(1)* %arrayidx32, align 8, !tbaa !7
  tail call void @barrier(i32 1) #2
  %inc.us = add nuw nsw i32 %i.0182.us, 1
  %conv.us = sext i32 %inc.us to i64
  %cmp.us = icmp slt i64 %conv.us, %height
  %14 = load i64, i64 addrspace(1)* %arrayidx, align 8, !tbaa !7
  %idxprom.us = trunc i64 %14 to i32
  %arrayidx4.us = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom.us, i32 2, i32 0
  %15 = load i32, i32 addrspace(1)* %arrayidx4.us, align 4, !tbaa !11
  %16 = load i32, i32 addrspace(1)* %arrayidx5, align 4, !tbaa !11
  br i1 %cmp.us, label %for.body.us, label %for.end.loopexit

for.body:                                         ; preds = %for.body.preheader, %if.end68
  %17 = phi i32 [ %28, %if.end68 ], [ %2, %for.body.preheader ]
  %18 = phi i32 [ %27, %if.end68 ], [ %1, %for.body.preheader ]
  %idxprom183 = phi i32 [ %idxprom, %if.end68 ], [ %idxprom180, %for.body.preheader ]
  %i.0182 = phi i32 [ %inc, %if.end68 ], [ 0, %for.body.preheader ]
  %cmp6 = icmp sgt i32 %18, %17
  br i1 %cmp6, label %if.end31, label %land.lhs.true

land.lhs.true:                                    ; preds = %for.body
  %arrayidx12 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom183, i32 2, i32 %add41
  %19 = load i32, i32 addrspace(1)* %arrayidx12, align 4, !tbaa !11
  %cmp14 = icmp sgt i32 %19, %17
  br i1 %cmp14, label %if.then, label %if.end31

if.then:                                          ; preds = %land.lhs.true
  %arrayidx19 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom183, i32 1, i32 %call
  %20 = load i32, i32 addrspace(1)* %arrayidx19, align 4, !tbaa !11
  %conv20 = sext i32 %20 to i64
  %cmp21 = icmp slt i64 %conv20, %knodes_elem
  br i1 %cmp21, label %if.then23, label %if.end31

if.then23:                                        ; preds = %if.then
  store i64 %conv20, i64 addrspace(1)* %arrayidx72, align 8, !tbaa !7
  br label %if.end31

if.end31:                                         ; preds = %for.body, %if.then, %if.then23, %land.lhs.true
  %21 = load i64, i64 addrspace(1)* %arrayidx32, align 8, !tbaa !7
  %idxprom33 = trunc i64 %21 to i32
  %arrayidx36 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33, i32 2, i32 %call
  %22 = load i32, i32 addrspace(1)* %arrayidx36, align 4, !tbaa !11
  %23 = load i32, i32 addrspace(1)* %arrayidx37, align 4, !tbaa !11
  %cmp38 = icmp sgt i32 %22, %23
  br i1 %cmp38, label %if.end68, label %land.lhs.true40

land.lhs.true40:                                  ; preds = %if.end31
  %arrayidx46 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33, i32 2, i32 %add41
  %24 = load i32, i32 addrspace(1)* %arrayidx46, align 4, !tbaa !11
  %cmp48 = icmp sgt i32 %24, %23
  br i1 %cmp48, label %if.then50, label %if.end68

if.then50:                                        ; preds = %land.lhs.true40
  %arrayidx55 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom33, i32 1, i32 %call
  %25 = load i32, i32 addrspace(1)* %arrayidx55, align 4, !tbaa !11
  %conv56 = sext i32 %25 to i64
  %cmp57 = icmp slt i64 %conv56, %knodes_elem
  br i1 %cmp57, label %if.then59, label %if.end68

if.then59:                                        ; preds = %if.then50
  store i64 %conv56, i64 addrspace(1)* %arrayidx74, align 8, !tbaa !7
  br label %if.end68

if.end68:                                         ; preds = %if.end31, %if.then50, %if.then59, %land.lhs.true40
  tail call void @barrier(i32 1) #2
  tail call void @barrier(i32 1) #2
  %inc = add nuw nsw i32 %i.0182, 1
  %conv = sext i32 %inc to i64
  %cmp = icmp slt i64 %conv, %height
  %26 = load i64, i64 addrspace(1)* %arrayidx, align 8, !tbaa !7
  %idxprom = trunc i64 %26 to i32
  %arrayidx4 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom, i32 2, i32 %call
  %27 = load i32, i32 addrspace(1)* %arrayidx4, align 4, !tbaa !11
  %28 = load i32, i32 addrspace(1)* %arrayidx5, align 4, !tbaa !11
  br i1 %cmp, label %for.body, label %for.end.loopexit204

for.end.loopexit:                                 ; preds = %if.end68.us
  br label %for.end

for.end.loopexit204:                              ; preds = %if.end68
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit204, %for.end.loopexit, %entry
  %idxprom.lcssa = phi i32 [ %idxprom180, %entry ], [ %idxprom.us, %for.end.loopexit ], [ %idxprom, %for.end.loopexit204 ]
  %.lcssa178 = phi i32 [ %1, %entry ], [ %15, %for.end.loopexit ], [ %27, %for.end.loopexit204 ]
  %.lcssa = phi i32 [ %2, %entry ], [ %16, %for.end.loopexit ], [ %28, %for.end.loopexit204 ]
  %cmp83 = icmp eq i32 %.lcssa178, %.lcssa
  br i1 %cmp83, label %if.then85, label %if.end92

if.then85:                                        ; preds = %for.end
  %arrayidx91 = getelementptr inbounds i32, i32 addrspace(1)* %RecstartD, i32 %call1
  %arrayidx90 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom.lcssa, i32 1, i32 %call
  %29 = load i32, i32 addrspace(1)* %arrayidx90, align 4, !tbaa !11
  store i32 %29, i32 addrspace(1)* %arrayidx91, align 4, !tbaa !11
  br label %if.end92

if.end92:                                         ; preds = %if.then85, %for.end
  tail call void @barrier(i32 1) #2
  %arrayidx93 = getelementptr inbounds i64, i64 addrspace(1)* %lastKnodeD, i32 %call1
  %30 = load i64, i64 addrspace(1)* %arrayidx93, align 8, !tbaa !7
  %idxprom94 = trunc i64 %30 to i32
  %arrayidx97 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom94, i32 2, i32 %call
  %31 = load i32, i32 addrspace(1)* %arrayidx97, align 4, !tbaa !11
  %arrayidx98 = getelementptr inbounds i32, i32 addrspace(1)* %endD, i32 %call1
  %32 = load i32, i32 addrspace(1)* %arrayidx98, align 4, !tbaa !11
  %cmp99 = icmp eq i32 %31, %32
  br i1 %cmp99, label %if.then101, label %if.end110

if.then101:                                       ; preds = %if.end92
  %arrayidx106 = getelementptr inbounds %struct.knode, %struct.knode addrspace(1)* %knodesD, i32 %idxprom94, i32 1, i32 %call
  %33 = load i32, i32 addrspace(1)* %arrayidx106, align 4, !tbaa !11
  %arrayidx107 = getelementptr inbounds i32, i32 addrspace(1)* %RecstartD, i32 %call1
  %34 = load i32, i32 addrspace(1)* %arrayidx107, align 4, !tbaa !11
  %sub = add i32 %33, 1
  %add108 = sub i32 %sub, %34
  %arrayidx109 = getelementptr inbounds i32, i32 addrspace(1)* %ReclenD, i32 %call1
  store i32 %add108, i32 addrspace(1)* %arrayidx109, align 4, !tbaa !11
  br label %if.end110

if.end110:                                        ; preds = %if.then101, %if.end92
  ret void
}

declare i32 @get_local_id(i32) local_unnamed_addr #1

declare i32 @get_group_id(i32) local_unnamed_addr #1

declare void @barrier(i32) local_unnamed_addr #1

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (i64, %struct.knode addrspace(1)*, i64, i64 addrspace(1)*, i64 addrspace(1)*, i64 addrspace(1)*, i64 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*)* @findRangeK, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{i32 0, i32 1, i32 0, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1}
!3 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!4 = !{!"long", !"knode*", !"long", !"long*", !"long*", !"long*", !"long*", !"int*", !"int*", !"int*", !"int*"}
!5 = !{!"long", !"struct knode*", !"long", !"long*", !"long*", !"long*", !"long*", !"int*", !"int*", !"int*", !"int*"}
!6 = !{!"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !""}
!7 = !{!8, !8, i64 0}
!8 = !{!"long", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
!11 = !{!12, !12, i64 0}
!12 = !{!"int", !9, i64 0}
