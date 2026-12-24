Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104367;
	b=aCJGEV54UN4bV+p7RVE5Hqy3Pry09HUxMjxSkf4fNWRb8Ut5aRyRqtgWzdMZPgfhZL00
	 WiWnksAOogSq5CfpZiowotUW1g4ecGV9mIeVJ9gRlsAbLYwVs4KA8DXxEoYM56ynWbkdT
	 0YE1hEMkQV9DDSKPpiKJds/4zdLzMh0SE3+wkP6zlG0tX+8BAwS3HxYV0uQImqCF9PCaC
	 eMJ1XmW6txr4SECSP2n3U9iquFMHaWs6mxd4Bls2dhpjshrfikdchd6nYxKAiLko3AYWh
	 uCePn/OsppMO2YrEkjlD4E1/ORBCMQp7DIUQk6qoHunGundoqWoQVlsch0NNL8bKkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
	b=nl6q/7i7D5d0i+6sL2VLCBcf13PIe4UqLDwWsybMG/uY4Sj71x7hw8+JWx1G1bD5gpqE
	 IUaJEPOnY6hM7JWzaV3CM+LmgpGCrgh0chKwZL9Cy3+TaojDolC4llBlAI06Dkaczhb9w
	 CDfXu95yT/alTMeqqfM9kZaN7UDngd+QalXd7OXJYPQbwgrdpGc5FkQ0q+TSjI3Lavzc9
	 rirrQwYiBywoM5Yw3gkPpbVWOjGvm1ULDHJ76sCaJC1NNzWV7JlSqC4dFvqjCEXwDP+vj
	 3eTh0cMxRByiWgyzuqI6ZNnCeAVqG6k5WdmS92zCTVR7itC+kbpXCkxmzjr5+rARy9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=040AHr1S;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ABE606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ABE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=040AHr1S
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b53c453402so391020a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104366; x=1798709166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=040AHr1SrckibQl678yggmd6/zr21GKZO3mjxgUyv8kb+kBtUh988PKv/VoDmBF5Wj
         tKeqr37SEx+k+lGe8TEPGZJ5+kOXUkCCT3w8U69yftVUG1ZycSZiv5WnN0ZYfL37Hw0z
         kpCqJfHxlHDu8q7EMX/AuHULkPIGamOy9cefYRnDdYTjPgxOjyIxSb1Uca5Q77czCHYD
         rWYFiQVQ/phkFjiwZxl/kMyhrqp8P4CjzJdSGt1hCDUuSKdGHWlN/UROH4U/PyWqHDCP
         4WBtD6HT671fS/6bXapoOOlOALD7zvNn04WtfL9ef88v0IfGN2ZY8Rhd9vDFvxmmkGbo
         DaPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104366; x=1798709166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=HR2PT3mqfaLGfbI8fb+wq5/wrM+A9QNDX3EJ8LgLgOA/T1bgu9KEa+aJiPCeIjTK18
         PDtzfTL8uyWNx9TjEsE1aP4sUx4a/63Q82UKYTCi1jY9Kt6bQ3Cy8F7/q6mH8cGDkCEW
         tdkZ3hYdxidMCHxxqd4wMpwLdVYhs1dA4ozImh6t5uF2Ttq/aLtg4PtLsxtmK+3FFQCU
         othWaZQYLhq9LZSzuGvIPRK/Unx6fYcwXluP8rKa6UF+oBkBoNwaOjO2re8EaLPAM80X
         IV8RdJvCdW7X7eWDlT+YIFxNQU5J9l+5w4M41P6x/ijMXkmSG3VFdr+FstHzekAxQe+q
         AxSA==
X-Forwarded-Encrypted: i=1; AL+hErEqTd1UrFU1xReK43UFosTI2sck2r51mM9OKxMx5dTZHIXtgupvTIHh84DR67Lafsd+yvPQbEXRyuCoNHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHboSDcmW24Bfzrmk+ly323V7QLusRTWZIzGvo6gNjUESG7zlt+
	5msIMU5EzGR0aJHopFDvC8BJGeP+cKBgs7V+TnOx/oRUmzWktuL9KYJH
X-Gm-Gg: AZFdTZfM3qlTB9dqFPWdkVee3AWSvY/aJ5GJcdYquXSzUoBGt75b247NK1k8AHdprsM
	gl3B6wbwPtRbCBVA85wyEmQ7Xy9+SI13PDHM1orXYETTLukKDWhqyjTY4DR58q24LMohEGnLReR
	9HWQNLamPybK699QQpKsOSryhr1IbY6Iy7XrJSTaxFkDkbAdtSwdU9mpHf6tyBkivN1WBT5nYiW
	wiWZvvKmjQLtHa0oqMoxBcnkTNgl/SYi86w0twneYAt1jjhXTqqVV+HGAAq0nGMYXA0pcUbrhBV
	+GNHb9nPWZaBUhvs6R9sT+ytyXusxoGqycSgHxhvU5BnQ/QUOO4JDuCXAVWRE8UA7OiEOc2FTvF
	depA3dvU90FKZno1uC4x6EDjfRDE7EBmSGidjzPiIzSQv4vdRG9Fzt8F7YXchX6gNfnlDWiIKsI
	M26bGWyPa++tRQI1nsevC1rxPhB3Uj3Rt70GVDU07WkYCcSe+U0xfTBxzC/ERzKpVWUc+vXwurm
	1CIPDL1DM31jtqJBotBYgPDLdS5Nl43MWCBJg30VIj/Yc/RnDbliDA+XfBfQJvGQmuNG0R9TNA3
	/FkM6sURvQkwbtKhV0XyuLWMx9hMCjAxWxb0wQcrzWQLsKA8/CqdMaWjOe5VV+FxOZhMCUQKgc7
	rWLj3QzPYV91UUZNAqZePUDjUCBhr5gj6ynzvRxpqFQ==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr9974619a91.6.1798104365538;
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:10 +0800
Subject: [PATCH v10 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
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
Message-Id: <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2731;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=Xw96QQuBGXY164kIhyUuYsYAKDgEAZGC7ssl8b5erOo=;
 b=Oi+RxIjNHRGSkfXPcmJ2+khB19xy9pIxSnIfAnURYd544ny7TkckGzXHaJGhD/Hh7/ZaGbOtW
 2NKCG0oFVtRDC2EpoGEFqAfxeD7mITTI7phJszz2cxruM4gAWlEpwnI
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The APB reset and the BIAS references have to be treated as block-level
[1]: both the transmitter and the receiver need them, and they only have
to be programmed once. They are programmed from the transmitter's
power-on path today.

A later change registers one struct phy for each of them, and a second
consumer coming up would then reset the block underneath a PHY that is
already running.

Program them from runtime resume instead, where whichever of the two
comes up first brings the block up and a second one no longer resets it.

This puts the BIAS writes ahead of the per-PHY reset assert, where the
TRM's worked example has them after [1]. That is safe: neither M_RESETN
nor S_RESETN covers the BIAS registers, and the values written are those
registers' reset defaults.

[1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
    22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7a009d87a665..d6acc3e2d448 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1346,7 +1346,6 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 
 	reset_control_assert(samsung->m_phy_rst);
 
-	samsung_mipi_dcphy_bias_block_enable(samsung);
 	samsung_mipi_dcphy_pll_configure(samsung);
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
@@ -1373,10 +1372,6 @@ static int samsung_mipi_dcphy_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
-	reset_control_assert(samsung->apb_rst);
-	udelay(1);
-	reset_control_deassert(samsung->apb_rst);
-
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_power_on(samsung);
@@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	reset_control_assert(samsung->apb_rst);
+	udelay(1);
+	reset_control_deassert(samsung->apb_rst);
+
+	samsung_mipi_dcphy_bias_block_enable(samsung);
+
 	return 0;
 }
 

-- 
2.56.1

