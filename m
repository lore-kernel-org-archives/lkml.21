Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123791;
	b=5HqzSFPsyuqE2/MB46WEDj68F/e0FxTBCw1tcH33w8DWmM9qZ9qGK7+sSxXfjb0hgV3C
	 sTRGNueMwRdbuZVUAtJkWVx25ibhOJyJwGL3dzDWMGWhe5gw8GMjRtmfgtLNz9Q72zS59
	 QCwE5vpU5Pzz7zc8erVBJubMgyBjkMsolInWdw3XVJ8XDOf0TIzjSX2wDoVReBw1ogBPq
	 GHdPA7znX115d4z7Cm3V3uSm4mG8q4oRqOJiAfRKmGPff35qogspnjMedjOqpRu+meBFa
	 tHP/nqApngapTVEZ+/q4gHG1emh2QydyVPQBxkEPqYeqRe61hHHtXgWxW3POYTwpjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
	b=z7x6HrE75RHolY03JY1s8DRNz8QCNwtjobphkOagnRZe+hWhpxpg4420Y2AQhST/CPgP
	 17kxNbaAlLI3+KfUAbij+P3yMKifuzhrjQSTqOh2bYobQc9gnYZCY/HY6hD1UTj/NfZAZ
	 Y6bmFblcmrpua7HkywYbWCfWPcLRmXLKyI/kxR7ZSMW1aLp7ukSGPejEoN8fimcEGpLrT
	 cEJ83+LwUqdKBYo4VdeKt/u65gflc6ZClMyGBVzr+Jb6s28BjTmkreV7hrkU6jWBYWZPM
	 whjoVFaxBp0SOr2JCY0VT1P2aMhJePCHc7bJsStQlXLns7+k6I/7oAyHBCWc20ygwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tqDLDX+q;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EED606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tqDLDX+q
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded3aee68bso920637a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123790; x=1797728590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=tqDLDX+qj4seKm+gQHP7ugDh6hCr5UdY5JHJsDqRNO2Ac0HqHlaaZkfuKB3UTCBzL+
         jD5AkJrjfo7L1QeK+3x/+TGARTmdZtAZDm/7fpbqmxBcYSD7brHtVxwYUhMEWfEizZVo
         2dZqGuKo4NW6f61kf6QqRGwOBq2VYT0OMswWf9Y4GgWDRyCik95LW+OfQH2JrkxCDaRP
         PnEplK15j8FylBWnbx1rw6uaOOidkqThPNRWA2+gcuofdR4iPh6eae4p7avofHrqUZ6R
         q62GusAeaD/R/f4q4lyx8AUTJRrO/AnzOnH9DcGAz7BNXcDcmK09EW9PTOBhxAhtK6up
         Hp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123790; x=1797728590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNYzGCzzCp7Bpc4TCrNEqrIqI+uFnHBnSQNFD0PdjSs=;
        b=HmZyTPeB7UUKIz8CVfeF5oDoU+YPJQZkuOTThT4u30E0qztAgbrxZoyu0PUtUumfOx
         dGj0CovtV7cMSaxDI8sos/fTZyAZ71jFXYcmKNZ+VB0OVbz7SxfizTirm4ry7uujpJXC
         1qcJTeq0UNCkMST873QtCZjjYg9dOmUQFFHeoPoxPdj1MN3Tk12pTQcFVcmePWHzDT/0
         FXo+cBNUUjUs6gVewEB9bMJK9Xar9GMUb/kmPp8e4s/lGUK0OZ923pEoFuhUB+6gssNy
         HDAP/IAaVsyF44x9OI78ZJUKcec9QRcv8dD6+6d+FKvxfIfdzB0kER8YNgCe8iSya1h9
         8YFQ==
X-Forwarded-Encrypted: i=1; AL+hErEhAVoPRkf/h73rPEK24z/rwAMq4p4a0Nt/xZbv53PI0+9ZMAweWpaxoOzJ8NYYMd5b5GqMtQtKZRZDzas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQuQIX2FC0sto7gnoe9sLLnaaD880Rca5/b6ldduI2z2aDON2H
	AiXH+mxeeT7ZFH6ewIv7KFIyY19+8EqXMcWpAoHeml1lzustWGJbWJHPhaF9yemxBGY=
X-Gm-Gg: AZFdTZeojQH1FO++cleHoqygSOh4plhEzw7so6gs70tghHSG/yKgoD94G8XGX+d1SJ5
	t7qtEY2l0tB+3f0IiIJNmw34F6cfRCuYJT4e1dMj90oBBTzAK6jV5IzYJNihw+tv+051d++TsOD
	ATTv+VA//rUNBEHyoRcJq5toz6BY5EqwtWkzlbR6/W45wUBvGMGK+UhWAJQvwTqSZ/ujzAuzrKN
	GOWPHHHw5APr0Zzq0Uh8YRYsFv1Xc6hi3q2QHrQ2xJLCjDl1ilpaUehEWRdhtF/vSobLKOylRt2
	oJJPPQjrLDrYY4mbBAUeWmsinHhhamCiQ0gswK/d1KzDuDOxgsUctuWv1bot0jw1vX1L3ZH+btI
	VfZmNdb4n1BBd3dhMB5yt11sP0mVA9ne5TcKp0gYmxV/fku2kM5ryB9o9HIV4ItNjzBCrdqDAXU
	7PJ2hL4BUS3E8Z3JE5cfRbERrS+zbiqL/u5i7klhYo059tPJCc7PYRQZ98zJVwY4hvAfshlOYNN
	SJnAincLgudbUAWcNg1i07cRqvi1BKRB+HJ4Vdyxo+VAp/vohh7a1eQrE6sCKQDXVbQSKckoNFb
	CLdXMSkAPYD5tUrxyaq0yjs0VekVZKksVeAf/IKDr8/FRcoFNbBtkVgBEgd/x0NDA6zv843QKdW
	o6jK8vwMTGuK5c8kpuj88Nr2u5CdbQdeSx80=
X-Received: by 2002:a17:903:458e:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f49ace7d4bmr23900975ad.33.1797123790045;
        Sat, 12 Dec 2026 17:03:10 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:09 -0800 (PST)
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
Subject: [PATCH v2 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Sun, 13 Dec 2026 01:03:03 +0000
Message-ID: <9a7ef18eec201c46b44ae4f2911947c06ae14c17.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
core IBF/OBE interrupts and leaves the channel enabled if
kcs_bmc_add_device() fails. In addition, both probe and remove only
clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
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
failure or kcs_bmc_remove_device() on teardown.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_npcm7xx.c | 69 ++++++++++++++++++++++++-----
 1 file changed, 59 insertions(+), 10 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 7f8c8b09f..34b5f624b 100644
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
 
@@ -74,9 +88,9 @@ struct npcm7xx_kcs_bmc {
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
@@ -114,12 +128,12 @@ static void npcm7xx_kcs_updateb(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask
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
@@ -135,6 +149,41 @@ static void npcm7xx_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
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
+	 * Clear PLMM and the direct output latches. Write SMIPOL as 1 rather
+	 * than preserving it: the NPCM7xx and NPCM8xx datasheets say it should
+	 * always be 1, which is also its reset value. Avoid RMW because reading
+	 * SCIB, SMIB, and IRQB returns live levels.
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
@@ -199,16 +248,18 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 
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
 		return rc;
 	}
 
@@ -225,9 +276,7 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	npcm7xx_kcs_enable_channel(kcs_bmc, false);
-	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	npcm7xx_kcs_hw_quiesce(priv);
 }
 
 static const struct of_device_id npcm_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

