Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414833;
	b=QAj/hixTzR+UQGM5kluzjp5e/9VTuxd0rDmIt9y/laGBmfmHYhPwrATZ2NZdUanVPWBF
	 JV+f/36SptiZLvpLGFDJStEw6PJGQ67j8ICZPZwMlyq9CD+jcF3vZ9b5SJ+9QeW6LQVU5
	 SYtM0rfwRQ+eGtQCffPapEbPcSZhYtwFrzehkZET/czNMGQeFC02y7rtcz8xmOUlPN3GM
	 GUAM+zwyS3lmgKDWJ/fQ536qX6QVEpVKvqYI6tCPh6x8EvxrW1XDe/td8wuqlZUh44SFM
	 G3JZoAG6dW9m4g2drAEasT7qI4liBKsh+lnL+TFhiSGtGnr8lpQ6lefXpX1NarOJNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
	b=A9EA+I5qBOHhAUMBsPbMG8lUbnAPRq4nA1zpODpIDjpwrQ5ZS3nlRjVHRDdaVvnWmXbe
	 J6XHz/CRWujoXA6YDEL7EJCN3oeXXe2K1obqB0TsqTX/PEHlhuEDpYPuOi+sfevAOCoQ9
	 Y5ur+zcLy2bgUSutZpOfWWshicZ+vSbBuUIwQN2P9TW2z2i9IKqsIXOiM2/MGFDpo7cuY
	 aLvzUyCc2pNVqS4SwX9eb42lTZ01djlBxNxhSl6TOktmWGJagqU9jqcJg3QVvpgdKI6vG
	 9OrFxV9jDTDGZvGW4jeEsaYL69TLWPEx0ujK2QCEd/canXjl13H56QG5pPZUFsro2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efdqW25D;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E34860A2635
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E34860A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efdqW25D
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15188395e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=efdqW25DgdATpFUvH33Y4OXhKxI71jnntfT7Mb1xYZ2a99d+gwnXj0AxUQ0Kai5vBP
         dtANPXQzkXFfHYizy2GI552vtsS/qnRgzgvT48mrZCBlWY9h2fJMQyKtRjRkyGqIjvE0
         W8J2YHBM3cp4Ta+RaobjGO5FlSx9fwdKlTk+HUFtB5e1EeS+DFlWVju7XQDzVLK7oUbU
         WU4tps0jg+RnpFrHJmk6uIQipcHnRyG5Qh+YhMMizCEW5K88WR34jTHk5JwA4IJjmNyS
         FoEA3nw/Y0SKmbEJdr3Pwi9Tf97Pgma6UyfOp9/+20zQB66qWkFVULGiDwSSKK60AW55
         nfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udRpzQlhpLNUJDq16NBl2IIiMBJznePpWHmLomm9V8Q=;
        b=HcPJIcuxF1DI3+F52zeuySD3LhTXUkh93nCd1f39DtHQifd48tbMIaWZN/Mf34aG5Z
         kAjjeWJAuaBe4uzer6v9j3wCmNrqgQmv9aoFXxDtFu+YrDEsak74oocWAk/i+Dv3XKaB
         4Ddaw/2X+gIzy9kIpXn86ekkRoxIINY4YZ70wegW1g/4dcicFWww9aStzMO2flD80nuN
         Qa7h9sPxX+56Fq6Dyf2DCioGIUiXG+zGceKbpCxR94lTVZ0ZLN4g78lKx7dNfENMoxRh
         9Xl1adaxv6Ny4Pp/L4PxetMLY7aldrXf8BhTYeKIrKXrsb+xfrpb5XS0Fzs61hX2ePZb
         Gdyg==
X-Gm-Message-State: AB4q+uG0XS7AHKXa3l0IgF6ZiVgLjfR08ijuUZ9VLLYqQxzBNW9SyiEv
	A5ZihWFGAbx3/KCU4UgXkYKMOueDmh4qVICosyuwD3tqVhx67JLdv+lJXpOSA2qo
X-Gm-Gg: AZFdTZePfYXY+U812VpIUgTZdz/N8at3O0d6hT62CxWth4byL7PPuzuujbIwgzjIX+p
	1l57/rAl1s7H80kN/+Icz2PSwYHY6dnKsKOSswBNbUhPPw3R1UKkw1bKHBzZevNngmf/RcrnpA1
	d/poCpz9cBGoymDzulWt3wBajTervcO43PrZWzrZCvzUZo0RJFTBvUryXiwwc0jl0Dd6A7uBhYm
	K0J5wto7mMjXZXEFtvqqKNoOHWuTT2QeI7zE8Si3Qaqe9pJn4obh0ISvVWmzHzejvpsUT7AsYl+
	nsYr1KJQBq2jVaJ/8lTa9RH5vE4NoBD4rGaexrLFmuZ4QZ93wk5j73Kt3Dc/0SU8AD+eVbqB4L7
	kSmPFyN31cXQoEdsG49v+AoYqHU3egTiF9YpXIeNm0BIjofR0ZS2zDTx54BesLvSzgI94lsPfzD
	9uZ4r2KsRL1HD1GFZRBrSZTkj+NN5wnjRlN5h85bzL2C3RApwPOXQz6WfxDSPkbuY45Lvl3g2p4
	OOSkfPHb7I+P3DYH0J6o7m4eAc45eJDJz97k9mu8ufOIEzCVX5B+0nde5C0Xd3X+8rJqGKrrdba
	AS52EFOPN0bcdmk0iJJNMvbgcOm2TUiQK4FAvTSx3pqYUSEgep4lNA/3RcB0eG2Q1WLNj5a1yKn
	wZxATdUME7CtvNfpl9r7+
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr32112925e9.29.1797414831492;
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Wed, 16 Dec 2026 10:53:41 +0100
Message-Id: <20261216095343.2504526-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
through the devm-allocated cores array: the latter is freed on unbind,
and create_bo can still run on an open fd at that point (the driver
uses drm_dev_unregister(), not drm_dev_unplug()), which would be a
use-after-free.

GFP_DMA32 requires CONFIG_ZONE_DMA32; without it the page allocator
BUG_ONs, so fall back to GFP_DMA when only ZONE_DMA exists, and fail
the ioctl with -ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 7ce991771..09361f17d 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,9 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -74,6 +76,35 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open) rather than the devm-allocated cores array, which is
+	 * freed on unbind.  GFP_DMA32 requires CONFIG_ZONE_DMA32 (the
+	 * allocator BUG_ONs otherwise): fall back to GFP_DMA when only
+	 * ZONE_DMA exists, and fail with -ENOMEM when there is no
+	 * low-memory zone at all.
+	 */
+	if (to_rocket_device(dev)->soc_data->dma_bits <= 32) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			drm_gem_shmem_object_free(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
-- 
2.39.5

