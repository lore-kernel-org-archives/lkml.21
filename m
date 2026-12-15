Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328245;
	b=t3JUVwGr0LvJND4UvvlkPo7Bddml39cdWfKhBvkQjBpQFow7VPyYCTsndTJn05YzTwfQ
	 iCoLzqzUlQEY1rQUU5olXthrw4XoP3A53Ld2wgeMGPZ3nc7NcI6FlpoZl501nYA5+cwZ0
	 FOxkXwOsDwAjqtNJCFL4ysuZQYGsUtpGXGAq0E9zV6lAHwOX6eSLXbshT1LdsbIF+ma0/
	 5ZoUdslQl+iSQYWEjYMdIc+7VpRt42Kp/Ltz2RdxwIECDXOHTJPLhkj2Y3+WaXHBn/eU7
	 mU7ht5FNmUZ5Ok82bcjTMH3rjlJRW8AL8jSJ6LH9OOt0fYzSPUtNFpo+Tpk+FNWDKpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328245;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bPL8sj8L+Rvc6Fzmqg7860qLphuk+vm3mFsMVt6/P0Y=;
	b=T/hAqEYYaBiQUzvl/e8W7oivfza0Uewob+m4KZ6TkUY3u9Vm3Zo9tScSGf2bT/wSqXd4
	 WOFw/a4PYxf0ho/qrvSJfsvl3z/SHT39CjtwRa/FmTX58iin1swkrkAXlqM1NwvRl/xaf
	 qWuLRz8konZSAc4H5Tvw5j3nuuFIfDpT5h5evL3QSn7Uv36y1h0wkbnD6rimQty3XhFur
	 AUve1EFDOAAsUUrIpdh602eiTYxvsALZn9pqWjJ87f9fAg2RekatdifxqKo3SnBCz+NqA
	 4dncygY3P2fXt2c5WDZMByx7npwW4N/Zt6UsBvV3u0M7uxdGweG0rkvKV/sQWN13IXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bJsicK13;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5DC606A6AF
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5DC606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bJsicK13
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C36D74E419C8;
	Tue, 15 Dec 2026 09:50:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 90D9960080;
	Tue, 15 Dec 2026 09:50:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 065E6103C1C3A;
	Tue, 15 Dec 2026 10:50:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328242; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bPL8sj8L+Rvc6Fzmqg7860qLphuk+vm3mFsMVt6/P0Y=;
	b=bJsicK13GKxR6bpUOVZDWrD0BZ/7iO+5NzuIXpPBvH0BemFi5Jl8TS9O9kTJuwfNwsPW3N
	AuJzV534iMqW0TD5YJsRheUnGAkwKk596KXs193tPXFlp/oaorlpLaT0GGZ3IkgC7EaU0A
	Knl113aSw3tHO6EqWJXgRUN8+Rcs1Ie9Ru09mGl7LHMT0XFfwN0KRVgjpRXA2JFBf9hXOz
	WMEUtz+5xyP9ylh3EMf3YmRv3LJylLGMRuiff8riIrc9bG0HHrcZA9OSWSAkapSih9qgAb
	wn82tbnedWBqdeY8XgecuVrKrNbvOvH3UCOa+glg77woglB8v0ybWv/11R9Dxg==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:05 +0100
Subject: [PATCH net-next v3 10/10] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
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
Message-Id: <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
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

Add support for the Vdd and the Vpwr power supply, and enable them at
probe time.

Move the required initialization sleep time out of reset, now that probe
can power up the chip itself.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Change in v3:
- Include regulator consumer header

Change in v2:
- Move the msleep out of reset.
---
 drivers/net/pse-pd/tps23881.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 1b868e9aa3be3..de78cca508772 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pse-pd/pse.h>
+#include <linux/regulator/consumer.h>
 
 #define TPS23881_MAX_CHANS 8
 #define TPS23881_MAX_IRQ_RETRIES 10
@@ -1449,6 +1450,7 @@ static void tps23881_reset_assert(void *data)
 
 static int tps23881_i2c_probe(struct i2c_client *client)
 {
+	static const char * const regulators[] = { "vdd", "vpwr" };
 	struct device *dev = &client->dev;
 	const struct tps23881_info *info;
 	struct tps23881_priv *priv;
@@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 	if (!priv)
 		return -ENOMEM;
 
+	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
+					     regulators);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to enable regulators\n");
+
 	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(reset))
 		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");
@@ -1481,17 +1489,17 @@ static int tps23881_i2c_probe(struct i2c_client *client)
 					       reset);
 		if (ret)
 			return ret;
-
-		/* TPS23880 datasheet indicates the minimum time after power on reset
-		 * should be 20ms, but the document describing how to load SRAM ("How
-		 * to Load TPS2388x SRAM and Parity Code over I2C" (Rev E))
-		 * indicates we should delay that programming by at least 50ms. So
-		 * we'll wait the entire 50ms here to ensure we're safe to go to the
-		 * SRAM loading procedure.
-		 */
-		msleep(50);
 	}
 
+	/* TPS23880 datasheet indicates the minimum time after power on reset
+	 * should be 20ms, but the document describing how to load SRAM ("How
+	 * to Load TPS2388x SRAM and Parity Code over I2C" (Rev E))
+	 * indicates we should delay that programming by at least 50ms. So
+	 * we'll wait the entire 50ms here to ensure we're safe to go to the
+	 * SRAM loading procedure.
+	 */
+	msleep(50);
+
 	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_DEVID);
 	if (ret < 0)
 		return ret;

-- 
2.43.0

