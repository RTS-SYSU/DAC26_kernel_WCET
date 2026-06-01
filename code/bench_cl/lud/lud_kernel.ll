; ModuleID = 'bench_cl/lud/lud_kernel.cl'
source_filename = "bench_cl/lud/lud_kernel.cl"
target datalayout = "e-p:32:32-i64:64-v16:16-v32:32-n16:32:64"
target triple = "nvptx--nvidiacl"

; Function Attrs: noinline nounwind
define void @lud_diagonal(float addrspace(1)* nocapture %m, float addrspace(3)* nocapture %shadow, i32 %matrix_dim, i32 %offset) local_unnamed_addr #0 !kernel_arg_addr_space !4 !kernel_arg_access_qual !5 !kernel_arg_type !6 !kernel_arg_base_type !6 !kernel_arg_type_qual !7 {
entry:
  %call = tail call i32 @get_local_id(i32 0) #3
  %mul = mul nsw i32 %offset, %matrix_dim
  %add = add nsw i32 %mul, %offset
  %add1 = add nsw i32 %add, %call
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1
  %0 = bitcast float addrspace(1)* %arrayidx to i32 addrspace(1)*
  %1 = load i32, i32 addrspace(1)* %0, align 4, !tbaa !8
  %arrayidx4 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %call
  %2 = bitcast float addrspace(3)* %arrayidx4 to i32 addrspace(3)*
  store i32 %1, i32 addrspace(3)* %2, align 4, !tbaa !8
  %add5 = add nsw i32 %add, %matrix_dim
  %add1.1 = add nsw i32 %add5, %call
  %arrayidx.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.1
  %3 = bitcast float addrspace(1)* %arrayidx.1 to i32 addrspace(1)*
  %4 = load i32, i32 addrspace(1)* %3, align 4, !tbaa !8
  %add3.1 = add nsw i32 %call, 16
  %arrayidx4.1 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.1
  %5 = bitcast float addrspace(3)* %arrayidx4.1 to i32 addrspace(3)*
  store i32 %4, i32 addrspace(3)* %5, align 4, !tbaa !8
  %add5.1 = add nsw i32 %add5, %matrix_dim
  %add1.2 = add nsw i32 %add5.1, %call
  %arrayidx.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.2
  %6 = bitcast float addrspace(1)* %arrayidx.2 to i32 addrspace(1)*
  %7 = load i32, i32 addrspace(1)* %6, align 4, !tbaa !8
  %add3.2 = add nsw i32 %call, 32
  %arrayidx4.2 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.2
  %8 = bitcast float addrspace(3)* %arrayidx4.2 to i32 addrspace(3)*
  store i32 %7, i32 addrspace(3)* %8, align 4, !tbaa !8
  %add5.2 = add nsw i32 %add5.1, %matrix_dim
  %add1.3 = add nsw i32 %add5.2, %call
  %arrayidx.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.3
  %9 = bitcast float addrspace(1)* %arrayidx.3 to i32 addrspace(1)*
  %10 = load i32, i32 addrspace(1)* %9, align 4, !tbaa !8
  %add3.3 = add nsw i32 %call, 48
  %arrayidx4.3 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.3
  %11 = bitcast float addrspace(3)* %arrayidx4.3 to i32 addrspace(3)*
  store i32 %10, i32 addrspace(3)* %11, align 4, !tbaa !8
  %add5.3 = add nsw i32 %add5.2, %matrix_dim
  %add1.4 = add nsw i32 %add5.3, %call
  %arrayidx.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.4
  %12 = bitcast float addrspace(1)* %arrayidx.4 to i32 addrspace(1)*
  %13 = load i32, i32 addrspace(1)* %12, align 4, !tbaa !8
  %add3.4 = add nsw i32 %call, 64
  %arrayidx4.4 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.4
  %14 = bitcast float addrspace(3)* %arrayidx4.4 to i32 addrspace(3)*
  store i32 %13, i32 addrspace(3)* %14, align 4, !tbaa !8
  %add5.4 = add nsw i32 %add5.3, %matrix_dim
  %add1.5 = add nsw i32 %add5.4, %call
  %arrayidx.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.5
  %15 = bitcast float addrspace(1)* %arrayidx.5 to i32 addrspace(1)*
  %16 = load i32, i32 addrspace(1)* %15, align 4, !tbaa !8
  %add3.5 = add nsw i32 %call, 80
  %arrayidx4.5 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.5
  %17 = bitcast float addrspace(3)* %arrayidx4.5 to i32 addrspace(3)*
  store i32 %16, i32 addrspace(3)* %17, align 4, !tbaa !8
  %add5.5 = add nsw i32 %add5.4, %matrix_dim
  %add1.6 = add nsw i32 %add5.5, %call
  %arrayidx.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.6
  %18 = bitcast float addrspace(1)* %arrayidx.6 to i32 addrspace(1)*
  %19 = load i32, i32 addrspace(1)* %18, align 4, !tbaa !8
  %add3.6 = add nsw i32 %call, 96
  %arrayidx4.6 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.6
  %20 = bitcast float addrspace(3)* %arrayidx4.6 to i32 addrspace(3)*
  store i32 %19, i32 addrspace(3)* %20, align 4, !tbaa !8
  %add5.6 = add nsw i32 %add5.5, %matrix_dim
  %add1.7 = add nsw i32 %add5.6, %call
  %arrayidx.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.7
  %21 = bitcast float addrspace(1)* %arrayidx.7 to i32 addrspace(1)*
  %22 = load i32, i32 addrspace(1)* %21, align 4, !tbaa !8
  %add3.7 = add nsw i32 %call, 112
  %arrayidx4.7 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.7
  %23 = bitcast float addrspace(3)* %arrayidx4.7 to i32 addrspace(3)*
  store i32 %22, i32 addrspace(3)* %23, align 4, !tbaa !8
  %add5.7 = add nsw i32 %add5.6, %matrix_dim
  %add1.8 = add nsw i32 %add5.7, %call
  %arrayidx.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.8
  %24 = bitcast float addrspace(1)* %arrayidx.8 to i32 addrspace(1)*
  %25 = load i32, i32 addrspace(1)* %24, align 4, !tbaa !8
  %add3.8 = add nsw i32 %call, 128
  %arrayidx4.8 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.8
  %26 = bitcast float addrspace(3)* %arrayidx4.8 to i32 addrspace(3)*
  store i32 %25, i32 addrspace(3)* %26, align 4, !tbaa !8
  %add5.8 = add nsw i32 %add5.7, %matrix_dim
  %add1.9 = add nsw i32 %add5.8, %call
  %arrayidx.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.9
  %27 = bitcast float addrspace(1)* %arrayidx.9 to i32 addrspace(1)*
  %28 = load i32, i32 addrspace(1)* %27, align 4, !tbaa !8
  %add3.9 = add nsw i32 %call, 144
  %arrayidx4.9 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.9
  %29 = bitcast float addrspace(3)* %arrayidx4.9 to i32 addrspace(3)*
  store i32 %28, i32 addrspace(3)* %29, align 4, !tbaa !8
  %add5.9 = add nsw i32 %add5.8, %matrix_dim
  %add1.10 = add nsw i32 %add5.9, %call
  %arrayidx.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.10
  %30 = bitcast float addrspace(1)* %arrayidx.10 to i32 addrspace(1)*
  %31 = load i32, i32 addrspace(1)* %30, align 4, !tbaa !8
  %add3.10 = add nsw i32 %call, 160
  %arrayidx4.10 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.10
  %32 = bitcast float addrspace(3)* %arrayidx4.10 to i32 addrspace(3)*
  store i32 %31, i32 addrspace(3)* %32, align 4, !tbaa !8
  %add5.10 = add nsw i32 %add5.9, %matrix_dim
  %add1.11 = add nsw i32 %add5.10, %call
  %arrayidx.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.11
  %33 = bitcast float addrspace(1)* %arrayidx.11 to i32 addrspace(1)*
  %34 = load i32, i32 addrspace(1)* %33, align 4, !tbaa !8
  %add3.11 = add nsw i32 %call, 176
  %arrayidx4.11 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.11
  %35 = bitcast float addrspace(3)* %arrayidx4.11 to i32 addrspace(3)*
  store i32 %34, i32 addrspace(3)* %35, align 4, !tbaa !8
  %add5.11 = add nsw i32 %add5.10, %matrix_dim
  %add1.12 = add nsw i32 %add5.11, %call
  %arrayidx.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.12
  %36 = bitcast float addrspace(1)* %arrayidx.12 to i32 addrspace(1)*
  %37 = load i32, i32 addrspace(1)* %36, align 4, !tbaa !8
  %add3.12 = add nsw i32 %call, 192
  %arrayidx4.12 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.12
  %38 = bitcast float addrspace(3)* %arrayidx4.12 to i32 addrspace(3)*
  store i32 %37, i32 addrspace(3)* %38, align 4, !tbaa !8
  %add5.12 = add nsw i32 %add5.11, %matrix_dim
  %add1.13 = add nsw i32 %add5.12, %call
  %arrayidx.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.13
  %39 = bitcast float addrspace(1)* %arrayidx.13 to i32 addrspace(1)*
  %40 = load i32, i32 addrspace(1)* %39, align 4, !tbaa !8
  %add3.13 = add nsw i32 %call, 208
  %arrayidx4.13 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.13
  %41 = bitcast float addrspace(3)* %arrayidx4.13 to i32 addrspace(3)*
  store i32 %40, i32 addrspace(3)* %41, align 4, !tbaa !8
  %add5.13 = add nsw i32 %add5.12, %matrix_dim
  %add1.14 = add nsw i32 %add5.13, %call
  %arrayidx.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.14
  %42 = bitcast float addrspace(1)* %arrayidx.14 to i32 addrspace(1)*
  %43 = load i32, i32 addrspace(1)* %42, align 4, !tbaa !8
  %add3.14 = add nsw i32 %call, 224
  %arrayidx4.14 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.14
  %44 = bitcast float addrspace(3)* %arrayidx4.14 to i32 addrspace(3)*
  store i32 %43, i32 addrspace(3)* %44, align 4, !tbaa !8
  %add5.14 = add nsw i32 %add5.13, %matrix_dim
  %add1.15 = add nsw i32 %add5.14, %call
  %arrayidx.15 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add1.15
  %45 = bitcast float addrspace(1)* %arrayidx.15 to i32 addrspace(1)*
  %46 = load i32, i32 addrspace(1)* %45, align 4, !tbaa !8
  %add3.15 = add nsw i32 %call, 240
  %arrayidx4.15 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add3.15
  %47 = bitcast float addrspace(3)* %arrayidx4.15 to i32 addrspace(3)*
  store i32 %46, i32 addrspace(3)* %47, align 4, !tbaa !8
  tail call void @barrier(i32 1) #3
  %mul29 = shl i32 %call, 4
  br label %for.body8

for.body8:                                        ; preds = %if.end54, %entry
  %indvars.iv = phi i32 [ 0, %entry ], [ %indvars.iv.next, %if.end54 ]
  %48 = add i32 %indvars.iv, 1
  %cmp9 = icmp sgt i32 %call, %indvars.iv
  br i1 %cmp9, label %for.cond10.preheader, label %if.end54.critedge

for.cond10.preheader:                             ; preds = %for.body8
  %cmp11133 = icmp sgt i32 %indvars.iv, 0
  %add21 = add nuw nsw i32 %indvars.iv, %mul29
  %arrayidx22 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add21
  br i1 %cmp11133, label %for.body12.lr.ph, label %for.body37.lr.ph

for.body12.lr.ph:                                 ; preds = %for.cond10.preheader
  %.pre = load float, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  %xtraiter = and i32 %indvars.iv, 1
  %49 = icmp eq i32 %indvars.iv, 1
  br i1 %49, label %for.body37.lr.ph.loopexit.unr-lcssa, label %for.body12.lr.ph.new

for.body12.lr.ph.new:                             ; preds = %for.body12.lr.ph
  %unroll_iter = sub i32 %indvars.iv, %xtraiter
  br label %for.body12

for.body12:                                       ; preds = %for.body12, %for.body12.lr.ph.new
  %50 = phi float [ %.pre, %for.body12.lr.ph.new ], [ %56, %for.body12 ]
  %j.0134 = phi i32 [ 0, %for.body12.lr.ph.new ], [ %inc24.1, %for.body12 ]
  %niter = phi i32 [ %unroll_iter, %for.body12.lr.ph.new ], [ %niter.nsub.1, %for.body12 ]
  %add14 = add nuw nsw i32 %j.0134, %mul29
  %arrayidx15 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add14
  %51 = load float, float addrspace(3)* %arrayidx15, align 4, !tbaa !8
  %mul16 = shl i32 %j.0134, 4
  %add17 = add nuw nsw i32 %mul16, %indvars.iv
  %arrayidx18 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add17
  %52 = load float, float addrspace(3)* %arrayidx18, align 4, !tbaa !8
  %neg = fsub float -0.000000e+00, %51
  %53 = tail call float @llvm.fmuladd.f32(float %neg, float %52, float %50)
  store float %53, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  %inc24 = or i32 %j.0134, 1
  %add14.1 = add nuw nsw i32 %inc24, %mul29
  %arrayidx15.1 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add14.1
  %54 = load float, float addrspace(3)* %arrayidx15.1, align 4, !tbaa !8
  %mul16.1 = shl i32 %inc24, 4
  %add17.1 = add nuw nsw i32 %mul16.1, %indvars.iv
  %arrayidx18.1 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add17.1
  %55 = load float, float addrspace(3)* %arrayidx18.1, align 4, !tbaa !8
  %neg.1 = fsub float -0.000000e+00, %54
  %56 = tail call float @llvm.fmuladd.f32(float %neg.1, float %55, float %53)
  store float %56, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  %inc24.1 = add nsw i32 %j.0134, 2
  %niter.nsub.1 = add i32 %niter, -2
  %niter.ncmp.1 = icmp eq i32 %niter.nsub.1, 0
  br i1 %niter.ncmp.1, label %for.body37.lr.ph.loopexit.unr-lcssa.loopexit, label %for.body12

for.body37.lr.ph.loopexit.unr-lcssa.loopexit:     ; preds = %for.body12
  br label %for.body37.lr.ph.loopexit.unr-lcssa

for.body37.lr.ph.loopexit.unr-lcssa:              ; preds = %for.body37.lr.ph.loopexit.unr-lcssa.loopexit, %for.body12.lr.ph
  %.unr = phi float [ %.pre, %for.body12.lr.ph ], [ %56, %for.body37.lr.ph.loopexit.unr-lcssa.loopexit ]
  %j.0134.unr = phi i32 [ 0, %for.body12.lr.ph ], [ %inc24.1, %for.body37.lr.ph.loopexit.unr-lcssa.loopexit ]
  %lcmp.mod = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod, label %for.body37.lr.ph.loopexit, label %for.body12.epil.preheader

for.body12.epil.preheader:                        ; preds = %for.body37.lr.ph.loopexit.unr-lcssa
  br label %for.body12.epil

for.body12.epil:                                  ; preds = %for.body12.epil.preheader
  %add14.epil = add nuw nsw i32 %j.0134.unr, %mul29
  %arrayidx15.epil = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add14.epil
  %57 = load float, float addrspace(3)* %arrayidx15.epil, align 4, !tbaa !8
  %mul16.epil = shl i32 %j.0134.unr, 4
  %add17.epil = add nuw nsw i32 %mul16.epil, %indvars.iv
  %arrayidx18.epil = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add17.epil
  %58 = load float, float addrspace(3)* %arrayidx18.epil, align 4, !tbaa !8
  %neg.epil = fsub float -0.000000e+00, %57
  %59 = tail call float @llvm.fmuladd.f32(float %neg.epil, float %58, float %.unr)
  store float %59, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  br label %for.body37.lr.ph.loopexit.epilog-lcssa

for.body37.lr.ph.loopexit.epilog-lcssa:           ; preds = %for.body12.epil
  br label %for.body37.lr.ph.loopexit

for.body37.lr.ph.loopexit:                        ; preds = %for.body37.lr.ph.loopexit.unr-lcssa, %for.body37.lr.ph.loopexit.epilog-lcssa
  br label %for.body37.lr.ph

for.body37.lr.ph:                                 ; preds = %for.body37.lr.ph.loopexit, %for.cond10.preheader
  %add27 = mul nuw nsw i32 %indvars.iv, 17
  %arrayidx28 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add27
  %60 = load float, float addrspace(3)* %arrayidx28, align 4, !tbaa !8
  %61 = load float, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  %div = fdiv float %61, %60, !fpmath !12
  store float %div, float addrspace(3)* %arrayidx22, align 4, !tbaa !8
  tail call void @barrier(i32 1) #3
  %add35 = shl i32 %indvars.iv, 4
  %mul39 = add nuw nsw i32 %add35, 16
  %add48 = add nsw i32 %mul39, %call
  %arrayidx49 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add48
  %.pre147 = load float, float addrspace(3)* %arrayidx49, align 4, !tbaa !8
  %xtraiter150 = and i32 %48, 1
  %62 = icmp eq i32 %indvars.iv, 0
  br i1 %62, label %if.end54.loopexit.unr-lcssa, label %for.body37.lr.ph.new

for.body37.lr.ph.new:                             ; preds = %for.body37.lr.ph
  %unroll_iter153 = sub i32 %48, %xtraiter150
  br label %for.body37

for.body37:                                       ; preds = %for.body37, %for.body37.lr.ph.new
  %63 = phi float [ %.pre147, %for.body37.lr.ph.new ], [ %69, %for.body37 ]
  %j.1136 = phi i32 [ 0, %for.body37.lr.ph.new ], [ %inc52.1, %for.body37 ]
  %niter154 = phi i32 [ %unroll_iter153, %for.body37.lr.ph.new ], [ %niter154.nsub.1, %for.body37 ]
  %add40 = add nuw nsw i32 %j.1136, %mul39
  %arrayidx41 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add40
  %64 = load float, float addrspace(3)* %arrayidx41, align 4, !tbaa !8
  %mul42 = shl i32 %j.1136, 4
  %add43 = add nsw i32 %mul42, %call
  %arrayidx44 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add43
  %65 = load float, float addrspace(3)* %arrayidx44, align 4, !tbaa !8
  %neg50 = fsub float -0.000000e+00, %64
  %66 = tail call float @llvm.fmuladd.f32(float %neg50, float %65, float %63)
  store float %66, float addrspace(3)* %arrayidx49, align 4, !tbaa !8
  %inc52 = or i32 %j.1136, 1
  %add40.1 = add nuw nsw i32 %inc52, %mul39
  %arrayidx41.1 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add40.1
  %67 = load float, float addrspace(3)* %arrayidx41.1, align 4, !tbaa !8
  %mul42.1 = shl i32 %inc52, 4
  %add43.1 = add nsw i32 %mul42.1, %call
  %arrayidx44.1 = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add43.1
  %68 = load float, float addrspace(3)* %arrayidx44.1, align 4, !tbaa !8
  %neg50.1 = fsub float -0.000000e+00, %67
  %69 = tail call float @llvm.fmuladd.f32(float %neg50.1, float %68, float %66)
  store float %69, float addrspace(3)* %arrayidx49, align 4, !tbaa !8
  %inc52.1 = add nsw i32 %j.1136, 2
  %niter154.nsub.1 = add i32 %niter154, -2
  %niter154.ncmp.1 = icmp eq i32 %niter154.nsub.1, 0
  br i1 %niter154.ncmp.1, label %if.end54.loopexit.unr-lcssa.loopexit, label %for.body37

if.end54.critedge:                                ; preds = %for.body8
  tail call void @barrier(i32 1) #3
  br label %if.end54

if.end54.loopexit.unr-lcssa.loopexit:             ; preds = %for.body37
  br label %if.end54.loopexit.unr-lcssa

if.end54.loopexit.unr-lcssa:                      ; preds = %if.end54.loopexit.unr-lcssa.loopexit, %for.body37.lr.ph
  %.unr151 = phi float [ %.pre147, %for.body37.lr.ph ], [ %69, %if.end54.loopexit.unr-lcssa.loopexit ]
  %j.1136.unr = phi i32 [ 0, %for.body37.lr.ph ], [ %inc52.1, %if.end54.loopexit.unr-lcssa.loopexit ]
  %lcmp.mod152 = icmp eq i32 %xtraiter150, 0
  br i1 %lcmp.mod152, label %if.end54.loopexit, label %for.body37.epil.preheader

for.body37.epil.preheader:                        ; preds = %if.end54.loopexit.unr-lcssa
  br label %for.body37.epil

for.body37.epil:                                  ; preds = %for.body37.epil.preheader
  %add40.epil = add nuw nsw i32 %j.1136.unr, %mul39
  %arrayidx41.epil = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add40.epil
  %70 = load float, float addrspace(3)* %arrayidx41.epil, align 4, !tbaa !8
  %mul42.epil = shl i32 %j.1136.unr, 4
  %add43.epil = add nsw i32 %mul42.epil, %call
  %arrayidx44.epil = getelementptr inbounds float, float addrspace(3)* %shadow, i32 %add43.epil
  %71 = load float, float addrspace(3)* %arrayidx44.epil, align 4, !tbaa !8
  %neg50.epil = fsub float -0.000000e+00, %70
  %72 = tail call float @llvm.fmuladd.f32(float %neg50.epil, float %71, float %.unr151)
  store float %72, float addrspace(3)* %arrayidx49, align 4, !tbaa !8
  br label %if.end54.loopexit.epilog-lcssa

if.end54.loopexit.epilog-lcssa:                   ; preds = %for.body37.epil
  br label %if.end54.loopexit

if.end54.loopexit:                                ; preds = %if.end54.loopexit.unr-lcssa, %if.end54.loopexit.epilog-lcssa
  br label %if.end54

if.end54:                                         ; preds = %if.end54.loopexit, %if.end54.critedge
  tail call void @barrier(i32 1) #3
  %indvars.iv.next = add nuw nsw i32 %indvars.iv, 1
  %exitcond145 = icmp eq i32 %indvars.iv.next, 15
  br i1 %exitcond145, label %for.end57, label %for.body8

for.end57:                                        ; preds = %if.end54
  %add58 = add nsw i32 %offset, 1
  %mul59 = mul nsw i32 %add58, %matrix_dim
  %add60 = add nsw i32 %mul59, %offset
  %73 = load i32, i32 addrspace(3)* %5, align 4, !tbaa !8
  %add67 = add nsw i32 %add60, %call
  %arrayidx68 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67
  %74 = bitcast float addrspace(1)* %arrayidx68 to i32 addrspace(1)*
  store i32 %73, i32 addrspace(1)* %74, align 4, !tbaa !8
  %add69 = add nsw i32 %add60, %matrix_dim
  %75 = load i32, i32 addrspace(3)* %8, align 4, !tbaa !8
  %add67.1 = add nsw i32 %add69, %call
  %arrayidx68.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.1
  %76 = bitcast float addrspace(1)* %arrayidx68.1 to i32 addrspace(1)*
  store i32 %75, i32 addrspace(1)* %76, align 4, !tbaa !8
  %add69.1 = add nsw i32 %add69, %matrix_dim
  %77 = load i32, i32 addrspace(3)* %11, align 4, !tbaa !8
  %add67.2 = add nsw i32 %add69.1, %call
  %arrayidx68.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.2
  %78 = bitcast float addrspace(1)* %arrayidx68.2 to i32 addrspace(1)*
  store i32 %77, i32 addrspace(1)* %78, align 4, !tbaa !8
  %add69.2 = add nsw i32 %add69.1, %matrix_dim
  %79 = load i32, i32 addrspace(3)* %14, align 4, !tbaa !8
  %add67.3 = add nsw i32 %add69.2, %call
  %arrayidx68.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.3
  %80 = bitcast float addrspace(1)* %arrayidx68.3 to i32 addrspace(1)*
  store i32 %79, i32 addrspace(1)* %80, align 4, !tbaa !8
  %add69.3 = add nsw i32 %add69.2, %matrix_dim
  %81 = load i32, i32 addrspace(3)* %17, align 4, !tbaa !8
  %add67.4 = add nsw i32 %add69.3, %call
  %arrayidx68.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.4
  %82 = bitcast float addrspace(1)* %arrayidx68.4 to i32 addrspace(1)*
  store i32 %81, i32 addrspace(1)* %82, align 4, !tbaa !8
  %add69.4 = add nsw i32 %add69.3, %matrix_dim
  %83 = load i32, i32 addrspace(3)* %20, align 4, !tbaa !8
  %add67.5 = add nsw i32 %add69.4, %call
  %arrayidx68.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.5
  %84 = bitcast float addrspace(1)* %arrayidx68.5 to i32 addrspace(1)*
  store i32 %83, i32 addrspace(1)* %84, align 4, !tbaa !8
  %add69.5 = add nsw i32 %add69.4, %matrix_dim
  %85 = load i32, i32 addrspace(3)* %23, align 4, !tbaa !8
  %add67.6 = add nsw i32 %add69.5, %call
  %arrayidx68.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.6
  %86 = bitcast float addrspace(1)* %arrayidx68.6 to i32 addrspace(1)*
  store i32 %85, i32 addrspace(1)* %86, align 4, !tbaa !8
  %add69.6 = add nsw i32 %add69.5, %matrix_dim
  %87 = load i32, i32 addrspace(3)* %26, align 4, !tbaa !8
  %add67.7 = add nsw i32 %add69.6, %call
  %arrayidx68.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.7
  %88 = bitcast float addrspace(1)* %arrayidx68.7 to i32 addrspace(1)*
  store i32 %87, i32 addrspace(1)* %88, align 4, !tbaa !8
  %add69.7 = add nsw i32 %add69.6, %matrix_dim
  %89 = load i32, i32 addrspace(3)* %29, align 4, !tbaa !8
  %add67.8 = add nsw i32 %add69.7, %call
  %arrayidx68.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.8
  %90 = bitcast float addrspace(1)* %arrayidx68.8 to i32 addrspace(1)*
  store i32 %89, i32 addrspace(1)* %90, align 4, !tbaa !8
  %add69.8 = add nsw i32 %add69.7, %matrix_dim
  %91 = load i32, i32 addrspace(3)* %32, align 4, !tbaa !8
  %add67.9 = add nsw i32 %add69.8, %call
  %arrayidx68.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.9
  %92 = bitcast float addrspace(1)* %arrayidx68.9 to i32 addrspace(1)*
  store i32 %91, i32 addrspace(1)* %92, align 4, !tbaa !8
  %add69.9 = add nsw i32 %add69.8, %matrix_dim
  %93 = load i32, i32 addrspace(3)* %35, align 4, !tbaa !8
  %add67.10 = add nsw i32 %add69.9, %call
  %arrayidx68.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.10
  %94 = bitcast float addrspace(1)* %arrayidx68.10 to i32 addrspace(1)*
  store i32 %93, i32 addrspace(1)* %94, align 4, !tbaa !8
  %add69.10 = add nsw i32 %add69.9, %matrix_dim
  %95 = load i32, i32 addrspace(3)* %38, align 4, !tbaa !8
  %add67.11 = add nsw i32 %add69.10, %call
  %arrayidx68.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.11
  %96 = bitcast float addrspace(1)* %arrayidx68.11 to i32 addrspace(1)*
  store i32 %95, i32 addrspace(1)* %96, align 4, !tbaa !8
  %add69.11 = add nsw i32 %add69.10, %matrix_dim
  %97 = load i32, i32 addrspace(3)* %41, align 4, !tbaa !8
  %add67.12 = add nsw i32 %add69.11, %call
  %arrayidx68.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.12
  %98 = bitcast float addrspace(1)* %arrayidx68.12 to i32 addrspace(1)*
  store i32 %97, i32 addrspace(1)* %98, align 4, !tbaa !8
  %add69.12 = add nsw i32 %add69.11, %matrix_dim
  %99 = load i32, i32 addrspace(3)* %44, align 4, !tbaa !8
  %add67.13 = add nsw i32 %add69.12, %call
  %arrayidx68.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.13
  %100 = bitcast float addrspace(1)* %arrayidx68.13 to i32 addrspace(1)*
  store i32 %99, i32 addrspace(1)* %100, align 4, !tbaa !8
  %add69.13 = add nsw i32 %add69.12, %matrix_dim
  %101 = load i32, i32 addrspace(3)* %47, align 4, !tbaa !8
  %add67.14 = add nsw i32 %add69.13, %call
  %arrayidx68.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add67.14
  %102 = bitcast float addrspace(1)* %arrayidx68.14 to i32 addrspace(1)*
  store i32 %101, i32 addrspace(1)* %102, align 4, !tbaa !8
  ret void
}

declare i32 @get_local_id(i32) local_unnamed_addr #1

declare void @barrier(i32) local_unnamed_addr #1

; Function Attrs: nounwind readnone
declare float @llvm.fmuladd.f32(float, float, float) #2

; Function Attrs: noinline nounwind
define void @lud_perimeter(float addrspace(1)* nocapture %m, float addrspace(3)* nocapture %dia, float addrspace(3)* nocapture %peri_row, float addrspace(3)* nocapture %peri_col, i32 %matrix_dim, i32 %offset) local_unnamed_addr #0 !kernel_arg_addr_space !13 !kernel_arg_access_qual !14 !kernel_arg_type !15 !kernel_arg_base_type !15 !kernel_arg_type_qual !16 {
entry:
  %call = tail call i32 @get_group_id(i32 0) #3
  %call1 = tail call i32 @get_local_id(i32 0) #3
  %cmp = icmp slt i32 %call1, 16
  br i1 %cmp, label %for.cond62.preheader.preheader, label %if.else81

for.cond62.preheader.preheader:                   ; preds = %entry
  %mul = mul nsw i32 %offset, %matrix_dim
  %add = add nsw i32 %mul, %offset
  %add3 = add nsw i32 %add, %call1
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3
  %0 = bitcast float addrspace(1)* %arrayidx to i32 addrspace(1)*
  %1 = load i32, i32 addrspace(1)* %0, align 4, !tbaa !8
  %arrayidx6 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %call1
  %2 = bitcast float addrspace(3)* %arrayidx6 to i32 addrspace(3)*
  store i32 %1, i32 addrspace(3)* %2, align 4, !tbaa !8
  %add7 = add nsw i32 %add, %matrix_dim
  %add3.1 = add nsw i32 %add7, %call1
  %arrayidx.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.1
  %3 = bitcast float addrspace(1)* %arrayidx.1 to i32 addrspace(1)*
  %4 = load i32, i32 addrspace(1)* %3, align 4, !tbaa !8
  %add5.1 = add nsw i32 %call1, 16
  %arrayidx6.1 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.1
  %5 = bitcast float addrspace(3)* %arrayidx6.1 to i32 addrspace(3)*
  store i32 %4, i32 addrspace(3)* %5, align 4, !tbaa !8
  %add7.1 = add nsw i32 %add7, %matrix_dim
  %add3.2 = add nsw i32 %add7.1, %call1
  %arrayidx.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.2
  %6 = bitcast float addrspace(1)* %arrayidx.2 to i32 addrspace(1)*
  %7 = load i32, i32 addrspace(1)* %6, align 4, !tbaa !8
  %add5.2 = add nsw i32 %call1, 32
  %arrayidx6.2 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.2
  %8 = bitcast float addrspace(3)* %arrayidx6.2 to i32 addrspace(3)*
  store i32 %7, i32 addrspace(3)* %8, align 4, !tbaa !8
  %add7.2 = add nsw i32 %add7.1, %matrix_dim
  %add3.3 = add nsw i32 %add7.2, %call1
  %arrayidx.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.3
  %9 = bitcast float addrspace(1)* %arrayidx.3 to i32 addrspace(1)*
  %10 = load i32, i32 addrspace(1)* %9, align 4, !tbaa !8
  %add5.3 = add nsw i32 %call1, 48
  %arrayidx6.3 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.3
  %11 = bitcast float addrspace(3)* %arrayidx6.3 to i32 addrspace(3)*
  store i32 %10, i32 addrspace(3)* %11, align 4, !tbaa !8
  %add7.3 = add nsw i32 %add7.2, %matrix_dim
  %add3.4 = add nsw i32 %add7.3, %call1
  %arrayidx.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.4
  %12 = bitcast float addrspace(1)* %arrayidx.4 to i32 addrspace(1)*
  %13 = load i32, i32 addrspace(1)* %12, align 4, !tbaa !8
  %add5.4 = add nsw i32 %call1, 64
  %arrayidx6.4 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.4
  %14 = bitcast float addrspace(3)* %arrayidx6.4 to i32 addrspace(3)*
  store i32 %13, i32 addrspace(3)* %14, align 4, !tbaa !8
  %add7.4 = add nsw i32 %add7.3, %matrix_dim
  %add3.5 = add nsw i32 %add7.4, %call1
  %arrayidx.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.5
  %15 = bitcast float addrspace(1)* %arrayidx.5 to i32 addrspace(1)*
  %16 = load i32, i32 addrspace(1)* %15, align 4, !tbaa !8
  %add5.5 = add nsw i32 %call1, 80
  %arrayidx6.5 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.5
  %17 = bitcast float addrspace(3)* %arrayidx6.5 to i32 addrspace(3)*
  store i32 %16, i32 addrspace(3)* %17, align 4, !tbaa !8
  %add7.5 = add nsw i32 %add7.4, %matrix_dim
  %add3.6 = add nsw i32 %add7.5, %call1
  %arrayidx.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.6
  %18 = bitcast float addrspace(1)* %arrayidx.6 to i32 addrspace(1)*
  %19 = load i32, i32 addrspace(1)* %18, align 4, !tbaa !8
  %add5.6 = add nsw i32 %call1, 96
  %arrayidx6.6 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.6
  %20 = bitcast float addrspace(3)* %arrayidx6.6 to i32 addrspace(3)*
  store i32 %19, i32 addrspace(3)* %20, align 4, !tbaa !8
  %add7.6 = add nsw i32 %add7.5, %matrix_dim
  %add3.7 = add nsw i32 %add7.6, %call1
  %arrayidx.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add3.7
  %21 = bitcast float addrspace(1)* %arrayidx.7 to i32 addrspace(1)*
  %22 = load i32, i32 addrspace(1)* %21, align 4, !tbaa !8
  %add5.7 = add nsw i32 %call1, 112
  %arrayidx6.7 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add5.7
  %23 = bitcast float addrspace(3)* %arrayidx6.7 to i32 addrspace(3)*
  store i32 %22, i32 addrspace(3)* %23, align 4, !tbaa !8
  %add13 = shl i32 %call, 4
  %mul14 = add i32 %add13, 16
  %add15 = add i32 %mul14, %call1
  %add16 = add i32 %add15, %add
  %arrayidx17 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16
  %24 = bitcast float addrspace(1)* %arrayidx17 to i32 addrspace(1)*
  %25 = load i32, i32 addrspace(1)* %24, align 4, !tbaa !8
  %arrayidx20 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %call1
  %26 = bitcast float addrspace(3)* %arrayidx20 to i32 addrspace(3)*
  store i32 %25, i32 addrspace(3)* %26, align 4, !tbaa !8
  %add16.1 = add i32 %add15, %add7
  %arrayidx17.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.1
  %27 = bitcast float addrspace(1)* %arrayidx17.1 to i32 addrspace(1)*
  %28 = load i32, i32 addrspace(1)* %27, align 4, !tbaa !8
  %arrayidx20.1 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.1
  %29 = bitcast float addrspace(3)* %arrayidx20.1 to i32 addrspace(3)*
  store i32 %28, i32 addrspace(3)* %29, align 4, !tbaa !8
  %add16.2 = add i32 %add15, %add7.1
  %arrayidx17.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.2
  %30 = bitcast float addrspace(1)* %arrayidx17.2 to i32 addrspace(1)*
  %31 = load i32, i32 addrspace(1)* %30, align 4, !tbaa !8
  %arrayidx20.2 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.2
  %32 = bitcast float addrspace(3)* %arrayidx20.2 to i32 addrspace(3)*
  store i32 %31, i32 addrspace(3)* %32, align 4, !tbaa !8
  %add16.3 = add i32 %add15, %add7.2
  %arrayidx17.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.3
  %33 = bitcast float addrspace(1)* %arrayidx17.3 to i32 addrspace(1)*
  %34 = load i32, i32 addrspace(1)* %33, align 4, !tbaa !8
  %arrayidx20.3 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.3
  %35 = bitcast float addrspace(3)* %arrayidx20.3 to i32 addrspace(3)*
  store i32 %34, i32 addrspace(3)* %35, align 4, !tbaa !8
  %add16.4 = add i32 %add15, %add7.3
  %arrayidx17.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.4
  %36 = bitcast float addrspace(1)* %arrayidx17.4 to i32 addrspace(1)*
  %37 = load i32, i32 addrspace(1)* %36, align 4, !tbaa !8
  %arrayidx20.4 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.4
  %38 = bitcast float addrspace(3)* %arrayidx20.4 to i32 addrspace(3)*
  store i32 %37, i32 addrspace(3)* %38, align 4, !tbaa !8
  %add16.5 = add i32 %add15, %add7.4
  %arrayidx17.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.5
  %39 = bitcast float addrspace(1)* %arrayidx17.5 to i32 addrspace(1)*
  %40 = load i32, i32 addrspace(1)* %39, align 4, !tbaa !8
  %arrayidx20.5 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.5
  %41 = bitcast float addrspace(3)* %arrayidx20.5 to i32 addrspace(3)*
  store i32 %40, i32 addrspace(3)* %41, align 4, !tbaa !8
  %add16.6 = add i32 %add15, %add7.5
  %arrayidx17.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.6
  %42 = bitcast float addrspace(1)* %arrayidx17.6 to i32 addrspace(1)*
  %43 = load i32, i32 addrspace(1)* %42, align 4, !tbaa !8
  %arrayidx20.6 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.6
  %44 = bitcast float addrspace(3)* %arrayidx20.6 to i32 addrspace(3)*
  store i32 %43, i32 addrspace(3)* %44, align 4, !tbaa !8
  %add16.7 = add i32 %add15, %add7.6
  %arrayidx17.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.7
  %45 = bitcast float addrspace(1)* %arrayidx17.7 to i32 addrspace(1)*
  %46 = load i32, i32 addrspace(1)* %45, align 4, !tbaa !8
  %arrayidx20.7 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add5.7
  %47 = bitcast float addrspace(3)* %arrayidx20.7 to i32 addrspace(3)*
  store i32 %46, i32 addrspace(3)* %47, align 4, !tbaa !8
  %add21.7 = add nsw i32 %add7.6, %matrix_dim
  %add16.8 = add i32 %add15, %add21.7
  %arrayidx17.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.8
  %48 = bitcast float addrspace(1)* %arrayidx17.8 to i32 addrspace(1)*
  %49 = load i32, i32 addrspace(1)* %48, align 4, !tbaa !8
  %add19.8 = add nsw i32 %call1, 128
  %arrayidx20.8 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.8
  %50 = bitcast float addrspace(3)* %arrayidx20.8 to i32 addrspace(3)*
  store i32 %49, i32 addrspace(3)* %50, align 4, !tbaa !8
  %add21.8 = add nsw i32 %add21.7, %matrix_dim
  %add16.9 = add i32 %add15, %add21.8
  %arrayidx17.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.9
  %51 = bitcast float addrspace(1)* %arrayidx17.9 to i32 addrspace(1)*
  %52 = load i32, i32 addrspace(1)* %51, align 4, !tbaa !8
  %add19.9 = add nsw i32 %call1, 144
  %arrayidx20.9 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.9
  %53 = bitcast float addrspace(3)* %arrayidx20.9 to i32 addrspace(3)*
  store i32 %52, i32 addrspace(3)* %53, align 4, !tbaa !8
  %add21.9 = add nsw i32 %add21.8, %matrix_dim
  %add16.10 = add i32 %add15, %add21.9
  %arrayidx17.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.10
  %54 = bitcast float addrspace(1)* %arrayidx17.10 to i32 addrspace(1)*
  %55 = load i32, i32 addrspace(1)* %54, align 4, !tbaa !8
  %add19.10 = add nsw i32 %call1, 160
  %arrayidx20.10 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.10
  %56 = bitcast float addrspace(3)* %arrayidx20.10 to i32 addrspace(3)*
  store i32 %55, i32 addrspace(3)* %56, align 4, !tbaa !8
  %add21.10 = add nsw i32 %add21.9, %matrix_dim
  %add16.11 = add i32 %add15, %add21.10
  %arrayidx17.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.11
  %57 = bitcast float addrspace(1)* %arrayidx17.11 to i32 addrspace(1)*
  %58 = load i32, i32 addrspace(1)* %57, align 4, !tbaa !8
  %add19.11 = add nsw i32 %call1, 176
  %arrayidx20.11 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.11
  %59 = bitcast float addrspace(3)* %arrayidx20.11 to i32 addrspace(3)*
  store i32 %58, i32 addrspace(3)* %59, align 4, !tbaa !8
  %add21.11 = add nsw i32 %add21.10, %matrix_dim
  %add16.12 = add i32 %add15, %add21.11
  %arrayidx17.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.12
  %60 = bitcast float addrspace(1)* %arrayidx17.12 to i32 addrspace(1)*
  %61 = load i32, i32 addrspace(1)* %60, align 4, !tbaa !8
  %add19.12 = add nsw i32 %call1, 192
  %arrayidx20.12 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.12
  %62 = bitcast float addrspace(3)* %arrayidx20.12 to i32 addrspace(3)*
  store i32 %61, i32 addrspace(3)* %62, align 4, !tbaa !8
  %add21.12 = add nsw i32 %add21.11, %matrix_dim
  %add16.13 = add i32 %add15, %add21.12
  %arrayidx17.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.13
  %63 = bitcast float addrspace(1)* %arrayidx17.13 to i32 addrspace(1)*
  %64 = load i32, i32 addrspace(1)* %63, align 4, !tbaa !8
  %add19.13 = add nsw i32 %call1, 208
  %arrayidx20.13 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.13
  %65 = bitcast float addrspace(3)* %arrayidx20.13 to i32 addrspace(3)*
  store i32 %64, i32 addrspace(3)* %65, align 4, !tbaa !8
  %add21.13 = add nsw i32 %add21.12, %matrix_dim
  %add16.14 = add i32 %add15, %add21.13
  %arrayidx17.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.14
  %66 = bitcast float addrspace(1)* %arrayidx17.14 to i32 addrspace(1)*
  %67 = load i32, i32 addrspace(1)* %66, align 4, !tbaa !8
  %add19.14 = add nsw i32 %call1, 224
  %arrayidx20.14 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.14
  %68 = bitcast float addrspace(3)* %arrayidx20.14 to i32 addrspace(3)*
  store i32 %67, i32 addrspace(3)* %68, align 4, !tbaa !8
  %add21.14 = add nsw i32 %add21.13, %matrix_dim
  %add16.15 = add i32 %add15, %add21.14
  %arrayidx17.15 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add16.15
  %69 = bitcast float addrspace(1)* %arrayidx17.15 to i32 addrspace(1)*
  %70 = load i32, i32 addrspace(1)* %69, align 4, !tbaa !8
  %add19.15 = add nsw i32 %call1, 240
  %arrayidx20.15 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add19.15
  %71 = bitcast float addrspace(3)* %arrayidx20.15 to i32 addrspace(3)*
  store i32 %70, i32 addrspace(3)* %71, align 4, !tbaa !8
  tail call void @barrier(i32 1) #3
  br label %for.body64.lr.ph

for.body64.lr.ph:                                 ; preds = %for.cond62.preheader.preheader, %for.inc78
  %indvar = phi i32 [ 0, %for.cond62.preheader.preheader ], [ %indvar.next, %for.inc78 ]
  %indvars.iv = phi i32 [ 1, %for.cond62.preheader.preheader ], [ %indvars.iv.next, %for.inc78 ]
  %72 = add i32 %indvar, 1
  %mul65 = shl nsw i32 %indvars.iv, 4
  %add73 = add nsw i32 %mul65, %call1
  %arrayidx74 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add73
  %.pre301 = load float, float addrspace(3)* %arrayidx74, align 4, !tbaa !8
  %xtraiter = and i32 %72, 1
  %73 = icmp eq i32 %indvar, 0
  br i1 %73, label %for.inc78.unr-lcssa, label %for.body64.lr.ph.new

for.body64.lr.ph.new:                             ; preds = %for.body64.lr.ph
  %unroll_iter = sub i32 %72, %xtraiter
  br label %for.body64

for.body64:                                       ; preds = %for.body64, %for.body64.lr.ph.new
  %74 = phi float [ %.pre301, %for.body64.lr.ph.new ], [ %80, %for.body64 ]
  %j.0276 = phi i32 [ 0, %for.body64.lr.ph.new ], [ %inc76.1, %for.body64 ]
  %niter = phi i32 [ %unroll_iter, %for.body64.lr.ph.new ], [ %niter.nsub.1, %for.body64 ]
  %add66 = add nuw nsw i32 %j.0276, %mul65
  %arrayidx67 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add66
  %75 = load float, float addrspace(3)* %arrayidx67, align 4, !tbaa !8
  %mul68 = shl i32 %j.0276, 4
  %add69 = add nsw i32 %mul68, %call1
  %arrayidx70 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add69
  %76 = load float, float addrspace(3)* %arrayidx70, align 4, !tbaa !8
  %neg = fsub float -0.000000e+00, %75
  %77 = tail call float @llvm.fmuladd.f32(float %neg, float %76, float %74)
  store float %77, float addrspace(3)* %arrayidx74, align 4, !tbaa !8
  %inc76 = or i32 %j.0276, 1
  %add66.1 = add nuw nsw i32 %inc76, %mul65
  %arrayidx67.1 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add66.1
  %78 = load float, float addrspace(3)* %arrayidx67.1, align 4, !tbaa !8
  %mul68.1 = shl i32 %inc76, 4
  %add69.1 = add nsw i32 %mul68.1, %call1
  %arrayidx70.1 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add69.1
  %79 = load float, float addrspace(3)* %arrayidx70.1, align 4, !tbaa !8
  %neg.1 = fsub float -0.000000e+00, %78
  %80 = tail call float @llvm.fmuladd.f32(float %neg.1, float %79, float %77)
  store float %80, float addrspace(3)* %arrayidx74, align 4, !tbaa !8
  %inc76.1 = add nsw i32 %j.0276, 2
  %niter.nsub.1 = add i32 %niter, -2
  %niter.ncmp.1 = icmp eq i32 %niter.nsub.1, 0
  br i1 %niter.ncmp.1, label %for.inc78.unr-lcssa.loopexit, label %for.body64

for.inc78.unr-lcssa.loopexit:                     ; preds = %for.body64
  br label %for.inc78.unr-lcssa

for.inc78.unr-lcssa:                              ; preds = %for.inc78.unr-lcssa.loopexit, %for.body64.lr.ph
  %.unr = phi float [ %.pre301, %for.body64.lr.ph ], [ %80, %for.inc78.unr-lcssa.loopexit ]
  %j.0276.unr = phi i32 [ 0, %for.body64.lr.ph ], [ %inc76.1, %for.inc78.unr-lcssa.loopexit ]
  %lcmp.mod = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod, label %for.inc78, label %for.body64.epil.preheader

for.body64.epil.preheader:                        ; preds = %for.inc78.unr-lcssa
  br label %for.body64.epil

for.body64.epil:                                  ; preds = %for.body64.epil.preheader
  %add66.epil = add nuw nsw i32 %j.0276.unr, %mul65
  %arrayidx67.epil = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add66.epil
  %81 = load float, float addrspace(3)* %arrayidx67.epil, align 4, !tbaa !8
  %mul68.epil = shl i32 %j.0276.unr, 4
  %add69.epil = add nsw i32 %mul68.epil, %call1
  %arrayidx70.epil = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add69.epil
  %82 = load float, float addrspace(3)* %arrayidx70.epil, align 4, !tbaa !8
  %neg.epil = fsub float -0.000000e+00, %81
  %83 = tail call float @llvm.fmuladd.f32(float %neg.epil, float %82, float %.unr)
  store float %83, float addrspace(3)* %arrayidx74, align 4, !tbaa !8
  br label %for.inc78.epilog-lcssa

for.inc78.epilog-lcssa:                           ; preds = %for.body64.epil
  br label %for.inc78

for.inc78:                                        ; preds = %for.inc78.unr-lcssa, %for.inc78.epilog-lcssa
  %indvars.iv.next = add nuw nsw i32 %indvars.iv, 1
  %exitcond292 = icmp eq i32 %indvars.iv.next, 16
  %indvar.next = add i32 %indvar, 1
  br i1 %exitcond292, label %if.end112.loopexit, label %for.body64.lr.ph

if.else81:                                        ; preds = %entry
  %sub = add nsw i32 %call1, -16
  %add25 = add nsw i32 %offset, 8
  %mul26 = mul nsw i32 %add25, %matrix_dim
  %add27 = add nsw i32 %mul26, %offset
  %add31 = add nsw i32 %add27, %sub
  %arrayidx32 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31
  %84 = bitcast float addrspace(1)* %arrayidx32 to i32 addrspace(1)*
  %85 = load i32, i32 addrspace(1)* %84, align 4, !tbaa !8
  %add34 = add nsw i32 %call1, 112
  %arrayidx35 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34
  %86 = bitcast float addrspace(3)* %arrayidx35 to i32 addrspace(3)*
  store i32 %85, i32 addrspace(3)* %86, align 4, !tbaa !8
  %add36 = add nsw i32 %add27, %matrix_dim
  %add31.1 = add nsw i32 %add36, %sub
  %arrayidx32.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.1
  %87 = bitcast float addrspace(1)* %arrayidx32.1 to i32 addrspace(1)*
  %88 = load i32, i32 addrspace(1)* %87, align 4, !tbaa !8
  %add34.1 = add nsw i32 %call1, 128
  %arrayidx35.1 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.1
  %89 = bitcast float addrspace(3)* %arrayidx35.1 to i32 addrspace(3)*
  store i32 %88, i32 addrspace(3)* %89, align 4, !tbaa !8
  %add36.1 = add nsw i32 %add36, %matrix_dim
  %add31.2 = add nsw i32 %add36.1, %sub
  %arrayidx32.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.2
  %90 = bitcast float addrspace(1)* %arrayidx32.2 to i32 addrspace(1)*
  %91 = load i32, i32 addrspace(1)* %90, align 4, !tbaa !8
  %add34.2 = add nsw i32 %call1, 144
  %arrayidx35.2 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.2
  %92 = bitcast float addrspace(3)* %arrayidx35.2 to i32 addrspace(3)*
  store i32 %91, i32 addrspace(3)* %92, align 4, !tbaa !8
  %add36.2 = add nsw i32 %add36.1, %matrix_dim
  %add31.3 = add nsw i32 %add36.2, %sub
  %arrayidx32.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.3
  %93 = bitcast float addrspace(1)* %arrayidx32.3 to i32 addrspace(1)*
  %94 = load i32, i32 addrspace(1)* %93, align 4, !tbaa !8
  %add34.3 = add nsw i32 %call1, 160
  %arrayidx35.3 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.3
  %95 = bitcast float addrspace(3)* %arrayidx35.3 to i32 addrspace(3)*
  store i32 %94, i32 addrspace(3)* %95, align 4, !tbaa !8
  %add36.3 = add nsw i32 %add36.2, %matrix_dim
  %add31.4 = add nsw i32 %add36.3, %sub
  %arrayidx32.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.4
  %96 = bitcast float addrspace(1)* %arrayidx32.4 to i32 addrspace(1)*
  %97 = load i32, i32 addrspace(1)* %96, align 4, !tbaa !8
  %add34.4 = add nsw i32 %call1, 176
  %arrayidx35.4 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.4
  %98 = bitcast float addrspace(3)* %arrayidx35.4 to i32 addrspace(3)*
  store i32 %97, i32 addrspace(3)* %98, align 4, !tbaa !8
  %add36.4 = add nsw i32 %add36.3, %matrix_dim
  %add31.5 = add nsw i32 %add36.4, %sub
  %arrayidx32.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.5
  %99 = bitcast float addrspace(1)* %arrayidx32.5 to i32 addrspace(1)*
  %100 = load i32, i32 addrspace(1)* %99, align 4, !tbaa !8
  %add34.5 = add nsw i32 %call1, 192
  %arrayidx35.5 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.5
  %101 = bitcast float addrspace(3)* %arrayidx35.5 to i32 addrspace(3)*
  store i32 %100, i32 addrspace(3)* %101, align 4, !tbaa !8
  %add36.5 = add nsw i32 %add36.4, %matrix_dim
  %add31.6 = add nsw i32 %add36.5, %sub
  %arrayidx32.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.6
  %102 = bitcast float addrspace(1)* %arrayidx32.6 to i32 addrspace(1)*
  %103 = load i32, i32 addrspace(1)* %102, align 4, !tbaa !8
  %add34.6 = add nsw i32 %call1, 208
  %arrayidx35.6 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.6
  %104 = bitcast float addrspace(3)* %arrayidx35.6 to i32 addrspace(3)*
  store i32 %103, i32 addrspace(3)* %104, align 4, !tbaa !8
  %add36.6 = add nsw i32 %add36.5, %matrix_dim
  %add31.7 = add nsw i32 %add36.6, %sub
  %arrayidx32.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add31.7
  %105 = bitcast float addrspace(1)* %arrayidx32.7 to i32 addrspace(1)*
  %106 = load i32, i32 addrspace(1)* %105, align 4, !tbaa !8
  %add34.7 = add nsw i32 %call1, 224
  %arrayidx35.7 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add34.7
  %107 = bitcast float addrspace(3)* %arrayidx35.7 to i32 addrspace(3)*
  store i32 %106, i32 addrspace(3)* %107, align 4, !tbaa !8
  %add40 = shl i32 %call, 4
  %mul41 = add i32 %offset, 16
  %add42 = add i32 %mul41, %add40
  %mul43 = mul nsw i32 %add42, %matrix_dim
  %add44 = add nsw i32 %mul43, %offset
  %add48 = add nsw i32 %add44, %sub
  %arrayidx49 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48
  %108 = bitcast float addrspace(1)* %arrayidx49 to i32 addrspace(1)*
  %109 = load i32, i32 addrspace(1)* %108, align 4, !tbaa !8
  %arrayidx52 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %sub
  %110 = bitcast float addrspace(3)* %arrayidx52 to i32 addrspace(3)*
  store i32 %109, i32 addrspace(3)* %110, align 4, !tbaa !8
  %add53 = add nsw i32 %add44, %matrix_dim
  %add48.1 = add nsw i32 %add53, %sub
  %arrayidx49.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.1
  %111 = bitcast float addrspace(1)* %arrayidx49.1 to i32 addrspace(1)*
  %112 = load i32, i32 addrspace(1)* %111, align 4, !tbaa !8
  %arrayidx52.1 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %call1
  %113 = bitcast float addrspace(3)* %arrayidx52.1 to i32 addrspace(3)*
  store i32 %112, i32 addrspace(3)* %113, align 4, !tbaa !8
  %add53.1 = add nsw i32 %add53, %matrix_dim
  %add48.2 = add nsw i32 %add53.1, %sub
  %arrayidx49.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.2
  %114 = bitcast float addrspace(1)* %arrayidx49.2 to i32 addrspace(1)*
  %115 = load i32, i32 addrspace(1)* %114, align 4, !tbaa !8
  %add51.2 = add nsw i32 %call1, 16
  %arrayidx52.2 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.2
  %116 = bitcast float addrspace(3)* %arrayidx52.2 to i32 addrspace(3)*
  store i32 %115, i32 addrspace(3)* %116, align 4, !tbaa !8
  %add53.2 = add nsw i32 %add53.1, %matrix_dim
  %add48.3 = add nsw i32 %add53.2, %sub
  %arrayidx49.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.3
  %117 = bitcast float addrspace(1)* %arrayidx49.3 to i32 addrspace(1)*
  %118 = load i32, i32 addrspace(1)* %117, align 4, !tbaa !8
  %add51.3 = add nsw i32 %call1, 32
  %arrayidx52.3 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.3
  %119 = bitcast float addrspace(3)* %arrayidx52.3 to i32 addrspace(3)*
  store i32 %118, i32 addrspace(3)* %119, align 4, !tbaa !8
  %add53.3 = add nsw i32 %add53.2, %matrix_dim
  %add48.4 = add nsw i32 %add53.3, %sub
  %arrayidx49.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.4
  %120 = bitcast float addrspace(1)* %arrayidx49.4 to i32 addrspace(1)*
  %121 = load i32, i32 addrspace(1)* %120, align 4, !tbaa !8
  %add51.4 = add nsw i32 %call1, 48
  %arrayidx52.4 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.4
  %122 = bitcast float addrspace(3)* %arrayidx52.4 to i32 addrspace(3)*
  store i32 %121, i32 addrspace(3)* %122, align 4, !tbaa !8
  %add53.4 = add nsw i32 %add53.3, %matrix_dim
  %add48.5 = add nsw i32 %add53.4, %sub
  %arrayidx49.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.5
  %123 = bitcast float addrspace(1)* %arrayidx49.5 to i32 addrspace(1)*
  %124 = load i32, i32 addrspace(1)* %123, align 4, !tbaa !8
  %add51.5 = add nsw i32 %call1, 64
  %arrayidx52.5 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.5
  %125 = bitcast float addrspace(3)* %arrayidx52.5 to i32 addrspace(3)*
  store i32 %124, i32 addrspace(3)* %125, align 4, !tbaa !8
  %add53.5 = add nsw i32 %add53.4, %matrix_dim
  %add48.6 = add nsw i32 %add53.5, %sub
  %arrayidx49.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.6
  %126 = bitcast float addrspace(1)* %arrayidx49.6 to i32 addrspace(1)*
  %127 = load i32, i32 addrspace(1)* %126, align 4, !tbaa !8
  %add51.6 = add nsw i32 %call1, 80
  %arrayidx52.6 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.6
  %128 = bitcast float addrspace(3)* %arrayidx52.6 to i32 addrspace(3)*
  store i32 %127, i32 addrspace(3)* %128, align 4, !tbaa !8
  %add53.6 = add nsw i32 %add53.5, %matrix_dim
  %add48.7 = add nsw i32 %add53.6, %sub
  %arrayidx49.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.7
  %129 = bitcast float addrspace(1)* %arrayidx49.7 to i32 addrspace(1)*
  %130 = load i32, i32 addrspace(1)* %129, align 4, !tbaa !8
  %add51.7 = add nsw i32 %call1, 96
  %arrayidx52.7 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add51.7
  %131 = bitcast float addrspace(3)* %arrayidx52.7 to i32 addrspace(3)*
  store i32 %130, i32 addrspace(3)* %131, align 4, !tbaa !8
  %add53.7 = add nsw i32 %add53.6, %matrix_dim
  %add48.8 = add nsw i32 %add53.7, %sub
  %arrayidx49.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.8
  %132 = bitcast float addrspace(1)* %arrayidx49.8 to i32 addrspace(1)*
  %133 = load i32, i32 addrspace(1)* %132, align 4, !tbaa !8
  %arrayidx52.8 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34
  %134 = bitcast float addrspace(3)* %arrayidx52.8 to i32 addrspace(3)*
  store i32 %133, i32 addrspace(3)* %134, align 4, !tbaa !8
  %add53.8 = add nsw i32 %add53.7, %matrix_dim
  %add48.9 = add nsw i32 %add53.8, %sub
  %arrayidx49.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.9
  %135 = bitcast float addrspace(1)* %arrayidx49.9 to i32 addrspace(1)*
  %136 = load i32, i32 addrspace(1)* %135, align 4, !tbaa !8
  %arrayidx52.9 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.1
  %137 = bitcast float addrspace(3)* %arrayidx52.9 to i32 addrspace(3)*
  store i32 %136, i32 addrspace(3)* %137, align 4, !tbaa !8
  %add53.9 = add nsw i32 %add53.8, %matrix_dim
  %add48.10 = add nsw i32 %add53.9, %sub
  %arrayidx49.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.10
  %138 = bitcast float addrspace(1)* %arrayidx49.10 to i32 addrspace(1)*
  %139 = load i32, i32 addrspace(1)* %138, align 4, !tbaa !8
  %arrayidx52.10 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.2
  %140 = bitcast float addrspace(3)* %arrayidx52.10 to i32 addrspace(3)*
  store i32 %139, i32 addrspace(3)* %140, align 4, !tbaa !8
  %add53.10 = add nsw i32 %add53.9, %matrix_dim
  %add48.11 = add nsw i32 %add53.10, %sub
  %arrayidx49.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.11
  %141 = bitcast float addrspace(1)* %arrayidx49.11 to i32 addrspace(1)*
  %142 = load i32, i32 addrspace(1)* %141, align 4, !tbaa !8
  %arrayidx52.11 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.3
  %143 = bitcast float addrspace(3)* %arrayidx52.11 to i32 addrspace(3)*
  store i32 %142, i32 addrspace(3)* %143, align 4, !tbaa !8
  %add53.11 = add nsw i32 %add53.10, %matrix_dim
  %add48.12 = add nsw i32 %add53.11, %sub
  %arrayidx49.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.12
  %144 = bitcast float addrspace(1)* %arrayidx49.12 to i32 addrspace(1)*
  %145 = load i32, i32 addrspace(1)* %144, align 4, !tbaa !8
  %arrayidx52.12 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.4
  %146 = bitcast float addrspace(3)* %arrayidx52.12 to i32 addrspace(3)*
  store i32 %145, i32 addrspace(3)* %146, align 4, !tbaa !8
  %add53.12 = add nsw i32 %add53.11, %matrix_dim
  %add48.13 = add nsw i32 %add53.12, %sub
  %arrayidx49.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.13
  %147 = bitcast float addrspace(1)* %arrayidx49.13 to i32 addrspace(1)*
  %148 = load i32, i32 addrspace(1)* %147, align 4, !tbaa !8
  %arrayidx52.13 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.5
  %149 = bitcast float addrspace(3)* %arrayidx52.13 to i32 addrspace(3)*
  store i32 %148, i32 addrspace(3)* %149, align 4, !tbaa !8
  %add53.13 = add nsw i32 %add53.12, %matrix_dim
  %add48.14 = add nsw i32 %add53.13, %sub
  %arrayidx49.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.14
  %150 = bitcast float addrspace(1)* %arrayidx49.14 to i32 addrspace(1)*
  %151 = load i32, i32 addrspace(1)* %150, align 4, !tbaa !8
  %arrayidx52.14 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.6
  %152 = bitcast float addrspace(3)* %arrayidx52.14 to i32 addrspace(3)*
  store i32 %151, i32 addrspace(3)* %152, align 4, !tbaa !8
  %add53.14 = add nsw i32 %add53.13, %matrix_dim
  %add48.15 = add nsw i32 %add53.14, %sub
  %arrayidx49.15 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add48.15
  %153 = bitcast float addrspace(1)* %arrayidx49.15 to i32 addrspace(1)*
  %154 = load i32, i32 addrspace(1)* %153, align 4, !tbaa !8
  %arrayidx52.15 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add34.7
  %155 = bitcast float addrspace(3)* %arrayidx52.15 to i32 addrspace(3)*
  store i32 %154, i32 addrspace(3)* %155, align 4, !tbaa !8
  tail call void @barrier(i32 1) #3
  %sub82 = shl i32 %call1, 4
  %mul106 = add i32 %sub82, -256
  br label %for.cond86.preheader

for.cond86.preheader:                             ; preds = %for.end102, %if.else81
  %indvars.iv293 = phi i32 [ 0, %if.else81 ], [ %indvars.iv.next294, %for.end102 ]
  %cmp87278 = icmp sgt i32 %indvars.iv293, 0
  %add97 = add nsw i32 %indvars.iv293, %mul106
  %arrayidx98 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add97
  br i1 %cmp87278, label %for.body88.lr.ph, label %for.end102

for.body88.lr.ph:                                 ; preds = %for.cond86.preheader
  %.pre = load float, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  %xtraiter307 = and i32 %indvars.iv293, 1
  %156 = icmp eq i32 %indvars.iv293, 1
  br i1 %156, label %for.end102.loopexit.unr-lcssa, label %for.body88.lr.ph.new

for.body88.lr.ph.new:                             ; preds = %for.body88.lr.ph
  %unroll_iter310 = sub i32 %indvars.iv293, %xtraiter307
  br label %for.body88

for.body88:                                       ; preds = %for.body88, %for.body88.lr.ph.new
  %157 = phi float [ %.pre, %for.body88.lr.ph.new ], [ %163, %for.body88 ]
  %j.1279 = phi i32 [ 0, %for.body88.lr.ph.new ], [ %inc101.1, %for.body88 ]
  %niter311 = phi i32 [ %unroll_iter310, %for.body88.lr.ph.new ], [ %niter311.nsub.1, %for.body88 ]
  %add90 = add nuw nsw i32 %j.1279, %mul106
  %arrayidx91 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add90
  %158 = load float, float addrspace(3)* %arrayidx91, align 4, !tbaa !8
  %mul92 = shl i32 %j.1279, 4
  %add93 = add nuw nsw i32 %mul92, %indvars.iv293
  %arrayidx94 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add93
  %159 = load float, float addrspace(3)* %arrayidx94, align 4, !tbaa !8
  %neg99 = fsub float -0.000000e+00, %158
  %160 = tail call float @llvm.fmuladd.f32(float %neg99, float %159, float %157)
  store float %160, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  %inc101 = or i32 %j.1279, 1
  %add90.1 = add nuw nsw i32 %inc101, %mul106
  %arrayidx91.1 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add90.1
  %161 = load float, float addrspace(3)* %arrayidx91.1, align 4, !tbaa !8
  %mul92.1 = shl i32 %inc101, 4
  %add93.1 = add nuw nsw i32 %mul92.1, %indvars.iv293
  %arrayidx94.1 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add93.1
  %162 = load float, float addrspace(3)* %arrayidx94.1, align 4, !tbaa !8
  %neg99.1 = fsub float -0.000000e+00, %161
  %163 = tail call float @llvm.fmuladd.f32(float %neg99.1, float %162, float %160)
  store float %163, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  %inc101.1 = add nsw i32 %j.1279, 2
  %niter311.nsub.1 = add i32 %niter311, -2
  %niter311.ncmp.1 = icmp eq i32 %niter311.nsub.1, 0
  br i1 %niter311.ncmp.1, label %for.end102.loopexit.unr-lcssa.loopexit, label %for.body88

for.end102.loopexit.unr-lcssa.loopexit:           ; preds = %for.body88
  br label %for.end102.loopexit.unr-lcssa

for.end102.loopexit.unr-lcssa:                    ; preds = %for.end102.loopexit.unr-lcssa.loopexit, %for.body88.lr.ph
  %.unr308 = phi float [ %.pre, %for.body88.lr.ph ], [ %163, %for.end102.loopexit.unr-lcssa.loopexit ]
  %j.1279.unr = phi i32 [ 0, %for.body88.lr.ph ], [ %inc101.1, %for.end102.loopexit.unr-lcssa.loopexit ]
  %lcmp.mod309 = icmp eq i32 %xtraiter307, 0
  br i1 %lcmp.mod309, label %for.end102.loopexit, label %for.body88.epil.preheader

for.body88.epil.preheader:                        ; preds = %for.end102.loopexit.unr-lcssa
  br label %for.body88.epil

for.body88.epil:                                  ; preds = %for.body88.epil.preheader
  %add90.epil = add nuw nsw i32 %j.1279.unr, %mul106
  %arrayidx91.epil = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add90.epil
  %164 = load float, float addrspace(3)* %arrayidx91.epil, align 4, !tbaa !8
  %mul92.epil = shl i32 %j.1279.unr, 4
  %add93.epil = add nuw nsw i32 %mul92.epil, %indvars.iv293
  %arrayidx94.epil = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add93.epil
  %165 = load float, float addrspace(3)* %arrayidx94.epil, align 4, !tbaa !8
  %neg99.epil = fsub float -0.000000e+00, %164
  %166 = tail call float @llvm.fmuladd.f32(float %neg99.epil, float %165, float %.unr308)
  store float %166, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  br label %for.end102.loopexit.epilog-lcssa

for.end102.loopexit.epilog-lcssa:                 ; preds = %for.body88.epil
  br label %for.end102.loopexit

for.end102.loopexit:                              ; preds = %for.end102.loopexit.unr-lcssa, %for.end102.loopexit.epilog-lcssa
  br label %for.end102

for.end102:                                       ; preds = %for.end102.loopexit, %for.cond86.preheader
  %add104 = mul nuw nsw i32 %indvars.iv293, 17
  %arrayidx105 = getelementptr inbounds float, float addrspace(3)* %dia, i32 %add104
  %167 = load float, float addrspace(3)* %arrayidx105, align 4, !tbaa !8
  %168 = load float, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  %div = fdiv float %168, %167, !fpmath !12
  store float %div, float addrspace(3)* %arrayidx98, align 4, !tbaa !8
  %indvars.iv.next294 = add nuw nsw i32 %indvars.iv293, 1
  %exitcond296 = icmp eq i32 %indvars.iv.next294, 16
  br i1 %exitcond296, label %if.end112.loopexit306, label %for.cond86.preheader

if.end112.loopexit:                               ; preds = %for.inc78
  br label %if.end112

if.end112.loopexit306:                            ; preds = %for.end102
  br label %if.end112

if.end112:                                        ; preds = %if.end112.loopexit306, %if.end112.loopexit
  tail call void @barrier(i32 1) #3
  br i1 %cmp, label %if.then114, label %if.else133

if.then114:                                       ; preds = %if.end112
  %add115 = add nsw i32 %offset, 1
  %mul116 = mul nsw i32 %add115, %matrix_dim
  %add117 = add nsw i32 %mul116, %offset
  %add124 = shl i32 %call, 4
  %mul125 = add i32 %add124, 16
  %add126 = add i32 %mul125, %call1
  %add122 = add nsw i32 %call1, 16
  %arrayidx123 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122
  %169 = bitcast float addrspace(3)* %arrayidx123 to i32 addrspace(3)*
  %170 = load i32, i32 addrspace(3)* %169, align 4, !tbaa !8
  %add127 = add i32 %add126, %add117
  %arrayidx128 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127
  %171 = bitcast float addrspace(1)* %arrayidx128 to i32 addrspace(1)*
  store i32 %170, i32 addrspace(1)* %171, align 4, !tbaa !8
  %add129 = add nsw i32 %add117, %matrix_dim
  %add122.1 = add nsw i32 %call1, 32
  %arrayidx123.1 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.1
  %172 = bitcast float addrspace(3)* %arrayidx123.1 to i32 addrspace(3)*
  %173 = load i32, i32 addrspace(3)* %172, align 4, !tbaa !8
  %add127.1 = add i32 %add126, %add129
  %arrayidx128.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.1
  %174 = bitcast float addrspace(1)* %arrayidx128.1 to i32 addrspace(1)*
  store i32 %173, i32 addrspace(1)* %174, align 4, !tbaa !8
  %add129.1 = add nsw i32 %add129, %matrix_dim
  %add122.2 = add nsw i32 %call1, 48
  %arrayidx123.2 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.2
  %175 = bitcast float addrspace(3)* %arrayidx123.2 to i32 addrspace(3)*
  %176 = load i32, i32 addrspace(3)* %175, align 4, !tbaa !8
  %add127.2 = add i32 %add126, %add129.1
  %arrayidx128.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.2
  %177 = bitcast float addrspace(1)* %arrayidx128.2 to i32 addrspace(1)*
  store i32 %176, i32 addrspace(1)* %177, align 4, !tbaa !8
  %add129.2 = add nsw i32 %add129.1, %matrix_dim
  %add122.3 = add nsw i32 %call1, 64
  %arrayidx123.3 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.3
  %178 = bitcast float addrspace(3)* %arrayidx123.3 to i32 addrspace(3)*
  %179 = load i32, i32 addrspace(3)* %178, align 4, !tbaa !8
  %add127.3 = add i32 %add126, %add129.2
  %arrayidx128.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.3
  %180 = bitcast float addrspace(1)* %arrayidx128.3 to i32 addrspace(1)*
  store i32 %179, i32 addrspace(1)* %180, align 4, !tbaa !8
  %add129.3 = add nsw i32 %add129.2, %matrix_dim
  %add122.4 = add nsw i32 %call1, 80
  %arrayidx123.4 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.4
  %181 = bitcast float addrspace(3)* %arrayidx123.4 to i32 addrspace(3)*
  %182 = load i32, i32 addrspace(3)* %181, align 4, !tbaa !8
  %add127.4 = add i32 %add126, %add129.3
  %arrayidx128.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.4
  %183 = bitcast float addrspace(1)* %arrayidx128.4 to i32 addrspace(1)*
  store i32 %182, i32 addrspace(1)* %183, align 4, !tbaa !8
  %add129.4 = add nsw i32 %add129.3, %matrix_dim
  %add122.5 = add nsw i32 %call1, 96
  %arrayidx123.5 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.5
  %184 = bitcast float addrspace(3)* %arrayidx123.5 to i32 addrspace(3)*
  %185 = load i32, i32 addrspace(3)* %184, align 4, !tbaa !8
  %add127.5 = add i32 %add126, %add129.4
  %arrayidx128.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.5
  %186 = bitcast float addrspace(1)* %arrayidx128.5 to i32 addrspace(1)*
  store i32 %185, i32 addrspace(1)* %186, align 4, !tbaa !8
  %add129.5 = add nsw i32 %add129.4, %matrix_dim
  %add122.6 = add nsw i32 %call1, 112
  %arrayidx123.6 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.6
  %187 = bitcast float addrspace(3)* %arrayidx123.6 to i32 addrspace(3)*
  %188 = load i32, i32 addrspace(3)* %187, align 4, !tbaa !8
  %add127.6 = add i32 %add126, %add129.5
  %arrayidx128.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.6
  %189 = bitcast float addrspace(1)* %arrayidx128.6 to i32 addrspace(1)*
  store i32 %188, i32 addrspace(1)* %189, align 4, !tbaa !8
  %add129.6 = add nsw i32 %add129.5, %matrix_dim
  %add122.7 = add nsw i32 %call1, 128
  %arrayidx123.7 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.7
  %190 = bitcast float addrspace(3)* %arrayidx123.7 to i32 addrspace(3)*
  %191 = load i32, i32 addrspace(3)* %190, align 4, !tbaa !8
  %add127.7 = add i32 %add126, %add129.6
  %arrayidx128.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.7
  %192 = bitcast float addrspace(1)* %arrayidx128.7 to i32 addrspace(1)*
  store i32 %191, i32 addrspace(1)* %192, align 4, !tbaa !8
  %add129.7 = add nsw i32 %add129.6, %matrix_dim
  %add122.8 = add nsw i32 %call1, 144
  %arrayidx123.8 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.8
  %193 = bitcast float addrspace(3)* %arrayidx123.8 to i32 addrspace(3)*
  %194 = load i32, i32 addrspace(3)* %193, align 4, !tbaa !8
  %add127.8 = add i32 %add126, %add129.7
  %arrayidx128.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.8
  %195 = bitcast float addrspace(1)* %arrayidx128.8 to i32 addrspace(1)*
  store i32 %194, i32 addrspace(1)* %195, align 4, !tbaa !8
  %add129.8 = add nsw i32 %add129.7, %matrix_dim
  %add122.9 = add nsw i32 %call1, 160
  %arrayidx123.9 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.9
  %196 = bitcast float addrspace(3)* %arrayidx123.9 to i32 addrspace(3)*
  %197 = load i32, i32 addrspace(3)* %196, align 4, !tbaa !8
  %add127.9 = add i32 %add126, %add129.8
  %arrayidx128.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.9
  %198 = bitcast float addrspace(1)* %arrayidx128.9 to i32 addrspace(1)*
  store i32 %197, i32 addrspace(1)* %198, align 4, !tbaa !8
  %add129.9 = add nsw i32 %add129.8, %matrix_dim
  %add122.10 = add nsw i32 %call1, 176
  %arrayidx123.10 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.10
  %199 = bitcast float addrspace(3)* %arrayidx123.10 to i32 addrspace(3)*
  %200 = load i32, i32 addrspace(3)* %199, align 4, !tbaa !8
  %add127.10 = add i32 %add126, %add129.9
  %arrayidx128.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.10
  %201 = bitcast float addrspace(1)* %arrayidx128.10 to i32 addrspace(1)*
  store i32 %200, i32 addrspace(1)* %201, align 4, !tbaa !8
  %add129.10 = add nsw i32 %add129.9, %matrix_dim
  %add122.11 = add nsw i32 %call1, 192
  %arrayidx123.11 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.11
  %202 = bitcast float addrspace(3)* %arrayidx123.11 to i32 addrspace(3)*
  %203 = load i32, i32 addrspace(3)* %202, align 4, !tbaa !8
  %add127.11 = add i32 %add126, %add129.10
  %arrayidx128.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.11
  %204 = bitcast float addrspace(1)* %arrayidx128.11 to i32 addrspace(1)*
  store i32 %203, i32 addrspace(1)* %204, align 4, !tbaa !8
  %add129.11 = add nsw i32 %add129.10, %matrix_dim
  %add122.12 = add nsw i32 %call1, 208
  %arrayidx123.12 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.12
  %205 = bitcast float addrspace(3)* %arrayidx123.12 to i32 addrspace(3)*
  %206 = load i32, i32 addrspace(3)* %205, align 4, !tbaa !8
  %add127.12 = add i32 %add126, %add129.11
  %arrayidx128.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.12
  %207 = bitcast float addrspace(1)* %arrayidx128.12 to i32 addrspace(1)*
  store i32 %206, i32 addrspace(1)* %207, align 4, !tbaa !8
  %add129.12 = add nsw i32 %add129.11, %matrix_dim
  %add122.13 = add nsw i32 %call1, 224
  %arrayidx123.13 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.13
  %208 = bitcast float addrspace(3)* %arrayidx123.13 to i32 addrspace(3)*
  %209 = load i32, i32 addrspace(3)* %208, align 4, !tbaa !8
  %add127.13 = add i32 %add126, %add129.12
  %arrayidx128.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.13
  %210 = bitcast float addrspace(1)* %arrayidx128.13 to i32 addrspace(1)*
  store i32 %209, i32 addrspace(1)* %210, align 4, !tbaa !8
  %add129.13 = add nsw i32 %add129.12, %matrix_dim
  %add122.14 = add nsw i32 %call1, 240
  %arrayidx123.14 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add122.14
  %211 = bitcast float addrspace(3)* %arrayidx123.14 to i32 addrspace(3)*
  %212 = load i32, i32 addrspace(3)* %211, align 4, !tbaa !8
  %add127.14 = add i32 %add126, %add129.13
  %arrayidx128.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add127.14
  %213 = bitcast float addrspace(1)* %arrayidx128.14 to i32 addrspace(1)*
  store i32 %212, i32 addrspace(1)* %213, align 4, !tbaa !8
  br label %if.end152

if.else133:                                       ; preds = %if.end112
  %sub134 = add nsw i32 %call1, -16
  %add135 = shl i32 %call, 4
  %mul136 = add i32 %offset, 16
  %add137 = add i32 %mul136, %add135
  %mul138 = mul nsw i32 %add137, %matrix_dim
  %add139 = add nsw i32 %mul138, %offset
  %arrayidx145 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %sub134
  %214 = bitcast float addrspace(3)* %arrayidx145 to i32 addrspace(3)*
  %215 = load i32, i32 addrspace(3)* %214, align 4, !tbaa !8
  %add146 = add nsw i32 %add139, %sub134
  %arrayidx147 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146
  %216 = bitcast float addrspace(1)* %arrayidx147 to i32 addrspace(1)*
  store i32 %215, i32 addrspace(1)* %216, align 4, !tbaa !8
  %add148 = add nsw i32 %add139, %matrix_dim
  %arrayidx145.1 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %call1
  %217 = bitcast float addrspace(3)* %arrayidx145.1 to i32 addrspace(3)*
  %218 = load i32, i32 addrspace(3)* %217, align 4, !tbaa !8
  %add146.1 = add nsw i32 %add148, %sub134
  %arrayidx147.1 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.1
  %219 = bitcast float addrspace(1)* %arrayidx147.1 to i32 addrspace(1)*
  store i32 %218, i32 addrspace(1)* %219, align 4, !tbaa !8
  %add148.1 = add nsw i32 %add148, %matrix_dim
  %add144.2 = add nsw i32 %call1, 16
  %arrayidx145.2 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.2
  %220 = bitcast float addrspace(3)* %arrayidx145.2 to i32 addrspace(3)*
  %221 = load i32, i32 addrspace(3)* %220, align 4, !tbaa !8
  %add146.2 = add nsw i32 %add148.1, %sub134
  %arrayidx147.2 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.2
  %222 = bitcast float addrspace(1)* %arrayidx147.2 to i32 addrspace(1)*
  store i32 %221, i32 addrspace(1)* %222, align 4, !tbaa !8
  %add148.2 = add nsw i32 %add148.1, %matrix_dim
  %add144.3 = add nsw i32 %call1, 32
  %arrayidx145.3 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.3
  %223 = bitcast float addrspace(3)* %arrayidx145.3 to i32 addrspace(3)*
  %224 = load i32, i32 addrspace(3)* %223, align 4, !tbaa !8
  %add146.3 = add nsw i32 %add148.2, %sub134
  %arrayidx147.3 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.3
  %225 = bitcast float addrspace(1)* %arrayidx147.3 to i32 addrspace(1)*
  store i32 %224, i32 addrspace(1)* %225, align 4, !tbaa !8
  %add148.3 = add nsw i32 %add148.2, %matrix_dim
  %add144.4 = add nsw i32 %call1, 48
  %arrayidx145.4 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.4
  %226 = bitcast float addrspace(3)* %arrayidx145.4 to i32 addrspace(3)*
  %227 = load i32, i32 addrspace(3)* %226, align 4, !tbaa !8
  %add146.4 = add nsw i32 %add148.3, %sub134
  %arrayidx147.4 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.4
  %228 = bitcast float addrspace(1)* %arrayidx147.4 to i32 addrspace(1)*
  store i32 %227, i32 addrspace(1)* %228, align 4, !tbaa !8
  %add148.4 = add nsw i32 %add148.3, %matrix_dim
  %add144.5 = add nsw i32 %call1, 64
  %arrayidx145.5 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.5
  %229 = bitcast float addrspace(3)* %arrayidx145.5 to i32 addrspace(3)*
  %230 = load i32, i32 addrspace(3)* %229, align 4, !tbaa !8
  %add146.5 = add nsw i32 %add148.4, %sub134
  %arrayidx147.5 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.5
  %231 = bitcast float addrspace(1)* %arrayidx147.5 to i32 addrspace(1)*
  store i32 %230, i32 addrspace(1)* %231, align 4, !tbaa !8
  %add148.5 = add nsw i32 %add148.4, %matrix_dim
  %add144.6 = add nsw i32 %call1, 80
  %arrayidx145.6 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.6
  %232 = bitcast float addrspace(3)* %arrayidx145.6 to i32 addrspace(3)*
  %233 = load i32, i32 addrspace(3)* %232, align 4, !tbaa !8
  %add146.6 = add nsw i32 %add148.5, %sub134
  %arrayidx147.6 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.6
  %234 = bitcast float addrspace(1)* %arrayidx147.6 to i32 addrspace(1)*
  store i32 %233, i32 addrspace(1)* %234, align 4, !tbaa !8
  %add148.6 = add nsw i32 %add148.5, %matrix_dim
  %add144.7 = add nsw i32 %call1, 96
  %arrayidx145.7 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.7
  %235 = bitcast float addrspace(3)* %arrayidx145.7 to i32 addrspace(3)*
  %236 = load i32, i32 addrspace(3)* %235, align 4, !tbaa !8
  %add146.7 = add nsw i32 %add148.6, %sub134
  %arrayidx147.7 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.7
  %237 = bitcast float addrspace(1)* %arrayidx147.7 to i32 addrspace(1)*
  store i32 %236, i32 addrspace(1)* %237, align 4, !tbaa !8
  %add148.7 = add nsw i32 %add148.6, %matrix_dim
  %add144.8 = add nsw i32 %call1, 112
  %arrayidx145.8 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.8
  %238 = bitcast float addrspace(3)* %arrayidx145.8 to i32 addrspace(3)*
  %239 = load i32, i32 addrspace(3)* %238, align 4, !tbaa !8
  %add146.8 = add nsw i32 %add148.7, %sub134
  %arrayidx147.8 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.8
  %240 = bitcast float addrspace(1)* %arrayidx147.8 to i32 addrspace(1)*
  store i32 %239, i32 addrspace(1)* %240, align 4, !tbaa !8
  %add148.8 = add nsw i32 %add148.7, %matrix_dim
  %add144.9 = add nsw i32 %call1, 128
  %arrayidx145.9 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.9
  %241 = bitcast float addrspace(3)* %arrayidx145.9 to i32 addrspace(3)*
  %242 = load i32, i32 addrspace(3)* %241, align 4, !tbaa !8
  %add146.9 = add nsw i32 %add148.8, %sub134
  %arrayidx147.9 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.9
  %243 = bitcast float addrspace(1)* %arrayidx147.9 to i32 addrspace(1)*
  store i32 %242, i32 addrspace(1)* %243, align 4, !tbaa !8
  %add148.9 = add nsw i32 %add148.8, %matrix_dim
  %add144.10 = add nsw i32 %call1, 144
  %arrayidx145.10 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.10
  %244 = bitcast float addrspace(3)* %arrayidx145.10 to i32 addrspace(3)*
  %245 = load i32, i32 addrspace(3)* %244, align 4, !tbaa !8
  %add146.10 = add nsw i32 %add148.9, %sub134
  %arrayidx147.10 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.10
  %246 = bitcast float addrspace(1)* %arrayidx147.10 to i32 addrspace(1)*
  store i32 %245, i32 addrspace(1)* %246, align 4, !tbaa !8
  %add148.10 = add nsw i32 %add148.9, %matrix_dim
  %add144.11 = add nsw i32 %call1, 160
  %arrayidx145.11 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.11
  %247 = bitcast float addrspace(3)* %arrayidx145.11 to i32 addrspace(3)*
  %248 = load i32, i32 addrspace(3)* %247, align 4, !tbaa !8
  %add146.11 = add nsw i32 %add148.10, %sub134
  %arrayidx147.11 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.11
  %249 = bitcast float addrspace(1)* %arrayidx147.11 to i32 addrspace(1)*
  store i32 %248, i32 addrspace(1)* %249, align 4, !tbaa !8
  %add148.11 = add nsw i32 %add148.10, %matrix_dim
  %add144.12 = add nsw i32 %call1, 176
  %arrayidx145.12 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.12
  %250 = bitcast float addrspace(3)* %arrayidx145.12 to i32 addrspace(3)*
  %251 = load i32, i32 addrspace(3)* %250, align 4, !tbaa !8
  %add146.12 = add nsw i32 %add148.11, %sub134
  %arrayidx147.12 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.12
  %252 = bitcast float addrspace(1)* %arrayidx147.12 to i32 addrspace(1)*
  store i32 %251, i32 addrspace(1)* %252, align 4, !tbaa !8
  %add148.12 = add nsw i32 %add148.11, %matrix_dim
  %add144.13 = add nsw i32 %call1, 192
  %arrayidx145.13 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.13
  %253 = bitcast float addrspace(3)* %arrayidx145.13 to i32 addrspace(3)*
  %254 = load i32, i32 addrspace(3)* %253, align 4, !tbaa !8
  %add146.13 = add nsw i32 %add148.12, %sub134
  %arrayidx147.13 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.13
  %255 = bitcast float addrspace(1)* %arrayidx147.13 to i32 addrspace(1)*
  store i32 %254, i32 addrspace(1)* %255, align 4, !tbaa !8
  %add148.13 = add nsw i32 %add148.12, %matrix_dim
  %add144.14 = add nsw i32 %call1, 208
  %arrayidx145.14 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.14
  %256 = bitcast float addrspace(3)* %arrayidx145.14 to i32 addrspace(3)*
  %257 = load i32, i32 addrspace(3)* %256, align 4, !tbaa !8
  %add146.14 = add nsw i32 %add148.13, %sub134
  %arrayidx147.14 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.14
  %258 = bitcast float addrspace(1)* %arrayidx147.14 to i32 addrspace(1)*
  store i32 %257, i32 addrspace(1)* %258, align 4, !tbaa !8
  %add148.14 = add nsw i32 %add148.13, %matrix_dim
  %add144.15 = add nsw i32 %call1, 224
  %arrayidx145.15 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add144.15
  %259 = bitcast float addrspace(3)* %arrayidx145.15 to i32 addrspace(3)*
  %260 = load i32, i32 addrspace(3)* %259, align 4, !tbaa !8
  %add146.15 = add nsw i32 %add148.14, %sub134
  %arrayidx147.15 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add146.15
  %261 = bitcast float addrspace(1)* %arrayidx147.15 to i32 addrspace(1)*
  store i32 %260, i32 addrspace(1)* %261, align 4, !tbaa !8
  br label %if.end152

if.end152:                                        ; preds = %if.else133, %if.then114
  ret void
}

declare i32 @get_group_id(i32) local_unnamed_addr #1

; Function Attrs: noinline nounwind
define void @lud_internal(float addrspace(1)* nocapture %m, float addrspace(3)* nocapture %peri_row, float addrspace(3)* nocapture %peri_col, i32 %matrix_dim, i32 %offset) local_unnamed_addr #0 !kernel_arg_addr_space !17 !kernel_arg_access_qual !18 !kernel_arg_type !19 !kernel_arg_base_type !19 !kernel_arg_type_qual !20 {
entry:
  %call = tail call i32 @get_group_id(i32 0) #3
  %call1 = tail call i32 @get_group_id(i32 1) #3
  %call2 = tail call i32 @get_local_id(i32 0) #3
  %call3 = tail call i32 @get_local_id(i32 1) #3
  %add = shl i32 %call1, 4
  %add5 = shl i32 %call, 4
  %mul6 = add i32 %offset, 16
  %add7 = add i32 %mul6, %add5
  %add8 = add nsw i32 %call3, %offset
  %mul9 = mul nsw i32 %add8, %matrix_dim
  %add10 = add i32 %add7, %call2
  %add11 = add i32 %add10, %mul9
  %arrayidx = getelementptr inbounds float, float addrspace(1)* %m, i32 %add11
  %0 = bitcast float addrspace(1)* %arrayidx to i32 addrspace(1)*
  %1 = load i32, i32 addrspace(1)* %0, align 4, !tbaa !8
  %mul12 = shl nsw i32 %call3, 4
  %add13 = add nsw i32 %mul12, %call2
  %arrayidx14 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add13
  %2 = bitcast float addrspace(3)* %arrayidx14 to i32 addrspace(3)*
  store i32 %1, i32 addrspace(3)* %2, align 4, !tbaa !8
  %add4 = add i32 %mul6, %add
  %add15 = add i32 %add4, %call3
  %mul16 = mul nsw i32 %add15, %matrix_dim
  %add17 = add i32 %call2, %offset
  %add18 = add i32 %add17, %mul16
  %arrayidx19 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add18
  %3 = bitcast float addrspace(1)* %arrayidx19 to i32 addrspace(1)*
  %4 = load i32, i32 addrspace(1)* %3, align 4, !tbaa !8
  %arrayidx22 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add13
  %5 = bitcast float addrspace(3)* %arrayidx22 to i32 addrspace(3)*
  store i32 %4, i32 addrspace(3)* %5, align 4, !tbaa !8
  tail call void @barrier(i32 1) #3
  %arrayidx25 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %mul12
  %6 = load float, float addrspace(3)* %arrayidx25, align 4, !tbaa !8
  %arrayidx28 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %call2
  %7 = load float, float addrspace(3)* %arrayidx28, align 4, !tbaa !8
  %8 = tail call float @llvm.fmuladd.f32(float %6, float %7, float 0.000000e+00)
  %add24.1 = or i32 %mul12, 1
  %arrayidx25.1 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.1
  %9 = load float, float addrspace(3)* %arrayidx25.1, align 4, !tbaa !8
  %add27.1 = add nsw i32 %call2, 16
  %arrayidx28.1 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.1
  %10 = load float, float addrspace(3)* %arrayidx28.1, align 4, !tbaa !8
  %11 = tail call float @llvm.fmuladd.f32(float %9, float %10, float %8)
  %add24.2 = or i32 %mul12, 2
  %arrayidx25.2 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.2
  %12 = load float, float addrspace(3)* %arrayidx25.2, align 4, !tbaa !8
  %add27.2 = add nsw i32 %call2, 32
  %arrayidx28.2 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.2
  %13 = load float, float addrspace(3)* %arrayidx28.2, align 4, !tbaa !8
  %14 = tail call float @llvm.fmuladd.f32(float %12, float %13, float %11)
  %add24.3 = or i32 %mul12, 3
  %arrayidx25.3 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.3
  %15 = load float, float addrspace(3)* %arrayidx25.3, align 4, !tbaa !8
  %add27.3 = add nsw i32 %call2, 48
  %arrayidx28.3 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.3
  %16 = load float, float addrspace(3)* %arrayidx28.3, align 4, !tbaa !8
  %17 = tail call float @llvm.fmuladd.f32(float %15, float %16, float %14)
  %add24.4 = or i32 %mul12, 4
  %arrayidx25.4 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.4
  %18 = load float, float addrspace(3)* %arrayidx25.4, align 4, !tbaa !8
  %add27.4 = add nsw i32 %call2, 64
  %arrayidx28.4 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.4
  %19 = load float, float addrspace(3)* %arrayidx28.4, align 4, !tbaa !8
  %20 = tail call float @llvm.fmuladd.f32(float %18, float %19, float %17)
  %add24.5 = or i32 %mul12, 5
  %arrayidx25.5 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.5
  %21 = load float, float addrspace(3)* %arrayidx25.5, align 4, !tbaa !8
  %add27.5 = add nsw i32 %call2, 80
  %arrayidx28.5 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.5
  %22 = load float, float addrspace(3)* %arrayidx28.5, align 4, !tbaa !8
  %23 = tail call float @llvm.fmuladd.f32(float %21, float %22, float %20)
  %add24.6 = or i32 %mul12, 6
  %arrayidx25.6 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.6
  %24 = load float, float addrspace(3)* %arrayidx25.6, align 4, !tbaa !8
  %add27.6 = add nsw i32 %call2, 96
  %arrayidx28.6 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.6
  %25 = load float, float addrspace(3)* %arrayidx28.6, align 4, !tbaa !8
  %26 = tail call float @llvm.fmuladd.f32(float %24, float %25, float %23)
  %add24.7 = or i32 %mul12, 7
  %arrayidx25.7 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.7
  %27 = load float, float addrspace(3)* %arrayidx25.7, align 4, !tbaa !8
  %add27.7 = add nsw i32 %call2, 112
  %arrayidx28.7 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.7
  %28 = load float, float addrspace(3)* %arrayidx28.7, align 4, !tbaa !8
  %29 = tail call float @llvm.fmuladd.f32(float %27, float %28, float %26)
  %add24.8 = or i32 %mul12, 8
  %arrayidx25.8 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.8
  %30 = load float, float addrspace(3)* %arrayidx25.8, align 4, !tbaa !8
  %add27.8 = add nsw i32 %call2, 128
  %arrayidx28.8 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.8
  %31 = load float, float addrspace(3)* %arrayidx28.8, align 4, !tbaa !8
  %32 = tail call float @llvm.fmuladd.f32(float %30, float %31, float %29)
  %add24.9 = or i32 %mul12, 9
  %arrayidx25.9 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.9
  %33 = load float, float addrspace(3)* %arrayidx25.9, align 4, !tbaa !8
  %add27.9 = add nsw i32 %call2, 144
  %arrayidx28.9 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.9
  %34 = load float, float addrspace(3)* %arrayidx28.9, align 4, !tbaa !8
  %35 = tail call float @llvm.fmuladd.f32(float %33, float %34, float %32)
  %add24.10 = or i32 %mul12, 10
  %arrayidx25.10 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.10
  %36 = load float, float addrspace(3)* %arrayidx25.10, align 4, !tbaa !8
  %add27.10 = add nsw i32 %call2, 160
  %arrayidx28.10 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.10
  %37 = load float, float addrspace(3)* %arrayidx28.10, align 4, !tbaa !8
  %38 = tail call float @llvm.fmuladd.f32(float %36, float %37, float %35)
  %add24.11 = or i32 %mul12, 11
  %arrayidx25.11 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.11
  %39 = load float, float addrspace(3)* %arrayidx25.11, align 4, !tbaa !8
  %add27.11 = add nsw i32 %call2, 176
  %arrayidx28.11 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.11
  %40 = load float, float addrspace(3)* %arrayidx28.11, align 4, !tbaa !8
  %41 = tail call float @llvm.fmuladd.f32(float %39, float %40, float %38)
  %add24.12 = or i32 %mul12, 12
  %arrayidx25.12 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.12
  %42 = load float, float addrspace(3)* %arrayidx25.12, align 4, !tbaa !8
  %add27.12 = add nsw i32 %call2, 192
  %arrayidx28.12 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.12
  %43 = load float, float addrspace(3)* %arrayidx28.12, align 4, !tbaa !8
  %44 = tail call float @llvm.fmuladd.f32(float %42, float %43, float %41)
  %add24.13 = or i32 %mul12, 13
  %arrayidx25.13 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.13
  %45 = load float, float addrspace(3)* %arrayidx25.13, align 4, !tbaa !8
  %add27.13 = add nsw i32 %call2, 208
  %arrayidx28.13 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.13
  %46 = load float, float addrspace(3)* %arrayidx28.13, align 4, !tbaa !8
  %47 = tail call float @llvm.fmuladd.f32(float %45, float %46, float %44)
  %add24.14 = or i32 %mul12, 14
  %arrayidx25.14 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.14
  %48 = load float, float addrspace(3)* %arrayidx25.14, align 4, !tbaa !8
  %add27.14 = add nsw i32 %call2, 224
  %arrayidx28.14 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.14
  %49 = load float, float addrspace(3)* %arrayidx28.14, align 4, !tbaa !8
  %50 = tail call float @llvm.fmuladd.f32(float %48, float %49, float %47)
  %add24.15 = or i32 %mul12, 15
  %arrayidx25.15 = getelementptr inbounds float, float addrspace(3)* %peri_col, i32 %add24.15
  %51 = load float, float addrspace(3)* %arrayidx25.15, align 4, !tbaa !8
  %add27.15 = add nsw i32 %call2, 240
  %arrayidx28.15 = getelementptr inbounds float, float addrspace(3)* %peri_row, i32 %add27.15
  %52 = load float, float addrspace(3)* %arrayidx28.15, align 4, !tbaa !8
  %53 = tail call float @llvm.fmuladd.f32(float %51, float %52, float %50)
  %add33 = add i32 %add10, %mul16
  %arrayidx34 = getelementptr inbounds float, float addrspace(1)* %m, i32 %add33
  %54 = load float, float addrspace(1)* %arrayidx34, align 4, !tbaa !8
  %sub = fsub float %54, %53
  store float %sub, float addrspace(1)* %arrayidx34, align 4, !tbaa !8
  ret void
}

attributes #0 = { noinline nounwind "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { "disable-tail-calls"="false" "less-precise-fpmad"="false" "no-frame-pointer-elim"="true" "no-frame-pointer-elim-non-leaf" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone }
attributes #3 = { nounwind }

!nvvm.annotations = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{void (float addrspace(1)*, float addrspace(3)*, i32, i32)* @lud_diagonal, !"kernel", i32 1}
!1 = !{void (float addrspace(1)*, float addrspace(3)*, float addrspace(3)*, float addrspace(3)*, i32, i32)* @lud_perimeter, !"kernel", i32 1}
!2 = !{void (float addrspace(1)*, float addrspace(3)*, float addrspace(3)*, i32, i32)* @lud_internal, !"kernel", i32 1}
!3 = !{!"clang version 3.9.0 (tags/RELEASE_390/final)"}
!4 = !{i32 1, i32 3, i32 0, i32 0}
!5 = !{!"none", !"none", !"none", !"none"}
!6 = !{!"float*", !"float*", !"int", !"int"}
!7 = !{!"", !"", !"", !""}
!8 = !{!9, !9, i64 0}
!9 = !{!"float", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = !{float 2.500000e+00}
!13 = !{i32 1, i32 3, i32 3, i32 3, i32 0, i32 0}
!14 = !{!"none", !"none", !"none", !"none", !"none", !"none"}
!15 = !{!"float*", !"float*", !"float*", !"float*", !"int", !"int"}
!16 = !{!"", !"", !"", !"", !"", !""}
!17 = !{i32 1, i32 3, i32 3, i32 0, i32 0}
!18 = !{!"none", !"none", !"none", !"none", !"none"}
!19 = !{!"float*", !"float*", !"float*", !"int", !"int"}
!20 = !{!"", !"", !"", !"", !""}
