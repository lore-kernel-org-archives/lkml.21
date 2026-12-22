Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961553;
	b=xq3DWSmrzwEU75FMxdw7ELFZifVgDer0E+JKhjNdLwIB2qFvOgzUv+DaX0v8GOQw3hzu
	 dorZyf9Rpd0usCd7OwEPrwY2uJgLRKf8g+dD1fnAJx76u1x7yXjt35D0aWn32WGKUELV9
	 l0oeXgVBK1jbggT2wEWoT0HU+ZDcgVdaU2DpNtliuaTOpDuOQHAHeBg+RgXsZX9TRsF31
	 looGKe5LK4cqluK/D6gHKEbZv7twFdJ0lnLTdkq7ay+3huaF1c8rBGvuNUTaU2iV0dtNn
	 J+UgD0ccE7u6Jjs8ioZwmdLLXKggeDJyxDsoknD359+LiSI97uQqvdfEyAl6f2wWpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
	b=wk8nATPvv0FZoxnfQEpNxRsrtcO8TDgYnAAXErvSrhxj1f3HaTmTpiDGPRhbJID/48BX
	 uPEt3odyLyIVrWjD8aDMVrmXhHy2U6Fg9mzu6itRbiS1VAHXfR+fa5BbIrUjEsQSARdyg
	 +UVJGMwds9aS5phFnTXdiHAbJAx0Kgggw0cboG7BxQyrQdA3IXlfCm1zGPWLkDm6NR1Al
	 bP1BGaGhvGuUu2hWL7qKqQfYkBaJcermyiWolF3ruSuajXpTAljLH5tJw6chXQeI9ELsH
	 PKeud1HquBQzEy2TYToIx7kiv+6b1csG6/rpSIDZQQlVZMYhyRwXkhTqrtNAhbMo8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1nIu65A;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216F4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1nIu65A
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1877703c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961552; x=1798566352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=i1nIu65ApYt4wTed2yYqNdGLU/gKVFKgg5v2MJRadu4HEBixOmeWdlfTgYNkf1cnts
         nc2KIxWxpxlovKvSUA2UN7riyhwe+Dpj8O8wuaavlgXqPSWtqBnTcdZU++nhNNqa3Fqt
         88/r/WnVyC3xgB6b72KrDeiKOFfdnoITnNo1tLHgpEGkS6EVQ/rMQL0uuqgiFQdUcQy4
         tLdz4uhgjiVeKiftYqQ6fJB1ifkAoNJhPgI+D6pffny9HWTQ+64z1rvKW8vEd6hxkEV7
         FgR3t39E4VoisvZ/MiTCwGUoy9+BG4fq9Lr6/aMPoGmpuAv9jmjbHvvVhKapjK+JLlhk
         YmqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961552; x=1798566352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=pPHgA3Vw/XSb11+hu5cLWcWbF0jZkhNda5+zdjUBphVcuTe4laP6Z0EGEBsLja6lYR
         jp6gL8HV6MFqIklMbfpWP7pbYgRkRP+hjYfDDRPoNIh8bSNTaFCbRajGk61I3nnZM5P8
         xXEYkXv79sbaBPHclbH7IgPYAUPpGKHV+pIo8D89z2c/IvOGMy+l9s/e0jDVKrtCnBor
         2wshr/Kl2Yk1J1c4GvpAZAkqO1d/GBUkFCGajSaRYg0BRyw/0m4VWxV8gu5agE+AcRUX
         HhE2wvWsNunsiyvQbvI9dZaU2Eaz+nkrTDQ+oMtyIi9shLUg7rDD5Dn8DCxU0BYuBUTh
         Rz6g==
X-Forwarded-Encrypted: i=1; AL+hErFE7iZ0prIRdGCJwUodUlsfYCK7IbWUaZkabGp6dvkb/JwiU3GxneD6tFhW3INbqbnMJE9ejy/xiZUhcCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE4zPcaEdPmbyikcHg6IhAluF1MCsNkncYG4QCN4q0rMzXxbpT
	NqjyVCa9jaPKJcI23DRKztSraRJD0/7hr4wZfhgTxkxANqCGT0ePtpXF
X-Gm-Gg: AZFdTZcXLHXxxH/b70xZHQZ9efYaytR5zvOIgA/f65Bs6O6udw9L1GgR0666t/u5t+h
	9j3m8pn/Qdb+O8+l0BIanR7e5Aftq8NwF4XO7sFrptUfTeE66g/nmsMsjAt3Rqqr91msyXj/qv0
	eR0KXKQ7HwyyLwu+HkPT9l8sQkblNymxb8fLO9NmPlxVl7jCZIF2iM3WtjUi1rWxoUFMQovdYCf
	/V/yWVaydakIG80+6EFB2sIEmAqOz3J9pWAQgcf+QUAoF64Xpbcd3kLr6zMhf5pUNy6elzNU+34
	z3deRQ0BHF5IJpQERaEIpqqX5cipaVUPS4RzisDUxLBNwlKC+cvSyGoGX2uOXvZFWIuJ/255/64
	S/kRMkx8+7mwayHo+dtUTz60M5bEol80CPzi9Odgoskg9PKgOxbUSWSVS+tB8u/FX9Kz9sD+flu
	YHfq9AKK6O1z+TseUuFvPuuHGcXtUQGGiNDCA0u+tumWjMy2v/iydojfZk/jHJr9GuVysp1PIX2
	2MqOZdvHqgdtByCGcM3l5UbPB/13C0OCCHnTO98aeWe+TN7grmT1YLY0LVSygWYCYOItLlLkL7p
	qQna8lUpE0MkoTgBwQHquoC/WN7rhA==
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr2753811c88.4.1797961552053;
        Tue, 22 Dec 2026 09:45:52 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:47 -0800 (PST)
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
Subject: [PATCH net v8 06/12] net: au1000: restore receive filtering before enabling RX
Date: Tue, 22 Dec 2026 09:41:27 -0800
Message-ID: <20261222174133.2885567-7-f.fainelli@gmail.com>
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

