Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328236;
	b=mUYV/PLojP62/wa43G6xBZ6x2U+NUMW8PFYjtnZNVkGyVVP5ElCkMK9SG7HoBUqbBPrD
	 6EVXVPWZLAH1LXvOMsGL9bOa6ZSIMq5WmpA/xaUkOYzl/LIkbCmqfTWOyBxkAekrCncXC
	 A9sVAS9eGuNXbOcFt8tbIPuplafgRuZ8pFReU2MNVeA2vlVnobaxmKJXQ4nFQUkhMnvRU
	 XTdgsG/YyS4YR/GloWv044xtvgYirONxPkM2T9APr37nB15yMXZyk4O8Le8FjZ298DzN4
	 ZzT5dsfrkKK11VvYwO+6rxfisEmb/rbv67XuJ29cnqG14wKjgn8K27rhgtwVxSmgmSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328236;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=V9iB3p9Cae/Q+N1+zxLh8KvY7GzP1G/lf/bWfZbcN0A=;
	b=PoxhblEwWR5jgJpEB921STER4BPVZTvWwCIsqDGVMq/LhAlkmTuQF5NwIHWvzNRG6k8/
	 iizsxRFY3htY6tZinCer/q+hxxoy7sD8qSoLls0cUMzeCCYdTFOSnm41orFWOvDWqMT5q
	 dUOILwQR7lljkmXjfiYr/rQzaquRoF0LXKlrCPHyTlQNOwhTKUz1qQhIlvVqo2LbWI7Qk
	 Gpa4KbEzh/TwMJt3e0sXmtmrBcICCbBjw9fbab7dW/PxGnaFy0/LOcqpcm2P/vJoyzl1H
	 +DThYiI10rBCDW5RVVBlics4hme6qAj41pCh1pbUXq1V4FnIePNXwURjwvKUTbCDiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7zIuigQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEA5606A691;
	Tue, 15 Dec 2026 09:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEA5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7zIuigQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5A3B11A1AC8;
	Tue, 15 Dec 2026 09:50:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2F50E60080;
	Tue, 15 Dec 2026 09:50:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A6E9103C1CAE;
	Tue, 15 Dec 2026 10:50:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328233; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=V9iB3p9Cae/Q+N1+zxLh8KvY7GzP1G/lf/bWfZbcN0A=;
	b=r7zIuigQwrH3ErQqQst6vz2PgmIiFaSne9v4kYwxQzOFYPD/+HJ5CK91Ulir1N3Ls6RM8v
	yDJBfxPaGvjpV+8uENRPtQqEPL6SbwVXQ9IthE1++A/rQuJsu37yHNnLfKitY4SO6cAz4o
	eO0KBCMz6HuMSEo2cR/Mc7iJQY89YeHiN51l4zkFeGsTpu0a/F72iPnU7ZhqwcRncOhftZ
	didS1aSRtJ/b5YgAiQgX6RQ8lxDwt05RAaLiZ7VBmSJZ8c6Dk1dUKpQEratW2Nhlq+oIPd
	wzd1AETJHGcsbldKtLLeAkxCQK5YIgMDX6t99Yy+c9NGu7kBEdydvib9+FWm0A==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:01 +0100
Subject: [PATCH net-next v3 06/10] net: pse-pd: tps23881: Clean up register
 defines and comments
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
Message-Id: <20261215-feat_tps23861-v3-6-a6c9edeaf9e8@bootlin.com>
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

TPS23881_REG_DIS_EN and TPS23881_REG_DISC_EN are two names for the same
register value. Keep only TPS23881_REG_DISC_EN and fix its use.

Remove the unused TPS23881_REG_CHAN1_V and TPS23881_REG_TPON defines.

Fix the tps23881_get_of_channels() comment which talked about managers
instead of channels.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 2daad7bbce623..6013b875d5312 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -32,9 +32,8 @@
 #define TPS23881_REG_DISC	0xc
 #define TPS23881_REG_PW_STATUS	0x10
 #define TPS23881_REG_OP_MODE	0x12
-#define TPS23881_REG_DISC_EN	0x13
 #define TPS23881_OP_MODE_SEMIAUTO	0xaaaa
-#define TPS23881_REG_DIS_EN	0x13
+#define TPS23881_REG_DISC_EN	0x13
 #define TPS23881_REG_DET_CLA_EN	0x14
 #define TPS23881_REG_GEN_MASK	0x17
 #define TPS23881_REG_CLCHE	BIT(2)
@@ -50,9 +49,7 @@
 #define TPS23881_REG_4PAIR_POL1	0x2a
 #define TPS23881_REG_INPUT_V	0x2e
 #define TPS23881_REG_CHAN1_A	0x30
-#define TPS23881_REG_CHAN1_V	0x32
 #define TPS23881_REG_FOLDBACK	0x40
-#define TPS23881_REG_TPON	BIT(0)
 #define TPS23881_REG_FWREV	0x41
 #define TPS23881_REG_DEVID	0x43
 #define TPS23881_REG_CHAN1_CLASS	0x4c
@@ -551,7 +548,7 @@ tps23881_pi_get_pw_limit_ranges(struct pse_controller_dev *pcdev, int id,
 	return 1;
 }
 
-/* Parse managers subnode into a array of device node */
+/* Parse channels subnode into an array of device node */
 static int
 tps23881_get_of_channels(struct tps23881_priv *priv,
 			 struct device_node *chan_node[TPS23881_MAX_CHANS])
@@ -888,7 +885,7 @@ tps23881_set_ports_conf(struct tps23881_priv *priv,
 		return ret;
 
 	/* Disable DC disconnect */
-	ret = i2c_smbus_write_word_data(client, TPS23881_REG_DIS_EN, 0x0);
+	ret = i2c_smbus_write_word_data(client, TPS23881_REG_DISC_EN, 0x0);
 	if (ret)
 		return ret;
 

-- 
2.43.0

