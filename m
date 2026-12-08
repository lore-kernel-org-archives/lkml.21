Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691899;
	b=qpmFJy/RDKUc+JAq/dgCFf4lhGvX7OQ9AWUt2tOjycdRSpVSpZ7NFFBMTePbuvLTMVhw
	 JininlyxirjAUAN24yZcnf4EnQ1SRDHOh309MtwsHJomEdRt9/+re5KCN49ZwFfOgYchr
	 B2UUwSA+rDoG1MuJlQ1gGyo8S/CtL+tHgd1zbB3MNaOUkKbKskLOqdqwDkBDo8lTk8W76
	 I0ce0taLCWBBo8FcufGLOL+Jh9Ymc095nQVyevNEv0bS4bJaLqpZMG32n0yqfLVZBOTBV
	 PRDYgyxzlSkWnNpQ86IvGswF4uUm5PJNSWv7u6FrWv9COczDhyEgb+F0hSmUuika0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
	b=XfGbmXF7V8zY+b1KrS6VGHT8mPqil4KMzui/oW4nsURwS8XzzF3k+hOwXNvt6AdTqxXO
	 5anUGM8F8ddjkCgez/a92z7Ovmn95MOdCBYIBigf4PAbQcutdRbBzKCMJ/OUIWvd2JP9p
	 cvDWJYH04kZi5GXaiOd+OI5S8iLAVxGL3Smlco1K1DuHwb7H3nEJgNQhC6AUyWnWjgnF6
	 gcBd2OvJ1nsYbC/QiSyelVUKMYbtRsOwofqyTLF9B8P7MkqQya96p1SrrrGGUY6r1xskb
	 oZmgrRNI0Q0i6UnxU2qzje3+Aa/HeKwJjmpXZZ5/iXiElSkoNImIcDCkyW3hxdCwcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0lhEnA/Z";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E7260A261D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E7260A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lhEnA/Z
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so5524325eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691898; x=1797296698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=0lhEnA/ZJL2pxeIVx1jhonDD8naYkihymEboklan/cH1uyvDaHILucULSwhsbVLN7d
         vJkUZc/Tru3n4fxyBNdpV/5HRPy1pxzs1Q5xOfTsGWSx+9zpGEjydbHA6B9KTWcJeuCi
         WGkWMFCn8FfI74H7uh7PJ4WkILco2NUpZKcnRBbJmHF0uSPRDzGwGXqDmeXCdJL6agGQ
         JdBnBp0AU2eTHU2yhMwWythEpYByRthrsNUH+uPmpmST9SVKULz5ix1areB+CqN1HTMv
         /OjstOOL6hBGBZI76GAocBJNWRiwVPQu1rwnefbysMAZQnit9EQcEXKJ1jywvqDjWV4Y
         p6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691898; x=1797296698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=ZsguBFC2gVn9OjTfJQIgZ4I+CKf6s1ZQeH0ZYrh0RrKRXZc/kYIkiujUDOcmJmFWh6
         wFYayO93n4li0PJ/+p12i7tjtaYA3I7Pm3FnZW77q59U33Oq4c/uDAtyQkW0sWa6+FR1
         EXbXVbVpOrT7Eue1geFqXial+cB9b5TycrE056kugeJArFVPTsmO3mZplSA/kl9nZtt0
         hieQEFVPitlG9XJ28jdipkE6jMfo5FYIJ0lgzrAGKAmMQZ5XUGdh0RkFD3AKoUXjXU2u
         HzOOLZv3zLvYbKL3D22zu6uP+1ERCMk9wYRJXef/UahZprZ77u0NhhqGplXMlz3ZGonU
         x/zg==
X-Forwarded-Encrypted: i=1; AL+hErHjktCCkwsUrywMUBmcogLgHwD9JAy16o+xIYlknB7o+3ZugVOlR4RQaNVWJaCeqhXRxVyo+uWq+sJaeTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBlxP7UnsYY03l20qRBTnMpj55gJwE9iMZ02UnxUKWnDlL2usD
	AXRkr/PTUoqQ1kn8PH+v+FxxitLeBvKxbpEzb3462n2WSaYeNbq/qlnf
X-Gm-Gg: AZFdTZdS0yO1VUF+VgVjvlAmk6qFAtCXZQv+5T2vrjSLP7efTSP8aZEEFmzQHMRuFM4
	O6uuJ9ScY1TAh/dMM9H7zi/CR6jtMpkuPEDEulkHhTlF4Nlo2QT7SA2Hj8r37xBvycODkUKoP6N
	uxJoFMglA2DmbqURu3VOt5dJJflSoc/KGl1EDRxCovUKDotEahl9DTwhFtM3je9M0nYio5KiWCp
	hDytb9MzTQqgxnaDrZRurOY9bcZJvclakVYkxsfSWFft0tEVhTW/3zEfqjI6uAXAGPC+N9XW4sG
	GhpcI/ccDkA0JKugZ+HkcXfRQ/4xmTJDrPzpcVgTh3eGdESnfAxE2lkSFO+IYJvLOWIjsbHvny0
	a8D7SvXKobBABf5UCSW01T6PlWVlhdoRmMcd7OWtbXT6MV3bOBq0LqYNoaSBHvP05rXo+WA4mDd
	7519sE6W0OulN2+f3uaa6e4e2EhgqOji+SAERg3zLqOzB9b0Cq+fU6IbZU839B2D5+ohXL+2g1I
	QJejQrXUwAFpEDkhtubqpHIzb/aCjOM8IjW9s4u8D6qoPXF25/utUrLljZ5DsSaRuyin36T8nPf
	3IXX2/WO66OAkQyz2y499sKVwxlriA==
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr7581280eec.18.1796691897657;
        Mon, 07 Dec 2026 17:04:57 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:56 -0800 (PST)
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
Subject: [PATCH net v6 03/10] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Mon,  7 Dec 2026 17:04:41 -0800
Message-ID: <20261208010448.2916600-4-f.fainelli@gmail.com>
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

