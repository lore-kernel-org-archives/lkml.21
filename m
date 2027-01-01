Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775469;
	b=g75WlZgAOaWdXlPplKDLhagrh6qxxIwPFJhVoerEtpu8LezV8hbTTrsgsrebgCo99W/Y
	 flaMD/nPtkVaUBsBwJ0RabT9/A3s46+84Vyrae/pkkRzVQCMkxgq6ImtL2Y+zPABscWaB
	 hYFVzm8E60Mf6KWcwjyBFzUrhfB+0m4FzhuKZfNkXECL5Mthbj7Xjs6V+0LUMYWsRGmmT
	 HQj5hb/Ua+kCwxkqML8vFGAwSGWkmkyqGVdVS8Qjbnpnkz5O4KAHzHEg5rdCDJcx5ruq0
	 oCRZtqIVhutFBmFIs7SOVUBkcbf7qnTRQkZiaI3ob+FkjgO/oSp8T4jA4Hzy9xfwFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775469;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WeGGgZZRCikI4UEJO//JbMw+KdsVrefNK6/2QYv71T0=;
	b=5PT4iGRnnWJSNRrMhzhn6hfNwJDnDJ6bV8NjChnFONkE7ZmS1SxYx6kDwd9zKZBCU089
	 w/hlntizP2btvlulfO//RxZFxNYngIiljCZ0++6RBWdm2ba6kd2sdjUKXMK16PTVIRA7c
	 aCfokwZUSPe4cKsBI5ogONtYfmIRS83MID9xcw0dx8ihJcyjPsRxHu5z6YL9fkeaxOtZm
	 gj9WSY9DDZ8/hs8mGZ+x/gzFk/Jc6nExRHbzAdG4YFRzKh5N+hlgosZ9Z70HSuKszEtrL
	 sBzV4rJL3IQCJGkgOklqthDtiBe9TVY4ysdEswvvwaWU2LSmyo1vO3Cm/espterGzng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=hLKyemM3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PvXUVVg0;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE09606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=hLKyemM3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PvXUVVg0
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 2A0261308F1E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:51:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 31 Dec 2026 22:51:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1798775467; x=
	1798779067; bh=WeGGgZZRCikI4UEJO//JbMw+KdsVrefNK6/2QYv71T0=; b=h
	LKyemM3MqOj/SIvx4QRqdlSXMZgScPyyLPNjop/V5bfia02CTuatlPhzsFPJr9ux
	6KGt0qtVYgiNnUzbr7X2fqdhLWzpPqecMiUtzmR+zfoT6TN+aHmK0UJ8NC5ndYV9
	NOPniuOl97HWmlw7AoJbii/9rwglZrrxR3AGtLcJM68xnDw0lXdBJS+SYH2TlRKs
	7wHKlC6W5NFoVGcxV6dawNfbWvHMjiyvD4PH7XvN9rTs2dcXoLYRBFA6TqZ9fwpT
	8l5h//2tf6AhirTwjD/0Tg2g49xkpBzPAvSCd4tIU3D3/z98lVFfP00qdHUf9k0w
	F6a9ukWS8Q+ssCrvQlbEQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798775467; x=1798779067; bh=W
	eGGgZZRCikI4UEJO//JbMw+KdsVrefNK6/2QYv71T0=; b=PvXUVVg0K45XTPWV5
	28K1Ylzj/TgDyZKjkemichmGPNDDBbUI1ebxSOHExBKfciIafBrCwiO0ceEig2EW
	mEACx08njPwEXtSKFW/wlJ4OMRsdMH4jeDK1qqECIlnzw7wQPi90QwUDzPeWRh2l
	5zkaa1eJF3qNbYBTYsZKCCNu+9+j28YS9wvHCgxhVvLYEV7ZUcKc6Nn0tcn1R41C
	MkdU0YYVME/lq7pHlZqbbU+aO/H+uejScDtVzLTUke7pUJJKMQ9oNqJPfTDuLOkR
	G0wisBOLXlK0svvvzuKYVOFjDPmXmjC37IT6x+o5q4ctqW9UKVTT8StTG2x66J5I
	dniPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798775467; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:lH/MHo7BJ0WLdO10wIy2SkJ0Lxs1L/V1nJ9pk7spvltblsD
	nk7PwFNVnxuzj4ldDmrGLzR3xqP+NzELHMaWD2dG5LY4qcRVC5fTltxU/S65tiF5
	Nw1yIcjyfEd4SOgiaexFZyOxCjPpTCDnPbyPQA8dfbUQCCGx/yvnKmwwyuC21IHU
	JIS/MiMVf74HbEp6tiHB9F/JQiGZ2oCx1TvSWSxfmq+dEpBXwIC5wgrr0KtFgKH/
	g0I7AYpblM9bwSmdlArkw3gFz5zuQCk/4ZnGt4leYzGgQSmRo4TnHkuy1KX4dHTw
	pawsqKrRJ2pHH5R/ENGfmtu7VxN2oNAGl8eCZ/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:u34nlKmRIgdId+DTViPqFBvF+kt5fn0q1bV6ZyB/Q+k=:O1Hw9GNOCp3tMu3GuU8DxG1PJh5HjSw593RKGygTLoA=;
X-ME-Sender: <xms:qyI3a3uVdij9jhiUozlaOu7kRfxGECQAd3q4ZHdy8NCFZOf_ZYp_Ng>
    <xme:qyI3a5KV3cqXXHsXZPOl0rCEPfFZLQ2bgu3Xsq7foodY1dHJ5MYsETN1RXtc5rVG8
    awEMbz6edDNf3fdgsWIvM3uDuD6HFzUxLXuZPalTe8vgvtRgVn5QbCO>
X-ME-Received: <xmr:qyI3a4-vBjvzPgrVAtgmq0Rrin3NhdJ7tfLiOIKNK-G2dgJOuTTmOgCmou85vL70gKUI5kt7mpbg_0vPbUsa25OE5VP12o_ucXVGZQo>
X-ME-Proxy-Cause: dmFkZTE45jM6XrpCqzkqNpEqtwmJTombacVqbJlP+JBSu6rzc/yDmwGurf5oX1n0B/wo2T
    928m9tGiz8VpTQ1sgQ+FH+n4FNwEC8H+9JoGsMW/0nuZbzOoloNFqDhlZblTRU0GbO7wN1
    +4GCTGGHng+x2UKFdTGXERnBYYp9rpPQ8pScMdj1PKMtJzKjMYtCy7rz3eTJpSJq4z4aUs
    2MRWh6TE3recphmYLulU5ATfCqjYbhcB3yp4m0aDQMnU8w6ZDXExWfjxvxIDcbsclVyedW
    j+uYPoffs+wIv5KrzYDUvG44SbzOsWeZQHEZkKXsIq1rYz8Rx7YIY4DDG83f7skS9Si/kE
    tR1HyW8xmQ8TyYj2pnGO/T5jzaBFudb8Ysw0JVnerV4z0dHG/F+bGdG9RdwR5CnUX2i0+D
    aZP2kZiSahIHQO7Pw3T1DKxk9/1JdnXmj8yI3nmEsAlTVtpvmFtlEHSV08nuDnm4+JlacT
    ngy+bepwXHkCpw6fmPoEJtXcd19YBz3gx2B4n3MuqmNj02R4mTf2Abr1g2d+HPc3DJ7LNe
    kDxWHbmP8ZT8e/g7O0YUFMuDuJa1lqpnFcYbDzKoRzZbl1Ia8w3vr5D8jXoNUXtxtNz5Lu
    +OVH8dpMTn8ZE+eit5XUxa5RKFkJCZg0elgWE4E7fMZweaerkcJPgMSd6EZQ
X-ME-Proxy: <xmx:qyI3a6yZtE8RVIs-st69rDgD841z8BMEEh3ORGxjhU8iaBrLWNUVhA>
    <xmx:qyI3a95RYHiXbTA1T7eAFMeDRfCJGqvl1ekeuv8ZqA3sYvVBvldBuQ>
    <xmx:qyI3a59KoVUuy_UtK6x5YyQLULzZ2yeJwMvpyecxDkqeGKMML0znWQ>
    <xmx:qyI3a6pd2J4UJmXbWCFt__N1EmX2rsh9uggu6HknNkgqWVcLeLz3dA>
    <xmx:qyI3a4IssMI6Or4J7CPM3pTf5DCamt5vEO8R3WGFC90moTGdbcC_PNzr>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 22:51:03 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marc Titinger <mtitinger@baylibre.com>
Subject: [PATCH 2/3] iio: adc: ina2xx: Use per-chip max_register
Date: Fri,  1 Jan 2027 11:48:31 +0800
Message-ID: <20270101034835.3000344-3-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101034835.3000344-1-yuti@eastwillow.dev>
References: <20270101034835.3000344-1-yuti@eastwillow.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

INA219/INA220 define operational registers 0x00..0x05, while
INA226/INA230/INA231/INA236 define a contiguous operational block
0x00..0x07. Narrow max_register to the valid range for each family.

Split ina2xx_regmap_config into ina219_regmap_config (0x05) and
ina226_regmap_config (0x07), attach it to ina2xx_config[], and move
the chip->config lookup before devm_regmap_init_i2c() so chip->config
is initialized first.

Fixes: c43a102e67db ("iio: ina2xx: add support for TI INA2xx Power Monitors")
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Compile-tested with ARCH=arm64 W=1 (0 warnings). Tested on Orange Pi
5 Plus (RK3588) i2c-5 with TI INA219 (0x40), INA226 (0x41), and
INA236B (0x48): debugfs direct_reg_access rejected 0x06..0x08 on
INA219 and 0x08 on INA226/INA236B (-EIO) while valid operational
registers remained readable.

 drivers/iio/adc/ina2xx-adc.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index 7228c370192e..c0d6ab8e54a3 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -43,8 +43,7 @@
 
 #define INA226_MASK_ENABLE		0x06
 #define INA226_CVRF			BIT(3)
-
-#define INA2XX_MAX_REGISTERS            8
+#define INA226_ALERT_LIMIT		0x07
 
 /* settings - depend on use case */
 #define INA219_CONFIG_DEFAULT           0x399F	/* PGA=1/8, BRNG=32V */
@@ -111,10 +110,18 @@ static inline bool is_signed_reg(unsigned int reg)
 	return (reg == INA2XX_SHUNT_VOLTAGE) || (reg == INA2XX_CURRENT);
 }
 
-static const struct regmap_config ina2xx_regmap_config = {
+static const struct regmap_config ina219_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 16,
-	.max_register = INA2XX_MAX_REGISTERS,
+	.max_register = INA2XX_CALIBRATION,
+	.writeable_reg = ina2xx_is_writeable_reg,
+	.volatile_reg = ina2xx_is_volatile_reg,
+};
+
+static const struct regmap_config ina226_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 16,
+	.max_register = INA226_ALERT_LIMIT,
 	.writeable_reg = ina2xx_is_writeable_reg,
 	.volatile_reg = ina2xx_is_volatile_reg,
 };
@@ -131,6 +138,7 @@ struct ina2xx_config {
 	/* fixed relation between current and power lsb, uW/uA */
 	int power_lsb_factor;
 	enum ina2xx_ids chip_id;
+	const struct regmap_config *regmap_config;
 };
 
 struct ina2xx_chip_info {
@@ -162,6 +170,7 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.bus_voltage_lsb = 4000,
 		.power_lsb_factor = 20,
 		.chip_id = ina219,
+		.regmap_config = &ina219_regmap_config,
 	},
 	[ina226] = {
 		.name = "ina226",
@@ -172,6 +181,7 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.bus_voltage_lsb = 1250,
 		.power_lsb_factor = 25,
 		.chip_id = ina226,
+		.regmap_config = &ina226_regmap_config,
 	},
 	[ina236] = {
 		.name = "ina236",
@@ -182,6 +192,7 @@ static const struct ina2xx_config ina2xx_config[] = {
 		.bus_voltage_lsb = 1600,
 		.power_lsb_factor = 32,
 		.chip_id = ina236,
+		.regmap_config = &ina226_regmap_config,
 	},
 };
 
@@ -986,18 +997,18 @@ static int ina2xx_probe(struct i2c_client *client)
 	/* This is only used for device removal purposes. */
 	i2c_set_clientdata(client, indio_dev);
 
-	chip->regmap = devm_regmap_init_i2c(client, &ina2xx_regmap_config);
-	if (IS_ERR(chip->regmap)) {
-		dev_err(&client->dev, "failed to allocate register map\n");
-		return PTR_ERR(chip->regmap);
-	}
-
 	if (client->dev.of_node)
 		type = (uintptr_t)of_device_get_match_data(&client->dev);
 	else
 		type = id->driver_data;
 	chip->config = &ina2xx_config[type];
 
+	chip->regmap = devm_regmap_init_i2c(client, chip->config->regmap_config);
+	if (IS_ERR(chip->regmap)) {
+		dev_err(&client->dev, "failed to allocate register map\n");
+		return PTR_ERR(chip->regmap);
+	}
+
 	mutex_init(&chip->state_lock);
 
 	if (of_property_read_u32(client->dev.of_node, "shunt-resistor", &val) < 0)
-- 
2.53.0

