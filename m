Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414830;
	b=BzsJLoDHWgeCP2K2NJAHzGZjWXf638smxjm6mIK1Z/Jf5u6cU23PmTaifdmLndq1c5JN
	 AWI2eL3ELs/HMHt6ADzuGgXZxRRuGiyqbp1U+4nkVAVgyl4E/iHPDgvUE9xibtsFR9opa
	 5f7e4aOksQt3vxBJBpCdaURkvkW5i7/vwDBmtVpSvmd800YfZI20N+3F8oec3phObMYKj
	 MkBnvCixBtY7C6iRN5FMLe7v52yUSGHPXaPn3QFVW4YsuI05nMXBMJCo3ImVJlMb62Nr9
	 lvbs0gpWyphiRupt3vaa+wSEOxRZbDNWwKH2DugOul1uGCK5zKe0vFv0T3ttApei+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=AgagC+ky1RvssUEMBfE92vNlWRQxej3crQHgLOrpg09URpKhQfNL276UXU5XF/RHbCaq
	 sp4roMnIpCDqrkOni8HrfrdEz9GvDPxgIvqKhqpvLx9oKWt9/casZN8WCMGHF1/QAoO37
	 aLM1cxP/eZQVON3XxuKsg15BZmjfjsgxxuKHygPrWOCMBM96uLCA7wgumgYyHMzpf9iOA
	 AtFtG+pdk1JF7BiPLgqPJs47LveSlNlletGYAglSZSEMR2OtTVs1DVFfjJ5BCm4GAOnLc
	 nAro9JuS+z7mYcEN0dQp7dd/3qLiwQBVVDauA7xMS0d87YUvWpA6xJPs9wG9JrDj40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9jsG+wI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C56606A6A5
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C56606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9jsG+wI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12678095e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414828; x=1798019628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=z9jsG+wIiDD0iIzuAAJaq+J9sjWjF7+w8+fzuTuBG8llTt2fjS/P4XsFsCxOtNW8sV
         vnbymfV0H7si1/+tF1vlAj09CknjaI3nW04v4fs0KxNFH/S7KARKfOG9m/RXfWa0PvMN
         uhjvd5EAjSB1Q1802Jh2XhVoosfLJdpSwPKn/7PG49xSlZneuoq/pXvz9BMY+EYM2bRv
         EZhgMJ7lAnRj0QzxRpXEYMoLa5n3v9TurVtkoHuOHtDUUh1YD1K+dEpEDGkMZ3JnN3Si
         4rWnGeCIN7jSw2AXb3JL/1VLOgFlRh1pfIQbI3qyymJHTtUfzB6ZUkLXIBXFEnDYzuRr
         9bLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414828; x=1798019628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=tMOBaaeP0nGw9Ut7XH4GDX1iZCDtyvuQzql1Cr20mL85Jq5oX8fb/5ghE3V72/UBUQ
         KVGvxVUEYSlbqPZGTZIu1v/9DRT61NxbhL0IAbT1sGaCW//xN4Oqu/LioOPicOo+QDUy
         hd8xfh25VROx37ABq8iq5ucnwtB1gUPwSGKi+oMt8kQpaJ5VZhnB4Wm34iWDhKpCAeF+
         R9p2n622XcCd3wIZFxeLixK6OwmtaG/yga/Ifh6V2aaSv40/8Bf2PIAE3GNOrTKOTxNj
         iP/T35ftyL4fZ3Ygqq1comqMIJKcqTedBrGeFRSvJKR1erYO2vNjRwO0GINBWhcyajm2
         i7Xw==
X-Gm-Message-State: AB4q+uGX+Z1w9bWbVYgK0Z48ZAlkwz7cV9tjbm08nHt9aIy9lgMaHzeK
	KVifTTZcSzYwQtGJFGdl1+37cLaduD7eFw+jwIYuPy/lCbsBalhKuhNunz6d6fHw
X-Gm-Gg: AZFdTZeJsBFjnrJYPaGIRnF+XimEdVlBAkpVBi3PVuhB4C6OBitUDiKKbhdgppLK1zZ
	cSxQUlY4eBIQp17Os4102a/9ccdOBBsQZU7ELJYjPuhIY1tdew/CTXQE3COPFqUWTKqEZlu868b
	TGdgSp1zeIc32FKe75YrCvzBkfHLVy96oV7KuAtfs6/AEZtkOUXvLPHdNROlZZVjHMn6Bqc3w4t
	vwFPDM5MoLAe0fPv7RT91RfCsdZVFY2sTo6QlQlVQlDuQoyKUkextHFTtxSoYA6CDtXv6vONDHd
	YfAvZd1vQ3KdA7bPDuE8N/HVt3d+/Hy5zCZmCbcS8k+9yyYGM5eAnQR3vRknq0N6p7h+wKYsBCs
	xtUKg9WGxUiB1hTFkuu7r8GkW0RxB+JDNBsPyryBAak0Ypynf2Pd16lb9CnSgkjgEPHXjKh18GR
	9ggmuFIaMOYghQkcPD8XM8i9Qv5QDJHUQVT+f0OJ6uihpn3xeUFek86L7EDEsSLbF7ugmK7H5tt
	NEwXSvSkydC31mBx4+TMhquiveGRwbQgYn9aPAtc2wHLov+rWHQDj04T8qMhQs85Ld+kDoytqdK
	LbHTlmZdjfHAP/mSe0O6UzjI3cF4gvq0EQgil7CNVYKwh/0AIMOAG5EnobKX/wW7AuYVBJdWQdv
	YGxLBL3pZJHwmszU4Id4Y
X-Received: by 2002:a05:600c:37c4:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bd936bf338mr30839545e9.10.1797414828012;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:47 -0800 (PST)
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
Subject: [PATCH 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Wed, 16 Dec 2026 10:53:36 +0100
Message-Id: <20261216095343.2504526-7-midgy971@gmail.com>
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

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..6753faca9 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

