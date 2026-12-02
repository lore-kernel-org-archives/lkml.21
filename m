Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251824;
	b=nIr0MIab91f0gZZgFTooUTLpopapfLL2KiL51FKxOLa/JA0tiAVFyjjNtWokU6wI6NrC
	 eApJ/7Plh+GPfe/HCHn16w8LTpaI2jwiwXoXsFFZ+ODr5Sdh4aIP2mDXuELFGgqKsQRyQ
	 sPogRt/ztvALlpVxOnvvVh4tQ5GGZUe2CbaXd9OGKtTozgwGipPDsa/V+e/bSMCcdSHSN
	 wYmi6bpyMOyQF7y/kAhFe+GIvjk8emOOfCSF3ItvvvMnrCW0dUpIByN6/uxjaL6vWXytE
	 dxKaa61w9pUL63xwP2gpLnPmNJH49in1tlvf+uxeM6zUJASglC43YOZR10c8n+HXQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qJthQ+m5bhHpn00VKmp6Rp9mUjvxiqW3g+n9rTwQvH4=;
	b=WE5q0kM6lqgay9EBDwKqptJa1b+2hCLm6MfMts0RvlMGQT49bxddP48SoWsymdGy4whC
	 OycBhcdenhb1+jmwhathgtjOlJK+JaTqro+MlCA5iRQvbPgL7xOgpn8vh222gMK0NhxoJ
	 BbI0oeulscY/NjwzxK25uz4EizHB5W2wjwVPqDtwKs7znd/mIfT4HKEYE/lGrylReGUeK
	 M0xEBtWPLEegPVtNZkKMfX6iNMkEx/mUG7cEtVLAnsP5fHW58bczegNJXtsOj3JwTjOYY
	 wxBGQojHZfNbkB9Xe5ATbhavl2Ho+PIO2hpUOZV20W2nE29cgB7N64nEv72uYZhEpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnXbgJMN;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10859606A6BC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10859606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnXbgJMN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3439772c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251822; x=1796856622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJthQ+m5bhHpn00VKmp6Rp9mUjvxiqW3g+n9rTwQvH4=;
        b=BnXbgJMNPsLVeGk4MgyLGKuR0bsYWZDm7Rx9AxMAXC3z/shlvqJ4EoI266QuBHD4cn
         5yJnBvk0/+WLaEKBh9KkB0q5N4FCnwaYxb9gPAIB42LeK1CNAvpqP/8emIbXvsrIefuz
         yF2T9t77TtQnbihjj08SQsSR7feD6rZfA3ClZGsoDd7O1ntX7To1OfnUEF5ZyUQl5oZ8
         Raoczwnx8oL27wCZ/c/eXNRLQMjiOS09D140gFvujLGwG5nGQf2Z8gLBgesmsyl6ovIa
         RBE0M5qwpBjdmOAYr+O6dpasi7FCuW13uaI/oACZa42v5AewNj/k5ALNBTsh6Vi3ZD9q
         ysOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251822; x=1796856622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJthQ+m5bhHpn00VKmp6Rp9mUjvxiqW3g+n9rTwQvH4=;
        b=RIq59W8rYRisx808n9mZuXxC5jovdiCN/5pyk4XKK8txYTgh8SvQK6FQmV41O5hWzY
         lzB+N7ZaErCdg5tjsS0fpyXhcj8nOK264vD1v9T14I5x5m921w/RnAV7DCFIw35rqyLY
         SsJuGHX2oWNFiThLOigMjAdlzMb6pkGZgeNNNBJpEEvZKc5edF8ZEJ2P9j0aEUzKd/y9
         QTH46SOx4sYuomipyqcI3AMAryB2i52Bc3h28fnZwtSgtmVKHOQHurR1N+91DQLhVpX0
         hZErMq6VP3TWks5bWh5K8Z+XrkZCTbQtQPUnfyj4vVjOnr4X2KP+4PvQ1DDDJJp8JWOR
         CZyw==
X-Forwarded-Encrypted: i=1; AL+hErF20xwP5hPj0ihHd1MmHLjS3z6p0kDzuj0t5zcgVjsyeD/qkb7ckZuLpP5Q9Hz5UN5MLxucM4qdQukkF4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fkSEGm64qDudMrrorzYoHuamuOKnheWL+5oHtTxSffqMhfH29
	GJoX810SuoKXaRClTJaSIiJMX1q8rotIDHTTkWAJ3ISfy56HLIilgX8s
X-Gm-Gg: AZFdTZd+y53Y6U/ILx3+S2gl5ic/l+TK/9+cDbk+lrfNFRxRAj+pqD0PYkOwBnlFzYT
	0dJ/sNGigYz8FQniMRKm5XvzltDzOR+ikPsgDu6baTPR40X5VbgQTeBhjgYj42u/tCHDjl0g5z7
	EZKdd6WmDe53X4850WpilYHuT4TeYHfmiJ+phHC/ZWnzkPfoS7pfXJlG5YlGWMPAeGcn+f1KBLW
	wGzsaWA22t9+Bb+DMVjlf/lL9ikcQXXpPANqbDddiV+3I3sVj260bNvJqHZudsm2Ch438Wx+gXf
	XnNFHVYBxFg828hzu6TWsqtTJqisQH3oSn2wmV68dHJImS3Rk1hOVC0KQ2oWGe3SqKlqLieY01n
	WqZmeWK3DdF6T9FKMz8jXLn+6F5N0BNkLvNK+qSg0DKi4w/L51wYprQMDxYZYe5JICTqXbDD7rO
	L20/ASyVfmB+h5A73MbiTjafgUWmZwDnYi/TdwAs9anVpstfmJCtGD7M/nbD3jTJOiOxsIgpEGC
	mjiP4ozLEgAq2cAC4Np+NTZ7EQBP9H20Ca/jbJ8WbHIAGDm/yNkP2ZQNtHzfbhyMlnzTq2SIwV7
	nnC1cKqb1qhUOLCm2EZ/k19E+lg4
X-Received: by 2002:a05:7022:1587:b0:168:3243:c911 with SMTP id a92af1059eb24-1b556903a3bmr50402920c88.37.1796251822188;
        Wed, 02 Dec 2026 14:50:22 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:21 -0800 (PST)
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
Subject: [PATCH net v5 10/10] net: au1000: reject frames larger than the TX bounce buffer
Date: Wed,  2 Dec 2026 14:49:57 -0800
Message-ID: <20261202224957.3043478-11-f.fainelli@gmail.com>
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
index 5bfafe52020f..2a15cd1f5655 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1100,6 +1100,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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

