Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591871;
	b=txJEruS/V5NnNxRVwJhG+bmyEAqFLwXHOOAWIgGZQyRU6APZAqp5qeymHkojVqkLZSq1
	 v1n36z0wCWLFubcxa+dA4QmXccXwggwj0Tr3WpnUoC6aTJZqMBiijEcftTdmboHHZlFXI
	 JUg3E33hhF6lnMrYwBgHYPv0GsLiz0KpquGbVjZYo5TJ4g3BzJD2zbhyWEZRbY+h0I7bn
	 hQuchqGIAMLjO94+puypYFoUrUVeK09TXeZwHCBsh+eGwsZ+nQRLKl7nAcFDwVXIvG3T2
	 MQI0ms7vEX9JhPNKCId0eyEzcGIp/KhK4ilA0Qfy9aTwft7XKkodHiIMYaWFQKnm/Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591871;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=x5kTp4dg2sRpZLFVhadypnhAR1i2N5NSVmf/ia+DM3I=;
	b=J2Vb1VgEJo5AMDZkEpVqQ9mOsJYJWd0uiI8jVC5j76x9wIq6Hv36mKC+XuMI9Ky+V8rV
	 yCkvIYN55jZxeTuCAadTsx+tLUc7RLAJyMOLGNOEIILmyquuZUk+e4Y3ig4hl4L8XZM2w
	 K+4IFYMPHDLCz8T5ZJdqX9Q6CBVQvrPfMb2MgQXH4AXoP9qlOm+OBbLL+toHsIvi0h7Db
	 UYYUx8INx++dOLslJMInSh6gqw6BmS30o9FbyO9UBbqvhaDam1sq3suMZuEly4P/L4xXH
	 bRn0HOMsKPvlTal29vv0gWp7EqNJF49VpfIe+ek+pyGVAckCpELm9GpuGNjJzT7EWgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wlZs4Lzs;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED94A606A332;
	Fri, 18 Dec 2026 11:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED94A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wlZs4Lzs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2371BC0A29E;
	Fri, 18 Dec 2026 11:04:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D30A6054E;
	Fri, 18 Dec 2026 11:04:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E8B3103C14F1;
	Fri, 18 Dec 2026 12:04:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591866; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=x5kTp4dg2sRpZLFVhadypnhAR1i2N5NSVmf/ia+DM3I=;
	b=wlZs4LzsavqT/zkTphQFoJcDdShO23+/qYuhC4qr+6Bn03gddPv9aNPs7uqr/xeHMKJ9vi
	c8R61wK9ABG+tTGI445AbVPYeOg3zcleYyzuY19qA9KJDnhkXNcx26scIwX2bfx8nH3AeT
	+fYWa0/weLT+yfRboRgevtQDsoltXWeJLzYgS3ma7EB8DnKzG5vNA/GKtkkuEPCCzbzSXA
	2IFTbRnrR1bO3R19TprYl4iTkDjxs0bNHR8ckwWL3metk81dtPvpRHFKDfMoKKjRr+/3zB
	XH/WYXZQqic7T76XHTvyqxk1d6YsOuUAEvQ0g2DwTCA11BIqfCz1zHZYveLGNw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:05 +0100
Subject: [PATCH net-next v4 2/9] net: pse-pd: Add helpers to convert
 between mW and uA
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
Message-Id: <20261218-feat_tps23861-v4-2-932bd38b723d@bootlin.com>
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

The conversion between power in mW and current in uA for a given
voltage in uV is done several times in the PSE core and drivers.

Add pse_uA_to_mW() and pse_mW_to_uA() helpers to avoid duplicating the
conversion code.

Also saturate the result of pse_mW_to_uA() to INT_MAX to avoid a
possible integer overflow when the voltage read is very low.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v4:
- Saturate the result of pse_mW_to_uA() to INT_MAX instead of checking
  the voltage, fixing the integer overflow reported by Sashiko.

Change in v2:
- Rename helpers
---
 drivers/net/pse-pd/pse_core.c | 27 ++++++---------------------
 include/linux/pse-pd/pse.h    | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a07..2987267f06bc8 100644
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
+	ret = pse_mW_to_uA(mW, ret);
 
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
+	ret = ops->pi_set_pw_limit(pcdev, id, pse_uA_to_mW(max_uA, ret));
 out:
 	mutex_unlock(&pcdev->lock);
 
@@ -1958,9 +1948,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			     struct netlink_ext_ack *extack,
 			     const unsigned int pw_limit)
 {
-	int uV, uA, ret, previous_pw_allocated = 0;
+	int uA, ret, previous_pw_allocated = 0;
 	bool updated;
-	s64 tmp_64;
 
 	if (pw_limit > MAX_PI_PW)
 		return -ERANGE;
@@ -1976,12 +1965,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			       "Error reading PSE voltage");
 		return ret;
 	}
-	uV = ret;
 
-	tmp_64 = pw_limit;
-	tmp_64 *= 1000000000ull;
-	/* uA = mW * 1000000000 / uV */
-	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+	uA = pse_mW_to_uA(pw_limit, ret);
 
 	/* Update power budget only in software power control case and
 	 * if the PI is enabled and has a PD detected.
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index 17738ffcd224f..d2cac6dd0d04e 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -342,6 +342,43 @@ enum pse_budget_eval_strategies {
 	PSE_BUDGET_EVAL_STRAT_DYNAMIC	= 1 << 2,
 };
 
+/**
+ * pse_uA_to_mW - Convert current and voltage to power in milliwatts
+ * @uA: current in microamps
+ * @uV: voltage in microvolts
+ *
+ * Return: the power in mW
+ */
+static inline int pse_uA_to_mW(int uA, int uV)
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
+ * pse_mW_to_uA - Convert power and voltage to current in microamps
+ * @mW: power in milliwatts
+ * @uV: voltage in microvolts
+ *
+ * Return: the current in uA
+ */
+static inline int pse_mW_to_uA(int mW, int uV)
+{
+	s64 tmp_64;
+
+	if (uV <= 0)
+		return INT_MAX;
+
+	tmp_64 = mW;
+	tmp_64 *= 1000000000ull;
+	/* uA = mW * 1000000000 / uV */
+	return min_t(s64, DIV_ROUND_CLOSEST_ULL(tmp_64, uV), INT_MAX);
+}
+
 #if IS_ENABLED(CONFIG_PSE_CONTROLLER)
 int pse_controller_register(struct pse_controller_dev *pcdev);
 void pse_controller_unregister(struct pse_controller_dev *pcdev);

-- 
2.43.0

