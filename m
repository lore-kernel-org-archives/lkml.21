Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665624;
	b=pQ7ohww9zKR2H7y6Mqa1Ur6d29szq3PUhr+8oX77d1yLBniCZXcu7PILnGJsYqmkQRL0
	 MuIQZ98XAdG3l7uuQ5/TCFxE8WpgEIqr19UtDi5o7xff6o8PgqSUDYqzKiFd7u0JS6uPr
	 oLbkFCoZTMVftg1CdCEpVI0DH2m8Cvbcwn7dRhALrwjUBFPu/2HczJAMxmb//YFimmeVd
	 8K8zvCza1uhOlg5KTzyeiu0CgS77W2QiHuwppMx40EPdarTmyo3Owl3mHXitOySiZ3Ny6
	 EK64zoOlp29jLBobreATwv1W+z6dm0ySkCz01QXmfps3/J3Cni5dk5iDsgp3tq7Ibog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665624;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=+kBPSpnbw2Ve2cLbMTaJV78grfnABneGKpCee2UPmlo=;
	b=ADqZHNRcluArhiAqevjbVL2jgyWiOCP2TvR6+SK8HZssETM7nXLru5jxwZDtUDZwtm9p
	 3xMOgwQqWLrOLP9ym7rFXLsUcBq6fln/OTE7CCYxMOrmdwFW7O+BbG7vO8DQPLauLO3Im
	 lbXMbfWG4HnSPxDxebCOGOVgsECJgRNdqA3ZAqTXIfwV68Gou9YNLCNT61XjF2vkTU9em
	 hmyDP+P1BBkVE0uW/ziBPHJF9RbdrgBFWO2pJlAWoUbVfZJxLMN5db/Xr5PPT4fClPkVn
	 wP9dSy9+QI3ppKUUojfoqzJRbzzaTt/l77tP1tDgB+jDXqyV8aa72FIz+OK5rZlWimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=pkZ2uSKR;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD8C606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD8C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=pkZ2uSKR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665615;
	bh=+kBPSpnbw2Ve2cLbMTaJV78grfnABneGKpCee2UPmlo=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=pkZ2uSKRaCOEN/GM+fH28sVQ02DlcwXer4dGXp3lZ1qEGjvW7QUkqB23DaUsiXQ+J
	 DUOHh7t7YyoW9GoQ+bBjuEw5eiPKq417lPCLpSkXfck8xb8nldAcitS3ZNnpUR/IQJ
	 BrCCCMHRpZ+H/eezpjYyKC0mdH6NFWkkwkJbxDeM=
X-QQ-mid: esmtpgz14t1797665613t85104d22
X-QQ-Originating-IP: WT+0qSWUrINjyRcNnGaGO/IMNVA5yoghTojiW7z1IMQ=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:30 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9703988708329390815
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:19 +0800
Subject: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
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
Message-Id: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Np+AlqyfvJHVa/1JQ07wThn+wtFJPVfWMbeglxRVGXgCC8WscUJ4zHWo
	6bpStY+e/rbXqu05oGHDYNlSliZt+8lPbfzFgslexOlhtkEdUnmziV6gSPfbGcmz4anu9I0
	4F6Ry+kv3ALyvG9iC1tcONlaOSH65UEDIqo5+yaNVwcRUJFzkfURZTGbCJEvKvW0w58yAnp
	ACUvmSBRvr4gFz3Eg2BQyFRdmrS+jk/D8QRSninIvfJ1tZdDCVtNiGbawc9WfYDQOzfGkrj
	/DzPuL4JBBRH43xd1J5FcDXJEM+VQLYpRPcgeuoJWLLm9ymN+vmNkJ0tQQZSD/LKAbVesjQ
	ln6L2EKXwMOWtQpCGNhFEOKgGxW7tqsKi2pmR3cIbJ/v3z03MvXHPAaPbiLjpS4pXIU4Uh0
	loGD1OYpADb8uqAgJcUphVomPtuRQ3PHrMrda1UG+h+FLDI++7AzhssUWEIoRvgUSLjqF3d
	81uYRHKkwoIcXal2ZgljO51ubmsOyhb/nUt5WufY9SeVsKpvYL469TwwaOaT8+mwSEv8hWU
	5YQfm+r8CzznUUwO1OfHYi0Rq+PL+AaiWie4mE4OPjFPj4b8prvqLBoLSmifA2KDxRdSvoi
	uvTH5cgNwcnidTxUoJ6eNuz6vVDIRnbQzb0bVOD1Ce6sgRsWS4ut4nu+UCVn2VtVn/zJvpC
	9CNkXlpzh/rPFebhruhOLlCaASjvz1zfe+X1J3KYoVBs9kGQvM27efcykyL+h7byYRh8N7D
	6nt0o6YSFB5FPELpNkpGAQsJrg26G4NeST1EVnmD8tdys9X0nsxuGG4lZZKfN/+2wrO4PiY
	+QqVq5vYwmbCYnr9FRQPwEtpjLefiqhCsbDNbdVpEvEJTQDw3EKDRrov8Z5AJRb05K7PeKs
	YonHasf7KZHi1z2wApadQLG7fXm2+0zrqdjvQ24XbPwbJkw6MMRaw+/nAaOKCC1farKXgFg
	rgZkTFx5hLEtExiyHgnWl+VJNwln04rCLFlE=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Add a get_dclk_rate() operation so each VOP2 variant can calculate
its dclk rate separately from setup_intf_mux().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
index 1c2d7d97a6c2..a2909896ab28 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
@@ -270,6 +270,8 @@ struct vop2_video_port {
  * implement the proper behaviour of different variants.
  */
 struct vop2_ops {
+	unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep_id,
+				       struct drm_crtc_state *crtc_state);
 	unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int ep_id, u32 polflags);
 	void (*setup_bg_dly)(struct vop2_video_port *vp);
 	void (*setup_overlay)(struct vop2_video_port *vp);
diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
index c44648e1bc0d..d17bfa54b516 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
@@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned long child_clk, unsigned long max
  * DSI: mipi_pixclk <= dclk_out <= dclk_core
  */
 static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int id,
+					 struct drm_crtc_state *crtc_state,
 					 int *dclk_core_div, int *dclk_out_div,
 					 int *if_pixclk_div, int *if_dclk_div)
 {
 	struct vop2 *vop2 = vp->vop2;
-	struct drm_crtc *crtc = &vp->crtc;
-	struct drm_display_mode *adjusted_mode = &crtc->state->adjusted_mode;
-	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc->state);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
 	int output_mode = vcstate->output_mode;
 	unsigned long v_pixclk = adjusted_mode->crtc_clock * 1000LL; /* video timing pixclk */
 	unsigned long dclk_core_rate = v_pixclk >> 2;
@@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop2_video_port *vp, int id, u32
 	unsigned long clock;
 	u32 die, dip, div, vp_clk_div, val;
 
-	clock = rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_div,
-				    &if_pixclk_div, &if_dclk_div);
+	clock = rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_div,
+				    &dclk_out_div, &if_pixclk_div, &if_dclk_div);
 	if (!clock)
 		return 0;
 
@@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_video_port *vp)
 	vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
 }
 
+static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	return crtc_state->adjusted_mode.crtc_clock * 1000LL;
+}
+
+static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
+	int dclk_div;
+
+	if (vcstate->output_mode == ROCKCHIP_OUT_MODE_YUV420 ||
+	    adjusted_mode->crtc_clock > 600000)
+		dclk_div = 2;
+	else
+		dclk_div = 1;
+
+	return adjusted_mode->crtc_clock / dclk_div * 1000LL;
+}
+
+static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, int ep_id,
+					  struct drm_crtc_state *crtc_state)
+{
+	int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
+
+	return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
+				   &dclk_out_div, &if_pixclk_div, &if_dclk_div);
+}
+
 static const struct vop2_ops rk3568_vop_ops = {
+	.get_dclk_rate = rk3568_get_dclk_rate,
 	.setup_intf_mux = rk3568_set_intf_mux,
 	.setup_bg_dly = rk3568_vop2_setup_bg_dly,
 	.setup_overlay = rk3568_vop2_setup_overlay,
 };
 
 static const struct vop2_ops rk3576_vop_ops = {
+	.get_dclk_rate = rk3576_get_dclk_rate,
 	.setup_intf_mux = rk3576_set_intf_mux,
 	.setup_bg_dly = rk3576_vop2_setup_bg_dly,
 	.setup_overlay = rk3576_vop2_setup_overlay,
 };
 
 static const struct vop2_ops rk3588_vop_ops = {
+	.get_dclk_rate = rk3588_get_dclk_rate,
 	.setup_intf_mux = rk3588_set_intf_mux,
 	.setup_bg_dly = rk3568_vop2_setup_bg_dly,
 	.setup_overlay = rk3568_vop2_setup_overlay,

-- 
2.53.0

