Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418255;
	b=bUo91xdJRaA5vE7GNE+9cI6EN8JimybYABp5Ck1SB2saODU3/R7IbqtkzNSolI3h/snI
	 4rGwiUwO8M6aT33XPqZu/hjYL2xSCSJPlC9yqa/+0iwjdjqmHwdCidxHsZzezXlXW8t0S
	 L5TzIP2sdmzdA68IUcEoWrMg1eTxTJEL/Zltacptv3NUeBTXpIaKB0flp+lfTdk7hgZ0b
	 XBncD1v++uoHuLW8b9B53KDqIUI6XP4+9hVFaVPVdlv7p+DaZX7G9rCBjQ6HU9eoTa7zX
	 xpi/3kpw6oYlDzTY50V9PUU2aWKCHci/4b+dW7fZo39sXpYcbQtS+jdrILQcve3AqAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418255;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=y9Tya8/Vcuct4BctQHMIwS+ZQXEBJm8MORwnwc1fjqE=;
	b=ARqzmDVpt9MTsjMOp9KYciPRYaeK3uWHEBODKNr4oXU3T5kzuD7y1WsZTyxQsKOZ53rT
	 3/EKS4CM++xWcQpn0nFXJQQapPypvWXC9etgBGL7LptBPrV9sgsx/xw13kIBvfy4/i+m+
	 NHCpKaa50/KGNX2ruN3g+eqtBCsAjhSjSsyRMfo9L2tG+yLdi5gSEZgCOf+MOI8O9uq5R
	 KklHyBbdQMv5pegWwqs/FukP68wX9Qx6z1ZYcVqrGSiHhCkE799ycBl91wKpktm6JWHlW
	 bI+YDttEDruigFHfDBfzgYyJ5sOAHRbub2SV4pxkkHShdMERs+WWddGp4BzP9HJYkjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ko7SyyzB;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F72606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ko7SyyzB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E5E8B1A1ADD;
	Wed, 16 Dec 2026 10:50:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B9ED360887;
	Wed, 16 Dec 2026 10:50:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 50E24103C1EBD;
	Wed, 16 Dec 2026 11:50:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418252; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=y9Tya8/Vcuct4BctQHMIwS+ZQXEBJm8MORwnwc1fjqE=;
	b=ko7SyyzBlAjNFIUbjrfJVozsDP4Pp7ay2Zx9/esbM8qnACLTif194mijJc8sSsEj+dr76L
	VxfaY86lfmWQ8DwlPv1RlL6qiqOrJ2dhVKXRg3jbb79KMmYlDeeFL0pwvjbljyYW56CqLr
	Vd214zhrKXwpKuoF2VqnYVY1rTFraUclxPr2zZ0Joi+P2guScb8pNm7L/z2mah9DkpztmE
	CrmsimZBNP2mbrrd4wRNEN+2pC5/NrUJYQs7zEEToFyUe+eAZE9uVta+mIuMkFVSVuH+ev
	sTaelGWj9ehUjTGvkyJba276sLlts03hXmE+sK2A0mCngzNHjYgMYvSjcqgq6g==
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
Subject: [PATCH net-next 5/5] eth: fbnic: Let phylink manage the carrier state
Date: Wed, 16 Dec 2026 11:50:14 +0100
Message-ID: <20261216105015.599270-6-maxime.chevallier@bootlin.com>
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

Fbnic sets the carrier off manually right before calling
phylink_create(), which also does it. Let phylink handle it, this
shouldn't have a visible effect.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
index 9f0d8c070d1c..263e551b3336 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_netdev.c
@@ -833,8 +833,6 @@ struct net_device *fbnic_netdev_alloc(struct fbnic_dev *fbd)
 	 */
 	netdev->ethtool->wol_enabled = true;
 
-	netif_carrier_off(netdev);
-
 	netif_tx_stop_all_queues(netdev);
 
 	if (fbnic_phylink_create(netdev)) {
-- 
2.56.1

