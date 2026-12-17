Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466665;
	b=wtW3eEx0FxnP5ko6lyI5fEm/oeeaRoDutHJjyxspDOXToPLPF/C/jl2ycP+jJxE77JTB
	 LUhJRlZJZTKkQwC6ZQ5gnGfVGdS4l32NC+U474kLQjaI5JMWWYh6QHDwSMz7tM83i4Bsd
	 sJmVOakIxdQO7bzCJstOZzxAfzdJzPeJqc2juwJpV7zlevQmF4RuyjqIbkgS2E0j0OgD2
	 EkV6Xo9ng3k12UDIevRcfjARJ+aJD/tcdWMk5UDKlrlnItB4drEbAhcrDSDV1H795A/xZ
	 kC2/IPgFJrlT1p+AMT68xETLezR6mh9X3g/2UhKggf/lduAlOnKwlvmJySDy9oWC2rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=hKxQ8FILBPQQ049Zv3NIfDOJJOkBwf+rconGHSVgurZDRlA5EZYu8bv6qln6MwWpj92d
	 aHD3z4cey5tqke6ZBF3xKFxhq/X9qZAyJ9HSS6pEsHnWbr9cn3jnQHFL7XM0V/FOXn158
	 hX+Zil1I0XzcsraGbT7ElvxB9DL0CGTM6Why0nr37fNHtiJACalADCHTmE1CMdZ9Jrde0
	 xJmWEwLU4OzE5foGlln2LlOIICMqcgyx5qJsYdv471evE17+xOCNbPCOWSfqwxGo8wtC9
	 3xFaNXKj6GGyGYiUz/Y781DFX610PNK1ZwmjNEby60e/tmKYjxFIz2gyzo28Toa0sQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX2MVx+V;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2504606A6B2
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2504606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tX2MVx+V
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a32576da88so61733f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466663; x=1798071463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=tX2MVx+VW5bH4hM+7VlkFkSl6GA11Mt4bNce3Uc3eR/8J7yfhK41bavTp9sIRF+W0u
         LT/t3mGBVp2Prg3Pu5T561dQi+neyhaZ+9PC8IrgqTEGzmk6HQbRdTeqMN6v3k3ziFG0
         IpezjcI6hRS/GRJGAYUT+DktI/5HT6e+SeZWEAeKHB5yGP0DBRulhAUN0DX2vcFSoXnq
         qoIVv4qqweE5HLezaatsR4g0GOGD6BZ38jEPHS/z2xOH9RBLfMO2PNY7934tA/IdDPwr
         VxVojDkCh5hsWgfHiLGh1ZbtzLPqvIv5xGEZ84ICSc6REYbdV3Cn34nRGE0vjy7Mxqtq
         9q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466663; x=1798071463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=Wo3GYhcXeTTpxR6UDfucBOy4n7pMluI7ciFDlxjDF+olxE7M2GpYxNy+Hj377aVGQF
         OSRx70j764RQAzgXN5pj11C9gj7z/4cP6ubMn7LnJLMy7f1R9CvYgpbeUG1S7tfh5jbd
         ADFd6Qexr0xQAyBSR2wj30cZ5yBAxW7Ufj279xFnukUTx9UCk5oj/+kyd4Kd07iMIqhw
         kpPapfjh/pMsCx+scOQ+EWuwC3J5e6ooEI9eXXag980CXouNztaY0F4hdSpurTlh4s20
         O7lsg4GKPPeZdVi6apjoTq0xWIQ8M88ruCgHQn7s+UQwg17+ZIr9nNXeGU7b99qQe0kh
         YpfA==
X-Gm-Message-State: AB4q+uHY0CTaZvhpONp1aBSt0pbcVy1r06zviFtDAlNNlIF76l8l7i+O
	cryBZvg7mQGUPxJvwg1VRqiY6tY5WomkjXocxlXiLVkfxGgQQYLicTjhNcuL9yMQ
X-Gm-Gg: AZFdTZeDQobFsn7uSfHCW17ld6/0Y6NoCOnoawFnWM/8g7rzIUrfj9lx0aMQBnKCDeA
	KVMR2Qm4VyiPDs3lhJJefWHYbzbVfTq2i+Q63PRylnDkOd/kedc2z97J/0TyuddS5H93v+vAEMY
	wCVCh475uUv5p+2SqQJQg9BUt2BnPkv/CG30tf1BnOpMbvjGs/TaNsy8MtDJe35CK6fQj5t+22c
	LBSxfddpLCwWsPB5KwlRqb9YAH8un5FHE6UXN+RO5JXzXUeZTQ5vQ1GN76yS3uN0czxxMS9Inpy
	xK08TqEZmzXmJgPmXz7TNjRkUButOEciIXy1ETCOUe4wKAm7tNWsKQo27CWwdL4sh0rVAgpvxx1
	XHbsR4pLShRxmfCKMQOaYVLxZ7lf1l9nGWY+UpxZ9W9rXiGESYJYXf0hY9/IdP6ZYmFDObBJyNC
	XUtwGxony3YuHR30jfIgrYzZs2fQ9bEwr/R9bNbTfEr/YNHF8dhR98EWPmCEOfMTwJupY9M2bXF
	cLT9rcApIWCqlvOBiB3zut724bW7iyRZups1RGXnwb4P7nENPzqAOlQTtxVTwhz7IJG9g0B5FHk
	hFUEOik12MzEvQyUWNmjLCecv6GB7KDWIO7brqbKK7RIQwgbYcCJ8dC/rWYEcxtd0/WxkXAIQa1
	lKY6LcdKBWeXchjiai/8WwWLA
X-Received: by 2002:a05:6000:24c9:b0:4e8:9fe2:c825 with SMTP id ffacd0b85a97d-4ec1d5ab544mr226431f8f.37.1797466662940;
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:42 -0800 (PST)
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
Subject: [PATCH v8 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Thu, 17 Dec 2026 01:17:28 +0100
Message-Id: <20261217001735.3242899-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

