Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649001;
	b=on58NPalirMTGARSIq7OCvjCjhiORKlTSQw72um9hhzdLeT7TGQtocWoEab/eUr96Mv5
	 Ai9b+tz4ae5fa1hZL0BZLGd7jR24UX08qg0DuFbMZW5rh7xar5mWLqWN6rsX5S1dDtpJV
	 H11qRt5B8Ev46ixfZ5RgEjGUXjGvDNVl8I4RDOFdh8coLsEaVObEUxDN74O9VNJcdCoiF
	 9jF7hxZ5ukgZdI/KP1JZjyMj7utgXYYCzM5hVnXkPyiEwo8yG2p6fXIOgwy18j/w6ydc4
	 9WkeQxX3Ki4we7/g1IGHnt0mxiGS28fNnqUuTwYqBiORAheQOqBlkvcCHD0bU9UfBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649001;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SsWFWFQtUY6tgqo/WjFsH3EDYbqVPPSXSJYlDx6TOr4=;
	b=0m6Mu9M7JTMgiqOUsk+NL8EiluVtEZg+SemgHSkq7d1BubOEIK8cBbxsz1BIu09Gfo9N
	 K0m2CuC7iJ56M2q3Cv8cqCFmDIPrnVQxCwJXGkujaEX0+EYCnZHCP3To2xAvVgiSC5JL4
	 Xm5s9O9E7jpJwICq0SdA3ykQqE89RfEpu43DcjARSY2F4UT3YDY+ZahBspd0Eks3RiV/L
	 ac+znl4sWlvQtuJDIILcvZGyjJ9lW0oKWQiwnup2ghpBjQ/dFGT5KgE5CHgRRANNVTu0b
	 2KIIqzcTwoOIUTCZVzKvz2ORQyQUYsu3YxNcmjFoKOraWuHUjNgq9o61KBIfBAFcGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m72MGV00;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E987606A698;
	Mon,  7 Dec 2026 13:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E987606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m72MGV00
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1D515C08C84;
	Mon,  7 Dec 2026 13:10:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3DF4602E2;
	Mon,  7 Dec 2026 13:09:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E367811EA15D8;
	Mon, 07 Dec 2026 14:09:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648998; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SsWFWFQtUY6tgqo/WjFsH3EDYbqVPPSXSJYlDx6TOr4=;
	b=m72MGV00/Hdkzud5U0CXi4nAnor8SFirwIbaocfBMuPk2tjQ9OWX0mt/ppjrKRCyD40pRQ
	UwdOgqHT3Ugvw+iro8qvZ0zt0TzGKRKGlMuykwaG3iXbN3NdlLC6u68XFaYB97ku5VSQHG
	uE0M2jUmvsJcP3E+SVS1RQCTc/BV/vfMsH1EMf1rC4DmZdEMB4l0UawmAfLOUAP4J0M2Du
	N338J3ES32XUkCO4W48Q4XzrFgAXt5+eIVY/LIPfqYMXwIzqGcN4Y+OxkyZnPfWCK5r76v
	1mHpdErULK+Zhc6Jrzh6NRF02vZNBg96BfqVoQHlrBjkNg44KsE3o2LybW7oDQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:49 +0100
Subject: [PATCH net-next v2 7/8] net: pse-pd: tps23881: Use fsleep instead
 of mdelay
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
Message-Id: <20261207-feat_tps23861-v2-7-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
In-Reply-To: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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

The code does not run in atomic context, so busy-waiting with mdelay()
is unnecessary. Use fsleep() instead, which sleeps for the requested
time instead of wasting CPU cycles.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index fbf8c5ae87ec1..8348545dc7ad0 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -260,7 +260,7 @@ static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 	 * configured again. According to the datasheet "It may take upwards
 	 * of 5ms after PWOFFn command for all register values to be updated"
 	 */
-	mdelay(5);
+	fsleep(5000);
 
 	/* Disable DC disconnect*/
 	chan = priv->port[id].chan[0];
@@ -1002,7 +1002,7 @@ static int tps23881_pi_get_pw_req(struct pse_controller_dev *pcdev, int id)
 
 	/* For a 4-pair the classification need 5ms to be completed */
 	if (priv->port[id].is_4p)
-		mdelay(5);
+		fsleep(5000);
 
 	chan = priv->port[id].chan[0];
 	reg = TPS23881_REG_DISC + (chan % 4);
@@ -1141,7 +1141,7 @@ static int tps23881_flash_sram_fw(struct i2c_client *client,
 	if (ret)
 		return ret;
 
-	mdelay(12);
+	fsleep(12000);
 
 	return 0;
 }

-- 
2.43.0

