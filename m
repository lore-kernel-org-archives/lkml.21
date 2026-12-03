Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309110;
	b=AoRzNU8ODGsrbINjlt/Kgs64SPSuecUaN2aC4Y/BOJiCnW9V4WWy9XQtnrakdDtXuicn
	 lnmzBdeF/JZdTAkDNAxAK7gmdpK82TjoCSC1W1KeQp2ciPedIruQW38m20cTluebTzRzn
	 S8kgUPXrbHSiXqYzkNCj44L7a5/6m2Eb+qNXq7DVkU7ySOYnoFuDPC9k6F2hzPa8BPExn
	 RCzAASAFIBVDTBLef4f81roIdmXWAK4lVxQJWmfumvfRT4mIwd21GFEaszYPMJu2aY6BP
	 YkM0OPFzoHlyhxOtYNBnfY1Wh156Uc6gsdrNO4qIknJtJ8FXkj2w9/g9V2qd93AR0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309110;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ejXD6c8uMmmZ1VELwYJGNJu6ssI8YiXqu9CbUn/r0YY=;
	b=dl6X4fwNIwFryjvO2LD4C/Hv+xhhIvwCz1jqLeaIat4xLWAYabm+/xQ1kJ0bm3bNXydp
	 EWw0gCqeP9S07k3Z979nYZFAipgEbZB6St+QwmyepOVZFpL6cyPdCZ5RcWx+LBBfRQhAQ
	 Ass1BF24PMZeYs111hEuSmkUqZyZmtp/WJseaMRILkdECI8NnvGlRNAOMAgnUWb6cKkDg
	 4j9vyVfp+7knDshoR1A3dJn3nvXn7YJ1njOObwyR8iPgC0seRetwCbfQ2nx3Yevl+AdxM
	 6zKKAyv9lPDQQGbT/sBCUVWLYpl9oGB3Cct+mmLSHmgtmKSYF1TEZ3DoaDd25eMY7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cKwVnd7H;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A277606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A277606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cKwVnd7H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 51C481A1916;
	Thu,  3 Dec 2026 14:45:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 23FB9604ED;
	Thu,  3 Dec 2026 14:45:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 587F411EA188E;
	Thu, 03 Dec 2026 15:44:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796309102; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=ejXD6c8uMmmZ1VELwYJGNJu6ssI8YiXqu9CbUn/r0YY=;
	b=cKwVnd7HQSosBCtJX+eV4I0fmlB984l2L/eL836oq/TAG4l/AmZb/dJAgVQovSex+4qpor
	3v9uDdic+dcF+duSRdcshEZOPy9vhQUPX9FvX9hvm+rfGTRlPavPezi+8yO8hGoUYwvRXG
	f8SADUjAmu3BZmvuypT8F9Dk7bBiJthTXHjYdqVmYxmIE3mbCoiXZ6sAax0kWwb0hT6a+O
	BO2kgXOp/pMwEiQcRrDYTabSN2ZzWuzK6JvKnxdE4PASGvZpehX8BmrGsjaN9Tc3hXrrYK
	52H2yZhA99M+Xo2ht1gG+UjeZZzvxQUKImiMuL5NpBEgU3oXjucXrSvmZqtOdQ==
From: Kory Maincent <kory.maincent@bootlin.com>
To: Paolo Abeni <pabeni@redhat.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Phil.Edworthy@addsecure.com,
	Sashiko <sashiko-bot@kernel.org>,
	thomas.petazzoni@bootlin.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net] net: pse-pd: tps23881: Fix FOLDBACK register access width
Date: Thu,  3 Dec 2026 15:44:51 +0100
Message-ID: <20261203144455.473477-1-kory.maincent@bootlin.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>

The register map is configured for 16-bit accesses, but the FOLDBACK
register was read and written with 8-bit accesses. All other registers
use 16-bit accesses, except for the accesses done during firmware
loading and boot configuration.

Fix the FOLDBACK register access to use 16-bit reads and writes as
well.

Without this fix, setting power limit on ports 4 to 7 may not work
properly.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Fixes: 7f076ce3f1733 ("net: pse-pd: tps23881: Add support for power limit and measurement features")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-200958a2-c64a-48bf-b1f6-1584a6f2b35d
---
 drivers/net/pse-pd/tps23881.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 4b1eec0fb045e..0354457c35eec 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -173,7 +173,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	u8 chan;
 	u16 val;
 
-	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_FOLDBACK);
+	ret = i2c_smbus_read_word_data(client, TPS23881_REG_FOLDBACK);
 	if (ret < 0)
 		return ret;
 
@@ -183,7 +183,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	 */
 	chan = priv->port[id].chan[0];
 	val = tps23881_set_val(ret, chan, 0, BIT(chan % 4), BIT(chan % 4));
-	return i2c_smbus_write_byte_data(client, TPS23881_REG_FOLDBACK, val);
+	return i2c_smbus_write_word_data(client, TPS23881_REG_FOLDBACK, val);
 }
 
 static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
-- 
2.43.0

