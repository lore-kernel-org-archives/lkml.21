Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723909;
	b=f1Fj+jG6nRpM4Ldlij7Mos5jEoCw1UdICpUibIu9wNazp4dBGnIW4NKrgzMc+UPsYjjq
	 MFvfDexJwHa+eo8sdBWnrdPIGP0v4ZGp5b54RLdVxltEMMTardxKFnI8fwdRj/apXUXr6
	 e65ViwCmXyQWSI/ipXpzA/TJD93zGdYgTgaPUoW3RTFdovJNhR37qiLF5iqWiD54NmNPF
	 /FzEMUqltIjRR0WQMS3z5o+I81qNhajc8Lpq9DdcH6pRPvoaN2TU6irBuwJX6yvSpAC9V
	 03tOMZYihkVHyTwiCI2X6tCdGqaztd1VX4GiJvUoUAYfVP6SZoxPoHiCgwYe3w9VNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OMSgtlFiIwhRsB8vOKX1hPnxxxCaOkOetA6hLKOJBJg=;
	b=c3ljlJTwl3u4Zb4xBrwTqcq7lfv/0uHy1p08wb60MilQePgzviABOzUVA53FXCHhi74J
	 vBBeYss5sOZO5w1RMKfAgld5zhAmUoTK6smmS7IbFj/60A+gqgIEyubFMEAVaSA41reul
	 KFBRLSthNdNgkVtkANmDDvmc3ZCQzyBOqca9aXi5FVj+LHijnNIn0Ba7BCCxD+PpWoFBk
	 Ho6o9b7jI6/8iWD1CvmJeZDLNaCtKf+J9J7RiTwPE+VtMoj/vnXkXu7J7AWIPnRjO+GS7
	 CefLsXovqmbIsnAMpcLLMZrS5xU99b6smCbyZogg4s1wAeifz+j9NP0ehBdnttqayDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyabtrp1;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06B4606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyabtrp1
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so783419a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723908; x=1797328708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OMSgtlFiIwhRsB8vOKX1hPnxxxCaOkOetA6hLKOJBJg=;
        b=Nyabtrp1jAQjNKQBoh6wQ+iMUCHYuJlUEoIYLq3PiYq2aPTmanR3Z6yUOZeeKU1me1
         gAfPb2uCXEE5Fws+S0nvS3iQHqDycNj0SKBTXutTtTM24F9vV3d/J7N5pfuzzJOiRTcO
         cz0AM+1/TDTtTkYODHSAzTyGEk+7aWCE61+Vngel45hUHBmihxAq4xcYYuGGkgnX+Z5q
         a4lEoFDZzc6ORT474WbrfOgIRlAlgOinUP1fCOzHvQ+rZwZ8ctUxYxdGrrx6u+ZaMu6a
         /ia+/csffjYLnlOI6gfggvUDlt7cv+uqJthY6H/eNvGrQipQnidFgizj5PakmJObhJKB
         wVlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723908; x=1797328708;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OMSgtlFiIwhRsB8vOKX1hPnxxxCaOkOetA6hLKOJBJg=;
        b=OdpDY07zkH+Tci2C08adjLNenHUJkzXajFRLBOY3JH5PjV1T3qTahFZ7q5cWuAvfgv
         nqMShv6AQj8AplNUdrucC0Lc9dZKwkqsDbjDAOzSEG/vWDCc8opk3Q53WarSnEh9wwvL
         2+1trcPaCADtDDZ0Y+IeYQJdlTDIgHonWZQIcT/M/JANzBzjunlj8dmSOAywH4viN+iV
         4AZkMfZTZSaaoTgH+xqMkNEPe0bsp/WBHAm2gOMWuIzcfmDWNIyHK0i/bp/u+duFU5b3
         4c5my4lYjHmhnTebDviAKPGJPt5tUg0hVtT8BnPZ979VSqNcKuh2huoB3X3nAq2ZHTgf
         iFNg==
X-Forwarded-Encrypted: i=1; AL+hErHFJ7rGbaCzplzbTpsYwiOqskgGE17iNV6arVzi0UatPcBYTwY8cE1BkhXthx7u3LRNKx2xDgsDdb/Hj0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXhqJ4TQhqTCfH0gOZ+EFMZVmqw3nCgxOIXxDtESCchwOCrwSe
	MOlIw1foYxocqa4ssP1V0WKmrqtKWq9DGWt6DqAMvT0dNRa+dhY5IJxY
X-Gm-Gg: AZFdTZd/uyfA7DP2hfxWIuVefeYYJHMgHqfv8cVo0iCny2mMAgyZe8pi9kt/OYuOzy1
	Myxj+eXKq3BpGM2pYw7vQl+WtW9H6p7DzRgNnSpwSZWO2WYTUo0yzA3hQZtY+VPM8EWNMIKQN8Y
	HMcMtVHhF/Mfm1wZ/hawEKjGjtLaFIaXVfd5XS3GnYBxpDkO9v+D5GRsuDJMIns4FfntRhoRWUr
	eIZ9KduwhrDNyTA7sUdwfoH2j+Xtl9bYhrDg/mnok2AkCDs4fd+dCrIb7VFKAAPeFIJprqPOvO8
	poCpENyat871i5jVBVIfsMk9EDwSurkKNXPIzHUP4k+TVC9+F7FcOLKiqqftwlHxxu9QcxsrfiE
	eZwbTmTu6QdOLjbIu0umJPRt5dDArGnae/my8hv9w6xsENWT5/jXwLD/TVK3S4YCeGpLAhlZKj1
	/U/qROD58EEyVRL/zHX7dOLTrsJqFnT3BUA2nO61G/6mAeQtylncsggZ9vKDFmvGZmwNLY9/ok2
	K3ngktljgr+vJQuFbPTLCirkk0s8uQC87Mzp4FTgMcUMj5XOs8FI2NzX0pjeZq2WoOk7pmlCd0n
	zss9swD3RzFC0/r9I30qqxp8eA==
X-Received: by 2002:a17:90b:3c11:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b60df58a06mr14996188a91.0.1796723908210;
        Tue, 08 Dec 2026 01:58:28 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm7470217b3a.10.2026.12.08.01.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:58:27 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	lima@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/lima: serialize heap buffer expansion with bo->lock
Date: Tue,  8 Dec 2026 17:58:22 +0800
Message-ID: <20261208095822.2975972-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

lima_heap_alloc() drops dma_resv_lock and then unmaps, frees, and
replaces bo->base.sgt (or frees it and sets it to NULL on error) and
updates bo->heap_size without holding bo->lock. Concurrent
lima_vm_bo_add() or lima_vm_bo_del() on another VM sharing the heap BO
(e.g. via PRIME import) accesses bo->base.sgt and bo->heap_size under
bo->lock, which can result in a scatterlist use-after-free, a NULL
pointer dereference, or stale GPU MMU mappings.

Hold bo->lock across bo->base.sgt replacement, error cleanup, GPU VM
mapping via lima_vm_map_bo_locked() (preserving the bo->lock -> vm->lock
ordering), and the bo->heap_size update. Also guard against a NULL
bo->base.sgt in lima_vm_bo_add() if an earlier expansion failed.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---

Note: While looking at this code, I also noticed a separate issue: if a
shared heap BO grows across a block-table boundary in one VM,
lima_vm_bo_del() on another VM uses the updated bo->heap_size and can
dereference a NULL vm->bts[pbe].cpu in lima_vm_unmap_range(). I kept
that out of this patch; happy to follow up with a separate patch once
you let me know whether you prefer guarding vm->bts[pbe].cpu, tracking
per-VM mapped size, or disallowing heap BO sharing.

 drivers/gpu/drm/lima/lima_gem.c |  6 +++++-
 drivers/gpu/drm/lima/lima_vm.c  | 19 +++++++++----------
 drivers/gpu/drm/lima/lima_vm.h  |  2 +-
 3 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..bafeac786 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -69,6 +69,8 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	if (ret)
 		return ret;
 
+	mutex_lock(&bo->lock);
+
 	if (bo->base.sgt) {
 		dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0);
 		sg_free_table(bo->base.sgt);
@@ -87,12 +89,13 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	*bo->base.sgt = sgt;
 
 	if (vm) {
-		ret = lima_vm_map_bo(vm, bo, old_size >> PAGE_SHIFT);
+		ret = lima_vm_map_bo_locked(vm, bo, old_size >> PAGE_SHIFT);
 		if (ret)
 			goto err_out2;
 	}
 
 	bo->heap_size = new_size;
+	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out2:
@@ -101,6 +104,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	kfree(bo->base.sgt);
 	bo->base.sgt = NULL;
 err_out0:
+	mutex_unlock(&bo->lock);
 	sg_free_table(&sgt);
 	return ret;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..809fdf68c 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create)
 		return -ENOENT;
 	}
 
+	if (!bo->base.sgt) {
+		err = -ENOMEM;
+		goto err_out0;
+	}
+
 	bo_va = kzalloc_obj(*bo_va);
 	if (!bo_va) {
 		err = -ENOMEM;
@@ -280,20 +285,18 @@ void lima_vm_print(struct lima_vm *vm)
 	}
 }
 
-int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
+int lima_vm_map_bo_locked(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 {
 	struct lima_bo_va *bo_va;
 	struct sg_dma_page_iter sg_iter;
 	int offset = 0, err;
 	u32 base;
 
-	mutex_lock(&bo->lock);
+	lockdep_assert_held(&bo->lock);
 
 	bo_va = lima_vm_bo_find(vm, bo);
-	if (!bo_va) {
-		err = -ENOENT;
-		goto err_out0;
-	}
+	if (!bo_va)
+		return -ENOENT;
 
 	mutex_lock(&vm->lock);
 
@@ -308,15 +311,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 	}
 
 	mutex_unlock(&vm->lock);
-
-	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out1:
 	if (offset)
 		lima_vm_unmap_range(vm, base, base + offset - 1);
 	mutex_unlock(&vm->lock);
-err_out0:
-	mutex_unlock(&bo->lock);
 	return err;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_vm.h
index 3a7c74822..729ab896d 100644
--- a/drivers/gpu/drm/lima/lima_vm.h
+++ b/drivers/gpu/drm/lima/lima_vm.h
@@ -59,6 +59,6 @@ static inline void lima_vm_put(struct lima_vm *vm)
 }
 
 void lima_vm_print(struct lima_vm *vm);
-int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff);
+int lima_vm_map_bo_locked(struct lima_vm *vm, struct lima_bo *bo, int pageoff);
 
 #endif
-- 
2.56.1

