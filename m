Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328231;
	b=CRrXTYPgK24hHcGCkLD1X0FBFMqvCKvVRavueFGIZVommmO8jf5OJJsZce3XilrA2F5r
	 4OLt+SMchqeoaKR7tsKJAi+KcDFRKygJhc+j0dGoVUqNgPgXTI2GW0zE5CwPcjlg52g9A
	 E9/vfecyH19gSL319qq4SWnsoczl4mtutXYeKSRfRWVrXhTEvOq3XQM3+WgPAuWZWoPFQ
	 OsZnyVj1+J31jvmGNs2OEt12dsyfAKbWL3D9MJP7NZ+fHVLR9wPnxpMuXw9KRr96UmM71
	 PAA4BvND8pWvfZiShHt423ZLyTk6N3zhxYcc01noAjF+pv63NYz1lecWmus5DroY3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328231;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=Q+c+HfP/XjskEuyK1bMCwhbCmVezH0vfdnMh2kEGxIRM1n5FWluHD4a8jD7WFOPHDTa+
	 IQY0lM1zrCICsws0ul0W/fNdos9APX1RDpANKCDJj3bm95tL0h6/DLl1ixiORePGSaUza
	 RhCuxSnLbfej5U9wpbB0vK/wI4PJuDwJNh0WNPVOB7m9jlItjROAwbNpP4ZbcNapMPEU0
	 zh7n/UKZlklIW69Ah+DiZ2UNdLnEo5hrnvIiYTKIYtIiTO3CfDyzf7G0/rSHHEjNzlxKu
	 7A6N0jybXmWByVJiy5Q9WX39NpsL0UGsRezN6gRJEkxLotzuacyo8VYQRFgYx2+wS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M4VRKvpR;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF846606A6A6;
	Tue, 15 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF846606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M4VRKvpR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5B80F4E419C6;
	Tue, 15 Dec 2026 09:50:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2F48060080;
	Tue, 15 Dec 2026 09:50:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 862D9103C1CB3;
	Tue, 15 Dec 2026 10:50:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328228; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=M4VRKvpR3DK1UDbvOJaMJl9wR/I1t80Q8BecFay9VTGkcoyaWu7bvHrhiE7ScDiKsgCISk
	/WTtRX7vbCAvhfDaX011tkYyKR3t3WEPQ+hJBvUMNPfrk4Razo8utW2VyzW7Xv1fIM4tTW
	Vgh1b4F67++DL4piFzcLJUBmvwqjNo4gw6y4ZA28woJomZLo79ReFw0hVB42tyzmYt0BvH
	RmUsmeuQ40duoKXVps6WQePkwyWqmD+RYUBkghmnJkwiME9oey5OsK2Wp7bd4NFM0E32hA
	3NpEFm41YJJKw2+DKGQkxLgzvM5XRP0Ee3yrFyXQXtLzCv6vGiiRQ2c6jnSgBQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:59 +0100
Subject: [PATCH net-next v3 04/10] net: pse-pd: si3474: Use new mW/uA
 conversion helpers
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
Message-Id: <20261215-feat_tps23861-v3-4-a6c9edeaf9e8@bootlin.com>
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

Now that we have helpers for the mW/uA conversion, use them in the
si3474 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/si3474.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
index c18df3c2ceb6e..c9b07914e4386 100644
--- a/drivers/net/pse-pd/si3474.c
+++ b/drivers/net/pse-pd/si3474.c
@@ -440,7 +440,6 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 	struct si3474_priv *priv = to_si3474_priv(pcdev);
 	u8 chan0, chan1;
 	u32 uV, uA;
-	u64 tmp_64;
 	s32 ret;
 
 	ret = si3474_pi_get_voltage(&priv->pcdev, id);
@@ -462,10 +461,7 @@ static int si3474_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		return ret;
 	uA += ret;
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static const struct pse_controller_ops si3474_ops = {

-- 
2.43.0

