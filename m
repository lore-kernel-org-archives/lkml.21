Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868890;
	b=oKAeYd/LxYAuhzEL4ONd7ZomE/j6BddrXq1PEhCJVAP57E2tOWaDgbl3zDdxSb/9okLD
	 EUuiSMfv+5EYw+q10oh70d206C6SX7t6vVDRsIZo1SCsp3Q15jxu7kJ2E8HgcMvg1rElY
	 myk3rDDvf1O5RZSEpzzpgIh8ra0d3QFlQiE2jPwEanETvbZ+UIFgB8J8dqwgPyArsQp43
	 exf9vwbS/BBZl+8I8hsTegPICjFuKQPA7EHg5myPjwXS77cgyY6glIUBFcgYZM2Cw2GZj
	 wdE01tgEAkT5heu1Xh8Vjk7nsJHkZaMysq2jov3Sr/TrNTWQvW1mSRwf+CEcH5vLaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868890;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=tjbF2C59jVZQ8n4nT16x0yM6tuahBbBrdlJ35QiJdME=;
	b=2dJXGQrXJOTOFw69bs+flNrIWAOATR0lHtrN46lEit1Us6PFuUuH+y1BqnLWfBP5ZS5I
	 /CpkV6+Ag9gX0Rq6SjZp/kT7KQZt5KROyFaMBNvuIn9m/nJx8Uk7i1bnp67J716taXxtW
	 wi65PxqjOEdYkvx6Oiaavn3i8R22NIWvIyRSg6CAXJljZsiW3+sUOOj3kriSwU9sspyWJ
	 poItsNCPv7WkiPuy5qvwC2BDSsm1IFoXuMVmsIENB7d4cBjZ/84RSmCEQJpsc+hktHEg+
	 0Qx8VtAx1NjADvYKVb3EyBp1LTs1KxTUylUJjuKALLl1JWY+XwrOgqqxnoObh86L8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=kVHvGf5k;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFDA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=kVHvGf5k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1796868436;
	bh=tjbF2C59jVZQ8n4nT16x0yM6tuahBbBrdlJ35QiJdME=;
	h=From:To:Subject:Date:Message-Id;
	b=kVHvGf5kHbPOVhIqFn1ilu52ceWgLdqmhkcntEJN6uNOL+NO71d3CLdbpFw0Trd/s
	 hsTqB3Y1JFZfk9XR0KzSm5qhLbPlRy2UhsY9WrarqqpilH2+nEqo+8XNnmpyM3dCXQ
	 2UPfh1KXkevFJ1sZm2bGM753IDNgKTnTwrt3K/fQ=
X-QQ-mid: zesmtpgz7t1796868434t8f7aefc0
X-QQ-Originating-IP: oi1qyuzY7FERIeNGXfyArncuZY6GWJmw9pPFWk96pPg=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 10:07:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7823255666568310734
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
Subject: [RFC PATCH 2/3] drm/rockchip: vop: Drop rockchip_drm_dma_attach/detach_device()
Date: Thu, 10 Dec 2026 10:06:50 +0800
Message-Id: <20261210020651.167-3-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M3uTjkO5QXGxXwZZ1b9XRsdLTXTSzKXIhMp9Gs2rDvEUesyuMwiokpDF
	q3Fqwh6Osot9Lv6NrnzIfEWrRxI02dqieISz6koFmpHxgJJnKwpCN8ghjrlZRznD5v/tbk5
	C4Adjj+7wWnhjasBagNDCIZ73hQbrA2s7f2hARZ6UghvrONGDy+Qdb/jmKwMCWXx6u3OAQ7
	am+/exYDUwTYWzz/eCOStmu8CF7QewtMBgUoXLNUCAL6BSIUgpR2y8rWF944FKQ5NY63F2l
	tHybhD10T6aQH2nN4k/sO+4u+fZ/KdiPB7Yur1RAAg65Qv8dKP8SnyyoUOdmR3oSTbJrSrP
	+yS9F+aPiVRVTQpZaWaQiYI63xL+3zC24GhuxlWw5qTtLesicSZsQ6bEg58YUUhBRtzqbZF
	KrUTeV/s5ogfQn65LQs1XgGNz7ZYs6TGQV08QgiDRd1NVcosJ86dA5CrCylxdD8TNHn54f7
	HHdQ7x0x8csOtas+cFXP4j1WpplAsLZtV32hxy18oVntRWqYj/KX3zIX/3Vz44jE3K3n9CZ
	WTajm3wlYKSzT4cTBeWm4bm1yaKkKLm0sLHSW2hIIeOIxcUkHBHPaA48jbGV1Vhz29a3DKc
	JpLvKNlPY6TL4Ei5dDlNNHacN3nYlFsZBVVS8liOGyEMPHZHU00ET28n2G0i6RvbpUhrLZR
	jvwdWLWv+Ub1V92uXOLXBUbNuNn+walzzar/2sTLnCSLo7vPxwDNcQmZ3wTmMZ6wA2j5nO8
	Shsb1D2nXI+BKTgwrDt1VeB3ej4gRhA9z+rm1loPcnSEGO9Y9doT2qExfTo83hVQLaWFNEs
	DqDbvTlcoRLkyylViyW7aNDqGtEf7YL/IQljPXivnl79VtRuYP1bR5qGzAm2y6xTJXAlomi
	SryOCho5kjO45Y25zyY3bMlFcT17hvzASkAUMLbJgxzBQ9gamDKI8cDQ/fGj5suESUsOfJd
	mTN7QldYRqVdxcuNXiwHcmn5tAw1Utk5ADPBnNalvssVYr1Pr53xh/3wIOP1JHpIMnJ29kh
	4/KLiK1swWlsT5dhx/sjqj3zBs9Rn3Uomq2pqtHA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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

Attaching the IOMMU at CRTC enable time, after the VOP driver has
enabled the clock shared with the MMU, dates back to when the VOP MMU
DT node had no clocks and power domain of its own.

The rockchip-iommu driver now handles the MMU clocks and power domain
itself through runtime PM and re-enables iommu on resume, so we no
longer need to explicitly manage whether the IOMMU is enabled via
rockchip_drm_dma_attach/detach_device().

Drop these things.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index b418545adcf2..033ca366f436 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -636,19 +636,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 	if (WARN_ON(ret < 0))
 		goto err_disable_core;
 
-	/*
-	 * Slave iommu shares power, irq and clock with vop.  It was associated
-	 * automatically with this master device via common driver code.
-	 * Now that we have enabled the clock we attach it to the shared drm
-	 * mapping.
-	 */
-	ret = rockchip_drm_dma_attach_device(vop->drm_dev, vop->dev);
-	if (ret) {
-		DRM_DEV_ERROR(vop->dev,
-			      "failed to attach dma mapping, %d\n", ret);
-		goto err_disable_dclk;
-	}
-
 	spin_lock(&vop->reg_lock);
 	for (i = 0; i < vop->len; i += 4)
 		writel_relaxed(vop->regsbak[i / 4], vop->regs + i);
@@ -699,8 +686,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 
 	return 0;
 
-err_disable_dclk:
-	clk_disable(vop->dclk);
 err_disable_core:
 	vop_core_clks_disable(vop);
 err_put_pm_runtime:
@@ -767,11 +752,6 @@ static void vop_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	vop->is_enabled = false;
 
-	/*
-	 * vop standby complete, so iommu detach is safe.
-	 */
-	rockchip_drm_dma_detach_device(vop->drm_dev, vop->dev);
-
 	clk_disable(vop->dclk);
 	vop_core_clks_disable(vop);
 	pm_runtime_put(vop->dev);
-- 
2.53.0

