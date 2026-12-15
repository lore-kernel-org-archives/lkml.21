Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328242;
	b=puBsIPqfkJtfxkXMKUgJhhEES0o2bhiqPMdUEdJwXK41yu2eOqIcINqK+Q+bkmgnmbM/
	 +Vgd8y7/B+B7xLvNXaZtkB3GDPudr3cNvL1J4Bzkvk0rQN94fks3j1/YOebt3vifz1/pS
	 CO7/Cu71XsoepjKSgmWex2UM9HyrbynBsBF/q1XIfYXk2z3NVyUvrNqKWyqzf9q7S1op6
	 cp4c0jave06Iwm7AhyW6PYCHOsJ8xWbTeaSO6MzDZC7T+emB/jr4NiT2s+h7J2+tUGnmC
	 ZOiCRMTL4D+Hp8lKIJEGeiinqs4GahjtvrSPwDwl0Gx1OZEt/H2FGNkihDrP97z8TJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328242;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=ILwJW9HTfnS/E6TJTVRd61DNdxhOVZDKTWa9oaig0mqYvimqGDCSdFyKxqQY9Lb9HXyS
	 8pur3GkexeJTmb2ySp1R1sNYjLJ7dc90CHCYX/c4Hos8iQT1BjXK11qUicMEXWWKl/oGU
	 iRN/kMkM/drzvIpKnvLdZUB0wpe9EAoHcMkiJRXE3q+9ZHwCnr0GECpKEUSLtk0TWUdV7
	 MDLs9nX8QupjopHgHywW9pTWz7CPhV5X1V4tAe7OB+Ow//jAbN1iQq2/1FfDOsEm5wcqD
	 OBkpJBZXkdfUSQCCkFSgNjHQvqW5odDwz2CuQ8MGUk6spKrnngKmkV+W14AGrHH/tmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JRvq9qZa;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F73A606A688;
	Tue, 15 Dec 2026 09:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F73A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JRvq9qZa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EFB2E1A1AC7;
	Tue, 15 Dec 2026 09:50:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C596160080;
	Tue, 15 Dec 2026 09:50:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 668E0103C1CB5;
	Tue, 15 Dec 2026 10:50:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328238; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XgJ14QYmEjlwe7cRqr9aIquCB4Q5W0QhHu2a4wnibxo=;
	b=JRvq9qZaETgmTucv0LCLurukT5KD6gRo1LfgAbV6KuB0wsULZJc/LOU7WPWWmcuJCaHwPc
	bEK26EHYqbK9zg8xRUaIwb+lA14V+XkBFMJvHA54ppFUoMNgXpNRmWk4RxoLxATmAoCJjh
	uS4URPdmJuNeATBQuDiGBHf6vPkt+0uZB/7v4TP4c1+v4GLBp5Jc7uHdALZxkNW0wPgVdP
	VaZq9lM7dr7q4zTuZYJPTXZUtr+hapyKrJ39LQVTC7eef6W0aiN+r3AdsSKRO3NhHi8PTq
	/tbpL9BpEufVPt1Q0fEgbUFne2qmoxjiRFBULPiQyNXviO70xiiuF8wc0GU77g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:03 +0100
Subject: [PATCH net-next v3 08/10] net: pse-pd: tps23881: Use fsleep
 instead of mdelay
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
Message-Id: <20261215-feat_tps23861-v3-8-a6c9edeaf9e8@bootlin.com>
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

The code does not run in atomic context, so busy-waiting with mdelay()
is unnecessary. Use fsleep() instead, which sleeps for the requested
time instead of wasting CPU cycles.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 9b9441736a317..4fb8f72ba49c5 100644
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

