Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328229;
	b=IdO3BGzeJZvUdV4/xpOBxFEnlgiIn+YIufsAh5Tu2K3DHE8lMgAgRw8EYjVHU2ynhENe
	 nboqBQNFE/I3p/qn8mYMHPeOJtYFWk1rZdEvzIoGwtzqWWGdTJ9PPWN7B+td09q8TJXqB
	 572gwICBvMZYNdI1RGn+yIXxH8mOute+20APVbCLbdY/but77Lo5/mQFRy9m4tErj9I0D
	 nkcXicXfqvxlPlVZmVxU7/kOnLxl/YmBmQix1a9FMOQIh/+TrYYLb84SRDovz3bEVCG9z
	 WjVG0Jp461NgIa/zVrkIBQuqQr2QWIC+EHwhU4fqkGsDFYdKCY6Ijj5SHKY0ipxVz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328229;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=YkD1Ur0vkq9KjFnOMmnsQFf4wYiINeHKxrmmfo1nqV0=;
	b=4PuEyLLBSFF4NZdcFLLZAKkCuJ4yTvDd/M5VwDMv8uPMcc7UcXQwJ60XXatBs6bwT1O6
	 3xoIL1jNoZWf4bcvVVhsdzB6dV/7NBo1unlSJFTnrTRIfYNruahKI3NDqzjePFwhaofm3
	 K9WTDl5pF6Nj6b/pKQXukYElsLqo9M9i9gf6J7BcHCGONTG6TXyxzj/lBeMVtbVy5z+XG
	 ICAiMENIypnA1WAA3dAVPvWCyXI6YEt+/yf6E94aQpiyanz1ild6XrKbBI4OWclPWdLZl
	 VcdVw8uxOVHULaWXAN3RAtwrWw0hvi1u41luE2nuT5GR6vaRnQXDyE5hMRDL7SVs1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zxIb4sL9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A977606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A977606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zxIb4sL9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E6E14C08CA8;
	Tue, 15 Dec 2026 09:50:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4E5E260080;
	Tue, 15 Dec 2026 09:50:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 58FF2103C0FED;
	Tue, 15 Dec 2026 10:50:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328226; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YkD1Ur0vkq9KjFnOMmnsQFf4wYiINeHKxrmmfo1nqV0=;
	b=zxIb4sL9qdcxLx+Hdb3FJ+tZxsVZVjVYRyXZFhw6NQZ5uqnms8skAUtkwqE6ZsXbMx3WFI
	UVU6/JWGXWqcadUgSRB3oN16oj+7WeV9dnfZcJKNOslRrZuZ2uwjjrI9C2RD0nejasg2Pt
	ZAjcwRKhl7gYUJRL4Cck3UMsmjDtJmOW23no3qWHZDxpQLhzTlAE1zwQoU4li8WlTKNuEw
	KsckZpsXgEs8EtFkv4U+m6Q5JbiZiTMLK6tviV2dPQrzNwkHE4kOqyhGW0A7cngbzGelWP
	4ZCYP/nDsiIUWCQxWYD+fPLYPr97GtfEqGK6zqnhqyqV16E5bamampvWG+OZVw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:58 +0100
Subject: [PATCH net-next v3 03/10] net: pse-pd: Add helpers to convert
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
Message-Id: <20261215-feat_tps23861-v3-3-a6c9edeaf9e8@bootlin.com>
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

The conversion between power in mW and current in uA for a given
voltage in uV is done several times in the PSE core and drivers.

Add pse_uA_to_mW() and pse_mW_to_uA() helpers to avoid duplicating the
conversion code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---

Change in v2:
- Rename helpers
---
 drivers/net/pse-pd/pse_core.c | 27 ++++++---------------------
 include/linux/pse-pd/pse.h    | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 21 deletions(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index 515a0e0026cb9..6df0928fa95fa 100644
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
@@ -790,12 +789,8 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
 		ret = -ERANGE;
 		goto out;
 	}
-	uV = ret;
 
-	tmp_64 = mW;
-	tmp_64 *= 1000000000ull;
-	/* uA = mW * 1000000000 / uV */
-	ret = DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
+	ret = pse_mW_to_uA(mW, ret);
 
 out:
 	mutex_unlock(&pcdev->lock);
@@ -807,8 +802,7 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 {
 	struct pse_controller_dev *pcdev = rdev_get_drvdata(rdev);
 	const struct pse_controller_ops *ops;
-	int id, mW, ret;
-	s64 tmp_64;
+	int id, ret;
 
 	ops = pcdev->ops;
 	if (!ops->pi_set_pw_limit || !ops->pi_get_voltage)
@@ -833,11 +827,7 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 		goto out;
 	}
 
-	tmp_64 = ret;
-	tmp_64 *= max_uA;
-	/* mW = uA * uV / 1000000000 */
-	mW = DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
-	ret = ops->pi_set_pw_limit(pcdev, id, mW);
+	ret = ops->pi_set_pw_limit(pcdev, id, pse_uA_to_mW(max_uA, ret));
 out:
 	mutex_unlock(&pcdev->lock);
 
@@ -1968,9 +1958,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			     struct netlink_ext_ack *extack,
 			     const unsigned int pw_limit)
 {
-	int uV, uA, ret, previous_pw_allocated = 0;
+	int uA, ret, previous_pw_allocated = 0;
 	bool updated;
-	s64 tmp_64;
 
 	if (pw_limit > MAX_PI_PW)
 		return -ERANGE;
@@ -1990,12 +1979,8 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 		NL_SET_ERR_MSG(extack, "Voltage too low");
 		return -ERANGE;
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
index c0c83b5b0873f..80640c83ad2da 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -344,6 +344,40 @@ enum pse_budget_eval_strategies {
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

