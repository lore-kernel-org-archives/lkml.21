Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663719;
	b=dW4iIkwdjISscWIcCa33ps2elHX12uBkrwGYFIApPUPQ5nm8ZbUDli9QTugUAf4A8SuJ
	 Onuelu6Jme73j5flrFRqasD25y0VveO4pWUnjkTI0K/eOlH34Fq5MSjmsnq7ZZQgVBMTU
	 tl6n8PBXL2owT6l5FDKZFgGsuilcqQuVwshD6U9QVbPycz3kWiLhhqwJ1r5bBG27eWshG
	 xNwzC7ZgreTWZwtWUH/Q11jYQivLxDPR2s4TVVey4LUBjBGyVe+W9DuuPdwryayNNJSBG
	 gT8+peSS7Utk7su9VCUZEELAlzlBGjRcirpVsBGYMNwC8Eas6vccFlj8kqYr9iLZ8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
	b=t2/uCz1JftP5I7Z2ytx43RZC8xJjiH5UhPoIGvHUHsM8qTBh0nG5r1FF98XffB56WQH1
	 AIvwenLp2NNQcMOjsGGLfo5hFGJH94g5X2hAVT9OgWoI4OaRhwBbgkY/AB4HELTzcB2c/
	 oT0rdTX7gGjGXoepp/8DgUUwtI6683BXd4fSfAEVVdnxvgAg3zW+PjpREAYufbY2Uuvwr
	 4v6nVjCDFfAJ2rzC/ucFgiMfPEBGkzsqkfJOeGB7A3ON0iaSIfVzjvRdl6rKf6mtVgJ1P
	 AH6WBj1QaYkFYE6NRblMTDOIxrP/CP1yyI4bcUBexyjgt2/zTVewDgd2XIDG9xxwZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MqfEv1Yg;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E485960A383B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E485960A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MqfEv1Yg
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so21305705ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663718; x=1798268518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=MqfEv1Yg24rCicUAPOToteW1RU2V6hRUhm/1psfuPaIkDxw/1XysfzamdBH6eWBvwN
         6V8mrAjpbPx4bljcDEuXNhHmHxJLeIgInWHIK7VLKMmJulZHZMgzvLEY/EhFJEcQ6fun
         l+Lp+jFtAuJsVY+I1dwe8Cy9CINI0ndMsdUpQ3rivy8kjeYF0AwTVbI5OsQ80X6rT3X7
         BYyY1UodqjYzsZ6NLhS2b/gSC+c8jbRj1lOGHCVH5B7fCNaHVaFj7ecG6s5JE8flcKUD
         HWIkQ4lneYJMFnxI6VWGfRqOZ6LeYf+0k5baDNVnMQXqX1lyNvrTH16/NfzMsxxDi3f/
         h0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663718; x=1798268518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z345vo7RmUTzfhHha82bgUqYxiqlp90K0Qqc2tj3fiM=;
        b=lB17yBS59zXkqY7+zWu9hcplhelGqZ3v6ky5eaqYi/Lh9qD77R7Pu2VoUJfbGLZmqi
         JnrOi7MNBcxiYrZ/K0JV0AcJ9EpzcXFmVlonCuMfWxQfSkRgCv0+Bbki123noRHwQ8tW
         VDK7TTrDkN0joKUH1/LAiGVm5o/aYDNKHCDXs/tgF2WoBWUbrIZjR6euuc3TxTSM5TrY
         VYMW1nf44MIBPYIvGaqApnXJt20I6SxYpnlBtV1I/Rs9UdsXGfQoxU7RhvxhuU0ILcSm
         ObFBZaSXMzV+2lvZtNDJV7StaISkb3mc7RZ8A8xxNp0NLYDs46/n0t5a468YB+5K4uUu
         BfLA==
X-Forwarded-Encrypted: i=1; AL+hErFKNf/Cb3R+SzY5uRysu+/KZGkJoIDsPniFhpLlUatx/hTvffQX84V8mjK3zmij9XxyLInyc4EfMQT3P5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqpClfLLaP7Ms/cOzdIxph3GQ2vHRzRMX+2VrS1j514BlR/57O
	5xfKTAgdSSEUM1MJV7pLhsJvGaPXXw1HT2Ae2TYn1gdHnYzlfyD3tf8lIJKK1omsP2o=
X-Gm-Gg: AZFdTZeKGpoEEmByZ8ix29DaO8p20kY+j3HQOj3A4/kpzzbGE+wAWzvR0zoU0QyaQ1O
	95UZhf3UTb0o26Yx3HqcE93iXLsJ7dzLQw2iA1YUkBOT27Nca8b5vLzSld0jh3HENeLIXRbodb/
	+Jr0IedhSLpVwmAxgqISSQBlNjeLRXJxr1ZEHYG8Ym+eEvpIGwJiouzdizRW4KPL1prQKPiFTvC
	zIuo/SuSmpyH6yfWQt2OTyRm3F6HfqWNj/gvkQrdG7YNKIXeHxbg+PSNUcUsF4DuGtI8ARD2O9D
	elkel7+0DfwpEsvWbSRnx1YgXjO0u/WUDss/hUBcsSRnfbckYSKBNna5saY3cpmahHrBYocL92y
	NkO5o/3+amZ1e+m3q/JKuXhG8wfyuU7ogPLXRS1NQBVEHg5epGhtwkiFB+BL7tNvrDwOuGSf6Ho
	0gekPtSTNeueWuI2Xpv/evAwBtaxMqp0K+EOTHbpRbfigoyB58D7OFvjqmcHN7AJkCRyrwAHihu
	6W08K+1c77QO98BB/bljFfuze2lzcvpZHCSXb4F8Oqb433aKpVGGEDeFwpQbx3nM/K1NUmuhULH
	apsnTHLXDP9uKCZqpTitpAfioM9N4aptw++kTb0RcjZ3/9yVNMwhcQ7zzcPfmxCGZFiw3zaWLpe
	Snyu8bpscNQaugoYfjwYM/X+X8P88IJa2Dbw=
X-Received: by 2002:a17:903:1b67:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f58cb3316emr7922455ad.8.1797663717978;
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:57 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 09/13] net: ftgmac100: Serialize reset against interrupts and NAPI
Date: Sat, 19 Dec 2026 07:01:43 +0000
Message-ID: <20261219070147.2228631-10-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_reset() did not disable the IRQ line or mask IER after
napi_disable(). An in-flight hardirq or a concurrent ftgmac100_poll()
finishing napi_complete() could access MAC registers or re-enable IER
while the MAC was stopped, held in SCU reset, or tearing down rings.
Likewise, ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind
disabled NAPI or stopped the TX queue in the wrong order, did not drain
in-flight MAC DMA before freeing buffers and rings, and err_alloc freed
DMA buffers before free_irq().

Quiesce hardirqs, NAPI, TX, and MAC DMA in strict order without adding
hot-path locks:
- In ftgmac100_reset(), call disable_irq() before napi_disable(),
  synchronize_net() (to drain any exiting ftgmac100_poll() tail after
  napi_complete_done() clears NAPI_STATE_SCHED), and netif_tx_disable(),
  then mask and flush IER and clear priv->need_mac_restart before
  stopping hardware, re-enabling the IRQ after ftgmac100_init_all().
- In ftgmac100_stop() and ftgmac100_open()'s err_ncsi unwind, call
  free_irq(), napi_disable(), netif_napi_del() (invoking
  synchronize_net()), and netif_tx_disable() in order, clear
  priv->need_mac_restart, mask and flush IER, flush MACCR in
  ftgmac100_stop_hw() and issue ftgmac100_reset_mac(priv, 0) (restoring
  a non-random MAC address under mdio_lock) to halt DMA before freeing
  buffers and rings, and clear carrier on err_ncsi.
- In ftgmac100_poll(), use napi_complete_done() before re-enabling IER.
- Drop the redundant unlocked IER writes in ftgmac100_adjust_link(),
  ftgmac100_tx_timeout(), and ftgmac100_open()'s err_hw unwind, and
  free the IRQ before buffers in err_alloc.

Fixes: 855944ce1cc4 ("ftgmac100: Add a reset task and use it for link changes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 79 +++++++++++++++++-------
 1 file changed, 55 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..8922dda169a25 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -389,6 +389,7 @@ static void ftgmac100_start_hw(struct ftgmac100 *priv)
 static void ftgmac100_stop_hw(struct ftgmac100 *priv)
 {
 	iowrite32(0, priv->base + FTGMAC100_OFFSET_MACCR);
+	ioread32(priv->base + FTGMAC100_OFFSET_MACCR);
 }
 
 static void ftgmac100_calc_mc_hash(struct ftgmac100 *priv)
@@ -1365,11 +1366,10 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 			return budget;
 
 		/* deschedule NAPI */
-		napi_complete(napi);
-
-		/* enable all interrupts */
-		iowrite32(FTGMAC100_INT_ALL,
-			  priv->base + FTGMAC100_OFFSET_IER);
+		if (napi_complete_done(napi, work_done))
+			/* enable all interrupts */
+			iowrite32(FTGMAC100_INT_ALL,
+				  priv->base + FTGMAC100_OFFSET_IER);
 	}
 
 	return work_done;
@@ -1421,11 +1421,18 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 	if (!netif_running(netdev))
 		goto bail;
 
-	/* Stop the network stack */
+	/* Quiesce hardirqs first, then NAPI and TX */
+	disable_irq(netdev->irq);
 	netif_trans_update(netdev);
 	napi_disable(&priv->napi);
+	synchronize_net();
 	netif_tx_disable(netdev);
 
+	/* Mask and flush IER and clear any latched restart */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	priv->need_mac_restart = false;
+
 	/* Stop and reset the MAC */
 	ftgmac100_stop_hw(priv);
 	err = ftgmac100_reset_and_config_mac(priv);
@@ -1439,6 +1446,7 @@ static void ftgmac100_reset(struct ftgmac100 *priv)
 
 	/* Setup everything again and restart chip */
 	ftgmac100_init_all(priv, true);
+	enable_irq(netdev->irq);
 
 	netdev_dbg(netdev, "Reset done !\n");
 bail:
@@ -1502,9 +1510,6 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 	if (!new_speed)
 		return;
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Release phy lock to allow ftgmac100_reset to acquire it, keeping lock
 	 * order consistent to prevent dead lock.
 	 */
@@ -1647,16 +1652,34 @@ static int ftgmac100_open(struct net_device *netdev)
 	return 0;
 
 err_ncsi:
-	phy_stop(netdev->phydev);
+	if (netdev->phydev)
+		phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
-	netif_stop_queue(netdev);
-err_alloc:
+	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
 	ftgmac100_free_buffers(priv);
+	ftgmac100_free_rings(priv);
+	return err;
+
+err_alloc:
 	free_irq(netdev->irq, netdev);
+	ftgmac100_free_buffers(priv);
 err_irq:
 	netif_napi_del(&priv->napi);
 err_hw:
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
 	ftgmac100_free_rings(priv);
 	return err;
 }
@@ -1673,19 +1696,30 @@ static int ftgmac100_stop(struct net_device *netdev)
 	 * anything special to do.
 	 */
 
-	/* disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
-	netif_stop_queue(netdev);
+	free_irq(netdev->irq, netdev);
 	napi_disable(&priv->napi);
 	netif_napi_del(&priv->napi);
+	netif_tx_disable(netdev);
+	priv->need_mac_restart = false;
+
+	/* disable and flush all interrupts before stopping MAC */
+	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
+	ioread32(priv->base + FTGMAC100_OFFSET_IER);
+	if (priv->mii_bus)
+		mutex_lock(&priv->mii_bus->mdio_lock);
+	ftgmac100_stop_hw(priv);
+	ftgmac100_reset_mac(priv, 0);
+	if (netdev->addr_assign_type != NET_ADDR_RANDOM)
+		ftgmac100_write_mac_addr(priv, netdev->dev_addr);
+	if (priv->mii_bus)
+		mutex_unlock(&priv->mii_bus->mdio_lock);
+
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
+	if (priv->use_ncsi) {
+		netif_carrier_off(netdev);
 		ncsi_stop_dev(priv->ndev);
-
-	ftgmac100_stop_hw(priv);
-	free_irq(netdev->irq, netdev);
+	}
 	ftgmac100_free_buffers(priv);
 	ftgmac100_free_rings(priv);
 
@@ -1696,9 +1730,6 @@ static void ftgmac100_tx_timeout(struct net_device *netdev, unsigned int txqueue
 {
 	struct ftgmac100 *priv = netdev_priv(netdev);
 
-	/* Disable all interrupts */
-	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
-
 	/* Do the reset outside of interrupt context */
 	schedule_work(&priv->reset_task);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

