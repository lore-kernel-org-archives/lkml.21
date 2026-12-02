Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205381;
	b=oq9Hdh+c9n32V6aI7+cKEO4tbI/tZsi6QgirzAm7NlQcYxJcQHJagncm2pMT/OysGRg8
	 ecYpHoOD5j/vHRr/Yo2cfrfVTBXOCt8b11bDwDYlx6cHJOIemdkUnaypmqn0lUvp+qMGd
	 x4QG0gFLCMbMRMu/2/yXWr02S6RMJMnHwFKojF1UTxgFbMP9PlCCGP8MOA3yTFZNPjMIi
	 s02JqjrVDc2wbHZ5ujylnTBiYCcaqpjSAL8Q/oJoeZr4t3RfffEtCIyJm9WvBiv6JPShH
	 9xsX4cICAw397eH0jRayH9KfUHeBgQ+SSMIxo228aBVj0c1OQAMvkfa2vMvdNYSixag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
	b=2yWZMzu/u/50He6ft3QVP6E/rKNvcVh3WuuUCV1X9kw7RcchnGKH14tQRFoxJEPCJ262
	 jfucIAqG0UOAj+fk+Iss3s8R+rKSgeiKrb5cvnekBdx+gCxghONrk+QOyzEvrYdeiwE6w
	 Tb1CdLx0aI4sCHTHWi7ZchyGHTOtt8pugKVVSjzys/5Oq08PeaJGNSQ76VYucwjdeIDiF
	 L4NSOzkwZWTCsQdTvHfJH0r1RLifeK/mYtATXkPZzETgyjK2dnZfZ9Z+ESICIJN2mppr9
	 JOcXSzn9Ez1WFTc5xoNZNyk+cQicDTaSkHgUyh/GgHeN7WYMR5nn7K11Rq80QMair4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTHxtVvL;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67568606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67568606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTHxtVvL
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so8179607a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205380; x=1796810180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
        b=pTHxtVvLwTh1ByaxDlI9HAjriY0hC+lGzYkCYRu1KiYVfPiX2h1CBatILIm4VUvCjH
         TZrc7mip3qFNM/dMulrlLj0qe9u0fW8UN8mG2kRR9TlbNbmpsj3ULB21NCUqQlTt6+vD
         fW3uS5MYFxNzT5MfpKhHex8JkwIHpCLE8+UZe+Zgysr2Wj+LixLwF3A5cdgwxQDvnwvt
         bHUTM6q/y3wWGCEHtIFEw8sWCq5/BMXe5ddR8a1FTOhsvGKD6Nx5ZJUd9w7UbEC9ApWZ
         U3Eavz2213jt4kw3EJoUO0YmR01A+yBBuAsKsJkRKG7frLN/ZBBonJ2JWbCTpdGL/a10
         a+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205380; x=1796810180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBv2vopp4+S6q9F2znHsQq1InZC1xbMSZzs8GEEe93s=;
        b=xoL11XlQBY7NlmWA+7ZcrIbi0JwLKgUK2NHDtrbjEQAmwtVm5xL6hPGoCycVP8Xi+P
         cbCCZgQqRP7JZJ1j9NvOuCDMn4caSVtaBY2LFKI/hSerO8EGJ0BxgBUFcGvFKQuaL/Lf
         Lq+neKkGEsLYHSPclZODSnwiy8Ui3/iX7v0FYRGD0AAwDa2TMrQWaMahbyzQIUpzXj3p
         HQUHT79yyXIgJCTZEV+zvTRBW3NUDKfH1ktjZSMh7Y8WYGRDP1ZtOAvCXfuZdQ38Ca7P
         +jYnC53CqaUflw4nuHVjsFtLlcbYq1WaeRXAmwscK+Ut/v10faRoDoevKLvuZGXFThsG
         3DBw==
X-Forwarded-Encrypted: i=1; AL+hErG0T4nsZAurUnZtgOfPECy73icDzhnV/hXihFD9VPoUk9tnOSOKkFhpAp/R+ybdXWgsVYWdL9iGqYc1JhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+o10WOEJr7rdDSMNtE7+hq6M0klmqFwnz4z9aMYNgWYI8jPT59
	Jr+3q3ju5PhoWPgp1QEk8FULjc3UCql14xN6yrKybpHluOa3OViiqmBx
X-Gm-Gg: AZFdTZceIno7ZZgf0DKFUGZgkF7i0y/j5YY51Q+MY5j15exGIlGAL0V3tF7IwrZUXsx
	mNLiGdERBXFb1UHSTO8/i3LMc8CxU5ZpvVmVWhC1i3zMhdQxb+qhcLpr6sSPbauSfLzHVc+OIrc
	tgy31JaE3o6EDZLXG9GqkfYmr4w+EA+CMk16RnNn9wJ0uqWNW/zeozCjTmvtY3whDoS89FDJe5E
	mlMljvLE1b6RukPcgrlB13LNY9VG/s48NXlboa0BYX8I2Zuz35VPQKg61v9Jj0MP3qKirV4lxN5
	NHdsZdyQ/UQPmftfVBYE0O6wU7Yt1Xf0pqVCqh8MmtQkPFSQIaBhU5oFCtF2QLW16+wiCs+EOvS
	T3uh1+T2Hm5AltLQIIRVt21HEyIXUlOCmnRt+6zCg7D1VLxE064tfh+jPORKo2heYfUnx1FhDQ9
	d1NacUsqjg5qIlFABIU8nKNrrxJKpb9bRXWsUWvluXpZlfTBT58JTIs7d5etnyhXKMG3mYeyTt7
	xljFXVSpPmv/DfmIpZxDyp7DCo9MjHwDiDTiG6V9Pkm1xzkbLXWJrFzQD/JxMoe19FjBjiEaHUG
	P798DkeE4H7KK+XK93mL/8bvKCJKGbOPxaK7NCQr
X-Received: by 2002:a17:906:4546:b0:c41:5a0e:3356 with SMTP id a640c23a62f3a-c513aad0fc8mr2239067766b.41.1796205379729;
        Wed, 02 Dec 2026 01:56:19 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1186142766b.66.2026.12.02.01.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:56:19 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] net: bcm4908_enet: keep the RX buffer when the refill fails
Date: Wed,  2 Dec 2026 10:56:10 +0100
Message-ID: <20261202095611.156840-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095611.156840-1-kudzo51@gmail.com>
References: <20261202095611.156840-1-kudzo51@gmail.com>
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

poll_rx() refills a descriptor before it passes the old buffer up the
stack, but bcm4908_enet_dma_alloc_rx_buf() writes the results of the
allocation and of the mapping into the ring slot before it checks them.
When either fails, the slot is left with buf == NULL, the old buffer is
lost while still mapped, and read_idx stays on a descriptor the DMA has
already completed. A later poll takes that descriptor again and, once
its refill works, hands the NULL buffer to build_skb(), or to
skb_free_frag() on the bad-frame path.

Allocate and map into local variables and update the slot only once
both have worked. When either fails, drop the frame and give its buffer
back to the DMA, so that the ring keeps going.

Sashiko's reviews of the TX ring series pointed this out. I have not
seen a refill fail on its own on the hardware.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 60 +++++++++++++-------
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 8bc620de2ef0..d6cbb771b88a 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -265,36 +265,50 @@ static void bcm4908_enet_dma_reset(struct bcm4908_enet *enet)
 	}
 }
 
-static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet, unsigned int idx)
+/* Give the descriptor, with the buffer of its slot, to the DMA */
+static void bcm4908_enet_dma_rx_desc_arm(struct bcm4908_enet *enet,
+					 unsigned int idx)
 {
 	struct bcm4908_enet_dma_ring_bd *buf_desc = &enet->rx_ring.buf_desc[idx];
 	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
-	struct device *dev = enet->dev;
 	u32 tmp;
+
+	tmp = ENET_RX_BUF_DMA_SIZE << DMA_CTL_LEN_DESC_BUFLENGTH_SHIFT;
+	tmp |= DMA_CTL_STATUS_OWN;
+	if (idx == enet->rx_ring.length - 1)
+		tmp |= DMA_CTL_STATUS_WRAP;
+	buf_desc->addr = cpu_to_le32(slot->dma_addr);
+	/* Hand the descriptor to the DMA only once it holds the address */
+	dma_wmb();
+	buf_desc->ctl = cpu_to_le32(tmp);
+}
+
+static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet,
+					 unsigned int idx)
+{
+	struct bcm4908_enet_dma_ring_slot *slot = &enet->rx_ring.slots[idx];
+	struct device *dev = enet->dev;
+	dma_addr_t dma_addr;
+	void *buf;
 	int err;
 
-	slot->buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
-	if (!slot->buf)
+	buf = napi_alloc_frag(ENET_RX_SKB_BUF_ALLOC_SIZE);
+	if (!buf)
 		return -ENOMEM;
 
-	slot->dma_addr = dma_map_single(dev, slot->buf + ENET_RX_BUF_DMA_OFFSET,
-					ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
-	err = dma_mapping_error(dev, slot->dma_addr);
+	dma_addr = dma_map_single(dev, buf + ENET_RX_BUF_DMA_OFFSET,
+				  ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
+	err = dma_mapping_error(dev, dma_addr);
 	if (err) {
 		dev_err(dev, "Failed to map DMA buffer: %d\n", err);
-		skb_free_frag(slot->buf);
-		slot->buf = NULL;
+		skb_free_frag(buf);
 		return err;
 	}
 
-	tmp = ENET_RX_BUF_DMA_SIZE << DMA_CTL_LEN_DESC_BUFLENGTH_SHIFT;
-	tmp |= DMA_CTL_STATUS_OWN;
-	if (idx == enet->rx_ring.length - 1)
-		tmp |= DMA_CTL_STATUS_WRAP;
-	buf_desc->addr = cpu_to_le32(slot->dma_addr);
-	/* Hand the descriptor to the DMA only once it holds the new buffer */
-	dma_wmb();
-	buf_desc->ctl = cpu_to_le32(tmp);
+	/* The slot changes only now, so a failure above leaves it as it was */
+	slot->buf = buf;
+	slot->dma_addr = dma_addr;
+	bcm4908_enet_dma_rx_desc_arm(enet, idx);
 
 	return 0;
 }
@@ -662,8 +676,16 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 
 		/* Provide new buffer before unpinning the old one */
 		err = bcm4908_enet_dma_alloc_rx_buf(enet, enet->rx_ring.read_idx);
-		if (err)
-			break;
+		if (err) {
+			/* Drop the frame and give its buffer back to the DMA */
+			bcm4908_enet_dma_rx_desc_arm(enet,
+						     enet->rx_ring.read_idx);
+			if (++enet->rx_ring.read_idx == enet->rx_ring.length)
+				enet->rx_ring.read_idx = 0;
+			enet->netdev->stats.rx_dropped++;
+			handled++;
+			continue;
+		}
 
 		if (++enet->rx_ring.read_idx == enet->rx_ring.length)
 			enet->rx_ring.read_idx = 0;
-- 
2.56.1

