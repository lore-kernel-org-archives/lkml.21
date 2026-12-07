Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.54.195.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658161;
	b=cqs9Xsn5vGlRA1UGMOUZVx6GQAE4UZLEraBs7bsIuEU5oDaHde302upVG52WSWtQ/hxo
	 rYautsb693cZRbC3zt0WwAZ+kwTRrnD7SiiL1772AimThsEga2AcyKIvzhHVyXu8bJJyF
	 BjELD8IDpUMovV83z6u5NpDvTHkIg/SogQ0yGZS75rThHVGXRoe4JqgILIPGxNFnPZiXc
	 smBgBI2x3oB0ujMze7OYUX2ZJF5gJodlklU1RrvPp7YLmKBEe8AcIGO860OPoGzqoClEZ
	 GpqTqxfSP+GzRjYWRmkOw/r06wpC5o/pUae/P8Wzv333xXNhpo1YlB1vpWH7dYRSpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658161;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XTNxospLMS7yji78LU/XBSSnwaZ3MN8KNuAiGpTyTho=;
	b=LEQodHjD6bqfGzFbFSFOAitQGbrJZKPYT/pS1grsOjrz1PNhedBpFyC8xw06INjZEqEH
	 RafWF3hlMgt9u0YhW3jEOiBZuOGe5i5n6p3FEDao1QuwdG4Xzi7q351uXAD5C+kkTf/km
	 57pNv+MSUIphjWC9xaTVur1lVCNIfGYeGAYaahwQynVzkkCEWwgI9NX4XYnGkQfGR3aPx
	 B+YO+SIR5tWqSOq4i4MFzzUNhsPCZ6ieK/FtYVNVtPcVQFDNe1AGl8MYjaRvHYviixT1a
	 rCl5mpAZ5k962VFjiLz2zAxGhdizH6FUJg9dlT7BRhrQXd/yIOh6x9YlQ4+C7RHAwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fintech.ru;
	spf=pass smtp.mailfrom=fintech.ru;
	arc=none smtp.remote-ip=195.54.195.159
Received: from exchange.fintech.ru (exchange.fintech.ru [195.54.195.159])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCB8606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCB8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fintech.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fintech.ru
Received: from Ex16-01.fintech.ru (10.0.10.18) by exchange.fintech.ru
 (195.54.195.169) with Microsoft SMTP Server (TLS) id 14.3.498.0; Mon, 7 Dec
 2026 18:42:33 +0300
Received: from localhost (10.0.253.153) by Ex16-01.fintech.ru (10.0.10.18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2242.4; Mon, 7 Dec 2026
 18:42:33 +0300
From: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
To: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
	<neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
CC: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
	<jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
	<luca.ceresoli@bootlin.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Damon Ding <damon.ding@rock-chips.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Sandy Huang
	<hjc@rock-chips.com>, =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>, Alexandre Marquet <tb@a-marquet.fr>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, <linux-rockchip@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <dri-devel@lists.freedesktop.org>,
	<linux-kernel@vger.kernel.org>, <lvc-project@linuxtesting.org>, "Nikita
 Zhandarovich" <n.zhandarovich@fintech.ru>
Subject: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform power_off callback return void
Date: Mon, 7 Dec 2026 18:42:23 +0300
Message-ID: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
References: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Ex16-02.fintech.ru (10.0.10.19) To Ex16-01.fintech.ru
 (10.0.10.18)

The Analogix DP core ignores the platform power_off callback's return
value, and the Rockchip implementation always returns zero.

Change the callback type and rockchip_dp_powerdown() to return void.
Keep the existing register-write error logging and clock cleanup.

Suggested-by: Damon Ding <damon.ding@rock-chips.com>
Link: https://lore.kernel.org/all/ef8e2289-4118-4437-9822-d5d141021cc9@rock-chips.com/
Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
---
New in v3, added at Damon Ding's request.

Requires Alexandre Marquet's Exynos pipe-clock conversion [1] or
Marek Szyprowski's alternative [2], which removes the Exynos platform
power callbacks.

[1] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr/
[2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/

 drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 4 +---
 include/drm/bridge/analogix_dp.h                | 2 +-
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
index 8b24918cea64..d02701f5be73 100644
--- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
@@ -156,7 +156,7 @@ static int rockchip_dp_poweron(struct analogix_dp_plat_data *plat_data)
 	return ret;
 }
 
-static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
+static void rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
 {
 	struct rockchip_dp_device *dp = pdata_encoder_to_dp(plat_data);
 	int ret;
@@ -166,8 +166,6 @@ static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
 		DRM_DEV_ERROR(dp->dev, "failed to set edp mode %d\n", ret);
 
 	clk_disable_unprepare(dp->pclk);
-
-	return 0;
 }
 
 static bool
diff --git a/include/drm/bridge/analogix_dp.h b/include/drm/bridge/analogix_dp.h
index 6033137b651e..1ddc51d76b16 100644
--- a/include/drm/bridge/analogix_dp.h
+++ b/include/drm/bridge/analogix_dp.h
@@ -41,7 +41,7 @@ struct analogix_dp_plat_data {
 	const struct component_ops *ops;
 
 	int (*power_on)(struct analogix_dp_plat_data *);
-	int (*power_off)(struct analogix_dp_plat_data *);
+	void (*power_off)(struct analogix_dp_plat_data *);
 };
 
 int analogix_dp_resume(struct analogix_dp_device *dp);
-- 
2.43.0

