Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957970;
	b=Ii0TSGo271Ozj4uxJWUgDN3ILDhqQEv4uARZUgnrLDNJPfhnRjca0vaofmV5sOa/TP7V
	 N5XsmX0SgvwvuP3ihr25ORTh/sFWlOaSPe9I9Hu7xh8hswjw4Ccu1KjXIYq8z73uSfYdD
	 OzFZKfGbLYQtdLP5KND7dstX4r5mQWRkVVI5DVLRqB/6rdSE+LLE0pkIA4ENoGQrGnNZ2
	 VsJOYwTuu6MwBxdzq1DnPSXdQoax3mtYYPs3K5ajMeDsfitx1v0eRMq4SAXxkwDQjtZzQ
	 3p/IloQ0xiIbuMzYG2prZ+s4wRia/1Jl0Zn/o05+hcNHiIcgSa/bIhcX1ksVGv5PIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957970;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=2UTGQK7P8ZpqXDEsIj+Yl46LjVfd1jdGWxa2/+8TjYI=;
	b=HuTiNF1jzC0wlQ87CTESfmHDeZlaPhf08XagqTyNkhUFUb7PKh2Q52gnec38WQnX/mJq
	 YLvgZBRm2o7wCOAjb6f51TyU1ERBns6sFi6lqVtkUY/U4tvZ5/vKkgwn/47V5rWWwvNAp
	 pnVUYWNxEkz6F484xiurb2RufJdDPhJaZsJ3JDM2Q+1ze/n4kVL3oGYN5YFfOvJ/2ur9g
	 HZPjFA0qxKpINvSVOUIC4SUGG2BvRi8NNuAE4xCDQK4Q9o09vxjIxPDHGX8UoqFqM5UB+
	 dYXBT8ogKuwI6oXz1EsFC22nmnswHWxWWESwLaFq9mUyGNSiHlKZURklFwgpPmzNoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCgfvvTQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84817606A336;
	Tue, 22 Dec 2026 16:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84817606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCgfvvTQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 487201A1B87;
	Tue, 22 Dec 2026 16:46:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1ACB5602E5;
	Tue, 22 Dec 2026 16:46:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A0A7103C1016;
	Tue, 22 Dec 2026 17:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957964; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2UTGQK7P8ZpqXDEsIj+Yl46LjVfd1jdGWxa2/+8TjYI=;
	b=LCgfvvTQ3aaqVLJC/zAlfeeX0pXNZIoKaaiZvzclEVWaKWgo0YzsL1zDQfL5qA6ZN/0bB7
	ksjUUQbr+qdHjuR0kdFpGVKyGxSZEEfDGJWAvCGKN0S8GYXCk3uSUShwi55OEWV0H3Yd1R
	YKTJt324VJgvsiXM6/tca9M1J722Xqg9/+iCE9DGhbjfxQiDPYqzNJS7lICP09xbg3ai9D
	OptG938sUQUhKkIpDbr720TXYxdZW2l3/n+L3MkZjja5/FdpcTcqGBrXiYlh3cqnleKZ1Q
	p/X00jjjX6MiqeKyrwRWE6P59OoIvFNM3m9I+tXhmJyBAWZG3acZIroIXWzItQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:43 +0100
Subject: [PATCH v4 10/22] phy: cadence-torrent: use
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-10-5319a401a2e0@bootlin.com>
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
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Use devm_of_clk_add_hw_provider() instead of of_clk_add_hw_provider()
so that the clock provider is unregistered automatically, both on driver
removal and on a late probe failure.

This lets us drop the now-unnecessary cdns_torrent_clk_cleanup() helper.

Only register the provider when the device node has a #clock-cells
property: unlike of_clk_add_hw_provider(), the managed variant falls
back to the parent device's node to look up the clock provider
information. Without the check, the provider would be registered on the
parent node when it has #clock-cells (e.g. the WIZ node that is the
parent of the Torrent PHY on TI K3 platforms), shadowing the parent's
own clock provider.

Not registering the provider on nodes without #clock-cells is safe: the
get callback is of_clk_hw_onecell_get(), which expects a clock index in
the consumer reference, so no device tree consumer can reference these
clocks without a #clock-cells property anyway. Platforms that consume
the PHY refclk, such as the PCIe host controller on TI AM64, set
`#clock-cells = <1>`.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index f468e2a58d35..fb7239a40c2b 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2384,13 +2384,6 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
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
@@ -2423,10 +2416,17 @@ static int tp_clk_register(struct tp_data *tp_data)
 		return ret;
 	}
 
-	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
-	if (ret) {
-		dev_err(dev, "Failed to add clock provider: %s\n", node->name);
-		return ret;
+	/*
+	 * Only register the provider on nodes that actually expose clocks (#clock-cells).
+	 * Otherwise devm_of_clk_add_hw_provider() falls back to the parent device's node,
+	 * which would shadow the parent's own clock provider (e.g. the parent WIZ node).
+	 */
+	if (of_property_present(node, "#clock-cells")) {
+		ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+		if (ret) {
+			dev_err(dev, "Failed to add clock provider: %s\n", node->name);
+			return ret;
+		}
 	}
 
 	return 0;
@@ -2799,7 +2799,6 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
 clk_cleanup:
-	cdns_torrent_clk_cleanup(tp_data);
 	return ret;
 }
 
@@ -2817,7 +2816,6 @@ static void cdns_torrent_phy_remove(struct platform_device *pdev)
 
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
-	cdns_torrent_clk_cleanup(tp_data);
 }
 
 /* Multilink PCIe and USB Same SSC link configuration */

-- 
2.56.1

