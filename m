Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307510;
	b=oJcJVL4GE4BcpeO+0WAZQe+Z326MBc9uq83pqg25DOE3ijsxhQYiAbyzYMKwxAm+PB/U
	 1+QIaYZ6JX+aOZR977qHh9Z6tPsUBllbybrR/jr6KquC7RxQvtOxHxRPjMq6qfN+jPeGE
	 vOtl2lFwJ9YeiYwqH4vbqD6R6z6DZFVisjhg1vbSvspfmS/rHQe99eHWTR46EhcgAx2iE
	 UOuaJHxENpicMnio3nre8jKabxDaa+DsAg136C16gebfuMYPM3KvHu6FfvPAX1TrOoCZD
	 n3zc5SqIeX/ZpsxV22n7Q4i07HLcrXbJQFVb6QEV5d3eUkYjzV3w9MCsSF7kaThMlTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
	b=ZlbTZrMmVudPvIgK6DFu6J3MNACGM3UADUV922S/+1bjyeFM2sCFjpPmimCDmkvZeRvd
	 MTXilxZQmSvbNogK8VRpLt+r96faXOdRPdWn8j0nas5L7t1znDlwf+u9E+8hM/ZrUrYmz
	 gyXM/kD1HsnCmNMBmyyh4xDtk8Q6PD8CiY0rIoUcFiyXrJAsQPGPjqMOsAmDW4bN67wEu
	 6EP5CWzeP+GR16dPwPLSPJual0fvcnttT2h1K6mFb/wsm2p8o3RjUvyiIATCDsDMQ33Rq
	 91YW+ojNlLwM0LGwrFOPBZIwHtDu2uAD+5HUqSyrFZcus5evQT/c14rKjz6oTUqow4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih16gXGS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0634D60A260E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0634D60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih16gXGS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso534754eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307509; x=1797912309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=Ih16gXGSIPm/QkAIdeOnUT7ndXGcKHvCtkmK53XYp77YEhLkwDSzt55Kk7PyDUM1EL
         DJHkTRHy58S0zsSXLydijCpUUZuaeigWP75A8fDG9xLDd5nQzBXq6E8xzTQfQ9VOMTl3
         mcvvdbHRzkEQx/1OE16UIWfrhMCMfn50T/x4Tv+QM9+VTFXJJCbp8XxPFLe6EyAxcAH2
         Hn3uruifMdbuzXHdBNbqqOtSiISBeqHa/VRDjXs8E96uqLe6zXy/5+ZioOVAqkyVOSFF
         F78UbwLL0RzmBdgvRxBFEBH/fVpD7/MZjOjz2oOTjyyfEDoswl21UdkOvA0vwUBQpmtf
         KnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307509; x=1797912309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=h1S6WpZ9dWOfRP6OIvUNmJnZdr9sTPIBGxXzF0E6sa7WO4wAO+3NHlVKrcm8I37VUZ
         P5NpX2iGULondigKS82MV5exoLa2WzqcA8eqAzFGX5eZxMChL9AdxcrOJICwkM0Y+hG+
         TaZtunDhTLdBSAni9wdX61gyhJnM3i1Z8fyWpcoDYgGpxYmHAaNX3n+Jpr407iaiOlgR
         KC2GSFa3rXhFY/mVVOXzyqDEeuBrGpmys68TGvaaXl+slyZ7QfdTix4/mlfA8577soVJ
         uhPwEmR+X0jKqqPVPtsErDqQchm7tI7us4W36t5nOUQ7tiYNoM19yt1jL0q3ab22iIBp
         kfpQ==
X-Forwarded-Encrypted: i=1; AL+hErGzGzYVF7tsrPd4oBFcCJ5lunvmKOahDTb2cAREDbBTvGge4DcCicp+eIlXNHY5Hb3BtIEuYXXlHQoRKbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKIqE+/Sq1mXpX71sraLWYd3riYefCPJtnXVvowQJ9bIeCKwHc
	q4fDo1W/qo9u3sAcBzOkWfZt0GVCjuHx1mWnFVBXIA13XlECtO9GjhdP
X-Gm-Gg: AZFdTZd6bV/Y0ffz1SCsSREvlFCuQlzts2oWQO658jw0xCnRB/kBC1WQ+FH8Kl3chbu
	sftwQm9hCYmNYZEEyyEoGSYjvyVckuWdOIkeNV/X0TBN3j/OkukkhUSHiWLAFN/qJLYLLmsJoez
	njvocXsFh7N8j2re1gg5NDoYhQ38DwFE7yX1G6NmznWXi7E3ggtvzfJYkGqE9HB1JDWyA63ZO5Q
	9dTRafIxLFJwX8W5Ayo0WJZf22kzdUsFEFaoq9yqC0kabq2oerqNOGtfD+vXj46aYp8cD6kwyom
	Dlmt45kvAGbkO7ERIqoiFcjjEIjVROM1RjEovEEjMBHvNg3DpEpkr4NJICG4I3WXXJ/ejrixHgB
	PNdwEU/ZBQ26nYfYDO1DaR8UjreiAhuwJhAdInZ4edDBZBuWwnpyKswYdVyKrOTPc7AHtOBYk6O
	wyCucsVRXSqqI78LMuB0zheygExB2w7mdgIdzpwZpVV3mzL7LTEOwSnr6LFdEknUHlQtN2viHKc
	JDTlTmth+uSRGNGr/+IN0RMIyz6fYwB7axE03l1G7kzPl2cNyVYa6cH9Ef7qnifVcvnQVjW1Ar1
	q+D9bZys
X-Received: by 2002:a05:7300:6404:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38a40bb3c7bmr1137360eec.31.1797307508936;
        Mon, 14 Dec 2026 20:05:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:07 -0800 (PST)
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
Subject: [PATCH net v7 05/10] net: au1000: serialize TX completion with packet submission
Date: Mon, 14 Dec 2026 20:04:50 -0800
Message-ID: <20261215040455.33732-6-f.fainelli@gmail.com>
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

TX completion runs in hard IRQ context while ndo_start_xmit updates the
same descriptors and ring state without locking. An interrupt between
netif_stop_queue() and setting tx_full can miss the wakeup and leave the
queue stopped until the watchdog runs. Use the existing IRQ-safe device
lock in both paths to serialize reclamation and queue state changes.
Keep the packet copy and padding outside this lock so uncached DMA
buffer writes do not extend the IRQ-disabled critical section.

When submission reclaims a completed descriptor at tx_head, advance
tx_tail and clear TX_T_DONE before dropping the lock so the interrupt
handler cannot reclaim it twice. The TX queue lock reserves the idle
descriptor while its buffer is filled; completion stops at a descriptor
without TX_T_DONE and never accesses its payload. Reacquire the device
lock to publish the length, DMA ownership and tx_head together. Consume
the copied skb after releasing the lock with dev_consume_skb_any(),
which also handles netpoll entry with hardware interrupts disabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 1935b1d4b173..60631f0dce18 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -872,7 +872,9 @@ static void au1000_tx_ack(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct tx_dma *ptxd;
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_tail];
 
 	while (ptxd->buff_stat & TX_T_DONE) {
@@ -889,6 +891,8 @@ static void au1000_tx_ack(struct net_device *dev)
 			netif_wake_queue(dev);
 		}
 	}
+
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 /*
@@ -972,21 +976,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	u32 buff_stat;
 	struct db_dest *pDB;
 	int i;
+	unsigned long flags;
 
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_head];
 	buff_stat = ptxd->buff_stat;
 	if (buff_stat & TX_DMA_ENABLE) {
 		/* We've wrapped around and the transmitter is still busy */
 		netif_stop_queue(dev);
 		aup->tx_full = 1;
+		spin_unlock_irqrestore(&aup->lock, flags);
 		return NETDEV_TX_BUSY;
 	} else if (buff_stat & TX_T_DONE) {
 		au1000_update_tx_stats(dev, ptxd->status);
+		ptxd->buff_stat = buff_stat & ~TX_T_DONE;
 		ptxd->len = 0;
+		wmb(); /* drain writebuffer */
+		aup->tx_tail = (aup->tx_tail + 1) & (NUM_TX_DMA - 1);
 	}
 
 	if (aup->tx_full) {
@@ -995,22 +1005,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	}
 
 	pDB = aup->tx_db_inuse[aup->tx_head];
+	/* The TX queue lock reserves this idle descriptor until submission. */
+	spin_unlock_irqrestore(&aup->lock, flags);
+
 	skb_copy_from_linear_data(skb, (void *)pDB->vaddr, skb->len);
 	if (skb->len < ETH_ZLEN) {
 		for (i = skb->len; i < ETH_ZLEN; i++)
 			((char *)pDB->vaddr)[i] = 0;
+	}
 
-		ptxd->len = ETH_ZLEN;
-	} else
-		ptxd->len = skb->len;
+	spin_lock_irqsave(&aup->lock, flags);
+	ptxd->len = max_t(unsigned int, skb->len, ETH_ZLEN);
 
 	ps->tx_packets++;
 	ps->tx_bytes += ptxd->len;
 
 	ptxd->buff_stat = lower_32_bits(pDB->dma_addr) | TX_DMA_ENABLE;
 	wmb(); /* drain writebuffer */
-	dev_kfree_skb(skb);
 	aup->tx_head = (aup->tx_head + 1) & (NUM_TX_DMA - 1);
+	spin_unlock_irqrestore(&aup->lock, flags);
+	dev_consume_skb_any(skb);
 	return NETDEV_TX_OK;
 }
 
-- 
2.53.0

