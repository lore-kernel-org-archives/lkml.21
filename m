Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947082;
	b=sd1f+fDvq7OD4H7Q/XfnGhPfck9P0LJ5zMWyiE4jbcy901x2qBr3pMPBde7iyzraKrxx
	 OMlBMMZH59ZG483fbx97NISKICFhKJItze+WaBzg2EpoLhfoDNIRgckRd3DbGBqEp5xut
	 uFpoIAjrkpURt8vJDYXnfzXjOoq28Dxq6ZzmJOH9HXyfKp8ISmres7VF2XYwtqJ06XSpk
	 svqZbEEIpOWvlWBDqx8prn6/A++BfGgcAzIYMNORhnnTL2vmKPlsggSB3Q/Sk8gybjQy3
	 /zeFAnwg1VekuWm7H8bKA5hDSHlnBjMzNiruWzNTfGIBzDeB8hiUq2M/tFvC9aP2VUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=;
	b=pQj0YL45xLs/J197PKhkgDQ2BPDhudRx+fpoMEYyh8Uu2ZP98w/IA5DY5w9FMGknQXP0
	 XUcHpcvFKT6jWIUQM7HRNphIhP8L9FszIcpmChFPCb4KvZ/ITBBJ8dULnMxIWNf+8BK68
	 MkQ55b4c9E6cz/Ekr6avFJcGb5qWNLE05qKfHU3CVwW35GK6eRW36/c7qJu0k0OF4Jclx
	 YzqqM4x/MX91eqekxKBU8b/EvpuBAyw6vi6bygaxjjq7/t4vtAQEGXttRIXjE6DTCFaW6
	 yB8WaV9LDOTOMKKQu2sfhD8IRiK4JXODuCLkM5xCLaRcqBIn1TD5KZrvE057YO1+YTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqjxFYhP;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8128606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8128606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqjxFYhP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso559563f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947080; x=1798551880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=;
        b=RqjxFYhPcWmaYl1c0wfFggnwRQyrYftm3Epaeequgcd/cJnWmHmW31u+d66wql5cOQ
         TKVMj2TEGo8ImG6Hwcquma+1E2wCtdQJ3Huln7KO/dOxs6gcCLnjXkBtmFMezsAoyxWH
         gvL46hZR3bSDWlO8DtM24K3WlkqrjhOiiIulx2ughNVyiKavZTYwuXpePyCWS8YOYVnM
         XGBUBV8F+lnLAW7fZp/3o/Fn30Mv0l5AzLk74wPGDT0tRXKV42B+aoBb0J/ju5S5T+T6
         PlQqyzkO9EWL7rZbabIna0sNt+tibtdVx1GbkvxSOY2DesC0+cn8wwfKvYQG7jaPuRg6
         kuYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947080; x=1798551880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=;
        b=ZOi6EFRwHxXUoxMlyp8rgLOKARj9E8jFS5bqm45Cp+iaVB+vgZZhZWtncubrza856g
         AohYpzNJAPt6Npo2HPoALhU+V9TEqPktAUPcIutY2VriJ6zxnxpUn6NaGCTaRgdjVMH4
         Xo2FUMmXGrji0Lvax9TCBmdZkaVQfAdbo3Kv+A5+BdzAPmyYsQKiJTyCeYph5a+kS4S/
         DgaHb3Tvo1jU2M4uFett+lNPtwnuzW2rA1txJy1GlOifOVBZd/VD3pix0TIO2az0yEly
         do16ISgBgOi9MlmseHVLq21+VGA3SVdc2owfwBL0frN43ezJlX6EHsS6VB+n1H87Rsou
         vMBw==
X-Gm-Message-State: AB4q+uFIBrna2aU6k0eKxWXPqFKwY17XLxtMe86uKtiHV5UKwkuWIdhs
	uQMOgH8xIUYYSO2cNroQdqOEwXqQndPREDY7V30vu7hRdI8aNXZFqTbqxmssdDTY
X-Gm-Gg: AZFdTZeAuQC0j4R6MjJhJW3JDsIgT34hXBfONzYRv/Nbj+cMpaqDecHLUIoOy3W7BoM
	FYKt4y7tfUkmWggcdkqMIgZS7/KmR/46YLYxZn9y+onRrzJRBnirsFFOfUaZltv0MvSxpBNQSlU
	JjWfflg6H+hc/9oDJPOxvM8zOstFHTpNwaZ9egSw1E5LEqp0OnEA5iiZbFjSUukbQYHH/oOrLmf
	dWBNSUpGrM5ufIF8mbaCChnkKOwXq6/G/oY+Re318366L7dIApJYwbOsu/Qi+GhUUGRjEpCEwu1
	AytC/sRTuBePOj+TrGg+d2fv9sas0bMCfMWGNd/rMhUimlTAUSuFCQg9GejqF8BZ3kAtyfn672g
	bYqbhhoImWxV7dC4K349cGRIRuqfMF7ficUihZqnMyKuS7Iftgul+J2hxv9Uyo9gaois1WeQYK7
	v2ie88jMp3N7YGUuW58/iRj4wsAtbKBCRxVr0BC0+EztHowSwhaG5iC2HpeAixNd92G5gT7/iuP
	+ArVk8cojSX6iHLByurLDzig/c+Mqw0AhhONWGvd5Qt+xmRg2MiEAf9Lsf+mkOL07ae2GNc8Iqj
	pN8zw7WPMO1fXulNn0qsSy28OrBr5lW3sU4R05gnFfJHJVUqxmk3tOzzPwn6MzpN80+GK9aBC3w
	bvKyDvk84VDQH+qCi2KX/
X-Received: by 2002:a05:6000:1869:b0:4ef:d1f6:3e95 with SMTP id ffacd0b85a97d-4f00def0dd8mr4246034f8f.37.1797947079996;
        Tue, 22 Dec 2026 05:44:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:39 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 06/08] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 22 Dec 2026 14:44:31 +0100
Message-Id: <20261222134433.120031-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Fixes (v11, Sidong Yang review): the create_bo error path put the VM and
NULLed bo->vm before drm_gem_object_put(), whose release path
(rocket_gem_bo_free) then dereferenced the NULL vm (oops, and the task died
with reset_lock held).  All error labels now funnel to a single err path
that
only calls drm_gem_object_put(); rocket_gem_bo_free() skips the unmap when
the
map never happened (bo->size is set only after a successful map) and the
drm_mm removal when the node was never inserted.  Also fixes the hunk
header
off-by-one (wrapped drmm_kzalloc line) that made the patch corrupt for git
am.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 102 +++++++++++++++++++++---------
 1 file changed, 73 insertions(+), 29 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..33142687c 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,10 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -20,18 +23,33 @@ static void rocket_gem_bo_free(struct drm_gem_object *obj)
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
-	scoped_guard(mutex, &rdev->reset_lock) {
-		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
-	}
-	drm_WARN_ON(obj->dev, unmapped != bo->size);
+	/*
+	 * create_bo error paths free the object through here with only part
+	 * of the setup done: skip the unmap when the IOMMU map never
+	 * happened (bo->size is only set after a successful map) and the
+	 * drm_mm removal when the node was never inserted.
+	 */
+	if (vm) {
+		if (bo->size) {
+			/* Don't unmap while a core reset is asserting the
+			 * AHB/AXI lines.
+			 */
+			scoped_guard(mutex, &rdev->reset_lock) {
+				unmapped = iommu_unmap(vm->domain, bo->mm.start,
+						       bo->size);
+			}
+			drm_WARN_ON(obj->dev, unmapped != bo->size);
+		}
 
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&bo->mm);
-	mutex_unlock(&vm->lock);
+		if (bo->mm.mm) {
+			mutex_lock(&vm->lock);
+			drm_mm_remove_node(&bo->mm);
+			mutex_unlock(&vm->lock);
+		}
 
-	rocket_vm_put(vm);
-	bo->vm = NULL;
+		rocket_vm_put(vm);
+		bo->vm = NULL;
+	}
 
 	drm_gem_shmem_free(&bo->base);
 }
@@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (rdev->soc_data->dma_bits <= 32 &&
+	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			/* No low-memory zone, but RAM can exceed 4 GiB. */
+			drm_gem_object_put(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = 0; /* set only after a successful IOMMU map */
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -107,7 +157,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +174,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +187,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,27 +197,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	ret = drm_gem_handle_create(file, gem_obj, &args->handle);
 	if (ret)
-		goto err_unmap;
+		goto err;
 
 	drm_gem_object_put(gem_obj);
 
 	return 0;
 
-err_unmap:
-	scoped_guard(mutex, &rdev->reset_lock) {
-		iommu_unmap(vm->domain,
-			    rkt_obj->mm.start, rkt_obj->size);
-	}
-
-err_remove_node:
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&rkt_obj->mm);
-	mutex_unlock(&vm->lock);
-
 err:
-	rocket_vm_put(rkt_obj->vm);
-	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	/*
+	 * Free through the gem release path only: rocket_gem_bo_free()
+	 * undoes the IOMMU map, the drm_mm node and the VM reference, each
+	 * exactly once and only if it actually happened.  Doing any of that
+	 * here as well would double-put the VM and dereference bo->vm after
+	 * NULLing it (NULL pointer dereference in rocket_gem_bo_free).
+	 */
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5

