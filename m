Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104370;
	b=X3V57VspMrSiO4IuLc5LihRPY/c1Q9QUyBNwgv7dG5R1BXAEZziefWDcvRA8+Ljw7X3F
	 ZW7O9WvLDGP1hKZ4h2YKSsAD8Q+lqS8K+vc5HJcbMEI1q89tx9DgVBFIy7bPaz9u4LbsY
	 bcPOZ81ShwxtCDRVjT1PPvenGRuY7ySSYCr9Q5GtU0wiH0CFBl8GfjLPcV53GIxXllzHL
	 pktZpNgquhcLbsqOtkgi1GO3VC/gpICRLJHGNtR+KatIU0tbW2y1sepqHtg2+rkPDvxqV
	 wEb1ayMexc0+KZ+1ot20pDsxkDEMK6GcJa7J5R3QF7z+RBUTKvHoWqmFh3yVz2nXIyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
	b=OJsUpqvOezZwgj9a2whcUqkYKyDczStHckE+VNfwwwebwwoFPYIleUhikxuyOPaHRs24
	 QgEL/tY06/ZU5euTidCMXEdCBg6mpXmKMEKIah4BMD9cdV2LnCrrCCs8vcc7Tpued1257
	 KNcf+0RgIqBkj2BCqHER589TH2IYfspObstKxL/CeWL9nNQIrinsUOSNdJd98kSYYaVqt
	 y6IIKFi+VQr8Vtdu/J2qMumuPlnKLfxEnooRko5cLwrleXvGy72mJGvJwN3r4SxpO/+71
	 I6y0AMZ86iX17FTFMduu5St/jL/s96FdMF1HqpHC3j8UwFJl+RE2KS1yCvoUAjYX9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxFP1MHy;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8A8606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8A8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxFP1MHy
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f71f594fb7so5267985ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104369; x=1798709169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=VxFP1MHyPCNZgAFPGnOG7GeWKXhmZEjaYo5uQPt8SYidd/WQsIjHN9jx2lfoJwgSLS
         NggeiguTlK/DIKaG7ruHuxXXfPfJyfc0loAIg+h36f+x5QNWNIBIw02AMUr2qXVRZZ6f
         WOlF3qgOLdZclF1Xl7GJOndI787YkyACKmSfztLlWBcrWMqNMSjWgC1Dd3pLQcZ8THVq
         H4f4HSw52y+gltkdcyvgOY/62VLp6ne2Tsqs9dgpi8e5IZ6ayN9uvdOAgiDE4pq+3cGe
         R3tcq+HWbK/pDuBwzLl9kJ295gH7+yBQd8/wf1jnUgG8RyMK3e0//Im58yw94DtSCiy8
         wcQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104369; x=1798709169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7rY0ZUj13pmK+H/Xr9UIPrE35vPbhMSsh73eLu0P1VM=;
        b=OATH2Q3UmY/S/Znuaja9BoKPGNQbe7tGkA0LF+8WAruzS/hEHNuuAwiDfv1TYYcjzh
         hTD+Q2X27ys3hxX0j2f4NdVRtEq0eoH8DrZ+t2IBYUJZA74B2/zVh0WwxCchCEobFr2x
         Y3MdzBngQEAzSutRdtCpHAkdopYf7a1fOebvfA2OOF7UN/5LiSXs7SouFJJWpLuqoWVZ
         UJ+b+/FldMM5cvHPFRYd1RQvVLiYejmp3dwOyvNDI1lmV1kpqgzI4ipgOEhdg/QsbIHn
         tLXIEXFBrMkrubCQHq559VXbPzRkJb117h7jTIWNL+uwGtSKbndp6A5FM5gM7hlzrGWY
         VScQ==
X-Forwarded-Encrypted: i=1; AL+hErF7bmVbhpr+YxZCdDxH2FPQ2bK+pbvDvON7hr0QZZasEFYiMnYy57DvNjmMsU0Wc7WErMJMng45wtYeXYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGfWevZ3Zpy2CadEv0YsFOrpPCRw2UQ925Kxi+qWs+Me5mXi4R
	F7K5W5vsYZUqG8/JtnVGjT3Td7s7PG9dWHYfC8IsQeyTg3l+LHBFKCsS
X-Gm-Gg: AZFdTZeX/XXqfM0oV3xpizR+tX918fPkJej4uDEq+hVR4e0Pw3RgjTILyOZ/0wGwOna
	Gf9/BJ49aQOb+wlqzYq44WeK0x0joVT9rGvRP3/WHo4TAyH6OpZGlLG5PoxA5ESBCbmvuKue57y
	EB1jPU9Np60TDcuLSlfTj+ZgyqNqw3VE0MG7mkDrQT3S+pOwyOVH2loSrAXOi7oMy08lbel/N6V
	knIunzys18FFhFxOvB+fG514k4qErOmmwtUl+zK/GN4H8wyOAtTxLDUEz7GOMvDRr1ETttGPszr
	ou1Y+9oUpEGY0mNZyPtlLI2VyzIBtRTzsdm9Q+SMgBIqtPgJGyo/P3iVFXcWzys8ZM2iUG6aGdh
	KsQGHgpL9+NH+wA/H8tVd2kxYP5GYPX5QKRWBKInXo2hXouZ/gY7cfzzdWIDjSODCQHSm9tK549
	6ZjSR88bJg5O3SSVYNoF4Jn90LdvVpHLj1TgVWF6Nd59ROplWI77HQdteYr8VdqujvTDTKZ2cd5
	KaFxt5TB2aeXX3FHws09h4iocvtb1yF1l5h8GjkX79+1uezmN5MwWLePphWXaqtZogUGpE7YTk6
	jX3jlR0diwoCOA9Wtogx9zFo0EtDL5vN/zXwbP0ytt3+xxL6e9zybRLXbDy9V9GsDlF14rQpYFu
	AlBgsSDNA+A/fumcUm6CskArJEvLCTLkLzkU6R3uk0u4=
X-Received: by 2002:a17:90b:2681:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3bbbae4e2a8mr10697212a91.0.1798104369067;
        Thu, 24 Dec 2026 01:26:09 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:08 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:11 +0800
Subject: [PATCH v10 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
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
Message-Id: <20261224-dcphy-rx-v1-v10-6-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2183;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=nylw2o100QWEl3dFGkLeL5/w5SM/KPB2vLv+Pk1W6Mg=;
 b=fx0ivt/2ISVToXmcntAvbylEAOgTPRyQcdpohxRY3HTjlJVlIsC2+2t7Ms6dLmGfeUWzYv/4I
 S57QauS/AGdDw3PYDXaPABgsMso0kA6IYtAvif6FOTD8z5xhqtXv+62
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.56.1

