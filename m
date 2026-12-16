Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415332;
	b=aELYfu+ZSiXMabvfEQngJuJk9CXOK7OJp3lH3lBVwwzTCpi4MEDM/juTQVLRv0uvMi7w
	 Y263M1PjjakLw4fa8OfiLGglCBVU59/3duUCrztHrRYh9a2X+dQ+rzbf6ExZ+L+bHILwF
	 IMcV7lEjN+VBHtagraQqezXvwJ4uSdEjy9ERklKaX5KRPxKxJvhMaP+AaJzubF0JuUFl8
	 XtQTcokc06c2/+417ewSNGj6bjkULZgm3cxPVvdj8uBWb6HxXTytBSa0ty5xRWtaScNJd
	 AQR698GOnLrjI6AwT4OJJ6HMfnYsCDGN/1QJT2gSY5fkqeyvzpvVHNlJLVeS09o6qhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415332;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=NBYenWHYHsZwLdzYuanrk2tMkjgcJoTVrZwqemEISzE=;
	b=GZd6K+isvmRfpZl9cC4iOViPkxW6GeWmEKv0/DzkhmPDzbRYRAD9CiYHK5QCaiGXAno5
	 85P98g25JwYdfjbHFdvHPkENvGoXMB37Z84HpgoGPMi3QNKm54dHYZPkfAftNO9TQFYSc
	 9VvQELsTUXbYMGZDnn9NS6XdJC83/1D1xYs9fy6Puol5UxkV1bAyKs/qn6ZylCmWGYzG0
	 Py/mFr6+mAKF6w4w/CQbz4btftygTT0HOsL4rnl3eyaJmXohEtn4tsga9dSj+WkO1ZSXG
	 Xw1oP21wap9DBCGMNA3aKkov7iQnV+d8oa6grGs2d9RGph3+tTHq5rlOm8UWUKK2AnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=gwbutT0Z;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AE0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=gwbutT0Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797415200;
	bh=NBYenWHYHsZwLdzYuanrk2tMkjgcJoTVrZwqemEISzE=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=gwbutT0ZosJ/Dc/pxdIKAopcJCW5LP2C2uEdHzdsPQtn9an11Et1eLx1w2AmYRCna
	 4bhLr5duLzsf+E5nYbameWE51v3rdVG9UtUDILzGnMrnk89xmeDbi7G4Zdo5IYUXrL
	 A9TSPVaB8WJ8t31xPC9yQcB6JoZBXXpWisB2yTtA=
X-QQ-mid: esmtpsz11t1797415198t364a4b63
X-QQ-Originating-IP: EXyJrtVpKrCRVsYh+95yEYkQhkjFHSbnO1cvxn+novQ=
Received: from [127.0.1.1] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 16 Dec 2026 17:59:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2416611850065881258
From: Chaoyi Chen <kernel@airkyi.com>
Date: Wed, 16 Dec 2026 17:59:55 +0800
Subject: [PATCH] drm/rockchip: vop2: Fix gamma LUT update on rk3576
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
Message-Id: <20261216-rk3576-gamma-v1-1-79504fa23ac5@rock-chips.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3aJsY1NzM930xNzcRF1jA3PTZAtjwyRjQ0sloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loA3kjzaXAAAAA=
X-Change-ID: 20261216-rk3576-gamma-3075c831b319
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MMnP0fEUKo/hf9P41wr8EK/Dj2qZa8TWsX0iQGHlWyEVM7oEzopiQJpw
	TzJWyDQvcCHycnbOut4feNtaBZZ88sAjzv687uO5oS5SqoQuAey7iIdaE6erCcFudoVXy4X
	Zc7m6FYFwKbLztPlyBA3v0JuxEDPBwWbuePMKt6oKyvbmtUUjrOdG0s5DKJRBxfMybwrNci
	Z2Tgwo0Ywj5dFruvgZy3fEG3irTyWIbvsMoVBxT2t5f9UcukASf27LLHuXlk2I7GcQ6JRDQ
	UsRpPCYH5ioDF3XSp/sKF54I0XmGogTUCtHm+4BKa1K+sjTdjKCYklR83zp0z+N2Nu50EiO
	KictYw9jV2erLNBkfs6egHQIIdej74QmEdN60p34wYGt2yGONE6olAVSBsHXI0e4014uwi9
	bAdaIKBzhw2f/tOW2hY0dx5vglch+vVYjWdxbfJe6tV6Q9PVMEYrrhMbUAt9yG6ACQL6kQU
	CRLMXWf2oWNCbGqvqgBGVJKVbK5Ed5WHylM0StLVW2S+ZM4+uZd7MOuRjGZKA/Kb6HBBRx0
	NaPvxVzlmyyX6Ydb4w5wMKSIlkXBfkb4dIimchaBXYAeYKwkMfx4Z74hEp24LVIK1sB6SPR
	11/W1D1fUBRfCQIKTJdeL/d0yxieOE9KfbgH0rV1ymwZlZYDIMB+LNMZVo15R5g9vNR5zqW
	oMJfnMJJtQTOJtf2xg+hxbIGv9MHSBMZYLph7u8DhMdUm9JIK4fqIlmpduNa80JrTnrM5GM
	3jFJTv7L1rFSTXwqQ7eHITa5sxQWQDf/IHjhmDd+CnrAFxSRF9gNLvnIC5Lcftvbuz+61S4
	giqG9CBA9r+BuqeB7+9VtMzRRmXJLrhCB8am1H0+5vh8eHxfcIvf13yVjKoS6WgH7qc+mYX
	5vEDzZ9wrO8cmDCILtrKAMpJ113jKnVSudlcy4XH8oXXUajmYbSLVB+lCiybQMdn4d3Aeq+
	obtntMidk2rjsC10e3PkIKM29EysMdParQQFICkdZcM7TiYbbg3bkJpyO
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

On rk3576, LUT_PORT_SEL register has a write mask, so we need to set
it at the same time when writing.

Fixes: 944757a4cba6 ("drm/rockchip: vop2: Add support for rk3576")
Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
It seems KDE Plasma likes to use an Identity LUT on my machine,
which would cause incorrect color output before this patch.

Sorry I didn't catch this earlier.
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..704537aa9d24 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -1615,8 +1615,12 @@ static void vop2_crtc_atomic_set_gamma_seamless(struct vop2 *vop2,
 						struct vop2_video_port *vp,
 						struct drm_crtc *crtc)
 {
-	vop2_writel(vop2, RK3568_LUT_PORT_SEL,
-		    FIELD_PREP(RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL, vp->id));
+	u32 sel = FIELD_PREP(RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL, vp->id);
+
+	if (vop2->version == VOP_VERSION_RK3576)
+		sel |= RK3588_LUT_PORT_SEL__GAMMA_AHB_WRITE_SEL << 16;
+
+	vop2_writel(vop2, RK3568_LUT_PORT_SEL, sel);
 	vop2_vp_dsp_lut_enable(vp);
 	vop2_crtc_write_gamma_lut(vop2, crtc);
 	vop2_vp_dsp_lut_update_enable(vp);

---
base-commit: a9083f011185065cf8a5118ee16750175cf130a3
change-id: 20261216-rk3576-gamma-3075c831b319

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>

