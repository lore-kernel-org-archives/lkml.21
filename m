Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562311;
	b=V1wvHdFS8b4sq9M3YTKl7+X9zd2Yzl/S6vR6iA9r5eQIhh/i3ir7RD8HN7634FScFsts
	 j/D1FR8vvN5nPE2VkGXq4R+dNKmDd63yOGBI5meRQ9dQgFpB7EHWeSCtvruUsRxaWvPcs
	 hocB5Wvi6xcJXeDHyaK8RIYVjM8n+6GnP8odjF5e3GYLxVA4LTj3cJZ4PzQ5hkdgBeIve
	 PgyBPDMpmP2pTlMF1s6Pc23yoOhpdEori/U/L2qCY/9NPIvQTvNUT3K9Jq2lR4CoHHlKT
	 i8Ud/MypBRGdmIRorQj7vqW3SXDuDMxT0Pcp3QZONr95v4L6/zh4WPLDf4jKyPcRhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uQP5XsloOktasRUG8HNbWlxkhceGSwiEtSHbiA02HMw=;
	b=hn2jeTSvQvLAKawZAH7JeKtkIdSwtJ7CsJfftwc9Ei6st43R3O1LKJymJeZGu98pHqTF
	 ncu4o35DO/A36aocQL+EqFyGmVZkNvPZn5baIZTSWfbHA0FzPTP7MTix4H7waViHF6m6T
	 EKNrwviB4N5WoLCad+KFu1qBHdv7qFuJxb1w2DtIbc0EuVAxnVYB2gd0scsrdAIiixh7Q
	 Ey0WoBx7vp1rhTEYjFBSQ6GVZDpCm4BPe7eCL7jNr0C+99X+L6QOWBPxGdJ3z3yrAkpZG
	 c+DMFuVfF8nkz0LKHhURRyWwlZ/wsMVC3YzwRC6xC5bquqD8XLbpDrtVLbgsIF4X2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqdB3u6M;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65013606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqdB3u6M
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so2998551eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562310; x=1797167110; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uQP5XsloOktasRUG8HNbWlxkhceGSwiEtSHbiA02HMw=;
        b=RqdB3u6MfADJM7JmJXclnghvETV70hdgewd6HPv4V3ttdoqQyc2RDQT6b4MDmNTpph
         jHITN4IxHssH/QED2L1ixH0ziwa53tbk6IsHbTfgVxIhxoh/9Z/l/611+QD94YdSrSzf
         OYhrnUo6edcXsqOkZjuM+CM/AnWTear9rrn2fGZb2kof1DoGTy3ER2bOrLIBCgLWl0wa
         3FSVqyGJZAqYxbl2DnomLS4PB9980y002sQUzQ15LZL4PfJLvssZPzGpS53JkG6wtfor
         3SpMAEI+ALSOse/7JcWRr0DdFZFE+BH810+Du87hGV8ykAodHbVmO429KAWJ3CdlRHFK
         9ZLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562310; x=1797167110;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uQP5XsloOktasRUG8HNbWlxkhceGSwiEtSHbiA02HMw=;
        b=WEaRIPQR8rbPg/h1K8Ldv8VUjA1tVGzmEACbJYHCSJiSgJJB9gkx7vEb+CTzu1mU/3
         7Iu3I45ZQAABY5Xyr1kWSjGMMw/0Pe3PGJdMvK/PaOX6nk+BdTZSD+mwq5FLZNb2kp5q
         j8RSuMwToUqz3DakdmigWCTa+vNoSMDVaoxHP+ND5dxWeL1Ng4Zz4pZhIrer+c8eRxeo
         sGwIxVegc6AkvhL5aSthGKB0IGXDYc2Xk8feGcrrxFUGsUa3Zhf6cQ6hlPxKuX18YRYZ
         W+H7W/udMQSxEdN6L7sgJtpW+guGqFE8PXv5+pSmj2jc3HYbQEjDDHM14mTUtEcwmtLS
         6xXA==
X-Forwarded-Encrypted: i=1; AL+hErFg5I6Gg23xYXEu9xtqSzmo+/Sa9L5bEA0GJcj9V3A6sqr0co0ipSDup2hb7LT5qR629ft5s2eMhKVV6IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG584+uxSEkBEO1ghA/RyK2+Aw9q8y3XwmO8Uvtvp5X6Deh1pdp
	6Kq7rP6+Xy8vib3TqgLr6o2zA9qmY45m3KeElZJXjrQx1BNor3KUBBAb
X-Gm-Gg: AZFdTZfosMHJVsoCIZl4v7Os3JoqQK7dDdRGWiECPkSq9M4hXnA9+SwmrdPmmqEoO00
	w4L0WgFuWDhngJeEk0325FjWve6C7qivaN+4t4WdIagSrghDs0GN2wgGBq1dtpLw8FsG1hdUxR2
	RlBSd3tWRugozDXgft08f+mJjMcycPmSkjbtCLlggh4pzhklfsHBod0svMvcTI/bOxucJRMTcO7
	D0wZX5T1bg/rfRwgodmvV9CY7awUbzOlqxY7ja6aBIb/5gdPg2Mep13XT3ycXMeM5itojmfKKtE
	Np7MbsqM7TVzTvq7wX1wJuPtS6a+rz6BGlLH8fZR/ch561bDLRlExWq8ql8V0a8yGJo5Cbs/cKd
	B41oKNBeQr/Zc6XVJl4AYbD32xdXB9fzYmgyhEYnzIT8B+UHbgT2l0qcDYNQgzRmtP/4hRkwCGA
	SDjaN8GVVhD5weByRt4bXzTMHZtuef3dd/9LWoyfcGn7samlkpBVMW74L8gwSO3O9lSLsm7saG7
	wShV7b7r4dlLrbA8oNTSbr4v2EboKEAmy4clwutoPJcFyKIJwyewyk71VyBuBvLBSDK0yr4qjME
	+jtygebRsnAV/TqzHZO4v6VpVnp/sKazjC4pO9QiwrP/yCA=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr6719105eec.27.1796562310035;
        Sun, 06 Dec 2026 05:05:10 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm43195604eec.7.2026.12.06.05.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:05:09 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 06 Dec 2026 22:04:47 +0900
Subject: [PATCH RFC] accel/rocket: Use the component framework to aggregate
 the cores
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAG5dFWsC/zWMwQrCMBBEf6Xs2cUmlEq9Cn6AV/GQbLY2SpKSR
 CmU/ruJ4m3eMPNWSBwtJzg2K0R+22SDLyB2DdCk/J3RmsIgW9kL2fYYAz05IwU3B88+oxkG1Rk
 eDx0JKLc58miXr/IKl/MJbr8yvfSDKVdZnWmVGHVUnqZamejQ2UT7f0DPS4Zt+wDt3E8LogAAA
 A==
X-Change-ID: 20261206-rocket-component-d99a4def74c1
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>, 
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Sidong Yang <sidong.yang@furiosa.ai>, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

The DRM device is registered when the first RKNN core probes, so it is
already exposed to userspace while the remaining cores are still
probing. open() can then put a core whose scheduler is not initialized
yet in its scheduler list, or read num_cores while it changes.

Use the component framework to defer the registration until all cores
are ready:

  current: probe(core0) -> drm_dev_register()
               -> probe(core1) -> probe(core2)
  new:     probe(core0) -> probe(core1) -> probe(core2)
               -> aggregate bind -> drm_dev_register()

This removes the window for the race altogether instead of managing it.
The DRM device is also unregistered as soon as any core goes away.

Reported-by: Sidong Yang <sidong.yang@furiosa.ai>
Closes: https://lore.kernel.org/dri-devel/20261206025407.560876-1-sidong.yang@furiosa.ai/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  14 ++-
 drivers/accel/rocket/rocket_core.h   |   1 +
 drivers/accel/rocket/rocket_device.c |  17 +--
 drivers/accel/rocket/rocket_device.h |   5 +-
 drivers/accel/rocket/rocket_drv.c    | 221 +++++++++++++++++++++++------------
 drivers/accel/rocket/rocket_job.c    |   6 +-
 6 files changed, 165 insertions(+), 99 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 1b27a2c2f435..4d11e42c9c17 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -14,12 +14,11 @@
 #include "rocket_core.h"
 #include "rocket_job.h"
 
-int rocket_core_init(struct rocket_core *core)
+int rocket_core_probe(struct rocket_core *core)
 {
 	struct device *dev = core->dev;
 	struct platform_device *pdev = to_platform_device(dev);
-	u32 version;
-	int err = 0;
+	int err;
 
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
@@ -47,6 +46,15 @@ int rocket_core_init(struct rocket_core *core)
 		return dev_err_probe(dev, PTR_ERR(core->core_iomem),
 				     "couldn't find CORE registers\n");
 
+	return 0;
+}
+
+int rocket_core_init(struct rocket_core *core)
+{
+	struct device *dev = core->dev;
+	u32 version;
+	int err = 0;
+
 	dma_set_max_seg_size(dev, UINT_MAX);
 
 	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f6d7382854ca..fd260948f464 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -57,6 +57,7 @@ struct rocket_core {
 	u64 emit_seqno;
 };
 
+int rocket_core_probe(struct rocket_core *core);
 int rocket_core_init(struct rocket_core *core);
 void rocket_core_fini(struct rocket_core *core);
 void rocket_core_reset(struct rocket_core *core);
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec15e..7c48b71ea184 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -10,10 +11,9 @@
 
 #include "rocket_device.h"
 
-struct rocket_device *rocket_device_init(struct platform_device *pdev,
+struct rocket_device *rocket_device_init(struct device *dev,
 					 const struct drm_driver *rocket_drm_driver)
 {
-	struct device *dev = &pdev->dev;
 	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
@@ -33,7 +33,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 
 	rdev->max_cores = num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = drmm_kcalloc(ddev, num_cores, sizeof(*rdev->cores), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
@@ -47,16 +47,5 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	if (err)
 		return ERR_PTR(-ENOMEM);
 
-	err = drm_dev_register(ddev, 0);
-	if (err)
-		return ERR_PTR(err);
-
 	return rdev;
 }
-
-void rocket_device_fini(struct rocket_device *rdev)
-{
-	WARN_ON(rdev->num_cores > 0);
-
-	drm_dev_unregister(&rdev->ddev);
-}
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701069..5f456ba18a87 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,14 +17,13 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
-	struct rocket_core *cores;
+	struct rocket_core **cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
-struct rocket_device *rocket_device_init(struct platform_device *pdev,
+struct rocket_device *rocket_device_init(struct device *dev,
 					 const struct drm_driver *rocket_drm_driver);
-void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 5d7805c41dc3..9770b519b172 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -7,6 +7,7 @@
 #include <drm/drm_ioctl.h>
 #include <drm/rocket_accel.h>
 #include <linux/clk.h>
+#include <linux/component.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
@@ -23,7 +24,6 @@
  * schedules jobs to any RKNN cores in the system.
  */
 static struct platform_device *drm_dev;
-static struct rocket_device *rdev;
 
 static void
 rocket_iommu_domain_destroy(struct kref *kref)
@@ -86,7 +86,7 @@ rocket_open(struct drm_device *dev, struct drm_file *file)
 	}
 
 	rocket_priv->rdev = rdev;
-	rocket_priv->domain = rocket_iommu_domain_create(rdev->cores[0].dev);
+	rocket_priv->domain = rocket_iommu_domain_create(rdev->cores[0]->dev);
 	if (IS_ERR(rocket_priv->domain)) {
 		ret = PTR_ERR(rocket_priv->domain);
 		goto err_free;
@@ -157,63 +157,61 @@ static const struct drm_driver rocket_drm_driver = {
 	.desc			= "rocket DRM",
 };
 
-static int rocket_probe(struct platform_device *pdev)
+static int rocket_core_bind(struct device *dev, struct device *master, void *data)
 {
+	struct rocket_device *rdev = data;
+	struct rocket_core *core = dev_get_drvdata(dev);
 	int ret;
 
-	if (rdev == NULL) {
-		/* First core probing, initialize DRM device. */
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
-		if (IS_ERR(rdev)) {
-			int err = PTR_ERR(rdev);
-
-			dev_err(&pdev->dev, "failed to initialize rocket device\n");
-			rdev = NULL;
-			return err;
-		}
-	}
-
-	unsigned int core = rdev->num_cores;
-
-	dev_set_drvdata(&pdev->dev, rdev);
+	core->rdev = rdev;
+	core->index = rdev->num_cores;
 
-	rdev->cores[core].rdev = rdev;
-	rdev->cores[core].dev = &pdev->dev;
-	rdev->cores[core].index = core;
+	ret = rocket_core_init(core);
+	if (ret)
+		return ret;
 
-	rdev->num_cores++;
+	rdev->cores[rdev->num_cores++] = core;
 
-	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
-		rdev->num_cores--;
+	return 0;
+}
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-		}
-	}
+static void rocket_core_unbind(struct device *dev, struct device *master, void *data)
+{
+	struct rocket_device *rdev = data;
+	struct rocket_core *core = dev_get_drvdata(dev);
 
-	return ret;
+	rocket_core_fini(core);
+	rdev->cores[core->index] = NULL;
+	rdev->num_cores--;
 }
 
-static int find_core_for_dev(struct device *dev);
+static const struct component_ops rocket_core_ops = {
+	.bind = rocket_core_bind,
+	.unbind = rocket_core_unbind,
+};
 
-static void rocket_remove(struct platform_device *pdev)
+static int rocket_probe(struct platform_device *pdev)
 {
-	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	struct rocket_core *core;
+	int ret;
 
-	if (core < 0)
-		return;
+	core = devm_kzalloc(&pdev->dev, sizeof(*core), GFP_KERNEL);
+	if (!core)
+		return -ENOMEM;
 
-	rocket_core_fini(&rdev->cores[core]);
-	rdev->num_cores--;
+	core->dev = &pdev->dev;
+	platform_set_drvdata(pdev, core);
 
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-	}
+	ret = rocket_core_probe(core);
+	if (ret)
+		return ret;
+
+	return component_add(&pdev->dev, &rocket_core_ops);
+}
+
+static void rocket_remove(struct platform_device *pdev)
+{
+	component_del(&pdev->dev, &rocket_core_ops);
 }
 
 static const struct of_device_id dt_match[] = {
@@ -222,30 +220,14 @@ static const struct of_device_id dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, dt_match);
 
-static int find_core_for_dev(struct device *dev)
-{
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-
-	for (unsigned int core = 0; core < rdev->max_cores; core++) {
-		if (dev == rdev->cores[core].dev)
-			return core;
-	}
-
-	return -1;
-}
-
 static int rocket_device_runtime_resume(struct device *dev)
 {
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-	int core = find_core_for_dev(dev);
-	int err = 0;
-
-	if (core < 0)
-		return -ENODEV;
+	struct rocket_core *core = dev_get_drvdata(dev);
+	int err;
 
-	err = clk_bulk_prepare_enable(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	err = clk_bulk_prepare_enable(ARRAY_SIZE(core->clks), core->clks);
 	if (err) {
-		dev_err(dev, "failed to enable (%d) clocks for core %d\n", err, core);
+		dev_err(dev, "failed to enable (%d) clocks for core %d\n", err, core->index);
 		return err;
 	}
 
@@ -254,16 +236,12 @@ static int rocket_device_runtime_resume(struct device *dev)
 
 static int rocket_device_runtime_suspend(struct device *dev)
 {
-	struct rocket_device *rdev = dev_get_drvdata(dev);
-	int core = find_core_for_dev(dev);
-
-	if (core < 0)
-		return -ENODEV;
+	struct rocket_core *core = dev_get_drvdata(dev);
 
-	if (!rocket_job_is_idle(&rdev->cores[core]))
+	if (!rocket_job_is_idle(core))
 		return -EBUSY;
 
-	clk_bulk_disable_unprepare(ARRAY_SIZE(rdev->cores[core].clks), rdev->cores[core].clks);
+	clk_bulk_disable_unprepare(ARRAY_SIZE(core->clks), core->clks);
 
 	return 0;
 }
@@ -283,20 +261,111 @@ static struct platform_driver rocket_driver = {
 	},
 };
 
+static int rocket_bind(struct device *dev)
+{
+	struct rocket_device *rdev;
+	int ret;
+
+	rdev = rocket_device_init(dev, &rocket_drm_driver);
+	if (IS_ERR(rdev))
+		return dev_err_probe(dev, PTR_ERR(rdev),
+				     "failed to initialize rocket device\n");
+
+	ret = component_bind_all(dev, rdev);
+	if (ret)
+		return ret;
+
+	ret = drm_dev_register(&rdev->ddev, 0);
+	if (ret)
+		goto err_unbind;
+
+	return 0;
+
+err_unbind:
+	component_unbind_all(dev, rdev);
+	return ret;
+}
+
+static void rocket_unbind(struct device *dev)
+{
+	struct rocket_device *rdev = dev_get_drvdata(dev);
+
+	drm_dev_unplug(&rdev->ddev);
+	component_unbind_all(dev, rdev);
+}
+
+static const struct component_master_ops rocket_master_ops = {
+	.bind = rocket_bind,
+	.unbind = rocket_unbind,
+};
+
+static int rocket_facade_probe(struct platform_device *pdev)
+{
+	struct component_match *match = NULL;
+	struct device_node *np;
+
+	for_each_matching_node(np, dt_match) {
+		if (!of_device_is_available(np))
+			continue;
+
+		component_match_add_release(&pdev->dev, &match,
+					    component_release_of,
+					    component_compare_of,
+					    of_node_get(np));
+	}
+
+	if (!match)
+		return -ENODEV;
+
+	return component_master_add_with_match(&pdev->dev, &rocket_master_ops,
+					       match);
+}
+
+static void rocket_facade_remove(struct platform_device *pdev)
+{
+	component_master_del(&pdev->dev, &rocket_master_ops);
+}
+
+static struct platform_driver rocket_facade_driver = {
+	.probe = rocket_facade_probe,
+	.remove = rocket_facade_remove,
+	.driver	 = {
+		.name = "rknn",
+	},
+};
+
 static int __init rocket_register(void)
 {
+	int ret;
+
+	ret = platform_driver_register(&rocket_driver);
+	if (ret)
+		return ret;
+
+	ret = platform_driver_register(&rocket_facade_driver);
+	if (ret)
+		goto err_unregister_core;
+
 	drm_dev = platform_device_register_simple("rknn", -1, NULL, 0);
-	if (IS_ERR(drm_dev))
-		return PTR_ERR(drm_dev);
+	if (IS_ERR(drm_dev)) {
+		ret = PTR_ERR(drm_dev);
+		goto err_unregister_drm;
+	}
+
+	return 0;
 
-	return platform_driver_register(&rocket_driver);
+err_unregister_drm:
+	platform_driver_unregister(&rocket_facade_driver);
+err_unregister_core:
+	platform_driver_unregister(&rocket_driver);
+	return ret;
 }
 
 static void __exit rocket_unregister(void)
 {
-	platform_driver_unregister(&rocket_driver);
-
 	platform_device_unregister(drm_dev);
+	platform_driver_unregister(&rocket_facade_driver);
+	platform_driver_unregister(&rocket_driver);
 }
 
 module_init(rocket_register);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9dc3c1814ceb..9925f6797f0a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -310,8 +310,8 @@ static struct rocket_core *sched_to_core(struct rocket_device *rdev,
 	unsigned int core;
 
 	for (core = 0; core < rdev->max_cores; core++) {
-		if (&rdev->cores[core].sched == sched)
-			return &rdev->cores[core];
+		if (&rdev->cores[core]->sched == sched)
+			return rdev->cores[core];
 	}
 
 	return NULL;
@@ -542,7 +542,7 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 		return -ENOMEM;
 
 	for (core = 0; core < rdev->num_cores; core++)
-		scheds[core] = &rdev->cores[core].sched;
+		scheds[core] = &rdev->cores[core]->sched;
 
 	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
 				    DRM_SCHED_PRIORITY_NORMAL,

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261206-rocket-component-d99a4def74c1

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

