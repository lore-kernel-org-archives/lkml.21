Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939367;
	b=dUI95J6neS5wRAcfbRmOnonO25adtLW3jNCW96nP/G3ymXpRYFGS2uO50fqp0SsLFjZU
	 9qX3ifS+O/EUk+d0oxAJbdiSLcJ6GLHfYhp/xBgH4O6+BS/BCQagGZ49z8GZLY/vwzOQ5
	 LEy5/ducNZ8poMpD7yV95uYw1FhXdwt6AcmFHE3rG7Lrv05ylI7qSnt+PyW1OFlvUBfuG
	 w4SwZU4Mg9k8oxjTpyqE6maQjH9HF7FjCp15lJdB+R8zfBUpbWBquwH893JP+zuH7upo9
	 s8RucNO+Q6VIomamLUz6mV5KtcK4ZfkFlHv0E6WRygJjh8+2l4nVZBCdUbI+ZcfWEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939367;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Z+5cZq4i8YvjHcE5QIP9ibWAc0JX/e89Pi3SIFORTog=;
	b=fxDIE1mAouUsU1mnIdJQKpRbwWN+4Vy0blxhWLfHTetpXBkdcktXFkizUiOdK/C7+sWy
	 0EN0aJwiWfnvG+hP9rf4zJk2BMOG4hc6m0n9x+oWp5aIKxFzM4pTEKKCl6H9OfjD6OiAi
	 v19NP8kdhbypXjQ5L/iFSh4aZLuIpM2NbBliu+F1c9ZGRM/PogqsLj6JJ9m8JM9zWmOo6
	 bcBJ8CDCzSUxPg6NYvFhYp0Dqh8y57Hy+svuK2h3hexTiRq2pQVZWnof51a7c4UrWnbsD
	 T6aGiedHPLpqkS2YyI3K1t/u9prZU8fk58WEXjzz+fb151NUjLUbfPknRmeyr3J2cKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qJvHvhGV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40D5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qJvHvhGV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9AB72C026E8;
	Thu, 10 Dec 2026 21:49:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EBA7660861;
	Thu, 10 Dec 2026 21:49:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3051011ED1379;
	Thu, 10 Dec 2026 22:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796939359; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Z+5cZq4i8YvjHcE5QIP9ibWAc0JX/e89Pi3SIFORTog=;
	b=qJvHvhGVte9BpjbD6frJ9hoBxd8gIuX8I8Dkz2F+dZhu2x/9QnGjo36B4v1sK7fnI0SgoG
	FgZN6IDCJAWW7oL19X0G0fYh5u2HU7jl5U3EcBFp7DZ/CnKCYZWO0Jt/1SeZsRr7/30JrP
	5aLvDOnma4LkB5/KtsrOCm9+Js0LXwbf05NJzLI4GhiBu+BdjoxE6V0Bc9LeSLObQmm79z
	rm1c6cJ3SyZ3VY7ixhENh3sNwX6XcuKW4fxreGF4eY5QfVbriv2g4siqlMi5+6RuJmDZb3
	r+ZxUrGQFddYB/AfME7a5uKSs/v2AT1VDuk40ZMWggA5ELbcox3m6FMNBa7zIw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 10 Dec 2026 22:48:34 +0100
Subject: [PATCH v3 4/4] drm/bridge: ite-it66121: make successful probe
 quiet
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
Message-Id: <20261210-drm-ite-it66121-log-probe-errors-v3-4-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

When drivers are working properly they should be quiet. Turn the
dev_info()s into a dev_dbg()s.

While there, also make the chip message more informative by logging the
vendor and device IDs.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/ite-it66121.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ite-it66121.c b/drivers/gpu/drm/bridge/ite-it66121.c
index 727efca3b593..ec67c676a371 100644
--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -1691,12 +1691,13 @@ static int it66121_probe(struct i2c_client *client)
 		/* of-graph not supported, phandle match only */
 		ctx->bridge.hdmi_audio_dai_port = -1;
 	} else {
-		dev_info(dev, "No \"#sound-dai-cells\", no audio\n");
+		dev_dbg(dev, "No \"#sound-dai-cells\", no audio\n");
 	}
 
 	drm_bridge_add(&ctx->bridge);
 
-	dev_info(ctx->dev, "IT66121 revision %d probed\n", revision_id);
+	dev_dbg(ctx->dev, "IT66121 vendor %04x device %04x revision %d probed\n",
+		vendor_id, device_id, revision_id);
 
 	return 0;
 }

-- 
2.56.1

