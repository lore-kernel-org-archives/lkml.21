Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808396;
	b=J/wGsVTNjWvLBJV4QgMmu4q7cLkmUFtR6fqSLdNkkCyxeqNNxgXig+mH25y6ApiByjaO
	 qmkRZgovmPQM30FOLVNGEOE4F/PglJaEsOF8BIuuQH76IrsHRelV+ijxSS2UFoahRAMad
	 G/NHwIbM59XemFzMjAOfvdw7vQ2T+0LpUH4FQNawVb3VE0su+dy0gTVOEU5LiGeKrAQXv
	 HCJqQppzkaHWgCRw/j7xz6GpgHYhGD3cAsDLK7fplxfYcHOAdKQK9dE/G8C4yT3MLdNc8
	 2vpnh17qEO7sOyG7fTPf5XUJxS2YdmFbQeySK/m36XZ3nuVOaWSVktHmC4fc7/nYeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=t3wxobJ1Y+6+4CKOOVSeDmC6YnBUk+g9MVEKUwoqRkIeIIL4KnBvLVHVLxx0MV2w3She
	 //tW+fn/uHvRvvoS3mneuGPTUhQx/l1tMmcO9NtJgVXqgK45sLIvwOMi605NMsWwD7Ifd
	 WdrABr+Kb4ZpirSL4enNG7muR0GVq9KFcajKLfGIsVxdr8O3CZ943H2TVp+c0jP4bjdYN
	 r36oVflyTfhZ93iTwOu84ELaUbmu+VMvjdMQmquHQADOlBBmAQ8UrF2xU4O6QoYOQv+u3
	 zU7XwivaejhBClqd7OTBDIwJoEKdvPqFxF2eerCGyoD8PbugjV6j0J3JTmMT5Je1KQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGDBty3L;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A414606A6AE
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A414606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGDBty3L
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so3956735e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808395; x=1798413195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=EGDBty3LjphsvWQKpHnFh5d4XNVeNAo6ykOSF5R8p1ZrVIQp0D9fcPPb5ExaIkoqJL
         jwVywmbU+YyICYa2kKkp8hBIchG7XnqVtmxokJtx+w46zwNHt+KB2387nuc7bNkgio5l
         YKlKE6MflY6Ln8fJZSN9lWy9YkwvkuawhX5i3v9Q1qlyGNx2DxcdDCdWJkQexqhNZy8J
         WWh/jev5PTRdougn3EE1lS46AwdX13zaSFUkj5lQt1hZe/D2R5p1IMFCBZzwV0eNQUaS
         lDsgnYbm/AM0KnhXog/zPEzGbTe2weP4JRmaUPTTuXI5YBR1mZLczXy0FP/Aifgq+l43
         1ouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808395; x=1798413195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=FepO3mMSORJi6ju2CCJ6empxlkJCA08PmorYMemPvcaY+YxveNjjfMUbAgH+pW+jiY
         oIaHW3sdiAtOL1cNEukQoPZMwLKa4VG1TDS4yjMPLSSFrDymUPRofxm5lbhunFc0oNxn
         a3tsdC+++EeU0PuFKp2Sexm6KCBqNDbN84sbAjwaATHiNpHz+DHgSFAonx/pfUgegA+F
         CGuKAtU/qkVEXJiOkMPQKEAJTA3NsiyUe85wwr3x+quV2zsRTjy0ZmQO3ZD9teg/nkGl
         2MN6p/3f4gdH3v7yQWIBWL1Qz8nd4OrygseXyo/i7dEzvHaUh28ridvEpHkxVJ3hdegC
         1j0Q==
X-Gm-Message-State: AB4q+uE5lC1I9fu/jHSd7Efch8EAwJwgT+idrQpRpDQn3kCNFvXysuVl
	GJ5F0oPr51ysN4YEnNTvyluFfrZyyXge00sFt62V2XpBrc4+IlxVu0iyGKXUJGaD
X-Gm-Gg: AZFdTZckpBIWuH97HpFQ9LdlNxgiNr0snclNQTz2kL1F5yzleE/7eyp55xyIPkAlFpP
	r5OnZWkR8vOnt7cFmkN8OIBfn5bQOpSgeYZ8xTq/u6Fi0g7tbEvgK67sfx2hnm4TqB3dnpX8c74
	9ddY5PsX0rzsczGc8JatIpLPginVFzOg9fS9sof47JB/4IYhTVPZp8ghnaxAGd0DQRcBUepACT1
	1CqEH8OYMV7wnXsoalzuKWwd8avPEc10NCMiuLbrCNs9F+HcJNySZCHsHOdZ+v6x5vmskEcyKle
	zglOkNEWS51Psa8imc0scU6msWTdJKWlG5pCqnDJlLRWuiCp8bEtrjoehVDeCLixYXftEaOayfA
	cQoZc7L2rzbeJ5I8ArfgI+uWPPUJ8M6QgybdHwgHESN4uu5teGG0m2tVTpQJ7J9T/IlahvDnw36
	KOHs3EdS5yRP32WPriiVGSrnlJegXymTiCXjqPUv+M3fBEWjQNIKDKgQz1vz/jShEDd4Xyn8SNc
	yBt89KMsY5h238cdcPxZV03Yh2OBGiKaK/XjaUa7d78B1uqsOkbWW7fHq1p/riF1Zk7NIS6UJAL
	7ktu2OCjItQgba7bGL+cBnPHMMn7YvkpyOWBvGpL8KwCoN9ClfY4naeYKmCDKhLd/gfwdGWVNez
	4kYdkomR69lzA2bGUexgIt7Ei
X-Received: by 2002:a05:600c:6216:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bdb254e0cemr88865035e9.16.1797808394607;
        Sun, 20 Dec 2026 15:13:14 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:14 -0800 (PST)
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
Subject: [PATCH v9 06/13] accel: rocket: Derive DMA width and core count from match data
Date: Mon, 21 Dec 2026 00:13:01 +0100
Message-Id: <20261220231308.40951-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

