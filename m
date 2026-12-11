Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009219;
	b=D1sBu6PPjz8ED3YsdXcQYNkMfDPCk691pwqsYFVQH3f+XLZ4Xe2gclUJG51FaiKfU5gY
	 NgazWWSSbUXo4Q9ZNVyuuqp+pmnXWjNHG0VcyPQBVfmgTqBkksSm5WV5yQCYVFVL9tZ70
	 Tv44uOouGAaL6E0bdHhx18UvduRQtoWulJHe5s647OWJ53ckvabfD9P9nJZVKP7kAH1ct
	 45h/74bNrgJkgppTyO1pxYypJ5oEcFbtRqzbfWUTsDwgws0ZQlzoykjMWvgQ+7o7sjvtM
	 RbxbJlnaShaO2PzF5sQQcivlYGfJ6nMrd4u9JsCAf2TBPvS9SB0i5SI/QzARis7biXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009219;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=s2lmuWzfrqiH9w4R98r24bwWw0KmerkOXcwgHUZPdyI=;
	b=KsbBOWo01D347FWRoxQeYxqDj26aTZCquFf+ecB+sh0+BDS0oKGfhvpdyzGhCcF/d+JM
	 98cPQW0Z/OMzen7zztcvjopzS2lYCFtZ7WU6b518LEZTW15nWDz0L4bkFGXF6tkkHJnfQ
	 c47A4ojlMHUgGJV7i8yeIOGHQd1Sh+1Xm/AiQiysyopoHNUHHhNUwae780r/J8WOdd8Ex
	 /TytfwkLs5UP7wZNPfLeEpfVtg2p2fY87imFQFBxHyV+fomFhi6HbwXfr3ymFEy1muMkO
	 20ZtqjTkH9LYR8qyWyoCP6Zu5CDTtrioSb+vA8synOuo+a5jyXHyHYpTchadvvIJdNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IvCEioVX;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DB9606A31D;
	Fri, 11 Dec 2026 17:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IvCEioVX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 77E631A1A53;
	Fri, 11 Dec 2026 17:13:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45B4460223;
	Fri, 11 Dec 2026 17:13:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3026111ED0CE3;
	Fri, 11 Dec 2026 18:13:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797009211; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=s2lmuWzfrqiH9w4R98r24bwWw0KmerkOXcwgHUZPdyI=;
	b=IvCEioVXeCliwJXhtKBUMUTvLF8zeGXE0Iop/I6EzAI8We+cMs7SEeb3/SXV4C2J3um9TM
	3I5oG+tEmJJWu/hffF221qN+/DmbMXs0DuTO632TucSp3edqoaurDfkhWZk8kEzqGXzJk5
	1cnMoUJXbykHa+42cTY2gEMDTZFl4usW3jk0Dh4ObvWqKeuLynRLVzBHb3kdMnKfaZJqE7
	W84VZD63LeAR3rEB4r3v9C59PzbOJ0PsSJ8yzU1zsOJo7OL9PPaFo5rUnIA0+OARSKtfvO
	hB6P0udmzyJjwY5S072ZZUVSzw5mluMMtObfJfrXnOasPtvuk/8CNFUdwcT6Ig==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 11 Dec 2026 18:12:30 +0100
Subject: [PATCH net-next v10 4/7] net: macb: trigger transmit at link-up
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-macb-set-channels-v10-4-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, 
 Kevin Hao <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicolai Buchwitz <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vineeth Karumanchi <vineeth.karumanchi@amd.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On link-up, we finish by enabling transmit. We however might be
restoring a ring that was previously active and has unsent frames.
That is supported (see shuffle done on purpose), but we don't
trigger a transmit using the TSTART bit.

I reproduced the issue: if TSTART is not activated and frames are
pending, they are not sent over the next 200ms. Adding a TSTART fixes
the issue: hardware starts transmitting immediately.

Don't bother checking the ring states: a useless TSTART is well
supported by both software and hardware. Notice how it is
interface-wide and not per queue. This means on any start_xmit, we
actually TSTART all queues and not just the relevant one.

The cost in case of empty queues is tiny: one TXUBR IRQ per queue per
link-up.

Fixes: 881a0263d502 ("net: macb: Shuffle the tx ring before enabling tx")
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index e0fd1bfa532f..bea0e59da3d3 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -1140,7 +1140,11 @@ static void macb_mac_link_up(struct phylink_config *config,
 	if (gem_has_ptp(&bp->info))
 		ctrl |= MACB_BIT(PTPUNI);
 
-	macb_writel(bp, NCR, ctrl | MACB_BIT(RE) | MACB_BIT(TE));
+	ctrl |= MACB_BIT(RE) | MACB_BIT(TE);
+	macb_writel(bp, NCR, ctrl);
+
+	if (!(bp->caps & MACB_CAPS_MACB_IS_EMAC))
+		macb_writel(bp, NCR, ctrl | MACB_BIT(TSTART));
 
 	netif_tx_wake_all_queues(netdev);
 

-- 
2.56.1

