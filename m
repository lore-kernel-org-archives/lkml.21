Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328239;
	b=ARrtbMyulQ5iVZsOa3eZV/SgdeYN2gJKh2VpJgi3SY6xDvHCuSbMGgUDJQceldjs59JY
	 5Lnir+AOVBsIsU9KPbEuINJ50DMlTO3juJX8DLMxgL8i7dhnkGbFEmrdEMkaxw8EfSf3s
	 GdXSCMvQ1AIsrhOSfYm3gwubFXTh+k7qW4nr3r1i49hs0wWm4PYHP9u4jK69hLDF14KkT
	 Jug8KINRZq+a76IJUWbco3pgFnFyCit9s5rYTYU6maIPbcoFWPXcbEOq0fbq+1jDiCHDx
	 K5Ms1SMwsVzn6zzULK6wPY3la5TkROdw3GlARb2v9GKZq9fZ2AsJgVvn20Cxb/IbgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328239;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=8hWvXlzZOhugljg6m1nrV7iS68w1bDHI5kzAiF2UxpM=;
	b=uiR5iMtFaZgiUp6Twe101TE46jXVWNRe6tdZW6ukC4GDc675UCZp38jngOgnm7Pd00Ku
	 fzcgkV6uyChOtH35ZNbyyS7IKPlMY68nOr1OHzn2w+4aSJ0jpVsN4mPvEajMurMSnBsMC
	 xJhtbXoqt8y4Kik+6hZ1PCm8ZFMVnGz7TUMTjnP99FFar5PWgLdGUYw2l+02fD9u7gE59
	 yiEHC4NsJGVD4aaYjrl4LXSN8EM2fz0uc2QtVS8RnE8UydQXSbyBrm4vtBDwzbrlSC6th
	 WUT+ip5K23LKPauWwBmSUIdo1rJgJMD4l6hzBsljqgoZMqoUC5lhBNVCVq5xMF/qcZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZyDUgzob;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECF7606A326;
	Tue, 15 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECF7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZyDUgzob
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3EBDB1A1AC7;
	Tue, 15 Dec 2026 09:50:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C4D960080;
	Tue, 15 Dec 2026 09:50:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 77860103C1C3A;
	Tue, 15 Dec 2026 10:50:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328235; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8hWvXlzZOhugljg6m1nrV7iS68w1bDHI5kzAiF2UxpM=;
	b=ZyDUgzobEF1wnCag929dEhA1TgpYc44kqzLemF6T2ACMKjuQ8lCiI5BqL/9KfV6q7KfCQq
	7c9YE1igMSTqw5V41/AKrjV7s6gloUhU/QW2uAYSaA0J8dHGQcI07dDznmCRVRDg+ay3uv
	kB9AU9hZTX15jneA1/0md+EHeCnt6ap3zYg2JWTSdG1d8ndIAIcMUXDE7SRRP47BGMUDh4
	TWSSWn7GsP7gAR5S2ALLgGp/3Dwnp1d4e3ySUJ2Xd4nrOUT7kR8zSwjA45B6UbDAIVldDL
	TAc3ZbVmeJdpvEkeWxhk6bBsxfDo8sQ+qJM5qXuEqq28yovHhueocBQEUOGCeA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:02 +0100
Subject: [PATCH net-next v3 07/10] net: pse-pd: tps23881: Factor out power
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
Message-Id: <20261215-feat_tps23861-v3-7-a6c9edeaf9e8@bootlin.com>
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
index 6013b875d5312..9b9441736a317 100644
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

