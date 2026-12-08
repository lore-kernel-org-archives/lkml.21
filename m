Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691910;
	b=01Qj77EsfBfljTZ5rXoQn3VH1TWlpDuDypW49IKZOIcQ2x/rIXf5bUtj0Uc/D3TBrTof
	 a1M5HhlhJwev+1qGpsVv33tO29Uk/NYJ5TK+wI7FoCFPGuxY2l4h+mmzBanKGBHatnapf
	 UYAhwzAAtCGcpNXUkHVk8JIoPWtitS2pLPQOYeS4poucqjUWH4oBMieTLubiINMV8OOTO
	 +MGarzZwtgAI3+vagNXH4OlL2Ha8CeswjqtEIXLC8oDiy+5FbEnviGZ2WZpn27VmmxH7R
	 k2BBKSY5ZQTn/SvrGpMEtGz4jOy0r8XxEsWhPvnCOo1OyDg1rhv7HYpS4Ub4+eieFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
	b=T6p9c87AZDvF690Kj59pEK+uCHmCfyS34aQV7GGR3/Fzisa2h81tOgMzqKw2Q7fZj29S
	 4Uqn68XWoHRU3kh5Vp8TS/A5zGCYwJfFRxjN0klZXh6tZ7FXT3r/IXyspBLARYtgJmO9c
	 ORoNmk9an/oSttX7Bm1t/CiBl4+J02e6D2+2U8Pb8YFm7WYoIogl3plu2ryTZJc32kRSq
	 x2AxvavYeGH8EwflkyT3cbj93AA3Yx43sTYO/qpJvmVkHtE5RzafbwuB/19OQnyIjgGJY
	 k2b8dYdznamo5sSPB1MJwodrpOflpgDDPfkv87xOu+k2RhL+Mcw4+zcKgI90wOR/GRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjI4qN5b;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632D160A380C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632D160A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjI4qN5b
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so4639746eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691908; x=1797296708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
        b=RjI4qN5b8/fMQTrDaH68z4fYnCBURNf6f7wisRM2wJjIu1DdRCxZkAD22FTAuxleGT
         Na2CBNIabMNAdIgbSNXGsCBIFEToLJc8npRpolaQGZk6jOGVY4kQIyOg1gBuGOtgoS0d
         Fo0vG00p0b/ayBe7Pi/zSP4neC+hYQokTONh81bS7OVabmbS2CGlgtArInAS9XbrHlni
         Ze61rrl+f6aYHryQ/KRFHfBGpOKzNnDCPyCW5iPYnzWCb88ZihtfP8UnXq870SaMfBsB
         2g0FEfhycUzSaWVyIjxFN+8EBafYHwRcGadbg0mAFFU8wG5rDHdsA6emRyGyg/OvgRfC
         QP4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691908; x=1797296708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ6nVqibP2GsB3VzeYu+q+XmpALzw5CugLXGqVgxwuQ=;
        b=YQR6g0HPWH9r6EiKnBCkzyMZmXECx/N8Sje/uBstlElxzAzkNk2QMeCfNoJ/0dLans
         RaBtyjViYtq1pA2M8oYyGnEiEd7smNxLYd0644Ck9gW4/0hUSMAgA2Ib9l73rt/OSq5p
         1a3ReGPdSuyBfcwyajcEf9x+qJ2GK6S5gNtHKOQtvTf5EPtuW8IafosUKoANjqe8qYeS
         YUrBDHs6PE0miIIMVvrBkk6Ix5obeOz2jFtEPRadTi6ZBNAcdJ96aMhgmaYNwnFphPsk
         /IUJsL/UInzpgU1tXi7Hk2TJ8yYtiHNZ8CU/kjNegbOKUnZy/fa549DPsBdrsee+enug
         kjiA==
X-Forwarded-Encrypted: i=1; AL+hErGY/JTmP05jgSQxcD/SH/6IHcw5J994hfWm+KFNS21baswyJcs2tFv0T2FigMNiYCISdatq77UX8GDUJUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R0HTutoBcFzAnp7sLWhbOj2I7FB+hSJ4JihCsUlDobwhQI+kL
	RI64jgzAy2KJuC60M5Nrxtgbw7p3DY+5ssmjD5LMwP8nehQmemTSASQS
X-Gm-Gg: AZFdTZcFc1kKS0rR5RqK+upYiurZwaZYp/Iv6C6Xxfr5VMS5ftI3OQx04y2Ga7FZDiQ
	7TF6yFIKoqLZLQccxppvAv0ehWN/26s+32WvRgd8/Wyc7FFfOlggPBlSVU+0C/x8azd7DUhUKZT
	kkS6CltonjNTOLetEVGOBGR3e3MEJFs3EaUkbgGtpqKN3DY3NFKJ114gdKKgqbl8ABc+9yvI01M
	9jyXUMR0bKeiNSaaRqbeziPJDF1LupsgD2NrgU3kcXCokKanSZsXX/nvvmTR4cmsA8R76++8jGj
	ozG4K+4otdHiDF62JzMRjs46TBL+DZ6izG98R3QIYE566rrY0mjovT+kCYv2LEpopzh1mX3Mz8D
	SL4/m+cvI2n/76DM2Qx5zQmBp/j3Dw157ZBpdJ0iPCPUnVFTxOv3W/flQx7LH7o35QuCcRx9pzs
	rVsuF39hCaAw504qX+95aAVRDVhMlC0gr7kgApoZpL3MOL+YgBgunm1IOXB0qQX1ChCTovry4Zq
	7NeBPlI6TGZGsmbVu8Hu6iRSTvMWVhXFU+N9Tz3EJpJCai5yUszHWmqlKDXzj5EQOOHTprsmlg0
	3NpCbVDN
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr11549680eec.37.1796691908260;
        Mon, 07 Dec 2026 17:05:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:07 -0800 (PST)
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
Subject: [PATCH net v6 10/10] net: au1000: reject frames larger than the TX bounce buffer
Date: Mon,  7 Dec 2026 17:04:48 -0800
Message-ID: <20261208010448.2916600-11-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8e769e469fd1..2fca2683b6a1 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1116,6 +1116,12 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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

