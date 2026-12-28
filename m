Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.143.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441464;
	b=fAFy6COikgPSoJZTCyIqNtAG+JaYcIwSGoAoKMVlQb0N+UNywONIh9RFTvdWLOI6EJGF
	 inoci+Ueq8WWoPfrFq4TJcIA9MOFI8pIepJSY5x36fht0UBHFxBRwxX6UmBEasuce23dq
	 /sUzF6U3rmiCPuEBW7dpnTRbt5pTiceUa7/7vQd8ktsd4uKd34ThC6mIk6YqGye3Ohf6i
	 /cSQJE744Z0/GUfvqLQ+ih1PM7axXHl/idXhq10+c+IXYKWxb+n9F0Dz8KPpQZqPwo+o1
	 XnE/nN6E7ATa88XIOsND9sWz++5EY2Yv8fqDYDf/nFRutxQvY5zUyPcJfqVhOutNldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441464;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8QYgi9llFVXy+ONDAj1JqJb+9OpOZd0s9jUIjtGUqhI=;
	b=eFrHiJZKC63xJhSSqqbS/X3O7KwXF12+QXZDE8tEhNJ8J7VOz16s8CuupWj+QTKZoJ4h
	 wH8hWglb4zuwM+gnJOTewKRbGzGEWdaF8eOju5aX8ys7i4LDtyEf8gA4BsbsGqo3oP7ue
	 0PCEebMdlrmdIEElPsWTRmg1Hd/qN4Kqg3qYRIwGWYbbdLBUnyUAU9Ei3Rt7HrCGl6vLI
	 OwGv9whIK8N2YEKbyALYicE89W1e4orBZDQvngw6F8KU79jPrD4oCnuEhSVpLex0K/jbc
	 +cBvSyHzRBT1NsviIXitFq8DmagqOvcjgo/IaNBvOduw89TI6DiwAz8hUR2VYSsJWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=x14.nl;
	spf=pass smtp.mailfrom=x14.nl;
	dkim=pass header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b="Q/7uZYKw";
	arc=none smtp.remote-ip=5.75.143.220
Received: from zerosum.x14.nl (zerosum.x14.nl [5.75.143.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B298606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B298606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=x14.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=x14.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=Q/7uZYKw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441456; bh=fUscBNCtGgJAr/HbDS2xUFhusJMe3QBWXRNPxv1Bfc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Q/7uZYKwoJutdACDaJ5MBeB9NkRKrNI9Vam+ceELbWIS2ee7LjT9QjNDCaWJERBdh
	 224wfWiMPcKLaYPZytctHkGSNBSQH7ETtiB3FgI5gtnUB/7SW8EWICwKjV/JnhOU73
	 aWxcBQGOeM0TOExcahb00Vwbq1YHX+KveuGV4Rf5OfumcZRKMcreWBVgG9/Zu5lDVb
	 6Pw3WjhG7BmodN64aFoFzZMxHhyfeoRQOkPqQncjReshqPsy0pNwgy0fOV9Mf+GFtu
	 FHmXImnCHVLHQZOgCRUpq02NNvoUrM7dMCBT0QccCYenlwo1Y5Uo0MA/kCefAJBi4c
	 QbCJnYrqorpzw==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id 7E48FDD9C1; Mon, 28 Dec 2026 07:04:16 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
Date: Mon, 28 Dec 2026 08:04:04 +0100
Message-ID: <20261228070406.3306097-2-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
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

With 1920x1080@59.94 my monitor turns off and back on every five
seconds or so. That mode needs 148.352 MHz, one of the table entries
that runs the pre-PLL in fractional mode. Integer rates such as
148.5 MHz and 241.5 MHz are stable.

The StarFive vendor driver always sets bit 7 of the pre-PLL divider
register, which the Rockchip driver calls SPREAD_SPECTRUM_MOD_DOWN.
The common helper follows Rockchip and leaves it clear. Setting it
after the helper programs the pre-PLL fixes the problem, so I do that
here.

I don't know what the bit really does on this PHY: the name suggests
spread spectrum, but the helper keeps spread spectrum disabled with
bit 6. I kept it in the JH7110 driver, so the Rockchip PHY doesn't
change.

Signed-off-by: Michiel W. Beijen <mb@x14.nl>
---
 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
index dced35c5c884..43e1a79f11dc 100644
--- a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
+++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
@@ -36,6 +36,10 @@
  * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
  */
 
+/* REG: 0x1a2 */
+#define STF_INNO_PRE_PLL_DIV_2			0x1a2
+#define STF_INNO_SPREAD_SPECTRUM_MOD_DOWN	BIT(7)
+
 /* REG: 0x1aa */
 #define STF_INNO_POST_PLL_DIV_1		0x1aa
 #define STF_INNO_POST_PLL_POST_DIV_ENABLE	GENMASK(3, 2)
@@ -322,6 +326,14 @@ static int starfive_hdmi_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	inno_hdmi_phy_pre_pll_power_down(&inno->pre_pll, true);
 	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, cfg);
+	/*
+	 * Without this bit the pre-PLL output wanders in fractional mode, and
+	 * the sink drops the link every few seconds. It is always set by
+	 * the vendor driver.
+	 */
+	inno_update_bits(inno, STF_INNO_PRE_PLL_DIV_2,
+			 STF_INNO_SPREAD_SPECTRUM_MOD_DOWN,
+			 STF_INNO_SPREAD_SPECTRUM_MOD_DOWN);
 	inno->pixclock = rate;
 
 	/* An unprepared clock stays powered down until .prepare. */
-- 
2.47.3

