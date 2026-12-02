Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224264;
	b=rHHsrKGVhwHjhsv2h3JOSOC2OA7bT4nAJw9FIgsigEX+dbRqtXUqwjHdAdNBE74UJiRw
	 sn8EqFNr6s0OjfeML75fNKQZxnU5Hd8gfrM1dLKCp4SWShRpnlOSV8oGvb82gNpFs7ALl
	 lZspYOu9G+UVgr6bqJsb1anWB8xfzyg470fSrtkpEc+ktbbvZ888xRjhCFDWN6sjg8BE/
	 eR9l5GhiT+LZp8TNVBsjWu88KobkNHd5YwrL1txEH8W+Fl35WCFBL/54KqEXSPgtuw9JE
	 15lMnuwKQlBUZ48NfTUShhYNSj+F+HzlgtslPeJUeKPJFCweBEZYChJyIRKrBcLxeiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224264;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pyzsNCz/8K++B6hOV7Hf9h5kOkMy/6oVd9Rkd2t7dqg=;
	b=tr0ocdCNAjzDoIQ1BTVJwdXve9aY/4etVY1kYhoOMO46THip/ydtgYYEq0XmrCMpiwxU
	 WWsDFM01NbIjFLUqoHebWfoYuMpW0UXDCS7asMh6ZAT1HodIDe1XFEDFEDIn6Vf6ISapF
	 2AgC48q9CWAvpBiXUVig7kIwWrMJasAyYJZvB/2aSM3NwGq1KVv4I6qXKVQy948Gz1vwR
	 nJ6h1G1v0OuBUOcJoKfM3cJVzf3Q4UnZITYjNURC+L3xmgnHvNmz2GolxP0MzTEN7Atbw
	 7L2K4XIXXEq18A7HID0n+ngXbBsRpWSd9NvuHw5qSlFrqVD35nqC00zqLMSPetiX1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TcqEQZsl;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753C5606A327;
	Wed,  2 Dec 2026 15:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TcqEQZsl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F23734E41835;
	Wed,  2 Dec 2026 15:11:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C51AC6075F;
	Wed,  2 Dec 2026 15:11:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0954411EA1BFE;
	Wed, 02 Dec 2026 16:10:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224259; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pyzsNCz/8K++B6hOV7Hf9h5kOkMy/6oVd9Rkd2t7dqg=;
	b=TcqEQZslWL++qlEL3QVAomOOGKfgQ5ysV0ymmEfIvOua7Mx+VEK8f48RSpT6yM02br2KvT
	/WrPj/LI9djHsUuWA5VSIW6v5opqWrtC8HY0FzmfnXr+a6VWLdHHIIwalcr0wm0IRQS6hP
	B+luVC+0xKAtpaWpPTq/1qiJ8+wGjxafKhtbz0sk1RP5PUomFM6EhACV45vGFXAQ55a7rh
	p1E3ns7Mjbx6ICU6z3QPK5hKEVprmW9xBAaQ9I/7Yw/by6TozeZW8GowOfsaB4SirKrAxr
	/eZLBjHLfWZQydLDRiaCrEyQqRsxum4WWJK4NKtZiF4o6Z5CN4VFrR6XbMp0TA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:01 +0100
Subject: [PATCH v2 16/22] phy: cadence-torrent: store clock and reset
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-16-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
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

In tp_of_get_reset() and tp_of_get_clk(), retrieve the clock and reset
handles into local variables and only store them in the tp_data fields
once the lookup has succeeded. On failure, the struct fields stay NULL,
which makes the error and cleanup paths easier to reason about: the code
never has to deal with a phy_data field carrying an ERR_PTR() value.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++--------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 8acba13ab827..9a2621fb3ac7 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2389,38 +2389,42 @@ static int tp_clk_register(struct tp_data *tp_data)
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

