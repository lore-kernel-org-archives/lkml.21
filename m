Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591875;
	b=DD4Fdg7i1ZBRJvacqPnn4sDzQqBP8cxKy7AHJAIJjzubBaJwfOP0mT9YTBB/bxb71H5A
	 zI6aTZDe2AIBLvyJJdMQRHj5ZIyF2xJtyG9LLnqvJVPulWJwcUuDndnzXn3l+HJL+u2BJ
	 LCIG4C562RSMSnHwEwCdfo01uKKbx7AITRMOBzcmH3b1Y01gpHOrZTELVbnM2+hLo2Kr0
	 AJP1u7XdUVJgnGw9lB+Wc6hMsr01OVz1he3R+EcPbWWK2HDXhylOLidI41vq78PHfU7QV
	 uvEU47AEZi19WQ+DxgBbmH7gBan5BZrQd6Yx1orbFppXNpnQ4oge3m5RQ2WLCX9YlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591875;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=Zb89sPaAYQZA5ZUN0RapsO3feDNLiZaUkLNqMMjhMtSXxPckD/hR7sbFES5XrTXTrXlD
	 hTHdFK6Eg5YhtherBblJPYFg4e1JqAb+qaFhfjXRurm9syr+MyG52EI/du5tc01vb1vdj
	 UpMRU2lNTTQNJyPyTrbItw2Ty/RZn8mz5nBsJgX/WnBgL8Xp3r5s3bN9amcx1cFE/1PCX
	 YlY1HEKXR5a5Z6NXr+/4wWdwpV9MY6D9YyFUxaGh8OgDbPBTqIBR9/g3HQrq8AqBZIXmM
	 G8bpQr0sjAQoe8aEt+WEVS5NGv9GRxxc2G1E0yI4qFfQTxFvuhdbo7VAvkh+ZgDnKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oMM+tqa9;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA2E606A32F;
	Fri, 18 Dec 2026 11:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oMM+tqa9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CE8E24E41A1F;
	Fri, 18 Dec 2026 11:04:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9CA956054E;
	Fri, 18 Dec 2026 11:04:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9683103C14BA;
	Fri, 18 Dec 2026 12:04:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591871; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tkkGsAgbstc5BJGeu6yCxx6aDNQ/g+gTgV79HALTitA=;
	b=oMM+tqa9xUGC12vpZe33SxJAMbMT4+etyNzJU2mwdypeILXdqznSfYtJZ0gSGgC3g+M27L
	hyNmY1bOEqGia7aXDo4rYDtTRUy5OFYPzNopGu24ILvisVhYk1OnccAh2Vq75TH2XpGedz
	BcZJ5Bdspy4dplzGVfWPXwYccUF/m5RuNzqmQoAGAUUPnb3g6GYrFSWYD9UQsh4T9SMVLi
	nU7FSB586IByy56obzD13XPuX/0RqR+2EI8oLpyVomkMhZPFi01f74nnclcONRbKZeWHAD
	7e3hvi1aFPlI/m7gI7zcEH4SiR8GIoTWGo0HrN8rFIp35gHQ9uNAQZdY1ahB4g==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:06 +0100
Subject: [PATCH net-next v4 3/9] net: pse-pd: si3474: Use new mW/uA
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
Message-Id: <20261218-feat_tps23861-v4-3-932bd38b723d@bootlin.com>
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

