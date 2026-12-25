Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218292;
	b=mYx5FgVs9/M/0o73d+mStgRCLxYjsPuCCdaJUkHAdP7D3uaYh7cWRPsVY74HRCFC6ZlI
	 MQDp3S+PjEpwJpyeArQ3dxkQmk2w/yCD4/TOfI9b9ltq9DA2+/+w+npVqyC7YgC+xOh2d
	 KRbsZPNB9Pn+bMDwhO7BXY4dX+EpaoqTQm4pU+oL4X5uWOLWPuN0IcS9ztw8aVeWvP2th
	 YowsWscZvUryKXi36lp3/AAqFrRiO9GQSPy/MZmLTtCCRZ2D9n6Zco6tvvGfFH0RUYDSW
	 9UGW20zpVGIIchzj4YN707B3n14hBWV86yF6Kc7EExvzfvSVwukSYb4kU2nZQGiCjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
	b=GgjSxPHIe7NkQfPIa1kCqrgH7KnZNhc7K6UzCZdWYfjpwqFEy8pYjOYuDUzu4ZK78Bfu
	 X+NUT0H1w14iFqgRTu6v88f48I0xMD2vORT4R/b7Wo6LuOgQMSWHN5vCxuytqQNA6470T
	 lQnwRpR7OS8QOsTr7Ne2t3HMdG3GIPEAdrDFlqj877vUKIsLgUycH7hPPsd1Qeb5J5eil
	 8ho93gbnxHmqcAcnvrN9QqcfrIgBD+xzJtf5HXUG29t+wIJCgSu4rlGffjvgWuxhn7EYX
	 aWBJJKaKGNFHPcISlyK2o/sVZbabCPP5lyeJaG1Uv/nOgWarwL+H3jnD5XXMiq1ffCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E674606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E674606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGW5TDAt
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1344363a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=ZGW5TDAtVBRP8l/S0V5oqn2CgV+0+Njq710OG7pIV60hUqsJUs1LRhjcUQq2zLdPFt
         DYo5YRovVYNyezdCPyTl8sjFS6xJUsuZv78kMlktZCRvmtjggf0AETCo0fOqQs5OFt1l
         1Cyn2+5hGR3Kz86FCT3lvFrHmp4WtQjPLKzrie3tcxpcpuu/5i1D/MB4UYhJsu1IUoK+
         8lQQ9W3l8VI02Phu1InPnqbLrHrPvL2OVy0C4fdnrMChZx+5mw2uTdkGHCy6AMtPH8AU
         86xcE+8WvpChX/9HbG+Tm1nahvK5ZbOEmNyxYedJPdo5fp0Bw2t3SxQfmrSmisEzMDZC
         YL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218290; x=1798823090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=02CTIbIVhMzZA3rSKSK2ewrNl57gZnBgF6WUs9EKuLWcvKzACZJX9676MX2Ijq60WV
         r1XrwV7gV5X0Y6//psQb2xZnU8HeWlnUsgjYmXwErqJkAvyosaRDM/fsIxVTw7NhO/28
         qrvXho9B0HEZGrPfG4/+diIzi4zaRuiqFhP31Ptr81+IB1XQK+yjqymiKUrSgnUUvf0S
         M8HmBBO9diWyjX7d2EZSoNGFwAbb8KbPjqv83JK/xt5LPqmf3ShxQZ1bQvMknuhcKNop
         bHlxY1BPywSjNIbudE3YsGFaSzu5jX1sv/oao1Pl29L3xphkdxlXiDaC0WVD8tKZDxFo
         lIfQ==
X-Forwarded-Encrypted: i=1; AL+hErGjFYDjyKyAeWOCTK3uIs/cGSbGnjTTdoAi2h6MRILPLnXUPsLmvIoE578KTR+IM6SN+aXlwLo9Hy6y7DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6Nbm17bYdCG+J4OfcJbEj9IpJjbgU6h/pjrRWx3yA4nRAPPqS
	2ijV4idQWk0J/biUb4DkYTIVrv5uNzhWPkwnh6KSH+WC3z57XUM+H2Gx
X-Gm-Gg: AZFdTZdApGZrjrZoGghT6kw8nEM9Puv4AzbzZZ3M2oK2hCLi3IY6rNFyp0zndF7FVVh
	+KcuDRHntOX4rvhFtHNJMUfFlRV9t6Dir/+EWdWqHi4OkSBBH1s0e2MxR0AaH//lDFEGr+kWSn9
	1ycyLuk+Rx38uFJmTBMAShLGfYqGH5FXh8+HxXU6Ta9d5kd3LbiQtcGA+KkUWGBG7JsUO3D8mgy
	FuSiWwfyHCHwLkGHk2LH8qsJQswgG3vvNvFbiQpPLd8FtjGNoBzFqjfQY9GAb+YrFilP5YT03BS
	VZxCbGObvbAnrwtniPiSO/ZJoEne8Y5FClimzoKFNJT9TGKdzVXCgQ/rDTnbvnJ0wmpgs938FfB
	xLckZ12A6nsnSPg9uzL0WWUG6ipb1PTwFHDIGpGw8BSdfnOS7fn5XGK/L8Hpwk37ySmv7x7j8jI
	2x3Xilom6YNPIOhdGd8QMoTLItTHKfRAQKY0OmP4giy8XiybvpU5YbsUWqwnw5LSpq8RhI0dHtU
	3qCoaPx4WDi/08qgHUpCgSB4d0ThEAzl7+/uhmoasyY+aD/7p7RBsd5CUnRbDtaPYYaFSEt1cml
	weNmzdFK6kXIEYpr65bBHpJNJWRmyEZ5/m/gXqY4cKBOUyN5lyIdzVVpQ304lPD1OstJJZnTGkO
	0ajTs
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591;
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

