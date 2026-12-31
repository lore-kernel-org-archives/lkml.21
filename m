Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750539;
	b=1bSyb/uImDadTSvnqr0H3nT+gM8hX05I4lsRqgfoBNdeQaTNVeFdqSR7BzYE89uhm3xV
	 loTwp0sdf1pPNla1h3Sbq/a0h2CUuXKRX+X/FaB7u2teXWk2rdHDQM+BBcnCjGxJiRTLt
	 vn8vAamOcU5gWn/ES6ZEEqFNIiNYjwfYKGlCTvuyme2DiTcCAUpKR2ciHtsqsEwwovZLB
	 mO7nBk7CVHsu8LAyeNw8W2AznomOWM8X7hZf61ynH/B0q19M+gvLThR/eNzx/uNq/w1J7
	 S1uPN/ZLl1rth/ME2ddOcd6vRGlNO6l7sULGv8WShiweoVJloD439XhkmHFDYR1QdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
	b=ygTlKYbLSyhgSpqsonEM6whnL8/BYbojsOnSLHN9t8RR//ep/kVppd8zZCX3LYQU0MHR
	 STGgJqWL6AOVPr6OHXNJ9rx7MXARK0IKUZ+2wrHV0NhM/bERNnxfMTmv3K2q6lu0uRqnt
	 e8xycX48ApJZImjP0Q6ExBsi3c1IOl3flqeL/eDV2TiYf+vpWTmVQe7S8j7luf4dSfmUk
	 D6q880WyqqrL3twatl3ZKAfDeqBjgnFDssjhPpUW2w3MkZ4KzuwTl35lgG36xBamMZq0q
	 dYtnfrAjdtp0l1ZU0LwXejN/9YuINVzXgeIrh5qmEREY5HIXRPFnZdSQvNW+Dk99nPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AC3606A6BD
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AC3606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIvJrXsQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so12595190eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750538; x=1799355338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=DIvJrXsQGN03o69D3hzOPcphMICpll1IRchFRRXT7wZ97z7vNVt8tw9ttffOPo3YHT
         /LuXqV6nJWTCtC37HhSqy8mR3nsKJqu4tknefQK0wkZ+9Lb7Lhx6+qxlUN8GYo7MmT1v
         9KYpOWVn49UqRxSgZzgSPzhImZwybSncVYqzdOJrFDJbgL83yjweDZ4S6ZHjjfORlGtT
         /0iXbMMgyAEeadOdSPiYbYToh8fXJJyWxDKCZ8qGKSyckrrRmL6HFNLxiqVIjihwgJQR
         LtlppbKqCHINPiA8gChHMy/vZeAzCc+BYukF6Gre0tmloWBkm84UCYgr1uW+RxRXhdsM
         kb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750538; x=1799355338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8Jvty8Ctfs5xjH32H+u9qDxpxdGOzQSPOLbydpnLBs=;
        b=XpQJaISSNu6MSCJ9QzgN3YZqCX99cpRVVwfNRAjc4I7TBUd9xcUOH9X77Wd1ecunCU
         9p86TDHtvXek+SCRJuQ6M+ZVwH5tdAuG9q/v6+3IbaCTrAA80VTVbOm/SUDGWmyGnGX0
         QMgpb4x5lC6Ye5CD4iI0+HYkSYPMLCelM2efWnARlW/88CUzH0azPDBBtCq7HKmhGiUX
         aZs9180ipCY9oz/EEhnLZa8p2A544npkuXBIe/94RWkRXsa+lru2AbmS5mB8t8Qot+/p
         t0EnqntOWpNrWEM9cPLBZoG3w61gvEZ6kV/iMShY3ptiNVHo8tJLiWQAeMA5++/k0pQS
         Ln8g==
X-Forwarded-Encrypted: i=1; AL+hErH3xmtEAAJB0GQsKBloDBiAt2THfjxU1MJmU4iWgLXBYN4gC/UacWF/pa66Iio6O3ZBWue4oEY6UKQCOTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6/OR6GrnM4M68uq7q8M1egzzbh7IpDZ0YTx5Qn835BOQUJ70K
	MV4Giebdm+z9rR5rYP/VfEaUEK6ir1nU4Izr3aTMSTNYaJK9iI9MPcvJ
X-Gm-Gg: AZFdTZd5hq64g6lF8wftK+dF5qWFEyAttePdaARbYi/WnYApvRlPniMDa9zbOVgr26H
	7HxQr4mZfM6SXCN8mvaQkKush/97HB3Ozq1HDX/eys1XEeBpeDxmwqhVq7v1SVBxkqMSLXXoLGf
	XsJNQb/4rG8YRB0JS2R0cXuJ+oHCVpc2jitaQxe2rZumx7jc4uLL4jfpUP+F+MWhA/Za5uswRVD
	QCI2uHR6UHqqgmE3S+kG6RlJd6Q6D2YUTcbbftiEhAi9WA0jg+tIXjtGrNcGNWTOLTaanWvNzKT
	6okjN/BtJgJ0IxnZtooiVlJTvJ/bqHvuIFO2swKaaRK/NtdMX1F1wYMhSqCBn/qglHqKJ3VKScp
	KtKHStjy+YKh7/00NRWkcab2TTnmBoyyBgVClZFA7OucZeU4ipHad8JzVSnYNaeBs7mD+VmtO+c
	5VHIfIo15H5bMoQJ6WqlNdeqSlqLtpMiBhSHZDBQAliCIMEwGuCkihBmkq/fMUqJ3GKsRMhf8Ua
	UwM+YZgeOEGtuyeaDfXtJ7YAtb3D74RFNa7f8UHv4DnHW4OnnqmP9soF9Ow+7aqsoHMj2LErRmg
	zBr7LpIk6pljyiwoTyu1mZqT4hYmFw==
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id 5a478bee46e88-38b278f580cmr48097689eec.25.1798750538436;
        Thu, 31 Dec 2026 12:55:38 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:36 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 03/15] net: au1000: disconnect the PHY before freeing the MDIO bus
Date: Thu, 31 Dec 2026 12:55:07 -0800
Message-ID: <20261231205519.1376908-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

The teardown corrections were identified by Sashiko AI review and
hardware testing, with OpenAI Codex assisting implementation, validation
and commit-message consolidation. Previously validated on MTX-1 with
opened and never-opened removal, rebind and traffic; both removal cases
left the MAC enable register at zero. MIPS build and extracted-function
ASan/UBSan checks passed before this series was consolidated.

Sashiko AI review identified the polling-only attachment path and the
additional probe-unwind case; OpenAI Codex assisted call-path analysis
and commit-message revision. The registration-failure path was reviewed
in source but was not fault-injection tested.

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

