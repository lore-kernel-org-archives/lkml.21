Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755915;
	b=RKycQzvd+EzrLn9H2FAR+9WMLuhxp/aHYzXMXpFlxeK06bvRaJGJQNI8j3uSGdfORvPW
	 6F8PXRT/gV/4h/N5/vX92adOOtxm5TzEaDQXMFVy/iNl1h43tkULVwpM3GheGfY79QbWD
	 QeBlmOf+LKF1l/i1bZeW2BbaUHhR6OF4NXjeMVVCycJhcxhjR07yVhmoctqwfbH1l34Jk
	 btcvGb60NV3jIYAmmVqOE/zrfOGlhdG4vHqE8OuYNajs83pCxu/wl8vRfR8PAlo9OrND3
	 NggI8HMHdGy45G1+mrK3o+p6oysA/DhUForJJ6EWNlrBlioJzzwIzc5dlrfGPd9PgtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
	b=hn/aXVqG4oPCylioiyO7x1zjtxe6c1nkqxEw2Cr71OammzVOMtsa1JjFYrazBEU0SWor
	 DCkBHGo7CyZirC9GcoUePxyJCknmpAbb2vaJx3o39CREe3KmsSzjBrpssERU23fXRmOFI
	 UPY+oydNz0cKo0eQMvi8qiRYijUOVfscnFYIlH0SV2wP2nSq2czM0q3l5zpqKTeIuOOAQ
	 /dHro2BBIqY5BNmXsLjdxxP2Js6tG+WIrIugWAsv53iT/gOofyntvWqhFeXUfN8rRscLl
	 tNfeCyzUVSSNvIxjHHfO6MvhwP5Uo8NJiB2xe0J3+fm+bP6EQclDlY27OPLrxuG5VqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ECVJTjBP;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67A3606A687
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67A3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ECVJTjBP
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a03b2257so4078415ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=ECVJTjBPR/bamyQKD0qJDwrCmRxXuP/psmXul2roPOuAbuFHwyEmIGfaAIZ3mp61jE
         3x2ySpPsAzQISyJOEzqPuqx7fClOUa6k4aRToLFJ+0IzTp6MmGmeBtnLKL3GzK9OHBWi
         pg8TnM96FbtduRqrO89N79dmB/9w0BbUFGWyBnUltq0mTEUgJMBvk+xFOCgdmfLipIyD
         hwSyKwAPP0wcbMSZXO2h/Mn3lpGqjR6pIoXQWHJeOkpQNuf1WCItdjYOlTYuILHNt/Oy
         kXeoSBgkIhaTGNOEt4CicrdgMXqWy8DsNhctTl48nulYEZ1TgYLyVOqDCXqIQ5AJNGgu
         AOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=T4vUj+1Z01cbRKbRghp88iOelh/l1/9yyeWU1yIzteBPdhEHB91h4kNOj8Iciqwyqq
         kiW+vUyodDrnUZXbUJwZC2QBlWO8W2yQd1cvdlOgGAK4wpDAVCZXVrxXUFMyfd4p5QRm
         h4Y+2Iz1e7mQukUSaEtwI76R4daNr8Q1ofgUEFpeH0VB6G06nL+0ukZMRNUYpT5Gd04n
         JkK7iE/CBPAQCiKd/I5PezdKA++G+XgKmFwtFHf3gkU+jO5luJQI38z5V/btLiX8mWR7
         XxYFT8Q3DunyHVQDqgDPtxESS7S9ZOWDm35t4TpzlEY0hOqYa/Caws5TczqAXG317uhp
         Mhmg==
X-Forwarded-Encrypted: i=1; AL+hErGv+Qgrznfqvr2EckKfD/aOpCWLNvCzSdz9UFCpBIZcwES3O1+USfqVpC2HKaXuoZe0ofHjbbArSkLw12E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWmsrO0h+QeiDtglx5ANMLw1iRfJ8+iFhv9Zhs4Oiv3MQ3Hchi
	gAbTxujEROG0Jv1tMGIbbUrndIolk/C3Cevs+zDPQDPWH8Lx6V+DgIJienC/sdqfokM=
X-Gm-Gg: AZFdTZe8mFrWFW2xLr+wLyBVusZwvqfIyr4eDW16t1b8jvwxTbCzluOZlK+RxUlNqQn
	pRe+HaJnQApGZnbErqCF5TKSxYxIAtxL+1y69wJTbIB3NOp+iYqP9jNeug2KGpmP9bQ+xyMzi0X
	LJ9H0LGUWh/DSsTyzz4NMuqgYnW1t+o/UD58GEEPQ0/UYwtpiCGaPBsZq6mnoGle6OTriLHUqvb
	PIOrAOf87DGbnvjWAmmNwmJPWn2tyrZcuRqAegtOeAakTx4zZuosoSqGK+qdRPEwUasmqGH2GjD
	FbsHWSJAkU9+g7HqiLWmBfuusGBYxFOZNAg6vdSsqTxAaGNSEW6Le+4gP0823PYmGXAn0rxEsKU
	WjT6q2NC+QYjw4Zw88RCemn7pJiLCIzYYbDNDrHT/Vw+rr+0jYP/iewkofmDT46CRQ9OVysXAUh
	6DoYaeqe/rtEZ/iBhDFkCU3O6Zbzx2GFlH+xpqpqQxUAOTnBQyyJNUC0YQBaVRAgGNJAZ44IlIg
	q6zh0R+EE48a+D5hXIjNBd5sIKUvBFAvB6oJVx2qyWxVgtUk+HvKyPFNtHhfUKf0V/QrzpWLXhn
	jShHOWGOkzQbsQU9+EzpMYYwmWUXN8Mbf40f7dgmyiQXlPMQ2k/qHLsm2VhZOSGiUZKHKjrEyvE
	2mx+M6bH4n99oTNyO9DZQBQ8GcR9SzpYgj6s=
X-Received: by 2002:a17:902:c94b:b0:2f5:3a4b:e03e with SMTP id d9443c01a7336-2f58d119995mr34550455ad.51.1797755914254;
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 2/7] net: ftgmac100: Close netdev before unregistering NC-SI device on remove
Date: Sun, 20 Dec 2026 08:38:27 +0000
Message-ID: <20261220083900.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_remove() calls ncsi_unregister_dev(priv->ndev) before
unregister_netdev(netdev) so ndp->ptype is removed from
netdev->ptype_specific before netdev_run_todo() runs. However, when
unbinding a driver whose NC-SI interface is still UP,
unregister_netdev() invokes ftgmac100_stop(), which calls
ncsi_stop_dev(priv->ndev) on the already-freed NC-SI device and triggers
a use-after-free crash.

Close the netdev and detach priv->ndev under rtnl_lock() first (and
reject concurrent ftgmac100_open() once priv->ndev is cleared), then
release rtnl_lock() before calling ncsi_unregister_dev() so
disable_work_sync(&ndp->work) cannot deadlock with ncsi_dev_work()
taking rtnl_lock() while netdev is still registered, and finally call
unregister_netdev() with netdev->ptype_specific empty. Also clear
carrier on the err_ncsi unwind path in ftgmac100_open().

Fixes: 3d5179458d22 ("net: ftgmac100: Fix crash when removing driver")

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 570f746e98c3c..8a7b6b2ea631f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -22,6 +22,7 @@
 #include <linux/phy.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/rtnetlink.h>
 #include <linux/crc32.h>
 #include <linux/if_vlan.h>
 #include <linux/of_net.h>
@@ -1599,6 +1600,9 @@ static int ftgmac100_open(struct net_device *netdev)
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	int err;
 
+	if (priv->use_ncsi && !priv->ndev)
+		return -ENODEV;
+
 	/* Allocate ring buffers  */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
@@ -1660,6 +1664,7 @@ static int ftgmac100_open(struct net_device *netdev)
 
 err_ncsi:
 	phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
 	napi_disable(&priv->napi);
 	netif_stop_queue(netdev);
 err_alloc:
@@ -1693,7 +1698,7 @@ static int ftgmac100_stop(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
+	if (priv->ndev)
 		ncsi_stop_dev(priv->ndev);
 
 	ftgmac100_stop_hw(priv);
@@ -2124,8 +2129,19 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	netdev = platform_get_drvdata(pdev);
 	priv = netdev_priv(netdev);
 
-	if (priv->ndev)
-		ncsi_unregister_dev(priv->ndev);
+	if (priv->use_ncsi) {
+		struct ncsi_dev *ndev;
+
+		rtnl_lock();
+		if (netif_running(netdev))
+			dev_close(netdev);
+		ndev = priv->ndev;
+		priv->ndev = NULL;
+		rtnl_unlock();
+
+		if (ndev)
+			ncsi_unregister_dev(ndev);
+	}
 	unregister_netdev(netdev);
 
 	/* There's a small chance the reset task will have been re-queued,
-- 
2.98.0.rc2.307.g244b56dba8-goog

