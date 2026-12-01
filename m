Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120886;
	b=VVKLDyPA7w8w+jec5MO9Xh9L3biKZY0syi3qpQ6o/+Tz1Ldywb2KjG5AaW3MDKKa+5R8
	 95tXx3/+othv1wnt8vmoqFraQjmqixIZxSsOFRCwZA//QW+021I8Yaf3feBwtlvZjMHlG
	 Ku5vsiC1nsif1jOh/UeprlUaGGLgzLEpom6OG7fqG6uiIt6zFHQSzCDs9bVuJdf/8VpJp
	 Frvlp23J1LDj/suXkgD5uOdrOcppdS1rwXfNfF6ExHzHfdR8dYLd1JlA9NyVnhzLe6bwp
	 mEWBDEzvx4bXkulcQz+JGi1MkfeF0efOR/LnpzVZV7NWJDIYu0P7A0qV0Gg3xWQhCjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6cLkmBL3Hhnfx7r5kG5Y/lAoAZ4NdR+cRHV+8TgW6vQ=;
	b=ROLiKmqhRLcdPJtrPypuAZhMyzbKe6Cw/Gy0lPnKPxyAXFQPUynStFxaXeSTNKGP5SJZ
	 /7Cov/CzD0pzL2EI4av71Wr6D8YB2ER+VO2aLlDs/ADUUyWrf9SApzfhovbdXAsTWCdzi
	 0btsKLqXMmSRu4j4HbdSAFBjiClDeNlpmY3j2TnZCQhz6dw9EBiMRyZK1vK9FhYsAXs/p
	 rLlC/5rFqlTbjBH9UccgznzvY9obf+vfNiA8TfyY0kOIzZs5bQz8LHUcrsBWKx4+fX3l9
	 0qd7hTmCi8SaEgAQVzPhDDn3IPuvuXmeTGJI2TiYzLVdRHa9iIe7rWyC1BhUJGskQKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn8XxSY2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0F1606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn8XxSY2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120886;
	b=ZsxAKUwPcUKlTSnj2EPko0bS3oW0oZyCKEUYMDixEMzNTCokLmnsUNVMm+LmG5abwXIa
	 3Yb/d6e+z3iscxxd0QE2j3idn3xDjpcSjwlBFXntUiAp2bW61V5WJ7wh1jO8/qYY84Q0h
	 fuZ74r9o/7AyjWbK9/mJdVDIqce0zq9IQmt3N4JTOVnc75oH5Tl2IhWSKV+eDoi3MjxDX
	 R7JxhMt0BdwPC+zaR30ZjS3DzYDBzfbTife8f/YeWaxJqsmQ2WB9ae0BLvtICOol+0XFv
	 Rs/MACE1onKAEwew9/V/XPYsThyKnMvy4fbsG2LmLSMCjwjSAr7e+RPS+GkUhL+pyJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6cLkmBL3Hhnfx7r5kG5Y/lAoAZ4NdR+cRHV+8TgW6vQ=;
	b=0XLbU3ZLmZhuy62XkU+M1AWWbbm+EOpZfodmxH1FTaR49pXlko1Vc4JsZh6a0B2c6dYt
	 ERloEaSMxQGpmD6VP+KHLHxHAOPOFFvin+sKQ3V20cHS2B+kmnsjr8sNxWPyE761h4BqJ
	 MYYiNQMyz63DQrXAww0yU6ED/+KsycvsevUl3Kv/ymF3614y0Kf1t+1kYzTJyAzAB4zcs
	 JMIc5vG/utN25vI8Yv2/zBC8vtc8dQZEhCucs3a5mohiOQT6gkFj5as89DR6NvZjKBERP
	 d19ApEhFJ0+7oAvQs7HEnNDJiGVybq8bXktqkNTZoIs1P9E976d3yX7NOpvsgrzuKIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C95441F00897;
	Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120886;
	bh=6cLkmBL3Hhnfx7r5kG5Y/lAoAZ4NdR+cRHV+8TgW6vQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kn8XxSY2znYpNgyre9OcInup6FtFAoDrhRjd6M/fQszl1C5cKSCtxpnqdhSeqXeDg
	 BFEmft/2Zy60BYP+PC8Xiv9oF4jrPlzrPbdoQdhj9qLO4McsvyV/E2BTGCc0gpdcqA
	 Ud+p7mxOZQqWkE5pSrUsmhFYZOt4sGJZJ6VxR/mNv7ubkorivyv/ypS2b3tnw8bA78
	 U3YebtotV+0L6LvrdwiAsHYdkv/KFmZIYkObJzb3O3zcDgWpsTab2K9P+Vw87o80F0
	 w4+tcktzXZszGvrBuLYcWpF5EBgNrrzdPQmjsUn5jStAVGLBl0/nbbtqzSmjVtMsMI
	 P8ubT+fGNTr+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56B5D4ED14;
	Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:28:06 +0000
Subject: [PATCH v2 2/2] drm/rockchip: vop2: Give each RK3588 video port its
 own cluster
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
Message-Id: <20261201-vop2-axi-primary-v2-2-e111a8c05883@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120884; l=3842;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=hekmvFj47LCwS9rbrlmmO7THAAXaKLtbKlGZRb2aNuk=;
 b=nuPVxb8V6ClN/GkuvsvwCHBXDNIVyv8I99VlpWomzYAngkGFY23jVYV4ZMzzaA3EvBd1ZyzG3
 KEVtpyXvQelD/vRa5CR+ByJ1qtS57P/vxymw9zCEGsWizxwV8mxGK0v
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Damon Ding asked for POST_BUF_EMPTY to be fixed in the layer setup. On
RK3588 Cluster0/1 fetch through AXI0 and Cluster2/3 through AXI1. Each
video port takes the first free primary window, so VP0 and VP2 get
Cluster0 and Cluster1, both on AXI0. A 4K120 and a 4K60 XR24 primary
need about 6 GB/s there, one port delivers about 4.5 GB/s, and VP0
underflows in every frame. aclk_vop at 750 or 850 MHz is the same.

On RK3588 give VP N Cluster N as primary plane. Boards that skip a lower
video port get a different primary: without VP1, VP2 gets Cluster2
instead of Cluster1. VP0 and VP1 still share AXI0, and overlay planes
can still go on any video port. RK3568 and RK3576 are unchanged.

A skipped cluster would default below VP2's primary, so give primary
planes the lowest default zpos.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index bbe86aecf9039..4d054c41baca1 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2526,7 +2526,7 @@ static irqreturn_t vop2_isr(int irq, void *data)
 }
 
 static int vop2_plane_init(struct vop2 *vop2, struct vop2_win *win,
-			   unsigned long possible_crtcs)
+			   unsigned long possible_crtcs, unsigned int zpos)
 {
 	const struct vop2_win_data *win_data = win->data;
 	unsigned int blend_caps = BIT(DRM_MODE_BLEND_PIXEL_NONE) |
@@ -2552,7 +2552,7 @@ static int vop2_plane_init(struct vop2 *vop2, struct vop2_win *win,
 						   win->data->supported_rotations);
 	drm_plane_create_alpha_property(&win->base);
 	drm_plane_create_blend_mode_property(&win->base, blend_caps);
-	drm_plane_create_zpos_property(&win->base, win->win_id, 0,
+	drm_plane_create_zpos_property(&win->base, zpos, 0,
 				       vop2->registered_num_wins - 1);
 
 	return 0;
@@ -2583,6 +2583,11 @@ static bool vop2_is_mirror_win(struct vop2_win *win)
 	}
 }
 
+static const u8 rk3588_vp_primary[] = {
+	ROCKCHIP_VOP2_CLUSTER0, ROCKCHIP_VOP2_CLUSTER1,
+	ROCKCHIP_VOP2_CLUSTER2, ROCKCHIP_VOP2_CLUSTER3,
+};
+
 static int vop2_create_crtcs(struct vop2 *vop2)
 {
 	const struct vop2_data *vop2_data = vop2->data;
@@ -2594,6 +2599,7 @@ static int vop2_create_crtcs(struct vop2 *vop2)
 	struct vop2_win *win;
 	u32 possible_crtcs;
 	int i, j, nvp, nvps = 0;
+	unsigned int zpos;
 	int ret;
 
 	for (i = 0; i < vop2_data->nr_vps; i++) {
@@ -2655,13 +2661,17 @@ static int vop2_create_crtcs(struct vop2 *vop2)
 			if (!(win->data->possible_vp_mask & BIT(vp->id)))
 				continue;
 
+			if (vop2->version == VOP_VERSION_RK3588 &&
+			    win->data->phys_id != rk3588_vp_primary[vp->id])
+				continue;
+
 			if (vop2_is_mirror_win(win))
 				continue;
 
 			if (win->type == DRM_PLANE_TYPE_PRIMARY) {
 				possible_crtcs = BIT(nvp);
 				vp->primary_plane = win;
-				ret = vop2_plane_init(vop2, win, possible_crtcs);
+				ret = vop2_plane_init(vop2, win, possible_crtcs, nvp);
 				if (ret)
 					return dev_err_probe(drm->dev, ret,
 							     "failed to init primary plane %s\n",
@@ -2677,6 +2687,7 @@ static int vop2_create_crtcs(struct vop2 *vop2)
 	}
 
 	/* Register all unused window as overlay plane */
+	zpos = nvp;
 	for (i = 0; i < vop2->registered_num_wins; i++) {
 		win = &vop2->win[i];
 
@@ -2702,7 +2713,7 @@ static int vop2_create_crtcs(struct vop2 *vop2)
 			nvp++;
 		}
 
-		ret = vop2_plane_init(vop2, win, possible_crtcs);
+		ret = vop2_plane_init(vop2, win, possible_crtcs, zpos++);
 		if (ret)
 			return dev_err_probe(drm->dev, ret, "failed to init overlay plane %s\n",
 					     win->data->name);

-- 
2.55.0


