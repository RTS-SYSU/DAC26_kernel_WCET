; ModuleID = 'bench_cl/nw/nw.cl'
source_filename = "bench_cl/nw/nw.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: norecurse nounwind readnone
define i32 @maximum(i32 %a, i32 %b, i32 %c) local_unnamed_addr #0 {
entry:
  %cmp = icmp sgt i32 %a, %b
  %a.b = select i1 %cmp, i32 %a, i32 %b
  %cmp1 = icmp sgt i32 %a.b, %c
  %retval.0 = select i1 %cmp1, i32 %a.b, i32 %c
  ret i32 %retval.0
}

; Function Attrs: noinline nounwind
define void @nw_kernel1(i32 addrspace(1)* nocapture readonly %reference_d, i32 addrspace(1)* nocapture %input_itemsets_d, i32 addrspace(1)* nocapture readnone %output_itemsets_d, i32 addrspace(3)* nocapture %input_itemsets_l, i32 addrspace(3)* nocapture %reference_l, i32 %cols, i32 %penalty, i32 %blk, i32 %block_width, i32 %worksize, i32 %offset_r, i32 %offset_c) local_unnamed_addr #1 !kernel_arg_addr_space !3 !kernel_arg_access_qual !4 !kernel_arg_type !5 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_group_id(i32 0) #3
  %call1 = tail call i32 @get_local_id(i32 0) #3
  %sub = add i32 %blk, 67108863
  %sub2 = sub i32 %sub, %call
  %mul4 = shl i32 %sub2, 6
  %mul6 = shl nsw i32 %call, 6
  %tmp = add i32 %mul4, %offset_r
  %tmp248 = mul i32 %tmp, %cols
  %add5 = add i32 %mul6, %offset_c
  %add7 = add i32 %add5, %tmp248
  %add8 = add nsw i32 %add7, %call1
  %add9 = add nsw i32 %cols, 1
  %add10 = add nsw i32 %add9, %add8
  %add17 = add nsw i32 %add8, 1
  %cmp = icmp eq i32 %call1, 0
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %arrayidx = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add8
  %0 = load i32, i32 addrspace(1)* %arrayidx, align 4, !tbaa !7
  store i32 %0, i32 addrspace(3)* %input_itemsets_l, align 4, !tbaa !7
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  tail call void @barrier(i32 1) #3
  br label %for.body

for.cond.cleanup:                                 ; preds = %for.body
  tail call void @barrier(i32 1) #3
  %mul40 = mul nsw i32 %call1, %cols
  %add23 = add i32 %mul40, %cols
  %add41 = add i32 %add23, %add7
  %arrayidx42 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add41
  %1 = load i32, i32 addrspace(1)* %arrayidx42, align 4, !tbaa !7
  %add43 = add nsw i32 %call1, 1
  %mul44 = mul nsw i32 %add43, 65
  %arrayidx46 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %mul44
  store i32 %1, i32 addrspace(3)* %arrayidx46, align 4, !tbaa !7
  tail call void @barrier(i32 1) #3
  %arrayidx47 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add17
  %2 = load i32, i32 addrspace(1)* %arrayidx47, align 4, !tbaa !7
  %arrayidx50 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add43
  store i32 %2, i32 addrspace(3)* %arrayidx50, align 4, !tbaa !7
  tail call void @barrier(i32 1) #3
  br label %for.body54

for.body:                                         ; preds = %for.body, %if.end
  %ty.0252 = phi i32 [ 0, %if.end ], [ %inc.1, %for.body ]
  %mul34 = mul nsw i32 %ty.0252, %cols
  %add35 = add nsw i32 %mul34, %add10
  %arrayidx36 = getelementptr inbounds i32, i32 addrspace(1)* %reference_d, i32 %add35
  %3 = load i32, i32 addrspace(1)* %arrayidx36, align 4, !tbaa !7
  %mul37 = shl i32 %ty.0252, 6
  %add38 = add nsw i32 %mul37, %call1
  %arrayidx39 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add38
  store i32 %3, i32 addrspace(3)* %arrayidx39, align 4, !tbaa !7
  %inc = or i32 %ty.0252, 1
  %mul34.1 = mul nsw i32 %inc, %cols
  %add35.1 = add nsw i32 %mul34.1, %add10
  %arrayidx36.1 = getelementptr inbounds i32, i32 addrspace(1)* %reference_d, i32 %add35.1
  %4 = load i32, i32 addrspace(1)* %arrayidx36.1, align 4, !tbaa !7
  %mul37.1 = shl i32 %inc, 6
  %add38.1 = add nsw i32 %mul37.1, %call1
  %arrayidx39.1 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add38.1
  store i32 %4, i32 addrspace(3)* %arrayidx39.1, align 4, !tbaa !7
  %inc.1 = add nsw i32 %ty.0252, 2
  %exitcond254.1 = icmp eq i32 %inc.1, 64
  br i1 %exitcond254.1, label %for.cond.cleanup, label %for.body

for.cond.cleanup53:                               ; preds = %if.end85
  tail call void @barrier(i32 1) #3
  %add97 = add nsw i32 %call1, 64
  %sub100 = sub nsw i32 64, %call1
  %sub102 = add nsw i32 %sub100, -1
  %mul103 = mul nsw i32 %sub102, 65
  %mul108 = shl i32 %sub102, 6
  %mul113 = mul nsw i32 %sub100, 65
  br label %for.body93

for.body54:                                       ; preds = %if.end85, %for.cond.cleanup
  %m.0251 = phi i32 [ 0, %for.cond.cleanup ], [ %inc87, %if.end85 ]
  %cmp55 = icmp slt i32 %m.0251, %call1
  br i1 %cmp55, label %if.end85, label %if.then56

if.then56:                                        ; preds = %for.body54
  %sub58 = sub nsw i32 %m.0251, %call1
  %mul62 = mul i32 %sub58, 65
  %add63 = add nsw i32 %mul62, %call1
  %arrayidx64 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add63
  %5 = load i32, i32 addrspace(3)* %arrayidx64, align 4, !tbaa !7
  %mul67 = shl i32 %sub58, 6
  %add68 = add nsw i32 %mul67, %call1
  %arrayidx69 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add68
  %6 = load i32, i32 addrspace(3)* %arrayidx69, align 4, !tbaa !7
  %add70 = add nsw i32 %6, %5
  %mul72 = add i32 %mul62, 65
  %add73 = add nsw i32 %mul72, %call1
  %arrayidx74 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add73
  %7 = load i32, i32 addrspace(3)* %arrayidx74, align 4, !tbaa !7
  %sub75 = sub nsw i32 %7, %penalty
  %add78 = add nsw i32 %mul62, %add43
  %arrayidx79 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add78
  %8 = load i32, i32 addrspace(3)* %arrayidx79, align 4, !tbaa !7
  %sub80 = sub nsw i32 %8, %penalty
  %cmp.i = icmp sgt i32 %add70, %sub75
  %a.b.i = select i1 %cmp.i, i32 %add70, i32 %sub75
  %cmp1.i = icmp sgt i32 %a.b.i, %sub80
  %retval.0.i = select i1 %cmp1.i, i32 %a.b.i, i32 %sub80
  %add83 = add nsw i32 %mul72, %add43
  %arrayidx84 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add83
  store i32 %retval.0.i, i32 addrspace(3)* %arrayidx84, align 4, !tbaa !7
  br label %if.end85

if.end85:                                         ; preds = %for.body54, %if.then56
  tail call void @barrier(i32 1) #3
  %inc87 = add nuw nsw i32 %m.0251, 1
  %exitcond253 = icmp eq i32 %inc87, 64
  br i1 %exitcond253, label %for.cond.cleanup53, label %for.body54

for.body93:                                       ; preds = %for.cond.cleanup53, %if.end126
  %m89.0250 = phi i32 [ 62, %for.cond.cleanup53 ], [ %dec, %if.end126 ]
  %cmp94 = icmp sgt i32 %call1, %m89.0250
  br i1 %cmp94, label %if.end126, label %if.then95

if.then95:                                        ; preds = %for.body93
  %sub98 = sub i32 %add97, %m89.0250
  %sub101 = add nsw i32 %sub98, -1
  %add104 = add nsw i32 %sub101, %mul103
  %arrayidx105 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add104
  %9 = load i32, i32 addrspace(3)* %arrayidx105, align 4, !tbaa !7
  %add109 = add nsw i32 %sub101, %mul108
  %arrayidx110 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add109
  %10 = load i32, i32 addrspace(3)* %arrayidx110, align 4, !tbaa !7
  %add111 = add nsw i32 %10, %9
  %add114 = add nsw i32 %sub101, %mul113
  %arrayidx115 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add114
  %11 = load i32, i32 addrspace(3)* %arrayidx115, align 4, !tbaa !7
  %sub116 = sub nsw i32 %11, %penalty
  %add119 = add nsw i32 %sub98, %mul103
  %arrayidx120 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add119
  %12 = load i32, i32 addrspace(3)* %arrayidx120, align 4, !tbaa !7
  %sub121 = sub nsw i32 %12, %penalty
  %cmp.i244 = icmp sgt i32 %add111, %sub116
  %a.b.i245 = select i1 %cmp.i244, i32 %add111, i32 %sub116
  %cmp1.i246 = icmp sgt i32 %a.b.i245, %sub121
  %retval.0.i247 = select i1 %cmp1.i246, i32 %a.b.i245, i32 %sub121
  %add124 = add nsw i32 %sub98, %mul113
  %arrayidx125 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add124
  store i32 %retval.0.i247, i32 addrspace(3)* %arrayidx125, align 4, !tbaa !7
  br label %if.end126

if.end126:                                        ; preds = %for.body93, %if.then95
  tail call void @barrier(i32 1) #3
  %dec = add nsw i32 %m89.0250, -1
  %cmp91 = icmp sgt i32 %m89.0250, 0
  br i1 %cmp91, label %for.body93, label %for.body133.preheader

for.body133.preheader:                            ; preds = %if.end126
  br label %for.body133

for.cond.cleanup132:                              ; preds = %for.body133
  ret void

for.body133:                                      ; preds = %for.body133, %for.body133.preheader
  %ty129.0249 = phi i32 [ 0, %for.body133.preheader ], [ %add135.1, %for.body133 ]
  %add135 = or i32 %ty129.0249, 1
  %mul136 = mul nuw nsw i32 %add135, 65
  %add137 = add nsw i32 %mul136, %add43
  %arrayidx138 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add137
  %13 = load i32, i32 addrspace(3)* %arrayidx138, align 4, !tbaa !7
  %mul139 = mul nsw i32 %ty129.0249, %cols
  %add140 = add nsw i32 %mul139, %add10
  %arrayidx141 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add140
  store i32 %13, i32 addrspace(1)* %arrayidx141, align 4, !tbaa !7
  %add135.1 = add nsw i32 %ty129.0249, 2
  %mul136.1 = mul nuw nsw i32 %add135.1, 65
  %add137.1 = add nsw i32 %mul136.1, %add43
  %arrayidx138.1 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add137.1
  %14 = load i32, i32 addrspace(3)* %arrayidx138.1, align 4, !tbaa !7
  %mul139.1 = mul nsw i32 %add135, %cols
  %add140.1 = add nsw i32 %mul139.1, %add10
  %arrayidx141.1 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add140.1
  store i32 %14, i32 addrspace(1)* %arrayidx141.1, align 4, !tbaa !7
  %exitcond.1 = icmp eq i32 %add135.1, 64
  br i1 %exitcond.1, label %for.cond.cleanup132, label %for.body133
}

declare i32 @get_group_id(i32) local_unnamed_addr #2

declare i32 @get_local_id(i32) local_unnamed_addr #2

declare void @barrier(i32) local_unnamed_addr #2

; Function Attrs: noinline nounwind
define void @nw_kernel2(i32 addrspace(1)* nocapture readonly %reference_d, i32 addrspace(1)* nocapture %input_itemsets_d, i32 addrspace(1)* nocapture readnone %output_itemsets_d, i32 addrspace(3)* nocapture %input_itemsets_l, i32 addrspace(3)* nocapture %reference_l, i32 %cols, i32 %penalty, i32 %blk, i32 %block_width, i32 %worksize, i32 %offset_r, i32 %offset_c) local_unnamed_addr #1 !kernel_arg_addr_space !3 !kernel_arg_access_qual !4 !kernel_arg_type !5 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_group_id(i32 0) #3
  %call1 = tail call i32 @get_local_id(i32 0) #3
  %add2 = sub i32 %block_width, %blk
  %sub = add i32 %add2, %call
  %sub3 = add i32 %block_width, 67108863
  %sub4 = sub i32 %sub3, %call
  %mul6 = shl i32 %sub4, 6
  %mul8 = shl nsw i32 %sub, 6
  %tmp = add i32 %mul6, %offset_r
  %tmp249 = mul i32 %tmp, %cols
  %add7 = add i32 %mul8, %offset_c
  %add9 = add i32 %add7, %tmp249
  %add10 = add nsw i32 %add9, %call1
  %add11 = add nsw i32 %cols, 1
  %add12 = add nsw i32 %add11, %add10
  %add19 = add nsw i32 %add10, 1
  %cmp = icmp eq i32 %call1, 0
  br i1 %cmp, label %if.then, label %for.body.preheader

for.body.preheader:                               ; preds = %if.then, %entry
  br label %for.body

if.then:                                          ; preds = %entry
  %arrayidx = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add9
  %0 = load i32, i32 addrspace(1)* %arrayidx, align 4, !tbaa !7
  store i32 %0, i32 addrspace(3)* %input_itemsets_l, align 4, !tbaa !7
  br label %for.body.preheader

for.cond.cleanup:                                 ; preds = %for.body
  tail call void @barrier(i32 1) #3
  %mul41 = mul nsw i32 %call1, %cols
  %add25 = add i32 %mul41, %cols
  %add42 = add i32 %add25, %add9
  %arrayidx43 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add42
  %1 = load i32, i32 addrspace(1)* %arrayidx43, align 4, !tbaa !7
  %add44 = add nsw i32 %call1, 1
  %mul45 = mul nsw i32 %add44, 65
  %arrayidx47 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %mul45
  store i32 %1, i32 addrspace(3)* %arrayidx47, align 4, !tbaa !7
  tail call void @barrier(i32 1) #3
  %arrayidx48 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add19
  %2 = load i32, i32 addrspace(1)* %arrayidx48, align 4, !tbaa !7
  %arrayidx51 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add44
  store i32 %2, i32 addrspace(3)* %arrayidx51, align 4, !tbaa !7
  tail call void @barrier(i32 1) #3
  br label %for.body55

for.body:                                         ; preds = %for.body, %for.body.preheader
  %ty.0253 = phi i32 [ 0, %for.body.preheader ], [ %inc.1, %for.body ]
  %mul35 = mul nsw i32 %ty.0253, %cols
  %add36 = add nsw i32 %mul35, %add12
  %arrayidx37 = getelementptr inbounds i32, i32 addrspace(1)* %reference_d, i32 %add36
  %3 = load i32, i32 addrspace(1)* %arrayidx37, align 4, !tbaa !7
  %mul38 = shl i32 %ty.0253, 6
  %add39 = add nsw i32 %mul38, %call1
  %arrayidx40 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add39
  store i32 %3, i32 addrspace(3)* %arrayidx40, align 4, !tbaa !7
  %inc = or i32 %ty.0253, 1
  %mul35.1 = mul nsw i32 %inc, %cols
  %add36.1 = add nsw i32 %mul35.1, %add12
  %arrayidx37.1 = getelementptr inbounds i32, i32 addrspace(1)* %reference_d, i32 %add36.1
  %4 = load i32, i32 addrspace(1)* %arrayidx37.1, align 4, !tbaa !7
  %mul38.1 = shl i32 %inc, 6
  %add39.1 = add nsw i32 %mul38.1, %call1
  %arrayidx40.1 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add39.1
  store i32 %4, i32 addrspace(3)* %arrayidx40.1, align 4, !tbaa !7
  %inc.1 = add nsw i32 %ty.0253, 2
  %exitcond255.1 = icmp eq i32 %inc.1, 64
  br i1 %exitcond255.1, label %for.cond.cleanup, label %for.body

for.cond91.preheader:                             ; preds = %if.end86
  %add98 = add nsw i32 %call1, 64
  %sub101 = sub nsw i32 64, %call1
  %sub103 = add nsw i32 %sub101, -1
  %mul104 = mul nsw i32 %sub103, 65
  %mul109 = shl i32 %sub103, 6
  %mul114 = mul nsw i32 %sub101, 65
  br label %for.body94

for.body55:                                       ; preds = %if.end86, %for.cond.cleanup
  %m.0252 = phi i32 [ 0, %for.cond.cleanup ], [ %inc88, %if.end86 ]
  %cmp56 = icmp slt i32 %m.0252, %call1
  br i1 %cmp56, label %if.end86, label %if.then57

if.then57:                                        ; preds = %for.body55
  %sub59 = sub nsw i32 %m.0252, %call1
  %mul63 = mul i32 %sub59, 65
  %add64 = add nsw i32 %mul63, %call1
  %arrayidx65 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add64
  %5 = load i32, i32 addrspace(3)* %arrayidx65, align 4, !tbaa !7
  %mul68 = shl i32 %sub59, 6
  %add69 = add nsw i32 %mul68, %call1
  %arrayidx70 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add69
  %6 = load i32, i32 addrspace(3)* %arrayidx70, align 4, !tbaa !7
  %add71 = add nsw i32 %6, %5
  %mul73 = add i32 %mul63, 65
  %add74 = add nsw i32 %mul73, %call1
  %arrayidx75 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add74
  %7 = load i32, i32 addrspace(3)* %arrayidx75, align 4, !tbaa !7
  %sub76 = sub nsw i32 %7, %penalty
  %add79 = add nsw i32 %mul63, %add44
  %arrayidx80 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add79
  %8 = load i32, i32 addrspace(3)* %arrayidx80, align 4, !tbaa !7
  %sub81 = sub nsw i32 %8, %penalty
  %cmp.i = icmp sgt i32 %add71, %sub76
  %a.b.i = select i1 %cmp.i, i32 %add71, i32 %sub76
  %cmp1.i = icmp sgt i32 %a.b.i, %sub81
  %retval.0.i = select i1 %cmp1.i, i32 %a.b.i, i32 %sub81
  %add84 = add nsw i32 %mul73, %add44
  %arrayidx85 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add84
  store i32 %retval.0.i, i32 addrspace(3)* %arrayidx85, align 4, !tbaa !7
  br label %if.end86

if.end86:                                         ; preds = %for.body55, %if.then57
  tail call void @barrier(i32 1) #3
  %inc88 = add nuw nsw i32 %m.0252, 1
  %exitcond254 = icmp eq i32 %inc88, 64
  br i1 %exitcond254, label %for.cond91.preheader, label %for.body55

for.body94:                                       ; preds = %for.cond91.preheader, %if.end127
  %m90.0251 = phi i32 [ 62, %for.cond91.preheader ], [ %dec, %if.end127 ]
  %cmp95 = icmp sgt i32 %call1, %m90.0251
  br i1 %cmp95, label %if.end127, label %if.then96

if.then96:                                        ; preds = %for.body94
  %sub99 = sub i32 %add98, %m90.0251
  %sub102 = add nsw i32 %sub99, -1
  %add105 = add nsw i32 %sub102, %mul104
  %arrayidx106 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add105
  %9 = load i32, i32 addrspace(3)* %arrayidx106, align 4, !tbaa !7
  %add110 = add nsw i32 %sub102, %mul109
  %arrayidx111 = getelementptr inbounds i32, i32 addrspace(3)* %reference_l, i32 %add110
  %10 = load i32, i32 addrspace(3)* %arrayidx111, align 4, !tbaa !7
  %add112 = add nsw i32 %10, %9
  %add115 = add nsw i32 %sub102, %mul114
  %arrayidx116 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add115
  %11 = load i32, i32 addrspace(3)* %arrayidx116, align 4, !tbaa !7
  %sub117 = sub nsw i32 %11, %penalty
  %add120 = add nsw i32 %sub99, %mul104
  %arrayidx121 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add120
  %12 = load i32, i32 addrspace(3)* %arrayidx121, align 4, !tbaa !7
  %sub122 = sub nsw i32 %12, %penalty
  %cmp.i245 = icmp sgt i32 %add112, %sub117
  %a.b.i246 = select i1 %cmp.i245, i32 %add112, i32 %sub117
  %cmp1.i247 = icmp sgt i32 %a.b.i246, %sub122
  %retval.0.i248 = select i1 %cmp1.i247, i32 %a.b.i246, i32 %sub122
  %add125 = add nsw i32 %sub99, %mul114
  %arrayidx126 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add125
  store i32 %retval.0.i248, i32 addrspace(3)* %arrayidx126, align 4, !tbaa !7
  br label %if.end127

if.end127:                                        ; preds = %for.body94, %if.then96
  tail call void @barrier(i32 1) #3
  %dec = add nsw i32 %m90.0251, -1
  %cmp92 = icmp sgt i32 %m90.0251, 0
  br i1 %cmp92, label %for.body94, label %for.body134.preheader

for.body134.preheader:                            ; preds = %if.end127
  br label %for.body134

for.cond.cleanup133:                              ; preds = %for.body134
  ret void

for.body134:                                      ; preds = %for.body134, %for.body134.preheader
  %ty130.0250 = phi i32 [ 0, %for.body134.preheader ], [ %add136.1, %for.body134 ]
  %add136 = or i32 %ty130.0250, 1
  %mul137 = mul nuw nsw i32 %add136, 65
  %add138 = add nsw i32 %mul137, %add44
  %arrayidx139 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add138
  %13 = load i32, i32 addrspace(3)* %arrayidx139, align 4, !tbaa !7
  %mul140 = mul nsw i32 %ty130.0250, %cols
  %add141 = add nsw i32 %mul140, %add12
  %arrayidx142 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add141
  store i32 %13, i32 addrspace(1)* %arrayidx142, align 4, !tbaa !7
  %add136.1 = add nsw i32 %ty130.0250, 2
  %mul137.1 = mul nuw nsw i32 %add136.1, 65
  %add138.1 = add nsw i32 %mul137.1, %add44
  %arrayidx139.1 = getelementptr inbounds i32, i32 addrspace(3)* %input_itemsets_l, i32 %add138.1
  %14 = load i32, i32 addrspace(3)* %arrayidx139.1, align 4, !tbaa !7
  %mul140.1 = mul nsw i32 %add136, %cols
  %add141.1 = add nsw i32 %mul140.1, %add12
  %arrayidx142.1 = getelementptr inbounds i32, i32 addrspace(1)* %input_itemsets_d, i32 %add141.1
  store i32 %14, i32 addrspace(1)* %arrayidx142.1, align 4, !tbaa !7
  %exitcond.1 = icmp eq i32 %add136.1, 64
  br i1 %exitcond.1, label %for.cond.cleanup133, label %for.body134
}

attributes #0 = { norecurse nounwind readnone "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{void (i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(3)*, i32 addrspace(3)*, i32, i32, i32, i32, i32, i32, i32)* @nw_kernel1, !"kernel", i32 1}
!1 = !{void (i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(1)*, i32 addrspace(3)*, i32 addrspace(3)*, i32, i32, i32, i32, i32, i32, i32)* @nw_kernel2, !"kernel", i32 1}
!2 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!3 = !{i32 1, i32 1, i32 1, i32 3, i32 3, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0}
!4 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!5 = !{!"int*", !"int*", !"int*", !"int*", !"int*", !"int", !"int", !"int", !"int", !"int", !"int", !"int"}
!6 = !{!"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !"", !""}
!7 = !{!8, !8, i64 0}
!8 = !{!"int", !9, i64 0}
!9 = !{!"omnipotent char", !10, i64 0}
!10 = !{!"Simple C/C++ TBAA"}
