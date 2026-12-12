Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099979;
	b=widmZA0DCJzfFHGdlrs444jHAZQ8SYRVuRNWw77WJvR2gJWuMqv/qdCNZ0gZHOPdUX8Y
	 GKBwGDoqx2E1bk1b01bdyp1O+lGapo8Bq6+vDFdmRobFsbu57ESkzIT2+qofDMKrOLCm3
	 vLwtpw1pJ90CYvR3AID3UsyHaDUO6IMuDgPM0c14nOqKxTI81uN0AmiEl2OArrmIYD1Zu
	 W+dKs3HF3Y0DTKZmv6aywEdoTfQtdjMjY86bRYABXHA5UIMQjypq2Sc869vGqQ08w6mOp
	 tIAeJ1P7Q+Knnh2V+poCOe1JPhj8UKtPSTOunVMjSnNpwjWX/Eiiry5GVBsIzB6dX2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099979;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=noPztZ2pb+x/hNqfKlHlNI+QCA3AH5AlwfClUYawu3E=;
	b=MjlnfcF4jEcD1+neFF43kQQckwW0uyt89nwXm3uKub9bZHtsdCH93yE3qX14/w4Rrm1K
	 DDuoBAwJJUj3EdVOWoWtOUViTc69m6SrCMUMw4g/RDnlqKJ0j4v9omeyRWCp6zEU0jI+/
	 tD25TEtt4kGXZnpIcv8eNpXViRxBJ+H/hVLMkJHCZTdKwJHGIo3OXDF/RReFLqWZcLkl1
	 eNA0g8pwAoBhs3Z8URJ4wA3Y6f/a4kx0U21SRUOfDN4Z/gbpLJsjlRqgJoPZkzv9z28wP
	 v50j4DHkCVOj3O5JZYnkwnSnNoRnAdKZ+/7ADQfANkGzVxBAw5lYy3SzFJe6Foz3Fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="ABF/Zxjk";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDE6606A32C;
	Sat, 12 Dec 2026 18:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ABF/Zxjk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099969;
	bh=dLxXkGVRJdx/DiRFHMjn0aUZGlM1XxO8tNcb13Dy8Eo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ABF/ZxjkKWkdk/ZCtYl1k9qOXiHinnm9eiY2McFHsGtZdTlUT4dYz84BiYHnuGOCs
	 MjTj6msFl0d/qPWLmdMQLbV0ZESBhF/S/70syjI07Mj9c0AJ1OX45zVx+gtja0ZrC8
	 Inqd4WGgZ9PEttH60V1jPPUnmC1A7CCMEB13mjQNdeC7RFwBczzDQ1ENe62XtV9m44
	 vLf0pv6GcNWgXoZbb9Vv8ps/qEiKeuYyNsuHoSaBN7GJ3Ycpm4zUs1X1ELQFKspqLB
	 lgJphGfpywpbbR+VgJWxVERjB/AdcKo/1hR6By/i1ZplLDccPV4VBWxng29Po6G/EC
	 q9DE5+DC2HVUw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6E09217E0E71;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 1F968480038; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:50 +0100
Subject: [PATCH v13 03/23] drm/bridge: synopsys: dw-dp: Fix error handling
 for DP link enablement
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-3-0570a9844237@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2525;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=dLxXkGVRJdx/DiRFHMjn0aUZGlM1XxO8tNcb13Dy8Eo=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcBDGDUEKhjuU75sMooNZDLr3Q2u2y9Tl
 Dedubz+KHXlN4kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qa3g0P/jyz3iJst+7AQX8W0+a59JL9r9XoqS5pJtMkhBddH2GQs2LpfK+Uo6huLtzxr+fdnmu
 Pu1LQyS9RfqgSaxDRBKpxd5sVIA2lh1/BspXXVCxhaT54KLV1gVPLN2/04dMT2TAjk4H5MZv/8t
 Kb7GU28HiBRw0KM5HtF99tIL627UZ+77DTuMWNH6mlD9IYE27zvScdirxnA0LdfJgMFXodokF+G
 Hu6tafZo+1HK4ZUaxT2MfcNzSXt2aeuWITlg1W+WRuT01lIa3Mvmm0rUAS/ydMpy0nsP8xHP9H6
 3YEc5YqHcevJ8BS/HBf5Z9awoKcCcYXh8aznoh9t6VQjEAERXxzdQBeU7wKCA1g0DSIN5RQNNa2
 7sJGcCaKI4B4l0GkzLSPiN8fCeR3fZnC8k5jnR07JGwV4XGCsHIoP3zd4gW4M7jyo09t+PO74bq
 x25juhyLuMQvGxFnnRp3yWCjI69O+RyBDyf0t+WouvlEJ7w8ihsyeuM2QytCO19D4EGF1h5Vg/1
 gOROPe5PlC5kQhraYYl2J+ZNbItGKio5vVlRqQOgOxT9LdrUxmo78gfH4839bMh5sLI1/bLjjPU
 nS6TOxthWIUQNmyPSREwr53YtCG9jaFvW5Cz590jF32j8fwJ1c94LIOuz+NH+/IOXyQOwKx/NsW
 jE99M1SCfkgKQbsKiyHsvXQ==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

dw_dp_link_disable() may be called in atomic mode disable even when
dw_dp_link_enable() (or an earlier step) failed during atomic mode
enable as there is no error tracking. This would result in broken PHY
power state.

This is fixed by introducing a new enabled state in the link structure
to ensure the link disabling only happens if it has been properly
enabled in the first place.

The patch also adds missing error handling in dw_dp_link_enable()
itself to ensure the link enablement becomes an atomic operation.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 8248c6c0f603..c4b78f5662e3 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -279,6 +279,7 @@ struct dw_dp_link {
 	unsigned char revision;
 	unsigned int rate;
 	unsigned int lanes;
+	bool enabled;
 	u8 sink_count;
 	u8 vsc_sdp_supported;
 	struct dw_dp_link_caps caps;
@@ -1614,6 +1615,9 @@ static void dw_dp_link_disable(struct dw_dp *dp)
 {
 	struct dw_dp_link *link = &dp->link;
 
+	if (!link->enabled)
+		return;
+
 	if (dw_dp_hpd_detect(dp))
 		drm_dp_link_power_down(&dp->aux, dp->link.revision);
 
@@ -1623,6 +1627,7 @@ static void dw_dp_link_disable(struct dw_dp *dp)
 
 	link->train.clock_recovered = false;
 	link->train.channel_equalized = false;
+	link->enabled = false;
 }
 
 static int dw_dp_link_enable(struct dw_dp *dp)
@@ -1635,10 +1640,23 @@ static int dw_dp_link_enable(struct dw_dp *dp)
 
 	ret = drm_dp_link_power_up(&dp->aux, dp->link.revision);
 	if (ret < 0)
-		return ret;
+		goto err_phy_power_off;
 
 	ret = dw_dp_link_train(dp);
+	if (ret < 0)
+		goto err_link_power_down;
+
+	dp->link.enabled = true;
+
+	return 0;
+
+err_link_power_down:
+	if (dw_dp_hpd_detect(dp))
+		drm_dp_link_power_down(&dp->aux, dp->link.revision);
+	dw_dp_phy_xmit_enable(dp, 0);
 
+err_phy_power_off:
+	phy_power_off(dp->phy);
 	return ret;
 }
 

-- 
2.53.0

