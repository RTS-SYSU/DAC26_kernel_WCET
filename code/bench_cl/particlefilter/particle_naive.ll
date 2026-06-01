; ModuleID = 'bench_cl/particlefilter/particle_naive.cl'
source_filename = "bench_cl/particlefilter/particle_naive.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: norecurse nounwind readonly
define i32 @findIndexSeq(double* nocapture readonly %CDF, i32 %lengthCDF, double %value) local_unnamed_addr #0 {
entry:
  %cmp12 = icmp sgt i32 %lengthCDF, 0
  br i1 %cmp12, label %for.body.preheader, label %for.end

for.body.preheader:                               ; preds = %entry
  br label %for.body

for.body:                                         ; preds = %for.body.preheader, %for.inc
  %x.013 = phi i32 [ %inc, %for.inc ], [ 0, %for.body.preheader ]
  %arrayidx = getelementptr inbounds double, double* %CDF, i32 %x.013
  %0 = load double, double* %arrayidx, align 8, !tbaa !2
  %cmp1 = fcmp ult double %0, %value
  br i1 %cmp1, label %for.inc, label %for.end.loopexit

for.inc:                                          ; preds = %for.body
  %inc = add nuw nsw i32 %x.013, 1
  %cmp = icmp slt i32 %inc, %lengthCDF
  br i1 %cmp, label %for.body, label %for.end.loopexit

for.end.loopexit:                                 ; preds = %for.body, %for.inc
  %index.0.ph = phi i32 [ %x.013, %for.body ], [ -1, %for.inc ]
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit, %entry
  %index.0 = phi i32 [ -1, %entry ], [ %index.0.ph, %for.end.loopexit ]
  %cmp2 = icmp eq i32 %index.0, -1
  %sub = add nsw i32 %lengthCDF, -1
  %retval.0 = select i1 %cmp2, i32 %sub, i32 %index.0
  ret i32 %retval.0
}

; Function Attrs: norecurse nounwind readonly
define i32 @findIndexBin(double* nocapture readonly %CDF, i32 %beginIndex, i32 %endIndex, double %value) local_unnamed_addr #0 {
entry:
  %0 = icmp sgt i32 %endIndex, %beginIndex
  br i1 %0, label %while.body.lr.ph.preheader, label %return

while.body.lr.ph.preheader:                       ; preds = %entry
  br label %while.body.lr.ph

while.body.lr.ph:                                 ; preds = %while.body.lr.ph.preheader, %if.else28
  %endIndex.addr.0.ph65 = phi i32 [ %endIndex.addr.059, %if.else28 ], [ %endIndex, %while.body.lr.ph.preheader ]
  %beginIndex.addr.0.ph64 = phi i32 [ %add29, %if.else28 ], [ %beginIndex, %while.body.lr.ph.preheader ]
  br label %while.body

while.body:                                       ; preds = %while.body.lr.ph, %if.then26
  %endIndex.addr.059 = phi i32 [ %endIndex.addr.0.ph65, %while.body.lr.ph ], [ %sub27, %if.then26 ]
  %sub = sub nsw i32 %endIndex.addr.059, %beginIndex.addr.0.ph64
  %div = sdiv i32 %sub, 2
  %add = add nsw i32 %div, %beginIndex.addr.0.ph64
  %arrayidx = getelementptr inbounds double, double* %CDF, i32 %add
  %1 = load double, double* %arrayidx, align 8, !tbaa !2
  %cmp2 = fcmp ult double %1, %value
  br i1 %cmp2, label %if.end23, label %if.then3

if.then3:                                         ; preds = %while.body
  %cmp4 = icmp eq i32 %add, 0
  br i1 %cmp4, label %return.loopexit, label %if.else

if.else:                                          ; preds = %if.then3
  %sub6 = add nsw i32 %add, -1
  %arrayidx7 = getelementptr inbounds double, double* %CDF, i32 %sub6
  %2 = load double, double* %arrayidx7, align 8, !tbaa !2
  %cmp8 = fcmp olt double %2, %value
  br i1 %cmp8, label %return.loopexit, label %if.else10

if.else10:                                        ; preds = %if.else
  %cmp13 = fcmp oeq double %2, %value
  br i1 %cmp13, label %while.cond15.preheader, label %if.end23

while.cond15.preheader:                           ; preds = %if.else10
  %cmp1786 = fcmp oeq double %1, %value
  %cmp1887 = icmp sgt i32 %add, -1
  %3 = and i1 %cmp1887, %cmp1786
  br i1 %3, label %while.cond15.while.cond15_crit_edge.preheader, label %while.end

while.cond15.while.cond15_crit_edge.preheader:    ; preds = %while.cond15.preheader
  br label %while.cond15.while.cond15_crit_edge

while.cond15.while.cond15_crit_edge:              ; preds = %while.cond15.while.cond15_crit_edge.preheader, %while.cond15.while.cond15_crit_edge
  %dec89.in = phi i32 [ %dec89, %while.cond15.while.cond15_crit_edge ], [ %add, %while.cond15.while.cond15_crit_edge.preheader ]
  %dec89 = add nsw i32 %dec89.in, -1
  %arrayidx16.phi.trans.insert = getelementptr inbounds double, double* %CDF, i32 %dec89
  %.pre = load double, double* %arrayidx16.phi.trans.insert, align 8, !tbaa !2
  %cmp17 = fcmp oeq double %.pre, %value
  %cmp18 = icmp sgt i32 %dec89.in, 0
  %4 = and i1 %cmp18, %cmp17
  br i1 %4, label %while.cond15.while.cond15_crit_edge, label %while.end.loopexit

while.end.loopexit:                               ; preds = %while.cond15.while.cond15_crit_edge
  br label %while.end

while.end:                                        ; preds = %while.end.loopexit, %while.cond15.preheader
  %middleIndex.0.lcssa = phi i32 [ %add, %while.cond15.preheader ], [ %dec89, %while.end.loopexit ]
  %inc = add nsw i32 %middleIndex.0.lcssa, 1
  br label %return

if.end23:                                         ; preds = %while.body, %if.else10
  %cmp25 = fcmp ogt double %1, %value
  br i1 %cmp25, label %if.then26, label %if.else28

if.then26:                                        ; preds = %if.end23
  %sub27 = add nsw i32 %add, -1
  %cmp1 = icmp sgt i32 %sub27, %beginIndex.addr.0.ph64
  br i1 %cmp1, label %while.body, label %return.loopexit

if.else28:                                        ; preds = %if.end23
  %add29 = add nsw i32 %add, 1
  %cmp158 = icmp sgt i32 %endIndex.addr.059, %add29
  br i1 %cmp158, label %while.body.lr.ph, label %return.loopexit90

return.loopexit:                                  ; preds = %if.then3, %if.else, %if.then26
  %retval.1.ph = phi i32 [ -1, %if.then26 ], [ %add, %if.else ], [ 0, %if.then3 ]
  br label %return

return.loopexit90:                                ; preds = %if.else28
  br label %return

return:                                           ; preds = %return.loopexit90, %return.loopexit, %entry, %while.end
  %retval.1 = phi i32 [ -1, %entry ], [ %inc, %while.end ], [ %retval.1.ph, %return.loopexit ], [ -1, %return.loopexit90 ]
  ret i32 %retval.1
}

; Function Attrs: noinline nounwind
define void @particle_kernel(double addrspace(1)* nocapture readonly %arrayX, double addrspace(1)* nocapture readonly %arrayY, double addrspace(1)* nocapture readonly %CDF, double addrspace(1)* nocapture readonly %u, double addrspace(1)* nocapture %xj, double addrspace(1)* nocapture %yj, i32 %Nparticles) local_unnamed_addr #1 !kernel_arg_addr_space !6 !kernel_arg_access_qual !7 !kernel_arg_type !8 !kernel_arg_base_type !8 !kernel_arg_type_qual !9 {
entry:
  %call = tail call i32 @get_global_id(i32 0) #3
  %cmp = icmp slt i32 %call, %Nparticles
  br i1 %cmp, label %for.cond.preheader, label %if.end12

for.cond.preheader:                               ; preds = %entry
  %cmp125 = icmp sgt i32 %Nparticles, 0
  br i1 %cmp125, label %for.body.lr.ph, label %for.end

for.body.lr.ph:                                   ; preds = %for.cond.preheader
  %arrayidx2 = getelementptr inbounds double, double addrspace(1)* %u, i32 %call
  %0 = load double, double addrspace(1)* %arrayidx2, align 8, !tbaa !2
  br label %for.body

for.body:                                         ; preds = %for.body.lr.ph, %for.inc
  %x.026 = phi i32 [ 0, %for.body.lr.ph ], [ %inc, %for.inc ]
  %arrayidx = getelementptr inbounds double, double addrspace(1)* %CDF, i32 %x.026
  %1 = load double, double addrspace(1)* %arrayidx, align 8, !tbaa !2
  %cmp3 = fcmp ult double %1, %0
  br i1 %cmp3, label %for.inc, label %for.end.loopexit

for.inc:                                          ; preds = %for.body
  %inc = add nuw nsw i32 %x.026, 1
  %cmp1 = icmp slt i32 %inc, %Nparticles
  br i1 %cmp1, label %for.body, label %for.end.loopexit

for.end.loopexit:                                 ; preds = %for.body, %for.inc
  %index.0.ph = phi i32 [ %x.026, %for.body ], [ -1, %for.inc ]
  br label %for.end

for.end:                                          ; preds = %for.end.loopexit, %for.cond.preheader
  %index.0 = phi i32 [ -1, %for.cond.preheader ], [ %index.0.ph, %for.end.loopexit ]
  %cmp5 = icmp eq i32 %index.0, -1
  %sub = add nsw i32 %Nparticles, -1
  %sub.index.0 = select i1 %cmp5, i32 %sub, i32 %index.0
  %arrayidx8 = getelementptr inbounds double, double addrspace(1)* %arrayX, i32 %sub.index.0
  %2 = bitcast double addrspace(1)* %arrayidx8 to i64 addrspace(1)*
  %3 = load i64, i64 addrspace(1)* %2, align 8, !tbaa !2
  %arrayidx9 = getelementptr inbounds double, double addrspace(1)* %xj, i32 %call
  %4 = bitcast double addrspace(1)* %arrayidx9 to i64 addrspace(1)*
  store i64 %3, i64 addrspace(1)* %4, align 8, !tbaa !2
  %arrayidx10 = getelementptr inbounds double, double addrspace(1)* %arrayY, i32 %sub.index.0
  %5 = bitcast double addrspace(1)* %arrayidx10 to i64 addrspace(1)*
  %6 = load i64, i64 addrspace(1)* %5, align 8, !tbaa !2
  %arrayidx11 = getelementptr inbounds double, double addrspace(1)* %yj, i32 %call
  %7 = bitcast double addrspace(1)* %arrayidx11 to i64 addrspace(1)*
  store i64 %6, i64 addrspace(1)* %7, align 8, !tbaa !2
  br label %if.end12

if.end12:                                         ; preds = %for.end, %entry
  ret void
}

declare i32 @get_global_id(i32) local_unnamed_addr #2

attributes #0 = { norecurse nounwind readonly "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (double addrspace(1)*, double addrspace(1)*, double addrspace(1)*, double addrspace(1)*, double addrspace(1)*, double addrspace(1)*, i32)* @particle_kernel, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{!3, !3, i64 0}
!3 = !{!"double", !4, i64 0}
!4 = !{!"omnipotent char", !5, i64 0}
!5 = !{!"Simple C/C++ TBAA"}
!6 = !{i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 0}
!7 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!8 = !{!"double*", !"double*", !"double*", !"double*", !"double*", !"double*", !"int"}
!9 = !{!"", !"", !"", !"", !"", !"", !""}
