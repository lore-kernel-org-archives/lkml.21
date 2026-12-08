Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754249;
	b=thJW1/7EsxddQyMV2SL7HYxmkcIlSQaKk/XRmrmfY5BloELlK4/Ng29zn1fwqflT9AoI
	 i6ingEgzmOwlOsG32tns6LbbpqZMqonn6dX5aqqk32siezwcPaGOUbQhJSh0aPGXEkMdV
	 NorcCsrSDiuiiu28bAZARwpC4xrp48FDwmu9kWpcOfdprQfmlxQw8YcLyJstPGGcSq7i/
	 XZXvCWUxbWTCusooGGQeQsQiqTSBVaBrFdH9K5kmzJZKnEEGr45mt1J2OxI2sSNEwqSYf
	 MZjbf2Fa2Z0dFS4tbr6b55Yi3hecHvFUDA6+kwraL20cNscTC+i7pMMDvjv7Z4hgYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
	b=5MZRNUF7oGWxfkjD9l7ayHSEnYrKbx6FFgNUJkPmJSla0S66kq6WkvmTWoZeUNhQL4Qk
	 YwjKrYuP86EB6dL7icRY+oorypfkQIYGisckKFXFh5Enp5s4Up0ZuHTbKsDPZuaBnkSM7
	 QhVsxLn37wPlRSbgaUne9PBxQ6sRT5CpUJlrnI9qJoHGcz52ayIOsv5JwFuKXF5GPu7rM
	 JGQRMBx+VWeisVNP2M5PME/TCcvrvQqmshzQgG2tCzpnPIBnLIj/wJmCaiuGT8lY7r6u4
	 pFvPxbOw8qSY2LZFIni0IlifkAx4x9pnJhcJ608RDqILU1EdpmiJXpAlqmsX0HZHQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i+IMbxq1;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB56606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB56606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i+IMbxq1
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b271e573adso63332b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=i+IMbxq1a+hQ3YjWjq8500fuSS9+iuzEq5DXSPg6jFME9J+pcDZV4tEi6sDp7Bbc0o
         DxDaYr12DN841bydh0Z1tXubx/0uJ2ZNq8HCq8j6vH/p/3xR3RkSYK6D6zpnwjWpTHhi
         E+DSr1m88/eLqZeyjxGCUtkjIVL+dzGXXgknXehRxZs0sQWBpJ6qUvZ9eQ8Fuu+zMrwS
         ypL1kas8WejKSqUQaKSX+C3bH9Lvnkpn5m3tQzCP2F0y2j3nVinE0zxdeVHIdjBcZbRQ
         97sGpGtaw4twN/OGl9TI7lspN4mRS/69dm9AxUHo4rsOzXULuLjPu5daMSfN5TiCCvEY
         4eFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=aVYlqjcWiJm9pXlI/9eX89kqXkOAx1ALcxJgMgSd9Yo7svcK1ehGJVaGxA9MfUmMm4
         75XmTPZ2f25zyA5A3hSyN6R90YZXsepgYZO1aajLC4DYU2IF69NdAeR7dmDKjdhh5Ert
         b6xX0bgcyQPXjyayU06qWVy8YMXvXIXjNbJ0Lf5EXEff9CTHmLIukvbGp2jrFh9QkAxO
         t4sR8Qvx4kU5ctl0jS7RdNjTl+56mK+9GY3oa7pviDi3iGH87DUwCshzND6ZfBw2r+qf
         QMHXOPzIyz+UYDo+iG4t/cr4XUNDCSqJPfWfK+P3bHZgP9zP1R3TTjlMuFayDB6ajGIL
         n+7g==
X-Forwarded-Encrypted: i=1; AL+hErFChWTBocCUEn+Pz6o68vqBwF+yKDIOpGRaRebhd7QetgXxXS2th/bBYk0F9Q6MqY45RxFyWGmjzGlXpos=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g/bTsNFn4nOPOhRqgesQVpGMIDUOdLt1z2VjL7y1VVHA6tGke
	Cvc0P486EWIQuTWNb/JMwXEKr37wwQFmN1lOw/kZ6DDeUgzLM54foLfcrrO32capSaUOj/2lphA
	PtOfowlA=
X-Gm-Gg: AZFdTZdpMDNqbVN02005I4bnur2WvVX2avZxATxObktv5xMahNcEyrkZQ1AASN0B60g
	XEhjA85OjeZJ//EwVdUQGsv1VgnXnNVTLZImTLE0Yiw0kS57TsZJxf4cc/+B1pYMxoal9J6ooC/
	GoGOEqVZR1IA5ynkEePrUsUTJVKgSkz7jiajvG/keb53kqE2yQG5OuYAPOC06wjdAW+HMGZIGBc
	MIjipW4+tvFzFoeWU84ZbRvcyY7kZeLx9DSxIYu0h/ZMFvrTU14zqz29pl4SQyzriJIQVk7PIkJ
	PZwBLI+kU8ZkX8cWu2lTsKe9pjute653Wp4e0hTrN8wX+toPVIzU5icElJkk3f/MHKsGUosNibm
	+1v+7YJcWo9MHhVQSMJXOUvofFbVUbIsb9S8h4BzRI9wVi17C5kEVplmJrBe4Z4uOvgSUtl7C60
	YcZR3EgeJH+CK0vASGGuT4pBfQqMWZ4N/Ex+DP/EiNheKjx+ydDjo62SSfxVLvfSGRBcBljPYOH
	0T8bsvCGZoDN+gB2MubKy+NgIpJyOsobihq/aGNseb6tZyh05xDBZCVEhBa9f5YgQs60iQHSon9
	XGvr0b9+qn3H0+EaE1WRykWxX897KHC8poE2lZ/sm6Kz4DZyEVJwFEdzzcso9reyEc7af5RWjK+
	l4geam7I2myk2P3McACgww3lUvWYxAYjNo9w=
X-Received: by 2002:a05:6a00:1304:b0:8e2:eb33:2640 with SMTP id d2e1a72fcca58-8e4ff9ca619mr389511b3a.24.1796754248818;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Tue,  8 Dec 2026 18:24:02 +0000
Message-ID: <6235a845b51a6ad99609c984d362dccc5da8822d.1796754196.git.william@wkennington.com>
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

aspeed_kcs_probe() currently requests the shared downstream IRQ before
configuring the upstream IRQ and masking IBF/OBE interrupts. It also
returns without disabling the channel, masking interrupts, freeing the
IRQ, or stopping priv->obe.timer when kcs_bmc_add_device() fails, which
can leave the channel enabled or the OBE polling timer racing with
devres teardown.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, release the shared IRQ, and synchronously
delete priv->obe.timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 42 ++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..a1ce4c15e 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -114,6 +114,7 @@ struct aspeed_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	struct {
 		enum aspeed_kcs_irq_mode mode;
@@ -476,6 +477,7 @@ static irqreturn_t aspeed_kcs_irq(int irq, void *arg)
 static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 			struct platform_device *pdev)
 {
+	struct aspeed_kcs_bmc *priv = to_aspeed_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -483,10 +485,28 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, aspeed_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv,
+				struct platform_device *pdev)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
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
@@ -611,11 +631,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
@@ -628,11 +643,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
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
+		aspeed_kcs_teardown(priv, pdev);
 		return rc;
 	}
 
@@ -648,15 +670,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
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
+	aspeed_kcs_teardown(priv, pdev);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

