; ModuleID = 'bench_cl/bfs/Kernels.cl'
source_filename = "bench_cl/bfs/Kernels.cl"
target datalayout = "e-p:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx"

%struct.Node = type { i32, i32 }

; Function Attrs: convergent nofree noinline norecurse nounwind memory(argmem: readwrite)
define dso_local spir_kernel void @BFS_1(ptr addrspace(1) nocapture noundef readonly align 4 %g_graph_nodes, ptr addrspace(1) nocapture noundef readonly align 4 %g_graph_edges, ptr addrspace(1) nocapture noundef align 1 %g_graph_mask, ptr addrspace(1) nocapture noundef writeonly align 1 %g_updating_graph_mask, ptr addrspace(1) nocapture noundef readonly align 1 %g_graph_visited, ptr addrspace(1) nocapture noundef align 4 %g_cost, i32 noundef %no_of_nodes) local_unnamed_addr #0 !kernel_arg_addr_space !6 !kernel_arg_access_qual !7 !kernel_arg_type !8 !kernel_arg_base_type !8 !kernel_arg_type_qual !9 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #3
  %cmp = icmp slt i32 %call, %no_of_nodes
  br i1 %cmp, label %land.lhs.true, label %if.end16

land.lhs.true:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, ptr addrspace(1) %g_graph_mask, i32 %call
  %0 = load i8, ptr addrspace(1) %arrayidx, align 1, !tbaa !10
  %tobool.not = icmp eq i8 %0, 0
  br i1 %tobool.not, label %if.end16, label %if.then

if.then:                                          ; preds = %land.lhs.true
  store i8 0, ptr addrspace(1) %arrayidx, align 1, !tbaa !10
  %arrayidx2 = getelementptr inbounds %struct.Node, ptr addrspace(1) %g_graph_nodes, i32 %call
  %no_of_edges = getelementptr inbounds %struct.Node, ptr addrspace(1) %g_graph_nodes, i32 %call, i32 1
  %1 = load i32, ptr addrspace(1) %no_of_edges, align 4, !tbaa !13
  %cmp632 = icmp sgt i32 %1, 0
  br i1 %cmp632, label %for.body.lr.ph, label %if.end16

for.body.lr.ph:                                   ; preds = %if.then
  %2 = load i32, ptr addrspace(1) %arrayidx2, align 4, !tbaa !16
  %arrayidx12 = getelementptr inbounds i32, ptr addrspace(1) %g_cost, i32 %call
  br label %for.body

for.body:                                         ; preds = %for.body.lr.ph, %if.end
  %3 = phi i32 [ %2, %for.body.lr.ph ], [ %8, %if.end ]
  %4 = phi i32 [ %1, %for.body.lr.ph ], [ %9, %if.end ]
  %i.033 = phi i32 [ %2, %for.body.lr.ph ], [ %inc, %if.end ]
  %arrayidx8 = getelementptr inbounds i32, ptr addrspace(1) %g_graph_edges, i32 %i.033
  %5 = load i32, ptr addrspace(1) %arrayidx8, align 4, !tbaa !17
  %arrayidx9 = getelementptr inbounds i8, ptr addrspace(1) %g_graph_visited, i32 %5
  %6 = load i8, ptr addrspace(1) %arrayidx9, align 1, !tbaa !10
  %tobool10.not = icmp eq i8 %6, 0
  br i1 %tobool10.not, label %if.then11, label %if.end

if.then11:                                        ; preds = %for.body
  %arrayidx15 = getelementptr inbounds i8, ptr addrspace(1) %g_updating_graph_mask, i32 %5
  %arrayidx14 = getelementptr inbounds i32, ptr addrspace(1) %g_cost, i32 %5
  %7 = load i32, ptr addrspace(1) %arrayidx12, align 4, !tbaa !17
  %add13 = add nsw i32 %7, 1
  store i32 %add13, ptr addrspace(1) %arrayidx14, align 4, !tbaa !17
  store i8 1, ptr addrspace(1) %arrayidx15, align 1, !tbaa !10
  %.pre = load i32, ptr addrspace(1) %no_of_edges, align 4, !tbaa !13
  %.pre34 = load i32, ptr addrspace(1) %arrayidx2, align 4, !tbaa !16
  br label %if.end

if.end:                                           ; preds = %if.then11, %for.body
  %8 = phi i32 [ %.pre34, %if.then11 ], [ %3, %for.body ]
  %9 = phi i32 [ %.pre, %if.then11 ], [ %4, %for.body ]
  %inc = add nsw i32 %i.033, 1
  %add = add nsw i32 %8, %9
  %cmp6 = icmp slt i32 %inc, %add
  br i1 %cmp6, label %for.body, label %if.end16

if.end16:                                         ; preds = %if.end, %if.then, %land.lhs.true, %entry
  ret void
}

; Function Attrs: convergent mustprogress nofree nounwind willreturn memory(none)
declare dso_local i32 @_Z13get_global_idj(i32 noundef) local_unnamed_addr #1

; Function Attrs: convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite)
define dso_local spir_kernel void @BFS_2(ptr addrspace(1) nocapture noundef writeonly align 1 %g_graph_mask, ptr addrspace(1) nocapture noundef align 1 %g_updating_graph_mask, ptr addrspace(1) nocapture noundef writeonly align 1 %g_graph_visited, ptr addrspace(1) nocapture noundef writeonly align 1 %g_over, i32 noundef %no_of_nodes) local_unnamed_addr #2 !kernel_arg_addr_space !18 !kernel_arg_access_qual !19 !kernel_arg_type !20 !kernel_arg_base_type !20 !kernel_arg_type_qual !21 {
entry:
  %call = tail call i32 @_Z13get_global_idj(i32 noundef 0) #3
  %cmp = icmp slt i32 %call, %no_of_nodes
  br i1 %cmp, label %land.lhs.true, label %if.end

land.lhs.true:                                    ; preds = %entry
  %arrayidx = getelementptr inbounds i8, ptr addrspace(1) %g_updating_graph_mask, i32 %call
  %0 = load i8, ptr addrspace(1) %arrayidx, align 1, !tbaa !10
  %tobool.not = icmp eq i8 %0, 0
  br i1 %tobool.not, label %if.end, label %if.then

if.then:                                          ; preds = %land.lhs.true
  %arrayidx2 = getelementptr inbounds i8, ptr addrspace(1) %g_graph_visited, i32 %call
  %arrayidx1 = getelementptr inbounds i8, ptr addrspace(1) %g_graph_mask, i32 %call
  store i8 1, ptr addrspace(1) %arrayidx1, align 1, !tbaa !10
  store i8 1, ptr addrspace(1) %arrayidx2, align 1, !tbaa !10
  store i8 1, ptr addrspace(1) %g_over, align 1, !tbaa !10
  store i8 0, ptr addrspace(1) %arrayidx, align 1, !tbaa !10
  br label %if.end

if.end:                                           ; preds = %if.then, %land.lhs.true, %entry
  ret void
}

attributes #0 = { convergent nofree noinline norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress nofree nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" }
attributes #2 = { convergent mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-features"="+ptx80,+sm_20" "uniform-work-group-size"="true" }
attributes #3 = { convergent nounwind willreturn memory(none) }

!nvvm.annotations = !{!0, !1}
!llvm.module.flags = !{!2, !3}
!opencl.ocl.version = !{!4}
!llvm.ident = !{!5}

!0 = !{ptr @BFS_1, !"kernel", i32 1}
!1 = !{ptr @BFS_2, !"kernel", i32 1}
!2 = !{i32 1, !"wchar_size", i32 4}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{i32 1, i32 2}
!5 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!6 = !{i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 0}
!7 = !{!"none", !"none", !"none", !"none", !"none", !"none", !"none"}
!8 = !{!"Node*", !"int*", !"char*", !"char*", !"char*", !"int*", !"int"}
!9 = !{!"const", !"const", !"", !"", !"", !"", !""}
!10 = !{!11, !11, i64 0}
!11 = !{!"omnipotent char", !12, i64 0}
!12 = !{!"Simple C/C++ TBAA"}
!13 = !{!14, !15, i64 4}
!14 = !{!"", !15, i64 0, !15, i64 4}
!15 = !{!"int", !11, i64 0}
!16 = !{!14, !15, i64 0}
!17 = !{!15, !15, i64 0}
!18 = !{i32 1, i32 1, i32 1, i32 1, i32 0}
!19 = !{!"none", !"none", !"none", !"none", !"none"}
!20 = !{!"char*", !"char*", !"char*", !"char*", !"int"}
!21 = !{!"", !"", !"", !"", !""}
