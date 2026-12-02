Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205382;
	b=bDtrrxtsfm0FFZf/Ts6SAE2N/bI6f0Tmg2H4nzvcsCjkpTFp0kpw2Lp0G9IOEsDAoctA
	 pS0zH2ypdpdUrDbQ4u6yXEk/O8/VC3FOaP5UdUnMzwaJMoFWXKeqL+EApbVJricq30aT2
	 4HcWRrVWuzBjj9TKoKSz/vC3ndCpvATsYQ14aldvVekg5YjQ22iyFl+pgC0owzdT45X9O
	 jrgED+HDHlDBRl29YAm9bkddjr18Qz/WbF0pmoFX90JDEtcgBClqMjpEK6TO8gmfYKO6r
	 8AqWqomBcwebVaWZu53guQErVjqsZcO3fkQ4WrbmSzEabPyUIcvXu+d3MA/z/TBOXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
	b=HaWumTp5+5Oscksgz2LfePpM6Rxyp8jokVYWR4bmqHSBtyVHcb7XIfaCKCf1wkJAvTWX
	 XvaDVXWq22mFjTbShd11IOMpDA83/SomjByA9xCAyeba7hvL12TwpCMPOLpq7Ob2+SW6R
	 BDD6Ns9iGM0NYVoa6cPwi1sXj0NtK7opfmDInPZYAgBTqA8cQP/Q84A7yLbnxl96kDo+B
	 HHn/YjvQdE6u3LK7+mZo2PhNgSVMmIjcFClB0f8VuCobumlL1M7BsFZStXZ0RYv4T2r1p
	 EsjJv4j9KmHN/uBft7J69e+I6Npzq9VWPmk/1W3kcpjHmJk1pBVd9TZAg81R6fdWgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua6hGoa8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BF8606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BF8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua6hGoa8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51a14bd405so992038566b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205380; x=1796810180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
        b=ua6hGoa8ArcarwoudpV5iwuFX6TdUAAC3zKC/mSaXirRxnH+0g/qXe3IZROh+OjCWU
         6CSpiVwJUa5Dh8Rh+rnta9MsKF3x7feVaMhNalUBkjx/J6UXysVyLCKbPW8thMJvYnId
         JY7OPT/S7dhK13ZNwhA5skm91dBsFb23CIRwxJuUXvLng5e21N59/gyZks/WuXcQi9CU
         UlgTReVioCuyHrvwO/fX2FGFlf/Lg33ZnN71mv1UAjmK+0cnRiGFRVLOhUZhAduuX2vr
         PF5RsKFXHlKTkuYRXIn/w6YHEe5YrMbojjXTRK2NYJxmoDCjO5AwN/aZ4AlaxAynOlTG
         v88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205380; x=1796810180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHjLB/h8xbYJiclVRg3T5q8ki9IYX+1L2FNdyWqPjcg=;
        b=f9cqYbcyLc+V48JWdW95B5dOqyFDmP2m8dDjX0vITs/RckI37MYADBIqwSlbeWudkl
         ks0YIw7J68NDHQl9G+Ri4JL+y1yj45AiaOu+KK6SpvnS7t6BhwwuKHqh4bpiZPrhMGmO
         8AnU2m7yPpLrw5wy9lJj9eAhTA1OTKlUxXyz/kwx1fzckc9aiKubTJi3J4GEoRb/KBH5
         x/yN81rUYIoFV0ruF437lKFeJk9zOip3oK4jZprrgybBeUXdpCIAPCCjdl0Kv2Lz3ovv
         2MxYbfadd8cm0P4TJfdfCdtX6w21oFaXLVmhacNqhr3nIX4QLCungY0vH8b7KaOGPcEa
         zwIA==
X-Forwarded-Encrypted: i=1; AL+hErGSyOlCFxRRaF7ebOU+pEPg02ZVs6K57RuvQDeDX1ebuI6+KuO0ySOt7xSs0yAQIjrwDiZwkkLfl7n2lpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T3Za/eXKaQN8IZmKAR1OQgDQwoOejTl2qvWcBX9LW8vCU//T4
	6ar2TR3frzK9SVW9UjK9ambsCgvKP4e3OAOgbcbGFb1yyIWX82Z/FLa4
X-Gm-Gg: AZFdTZckcRpUh9KkPT5M9CQFkE3pnoA9hMVJGEpc9gk2LrtBDGEBW7pNP8hTJVoTGAG
	hWlmtAwS+CR+p737Ow9C+ZAvJSPW9ot/G66GURYGEIbD9FrBYMLdPVKpzdIroBm+ksLuem1LNuM
	vZMqKxrnC+bG6jCn2kls/pzArJShcL06Hf15qQJdaFEbq4MhxKUv0thwvQqNFDkP0P4XEuP/yu1
	9tc9lZQliCgJNzLQwt5wlCtG4OsvJoOlU/racCCg4p2dX/HGUgK4jKwPaRuhAcDT6vBirdh6QcL
	k1C2xg5lPJoF98bvBdCd/iJ5YbLfeudVqnPuqwnpbkoeloAFs7QtwfPzOetvvr0Q+p3TTDfGJ5R
	9N9mrmUxUc9aMHynybyzbVcSxxOSkoFdIffgrpcHaCEdRXUVSdFgSqsUF3i+N3o8+9RZVzJrOu+
	87Lv5yeLhzE5GVJjSjbPf/39gHQTkXioILa06T7+ldkQ91fcyOnvjzkaF+LdmFgwabiUIoq9R+N
	wJJ1Pxvc3vFEQXstTI4JDAAzEJIK9qW5yESB6d40zxmlj9cWlEBchiksqyzTzQragn6AplgKSLn
	x2c1DiE92aNpvFZRZVO1jiO7BIDVShuZ+yT+A4yF
X-Received: by 2002:a17:907:a890:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c513ab0efcbmr3322809866b.31.1796205380435;
        Wed, 02 Dec 2026 01:56:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1186142766b.66.2026.12.02.01.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:56:20 -0800 (PST)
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
Subject: [PATCH net 2/2] net: bcm4908_enet: keep the RX buffers when the RX channel does not stop
Date: Wed,  2 Dec 2026 10:56:11 +0100
Message-ID: <20261202095611.156840-3-kudzo51@gmail.com>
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

bcm4908_enet_stop() frees the RX buffers even when
bcm4908_enet_dma_rx_ring_disable() timed out, so the DMA may still
write a frame into a buffer that has been freed.

Do for RX what commit e2785f0ff0a2 ("net: bcm4908_enet: release the TX
ring on stop") did for TX: return the timeout and, when the channel did
not stop, leave the buffers to the DMA. They are leaked: the slots
forget them, so that nothing frees them later, not even the error path
of the next open().

The wait itself can also give up too early. Its 2 ms deadline is counted
in jiffies, which is a single tick at HZ=100 or HZ=250, so it can pass
after the first read of the channel config. With the change above, such
an early timeout would leak all the RX buffers. Wait with
read_poll_timeout() instead, and still clear ENABLE on every read that
finds it set, as the loop did.

Sashiko's reviews of the TX ring series pointed out both problems, the
second one in a TX copy of this loop in v2 of that series. I have not
seen the RX channel time out on the hardware.

bcm4908_enet_remove() still frees the descriptor ring, which the DMA may
also write to, after a stop() that timed out. This patch does not
change that.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 54 +++++++++++++++-----
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index d6cbb771b88a..f42ad45a47ea 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -357,6 +357,18 @@ static void bcm4908_enet_dma_uninit(struct bcm4908_enet *enet)
 	}
 }
 
+/* Let go of the RX buffers without unmapping or freeing them, for when the
+ * DMA may still write to them: they are leaked, and nothing frees them later
+ */
+static void bcm4908_enet_dma_rx_leak(struct bcm4908_enet *enet)
+{
+	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
+	int i;
+
+	for (i = 0; i < rx_ring->length; i++)
+		rx_ring->slots[i].buf = NULL;
+}
+
 static int bcm4908_enet_dma_init(struct bcm4908_enet *enet)
 {
 	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
@@ -409,24 +421,32 @@ static void bcm4908_enet_dma_rx_ring_enable(struct bcm4908_enet *enet,
 	enet_set(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE);
 }
 
-static void bcm4908_enet_dma_rx_ring_disable(struct bcm4908_enet *enet,
-					     struct bcm4908_enet_dma_ring *ring)
+/* Read the RX channel config and clear ENABLE again while it is still set */
+static u32 bcm4908_enet_dma_rx_ring_stop(struct bcm4908_enet *enet, u16 offset)
+{
+	u32 tmp = enet_read(enet, offset);
+
+	if (tmp & ENET_DMA_CH_CFG_ENABLE)
+		enet_maskset(enet, offset, ENET_DMA_CH_CFG_ENABLE, 0);
+
+	return tmp;
+}
+
+static int bcm4908_enet_dma_rx_ring_disable(struct bcm4908_enet *enet,
+					    struct bcm4908_enet_dma_ring *ring)
 {
-	unsigned long deadline;
 	u32 tmp;
+	int err;
 
 	enet_maskset(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE, 0);
 
-	deadline = jiffies + usecs_to_jiffies(2000);
-	do {
-		tmp = enet_read(enet, ring->cfg_block + ENET_DMA_CH_CFG);
-		if (!(tmp & ENET_DMA_CH_CFG_ENABLE))
-			return;
-		enet_maskset(enet, ring->cfg_block + ENET_DMA_CH_CFG, ENET_DMA_CH_CFG_ENABLE, 0);
-		usleep_range(10, 30);
-	} while (!time_after_eq(jiffies, deadline));
+	err = read_poll_timeout(bcm4908_enet_dma_rx_ring_stop, tmp,
+				!(tmp & ENET_DMA_CH_CFG_ENABLE), 10, 2000,
+				false, enet, ring->cfg_block + ENET_DMA_CH_CFG);
+	if (err)
+		dev_warn(enet->dev, "Timeout waiting for DMA RX stop\n");
 
-	dev_warn(enet->dev, "Timeout waiting for DMA RX stop\n");
+	return err;
 }
 
 /***
@@ -555,6 +575,7 @@ static int bcm4908_enet_stop(struct net_device *netdev)
 	struct bcm4908_enet *enet = netdev_priv(netdev);
 	struct bcm4908_enet_dma_ring *tx_ring = &enet->tx_ring;
 	struct bcm4908_enet_dma_ring *rx_ring = &enet->rx_ring;
+	int rx_err;
 
 	netif_stop_queue(netdev);
 	netif_carrier_off(netdev);
@@ -562,12 +583,17 @@ static int bcm4908_enet_stop(struct net_device *netdev)
 	napi_disable(&tx_ring->napi);
 	netdev_reset_queue(netdev);
 
-	bcm4908_enet_dma_rx_ring_disable(enet, &enet->rx_ring);
+	rx_err = bcm4908_enet_dma_rx_ring_disable(enet, &enet->rx_ring);
 
 	/* Leave the TX buffers alone if the channel may still read them */
 	if (!bcm4908_enet_dma_tx_ring_disable(enet, &enet->tx_ring))
 		bcm4908_enet_tx_ring_clean(enet);
-	bcm4908_enet_dma_uninit(enet);
+
+	/* Likewise for the RX buffers, which the channel may still write to */
+	if (rx_err)
+		bcm4908_enet_dma_rx_leak(enet);
+	else
+		bcm4908_enet_dma_uninit(enet);
 
 	free_irq(enet->irq_tx, enet);
 	free_irq(enet->netdev->irq, enet);
-- 
2.56.1

