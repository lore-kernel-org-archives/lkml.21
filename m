Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328234;
	b=PTCjMkYdi1Zujlv3bL2iQh/sBeFa4P08S+aTbDxHIwy72L2aIdGIhmFxR6rjX7mwViWI
	 3HgijyDPEjttf3dU5BU+KRsZuFlA4Snt2wa1+7i06wQuo1oWPp37YL2yfaoQojDE017hv
	 YkODMdt3HkkivcO8YpYELifZruQveiwdyp0/k+XT4qKF6n1oFRiTLtCGqjsAq/wrMZ119
	 0j3aS9qXa1S9qTOSAhbytQQRnxtrCyjuaBnHjpav6uRu1N+XQMSqqp/Ql8atzZzJ9muiy
	 t5wkddr40c57+eL+yMiWjmUvooBMmEBvzoPPm4+QAtP54mA2zEG3WGRgl69s/il6PUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328234;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=CQHbRJ7/HaXGwsvoIKRCahHnkB9oJWGqiPuD46LMl+0=;
	b=abVQhIrNhB1zhr5JNVhG43BMmKJueAFdYN0f3Kd+aW/FVkEU6rvTIFti00JqHlBLerbc
	 El1d/u4Oi9KX2l7XvSZGE6lGopLfWaU315FG8mOc0Zm1pfOOdOWQDesk9U6iUMRkgraVO
	 viY/eV6cZpLlC0z3BM78CEVus4AEqM6FiHRdHPjpQG5Lzzct5ANODdAM7ahEexsH/kiWh
	 847yKRMvEs7/mEWzeFABsmpQ58mpVIEhVuqTGCyxUMg2g2PKMgfhp+2se5gpDvA2uVfPP
	 0j/AupPhwh6SfAmnN0I7rDGf58lRMHiCgBNR/5pSL6MTOWCwAKrPDgHRX2Sc+8xrdSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HC+CCMYk;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E09D606A337;
	Tue, 15 Dec 2026 09:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E09D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HC+CCMYk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F0D081A1AC7;
	Tue, 15 Dec 2026 09:50:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BEB3260080;
	Tue, 15 Dec 2026 09:50:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F7BF103C1CB5;
	Tue, 15 Dec 2026 10:50:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328231; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CQHbRJ7/HaXGwsvoIKRCahHnkB9oJWGqiPuD46LMl+0=;
	b=HC+CCMYk5UcfIXpddPxdaOgd8MfRNtP+i1C1+2yQ9aQgEGJNlwnE4BhY9P4Tgx4n6oe0D4
	4niIbJBE31YMtDOnaFRpA8Kpm2d44ZLX1J5UF/A8XaRghOxc4CPmn8etiC9Vio8b3htbg3
	g9iJ+JHYlt4NRWE9ExCIUAq8Wac5NK5frsLoiyGr7RZAAs/9OGvNBczr9Y/bLMqkU3i7CU
	mHeEmMkosyybmvuvx977166nYJRL320SHRZi7rEnM94zQkWcxhO/Fb84aMFm9BU7fmI+xz
	qN9VMiFhBkUeJP07PLeyvgp5RFNT0NG0xPLCxbDaRnc9gqh9Wd034pvsRFmqJw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:50:00 +0100
Subject: [PATCH net-next v3 05/10] net: pse-pd: tps23881: Use new mW/uA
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
Message-Id: <20261215-feat_tps23861-v3-5-a6c9edeaf9e8@bootlin.com>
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

Now that we have helpers for the mW/uA conversion, use them in the
tps23881 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index f5d5ebef901ea..2daad7bbce623 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -444,7 +444,6 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
 	int ret, uV, uA;
-	u64 tmp_64;
 	u8 chan;
 
 	ret = tps23881_pi_get_voltage(&priv->pcdev, id);
@@ -466,10 +465,7 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		uA += ret;
 	}
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static int

-- 
2.43.0

