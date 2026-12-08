Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691904;
	b=CONWl1Oaf3jDoBOuOdHKIQQc2wEcNcdKZI7gb/eK5UApdqKSw+LMbH6UR8te3BBl6c9o
	 QYjQcMXp9g8mym4r7aQzjLdOsZ76Dulwo4QOz2MfNfhrDtsDhkDRiDcZPS/NVbRlJ21pw
	 cCFZBvNXgqvhbo4jGQqhbE+I/KGFkRm3DGdlNrOmEZExzUOyzk3bRk4VpucRXmrscfrFh
	 l4+F0Igvm9Ehjo/Tvxkpf1AgiAOnlOdmHx4IiYk3FOMqefdqzG+wi0X2yV6si+CcXOeiU
	 2zsbTSDGceN1COVJv4u+OFfFeRbRC79PSfFLrVDzh8LMxFhq6C86neI8IgHZPaKJheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
	b=CJ8xuhUbT2CIGqWHBLYHN4wmzxWbjY7N5+SKprWGLk1ajusmg1z5lUVcA8GrFe/U9Ibu
	 U9Gwwc2/mIgUoi4ShsWKiFCsqCF7s0VudoiQB6J+fsEEnh+yWJOv+fELI4lxV0J9GkDFz
	 wja0pWGFbnnTPFuT4Srq0TReHB8NEEjzkcoEWUyNZfMgA4Z9EdbY9Lw+B0xy+7V3wWw65
	 9WsWN95AzUJIYMX3uUvam0Fc/wdX9m5LAK9DDzTx2zOwzfb3g3ThwrhA/IXBUm+1voej5
	 xsXDJtngyG+x1QM/e0v9UMTa8F/b46Tg5xhyjMMkdiQkvh6OMtel8UHcHvX0YZ9XUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxczraD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231CB60A383E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231CB60A383E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLxczraD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso6086407eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691902; x=1797296702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=gLxczraD3qqxxAFb8ZImw7/WXUgF/+ROghbVlLcis8F704LQtSFG3xMATEgBBJB0qO
         OfzHQjAi0b782gIK/rA6IxpnbQTrrwlAr4NziHQ4sODXunqe2+v5rQFBnR8yYB+lsB94
         b6hIFKNtn5pBr0H3ECS6AQya/l1F3Ms6KJwJQ/qOwQMWarty6TY1v8LMxn/yY0VGnE7U
         Oxb1G9CPzTA/0BB/j8836hq3LQc3P97LQSkP0cpmEbE3LthKFRf3KRyzMRYc/g4Ap6Wf
         h+2cGNar2OOpn7mgQwW02z28/RI6inSlo6z9y6E4lodFqHbmSSFkRWLGKAJ8P0hlbZ/D
         FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691902; x=1797296702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=GFO9Vgesm+lciF5k9ANSDMlCVLzjGx/ahy6/izNfCsyQbJt2H+JDGLkyEc/YsKsnHy
         5J2WJCdqLiyMCfN7NzjsqJrf8h+XU7a1UvQ+ev9IreuAQcSlKSFr3Lp422dTjxvjuPCQ
         ufjHiLdHUJGFCUtgB/+aVYJUnW3aZOmK2470jk6laL8pmR2DklyVgHkjVFg2baOdKtdF
         Av1Lkueg0LegPj5xaocsTtCs1K/wS+PNvD3OZctJEkUivO9wxti58rh6uCKql9IlUYjR
         WTTvXc4PYJmr6RyDoxUCS8hfKVtTkk70sVRMvffuHAOTcTrkyljFAamMrQ85QQ9NKZst
         D8dw==
X-Forwarded-Encrypted: i=1; AL+hErFUFBqIh9DLYkiNOsJVPy9ycsaZ2Pwl/fBUNFst+EmQppAGfAsofHRIAX06VGKgXRXV63yD/z/B7HI2YQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzpPsiJbKNXHFyZ3ZW7yf+bfAQXOboJdnJ/RTE8dbG6E+s1Kkl
	KhmVjTFibDYR/vatti7oSW2PL99OM+PDP7+wPk/z9NUZL73sG9ZBNIQV
X-Gm-Gg: AZFdTZf4FeUdqzqudUlkilE5/DbvFusN0pzh4Yl9AhsmL+a2t6rCEMad56/h3W5dgb3
	ASSB17Ynf6+PjtTD4bmdF1eaPyHd1i3lTCB3b7NMhMWssMOZxUgW/C7sJ6FQ93dL7mCAMVVKkqy
	wRF+hRwB4bwU3Sxp02jzio4yGD8PXOv30n3Is6jYDHPve4eNrg1HQ2QOWRl7o0VX4y5RW/Eqv8J
	z87zux46rm9MfUcoBAs3mVwv/xi/qWT3M9t80k/YTKPNMqWjaFGaIqKv/6RsLEx41EGi/zwxDJA
	vZsIihVdHsJnf7uXn6LrFHzRU1qZaHKBBiVLK8fPdh0egP9l4U0Woy1al85ftmmC/p9/k1TFaUD
	QhT2aWgqZHitXHJFE7mgMB18X5ElKBb/T2p6yI396IaTAdyWKpIYYrEZA2knzV87S8hF75Yn5vK
	Se+VKU9WjF3sy3fM17sR3OO6fh5jbOxwqbDiuDTN0WQr5iPo4iyvQm3rbDd9NpEsZgKVfHrnj8F
	NldYRugLfPTZsjVfy8EPv8lbtriPhL/nW4Qet3tmHXCQtPQG1g9YM9PTo0YfTvlVlfTOCeeru42
	IRejlveksQ==
X-Received: by 2002:a05:7300:b590:b0:387:435c:c225 with SMTP id 5a478bee46e88-38752149c19mr16804691eec.24.1796691902061;
        Mon, 07 Dec 2026 17:05:02 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 06/10] net: au1000: restore receive filtering before enabling RX
Date: Mon,  7 Dec 2026 17:04:44 -0800
Message-ID: <20261208010448.2916600-7-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

MAC initialization overwrites the receive mode, dropping promiscuous and
multicast settings after a watchdog reset without notifying the network
stack. Restore the requested filtering before the control write that
enables RX, avoiding a window with the wrong filter.

Factor receive-mode programming into a helper shared by initialization
and the receive-mode callback. Hold the address-list lock before the
device lock through initialization so the filter snapshot stays current.
Protect callback control-register updates with the device lock as well.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 60631f0dce18..ea2766343d51 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -685,6 +685,8 @@ static const struct ethtool_ops au1000_ethtool_ops = {
 	.set_link_ksettings = phy_ethtool_set_link_ksettings,
 };
 
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg);
+
 /*
  * Initialize the interface.
  *
@@ -706,6 +708,7 @@ static int au1000_init(struct net_device *dev)
 	/* bring the device out of reset */
 	au1000_enable_mac(dev, 1);
 
+	netif_addr_lock_bh(dev);
 	spin_lock_irqsave(&aup->lock, flags);
 
 	writel(0, &aup->mac->control);
@@ -738,11 +741,14 @@ static int au1000_init(struct net_device *dev)
 		control |= MAC_FULL_DUPLEX;
 	}
 
+	control = au1000_rx_mode(dev, control);
+
 	writel(control, &aup->mac->control);
 	writel(0x8100, &aup->mac->vlan1_tag); /* activate vlan support */
 	wmb(); /* drain writebuffer */
 
 	spin_unlock_irqrestore(&aup->lock, flags);
+	netif_addr_unlock_bh(dev);
 	return 0;
 }
 
@@ -1041,13 +1047,12 @@ static void au1000_tx_timeout(struct net_device *dev, unsigned int txqueue)
 	netif_wake_queue(dev);
 }
 
-static void au1000_multicast_list(struct net_device *dev)
+/* Caller holds the address-list lock and aup->lock. */
+static u32 au1000_rx_mode(struct net_device *dev, u32 reg)
 {
 	struct au1000_private *aup = netdev_priv(dev);
-	u32 reg;
 
 	netif_dbg(aup, drv, dev, "%s: flags=%x\n", __func__, dev->flags);
-	reg = readl(&aup->mac->control);
 	if (dev->flags & IFF_PROMISC) {			/* Set promiscuous. */
 		reg |= MAC_PROMISCUOUS;
 	} else if ((dev->flags & IFF_ALLMULTI)  ||
@@ -1068,7 +1073,19 @@ static void au1000_multicast_list(struct net_device *dev)
 		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
+	return reg;
+}
+
+static void au1000_multicast_list(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	unsigned long flags;
+	u32 reg;
+
+	spin_lock_irqsave(&aup->lock, flags);
+	reg = au1000_rx_mode(dev, readl(&aup->mac->control));
 	writel(reg, &aup->mac->control);
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 static const struct net_device_ops au1000_netdev_ops = {
-- 
2.53.0

