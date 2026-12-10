Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914740;
	b=YQp+Iu3V+TESkkacvp3H+q3g6QlzB+GNQcrxcxrXR2FP03EH84ke8VbBasxtsjks3h9K
	 Yd57ZzBBQB5qahmOIXzZ+2DTprAwGfTPwAUVjS4STHV6FrtrzJSmoOzcYiqkjJOBTMWfA
	 XOkDetj5/dDiAbskK4YSs6dfXV/z6az28cE/L74/9kjynzBdUSLPcizr1M6qUm/zwNtq8
	 mkTP1NuftW7CkSrdhJ+9fO/Z8iAYZsHTUisl8afuW4uBhDeVmGr3kxY78XRlh9jFX7Ft+
	 WaZt3JJeXpULk4+e6Xn5gVj36zszIAIF3HRU+C/KKRzQRzjRZIzxGf8cQjS3Xa0fQMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914740;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=yW6bxa+oYDRBO4vv+sLG2d104X3K20wJ8+OjtpHArQY=;
	b=Vso/g0TdGnJwjkg8O3HOrw+NCZWO15Tl+sS0SiEqurIl1Tsb+Cx3OVlpaVKumrwTe/3j
	 /SCSoQfslXx4fNhSm9Tc2z/AMxatuKdt0AQEx/CGF0nvwfgINH6CeHD5Klr2JaorV7XMe
	 K+dn9+Sp0X3k3a2Jm4Y4WFVVHunETPdXxrbPLpMBPFcjosMGFfETejZpuWhbQjCAH0fr6
	 QzPEwyBMw8+FWgh3Vvkr6KMS2Rp72xEhKYYQgQqk6BSk1LvWTEi2W5TKm2Iqsjx6Q/x4H
	 J80ztTGems5Zk2cUEAwMa3K5BQyByj8dDQz15AjhymzflXmfKXBYtugNhb4SNpRQSBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KkaXugrs;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5570060A2624
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5570060A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KkaXugrs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1E3501A1A15;
	Thu, 10 Dec 2026 14:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DD3FD604ED;
	Thu, 10 Dec 2026 14:58:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4352511ED12C4;
	Thu, 10 Dec 2026 15:58:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914732; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yW6bxa+oYDRBO4vv+sLG2d104X3K20wJ8+OjtpHArQY=;
	b=KkaXugrs82FU3oQKnLriVghsJZ0E21Wg3R4yreuqZ+A76165Zv4gxy5ObbuJ4NJjGF0rA8
	ar4kpNuNQUb1YriwIQINk1TAWMajvcCwOB1EZVrlpgLFjel+H3STmXcJC78dKClZry6J2c
	o5kG5dlEzSE1EUHLoosz/mBpW/4xJLdqYrzw/eubOfSwf6ojf44JwfmLw+Se2PmtHzd1Z8
	q/UyqaG8mv1CW4zj7tt6fltzgQ2E33vBYNUwUWvcOdqOE1vZkc1YNlo6rzeXSz4E0KU28E
	Mn7fPhx5O0RXoznRyTlaFOsGpZiodwT4gaV06CDbX/uWz/waxXwgCn3mAWPSCw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:18 +0100
Subject: [PATCH v3 10/21] phy: cadence-torrent: use
 devm_of_clk_add_hw_provider()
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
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
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Use devm_of_clk_add_hw_provider() instead of of_clk_add_hw_provider()
so that the clock provider is unregistered automatically, both on driver
removal and on a late probe failure.

This lets us drop the now-unnecessary cdns_torrent_clk_cleanup() helper.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 50f5b8442f5f..a9cc6fef87c7 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2383,17 +2383,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 	return 0;
 }
 
-static void cdns_torrent_clk_cleanup(struct tp_data *tp_data)
-{
-	struct device *dev = tp_data->dev;
-
-	of_clk_del_provider(dev->of_node);
-}
-
 static int tp_clk_register(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
-	struct device_node *node = dev->of_node;
 	struct clk_hw_onecell_data *data;
 	int ret;
 
@@ -2422,9 +2414,9 @@ static int tp_clk_register(struct tp_data *tp_data)
 		return ret;
 	}
 
-	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
 	if (ret) {
-		dev_err(dev, "Failed to add clock provider: %s\n", node->name);
+		dev_err(dev, "Failed to add clock provider\n");
 		return ret;
 	}
 
@@ -2798,7 +2790,6 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
 clk_cleanup:
-	cdns_torrent_clk_cleanup(tp_data);
 	return ret;
 }
 
@@ -2816,7 +2807,6 @@ static void cdns_torrent_phy_remove(struct platform_device *pdev)
 
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
-	cdns_torrent_clk_cleanup(tp_data);
 }
 
 /* Multilink PCIe and USB Same SSC link configuration */

-- 
2.56.1

