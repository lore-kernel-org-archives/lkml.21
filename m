Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844543;
	b=eRCBRu/i+Vj1OHl6W1v4kNyHDxa3DkdSBIA1kOi4sDz5TodOJNVPNfYfk+iK6IIEyp6M
	 xmzrXPpREukJtN82A1mkbrJ4+f8y/PgaF0WAOqFhHaDUQNneIp3AbTMhfUAbE4AknNdKv
	 UqMPQtpzRc1SeVgMWuhHAlhaNlZUKu0HsJru7QprZJfSwmmFBUxxeZmYvZU/9VBm3YNEF
	 HKFMHgho+kqAcoSjCGSY8hN4hxf1uAw7LeYafPWxKd8PxIGtVTQklMT1fFao+z5yjtfyX
	 c5Z/rshneAh/YEYvEtWxkhwi8Joo1bEebYkEtDfCJ2dWihttS2/NCKETkntN3KtmFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
	b=isqCNv8H9h9yq3hg0DSwH/3s9Ye1gnNnkAl6onnRv6DCZjoDVKiefT1TAujiNhOEgNl8
	 uuB7WLTpgf6bhQZ5x2/qmCQYi5ptFfymp/HmwB0OyfxfrLwIAseFhwBxdW0x4IBoLNCOp
	 SykSKmZ9UpUvETNY02oySd1Yoh8rTk8QSEXUI3sm/uPBQp9K+9jTKjGI/sq2pNyIu7T2U
	 MviiDtp9Ow2ApwvozDScZKmePFMPV17fiAHN2BkB91gboV2KkFSA8AqTVjG9rtZaPHZkU
	 E8crPuWPJ5pIeQFZoyLkVx+Vb1BDaXlgu1FOkic4sRXyOjTV+9tf9NbjqziB9p6TvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAIu2n76;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A56606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A56606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAIu2n76
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso487912f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844541; x=1798449341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=vAIu2n76pAyp1seZZYHxa31JfMV6w0sxn1mRSqsyaBrN9O0qWTv2rF1k5hb3i4aEDO
         FefEwqbeFlaGGQM32uRVOnZVcl7KmgPIXnivwDQ9992nQvOQQYrf41j6RncJYTYFqlN4
         xi4MVNfsFwyx8ixE1MgukCzCUtQRRi7z0loMu8ETa/B5hjQYdkJK9hqrg4u95taoUnKB
         e4FEcCi523mvVTrQCbEai7pKUMCHC3m5Mf2YSLPK0zUmQEj6FURLx8+RG3O1kprDbCIY
         /Vxn6BmJZP1t1Ft/o+8UJM/UNE26eFN5exDa1iUJ9CwHxkh3RdEugI5dOstC2cJNWfNN
         A10g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844541; x=1798449341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=TdCD7W/j56xe3Wq6PTEodjzj9NKyt6hAowMn06LcTqCcXDb02Q3a5FabiOB6YJwVxv
         cHKfcKkT/lAwGVd4SSRVBAl2gGyT40oIajqZxjJGvZIRqf6PsmiiHjWzbm5JKX/rx9xg
         SQBIV/QEAGoQqc41AYhIy+jTb3CJ8eUJ6P+IIdL5EOADd/zDGbvougUHG0ZVCeQhUC4w
         3txrvANxi1DotVRKq9NRJzlxn5nJot94l7/SdVxQWKsZ1td7J2txmPkF+inat6ia+1ap
         3q9dnChm2M/+Bzgn+2Pdhl9HVKu1hOKgf3fQ+0CEmc5ICGcZRAzBnuH9d27+DsLdkIEU
         10Dw==
X-Gm-Message-State: AB4q+uFGEZHqwlBaCBVZwhdd9CvVRWg4LHD8gvrisrLZhyIgOQddF/8X
	aiDm53PMK6IzJMVT+phXO5nELunZVUyEbeyDwUYgz54jvGC5ruS4XzSWeLVZW2Ds
X-Gm-Gg: AZFdTZeNM2EcK8QaPEm/uCo2MmoHr8gW64f5ZlQvwAA1rSMTbjo6ScVfomkG77xRu9F
	ktTlaYjIE4zKxm8R6yyx4Ab61sieJMLCGVH43eVeSALN0+cHUH7Eb/5KTrSrXrDOkRFF7uES1FP
	/aWaOZbJHb3/TQuhHNjoQFnZe6XNG6C51Mqvt3slDsKuYFm0ne8+y7q2j0KndLRdwJ2k+BqyTMS
	H0sq9GWbrBCE2wblrttZkbWaS6iM8ZZLfiBr2RWlMscQ6o9xtHuLNzOtS46wQK3oTAfffvdaMUE
	2skFpchomnsrY3oPXHvEXZfaFIRjT8A+CsmyFYIwERXgT67/xplEY7sKhgrKXJ3OZnt72oUqThC
	AG9N0XHIZzza4sVf0R9Fkd7FiSVW5nzlGBwDwPvFB4aPJTY98/H72MYh+KJJk75YAXQ5auR5ACA
	UydiYOlBjjouxO/ZRG50oIo/+244hXI8o9C3gxv07ehehOkId3ikUPJUk7Q7yJVawH0dpaPwRes
	sPQzp5dGVzLHYQnHlThwwR0YVvGOCbgP/Uv7iWwWgP+jfgFXVGN5k6oSEB/4OaC2Lp0Tctz6zqh
	o7HtrDrS1EKNUbU9w8Q5uw2+V+YHcQPjF3PRTKwt7FuDpY0vAirKM38DdDBh4n7H7DicHPNKvVE
	2PCFKSiDGZuiiaaa28/xj
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14561320f8f.19.1797844540906;
        Mon, 21 Dec 2026 01:15:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:40 -0800 (PST)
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
Subject: [PATCH v10 02/09] accel: rocket: Derive DMA width and core count from match data
Date: Mon, 21 Dec 2026 10:15:31 +0100
Message-Id: <20261221091538.17135-3-midgy971@gmail.com>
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

