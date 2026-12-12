Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081552;
	b=tnBVag//e2rdbDlGBNr5iGG7/h5fXJ5loQd17X2HXlI/rEQEXijcwSxm48uWXbgKK5Wf
	 BkS+hwgLDk1o1ZmjgaZmRHjaqzhUSt9dl69/aXpErKhL3EBEOl1iJQdffaS4MK2GWvLoL
	 Fh4GLzwhE+Ir5TIQVgqX2vkePRGObY71kYooQKPVS2S5uPxx0g5xJcw7xB+eJyV38g/OM
	 R905i4MVASzwOBOeF8X+hkHXhBNsTL7ftmkckKJ2iRNS/P93Uuj+phvv3eTX8n/YpluSX
	 MW5QLEEo9XDBrv56WO2/cc/AArBFlPkcAFHUXByRLoophh9tiLwLkmw5KBrkDSTQ3lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
	b=3yrNOt4SNb4+VtVFDYC3e5/853nO4QsEYGjd9/YIgGZJSHhX9qFqOEQ9g4hlbCyW0Cnh
	 JOfh/Zomh+sB5wHavz80MCGR+bvFTiPqsl8k7R4jRvp57b/NtEzRDtmSx5OqLOBLodFZG
	 nF0BuDvU2VbmjhGueDBcGZwQH3GgwxrgFKu9HbtbcdPHIyLBrKkPTjwvDidf5oJZMatat
	 aDGMRxAbgTKL5fdipBsXh59ee4jyWg7u1H8hsRlI6cTPDzwgtPeZo/JTcyPpzoZ+1pph5
	 7xo0AmY91Nh9QfkGlvBX6EWr6SpGb0dfLOrz29f6m8I0pLf1JS9LYKkve6olQssQegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0zLUs/+j";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC87606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zLUs/+j
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so2410904eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081551; x=1797686351; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
        b=0zLUs/+jY/7jW8uQUs1OwZNocI9GOKuBgHeFXH012ZtZFtKwLYVu4ZYhcFVx2mbcp7
         wAIGyrxzbQVReZOT7bGF92qak22Ql+kyaCalVNtzVym8XRzgdCAsj37k+uKMx81eeBUU
         6a7LhzJD5u8Nbr/je26xaq48ce5CKxQsbhDixGP8Vpuv/BKwy03XhOONAoyjiDL+K1ZU
         vtzVqGzC8saiYkwTVgfAYqJw6cfpbuGY78sjn1RFlc6E/bwvn/RhiBiUmJzvmMnD+VsM
         UF59iPBaXC9R48YawWOLiKih1AKBs3AXqyqzmG6A2Qh3snsg13kJC7uYYF6doYxDpXIh
         igeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081551; x=1797686351;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZjPvYXXhxeDbVsf5Du5on57QGGkyiBy7gTbaWR5kXzo=;
        b=1NMF/sEpf/ICVsohDYbbkO5+sZOjnUloF2xEo0YzALdK3q4/XADnogISy8vxtxeVAr
         bAZI/CtZ5RSczwEGwvnUyMAGkdj9rMcXAqXnc2RXaZK9BPnkh8DEdDLmkRCUmyPVdHTl
         XS3q2zxc9bhkLZjMsGt1m2KfztfFMCr23ZKVNzQGlyQk2kZ6qRURuCKzWh2aD994SkmC
         MWnwbsMgQOVdfJuQBmJMEBMdOuH+rv7lF3Ntt0+qBcrrlbQmumfQQM4QUAbFAdyKjsue
         WNJe/jkbannU6F1hGfY3LqrOuRNdCCkShzsc0EVEPIMew+Hri8iZRkHqFPJfzLqdq73t
         Eu2Q==
X-Forwarded-Encrypted: i=1; AL+hErEAcOvZrGTs5Us/Q3sjheO+QgQMlYjUy5KBfAR8DFXRVYzcBuXxecsrpneNfoEykcGW4MTfLpHKFs3Kyio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZk8jVC5Tik5sC8MtG9PGm/t7KGn7KynqkrlSdClLsg8uAqZAG
	rhrL93ubT4aCBu6GJq/AI7Zveu3NBF20fUa8KituBKufZOPCWL1FI9Eu
X-Gm-Gg: AZFdTZcs85qHd7gv4HU1i06iAjpPDSzJyJ6NIyUJNNDbSBuszzavUN8M5FYnwNhHrDH
	FLR5Gvx3l2+TsBRyG3LW0U0gyNzy4ppkhO0HHITxo+Ou0gBJpFECMnAfRZ4yX4jheJHWNR2a2/D
	4nXuVTHZKM3KDE5KkhysHBle0r/k66uv1GhCbOYzI2GWrZbaD6TaBDDSPFl1g0dG3D+/S87PYR5
	IyEMQdbdI4SoWp1pGV9J1rHdxJYL9qwk+ktjGtyT8HYgmNJ8r8eXNl1jTy3XnHmbwmHFMbUOZ/q
	ijdaEpFdv1NjsLeVvSehdcOxQKdYO+xiNCLrJpHKHuZWU9CtPowBOBIN2Spo8f3BuFQtyNx1mJ0
	LeEhbmbVKBRWC4FucJ68y3M6Oe0JkNFm+iP49bQ17B3zHDnF6JlmkstuoWLubZksDgq60zUOde5
	aDhCRBpYr4pn0h7loE1+vzgm0F6yy4ibPSoKj8tWFxAMjkGwNyDWo6xJhcjygMXZvdCmarWnL4g
	lGQX8ecQEkfKDHXKLZCHxomM7zz6ch9dGalk7s0+f+A+l9HZYmGVZ0ERyJEodyWgpUMmGatJvec
	vsgR7+njDcnQ3tumjxkf3q26/Q==
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr2167857eec.11.1797081550562;
        Sat, 12 Dec 2026 05:19:10 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm12177929eec.6.2026.12.12.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:10 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 22:18:34 +0900
Subject: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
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
Message-Id: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKlJHWsC/23OSw6CMBCA4auYrh2lFUpw5T2MizK0UNNXWiAmh
 LtLJcaNu/mTmS+zkCSjlolcDwuJctZJe7cFOx4IDsL1EnS3NWEF45RRCmGOMDkrAghjwHgfoOB
 4qVTdYI2KbIchSqVfH/T+2DtN7VPimKW8oaK3MA5Rih9e0OofPlOgUJXIa96VlPHm1luhzQm9z
 VIrkoQ2CodDlrpoweqE5+8A+yfr+gbEAtZ16gAAAA==
X-Change-ID: 20261211-pvr-unmap-all-loop-06c35f79c7cf
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails before drm_gpuva_unmap() removes the VA from the tree,
the same VA is found again. If the failure persists (e.g. memory
allocation failure under memory pressure), the loop never terminates
and the task hangs.

Advance to the next VA whether or not the unmap succeeded. On failure,
warn and drop the VA in software so that the VA and its GEM reference
are not leaked.

The device mapping (PTEs and page tables) is left in place in that
case. Cleaning it up needs an unmap path that cannot fail, which is out
of scope here and left for a follow-up.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Changes in v2:
- Drop the VA in software when the unmap fails, as suggested by Alessio,
  so that it and its GEM reference are not leaked. The device mapping is
  left in place; fixing that is left for a follow-up.
- Kept Alexandru's R-b as the change is limited to the error path.
- Link to v1: https://lore.kernel.org/r/20261015-pvr-unmap-all-loop-v1-1-54c676d41269@gmail.com
---
 drivers/gpu/drm/imagination/pvr_vm.c | 41 ++++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cbdd15ed74f..b90926bfcb6 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -887,22 +887,49 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
+	u64 addr = vm_ctx->gpuvm_mgr.mm_start;
+	u64 end = vm_ctx->gpuvm_mgr.mm_start + vm_ctx->gpuvm_mgr.mm_range;
+	u64 va_addr, va_range;
+
 	mutex_lock(&vm_ctx->lock);
 
-	for (;;) {
+	for (; addr < end; addr = va_addr + va_range) {
 		struct pvr_gem_object *pvr_obj;
 		struct drm_gpuva *va;
 
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
+		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr, addr, end - addr);
 		if (!va)
 			break;
 
 		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
+		va_addr = va->va.addr;
+		va_range = va->va.range;
+
+		if (WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, va_addr,
+						    va_range))) {
+			struct drm_gem_object *obj = va->gem.obj;
+
+			/*
+			 * Unmap failed, so only do the SW cleanup for now.
+			 * TODO: PTE/page table cleanup needs an unmap path
+			 * that cannot fail (e.g. allocation failure or an
+			 * interrupted lock wait).
+			 */
+			drm_gpuva_remove(va);
+
+			/*
+			 * drm_gpuva_unlink() may drop the last reference to obj
+			 * through the vm_bo. Since obj->resv lives inside obj,
+			 * keep obj alive until obj->resv is unlocked.
+			 */
+			drm_gem_object_get(obj);
+			dma_resv_lock(obj->resv, NULL);
+			drm_gpuva_unlink(va);
+			dma_resv_unlock(obj->resv);
+			drm_gem_object_put(obj);
+
+			kfree(to_pvr_vm_gpuva(va));
+		}
 	}
 
 	mutex_unlock(&vm_ctx->lock);

---
base-commit: 255ee011cba95e035e7184d4d1c212913f490788
change-id: 20261211-pvr-unmap-all-loop-06c35f79c7cf

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

