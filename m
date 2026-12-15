Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331417;
	b=Jvll4ECXciNLvMEMo9GiGYLmiaW7mRV3qA55E/z9+xz1bsO40nBvuMdNAr8hijdRjpjX
	 JWcRgD7E/nfpL6R7JHRzetcit+KQl4OnsgzrSgXdTj7AurNnBniepcX8ba8SvS42pfz4D
	 nsr5xWaisrtDD5vcIMNcnIhF2e8uRNZRFfzmmT0JRPjeXdjYBgInz7s46XETyoxqSqfxb
	 AFxGQztPZT9vgWIFAaaj9J8SsJVkyr/u5ut1w0k8qJZaeUdO6COAzz1qkzH+qjrf47oyJ
	 6WW7UYV1RV02JW6hsAtElSz0lvbmhE/5Cd5+o1TSKUQkW7s6XoQDsGlJeGAyk+QC9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
	b=OdFit1X4xDWqExMJZqIrhiXSuHSm3rLExi+GXZ+KgzPZjtwwLVtZLKIYLmInN2MdJXoR
	 Hv72/8sSfbZFLXshGt9UYuiA+eZeSRrLLxCIukq1f4E/Qn7JOU9KWLTf/qHIy9dmweTyc
	 sykTnwf6hxnlCHS7RUApEEC0njGgM6iNdrxnbtIOdS6osj85CuuY70tTiEd4W2ru3Dk7F
	 hfmkFht08A7gPCUBXApRv0T84fmHntdZWSpKZO736duiauyqq5I1fDszKTAicvsUybBV7
	 9XjkrWaxh7gAxtHqlZ56OwWQDZVX1Yr0NRETfmXplZe5r5mOtEzChWfn83giGbxc8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5FhlVKV;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B78C606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B78C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5FhlVKV
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso5808241fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331415; x=1797936215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=K5FhlVKVlnNnWLftJVRHJ4DWyxp7oKKPvjQvjBCRK5xMud9aQM0D8AnKPQyeQTMk3J
         5ncQh3DVw8kfi7m7A9ReEjXghyQE68WoOFhpA/OWOUeEjp6vOPnMzay47DM1VOy4cSrA
         y6rAHsu4sfCkT/5DeQKbfkZb2Tx8qffLyQi1/3Tdv89T9aLos7DFPsOXwTJSIgAJ9XNm
         NeQAYSDlfAvsnzyPT94cnKKzVHhANW6m/p/BQaGmclz6K4CtbUiT3T0Wi6C3DAGbp+hE
         2XNqP8piNoFGdIh3aVHuojMcOnHB8gTSNOe1BFefEpLM+VdEdUQYbeM+am3OYJK5vUyk
         cPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331415; x=1797936215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=DUs9tZnG35WWwNFkD6Xvu0b8PkS/wX+HxP0A+d5kTjAS61CAAyhkdGsI2LRASHgaoO
         HOQG/EioP/o3spCgBDgBF3la1QEsJdbpZsfQPJ8MV1aKRiJ2ZpwJj30KtJscOSnW2sNI
         a64ziNfxn99hhNXVeGFkPP6PE9wrFTPno5mJkr49RbxB1fuvH8vpgeR+OpAzx5VxhHSK
         G+4p3kbIvySNlrmrxVs/xdXQQZxkVH9PU99P76veGtG7+sqnvteXYwaz679FrOETYq2/
         rSUzoOswROx2PbAqd76kynseDZdvx+Hh6CgugW9tZ+tYDP/e/E4W4pbf3UhGi4V4K7e5
         FL8Q==
X-Gm-Message-State: AB4q+uHysmt6n3Ag4XZch9u7l9AxORyVZxD625MInU/2NXyJyXX2pqMp
	nJUICNPI7JVi2HbU+FWSS3JO/c079wd6xiN5m+4LvNjjczpRJ8+zJ7yMR3p0lpuH
X-Gm-Gg: AZFdTZfmtN9UNT6SZWp4wXbnNjbPleaxJiViLDngA3BID0HeXL2Di9aNlrlMek/ylvQ
	+5sWDvgrFMDjIsG4/fscIOpfaEU+M+09uEHLdvcApgNbgpTLwUvnebpjnZ4t5jhV+00ByC2+uHV
	hnGOJXPsDb7vAXNdJFCfpiQ2Tg4I6fyQZCGRGj11HshggeATtMgyNP+WR74WQrQ+J7dyZyOeQQB
	FD+moCm4/7J7viIeC4Ho+Hy9YqpUaWKpaJoChqV+lzhQ32zlueNyY2jEQJMjJ10L8irw5lfaFnM
	RwkV6I0/ZNKTpY5aaYxkXxazDK5FB8e5bojzyLDpSi3cdhwYNtx2YO0OqRYO7bl24xLTReb4R+t
	MR7jMuof1DvHXzYp8eFRPFXOY+vLSKyFOq2avEcP+jSQA++3IGTNJjl52XKdBgPJDOHbGMVvKAf
	bBTBOswWuG6HcPpxmKMYh6HRYVaSr4cjt6GehGjUQ+c+ZskCYJa/3eoO7fgLC+rYGZ2P6KuBIRk
	3s2EqJOgdKV9vs84+86fmg571iEgkVkBTnjZQtvIc9V96vJEtv13pNyfJxCCBQ/ThYphPX4mtKB
	oF1K+DgYBiybko44TUgx4wUEV1jrQwEU2plmDx3AapEu3VI2JrulBXzgZ1xBKSzF2JAAAWqGq8k
	=
X-Received: by 2002:ac2:4c4f:0:b0:5c3:80c9:2b91 with SMTP id 2adb3069b0e04-5c51897d3a9mr2529902e87.54.1797331414893;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/15] accel: rocket: Derive DMA width and core count
Date: Tue, 15 Dec 2026 11:43:19 +0100
Message-Id: <20261215104332.1959585-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

 from match data

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has, so the fixed-size cores array can never be overrun.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 16 +++++-----------
 drivers/accel/rocket/rocket_device.h |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 13 ++++++++++++-
 4 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f9939cf24..de71749db 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,9 +16,11 @@ struct rocket_core;
 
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
index db137e2ec..bad736a31 100644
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
@@ -27,19 +25,15 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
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
index c62d56701..b8983553a 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -23,7 +23,8 @@ struct rocket_device {
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..62ca2b209 100644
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
 
@@ -199,6 +203,12 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= soc_data->num_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			soc_data->num_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
@@ -243,6 +253,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5

