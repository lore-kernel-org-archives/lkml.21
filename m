Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328228;
	b=DZYiw/4am79e9LLN/vOs4qFMC0HTAOHvMAk9ETthRX6/u81hNeWXKI2rxBl/mt5EBhhv
	 D8WMwuSMogLKM+QN+sdU/fRqn0kyhTtyoifpT+coyPnkCUGo78onEuefIA15+rlZxzgM0
	 fi6Xaqyy3e55y2XN+CF26WB9tcu5Mp3/EYB+jqhSHnJwrnOXvtLfAAqzKfHkeTjJDftE4
	 PRBdhMaAOg0ep9m0ayMYG0Od87WaxjsXZbtH53eqLb1HUq9WnpPMPMl0yCbnR2Vw5AMCR
	 B2MWNstewkgLFpSValsyHa9Z9ckgIEJ2lfyuWU8ry74GShPmLmjBV7B0WWTAPGLmCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328228;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=szVUStsqF1MCjfPl775nX0TCrP83N8bXIwOjQ8V+Dwo=;
	b=GdYM902emBiwDtjWfd9pAB4pUqNw8yFfCwQUyr/a6JtRx7bdlvxF8jfuWO76z/XUlvKk
	 ea+ZFjrcJ1AXrRL4RsgKrAT8FpcHDr1Tgt87aTJxYxoS8stAOaDPH0vW8wuQMHBFQejSg
	 EW/F54LN4TRIVLCZHlxfGqr6oEf+LEh6PXsl5HXPq4pIj6hBkEi+X0POzUbRmPoxf9LIJ
	 yAf/IcRYfVqx5QqNe2rRtGr6fJ+wBxc3qXyaHiGTXG4nnOkzx8nylJPIqmRAxv+uP7jr0
	 JGaHgfuz2FDfJk4LCwMrmgOf9nFLPxYGHz3rSmIqHsIfvi+AgOdQYJYvjFmePE9uycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HrSOdIrV;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F6C606A322;
	Tue, 15 Dec 2026 09:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HrSOdIrV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 72A401A1AC9;
	Tue, 15 Dec 2026 09:50:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 40D2960080;
	Tue, 15 Dec 2026 09:50:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5B594103C1CB0;
	Tue, 15 Dec 2026 10:50:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328223; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=szVUStsqF1MCjfPl775nX0TCrP83N8bXIwOjQ8V+Dwo=;
	b=HrSOdIrVTlqSHxREEzeD9eS7/EzI6FDZiFH488uuk6dZPYBkIuwomLtEEuUdrkgUFiAygp
	4fcMUSUUYi26vahCDaJpar7HqsFG+KTbZ1qbEZuxkNlsIxhAoldkmM9/smX0Smk1M9XoDJ
	HF5JRxcFgxTUOhSNbRg8licJ5501mJiasSFk5waCRbOLZDAlph4XHS8hqeHy1X0BxuyaaD
	+aeOB/Dz78lom/9HfX7l/Psq7z2/n6yI4eKzdfzTL/YGvPdyeSnsn5U2wFUB0oTUkGJi1K
	jrYttMa1avwOAUTSRVSHSwRV0GNrQsiiiYk+otgkpVLmJ4rwPcUC/ChHXgNRuA==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:57 +0100
Subject: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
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
Message-Id: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>, 
 Netdev Sashiko <netdev-bot+sashiko@kernel.org>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The calculation of uA in pse_pi_get/set_current_limit() can overflow an
int if the power is at its maximum of 99900 mW and the voltage is below
46.5 mV. As the PoE standard specifies the operating voltage to be
between 44 V and 57 V, this overflow is highly theoretical. Let's still
fix it in the code to avoid such an issue.

Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---

Changes in v3:
- New patch
---
 drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
 include/linux/pse-pd/pse.h    |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a07..515a0e0026cb9 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
 	}
 	if (ret < 0)
 		goto out;
+	if (ret < MIN_PI_UV) {
+		dev_err(pcdev->dev, "Voltage too low\n");
+		ret = -ERANGE;
+		goto out;
+	}
 	uV = ret;
 
 	tmp_64 = mW;
@@ -822,6 +827,11 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
 	}
 	if (ret < 0)
 		goto out;
+	if (ret < MIN_PI_UV) {
+		dev_err(pcdev->dev, "Voltage too low\n");
+		ret = -ERANGE;
+		goto out;
+	}
 
 	tmp_64 = ret;
 	tmp_64 *= max_uA;
@@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
 			       "Error reading PSE voltage");
 		return ret;
 	}
+	if (ret < MIN_PI_UV) {
+		NL_SET_ERR_MSG(extack, "Voltage too low");
+		return -ERANGE;
+	}
 	uV = ret;
 
 	tmp_64 = pw_limit;
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index 17738ffcd224f..c0c83b5b0873f 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -16,6 +16,8 @@
 #define MAX_PI_CURRENT 1920000
 /* Maximum power in mW according to IEEE 802.3-2022 Table 145-16 */
 #define MAX_PI_PW 99900
+/* Minimum voltage in uV according to IEEE 802.3-2022 Table 33-11 */
+#define MIN_PI_UV 44000000
 
 struct net_device;
 struct phy_device;

-- 
2.43.0

