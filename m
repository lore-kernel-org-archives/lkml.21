Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665966;
	b=jJQVCuBkbcbW/ERR4FM84LJjHBmss9gsegvbH6IVm9C6Q/QRH+L3MHKjXJ0jutF3Hsae
	 MKstOcQgnK78xQEKW9NoHFux8XCeJgAhhw7+RVOwaOV4nHIPlh96nX8fxCRyz8q18OdYw
	 pst8agqKqA3obi8PpvdnDNKYAbqA8fH7aJJ0ZbisT2ADRMHsJb3cFVmGsf3CucoY596Hl
	 p16XI5MutMUlNKkl+E0sId3I3PFN814C7gwm/cY27e23XPP3bP5Jr42LvdiB35Xj5UUYy
	 0Pj26Kj2Eyd8UDoX1CXycyVPB3Ls6zWw5ztFaw8G7wFGjRRcHl2gCP0o/MVZ+laorsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
	b=k+x6ODnhR3GHE7a7ckDGwLW8jvpGJpB7Qzg97z7SyuhrCKURQBAnu8LtgJ1jZEAAjPPo
	 9Va1CF98MOqVCd3ucehjfhEAxhrI73Tvlf0FWxUnSD8xECQAM473i9CewwkSxso0lgoyg
	 Q4tBPuF6SdSGqFy6TdyvFsB+lECN04Xo16VConuVYTz8N0ubsvOCZscESLOHQPAjQJke2
	 SvxTNChsrWV6GkOelT6McZJ+WNMY15vVpFXrLV5R6CWYYdpEDrHZNwx7zs3JXEfNn/LPF
	 W+V8Zslaw7MqXwrQiCrHYXM1+xV6USZr6UjvT3EZn18GK509wpgBHXdcoWgJnKfp4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+wRGZSW;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE71606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE71606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+wRGZSW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f52b18e6d0so13231905ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665965; x=1798270765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
        b=v+wRGZSWFV/2AiHZ84BNeTcv3Mupc3GirdkSr73sLFMtmQdbmwg7IY3/avVymN93rL
         ex9qV1YeVIACr6PalTw3tb7h7bgnnAOlz/sxM0CO6fsWrVeRhX1eTVdWBnbmUDSWXOfH
         kk5dGTaXYbNzJA0qWyIxmUDtRkteYZdLAOByRw7ugKeGXZ23qfmL9rQel7aoXK1Bh6YB
         llydNnwsPU/4/cOyGf49p9Ed7lUlozcWUda6eIAUKYQyRa2VuMNRCn5eu5j2leplxvd4
         tnqZ6EeNjkmOfjzBSt254+fnjC62QR0jhRrUVAot0b7Oufmvn89t/aNJrNF9yIcMDU2O
         QSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665965; x=1798270765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
        b=k4ahxKRCiQTNPpnNEujXrn6nCKZ4sE7Sm2THwjAg+pzQX/dgd0y0TDObplXV7LKOSR
         s1/ClKscGFJOZWyp2qnehBPbP/ItGaHXX77U5QOQF/kIDQTMrYrMT+/lvFFCbaIIt4gp
         AenxX74LDaXASrbXxfIlIlrtmN/IIQw3MwWZGfENn78DpMS6UJkpRwXs55JTMwFyyTGB
         zaqkdyAklglO6P+lAF1Rno3GzijB++rbZGQzzjcAOcQMNc91FRFTyCjeAI0rO/3VbFmC
         4bg7oNNScRYOvmPJDrBzk7dgHWq15LuYx5zwD9MLbocAFDHnvovmfVWvm5EEbHFJEZk0
         bG1Q==
X-Forwarded-Encrypted: i=1; AL+hErGe24X5KcAoBwnGysurWhQ/BByDdoRcO6XFsn4AYtLWMEh4x1S4tHUSB/tdPn/vqUoDg5zUersEEJaaXYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmbcAn1AlbRtruzLCaoOKGuZEVqnUQ5QJPtPvr1gdGV2lSWxhN
	UBwh4H24eS28/6NbwA+ZA8EpDBYTQBYM33TTxHO0wESwH7fuzwQ/7Gsk
X-Gm-Gg: AZFdTZcr5yik35wtti+1omGflYjF8nM1vE3Cx0kqNdVs12fd/6r0JDK3QGAnvkkdKhk
	NvIH6HGj/qdbb0lX5CRjPnPBoPoteGTh23PqbS4GZJrm79SgzHO5KWPUQWe5RrZbpkj3RKLL9LM
	tbzBQrKJ+sfSsLEfuocQ6DqfFMQutBVRgMVxdt2Ko6War7esksU6WmXDXKyDG2GJxAbSlgWByi0
	zvJWukES8jV5GWilOXYEoUoarhS03xeLfQw2Q7znk2ZR6UimrDCNjXU9Qi3d/jsK43QIaX2f6o3
	bZbNhp9DUYUTgQt0ME+xZgTv9ZVxoafPKVvsxHXK97qG+c77HNAteQvf5AkGrhStjpNLS5ou79X
	gXskn5UK1ZNzGLU9j5w/NdXdWP8PhKqcJfNQ9lnpZvsH+SH7ZyMR4w3X2QgNH1kMOqKlExWAMqH
	KGVm78LvaSNkJ4tB3oRkYbQ1ZN38fUsfoG9FKOGt2MK93RlRVcsscU5+6eCHtNb4HB6ZPx2F034
	kVtXnQW8vTBs44n1FhSrhnWlJ1YO/lGE6al1dsMo6c47FwGP3MUuNFlxWgfeWQjgFDcQWi4PkPH
	mRKS3E7BPg+SEW5QTlmtE1Ssqj9fa3groDCqwcpJSGlU8VU=
X-Received: by 2002:a17:902:f787:b0:2f4:308c:65d3 with SMTP id d9443c01a7336-2f58cccd573mr7726125ad.44.1797665964347;
        Fri, 18 Dec 2026 23:39:24 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:24 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:08 +0900
Subject: [PATCH 3/7] drm/imagination: Stop locking reservations around map
 and unmap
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-3-fc2a400f9e83@gmail.com>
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

The GPUVA lists are now protected by gpuva.lock instead of the
reservations, so map and unmap no longer need to lock the reservations.
Nothing else on that path relies on them.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 44 ------------------------------------
 1 file changed, 44 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cc7789a580661..887de2ce274b8 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -693,16 +692,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 	}
 }
 
-static int
-pvr_vm_lock_extra(struct drm_gpuvm_exec *vm_exec)
-{
-	struct pvr_vm_bind_op *bind_op = vm_exec->extra.priv;
-	struct pvr_gem_object *pvr_obj = bind_op->pvr_obj;
-
-	/* Acquire lock on the GEM object being mapped/unmapped. */
-	return drm_exec_lock_obj(&vm_exec->exec, gem_from_pvr_gem(pvr_obj));
-}
-
 /**
  * pvr_vm_map() - Map a section of physical memory into a section of
  * device-virtual memory.
@@ -730,15 +719,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
 					  pvr_obj_offset, device_addr,
@@ -750,16 +730,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +764,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 			u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
 					    device_addr, size);
@@ -809,16 +772,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
 
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

