Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961583;
	b=y5aSNCSJQD16iiiCFWqafDkSZAxzoxzN6DzAs3bD3wi98/Jlrm1odpsilv5oDrnp4mRS
	 dRiyU3jEKBvB0feODGWk8xRSYq5Z3FSI6FO4dOBhEDmmYigIJ0aAHkrslnDtH+/32sLiS
	 h9g+TYZbcsMqbD2ZbRSM2vjnb33apvwYDwvxH53YD3Pny7WO2diGZObcz/awLe5LMeX/U
	 R7Xt/UuKyP8jzMMQmdVc4LZB/WHlmgXl1/iLqjBmydtarOYPb4A9MBy6HlkNc8JqlwOGB
	 EztrFVxoqQ1dOwwhsAWV4Nie7GZq0GfjCSidpzl5NDx3PLMAPmnBjqihwZhE+7jLhOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
	b=gAfh+MaC+WH9x6FLP93KXUe/SV8cTbaxgRGVnC7aQVSAiA30ZAP22upPY+dH9srEN+GS
	 OM6u7oQn2/to/zzl3H1PjdDSlc15NpBMxbmmNDMuhZjHFQ/xzHe1bFSDu7Tv4OGVgA5D9
	 mzgp2PguIwMeProMY8bBJInWGZ8bszcG0YvzN44GcabiiCH/HgZQAb/mWlFz2oCOSkhcD
	 BKAlZpS5MSxGi5TPIjaCpkogWpdQE0n8Hf2f1JNcTBvIggzQkKPKe3BtztKTqi9K1Uaq4
	 kfL9RrchB5DU9xCEJG6v4a+H9Tv5EgbR8vumGD1DWqJ8kfC1EdtVdTs3WkXY7MmlgdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R8wvr8;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19115606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19115606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R8wvr8
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1c00498b978so796724c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961582; x=1798566382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
        b=j6R8wvr8+xFRGIoDp7yGsGb6jG9xdSDyQcwaGR/50kz2VHZMrypjAonyzB+tKsf6M/
         yOxf2ZT1ndoC6PnADFGPaaNIK8hnxE3HRcMuluJTZv2ZfxOQWDbKDk8u0xXt+5tMhadT
         BWz0L2h5JdZKV0YlmZTdQYeOXMLXHzBAeTHAlqrjcBstZImYAroHtdW8DH/prgYX2XLH
         C2EYFtt6X5jF4nSI3NV4g//6Mf364jCVn++SNRZa+JaA3++08IeTJzcxrpeCPiZioDkU
         Hw6QEMZ+BYwVTfTXZ2ZqHKtnEYCsM0aODIWLeCAbB53b3ZqZ4Px25KEW5+VRODsggfuj
         ngpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961582; x=1798566382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmOW9pmCMp1AAJlFh+Bv/5uiD5hzRnz/1qUXrZ2ohUA=;
        b=w86pdJkiwWyfK95JRMCXAOCABuX1waPhqdNOR4V7Kldti8lihcsU9a9vvxeA8x2Ep3
         4pEE4TgCw+c4w6vN+jMvSeJ5zHJnDdUrieHbTdzudV6Aj/6pakW3pxpMnuIMcaWfyvbt
         RFUNJ5H+wCax1O5VoRTvlNfBC6PPgWdXYjQkma2J5g2dN1c0QFmSVgCIq871pyNfHYc5
         n4ViwrDzTCeu4WeS91EFgJAhgFBOzXR9f22dDhG8uxVRooqZxq0nlQkTgl5IwGJDtcQm
         H0FyQAcYK81PND8fpGcQTJCFAtN3gSRVdbH1hLkdKPuMzY7NOsLfHIHsrPCw9rHpMr6q
         bJpA==
X-Forwarded-Encrypted: i=1; AL+hErGwmKAdaRz7Czutckl8Q/wqO/x8FI8+xVgXMvtZkOjINuvPRwc0LdhWgQrJX6ADW9dvj+imVrCVwI/aMmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUFUc7WGG2l38NRh76pKLfcvIM0/qlFlDPi1a6wjZaF2jCnVU1
	DSGI3X0V3c5zTTEvCgZ5utJVr+sGrtiPxvmWxoZ4Ni9oR9Z35lvdY1U5
X-Gm-Gg: AZFdTZcEMtC4IJqqTAzxhFhU4BedimKPvKAdXWpc/CsayNv6TJhxBqsWfASJJiOAXqy
	7FTJ1R+xUq8fzqC3mmKtIYnU5KJrZOkgwTmwItVHm1FGTUGEgwcGRS8Q9Qltp+dsLi1wxCkdyOl
	/33PU3TeQPiSXIwgQPqO9i166CIi6ocS1U/opQxMQSk/A6Y71YnTDpp1jGK4Yy6pOmxM/ePBWN+
	jjSsorXASg1XCKwwmiJs76xZTOLM/mjC96ExgBrm2rFY7uQzSWbOaP0f9wuXETf37t/xfDPguWu
	VKXz9nK/3o06C5bT0YXzx2dbxIxTxj3LCmOd/GAgKHE6B0aXuiDhjZs3jjzu8sq2QZhjdnDdB3F
	JHoPwTVIsbXltWSYoBNZSqeyqQwDHbPTdUjuxC+Jde3FLTgBxU2GXxYJFa0nIfWXofWzlVLscJE
	LSjG9ydOpWLrVaq/udJ2XPeyCVFHBm4bZBxXCMdIjAoRrQtiXMJ16vL25zLLyLoBM9rtpKH7ztQ
	TjpmIqQJJ+a+kvYiXlNH2QR3NMtEFWwVrTIO62bP6Ee03BJ5TT/Z8uZfPIC4sT8GtB6pQWLcdQ+
	4FdUYS2qVUecdL9RWnfxlvQn8WK4WnNL+mL7f3SUHy54ohzYnfM=
X-Received: by 2002:a05:701a:8155:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1c8aec7b1a9mr3968837c88.1.1797961582173;
        Tue, 22 Dec 2026 09:46:22 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:46:13 -0800 (PST)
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
Subject: [PATCH net v8 12/12] net: au1000: reject frames larger than the TX bounce buffer
Date: Tue, 22 Dec 2026 09:41:33 -0800
Message-ID: <20261222174133.2885567-13-f.fainelli@gmail.com>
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
index 6d20cbe1645f..9ddca6740263 100644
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

