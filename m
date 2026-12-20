Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763827;
	b=oB2+BgEA7//Kc8H4Z4BoTiq7kzy/YyYnYQrfLBHS1I65F5mUg+1+mu3ceHPHZVbWPRBQ
	 WCaQ7ZeVYIHCCyB+vOs208wegSpqWYDAz0OcEWX0BTZWBittdJBFx9dQeaFwdL0FxyMxR
	 gFWyhMlvjdL1leGLeaZMU2o2+GBP++sJ06nQE7VrJgyzMKPYLLJoJ6lZnEUbwpNBQCnYQ
	 Wzx4KOPBzmQzf1hTrue0lDh+6L7sleKcChdmnqia1agkv9GlwaPCHjSM7gnvFuitjuwsR
	 CRNAKjSHtEvXYtj7DYyv3fCf6Z8cfLqDKcGxrJ5h/c1Z7nZNwRpc8hwz2cy4nZ3DpkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xGrx5h01jPcszQrWqp4s2WTY1d4GXjmdw6cxG/C6K7E=;
	b=KBjsyRNZ1Lm3Pc7SQ6G6QZMjJpeSKK+c4Q/fTNbkf+r0ZG5t5FScnhb2W/xSxEOQns2F
	 ibXJbass7f0v9KIbly2+1MHjJ7RRWaG0h+R5G2b6VOOoFsIjCsMn6z40XWGF8Jt32VsXz
	 6vSdINyNfwhgUWvHdybu3Ro6RPrLrtsGymlSoa/h/pYyqeRsS3nlAH1poKsZAdh8evpvG
	 DHnjltnBykzrW9dNlPQKxYcDBVH2AtoWJg3o8LQbs0CE5Pbym8ts1SPP6gegjg/RuE6Y2
	 sIRVo4OX5bmiR3Vkv/QiVQu3XrCczou/AiAfXC4lEacVd04U6hXTDy7Q9YKxeFmnEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6Abzxj;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1A7606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA1A7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6Abzxj
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1be2ba771fcso49100c88.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797763826; x=1798368626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGrx5h01jPcszQrWqp4s2WTY1d4GXjmdw6cxG/C6K7E=;
        b=EJ6AbzxjX+WVv7lz8D6bW5P5Ys87BNdbU9wS0j4dYpc5zYneEmkPnHMn0wfG8/Simc
         K32xPQJhvLocrPDAzBaRHVeG/kTOUVS2RCtiZKJGZQ2PqnmsnG99f56AvXM8bcP8IRgi
         x7rdQK0dkj2/VWl4VvmyvoM51cnNz3gk3UOYS6U4xZThzJp9Rhy/hQP0idKUcPz3/PH5
         o0vAgL2mA38FVQot6XOEB6pJWXLN8dIVUafoPDEstTyeqXZ3qmTAOQRHgr/+XiBc04SI
         qa4nU7D3MZXnQUYGUjqhvZzPMS0FhlBAkCpG8HR945dnfdCESOsBjKuDuNZis9gaehI1
         6iTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763826; x=1798368626;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xGrx5h01jPcszQrWqp4s2WTY1d4GXjmdw6cxG/C6K7E=;
        b=QFuaNAJv8s1HdGAbWhFOOqD/VAV9yiP1JqPyW+M9AW5wrZsJSv9J8HwYnT9RbXY57b
         Y+gYCHoYTFvJ256raBYKkqPRyQmJFAI1GOBgSq3dOhQ9mNvUBCl/Aul94mm2jrvc8E23
         yhDSukqBmMnj/r4dcJVFpbXAjdxjRxQbdUInozIN//CefwBkX50E3Ev9pDSvUPQn5WLy
         fcdHE/1dL2fhB0vG2r2czP0y9u8wkIf+RFrB3WNztSPsm2byqm0Ivy5oeBRMLjBN3lcZ
         9Tsbkisgmw/47CvlXmeNzUL8jwAQkRl/Fj6bD6RxkioaRQOf5NVoBUNB1s2RHVgXAXsQ
         Zy0Q==
X-Forwarded-Encrypted: i=1; AL+hErELPwC4XW06FXb6iBsz/O6Ba6WmCic0AW/ue3+L/eGW1x/CPfIjUXalLKVSZcjMfuqjA6y5hMgv9IaSHfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9iJe6QoI6/eLXwCdRcyudoEznp2UUhnEIL0EbpSe1BLSh+9lw
	CYwT6xHaOUKLr14IFWRc6dO6odyW020qZ6+Ps1EKWYVQ0mSQ9BzpTR0m
X-Gm-Gg: AZFdTZeO/oQ1CUY/CYOUqAYkVV0orum197Eid0rWnBP0GcswVitFFzdhc8t0SM18rlc
	/BnkGWCeMIVG4pnxHPZri1G0XqSYBAcEbvMuqK9lmuQYjnPAs8h6ddJvgnt8O7Dg7juhtkpPnrR
	dMVh5WvbBeNsm49X6vn1z+Yb0kX9WbcPAvr0XqYZA3Js1zfGIIH2YPsucjgJRdc16ZaqdpIsRCF
	ZRlnI1uAbKtec7BpnZEN/fPrDNV70PBTVSkB6Ic5eNZXNb7Km4DQf1g1mXvvMEOe5SUoikA4qsb
	iAWMIDZZwjDihxICg89Hyvp8BrcacQejtLYPb8QLwr/0TXac2KSglNCZBs61FHc6t3KLRIRb1s7
	YPABZDQSF8FiNe2p9xdfdjNGMwejuZjOCjpuqaSkHoDs1CPoqmeSw8LvcS2ndDix2gM6yZXU2fG
	o57eB74BgPhtFp0waSndl9nv732BgNRdETjjqw7MjBng5avBnNGluspIjNWVTuZX/aHKMYYsfej
	lMQ5c36MK3kYhi1pFkkGcH/DsGUZa8HkDoah5tJTLAQzYip2W8XgwWHWoVBy/XYlZImPsrP1r7c
	MrmfHmBy9RcXOZEbDo3VYtEVzTpIQZClrFRRfWGyINQ4dA==
X-Received: by 2002:a05:701a:6999:20b0:1b6:2f33:5324 with SMTP id a92af1059eb24-1c1444e4a6amr5329608c88.0.1797763825545;
        Sun, 20 Dec 2026 02:50:25 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm13889149eec.28.2026.12.20.02.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:50:25 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/lima: serialize heap buffer expansion with bo->lock
Date: Sun, 20 Dec 2026 18:50:10 +0800
Message-ID: <20261220105010.1509884-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lima_heap_alloc() replaces bo->base.sgt and updates bo->heap_size
without holding bo->lock, while lima_vm_bo_add() and lima_vm_bo_del()
on another VM sharing the heap BO (e.g. via PRIME import) use them
under bo->lock. This can result in a scatterlist use-after-free, a NULL
pointer dereference, or stale GPU MMU mappings.

Hold bo->lock across the sgt replacement, the GPU VM mapping and the
heap_size update, and make lima_vm_map_bo() expect it to be held. Also
make lima_vm_bo_add() fail if a previous expansion left bo->base.sgt
NULL.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v2:
- Resend after v1 was not received by the maintainer.
- Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked(),
  since it has a single caller and asserts bo->lock via lockdep.

Note: separately, if a shared heap BO grows across a block-table
boundary in one VM, lima_vm_bo_del() on another VM can dereference a
NULL vm->bts[pbe].cpu. I'll send a follow-up once you indicate a
preferred approach (guard bts[pbe].cpu, track per-VM mapped size, or
disallow sharing heap BOs).

 drivers/gpu/drm/lima/lima_gem.c |  3 +++
 drivers/gpu/drm/lima/lima_vm.c  | 17 ++++++++---------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..7c075a773 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -69,6 +69,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	if (ret)
 		return ret;
 
+	mutex_lock(&bo->lock);
 	if (bo->base.sgt) {
 		dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0);
 		sg_free_table(bo->base.sgt);
@@ -93,6 +94,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	}
 
 	bo->heap_size = new_size;
+	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out2:
@@ -101,6 +103,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	kfree(bo->base.sgt);
 	bo->base.sgt = NULL;
 err_out0:
+	mutex_unlock(&bo->lock);
 	sg_free_table(&sgt);
 	return ret;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..fe904f9fd 100644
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
@@ -287,13 +292,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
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
-- 
2.56.1
