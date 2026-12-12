Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100174;
	b=EMgDTJCwFVHzPt13/ySRj2KDC6pqewhNw9WDAMc933A8Clm5LrIFrKalDzCC2psY2PDI
	 o343mV+j8tGoIVyVQ+JXXVhWNCPxTbTlRD8AfK8lFsDbot7h2U9yThRvnAuUYW4W/uryQ
	 QdQvl9pDt1nmh9djimAp90m+W9qCh5a1HbeRPToLCbAzdt0epU4zQTtcUKMChVJCSAYpS
	 dg0vkGeu2cQXFseDl1Rql/1pYQVWOYIP6Xaw7VnweR60kHtZASWuHsdJqW8fGBAf9ueoT
	 oKDJRE/T1S61VHNT9OQyBwHBj0yZH/GRHVj7+kFvP2dGjMsy/w06orv8Gzmv6HJFwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100174;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=86ghlAI2Njku5x+I3ts1bxBjIPhI2QX0OatF/QWgK3c=;
	b=yMrw0LHfyFytXyYlhlaRQNQVuMlZpraTto3wXEO3/kqF25yhqbLRaxI9bQ6uysJJuiRJ
	 2Z5KY/gw4RFLzsUGRH2HVLgBEPybj/Y3rT6w0HpEwPDHI7VjmiMT3VYH2dA+WPMzucHDN
	 VETKW9hZl86KZqxVy2E3I+THqChSF1AL9ih4sDGeYDaJQyvweeO1yX56vJ12ep/Nz9/xs
	 2dqgeDIyysBcQD+0XNzSnFn4twmnKKjIckKQl2gbadgT8xFFwlbj4hF0QZlegpvoxnKv+
	 N1K4/6FKy73uYZDBODaCpdqIPQUpmCt4cVrAgc5zjFPljiM98AJPRd0o7fy1IB/en4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H1jiUEoH;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B73606A325;
	Sat, 12 Dec 2026 18:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B73606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H1jiUEoH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797100171;
	bh=cJnufQKXDO53EQT9kaGTlAiDVw23LOqT18aS2nUW0rk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=H1jiUEoHfLdVYSmKumtWSL1l+501EpPmYR+vKprwruTd2Tro3pFjddw79dpcmlrxw
	 2I2v0Pdto9oO4czTJeO3I8SY4lC04QTIl0sxQyVWTzOykL0sKpa04jobOghDi4LgDg
	 QTDb1WTOspNN9IrrdUOj4FDvqSzzbpDV5tXcyLAM2bGPq0kFoFV1mUxfQmJde3HRnM
	 LFd2g6SZcc5fgIUcxZCi9t3SBmnPN/gIdL1iAvZnic6WC6IppzY9L5vH3UHo5KJAre
	 /k0pGoxhvrPdCYaA/MasavRR4lQ+BP0t60LC44KhoVu2LF6k2BtpavMOjcBPdBIcBq
	 PVju5WISFEjYA==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9998E17E3CBA;
	Sat, 12 Dec 2026 19:29:31 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 36BB1480066; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:04 +0100
Subject: [PATCH v13 17/23] drm/bridge: synopsys: dw-dp: Protect
 sdp_reg_bank from concurrent access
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-17-0570a9844237@collabora.com>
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
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2525;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=cJnufQKXDO53EQT9kaGTlAiDVw23LOqT18aS2nUW0rk=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcD0Q8PDeBFC0DsmUjGJysmrO98r7k1SO
 B8qlhpTcUF48okCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qamPUP/j+dbQOWgnxkur0yql1E3R1M0K2GI7mTLBkcRHOSyB6rp06cabQqtpEbMhppJL+jP/h
 SYpxE0ESNGkRsfS70UGKHQA88PRW0kKJoYkxfItForEA/wXRJPQlZ2wPbM5htAFfhI9Pxvn9Gnm
 W+9OVp/1UFAlmf+lB2yd6V8gaaCOboRfpx9G0vkHeQO9lWeaChtFxcJyXUbF3WXRaGcBA17L+OI
 6JFng+YSD9OblQQwOnef9UO1x1535LXY4lp4/xt2RP5DCVJOpx/SVgI85R0fPhpHGVuBrZau63p
 t/Mjb5mOLu3UcyoRJ0dPadljZkvMweIhVsR6dKeqJ0Rafu8bAzWCMPydLp+rcI6jF5PYQPS1jYB
 +TfcP8ZoubxA+I7G4JIFPU6kc66Yhh3/1S3zYJJRFb4AUmRksA4bJcrJV3B02jd/IF5Mtjqq3ox
 p7cBAUKdi4Hp58PyawxCSSS0BwqUkqnB1z1WGRYYNxI44qZ2GeZ+uZSTTUwH+tBHXBLsG2ljaBI
 4UwXy3GwSh7a/C1j7+QO3qD7PhP1aJIxd3ZJBUBpHer4ORP1UTzcc8VgnDkgto5CYGIYSzt7uMV
 Mhtb6C38AbQou4epoAUSSXNpqt7bwukPMixhQQGt3Wn+yRfk9dm1GJGc3ajnG9cAvBCYC04cnEP
 TRuu72uujwPZNKqRM8Xokyg==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

Right now sdp_reg_bank is only used during atomic enable/disable and
thus there is no risk of two threads accidently claiming the same bit.

This changes once more SDP users (like audio support) are added, so
introduce a mutex to protect concurrent access to the bitmap.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 9b3fc19e1f0e..0d1c0b616323 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -322,6 +322,8 @@ struct dw_dp {
 	struct dw_dp_hotplug hotplug;
 	/* Serialize hpd status access */
 	struct mutex irq_lock;
+	/* Serialize sdp_reg_bank access */
+	struct mutex sdp_lock;
 
 	struct drm_dp_aux aux;
 
@@ -1046,11 +1048,13 @@ static int dw_dp_send_sdp(struct dw_dp *dp, struct dw_dp_sdp *sdp)
 	u32 reg;
 	int i, nr;
 
-	nr = find_first_zero_bit(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
-	if (nr < SDP_REG_BANK_SIZE)
-		set_bit(nr, dp->sdp_reg_bank);
-	else
-		return -EBUSY;
+	scoped_guard(mutex, &dp->sdp_lock) {
+		nr = find_first_zero_bit(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
+		if (nr < SDP_REG_BANK_SIZE)
+			set_bit(nr, dp->sdp_reg_bank);
+		else
+			return -EBUSY;
+	}
 
 	reg = DW_DP_SDP_REGISTER_BANK + nr * 9 * 4;
 
@@ -1706,7 +1710,8 @@ static void dw_dp_bridge_atomic_enable(struct drm_bridge *bridge,
 		return;
 	}
 
-	set_bit(0, dp->sdp_reg_bank);
+	scoped_guard(mutex, &dp->sdp_lock)
+		set_bit(0, dp->sdp_reg_bank);
 
 	ret = dw_dp_link_enable(dp);
 	if (ret < 0) {
@@ -1750,7 +1755,8 @@ static void dw_dp_bridge_atomic_disable(struct drm_bridge *bridge,
 
 	dw_dp_video_disable(dp);
 	dw_dp_link_disable(dp);
-	bitmap_zero(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
+	scoped_guard(mutex, &dp->sdp_lock)
+		bitmap_zero(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
 	dw_dp_reset(dp);
 	pm_runtime_put_autosuspend(dp->dev);
 }
@@ -2244,6 +2250,10 @@ int dw_dp_probe(struct dw_dp *dp)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(dev, &dp->sdp_lock);
+	if (ret)
+		return ret;
+
 	res = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(res))
 		return PTR_ERR(res);

-- 
2.53.0

