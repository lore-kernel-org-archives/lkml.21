Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957983;
	b=GE4MsyPK8MKAzYPgN0TD4KmXL813SU1j7gV//mFZR9Uf2YHY9oGoB+6vRcFbRw2O9+kG
	 Vdp78F4pHI1m8EuEvp6QDlTxBZuP/Rqz+SYlURZBsirdvlYNrQcFp7QXV9F3Eu0YcP0VI
	 gWIbpJyATBfcW5TKxSwyFxWI8cEWkJ4lMdo7r4ZYP9Sg2g42mfH5Xwb/0Xm5FDaBBp6tK
	 Dc5s7LGrRgmAzZeUIsJTQ9BEr4kRkkZsaKY81U0Yql1qwqOjEDfyTWCmaTuMpohEMD2t5
	 CAYODUtcfUm1KzKKhWMFHqy7DhbZKezjc88kBFj8fWdWP0ior37vilPTh4Qo/A03vJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957983;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=sUw1qcq2vrGMTxDoLUyF16V/94vUHu0q5qlkgNgT9yE=;
	b=0m/WfYufDRDjw0tuh0QsN6dEAVd6pIFfMjWu5zD6mHaJidzv6H4Z2egwwfmxaOCHMiYE
	 IatYuTuWWaBUUAnuXIhlhuBE1WPCPdZUECC4tRlYv5vn9mDT5qirGwHnCAo5ptAgVjlTN
	 +j0Y3gOGa8J8oKDxJLp7d5vjQg6wdMH5JdeHKajUnSocrApaV79XlfZ750xqM/UI9CSnH
	 F2GYMgNEwOWaomTOaLZyPYqvuHzrYDGjgRd/p6xTw+LHvOzb1WSpQoWLeltJ4RmFqa/Kw
	 /FkS0yW8USMvpbIp39W6qG89FIvY3RTRbJw6FCfsySATk17vZCkSBpSnmGv8sG7ZVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=14yAPV4q;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2226606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2226606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=14yAPV4q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D00C3C072B7;
	Tue, 22 Dec 2026 16:46:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 79585602E5;
	Tue, 22 Dec 2026 16:46:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 405F8103C1953;
	Tue, 22 Dec 2026 17:46:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957978; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sUw1qcq2vrGMTxDoLUyF16V/94vUHu0q5qlkgNgT9yE=;
	b=14yAPV4qKMqVf0sfKDdrndOe8++fhCdFR2YUU2EyKSSWnnYcByKqeEL4JQWnYBgBpKIEl2
	1rQEoXdyPgSrHtHWHicVVQVYaaB0es08PR+Gf0zrlGe0IhM9MKyEviO4C54/3CKiIbvoNk
	vIEW9apIlQ0491Wvgp+Xnq/czn5z7F1yyIstZODPUqinAdr1AftZ7jVxib6GDh7x0LdA5E
	GfzpuYzF1yJha/e0ooS1NYnr/fMRSB3dmNkn6B+m4BGssOsJhS3zCi+ohqLeyNDTzANL9k
	7MQeK4e65EofYKUC/MTBA/HgTLKRd6CIYaQUzmCdGJziuhUgqUbtOTaVy1AJBQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:46 +0100
Subject: [PATCH v4 13/22] phy: cadence-torrent: store clock and reset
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-13-5319a401a2e0@bootlin.com>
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
index f3a875afc128..9fa904c2c550 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2431,38 +2431,42 @@ static int tp_clk_register(struct tp_data *tp_data)
 static int tp_of_get_reset(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
+	struct reset_control *rst;
 
-	tp_data->phy_rst = devm_reset_control_get_exclusive(dev, "torrent_reset");
-	if (IS_ERR(tp_data->phy_rst)) {
-		dev_err(dev, "%s: failed to get reset\n",
-			dev->of_node->full_name);
-		return PTR_ERR(tp_data->phy_rst);
+	rst = devm_reset_control_get_exclusive(dev, "torrent_reset");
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

