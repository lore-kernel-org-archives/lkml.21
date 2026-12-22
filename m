Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957978;
	b=O2OMy6Tm+xsCihRmi4ebnH1r5sVgvvLB7tUwCa3ewaQmv3iTKvo9/bA0GMp3pmN4H+Rc
	 Z9/3Y48BERC6BGn2Q086oGUP9V1mNIZnkRpRF/OeoOh9Yhi73rRuM3zKjZC14bAacLRfI
	 wGNQ7GUmmpAg5IoGciqHkEAxebk80NPw9pGqYiA7+xL/s/x8USJ4xR2sqTd0Qij9qXvSL
	 2o/B3OzHr3tq7VS0mUd6YRCMLZcxHU7ynNFl3DuwGiS0CwXO3Yd6zeEIv/MpTLoLMkqFk
	 Y6brYJ4jIOJ+P513VitSCMJf4y7hXuTLuhuKkgOGJYeWW/+nwM7ljgQnlqSgItSOCeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=24t+KFZ4n9MZLa8F9GHkQrPWLc5HUfjB6VcvDbZF7g8=;
	b=F/VMQE52cGn1muD8L77JZkMe1/G5dHu0EwgFWizeRDE6Tutj+p5iTNMv1p1naEpdL2T1
	 PO72+27N5xWi5vKROsjeP0cGzEqALci30txDp26wfXOTfn9b7/NuxC0JUeqy4v/VIAXkN
	 IxQduSJNne+rWicPrEp8xSArw3YdYY7tl5SvFDSMtUP/sPYsxwExJF/33K13SqJtSvNzQ
	 wnNa54OcFZ9lsQP8noV4Fs9LixKtnOZ/EJpshHdg42DIArxo3ZIPNb9JLrqpVlf5NCK3F
	 20YSFgFvx4nDqwNs7kUqkXVqMEA61B02TUHVmfTZ7dQuNt+q5YnJg2+5RTuImlFS5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xubQ4hyq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD4A606A31A;
	Tue, 22 Dec 2026 16:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xubQ4hyq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4FFE81A1B87;
	Tue, 22 Dec 2026 16:46:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 23ACE602E5;
	Tue, 22 Dec 2026 16:46:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33082103C1A0C;
	Tue, 22 Dec 2026 17:46:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957973; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=24t+KFZ4n9MZLa8F9GHkQrPWLc5HUfjB6VcvDbZF7g8=;
	b=xubQ4hyqlruxVRYTC6+HnmdCpT62C2Vv6te12/tLT7ubV+9ZtC7UJ3UeWjY0rQtRDuviYS
	xGL15mKAZz3sP5pS/IcfcS2M/e2o8pE1xA5KCZwtTvCfxU4fGlC968UveJD838nIaadGu9
	dT0gF577g/G3uoixJ9fPbFiv0EiT4rqRIM1ny1H66ugVuaWyTQn1oXHGWNcNZ9KpEfj0JT
	cijH6cpOuVjVD5qv+vu377KAR8E4XlfEcC9+f2FaIKpPWDp+XBqwkt9uf9J2LoZBkA2kQL
	4H4NzyF2bOb2b7/qi58zpKCIJUSDtA69+dVMrpQ/nUQ+lsG/kWQXWwAwr7B6YA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:45 +0100
Subject: [PATCH v4 12/22] phy: cadence-torrent: get the PHY reset control
 by name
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-12-5319a401a2e0@bootlin.com>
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

In v5.10, commit 4feac940ec14 ("dt-bindings: phy: cdns,torrent-phy: add
reset-names") made reset-names a required property, and every Torrent PHY
node in the upstream device trees, all added after this commit, declares
the "torrent_reset" reset.

The driver currently requests the first reset of the device with
devm_reset_control_get_exclusive_by_index(), relying on "torrent_reset"
being the first entry of the resets/reset-names properties. Request it
by name instead, with devm_reset_control_get_exclusive(), which is
clearer and does not depend on the reset ordering.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index d3988051a74e..f3a875afc128 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2432,7 +2432,7 @@ static int tp_of_get_reset(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
 
-	tp_data->phy_rst = devm_reset_control_get_exclusive_by_index(dev, 0);
+	tp_data->phy_rst = devm_reset_control_get_exclusive(dev, "torrent_reset");
 	if (IS_ERR(tp_data->phy_rst)) {
 		dev_err(dev, "%s: failed to get reset\n",
 			dev->of_node->full_name);

-- 
2.56.1

