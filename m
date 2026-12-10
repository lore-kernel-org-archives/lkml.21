Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868929;
	b=VsRtAbeLEdOTIJjotD7idGsfTk15JFN25S/WZVq4PMIRO6IN3y09CpEuTodYKrwH/BQd
	 IYAGMMJ62aALenLllMXSYH8JAKQtilYXIOBKKn8hReCE3ySb4QU12lWKIocjp5YltbCgD
	 JvaU/eawd4SnZO8DV9Cy4MmwTe6yhwAnTVkfS5EfJWKxHEfnObwE2CnMy8U6Rl3nIgn2g
	 IdRmz0MVYZXeMHALxEv4yhC8lVNtHu9z4MXvDhJUENXWFh6gz5zgY0y8UWm0pfp/rvOCH
	 UYutpofawnI1YIw96qbIR8dWY3t68Q3vBksYH0LTM82Y2e4GzxpuoBV8C75Qe1uFXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868929;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=S/pxAbKiQm7ztd3rQF4ESyTVcQzFYRz0XQsvofxyFaw=;
	b=Hu7wQ/MrUgWuMh15pg8GQ58acs27SxFYSw0IA4jRT+i8RrlKF1hp2GQwLTCdb2/CxELh
	 m6yha7vqVkurEMB518UtHmq040CsW6mXaXQngYpCGxekultCtjKajeD1nhyHkBOSDCHY6
	 pGovHgD4qGqO/o1i6F8kUcui3LYa37SkS0nIPEl7DwatzQ2oHsb6gcBNOUjtFM/SoI2DA
	 j3F0iysleojEKvh3ad9H4UkzmFwgbyjT8dBK6JyyQnOkZzkl80pv4UUptka3RK7y2fSUI
	 gWUlKRdoK5pnVThQsnk3f9MIm1pDBPIhgqgV3KiL1POtiuBMqStqsjzwKl/jT7rHvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=IGiw5ZL4;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C501606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C501606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=IGiw5ZL4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868441;
	bh=S/pxAbKiQm7ztd3rQF4ESyTVcQzFYRz0XQsvofxyFaw=;
	h=From:To:Subject:Date:Message-Id;
	b=IGiw5ZL4w0B0zrooutUz8tXfkY1V4OwIfqXXzWAFxG5gzg73hjAjHk6AJS180KpqW
	 c/qA2HXlbct3woMIqa/JRzy9QwFTv/h06Kn4+wq8yTK9zOzOXExW469dkrfQ/tidfs
	 v9Jol7N6H4dHCuEbm1D+iPjisAxsmR3Cka12zx14=
X-QQ-mid: zesmtpgz7t1796868439t3a880604
X-QQ-Originating-IP: odQgDruk4pvjxSJplt4AJ8WvJDBOHby6XLq8u9RPN1w=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:07:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5050857761049562248
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Simon Xue <xxm@rock-chips.com>,
	Tim Surber <me@timsurber.de>,
	Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: [RFC PATCH 3/3] drm/rockchip: vop2: Restore DMA domain after the AXI reset
Date: Thu, 10 Dec 2026 10:06:51 +0800
Message-Id: <20261210020651.167-4-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NlWvLSkfVnGcKhWRQ6uEYChj+oLw2BWhbiaqD3pXWkFDZe3ultGOdTIO
	AktGQrekNahPA+EHS33/oQ/ICxOYpQCfFdoCkYKkFp7omcksrBUrrgy26tuds6kaaVPSaxJ
	cq7+W1uZ8EiT4lLEkQMt34UXeN1/ieFnp/vzEY+HQ/DdB07NA7d2zWguoJ0v36UI9kU3npw
	1dZBXnnkdnKk+lXWZ06ZImDsNeJesSgqYyU3GabGnfXlzgxwF2MapABJ2IXLEB9K4FD+zGk
	AIxod+lDSX9bN9RhlaNAWFMW1VYO+mw/L8FQoiZXAwncy9uUWNwblb97o7OGgLpADv41FzR
	eggQClNZurwOnPLYCmLamrJLL3sNqoxzhv7lG3LzYglxh75VyIpEW9RbxPVn5IPKhIywQ/w
	Gr5jwbcCHvRCJa4wUlbL7xlzV7h7Z5E8W+PULoqTOW8Jlr/pbVeorV1tdCNdTT4G+pgPWN7
	k4AlizmYp+eqnR8ej64Y72UdysUP9El9+mIP4SH6mSgUrMHBzgBJXuy2MrwXgvQClbEDQUC
	uRpWI2KGiRy3iWznjlh2mxjSqhZCraUrXi6wCBu20Pg6U+FbaWGQ9SyLGhJHNp+MR9NFaO3
	WpT6qczyzcWAJWTcfejMi7keCJj2QgtaFpkEHki67iHS5pJBI/cTdnHtb6ERX4m28Zg2GlC
	oKDfckZqhVJG5bSJdNSEChDY3tl+Qote3Np+z8SnMzDwsqOZaj8BhLLuXDuLlTQTbmGM2c0
	DPQGvMZWUQ5a5rroTCyXA1R/kosZpBGJbCvrRZH7AAYslsRrRO51CHNGDtDKvH+Lu1Clztx
	270GE4n4jcAKPNrGzJkuortRXrZqIUgx8b5eh96xfGuqsljgj6ftIxG3JKadG3plZb6yZJw
	Y5PDkw4ABzusvDypwmMj6bFOh/1TopPi85PULly43M9y6F/1/whf9MrZAx9HqdpONUvqiOh
	HlH4DFyFaAeKJFJG7NAw6l2361/jRCm5dql1ZqQ/SYw/9G6Zxe2K3QW/IaZ0bp1LQE60rDd
	hToyMPKA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

The AXI reset also resets the VOP MMU, while rockchip-iommu still
considers the device attached to its DMA domain. A subsequent
vop2_enable() cannot rely on rk_iommu_resume() to restore the state,
because the IOMMU may still be RPM_ACTIVE and no resume callback will
run.

To address this, we introduce a empty domain and perform explicit domain
switching during vop2_enable/disable. On enable, we switch to the default
domain, while on disable, we switch it to the empty domain. This approach
ensures that the hardware remains in a expected state and does not depend
on the rk_iommu_resume().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c  | 89 +++++++++++++++-----
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h  |  4 +-
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 33 +++++---
 3 files changed, 91 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index 31a55f133965..fdbda6f5a118 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -39,41 +39,80 @@ static const struct drm_driver rockchip_drm_driver;
 struct rockchip_drm_dma_device {
 	struct device *dev;
 	struct list_head list;
+	struct iommu_domain *empty_domain;
 	bool attached;
 };
 
-/*
- * Attach a (component) device to the shared drm dma mapping from master drm
- * device.  This is used by the VOPs to map GEM buffers to a common DMA
- * mapping.
- */
+static struct rockchip_drm_dma_device *
+rockchip_drm_dma_device_find(struct rockchip_drm_private *private,
+			     struct device *dev)
+{
+	struct rockchip_drm_dma_device *dma_dev;
+
+	list_for_each_entry(dma_dev, &private->iommu_devs, list) {
+		if (dma_dev->dev == dev)
+			return dma_dev;
+	}
+
+	return NULL;
+}
+
 int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 				   struct device *dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
-	int ret;
+	struct rockchip_drm_dma_device *dma_dev;
 
-	if (!private->domain)
-		return 0;
+	dma_dev = rockchip_drm_dma_device_find(private, dev);
+	if (dma_dev && dma_dev->empty_domain &&
+	    iommu_get_domain_for_dev(dev) == dma_dev->empty_domain)
+		iommu_detach_device(dma_dev->empty_domain, dev);
 
-	ret = iommu_attach_device(private->domain, dev);
-	if (ret) {
-		DRM_DEV_ERROR(dev, "Failed to attach iommu device\n");
-		return ret;
-	}
+	if (!private->domain ||
+	    iommu_get_domain_for_dev(dev) == private->domain)
+		return 0;
 
-	return 0;
+	return iommu_attach_device(private->domain, dev);
 }
 
-void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
-				    struct device *dev)
+int rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
+				   struct device *dev)
 {
 	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct rockchip_drm_dma_device *dma_dev;
+	struct iommu_domain *domain;
 
-	if (!private->domain)
-		return;
+	/*
+	 * Before rockchip_drm_init_iommu() is called,
+	 * the private->domain may not yet be ready.
+	 */
+	domain = private->domain ?: iommu_get_domain_for_dev(dev);
+	if (!domain)
+		return 0;
+
+	dma_dev = rockchip_drm_dma_device_find(private, dev);
+	if (!dma_dev)
+		return 0;
+
+	/* Try to alloc a empty paging domain */
+	if (!dma_dev->empty_domain &&
+	    domain->type != IOMMU_DOMAIN_IDENTITY) {
+		dma_dev->empty_domain = iommu_paging_domain_alloc(dev);
+		if (IS_ERR(dma_dev->empty_domain)) {
+			int ret = PTR_ERR(dma_dev->empty_domain);
+
+			dma_dev->empty_domain = NULL;
+			return ret;
+		}
+	}
+
+	if (iommu_get_domain_for_dev(dev) == domain)
+		iommu_detach_device(domain, dev);
 
-	iommu_detach_device(private->domain, dev);
+	if (dma_dev->empty_domain)
+		return iommu_attach_device(dma_dev->empty_domain, dev);
+
+	return 0;
 }
 
 int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
@@ -155,10 +194,20 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 		return;
 
 	list_for_each_entry_reverse(dma_dev, &private->iommu_devs, list) {
-		if (dma_dev->attached &&
+		if (dma_dev->empty_domain &&
+		    iommu_get_domain_for_dev(dma_dev->dev) == dma_dev->empty_domain)
+			iommu_detach_device(dma_dev->empty_domain, dma_dev->dev);
+
+		if (dma_dev->attached && private->domain &&
 		    iommu_get_domain_for_dev(dma_dev->dev) == private->domain)
 			iommu_detach_device(private->domain, dma_dev->dev);
+
 		dma_dev->attached = false;
+
+		if (dma_dev->empty_domain) {
+			iommu_domain_free(dma_dev->empty_domain);
+			dma_dev->empty_domain = NULL;
+		}
 	}
 	private->domain = NULL;
 }
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index d8bdc208ba77..87cdaad92a14 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -81,8 +81,8 @@ struct rockchip_encoder {
 
 int rockchip_drm_dma_attach_device(struct drm_device *drm_dev,
 				   struct device *dev);
-void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
-				    struct device *dev);
+int rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
+				   struct device *dev);
 int rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				 struct device *dev);
 int rockchip_drm_wait_vact_end(struct drm_crtc *crtc, unsigned int mstimeout);
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 429cb957aa58..68d548f93ada 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -915,7 +915,7 @@ static int vop2_enable(struct vop2 *vop2)
 
 	ret = rockchip_drm_dma_attach_device(vop2->drm, vop2->dev);
 	if (ret) {
-		drm_err(vop2->drm, "failed to attach dma mapping: %d\n", ret);
+		drm_err(vop2->drm, "failed to attach DMA domain: %d\n", ret);
 		goto err_disable_clks;
 	}
 
@@ -923,7 +923,7 @@ static int vop2_enable(struct vop2 *vop2)
 	if (version != vop2->version) {
 		drm_err(vop2->drm, "Hardware version(0x%08x) mismatch\n", version);
 		ret = -EINVAL;
-		goto err_detach_dma;
+		goto err_disable_clks;
 	}
 
 	/*
@@ -961,8 +961,6 @@ static int vop2_enable(struct vop2 *vop2)
 
 	return 0;
 
-err_detach_dma:
-	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
 err_disable_clks:
 	vop2_core_clks_disable_unprepare(vop2);
 err_put_pm:
@@ -973,9 +971,17 @@ static int vop2_enable(struct vop2 *vop2)
 
 static void vop2_disable(struct vop2 *vop2)
 {
-	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+	int ret;
 
-	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	/*
+	 * The AXI reset also resets the IOMMU. Switch to an empty domain first
+	 * so that no stale DMA translations are used after the reset.
+	 */
+	ret = rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	if (ret)
+		drm_err(vop2->drm, "failed to attach empty IOMMU domain: %d\n", ret);
+	else
+		vop2_reset_assert_deassert(vop2, vop2->axi_rst);
 
 	regcache_drop_region(vop2->map, 0, vop2_regmap_config.max_register);
 
@@ -2985,7 +2991,15 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		return dev_err_probe(drm->dev, PTR_ERR(vop2->axi_rst),
 				     "failed to get axi reset\n");
 
+	ret = rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
+	if (ret)
+		return ret;
+	ret = rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
+	if (ret)
+		return dev_err_probe(vop2->dev, ret,
+				     "failed to switch to empty IOMMU domain\n");
 	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
+	rockchip_drm_dma_attach_device(vop2->drm, vop2->dev);
 
 	vop2->irq = platform_get_irq(pdev, 0);
 	if (vop2->irq < 0)
@@ -3039,17 +3053,10 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 		}
 	}
 
-	ret = rockchip_drm_dma_init_device(vop2->drm, vop2->dev);
-	if (ret)
-		goto err_rgb;
-
 	pm_runtime_enable(&pdev->dev);
 
 	return 0;
 
-err_rgb:
-	if (vop2->rgb)
-		rockchip_rgb_fini(vop2->rgb);
 err_crtcs:
 	vop2_destroy_crtcs(vop2);
 
-- 
2.53.0

