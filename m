Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251814;
	b=K7zLoBCnUNnStibiMkCoDG217JO3uwaWkbDqYHcezxyjW+TphHczfyuUJ8Jah2VpREhi
	 938dqzcENI1TYC9sQZy9+/I310MseAvMwTO7Emdsf57JmwguEag9RR7BZjzW288qPdny2
	 wphQrjj9hdLMCGG0WVqlJeZ5h3QjMOQKVoDFGNiDts6ForlYhagiyn3o7ooyyiw7gkRtp
	 40RCW8plX9De5UC3M3pxjmq6Sl1dhq+wuN9hVeAwy3oQPBFK0P2h+GtkfUvLqsRf7nrVE
	 o+nkSLUe0mRuLGYuFvmMkXVZpgZt5AaU1qPpoUHRrBM73w+gGYKGcp0hYwBuj2YDiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=if5KgYGMhjSkq8DCx6T7qVACcoeDYU71I/R7eYUqLsM=;
	b=lTmKKL9oAZQ4osaeh3aXK1QPgfVmIPg9rx4woeE7kPFiWtMI8P+qBsqIcAuDaBs/+aCb
	 YSatHcy26+DGVK0exfF2+RWpyoMwe7FGA8JmWxLo5c8fHriLqtWO+4LpsRIgF2jJ+mN61
	 jq/CWnSlMxXBWSBQG6ZyIF7fwHY//hgSBTwWdoqg6e4l8OQb6PYIr11tVxYWNitoaRG9A
	 mfWNXjX3k3c23ylCsV33MtnwGrx1wek4qSJNTC+Fm6ymDpxr/3/Ff1ls0aWOkaoNlc+wC
	 QjU/QbHHL7szxk1KYSnilzqGkDXyytfHeLu/BFynjQ3Pk4eu6M7aVic7uk5N6Epwajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjVYLMkI;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0BC60A260A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0BC60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjVYLMkI
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b563e32936so9308414c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251813; x=1796856613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=if5KgYGMhjSkq8DCx6T7qVACcoeDYU71I/R7eYUqLsM=;
        b=yjVYLMkI5mhrDB4IFQ+8yE131YgOyiYjL1+q7CSHiLa+lbDngUynKutFV1ItSdJgMo
         BwwzX4GCRDkJoS2F6ANPDb44ucovZHwszF8MrOefMEKaGzKpebOVXYCeFSEmheoEVdVK
         nT0PIVNJGLYqmDI0YxGGLzG58gpP6gq4CKbBG1o/qLXE82W5HELX0pLNdpV/oyjbGW58
         An00XwOZsAtbI6WvX9o3EdBKXhd69/qItb7/0zcv0qev97dX9TN3kl6KYIjHjBI5+4bK
         4htchUOYnUacqV6VSkxtBcQ62aDqchTJ9nvI0JeDPbNHgDI+UiPBhIWPGrG6gXMcqGop
         zuFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251813; x=1796856613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=if5KgYGMhjSkq8DCx6T7qVACcoeDYU71I/R7eYUqLsM=;
        b=m5baiZa3e4f5C+rLJR+LSUhgnIxGaw6Oa1Rl8qNgUX1dDpGUC2bz/UXEc99CiQNc1V
         A5Xoi0c5didK/mNNelbJBtDlgC9QVsrKWokQpXU+I03cRVzAt+fGe2xdO76h0n4Lpd6K
         xDI25gs4hCd7ZGIUZXii+Q6M/znp4pOLyUQUmH+8PTwkBhqda/v0PdCEyd2zqITAMHbs
         7ZRCdwESE+THgKZu49mi8CMPcCPKqnCJZr0jmLmY7KtQdGk+Zg1gPq6CMRRw4wG8gBvs
         99ohi3nT2ITagqMzMbCAUVwPhORSURxQVph1ENRq1e2Q5bNvTa3rvzk8QLLsXmazW0PR
         TvpA==
X-Forwarded-Encrypted: i=1; AL+hErFpvWuhNCRrXXlNqsXFYgJsDeITlLio+ph47wTSuRnuW/0EesAD3gCQMkdT/Gx6QAi/Ky/FOpSaq0NIMmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hD4NRQfMkUOAUgVI63oD7zcQyzYGzGc5H1FsXYJIB7MdWhkCo
	h4xONTj3Me9Ud9UgWkBPJSUS+iMf6UVOzozg4z0KJEnTXBLAKJ1aYlHf
X-Gm-Gg: AZFdTZfMK0yFdTCudb+OXsl9K3QMTiJhLmxEZ/0bBHf+u1CZJI3lPqOpQIdkTQRWChs
	4NiZOQCkqlSr/9QUCNRIJe1yfAXIjRRy9uY7gk1xTTzGYTlGwj+e3P1+RPU3Gmn7a/wSKI/gM3+
	pG+Qy0vo8xiUHArbcObkQIZp/p0glJ2HZ4Nz3aB2sNYCnDUj3peFtIEMU11pLV369Yqd9Nf8nld
	FCHX1l1AvvER0iJeailLCVQMnT4FAcxYbq6IHm1DgbZjEdtKbagXy/+LAFVXZsBIR3PpDOJ2mwb
	MZ4P+1YyXVyNLuoj9LePy8AvzemwulgZVSYlJkIrFxTtWgjiTbnyqtDFeHZXcjxm28YorSFvbo1
	NG53PCXqcHDRyfwX4m1ZT9fU3e+caHqwLzA9pLhI8Q2/0C6PrFRWmXOg2vIV/0QuerrcT9zJqUV
	56YZRuCEaT3wuhOf6SgsojGV2DoePVoiqgT5Xda1fCkeZSz5KVriEEAiso+cfmbjXfb+qaOuI2u
	jfKGD1uVNquLK/2TT2pNzXLFFgpMjD4miAVRqGvXPZ0bxt8Ost+UMhzkQF9X2Hbzf7TC/FrXYPt
	shQcsXKIuCNJjHZBAMqbw+F4oXwM
X-Received: by 2002:a05:7022:b0c8:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b5569225afmr37501849c88.34.1796251812993;
        Wed, 02 Dec 2026 14:50:12 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:12 -0800 (PST)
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
Subject: [PATCH net v5 05/10] net: au1000: serialize TX completion with packet submission
Date: Wed,  2 Dec 2026 14:49:52 -0800
Message-ID: <20261202224957.3043478-6-f.fainelli@gmail.com>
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

Sashiko AI review identified the IRQ-off copy window; OpenAI Codex
assisted the lock-scope change and validation. An extracted-function
harness exercised 432 ring, copy, padding, IRQ-state and completion
interleavings under ASan/UBSan, plus busy and oversized-packet paths.
The baseline failed the unlocked-copy assertion, and omitting the
TX_T_DONE clear reproduced double reclamation in the harness.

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

