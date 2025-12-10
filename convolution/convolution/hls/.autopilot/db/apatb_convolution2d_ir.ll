; ModuleID = 'C:/Users/bdecastr/AHD/convolution/convolution/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>" = type { %"struct.ap_fixed_base<32, 16, true, AP_TRN, AP_WRAP, 0>" }
%"struct.ap_fixed_base<32, 16, true, AP_TRN, AP_WRAP, 0>" = type { %"struct.ssdm_int<32, true>" }
%"struct.ssdm_int<32, true>" = type { i32 }

; Function Attrs: noinline
define void @apatb_convolution2d_ir([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="32" %image, [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull "fpga.decayed.dim.hint"="30" %result, [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* noalias nocapture nonnull readonly "fpga.decayed.dim.hint"="4" %weights) local_unnamed_addr #0 {
entry:
  %0 = bitcast [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %image to [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %1 = call i8* @malloc(i64 12288)
  %image_copy = bitcast i8* %1 to [32 x [32 x [3 x i32]]]*
  %2 = bitcast [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %result to [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %3 = call i8* @malloc(i64 14400)
  %result_copy = bitcast i8* %3 to [30 x [30 x [4 x i32]]]*
  %4 = bitcast [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %weights to [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]*
  %weights_copy = alloca [4 x [3 x [3 x [3 x i32]]]], align 512
  call fastcc void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %0, [32 x [32 x [3 x i32]]]* %image_copy, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %2, [30 x [30 x [4 x i32]]]* %result_copy, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %4, [4 x [3 x [3 x [3 x i32]]]]* nonnull align 512 %weights_copy)
  call void @apatb_convolution2d_hw([32 x [32 x [3 x i32]]]* %image_copy, [30 x [30 x [4 x i32]]]* %result_copy, [4 x [3 x [3 x [3 x i32]]]]* %weights_copy)
  call void @copy_back([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0, [32 x [32 x [3 x i32]]]* %image_copy, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %2, [30 x [30 x [4 x i32]]]* %result_copy, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %4, [4 x [3 x [3 x [3 x i32]]]]* %weights_copy)
  call void @free(i8* %1)
  call void @free(i8* %3)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly, [32 x [32 x [3 x i32]]]*, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly, [30 x [30 x [4 x i32]]]*, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* readonly, [4 x [3 x [3 x [3 x i32]]]]* align 512) unnamed_addr #1 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x i32]]]* %1, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0)
  call fastcc void @"onebyonecpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.30"([30 x [30 x [4 x i32]]]* %3, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %2)
  call fastcc void @"onebyonecpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x [3 x [3 x [3 x i32]]]]* align 512 %5, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %4)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x i32]]]* %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [32 x [3 x i32]]]* %dst, null
  %1 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x i32]]]* nonnull %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [32 x [3 x i32]]]* %dst, [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [32 x [32 x [3 x i32]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [32 x [3 x i32]]], [32 x [32 x [3 x i32]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [3 x i32]]* %3, [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([32 x [3 x i32]]* %dst, [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [32 x [3 x i32]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [32 x [3 x i32]], [32 x [3 x i32]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x i32]* %3, [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [30 x [30 x [4 x i32]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %1 = icmp eq [30 x [30 x [4 x i32]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %dst, [30 x [30 x [4 x i32]]]* nonnull %src, i64 30)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [30 x [30 x [4 x i32]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [30 x [30 x [4 x i32]]]* %src, null
  %1 = icmp eq [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [30 x [30 x [4 x i32]]], [30 x [30 x [4 x i32]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [30 x [4 x i32]]* %3, i64 30)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, [30 x [4 x i32]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [30 x [4 x i32]]* %src, null
  %1 = icmp eq [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [30 x [4 x i32]], [30 x [4 x i32]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [4 x i32]* %3, i64 4)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, [4 x i32]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [4 x i32]* %src, null
  %1 = icmp eq [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [4 x i32], [4 x i32]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i32, i32* %3, align 4
  store i32 %4, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x [3 x [3 x [3 x i32]]]]* align 512 %dst, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [4 x [3 x [3 x [3 x i32]]]]* %dst, null
  %1 = icmp eq [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x [3 x [3 x [3 x i32]]]]* nonnull %dst, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %src, i64 4)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([4 x [3 x [3 x [3 x i32]]]]* %dst, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %src, null
  %1 = icmp eq [4 x [3 x [3 x [3 x i32]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [4 x [3 x [3 x [3 x i32]]]], [4 x [3 x [3 x [3 x i32]]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]], [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x [3 x [3 x i32]]]* %3, [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x [3 x [3 x i32]]]* %dst, [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [3 x [3 x [3 x i32]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x [3 x [3 x i32]]], [3 x [3 x [3 x i32]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x [3 x i32]]* %3, [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x [3 x i32]]* %dst, [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [3 x [3 x i32]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x [3 x i32]], [3 x [3 x i32]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x i32]* %3, [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*, [32 x [32 x [3 x i32]]]* readonly, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*, [30 x [30 x [4 x i32]]]* readonly, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]*, [4 x [3 x [3 x [3 x i32]]]]* readonly align 512) unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.50"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %0, [32 x [32 x [3 x i32]]]* %1)
  call fastcc void @"onebyonecpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %2, [30 x [30 x [4 x i32]]]* %3)
  call fastcc void @"onebyonecpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.6"([4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %4, [4 x [3 x [3 x [3 x i32]]]]* align 512 %5)
  ret void
}

declare i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.6"([4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [4 x [3 x [3 x [3 x i32]]]]* readonly align 512 %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %1 = icmp eq [4 x [3 x [3 x [3 x i32]]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.9"([4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* nonnull %dst, [4 x [3 x [3 x [3 x i32]]]]* nonnull %src, i64 4)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a4a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.9"([4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %dst, [4 x [3 x [3 x [3 x i32]]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [4 x [3 x [3 x [3 x i32]]]]* %src, null
  %1 = icmp eq [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]], [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [4 x [3 x [3 x [3 x i32]]]], [4 x [3 x [3 x [3 x i32]]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.12"([3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst.addr, [3 x [3 x [3 x i32]]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.12"([3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [3 x [3 x [3 x i32]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x [3 x i32]]]* %src, null
  %1 = icmp eq [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [3 x [3 x [3 x i32]]], [3 x [3 x [3 x i32]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.15"([3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [3 x [3 x i32]]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.15"([3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, [3 x [3 x i32]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x [3 x i32]]* %src, null
  %1 = icmp eq [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [3 x [3 x i32]], [3 x [3 x i32]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.18"([3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [3 x i32]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.18"([3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, [3 x i32]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x i32]* %src, null
  %1 = icmp eq [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [3 x i32], [3 x i32]* %src, i64 0, i64 %for.loop.idx8
  %dst.addr.0.0.06 = getelementptr [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %4 = load i32, i32* %3, align 4
  store i32 %4, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([3 x i32]* %dst, [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [3 x i32]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [3 x i32], [3 x i32]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %4, i32* %3, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.30"([30 x [30 x [4 x i32]]]* %dst, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [30 x [30 x [4 x i32]]]* %dst, null
  %1 = icmp eq [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.33"([30 x [30 x [4 x i32]]]* nonnull %dst, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %src, i64 30)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.33"([30 x [30 x [4 x i32]]]* %dst, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, null
  %1 = icmp eq [30 x [30 x [4 x i32]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [30 x [30 x [4 x i32]]], [30 x [30 x [4 x i32]]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.36"([30 x [4 x i32]]* %3, [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src.addr, i64 30)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.36"([30 x [4 x i32]]* %dst, [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, null
  %1 = icmp eq [30 x [4 x i32]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [30 x [4 x i32]], [30 x [4 x i32]]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.39"([4 x i32]* %3, [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src.addr, i64 4)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.39"([4 x i32]* %dst, [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, null
  %1 = icmp eq [4 x i32]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"], [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = getelementptr [4 x i32], [4 x i32]* %dst, i64 0, i64 %for.loop.idx8
  %4 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %4, i32* %3, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.50"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [32 x [32 x [3 x i32]]]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %1 = icmp eq [32 x [32 x [3 x i32]]]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.53"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* nonnull %dst, [32 x [32 x [3 x i32]]]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.53"([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, [32 x [32 x [3 x i32]]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [32 x [3 x i32]]]* %src, null
  %1 = icmp eq [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]], [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [32 x [3 x i32]]], [32 x [32 x [3 x i32]]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.56"([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst.addr, [32 x [3 x i32]]* %3, i64 32)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.56"([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, [32 x [3 x i32]]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [32 x [3 x i32]]* %src, null
  %1 = icmp eq [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]], [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %dst, i64 0, i64 %for.loop.idx2
  %3 = getelementptr [32 x [3 x i32]], [32 x [3 x i32]]* %src, i64 0, i64 %for.loop.idx2
  call void @"arraycpy_hls.p0a3struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>.18"([3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]* %dst.addr, [3 x i32]* %3, i64 3)
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

declare void @apatb_convolution2d_hw([32 x [32 x [3 x i32]]]*, [30 x [30 x [4 x i32]]]*, [4 x [3 x [3 x [3 x i32]]]]*)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*, [32 x [32 x [3 x i32]]]* readonly, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*, [30 x [30 x [4 x i32]]]* readonly, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]*, [4 x [3 x [3 x [3 x i32]]]]* readonly align 512) unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a30a30a4struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"([30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %2, [30 x [30 x [4 x i32]]]* %3)
  ret void
}

declare void @convolution2d_hw_stub([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull readonly, [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* noalias nocapture nonnull, [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* noalias nocapture nonnull readonly)

define void @convolution2d_hw_stub_wrapper([32 x [32 x [3 x i32]]]*, [30 x [30 x [4 x i32]]]*, [4 x [3 x [3 x [3 x i32]]]]*) #5 {
entry:
  %3 = call i8* @malloc(i64 12288)
  %4 = bitcast i8* %3 to [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %5 = call i8* @malloc(i64 14400)
  %6 = bitcast i8* %5 to [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  %7 = call i8* @malloc(i64 432)
  %8 = bitcast i8* %7 to [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]*
  call void @copy_out([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %4, [32 x [32 x [3 x i32]]]* %0, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %6, [30 x [30 x [4 x i32]]]* %1, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %8, [4 x [3 x [3 x [3 x i32]]]]* %2)
  %9 = bitcast [32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %4 to [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]*
  %10 = bitcast [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %6 to [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]*
  %11 = bitcast [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %8 to [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]*
  call void @convolution2d_hw_stub([32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %9, [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]* %10, [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %11)
  call void @copy_in([32 x [32 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %4, [32 x [32 x [3 x i32]]]* %0, [30 x [30 x [4 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]* %6, [30 x [30 x [4 x i32]]]* %1, [4 x [3 x [3 x [3 x %"struct.ap_fixed<32, 16, AP_TRN, AP_WRAP, 0>"]]]]* %8, [4 x [3 x [3 x [3 x i32]]]]* %2)
  call void @free(i8* %3)
  call void @free(i8* %5)
  call void @free(i8* %7)
  ret void
}

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
