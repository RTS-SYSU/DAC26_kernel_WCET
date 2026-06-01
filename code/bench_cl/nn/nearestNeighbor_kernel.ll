; ModuleID = 'bench_cl/nn/nearestNeighbor_kernel.cl'
source_filename = "bench_cl/nn/nearestNeighbor_kernel.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

%struct.latLong = type { float, float }

; Function Attrs: noinline nounwind
define void @NearestNeighbor(%struct.latLong addrspace(1)* nocapture readonly %d_locations, float addrspace(1)* nocapture %d_distances, i32 %numRecords, float %lat, float %lng) local_unnamed_addr #0 !kernel_arg_addr_space !2 !kernel_arg_access_qual !3 !kernel_arg_type !4 !kernel_arg_base_type !5 !kernel_arg_type_qual !6 {
entry:
  %call = tail call i32 @get_global_id(i32 0) #3
  %cmp = icmp slt i32 %call, %numRecords
  br i1 %cmp, label %if.then, label %if.end

if.then:                                          ; preds = %entry
  %add.ptr1 = getelementptr inbounds float, float addrspace(1)* %d_distances, i32 %call
  %lat2 = getelementptr inbounds %struct.latLong, %struct.latLong addrspace(1)* %d_locations, i32 %call, i32 0
  %0 = load float, float addrspace(1)* %lat2, align 4, !tbaa !7
  %sub = fsub float %lat, %0
  %lng5 = getelementptr inbounds %struct.latLong, %struct.latLong addrspace(1)* %d_locations, i32 %call, i32 1
  %1 = load float, float addrspace(1)* %lng5, align 4, !tbaa !12
  %sub6 = fsub float %lng, %1
  %mul9 = fmul float %sub6, %sub6
  %2 = tail call float @llvm.fmuladd.f32(float %sub, float %sub, float %mul9)
  %call10 = tail call float @_Z4sqrtf(float %2) #3
  store float %call10, float addrspace(1)* %add.ptr1, align 4, !tbaa !13
  br label %if.end

if.end:                                           ; preds = %if.then, %entry
  ret void
}

declare i32 @get_global_id(i32) local_unnamed_addr #1

declare float @_Z4sqrtf(float) local_unnamed_addr #1

; Function Attrs: nounwind readnone
declare float @llvm.fmuladd.f32(float, float, float) #2

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0}
!llvm.ident = !{!1}

!0 = !{void (%struct.latLong addrspace(1)*, float addrspace(1)*, i32, float, float)* @NearestNeighbor, !"kernel", i32 1}
!1 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!2 = !{i32 1, i32 1, i32 0, i32 0, i32 0}
!3 = !{!"none", !"none", !"none", !"none", !"none"}
!4 = !{!"LatLong*", !"float*", !"int", !"float", !"float"}
!5 = !{!"struct latLong*", !"float*", !"int", !"float", !"float"}
!6 = !{!"", !"", !"const", !"const", !"const"}
!7 = !{!8, !9, i64 0}
!8 = !{!"latLong", !9, i64 0, !9, i64 4}
!9 = !{!"float", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = !{!8, !9, i64 4}
!13 = !{!9, !9, i64 0}
