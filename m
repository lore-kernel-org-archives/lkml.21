Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648993;
	b=4EpcrBusvlrfA0MhEqfffklnD3k6x1WGLapos1MGEl/aHOTdi7ocd64Vr1pLaBpNm/LA
	 Pfg5Wv8si8UOQ4iHsSv6xrgS+s/X3J4k296l8FAg7gOixZjbpK6r6qr/oPCYkJqrNZVoA
	 zMcMYVfY2Un6abxYIYYbrdumu7ZNMJFp3Ut8+Bo8r/fhkZ3wwb4wd+Eph08t6QvHGdmqE
	 QqoDu9eGfvCsSu8INgWhOmx3DYwfNUuPtNbGUFCL0S3qVyyj6IAZBkuKT8VCnlX4yfw1e
	 kxJe+T2ifqoOrySy0fqZvR84MXWtTiPjdcQ+4pUecWxPW6JN+p559TAL+czdPheN0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648993;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=y8hxKYdCckt4ESgKfHjjojox7Xe9af1YlHZL3EVIzAD5oSIWODXjnPYNMvXTd+ENikSh
	 SGPcDj0Wppba6a9lPuYsQ0PYHY4KgSAH35Pd3AU4aBhcWH4YpZIdrfqNGjFHIBS6istB+
	 EYRcVRUhBdFwjWK9GLNGVntE8rP4pG0eqJ0szq/BHE+cWLtvL3fFr245UU4lhwWnPpFtv
	 EeaHbN175oECHZxg3+VuPQbOkvigYM6Ra3AYHmwm/S4/jYVf58ErJW/dE7ZKu7jT5/ydu
	 sqEZKRtEvErDeY2MwKFIbIdL8cwrnmWYDHr7iUg1l9Lk5V+6baZt+l6blWThqeyzpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vzFkujOQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62033606A324;
	Mon,  7 Dec 2026 13:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62033606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vzFkujOQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1453F1A19BB;
	Mon,  7 Dec 2026 13:09:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D44FF602E2;
	Mon,  7 Dec 2026 13:09:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 141D311EA15D7;
	Mon, 07 Dec 2026 14:09:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648986; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=vzFkujOQTeEWaASd4K+TAG2nDRK05jBNVBABD/9Qj9uz+XrlhEg2ZRIKAPZzaugqZxCKDm
	NM/gyLvMkycIeY8YTX4zGacsWBJEl2jnP7Wv9tWa+G2IZVsRxOUdRNNmNmYsE1oLsBLJFR
	eEHYrayvh22XH0fPOcJ5peRndNAETaqBwqLQ1UXdvrNsNy3s0nkrF1jdY7Y7beLeCIW/7a
	AluIrC0cS+RYISrv0STAOZhvzpfs1ueF4en2wwS7StdPi68/I8fwEiI81pl+YdrQYzsZ89
	3L6woO/crYqk9kzWgn49PaSaIRNIAY2SPqrbaoEi9Ek2WyL7bvGMpgXZs8KwwQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:45 +0100
Subject: [PATCH net-next v2 3/8] net: pse-pd: si3474: Use new mW/uA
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
Message-Id: <20261207-feat_tps23861-v2-3-56cd36af4767@bootlin.com>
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

