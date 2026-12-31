Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750582;
	b=Z9uz3VD2q6QPuv+/3Fk+XFcrBWpHYlbGsuAa23fT+aDc5ZYotA9IlaiiQgWMvsZljWo4
	 35vkg28qJSQth0Abq0xhdr9LKp79/YqdSwnXnA/gMNCNO9QMc4UXHoSkSK1P/t37zscBW
	 I7muPSOICCtri7vTZcjE4OyH5lBBzMFfstMXQw9qRzpocAZy6BUaJTY2iJvBnBBwGXXJ5
	 7RyIKL3hR/LI7klL3FyHkaj3DwnT7gAGzxwsaWJSmPFkbgdRstAACRBglEdjIxPnM3/5i
	 xwKRF/BD4xQJwHred/nS/klC2zvzRQnCoXHjs+rBsSJRAsJ95z0ldjPj4SsLXVwmWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
	b=xgET1WiFibkwxrERmowuQ4q7lt7DTrHyGAIdQUowHGaG2MP+7LI11C7zWth1rmAibx8M
	 pST+pLOZFABV2OedvkPdiDFYpYvXDmcMWF7CVJXE7I79uuHcUQeFpVaYGTKMkhVU87/AV
	 CA3x0/lI9F5ds+G7w4CnRrhCgt5SCh/tAOYXqFMfZ6IYfBySiCppYuSmKotbQtNFrblN6
	 CfY7hxcvi7HI0MjiSSTt7C9IAiQV8gK0LskArB66W3J3QrC8mtCswNIQk//WPN8U+AhqX
	 ymJvwdVMRNKaiYnuisKbpHpnzTuxdd1joNua5dcxlzxv1i1xpsUqWExVCDYtAznJ91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGZar9zJ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9314B606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9314B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGZar9zJ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so13258513eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750582; x=1799355382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
        b=uGZar9zJ8UjGhWnQMJeGNHaTObXLbQ49STxtc4F1U+I3abzFm40GSQOmpnr8NXU54r
         9CfJkyykT2EO+ttuzAr5ZcgmMOtnjwojJ43Z2DBi1Di+rXCoxVLBPAGHzN+RJhosXZTK
         b7xJRpApQIuxhA0tts0bJRER27QbzDyk9h+SDJLijT/Q3lkKgSVVi8bPTqZnmw+4SRA4
         Z/W5MvP///iuwJCWpEIVKPaI2FSPRXrTdBOFjHlZJJFE7sW8WIxPxM3KGjKsonfVyjzR
         6iXqvTSZ+pOFUvMDBmyV8fUELSRS48cxzc/P49T0/hzqn30pp5LQuPipK+ujCNH0PAXr
         P7Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750582; x=1799355382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGlw1+GRy/WaYiShMfbyX574c4Dq+QDt7bYQh+8Pf8w=;
        b=C7/xT/vsi/LnytGv39Z9AcRlZCUt+oirrqNfQ7rkZ+RQpLdw0wbC48ZFGhGELPjobI
         xB9usmCKupH5bvSrZHZrea0aoNURl8S9kjt9+wDzu9QOAg4sYK/tASRfXDBwlDprZ5xN
         Xt3q4k9UU9aGFsGRFOqj6GkoOX5bgSMBw4oi8VSJ2s7Go78D4TcqQ7yOHLzIN3U4p3Zk
         SEJMvwSQfIpIHBg5UICzimT7mBx4qI2UlD2sbyKW/2AxrMQKC3GpYXwLH+l2qjmwRkMS
         sADdkylLpJqkYa8pXhr3zL5UFV0XMrYZLvIhOuBm30WzlyYRs6D9Om2AgX6ZYhPpc9Ei
         majg==
X-Forwarded-Encrypted: i=1; AL+hErFnOn2ZQs/n2DeUeTXKrFhy9WsigD3/neYWcYm5ZEnHXSsbFtSPeynQlOwZHYsBKLw6m+wnnvTNAqOpnkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqI9+HZKxsfY3oOXbVKNhyheKS/PWc3zHi88CkzIaaWmPAS4ph
	JPConuilPoGj03scxfvuK99rVXcP7XeNYINc2WZQL/pCnF6vtchK+IrU
X-Gm-Gg: AZFdTZdZWuB1OGRxvTcjxGWbD1iSbzi0Ym6WyEPUB5Ueyas0KYFqNAl8bncYGoq5t8L
	JhpM0DeG+9CbK7OKP5o6suuV69jrdck2OgUGBa79SMrfXDZh5WIj7LCMNNwLXFF11HC9ufdVbJz
	tZnvIle8QIX0jOmg+pw6O1qYBrmO3gNsmS1IL5zg1S9dTTclFa6iJuKCiIfu/3x2ce5rnjwJz/1
	dKD3uFM3/HYYMn7iLrBgq+w6iUUrV3mYacDAgAtWY4NXniZVEXoPokmd6zBTgek1xdfb/JTUroj
	+7iGpxnHHkBH2jFMff1SaLq/MTQcApjsL2jzO7mbLVK3Wyp3YkFIfkzRpo5ZwNKHjYTCsQNB7fN
	M4avbTYrYDMKCena5V0azwovvca2mF4XUTV3GQR6cOM2iJdyxjsIgxpJVWdSTEKqkREahQ8dW7V
	MuKl0OhOBilu/8RWbkSDtlAn/uzHEgElj9M0y+PTCYxz4C/Us2YaOSBPvOXQ/yu8JSZjtz7d+OO
	CkBeJ27DNHDgIwmT2UvJSdY0Z6j4sHqKmEhTMISjMJNVEjXXlfpR6EjzL4ZhmtQJQ4Lk5EZVEoi
	eYUG8Hfgr1cgo/AmdSXozdGqtdeF7A==
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr43477499eec.17.1798750581894;
        Thu, 31 Dec 2026 12:56:21 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:16 -0800 (PST)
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
Subject: [PATCH net v9 15/15] net: au1000: reject frames larger than the TX bounce buffer
Date: Thu, 31 Dec 2026 12:55:19 -0800
Message-ID: <20261231205519.1376908-16-f.fainelli@gmail.com>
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

au1000_tx() copies skb->len bytes into a MAX_BUF_SIZE coherent buffer
without checking the length. The copy can corrupt neighboring DMA
buffers or run beyond the coherent allocation.

AF_PACKET with PACKET_VNET_HDR can deliver oversized frames through
both plain sendmsg() and PACKET_TX_RING. In packet_snd(), a nonzero
virtio GSO type bypasses the MTU checks, even when the supplied gso_size
is large enough that virtio_net_hdr_to_skb() leaves the skb non-GSO.
Genuine GSO packets can also reach the driver as oversized frames:
au1000 has no TSO, and software segmentation using a user-supplied
gso_size can produce segments larger than MAX_BUF_SIZE.

Drop oversized packets before touching the ring or copying any data,
and account them in tx_dropped. Use an IRQ-safe skb free for netpoll.

Identified by Sashiko AI review; implementation and validation assisted
by OpenAI Codex. An extracted-function harness passed ASan/UBSan checks
for 2049- and 4096-byte drops and a 2048-byte accepted frame, as well as
TX ring regression cases. MIPS driver compilation and checkpatch passed.
Sashiko AI review identified the additional sendmsg and GSO routes;
OpenAI Codex assisted source-path verification and message revision.
The complete AF_PACKET triggers and hardware operation were not tested.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 65d05d2c7b97..7949ba7b52d5 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1208,6 +1208,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	int i;
 	unsigned long flags;
 
+	if (unlikely(skb->len > MAX_BUF_SIZE)) {
+		dev->stats.tx_dropped++;
+		dev_kfree_skb_any(skb);
+		return NETDEV_TX_OK;
+	}
+
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
-- 
2.53.0

