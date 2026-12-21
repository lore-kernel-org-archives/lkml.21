Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835601;
	b=O5CrAwQUXzSubzRMW0s47wYD280085A+xQMG2pMG4/ySPjsRmJP76OIsewwMqYdDPLGU
	 fcMkl/JHFvRCsu3gVZzuDmkIusggXAntVSw6K5IRR1d1Q93bR9opd9l9clFWD/dFF/+qr
	 cihHRWxOSMY/p2opPjOhaA+ebS6663akLSUGfP7psnClFXvGq/0A0L+okcSovpnK2JWeP
	 pJqGmTDwcPfimHcA7no+TkH1jH6eP7YRmRgUN6SEU068XCWu4i4INq2OMc6zmLq5ax70/
	 tX57uNVx4ep9KoC6cX2H5vqC+vawdv7B/qw4Me2aeI9urAxJNJkpNk+nxbtmJtH2Png==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
	b=R2BEFEQwNYTMBT6jpjuX9vRWvxnMrdhwkTXMpolx23jMkyakUM/RiNVRD4V6OwG8Lcg1
	 koatt9HoeBqXuQ2tQEQieLJ+oPN4DFAh+fgGRC1QuM4m1/TJnuoqzcQvT5c/dcXTp85k2
	 8XAYxsFpZRi1WnMshl1ZM+zchHNM0pBbDQCKkGW0Ia9ktRpALe/xTDhHuNYaPSKLW3yjf
	 ys248Fow1IBWWdxPrFgGY9cxyB2OzAnbWw6bEbTlTsKWekskMf2n5UTn5TPziKvTb/zX0
	 BwbPmc7aet1oD19QxGxiMVI0R9nV9gML993Nl/NTEI1Xs24KCpTN2+xQAI6+sjjH88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UCcTxn/t";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59562606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59562606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCcTxn/t
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso1266174eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835600; x=1798440400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=UCcTxn/t0B34wlLSrqcq0gci+Q2efoHHkWz5VszjBmmQuCtZCEZUbcMQrXutvckA6R
         Hv+iouqZubaKTa5j4ERkg3zxURpHqg4/zN1A1OIkNyCrDkLvNzJUaer1U8cTQlV1K6yY
         4SexatSksWnwaO8lQ4TBQLVWdf4K/bsE1tURFZsMUA9sHOhMVkyA0vfCpWC9VEFWfxiu
         7VXFkLl1aJ/EnqqZGd1x36fZgdVAobZkpi1TzRXIM1J6yn89zm8Wa6BttOVbsLvgljwL
         p6LixsnN1zPsXtvv6kSV7DhVs16fu+j2kfvh9Ev3/j80YjBHfkJmJ8K1NHtiaahVvJ4p
         g6Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835600; x=1798440400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=WbrX0IxswlabeUn3pownD/iGk31snlU/rjQWg9uFMuPpxpNPEW943K40DV6MkhZno9
         e6/sqOmrvwD1UPhRFcORkC8tChpMh/qPb1zxD/BzCwcqlKTN62pBk4DWiucXEFjeR5Zh
         2oYRNUGy1X78/LKcJF9eyIUmtREoMCdQ7/75jG8r3Vrpm7Q3vay88WDPIvzmD+UEkmue
         65vA8jKddPZKThlxTds2jetwQqLJZdDtS8LvAaVrAXz8Bo1c7KYba0P/JHnGNHLX0aEF
         iUOqMKVhLc8z2xkla6ZEfIvrks44lDeQGauJ6ncuekmAcEV773vOnMMwTbKDG5Jr6gRa
         OOIQ==
X-Forwarded-Encrypted: i=1; AL+hErHcQmCHu6C7UhaoynMFs6N8cxxu49CF4WYXAZ1O7tCTGLrmeZVSpD4M2DebjAafG3yHTFcStpWXYIQKXPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB4ZG12R3RZP/XXyClk2sTSET4lPmh0owTF2MEGTSu6ifrXxX9
	+AEEbQ94LyXmxczhJIJ+nK4/R3tioy8g+Zz3kOqAN28C0BnGTvH0Xjvq
X-Gm-Gg: AZFdTZfgvMUVH5GDZgM35+n85sQenrfS5wrsqv7reAZzNuMRzHDRR0+987ftibw2ezr
	wOLRjL+7iy0MfcM0Wc5OciCuaUZXTYbrxQ5LRFD/76mCk+lSrFoTAAd9N1VrTAdrsph0w8LWKQm
	2X3tyUJBWurT4sLf1WA31B+FJR4cpoIO1t8Til7OdRHRy281EcBaj5NSLdUO7MYd6qa0DQpQghB
	VWDFOADqCjlNAlNRJaALk+hzyE28uy8EBOwJl5yrsLsGEN3vRsg7px2Mefcb7aubyLjI+sL8SX0
	a7/t/snd+vVHhkQe3jAr2Hi3VuxQWa1dqurnHGp5TX1P9k1/Nxsmmh3hFOAKzIzseuWU8SBuIYH
	5tTD8VNdcnfByberTgLqbH1ECynz7Uw3huvrO2UZD8rRfVt5ZZjlEE40gI4qpFyDih1EUHt/hZn
	f5Z0/X5llGPaCEoOrYIcAbxsMVXb75s5Lx3/dCpnqa6cs70MUsmp0feFEAxpKUGboF3ZBeEPGnU
	j81/dcH+lXznM0dFNlpCddr2i0HD7+5TMXiU8Dghtygq9q97ARYhDTgmqvwsvZGGiy3LHyKAogI
	cWp+JMzBxo0l6rxjiTpQD79wRgKWjXdOMktsNR99xbLmEg==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr9703257eec.27.1797835600259;
        Sun, 20 Dec 2026 22:46:40 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:39 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
Date: Mon, 21 Dec 2026 14:46:16 +0800
Message-ID: <20261221064624.129757-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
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

The Rockchip driver reports the maximum rate of the external core
clock. Without a get_min_clock callback, SDHCI divides that rate by
2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
giving a minimum of 733137 Hz.

The MMC core then raises the initial request to 733137 Hz, bypassing
the driver's special handling for identification at up to 400 kHz.
On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
during CMD0 through CMD3, well above the 400 kHz limit.

Report the 375 kHz identification rate already used by the driver
as the minimum. This lets the core request 400 kHz and the driver
select the 24 MHz oscillator divided by 64.

Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
With the same DTB and temporary logging at the point of issuing
CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
The mux selected xin24m in both cases. The divisor changed from
33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
respectively. The card enumerated in HS400 enhanced strobe mode
with CQE enabled in both boots. No scope measurements were taken.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 1ec3256e2db1..66ce9d049ef0 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
 	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
 }
 
+static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
+{
+	/* The external clock provider supplies 375 kHz for identification. */
+	return 375000;
+}
+
 static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
 				     struct mmc_request *mrq)
 {
@@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 		return;
 	}
 
-	/* Rockchip platform only support 375KHz for identify mode */
 	if (clock <= 400000)
-		clock = 375000;
+		clock = rk35xx_get_min_clock(host);
 
 	err = clk_set_rate(pltfm_host->clk, clock);
 	if (err)
@@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
 	.get_max_clock		= rk35xx_get_max_clock,
+	.get_min_clock		= rk35xx_get_min_clock,
 	.reset			= rk35xx_sdhci_reset,
 	.adma_write_desc	= dwcmshc_adma_write_desc,
 	.irq			= dwcmshc_cqe_irq_handler,
-- 
2.43.0

