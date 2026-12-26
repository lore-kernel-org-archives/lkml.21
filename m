Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311994;
	b=a6pMdNjeY46IXfZA2muceLW3rAN9ZFC5TnY6QyLqRxlmesvh/YY0Vw+uW6sz+xpUnFVH
	 xT3lWBJLHjLVXepngucL7g9wLj+vxEyrUbX7CKQuglIqaUAEvJtGLu71ty4TigPt/XiEb
	 6i6SUHyCgvvjSy+Qlwd+dpZTPOLpM0AuWEETTscyTKcHsTUhdI9JGZOmtAgU0/h4Hx9DX
	 s0LCC0acM8y6cOcHeB2+pLL18oH9bjIsO376ZXvflD+t4nOLa6CjMNSfyx+w3bfGr/Uzv
	 2f1UczCagjZCPCbX+l64lYsLMdMvk51Bgy44aJDuqRItVf05cjw+ueuE+vuSq9V/EbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4NKieAk31sydIcrM+b2FLNW9Yl6sVKEIJvFfmlmhoYE=;
	b=Z55SwR2zYKoj3GahcU3XsOTrb5c3igO+5JerslAxQGN6aOiD8m78lhCMw2LYjI20Le7k
	 HVAXSW3wYQ1LkFqXT/sx9/2boNRBnwugLrJVnubs2/n9oNwQrhiwCrpXdsbZJ9z/E5rRg
	 0lVVvkKYViFLp4OFZf7NSpiCPc+UeH54BPd3F1oBOs8twOKQ3TVjB4e1T20rZ8Sw6hCY7
	 +4tWu+pBRB+ZG7NEBjeqfQYCTYJPFB99SFJaLJ13k0ae19P26zO0/xKemmXNbHZRHMhix
	 bAHyazuoBLgmNIRKURrdLkOsq/aYTDQ1YGdtPFJ4lwvBQGmzhxrKdWAfZZeqiTz2Ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkmiN3gx;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18444606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18444606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkmiN3gx
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so6425051eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311993; x=1798916793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NKieAk31sydIcrM+b2FLNW9Yl6sVKEIJvFfmlmhoYE=;
        b=YkmiN3gxNRtxBxayqdniyDbkpyyiBnqsuq2n7C78m1mlseiLvLFri3TwYYFMpRxeEE
         MWUdX/OIIq1iEU2iB+YJzQpvEGS2NCLYOV31wLiXUrhZj5B4dvfnS1S5vXQ/yYlCLZ+p
         uwHGsk1ulx+bd+zEMIGI4z2xfSYwAgZQktcaemgfQiv854C26Z/f2KqChP93wz7W68L+
         ak9gRFnAYEmv7/Q0AlgfPsHrX8WdZ5dXKLtQOImP5Z8eIZv0o0WDZRulQMfTPqcoEYDy
         3jjKl9HMHA90Npdqf7B9fSXwqxqXIW80jGUouZyIl618Bkwi04T7/JJQLvKJtVRAc315
         7CFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311993; x=1798916793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NKieAk31sydIcrM+b2FLNW9Yl6sVKEIJvFfmlmhoYE=;
        b=RtWiZgpubAXgmx6tRoSTmTqStF7YeSxD35AU21cttcnfH7Y34wSs6nds3fxR+dIhdS
         TDrD5VCI6b6Xyp+wJSpZu4CB6nkIDwNKmQvegM7UvZTl3AFBpfgeFUWeYKpb0D9b730/
         ptPXttFlk6lqtSvGxH7EulLCxApPEDl140x/WOjp4+LOfxXAqkz4NWv0d9y1gtP9ovOv
         y+Emjb4uvAUL0yP9SxpTfikrDbAAuy2qgQrt8f6aq+iYA49eToeDvaowKJAEkwoC/Dbt
         KtDjZ/UIF8TBmuU8UcHaUfMhiVqdOlJ8lMO07d88rs+PeZoePr12EkLlooASBRKIerko
         fU9g==
X-Forwarded-Encrypted: i=1; AL+hErErEMrWH7q3wWWioInczTTM0jeQYCYLYoOlgYaMPLxrgiL4KRt+uPviKDyxmUP7fCgaYjqNa65qDdo9UIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/lp9sSc1FI1H4jiBr8l5+iC26NyTkSxu5kMtJKmZm0eYRX4PT
	nODAQdUGpI8UdvXmTzBFQ9R4ud3edrfI9e7MVglXBdx23NAxyMOOOP+B
X-Gm-Gg: AZFdTZcLomRgIoc8y2R8c6MGL/3encFHSC8IObsk3Qvp4Avf+znX+O3P+CmTxozN7Cf
	DtVHXWVKjzBp1/50FK/IwVlDWzPQKaL7lbL53bPwn/fXOrivF7vhcL2mWs6vQaHJ9HSlJUmMg8R
	FFSuc78u+4iG2rk0kfyqZ8iuZjn1uMYjV7t8PKH9p8pq/foMpgs309hIDc6aSDrcVDRynAf8ONW
	IFAIjtigOq+es/0KLIXSumfFKF+jBCxGiWCjwjmz3+xfarqurMr9kYQwDJDj7jAGdk8uUWY4zrV
	7/+f09X+V5rO/urrUZqeo68Uby8vc/3cLQOZWA+NIwz00YR/vOj4RjGGQymmcifEh25YsRCNI41
	IrX5IvSY6dYKW0HpxHvTQClMp7lcQw3dPSspbuT7OFBx3alp956mM+vrpWuBc/WcHuGeu+fONlL
	dAYTQfYMmz5rc131js9VM0Ma207t2TDIzT0iaCUKlqXoiqQHzS4aTft1Ht75JPGAk3q9T+LXLSN
	QBSGcOJdUNxG8VStu42uD6OskO7ctAeA8/kyGJL+dIwNL96BCvQ0tvZBdyTH3IXENhfEFLRyOnu
	YfsgCmCP3HQwgZER3uQmtHiwoVUSpgtOZTtV3bOgGAmowLJ+60e1JN5x6na0Im+z9OoN
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr20886003eec.10.1798311993183;
        Sat, 26 Dec 2026 11:06:33 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:32 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:36 +0900
Subject: [PATCH v2 1/7] drm/imagination: Sync and flush the MMU before
 releasing bind resources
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
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-1-fb534da51a76@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

pvr_mmu_op_context_destroy() syncs the page tables, and flushes the MMU
for an unmap, before releasing its resources. As it is called at the
end of pvr_vm_bind_op_fini(), this causes two problems:

1. Sync outside the lock (page table UAF): the page tables are shared
   by all threads using the same VM, so the sync must be done under
   vm_ctx->lock. However, pvr_vm_map() drops the lock before fini().
2. Flush after release (UAF by the GPU): if the pages are released
   before the flush, the GPU can still reach them through its TLB.
   However, fini() drops the GEM reference before calling destroy().

Call the sync and the flush right after exec, under vm_ctx->lock.

Calling fini() under the lock and moving destroy() to its start would
be enough to fix both. However, the fence signalling path of the
upcoming asynchronous VM_BIND cannot release resources and must only
sync and flush, so split the two jobs of destroy().

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203589@kernel.org/
Closes: https://lore.kernel.org/r/sashiko-outbox-203590@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 17 ++++++-----------
 drivers/gpu/drm/imagination/pvr_mmu.h |  1 +
 drivers/gpu/drm/imagination/pvr_vm.c  | 13 +++++++++++++
 3 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index d1442515553b7..15d7ec27a9479 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -1998,7 +1998,7 @@ pvr_mmu_op_context_sync_partial(struct pvr_mmu_op_context *op_ctx,
  * that subsequent calls to this function will be no-ops unless @op_ctx is
  * otherwise updated.
  */
-static void
+void
 pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx)
 {
 	pvr_mmu_op_context_sync_manual(op_ctx, op_ctx->sync_level_required);
@@ -2266,17 +2266,13 @@ pvr_page_destroy(struct pvr_mmu_op_context *op_ctx)
 /**
  * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
  * @op_ctx: Target MMU op context.
+ *
+ * Only releases what the op context holds. It does not sync the page tables
+ * or flush the MMU.
  */
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
 {
-	const bool flush_caches =
-		op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE;
-
-	pvr_mmu_op_context_sync(op_ctx);
-
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (flush_caches && !op_ctx->map.sgt)
-		pvr_mmu_flush_exec(op_ctx->mmu_ctx->pvr_dev, true);
+	WARN_ON(op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE);
 
 	while (op_ctx->map.l0_prealloc_tables) {
 		struct pvr_page_table_l0 *tmp = op_ctx->map.l0_prealloc_tables;
@@ -2602,8 +2598,7 @@ int pvr_mmu_map(struct pvr_mmu_op_context *op_ctx, u64 size, u64 flags,
 			break;
 
 		/*
-		 * Flag the L0 page table as requiring a flush when the MMU op
-		 * context is destroyed.
+		 * Mark the L0 table for sync before releasing the context.
 		 */
 		pvr_mmu_op_context_require_sync(op_ctx, PVR_MMU_SYNC_LEVEL_0);
 
diff --git a/drivers/gpu/drm/imagination/pvr_mmu.h b/drivers/gpu/drm/imagination/pvr_mmu.h
index ddf175eb5f943..73475578515b8 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.h
+++ b/drivers/gpu/drm/imagination/pvr_mmu.h
@@ -97,6 +97,7 @@ void pvr_mmu_context_destroy(struct pvr_mmu_context *ctx);
 dma_addr_t pvr_mmu_get_root_table_dma_addr(struct pvr_mmu_context *ctx);
 
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
+void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
 struct pvr_mmu_op_context *
 pvr_mmu_op_context_create(struct pvr_mmu_context *ctx,
 			  struct sg_table *sgt, u64 device_addr, u64 sgt_offset, u64 size);
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b9701466c1fd..7b5d24c0208bb 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -212,6 +212,15 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	return -EINVAL;
 }
 
+static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
+{
+	pvr_mmu_op_context_sync(op->mmu_op_ctx);
+
+	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
+	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
 	drm_gpuvm_bo_put(bind_op->gpuvm_bo);
@@ -736,6 +745,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
+	pvr_vm_bind_op_sync(&bind_op);
+
 err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
@@ -792,6 +803,8 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
+	pvr_vm_bind_op_sync(&bind_op);
+
 err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 

-- 
2.43.0

