Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665961;
	b=A3Nscw+v0cqzBI9nPGkanAtt0SLbCp8HbeG8NfqEMR9B3hMs1fwR+UkuRk5z+Z0eY2VH
	 N5u6/wtz8tT2SzuhdCmPFV1SWDgs5Z0OEMbUllC+CoTHhb8PUKP985Bk3p22dRLlPMrlo
	 yGPdqOiO/F7YJN+6bLHnWHcR0CUSpGzGoazUvbeaLCiZ/E/r389/YoGlDazd6894fM3Cl
	 7VELZM11RdxnhzN0IoGaFIA8qxm7G5Wi7aSt4Pj5AAmwEuuwSRnYFR3iTBJuYVwdStrYJ
	 TVEBN2bgJgG4+PxRizyTzRqaNOlCNvg0gNFU2iE6CvuIRHASfVOQyuf7/bRiUUaOE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TKd/XP/YuIQXp6859XoegDPc4Bay2cllMRfxkg7865E=;
	b=O4vJYIG9q9u5yt+Ke2JDNt+Qq+fZDjB/6vbh+5iSBf2C+tUkxLPfMdh3KuTxI9fdX7yv
	 psR0f3gCxQMoMtXOyviTHydZC/mq5B48AHJJTiqqHt1l97gH7H6eNKqROQy0lT5+YXdWm
	 3Iig/I9cjwqu/HtGNBAuz1Db6HrUhA1KKzPDkIySt3Prw8olGeYtMRe8Xl2W82QfvuY3n
	 DYIaTK3VJ4yS9tnRD6619Yb9XBRI0GWX4z/R10Z9i5uviDhotIgTpuUm7psC5IT6zh1hX
	 mA3YNy0Dcwy3tb8l2dIxgHglelh8a8fVF5efnbG1Jkwa4tHwInU68PFfp4WuXst0y8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mf7ToQQk;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C3F606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C3F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mf7ToQQk
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1a4443407so14004465ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665961; x=1798270761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKd/XP/YuIQXp6859XoegDPc4Bay2cllMRfxkg7865E=;
        b=mf7ToQQkBVMAN8t89n9znTP9iSVD/SDumW9cgXDJg74QnuJt4k9PLsx0X6aiu0Gp7o
         ECS6VrMV64y5iUPBJvVtA5C7hHMhDjXiwQkyBpiq8bFicRt4vVwwsmtwk5/htSvQ2Aov
         K61WCZwN5wjTVAK19heRDJC4VljtIVqphO3P9t0n/lWCIKQ7dLkLUUaLp9Jtnp9bPu6R
         ZWH3sCXyZ6XivC6DF0fPAuV0UbHwqWQLoREdZj8DKm8v9Gt92EdLXgndePQgYJgMaXaI
         QYo6YcVSJNM1se3XD7KkpPhEKV17NZxtadGLS3qKd8BFlbP9dZ0OFuboJxERHg6wVvOn
         4ehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665961; x=1798270761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKd/XP/YuIQXp6859XoegDPc4Bay2cllMRfxkg7865E=;
        b=sSrMEuTcveVJeRn2iSgpFBUaD+yg+PZSSbcbOQJXq5677dic3h7hrP+p/TRLAjUqf/
         7I33w4aPi7hmF7swcVHlto5urBOrGWYQynqgjTb4ItMLBsK5qbuvFABcBNG1th/tUsz6
         tC3kgr0IpxAkCFczY5qaSoZ33cPSRIr1pp/nL8piUIMd5WFCSc3njBxv7GFWEJlQv3uT
         VzZeKehxa2SmLC9iSjov/YNfYuI2Wb94ne3+6D7EVw+wkcZLm6choe9idcW9ERT3Dc91
         F4dzwie8q4oCNIR6kDWbFeUKbCmVZ6Yr7dBaYJTSjhBH4yn702UAlJMplosZbISYSWR8
         Q9WA==
X-Forwarded-Encrypted: i=1; AL+hErHsqjvkptu62a/4DqGOSyFRLHOA7ZtYH1abdbwKUMRFP9QrXgaNGeFt7WAKpw4WnB0ZjChqIbNyfQKDrMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC03HR++2SHJ9IOsDGXht81csqUc4sOZ+BHvveOAzy4PdI/Ow2
	UJou894k2ewnx9THrjsyLQ8kUQMHg7e4ecq/E09IyYOEhIBDf7TkJTyPeQPfcA==
X-Gm-Gg: AZFdTZfuQa7ZdgY7lxEF6mobHddosDBrGlg2qH1MOc2Uk6SPGaK5Xr6KpV8jHhXbRRU
	Vl/zGRgKhkrjVh5R7FfRxy6SJ5FrLiIB0eMb42FmFV9q2JUZ1cPu/vdybXiozMCD0qOY4qe0Fyu
	ShkxZA3ziZj2lzv8/wLkbCzb4wDPbKIqGmSAJTcTz5rwVM7vVLSTyLmGt5T5a+2ormJ6cmoE6kC
	hv2uvp/5Zsf+PY6TRFJMyO5lJs6nfEfRSDI4VtnaiR4xjeWivaNprO7Kf6W8LwRL0CoBjMfIZAX
	BGkF8Qxp05kradVxAvWN//tjUeyGs1Cx0fBbKdWRQdkz91j3RuSiQyHKRYNAQJ/ogEukWPdsd7N
	rkvWYoP1XlI7vsosSzbI1mvFDGF9SKMQeerxpX3voDv7a9DV/RJPoiwHE2Su1z8gJOgD2BivpeE
	jJVka9zix34yN+hJOlksl0t+RksqofoXdAXUw26f1umNzFsd4PkyArEtjQTTNLhKPatzZOB5aZ4
	lpR7M2qj9LkAYE2XM766m7R2tR8p2ES4JjF0gD04Vlgr2HF82e7LhRyPfBAZsXiLPrvVA8eMyYt
	5KnyXweFacDMzCk+AAy24rkRgCYqGFBOLm84RFRUanbuIAc=
X-Received: by 2002:a17:903:1a6f:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f590db08d4mr7891985ad.45.1797665960707;
        Fri, 18 Dec 2026 23:39:20 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:20 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:07 +0900
Subject: [PATCH 2/7] drm/imagination: Switch the GPUVM to immediate mode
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-2-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

Use DRM_GPUVM_IMMEDIATE_MODE so that each GEM's GPUVA list is protected
by its gpuva.lock instead of its dma_resv. This prepares for
asynchronous VM_BIND, whose run_job() will update the GPUVA lists
before signalling its fence. That section imposes three rules:

1. No dma_resv: another thread may hold it while waiting for the job's
   fence, directly or through a dependency.
   -> Protect the lists with gpuva.lock, and take it around
      drm_gpuva_link().

2. No allocation under a lock run_job() takes: reclaim may wait for a
   fence that depends on the job.
   -> Allocate the vm_bo before taking gpuva.lock:
      drm_gpuvm_bo_obtain_locked() becomes drm_gpuvm_bo_create() +
      drm_gpuvm_bo_obtain_prealloc().

3. No freeing of GEM objects: that takes their dma_resv, and under
   gpuva.lock would free the held lock too.
   -> Defer it: drm_gpuva_unlink() and drm_gpuvm_bo_put() become
      drm_gpuva_unlink_defer() and drm_gpuvm_bo_put_deferred(), and
      drm_gpuvm_bo_deferred_cleanup() frees once the locks are dropped.

This also fixes an unlocked GPUVA list update: when a map fails,
pvr_vm_bind_op_fini() drops the last vm_bo reference without holding
the object's dma_resv.

Failing VM_MAP allocations with fail-nth shows
it on a lockdep kernel (real allocation failures under memory pressure
take the same path):

  WARNING: drivers/gpu/drm/drm_gpuvm.c:1661 at drm_gpuvm_bo_put+0x2ec/0x660 [drm_gpuvm]
  Call trace:
   drm_gpuvm_bo_put
   pvr_vm_bind_op_fini
   pvr_vm_map
   pvr_ioctl_vm_map

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 39 +++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7640867ed276a..cc7789a580661 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -223,7 +223,7 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
-	drm_gpuvm_bo_put(bind_op->gpuvm_bo);
+	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
 	kfree(bind_op->new_va);
 	kfree(bind_op->prev_va);
@@ -264,11 +264,11 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 	bind_op->type = PVR_VM_BIND_TYPE_MAP;
 
-	dma_resv_lock(obj->resv, NULL);
-	bind_op->gpuvm_bo = drm_gpuvm_bo_obtain_locked(&vm_ctx->gpuvm_mgr, obj);
-	dma_resv_unlock(obj->resv);
-	if (IS_ERR(bind_op->gpuvm_bo))
-		return PTR_ERR(bind_op->gpuvm_bo);
+	bind_op->gpuvm_bo = drm_gpuvm_bo_create(&vm_ctx->gpuvm_mgr, obj);
+	if (!bind_op->gpuvm_bo)
+		return -ENOMEM;
+
+	bind_op->gpuvm_bo = drm_gpuvm_bo_obtain_prealloc(bind_op->gpuvm_bo);
 
 	bind_op->new_va = kzalloc_obj(*bind_op->new_va);
 	bind_op->prev_va = kzalloc_obj(*bind_op->prev_va);
@@ -302,6 +302,8 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 err_bind_op_fini:
 	pvr_vm_bind_op_fini(bind_op);
+	/* Drain what fini() deferred. */
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 
 	return err;
 }
@@ -375,7 +377,11 @@ pvr_vm_gpuva_map(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_map(&ctx->vm_ctx->gpuvm_mgr, &ctx->new_va->base, &op->map);
+
+	mutex_lock(&op->map.gem.obj->gpuva.lock);
 	drm_gpuva_link(&ctx->new_va->base, ctx->gpuvm_bo);
+	mutex_unlock(&op->map.gem.obj->gpuva.lock);
+
 	ctx->new_va = NULL;
 
 	return 0;
@@ -405,7 +411,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_unmap(&op->unmap);
-	drm_gpuva_unlink(op->unmap.va);
+	drm_gpuva_unlink_defer(op->unmap.va);
 	kfree(to_pvr_vm_gpuva(op->unmap.va));
 
 	return 0;
@@ -427,6 +433,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 static int
 pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 {
+	struct drm_gem_object *obj = op->remap.unmap->va->gem.obj;
 	/* The split parts belong to the object of the mapping being split. */
 	struct drm_gpuvm_bo *vm_bo = op->remap.unmap->va->vm_bo;
 	struct pvr_vm_bind_op *ctx = op_ctx;
@@ -444,16 +451,20 @@ pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 	drm_gpuva_remap(&ctx->prev_va->base, &ctx->next_va->base, &op->remap);
 
 	if (op->remap.prev) {
+		mutex_lock(&obj->gpuva.lock);
 		drm_gpuva_link(&ctx->prev_va->base, vm_bo);
+		mutex_unlock(&obj->gpuva.lock);
 		ctx->prev_va = NULL;
 	}
 
 	if (op->remap.next) {
+		mutex_lock(&obj->gpuva.lock);
 		drm_gpuva_link(&ctx->next_va->base, vm_bo);
+		mutex_unlock(&obj->gpuva.lock);
 		ctx->next_va = NULL;
 	}
 
-	drm_gpuva_unlink(op->remap.unmap->va);
+	drm_gpuva_unlink_defer(op->remap.unmap->va);
 	kfree(to_pvr_vm_gpuva(op->remap.unmap->va));
 
 	return 0;
@@ -577,7 +588,8 @@ pvr_vm_create_context(struct pvr_device *pvr_dev, bool is_userspace_context)
 	drm_gem_private_object_init(&pvr_dev->base, &vm_ctx->dummy_gem, 0);
 	drm_gpuvm_init(&vm_ctx->gpuvm_mgr,
 		       is_userspace_context ? "PowerVR-user-VM" : "PowerVR-FW-VM",
-		       0, &pvr_dev->base, &vm_ctx->dummy_gem,
+		       DRM_GPUVM_IMMEDIATE_MODE, &pvr_dev->base,
+		       &vm_ctx->dummy_gem,
 		       0, PVR_PAGE_TABLE_ADDR_SPACE_SIZE, 0, 0, &pvr_vm_gpuva_ops);
 
 	mutex_init(&vm_ctx->lock);
@@ -611,6 +623,7 @@ pvr_vm_context_release(struct kref *ref_count)
 		pvr_fw_object_destroy(vm_ctx->fw_mem_ctx_obj);
 
 	pvr_vm_unmap_all(vm_ctx);
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 
 	pvr_mmu_context_destroy(vm_ctx->mmu_ctx);
 	drm_gem_private_object_fini(&vm_ctx->dummy_gem);
@@ -750,6 +763,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -831,6 +846,8 @@ pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, device_addr, size);
 	mutex_unlock(&vm_ctx->lock);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -865,6 +882,8 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 
 	mutex_unlock(&vm_ctx->lock);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -897,6 +916,8 @@ pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 	}
 
 	mutex_unlock(&vm_ctx->lock);
+
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 
 /* Static data areas are determined by firmware. */

-- 
2.43.0

