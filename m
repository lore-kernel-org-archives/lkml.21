Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961544;
	b=ex09LCsaO0GRMTGC2VbjxSHjHSZlA7GA9PkhtoaNZx7yYo/6sd8P0d/FEfHjQsQixqO/
	 hZkeEP0l+Tdbp9nSrzYzYB2ycYw9OGGeNV1qhQ7sTyqz5skPyODKRHhvNlBagLeiy2+1G
	 hZOYAanVL/RCbaIOWuT+9pbgV8048Vh9YXUVRm0eKlZQgIGv30Kc+wjRuTHKdqgtk747r
	 Z96E9RGktMdLkOueHVc9FLqyrKwcgHM7mMeSvFOBV/ZsteBd4InWmTDPI6fyEk6DZs9JG
	 m2Z7bXEF+JLkJQ3XOAHqt/fPSh1TRTzfCet9acB95HEUPCi0U5MfeABVVhbggHkMJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
	b=wc4mnbAb5nMBd0zG9bu1cTZX+PtzDgIEw1we06Dt9KlstItFreZUUVjKha5IKLU0KcNq
	 CIlizOleMQ2lGiE9oDzmNRdDY/gB8x7F6NPw7un3anYM523IRsLlwGhFUvsugebKQpaj/
	 eYG9maFAMT7f7kmEJK6qdcp1q0uF7Dn0GwdYBMOA6XNiFV0o9pv3mnpIglsM0ckVvnlji
	 /TgPccV0ju3yn6DUAMLB6HSEcyJDJbAvdHvdXqYCfHxOGzngGEF9SCrtVYlZTgCcvRQY/
	 awlyyMYMQ9JZMcjdSGj43Qi2Q1R5qJzsqvvHLhJ0LpspEURQO3EDfJ/ufOGTBKx01Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKF3tz9;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0453D606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0453D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nnKF3tz9
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so724201c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961543; x=1798566343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=nnKF3tz9dzmEXbv52+R4UkuQeABu2UpYE3GMNLmEWmuDLQRCS4FAQ/XcEsPzoUUElv
         wXk2vCyH1Z4mjqHgIVtNVuAWFZboms/FsybMqgwaFO4El07hNwTSGlD5fo/04+sNVqXq
         oPb2j2jnvjhFqq/oLLRqVemXIdX3ZmBt8OyyBDQlWgLzBCj3Nqz+hGQEv7ge8+vPla0p
         t5Dp2+zrQK9ElPfQE9nrFslMnXeDexElfsKuWjVJwboztRic0ffHJ6UV9O2EACKPVbWW
         qTAHysQM38IUudGKFCZOeweTFSRbdwsXYOUBZT7G2fI1mGc5KTWKlALlhrNdl3LkJl2s
         cfHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961543; x=1798566343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+84WjNdr6P2rWNJhx894hUdfk11Y/0fugaf9JJPMV4=;
        b=kZUxrblSUF6bwcSUTj9+HHb/pSqE346NvT5QyXGGpj03zwaMi+qV4Vqc0maiwas+B0
         HmFL795QDrxoMqrKFY3kP6hngDoTTjZQYVIvjoupVmwQ7Hh/Yi6/hE2X2KS3aSCeZuKX
         pQlcfxE/aX2EzpOPjIA+5BrdvklZu6csKcQ4YQaOIX+PJnsjI4EVvFNRcvccLIfUxqEx
         fvXt3Ipjc/W6nqsM0fXEKdv1pYnEt91Or/boEZZHPq7sAo/fVO9zDm9bTl0rXHCXOsl/
         TRRIh16+Upclp9k91Zo4Pf/7zKKPVklfBgd8XldreKuYdTGOpMGZpw22s8joa7dxm5n2
         OHHw==
X-Forwarded-Encrypted: i=1; AL+hErE/ZqrPDD3t7uA/AZAkuPG1EHrI73HO4vdzQP/wNb2xJ69KiCVOQsvxNKCHSi1oJ5pcq9KHKAaIkvsrlLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwieczbBSBrPCvHPAfoU9Ja1+GrT8kUQkAkuWy/ioRI9oP8WBT
	RTkFHizgXr4icK3oWr6xXy8+w6uov/DmSwAN/SUuuG62TKJBw7IQI81k
X-Gm-Gg: AZFdTZcAWuqxu1h2vMxFfps3ko/S1lAKhHrvbWgdkDheZhKqIcVmcvuldkEqfLKq/9j
	AmnRSoCqb7YO2levvS4XsnfbRr5F051AR/qLhMlGljdsiyAd43e78DlCELmLW7xAMIRCRAGedwE
	WPmPwdI56JWHIqdpCtlkiHbJpjReeDB4/W04jiOrl3Q9zyq40U9hGe2PxkWUWXzORzOxWAeL8aO
	aBNrLXDnqn4qnf52dja2Bof9/CYkoa7jztq1eqoyj5cEMU/d0/jVGy3/5jX2EIJ8wRlyMJeP+ky
	y4JhewRbT3ZA+eGjniGvVJqAwhPBRaHno+3Mnv/IEtmg1+2Mp7GZ9EOoW/PsH+sLnWymdOvt3Dl
	riyBc/cQJhcX8LOI3EDpBVJlbuY5Saku5FQ/0wmSod31PBmbfSa6HWLceN9Oz7Z+94RjzV7wS7q
	RrMAocJozFhBUY2IFhTJA4FZo5otQb+SgTj2nYlEWfL9HdpskfV5NOvaAkwGWm0CHR+aaKGDnzE
	iYcqy9oW2wFxJyeubpPVc1FRpy2g85i8ERpAhOjJvo1Bx04vEkQd4dj5WVobZJoIdqgKngzDsxs
	CQdQtx8bHabRmN5xI68jyE1FY0urOg==
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr2512949c88.16.1797961543130;
        Tue, 22 Dec 2026 09:45:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:38 -0800 (PST)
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
Subject: [PATCH net v8 03/12] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Tue, 22 Dec 2026 09:41:24 -0800
Message-ID: <20261222174133.2885567-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

