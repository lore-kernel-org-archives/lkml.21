Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358169;
	b=wtuME487J2NPM0Dm5Hd+UJfKucubFvfbQasnm7dRz+83f4M+VBK0W+2JqOyDUIXKvV4t
	 TQLVFJErpUTXY7jDa9MYqwllC6pihgkdtH/OUdVEN6mf+SAnI/iKpbPfamoYqFQyXtMQx
	 57qfe01JxTMkIrhO3sYawooge03liHK78gQAQdKkL86YCLqVG/fyM88WNWw12xswySUKb
	 OikcmzV+aGeWaEkVgj2ZOsbrgVHhwkxI6MZxkNK+Unf9oQuew/600SA6rU62wITzyyfef
	 tkr6QGoVVd4c9HXeg6/AC+NVAvCgJ9dZZHzL30vf0BjlJRzgHCkQC1JiUY9ebIVoHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
	b=35qJeAnrGbrqjUGBK8mU8WQFAVPEAU62zoCmzNtkURxVPnL1b1dhPkhP9kfXWBbmSI3h
	 A8gJCdTbkgXHSl831b+8JvcEdQg1UPa3CTEZYwg2/t1oFBBk7mNKiu0LH40PmzY57gFZp
	 80QWVHBVnnA0RcXIbsI92SZ9wKNEaV908RZLnqVfzRK/8QZFd3fPPSXi87sYsTvX3myw9
	 RW8fljFtfhywDw9NlPm0Q/CLLbLZlUEltvFKjUmb3MxTwSRNZtDyCaNv8F8QwjIc6Kc++
	 NYIbI2bvQ6LJUzaVi/3ybhZBn7Qmi8uxyh/tZ3msqTBeD8hJBaiboQnNdamKAkr1T6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOduDgWa;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DAB606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DAB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOduDgWa
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d5e645d1so8699447b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358168; x=1797962968; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
        b=SOduDgWa/GhHy2vAabpyXPHWxLxdr8ZXkbxtd1KWHVEy0P1KVsdUUfToVSR5jFDeMi
         roMFlU1kYvmakNks8J3i5V1sqMzRMq8cuLBogDb2e3bvhkJzi0z8n099x/wfkMXiMR7g
         aEbVIhvSzvqnC8VjNNYQjsvhHvnUxDFdfhdATtI9SfJPcBXATxKoEPEFHjKRUx9fjWe9
         lc2Uh3Dvm2DLb1tiku8TyVgoNLUKqjAbXgyRX0ivHNkmumx7BgEFXiNe/8eN5INQP+wh
         64j/He7RrXN+i7mEPxfIPToFeFD1hzuMwHnmszbkyP1agcMqL2CWanRxPsy1Z2IdyFdy
         F4CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358168; x=1797962968;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
        b=vaW8L23+5EvyzyQ/O5PZnpEGLjHBvpdkhYBqcfgaqP3mM038AkSSD8NoKXn+YmoupL
         ELF6INQR6OtX1eXKI2ovTqfCNDHNz70fU9m3HsPFgJaYcEiu6FXZEfWcv7nh5Ek4rPHk
         zpx7XvcHKF/zFyG2DQrTJPHFf3CYiGkMHHoMIGhQjFGx5I5AvLYmFJu+r2YUnDd2ZfSV
         1OqkXBCy0b1mLPgaGGv0WttmKAXUSwASYy23mAJzXj7NIHcYPipNmOYkXO3QyAftCZX/
         vi1I+1ZaHHfe5bMDlv4+6Xo534F0EKwCMOPdZQ2959s7ujYLTWxE23Pw/ng4FHwdrotH
         Cbfg==
X-Forwarded-Encrypted: i=1; AL+hErGGIlhu96wPAbq6CCh3bivxCUuF6veCYaVg2Ep15stbISLfDfI18Uz5Vc4LMcCU2Shb6SRQNkNB50Q3ALM=@vger.kernel.org
X-Gm-Message-State: AB4q+uERwEY8ybR8MoJ6TsvVY+0AOHb0Sh7+Qj2nhuRl9gsrHRu4TQkl
	4L6e5TgYNmZTcWtK9J+HcazdmRJOgRar1uqBjjG02km2mA7kBrVG9/5Q
X-Gm-Gg: AZFdTZeaW0JzfxlP5TGzAiQzYcHHlNNWrqIuMP/yAyUCTbZ7LLBY/MDlzuCzQVpj3xx
	aOA1dk7IDGU3NSJ0IBV+Ay2utat8TEGnbuXscPMTMrzE0PXxV1GvbmIp4Jx9x8GejowHNRaXTbH
	3TgWhrQCL25cJtAcGKpyakRPSz176SSkVOt3eg9vlJ4vH3YL7nuUD20/2orCxp6zgpmTtMCBrQr
	Sa3Tv3aEQHG7BUXN0fnpPL1WOi9LaCEwqet525/zzkXk6LLz2gkVFlYO3ndx0GEKTimTlZ3BIyJ
	5jHT5nxxa9RnYDrkzRuYzXbVeBqUel5Ie6hpT5EFdP1s7IE9PmKL99PZYQ9jq6NJ5mttq8etTGs
	wgEuI1Dd6ZzUNvQ2m1dcDkGh6ydh7iXKD0xTJbVh0vIDV49lG6kYia1cT9v9QEC6v4hRFMabrbs
	EhebXEfXps0I/kpNvks32spnGLJn/qjq2fKM1bGUoJpiL/3ypFHKmvr38v7/B8wWPNHjeBnxYdT
	zNf+ZsdCGJpU8Jz07ezhAjGcT64gwTzLbg4e0c64j1ZvO0DbbajZmX70AK6ADojBKx/NHqCxo+S
	tgPSMvVKULfOJnSPIzCbA9fdowqya0aCpRvbLehj/jiam+veeHwN11NqNBvEUklCFmyTjptkIcS
	L2ahaF5ARiYO8vJtctiYKAYWM4l2GJTlrKKyc6e0oF9RUcefBr06chP7oscIX3EU=
X-Received: by 2002:a05:690c:c14b:b0:8b1:55ea:c6cf with SMTP id 00721157ae682-8b7a5530139mr9622907b3.52.1797358166052;
        Tue, 15 Dec 2026 10:09:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8431065sm12292037b3.8.2026.12.15.10.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:22 -0500
Subject: [PATCH v6 3/5] drm/amdgpu: don't wait for reservations in the
 devcoredump worker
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-3-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7775; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=OElcA56LH7zBXUg5DaT+iOgQk5uACLaH9mD9azRDwyQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLcf7XtsrIq2lL9f5X5k+2BrYLrxayeWG55u1/1Z
 V943NO0jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlGp4/hf/D176+ePt
 szVWd2b76Qc6eo56of6w6YGWycf/hYtVS7tTAjw8x8N46IuEnnksx21aZcKw5/1Cl87PCdu2GfH
 v4Iv7kjjgcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The coredump worker reserves the VM root PD and the BOs of the IBs of the
hung job with drm_exec, which waits for the reservations to be released.
amdgpu_pci_remove() runs with the device lock held, and flushes the
worker in amdgpu_coredump_fini(). If the holder of one of those
reservations waits for a reset, and the reset takes the device lock, as
a PCI reset does in pci_reset_function(), none of them can make
progress. amdgpu_userq_vm_validate_and_restore_queue() for one holds the
root PD while it takes the reset domain lock for read in
amdgpu_userq_map_helper().

Only trylock the reservations, and leave out the contents of an IB whose
BO is busy. Trylock the root PD for the whole dump, which keeps the
mappings and the BOs behind them alive, through a new
amdgpu_vm_trylock_by_pasid(), and then the BO of each IB while it is
read, unless it shares the root PD's reservation. Locking the IB BOs
one at a time also avoids taking the same reservation twice for IBs in
the same BO.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Reported-by: Christian König <christian.koenig@amd.com>
Closes: https://lore.kernel.org/r/a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 56 +++++++++++-------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           | 36 +++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |  2 +
 3 files changed, 64 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index d768513f9bc9..619c76048e18 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -26,7 +26,6 @@
 #include <linux/pm_runtime.h>
 #include <linux/utsname.h>
 #include <drm/drm_drv.h>
-#include <drm/drm_exec.h>
 #include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
@@ -261,8 +260,8 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 {
 	struct amdgpu_device *adev = coredump->adev;
 	struct amdgpu_bo_va_mapping *mapping;
+	struct dma_resv *root_resv;
 	struct amdgpu_bo *abo;
-	struct drm_exec exec;
 	struct amdgpu_vm *vm;
 	u32 *ib_content;
 	u64 va_start, offset;
@@ -288,35 +287,20 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	/*
-	 * Lock the VM root PD and every IB BO together in a single drm_exec
-	 * ticket. Reserving the IB BOs one by one while the root PD is held
-	 * would be a recursive reservation_ww_class_mutex acquire without a
-	 * ww_acquire_ctx, which trips lockdep and self-deadlocks for IB BOs
-	 * that share their dma_resv with the root PD (always-valid BOs).
+	 * Only trylock the reservations. amdgpu_pci_remove() flushes this
+	 * worker with the device lock held, so waiting here for a reservation
+	 * whose holder waits for a reset, which can need the device lock,
+	 * deadlocks. Holding the root PD keeps the mappings, and the BOs
+	 * behind them, from going away.
 	 */
-	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 1 + coredump->num_ibs);
-	drm_exec_until_all_locked(&exec) {
-		vm = amdgpu_vm_lock_by_pasid(adev, coredump->pasid, &exec);
-		if (!vm)
-			goto unlock;
-
-		for (int i = 0; i < coredump->num_ibs; i++) {
-			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
-
-			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			abo = amdgpu_devcoredump_mapping_bo(mapping);
-			if (!abo)
-				continue;
-
-			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
-			drm_exec_retry_on_contention(&exec);
-			if (r)
-				goto unlock;
-		}
-	}
+	vm = amdgpu_vm_trylock_by_pasid(adev, coredump->pasid);
+	if (IS_ERR(vm))
+		return;
+	root_resv = vm->root.bo->tbo.base.resv;
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
+		struct dma_resv *resv = NULL;
 		bool emit_content = false;
 
 		/* amdgpu_device_mm_access() can fail without telling us. */
@@ -328,7 +312,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
-		if (!abo || !abo->tbo.resource)
+		if (!abo)
 			goto output_ib_content;
 
 		if (va_start + size >
@@ -345,6 +329,16 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
+		/* Always valid BOs share the root PD's reservation. */
+		if (abo->tbo.base.resv != root_resv) {
+			if (!dma_resv_trylock(abo->tbo.base.resv))
+				goto output_ib_content;
+			resv = abo->tbo.base.resv;
+		}
+
+		if (!abo->tbo.resource)
+			goto unlock_bo;
+
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
 			/*
@@ -433,6 +427,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			break;
 		}
 
+unlock_bo:
+		if (resv)
+			dma_resv_unlock(resv);
 output_ib_content:
 		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
 			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
@@ -443,8 +440,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		kvfree(ib_content);
 	}
 
-unlock:
-	drm_exec_fini(&exec);
+	dma_resv_unlock(root_resv);
 }
 
 static ssize_t
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index a627a3092990..41cdbaeb1943 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3106,6 +3106,42 @@ struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 	return vm;
 }
 
+/**
+ * amdgpu_vm_trylock_by_pasid - look up a VM by PASID and trylock its root PD
+ * @adev: amdgpu device pointer
+ * @pasid: PASID of the VM
+ *
+ * Like amdgpu_vm_lock_by_pasid(), but never sleeps, for callers that must not
+ * wait for a reservation, such as the devcoredump worker, which is flushed
+ * with the device lock held at teardown. The root PD is trylocked under the
+ * PASID lock, and holding its reservation keeps the VM alive without a
+ * reference: amdgpu_driver_postclose_kms() clears the PASID's owner before
+ * amdgpu_vm_fini() reserves the root PD to free it. On success the caller
+ * must unlock vm->root.bo with dma_resv_unlock().
+ *
+ * Return: the VM on success, ERR_PTR(-ESRCH) if the PASID has no VM, or
+ * ERR_PTR(-EBUSY) if the root PD is contended.
+ */
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid)
+{
+	struct amdgpu_vm *vm = ERR_PTR(-ESRCH);
+	struct amdgpu_fpriv *fpriv;
+	unsigned long irqflags;
+
+	amdgpu_pasid_lock(&irqflags);
+	fpriv = amdgpu_pasid_get_fpriv_locked(pasid);
+	if (fpriv && fpriv->vm.root.bo) {
+		if (dma_resv_trylock(fpriv->vm.root.bo->tbo.base.resv))
+			vm = &fpriv->vm;
+		else
+			vm = ERR_PTR(-EBUSY);
+	}
+	amdgpu_pasid_unlock(irqflags);
+
+	return vm;
+}
+
 /**
  * amdgpu_vm_handle_fault - graceful handling of VM faults.
  * @adev: amdgpu device pointer
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index f6285a9d9e98..10fd477f7765 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -529,6 +529,8 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 
 struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 					  u32 pasid, struct drm_exec *exec);
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid);
 
 void amdgpu_vm_set_task_info(struct amdgpu_vm *vm);
 

-- 
2.56.1

