Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099981;
	b=OHiwDWUje9zaO4Wt3NZeCA1HjBEbNeB7MrnghRnpFREY0XGhazlviZra/6ZAV7/VS4+q
	 ZdpN97Jidwjb12m8W7C4qCXENfC7mGFEYJFy9BgiJZBL/vOfq/WmUKN7EDqjwiDmt9pAg
	 9eJCL1vL8ao/ohY2qMmpy8brdn08/2b7DjLLq6YlVTbU4zuTdtspzWloAK+x1LtWLHfZp
	 Omh8ejYvvUdgzGprg3p2I0whsYk0oATnnYoQvDcxsLLELrz9s5cxV4/Gups3UBQMNmLNO
	 x9vUx8wS/V1wTTn/DDG4MOtDD11UMLubQRPq2t3k4lZPvjQgcNRIeDB9y8yRGPDcb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PYH4+wsrUO5RdNe7xPtR1dqiQ5Wv5wLGbjY9cjZak6E=;
	b=QEHunvDPk2/SoWSpCGTp59nKALbbuXl2RdIYx1TOrVW3lBjIcVt6BR1qvMaiDB7AVTnm
	 RUKZP3v9AKx/2rebNxnGR0pG5Il2jUchz03sfePToGBfVIxI2nDVrVzGQenZV9MB7jTqt
	 UilelgoCdj4FsTO5D9ywIlF28D7xfGOsceCrgvqPzqGM57tthc8aGQt7StoiUg/F27uDB
	 L41HseFgrbsUo+HglqWV8mX6Q6calXwT06rhIAnI8Wdj+Ibrdo8gDJwaOwcnc18s/ngxI
	 yVeDVKQN3stVVSNmdTUId989rgsFKttPAxCd0anI1GBJrVnikbA7dJBMz2XuCMIDHTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAOGSduy;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE856606A33A;
	Sat, 12 Dec 2026 18:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE856606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAOGSduy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=qbfA/2EKwmD4mWNU09kecGwvW592l4WF0Gg696tHtSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FAOGSduy5gPEc+M4MwNbssSAVbvhdLh3kChXS1eupCRXS8RUD2f8x6V5RO/dIcgBi
	 CvjuxEjXo/HidVKQgjbwydq/IUjvzEYh5zF/CRDDt9DrznuloKmCz/WrZp6opgUW16
	 x079TGUCZbObO+5r0cm2jUHmolCGxMq4F6HANlboP4A6+pPv/7qBleJ2LB3OjJzfO8
	 XMvW+EEQ+hLfw+bDfb6Ar6HRY7cPlij8+wWUV/9f0uMHKTKu2bor5RcuPkXht1CV0o
	 nzwpqVm/5iFFB7bItsN+EnVd5QFh4crXRsw32Zmcb6eKjnowI+BomDm6DeopZ5n4Ri
	 YT51487hxyFVw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C55FC17E3C91;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 2659D480047; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:54 +0100
Subject: [PATCH v13 07/23] drm/bridge: synopsys: dw-dp: Fix support for
 short I2C reads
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
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-7-0570a9844237@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1677;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=qbfA/2EKwmD4mWNU09kecGwvW592l4WF0Gg696tHtSE=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcCQWx07az3Jaek87QvjpWU8levnGoML1
 p3wJ+EJCd536okCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qaWvsP/1rQLF1s7ZKlki7HpIa7FoiCaIdUwbaw9aw3dXGvYSuArOJ6pqlJ48irrkC1m2jkRsO
 pg09yffeHyK3A/JmrKuTY1qHHl+B0LCR/ubmzfzZ8UQemSppZlMaVwDbPnCP1MgmumSEGjS8k+1
 4zdaLzLtr0bnb4D6jTHg3CWBmpVdET10rLgAf1lZcPeB6IQ5lNc5JGx/FIsP7bcMccdLNpIrRLm
 UsTLT+yS/dhyNb3xJjfefPJ2JhX548+XNHCazuHBfnSbsfk0USIO+XC0Ael/g+qpPF3avMyxY1C
 2K7CcZz/i3FL/v6ZVxd12rh5GgDivTd8wowO2LPsbPa2naCIGSh56W+6ElXAasngteyqNKvYbk1
 wE0sNaSsknQixnvd1R5vBIX5OcbKucRMcXm3uH824lYHm2uKud2e/O5mxdoBtOimik9prel/b9T
 tasuzT0IdZkjyuCvgzl4jc4uGbt2n8EAmpeL4tZtp2tplkzV1kiKdT8MQCHCIAiAx3mefhTZd9V
 grSFGS7wTGoLtkzpfvA/MVcpjE1mve4nHhuVCmxlquNdiQ+B+6HE2wbrPIw1N0oY59/2k8FBuoD
 4djXv8jbzlknMSREJx+jCzzzXZ7PRu0foe6NibkLFgeHpT7aRxdc5tPtN28E7CLUbjk71v6RpzM
 W9yGM/7ViNz77E6wZuLc9HA==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A

The transfer functions returns the amount of bytes read for
DP_AUX_I2C_READ. By returning -EBUSY for short reads, the caller has
less information available what is going wrong and possibly simply
resends the read request. On sinks not supporting long reads, this will
simply run into the same issue again.

Instead it makes more sense to return the data from the short read with
the length information, which allows drm_dp_i2c_do_msg() to read data in
smaller chunks and succeed in the end.

Due to lack of a sink, which only supports short reads, this change is
effectively untested.

Fixes: 86eecc3a9c2e ("drm/bridge: synopsys: Add DW DPTX Controller support library")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Andy Yan <andy.yan@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 5a1138d7fc52..00eb9ad4f468 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -1510,7 +1510,7 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_aux *aux,
 		if (msg->request & DP_AUX_I2C_READ) {
 			size_t count = FIELD_GET(AUX_BYTES_READ, value) - 1;
 
-			if (count != msg->size)
+			if (!count || count > msg->size)
 				return -EBUSY;
 
 			ret = dw_dp_aux_read_data(dp, msg->buffer, count);

-- 
2.53.0

