Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961548;
	b=2SLEBdXeezSJFjM7DHtzWZvx9dNo5nNvBdaoF+9QFpSWUZK+QvS9P0kMZRVe0ZuTWVmS
	 N1fFmQQR0OCM/ZPkxDP1k8f8xFHpcb19zHxEIXJ+SE+nZ6iFd7FTzyD+dzXdcAuKeglSE
	 ru+y42LimFJhOXGOfRU32U7zzF8Cs9uKefPBT2pUtH5Aylfr9Hqsrl14jOKULlp0Ua9oo
	 P2owhiGdc4uQTFqHWUevlmPMf59/sYzjF7rwLfi7twz0FlAIptXXvD/jzpQe1HPIyWvRi
	 LruUkTO0He2eViD4cUNvg4Pz6vB/KJncW8ARjG5I8adBHZa3tLF3WEFlMIl0cmpFAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
	b=p1u+zCsA+oMeUhkuTFHgEj78sLQ5nlzbzvW71+i7i0VhJnRjS0+npw53zqX2+IiS7+MU
	 lM967tV/IiYP7uj4oUn1siDrLVWGdJsLD1SRfQbY9JIDK54c1nNxHptXj8JaDgMBWjKjg
	 PUfdrQLs5QX3LqSdNpb/dXV6oXhm+VWdGOj8YEzTnDOF3HW4kqHCzWQyNSHW/DwtvM9c3
	 +uppWe5bJxU0tCZGzK+3e0buhZ+sklGdfRQAnPQIlurK7BOmAlvlRGrUKywpzaMPh4Koh
	 1OtVGR4qYIGbVitAtx4zxKN3QzcihPmMqM6oNGCnTcDAVa/TiG69R74AUGZONMcTIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f15a3ytz;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F7E606A6A6
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F7E606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f15a3ytz
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b978so796366c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961547; x=1798566347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=f15a3ytzJsGEHp9fn7ax/a3PyJrE+dBvRGQI4OS7UQXZH18WIoMJdfrtXAMynR8rKf
         iUnl58HaVMQSD7I6CwU0aPOOkBH+HezT7n5I0a5yZYlUcF7d/NNUe0yyJFoe+sidhwJq
         EIiNhPtH064oVucoXoTiuT0JEFpm67f3c7sS4O4Y3YLi2vn42wizmNPEXDU12N4bHniC
         HOxMun9f8BUMRmkigSQuUB0iB2hF/LLSV2az0XoAE3NNDaXhDtNkKDbmluqDdTz3bvdV
         NqPH+rbzRt4QmdgfcRlQJRYSsGPFuS7UgSkZCPT8M4LE6GIOuA0CP99uNOGwrs6ZZ+jL
         fNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961547; x=1798566347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=mVXvzLWz2W4ZmyofPDMlXYIZ66sdu0F9NKlzumRyWH6rMjfz9G3gVHs+ElgEGu7FPt
         y9PmZBN1X8JCdlyFVo7JNl8ygyEI3eWJdVnCmeLKEg9tZOBT/vo75fZx0h8mlJEHGXEk
         0Wtx0KZiQk3AYDgdL7KeTRPzWoslPya6KYsegj5qZOnRgznYKSrRVp6ayZX5ApJRL+fX
         wt9fFDyNXVcmyjUPnsG3hA/DKx448Sbm/uTojV+87pJhs6K6oY3CLytAsZUC9ZMg7eMf
         b4bsyTFLHzZfpVLETUgQ/uNjF/AJrU0gErWz91T/dsAr8dp53J1ZWdHTUsOH/UIIAK26
         4MGg==
X-Forwarded-Encrypted: i=1; AL+hErG0EuB27EN2MXAoE3OGKHdg+XzOYg6eWlp4CuoKU1nhyNS5lM+rnLHcIngHN8VyDCX11wUOX3v0G1QIXi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqLTBxMt95hJJl/M3nzhwNBugHcHAKHQ96/WmKwsCH5yXzIz6a
	Ace2ghpQkoQzPVPO/Uhbc6h5TZAtRtLN0pZeJWthLgGE6+7uS1gHv6oE
X-Gm-Gg: AZFdTZd6eevdQU9wkL6cNKeVid5CUp/bICATt2+ZsxIzJlASzRBQLov8IBypIl5B6b2
	1NIzOWgYgaQMNul6gAkdwe9Kroj9+FJ2QuiKAbJuzCJnPjlNKTw5j3DamMxdvzZRwcypzOnJsJd
	cLMrCwk5w2cREkA/oi2JUH+jmUihKf/u7ccrSY+BELTuRG7BW5ROhOemqPCZpcJkX61kjkCylvB
	xiZNFb+MzRssMF6TXT1JaN47REMj99ktoJ8eYC4HCpWreXKfXLTH25bvvJWLh4F66zLElURJnh+
	JI0Dj0JgGvZek85z261HSQ4U+qhhACzCEonOmXlay9iQp2yL4gfuwSXGLZ6nQBg9y1rmEEQGMtB
	kJ846M78cnVjLEw9IzTdTsBrD41wXupdbKjCQywQDKqA7wH88jpXI4RA+6YrD9GI1QKjhhRB/Su
	YpvxAcBa9NUG92yFuQ4gdJUELQDtnJceAZeiA61E/7G/teGvWaIqajR1Wo/1HYmVZ11G0j9gDuf
	R+bX5tQq390dALbWEfhyiHo4H9qgEwV/xbbHzQ2O59gdblSmz1GwWBTxbeoOIUOJZW5nI3ztu0h
	KrybH7IG2NRtsJus551tZmAXRq3tgg==
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id a92af1059eb24-1c9b581540emr2618227c88.2.1797961546760;
        Tue, 22 Dec 2026 09:45:46 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:45 -0800 (PST)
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
Subject: [PATCH net v8 05/12] net: au1000: serialize TX completion with packet submission
Date: Tue, 22 Dec 2026 09:41:26 -0800
Message-ID: <20261222174133.2885567-6-f.fainelli@gmail.com>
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

