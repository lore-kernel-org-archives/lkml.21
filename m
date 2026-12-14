Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282596;
	b=qqaIb5S8nPmvVbqJfdsYhCd7NjR7lCAWgrKRyRWSp+IMsuSAA5Nji9yZz7P1Qhv6gsEf
	 x6dvk5Fg0ofR14+vTZQANW5GCJFitFmKDgtDRjyhWbe36B3mXM/LFpd4KEhTVB5xxVfFX
	 IlglsYeC8nOUaPr4BCgXRLsoHvTsmeXcRhKX75VlKtiXDUzuAT2nKj0Ap2k6r3mx2zVTY
	 yqwi7j0H9iGtupAETLVSqb6FXFKKunxhIHPqCevCLP7uu22+XSjGJmlTyax3aGjnFC79F
	 aYoqLW23+51QukpUaTtQEWo/FF6xyg33nVXV36vvVXeb7GLr0y20yOC/glGSWx5PMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tb6upf4Jn7jtlgZib6Ic9wiWKHz0HhKDbsfzu+E5W0M=;
	b=YJkCqLausEqKJlQ83QcAtM1JgYe6IHLRTxHGHQfVv3TcFhNekMsz165TdjxPYTJ8P+fu
	 ExXuv+FYCZ+6W/Btu4mShV01g1k8yGATajvuAZdOjeqe+W+Sgb1047Bwf6P431WBfbJnc
	 WTJo4hP2xzUGt+hiUfgKZUs5ifvZ5JoNabaUWV1eJm7yza+thmr/3zNIYzg8D843i8r7+
	 2Lf4i8nN/fIX/GccSni+Th4e69qhedaTev/uL8kNVdD3GqX9HxwyDaz3I5AnOuO6z9bVn
	 TQ4yWj8YDmsRK3BeWPImftmstJm5hAOHhF6jMwrN7k5a+I7lCWLO8fWUm9rr7Dv4PUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK6GRpkO;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302B6606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK6GRpkO
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be9601f31so107093d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282595; x=1797887395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tb6upf4Jn7jtlgZib6Ic9wiWKHz0HhKDbsfzu+E5W0M=;
        b=vK6GRpkOhgIzN1JiM2mb7EYoBPNb76RxkV6l3LcUAgBzE6io0jIa4PXmg79ReNqsel
         vaWoZec656OO4rkIyXAo4Tqa+8fc42bFnJhGyUSNmAR1wdt0RgmsRuAOIzldSgP7CO5f
         1kVWy6YlMlr1Fo9edR7QVkFQn/OqaAH5DaLvm84Mqrq/QphVbcwrsAyIMy6BrqCWDFe9
         jXu2oqdX/5FOoqd5GynkVpQ5c31cW04zcgQKV7vHoRQHyTuAy3+TF3NDCjMiqWGEzDCY
         zDWSBEBRnhlU862fhfjkkQg3sq2mL5jFv0oneaW86jSrzNlocWHk7u3XTzzzeaj/zo7F
         7xhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282595; x=1797887395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tb6upf4Jn7jtlgZib6Ic9wiWKHz0HhKDbsfzu+E5W0M=;
        b=wajZ6eRt1UrA/mV7SJCpPUVmsLX6x3iDVnDawW1OaXCc+tzMRfW4bcOOzNTdq/sfI2
         FFv9NXHcZvt/idZJJcEhjt1uG6thOo9lcNERZmKmxOqgybNOKONiorrCp6oCqSisT2kg
         NvvVJhHUtutiGECpNzlje5rIcGtEG5a+wFgrREgx3aU/7nEM80BSsO40JcLD9CfRjrUx
         Xrp+vNlBovpHB+F5GxLP8ST7pR1BQxr7FWVKUDVfj2O1/4VyHyiGjRZpyvc27NH8eNQK
         RQ0kI8E1f9OzOEUGq1DZ8kiHVu4ZipY3vU/Nfvbi7D2ti6hZhVJPJdNNjPSZsdpnDDOw
         TnDw==
X-Forwarded-Encrypted: i=1; AL+hErErp/uqB1ruzErS7E/92QEjbQtuvJVeTsVDwcEyOVzksX0RzPK40hvSaSBm9AZUhdiYEe1ZjEcCr1yR+ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDKnwDYqovwmWMwBifnDtMCGctBN4IWYCpFk6kCJVKRfQ9awoP
	wFj4KARsK4aK7a4qOuuCyYTGQ2g9KwHNmjhWQAmLRnr50IcYqkvwt3qm
X-Gm-Gg: AZFdTZfeqC4FVpunjkOkKPkmXuIhV84oLTGYQNoFTDaXl7RjS5gNBrUlwaunrkmX4a3
	Rh5KLXOrFAEi1tAyklos4Np+r7S9KhgpKNK62lPpsoi6UA7iC13JSlV7pllSxBz8GAlzwloFms2
	nsa357x5x4tebtfnpAKLuwywnYuj3KIOMmxxRE7/GshD1UQaHWuw2XkByBFS+N7H4lj9DKC2SgE
	Hf6gFgHun6TgJtEL1FNqImfILmPnAUZeqAsqmo02OSsuRMFOc5cjmfXPfJ2oQksbDLn6JQjz/o7
	Hz9duOUGLP+dgjPVaCFoyoDIeI8xkUt7gyrY71JZSJHzsotaDjI/s0VbzFaLlw6akMKfpxd76TB
	M65pku4sHWFLVxnN3NLaLyRf1iXPJYeqdaSkfx4Fz4G4iXFr1FzMQqRF1OuSEN/FaxUnAhSDIDo
	USzNuD1cO/CZTWl7Ag2Io/WNVNRjvSR6mFhwFK0XZqABemw++Q39hJJT9MLPw+q7W34/3DYn5yA
	lSFkSV6Us8E79+Wla9I6MOy7yJXCbXNRXF4gHWaMBUk/pFmzkYaQi1McdK6yi1Bp42kzWrJfYwe
	brwpF+SvkRsHxmZYCjWyvs54yMlmG2nt49kSBec5nZTX1rVKlmdyMc3awCtAsJ7/aqRZA07Yp9g
	Opj731HM6IDh84MDVKUPItwO4RJ8g7eqWHQHfQjhyZZ+j5HNuEqnPgZTMEEp/FwQ=
X-Received: by 2002:a05:690c:288:b0:8b3:5fe3:90a5 with SMTP id 00721157ae682-8b7776ae0f1mr26563847b3.101.1797282595011;
        Mon, 14 Dec 2026 13:09:55 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b85329csm31063197b3.37.2026.12.14.13.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:54 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:50 -0500
Subject: [PATCH v5 3/4] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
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
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-3-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=12698; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=jKInufEyf4XbZXZPxa8DIbQWH4/ylb+7UuBsIC4J6+U=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomXqP7E2q5opXStn4Qzibjm6okXOf9sq0Ts7mnXa8
 i/09yzv+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1DfUM
 gQwdo3iInB6DRmZxcWlqkW5aQZFDXn5JYklmfl6xXn5Bal5BeoFeWmZaSUZGflFxKtAIvbzUElN
 XRzcjQwMTS0cLMycLR1MTZ2cnQyc3R0dnVycjS3MTA2dLRxNXS3MGLk4BmGsMnBkZbt34+WuG4K
 ISqTVRYd8Srk9eyiWVeuCt4z622TIpf9vUJjH8j/v4y09wptbM+LeNjqv0N1zyky9iXFG1bsfmJ
 7+0v6ww4gUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The coredump worker reads the IBs of the hung job from VRAM. Through the
CPU visible aperture that reads the BAR and writes the HDP invalidate
register, and through MM_INDEX/MM_DATA it programs registers, so a reset
must not run meanwhile. The worker is only queued once the recovery from
the hang is done, but another reset can still start while it runs.

Read all the IBs in VRAM with the reset domain locked for read, after
the VM and the IB BOs are reserved and the buffers allocated. The lock
has to come after the reservations:
amdgpu_userq_vm_validate_and_restore_queue() reserves the root PD and
then takes the lock for read, so taking them in the other order
deadlocks once a reset is waiting for the write lock.

Use a trylock and skip the reads if a reset is running. A blocking
down_read() can deadlock as well: amdgpu_pci_remove() flushes the worker
with the device lock held, and a PCI reset takes the device lock while
holding the reset domain lock for write.

Skip the IBs as well if a reset lost the VRAM holding them since the
hang. Each device in an XGMI hive can lose its VRAM in a reset
independently of the others, so record the VRAM lost counter of each
device in the hive in amdgpu_coredump().

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 217 ++++++++++++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  10 ++
 2 files changed, 181 insertions(+), 46 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 46f21db293cb..559a4e2ac193 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -238,20 +238,118 @@ static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
 					size - count, false);
 }
 
+/* An IB of the hung job, as read by amdgpu_devcoredump_print_ibs(). */
+struct amdgpu_devcoredump_ib {
+	u32			*content;
+	/* The BO holding the IB if it is in VRAM, read separately. */
+	struct amdgpu_bo	*vram_bo;
+	u64			offset;
+	bool			valid;
+};
+
+/*
+ * Tell whether a reset lost the VRAM of @bo_adev since the hang. The IBs can
+ * be in the VRAM of another device in the XGMI hive, which can lose its VRAM
+ * in a reset while this one keeps it.
+ */
+static bool
+amdgpu_devcoredump_vram_lost(struct amdgpu_coredump_info *coredump,
+			     struct amdgpu_device *bo_adev)
+{
+	if (bo_adev == coredump->adev)
+		return atomic_read(&bo_adev->vram_lost_counter) !=
+		       coredump->vram_lost_counter;
+
+	for (u32 i = 0; i < coredump->num_peers; i++) {
+		if (coredump->peers[i].adev == bo_adev)
+			return atomic_read(&bo_adev->vram_lost_counter) !=
+			       coredump->peers[i].vram_lost_counter;
+	}
+
+	/*
+	 * Not recorded when the hang was detected, because allocating the
+	 * peers failed. Assume the VRAM was lost.
+	 */
+	return true;
+}
+
+static void
+amdgpu_devcoredump_read_vram_ibs(struct amdgpu_coredump_info *coredump,
+				 struct amdgpu_devcoredump_ib *ibs)
+{
+	struct amdgpu_device *adev = coredump->adev;
+
+	/*
+	 * This worker is only queued once the recovery from the hang is done,
+	 * so this only fails if another reset has started since. Don't wait
+	 * for it: amdgpu_pci_remove() flushes this worker with the device lock
+	 * held, which a PCI reset takes with the reset domain locked. The
+	 * devices of an XGMI hive share the reset domain, so this covers the
+	 * VRAM of a peer as well.
+	 *
+	 * Nothing here may allocate memory, since reclaim can wait for a
+	 * reset through the MMU notifiers.
+	 */
+	if (!down_read_trylock(&adev->reset_domain->sem))
+		return;
+
+	for (int i = 0; i < coredump->num_ibs; i++) {
+		struct amdgpu_devcoredump_ib *ib = &ibs[i];
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
+		struct amdgpu_res_cursor cursor;
+		struct amdgpu_device *bo_adev;
+		u32 off = 0;
+		int idx;
+
+		if (!ib->vram_bo)
+			continue;
+
+		bo_adev = amdgpu_ttm_adev(ib->vram_bo->tbo.bdev);
+
+		/* The IB is gone if a reset lost the VRAM since the hang. */
+		if (amdgpu_devcoredump_vram_lost(coredump, bo_adev))
+			continue;
+
+		/* The aperture path doesn't check for unplug itself. */
+		if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			continue;
+
+		amdgpu_res_first(ib->vram_bo->tbo.resource, ib->offset, size,
+				 &cursor);
+		while (cursor.remaining) {
+			/*
+			 * The MM_INDEX/MM_DATA fallback for CPU invisible VRAM
+			 * keeps interrupts disabled for the whole call, so read
+			 * 4 KiB at a time.
+			 */
+			u64 len = min_t(u64, cursor.size, SZ_4K);
+
+			amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
+						     &ib->content[off], len);
+			off += len / 4;
+			amdgpu_res_next(&cursor, len);
+			cond_resched();
+		}
+		drm_dev_exit(idx);
+		ib->valid = true;
+	}
+
+	up_read(&adev->reset_domain->sem);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
 			     bool sizing_pass)
 {
 	struct amdgpu_device *adev = coredump->adev;
+	struct amdgpu_devcoredump_ib *ibs;
 	struct amdgpu_bo_va_mapping *mapping;
 	struct amdgpu_bo *abo;
 	struct drm_exec exec;
 	struct amdgpu_vm *vm;
-	u32 *ib_content;
 	u64 va_start, offset;
 	u8 *kptr;
-	u32 off;
 	int r;
 
 	/*
@@ -271,6 +369,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		return;
 	}
 
+	ibs = kvcalloc(coredump->num_ibs, sizeof(*ibs), GFP_KERNEL);
+	if (!ibs)
+		return;
+
 	/*
 	 * Lock the VM root PD and every IB BO together in a single drm_exec
 	 * ticket. Reserving the IB BOs one by one while the root PD is held
@@ -299,25 +401,29 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		}
 	}
 
+	/*
+	 * Allocate the buffers and read the IBs that aren't in VRAM first, as
+	 * the VRAM is read with the reset domain locked.
+	 */
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		struct amdgpu_devcoredump_ib *ib = &ibs[i];
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
-		bool emit_content = false;
 
 		/* amdgpu_device_mm_access() can fail without telling us. */
-		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
-				      GFP_KERNEL);
-		if (!ib_content)
+		ib->content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
+				       GFP_KERNEL);
+		if (!ib->content)
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
 		if (!abo || !abo->tbo.resource)
-			goto output_ib_content;
+			continue;
 
 		if (va_start + size >
 		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
-			goto output_ib_content;
+			continue;
 
 		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
 			 mapping->offset;
@@ -327,44 +433,17 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		 * aligned, which the VRAM access helpers refuse to read.
 		 */
 		if (!IS_ALIGNED(offset, 4))
-			goto output_ib_content;
+			continue;
 
 		switch (abo->tbo.resource->mem_type) {
-		case TTM_PL_VRAM: {
+		case TTM_PL_VRAM:
 			/*
 			 * The BO can be in the VRAM of another device in the
 			 * XGMI hive, which KFD maps into this VM directly.
 			 */
-			struct amdgpu_device *bo_adev =
-				amdgpu_ttm_adev(abo->tbo.bdev);
-			struct amdgpu_res_cursor cursor;
-			int idx;
-
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
-				break;
-
-			off = 0;
-			amdgpu_res_first(abo->tbo.resource, offset, size,
-					 &cursor);
-			while (cursor.remaining) {
-				/*
-				 * The MM_INDEX/MM_DATA fallback for CPU invisible
-				 * VRAM keeps interrupts disabled for the whole
-				 * call, so read 4 KiB at a time.
-				 */
-				u64 len = min_t(u64, cursor.size, SZ_4K);
-
-				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
-							     &ib_content[off], len);
-				off += len / 4;
-				amdgpu_res_next(&cursor, len);
-				cond_resched();
-			}
-			drm_dev_exit(idx);
-			emit_content = true;
+			ib->vram_bo = abo;
+			ib->offset = offset;
 			break;
-		}
 		case TTM_PL_SYSTEM:
 			/* Don't allocate the pages of a BO just to dump them. */
 			if (!abo->tbo.ttm || !ttm_tt_is_populated(abo->tbo.ttm))
@@ -387,12 +466,12 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				break;
 
 			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
-			memcpy(ib_content, kptr + offset_in_page(offset), size);
+			memcpy(ib->content, kptr + offset_in_page(offset), size);
 			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
-				le32_to_cpus(&ib_content[j]);
+				le32_to_cpus(&ib->content[j]);
 
 			ttm_bo_kunmap(&map);
-			emit_content = true;
+			ib->valid = true;
 			break;
 		}
 		default:
@@ -402,19 +481,24 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			 */
 			break;
 		}
+	}
 
-output_ib_content:
+	amdgpu_devcoredump_read_vram_ibs(coredump, ibs);
+
+	for (int i = 0; i < coredump->num_ibs; i++) {
 		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
 			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
-		if (emit_content) {
+		if (ibs[i].valid) {
 			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
-				drm_printf(p, "0x%08x\n", ib_content[j]);
+				drm_printf(p, "0x%08x\n", ibs[i].content[j]);
 		}
-		kvfree(ib_content);
 	}
 
 unlock:
 	drm_exec_fini(&exec);
+	for (int i = 0; i < coredump->num_ibs; i++)
+		kvfree(ibs[i].content);
+	kvfree(ibs);
 }
 
 static ssize_t
@@ -592,6 +676,7 @@ static void amdgpu_devcoredump_free(void *data)
 	for (i = 0; i < coredump->num_rings; i++)
 		kvfree(coredump->rings[i].ring_dw);
 	kvfree(coredump->rings);
+	kvfree(coredump->peers);
 	kvfree(data);
 }
 
@@ -626,6 +711,45 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	adev->coredump = NULL;
 }
 
+/*
+ * Record the VRAM lost counters, so that the worker can tell whether a reset
+ * lost the VRAM holding an IB since the hang.
+ */
+static void amdgpu_coredump_save_vram_lost(struct amdgpu_device *adev,
+					   struct amdgpu_coredump_info *coredump)
+{
+	struct amdgpu_hive_info *hive = adev->hive;
+	struct amdgpu_device *tmp_adev;
+	u32 i = 0;
+
+	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
+
+	if (!hive || adev->gmc.xgmi.num_physical_nodes <= 1)
+		return;
+
+	/*
+	 * The callers hold the hive lock, which keeps the device list stable
+	 * and no longer than number_devices.
+	 */
+	lockdep_assert_held(&hive->hive_lock);
+
+	coredump->peers = kvcalloc(atomic_read(&hive->number_devices),
+				   sizeof(*coredump->peers), GFP_NOWAIT);
+	if (!coredump->peers)
+		return;
+
+	list_for_each_entry(tmp_adev, &hive->device_list, gmc.xgmi.head) {
+		if (tmp_adev == adev)
+			continue;
+
+		coredump->peers[i].adev = tmp_adev;
+		coredump->peers[i].vram_lost_counter =
+			atomic_read(&tmp_adev->vram_lost_counter);
+		i++;
+	}
+	coredump->num_peers = i;
+}
+
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
@@ -654,6 +778,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	amdgpu_coredump_save_vram_lost(adev, coredump);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 500bc0782488..43614e01497c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -43,6 +43,11 @@ struct amdgpu_coredump_ib_info {
 	u32				ib_size_dw;
 };
 
+struct amdgpu_coredump_peer {
+	struct amdgpu_device		*adev;
+	int				vram_lost_counter;
+};
+
 struct amdgpu_coredump_info {
 	struct amdgpu_device            *adev;
 	struct amdgpu_task_info         reset_task_info;
@@ -50,8 +55,13 @@ struct amdgpu_coredump_info {
 
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
+	int				vram_lost_counter;
 	struct amdgpu_ring              *ring;
 
+	/* The other devices of the XGMI hive when the hang was detected. */
+	struct amdgpu_coredump_peer	*peers;
+	u32				num_peers;
+
 	struct amdgpu_coredump_ring	*rings;
 	u32				num_rings;
 

-- 
2.56.1

