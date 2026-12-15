Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328243;
	b=ucFRk/ggtC5gxB0+T3hvKACwU0lsqZ9SqWnZBS7Zhgb0vlHKneW3541c80Bc24hmUBwh
	 ZCXJWws/gQfSEjjYeCKOZVxG2Kyi8uhyQQDeaRnIdK6jHJRwBCMfNKFRR7F2J2eEUyLOB
	 jdwkCQTTxt8JtTl73GwswmNeQM/lkbRDwCFojizE454Ga+ivI/mHxwNRgq73sjf+SzEH0
	 GH9LQrmgwYCUK4zbv1FS2B7BrFLFN3KTXUnvAhrZyYkwmJUfI5sgAMEMZrK4n4pLq+G35
	 qsB2AJZoui+6wUXJd924B/P/TyOHmM5/Y8zQHKw95zJg+Y9ik9W9u5op21OtMPajXwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328243;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=0UCEZMhqqaSghA9x3YYE8XpJV2igsp2W2yWZzYCBEjU=;
	b=C2/UBATIC1hwCga3dYNOW/tNu6OuVZFsv6Mz6dASK8fEXuidSpkrurlSXQcj6KCo9H9V
	 y8GrIH4hpM29ajGQDtjA1ILP0d1EHbLlJ6M9Arron+wsL0VATp9O/YaTHbBN9d8sZuSpD
	 xCxptzsPWe5Gp2viZ2HCUBWTwEpZ+teft1ExQmELn1OhQp8nFa17f520wgfsTmUOUP7jt
	 homxuLsG7q55klrOwuyKa8+LZk8Rxb9K98Qctbc/s8RRaXO8Vt1ilGoOrtagCJ/Zyld8z
	 U196wrCvjHidV+g9ZlZDCyBt6VbEa0VhXVBp4i5T87urCV+QnQm97Kl48kn12rsJpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hxt6SNY8;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22658606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22658606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hxt6SNY8
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 085BD1A1AC8;
	Tue, 15 Dec 2026 09:50:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D25A960080;
	Tue, 15 Dec 2026 09:50:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2B9A103C0FED;
	Tue, 15 Dec 2026 10:50:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328240; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0UCEZMhqqaSghA9x3YYE8XpJV2igsp2W2yWZzYCBEjU=;
	b=hxt6SNY8i/CYMuqWrqltCVH8qr9Y/2hFgZ1lVxFLBODNGLnFjcCWlVqL2pK+R4q9pxhVZS
	IPZQWbceRLLQM605h31CexIkB8HtZ+xXbgjK/j2CFbq7s59mP9pMXkSJiJoaSU3s5zs/1n
	5LvuVQpgmuPwzbiNPp/AbgM8v6yhEwgu6KborOjxa/NrWrR0Y2IZTqphUJgpzctGRVszfn
	mQFJ+UgpAaiwRRPAU/8MC+SPWaySnPNoAOdnNDA8WFaJBA7PlLE0mZaEb4pJ1JkTFzpO0L
	S+yQeppilggERL71LBQWnQXfdx1zkXgcRcIj4wLqZBzqZG8G6Otz+78hw30p8w==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:04 +0100
Subject: [PATCH net-next v3 09/10] net: pse-pd: tps23881: Add reset assert
 action on unregister
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat_tps23861-v3-9-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
In-Reply-To: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

In preparation for adding support for the TPS23881 power supplies, add
an action that asserts the reset on unregister. The reset must be
asserted to turn off the PIs before powering off the controller, to
avoid possible back-powering.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Changes in v3:
- New patch
---
 drivers/net/pse-pd/tps23881.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 4fb8f72ba49c5..1b868e9aa3be3 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -1440,6 +1440,13 @@ static int tps23881_setup_irq(struct tps23881_priv *priv, int irq)
 	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);
 }
 
+static void tps23881_reset_assert(void *data)
+{
+	struct gpio_desc *reset = data;
+
+	gpiod_set_value_cansleep(reset, 1);
+}
+
 static int tps23881_i2c_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -1470,6 +1477,10 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
 		usleep_range(5, 10);
 		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
+		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
+					       reset);
+		if (ret)
+			return ret;
 
 		/* TPS23880 datasheet indicates the minimum time after power on reset
 		 * should be 20ms, but the document describing how to load SRAM ("How

-- 
2.43.0

