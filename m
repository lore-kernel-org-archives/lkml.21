Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472543;
	b=NAGiJuHUQ84YA6/CAuyXcENDdau5TyhmPDi4lFcYXF9ykDIRGOuFc5fb1G2DqXg7GTM6
	 MATchdQVEhKVeF0tMdDzT4y62iSIPWLKpftQWN7HCJO93rMX6NuUKiHsxenGiW4f89vHz
	 +7+iJy1rI9jRFjZe4io2RwO1Wb4pUC6ZvqyDTzUqOPBgyW//Nwl+DSvFhFrVIsSU1QHA+
	 JkIU9hIIJEiIz/UFJYeCk+Jl8d9B6M1NzY9PJ+XtDEUUb+5qTi2QuI7X0/Ia/hV8oQiKD
	 kVAtwTi/yqIXi50Ia2c+OG6KbbzqfhPTyqNLimz1Wvsk8rdysh8N5J+LJI6t0FhhiZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472543;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=sREbt3Fgi5HyILPxrqEXsoFFWYsnDI8bWdV0b084G0M=;
	b=lUtMuvmXy8uxyBvpDTfK3Qs5SQzxE+6C8QLWyvRe/IWkKvDMLvr+PAwCK/rHWYtTEwEc
	 n416HwvFmB/xBh5+Q8cGYhH3GPlpdDL8O1lJLVF3t5n94FRccM0hAevMkBKSMQdtqIGCM
	 PYIjsfDhmFVttjObYTQZfZHyWDwh+oItbttZVYTok2c74yElCj+r1RRP0JaX6N/7y/YWm
	 9ZRp36NjbWxzI9t2Em5g5lvETaTPxyK+XJUuxJuCogTpMnk8nSZF1JxIoNCmXPaYnH7dP
	 /fm6c4Cdrzaf1bHQ/B//m4pogUOKxlMSdqvnWA8Qik9vmhCCshnqKal5DQnPx/pEVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b="hKL//oJI";
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CE1606A32F;
	Sat,  5 Dec 2026 12:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=hKL//oJI
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85FB0A48BF;
	Sat, 05 Dec 2026 13:08:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796472540; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sREbt3Fgi5HyILPxrqEXsoFFWYsnDI8bWdV0b084G0M=;
	b=hKL//oJIITCahIwiHnn7GRKLB0k8AhD2sJgPh3RccWHTZ6OPd6wxiZ957e48xu2UqSWaW0
	ICc/KZfCCaO6CxF2Gokl+iRADz02ae1EVVbvZn1Aeu9qQddS6j00VSN3Zxv/B12Jaa4gyf
	29sQwASCN84Vc6W2a5sQ1KRUlGlbkK6lDw9NmZjOALngivFE1iDOnXF/z9b2SJi67jpbe2
	Y1ORj/66xQoH2ev/+5TdSJQrabwrhUvmzI/rah7/ISwaJ1llnq6NkNfNTK8j98zotLGazn
	taSYHS9/6Lgu8aWfu5O/C5qYNrUXW/VKUKuAZSbRAj5g8qu0CngnRkxYumisAQ==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Sat, 05 Dec 2026 13:08:43 +0100
Subject: [PATCH net-next v11 1/8] net: bcmgenet: let the caller decide
 whether to start the PHY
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
Message-Id: <20261205-nb-genet-mtu-nn-v2-v11-1-57ae833f16fa@tipi-net.de>
References: <20261205-nb-genet-mtu-nn-v2-v11-0-57ae833f16fa@tipi-net.de>
In-Reply-To: <20261205-nb-genet-mtu-nn-v2-v11-0-57ae833f16fa@tipi-net.de>
To: Doug Berger <opendmb@gmail.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Nicolai Buchwitz <nb@tipi-net.de>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

bcmgenet_netif_stop() already takes stop_phy, bcmgenet_netif_start() does
not. The MTU change in a later patch leaves the PHY running while the
datapath goes down and comes back, and phy_start() expects a stopped PHY.

Add the same parameter to the start side.

No functional change.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index 93a773d0ccf3..17f7c60cbd4e 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -3394,7 +3394,7 @@ static void bcmgenet_get_hw_addr(struct bcmgenet_priv *priv,
 	put_unaligned_be16(addr_tmp, &addr[4]);
 }
 
-static void bcmgenet_netif_start(struct net_device *dev)
+static void bcmgenet_netif_start(struct net_device *dev, bool start_phy)
 {
 	struct bcmgenet_priv *priv = netdev_priv(dev);
 
@@ -3411,7 +3411,8 @@ static void bcmgenet_netif_start(struct net_device *dev)
 	/* Monitor link interrupts now */
 	bcmgenet_link_intr_enable(priv);
 
-	phy_start(dev->phydev);
+	if (start_phy)
+		phy_start(dev->phydev);
 }
 
 static int bcmgenet_open(struct net_device *dev)
@@ -3474,7 +3475,7 @@ static int bcmgenet_open(struct net_device *dev)
 
 	bcmgenet_phy_pause_set(dev, priv->rx_pause, priv->tx_pause);
 
-	bcmgenet_netif_start(dev);
+	bcmgenet_netif_start(dev, true);
 
 	netif_tx_start_all_queues(dev);
 
@@ -4373,7 +4374,7 @@ static int bcmgenet_resume(struct device *d)
 	if (!device_may_wakeup(d))
 		phy_resume(dev->phydev);
 
-	bcmgenet_netif_start(dev);
+	bcmgenet_netif_start(dev, true);
 
 	netif_device_attach(dev);
 

-- 
2.53.0

