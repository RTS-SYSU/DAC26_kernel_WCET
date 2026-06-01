; ModuleID = 'bench_cl/hotspot/hotspot_kernel.cl'
source_filename = "bench_cl/hotspot/hotspot_kernel.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

@hotspot.temp_on_cuda = internal unnamed_addr addrspace(3) global [32 x [32 x float]] undef, align 4
@hotspot.power_on_cuda = internal unnamed_addr addrspace(3) global [32 x [32 x float]] undef, align 4
@hotspot.temp_t = internal unnamed_addr addrspace(3) global [32 x [32 x float]] undef, align 4

; Function Attrs: noinline nounwind
define void @hotspot(i32 %iteration, float addrspace(1)* nocapture readonly %power, float addrspace(1)* nocapture readonly %temp_src, float addrspace(1)* nocapture %temp_dst, i32 %grid_cols, i32 %grid_rows, i32 %border_cols, i32 %border_rows, float %Cap, float %Rx, float %Ry, float %Rz, float %step) local_unnamed_addr #0 !kernel_arg_addr_space !2 !kernel_arg_access_qual !3 !kernel_arg_type !4 !kernel_arg_base_type !4 !kernel_arg_type_qual !5 {
entry:
  %call = tail call i32 @get_group_id(i32 0) #3
  %call1 = tail call i32 @get_group_id(i32 1) #3
  %call2 = tail call i32 @get_local_id(i32 0) #3
  %call3 = tail call i32 @get_local_id(i32 1) #3
  %div = fdiv float %step, %Cap, !fpmath !6
  %div4 = fdiv float 1.000000e+00, %Rx, !fpmath !6
  %div5 = fdiv float 1.000000e+00, %Ry, !fpmath !6
  %div6 = fdiv float 1.000000e+00, %Rz, !fpmath !6
  %mul = shl nsw i32 %iteration, 1
  %sub = sub nsw i32 32, %mul
  %mul9 = mul nsw i32 %call1, %sub
  %sub10 = sub nsw i32 %mul9, %border_rows
  %mul11 = mul nsw i32 %call, %sub
  %sub12 = sub nsw i32 %mul11, %border_cols
  %sub13 = add nsw i32 %sub10, 31
  %sub15 = add nsw i32 %sub12, 31
  %add16 = add nsw i32 %sub10, %call3
  %add17 = add nsw i32 %sub12, %call2
  %mul18 = mul nsw i32 %add16, %grid_cols
  %add19 = add nsw i32 %mul18, %add17
  %cmp = icmp sgt i32 %add16, -1
  br i1 %cmp, label %land.lhs.true, label %if.end

land.lhs.true:                                    ; preds = %entry
  %cmp21 = icmp slt i32 %add16, %grid_rows
  %cmp23 = icmp sgt i32 %add17, -1
  %or.cond = and i1 %cmp23, %cmp21
  %cmp26 = icmp slt i32 %add17, %grid_cols
  %or.cond267 = and i1 %cmp26, %or.cond
  br i1 %or.cond267, label %if.then, label %if.end

if.then:                                          ; preds = %land.lhs.true
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %temp_src, i32 %add19
  %0 = bitcast float addrspace(1)* %arrayidx to i32 addrspace(1)*
  %1 = load i32, i32 addrspace(1)* %0, align 4, !tbaa !7
  %arrayidx28 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %call3, i32 %call2
  %2 = bitcast float addrspace(3)* %arrayidx28 to i32 addrspace(3)*
  store i32 %1, i32 addrspace(3)* %2, align 4, !tbaa !7
  %arrayidx29 = getelementptr inbounds float, float addrspace(1)* %power, i32 %add19
  %3 = bitcast float addrspace(1)* %arrayidx29 to i32 addrspace(1)*
  %4 = load i32, i32 addrspace(1)* %3, align 4, !tbaa !7
  %arrayidx31 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.power_on_cuda, i32 0, i32 %call3, i32 %call2
  %5 = bitcast float addrspace(3)* %arrayidx31 to i32 addrspace(3)*
  store i32 %4, i32 addrspace(3)* %5, align 4, !tbaa !7
  br label %if.end

if.end:                                           ; preds = %if.then, %land.lhs.true, %entry
  tail call void @barrier(i32 1) #3
  %cmp32 = icmp slt i32 %sub10, 0
  %sub33 = sub nsw i32 0, %sub10
  %cond = select i1 %cmp32, i32 %sub33, i32 0
  %cmp35 = icmp slt i32 %sub13, %grid_rows
  %sub13.neg = sub i32 -31, %sub10
  %sub37266 = add i32 %grid_rows, 30
  %sub39 = add i32 %sub37266, %sub13.neg
  %cond42 = select i1 %cmp35, i32 31, i32 %sub39
  %cmp43 = icmp slt i32 %sub12, 0
  %sub45 = sub nsw i32 0, %sub12
  %cond48 = select i1 %cmp43, i32 %sub45, i32 0
  %cmp50 = icmp slt i32 %sub15, %grid_cols
  %sub15.neg = sub i32 -31, %sub12
  %sub52265 = add i32 %grid_cols, 30
  %sub54 = add i32 %sub52265, %sub15.neg
  %cond57 = select i1 %cmp50, i32 31, i32 %sub54
  %sub58 = add nsw i32 %call3, -1
  %add59 = add nsw i32 %call3, 1
  %sub60 = add nsw i32 %call2, -1
  %add61 = add nsw i32 %call2, 1
  %cmp82279 = icmp sgt i32 %iteration, 0
  br i1 %cmp82279, label %for.body.lr.ph, label %cleanup.if.then146_crit_edge

for.body.lr.ph:                                   ; preds = %if.end
  %cmp77 = icmp sgt i32 %add61, %cond57
  %cond81 = select i1 %cmp77, i32 %cond57, i32 %add61
  %cmp72 = icmp slt i32 %sub60, %cond48
  %cond76 = select i1 %cmp72, i32 %cond48, i32 %sub60
  %cmp67 = icmp sgt i32 %add59, %cond42
  %cond71 = select i1 %cmp67, i32 %cond42, i32 %add59
  %cmp62 = icmp slt i32 %sub58, %cond
  %cond66 = select i1 %cmp62, i32 %cond, i32 %sub58
  %cmp97 = icmp slt i32 %call2, %cond48
  %cmp99 = icmp sgt i32 %call2, %cond57
  %cmp103 = icmp sgt i32 %call3, %cond42
  %arrayidx106 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %call3, i32 %call2
  %arrayidx108 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.power_on_cuda, i32 0, i32 %call3, i32 %call2
  %arrayidx110 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %cond71, i32 %call2
  %arrayidx112 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %cond66, i32 %call2
  %arrayidx119 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %call3, i32 %cond81
  %arrayidx121 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_on_cuda, i32 0, i32 %call3, i32 %cond76
  %arrayidx133 = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_t, i32 0, i32 %call3, i32 %call2
  %sub135 = add nsw i32 %iteration, -1
  %6 = bitcast float addrspace(3)* %arrayidx133 to i32 addrspace(3)*
  %7 = bitcast float addrspace(3)* %arrayidx106 to i32 addrspace(3)*
  br i1 %cmp103, label %for.body.us.preheader, label %for.body.lr.ph.split

for.body.us.preheader:                            ; preds = %for.body.lr.ph
  br label %for.body.us

for.body.us:                                      ; preds = %for.body.us.preheader, %if.end144.us
  %i.0280.us = phi i32 [ %add83.us, %if.end144.us ], [ 0, %for.body.us.preheader ]
  %add83.us = add nuw nsw i32 %i.0280.us, 1
  tail call void @barrier(i32 1) #3
  %cmp136.us = icmp eq i32 %i.0280.us, %sub135
  br i1 %cmp136.us, label %if.end150.loopexit, label %if.end144.us

if.end144.us:                                     ; preds = %for.body.us
  tail call void @barrier(i32 1) #3
  %cmp82.us = icmp slt i32 %add83.us, %iteration
  br i1 %cmp82.us, label %for.body.us, label %if.end150.loopexit

for.body.lr.ph.split:                             ; preds = %for.body.lr.ph
  %cmp101 = icmp slt i32 %call3, %cond
  br i1 %cmp101, label %for.body.us281.preheader, label %for.body.preheader

for.body.preheader:                               ; preds = %for.body.lr.ph.split
  br label %for.body

for.body.us281.preheader:                         ; preds = %for.body.lr.ph.split
  br label %for.body.us281

for.body.us281:                                   ; preds = %for.body.us281.preheader, %if.end144.us296
  %i.0280.us282 = phi i32 [ %add83.us283, %if.end144.us296 ], [ 0, %for.body.us281.preheader ]
  %add83.us283 = add nuw nsw i32 %i.0280.us282, 1
  tail call void @barrier(i32 1) #3
  %cmp136.us292 = icmp eq i32 %i.0280.us282, %sub135
  br i1 %cmp136.us292, label %if.end150.loopexit314, label %if.end144.us296

if.end144.us296:                                  ; preds = %for.body.us281
  tail call void @barrier(i32 1) #3
  %cmp82.us297 = icmp slt i32 %add83.us283, %iteration
  br i1 %cmp82.us297, label %for.body.us281, label %if.end150.loopexit314

for.body:                                         ; preds = %for.body.preheader, %if.end144
  %i.0280 = phi i32 [ %add83, %if.end144 ], [ 0, %for.body.preheader ]
  %add83 = add nuw nsw i32 %i.0280, 1
  %cmp84 = icmp sgt i32 %call2, %i.0280
  br i1 %cmp84, label %land.lhs.true85, label %if.end134

land.lhs.true85:                                  ; preds = %for.body
  %sub86 = sub nsw i32 32, %i.0280
  %sub87 = add nsw i32 %sub86, -2
  %notlhs = icmp sgt i32 %call2, %sub87
  %notrhs = icmp sle i32 %call3, %i.0280
  %or.cond268.not = or i1 %notrhs, %notlhs
  %cmp95 = icmp sgt i32 %call3, %sub87
  %or.cond269 = or i1 %cmp95, %or.cond268.not
  %or.cond270 = or i1 %cmp97, %or.cond269
  %or.cond271 = or i1 %cmp99, %or.cond270
  br i1 %or.cond271, label %if.end134, label %if.then104

if.then104:                                       ; preds = %land.lhs.true85
  %8 = load float, float addrspace(3)* %arrayidx106, align 4, !tbaa !7
  %9 = load float, float addrspace(3)* %arrayidx108, align 4, !tbaa !7
  %10 = load float, float addrspace(3)* %arrayidx110, align 4, !tbaa !7
  %11 = load float, float addrspace(3)* %arrayidx112, align 4, !tbaa !7
  %add113 = fadd float %10, %11
  %12 = tail call float @llvm.fmuladd.f32(float -2.000000e+00, float %8, float %add113)
  %13 = tail call float @llvm.fmuladd.f32(float %12, float %div5, float %9)
  %14 = load float, float addrspace(3)* %arrayidx119, align 4, !tbaa !7
  %15 = load float, float addrspace(3)* %arrayidx121, align 4, !tbaa !7
  %add122 = fadd float %14, %15
  %16 = tail call float @llvm.fmuladd.f32(float -2.000000e+00, float %8, float %add122)
  %17 = tail call float @llvm.fmuladd.f32(float %16, float %div4, float %13)
  %sub129 = fsub float 8.000000e+01, %8
  %18 = tail call float @llvm.fmuladd.f32(float %sub129, float %div6, float %17)
  %19 = tail call float @llvm.fmuladd.f32(float %div, float %18, float %8)
  store float %19, float addrspace(3)* %arrayidx133, align 4, !tbaa !7
  br label %if.end134

if.end134:                                        ; preds = %land.lhs.true85, %if.then104, %for.body
  %computed.1 = phi i1 [ false, %if.then104 ], [ true, %land.lhs.true85 ], [ true, %for.body ]
  tail call void @barrier(i32 1) #3
  %cmp136 = icmp eq i32 %i.0280, %sub135
  br i1 %cmp136, label %if.then137, label %if.end138

if.then137:                                       ; preds = %if.end134
  br i1 %computed.1, label %if.end150, label %if.then146

if.end138:                                        ; preds = %if.end134
  br i1 %computed.1, label %if.end144, label %if.then139

if.then139:                                       ; preds = %if.end138
  %20 = load i32, i32 addrspace(3)* %6, align 4, !tbaa !7
  store i32 %20, i32 addrspace(3)* %7, align 4, !tbaa !7
  br label %if.end144

if.end144:                                        ; preds = %if.end138, %if.then139
  tail call void @barrier(i32 1) #3
  %cmp82 = icmp slt i32 %add83, %iteration
  br i1 %cmp82, label %for.body, label %cleanup

cleanup:                                          ; preds = %if.end144
  br i1 %computed.1, label %if.end150, label %cleanup.if.then146_crit_edge

cleanup.if.then146_crit_edge:                     ; preds = %cleanup, %if.end
  %.pre = getelementptr inbounds [32 x [32 x float]], [32 x [32 x float]] addrspace(3)* @hotspot.temp_t, i32 0, i32 %call3, i32 %call2
  %.pre306 = bitcast float addrspace(3)* %.pre to i32 addrspace(3)*
  br label %if.then146

if.then146:                                       ; preds = %cleanup.if.then146_crit_edge, %if.then137
  %.pre-phi = phi i32 addrspace(3)* [ %.pre306, %cleanup.if.then146_crit_edge ], [ %6, %if.then137 ]
  %arrayidx149277 = getelementptr inbounds float, float addrspace(1)* %temp_dst, i32 %add19
  %21 = load i32, i32 addrspace(3)* %.pre-phi, align 4, !tbaa !7
  %22 = bitcast float addrspace(1)* %arrayidx149277 to i32 addrspace(1)*
  store i32 %21, i32 addrspace(1)* %22, align 4, !tbaa !7
  br label %if.end150

if.end150.loopexit:                               ; preds = %for.body.us, %if.end144.us
  br label %if.end150

if.end150.loopexit314:                            ; preds = %for.body.us281, %if.end144.us296
  br label %if.end150

if.end150:                                        ; preds = %if.end150.loopexit314, %if.end150.loopexit, %cleanup, %if.then137, %if.then146
  ret void
}

declare i32 @get_group_id(i32) local_unnamed_addr #1

declare i32 @get_local_id(i32) local_unnamed_addr #1

declare void @barrier(i32) local_unnamed_addr #1

; Function Attrs: nounwind readnone
declare float @llvm.fmuladd.f32(float, float, float) #2

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (i32, float addrspace(1)*, float addrspace(1)*, float addrspace(1)*, i32, i32, i32, i32, float, float, float, float, float)* @hotspot, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{i32 0, i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0}
!3 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!4 = !{!"int", !"float*", !"float*", !"float*", !"int", !"int", !"int", !"int", !"float", !"float", !"float", !"float", !"float"}
!5 = !{!"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !""}
!6 = !{float 2.500000e+00}
!7 = !{!8, !8, i64 0}
!8 = !{!"float", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
