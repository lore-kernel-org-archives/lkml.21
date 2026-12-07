Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.54.195.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658161;
	b=YvUwnreBt3ldUqbVTK3eoPC8OIiJ5xne3yyxeV1diO5I89Se46Gz4ZVgKCDb5r8jLvYD
	 EV7vm/3VXzvogdyI9IEqT6sqHFUUUh7TUgjqnUQz+uFS50BHZl/bf0Jsg098QRVrp5Km2
	 eC311+TIGl0yLAT+yonduZNENlth31IYHolAf5QAWHW4cV16pfuj5qwfvJ0l/6FMSUOhG
	 UGv3I+BjcSbOwd9OXOyJAvHQJTp0Ix7aytXexgIPZCL68YL/A2uskibAgPVIM8JlSJBIP
	 pGC4CT7cMiy5kMlpUNZrOzMXIopTzBYjw/ndYN+qOdbwpggKhTAIUgcgyqlqYzfe09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658161;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=f5Zb0A4jTNtsOBOxiddZCXRtBZ+15VC+L0CdYMYPRxE=;
	b=evqjhdEaua5uJZuAOWSnMujS+zyOaRrBRzguk5r0V3tiuICqbc2BuL1pCAP8l6v7rxUb
	 756TN1SdEFeLAj0csO9avqBxT8q8iXdT7du/yahjSNiw7gII5CxtKxRXuvYJbpp0vgYCW
	 BxeLgD1KZoFlk59YIx5hC6/9FKiwlxJnnPihLXFtUKiPtCoz70cddyrvA32s5m9IB7ego
	 4qX/bb0BJFz/TuU1qbbiH/UlTcItIVpk0e0r/g1zVNTWpswbIZHxdZzrdlzUfio82Ik48
	 rTKZVqXNwYJscXfF9pmONNWUXR3iEw1wf5gE+vQ+4oNeJuXOSEN6OznIxU+VmQ7QKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fintech.ru;
	spf=pass smtp.mailfrom=fintech.ru;
	arc=none smtp.remote-ip=195.54.195.159
Received: from exchange.fintech.ru (exchange.fintech.ru [195.54.195.159])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91000606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91000606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fintech.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fintech.ru
Received: from Ex16-01.fintech.ru (10.0.10.18) by exchange.fintech.ru
 (195.54.195.169) with Microsoft SMTP Server (TLS) id 14.3.498.0; Mon, 7 Dec
 2026 18:42:32 +0300
Received: from localhost (10.0.253.153) by Ex16-01.fintech.ru (10.0.10.18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2242.4; Mon, 7 Dec 2026
 18:42:32 +0300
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
Subject: [PATCH v3 2/4] drm/rockchip: analogix_dp: Disable pclk if setting eDP mode fails
Date: Mon, 7 Dec 2026 18:42:22 +0300
Message-ID: <20261207154227.574409-3-n.zhandarovich@fintech.ru>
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

The eDP-mode register write via rockchip_grf_field_write() call can
fail after pclk has been enabled. To prevent this, disable pclk before
returning that error so the platform power_on callback, in turn,
releases the clock reference it acquired on failure.

Fixes: 729f8eefdcad ("drm/rockchip: analogix_dp: Add support for RK3588")
Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Tested-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
---
v1 -> v2: Use goto label to avoid repeating calls to
clk_disable_unprepare() per Damon Ding's <damon.ding@rock-chips.com>
suggestion.

v2 -> v3: no code changes.

 drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
index 3a80600eece1..8b24918cea64 100644
--- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
@@ -140,14 +140,19 @@ static int rockchip_dp_poweron(struct analogix_dp_plat_data *plat_data)
 	ret = rockchip_dp_pre_init(dp);
 	if (ret < 0) {
 		DRM_DEV_ERROR(dp->dev, "failed to dp pre init %d\n", ret);
-		clk_disable_unprepare(dp->pclk);
-		return ret;
+		goto err_disable_pclk;
 	}
 
 	ret = rockchip_grf_field_write(dp->grf, &dp->data->edp_mode, 1);
-	if (ret != 0)
+	if (ret != 0) {
 		DRM_DEV_ERROR(dp->dev, "failed to set edp mode %d\n", ret);
+		goto err_disable_pclk;
+	}
 
+	return 0;
+
+err_disable_pclk:
+	clk_disable_unprepare(dp->pclk);
 	return ret;
 }
 
-- 
2.43.0

