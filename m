Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307507;
	b=qeBBsrYuOOjsyh2snrTWuMwzv2ydNM7KpIR+BVUf0Lh9J/B54TNUUlyd9Zl7N5fMllpT
	 LItqUMbyXw/76u/L2WchindjqSzWheFxL9HjoN8AwgOtMHZQzZDpvXQeIhiQE72LOy09L
	 o2dxFqK/aBQdtqm1gZCjxgpS3ZoyLuX01nrfReUgyGEonfGx4oTqWb2lo2TOSAOnXMS/G
	 HB7yjZCaSBAjDcFSDsstcfLAaArf16tMXZO+WfuOlFb3UKLiXhUuAk70f/V3QZ3VmF+42
	 lTKvL3voRaND6mVLFZXN5jCd2B3Ms9h+CZaducClCggv2ReBV7aRTUJXqWHAwxVUTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
	b=qI8cd58ojoaF+mugfCJ3ld0IDXWTK9U5quYsUB6Oex+YVwlVkAi+4bAgJi1eZvCGgEiX
	 kzkwdo5vqpz1A1w+BPc97lrPXM+KyBwgx9ileSWpi2Wfd18/wwk3OQ8RGXA4a8XuWaGD8
	 H9eIJpvuy8LzrC/0l6Fa96njPxlgOgCKUErlyIQuLANhGHPMwk1UAW456FMsS50a7SKiA
	 1slVSthxNVxHP7VY+NNmSwDHH7ZXXYP/Acd9z+bDNjp102YDICYeYqPOH878fC9RIHKzj
	 tz5qdtwQgCoRIhRPKCikiOiRChamW/XXmCO39DmJ8ZmdbnPz13IZKhOrLW3YoW+efHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZ661wuN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0F0606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZ661wuN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so694151eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307506; x=1797912306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=ZZ661wuNH+0JIxfkk0hUg2TcRnwFNGV+PkuKzdm5psYYNj+7rIbejDpdVqcJgYPq/i
         zGQDVLabKMCPM9dP5iZ8iomG3x8scIfibN4jcFWZGlTiTUDLLEufp80UNybDaUDcS6CO
         YFsQ1wIBINfmsF9oRZAekdf5YEJRhuwhlxy8BuUf+nWdACPTSxh5amsgoHiOdRRYV5KU
         GXhsrxJGdub86XuIlpwnBZAFp9DJwpmbCskVHo8GnuEer1NXxcaY3WXk/P0W1Ic0mS5p
         MAR235I8OGQETN2/2kDRBOMnzTnpOuL+9qFKbqBGTtCLzWmIp+Hik2+RWwdeJDy5Urih
         AFgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307506; x=1797912306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=pNPAXOJuZjzF9Oi4BKpMAv7qK4ZtVcrRJ36UANEjGP1eh/ymNYsOjpYoxMtSPKFqSX
         wkuBbtvwiwskTB53qV1wlIFhHrLYInGkglb2CDCjBZR+6ZVtfTyG9BSY9oP9vC3J2c4w
         O95hqERkFENdbm8x5lz2P/IHli2HadIQcnyEtPc+7Io5e2hw0RboD+oOfS47FyxUCWYG
         8o0GwoRGXrKAcwRqTKeaeJxysEQuz0viteySQ/qkGpZiABwoYxu0y0VXU7Bym90cP5LO
         hm7AqAxJq67orRfm/Sg+gP5ir+ko8J2VzbJ5TmurNOyloHwpaU4OGwOnqi1Jx3C8gQLl
         Br9w==
X-Forwarded-Encrypted: i=1; AL+hErHV4o6ImTpxVDSQicFelICZWCJm3AkEaGmmfjbeMyB8I3zdrebZSapkiQJVKoy561O8dYfQgZqfUvXYM8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7btBtXuOEvYjJqb8qtecinzAh8cqtMtkap32Na2e+xiBEYX59
	ZQVli4V/C53LUJa0yljQUoY4h8vxtlcca15l5MfAKlP92wMqwRkTTJsL
X-Gm-Gg: AZFdTZfY/LQgkk05EcYEzd4aUDFDkJ1iR67LAh5yrbLD2CE95qocGpw2ie2bGW2TPXn
	O4coYPwNhN+8Mlyw25PlkHidz33HTIfDNC2cJDwbl1pfMRWt4nygsO4BYAZspMcLa1GlAmMh1Sv
	DQy6bLK4FExPXzbjNFRQfbxH+F4L+Ot4NDaPY++Oo0kd4c7tl8HjWk9YdmSEKUqc0YJivnN470t
	F1QgL1IlMYHT77dXl9GesNiXhYrQtj1eroKvHRyV+SkgprFaVJtTKnRVY2avXwlFgC+PJjz+T6a
	ZIvZDzMAerVJlbIi85mDCXy+U1j1sDgDR2UwZBj6lUGKJIb3Uiu7J6MzbKx7xOjuSqwp84ReEE4
	6IJWdc1e1RHYKXNVHZLNJLwTwXxDaW7bVMVR7em6AtCvPhIuQ11kSVW8CjEJTuDsqvGbuGVWA31
	xIQT72+SJKq+NUncMlReLX2GJokhG5LoDKUc1TK+TLdIfFue+EZ6lgcMETYjq+IYdlp8X/6s2/N
	x49W+Plcft3cXmINNB9yjeSIY3mABUXnDZWeKxr6Mb+NZxzzjNyJ8w2jJOYKFX1YlVbjnqtZKVA
	KK2pL9Wt/ns0mF5mC5+Q80YIWjXhEw==
X-Received: by 2002:a05:7300:7496:b0:387:6059:8c31 with SMTP id 5a478bee46e88-389fc941d63mr11891376eec.21.1797307505986;
        Mon, 14 Dec 2026 20:05:05 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:04 -0800 (PST)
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
Subject: [PATCH net v7 03/10] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Mon, 14 Dec 2026 20:04:48 -0800
Message-ID: <20261215040455.33732-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

Balance phy_connect() on probe failure and removal. Otherwise device
and module references taken during PHY attachment leak, and the PHY
retains an attached_dev pointer to the freed netdev. The attachment path
uses PHY polling, so there is no PHY interrupt to release. Disconnect
before unregistering the bus while its MDIO callbacks and MAC registers
remain usable.

PHY teardown can re-enable the MAC for MDIO even if the interface was
never opened. Reset the MAC after PHY and MDIO bus teardown, before
releasing descriptors and register mappings. Skip MAC control accesses
when mac_enabled is clear, since stopping an already clock-gated MAC
hangs MTX-1. This guard also covers the existing probe failure path:
au1000_probe() resets and gates the MAC before register_netdev(), and
registration failure reaches another reset in err_out. If no intervening
MDIO access has re-enabled the MAC, that second reset must not touch its
control register. Always clear the DMA descriptor control bits and TX
state.

Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 58bc8e1b539d..7063f9e5bc7c 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -584,14 +584,17 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 	struct au1000_private *const aup = netdev_priv(dev);
 	int i;
 
-	au1000_hard_stop(dev);
+	if (aup->mac_enabled) {
+		au1000_hard_stop(dev);
 
-	writel(MAC_EN_CLOCK_ENABLE, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
-	writel(0, aup->enable);
-	wmb(); /* drain writebuffer */
-	mdelay(2);
+		writel(MAC_EN_CLOCK_ENABLE, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		writel(0, aup->enable);
+		wmb(); /* drain writebuffer */
+		mdelay(2);
+		aup->mac_enabled = 0;
+	}
 
 	aup->tx_full = 0;
 	for (i = 0; i < NUM_RX_DMA; i++) {
@@ -603,8 +606,6 @@ static void au1000_reset_mac_unlocked(struct net_device *dev)
 		aup->tx_dma_ring[i]->buff_stat &= ~0xf;
 	}
 
-	aup->mac_enabled = 0;
-
 }
 
 static void au1000_reset_mac(struct net_device *dev)
@@ -1287,6 +1288,8 @@ static int au1000_probe(struct platform_device *pdev)
 	return 0;
 
 err_out:
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	if (aup->mii_bus)
 		mdiobus_unregister(aup->mii_bus);
 
@@ -1334,9 +1337,14 @@ static void au1000_remove(struct platform_device *pdev)
 	struct resource *base, *macen;
 
 	unregister_netdev(dev);
+	if (dev->phydev)
+		phy_disconnect(dev->phydev);
 	mdiobus_unregister(aup->mii_bus);
 	mdiobus_free(aup->mii_bus);
 
+	/* PHY teardown may have re-enabled the MAC for MDIO accesses. */
+	au1000_reset_mac(dev);
+
 	for (i = 0; i < NUM_RX_DMA; i++)
 		if (aup->rx_db_inuse[i])
 			au1000_ReleaseDB(aup, aup->rx_db_inuse[i]);
-- 
2.53.0

