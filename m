Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354368;
	b=cdpi77qZU3lqWNF02UXTidgAaKokEzgJyFq+a+x+FCfFJD+Uef3qhDGaptN0YHFGcoSU
	 NUVw8VhoI8rM9daqEp7zL5SgYgQdJcrwv/94XnJD2TsN0Ls6I3XXCz9hZnjTpYC1h5cLe
	 Ga7XYNcOtMZowxWN1RasJVDT0Hvk9yGn9AE3yNBUL1+Jl2ctThhBTN/LKOGGBmQe8OWmw
	 poDU+DWggvCx1H2kexRtmr0onvO9w935mMbNlrhunD+zoe2q6J0q7Mk6+mRP57YuulIUU
	 KtIe5URvltwLtoHJdy+Nr+3W9tUPeo1NTbg4M7qNJm0T33X/ZfUcs7ZkcHi0UrICXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
	b=gHJl+mJzASkN0/Sp5HKMuU2bP8yLutULwAq4O4t6AZLqgP7H9M4HVTM74jXBHh8O9JPo
	 YoYwGuMY1PfBMSGnOgpnXxckNw27wo++Jqd12S+wXuDoBsIOaZvjU0kKr4TWXDN+rPnhY
	 WsvhbdVP+L7b8b/eFRMEo90u0VmIu4+00slG2xjk/mlIBHufwT5Aaq5TatLafebqzhotw
	 3n4fh6F24xpekbPk9jaw94EVN8B2qV7ccgD+8U59KmOysYUCXvqm0ycD/Ol5DhHkAiFji
	 bWaHaZysJfkd2RzaWD13Y+QkgrDL3Pn2fP11NrxgaRpOqcoQ6+4PJBm85ifyyLpR0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OW3DqGFu;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF23606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OW3DqGFu
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8bee140cdd7so24901b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354367; x=1796959167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=OW3DqGFu0pRtFWtyK1uWtmtWOtMSZJ+wNIN+pddgObRcPN6DJDXXtYqv9P5dpzpsVD
         wrLRf2/qOH/ZdzmxvhWPgYvrk3NoJ2syqEByPvT9YliDDDilHVaJcS6Ng1vy6nJiJ+6C
         T0OHSvvxA+lHbiGjNmN/Zm79rpNIUqYtwbhTJhX3YC2c9DLO/Qp8db4zAzDgeipMVslm
         MWTg1rI8k2j47kHfNX5AvSfT3rUl6YDgOSRN7itD+Hew22JI81IaXXHj+BNQgnQ15s3N
         Bz1/nMQIy0Vdex/T09rQgAEACF0wzwmcmlE+F6gCWtujGytVdXngT5ihMo5R1qTfrOdV
         5q/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354367; x=1796959167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=IZ/Poo063UQc4vFI2aKw3yRK5mx4Ce3Z3IGruRQ/wnE7mKI40TV4/Hi+3c//9cM4Hw
         Hz7d7NVYq5Q/cVzL48VC25jsxVIBwAmv7wz9A8jShgvcKG1A79XHLEvDn2sojoyYygEQ
         CfZW7lGo2nPvXvzNJQi3E4IousUo/V1lVFxVbemnYnCIt0xCOQZm3a3YZrYKJ/ThkYn0
         7K1X+ti5Li6bviiYj7R8ffDoB39GJqW8VIpf43X8FVGJNl8ZvFoNTozfl+93AxrPkk7O
         dNiF1QQeqRn0l4PnPQEScqlcSOGOc0DiXPEzda6Ur0hYszFqqxYmKuSEjD1LCLQPsCYd
         o6Tw==
X-Forwarded-Encrypted: i=1; AL+hErFkpA+hYAvrk2o2Mmk+izwnPcsmsEBJXzLkY9wab5LdZTCLDvFLGVMBoyRzJNs3aVyOVprRB7Idb4dRZG8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5FsAy8r++uzfWhMK7ufvEbHMJ/TmOWt+bSMBb70LAXBkOfSh9
	ERsvyUIISO3YHjKzw9xagK8GxpkfnjTV0dOg3axa5IzKSF6utdJIzQrV
X-Gm-Gg: AZFdTZdrq1zg2YOpjI2U/cfoQUhJGs/QGxF5iqqOyuTYPxGOv75lIx+y38vIAEJq1X5
	v4gDrCWe6whUzHvIKYiIThBj583+3U5Tlp/Zw4x32vrxvhkEQ3XpHC2LXx0jKQp/1WTFfSDxw6R
	lKcckdWcLhQS8rj1clcOBPgqgh5/2tL3waPjcLO9MICxhTekuDrwCntwQ1oG+HmODzUfCcs2cr2
	SHtFhEhwHaZQR0UnnACQC3zER9avk7NyFQsz3PPqPBaB5oyIUUxOBiV3HvFOIblON31vnOhvCwJ
	zkVybHT7e3VTRH940Kt6NyrwgfXfkKivHIp9SU2+FS8SAQyJTQvve32auBQFwbNVBhjerCdEh67
	CGKZX31jz4QCWrC9h9LnpfSaz56cdiHWx9BTS4ZQxq3FH8hfhHhGDJEpE8Tb44N8EPbPgQ7ZIhL
	9C6mFb4IB7Tp8pftbKfmhx6dMwMBmpqRzzPi3tC5Q9lJ3CSRpkFdH/RdJIqStnOXhkw+Un0IKz8
	6bghzwaK4IhtW9Y+C7nNUNNMrr/vfESzwl+J5FjLMeV78ptwk8OqajP6DCjB073hmCsLq9Ihv7w
	nLkDCPPzJnVgD+toiHAt4TgjiJGuphhAai5HEbCiyQFZl5pJPfrgE/AHrON74MWr/jF7GNVHDNF
	1xut4F17Ybs0nz73dfJVk
X-Received: by 2002:a17:903:388e:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f1ba0ee4e8mr10263665ad.3.1796354366252;
        Thu, 03 Dec 2026 19:19:26 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:25 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:56 +0800
Subject: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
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
Message-Id: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2028;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=EoR4W8V4/5mNIEtrKUNQbS1HekuiTOQnEYbc1lb5h7o=;
 b=10KX4h1/iCxB8+nFSknenrAUFDMm68RVHv5OOX7PxRSzrKEFv73DnaVcg6Rviwas5pK08dMEb
 9SdpayS4HIAAwxg+REPt1J3R5ZuCE12CiUtuUfbN86kFPoxkCfZqqGj
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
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
2.43.0

