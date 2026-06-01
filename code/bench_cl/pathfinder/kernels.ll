; ModuleID = 'bench_cl/pathfinder/kernels.cl'
source_filename = "bench_cl/pathfinder/kernels.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: noinline nounwind
define void @dynproc_kernel(i32 %iteration, i32 addrspace(1)* nocapture readonly %gpuWall, i32 addrspace(1)* nocapture readonly %gpuSrc, i32 addrspace(1)* nocapture %gpuResults, i32 %cols, i32 %rows, i32 %startStep, i32 %border, i32 %HALO, i32 addrspace(3)* nocapture %prev, i32 addrspace(3)* nocapture %result, i32 addrspace(1)* nocapture %outputBuffer) local_unnamed_addr #0 !kernel_arg_addr_space !2 !kernel_arg_access_qual !3 !kernel_arg_type !4 !kernel_arg_base_type !4 !kernel_arg_type_qual !5 {
entry:
  %call = tail call i32 @get_local_size(i32 0) #2
  %call1 = tail call i32 @get_group_id(i32 0) #2
  %call2 = tail call i32 @get_local_id(i32 0) #2
  %mul = shl i32 %iteration, 1
  %mul3 = mul i32 %mul, %HALO
  %sub = sub nsw i32 %call, %mul3
  %mul4 = mul nsw i32 %sub, %call1
  %sub5 = sub nsw i32 %mul4, %border
  %add = add nsw i32 %sub5, %call
  %add7 = add nsw i32 %sub5, %call2
  %cmp = icmp slt i32 %sub5, 0
  %sub8 = sub nsw i32 0, %sub5
  %cond = select i1 %cmp, i32 %sub8, i32 0
  %cmp10 = icmp sgt i32 %add, %cols
  %sub12 = add nsw i32 %call, -1
  %add14200 = sub i32 %cols, %add
  %sub15.neg = select i1 %cmp10, i32 %add14200, i32 0
  %sub15.sub12 = add i32 %sub12, %sub15.neg
  %sub20 = add nsw i32 %call2, -1
  %add21 = add nsw i32 %call2, 1
  %cmp22 = icmp slt i32 %sub20, %cond
  %cond26 = select i1 %cmp22, i32 %cond, i32 %sub20
  %cmp27 = icmp sgt i32 %add21, %sub15.sub12
  %cond31 = select i1 %cmp27, i32 %sub15.sub12, i32 %add21
  %cmp34 = icmp sgt i32 %add7, -1
  %cmp36 = icmp slt i32 %add7, %cols
  %or.cond165 = and i1 %cmp34, %cmp36
  br i1 %or.cond165, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %arrayidx37 = getelementptr inbounds i32, i32 addrspace(3)* %prev, i32 %call2
  %arrayidx = getelementptr inbounds i32, i32 addrspace(1)* %gpuSrc, i32 %add7
  %0 = load i32, i32 addrspace(1)* %arrayidx, align 4, !tbaa !6
  store i32 %0, i32 addrspace(3)* %arrayidx37, align 4, !tbaa !6
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  tail call void @barrier(i32 1) #2
  %cmp38171 = icmp sgt i32 %iteration, 0
  br i1 %cmp38171, label %for.body.lr.ph, label %cleanup.if.then84_crit_edge

for.body.lr.ph:                                   ; preds = %if.end
  %sub42 = add i32 %call, -2
  %notlhs = icmp sgt i32 %call2, %sub15.sub12
  %notrhs = icmp slt i32 %call2, %cond
  %.cmp33.not = or i1 %notrhs, %notlhs
  %arrayidx47 = getelementptr inbounds i32, i32 addrspace(3)* %prev, i32 %cond26
  %arrayidx48 = getelementptr inbounds i32, i32 addrspace(3)* %prev, i32 %call2
  %arrayidx49 = getelementptr inbounds i32, i32 addrspace(3)* %prev, i32 %cond31
  %arrayidx65 = getelementptr inbounds i32, i32 addrspace(3)* %result, i32 %call2
  %arrayidx70 = getelementptr inbounds i32, i32 addrspace(1)* %gpuSrc, i32 %add7
  %sub74 = add nsw i32 %iteration, -1
  br i1 %.cmp33.not, label %for.body.us.preheader, label %for.body.lr.ph.split

for.body.us.preheader:                            ; preds = %for.body.lr.ph
  br label %for.body.us

for.body.us:                                      ; preds = %for.body.us.preheader, %if.end82.us
  %i.0172.us = phi i32 [ %add39.us, %if.end82.us ], [ 0, %for.body.us.preheader ]
  %add39.us = add nuw nsw i32 %i.0172.us, 1
  tail call void @barrier(i32 1) #2
  %cmp75.us = icmp eq i32 %i.0172.us, %sub74
  br i1 %cmp75.us, label %if.end87.loopexit, label %if.end82.us

if.end82.us:                                      ; preds = %for.body.us
  tail call void @barrier(i32 1) #2
  %cmp38.us = icmp slt i32 %add39.us, %iteration
  br i1 %cmp38.us, label %for.body.us, label %if.end87.loopexit

for.body.lr.ph.split:                             ; preds = %for.body.lr.ph
  %cmp66 = icmp eq i32 %call2, 11
  br i1 %cmp66, label %for.body.us173.preheader, label %for.body.preheader

for.body.preheader:                               ; preds = %for.body.lr.ph.split
  br label %for.body

for.body.us173.preheader:                         ; preds = %for.body.lr.ph.split
  br label %for.body.us173

for.body.us173:                                   ; preds = %for.body.us173.preheader, %if.end82.us198
  %i.0172.us174 = phi i32 [ %add39.us175, %if.end82.us198 ], [ 0, %for.body.us173.preheader ]
  %add39.us175 = add nuw nsw i32 %i.0172.us174, 1
  %cmp40.us176 = icmp sgt i32 %i.0172.us174, 10
  %sub43.us = sub i32 %sub42, %i.0172.us174
  %cmp44.us = icmp slt i32 %sub43.us, 11
  %or.cond = or i1 %cmp40.us176, %cmp44.us
  br i1 %or.cond, label %if.end73.us192, label %if.then46.us178

if.then46.us178:                                  ; preds = %for.body.us173
  %1 = load i32, i32 addrspace(3)* %arrayidx47, align 4, !tbaa !6
  %2 = load i32, i32 addrspace(3)* %arrayidx48, align 4, !tbaa !6
  %3 = load i32, i32 addrspace(3)* %arrayidx49, align 4, !tbaa !6
  %cmp50.us179 = icmp sle i32 %1, %2
  %cond54.us180 = select i1 %cmp50.us179, i32 %1, i32 %2
  %cmp55.us181 = icmp sle i32 %cond54.us180, %3
  %cond59.us182 = select i1 %cmp55.us181, i32 %cond54.us180, i32 %3
  %add60.us183 = add nsw i32 %i.0172.us174, %startStep
  %mul61.us184 = mul nsw i32 %add60.us183, %cols
  %add62.us185 = add nsw i32 %mul61.us184, %add7
  %arrayidx63.us186 = getelementptr inbounds i32, i32 addrspace(1)* %gpuWall, i32 %add62.us185
  %4 = load i32, i32 addrspace(1)* %arrayidx63.us186, align 4, !tbaa !6
  %add64.us187 = add nsw i32 %cond59.us182, %4
  store i32 %add64.us187, i32 addrspace(3)* %arrayidx65, align 4, !tbaa !6
  %cmp68.us188 = icmp eq i32 %i.0172.us174, 0
  br i1 %cmp68.us188, label %if.then69.us190, label %if.end73.us192

if.then69.us190:                                  ; preds = %if.then46.us178
  %5 = load i32, i32 addrspace(1)* %arrayidx70, align 4, !tbaa !6
  %arrayidx71.us191 = getelementptr inbounds i32, i32 addrspace(1)* %outputBuffer, i32 %5
  store i32 1, i32 addrspace(1)* %arrayidx71.us191, align 4, !tbaa !6
  br label %if.end73.us192

if.end73.us192:                                   ; preds = %for.body.us173, %if.then69.us190, %if.then46.us178
  %computed.1.us193 = phi i8 [ 0, %for.body.us173 ], [ 1, %if.then69.us190 ], [ 1, %if.then46.us178 ]
  tail call void @barrier(i32 1) #2
  %cmp75.us194 = icmp eq i32 %i.0172.us174, %sub74
  %extract.t.us195 = icmp eq i8 %computed.1.us193, 0
  br i1 %cmp75.us194, label %if.then76.loopexit, label %if.end77.us196

if.end77.us196:                                   ; preds = %if.end73.us192
  br i1 %extract.t.us195, label %if.end82.us198, label %if.then79.us197

if.then79.us197:                                  ; preds = %if.end77.us196
  %6 = load i32, i32 addrspace(3)* %arrayidx65, align 4, !tbaa !6
  store i32 %6, i32 addrspace(3)* %arrayidx48, align 4, !tbaa !6
  br label %if.end82.us198

if.end82.us198:                                   ; preds = %if.then79.us197, %if.end77.us196
  tail call void @barrier(i32 1) #2
  %cmp38.us199 = icmp slt i32 %add39.us175, %iteration
  br i1 %cmp38.us199, label %for.body.us173, label %cleanup.loopexit

for.body:                                         ; preds = %for.body.preheader, %if.end82
  %i.0172 = phi i32 [ %add39, %if.end82 ], [ 0, %for.body.preheader ]
  %add39 = add nuw nsw i32 %i.0172, 1
  %cmp40 = icmp sle i32 %call2, %i.0172
  %sub43 = sub i32 %sub42, %i.0172
  %cmp44 = icmp sgt i32 %call2, %sub43
  %or.cond221 = or i1 %cmp40, %cmp44
  br i1 %or.cond221, label %if.end73, label %if.then46

if.then46:                                        ; preds = %for.body
  %7 = load i32, i32 addrspace(3)* %arrayidx47, align 4, !tbaa !6
  %8 = load i32, i32 addrspace(3)* %arrayidx48, align 4, !tbaa !6
  %9 = load i32, i32 addrspace(3)* %arrayidx49, align 4, !tbaa !6
  %cmp50 = icmp sle i32 %7, %8
  %cond54 = select i1 %cmp50, i32 %7, i32 %8
  %cmp55 = icmp sle i32 %cond54, %9
  %cond59 = select i1 %cmp55, i32 %cond54, i32 %9
  %add60 = add nsw i32 %i.0172, %startStep
  %mul61 = mul nsw i32 %add60, %cols
  %add62 = add nsw i32 %mul61, %add7
  %arrayidx63 = getelementptr inbounds i32, i32 addrspace(1)* %gpuWall, i32 %add62
  %10 = load i32, i32 addrspace(1)* %arrayidx63, align 4, !tbaa !6
  %add64 = add nsw i32 %cond59, %10
  store i32 %add64, i32 addrspace(3)* %arrayidx65, align 4, !tbaa !6
  br label %if.end73

if.end73:                                         ; preds = %for.body, %if.then46
  %computed.1 = phi i8 [ 0, %for.body ], [ 1, %if.then46 ]
  tail call void @barrier(i32 1) #2
  %cmp75 = icmp eq i32 %i.0172, %sub74
  %extract.t = icmp eq i8 %computed.1, 0
  br i1 %cmp75, label %if.then76.loopexit230, label %if.end77

if.then76.loopexit:                               ; preds = %if.end73.us192
  br label %if.then76

if.then76.loopexit230:                            ; preds = %if.end73
  br label %if.then76

if.then76:                                        ; preds = %if.then76.loopexit230, %if.then76.loopexit
  %extract.t.lcssa = phi i1 [ %extract.t.us195, %if.then76.loopexit ], [ %extract.t, %if.then76.loopexit230 ]
  br i1 %extract.t.lcssa, label %if.end87, label %if.then84

if.end77:                                         ; preds = %if.end73
  br i1 %extract.t, label %if.end82, label %if.then79

if.then79:                                        ; preds = %if.end77
  %11 = load i32, i32 addrspace(3)* %arrayidx65, align 4, !tbaa !6
  store i32 %11, i32 addrspace(3)* %arrayidx48, align 4, !tbaa !6
  br label %if.end82

if.end82:                                         ; preds = %if.end77, %if.then79
  tail call void @barrier(i32 1) #2
  %cmp38 = icmp slt i32 %add39, %iteration
  br i1 %cmp38, label %for.body, label %cleanup.loopexit231

cleanup.loopexit:                                 ; preds = %if.end82.us198
  br label %cleanup

cleanup.loopexit231:                              ; preds = %if.end82
  br label %cleanup

cleanup:                                          ; preds = %cleanup.loopexit231, %cleanup.loopexit
  %computed.1.lcssa = phi i8 [ %computed.1.us193, %cleanup.loopexit ], [ %computed.1, %cleanup.loopexit231 ]
  %extract.t164.le = icmp eq i8 %computed.1.lcssa, 0
  br i1 %extract.t164.le, label %if.end87, label %cleanup.if.then84_crit_edge

cleanup.if.then84_crit_edge:                      ; preds = %cleanup, %if.end
  %.pre = getelementptr inbounds i32, i32 addrspace(3)* %result, i32 %call2
  br label %if.then84

if.then84:                                        ; preds = %cleanup.if.then84_crit_edge, %if.then76
  %arrayidx85168.pre-phi = phi i32 addrspace(3)* [ %.pre, %cleanup.if.then84_crit_edge ], [ %arrayidx65, %if.then76 ]
  %arrayidx86169 = getelementptr inbounds i32, i32 addrspace(1)* %gpuResults, i32 %add7
  %12 = load i32, i32 addrspace(3)* %arrayidx85168.pre-phi, align 4, !tbaa !6
  store i32 %12, i32 addrspace(1)* %arrayidx86169, align 4, !tbaa !6
  br label %if.end87

if.end87.loopexit:                                ; preds = %for.body.us, %if.end82.us
  br label %if.end87

if.end87:                                         ; preds = %if.end87.loopexit, %cleanup, %if.then76, %if.then84
  ret void
}

declare i32 @get_local_size(i32) local_unnamed_addr #1

declare i32 @get_group_id(i32) local_unnamed_addr #1

declare i32 @get_local_id(i32) local_unnamed_addr #1

declare void @barrier(i32) local_unnamed_addr #1

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (i32, i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*, i32, i32, i32, i32, i32, i32 addrspace(3)*, i32 addrspace(3)*, i32 addrspace(1)*)* @dynproc_kernel, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{i32 0, i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 3, i32 3, i32 1}
!3 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!4 = !{!"int", !"int*", !"int*", !"int*", !"int", !"int", !"int", !"int", !"int", !"int*", !"int*", !"int*"}
!5 = !{!"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !""}
!6 = !{!7, !7, i64 0}
!7 = !{!"int", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
