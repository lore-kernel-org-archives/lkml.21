Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099984;
	b=3TPJMuM2UUk20LOUTqNdoLgB+/uLzee47tCAsN4DmOllmzo3aZKR/BhVl+bhPBNYKp+K
	 0XkMjEotSpf7qhoGxWZ71vuDU20IJPUKKWs+zyLvPS0RyC1G6qRtdUTaukGZUMmlBy8ok
	 Io4F6qM8D3l7az93AsG76NfNqmQ0qbn2nG++EID12yydhPglSWL1sE8NdbRq4lXOYiU+y
	 bAue3NH5MvUGp8dzOiOnTDWsyDCqANShZRy3r15e658MSCFUdy24ZAtm8mpwhz/itKsIy
	 5SNZJlSM5YEk2l5d5bVDf5NYtSegMPKLbcfGM+rlxxt+8IYOQM4Owm3eaDxZI77VGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+S3s4ATsASnsUyobzL562k5fxlsKHr8JE5dENDGff7w=;
	b=PrVbmd8ZwOsz4bWdd5KIUd0goXrmeMbxAOlwjS+A/D6kkoIX09t4LYsgWqfcm+vjTxzi
	 VsGN9lJcxwNtyWsPSLWB9FeKnH2NcyFkHIEs61zjSBh2Lj5+2b7ytQUTnW0TgHDHx76Nw
	 IBdXKEDH1gxUMXVFS+wlrDaOQ4kuzf+P92fvtxaDDdrJOk0dG9pfq1EcFzUW2BCIhaMK9
	 dUJFBdH0QmrQfOMtZOO746r0cz51Uytsa3eYgXyqqTGcYWo5TANsMwV4F7RxF9h5LoyAA
	 6MbhyJryJ+/qfKpeV3BI4DIo3DJ44choht9PfLnof6NbW3WjqoCpZYx31cHPDoAWT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XB9OmXGp;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD8760A2630;
	Sat, 12 Dec 2026 18:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD8760A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XB9OmXGp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099969;
	bh=KKwyWinS03YXgqb0m1TjNnF3y6RRcHKhW+VH/mCGHAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XB9OmXGpHLKt/sgx5+S7a5mmZuxldLcGDVYg3lrOGNcA/N2cB8b6prsWMKBYaV8Gn
	 inYCE2Jd5PPiuXOlQbB7mCadAMtUqsx/miGsgTogg42seil6vhBt4/Pp4/RR9U3kbK
	 KHT2goGgQJXxecAn448R2y+h1TkxAn/eCAuZ4DVQ4md4XY3RFogLekklkr3WR6z0GG
	 WT4LwVq2M/VkdqoRi7c1NcvzzEfmX0Cts32p5OEAiJoj8LZ4RcHXqIBgzK00yH6YSS
	 G8Fpty1fMy9QRI5e0WxaN4D9KiwoGErFJkUQTYnWVlBtPX3Osx0/SZ8dl5KKJYbpn/
	 1rRjRrs//cI0w==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BE2F817E368A;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 22C2048003D; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:52 +0100
Subject: [PATCH v13 05/23] drm/bridge: synopsys: dw-dp: Add missing mutex
 cleanups on module removal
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-5-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>, Andy Yan <andyshrk@163.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1394;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=KKwyWinS03YXgqb0m1TjNnF3y6RRcHKhW+VH/mCGHAA=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcDrz+yUpX5Xj608FLesG9KipxcK5+SaX
 MfcN7KCcu87dYkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qadsEP/ij/M8ZhENt9gVip45qpgcV/6st2rrDmHN14I2vB5cSSntjSb2L5jl0OUnMhIogaHT1
 8a7RloMGRoB0ZqnexfgEXAkh1LHdlVWbJtCLQp0JUXqFLGfyi04Cla6AktCiuUHLcKHoh4j0wxH
 f+x3UNhwX4MrU/HSGHumWlqkaBJ320lIxX3pjKHNOLx7rjOSLGlcKgZeIK04bTUuMQrB1Cxbmmt
 tTAnDW1A8bFTeb12sPdA3/8yGG5E88Uz+oKW3C2gemLKKAnU9/sGfYE/drTvbKEuSE+lnSZpkgp
 3eSR3MNOO1cxp04kfWQaDha0cwEVluQP0ZnQWbR37XMy7aGCvfhDAeoIWJKuJWpwkWnxLO7ilVJ
 QC22BzTQx8/iCKjjOFYX5ga2l5QJx5HctN5xVtR9o9OwM2EjjYjCSr7ym6dxjpe9ijqqnrz81cE
 Qd0RoNRZGEhLV3gXFf7IYzigkpprwV5T6MMzSRgcJCJF0PivW1lbSHqT0sKAbPxnVcemtqzVnA7
 hvfB6GigBHdrh1yd39/qevwyEh31dUbUaOHjbJITtS2SmWrj5e0uVhCY0yox9GnzrIB8E1nGdli
 MaxJtai8NVKAYvboAE8qHs1zDUUwbQ3+SE+UMLqTk5GEceb3UNkG3AWRCF89M5lXuKuacTr5Kdi
 ARYDOdyPqp7YamZLQBvU0iA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

The driver is currently missing to fully clean up after itself. Ensure
that the mutex is cleaned up.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index bb5cddf9cb02..10777ac5d000 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -2036,11 +2036,14 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
 	dp->pixel_mode = plat_data->pixel_mode;
 	dp->plat_data.max_link_rate = plat_data->max_link_rate;
 
-	mutex_init(&dp->irq_lock);
 	INIT_WORK(&dp->hpd_work, dw_dp_hpd_work);
 	disable_work(&dp->hpd_work);
 	init_completion(&dp->complete);
 
+	ret = devm_mutex_init(dev, &dp->irq_lock);
+	if (ret)
+		return ERR_PTR(ret);
+
 	res = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(res))
 		return ERR_CAST(res);

-- 
2.53.0

