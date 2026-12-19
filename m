Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700223;
	b=dUiWOPNbyDwWP5ExTVzCVxmqBttVhsTIs6hniuaWkh2EHMElWeRtBGRwukAaGxt9KRw/
	 niMUTAY5LRfYHx457Gc2p0XCzx56pt0ebDz/sVKLzqHwl4GgqQCUu1eHLHWFKCP0SPQpZ
	 dlIr8oK5iLnkQgUdUyjrraiMxOG4+FpeSg2ez4vmdGsUTJVCFCG/+byM5Co9D7AfDUk7p
	 l9y25lSVGLjUVdTUkhQ6I02Mwgd3IL55Mf8M6JOUslJ0hRrZBb53g1oxZUOXz4ZDUF5jN
	 ab76DhmKaLXCTc4vVqbHGyy+eD2WRvT4QtCIFJ3GNMZOKr1EyJ9CaiNWLPb+wgXcBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
	b=BfD5+iQNb0jXPzBqR3UpPMtJQrZzcM26O5FvHgJaX6FSZW7RXZR/VXSY+g5GmqTIbOYO
	 20hPABF9myJZI4CHV8zB/gKkdIlatOhB1eYg6AonLJOCAai3+m98+INm/zz1vbCXf/oD4
	 yOW3SMiY6LPyUnI5RifRK22DAmGNi/ffcGckNAXtsW+zRwzOGha/bg4VJinKCXPaIHunL
	 LRuGzB0wMJJFf/YQG14HeH1mMsmtx8Cr5lEZAiW7PqZeN7qhAnnfNN00gqxwpfDcx2vI0
	 JQ00UwhKoJl9VO2VbXnm9o7BDdECTRSzH4dhtehZDBX2bS3dWggeBRQyIPUBnCnQcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0777B606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0777B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mEHMkZ9U
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso506352f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700221; x=1798305021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=mEHMkZ9UoUseg0xYetwu1Tj3Mkg1QsK9DPqrTjVbs9ZAiEapOd9ycM6nO1+9RcrltJ
         7LYW/hOMLfOWUqKy0xlyZ7Po3HVn5sqdDPSPrf1LkzNyJlU4HHbB48Qt3jIZ9FFwBG8e
         Mv0ARgMStGATazzA3COKimQ0sqWrnSQn9KM1FrXJ4t2L2AqZLjNRzy9yXTvQtoFmPPvk
         epgJvPkMUbK9V0dgGVN4GaS5cB83QNXouwP1D2qSvrKihh36T2eEl+IJ5tq9817/Mohe
         onHdEeJRmQAvOMl6owrf6cIWS+Gt8w2AF2Bj2VrzeRmqEB081bfe+wSwR1NcwZq+ttrr
         b+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700221; x=1798305021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=AHLwD+rZMVNkV8VxXB42Dscu5dIh19CJXPAyr+KVGz48BJB9pxpug6cUNhuMnkmPm2
         T5Qs3Op8x2VfnT6W0nafM05TaXuPUWXZwmVlXA3HcGg/00r3MP71Af+u487JDNnWYrfn
         Ai2IU8A9JTyGdZ70Ue1KHE+gJYMREJfif2loVgB9w5PE/0q/sEF/a7sI45suIj8mM8AU
         E1sjkRdk5RlpFZXNXgkXzWKHUMvsgWfp4+BPI6H0J3L153LrD555hv5mH2nF6DNB/tyn
         UTR/6HCegFazi5rKcQJ7u9xgaTB+MGly5VLdCAdGfv+MeY8oRHHAetck8PBLVf0YDafX
         thrQ==
X-Forwarded-Encrypted: i=1; AL+hErFNktfcuWoMP5crlNmU2XrTeWzqCEPCZ18rhZNVPd2vAfpXLEatQuj+6xpLBpMO+TtbADv/wVnGYzPHlkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFVaHqkAZlb8qV5cqxig7353JliT6LIOLQcb7NEDHzyKsI//MM
	YbVrzFFkxvJU33X1CHRtLI64BrndbV7PxVSgUs55liehrGQP3KHHnDNR
X-Gm-Gg: AZFdTZdtMd9obrdd+p6iljnjJisSxMoYmzjrHMrQuduoBdYn+Rog1gOMAA68QNrEUuw
	i2XkAFRd0JX9bORQ8O02Y3rcD5BZ9x2vZvbuj+GuJdezyqyn3h8pB9dTe7lue/sUu/O3Jhe3zoS
	ISpLOlTMp6EvXOwBcnONaAmao8D9zqIAhA/Bc2y/DfJXKMAsNe3L9AWFt2Pwjbc2Ep8MJv4VzfF
	LWw0YwgvVApFBIy4TAlW1GupD+VgVRLTY7s+nj7nNIuav8G29eVBeznTTvO30VytMR+/TZFk3cO
	qpX3LtBRIq7LRIASlRxeKugnPihkAH9HwEm/7OITMWrRwbev47E+ilnpvCu7zEzKgg46Us2S13I
	WOwdO2/xvG8bxeNxZM/GqDqrOLqExm+gijs1LOUoL/LJl00fZgV8ZfzZpxUpV0LXqC9MNIx7I5A
	58c5jpn//wsyTqRH0E2iRZP5BtRsPpbswUz6erBv/wLPyNurExKG4Vy9wQ1XY6O4mCoycawkN/L
	NV3J5v0nCT59uu1bm4n6daczGAus0zBNnf/DdXEXaey+8KlgtLRB9ho0OL9komxJWpLp5FlE06a
	xbyu63pI8nGGQbY6nQ319VsF2t4AZj2Y+9YKDtrqgc7kTbO0+WnB2vvScrTIFQ3A0iQfdfHr
X-Received: by 2002:a5d:59c2:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4eee4158328mr3762326f8f.31.1797700221322;
        Sat, 19 Dec 2026 09:10:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:20 -0800 (PST)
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
Subject: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 19 Dec 2026 18:10:14 +0100
Message-ID: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

Add the same notifiers as the other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

No device tree has a CPU OPP table for the T113 yet, so cpufreq never
changes PLL_CPUX today. This is needed before one is added.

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

