Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648987;
	b=aLEPoDi6B9d3aCTha1n1hev8gTe1pD8HhK/rGHHgR1/Ybg6sl+8B+gJtIo9bULVFSWzH
	 4t3Wy3BT+wQN7/gUDxESqD9TOKJjxSX5dlSg9dX7cIcWyy/h73AGBrYaQfu2IklLeCXzz
	 lLeDeRCc7NnxFvJZUkUq5ejqbOWwCITFVrNj5DgeXjDAVswicWaU1zp5rMKm600Zawa/s
	 5bGlx3Q7Aloo07iR5immJI/jGbwRZf27bVPMWtJJO6gPiUtXMErmp/HkH9GOhAOsSLoWY
	 oAxIkpYfz+JGORadYNXvAPk66H52bquneoCAd2SzmZHcmDhUhtN5NdgDWZYpJRMwjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648987;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+jatcnAQdcIluzENJ1Oos6vf3QA9QfyNfaHprSCoGJI=;
	b=XAkusRTll9+t8tNb8c/6DVD/6pN+qUWopqaiuMBXdKzeaNrlUppRNiH2SqTWynwFfhGw
	 JUvf4yShaxZa19qFEDdPKp0FRK11/Cf+CvMCj/goGZ8A2xh/QfHOZTszwgf5rhhOqonQe
	 njKA6X4wRFTFMxVWKNeN0sNPn3ar/3wgSpJapp2U3rKss7o6LqMmiL15wwqGCOLZDKZFT
	 Zn5ewLG16mANIY+K+ZwrnVOn2pGRRTu5rXD36iIKQ0uWnYoGpdRzp/vRMyMDwjTs0+sLB
	 oVIMoHBhZGyW7WAGCWNLYpx2YbS6+lHXzUKIrnWzznBQGPZ8au2nawor9t+10KZFPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lZxwstqI;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A82606A31F;
	Mon,  7 Dec 2026 13:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lZxwstqI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F3B4D4E418EA;
	Mon,  7 Dec 2026 13:09:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1C93602E2;
	Mon,  7 Dec 2026 13:09:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6AA2F11EA15E3;
	Mon, 07 Dec 2026 14:09:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648980; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+jatcnAQdcIluzENJ1Oos6vf3QA9QfyNfaHprSCoGJI=;
	b=lZxwstqIlZg7SUH4WZp/K+qGwQViBSVtw/togL7cbfd9QRon4MwbRqKJj7jYvfZqTpBdfo
	9g/sjbJQbloS6DoZJQYPDKAPb3jP7jYzXdLiklSdFqlTENje531zXurEurQGYOU2JLO8KX
	6cDMu1I4qfFshmH09iri8cjzUsbM+kWmC/VxjFZdzFilzp8rELFumCcojtYlGJuQib8Cbe
	INYA9rXyPeiKJukjUj5Slt0qFIKw3qHeRIGkJZYh78M1dDoIL8a9IXOYjGpziymyA6D7Q9
	lNc4IRESjpfe19Ws4Kcp+L7Ie/Pp98nmKEQ9Mvv0quAzKgFFeNtKqJk6TPWRBw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:44 +0100
Subject: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert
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
Message-Id: <20261207-feat_tps23861-v2-2-56cd36af4767@bootlin.com>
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

The conversion between power in mW and current in uA for a given
voltage in uV is done several times in the PSE core and drivers.

Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
conversion code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---

Change in v2:
- Rename helpers
---
 drivers/net/pse-pd/pse_core.c | 28 ++++++----------------------
 include/linux/pse-pd/pse.h    | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 22 deletions(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a07..864a7fdc94b21 100644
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
@@ -1976,12 +1965,7 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			       "Error reading PSE voltage");
 		return ret;
 	}
-	uV = ret;
-
-	tmp_64 = pw_limit;
-	tmp_64 *= 1000000000ull;
-	/* uA = mW * 1000000000 / uV */
-	uA = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+	uA = pse_mW_to_uA(pw_limit, ret);
 
 	/* Update power budget only in software power control case and
 	 * if the PI is enabled and has a PD detected.
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index 17738ffcd224f..db17001bd4636 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -342,6 +342,40 @@ enum pse_budget_eval_strategies {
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

