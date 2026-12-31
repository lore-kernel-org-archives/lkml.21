Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750545;
	b=CD0PY1GdqaJdc660KK5i8jlt5wU9Or5/6mAK4EohNBoA9vWGsJP0Atrwt6Up7iSOHpc4
	 HJOYCrpoKWRo6kEU3oqylotBSuyeKDuUSFeI/wF878VL86sQvtusUSqsI8YuQ1WfuaKh8
	 5xurtAw7fQ0l0dTHi01q+Du0YNslY9gJDewNpX7LMhowE331cOhRdDQl3U2gm7XZxSsuB
	 mAxPJ7Ikb0whnexmKHFds3dPbrYv+KMhBT4abGiStDpZSFElaTfMN3M9rYEJ3S9Z+VeWH
	 AyQQN94vENiuIRj7QgPlNBSi+YDSshJcdwSKh4vyiM7G4sfaptxktAeBuxaNuBZoGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
	b=e7V2klTkmAEnjirQvBhRor5LVjJsTpzidIdVchH9QQ2ntARiVb/CV5ae+NwlPAayeLbf
	 LXmlbxdLU4SUJeKSqv6FG473DBWqaVTLR6OTQanS35YHpSED/N8i/svr4f5Y+q28WFvOg
	 3fTgxymBaguWszNRqpDPAIk6VaXNZXIIOL+hRWaJBIpNbX0B8LBusLPcUnvXZLpunhZFC
	 TNPKp7ZWc6eZ9+Cp3ruQDGrmnNiPmWAD6NoX/MLbr22Vipq0rGdQmS7jX5WbePeeupslA
	 na/Rr4MQThvTGyVV721iScdE8x4/dwhBlsiUwiqCH49dZZHIqXtRjwbvw2QBj9WRJlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14D160A262D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14D160A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso15935416eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750544; x=1799355344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=ynYJG975nMCAEMlSiKydUZydQwxP59aZfGGKhzmnPLaIqtJmo2dOeFjbQBxypkFLYT
         66H4uLoWETihk6JIzTkm2i7bDC+Ggbkqp2olTrs4UCYuB23HWd8vLMko2bdcWHR7bi5H
         1vJ7IE4NrjuVLVuO6lSZWXwHgeLFCTRzC3IcyRLMdhgdI5qGQGJmwOMW5L9MlXSy57Xy
         kGIfQ4fj5br6dN+3mzXFMZo0/fv5X8SxXrsX27VBePGos4KWlpaP+MUmnUHkpGdxt2VJ
         ameeuEDgYFi/tntOpQUq1Ri3zfTfP0CqqRODCWq2BGlF3wycH3/yb85UXkDCkm5yUwJW
         6ItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750544; x=1799355344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=KS2jigvYQLXKTk1mFKy5BjFOYF98H689NchviPeznRdYcfii4y+za95wFBeJi2P4uU
         JqwLOAEUhhYAT0u1v6f0pcyaHCuThyV5fSeZyEh6hoYRfch6htwSFKmo02HDK/lvHPEy
         UkNjWmlggHA8Hx8t018V2yuqAHCU/3jOE6DNp7OGHpjCBpBT6wPfOZt2IhHE3ikPYchw
         u6wVrzx8X32MOiKp8gQYEC+modzA4g2Y+5YQEFvMV0RKiFirNN91LobysS+YSCmsXKaa
         JiXRoFDFIkpPOrF2D49fUVBhbbJvCkNH+qRBGvVr0VXgqEj5FPDvlFyOaCcgug0vQZ1t
         aCJw==
X-Forwarded-Encrypted: i=1; AL+hErHsG8Dua0yR8PeJklchrV8MDbR1iWNbUeNChVw3cJH642rn4rS0LsmUCaokIIcJvclPlElQTHiX4tILzgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHklHoCFgODs5caMkkQIcdopRpxQG01VyjX9LIbCovc/2MSR2e
	ZQEhsTdXY3vphb/n33sMv2Qmn46SXmDNw5aa2iz27Zm0AZWwSkeh5B25
X-Gm-Gg: AZFdTZfFHxBhlaErHQnfX+19pKcMHezYreQ1v7TOdBkSuDxWiFX85Od3OgQ3M8Z6yMs
	RRFeg3KJwj/oiN39R/JuWCnd/3QoGDzEmOImSV9ZCMPg3ZSAgTgPerH2iHc95ahhRiEIo9Zhmz2
	Q14EOkKR3Xp61qKRnkisevGJ/b0v2bAKwTj1K0cf4lYN8KHZ9ve/YT+EX3wsyjYm2ph2eqfmvvM
	hyE0ZK5VDG8gigdNMa7UESJ5XKYxHnyNxqVLMPXMULW45kSkR9Q+zau2COfmTMw5JgcXs82VisT
	onMCoW+xNCcJk7Ge9zqiGGXTqloxbOtvzQZ1a1Saob05Y7J3fCdAOu7lV1UFuHH/ysTtN3cCD2d
	Y/ezDWOTYUu7TxK7gcwFcDLpdEM+DdgTpAhfKtxfcbabPGhYQonFZo7chY1MxFizYOq8wTrpYSH
	mg0otB5CkPBkzJ5wjKysBKgVI7qOmKbxy6r4qt5TfM5k5iFhH006SUpFFj6BVz1fYDRO37USnV/
	v9LujkLJYpTGtBgWLCMtqTaSSO0MJ/8kIFv508KDv9IFJZWtxMf1zjV0Phd7P3iKen6vV60u6ZC
	Ezq+QxUlDOjC0oMwYzxBIjlvxOEoT44=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr42317298eec.0.1798750543843;
        Thu, 31 Dec 2026 12:55:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:42 -0800 (PST)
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
Subject: [PATCH net v9 06/15] net: au1000: serialize TX completion with packet submission
Date: Thu, 31 Dec 2026 12:55:10 -0800
Message-ID: <20261231205519.1376908-7-f.fainelli@gmail.com>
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

Sashiko AI review flagged packet copying under the device lock in an
earlier implementation. OpenAI Codex assisted with the lock scope and
validation.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 85aea837c5ce..286be05220f2 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -876,7 +876,9 @@ static void au1000_tx_ack(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct tx_dma *ptxd;
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_tail];
 
 	while (ptxd->buff_stat & TX_T_DONE) {
@@ -893,6 +895,8 @@ static void au1000_tx_ack(struct net_device *dev)
 			netif_wake_queue(dev);
 		}
 	}
+
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 /*
@@ -963,21 +967,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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
@@ -986,22 +996,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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

