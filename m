Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120714;
	b=1lIYnXSWtd1+ZNUT7ZLuMliEg+cM0oNXEGtNUnvoH53kwLxTet8f5azHyUTGwwN+ua8Z
	 PiQopGolcw/0CDx7g+F5dMphIhn0ki+uIAGHILph+HQNTjXAn/TGYi9ufC2DpfYB2o3VP
	 2gA99nU9ZkVsLxc5HDfEr9vTuBusN8T3mMxSlfSzhLeJaXAOLECd997FTJRreSD4XHodY
	 KqlRQBKrahDL4YMJcZqtsiS8CxYC6nKz0l1bMSycwheGOTzskHgivZ/99/mO/Hzx65LEh
	 EgIvEuw8imHFE2aAA9BQQEFb3PhhLFPdNVnyNDyyF5Xg1xRWkYVwD00VChGqjAjYSVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120714;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TW4FnCOoQTtjvzrgHMNi5Il5QFNx48mZdjlUAicsxRc=;
	b=iYwiMw07sX8kkTRdSjDn0pxmhnnDD+masJyuHeGZL5tc617WSD1h+balzjF8ggu8Wcr5
	 vgk1WFdyMFXyLyHvdzklHCl+9/Agq2tDW2dqLwDAXNUn1hj9DbRCa3Z54z0EKkcrxg09g
	 8T2fgYpu6EOGho4BZ5p2BQCwq6W8q9g18+4lL3a62UyeQR7aE40r98YHXgs8F/YjuqXcC
	 IXrM2Lxz/5f+2MtXiH1gPRXQOZxm3Ru3qsb+4VBl/eexyVSS7eLJgdIYYMzffcBeBaAb7
	 5UG7YCPnmJp85+NJCkw2uERekpTg12O1A3YORXdNnv6rHi6Ji2+tmk0JTr8reVsEcIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmfDTRDs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC86F606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmfDTRDs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120714;
	b=cANd2nYsNAHB2MPwpC+qC4gQcUQVIsCxxaiX6VCKjeQqn77gFL2K2L+tTl1Roy1bZkol
	 khSP/0N5oqvr0SGmkH2pzF14jHlUUhJWcF7pLgS6eDNvhtxEk216NDHn5lhoCRWLF0sic
	 wEVrmbEjxsQIz7SwxYl5xUwWXu8XN4DO3jvt7fR2E06r5bbnz2DyGV3l8RIMKXGwcLIsW
	 qV1ktyKmyWJwAOuSVTnBU10T7aQwnYk7J8kKf2lBYMpok2hdrcGCVif313S43z+RXvozD
	 gD8D7bLoLtIJkYSE6TbR8HxFdEu8dPv5VkbFug9GPQUrD8GLVeS4sVwmbvtZtTdyQgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120714;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TW4FnCOoQTtjvzrgHMNi5Il5QFNx48mZdjlUAicsxRc=;
	b=wDeeQkhjR4Fk0OzPZisKnrPWQyAqjO47+N//gOoBEpDUj8uiHthS/vfs4sly1qyg2NTB
	 Nc2EoshTC4F1Mvs7BkfE3qL3EidTbSL/RbYbPOXhCaN/pHK6slVJrITvQ7AArxeXlwOFm
	 a02hP2DIW8c6rnd/yhYyrn403lPHG6UtW3m93G/yEW5bfAaXJqvTQwRdr3Qt97Vf3E4HY
	 h7o2J3VUsHMcnjEdTGtc5zm1dzK5tQlzxby34gRqo4QktFoIkpUsXMTvBLNeBRfs/9g6o
	 pty/jVnVRhTvbIzY4DtHCjRXGo7IsNRBQRuenfc/fsooBO3675lPHZoTvvUqyF8glmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9D591F00898;
	Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120714;
	bh=TW4FnCOoQTtjvzrgHMNi5Il5QFNx48mZdjlUAicsxRc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EmfDTRDsjuDy3yYnO0Ce8acmZsnjWqR2ik0zIYVii2Bil45eWSJewPlAE3hfOJ+Ko
	 nRssq5ZKwX1FkgOtAqIXdv3RGChC0ZT795hlBWz7/V77BOFdTn+KTLotwdWxHBxN0W
	 HzAGJoWWdLg+A7A3o+jbD58/fIlf9AxZVdLMBAk6wK+SmTpB9kfWehIQvDyfXlrs6q
	 ig0N2QsFtNyyoGprzlIuFg5h5Jec46aM0x74wslUzxyId1O765gx74WjWK9lxercNB
	 6zl7fteje744JRxF246xmergli59kexPBQJq+odZ+E9WkBGfwnNzWUJZ9wA76RQTXb
	 +fMvtsa36qJPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0895D4ECF6;
	Tue,  1 Dec 2026 10:25:09 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH RESEND 0/2] drm/rockchip: RK3588 HDMI interlaced modes
Date: Tue, 01 Dec 2026 10:25:08 +0000
Message-Id: <20261201-rk3588-interlace-v1-0-53b9a9153499@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNPQ+CQBBE/wrZ2jPsnZI7KwtpLbQ0FHgssMiHu
 UOiIfx3AWvLmbx5M4Inx+ThEIzgaGDPXTsH3ARgy7QtSHA2Z5ChjBDRCPdQe60Ftz25OrUkbIQ
 m1LneqTyDefZ0lPN7Vd7gEl/j8wmSX+9f94psv/gWsmTfd+6zfg+48v9vBhShMEZJlKS0sdmxa
 FKut7ZrIJmm6QsWRHKuygAAAA==
X-Change-ID: 20261119-rk3588-interlace-c61908f843fd
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Dmitry Baryshkov <lumag@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120708; l=1148;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=rWMOAPyHTK8ix1504Np16U7qq/JEbdfdwTvAwcMnlM0=;
 b=HZnDGei/5/UW0DwSFNGblhjobW6vN/ULg/lf/22ePrjnoW6tOGyerQ4GJtYasil5032D6Q1uE
 ttxYhY4zSDCCa7ewmIiYn712Rklle/e5ueR/nD5XOPwlyugJxHUUyxW
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Patch 1 rejects the pixel repeated modes (480i, 576i, 240p, 288p) that
RK3588 cannot send. Patch 2 lets dw-hdmi-qp keep the interlaced modes of
the sink; VOP2 already generates the fields.

Tested on an Orange Pi 5 (RK3588S, 7.3-based kernel): 1080i60, 1080i59.94
and 1080i50 on an HDMI TV show a correct picture with the right field rate
and AVI VIC; 1080p60 unchanged. With an EDID override listing 480i and
576i, both modes are pruned. RK3576 uses the same bridge and was not
tested.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Resend with Dmitry Baryshkov, Chaoyi Chen and Damon Ding added.

---
Arun Iyengar (2):
      drm/rockchip: vop2: Reject double clocked modes on RK3588
      drm/bridge: synopsys: dw-hdmi-qp: Allow interlaced modes

 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 5 +++++
 2 files changed, 6 insertions(+)
---
base-commit: fac7a5f16230779cfb0d50ca49e9467cc94a2ea9
change-id: 20261119-rk3588-interlace-c61908f843fd

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


