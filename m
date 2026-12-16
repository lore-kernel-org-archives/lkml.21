Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408712;
	b=RgD5kH+OQzyMc5Jy7PtutojW2IlkXdPZ8HBcw/I8//hFUJq+PDZZq1C7DYSsqSU9RifP
	 D9oO3Dzhji5He/ACw2zAlxFDfbV1J0GfujHY06BR8idSw9ioBn2qXMZLmz2bMgng2Ea/T
	 Y5HDFwOJmoaNAipxqAad0B9IWFdbsUHi+6Aq82NDcaE25+NRpy95ebStd3yaW+YNPIpID
	 DzMDHqng/qg3vC6bb3Jyxk0GThiOi2RBeB61MfP/Nwu3i740Reep6th5nZGa9IQOZAUmX
	 PAB0ilbLecln89TAxZSJ6kDREZHm8LhNLV0PUNsJ8QCIe22Piiw/lzkhar5LkbUpzGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
	b=IoJFNnG5sZAjZrSi2VBsQrsllzLieLIAyK7g2cvF6ZgW1qB2YUuPbLB46lFwtAPqRRNB
	 XEw3TSgsFpeeSthHphuIXRdUJJvvQt0+sYv9p3PwBfREc1FKnXUV1DtuVMepiB9aXbKrw
	 CxXdCwgyLZoB93u4l/5ygdoc5rqdD/lMcZnrAmF4GFw/Wnt6givbZe6M7i+SSS/2oL58J
	 rWC2IS1HNqkOg1uZI533AT3MN/eQOFlJqT8AOjtC2jSIBAzCuCUMNQ7kKQzgIy3OK4wsw
	 vioWG+ebyNMD1ltRXCdam6B3UEvPa4RAcsdSZfLM3s4RlkoVJtsz3NHawcqqFDbBJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpE2d+w2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F029E60A260F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F029E60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpE2d+w2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1060633f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408710; x=1798013510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
        b=UpE2d+w2NHHQNb+pbx53hzTHVWA3FHAx1dNytBdYZsGi7DOsw1/R2rRi2uWZlKkT8O
         uBnwey0YcQEzCEq1eXDPPLI+IfkezYWx5q1n8j6u1m3oe2/tphkg9gwOEQnAz5EfCz6m
         lPLeNa7ib0xyvoxiU5K1AUTTeNOwsNS/Az0D6Mdje7FHgg+icua30RE1lcucTG1t9uLC
         6h/vyqAuV9hTgeU1FxLNPrTa7ikmY/4GkKqG9dLmBsiWMLfown37Jy66BLGbLHpP3lLX
         XQoyEqS9m8CHVVIV/rs3sXH0vhFlW45IXSh/LUhJSRWLoLakVIyfr7LL0T+fH+x8UW3+
         tozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408710; x=1798013510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIe4TrKch2bOuuwdh7FcnBdkqJnpC8eqWJGdl2XSjq0=;
        b=h7JgbEbNT2whT2KuZ6zp8f55Pty8DnDmq0wFgdNj7McaZlaevyOszFHg1yCemtZ4cF
         FIuJl/BRB5XjmURRxWRL6XAvAHkVTohYLCC/VH1627j/5b8t2Tog+ShoH3hf0j/omezm
         eRFbA8Fpkq0obCfpsdv4bN17/zLaXmTvZ1RR7QERvpq11yXpZdu+vwXccDyrLXyQrvAe
         sewL8l+C+EhPL+z3v7MFmGHhcRDfOHiO665hYl5jEyTLaF34Gmba+EbPuapHM0p7tt/E
         3cLldT9rGTuwiTxKsrCos52VFLKrYCYO/z8NrCrJncjo6VRp0mMi959Tmb66iyf/bBcS
         dfiQ==
X-Gm-Message-State: AB4q+uHRbF/Ya2kS77IBcZkUpg/n2NHcZSkmdAGV5yVzrY8RwU1cBwOt
	DleQ/1ytTbaishtJgWTnBC2jPCpEq1WdM0MpagfSUqBrLk8n7MEKptKrhzeMwfWf
X-Gm-Gg: AZFdTZcbOlNJH4i05f2IeDT51Yh2B1NX8Ag0otD+1tjQOe3ulaNq2xJF6olPBwUFpzn
	iYHgB8w7NqkWBpl1HDfxMfkoZduF+nqF2TD/S+hAxEs3oZwNlE1cUeW+EkTYdL+eFeBfb9oSAMM
	PoX3yXOeBl0nhzUeW6hUZBp9VSgaSr5rV2MJsw63QzASG/7FRUB7umYn15GrbFInQrXV9ybp4Lb
	qAMG/apyQdE9WQhTxRRBRN4IxnbykVJ+Nf/THTQMaLTJQDqMi/Ik42Fhe8lVwdSdRnJ/gdmYhbS
	bVBgrCjLHgadU8F6FuvVq6NCiC0LxvVSnFaByx5ygdGar/0t4hZQa1lwjLxH4LVtxiRvUDQNWlm
	8YNftaoQq4znDHg+SYNw4eHidCC2XPDF5ff29tG5HMRHLC1iAumgQ1Pn6OScVojJ5zRI0ZKo+Sk
	8W8z4REszM9YBmm/i28JhUr9E3Fm8NEINm5gzm1UrX+TURRqOxkQHwXvAgq9P9SOVxjbsZXSmW8
	xB4j2Kgs57yTpGu699IuwIYLZFWnKM4pvqn2L74dTGiccK3r+uLYQyht30EXuhzwTUL7iE2qMll
	r+/qdIefHPwOqiZ7K0CY0w7Hs8k2HZINYLf5qsR3ydjrcxMwP45HGfu0IJhJmq212d3Y74mIL6f
	IrYjiwbbc7/jRv+jH8FyF
X-Received: by 2002:a05:6000:2303:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4eb0d1be76dmr511774f8f.6.1797408710455;
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:49 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Wed, 16 Dec 2026 09:11:36 +0100
Message-Id: <20261216081143.2332759-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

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

