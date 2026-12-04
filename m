Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354359;
	b=EDb0Z2rHh0esqhQYm3QNJQiM7wkVuxi4EXa17PI2kOYM4LV6T7JEwIMUa8S2wRubV3zw
	 vxE/XHHo3upIv4SYE4yOGALP8tt7Oxbw5+XJHnh/sxo3tIGopS2vC4LRplf9TprTBgmbS
	 zvDlQB1Noz1dc1ZrGcCZNujy+sHtSYziad2A0h1DViYTzUyGa3Wrhyys/DFJK4rzhVhuh
	 zVI/9QstME46eLzQFmSoAzhxd+E88mPh3uolVzZY/jyJ8E1mwQ0egQ5DIL/cjYckhqeUu
	 AZiFgORm0C/TJn0Ri1KmZ7zY7L/8jr0NgfExXqGaB7NpOdvSWl3g5cx8xL1r0DINMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
	b=Arc5JhCRqlOEyrc0WwV6EnDzvrlUBTXTbsJlatOJAeYeLriM7qXleiEPSfk/0iHWQdvo
	 m/h6bBi5KqcyZ9QXYXXQq7hBMDG+xb6HrwOeyNzrwUqbZUiZNADnTmthe+41n+RfdGziA
	 b8PlvmwY4ATXJbFZHE3PKQ0wvoNn/ndsy66LrqvUlw2T6h9IIUtnE6LXroFIi4D/H2iBc
	 2zI6UfLo6iXBvNvPyfLXwJmlz4Dzd22ML9TNFqY4I2fQffPlKlwQJpR7G0AIJtmj190Q8
	 vOJY2nOs/WzQ+FEG3JcXTb57+YY3cE7Uuth/XYHyffyRiSZ9rO2Qt3q1OAlJ9Wag+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0rx7Ovn;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E7B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M0rx7Ovn
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b51284667cso77647a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354359; x=1796959159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=M0rx7OvnimBnKKiNSgo+rrwPO5f060Uc6v7NUwovy90xpF6Ofynlbg7qZs6kXMNTIF
         uTN2xySeFsGx1D4kj9lEX1XpOf7lzY1ftHZN5FNDm7AZLIu12dVeYUlOAskiFH8CYEGw
         oHyfIc2ZkAo7paTgY1Nkr0w0qrLinWcpyW/4VaoVDVffwitDJGGIi1Uxk1d7fcnt7U6N
         wZwv1zkhN7v1aSQqu7Jy8KyPhOmUGNmWr7js5RzypV6kAcgBM5IruqBslY8Flk5ZNt07
         5KdxMrKfNSJqOSggZclG67mbfsG7KR7o3au0jqC+4PNUR/dm61I+bvMiZalslTGIP1zB
         gTvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354359; x=1796959159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=Kq7h0T8prPjzHLn9Q2dSpoQJQ43cl6XSSTMP366U2YooCZZ0VzlOazf5aGeezFQ4zJ
         5qVBqoMcHrreSCJhH9po88tFkGEW4cIyL+chv+0Nf3jLBA0Jtr+eJdl3DAZUTtkXtk4C
         +oWMn38HoPBCNKRAurbIlBv4HNoova9XNcSE05sKUEA47TJQdpWd7yJ7U71Zpnn1VxMp
         1n/1YMSdKKaaWWQDPagq+AbvtPmgfGAhFOD4LKA6IYx4+NFNL1oFwDaoC4bDTb+7IvW1
         WUcEbH2v8A5N1tsQTxPHmi4NTECbtq+vh3ni8mJQGZaVo6IMSuxP3pGv3gpUNOjGdOeW
         MROQ==
X-Forwarded-Encrypted: i=1; AL+hErFeM1XXbnzRY61y0S77KWDlNmURjzg5RL6+QVncuKLgEV6MBO4Ys2HdGQR/el+ODhSMOemHwVaMjjohnWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z81lEhNldgcIiBs2oRSsWv1OSEDeGuSdbOS6eSQnTk0lKw6c/uI
	Q1KAojCpEwUJJh3PQ0+WYNNsNqbogh5IRhmLcpEzbMrkHXkW1bXrKwLF
X-Gm-Gg: AZFdTZfbWmyWNsokKp/koC4jTc2nCTYfuh0UMaekk3n1O4TOTdH0hHfIoutGD2T5yHh
	YzcmTnknIwCQ1yoqhQYqWIUJGFBKGibEfLd8eraNPaxCh0AE/MbT6mZomwkyVHlMvVq5ENggzfL
	7iGokvy6ztEfHol0YYX+zC5vGNdFeo9/689wmrz+4ErraSLkNtrX8ar8tt2bDz9WbYSh9hKC8Dr
	7hqsXgVL3esMoeQ2Uz89/fJ1fVcbNw2G2yybTpj4S9eXNQuag0jWPiPNFOd1frP5d2JvtjJk4ac
	otPFyrmrKXewDT8TwwdHPU7OdOrkuqLrQoATacsqQnTZUA7QP27L//0RePrS7+kwhNAvoGnQK8/
	gOGuAK8TxZR55MumwHmjLa447VlLuzwJQq6wV6yza7NmBjkZ/drj4w4akuYYx3FikX4Mh36h2Wk
	FwlXoD4Za6JgqB8AJR1D1vpwJ3eCAcGbHgib/uTfuFqpHs2hOcRfgOyHxQNUP1ytY8eCGdaGipk
	VxiWuj68IAWvTSfbhcxhIqWEOEe/ykUMdROh1j1jdZAA4qZIGBdpEUN7yJXKXa+tLXS2U1oK2sb
	6kxNjOv/IB2jjqXH4t9wwYNidKJEGgoKULyOiIMtilbpU5nCOby9sVm8T/i7zNqlhQI9pv+tfqn
	PLxiZEQ5qJ6ByDJKgpkNV
X-Received: by 2002:a17:903:1a2b:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f1b9e67e77mr11159945ad.1.1796354358230;
        Thu, 03 Dec 2026 19:19:18 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:17 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:54 +0800
Subject: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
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
Message-Id: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2791;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jOoW884/QWxzl0iQgg361AUaX2tfS/RGrsDEUvgeOSs=;
 b=9gkqoJ3a2U9D5AyxaUaXM+/NhFZ+liJBVBNSJWmza7EYzY1pJMRmX84EPiS7jvfX88wsa4mOE
 c/Y4Y/uaQa9BAWFPN19JfIThii37BF3YyYOpiH5X5JWK6U/DJOiLy3y
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The lane timing init functions write DPHY_MC_ANA_CON1, the four data
lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
rate threshold, and the registers have to be zero below it [1].

Today the APB reset at the start of every power_on provides the zero.

A later change moves that reset to runtime resume, so a power_on at a
lower rate after a higher one would keep the old values.

Write the registers on every power_on, with zero below the threshold.

[1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
    (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index ce1bc62497c5..7a009d87a665 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1228,7 +1228,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, DPHY_MC_ANA_CON0, val);
 
 	if (lane_hs_rate >= 4500)
-		regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, 0x0001);
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, val);
 
 	val = 0;
 	/*
@@ -1259,7 +1262,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	 * under 1.5Gbps or equal to 1.5Gbps.
 	 */
 	if (lane_hs_rate > 1500)
-		regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, 0x9cb1);
+		val = 0x9cb1;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, val);
 }
 
 static void
@@ -1284,12 +1290,14 @@ samsung_mipi_dphy_data_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON0, val);
 	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON0, val);
 
-	if (lane_hs_rate >= 4500) {
-		regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, 0x0001);
-	}
+	if (lane_hs_rate >= 4500)
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, val);
+	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, val);
 
 	val = 0;
 	/*

-- 
2.43.0

