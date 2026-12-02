Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220527;
	b=kDGdNL7ptJtMqC0bpkcZPH8xxRIdrUqsZoOONMRRWXUBHcZAXK49664M7dxshShMuKxH
	 BJdjCNidtII2xskvLMQml8mfgKpoQ2O9cNfuk7GOIf1ca4taQY6ewKF6jsXfbxdBIn8hH
	 dgy7TYi1RPjr/lH2crY/4jdZrkC2++7cJMwCyKSZdZGaHVcA004AcVNkJKC0aC6hvHVfc
	 ajP7uWb7Tp/JEFYXJ2GAMTUM/UPyyyug6Ss7bX8mFI5pMGZqFsZkdvUklUd+f47teXcM6
	 fw2Gr7z8oUZ+TgXSX8cwtb1kbQPZyH6O57FiSG8AfZUvKubRuKQg2JvvBJsc38KQ+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220527;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Wn7APNYi61alVnGgjeoZyV+8UYEt6bPomkb74Whwq74=;
	b=fWs5sEMcNsQVl5hAKugBF2DWgo4SZQAhQg/53gIl36WxspeCd2JZ3jIXu57LStFVCgkO
	 J60mHxBuX4YrNFMxHXXdhQO/rQC3yGrX942LjeI/WJY32e+Q3dEz8y+LtXOPb+JObUqy8
	 oj8jMR2u4BPadbOGzv5OOTNOqCOqdx2ErRpzWO7uWCS6lpTMz8n86MoXY/TtBzeQJ+PJs
	 0zDXAVm/zQatlxBUyYuzTw/nTYb8I+IEtXvDEdyPA14F63CS6s8aocgv0UM0jXjfI6FDn
	 HG+ZmLL6VdZFeAOMiU1KLuzCzDSeD9u55BhNWYbix2lWeMqjoITJT5L7NNl3gdmvsMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bzey2gJg;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6C1606A6AF;
	Wed,  2 Dec 2026 14:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6C1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bzey2gJg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A800D4E41848;
	Wed,  2 Dec 2026 14:08:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 741196075F;
	Wed,  2 Dec 2026 14:08:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B5A711EA19F2;
	Wed, 02 Dec 2026 15:08:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220523; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Wn7APNYi61alVnGgjeoZyV+8UYEt6bPomkb74Whwq74=;
	b=bzey2gJgFGKhwZVoe0cMp15pfKszptJOt2RbP4AVOYo9h3w7fsyBxJk6fUZm7lzoEHRLVO
	5vH/Ad6loOa7UWt6Ebx7yapIFMdVKrfBoi+onGnZbXBUstaPjhQIGi/VpiyTgiWc5tLlPU
	6c1UOsPpwPGbx6nh3chji8DxGJTDlSkdtNkm8TIjir9SWHXke1oEqFKSvOU60uAb9ef9Un
	j5RHthvuMIMeRh9lzMPE8jmVdZrVWWqkaoGV0ZfgOp74TTamnyHhZZh2Sr5R7tZo/Tw1sq
	Zq3kCwCT+U4wMQZ/SqRTqnzwa12x6PdxObod/wDeqVPtJ1uy+v3x7BznM7k3Cw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:10 +0100
Subject: [PATCH net-next 3/8] net: pse-pd: si3474: Use new mW/uA conversion
 helpers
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
Message-Id: <20261202-feat_tps23861-v1-3-7d8320369817@bootlin.com>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
In-Reply-To: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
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
---
 drivers/net/pse-pd/si3474.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
index c18df3c2ceb6e..6760d3ec1f56c 100644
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
+	return pse_to_mW(uA, uV);
 }
 
 static const struct pse_controller_ops si3474_ops = {

-- 
2.43.0

