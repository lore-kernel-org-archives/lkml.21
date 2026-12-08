Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754250;
	b=fYishYhK6DS7Ib5Iqei70dbzcfswVizNanfqsvySDZ+Q7ZlNdLjnuyZ0fxpqkAFQcIoe
	 XC/ld8niWXRsxvTl2/ui3Y+UYwjhb7Aim7PZo9Yl1Uq1KSzgMa8LaLC0JMXp3yAcpBSH0
	 CMC0ALohW+jtkXaO9rqoYnwCmn36/HM9+DLkk2tQUsMZDVj8cAaqiWw1BRZFZhTWIbTEU
	 hB0vvrwsgHgDvfxIfuBBKNOt4S7Ym91RlGDevOmEWP5riUdbb2U68VJLlxIL9aOJKRRsV
	 MW2JsCkV55QHhbD8uD+vtE4At2wZnFQBtTRPKkcqHncIQarSaHumenIBesFqtBZGl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
	b=0W2bY3zOdu7PkjhzWArkiEMA5Jf4TgYNu88dwS487iicl2+OU9DSHVyJGS5TuC6n2u5o
	 49upm07+I+r/p2zJsqV7BeJ+Up8T09j+YUhOesJxtltQ4E7tCoMI4FlTPsP/98N9TWBEL
	 gG9cwQAiz2SvuybLrsZgwdEeiNBVmobfJ6b13jZn3fUUGcTBZpgFtkB2DADvsOZNArtM+
	 t4WldRTrm5v0y8oXHJV2bkUHUxssrIVuB8XIWF4lBHmS6YzfrOKswxTWo+cjI0MxtfvcR
	 AaQYsv7+GyujsGFQf+LHZV9JtKIcTM8zmBTNCCUjW9IJ/RlN4ZzoJcgwiO9TIn/+SRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R8ZHqpo+;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FC5606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FC5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R8ZHqpo+
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so66910b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=R8ZHqpo+a6DJaVTN0bYenPdu6WvrZsVsJpfw6+gUitI1Fg61w2bvTtZRmkg5s9ZIYr
         tyfXud812SKD+KmEZu/koeM04Hpp9lsPVlnfZ5iFl1UxXYJO6Bkc3qwEO8QdtRWnWOsQ
         uH4WK8Hlt/jH+j/HYz7TcGOd9W8+5YHwMRkrhaP7hTUXX3enEL3A4b9BKuE281rcKGuL
         CnOdv0jqh9ipPc2bKDw19dD4k6OgVbzNh6w5yMyLODXw1ekzkFM7VGGfwxUn2Si2m+Dn
         ncS4UAxzop9VtbRuNQIw/2M8y9QoH658UsUJdwAu0u5Dz6xML3tjbP7Ci9C1nGCf8Grh
         bCDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HsX9pmocFkHiLVWJTs1a6+yftp04E3FohqBXQOEXBNo=;
        b=VO1F1TBqb+RK9t4XLOwBf+lJRiPvW0R555y7mjXMnGqfjcURqePcVivgtG5Vb/Wwph
         s5FYVL2lX8d/RRkg5I6MRbh0yBFXiZ4M79U/L/dhnTYUKZwY7hXxXye11Rf7avTro62t
         t3ePrByVTYLgL9FN+xWKtRG/Oe77meafr2KvRydoFrk7qw17qV6d4WJ5Fb8xRkLps/Jm
         /5WgQGlxLrpo5UW4N9ujrCYkGYmi+z35Z03MVdfjogEgW4czgsx2yqS34SOe+9PWIYQk
         OqxYpSP3EuqlecJXhCUDK+34hQXkec9kbdyoMRad0LDShLpow5Ri7b3FOaLgyznaccI8
         LUjA==
X-Forwarded-Encrypted: i=1; AL+hErHWvCYYScfQbkCmzxBApTrYbU+6dyTxgruYr1euuqPsGX0BO28BynLtB7dAk2ctU3Bw+GPVBeHKRpB64Vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uESAvEDTYTpqPWYO/q8UTbvqOoQ4ajmjlR6XSpLfLYTEHtN5XHa
	BkAHsqFykZJWie45YJAPCbilGCzvfQXh4AAp907Bjuh2+IWZovud/xt99SrsAuuC5Uo=
X-Gm-Gg: AZFdTZev4zavgBoxoxXFJGsZlnr2Najnl8CnJpItCQyjPPUB22ICq6D+L+yjX3b0CgD
	R8zgluTr2ILMR38/7GeoEEQp/UeFKETv3TsK7xrvwoLhBGrgKMX8J3sGlOroRkO8sfgn9huGpa3
	T89gtOvFF/waYPzWT51GdVR0byS0f/gmI69wD5XlKgBcZr2C+/ack2mqFwtDlnGDMSmQkOJ6gz9
	S3Q23mCDpcAq+SZbWF+/s8cnhkcmgVRHz8PMRh/GmsoylvlnPCYfmMYvAt4kc+Gd/ellOCGAsso
	IwzlJUm4mIT3AxwXAWlVQ4GmTwrS7yFNGvVwYdlv8bxJN9L6VEEsgJhO1pl71mzB+ox9LYqWwcV
	tS/SmzMgFyb/smlAeuCSmbFSs/x63dAr4cDjfbEulTx+35u4k7q8shcwQJLOah2PBKfVLEDWWtc
	XF9drva/uGD4W7IhxYOksijKO8k+no2hs/pmfdOMT1ruDp5Y6NYG3x8JfB//t479eZtG+m1/5TE
	NvsZUv7K0pBcyJqnne6pn+t/CzML5Sgw9JRDjrHEKyiwyfo/gQDpdWdX1EiIOCfgUa6udTmMUmz
	3rCHUWjDn5tomtMOrYZbE0q5/OXrgBoYiNJNHB7qimeKiLDKlqhZy9aDbpnDw4TxpAk5j1X5DMQ
	Jl9qLg+x7U2d8m2cJko2F3k755rlT4OoU9Aw=
X-Received: by 2002:a05:6a00:1d89:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e4f8803051mr492891b3a.0.1796754249400;
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Tue,  8 Dec 2026 18:24:03 +0000
Message-ID: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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

npcm7xx_kcs_probe() currently requests the shared IRQ before masking
core IBF/OBE interrupts, leaves the channel enabled if
kcs_bmc_add_device() fails, and defers shared IRQ release to devres
after npcm7xx_kcs_remove() returns. In addition, both probe and remove
only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
KCSnST state flags, and any buffered byte in KCSnDI behind from the
bootloader or prior binding.

Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
pending input byte from KCSnDI when IBF is set. Call it before
requesting the shared IRQ on probe, and after kcs_bmc_add_device()
failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..23f83832e 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -7,6 +7,7 @@
 #define pr_fmt(fmt) "nuvoton-kcs-bmc: " fmt
 
 #include <linux/atomic.h>
+#include <linux/bits.h>
 #include <linux/errno.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
@@ -25,6 +26,10 @@
 #define KCS1ST		0x0C
 #define KCS2ST		0x1E
 #define KCS3ST		0x30
+#define    KCS_ST_STATE_MASK	GENMASK(7, 6)
+#define    KCS_ST_STATE_ERROR	GENMASK(7, 6)
+#define    KCS_ST_SMS_ATN	BIT(2)
+#define    KCS_ST_IBF		BIT(1)
 
 #define KCS1DO		0x0E
 #define KCS2DO		0x20
@@ -40,10 +45,17 @@
 #define    KCS_CTL_IBFIE	BIT(0)
 #define    KCS_CTL_OBEIE	BIT(1)
 
+#define KCS1IC		0x1A
+#define KCS2IC		0x2C
+#define KCS3IC		0x3E
+#define    KCS_IC_SMIPOL	BIT(6)
+
 #define KCS1IE		0x1C
 #define KCS2IE		0x2E
 #define KCS3IE		0x40
 #define    KCS_IE_IRQE          BIT(0)
+#define    KCS_IE_SCIE          BIT(1)
+#define    KCS_IE_SMIE          BIT(2)
 #define    KCS_IE_HIRQE         BIT(3)
 
 /*
@@ -55,6 +67,7 @@
  * dob: KCS Channel n Data Out Buffer Register (KCSnDO).
  * dib: KCS Channel n Data In Buffer Register (KCSnDI).
  * ctl: KCS Channel n Control Register (KCSnCTL).
+ * ic : KCS Channel n Interrupt Control Register (KCSnIC).
  * ie : KCS Channel n  Interrupt Enable Register (KCSnIE).
  */
 struct npcm7xx_kcs_reg {
@@ -62,6 +75,7 @@ struct npcm7xx_kcs_reg {
 	u32 dob;
 	u32 dib;
 	u32 ctl;
+	u32 ic;
 	u32 ie;
 };
 
@@ -69,14 +83,15 @@ struct npcm7xx_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	const struct npcm7xx_kcs_reg *reg;
 };
 
 static const struct npcm7xx_kcs_reg npcm7xx_kcs_reg_tbl[KCS_CHANNEL_MAX] = {
-	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ie = KCS1IE },
-	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ie = KCS2IE },
-	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ie = KCS3IE },
+	{ .sts = KCS1ST, .dob = KCS1DO, .dib = KCS1DI, .ctl = KCS1CTL, .ic = KCS1IC, .ie = KCS1IE },
+	{ .sts = KCS2ST, .dob = KCS2DO, .dib = KCS2DI, .ctl = KCS2CTL, .ic = KCS2IC, .ie = KCS2IE },
+	{ .sts = KCS3ST, .dob = KCS3DO, .dib = KCS3DI, .ctl = KCS3CTL, .ic = KCS3IC, .ie = KCS3IE },
 };
 
 static inline struct npcm7xx_kcs_bmc *to_npcm7xx_kcs_bmc(struct kcs_bmc_device *kcs_bmc)
@@ -114,12 +129,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
 	WARN(rc != 0, "regmap_update_bits() failed: %d\n", rc);
 }
 
-static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc, bool enable)
+static void npcm7xx_kcs_enable_channel(struct kcs_bmc_device *kcs_bmc)
 {
 	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 
 	regmap_update_bits(priv->map, priv->reg->ie, KCS_IE_IRQE | KCS_IE_HIRQE,
-			   enable ? KCS_IE_IRQE | KCS_IE_HIRQE : 0);
+			   KCS_IE_IRQE | KCS_IE_HIRQE);
 }
 
 static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask, u8 state)
@@ -135,6 +150,39 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 				   !!(state & KCS_BMC_EVENT_TYPE_IBF) * KCS_CTL_IBFIE);
 }
 
+static void npcm7xx_kcs_hw_quiesce(struct npcm7xx_kcs_bmc *priv)
+{
+	u32 val;
+
+	/* Mask core IBF/OBE interrupts while preserving SCIPOL */
+	regmap_update_bits(priv->map, priv->reg->ctl,
+			   KCS_CTL_IBFIE | KCS_CTL_OBEIE, 0);
+
+	/*
+	 * Clear host interrupt output enables before clearing HSMIE/HSCIE,
+	 * as required by the NPCM KCSnIE programming notes, then clear the
+	 * remaining host control bits (including HIRQE and HSTA).
+	 */
+	regmap_update_bits(priv->map, priv->reg->ie,
+			   KCS_IE_SMIE | KCS_IE_SCIE | KCS_IE_IRQE, 0);
+	regmap_write(priv->map, priv->reg->ie, 0);
+
+	/*
+	 * Keep SMIPOL set while clearing PLMM and direct output latches.
+	 * Avoid RMW because reading SCIB, SMIB, and IRQB returns live levels.
+	 */
+	regmap_write(priv->map, priv->reg->ic, KCS_IC_SMIPOL);
+
+	/* Put channel into ERROR_STATE (0b11) and clear SMS_ATN */
+	regmap_update_bits(priv->map, priv->reg->sts,
+			   KCS_ST_STATE_MASK | KCS_ST_SMS_ATN,
+			   KCS_ST_STATE_ERROR);
+
+	/* Drain any pending input byte to clear IBF */
+	if (!regmap_read(priv->map, priv->reg->sts, &val) && (val & KCS_ST_IBF))
+		regmap_read(priv->map, priv->reg->dib, &val);
+}
+
 static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 {
 	struct kcs_bmc_device *kcs_bmc = arg;
@@ -145,6 +193,7 @@ static irqreturn_t npcm7xx_kcs_irq(int irq, void *arg)
 static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 				  struct platform_device *pdev)
 {
+	struct npcm7xx_kcs_bmc *priv = to_npcm7xx_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -152,6 +201,7 @@ static int npcm7xx_kcs_config_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, npcm7xx_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
@@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 
+	npcm7xx_kcs_hw_quiesce(priv);
+
 	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
 	if (rc)
 		return rc;
 
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-	npcm7xx_kcs_enable_channel(kcs_bmc, true);
+	npcm7xx_kcs_enable_channel(kcs_bmc);
 
 	rc = kcs_bmc_add_device(kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		npcm7xx_kcs_hw_quiesce(priv);
+		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 		return rc;
 	}
 
@@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

