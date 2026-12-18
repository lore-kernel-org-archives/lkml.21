Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591914;
	b=2k3zdazgc6O7gvMiS/b+/nwnfv7Xk7rH4j8wNyI/2nPuKT4HQSZCfYq55anWZyD0avLn
	 9xN67o1YLcMlG395Oq3s31U9tnmcbJUXqyLOgvIxiQ6pU9Z1vWY0On4i5Danx5qLLnkPB
	 d8Vz+igW5wncatTdAZdY3LbZJgCQf/xBiyesvp/61QeiGZR/aJTMHijF2NIz2JU4y6j5s
	 Rne/88+JKY44ew81Q4TT4R/jP0ZjtapIjFgOsKbOywTKfPPxHRCzILy/m56Z/VFQnoBlO
	 t357Zj0AU5Js9tYmWIXcnLo4jXCxidVMap0S2tOIBfgoKDdRTi2A/VykHSW9m4wRycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591914;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bPL8sj8L+Rvc6Fzmqg7860qLphuk+vm3mFsMVt6/P0Y=;
	b=JQ6G4v4ACoxf9BDpvknk7ElCHXEVexXdK8HVaz4Fjz0Suq6BHbifNa+KWRwgb3qZne6B
	 h2usWegXfwyoas7Pq3OGnfPpaj6G2H3mWL7Q/poytBeG1OqPT4CB5GZfi4UflICv6gQIA
	 cBee441vz9TcPuiQX9XKeQMj4mC6PuyNak+W1IEZKWzm0W3bSM2bjYv0Z305Ufqjxh5Ud
	 urlzS3FaFKlKFh8aNvh+yitbv1xtuQXagFcrxhv/WLqIp96x91JxZviWq4/HkhA4uP/KU
	 944OpeAQzRMtZxpXT3ffiJnn5QUUQpbjhs9O6bZraI0t27qEOAEOHXBXNF+Oes3/JDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WraVP1ZU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8502606A32E;
	Fri, 18 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8502606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WraVP1ZU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 535C91A1B21;
	Fri, 18 Dec 2026 11:05:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F4476054E;
	Fri, 18 Dec 2026 11:05:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8ACBF103C14BA;
	Fri, 18 Dec 2026 12:05:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bPL8sj8L+Rvc6Fzmqg7860qLphuk+vm3mFsMVt6/P0Y=;
	b=WraVP1ZUk3JkI+ywDPpWzEz9oVdOJWlK/asKtPoPYfWxSCgAUGsT7QPJgm2t94edGQwbap
	2wsFHsiE4tfeQP77nSfjByGseduqDvbRuZsyWHpSG1Q4WwUjBAzruBfiqaCpIQKVtgWKw+
	VU8IjudaVHlj3tT2W83F9wQDhh/jIZ6F8OddcIY/CQic/sDKAmp/Xth+dso6KVQK+9gN7H
	p7hC1It0C+vF0J2Gorq6erP6zVfk+IL3zPV0JGCXmaNl0ymdHAue/jIL0T4MRlXSFNmE58
	+Jy/l8yywL72yKt+MJszzmx3nPQtXDUcxags0XnNZeLnH1avyzr9YyAZ4lsT4g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:12 +0100
Subject: [PATCH net-next v4 9/9] net: pse-pd: tps23881: Add support for Vdd
 and Vpwr power supply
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
Message-Id: <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
In-Reply-To: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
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

