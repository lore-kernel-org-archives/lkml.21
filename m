Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957926;
	b=c7sjRzAnbLDYIStpcwXCn1B+vq5OE6xyBp0DuiCPFaUQ++/YDHkpn2hOjg5ZMw5d7y1o
	 zWEkm+1Z2EBtN62lo36X56YwMz0DR0v8bPnrsiovYVRoF++XiGdEvRO7DczkOKZa2VMql
	 fzN/ZkpBluqQx1apyqyjvpXsOYqoTYLMivBHxoCiT7T3KMSSksdnN6mctpJc+UwXma2ld
	 bttFu+FrXjCZq+ZVQiW8OKtVyM+gT1fl+LqFPLEJOPURi3vGLTXsQc7Fo8P3UBHpOA6v6
	 5N38cUJKjIulgKEDtL8fIi5mUF32KMAf5n2xpq23t/GcEp3Xpa9qwD0FnWWljooYluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957926;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mfJ4ppwZtC6bbTdK0pse9T79r+wDlGB8SQeOJHstPXk=;
	b=fJQH53OfNrieQsPTiX7XuawlXwns2ZVLUI+t/GVyHQjGhXxgne4yeeJXH+6035NCcCoU
	 5dVjZlJIXJWsBISNoW1zt5S8iVL6NBuh+/5A3au15C6H28r4rZBSS9T4bPXd+g4JPZ1pM
	 PY+eUcZj4b1yszrHVJ6pz7NOVN7zYtD75Ek4AimVZTg0PWXSRpvcL7pvScuDCFxGm5pF0
	 zLEDaWwzw8yt9z0RFrJsxQD1GHj2WoVryE2z9ULYQ2ue2PQ66eL6QTbs0kyGsoONd8My8
	 LS6BfzKpjZvJczZBNn7NGJ0pKU7suPhcSAiRhwaR4DTRoS/09c8ULDl4wkB4JQhgC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rMqDYQ2q;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841B4606A339;
	Tue, 22 Dec 2026 16:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841B4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rMqDYQ2q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 284704E41A69;
	Tue, 22 Dec 2026 16:45:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFBE9602E5;
	Tue, 22 Dec 2026 16:45:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A0888103C1953;
	Tue, 22 Dec 2026 17:45:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957918; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mfJ4ppwZtC6bbTdK0pse9T79r+wDlGB8SQeOJHstPXk=;
	b=rMqDYQ2qLAM7FmMi8/6dBjWVJr6IW68JfRCiEhyxISg4I1sK/Oq7AhGINGpPwx7kp1FDCJ
	if9Wbr5tfOlI9TU7mkiUmymbml28Npq7jS4W8CoyP7AP2xhafmRV74z+2sKp+CAV7IKehX
	UsR0bjz+6EydMQ+6/90tgrSd63JCqjU69dwfB7MtnbOmZrvjfX9etQjUShmDOWr5Ork7K4
	6UURBTgVcnrDuHTQLqCQLgeYx1/QtXkF3lgL4h0DGKZ0pf7tW+1Dd4jNzC3q6uhrWWRnv0
	R+XPak3ojULz3EyiP1SbpuSld8yTiXo3GzXocp3FG8YUDRhtYJu6+UqCmsf9Rg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:35 +0100
Subject: [PATCH v4 02/22] drm/bridge: cdns-mhdp8546: Power on/off the PHY
 in probe/remove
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-2-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

From: Abhash Kumar Jha <a-kumar2@ti.com>

The driver currently calls phy_init()/phy_exit() but never
phy_power_on()/phy_power_off().

Follow the PHY API guide's recommendation to call phy_power_on and
phy_power_off along with phy_init and phy_exit respectively to be
compatible with different PHYs.

Signed-off-by: Abhash Kumar Jha <a-kumar2@ti.com>
Reviewed-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
index f47717bd1079..86e850a4752d 100644
--- a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
+++ b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
@@ -2369,6 +2369,12 @@ static int cdns_mhdp_probe(struct platform_device *pdev)
 		goto plat_fini;
 	}
 
+	ret = phy_power_on(mhdp->phy);
+	if (ret < 0) {
+		dev_err(mhdp->dev, "Failed to power on PHY: %d\n", ret);
+		goto phy_exit;
+	}
+
 	/* Initialize the work for modeset in case of link train failure */
 	INIT_WORK(&mhdp->modeset_retry_work, cdns_mhdp_modeset_retry_fn);
 	INIT_WORK(&mhdp->hpd_work, cdns_mhdp_hpd_work);
@@ -2378,7 +2384,7 @@ static int cdns_mhdp_probe(struct platform_device *pdev)
 
 	ret = cdns_mhdp_load_firmware(mhdp);
 	if (ret)
-		goto phy_exit;
+		goto power_off;
 
 	if (mhdp->hdcp_supported)
 		cdns_mhdp_hdcp_init(mhdp);
@@ -2387,6 +2393,8 @@ static int cdns_mhdp_probe(struct platform_device *pdev)
 
 	return 0;
 
+power_off:
+	phy_power_off(mhdp->phy);
 phy_exit:
 	phy_exit(mhdp->phy);
 plat_fini:
@@ -2424,6 +2432,7 @@ static void cdns_mhdp_remove(struct platform_device *pdev)
 				ERR_PTR(ret));
 	}
 
+	phy_power_off(mhdp->phy);
 	phy_exit(mhdp->phy);
 
 	if (mhdp->info && mhdp->info->ops && mhdp->info->ops->exit)

-- 
2.56.1

