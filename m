Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120886;
	b=jdLkfRFFAMgVR+CCqJwDLyOLkW6hV53WuF+pktruNssWLGqQkaZUKw1dGI9N5hOw/fg+
	 4Ned/z51xg2VAGjnVE1qfL+psSf91Bv9uurGxg5UA0ZwUcEeONGzRNo6OaCWWq4w8UpZf
	 uMHJGi05zECaeu+EudR4mKpau/uy7MWpKmsXTIQkHL7J/SiB3UzA7C/H4+yXJlRGTAX/+
	 VFrNWR8xH8QXpkG0Qjkjfp/YTaEeQjdUA8oMufX3C+FdmcyXQZ7QAmp3MCG95WubcW3GJ
	 Bbcwsy21wwYTbKtOuN7Rg6+gPLqG3aPOXGZ8KYYHyWvK8jqI+d7v0EzxehCcWy3Beig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jUDoOccod5ajTedt0BJNrig1J+dKGvW3QnF7gaKL7sA=;
	b=3j1D5AUhk6Z5TKvBD2p/hCn3mAOK20snPplE19b86NP21dudFabLM/VdVbGmS0CjTx/u
	 o8xd5QT44ZQUneVNburprHONeN1oyWe6nw32LpaK59M+7lky8300OL3B84zerlOCxbLTx
	 XGMhPZc1sHf8YHgoTz9leyVJA60VPmhGVD4U7AUc9R4NQ4obQPhpMasz+MWZWCWYk37VH
	 M9E+upyAJPYbAZvt1M/e0SeuGUJ3e8FPQo1bKiRptkYHZEMOPl08DDBTG8su02Eqhwjdb
	 morHbfCXc/H+IL5JzMV+T4XELq5tOkdVRY4yiAAKbhe54wmY5trBc6zCHk9jKY5OWoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaTJTlFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87289606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaTJTlFo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120886;
	b=pCdUU+vy3f4BEws1zT8lpgIGHLGs0qJ4SG1N8LqytfIuKgvc0SMJeyTYYPz/t5KauiQM
	 /wg+iwxxDRLUUDFUD8H0ybjitaBs/19nN7KWO3+z9JZZCKCBd975Mx4RZIIaTSI5Tcui6
	 OHdoW2Ox85S4Y952ZVCVF7glv95nFoqm10UQdLrsC9DxP1PIQj7JkBBu6BIwYcU7bUJ95
	 7vcrpRVvia5PXOxxT3wWTyz8k2VaXlyWAmX3QiGjcfMOO1eVBrbGy6Qo0fhMM6vbzbOZo
	 U7g42j7xBGfVRH/nE8HsD/YRGJejoDWx1cxtI42R6QCAOkt9YpkIbLxS6Ka03EFg/Zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jUDoOccod5ajTedt0BJNrig1J+dKGvW3QnF7gaKL7sA=;
	b=yk57unG2CwtWwQ9++/vYk54SL5pbs3cQPxPdPLqgbuP+U5BZNSUZICF4grkyWiP8Jjte
	 4dmGATBw+tnF1JPGQT2x9opvRZxnMlZyVU4K6eOhgnnUFBTlt+wz7zPla3PHV53vdJH6q
	 xw/ADud6sKskAH2lZVu/SPGOdJzhNO2mYR4QEk3QHW7PuBRgiP+MACh8qY6Ob3ezUurZC
	 O+SuRNFxY7vDCgzI6AdzedHkjfohd2xmrBds0fRhsF1JPlkceRJwXyhJudtv15UVTONdj
	 q2mr3BttWkndQnEAzlfV4OSBAiSMEDZ2Jq++RxPVFlPqM9PKuA8EOmCTmyHksq4aMbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A61F61F000C1;
	Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120886;
	bh=jUDoOccod5ajTedt0BJNrig1J+dKGvW3QnF7gaKL7sA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kaTJTlFoHe1LeMqDSw0XJQOpF0J3PWoABEBKTxlNkmk3chq+aBY6ITfVQezr+Tkkd
	 Yos6ftNnERdY7Bbpl37fqyFwlwEzxsdC+eRfcMCHXgYPmi7LUvdnH3Os8hYrFKz3xu
	 dfHO4Fck6hAp4GyFWx2/qLupw6kSnCpxLbmgupGP2l0mn7QX6CqBHPOZtekAInUruV
	 UWyIzD6TTKLu5ndg2Ziy/5xCfcNLFIlcLe5aSR8uzNQWPT5sKTfDuIu3uGr/op4v0A
	 bQBp+5e44hdwkZFqtBiCHOMVaII5KU5GqBZYWjUsUliEpfxMPxlgy4StHQ7Ola+Uun
	 DO3DTg67fDd1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 333174ED12;
	Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:28:05 +0000
Subject: [PATCH v2 1/2] drm/rockchip: vop2: Clean up after a failed
 vop2_create_crtcs()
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
Message-Id: <20261201-vop2-axi-primary-v2-1-e111a8c05883@gmail.com>
References: <20261201-vop2-axi-primary-v2-0-e111a8c05883@gmail.com>
In-Reply-To: <20261201-vop2-axi-primary-v2-0-e111a8c05883@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120884; l=2804;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=mwwzs75YdJIIe/ve/2jMbztqpWsX3k9QKpNuKtbblSc=;
 b=SRfay5thgNeiuSjvlgB54eCNkopeFdo5RS90ZPHc1Ki1rIA37slicwXhRTL84+VPbCyRBugt1
 LoRhFLNg4S5DZbfQ51NiFlVmprWvHvvrs9nGDtdVabo2+kc+VRUXkcL
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

vop2_create_crtcs() returns errors without dropping the port nodes or
the planes and CRTCs it registered. component_bind() then frees struct
vop2 and rockchip_drm_bind() unwinds through drm_mode_config_cleanup()
on the freed planes and CRTCs. The RK3576 interrupt setup after it does
the same.

Call vop2_destroy_crtcs() on these errors and drop every port node
there, not only those of initialised CRTCs.

Fixes: 604be85547ce ("drm/rockchip: Add VOP2 driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-226823@kernel.org/
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52b..bbe86aecf9039 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2757,18 +2757,20 @@ static void vop2_destroy_crtcs(struct vop2 *vop2)
 	struct list_head *plane_list = &drm->mode_config.plane_list;
 	struct drm_crtc *crtc, *tmpc;
 	struct drm_plane *plane, *tmpp;
+	int i;
 
 	list_for_each_entry_safe(plane, tmpp, plane_list, head)
 		drm_plane_cleanup(plane);
 
+	for (i = 0; i < vop2->data->nr_vps; i++)
+		of_node_put(vop2->vps[i].crtc.port);
+
 	/*
 	 * Destroy CRTC after vop2_plane_destroy() since vop2_disable_plane()
 	 * references the CRTC.
 	 */
-	list_for_each_entry_safe(crtc, tmpc, crtc_list, head) {
-		of_node_put(crtc->port);
+	list_for_each_entry_safe(crtc, tmpc, crtc_list, head)
 		drm_crtc_cleanup(crtc);
-	}
 }
 
 static int vop2_find_rgb_encoder(struct vop2 *vop2)
@@ -3000,7 +3002,7 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 
 	ret = vop2_create_crtcs(vop2);
 	if (ret)
-		return ret;
+		goto err_crtcs;
 
 	if (vop2->version >= VOP_VERSION_RK3576) {
 		struct drm_crtc *crtc;
@@ -3010,13 +3012,17 @@ static int vop2_bind(struct device *dev, struct device *master, void *data)
 			int vp_irq;
 			const char *irq_name = devm_kasprintf(dev, GFP_KERNEL, "vp%d", vp->id);
 
-			if (!irq_name)
-				return -ENOMEM;
+			if (!irq_name) {
+				ret = -ENOMEM;
+				goto err_crtcs;
+			}
 
 			vp_irq = platform_get_irq_byname(pdev, irq_name);
-			if (vp_irq < 0)
-				return dev_err_probe(drm->dev, vp_irq,
-						     "cannot find irq for vop2 vp%d\n", vp->id);
+			if (vp_irq < 0) {
+				ret = dev_err_probe(drm->dev, vp_irq,
+						    "cannot find irq for vop2 vp%d\n", vp->id);
+				goto err_crtcs;
+			}
 
 			ret = devm_request_irq(dev, vp_irq, rk3576_vp_isr, IRQF_SHARED, irq_name,
 					       vp);

-- 
2.55.0


