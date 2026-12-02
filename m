Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251816;
	b=S3gWzYMl5e2msGWUbEuO+OplWvyIA5hPuOQBROKRlkd/u4FEcY2IXwR9P/niem4w4ytb
	 b+Q8K0f/7+JZMa9mnu8Xn00QlDHuqMZwlCPMTiNKwN3mBviuMUaoj8AMdkpUp66gFM3oz
	 mITwH8QPnfVdFVEpCTeTzlRP4c95fwt9/fWeOSb42yZM0VYH1dv7v46CDGleCCCr2ncEv
	 L8xBZ/lSlRBdFqbGayAY67BswlptfPVPUwzrs6yWJopJON2jjBLk4AKoAUZng5N76VlW1
	 XYpolrN0hZpB/wrs6xv8khbzUsmeGWsUQunYEBTjxY2bXurmc+B1yAYTU/LD6jC53Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
	b=GbqYq82oTIAj3aqzhR21Dliz3JWvFA9pXu16l2pR9MAlHJW8e3aVHq8lGACrHsCzzb73
	 ZtZc5P3yyxqY40Q0tWvOBrRuGG0vhqSRH7liBkCApJeTHE+WRzT1L026zJrtUOt8r2Q0c
	 /s3n9tbo1rJUC6jKduYmKC0bfaSAyBS1RZbw8pj+qj8B2s5PpBv7AO2xCTixFo5JSqjzH
	 6Al8ZZoREvb1uGvNaslgL81H8vRLSr9mh4zCBVT/gH4tRCVmgE1M43YdtzzKXgAZuI0Hz
	 mdxPo99p560GwtMAGM+mBXHdekQ7T5JD4ikfoNvpToEtuVPeOlF+LhKLDhZcwN9VJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMWvbJ3F;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A749060A2620
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A749060A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMWvbJ3F
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so21143624c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251815; x=1796856615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=dMWvbJ3FbfaNqWKCNVXQqPHpBB3sscyaTIKL7Me5mhdme3LLq4nMC/BfjyNLm4G+Ym
         UpdfgUSioK3TFSH4DAy4nVrcTgMfeUfIF6mTQ731agfOTcGlzahnBAL+QiaZukV719o7
         9ETM/1lwf03evy2QorvciG6E+V2yv20HRES9xXYxfHQqYlL6YO0osyvlfSAagEm0X/r6
         whYpdv+AhhOHGYakIY2Zk5tN672gYTHIwTC4JyyYSB1ioc436dIbROITPNxEqb3hfRw7
         6A7niDWX+x5AHeSMzxGPjITSyqsVlOSK5czqom7wLZ2m6VrDD6bkGkroNea/ujdqKyeY
         wjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251815; x=1796856615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=BekUSwaI6x2M1pwnf5aXkO0xOe6N+4MLhH+3/OZXcplk3Gcava364eg0xCEqQ5/B+D
         q3U6tfkaZbXVrkWcFSvTlKF9RKq0akfMIk9dO+tafY5IAIrlAW+NRabTl8DfuUkH+eSN
         3mMjciaSnNzuLvTd+aDYweFENvNQbpX6jKnWyKnwipIcs3MVL/TxDQAXAXlEJ1/kyb6v
         8uS6ltQIEUjitWcZNA4dJ9TgiRjPGbM8ylJWF5shpn5CJgffKGby6ctosHycVOYdSIQC
         bMerqzqcnK3YbElzqajwKWKvaXmBRfc+9xbHDwbXKBr2DjHKe1pk97+n9+TqzZe0WsKX
         TVKA==
X-Forwarded-Encrypted: i=1; AL+hErEr/ZDdEbSINMqZJzw1T01jn7+tnBUBnjL8LJdUl7NsbNF9t4dz3nkz4AlIvqmY7jNue50nC3JTL7rdmMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VKgfJGkA4kpyjKLRSBB2Fg1XhTVIQomP6wasKKL5UiFax68ew
	B4OUdWPaRt8Q61Mz+jceyrNWa2P+gr/z/EWOsXvSijkFuR0r3I5Dhicq
X-Gm-Gg: AZFdTZcEoVojAVOZCufTHoqWPWLuPGUvzHGW39EpUP9aBW1aHMGDtt1DIlWhI7lLFNc
	pCRGZCLzvNizCk1Oahx1LPGVv7r50GWqEeLNe0HrUCdnKxt2HSZ8fAvO1JPcApy+S3eimQ4teL7
	d+0BoPIqfWjgvX5Eq4bx4SFD+Zjmx0GFExyrhfGM/U3wHfP2wGQmhj+x1MzbSTwHZvWss6HQyJM
	cmG7HrzVZXc0GWqlOVe5K2AeBNsCYYFvgWQXtz4QemHd0X8oqN/AoI9LVTUdKwJKr8uW/MVl5LX
	MfkOYXA1dA/ft/OwuppBQZnyySBJYtEKJ3QPGOvYfkQDRow1v6DjgBaowyh+5GLeUNlkO6LgFF+
	6dBXp4Jk1vAOtUp/7f29IeDzxN5u1wOdMYYoM9q/W7c1/IkxNILbI+WyEU5gpxVoCnJ+9/aCgY6
	y5DpIGrgF+eUBn3QFxDZ6ZCddZcacyf44ktSO6GOg2MTuAuYOkBlRuvtpHZ0SuMSZmSJlsWeJnD
	5TbsrOrcrHwHJQFvGjKcfR5cePcOwXe0m5rBlmz83GJh5mOtqMQmDvP/G3nGOEDfwrB6YjNnP9z
	9rFABtwhRHpdyz5IdRQNZYUZbHch
X-Received: by 2002:a05:701a:cccb:20b0:1b2:3448:840f with SMTP id a92af1059eb24-1b55686ffd7mr35877701c88.7.1796251814640;
        Wed, 02 Dec 2026 14:50:14 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:13 -0800 (PST)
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
Subject: [PATCH net v5 06/10] net: au1000: restore receive filtering before enabling RX
Date: Wed,  2 Dec 2026 14:49:53 -0800
Message-ID: <20261202224957.3043478-7-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

