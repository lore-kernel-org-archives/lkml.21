Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854232;
	b=ur+wHycgHCuV8RgIn1BH/gFCCgKtj+7ja24Ysbi7Lo6ZdHDPoUPwzesln9Sel1PEPlnv
	 ovwv1aa0NnvPoz3uObMv6QTcFPkWrQC8c0cYiz/Q7vteP+wpS6JrPd2uYguc+tXyWSvJR
	 G/kK9TndnndLoY/sWj7GZiuBdUfeHDoEhW0vXYPBd0YbCobVubXZBfclZklQpSNIxlR0k
	 tAkx51P0WwhEvc2wMZbUwCjBS6/UxzqnSSSBCcCVdynNCUVDHaLbVulI5U0VHSipA1YLD
	 QTdI04vDvUMA08IdLPpK31FHlYQL2IxurgGMP0mVJd4xRAStMsrQS/fnIoXzNQK+xAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
	b=mSNw6FQryApxGs62a3zWNXGF61as1ldq27GUa4BjUF44QGkOKtESRbby1RgaYbgKCZKT
	 K+wvAjtUtSibtqw/SyykxHC5IPcz5kxAHUlg7CjZqmc2OdRXjdI1ODlNpTGohy50dLAeJ
	 UTGfPAu+UbdD7GU8Jw4ZjzC7G3uz0unHfHT98Nms4QzVksFKO/4R7BTM9lZuBblgIJs41
	 t0pG6BbnrSVrUxeI7n9kEhuUTkGs18hDATLE7Tb3xJelA1BQ+1G7uq+rcXUYVN5zAAhB2
	 DGNNhgy0tRQKlCzG78lKK8RfR1S6dkIHCbwd1+U8ug1gXjJxdENWRxPL/lCSTu6TZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FweIc/AE";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3E2606A696
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3E2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FweIc/AE
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29197065e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854230; x=1798459030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
        b=FweIc/AEU7M1APAOQAFbHERcu2GYA8xasPH8T9JtPmGbimbpzIi/mbCIwfz+WjML5m
         FDXSzkegRqTu6vRBphkyCTUw4pTFM/32VLgkxBP/Gal+pnWBsNRq8bX3p2Zvt4WocK7Q
         47yiobml38vFuFSY/giNspnwksfCtYp2oqyFKz+qmlNTAhQnvZyOAgPNmZSCR/ELMoyg
         iiaIrcinGNcvNnjMdnIrhgCV/m8neSFtMOLn6Y48gYHxXRQ98OIqBhLf0Cvu1Bwp0HZI
         sgk5rs8wY1aPKMeXLztHMHzZiwiQTvBW0VLMNOVEXD7PSpvFHLC5n0pzqW7gJcCYqXY9
         wLyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854230; x=1798459030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
        b=u26cuQdJ8bXMaLbb2dYDkf+9NauhFlaRM37MK3aZl8bJAIQBOL005Urzh8BTy+Bp4u
         LPbQTDopzUXOP4Phi40ksTN9koGVQcpbS6bSvgY6nJNkfB8s2Srt8LcCWyyE3YXDrMu2
         6+AmbRm59M173MczcETKgACM8TQeTSskA6V9OUr/BuIP3O6EngCRVO+A2zA8RVSkaBC1
         2dg2yaOog0EH8XuhJY8UiBcqZ+Iv75V2vHXkBavmR7L/PrUq3DobvNY+BzD2mAOy7zzD
         DZDmyOUf/vWO742Xm1MOrU/2tVidySKYAbzXctENLfzFwxo27skOOb/3i8ZYY626lfL4
         wkCQ==
X-Gm-Message-State: AB4q+uHxB/jGJ2tuf3h/OV399jzLpl5HoYFU1lsQdTcmCT5tfP3O+3FL
	3uiFBvHpLgZyzQC4WpGrTAET5U+H4I/m1UiXstXKFJV/Y3RipO7GQ1ow7/J14qVW
X-Gm-Gg: AZFdTZdHdvrqN2oubrWvrkM2ZUrUl/JYMydC6viGjzRGgKKLauncIv7rPTgj4vsCi1f
	RFWEWhDGv+Fj7MuEXS25vH7WYTYRMSkfQeQyfPAWB1UwSO30Z5+lgaJHutHh73fG2r8rmnLNr8/
	nkWx5KILlJDizdFlvo/jM8FwAY21fvu8FQCRoGYAsYJ+ntG4l3iYM04JdsUTdd39M08ry9+Z5y1
	gdpVETPNxgp3CYdcDB+Ypcc45za0LdB4lUN4U+1pqS4k9SvXyJpwNRKvk2EnRc0ooKzyvAOcSZd
	9EuXvKlJBXr23zpyIBWNuRqVxPwwPXZZSs3lSZeVj54r1Fo21caVZ7dqnpSWPmf8iLKj+qxSd9W
	FJb+bcY4lB8IQgQFtuXdm8Ta2qZtAV8qmPbhgYAIiYjh04CF7qAqWbWiRPPKBWoWpXExdcl6nYR
	uDYXvrtz+sIBIEL12TmwKIo9T4v+WhpCsVEVW9iLGH2rsbmi53/3GH81eHmWU/Si7Y+lWWml+bN
	x3OpS1HXaNRCkL+IfMyW30scaKLha6l5hMqylsmlXkXJ0TdzrY+UWlh5pQgRYaAOdIMqbqxHtaC
	4gCso7RF3DcUjgyJXh8p2HvAkDuhKGxJYzvpo0/XrJ/jL405qn3d7Pe48DP9xPaWsrjEcSg1oSx
	7osO4J5jezedh0QpusEwJQWNcgl9ZCM23sgfe9ES+Uw==
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdb2569145mr110524695e9.35.1797854229877;
        Mon, 21 Dec 2026 03:57:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:09 -0800 (PST)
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
Subject: [PATCH v11 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB
Date: Mon, 21 Dec 2026 12:57:00 +0100
Message-Id: <20261221115702.99742-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++----
 drivers/accel/rocket/rocket_gem.c    | 37 +++++++++++++++++++++++++++-
 3 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index a678f77da..c7d7389b1 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 64efd74a5..538ccc228 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..fc9ac021d 100644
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
@@ -91,12 +108,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
@@ -107,7 +156,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +173,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +186,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,28 +196,22 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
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

