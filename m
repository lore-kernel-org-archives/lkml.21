Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773173;
	b=o5L2ikOMta86teRz50elytDRNWy3UipZNIE8IqlYgpZmuiW5lloTwXGtP7zk8ZIr75jp
	 0JtK0V97+xlrB1qlhcZpmM54ukOIuw84BBznjIQD7p7+QP2thodUINUUDHmKb5MjQu1s3
	 ucxvEb+wVibNvUTojU67nHDPdiPPGhq8zbL5B5LdLCm+qza1zxsIv1564aFC6gpxNwP9C
	 lsnJAfQKcBwucvotIdaqO6jsRRtx/Unt7qMKr5DiSLNG+JFzv0lwUHLVB2Z06EwGrLgqo
	 ERBjobATqSbJ4AZMaqiyyAg2kPARehxPJdCL9axHGGlGoj2U635qFRdKU+Dg7fWl76w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M6YIL2BIYMn/JA9psMjii7jj/RRcETMShMY3Nkm8VPw=;
	b=JB26zgK1JVuOHRUvfcvq8kySPy8eseDyw8zRKVIY/V4pCUcerCe75lH9vASS87uXfFPK
	 O/8J7/a1yqU3jK35jQ1XHGjcTi3VstlLxM0aKC5puUYDPaUPucCDOeGGHLgNscHvIUqhX
	 gX0lFCZWweHNeAOzM7i+uaOrNZDarN7UNbiED9JpQnVvHf7pZlI0iWOk4KiRjXY7rkOZ8
	 FnCeY1KhPvQ7X4hnqrinK1dVn+BwFBGzISK7NFHmYlP1GTdbpcEeawihzyxDNlfQN00pi
	 1NJa8/xR3UEg0UvM22uyurfyh10oChig+FgJQXMI2mO5XofwHKwStMvj0dhIwd38kwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDtbB0Zg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183FF606A333;
	Sun, 20 Dec 2026 13:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDtbB0Zg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773172;
	b=HnM0fqgEiZx79BPDiirEUTMx+45fLbktgFXUqVSzVlI+x9I5y31t2BTH6sDYjawoyqsu
	 9aLwT7zw+71M8JV2xF8TSRz/olulonBdEGFk+8Kj00kcFgpngObnQmC2lp02VUh7wqSAh
	 JPGUq5x4FJMJLH6OqWtZw9jlfS4c+QoleJ3QTVw3JvhqcoB674M70Z8rBRP0M5TGRK6YF
	 hMt1j/CuwAJp5TF3+EjJqxIwwbFJiK84T0I2urJzhS6n1lDwcM7B0E6CvW93IU+zHJZlO
	 ZCr4w9iuE7fPney614BTajB+tDJWzaGLwTfsvlwNEXbZW6aO0hvuzVt22BBD8MuL1sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M6YIL2BIYMn/JA9psMjii7jj/RRcETMShMY3Nkm8VPw=;
	b=UOWnL4Ukn1Hfj1QOYo0UR2JheTUgYl7Ad5NPxsTEPccsCcq9z8HETevfD4RnMoCis4DQ
	 rIjdMZZEM4UFDUWgMXVmF+I73Abdqy6TGxlSkDrrXyKYNIe0WK7b34TBDd5fdIPPRIcil
	 9OjbACtifk4sr4/eLv6hMCv+yr3PYBDLGPGM7OfEJgV2bhu2AltDjp0zszV3cYyBhYk4r
	 ph4XTUjTn6sKGtQXkRrrkaKJPqXF4WaSISuJZWwkDJz7es3grdWHrXCPNValSGI3Vn1Dv
	 oqLDmLGw+w5uEBCipdlgIAzSTzQuUaGGFZj8C+oaXoeYziCIU4tEc+ebRo0pRSlxELA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47F1A1F000DB;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773172;
	bh=M6YIL2BIYMn/JA9psMjii7jj/RRcETMShMY3Nkm8VPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hDtbB0ZgdGlIA1QlTIKBGwnBoUsrgw3GOSMtFFTFO4WYDQZz0sMf+3LVI4O0TKRV3
	 5QJyi9a/Jpx+w18XXsazbb45otLIHvRkCrgwClfMFon86qUsLjDHG8P0e9DOPdynHZ
	 IJQi+xzz29B96MLYNlvHAr5srcJZRDvDPx8NbqbOng8P7lR2IqHrgvD3Mu7CIAo65r
	 FRF7iP/SJ6hJSGwmkDQy1sOEzqGSOb82eNLEnKdGxjmcBADuWQTfllRiRnx85oroIv
	 mv1MRYl4bcxdlog4Q1D/0udhW1PnveeuCLVNN7v4PCYbr2rYrxMSApFirsV38Evwxg
	 c4ztC/I2wu60Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C898F55CD3;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:26:10 +0000
Subject: [PATCH 2/2] phy: amlogic: phy-meson-g12a-usb2: Add SC2 support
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
Message-Id: <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
In-Reply-To: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773170; l=3187;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=BdVKYCmbGkadElxvZk1yTAvd3SjpAus/SI4hoYo80Mo=;
 b=9jg/2u6LMjnW4Fwn+k82itqeqP7fxovi2DfeZN9pKXIKNH0lG9Bw8UdzfFeknCNW/Wl6CEEPG
 tRg+hQwDhl1APnsERRQAmzOMwT+KqVSXOQGgu6BBtlnR3sv5O6W4kVK
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 8bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) USB2 PHY needs the PLL DCO clock select bit
set in R18, as on A1 and S4. Amlogic's SC2 device tree specifies
0xac5f69e5 for R18, edge-drive trim 3 in R20 and 0x78000 in R13.
Use the G12A tuning path with the additional DCO bit rather than the
S4 edge-drive trim and disconnect threshold.

Keep the G12A R4 calibration setting (0x080f0f0f) used during USB
peripheral testing. The vendor DT lists 0x08000fff for pll-setting-5;
the two values are not identical.

Extend the S4 support added by Christian Stefan Kövér-Draxl.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-sc2.dtsi#704
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/phy/amlogic/phy-meson-g12a-usb2.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
index 5fe9d484d349..349859c2cbce 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
@@ -151,6 +151,7 @@ enum meson_soc_id {
 	MESON_SOC_G12A  = 0,
 	MESON_SOC_A1,
 	MESON_SOC_S4,
+	MESON_SOC_SC2,
 };
 
 struct phy_meson_g12a_usb2_priv {
@@ -222,9 +223,11 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	/*
 	 * The S4 shares the A1's MPLL programming: its stock "pll-setting-3"
 	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
-	 * set, which is exactly what the A1 path adds here.
+	 * set, which is exactly what the A1 path adds here. The SC2 uses the
+	 * same value.
 	 */
-	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_SC2)
 		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
 
 	regmap_write(priv->regmap, PHY_CTRL_R18, value);
@@ -255,7 +258,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
 	regmap_write(priv->regmap, PHY_CTRL_R20, value);
 
-	if (priv->soc_id == MESON_SOC_G12A)
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2)
 		regmap_write(priv->regmap, PHY_CTRL_R4,
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
@@ -296,7 +299,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
 	regmap_write(priv->regmap, PHY_CTRL_R3, value);
 
-	if (priv->soc_id == MESON_SOC_G12A) {
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2) {
 		/* Analog Settings */
 		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
 		regmap_write(priv->regmap, PHY_CTRL_R13,
@@ -391,6 +394,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
 		.compatible = "amlogic,s4-usb2-phy",
 		.data = (void *)MESON_SOC_S4,
 	},
+	{
+		.compatible = "amlogic,sc2-usb2-phy",
+		.data = (void *)MESON_SOC_SC2,
+	},
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);

-- 
2.43.0


