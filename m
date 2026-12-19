Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665634;
	b=k7dixLoXYyt3Y+SPFtA+ho2HVlEeMvNGc+k6srWTCv9667jbpRyrKfPPBhDxym/BLGpf
	 gaOICnWJBEXlV4UUAXYAd/0k+KRmKOc57GOVGWHzeL+H9R0j4G8vD3YNtUEaHbtAXvENW
	 49JYSImdMh0wVDRCFgopZby/0b2R+hhbpnQu9SPv5c0biv5OsgKX+zRcs4DNKmK4XQ0Nz
	 0XEX3EuSD2Cnp66BwAgyfy1EL4/hw3TCdjvaK1V4MlylWAVyo409Gi+FseyEhEhKjuEyu
	 OjhAvB/U5olt1oWIjo6I0+sZV1VEm4wllk4KD21XmWUnGjRNFNyWQvX2bjQ5QOjHYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665634;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=uI3wKwqQkTtpgDKPqsK8Wj8gIJsnq7k/OV/KKZHFQRw=;
	b=i9Z23mkFmHUcXWsNubJWNe9z4AarxL6BM0UQS1RXycARmtuXZMX0lVfxncr6exqPgWR6
	 9kEF2ZxjupHRrBmeH3/PXxJq0OcQhH3+ER3clCjl2B1qFLilZSB8sIij8amzb9jS6GEGU
	 yLYp0TT3RkYxjlcwAIzq2YpqHmGOHZs7PNAEkIX73R5Ncx3ZpycWPMCIeTykZS5gsrxnz
	 FzefDqQQvb2AcC32JfbGEn8ltVfC8q9+qgGkmVsHE7WXKB9FtNlNCJnK3mW+jmdKR5kqM
	 7LSeZi/RYvQE+L0C2eEtWrywZtfQ+XC/hCef/1mFmJSgeGBGUHTQhvEZAGZmz9T5mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=LgIDKber;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45904606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45904606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=LgIDKber
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665623;
	bh=uI3wKwqQkTtpgDKPqsK8Wj8gIJsnq7k/OV/KKZHFQRw=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=LgIDKber0v2qayEIOo4LXRN+mPKJ66NdZ1RPzQSz9yh/TNXzfTsSf3hzrvDs0+haO
	 Q6JSWuHWXozENe4ks+Bcsvh8ow69mn/ZfN6qlwzFcYRjEQae1y8bbv5pNX3oOLNARP
	 GTxuI1CmEOZAut+oDhDnZJuswvrrSM8nwR8DMvDs=
X-QQ-mid: esmtpgz14t1797665622td214f0a8
X-QQ-Originating-IP: kyXoeUgfJBrOSjmpWZuw1BR0TVBGEAOgWkDCRC02Aqs=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3758991930617527627
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:21 +0800
Subject: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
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
Message-Id: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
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
X-QQ-XMAILINFO: NTwBb5DfyJ4Q1vYT71J68nD+vV8UDGcCcatwg1dg60KjtNqA35RuC3bP
	b2kWdCFHfeiV1+DqBnjKokI/RViyOfWgsEUNuHhp7j0f62fDi8PLMCOinz/f4bz0w6V/gpP
	jwquNH275mahl8ZXowUq1/KJythg1HtW1B6HbSemFHrd6oVvXSa1+9AMnQ5W2ZCC/QT2OPr
	qh0rRmiUagTBmo+UOaCDVZ301l+s2/X4XYS/kZzykNZ/z5t/scngjqIxeDmo8NJdoAA24UR
	J1TwCZUDcfSj44kERocRccQR53BUwqIndR9KFa8wx3wj3XBt/VTRSN/tzmkUPurA/uIqKgb
	vpzLqEjjdkJFRa7aHfXyXtw6LaqXyqUOk/L27hPvoRsORtS1VdMvaU48UehY29drs9u4qXd
	4HoLq4sLk+J8LXhMaEyhfVoELAZzTxXD0HK+slGpABW6ANTIZkxOMFDHTbnjUzoWjB/1VD3
	NlB2b8Si0NxVpoAIia1bwInp8DffeyK0aes9apvW6IlbaLYrOmkL4UGrpUB2hkmqmjYHb3o
	gL5FlFB3nvHWhjnuRUJz2e8yCvikabN2KARCk29XOon9N7pLJFNf2IpkCktyWZNDJphGLC5
	HtC3LcNE0cuKAM7cOuPmxIoYw7L5AXVrpACk6KQAFXLbd6CPmCZUp2LUktRwi5NM5gskRFQ
	kjlQSzgZVmaioFTNw2oLSzwRdxW+9Wk4aocwfp0fZgM5eFqO+bcOF464LoUe7DCcGEjUwg/
	1L63/sCvlvjhIlJ7xcyCFOzhCjj2zE2KpUaBLu7MU8P5sooLEK/LvmK4+iKBXnYxKdeUfF4
	UW0lUyQqq04oHz2Iq3pii/Ocuz3VO0Rq8B1XqmWJUsWElR/BLgRScq6tLo9thb8KBXzgthI
	Ph8USWAe6nLZMWVtYvmCTmVOp5NMBTkLw4s3cN0KUBnP0ZP/XsrQzxb94Kxf4en78Ibdjjr
	s/r5fOdtSyoaALjBpagakVvPiQ2tlsZIuFdvdtRSldQ6GSr3jEXLUXk1/g5uSiFlAkfRSze
	0CCxr790PgZcltdg9fYfwkXEGSkxU=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

HDMI and DP generally require an accurate pixel clock, otherwise it
may cause display glitches.

Let's check it in vop2_crtc_atomic_check().

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Changes in v2:
- Relax the frequency tolerance to 0.5%(Alexey).
- Try to get real frequency of dclk(sashiko).
- Use drm_dbg() instead of drm_warn()(sashiko).
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index c7e68981707d..75389b190af5 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop2_video_port *vp,
 	return 0;
 }
 
+static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
+				       struct drm_crtc *crtc,
+				       struct drm_atomic_commit *state,
+				       struct drm_crtc_state *crtc_state)
+{
+	struct vop2 *vop2 = vp->vop2;
+	struct rockchip_crtc_state *vcstate = to_rockchip_crtc_state(crtc_state);
+	struct drm_encoder *encoder;
+	long request_rate = 0, round_rate;
+
+	if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_state))
+		return 0;
+
+	if (vcstate->output_type != DRM_MODE_CONNECTOR_HDMIA &&
+	    vcstate->output_type != DRM_MODE_CONNECTOR_DisplayPort)
+		return 0;
+
+	/*
+	 * When the HDMI PLL is available, we assumed that any frequencies can be obtained.
+	 * Otherwise, use the system CRU and check if the frequency is available.
+	 */
+	if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {
+		struct clk *pll_hdmiphy;
+
+		pll_hdmiphy = vop2_hdmi_phy_get_parent(vop2, crtc, state, crtc_state);
+		if (pll_hdmiphy)
+			return 0;
+	}
+
+	drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
+		struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
+
+		request_rate = vop2->ops->get_dclk_rate(vp, rkencoder->crtc_endpoint_id,
+							crtc_state);
+	}
+
+	if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
+		request_rate *= 2;
+
+	if (!request_rate)
+		return -EINVAL;
+
+	round_rate = clk_round_rate(vp->dclk, request_rate);
+	if (round_rate < 0)
+		return -EINVAL;
+	if (abs(round_rate - request_rate) > request_rate / 200) {
+		drm_dbg(vp->vop2->drm,
+			"round rate %ld differs from request rate %ld by more than 0.5%%\n",
+			round_rate, request_rate);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 				  struct drm_atomic_commit *state)
 {
@@ -2074,6 +2129,10 @@ static int vop2_crtc_atomic_check(struct drm_crtc *crtc,
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 	int ret;
 
+	ret = vop2_crtc_atomic_check_dclk(vp, crtc, state, crtc_state);
+	if (ret)
+		return ret;
+
 	ret = vop2_crtc_atomic_check_gamma(vp, crtc, state, crtc_state);
 	if (ret)
 		return ret;

-- 
2.53.0

