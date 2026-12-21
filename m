Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854227;
	b=ujhnE8z3aOcrmI8MLINQdvLslvbeYK/SFFZmQHIS/9j/SWSvjZYoPx4b4uc8fe9VcIfI
	 44oI/9n//szR02JKdlKyUQalR0d4ubHSKYADo4y2XSvUNnuqfSPxZ4ZXgEh98qR+uvNjx
	 IOCXHvZBnryeoziKp5tVIcAaV8zz2ytWtDO2CDhYohBTuBf3ov+RCX4jXjrWgLB66RIgp
	 nJcDoNqPFVK4nISrDLLiErsfwjI43w2ADKxRJJw2xZYfuvc+MB8DDJf0wrZkHbLwsZHU/
	 YG3zZhK3mYp68HxVXgmlo7/2UyIXXL1D17PCtp/7cNutBE9yHf58dht0x0y7Pj4Jd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=mK8L6zRBmVY5OVv+VedT5f9AeTNAVJSWUKCyMNMQ6t4tyTTPNv0QSl1nRKXwr4Ucwp3X
	 o2nVx5M0kyrDY+iyV9IlGeE3T76221bLgKnv0sMYfSNSLkc89MqobprW1wksyNl//3eF/
	 kin4V2uUFSTOW9KgagvlpT5hPHEeRyx/dWEKYOJ/u3pLzG0dX87/mUHAJwa0Eij6S2B03
	 VzboPm3Fr6g5yqd3pA5IY+aPF9arelb9xKErHw87fAFAeHCBRpVz28RQbe5P/yRXpcLrx
	 H0i/zQA3WGeChirYQTRjPSymsMdLeWwJnGfgW5XYcK1T6n3X4JZwccNq4K85RJVW3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwY7DpI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0589606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0589606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWwY7DpI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so42111635e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854225; x=1798459025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=NWwY7DpIRe84ianyhPG+ZSTLOEwacz2aaO+TFX+VB6J9Q4iXRWPFUj9C6+C9S31SnM
         P+ZvnAVPL4KVT46bJzEKGly9oYtnFXF8eE/i1qvSQyrFBDCEpWVFryGuC2rPDb7z1eIL
         Pn4Y5Wjhh5Ua4kAr/9RYZxtkxbz/KRxn/0JQTy/zOukgLbfquYJM7bssHICh+R46riEP
         FVMv3Hghrx6GNMZe88vsNGmkyjjU4z3X/9Jjxt+5q3HLBkpUu4Og0J1W9ZbtCSF2xH0a
         EKi478cKIjqJx2pKR0GtvCt0Lix9u+BQ9TiZVG9xFCy/r+TSgwfQdHFUMUJY0yHnZaXg
         tsRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854225; x=1798459025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=zHMtys6mrDYXz9sCLydFK2pMFF/U9EWG9U2ZuF/grdqj6w8b5CY6LMmGhxujeQY2Yn
         2dZu6bmrMVLwaXY/EniuN62Af7yGcAu7+3B8UcdDxixvPoIORuziFOdCyBBqb4EZW0/9
         5izGJkPLSACFduOQllGKczKlEkP1KMtrOv8djLeatHQcwgwa7Lmj1EeZXIr73yVVFz50
         r3XRjkevHXhYKlIDwnuZi7i9pEQk0GhRRd0INpe2WIxdJitiSoOn/+U9xIgMkh4eLoIJ
         cbocnAeGYP/FIukXa6dCP7+7smtqRI1X1jVXPmJBp8RxHMC9XDbxw38FO1IQovVWTjNo
         ucFg==
X-Gm-Message-State: AB4q+uGNlZ2kPWsZJxyyxuivwhd+Tt5cymUqhlK6GwKV28JfYUB5Y6wU
	+KbZ713Fzm06TzvtFnvWuQCvWfuKvqiUJKLyrG6ma2QR6OeGxx0gISGf934FrkSH
X-Gm-Gg: AZFdTZccgFtgCQlC1IagfOaON6aM82rkXJvYB7iLRMMAXnN6d8WE4DCYQ0luWrK1/yy
	DsC+0cTSyqUUmkrQ9h9f+xxLMQGqUjTSjwmZNOu15rzEh6uOWtyU75LtBHMqqmw4GxV1k5Jd35l
	R/VLxmQ6N9zZiYbZuIZYKIxZ0JehV385lTrxPsWmNIT6fmymH4CS9sxlJ1TNypQkfQms9PnQBR7
	dOxLjg2zUZ31CWyulrY/xwmrQXPwiSx29KTA9P46Ku52UWXleMtzxJhjJvvSrNs9ThUSYT5o02V
	sAhEdO5lacHgMf0ji5r4U9VHL168UBjRX++7+5SCf4iPIPvarE5ryLpSVcSjN2vy5zenGaHR2Bm
	lKuA5vmIklWWfIFwo4yEy37RrHlGWmSTcRTGsyMbJksRM7437i4Wi9USv9jq3XtU78OF6On6q2x
	V910IyWjeWnP2zVo0bSooAEhWiqkA/VS+XqILhgq9z9HY+nMghiD5B+49XihR3v08gLg2Hhl86J
	MGVc/vmv0ZqBZfL9Ydgrv1jPvhUxbYQi1sOsud7uzcR1ddM6fJkNojpdMxntPSZ48TwbP8YN5oI
	pnrGRymPG3zgvNYRhz/5OtbIRdoX+iH7pmaH0YpZ34X2XDXMrEuyurgiFW54Tv41eF1ssPD49+V
	ZkkzR7/UV1NcaZJSKSMZkxyXOL0GoN9A/l5cfQUiH7g8=
X-Received: by 2002:a05:600c:4694:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bdb28ce27fmr105734715e9.24.1797854225165;
        Mon, 21 Dec 2026 03:57:05 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:04 -0800 (PST)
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
Subject: [PATCH v11 02/09] accel: rocket: Derive DMA width and core count from match data
Date: Mon, 21 Dec 2026 12:56:55 +0100
Message-Id: <20261221115702.99742-3-midgy971@gmail.com>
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

