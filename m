Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648995;
	b=RL9LIGUuFbuZGx3LMhax+4JdkZdErn0PlsC6m50SH+Iljv+pzHi9zE4eHSSB3BRaWyiy
	 RRFLNFV9VMWXlG4gg/drJe1/+p9fi033qSabyjrkxr9E7/fUYTrus+KrypACkUIM7ESVw
	 SbQljiMx/y28KOSK+gUsJtyM6W3zYQPWfs2afT6yanVkj08qr1CYV5ZGpjZMpmo+pkIcm
	 Uup0IAgMAODbixwIa/AJNnbKo7FC/ZeuDhWEy+yRNwds5BfKDCfGUYaUV66/AQP7DZW4I
	 PynIHYJDStSj+P9mLtj3MDnku1dPcOUGg9OkJtcxrVX5bYo1qHt6TCVdVZ/SvT18edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648995;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=fsXqCZUXuzN0bFUkoGI1ub0hW9UCB1DDYnH+S7EXr7k=;
	b=LSNfFLDmh++AxgDXQXonRhrH/HUhFr8QnbkDnQL9sd+XWEtBdbU6Ogn+I9iAURPgjniC
	 ltEi2M0TzxwJmfQAmPmyM2KilOhEdsqwVSyrZJh/qcrqsXcDA0DN+Sk5G9d9FlEv5R3p6
	 Dqye/xKXLzkNe3/nCxITojgHX4QOuQAu+0SqxoAoalx/epA7EYfR8wdUMAxmyrplf3RXP
	 zoq/ZdcTTApoHURJWe00F5Cki77cgjRIkHUGmnH3Ly19n29q/8rjebhmdoShiDvyZrHys
	 ult081uAQAqLEc6Xgv89ViU0WiPhWj7VY3aQwLl66SOAAjaCSv5keLYaw2Rn0UpMmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z7u8jMPz;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCA4606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCA4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z7u8jMPz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F1DFBC08C84;
	Mon,  7 Dec 2026 13:10:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF3E9602E2;
	Mon,  7 Dec 2026 13:09:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 13EAF11EA15C7;
	Mon, 07 Dec 2026 14:09:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648992; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fsXqCZUXuzN0bFUkoGI1ub0hW9UCB1DDYnH+S7EXr7k=;
	b=Z7u8jMPzoUKtUFf+obI2Br25jyc+FLiLLUP6IW3CsJC7bbrl9YUlz0noSVaaPhszutpHZQ
	RHAGmdGE3zEOoM8nJynNrFZHEuYGbaMHWYfAIY4hZLjEwjDCW94sP55Kp/AFYqGpdRPREB
	D0MwXTUdLAv2I9wLTkgiMQKC7GDuWD7l/aXjit8peIUwiUJgL3cLhCyq1rZ0ZuWdBqKTP5
	aSwTe+4i2aJtPcD3wRpUDQNNfGLMx3l4F8i10jlizChxfzVcydsgACknsbx+kjUCwqbECO
	FP6AAX/6JOquy4cxJheQLCTC2nZceY8pNjDfo1NMvkoTJnSIeJKgUp7jMPF3qw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:46 +0100
Subject: [PATCH net-next v2 4/8] net: pse-pd: tps23881: Use new mW/uA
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
Message-Id: <20261207-feat_tps23861-v2-4-56cd36af4767@bootlin.com>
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
tps23881 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 12991c35ed570..93962e0fe3390 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -444,7 +444,6 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
 	int ret, uV, uA;
-	u64 tmp_64;
 	u8 chan;
 
 	ret = tps23881_pi_get_voltage(&priv->pcdev, id);
@@ -466,10 +465,7 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		uA += ret;
 	}
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static int

-- 
2.43.0

