Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307512;
	b=zGs1PlMNHbaYlqYDJd+5FoEm0xcwrOH7P7lvgH/35elc9batCWS8N6MMUdRFD5aU/mAY
	 O2HQErliWr0MiHdHaSmaZH+Fu0FBzoWrtFgMh96I7jI3wa/49dDRwrxg1Rqf9JhRV67Ia
	 AI4h5CL9rxTbQe6ux/DG9hsddmc51My8cCNiuF1VXdEUMVKKQ5VNOVBFHhe5/D9yaVAwJ
	 8BwXe74eEnWITSazTB6N6LPixhU9Hkbzb2aiXDeomY/WBRUSFO3DXZmUFkq8FdP8y+Gnd
	 Kr7OUaufm1cx5pNeTwGNg00arUyqXBNd0Tmikt83xMssQvfRa2dAEGFSiBVh/h6n6Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
	b=jbwq2iWKeuLFWEhl5Gyprkt/4D+h9b8G1lCPMJ1AR/9T9opWKiMi8qoLWkz39eZIiP8h
	 0WeDFo5ZSRFZvPXg/u7tfLuRltmAqT3Yfi/Z9QHyj/telynC4ga0roksCYi2vlmfZijOf
	 B+zmtguOg7HgeiIOjibpDfU4jza7QrLE/4o5qrqxzPRkNfckRmx2Zirvfdgwqos8XPUdL
	 JLP/ndzEfdDwfViyGw6JT4jW8VoKx+HjvOQvl89Rjaj7tmydkZHtQm0vXDU5lqpQeN+M4
	 DmUCWKx65koGDnWqXeeOBRAzG2E/bNptQp2J2tnq466Uz3o8Ve+hTA+KMAIRSyJ0lvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLj9tWnj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BBD60A261A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BBD60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLj9tWnj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso417081eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307511; x=1797912311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=tLj9tWnj/KgUrwMHnaII3gbH/LIWx8887R0AsnjUwP2ehNkF4c4Sp0aT7+8fkshNID
         grQF4vkxjE0eu67hhampbnjiRBS1HlIxQtFrZxlqYGIBkgRBzFzUFbaBpg1158j4LnvV
         2SvTnFd3bsFPrOGSIGIg49e9y5XhuAv1doSKjxFnCV6taLy3EKa7s/9Ydf4r2evDVOkD
         0nEUNp5jY2Cg+OLvdy3c9GZkPHXAyd26dy0ShhPA7Q5GVgXuPVQzkhWKq04S7LPo2tcM
         LcyZrP6UaP1/LgGOeSw9jNGdeGr2+MPiZzBOxQWaNioTv9xsc6/mQMWsdEw0KXepkMRC
         EAnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307511; x=1797912311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGJdMR7/prdDGwy2qJZdEsDwbD/aKVL0ljvyB8VYs2A=;
        b=OzGSsaD9cJZIOiNxxNgWNgPg8BU7dBn8ICbafNv/QtIMfNyF4fbY+mrqe7Q3nZL8Dd
         4JgGWeKLZFkTlrN7gCezY3JKitx70YG3oiDMDPc/RcMd4n7bVNR6QEY3tU5PP9wzREhX
         hX3VMnkFpOjX8OpVjrHHwXDA8JJoOf6xQKLFDGSEJ1Kw/iei1yIUELiqqZnH+wBRH7aS
         Mp29bW3zCuDXWFEW37ax4xN0MPHocTNfgkqQAeY715iDbUH/JX8DGnh2LlxUd9JG62MF
         cpLjLIUGPQYU9qWfx6gXql7KwMbVwMLPtOgKskWwX2y6P9BaHGNweNbjFIufWPyLy70Q
         EtLQ==
X-Forwarded-Encrypted: i=1; AL+hErH8shU6Men6fr8CnvB8PZ1fBcxqiE7Hhg+VovtK/VdPZrwe06zjmNfEN0YXCYGejla+Gg2v9awHzcihQ3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJIophNPGkkhzqLt98MdEE6aZ99e7/A+Vj2zi5bHURxUxP6SEw
	aRD5A8/xPGsKmfb6ApuDWuBrZOk0voeo6nW4vs/yNi1v7TP0iaPMeHCs
X-Gm-Gg: AZFdTZdbSWYZKfjHDOoV8UvUxFgKbzE50FdiIsW2vVvOm6Q0mlcTl+MmeA7raAl4JRK
	3uTaWBR9Vr1rU0/NDZG220qBl2/NvDKZ7TYEHJLfejgx6gHpIT4I5pqEBu6bkbaKEYuQ0c4pZc2
	rKuknWP6gxvqgAuv1UVlniYfAbn9k/nfjQw9v0jSSk5QwbzHqZTqxIVjxhsZvckI7eWlScIBdvi
	Sfz1+p1h3zbtmrWaf0kb3YSb4UBSD/BHZBFL99Z6LueZzW88AuYcGOpltGGYe3sjcEvlT9MHyD7
	OfIgn0QjWC49Rh1vkQs3UsJpVDG1fw6vImhFV7a4uT1kS3YPzhLn/PP9xe3Kvxyo258ij3iOCf/
	dHxnirVidxdmD0acrqw6uwMWKVhReH4kStI92hnYvljLT6qvFlL5V1uLKrHQ+qsxKE15yQZcxZj
	s/Gcjxm5gTQrdllJp1VcGeGNovsqZUw5jj5ywfPfjOFWndUbgbdPWqYCPlrcAFnNPM3jS9/6mNa
	voZxcyv/lHqZaUH4446fHAtUlXK/6MQQZA+xUf1S6gVVq3fmPai34yHJekRfNfpt5C2OyiEnW7l
	foNJOCv6
X-Received: by 2002:a05:7300:6ca6:b0:387:51ce:d2df with SMTP id 5a478bee46e88-389fc952f3fmr10573761eec.26.1797307511085;
        Mon, 14 Dec 2026 20:05:11 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:09 -0800 (PST)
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
Subject: [PATCH net v7 06/10] net: au1000: restore receive filtering before enabling RX
Date: Mon, 14 Dec 2026 20:04:51 -0800
Message-ID: <20261215040455.33732-7-f.fainelli@gmail.com>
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

