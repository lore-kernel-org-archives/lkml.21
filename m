Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914728;
	b=1opQ+B6On5zEoKnl9xVlYpTqsVCTXGJS/lnsdtQMh3cIDmw58ToEeyv0bAvQ5Ql//nkE
	 1S8LqWqmgs1rJHrs5+ry/m2rSzrmFAz/U+AxZ5k6yn2DYk2L6HQO0GKZEObW6rukT9OlH
	 hQFFVwjxQtZmum5ZMqBJN7Pz3somS0ZBIG1XEFX/hfFLxgDvzIVUiGo2R5lNw/fKkmpT9
	 8MEFkIYNRNeIKeATHJBMjaJOYaDtNKWsAw+vZKpcUphSeBnb42Es8LOtc4ve4XJ1b2pqo
	 vKUhEh50vDX/xJKylJVEuFWIzdZIaVHNmd7p89tU8UE2Gk3eMHyRIEopeUNd/UsJfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914728;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IaM6TFuwdxK0LpnaoH6Xbm0Ip4cDvbpWZvQbjJpYdk0=;
	b=IVGsY0yfo3wAbWSBBlSr1WP7W60la8/JLEB5ufrjadBST3X3967FMCx64Vlt0bdGvb60
	 Smy/1lm+EMyNY2Giqk4PWpw2EckV6L6BhKQh7m9NJG66soiE14WHsVgHS2qA4tBnbMih1
	 n2LVNGoE+3ln2G7sW02fAUq+KjEf6TK6j1LueRPvn4zgQBd73SEQnIB/PHUXixvnIwgz+
	 b8PUY2I+PQ00iqvzyXWcein8EoeCDjxy6/Y5kGKiZMMWrVLCgXpgtfUNJElvf2R1HidcR
	 EPYUGHJgRTXTFYxcNTi5TmYRAX7CAZxr8Y+ZGPNRgrPmK4nK7RYAz3uncGvo+ritXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wLATJBhO;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3097606A6AA
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3097606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wLATJBhO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 69A8E4E41949;
	Thu, 10 Dec 2026 14:58:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3B1C7604ED;
	Thu, 10 Dec 2026 14:58:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BCBF711ED0BE5;
	Thu, 10 Dec 2026 15:58:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914721; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IaM6TFuwdxK0LpnaoH6Xbm0Ip4cDvbpWZvQbjJpYdk0=;
	b=wLATJBhOz7/gD8CY6C2FfsHfhmt7rljbuN+5W2PjFVvNJgktBF0ckLLHbhPqXoTrNRov7u
	O22sJFoAHT9r7zQsztlqot6QD/3YlO16hhkTBGnNoikNc+/qezJyHb5hPAJTVnxcfXctYD
	Bqs/5k+uNzHecwMk1ZE1xkZuc3eNI95HNH1opyEiNd2uTI9pp84SAsun58kFWNah1Sgm3U
	ZEkTQbyVjWL5ANxD7dkg4XEPbLOuD/mdNdQQQKupo+7IbLvdtY5tdqgDGlVNi3MW40z9HL
	kwZhqbjac7Unmccn4r1+R+Kjcm+9Fu7oel7nI9Xi/AQBjte4zwWqNjfFeP3Mew==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:16 +0100
Subject: [PATCH v3 08/21] phy: cadence-torrent: drop diag_tx_drv from DP
 voltage coeff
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-8-2ccdd4be45dd@bootlin.com>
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

Every valid voltage swing and pre-emphasis combination uses 0x0003 for
DRV_DIAG_TX_DRV. Remove the redundant diag_tx_drv member from the
DisplayPort voltage coefficient table and write that value directly
when configuring the transmitter.

Rename the coefficient structure and table to tp_dp_vltg_coeff and
tp_dp_vltg_coeff_table to match the driver's naming scheme.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 65 ++++++++++++-------------------
 1 file changed, 25 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 367e6d82d3ca..383d834e70ea 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -445,9 +445,7 @@ static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cd
  * coefficients, for particular voltage swing and pre-emphasis level. Values
  * are shared across all physical lanes.
  */
-struct coefficients {
-	/* Value of DRV_DIAG_TX_DRV register to use */
-	u16 diag_tx_drv;
+struct tp_dp_vltg_coeff {
 	/* Value of TX_TXCC_MGNFS_MULT_000 register to use */
 	u16 mgnfs_mult;
 	/* Value of TX_TXCC_CPOST_MULT_00 register to use */
@@ -458,49 +456,37 @@ struct coefficients {
  * Array consists of values of voltage-related registers for sd0801 PHY. A value
  * of 0xFFFF is a placeholder for invalid combination, and will never be used.
  */
-static const struct coefficients vltg_coeff[4][4] = {
+static const struct tp_dp_vltg_coeff tp_dp_vltg_coeff_table[4][4] = {
 	/* voltage swing 0, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x002A,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0014},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0012,
-		 .cpost_mult = 0x0020},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x002A}
+	{
+		{ .mgnfs_mult = 0x002A, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0014 },
+		{ .mgnfs_mult = 0x0012, .cpost_mult = 0x0020 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x002A },
 	},
 
 	/* voltage swing 1, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0012},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x001F},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0012 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x001F },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 2, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0013},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0013 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 3, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	}
 };
 
@@ -1448,11 +1434,10 @@ static void tp_dp_set_voltages(const struct tp_data *tp_data, const struct tp_li
 		tp_reg_set_bits(reg_base, TX_DIAG_ACYA, TX_DIAG_ACYA_HBDC_MASK);
 
 		tp_reg_write(reg_base, TX_TXCC_CTRL, 0x08A4);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].diag_tx_drv;
-		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
+		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, 0x0003);
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
 		tp_reg_write(reg_base, TX_TXCC_MGNFS_MULT_000, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
 		tp_reg_write(reg_base, TX_TXCC_CPOST_MULT_00, val);
 
 		/*

-- 
2.56.1

