Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123789;
	b=hZYCQgT04uHXsbf35s6qfIr14exg16HHLYL2dveoUjiZ4uFxcthziKBm/xjaU3JVQgU0
	 hIJy+9Apu5Gr8QtG1LGb11jHYFPLEB98bGiLrFfcem+ooQ0W9F9uIAf9Qc6OapVayozum
	 jXG1PYWwOvD0zrK36AWCGLa/odRJN3BX+DZ3nmv2JszFuxHpECWlQbqlbnyO0fOJrPSKu
	 1eXno7YaTqkmU5G/K8KuI501TvxMPq19TMfXTqRriyEAqVB5obOytg4O8fDEpuRgut+tB
	 d0NwFUozyJ0/27Bg8Dt/wKpnzUqKJSLVtK1tc3r044H2m4s58t50Fps1Esxnh8bYCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
	b=zL0vjjI0fuEjyjcTFxJFvv/Ec0voxYZdCq+ypl3TZTWZjMiCTAMrCVTrJ489AmezKw5C
	 0EgQ/273FE2e5vUX5ZLrNuYV2ZCZ8aDLApqY/AfUH2cwbEY+QRBgMbVoFseifoSqiWjIg
	 axPWqpqFOFxqf6q+B7aGJ3gK7oDJ2BzLSUllabfP0B5TbI2AGIVmePGobkXiGLKrzmg7d
	 8QpzW51C9mayF+xNDBkHjmYVb94z9nUulyJKE6VqaTKjLW1BxeQCVNRS2Kf+CKuOSm65t
	 E538vMUdwa+K+gGJuy53KX5K55tlBkpLgHiEXduWWQ7XwqvFMNJOm3JHY9y4dASgy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xk8T1uUy;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BA8606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BA8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xk8T1uUy
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03f3631b2so10947065ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123789; x=1797728589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=xk8T1uUyzfD7HhxvKQs0HfnqgMgZ82TnlmBCF9NnzugPEKu+dx3iU6UW2i0ZP8SFAK
         dbfRHDFg5JVyZzqEWGjb4R3NtcnZg4glNiNhvwYUUp7yAgzh3CXUH2911wCWzWLiRttS
         JvYYoE1txr4dc2dMzih1sh7ez7nEdiCT7Z7xO+8dICX8CIo8QyhyEd1v4Z2ZEam/Zx9p
         Dtr+0Khf/hJ3f8yMjlduGPpSbJjosEDcI6No7I0maZUVsbhcNCCSX5aSiVvufrBmttOB
         g67ovDz7+J+idmcu+EB7MVnB/j75QGlw1neNaSGW3JAApwPf7HjleD2FVxzMTEI2yNal
         9JIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123789; x=1797728589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDnNkmY5slcOXJEvp4koZGkyrBR5U8ipb8rEZ8wHN6s=;
        b=G3t8H9iOfSe/ni5VpVUxyUmValYBBoIQIOLglEO37OLMny8MX/g18Et2+fXWu0jITJ
         9eecxcrtI5pi4jJrXrWVHGptDmuKCFUZ0pnVsuGBNiPzZBoO0A0J4QXpBCdiBJmWoAMf
         9Fzy5Mgb4JiQ4fEALjGMTT/pxrihC8Oh6CmCgsRTR1OmpM8FoJROoDJZd7GeF7i7IGlh
         fDUGa+mBzrxHaajwWfz90Xoyci4tLz07Exqvw3kIhIMzyq3PjKVnooZ5/UrgqW6ZKC1W
         ssZz1D7Ky9dr5fM4TdU+NRPX71IQKHKC69REHtyh2TLXD1nkWvp7pkeC/0Ka4gEGVcme
         AMkQ==
X-Forwarded-Encrypted: i=1; AL+hErG5ASJw9tNDPt4r6/11cNxdE90kHTwe4dVL8tQUCMH5JPPUH2Tvu9GpXUaKXZw36UImnN4/D/7WKutssMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/EpafZBLvTnZRgLeQQsDfy/nlnrj9rZTj30uW5T7+IUzqUoZ
	whybz4V68iIR5b73sPrCAeUQM39oyoGP2aJb+kdzvauip57L4aD+VAEGcY9huW8zqFw=
X-Gm-Gg: AZFdTZcRsTt+nOCLp13ZBXeIe8qAxW9yyp6TqhMDIEiZm+19JH22N28ym9YQG5C2juI
	1pBLPgRwgfTHx0RIuo8jbgE6pbLuYOd3FaWHK17JnFJ3rzd1W65U22SwWNBPFSh/IolzeBudD1s
	ZCVUIuS/e+ptGC3t5ZepmlrPcBRNBV9QfD/nJ9IpSORq2Iake9SkjL4igCBVCpywcW5z4dm+ZKo
	XoT17sod4HgqNw2ZaVIx5w6fxSsdrdcj98C3QsRjVI+lTKUqs099p4xACJuRcRr679hoEa1w1zd
	oUYPqQycz4g4RatECEaFVUozC10jksDgHIVq76wU4eRjwni4sdbqRQ5jgFRkVTfDaFJ2zdA2CB1
	Wy7VGAyA7D4USGMtvPDE14+9ouZ2Awr4QElOUnMUUjZRpAcAqUck2rk+ahk/2IyCcHQkXaWFpJf
	nKU8pzGj4WOPcgqEo5kViMAavQ09peE2rkNM+1GpZDn9IicQcUlIh+iOveCDKXmmYssqEKuhAvq
	HDkxDJWDmM3ydFVgpJb6rh4yLglQYDoiz9VXNz/ppEyebGv8e3qafCfm7XnNTPzGPyHnSI6WLxz
	rSvrQeQnj9ypII5v/VJCnsLdAQDhkAYGZbn6g2qoeAxoxXunng1vaddEt3C6Lq++0FDI1tL/dRI
	oEaq/e+r6RVmjSg==
X-Received: by 2002:a17:903:184c:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f49f545f2emr20310535ad.38.1797123788886;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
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
Subject: [PATCH v2 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Sun, 13 Dec 2026 01:03:02 +0000
Message-ID: <9247d5537a2511f28b2b0e42d9e9fa544c6dea75.1796936388.git.william@wkennington.com>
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

aspeed_kcs_probe() requests the shared downstream IRQ before configuring
the upstream IRQ and masking IBF/OBE interrupts, so the handler can run
while the interrupt enables are still whatever the bootloader or a
previous kernel left behind. When kcs_bmc_add_device() fails, probe also
returns with the channel still enabled.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, and synchronously delete priv->obe.timer.

aspeed_kcs_irq_mask_update() also arms priv->obe.timer without looking
at priv->obe.remove, so a caller that arrives after teardown can restart
the timer that teardown just stopped. Check the flag under
priv->obe.lock before arming the timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 48 ++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..0214cfc5f 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -425,8 +425,15 @@ static void aspeed_kcs_irq_mask_update(struct kcs_bmc_device *kcs_bmc, u8 mask,
 						      !(str & KCS_BMC_STR_OBF), 1, 100, false,
 						      &priv->kcs_bmc, priv->kcs_bmc.ioreg.str);
 			/* Time for the slow path? */
-			if (rc == -ETIMEDOUT)
-				mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+			if (rc == -ETIMEDOUT) {
+				unsigned long flags;
+
+				/* Never re-arm the timer once teardown has stopped it */
+				spin_lock_irqsave(&priv->obe.lock, flags);
+				if (!priv->obe.remove)
+					mod_timer(&priv->obe.timer, jiffies + OBE_POLL_PERIOD);
+				spin_unlock_irqrestore(&priv->obe.lock, flags);
+			}
 		} else {
 			timer_delete(&priv->obe.timer);
 		}
@@ -487,6 +494,21 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Make sure it's proper dead */
+	spin_lock_irq(&priv->obe.lock);
+	priv->obe.remove = true;
+	spin_unlock_irq(&priv->obe.lock);
+	timer_delete_sync(&priv->obe.timer);
+}
+
 static const struct kcs_ioreg ast_kcs_bmc_ioregs[KCS_CHANNEL_MAX] = {
 	{ .idr = LPC_IDR1, .odr = LPC_ODR1, .str = LPC_STR1 },
 	{ .idr = LPC_IDR2, .odr = LPC_ODR2, .str = LPC_STR2 },
@@ -611,11 +633,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
-	/* Host to BMC IRQ */
-	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
-	if (rc)
-		return rc;
-
 	/* BMC to Host IRQ */
 	if (have_upstream_irq) {
 		rc = aspeed_kcs_config_upstream_irq(priv, upstream_irq[0], upstream_irq[1]);
@@ -628,11 +645,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, priv);
 
 	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Host to BMC IRQ */
+	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
+	if (rc)
+		return rc;
+
 	aspeed_kcs_enable_channel(kcs_bmc, true);
 
 	rc = kcs_bmc_add_device(&priv->kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		aspeed_kcs_teardown(priv);
 		return rc;
 	}
 
@@ -648,15 +672,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	aspeed_kcs_enable_channel(kcs_bmc, false);
-	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-
-	/* Make sure it's proper dead */
-	spin_lock_irq(&priv->obe.lock);
-	priv->obe.remove = true;
-	spin_unlock_irq(&priv->obe.lock);
-	timer_delete_sync(&priv->obe.timer);
+	aspeed_kcs_teardown(priv);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

