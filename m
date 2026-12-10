Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939359;
	b=ONcgx/CBZUfpP7kgLzDdKdRpt4K/q4m8Ay1/D40d2Gd6jaV11qnTh8R32XzhS4XKwO6l
	 4Hf12rr737RHqHG7VACI4hs7mLMuIsEuEP5yaL/P+zj8XmUdUBp44w2qkEinrLIc9yMQ3
	 3IOa20d/IjjiodBshtObeP9nHmw7ZIPwCK0oA7E/5EAw8SAqvCsejIAeJmCHHMmsqVIOp
	 8cCAGxeb10gUUW2W48bOwiGBRGM5oi45N1PjyQgArsJVPrLtQpYF2iIdVpJPIvuXM051j
	 gWOtXFc/jMMMq/gaiOBxcTBoQWeDBfByKvG/Lfyo+AxUeGfZcXPF/9NIIzQzy+HPrRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939359;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=nnqEJlYJC/hesybPSONH2R3eX2l0gQVr3AIaFt8s1JE=;
	b=l2wdLldoL3ydJzo/WpSgqYmOBwmCNPrABgkXwiyzrnhS01+s5NerRoTTb6lMoL/NrF8W
	 ejkKKtwoc8HvauCp8BxzClMTmibRUpQ1IMxdVTCSEnngP+HwarY7Pm8TJ8KLw4i0Gek8k
	 liDFFV7DHaPBqwBdytEfflWe+LCGm6LMNa2R9gUkPirZQeNM4HvTQ/BzLugqi9MIGAl8M
	 vQL5CaeQRBJ0/PFV/M64/BRVAXV8sXHkyVFiqm6Jzpj4mcEgtLk/JSQmTgsLdwiXb6Fv3
	 ZqwwVddV7xoxGSFPZpgHmHnm/8YyJhJQipqAmq2mqAN2/7hQ17zuVAZfolLkEt4ZdgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rOjbxXhO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B02D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B02D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rOjbxXhO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 434751A1A28;
	Thu, 10 Dec 2026 21:49:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0FF3660861;
	Thu, 10 Dec 2026 21:49:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29A3211ED136B;
	Thu, 10 Dec 2026 22:49:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796939351; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nnqEJlYJC/hesybPSONH2R3eX2l0gQVr3AIaFt8s1JE=;
	b=rOjbxXhOi2VmMCvjU9tL98Jrx0YM8eY8AzExdjt3V4kvvAtrV+RPiy5yPyynbr+ZdyCH8+
	kpcKUp/dn+y34Va8ksYe8jNo35hOm53IO0KQlOYSPW3KfFmWBZcETlM1e/FXBMIMuMmzBs
	qp16pGaFrFGL8VAQpUo2UYgVpzaTWkZWgSF3ObXUqvvo2ukJaaWX9MXHqBmO0P0hPp9PmD
	Tpzhaocwy79gADyq/GDaMnsEuD6bfgeoOcMEMjSHZo76ld9Q1WiehLdikZng7ssMUimXDT
	zSgSIP7aLbmhuqprDlhb61e/CtlNNyz6LlaS0YU0cMRjnz4ASOQHyDY4aB6OaQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 10 Dec 2026 22:48:33 +0100
Subject: [PATCH v3 3/4] drm/bridge: ite-it66121: log an error if the IDs do
 not match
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
Message-Id: <20261210-drm-ite-it66121-log-probe-errors-v3-3-aa52866e5416@bootlin.com>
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

If the IDs read from the chip do not match any of the known models,
it66121_probe() fails silently, making troubleshooting unnecessarily
difficult. Log an error to clarify the failure reason, showing the IDs read
from the hardware.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

---

Changes in v3:
- use %d for the revision, to be consistent with the existing line logging
  the revision
---
 drivers/gpu/drm/bridge/ite-it66121.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/ite-it66121.c b/drivers/gpu/drm/bridge/ite-it66121.c
index eb45c245cb81..727efca3b593 100644
--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -1659,7 +1659,8 @@ static int it66121_probe(struct i2c_client *client)
 	}
 
 	if (i == ARRAY_SIZE(it66xx_chip_info))
-		return -ENODEV;
+		return dev_err_probe(dev, -ENODEV, "Unknown vendor %04x device %04x (rev %d)\n",
+				     vendor_id, device_id, revision_id);
 
 	ctx->bridge.of_node = dev->of_node;
 	ctx->bridge.type = DRM_MODE_CONNECTOR_HDMIA;

-- 
2.56.1

