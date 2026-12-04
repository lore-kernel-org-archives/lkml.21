Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354355;
	b=aas+V7/MkI1MFEMl/eVMQppWOlN8cSosMv6ZZYoLalN7filG/HAzxPb3rkKqbkQ3m6ci
	 dQjhYzq2NvkC2Od46kPV57mHR9xq3Q9tpSEWs6+j2bV9zDcg5xUG3OfQGDmiecwwaLwBt
	 eGAg1f338+uJgKmIydR4RTAZhptCVp/IhXI3tPWHg0lTaDkxpgy5PN6FuFdvTnFkuR08C
	 7VUPc5xZfrfAYsuhQ5PDOtyYqL0SlV7OZ4K+PpxNxsPZMandHdhktFuXRvozmptWswn9z
	 gvBaaSSMSEAJIxMx5q1hqdcWOjqZlDe4riZdWv4IgkmUcOWzJ4/WeB+ZG4BnahmsyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
	b=yEPTudQEdl1Sd5rivrUnyDpRyR4huc+lQ/1NXRXsDRm/CbHdoHSQJ3V7ZgnFfz5djy24
	 HpnJn2mVEO79zVTypHtdPghW/9Dx+DdXTPGoPME8rYWSxSqwnvQVss4N1v5x9nQg89E2I
	 z+l5IKK6aTHjFRPCTBM3dXuetxl7G7xqUj06NHTaohjCzyHXo4ycyTcrK2xln6m8RWKMN
	 lOGHlrtt5cAy5dQ+IYuhkP2KskK58cvZE4kWqCsok5F7YuCt8vtbR/izzJo33eOeTTI3B
	 9s3Hd+gzrkswjr5to3aRYV8fSrRXUan1+pnbVrrgCccMLJzOqJ20C4cSz/u9vbhXi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hc9QLpjw;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E3F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E3F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hc9QLpjw
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13932a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354355; x=1796959155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=Hc9QLpjwnpBnymXG0KOTseHSuyyqc4K267fdMwOw4VVbybbq1rsWLNCfk6EHnju8Jg
         vUDqgGiSAjpNtuf5SdRUYQJWYcQsETIhizjJj2+afFfjkXI4poNPV8esArZ71YKmKfmR
         dfscNzrOhwIUjoUjQR7mC0lIIwCPI19o9h69rRbaItFq9WEAR4A4JaPNtCgBYpWVwFX4
         2qR9rlNkY21//J7n1A3gjK/Rhm8kgiGBdPDvQJdVZvwjIPiIkAv1DgUoSq3Nh5HP0vto
         GxE8vEXukxt1sUUkslY2iw3Dt7YSbNuAH7HfaBafgv1hNNwljT+1ny1jUcNeivj7wQhz
         /yPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354355; x=1796959155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7/azGZskXYhWhh8bvjrBkzYwv/Uf2HoCpYkbr0EGk=;
        b=tcybryhCa2JwxpUFjDaFDySwjMU1ifEmsm5D1eUsXRiUpJFyarACMuiNawPpalHgfX
         kdqmouO0Jw6qOEeKOb6aDhXvmjJgX9CNWy9b2DgVIagP6FTtBhP6UAjwGzLIRkcpIaqu
         q0PzY1lw9lFJ4yTy+Jape35RLXs7YkWQXwi3otPwYlAK8b92OZwineplffrUWDFn9uPf
         +a1rLkaI+AHdlhvhcwNs+fKKYeU6bqwtd1fWk2GvkA4jMU5kaErOcsXErX3U9FWXvt08
         Ks9PQ00ZbvzewidZMDH5zH55vhL3c4Dq21gdPFKBiGlMC9+Zf+hvkoFwQXAgNKrUQkOS
         64NQ==
X-Forwarded-Encrypted: i=1; AL+hErHupMjXfge2RgmnhFzVk0+w4ZZ99Yb8eXhoiz3c9hQ6q6sd7kOMAPskX/9L9sFSxw0MFJIFB20J87wOD24=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K0/q/RTiUu9G4begWeIEiH/nPImOeiMcQ5PDvDLc9exh7xuBO
	9s3xOckCoP51HBe2/8tQz3vev9Tg5kqgiAf7hcaMXR2yJdpq8b6nACZk
X-Gm-Gg: AZFdTZd2N7PLXn6Dv1sIDrnzW0xCQzTy2Ho3Zh3YQ8KBwo1WkS2dFHwS/iDkcSW9gsz
	i2mT415TPF2gHnaoHGSHPYt2bH0d/2fWtdPzFFjEV0khMdexW8BxF1fgxTTP2NAt2fpybnzRDZK
	Fip5+gM0kE4RmkN1wB0lVA1pcLmsrxLdiY2OEnHF3ByEbALHo9XRBZtZzaeejxWOYv8MCGvBFfu
	MC58ORTOROLTjXvsha8p1M80lqPnKQRcFHPqalHlMHVMNgECz0jsDNMIip6JwEn9YQz12hjqpXl
	gJ80wWdgMa8hkVBV4X+s6optGKvnBUX60l+im2gmPxhmBq8a9FYaACwLjK7IkDYL+H2QIuuNxWD
	Tn+bcdgc6JknZwklKvA7WBO+coHtVRHmtqG+on7m01Y0SqI0+INZHH1BUEa3Tobomos0lIa0elc
	jFxvLcGDytLjFrv7ZO0Y5a0JU4rHL+aN7qbZ+MvW8GQQBZX1JtTfZpIh4GnjTAcbPWiINsmqc1B
	neAT/QEt6hBP7/u5TBWP4dxp5KSWSGhYQ/8XYp7CAtOYHrSlxEcXJGTDc31XkkMSO7PllzK2RpJ
	UtDl3y8iOviB73I3DLRnTFqMcY5o9I7HSrmOJKWpEgn8jEn4RF06h8rMcotc4z2fCNtvbNF3iQ7
	mM6QH3PFpbHni4gE3fwt+
X-Received: by 2002:a17:903:240c:b0:2ef:de59:1af9 with SMTP id d9443c01a7336-2f1ba0c8808mr10026995ad.2.1796354354165;
        Thu, 03 Dec 2026 19:19:14 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:13 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:53 +0800
Subject: [PATCH v9 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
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
Message-Id: <20261204-dcphy-rx-v1-v9-3-fad1cfe7f536@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1650;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=W4uqFjWfli07BWEGnXyu4qteuMVlaJHZHz3TMUadK50=;
 b=qQISLB6G0QS/VgtCLn5NewIZN9qxhG2F3JI/o2yhUvD3zqol5cIicOJh5WMePLZ94lF0Jpe/1
 cS6fcvDTN4UDum0qnfQuClktEYdoN83XQnHG12Fwv2szSt68ZtbbtEU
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
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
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
2.43.0

