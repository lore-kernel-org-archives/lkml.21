Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274806;
	b=UdcqcvywqOgmhSnFRJ0DJTWiZIs/cYWTkGUuZXYY99HvkhNuYe1kvy6KMi1N0sKqkDTO
	 EXK5oIZjL76vput7q0qkfseBiDARSZ5nBiPDOVbTJUGTte3ODwl7Ron3oNXGLkjn4VB5f
	 +Okzj3WtYeTde7Iu8WUd9116VPIO65RvyhHztywoy2ZAsfex38gSUafCs5PjaOArYRzXM
	 FbgZlOtfSdfWhevcNLV1AaP1JLHbfiKsItx90Tj6VGoPPMMOy3lRtnOBAkFiTfx1fBZ8y
	 /T5Xt3p+fMK0iEEVreHcpYCw+eVxZkS3cnDYPrpOEgDLfrICC3nbP7a2aW0puefKvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
	b=fgleSeHiLapQRaAfGayj9Nyl16zjz8B2Pzii+0ObbgTJUslLJ4IZtKmzrCVop0IYPQ7x
	 FBbV7nvXEByXzvKe5zOxNCxBVL73vn3I07qMYjTJnif9/YQvQxdibaImTamqORtZkGHSJ
	 I1ZtNR2CJahEn9WvnXP9V2PH6eTh57YLumogucCHhfEPfdDHgEZYVeEp5PxO+PoNB7tz0
	 davHhAjo58AVONt/wMJZY6ggJVrNRiMCK9eYaVwUY5HmaLX+fPjBSqnSfz0syS7C6u96e
	 wIOvk/QSgiVKorkSkGOIpYFzrO7hUQs8hVVHHv2Y82KbGwHDMrrte5EC2ccc78LAvKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6132A606A333
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6132A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wt9tEL30
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1507310a7so970628f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274805; x=1798879605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=wt9tEL30Gdyk1M6qb/USUSmwSZPopjeYwjVR9bCeY4ouv5WqF7o06MRYNSjA4Cg8Au
         ZoA1Xf4tWkTY5df6kD+TxCt+ZSZMx2mbYKp1+mEKyeHarNyIZtj8EzXrkI8gCRO7RNPA
         ShDTS2v1KytrFcsvoE8+dzTN23mv0KY4w7uPB63O/uY9R34E5ai+1HwA3PK0Vj6/gOTF
         MTqYMhZ1aU0OE49hnylfWy8sNlerWjN06Dv0zCdohkBq3weXZ41S3Zo2d/EL7GBK+sae
         /s3xHUIYVdHWPft1AcB1xNC3QmSNHSQ9dvw8GtwqXqDMfcpmPsFRMv0/sjNMsJzUzzho
         +8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274805; x=1798879605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=1FC3/EVzpOZWnVfYUWf2rXglC3SQxvdG7zfFIj7iEFuRhN6eHHtTGchISY1mYaBEXL
         f+NXDCrIVZvPoZ+7LVrgATvIfsbVYe6aQep5JMJoPKt8n+LI34DqDCFEHZTCfnAG1QCS
         OxAiRrKZYSttnq/e6ba/O8t9J31Y18ZVik/tXW5Te9GRsFT1c6JS+UYcDGmkOXmwEfNb
         4leHiyYqlr6JkMah4DBsCws/mlvIPYn7YKPLbaTBgk06N7Kb4ZVkurICszddwpjZ5NC3
         HLn9HmtfoRf9YzuCwqhrbSuLKpCxA5ObTPk5+IKExJI+KJfTV1sFd0LgoDHWihi+/bzO
         n+NQ==
X-Forwarded-Encrypted: i=1; AL+hErGgaRaHfogGvhxCL3qKvcd72SI6+8XWu/u8bUj4wL/CfaOejA3oX4RoFNPwQKKwXr2pBomTXWW3Oy8zqaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPm5wwfCQklg9mwvPRC6qeynKpjZvsJPACcUDiyechHFVn+/tG
	2nwAYumTVGWlgnEgKtEx8BkCiWokMsO/QNNqiVYJ0kClHPKcgaqAzxSZ
X-Gm-Gg: AZFdTZdxgk4BqLntWlXAiwlZle2aaqIJz7hsokUTQwC1oz5sVZmSSAJREURS5PRP1+1
	ttCmMTizwwwsW7MwDkQZpYeXdAYfavXrpmcsp9VTfrp81u1v8N90qBTEnzCbmDMuA985h92qD5T
	y1+zUkPHmJEl7fNBnYyqVf9P7gc2Ys5VTtueHb49IENGS+mnbFKgmtef53XVIOKKKrBG/2dx2AE
	wDgEUW9QAoI1WsI60LbOiJy+4oM91ZBxJ+TXrJHFL8NRFvtNeuYrtaQ9rGfgj3LDsA4VzjAROAr
	nQfXXZUByoCdE5/tCpFezWsOidkQ1DR3YuD+lUd8mhd0fCXz4eavcehegs+3dN1bUQfEABpW80s
	EBsdRTnpMkdviaHyPWvhQJH/znPNB63Bg7sQu6TNRZcMcL/Z4ZyvdtcUHbDmADPkO2LpotSUhTp
	9wbCpjtcXBT4CE/JaV0R4YBFAm0c6QOu3FpzPoZ+WeNod3evxXE6+jS+XsBANEe1l4AcB+seId5
	gqti79X625hLoH1rS9vg1fj89TgPPk43TTsA4Wn35WZg+ZeatdP/l++I8sOytY7SDuN9R8G2kUC
	2JDhz/F6Ed5vUhRAomwxdxkK4tGnUI8FN30fNo+gSoHJxNzi9YDeUPuXi6eDDyfjSwy1+W4K3BU
	4Taar9rPZqEogIQgs4w==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr19333189f8f.21.1798274804679;
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 26 Dec 2026 09:46:38 +0100
Message-ID: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as most other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

The D1 and D1s already change PLL_CPUX today: their CPU OPP table
drives the RISC-V clock, a child of this PLL. The driver waits for the
Lock bit there, but skips step 3. The PLL notifier adds it.

The T113 has no CPU OPP table yet. It needs both notifiers before one
is added.

Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0

