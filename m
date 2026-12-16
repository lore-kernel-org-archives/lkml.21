Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418247;
	b=mkH+nxXHbC7QmjvbeCNkutrYTJrs5X4XbXjNUX0KZRPHa5lttJ2/baSed2I3o/Ff9Lqe
	 MIWpEszpM44JG0wh4pl/jI4OvLFnNxuTwKI9FtBmzzSRWMWv13Q135UO9LfQ2exepBYoG
	 PZQb3x2SN9ESGVksPCoTxBFLubqoq4AV5XdooduEh9sPSTYhcx0rtVplBEC1IN6FyBwCZ
	 bRup/PMSVKYmCbh5r3ua9upv+r2DJqW+PvOkU9dPDHgNh8cQUl/1O0hDxyI1VQaHj6OIQ
	 HFLXIU40xYl3ApMGHYv6dmQXv4qyfLEfhEMERVhtAXx1xN13kG+fXSpa6Yw/F7O0ZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418247;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LEEvUCkRswEqzYNwjkvPfuTvn7Sfkz/W10rSsDOGPxM=;
	b=hg4TNwqft9sfv18s586KLzd/9qj1I3UnF1XsDJx1TMaw2LrJ9MkMFWe5O5T5h5I7ajME
	 hgz1CXDGJGG3FLIvkKpIYU1i4Xg0E9hOmZxsMGIxRga/gxHT0/9QjG6zrDd0seviB1I6q
	 bVBFh2HipqnnMYHEf/cpC73UgWgyj+nqf8eBN5EFiM/VlHkfwrKooftVRulFeZ3x0jb+q
	 +TkR18j2I9v8jC9pSDLrh4VU+/oLGcjgWHV3S+AWp7gdzjShCoYyasW0HqjXxQn+Rees5
	 dpyEE8bu//lPxPunj563KRohan/qOKlYhK7+Uc+cXjF8wJkf+WHXv0iYycfz3/vrLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0ZEledZs;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24786606A322;
	Wed, 16 Dec 2026 10:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24786606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0ZEledZs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C2367C0728F;
	Wed, 16 Dec 2026 10:51:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF2C260887;
	Wed, 16 Dec 2026 10:50:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ADF28103C1EE3;
	Wed, 16 Dec 2026 11:50:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418242; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=LEEvUCkRswEqzYNwjkvPfuTvn7Sfkz/W10rSsDOGPxM=;
	b=0ZEledZsynt6uqafLmfz9SU7IXp9ME1lFfBHsYh1p+aonmbt+gqKYQ566+dWgFVcWJWBxL
	i2Kj2QiZCO80JsYH6LEgG/uRFJHGxO78QIjXR/0sqcIgZM6Azu7Y4ppUjgbCJV7bFHg7n4
	pHzDhmD1bRnEiL74CdnjnXmZn8DGrzsDYU5wYKMrA0KehxDWf+jDxaDzI9VDCM4dQ1nshR
	BvVjG2+oLlPgAsSb/1hax5tRnh7D+tyIEvZHgeL2MbfpX7JaXmfarZQZIDCY/qLZBlLVal
	sSYsY5H5Imzlxn1qGwSXMa1NorXCqrPD98I7DCS1rzof4cJYkfLdEOik+jP7DQ==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: theo.lebrun@bootlin.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Conor Dooley <conor.dooley@microchip.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	kernel-team@meta.com,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	bjorn@kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	thomas.petazzoni@bootlin.com,
	alexis.lothore@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 3/5] net: dpaa: Let phylink manage the carrier state
Date: Wed, 16 Dec 2026 11:50:12 +0100
Message-ID: <20261216105015.599270-4-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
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

DPAA uses phylink, which sets the carrier off in phylink_create().

There's no need to set it off again afterwards. The comment is also
outdated, as it still mentions phylib for the link management.

Let's remove the call to netif_carrier_off(), this should have no
visible effect.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
index 9da505271bde..7846a6485d99 100644
--- a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
+++ b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
@@ -282,9 +282,6 @@ static int dpaa_netdev_init(struct net_device *net_dev,
 		return err;
 	}
 
-	/* start without the RUNNING flag, phylib controls it later */
-	netif_carrier_off(net_dev);
-
 	err = register_netdev(net_dev);
 	if (err < 0) {
 		dev_err(dev, "register_netdev() = %d\n", err);
-- 
2.56.1

