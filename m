Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104377;
	b=5fARCx2CcvwUvZa6EWVZ/OkOU9IxQdv2dQN26Wt24+uEPMvEKHjcs2EQHpYZgaJZR8Y9
	 KrueBSPvvBZwWUq1KjsLDUKvW+RSl7gM7rfg7zDgx5cqeOi6Ype1blz9Mnm2fBf3BKCRb
	 ncAFP46nqjDkPzsoTAg4g1j0n8s56mZW4H9lQwR+dL2527+igg1Cj+BuCG3U2Y/OAQZFP
	 ohcy4yL9/jJbNLeBuiDClvKM3gIgwL5QjCAeDcPovaWZwwvN7YUdPubbsw8viu49wGpU4
	 cCeaQZVyDCdwyOG4ZVVIDP8AWJijEbCA6krrF5PyEUQdRs/OvXBt06Mx/N5/PMqblmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
	b=nDA960j1K0fruEiyE/SfIvMkBese7YO+RDLxo3CP73WowG3bgTeONN41WKTSnck8z1rS
	 RGDYHcrcCPaHD8ExZ8N4OSIcLfOBwF0QEAu+WJnSoLUcC8gXGTNYOIvPpF1IO2slKIj25
	 /OissUFrKRI9eU8giDCcKcv9rsd6djVXfP27a841xV8cuV21wE7ij31nDFAzMFrqKpWhB
	 dNDwIVe1wCpu+MrP3dQ2JnGFrL8PR7LJcFngFebbltmkJE3KRQTw76uLaGXAUurwRJgjs
	 be/LHKRyOelYhrV/fi4pDv2x0X8TW614bmE32QG7t51KkaBM46MdJeYKoSP4PYtgsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1LjT8Pq;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC27606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC27606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1LjT8Pq
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso277801a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104376; x=1798709176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=n1LjT8Pq3dl9qeLojbnWomnAitWElbn/J2SIbFL5cuHOylwfAQG/t0vylaE258FGJZ
         WoVKbj+eHXE99b2La7Ujj17gr/6oFl3fNaMMLGHHNMLastQnxH9ZWP8X5ZReoT9+Nn4V
         umCF0BMIcXH9rU5CLKisy7jTIOZBM89NqXydXbXvv9U70BobjgV/NqJoqKRgpqws7XoS
         UQie838ZiPdaXrYrqYOuk4ypHQTNnjGCGkYyqFeXG0csQMTP1z3FnzMvC4WflNAC+fah
         rbj/wbfzD7tIwvrECbDqIyqGCuyGYQUHJSCEbYASmioC8qOVjyIBow6r6RiSGUnMcMn+
         uiEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104376; x=1798709176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=XOVqYD2JBGByAWWki7u4TSkd8OHXOvkAiW6ywpJlA86Pij0flE4t4FKZ4PPuN2f06D
         jmVRWsexZw8Z+uHUTRsSJYXOVXovgpgjiqsMXkFLtuKOtn1zGF/1Dmmce4Dzu3uAkaut
         m+wWAkEynzej/blI+9KsCf2Vn8lw5rD9RIuF95wgnzopWDTtmCrYR+dbAdZqvuatwZVr
         SE/gVagz//PnmuRhRaRRSRlEoSpadEPAz1/oRCW8w6mDf1QT9XdUng6YZzdqgdT8F0eC
         ypGar9bL0pSRMTzFkTf1LSFP1ZvMEZqLbYpHw3oY9KLXLyGzMg2XUbIi5i1PlTqs0CGO
         HFMA==
X-Forwarded-Encrypted: i=1; AL+hErF+xPNyD+rpjJ65B9C7eIoTs+Ek531M66vXAZE9NpDqEGzJ09zrdpVab4VyJSGHW8+H5LaxqHBiUTkAJic=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY53hmSC2iIRxENam3XhqovWCNRB+X+wbTCtHrPnzw/xYoN7Jk
	mYRu2kWD7k1Osc8Eu8JtVmI4saDEVT2Bdpx9gxeUREypLLQ4Hy5sJJvG
X-Gm-Gg: AZFdTZdCR+9sub93yuUaFZ1bkvuUSWYe63NA7dhfhgcBflJSNraecV8Oxll+z5EZe9D
	JrbixqZsUOjSzzdtlYFCBcIN6sa5shvwBtWJI+K/dR1/n+CorjlH+4v+2V/pJidy5Rt19NtdLYr
	DLf0IBDZp3P20Qom+fs8MeC+QoKjOQbkXljRLtlA26pCOk0esoqJESpIrN2WCTSpiTKqExu3sp3
	E011wwAKnZd+uk41ctuqHnVILjTMWWOU68r4Trj8JyiblsqhotAVVsgu3xPjeFv64SkFsYdVVZ2
	EEEdLsp4BpiD3XX6JwT5JGP3trXktq2Vau8yZqRyzrpkeRqv1NkNiYRImzShZ1WfYPZvDminGA7
	aVmKyHZYnaFlyo6ybTeXWWFP+ZdkW4dW9+lX/mmBbGijpTtF3uBM/Lpf6GAo5D/3SMJdDpS75lm
	ec7b17OPNKytrFHNhbnlzkfA07b8D69Ll+xelx6HIzx4EEwX3C0PW9/ZcRuMBdKPtxD3tXWSR0X
	oJIV8ttSvTZG9Yvq6412zwT9TuPVwTXfMVCuOXTnXj4bzf9LWsw/UX3LXMUnQQdADt0lY8TxZ+j
	fMq0+DqHEnqQkDcX1IcdowpLmw8aWhDQrkvS0dsvvuQ/sC6dtCdDTIXDozNyCcGuKAf8B2Ig8Al
	GGattltR0Fg7Gxmx9/CmtPDj92VLGJ3L1w88j11zrIrA=
X-Received: by 2002:a17:90b:5102:b0:3bb:f0e9:7b4d with SMTP id 98e67ed59e1d1-3bbf0e97fafmr4949769a91.4.1798104376021;
        Thu, 24 Dec 2026 01:26:16 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:15 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:13 +0800
Subject: [PATCH v10 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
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
Message-Id: <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3511;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=4rfW/SIMmZMpdf5kZZlXfl1ClGoJQQnDCOpoypaIoP0=;
 b=7x46h1N5YuJ5ySflXyNFYW89Fvay5i/ZK3HHgKQpx7Z7COSmDv7L9i981GtQLdfBA0bLJb5IE
 mF89NFdcnCHC0jNpMGLi4uB/ZDF/WSKhESh/QaLCn94SKY01FGG9YSf
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The binding now selects the PHY with the cell and the mode of the block
with the phy-type property of the provider. Read phy-type in probe,
D-PHY by default.

of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
existing DTs are unaffected.

A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
value that does not match phy-type gets a warning, and the transmitter
then refuses to power on, as in C-PHY mode today.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..01b2c81a78a4 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_dt_phys_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_dt_phys_mismatch)
+		return -EOPNOTSUPP;
+
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_tx_power_on(samsung);
@@ -1557,13 +1561,21 @@ static struct phy *samsung_mipi_dcphy_xlate(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (samsung->type != PHY_NONE && samsung->type != args->args[0])
-		dev_warn(dev, "phy type select %d overwriting type %d\n",
-			 args->args[0], samsung->type);
-
-	samsung->type = args->args[0];
-
-	return samsung->tx.phy;
+	switch (args->args[0]) {
+	case PHY_DIRECTION_TX:
+		return samsung->tx.phy;
+	case PHY_TYPE_DPHY:
+	case PHY_TYPE_CPHY:
+		if (args->args[0] != samsung->type) {
+			dev_warn(dev, "unsupported phy cell %u with phy-type %u\n",
+				 args->args[0], samsung->type);
+			samsung->legacy_dt_phys_mismatch = true;
+		}
+		return samsung->tx.phy;
+	default:
+		dev_err(dev, "invalid phy cell %u\n", args->args[0]);
+		return ERR_PTR(-EINVAL);
+	}
 }
 
 static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
@@ -1574,6 +1586,7 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	struct resource *res;
 	void __iomem *regs;
+	u32 type = PHY_TYPE_DPHY;
 	int ret;
 
 	samsung = devm_kzalloc(dev, sizeof(*samsung), GFP_KERNEL);
@@ -1628,6 +1641,11 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");
 
+	of_property_read_u32(np, "phy-type", &type);
+	if (type != PHY_TYPE_DPHY && type != PHY_TYPE_CPHY)
+		return dev_err_probe(dev, -EINVAL, "unsupported phy-type %u\n", type);
+	samsung->type = type;
+
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");

-- 
2.56.1

