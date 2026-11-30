Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029686;
	b=eVzcBs4bs63lfknKBSYMx5VsQTifHOSbkzQX538GAKiXlkO8aWC1yjXXcrV8YSoanxoU
	 2bPzCgs2iy1zebimaJiAdVy4Hd8zfAKPAolxxVmdSEmBw5Fj14tQviqbtgUrq7KP8hJ70
	 nN5wH7kfXOSC7JEMirfR9DF5fwcC6wIIBUe+zADpdb1z1R7myc8AR9hmoDXU8glYJKd1V
	 8334QvaHMAyYpV+/OCUH1/dBV9Fw40Y/K7WOciLWQXXZc/cD1DxIMRqTNjdlRo5o/cX80
	 PxzWL2fZPVfKw1OLR7UWw5s0svvoeObGTGzh5hh9oGTaCyuhWaI9q7SF5c+l9M7tvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
	b=cp7ghG83gaSKsT25S9T0r3hZonBsuUPWWOAyNZAudi+h3s71mjNsbs7L28fieS7Q6QfR
	 1gqrVo80uv4gaWDYdUsJeGQOR9pUCtQhFYvVF1uAH9Nfxnu0ySvifkaqxlYy913f1TKcH
	 +6V+HNaepOpX1c0KgRHR1+iIASeRJ7mA05t4lB8qy6vko1/oshKvcRWf4QSo0jq1G+2Cw
	 m0e9Tkv0uyJAio7RLnFnmizal2DuexkNYV24Q0g9eD+O0qS3KIkTZR/rCAs+YFooQKLGx
	 FXP/N8MNH6XCG8aZXqCeOtuPJyT8ppGyFQ4ukiRS85UUjKzNOyWDy18j2w6WV1VVS3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c1pt2zov;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED16606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED16606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c1pt2zov
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4642329b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796029684; x=1796634484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=c1pt2zov4Zwa13TxHBzNA866p6RJtpkZT88k6ge9a8LQxtZp6UYsYyXGDfsdVJmbrv
         HrtVHaAez3wH+7ta0eGWwHjY9R6mmaiEB2FFwZXIrxuFJ907hya8WRUnrjdn3H0dQQ1p
         lHuhIptDowdF6NvpKRW+/loEB6uXRs+zLOfxjnN6amW4FU2lYHiZYB2ZWN6L8Q7GobsA
         xiynWO0mzyGTZJUfJ2q+pTTR1+ERDpA9Ee0qhUmMFXpd3gU+Lf+dJk/vtCAi3lE2UdjK
         4S8O1nTL62mFj0IFNkRcQp8/z+TTAUsHiN8nimore0llatyc3GLXpok/jfvYO6zgzHpU
         cngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029684; x=1796634484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=HRcJN+VprrjXUtCa/ghnCsyOJKlJJgpEjaoVuHuADYh1IfRCT1AP9pVNLRBTGBrp8A
         FSlTsoKAOemF+b+YPDqCS0XRaOiBTNLF1Rd1JFtTbvgj2++ZNI1rG4u8CUuSBPBdG+lt
         KYDRsQrPf/nl/yBNs717gkL96v5vatjWnr0H8c2ztyMaefEpncmgp0NssyxS0aIm+Cs2
         KM47kAJZOsWHNCeFP5FWK0quHTN4zfQ9WgBlBvknQ9EalAoJJi5QpY6kwdChMcPPyHSP
         Dgreganb0k3DB/I2NrPnsGMHTEGPSXUxmJ5kodP6CDxiE9dsFS+Xnpo5bBBfKpoWDu/x
         scGw==
X-Forwarded-Encrypted: i=1; AL+hErHdzWMKXD69BoTqM496TUK9bt+FdMCC9AMDvjNerHjCb3gTcGwhsHgpCYDIuWBcrp4LvTMilamF21rj0cM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d90xFqtwGxfojtVsJDbwrXwQOBKD9fvdfBRqz3P2/NvO/7LAN
	8K3r8YcGvGgbou9T4K3By43/ViIMj9MILE6veQua5grCluW0EYZ6Z6NJGgB7LGl8Njw=
X-Gm-Gg: AZFdTZcZjjjqZ+Tz0We6pXRtbYo6lsKXCCBQM0PRjf2dDzRhJKOO/XVoulHJCJ5MlVU
	wme/UYWgcbNYbAt3fyrJff0d9r23AhGCbb/+e1Og05LcRTHb2Yc5zEkmKNGB3Z5AQwTCuaPNOQt
	0u1YRMRdxG4ufBgxDhJUkHnf2msBnNAYF46fZBPIzGy5OT0gWWLlpatiEDXgM2xoQA2N7EKCQFE
	gMOx5r6vNGiw0jRXcCLYvjzv26XqSFReeBDrxwIrMqP8QFs5e3fHit5ZVIRXUg2q+jhq5MoYM1f
	mhWdQZxWCqlXEykxi4o6s7h/0TV+frR8afHnqRn8AV2P9DnTF1pS2g2VoQIzuSKT43RYwPrlKa8
	ULFJv2LQ7L4E1ZYiiMAiIncSlVLegbDH6C7DYPdUbgf4ah620x4mS+TNuX6P08M3M0ZstlXDt32
	5gJDxhEfD8M/m3kApi11IMF0e79QRf3ZYJVCn4/SkW0rrWsXiSOfPktYBDlzWTfzLG3RFiQCwqV
	Pc+EpBDV7+m9i8N387RX78K4muWoJw1+2ImZBv9OSeWaf1RE5OHft3uMIKwK/4ZBEYGaOW/2oEe
	k/hMTZC9XdrXo5O6gnKVLycy0NGrZWnVUr9k1hEVOHXyU0qWqKbaUmAkd+dWNTdY2kPD48FlEfW
	vN0RaWZrkoc8afw==
X-Received: by 2002:a05:6a00:929c:b0:8b8:39ac:fed9 with SMTP id d2e1a72fcca58-8c7ddbc8689mr24630678b3a.27.1796029684410;
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm16825663b3a.55.2026.11.30.01.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 09:08:02 +0000
Message-ID: <20261130090802.714600-1-william@wkennington.com>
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

From: Tomer Maimon <tmaimon77@gmail.com>

The NPCM7xx clock dividers are programmed by the boot firmware. The
driver registers them as ordinary dividers, so a consumer that calls
clk_set_rate() reprograms them.

Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
keeps what the firmware has set up. clk-npcm8xx already registers most
of its dividers this way. The SPI3 divider stays writable.

The one in-tree consumer that sets the rate of these clocks is
spi-npcm-fiu, which asks for the maximum frequency of the flash on each
transfer. FIU0 and FIUX are clocked from the SPI0 and SPIX dividers, so
they now stay at the rate the firmware chose and clk_set_rate() on them
succeeds without changing anything. FIU3 is clocked from the SPI3
divider and is not affected.

Signed-off-by: Tomer Maimon <tmaimon77@gmail.com>
[william@wkennington.com: add the flag in place, rewrite the commit message]
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/clk-npcm7xx.c | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/clk/clk-npcm7xx.c b/drivers/clk/clk-npcm7xx.c
index 562d2d406d7a..cb206d22e0f7 100644
--- a/drivers/clk/clk-npcm7xx.c
+++ b/drivers/clk/clk-npcm7xx.c
@@ -335,66 +335,66 @@ static const struct npcm7xx_clk_mux_data npcm7xx_muxes[] __initconst = {
 /* configurable dividers: */
 static const struct npcm7xx_clk_div_data npcm7xx_divs[] __initconst = {
 	{NPCM7XX_CLKDIV1, 28, 3, NPCM7XX_CLK_S_ADC,
-	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
+	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
 	/*30-28 ADCCKDIV*/
 	{NPCM7XX_CLKDIV1, 26, 2, NPCM7XX_CLK_S_AHB,
-	NPCM7XX_CLK_S_AXI, 0, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
+	NPCM7XX_CLK_S_AXI, CLK_DIVIDER_READ_ONLY, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
 	/*27-26 CLK4DIV*/
 	{NPCM7XX_CLKDIV1, 21, 5, NPCM7XX_CLK_S_TIMER,
-	NPCM7XX_CLK_S_TIM_MUX, 0, 0, NPCM7XX_CLK_TIMER},
+	NPCM7XX_CLK_S_TIM_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_TIMER},
 	/*25-21 TIMCKDIV*/
 	{NPCM7XX_CLKDIV1, 16, 5, NPCM7XX_CLK_S_UART,
-	NPCM7XX_CLK_S_UART_MUX, 0, 0, NPCM7XX_CLK_UART},
+	NPCM7XX_CLK_S_UART_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_UART},
 	/*20-16 UARTDIV*/
 	{NPCM7XX_CLKDIV1, 11, 5, NPCM7XX_CLK_S_MMC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_MMC},
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_MMC},
 	/*15-11 MMCCKDIV*/
 	{NPCM7XX_CLKDIV1, 6, 5, NPCM7XX_CLK_S_SPI3,
 	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI3},
 	/*10-6 AHB3CKDIV*/
 	{NPCM7XX_CLKDIV1, 2, 4, NPCM7XX_CLK_S_PCI,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_PCI},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_PCI},
 	/*5-2 PCICKDIV*/
 	{NPCM7XX_CLKDIV1, 0, 1, NPCM7XX_CLK_S_AXI,
-	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
+	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
 	NPCM7XX_CLK_AXI},/*0 CLK2DIV*/
 
 	{NPCM7XX_CLKDIV2, 30, 2, NPCM7XX_CLK_S_APB4,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
 	/*31-30 APB4CKDIV*/
 	{NPCM7XX_CLKDIV2, 28, 2, NPCM7XX_CLK_S_APB3,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
 	/*29-28 APB3CKDIV*/
 	{NPCM7XX_CLKDIV2, 26, 2, NPCM7XX_CLK_S_APB2,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
 	/*27-26 APB2CKDIV*/
 	{NPCM7XX_CLKDIV2, 24, 2, NPCM7XX_CLK_S_APB1,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
 	/*25-24 APB1CKDIV*/
 	{NPCM7XX_CLKDIV2, 22, 2, NPCM7XX_CLK_S_APB5,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
 	/*23-22 APB5CKDIV*/
 	{NPCM7XX_CLKDIV2, 16, 5, NPCM7XX_CLK_S_CLKOUT,
-	NPCM7XX_CLK_S_CLKOUT_MUX, 0, 0, NPCM7XX_CLK_CLKOUT},
+	NPCM7XX_CLK_S_CLKOUT_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_CLKOUT},
 	/*20-16 CLKOUTDIV*/
 	{NPCM7XX_CLKDIV2, 13, 3, NPCM7XX_CLK_S_GFX,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_GFX},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_GFX},
 	/*15-13 GFXCKDIV*/
 	{NPCM7XX_CLKDIV2, 8, 5, NPCM7XX_CLK_S_USB_BRIDGE,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU},
 	/*12-8 SUCKDIV*/
 	{NPCM7XX_CLKDIV2, 4, 4, NPCM7XX_CLK_S_USB_HOST,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU48},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU48},
 	/*7-4 SU48CKDIV*/
 	{NPCM7XX_CLKDIV2, 0, 4, NPCM7XX_CLK_S_SDHC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_SDHC}
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SDHC}
 	,/*3-0 SD1CKDIV*/
 
 	{NPCM7XX_CLKDIV3, 6, 5, NPCM7XX_CLK_S_SPI0,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI0},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPI0},
 	/*10-6 SPI0CKDV*/
 	{NPCM7XX_CLKDIV3, 1, 5, NPCM7XX_CLK_S_SPIX,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPIX},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPIX},
 	/*5-1 SPIXCKDV*/
 
 };
