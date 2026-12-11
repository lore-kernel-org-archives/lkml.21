Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994364;
	b=GvRWu5wrHrMAbzcvX3Jb/um6YgcYNXJPB49n3EXw0nlHGY823kh1a6mefxLt9bBTORfC
	 kDs4dkub0RpwHDvNKOPyRuyko7I0JeQVdpXvBeXAHp4AJUcRfaCqoBiePVeiTLTQ2QmwP
	 O1lv1pAhlkHJ7G/reGEUvpQ8i6WV77uJ4HcMbXLIbDakLU6DRbFxMCyvM8sJBQC5K7Eia
	 byHhG4iNjvhVyKxkPnSwfYwF/Ns/v80lhxZpD/BhKQYRWvlZUi7M8EmsrQCGW2thFHLk9
	 KmH7n5ubCTgQ0UMrio7VmF4Yw6VGC56MazpeTxZIduKPlc2llvljChEE3Q078IVUi6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
	b=l95o+9lUh45ha+M9p590zOW0EULZeihagqPuKZIRKidZ4IEkJXMXH/0bn8nkIQgdjjFu
	 FfRDR7l6Z3UkODjKu0pAUj5acfvXDOrRiqa268K7HRwzH/iNsDjZAV2TfdrW++tbqd5ks
	 RpdAWIGmtE/OkryN4sT3av8RrEzE1X70U7GuzgIvoFYFP2Q20G77foD3fRibzOqEnoY0i
	 QEjDk+UHFIfbNv35GzhrFXHud3L0bQ30faY0ZhUwJaOa5dnqPUDtUe1Ee324lo3+bgn0P
	 C+fpdPb+Dd5fQPTTWBF3mg5kpMJRZdFz22U4qZ33BeQn1Nzb0gPcvdgvY0ipaWbNOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9D2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso226560a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994363; x=1797599163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=jeg305puB6p3pR4/L3eSgOH8t3C0r/CafVHKt3FXBC/iT6JzeHZhQud4rYMTo8KswF
         Qk3oDVh2Xdt0UJMwtb9xreJp+h72FV9Xq+hJyyiamo/OWuIFxoK/vvKuL+dnCGLssANM
         CYGMltWNjliMRVTkV+/JhZDyUU6QvM0ZHeFvp+9FU7iqkVpBUPs2lZH0gAuFHPuFYmWN
         uioKIcs/+DCvYtmrRxQ0MSlmJcQjRfRq8+TzlNOwDcG6nh2Yfun2LKT8P1qXkVg1VP32
         cPIilVVhimbeWczssOHY0LKWyW+BaPfSPYFeMi4RWA2uKRZpxUem585pfWNzsrssaea7
         supg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994363; x=1797599163;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=bN9SUb4DN/y8JOQUqpBN+AHOa9z+yFH3Ii1Mv+aFx1CFFRSLlQbZezwxO7vPE+YXa9
         sLbBzv3rm5NmZNwkw0XGupqPyQwo/HFVeygSFZXuBej9uO6TMephbWNypbgqQydoeVpf
         41ppG/tiomC+WUFzmsy/BKu5LfY9UcMHEHGkQFZnT3812OW/7Fu5lMxehQIqHnPrJMWm
         duhLHbkL2nmc/goA9fZYAx+dQHUvLhBPHrsj0j5S1kc0SiqxrSg8xNzSXgvt1ex/ZUnc
         SlSe6j5/HBzPMPvSDwSBDH2yJuLrk6oGMHSX1qpUTOuc4S0E/yHtGBthM/+CEW/hSZY3
         NGoA==
X-Forwarded-Encrypted: i=1; AL+hErH/KcFpo5F7lFtZ0tX71ozE2BU6H50gBVMzZ26Bm6BOClO15U0MfWbMbzpDowmTjicaf/1QNpJGoNtNAlg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jdq2Ke4LjQUz9Z8Imb/EFhzdnkKkah0NMoTP1fnWfUBLh6LUE
	wy3PRuf62kCPokss3aEuziJjayheig2ueJ+ZgycvBTRq/ur5XX9ckW64
X-Gm-Gg: AZFdTZefqHX79K/Sbfs2W+Pq9mCDe7Om78nqwTKFtPnfKit930T4PfNCdDXRyI37SuE
	TDcd5dDn40PAz87AsJselTRLe/n4TsgzyU3+0Sm2WNG3Z9/AqNSOsuqXqq61tSAU7xZF0OANN2N
	/EIXnGDRBEbj1B4TS4sWDPkJH2PIx1XxmV8NWhVlyodvtpDzjU0/cXX+3v4P7ETS/Sr7a8SntSo
	YMxCXa0WsSPODFmUu993IJEgFOpMmGqnvlH615YlLg/THnHEfwS5+LNxH15Iozhuu8DYFhSEn4b
	0RF75zSqnsAL0m7SkRGeAzXnUZYVBPtnMUB2+Zoo7HNAsyDmobo6aqW85DHmzWoMzC47yAzHlPM
	PdrUjfor780AZRaClA1WCTCbg5C8FBK4CWXWGyMSxw453QEQHZl5qjU5591X60N0NEbSRponZPe
	QczzlX7V21EFzSPcfzikD7mJJkRl/zrwu1M+bSSdFwXTcY7GkeuwOyGz0nUjeHG5QTvUkKv0vC6
	9ykNJFLNq6PCVWorLzKCdk4FQvyYuAn/Q8i2dwcNanSf3WupdwOEIOmM6DVLkaY78zkQX2ZVOrJ
	WNaoBBDbUE1iYJ8ixVsUxMu514R8z7D0VeAXO4Atin7Et2QlL1Y0IpsDA2cwX5G1vNADGzTmfMV
	I3aGC1TJDAKCRSPfXACDAivoDFWq69bS/9gYdUv5Z77k/gm+g
X-Received: by 2002:a05:6a21:e082:b0:3de:7add:653f with SMTP id adf61e73a8af0-41f31c81992mr2591863637.44.1796994363179;
        Fri, 11 Dec 2026 05:06:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:02 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] rust_binder: use same_thread_group() for process membership checks
Date: Fri, 11 Dec 2026 21:05:33 +0800
Message-ID: <20261211-binder-review-14-15-v1-2-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
References: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The task saved by a Binder process can cease to be its group leader
after a non-leader thread executes a new program. Pointer comparisons
with the current group leader then reject Binder operations from the
same thread group and skip BINDER_TYPE_FDA descriptor cleanup.

Use Task::same_thread_group() for get_current_thread() and the
close-on-free check, matching the mmap authorization check. A different
thread group still fails both checks.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0015
 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/allocation.rs b/drivers/android/binder/allocation.rs
index 927bf47d5d20..b1d2bbbc8659 100644
--- a/drivers/android/binder/allocation.rs
+++ b/drivers/android/binder/allocation.rs
@@ -267,7 +267,7 @@ fn drop(&mut self) {
                 }
             }
 
-            if self.process.task == kernel::current!().group_leader() {
+            if self.process.task.same_thread_group(kernel::current!()) {
                 for &fd in &info.file_list.close_on_free {
                     let closer = match DeferredFdCloser::new(GFP_KERNEL) {
                         Ok(closer) => closer,
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 36d328865954..40860032baeb 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -708,7 +708,7 @@ pub(crate) fn get_work_or_register<'a>(
     fn get_current_thread(self: ArcBorrow<'_, Self>) -> Result<Arc<Thread>> {
         let id = {
             let current = kernel::current!();
-            if self.task != current.group_leader() {
+            if !self.task.same_thread_group(current) {
                 pr_err_ratelimited!("get_current_thread was called from the wrong process.\n");
                 return Err(EINVAL);
             }

-- 
2.43.0

