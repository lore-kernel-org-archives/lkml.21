Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914755;
	b=2Sop3noVXiHohCmOO01kcNTRPWllPI8ESTcR1vm6+BDsFEgGScof9HG/h6zKVgvxUPns
	 Hxdedkeu9oWqSlCFR+G5xYN2KZYRCyjd0G8sULEXlGQK3i56ebuk+3rcohPj3Pax16lnb
	 qedmdseuv4U4/h6O0OwsLRvGuISym6PqD1liX3YUMG+3BofMenHT3N0xNMVkWBoKRkJZf
	 FEcW6Ibcaf1TZUaN0mF26iYRUcDlSoARiLBdVu2Fqec/dGUu1fdUwe5N9tE984kevmF3E
	 Wwz7KudmXotzx/PyanaB1tPmHUAZYsz/3tgGmAUWwqJ2Xb8BgOOI7tCD29goeKKaRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914755;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JaBB8LETUePTkJAVsOgfwNxHqgOcQyg1GORyvaGXf2w=;
	b=Jli/CbhPs0qfOgoCQklaWSEUw3cgxzwSTDWgDag1ivUsIU41lWuv3q5vvz02WUCs/dLh
	 Muv8ccxn7d0+NfBnhAiGC8/DdmlAo9HSrO+RyzPvw35W1IHc5418SpsVJUP5rzKzXiIjt
	 8ph356QuCk5tN+n9RCvui3C5V1odHEMaqAA2u13tK7vd3jyPZl1R/lNpt+7UlvHJiXd7V
	 GoXLGt7oiP8v/RoboDbGSpEEOMVLlp+yxMwQknOtJYyQJ3q4/t7KAFQUZIdo6yeNoou7O
	 cYsABrfbBjVjOop8AfKbMQsXjdoYi9oQDCMMTZ4APbBO7AI8GRyPzWBNDMybczy8qjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qh4HtFrH;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EDC606A6A6
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EDC606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qh4HtFrH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DABB01A1A15;
	Thu, 10 Dec 2026 14:59:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF0AB604ED;
	Thu, 10 Dec 2026 14:59:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 831FE11ED12C4;
	Thu, 10 Dec 2026 15:59:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914751; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JaBB8LETUePTkJAVsOgfwNxHqgOcQyg1GORyvaGXf2w=;
	b=qh4HtFrHgsBs2OzxTlySDbsv6H88PdS+dX1YnACGc64hHQDMDcMV/Dg3Kim1Q1XKwS11yL
	a3eECEroYZ87ByeTzsNGrvPs6FrQU/B+MBlbuSmY/AcMePwSnln2snxo7Ab6L/7ReLYagO
	wehI2g7TjOElZrF7VDVZpPPjAq19nOKSXuZO5SV9loSH25GgWBT0qBoBSPu2Q0kqE3/MYj
	Q9Jw1zOHn5SmTRihm/D4fNLjemZCjW5N2lj27nyR2rjxmU9ZyfOjbC9IjvhanbpSyWCWlj
	/M48pl6jVc/GrIAtt+toM/dQB80/r4Tske9OZdcw/iI9N/IS0LEa9IxFNz929A==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:20 +0100
Subject: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset
 handles only on success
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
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

Retrieve clock and reset handles into local variables in tp_of_get_clk()
and tp_of_get_reset(), and store them in tp_data only after a successful
lookup. A failed lookup then leaves the corresponding zero-initialized
field NULL instead of storing an error pointer, simplifying subsequent
error handling.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++--------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 05ebed86c5db..62fc47e15de7 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *tp_data)
 static int tp_of_get_reset(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
+	struct reset_control *rst;
 
-	tp_data->phy_rst = devm_reset_control_get_exclusive_by_index(dev, 0);
-	if (IS_ERR(tp_data->phy_rst)) {
-		dev_err(dev, "%s: failed to get reset\n",
-			dev->of_node->full_name);
-		return PTR_ERR(tp_data->phy_rst);
+	rst = devm_reset_control_get_exclusive_by_index(dev, 0);
+	if (IS_ERR(rst)) {
+		dev_err(dev, "%s: failed to get reset\n", dev->of_node->full_name);
+		return PTR_ERR(rst);
 	}
+	tp_data->phy_rst = rst;
 
-	tp_data->apb_rst = devm_reset_control_get_optional_exclusive(dev, "torrent_apb");
-	if (IS_ERR(tp_data->apb_rst)) {
-		dev_err(dev, "%s: failed to get apb reset\n",
-			dev->of_node->full_name);
-		return PTR_ERR(tp_data->apb_rst);
+	rst = devm_reset_control_get_optional_exclusive(dev, "torrent_apb");
+	if (IS_ERR(rst)) {
+		dev_err(dev, "%s: failed to get apb reset\n", dev->of_node->full_name);
+		return PTR_ERR(rst);
 	}
-
+	tp_data->apb_rst = rst;
 	return 0;
 }
 
 static int tp_of_get_clk(struct tp_data *tp_data)
 {
+	struct device *dev = tp_data->dev;
+	struct clk *clk;
+
 	/* refclk: Input reference clock for PLL0 */
-	tp_data->clk = devm_clk_get(tp_data->dev, "refclk");
-	if (IS_ERR(tp_data->clk))
-		return dev_err_probe(tp_data->dev, PTR_ERR(tp_data->clk),
-				     "phy ref clock not found\n");
+	clk = devm_clk_get(dev, "refclk");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "phy ref clock not found\n");
+
+	tp_data->clk = clk;
 
 	/* refclk1: Input reference clock for PLL1 */
-	tp_data->clk1 = devm_clk_get_optional(tp_data->dev, "pll1_refclk");
-	if (IS_ERR(tp_data->clk1))
-		return dev_err_probe(tp_data->dev, PTR_ERR(tp_data->clk1),
-				     "phy PLL1 ref clock not found\n");
+	clk = devm_clk_get_optional(dev, "pll1_refclk");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "phy PLL1 ref clock not found\n");
 
+	tp_data->clk1 = clk;
 	return 0;
 }
 

-- 
2.56.1

