Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220524;
	b=I0lBKW8t0iWSdlfUnTY4rl00oCC8NcIyVleDD6voqm/fe2YMnitoqEDCowE11I2jBy1W
	 RC4+92BfiQTH25KplnxLZ0v2YXFmqeEyPVHmLo2UgoQTqCZus0JrofVYHVA7s8F8llSSk
	 AClpqrz/Pp64Lx9oRkHBmcSCRyRMEn85g1kQPEchlAoKukjRLXaf28xnpTSfRPUv1+UxV
	 /SvxoHcYj4dgBnJcDHk5feV4/TTlTQ8/Ig++nuxpLKMVjIkZdgXM2LujAJXFE+xhFuFbp
	 JYgLsvtRuTTGN2YNLtblpwJEvSM9a6pOM/m337JhQTU3zk0wIY9EN4ZhoYB71CNoT2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220524;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=i1o8tII8BNh0oMay/zvFYr3/kMDcMpfCN3nctiNG6sw=;
	b=O4NvcSzEttn92Ptxjrtjziyt5LPMyXMuMmSoBQUk7l5OyBhG/dF7n8lHmW6TNhd1UBb5
	 gs8GanopFggCD6IiOsrH1KhQEIWzjRol4tKSXcD3+XbIwBU6Kcd5udytWTJZHIFODg/rK
	 36TC3MbqiI9O4N72I+LANykmZyAH01NYWOb3MrKcpUsvoigD2jZ30eEByeAIvmaKpsr+8
	 yohmMi2jnsB2qVprGAPaiUEpjoDbDAExcUU1MZaq+t3yL5RtM/1PB6Wr71YhV9lLIPvJz
	 n/BuECD/5DXLP1K48pi9eO48vYOxx/FYiBwU3RKh9l3jfi1DKzugA55Q8BOL8nVuTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=o5oQSekj;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85D2606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=o5oQSekj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 500F6C01334;
	Wed,  2 Dec 2026 14:08:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5258B6075F;
	Wed,  2 Dec 2026 14:08:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA1B811EA19F1;
	Wed, 02 Dec 2026 15:08:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220520; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=i1o8tII8BNh0oMay/zvFYr3/kMDcMpfCN3nctiNG6sw=;
	b=o5oQSekjHyI/t21LKCaZuiqbKFGPKojsmEN+S8XvscL2u/G/2ytwk4UXPnyLfCpDTvUb5f
	3umpLE8/fiJNthnRyQtSjNk/ey26KaJ7aI547uotiednpAycH+sGl4q4PpFPxDIazCRBsF
	19/R/Z2g/lJ1jzTL+rJdTQFoc1tpowDKvjCerQse8wQdICi37E29Gj/r3bzVXo7/KBDjTh
	Wh2sp85yzQJNAwqaO8LqwsQUfwNfUL5Nv0tHTA3jU/SPgufdbfgh90PQ9X0Ro0Rqxsqpwz
	99qaEc7fbqxMOnb9w5bn35oNDOR4AOqSdHtBXFjQfE+k7LL2YejyprqgATEbgA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:09 +0100
Subject: [PATCH net-next 2/8] net: pse-pd: Add helpers to convert between
 mW and uA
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
Message-Id: <20261202-feat_tps23861-v1-2-7d8320369817@bootlin.com>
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

The conversion between power in mW and current in uA for a given
voltage in uV is done several times in the PSE core and drivers.

Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
conversion code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
 drivers/net/pse-pd/pse_core.c | 28 ++++++----------------------
 include/linux/pse-pd/pse.h    | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 22 deletions(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index 0477cf6787bd3..8643ee53ef344 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -763,8 +763,7 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
 {
 	struct pse_controller_dev *pcdev = rdev_get_drvdata(rdev);
 	const struct pse_controller_ops *ops;
-	int id, uV, mW, ret;
-	s64 tmp_64;
+	int id, mW, ret;
 
 	ops = pcdev->ops;
 	id = rdev_get_id(rdev);
@@ -785,12 +784,8 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
 	}
 	if (ret < 0)
 		goto out;
-	uV = ret;
 
-	tmp_64 = mW;
-	tmp_64 *= 1000000000ull;
-	/* uA = mW * 1000000000 / uV */
-	ret = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+	ret = pse_to_uA(mW, ret);
 
 out:
 	mutex_unlock(&pcdev->lock);
@@ -802,8 +797,7 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 {
 	struct pse_controller_dev *pcdev = rdev_get_drvdata(rdev);
 	const struct pse_controller_ops *ops;
-	int id, mW, ret;
-	s64 tmp_64;
+	int id, ret;
 
 	ops = pcdev->ops;
 	if (!ops->pi_set_pw_limit || !ops->pi_get_voltage)
@@ -823,11 +817,7 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 	if (ret < 0)
 		goto out;
 
-	tmp_64 = ret;
-	tmp_64 *= max_uA;
-	/* mW = uA * uV / 1000000000 */
-	mW = DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
-	ret = ops->pi_set_pw_limit(pcdev, id, mW);
+	ret = ops->pi_set_pw_limit(pcdev, id, pse_to_mW(max_uA, ret));
 out:
 	mutex_unlock(&pcdev->lock);
 
@@ -1961,9 +1951,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			     struct netlink_ext_ack *extack,
 			     const unsigned int pw_limit)
 {
-	int uV, uA, ret, previous_pw_allocated = 0;
+	int uA, ret, previous_pw_allocated = 0;
 	bool updated;
-	s64 tmp_64;
 
 	if (pw_limit > MAX_PI_PW)
 		return -ERANGE;
@@ -1979,12 +1968,7 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			       "Error reading PSE voltage");
 		return ret;
 	}
-	uV = ret;
-
-	tmp_64 = pw_limit;
-	tmp_64 *= 1000000000ull;
-	/* uA = mW * 1000000000 / uV */
-	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+	uA = pse_to_uA(pw_limit, ret);
 
 	/* Update power budget only in software power control case and
 	 * if the PI is enabled and has a PD detected.
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index 17738ffcd224f..ea3743284f795 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -342,6 +342,40 @@ enum pse_budget_eval_strategies {
 	PSE_BUDGET_EVAL_STRAT_DYNAMIC	= 1 << 2,
 };
 
+/**
+ * pse_to_mW - Convert current and voltage to power in milliwatts
+ * @uA: current in microamps
+ * @uV: voltage in microvolts
+ *
+ * Return: the power in mW
+ */
+static inline int pse_to_mW(int uA, int uV)
+{
+	s64 tmp_64;
+
+	tmp_64 = uA;
+	tmp_64 *= uV;
+	/* mW = uA * uV / 1000000000 */
+	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+}
+
+/**
+ * pse_to_uA - Convert power and voltage to current in microamps
+ * @mW: power in milliwatts
+ * @uV: voltage in microvolts
+ *
+ * Return: the current in uA
+ */
+static inline int pse_to_uA(int mW, int uV)
+{
+	s64 tmp_64;
+
+	tmp_64 = mW;
+	tmp_64 *= 1000000000ull;
+	/* uA = mW * 1000000000 / uV */
+	return DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+}
+
 #if IS_ENABLED(CONFIG_PSE_CONTROLLER)
 int pse_controller_register(struct pse_controller_dev *pcdev);
 void pse_controller_unregister(struct pse_controller_dev *pcdev);

-- 
2.43.0

