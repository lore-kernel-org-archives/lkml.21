Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099983;
	b=YYAfQG2gKw7MF88uGUYp+K+5f/O83GWcITy4evtXvd7nWGeMVrs2XCI2zqgAYd4ZXwMk
	 klCXIfkXRMTakAFVYS9IZ1JdyMtP+XOXvI4DxoIkjVKS+cSs8IsE+ZYlU1M/zshIZq52Z
	 K+9rn/zHzUGTIK4+wQ73HB6mZz11TPh9JSvoBXOKAOl/+Vsto54kOZ9FIDOCO1afOj6Y2
	 g4aZN5ozWhWaV4n9DFSDLaJs5DlfTRFnDtbfF9EhG149pkwI7TA50sDVBV938HhwhKLfs
	 yjbwGOxrZlRkalQhFa6o16Lk4L3mpx4dHopddM9aWK92lgtdL+fmUxd+1r3kPNjs30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099983;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GAZIczZc6DbC2mU8OB+OGrUOy9I7kMzRizZxHJHxJsY=;
	b=rHFums2+ky6HhEpVyzpwcQGO9OwAsIKqeY9kc57umPbNHWU5jFcreufjJXvq3Or77Rp2
	 wScsUUYdSjsgj9hKjaVGia/ODA8rTGNFsq+ay+t4bgjiRvTSTpOpyox7IXndozZPL+oho
	 2quqj5aJAnipZnGTLuN2E8l9wu+Pzi8QtHhr4i8nSl7ppGIMLxMk5xxGIpyjaISi+7ujy
	 cMCqswKRSOHa7KoirPazASsuKkbHYDzN1v5FUsn3nmfA3VIvTlzHYjxoKzJK5qnZQYGMg
	 vz6saNDXe9+Bta7ye0c6P3OfbbPQx9WuTADaFItUL/yzoUShJkjlEkWNY89OpqDmh1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=djMRimJa;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D77F606A335;
	Sat, 12 Dec 2026 18:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D77F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=djMRimJa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=oDY1vQZ6dznpOj9LbmiXN/QTfGXWjrTHn4PEohbQ3h8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=djMRimJa4+NORgFB+kTkyJ/kqGhzFjPEJ682kTIPOlgJULtuFRgt3Q/xYndu4zK/E
	 ePJoDbVh9WFbNb3cIttSDm+HS9mnWg09og5HLWpy3108G3z2/WqUStVbMnNzGwsvkU
	 cnCzq092HbSLpUUUthliXQpbeaeEhWcGR0zvPZiFi1pPGQyfJxZ1fvrJGm8Zy6tvV0
	 Oft8PTQiu4HzxwAf3LMzxp5rvJvWx7MkOGBZP1B5pOar+SMNoZl8kU5P3aZ/7bMuQA
	 XzoQF4ekgoKaFWiMjpHr4+w3QGR5oq745pzB6BRc4ya38PXzoXUg9rzaHRg9gJu1mg
	 CSG1V3fR74Ogw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2F50A17E3CA6;
	Sat, 12 Dec 2026 19:26:10 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 3A11E480068; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:26:06 +0100
Subject: [PATCH v13 19/23] drm/bridge: synopsys: dw-dp: Clear only enabled
 SDPs on atomic disable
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-19-0570a9844237@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2892;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=oDY1vQZ6dznpOj9LbmiXN/QTfGXWjrTHn4PEohbQ3h8=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcAQlxtEcP2O1CecGef3vnPiFjU3hNOWv
 7aXxO1tEjkBgIkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaUIsP/0BQQl18DGhOaMiIzt77wtMmYmUQbaNRxJZ5qy3ZUToy2K1w2vWS0oj05q5wUT+mWAh
 hX+QCz+K40GRjt2ByuPo8B6l8MxLwIlMRFUJyjJrfnKlhVogAI4j1p1D+/DzyqEjsXHKJJ7Qkrr
 iFVkQI87luLA+SJiSQ0fJDJYdA4u4WCYPt6XOZzG6tTPSO8Py6HJBrjn1heAHi7P8pgb4oE3zjx
 Pd7kwPtbQnqJo3Od5dE3kqf3LPIxB3CN3Wo+pvTIqdUExV9ow9EqWV3vED/2i6lIc9RojWwGT+e
 RYtQBvJjfPsgT7DxMvi5m29EtAxRwOOzjMoMUamdlhgFQDFmWCqYRZw0rN02QHvwZoC0PT5d8FX
 VfRz3ZLVexRC4XGtV276ucvp0xtD3WWIzccgl5U0nIdtjxzxQHovUrljh45PQRev9uYxQuiV3MJ
 OxvQeb560tlRdzfVR/QafetzwqCmjiLCYfyNm9QIqyjb+WqZxUDlXXKcDRz/p4Kk19i6rOjxCdr
 zPr7qRWdwEb25GU+Bs8mYKvZRVOY+gF3VP3jEbteQ64tjY2GtvgblnrLHqWj4k44TT9XMs4Ewar
 OQp9Ae7gXUG/Zyar2s/qKZ7OKOBHQYpRUywFX50wGRpW7/Axl3LDJAZ+OIavg3H9+08/KlUaBog
 5pQ9+NyGH0qMezOKiTp8u0w==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

dw_dp_bridge_atomic_disable() bulk-cleared the whole SDP register bank
allocation bitmap via bitmap_zero() resulting in the loss of all
tracking information. This results in a slot potentially being handed
out again by dw_dp_send_sdp(), which is still considered to be held
by the previous owner. Then the previous owner might free up the wrong
SDP later on.

Instead of bulk clearing the tracking information, the new
implementation only clears the SDPs actually configured during
dw_dp_bridge_atomic_enable() instead of the entire bank. The
introduced functionality for that will also be used by the to-be-added
audio infrastructure.

Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 31fc8d000e93..741da5d4ec6e 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -335,6 +335,7 @@ struct dw_dp {
 	bool usbc_hpd;
 	bool pm_active;
 
+	int vsc_sdp_nr;
 	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
 };
 
@@ -1076,7 +1077,19 @@ static int dw_dp_send_sdp(struct dw_dp *dp, struct dw_dp_sdp *sdp)
 				   EN_HORIZONTAL_SDP << nr,
 				   EN_HORIZONTAL_SDP << nr);
 
-	return 0;
+	return nr;
+}
+
+static void dw_dp_clear_sdp(struct dw_dp *dp, int nr)
+{
+	regmap_clear_bits(dp->regmap, DW_DP_SDP_VERTICAL_CTRL,
+			  EN_VERTICAL_SDP << nr);
+
+	regmap_clear_bits(dp->regmap, DW_DP_SDP_HORIZONTAL_CTRL,
+			  EN_HORIZONTAL_SDP << nr);
+
+	scoped_guard(mutex, &dp->sdp_lock)
+		clear_bit(nr, dp->sdp_reg_bank);
 }
 
 static int dw_dp_send_vsc_sdp(struct dw_dp *dp)
@@ -1394,7 +1407,7 @@ static int dw_dp_video_enable(struct dw_dp *dp)
 			   FIELD_PREP(VIDEO_STREAM_ENABLE, 1));
 
 	if (dw_dp_video_need_vsc_sdp(dp))
-		dw_dp_send_vsc_sdp(dp);
+		dp->vsc_sdp_nr = dw_dp_send_vsc_sdp(dp);
 
 	return 0;
 }
@@ -1752,8 +1765,12 @@ static void dw_dp_bridge_atomic_disable(struct drm_bridge *bridge,
 
 	dw_dp_video_disable(dp);
 	dw_dp_link_disable(dp);
-	scoped_guard(mutex, &dp->sdp_lock)
-		bitmap_zero(dp->sdp_reg_bank, SDP_REG_BANK_SIZE);
+
+	if (dp->vsc_sdp_nr >= 0) {
+		dw_dp_clear_sdp(dp, dp->vsc_sdp_nr);
+		dp->vsc_sdp_nr = -1;
+	}
+
 	dw_dp_reset(dp);
 	pm_runtime_put_autosuspend(dp->dev);
 }
@@ -2370,6 +2387,8 @@ int dw_dp_probe(struct dw_dp *dp)
 	if (ret)
 		return ret;
 
+	dp->vsc_sdp_nr = -1;
+
 	bridge = &dp->bridge;
 	bridge->of_node = dev->of_node;
 	bridge->ops = DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_HPD;

-- 
2.53.0

