Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418242;
	b=iZ+xIT+5I/Q4/KGchyz3Y7IVU2L74ALssUn3YR28EqZiSJ3XGAiwYLggky0l+2cOk3fi
	 N4q+yLcUDIvohCgxQjNTC+ZsgX+rA4N3qBPaUG120Tamky9jEQGWJGL4zercdhngnEUAH
	 ijEsERu91DNFJsJ64GWtUHHczSb1lSVft84TRr7P2zVDn15WTkbd4ItzyYVCAmtkBL3hU
	 DwD3B1QHp5ImD9rH+Qo8VgD+qYYbr0k062D4PY+nn0/vU6W1/12/T94FbQ5AkgqH6/pYp
	 nnTgCol3tlGRoxLf+TdJYMK+V/lluwT/gdoSm/5qvByPcEk7CWMbVve7V1qUSd6tPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418242;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=KHfPq/VkjuMP5QDq5cEse9VoHL3231XJd2tAx/I1pmc=;
	b=cLwbtoy7tS8wRjX3XCO07a0vot2M7L0VLbZqeS7piJObpmQqVd2rUQ+hu0POVNXj3GpI
	 98ghbsxmkvympsrEBjb8OF/T+3FpSk6vtaVqrpsNEOyXmX06XxsA8WpLWF98JVuMXXGjs
	 1/1cLzlw/PWtsAvwr4OqfaTHQVKVcLBwePqSbZlm0HfveOZHuEt9Z+UQlOX/Ag+KQYOeg
	 Hh4hbMsknAw6rai4qLYBRYQMGYjm2HhxEBP0GGngLSQtJmmxWrXI2hSf1qWHR/oPzpgG5
	 ixcC7XQ9fKn00lGajOFPlXEkrowBS7U69oZCn8U7r3aV2NAUGkPwIe+17LBB/ls6tKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TECjVnfq;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84A5606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TECjVnfq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 495644E419E0;
	Wed, 16 Dec 2026 10:50:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 15D8260887;
	Wed, 16 Dec 2026 10:50:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C04F5103C1EBD;
	Wed, 16 Dec 2026 11:50:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418238; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=KHfPq/VkjuMP5QDq5cEse9VoHL3231XJd2tAx/I1pmc=;
	b=TECjVnfqqDOrLqK0G31vt5g/Yw6JqOl9GkSCbORKvB7M5JMs6pKA8QXBmnZeTPNYhph4N9
	DZMpDXcmWaY3++6ZNOAFONpSaqnLcz262SRKS8PtjP/O0md7TDFtWObUlIDQ/y9krNHiKG
	DP/C1Eu5AHWCtNSRf+6B1BQLSfTOtMq02ImvOb8IkDNqGyslrL2RXisjF74AsaP/T6ZyVA
	vLQJZUUnmULUdI6dTfYlYEZPin0El/4RsRQIZ02rSVBIHDFUbLNNSlqHUcAX5vJO1h+5s1
	f0zS8yVQmFWsP/UFR+Uqgy9pqZFmBXK4waJkC3Ip5Wrr//lo8S2tyyKmoL67KQ==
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
Subject: [PATCH net-next 2/5] net: macb: Let phylink manage the carrier state
Date: Wed, 16 Dec 2026 11:50:11 +0100
Message-ID: <20261216105015.599270-3-maxime.chevallier@bootlin.com>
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

Macb uses phylink, and therefore shouldn't manually handle the carrier
state.

This should have no effect, as in these 2 cases, phylink would have
already set the carrier off.

The remaining carrier state handling in macb needs to be handled
separately, as it needs further rework.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 9f6111661b40..36d82f858d8d 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -3647,7 +3647,6 @@ static int macb_close(struct net_device *netdev)
 
 	spin_lock_irqsave(&bp->lock, flags);
 	macb_reset_hw(bp);
-	netif_carrier_off(netdev);
 	spin_unlock_irqrestore(&bp->lock, flags);
 
 	macb_free(bp->ctx);
@@ -6454,8 +6453,6 @@ static int macb_probe(struct platform_device *pdev)
 	if (err)
 		goto err_out_phy_exit;
 
-	netif_carrier_off(netdev);
-
 	err = macb_alloc_tieoff(bp);
 	if (err)
 		goto err_out_unregister_mdio;
-- 
2.56.1

