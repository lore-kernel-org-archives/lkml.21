Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648999;
	b=xGk21t1uBGPWH624Y23v5jI/mf2U6/2d4WZe8Fmm3pdxXVrLcRUPzSAQo/sKbmHi9vEA
	 Rn7muC6g6TSMDS65RpyaCpAAacwnQx3K8rX0FXt1Io42hsM4o6gv+ZknBl41v8EKpB1F0
	 yBW2ib7BsanyPrgNr+rDDq9A6i+X5lafbcWzOT6siO0Km33256aLtDvbaR0aNwOT7t0Fr
	 HqYpXCsFbxskkTYsg0kajyfO0LenDRq0oBYs6PFY4F0C+xCWQLKZojKw0iMKnWhLKoeh3
	 mwFJu6P+b/lToEtDkGTwOPQMJyGw6PGhwEJ5Azhg0wsOGL7clQe2+6vBtevBjwZIB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648999;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=V1f1KJGHc/oHBDrfD/PyjRAoiu0ijX7VBUNpx6wccPM=;
	b=HtL3ynoeNT/ZuBfP0tJ6br4lnniocfiuWbddRxwSrtZgGDwEVSrdKRhDRkU6L6IG90uj
	 eoK1jKqb35bVDdvqm912IWRiav5xHMAgGhgpoEmeOe50rZ3BWhLAaPiiWeCEjgm4YPHSU
	 1JUeM4N/qWhmDSRYvgN4gIImHF/tjBHh1Lkfkhqp3KLAH2fDRo/dLWcei3gi/3rwlRO5i
	 oOmZWSHs8xWkgCfLDX5i6ARd8y075TfoiCGqdZkZay7+GrHY8I5Z5nQveTq53VRLWeapq
	 0h3vew820MVdJ48YXmVCEu4Qon7+eBpdjpajL9vfyETttpwaffLE40481ywLl1VKA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D4Bm1reO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F81F606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F81F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=D4Bm1reO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E6BBA1A19BD;
	Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BA0E4602E2;
	Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B04BF11EA15D0;
	Mon, 07 Dec 2026 14:09:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648996; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=V1f1KJGHc/oHBDrfD/PyjRAoiu0ijX7VBUNpx6wccPM=;
	b=D4Bm1reOd2K0JShUUQ9SvejYcFmXT7EWxQMW+8YqMOkDhTSZv6s6e28keCsuiqyk2LuwBi
	f7ciD4T7+ofin+kx6dDQj35pBq39EV2Oci8qmzW+QOgk2k7KNtjKOPV9XP5ZOOrYqxrdah
	NMEYnY6kuXgokNdXbjasx2yu29WtE+XFPB8ajQm+tsHZ5pDyZxcO7X0gk2J6Xr+ItSkuvw
	KgBpBcH8ayRNNnsaCSyOjAbQgq8Whf84OaAIf4Xngs0wZJVNmy+ZKaC3mpITt2XaIfSw1e
	Kz/O7KPN4jb1tV/5VKGr6BblgCXqhywubQTBGxAhAC3EGEDZ1L0te9sJmMHB7A==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:48 +0100
Subject: [PATCH net-next v2 6/8] net: pse-pd: tps23881: Factor out power
 policy configuration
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
Message-Id: <20261207-feat_tps23861-v2-6-56cd36af4767@bootlin.com>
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

The sequence that enables the manual power policy and then programs the
power policy limit is duplicated in tps23881_pi_disable() and
tps23881_irq_event_over_current(). Factor it out into a new
tps23881_pi_conf_pw_pol_limit() helper.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 80391df443511..fbf8c5ae87ec1 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -215,6 +215,23 @@ static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
 	return 0;
 }
 
+static int tps23881_pi_conf_pw_pol_limit(struct tps23881_priv *priv, int id)
+{
+	int ret;
+
+	/* No power policy */
+	if (priv->port[id].pw_pol < 0)
+		return 0;
+
+	ret = tps23881_pi_enable_manual_pol(priv, id);
+	if (ret < 0)
+		return ret;
+
+	/* Set power policy */
+	return tps23881_pi_set_pw_pol_limit(priv, id, priv->port[id].pw_pol,
+					    priv->port[id].is_4p);
+}
+
 static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
@@ -277,17 +294,7 @@ static int tps23881_pi_disable(struct pse_controller_dev *pcdev, int id)
 	if (ret)
 		return ret;
 
-	/* No power policy */
-	if (priv->port[id].pw_pol < 0)
-		return 0;
-
-	ret = tps23881_pi_enable_manual_pol(priv, id);
-	if (ret < 0)
-		return ret;
-
-	/* Set power policy */
-	return tps23881_pi_set_pw_pol_limit(priv, id, priv->port[id].pw_pol,
-					    priv->port[id].is_4p);
+	return tps23881_pi_conf_pw_pol_limit(priv, id);
 }
 
 static int
@@ -1218,17 +1225,7 @@ static int tps23881_irq_event_over_current(struct tps23881_priv *priv,
 	 * to configured it again.
 	 */
 	for_each_set_bit(i, notifs_mask, priv->pcdev.nr_lines) {
-		if (priv->port[i].pw_pol < 0)
-			continue;
-
-		ret = tps23881_pi_enable_manual_pol(priv, i);
-		if (ret < 0)
-			return ret;
-
-		/* Set power policy */
-		ret = tps23881_pi_set_pw_pol_limit(priv, i,
-						   priv->port[i].pw_pol,
-						   priv->port[i].is_4p);
+		ret = tps23881_pi_conf_pw_pol_limit(priv, i);
 		if (ret < 0)
 			return ret;
 	}

-- 
2.43.0

