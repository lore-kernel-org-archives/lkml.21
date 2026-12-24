Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104359;
	b=Bj0b5V3gEc/6C3VVLJwU/wG3jPZTg59mMBzbfunU/5bLoRxDU8XtRCuS+Ox+svbvRP8S
	 pbCcRLXJapcl782dCdRcKeL+v+GuhuSZPVdGajNT3ZtYmuZr84xRsSGdzzYdf0s3+nrYM
	 nv4RzHDqjsqi4dcv9xkjaq7ouAUX4x0QEs4FAgMA9FCn1l8vRvx3Db2vNK2sjGYIuyroh
	 I9t5rXiJLUIoz1gjjyAsno1XIFh6mbGQtv4zE8tgigfAvTqOv/7g4FNtjSqmye8SLAm6p
	 IvypltWS4dENLf0UbcIvNc3JTa79aBrKrks+BDitd7GKIkTFnXvi70XKfI3SEFcrrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
	b=RFpPVDnboii7kppEFQV8Bldca2qzBIJJSGVB/PjuRShqzBc03h4f45gKy2UmFYcqWBQk
	 lhOMl3k96i/l2OEaLnHdq5t613b2WVqoRZ99ifSTRKxlTUlAi4BLL1au5nAtO+vGhUlER
	 2moYfzZcXmIxl3DwxD6froU+IBnOI/hC1Z3KYwLtIhoVbxbMzi/WS7ypW9A/F12vZH/x7
	 kA1Z3oT2mQpE4Cwr132UHb93XkELMpb1wvclIBSyDxEi0RN0NFiFmbhQFC2IB76pIcxVN
	 BwCH1zVPdgitD9IbMOO/825XZ0jIYvl12FeZPEMoyNzYgN/KEr8w1l6+dVhlkQv/WhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaCPga0S;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7148B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7148B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaCPga0S
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso367411a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104359; x=1798709159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=NaCPga0SW6iDeKb/YEafDDmaHlu93sTb17yIb3jlMDdAg6fH514iiFFw2AOVsANM6b
         LNP1H0CNbVzKF92WZw0J8OW/mF4bjdLO5zL45zH4FH2afkw3PUeOGui8TwT20vbfoCF4
         zcoQvWFkTHL6tY86DhVk2bS+Gp04LF3C9swJeSyxipPIS+3RobzryF6wNEE7DVOHJM9B
         y4eR+HCigcYApBFBUHxKPzJpz1fQWrsvKfYnIKZVrmqrjHjYQ0ET0QnWKzfLfie2OPPJ
         D84nA0ZFnuhRfkm4VeSFohpIscqyWBsF8Un8aEMXYWEcDUACbfxBE0cOGYYsZVVCZ5Gx
         7LEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104359; x=1798709159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=fTnLejLjPVUlTWpQQplZngwu/HJq5vcPdUbKR4Ahx6SacW1BB95wZIjpb7UVuzp535
         Uq0EuZM3cREezC0GBcy03SQ+il1lXwWBqgmgFT+qlNXdNGRQBwfkhk+lwYEZnCgzR7Lc
         7wBHyEQt5n5WwH2NG15CNlAIHnRgZmFU0w7Tj2+7YdcXn+JaHmUqeijyjo6qgt9CXE1O
         j40J/9mzhEt1EMfFJOTcTZEmbikxLWSRQv42HBgYdN0L43AbNngKQjahyLiMBpJ0UURM
         TtYG1WwwmQqAlXvDMUuDREzZbkqogCvqc/gCK/a0bq60YSyburhiS5TYSfzurrsqcygh
         oFSg==
X-Forwarded-Encrypted: i=1; AL+hErGEH4CvHf2FnqR+ok6OoGgLeS20dwl3I67Fq20FeFbndQMSicv+WdoYYsmf1sQ73ka3KdD8gsozmyhXy5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbH8uBQrHFAEWk/hcdBwmwlH7kpkoY9jE7yq2vkmDdxggT17oI
	pHYngLPeE414Fy9ox04tEo2vEpj2ov19Uc2ghlUBm3LifHC8wlRE05/f
X-Gm-Gg: AZFdTZf0lRP8gLmn/aI5vEmE9Cn5yaIWJOxmxynLLMl6JWo9msIb5ierqHedP0ZP4fS
	nmjEtDOi/a26CgyaxNAH6dOsUxH8DmrZ2otbruoblmLCdUtjJbx2Q4WOvAZ7OBFBjeCx3e5PGdD
	gMrtqZ2LWU+yK1W8OoU8Rtgi8q6mY3BEAGGPq1Dj1+lNWq0Nd/7bByZJ0rgMXXhZnA84KcmmMzg
	bYyngwUmgcgM9Zu5NQeuA0V+njgEC77VkAB57euQVYGsZqQFmIfrAdutWEXCcqEBgAY/wpy3ErE
	93Mr9Bp+LYstNMOen8Y3rIlLQWHGk6lUxd39eOkyf45qawHC0I4NifT4sM07PNQ0iEZDCxEB6QQ
	asPtCtHhNVKV9lBsEVe4j7a2IM8rD1rXNsjYVhYUMroFSw4IYzDi4PRBFjAYxGJ6EEOkl8jY92m
	3mhKrLBO4Cs7Ids2d6N9dZui+UusxRd5p1nttAPibnk0yseLBmQ6YT3ZbkAgiJLX7BCtnqCkpws
	yr8E0uG6snz7RHOL9RxgaB/BipHADklpZJ+ZaB1cG6sM8cP4leizVq6NhjfF0UZQBEnr+yejDsV
	jRgWcv25xu8kmpWmOCZv8BXY3YrZfKYJQ/E0AtwVihVNPeLvZvr3lHD0DB6xBDRFlemaRh3H1JD
	b/HDn44yHMwYUgy8Qk/uWKvbvJhdwIE+zSLKbZ8qKtx+e3ruMj9kwWUthIKbv9LQ=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr12581661a91.1.1798104358279;
        Thu, 24 Dec 2026 01:25:58 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:57 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:08 +0800
Subject: [PATCH v10 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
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
Message-Id: <20261224-dcphy-rx-v1-v10-3-cbec238464e8@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1805;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=pakcFtBtt+O8jU7ziEaV42XDA8xQmwA1YpWxMz5BpEU=;
 b=6vgnEAOFtJie4hJKxp1d8x3Q5bjWhg7h4iV017fwlmH3LevC005qLwXwu/thIgnOV04JcJOQ3
 nFR8JuSg+npBFQ9FwmsIHqE+1U7zwDW5eSQFaOSXzc6RbM3WbXUaiI6
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.56.1

