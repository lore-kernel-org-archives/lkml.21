Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312007;
	b=TqCziO+lhiZ45lBBthXgVjZJungfdmuUcEnfU3hYObgzNwuNhPEwLSZ+T5f0l1BHPv+e
	 QSj8Xso/w1oeQ9rQNNCKalo6XS4ZFQvKgfZeN0sPv/lrPsR+tv5kQUHTOR+EoRg4Kdl/j
	 QYPUiPeypfmNTDiHrY05Yrt8AYVxFY1hm0YbYeZM+c7ySp2zubwx8Stn+NOMmNeshcNSL
	 Yej5fiisacPrftO0vlTaX5he7mOZhTqgk19O6OrqtwyKPBbVD9bXgWU/Sf89XocZwFqkP
	 nyf3YN7xIk7k8NLOerJlOZUS2rxhQ3dhkSmD9WmuRl+GSt2DtZrQDIJtOogR63w9JPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0tM6LZxZNOBXGg8KixHjTV9LTvJOwn0AHTZv9qqD0M4=;
	b=A1h5yuaam+QcOo8qzLwINqi/EnF/YplzwwL89B49NXhsJKqp+YSYgdDE4LvuXOC//SiY
	 nv37sdx59r3Nl2LWr3Ce9i+rSQv9mFwLcUCjseicj03oF2BOUEpHnD4I5/M+tSOnIfK8T
	 2WSUYv005Z2jFrOpje9KgNIXue6xwrCCjdcYxNqtu/yawtp68b+lw0pDCWqzYitpoet5f
	 mqADqnBEGa1dn/iALBSoQLkAQ3DLuCfvKGL45jon8SiaGMOXOuOi6a6c0pI4Zfv7uqnq+
	 Rni4S6EdsooJAbBKWtDifn49pfmWd1aw/lyNKWTGqPrHrFgH8N6ezHd0L06F1edI+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBEcpz4Q;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAF9606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBEcpz4Q
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so5788457eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312006; x=1798916806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tM6LZxZNOBXGg8KixHjTV9LTvJOwn0AHTZv9qqD0M4=;
        b=GBEcpz4Q0vEMbT0iW8tbaMOX/Opdo8qH/z9/ew5yn1HeCfflYEWaiZxWVYT/1qQmDU
         5n1nFO1G1z7xNYjmtRDvcWPO3yp7kVCxWlSIgjIvOLESNAF7uaPb+KXhBEG+TiFme7y0
         siwqgweof7RwvX75OClW8w5fwW+ZOPJZsBVPzWlqN/tTm/z9sX90KhAjhGIwKriD84uT
         mgGYmN0r8I1kuwFcDMe+lOyDdpaHmrNA8jnREBe4KnT/c7sAQrv1yajM0nXu2+r0dZj2
         f6MoyG9P5Lj5T1+RvfYsqgmFMDh/iwOi+yJloqBf7zypVDKnzWt0/4pYlOfQSEfrWiiY
         Ip4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312006; x=1798916806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tM6LZxZNOBXGg8KixHjTV9LTvJOwn0AHTZv9qqD0M4=;
        b=LBHlTbshs9J3rkqB/KnOnqafP39x57lgPGqCC9T2DommHlePxlDyeth4sxluSSolPk
         kH/rD99QguC5DiJtHnbQ73mXO15HcaValVaYHkBPT+LjSh5e8TyAc/yKfYYvpfWYljaJ
         36frfh1kFEsCVIgrL38duY6uxAdcyuruoO6a7BgttkHi4YycCAf3DcpV82PMuIurpzTz
         /cYbGVp56VkifheciSlX1pJGMEz9eQBjGgxWPfkBrBcpq5Qe7BAqHvwWdJWV+T/ywZ0o
         QjkDM7MFG786QwU4C9+fmx8Js9xIPrIVqK6zUzf1Ps701rAljUcNZqRJcz7w6M3iY8E3
         imZQ==
X-Forwarded-Encrypted: i=1; AL+hErEnPVGv+8IK5eAYDpm0Qath//SNGeTMsybqgKAtcMz29R8GMrs+FVKstbxLd3Jq9/lNVn6nDW2NMHe1XQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLB0J4v6ZqjhWovn2EisxlOJHAYIBoYzRSIb6M+s0AUSWb1X22
	aZi+096Gbs7LAhgBdvUUfi1wUcBUizGbH+VeEYme0OVXwcRRMVU1nrNV
X-Gm-Gg: AZFdTZez+hQ5Jg3lfL5A0J+Rjsz4UwSBPyJLEWaaHpRjxmr7TmI8w95oXcNrQZhGDjq
	3m8Zh5eUTRuLlDYbudN6IjOXjwYqt6GETnnjJtYnhPMaYqVgJT+w171yHGPJ7KG9ehvOY7dlrIN
	NcSF+HNdO3GcUTFY8FBBXqruiJ7IVhocEVBTbHBk6JK+pZ0Qrex4gHs8CskVn9HLNKwGlzYIfu9
	s3/C85nJqb0iqsB2g7hCEimfH5TBTxl5D5emRODUxcf/9ORYqua88Wv4Gh0bq89JpGfzKikHERz
	tmUjKAhdOSdLyQqcFV5wIq9Q/MTBMob8zclVvn4YKB7HJ9deUOTqGpZ0LyUac/dICOj4sF4PeKn
	b2zEvsko7rAmjnRZfggCYh/qEsZoB9wGuK5+RJtSapel0mETzZ94+yBLIbj+XCEv/K5q8uWrZUX
	HhlXrl8wILRGiW3BPGdCL7flp5DLXgwTB3ncz2CFN04bUKItZFgJTV+gJ5cJg7PKyRqS+kbltbB
	8k8FhKbnQI54i9A0rjvkmWr09qNZJBcqzFzLwNlwvyP+ravGjSYNPDmun5fm0IW6spp+wjI45pA
	uyUS0nlwe6jqlwCmzMzH7I8XTCbQdh+hfdxED03HS+YqTTU0f8p1Pahr7W1sgIJ+gHob
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr22526772eec.15.1798312006088;
        Sat, 26 Dec 2026 11:06:46 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:45 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:39 +0900
Subject: [PATCH v2 4/7] drm/imagination: Fix UAF of GEMs freed before the
 MMU flush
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Jiwoo Kim <arpe1618@gmail.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

When a VA is removed, its GEM must not be freed until the MMU has been
flushed. Otherwise, the GPU can still access it through the TLB (UAF).
Two cases break this order:

1. Whether to flush right away is decided by the op type, so only
   unmaps are. However, a map that overlaps existing mappings also
   removes VAs, and its flush is deferred until the next job submission.
2. drm_gpuva_unlink_defer() in the callbacks puts the vm_bo on the
   deferred cleanup list before the flush. The list is shared by the
   whole VM, so drm_gpuvm_bo_deferred_cleanup() on another thread can
   free the GEM before the flush.

Fix them as follows:

1. Decide by whether the op actually removed any VA, not by its type.
2. Only collect the removed VAs on a per-op list in the callbacks, and
   unlink them in fini(), after the flush.

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-203591@kernel.org/
Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Link: https://lore.kernel.org/r/20261114062448.1513-1-arpe1618@gmail.com/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 +++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 9cac9a99a895..9fe8d0f96ce4 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -113,6 +113,9 @@ struct dma_resv *pvr_vm_get_dma_resv(struct pvr_vm_context *vm_ctx)
 struct pvr_vm_gpuva {
 	/** @base: The wrapped drm_gpuva object. */
 	struct drm_gpuva base;
+
+	/** @unlink_entry: Entry in &pvr_vm_bind_op.unlink_vas. */
+	struct list_head unlink_entry;
 };
 
 #define to_pvr_vm_gpuva(va) container_of_const(va, struct pvr_vm_gpuva, base)
@@ -163,6 +166,12 @@ struct pvr_vm_bind_op {
 	 */
 	struct pvr_vm_gpuva *next_va;
 
+	/**
+	 * @unlink_vas: Mappings removed by this op, unlinked by
+	 * pvr_vm_bind_op_unlink_vas() after the MMU flush.
+	 */
+	struct list_head unlink_vas;
+
 	/** @offset: Offset into @pvr_obj to begin mapping from. */
 	u64 offset;
 
@@ -215,13 +224,35 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 {
 	pvr_mmu_op_context_sync(op->mmu_op_ctx);
 
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+	/*
+	 * Removing a mapping, by an unmap or by an overlapping map, must be
+	 * flushed immediately. Flushes for pure maps can be deferred.
+	 */
+	if (!list_empty(&op->unlink_vas))
 		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
 }
 
+/**
+ * pvr_vm_bind_op_unlink_vas() - Unlink the mappings removed by a bind op.
+ * @bind_op: Bind op context.
+ *
+ * Must only be called after the MMU flush.
+ */
+static void pvr_vm_bind_op_unlink_vas(struct pvr_vm_bind_op *bind_op)
+{
+	struct pvr_vm_gpuva *va, *tmp;
+
+	list_for_each_entry_safe(va, tmp, &bind_op->unlink_vas, unlink_entry) {
+		list_del(&va->unlink_entry);
+		drm_gpuva_unlink_defer(&va->base);
+		kfree(va);
+	}
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
+	pvr_vm_bind_op_unlink_vas(bind_op);
+
 	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
 	kfree(bind_op->new_va);
@@ -248,6 +279,8 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 	u64 offset_plus_size;
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (check_add_overflow(offset, size, &offset_plus_size))
 		return -EINVAL;
 
@@ -315,6 +348,8 @@ pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 {
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size))
 		return -EINVAL;
 
@@ -410,8 +445,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_unmap(&op->unmap);
-	drm_gpuva_unlink_defer(op->unmap.va);
-	kfree(to_pvr_vm_gpuva(op->unmap.va));
+	list_add_tail(&to_pvr_vm_gpuva(op->unmap.va)->unlink_entry, &ctx->unlink_vas);
 
 	return 0;
 }
@@ -463,8 +497,8 @@ pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 		ctx->next_va = NULL;
 	}
 
-	drm_gpuva_unlink_defer(op->remap.unmap->va);
-	kfree(to_pvr_vm_gpuva(op->remap.unmap->va));
+	list_add_tail(&to_pvr_vm_gpuva(op->remap.unmap->va)->unlink_entry,
+		      &ctx->unlink_vas);
 
 	return 0;
 }

-- 
2.43.0

