Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265965;
	b=3U0YEy1TwqfVjjfzT+F1E2FPm5a+izoAk2yO5zGt9GZN6vit0zKB3NfgOCYUtlNCd+t+
	 MlK0NrWYAop+2thEE6vuTkPSNNbNfk2OFis6yfpfgBBHBUK/WBCU4Bf9s1XhzQqI4+sRS
	 l8E3OlSWzh9T1Jp6hTD3Ooqreu77jveZZc3OLXuKS/Ap1ik7xcUlPKtDdlXDAgdioNR6a
	 JiK59kZQbURtoFLJSLXZwMEb7rvh5JhPXcfJfdWJxYGB4iOLTHIeqnN0cFU7RMn2FhzQu
	 RCUhHGw6hlCnQT77wVJLpZdyh5wFxaUJiE6AOBLrtF30RadrTSYUofcj42ufiUIaHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qL1i4/VKoGVTNAQBPOS1eFnaiHZ5on+P8ArADRSDVfQ=;
	b=KIqibcldCDoVbI8yxShVU383mPCVudzF0/o7aVhOxamp2jcCWf5aGVGm1dmlWLkukdYZ
	 d5S974GB+eSLsbfF++tGrKdzcag+OqSfu82SBoq5l5HXRFlv7DaXDL4UgbrX1Ah7kniDx
	 O4lur7fmpb9kpnh0yF39rA8RkMAj1RRkRi2Hqy7Y9YAqcvc3tm+YABCKbdPns8N/x/FKJ
	 3FvDF6oD3lVscLdYcThVdcWS8jcF0xVDX/NZR29Hp38a6O9UjPPByxX43s0uAtbGNDxDw
	 eoPkmr+8u9ss7FI/uYuI3r7pRd1fWi0haHWxfIQLNTqWP4+DTyJQOvlaEMwOUl1pkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2zjSgXQ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD08606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2zjSgXQ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5786e099cso14450725c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265964; x=1796870764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL1i4/VKoGVTNAQBPOS1eFnaiHZ5on+P8ArADRSDVfQ=;
        b=s2zjSgXQMmgYlcYkBBjJUNLQSdXRE8b/XQ2cm1447YuxGuoSqOBFJ3OMnVbcmUkoq2
         Zo4ZYhe2B+jEVBz4Ef7Wec2/DzF/Lmt6dPjcz3rW2Hk2BE4V56M/Rfj1/CcOrEc33zYG
         9QaE3tvsjS0vomL52xXzpCumHYp8dr1GM24sbD2/xtkZCehXKFXJn/nnVk3bDm/Oml1m
         xA8f/y+5aOFRE++Ki4az8zmXeAR7r6TPW1n3A3XqQPgB5nMOj2+uUHo4Mkl6tHDd9RWc
         uPIluEMXXJb14SxDoJ3XIj19fXp/b6B/8d/84BiRR9HjCxtFrpEefO4Q3UzNJrur9Ggd
         +xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265964; x=1796870764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL1i4/VKoGVTNAQBPOS1eFnaiHZ5on+P8ArADRSDVfQ=;
        b=N84U2C34dwrNZXe4MlUZvwZBJQDqCPgWVHqlUJzf31uO3Xrx6jR/ErcJAY5smbtsMg
         kuPRCMQYWThJzhR7j6gyWKp7MKSLvrPrUAQMBiGQOAFPAly1RM3cGWCp7fW3NpOV0rwu
         A003dPLBJugYEKKgZqD93zKPAgDgy21TfaNsUrjofov2vtji9HygUmAd6cDB5UeumcD1
         kjC3RbeBxSlBsm/0kuIcTt+/rGygcc9KVv6Msjxy9gJ/Pn66mv8uYBytY82yE1mS46m+
         n+a9xEtIps7L16r/765e/zOn3jlYNtVBYhMD7xMhHgbc5GyqjPJNRra4S/fztHfuvLsA
         3wOQ==
X-Forwarded-Encrypted: i=1; AL+hErGJUiUS+He758TuSimGxgKlk9qtelRsx6rqQs3iCbEDedHjTqKidSs7DBqXy/bNjw1Oh2mf1Tpoe9ig6Ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RiFbCZEGlvWgwBrlLzNZuFJ0xlZHpSWvxdDxZt3ERYDs4mYjk
	HMSx/ZawlVlVHdDTrOo0DTPtXyjFr6JcFuC+SKNUYVhljFMHB5RS0jMe
X-Gm-Gg: AZFdTZcc8E/1f6TZ9ow4W3zQqKSetb0351j0qlRjjDSI5L+OKyvFzFU3EfCsTNZQzJm
	XRl5Hfg5q2hwIqKYRePjJzkTyGdRDM+29ksQhqqnU6elp2I5bmxO+q6QNN8CxizYkfZD1lgE0kM
	fxVW9WWgi+PVjJPUeiR2MxWtq3fdzHBvhgA2j4sC/gx6Ip/oWzC2qnr4Hf+tF+7CXhuhrbikWS9
	IDC+GnqaenY5CFOY0a0U+j2TBZcDlUpkADYthiWSvXjeOQ7y5Rppn/hMoUSIS8z3YS9ACSIEWgz
	+O1WAIE4ONVZCo9boKMX+Du7k/ll6PPTThhxSIMNhdXHs7yE8JU5teMggsCI+2G1Zxu/gLuR2mM
	zOY+Sn5OM02LemHkC5nL8nsUjUY/TGLnOWM6zuoiQWzBvsmKl96pjYUn2P5fXdviaFMG9jloQXj
	5/jT5+Os+hu42PuipeG8QQICfVnQPV8prHiE0u5E80aiQ3HgP0gLohGl+M3HUOuV3XM6vtgjOwb
	D1D1YfvAm3GNdJ/xR4fmQj4ua7Okin03iDMUqrGEP//+1tXDVAwXvizpr1ZU1C6ZJw1fITiBUj4
	Lu0FKz006Kbs1wVJlyy0fMok2KwppOjq233EUqSUb+LlOdqsAu4lhUh1TbasVNwHgsHqNOhlz2Q
	1
X-Received: by 2002:a05:701b:4583:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b5569101fdmr38952711c88.29.1796265963724;
        Wed, 02 Dec 2026 18:46:03 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:03 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 02:43:35 +0000
Message-ID: <20261203024338.13729-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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

prepare_function_table() starts counting the IRQ banks at bank 0, so
on SoCs without PortA the first IRQ bank gets number 1. On the A523
and A733 this numbers PB to PK as 1 to 10, and PK is written past the
end of irq_array. Start counting at -1 instead, so that the IRQ banks
match the interrupts in the DT.

irq_bank_map then maps them to the hardware, and both SoCs need one
for different reasons. The A523 does not implement PortA, but has IRQ
registers for it, which its map skips. The A733 uses the NCAT3 layout,
where the IRQ registers are part of the GPIO bank registers, so its
map gives the GPIO bank. Apply the map to that layout too, which so
far ignored it.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
---
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
 4 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
index 001bd42afa3e..9ebe0136d736 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
@@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
 
-static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
+/*
+ * The A523 does not implement PortA, but has IRQ registers for it, so
+ * the map has to skip them.
+ */
+static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
 
 static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
index 456d9170c2a2..1540a8420e13 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
@@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
 
+/* Maps from the interrupts in the DT to the GPIO banks. */
+static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
+
 static struct sunxi_pinctrl_desc a733_pinctrl_data = {
-	.irq_banks = 10,
+	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
+	.irq_bank_map = a733_irq_bank_map,
 	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_MODE_SEL,
 };
 
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
index aeaf5534cf80..ea90eb28d9e7 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
@@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
 	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
 	 * The extra functions will be filled in later.
 	 */
-	irq_bank = 0;
-	last_bank = 0;
+	irq_bank = -1;
+	last_bank = -1;
 	for (i = 0; i < npins; i++) {
 		struct sunxi_desc_pin *pin = &pins[i];
 		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 7c2f29e75519..09ebf67767c0 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -257,12 +257,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
-	return IRQ_REGS_OFFSET +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.52.1

