Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844547;
	b=f4dO6s9KaiD1RiYvhTaeIKhbZnRMAV47RjX7xdRapU9OrXFZn/Vwldd4taaidWWpN9dM
	 99mH27nHZV2198qFgKGFji89tW1YWS6rSKvvkP8u1XZ2wf++Hqbn8rn4NGKX08T5qCt/N
	 3SWeamV0aqoMcMEn/jxRzU0ETicfq8K/J9z40d9Qp2dgmC16vSjzDaPdqWv4degl5vV4+
	 w07f5NxErF4Ycli5lmmPYxfMwvCJz/uPF2E/vm9DBsBGvNMqeWXoCszHAlK29HtfFcEOQ
	 Osyxrz0xwUpK8RZksTUfbJvbAeZiC3X1lpDh5fsRy6KCI8aDKr69m6lLP56SZCyBfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
	b=e+311Yws+QSiL1MmZF+Sz7L0QSo5Xwt4XrxTIFh6pwnp3a+zYmFmFarCnTROf4xB6HwD
	 By9yTmszPHH/hyGvI2AjYvlYie1f4D9yPVnXcpBjgctngEt5hQbseK3ttbtNTxR27hFDW
	 Y3mA4Du3/NbsERKumQgnbf3ZezUAQlPulIpgAyCeXfl2ZpqQjLAliahiC6IR12EqGRFcD
	 n4mKvtq3Ta30YXzgtQF7L5IsHKw2kw3zUAHEme93zHa/WREyqEImDncnanNie4kNylrtD
	 rPc/HHikMH87MAeuctDbhsX43fYqoQ+CIZfujFrWhayzKPfwt80giGbJtU4tLncti6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysLQepOC;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C4260A2601
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C4260A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysLQepOC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso967068f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=ysLQepOC1TalZqnjOnjRwQykoNcaJCqTKSc71rc1SuIxbD5hhZCtjoXTCNo4VeUxV+
         0paXdrYo/Wi+YELWvNEtrKL04ng6mM62dfxrqrAO6Nd6UqeRntBqIkuXTwhRWCNuyH3C
         XrsosF/NKo4mWxbb8wYOHddOoUMAruTgcTp70xt8yNfbrDr7kiQdu1kKsNV+Azd3pYZH
         pf6VSy9bgiLbT5HIobOPni26KaC+qQOebd7nEx447dB/aabAziKyLF4Fe2WEgB6BDBKD
         afbd+fTbJJoZkcY+OsSd4qmhyTZhZRXIIdGDa8OmJ8Z43o8/DmYQBHysGZ0nPMsaKPhd
         MJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=gZuL/XTkjBrlsHyV8L+gK6pjNeBDLMEwaNta7n7bIBcrp4JQmF5KQIRECEb3MKYDZO
         pJxy+EsS9Z4SCoSJ0hBj1OAiILCINVVAhTsDyBuoq9+mvATyBG3cdT0UPlfUeqJx0OFJ
         Z7CkkJg9Y1ZXcm9iBbl7+qX6n6+lX5PbzhjjrMc7jX40n5jsIJnQD9YEWM5DZ0iKsbaD
         bb1i08zR80jByBRIIl6a/+8FzmKa5WiyZwteT5EKzA7Y8OcUHHeZsk945WpXFPIc6JMO
         zs1846OgPSmH0instVWzO3RRzuGfvKYSSvUUC5GstpUaUZwgpcCkxPNea3O5f4c+Aors
         Y8/A==
X-Gm-Message-State: AB4q+uEIxNLrRa8sY0EjbHNMUVmZvsVJCBIlt47GvxQYV0X7rLSntfX6
	owh3cLOoE/Rsypny5fGU3pKc/V16mkGQegtzsde3B38A27wu5vZx5A/z6joWWaJN
X-Gm-Gg: AZFdTZef6KmNjwy+Ib7UPDXrvj+AMJ5L9u+7tf2/pqFWnAqwHBl3AyAlSEOlbh1smyT
	izQ128MRh0XoB77TPcTHaWsafQMo7OBl29UnOpvOFLjAZFFrLvmty9xv9KgTAXC33UUu8j7yNJN
	+D/BObq+6gbyukrJtl3P01HWHtmd1QKZ3LnSJuJ6rUZD+8HrZdoitdVidaiGqNmokMOZ614Mz/i
	IoYkBhyeXljethVH+KFCAvCzkW+8HWSN4jnkkjx0OsSUkO1jL+KEl+4wBVAs/qlinccndq/RSxu
	UkxVEBtKsjCpttnfn+8pcGwYMBjjD7m2N5sNiVnf54trMQbSWX0T3hrFaNs/E8dLAOJjTG+tB4G
	TOC/f5q5M1C5hWs6lJWwkwqLajIYn8qrQ9O585gTTmeV2EN48Q2GX6GUGcVDFWzKWfo9TIQnIEe
	peUJWRhOjsU64w0kZDA3Vs471d3y1E5semLZiFkQEOINH2EXe5kQTpvLEaoDGF+EMxy5XJUgleP
	rpvBS7ROCIcjIlvNLxN12CHPvJAHb7VyyznPG6aHXs294zOmCIgbrepYmIWHSgySt2XsNfgQGWk
	oc6+Cs3hyqnYt8KdYW8PFPpoAXknaF+I2O6WjRPEWhnllBbhafmkHmvMnaiWhVVaD2HB6R1DM6o
	aFeXajs2ecH3KVCeNqC0k
X-Received: by 2002:a05:6000:290a:b0:4ef:e672:a1b8 with SMTP id ffacd0b85a97d-4efe681e553mr2272546f8f.23.1797844544550;
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 10:15:36 +0100
Message-Id: <20261221091538.17135-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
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
index 995807250..947f092fa 100644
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
@@ -91,6 +94,38 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
 
@@ -167,7 +202,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 err:
 	rocket_vm_put(rkt_obj->vm);
 	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5

