Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665629;
	b=J7qBv8dfEIn/Op71R3bt/FuxWLdYYv/EXx3qcpYPfJdTXOYx7yNGgIPVeXWj+Rt9iNLK
	 GZRxE3YyQMPLmt03A2qQlTDq7q1POyb2G8LiLdDBl2SRWQvW/cVxaXT5drPYcv0FPrASr
	 loA6e84F4UGSLYoZPTLkz6rIRJUq7LPQUiboaWTN3nIu4KpMNt3DVuyySkQavrC8Kzy24
	 lI+TWztVUuyRle/Aj2qRcPy7BacYr1tg/GF6z0Q8Pp2b71vI7Bgd4oQE5eK5eBo4h0j49
	 5JUalPbFxLuyJEKqOAKDHJK3CXTMVCJ/yT+RdNbxxeRKU2E9eyavnfZf8HKBftVLHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665629;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=PdkfIY1kMlqwsgLUslO0/HgNiMX14nCHDfnEmmHeoxU=;
	b=h6rL59qnitrpvhA5pJGr84+l4wxuB5LkXWaNPYPnKdLtGpASM+gCPC1i2ZVOsKEKPd9r
	 nldFmxBQt2D0LmyhYMAtqzE+lMGBgiVEK/SHA+oW3tBiuipvSeff2PtmPD11ZbMeP1SrQ
	 ONe+bwLOEfRfy8YqssPalas38loulGBNtDCJsduFZpXJ9J9bLvWPh28EFq4vulI30+aNC
	 5nBTX6nHctQynrsCixM4webd2S4gl4OXFR5H4iM6ofWKcKGWnhk88VHKzJs/0mFX4fRT/
	 rMfUGNOLypWd8RrgdzCfsvF0//Usrc1VMYOHMVa8YdDVIEUmC1xxIrWDCzjZN3XyMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=TTtAIJ11;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B6A606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=TTtAIJ11
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797665619;
	bh=PdkfIY1kMlqwsgLUslO0/HgNiMX14nCHDfnEmmHeoxU=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=TTtAIJ11kh8fdO7dVZJdmQWf+X8gchI9URI4jMg0qviJN+Q+cF/EpTV3fEtFNHwrY
	 CyVIZsSt9OGYlwFE8iJezh5PQjTMGndiTd8dBqfesBb696BQiaiXymHkPUClLJss2w
	 90pS3FFzm4hTUN2gdyLKHEULpXqSgulfEvm6nA4M=
X-QQ-mid: esmtpgz14t1797665618t453c0d11
X-QQ-Originating-IP: GP+j4eBuccTMy91WAn4wUi/rZ0Ky5BEgJltpJdmM+FY=
Received: from [127.0.1.1] ( [61.154.14.86])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 15:33:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 107725859893002837
From: Chaoyi Chen <kernel@airkyi.com>
Date: Sat, 19 Dec 2026 15:33:20 +0800
Subject: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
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
Message-Id: <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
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
X-QQ-XMAILINFO: OXWhkXa0b/rw8kqEAolct1JPksZ4MP3vbOIveg0zx1JZsEPJr1NaaJM7
	Pjs7RAu7x7AbiE/Q0qt4ZkhbiJK4upGpuNUX30+mtmxsLYftdNKB1ZeBBE2YZQNu3FUqrTL
	Gsm2ssC/QNLzmyUhp+vEtAfOt5hWKPIOeoV5tke+q6LIx+V2+8+L+H9Jg0RMuR0yjoFAMwd
	r9KejPwE0lANV06q+XFk3/DtM/Y2mWrAVXphGS+YdpGe/WrhrzVeba5dFx8+QHZc24POJ5+
	PCNKFv0N52pu5+9fP94k1jOXH1mkbFyxTY5xXSY4ytVVOWEL2yd7NT4W/7s4wws51q0d7j5
	JtxS0MD8A1dFFnwjR6iyqUenkZ1vS7KseXzxPXHUxGmaHpEp51Q3Qug/Fb329m3MzQ8+xh5
	X+Q0FSqNu6+sQIE0TjvHxChB5pM+zi4K+MRLkjPjNuelG1OxUkwr+U1jVrl/A44TrS/c1d7
	F6esvZHq4ggmj9U4BF8ATlKXgMuqaQI6wMdCV65zM2H/Wm3TKlZSJqJMdHpkzFjVzRDqrbD
	kCr7xFx165u75r8IYWestitbgUGUMyu7kAhDV3Ip8Hdge2bhiEx+OkMS/cQm6Ed1QqiU2Xx
	8j+zFxISvD7iXP6uUgDvI9odqFGsAd5X48/VP+0yLIO4p350HSKAmzN+h+txC+c2GZpg+zu
	JuELzrzJWKnrRqZOJsXy4JtY9mApTCyEiolPYvDX20Acrm9YnuexMAD+cXpUoj3VRIG+0bZ
	NF8ntHDz1873wivugnLf7bOEI8HODRWkxX4zg6PuWJHH0IcJVU0m/W5MOo1R9unNsEafifg
	V/67n6WCaJV6Qqkvh4KVoRwP2+rX/OaK2am7lX3sxlp3Tum5UpwNSLLhpSMopa867frXHDC
	bjz1VMYQyiGG0MSCaqB/fKji1Dygh/49rKXN/DluSNVxjWlg4TPA3CCNccwO8k3UGRhdXe/
	2hWDruCvRvz8+YKg4KK1VuXD5nYDvXjCdBIK4qL/bTwwPu+mTnkmlMFl8YOvaKxDhi6c=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
into a helper for reuse.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..c7e68981707d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_atomic_commit *state,
 	return rate && rate <= HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
 }
 
+static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
+						   struct drm_crtc *crtc,
+						   struct drm_atomic_commit *state,
+						   struct drm_crtc_state *crtc_state)
+{
+	struct clk *pll_hdmiphy = NULL;
+	struct drm_encoder *encoder;
+
+	drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
+		struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
+
+		if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
+			pll_hdmiphy = vop2->pll_hdmiphy0;
+		else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
+			pll_hdmiphy = vop2->pll_hdmiphy1;
+		else
+			continue;
+
+		if (pll_hdmiphy && !vop2_hdmi_phy_pll_usable(state, encoder))
+			pll_hdmiphy = NULL;
+
+		break;
+	}
+
+	return pll_hdmiphy;
+}
+
 static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
@@ -1972,22 +1999,7 @@ static void vop2_crtc_atomic_enable(struct drm_crtc *crtc,
 	if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {
 		struct clk *pll_hdmiphy = NULL;
 
-		drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
-			struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
-
-			if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
-				pll_hdmiphy = vop2->pll_hdmiphy0;
-			else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
-				pll_hdmiphy = vop2->pll_hdmiphy1;
-			else
-				continue;
-
-			if (pll_hdmiphy && !vop2_hdmi_phy_pll_usable(state, encoder))
-				pll_hdmiphy = NULL;
-
-			break;
-		}
-
+		pll_hdmiphy = vop2_hdmi_phy_get_parent(vop2, crtc, state, crtc_state);
 		if (pll_hdmiphy) {
 			ret = clk_set_parent(vp->dclk, pll_hdmiphy);
 			if (ret < 0)

-- 
2.53.0

