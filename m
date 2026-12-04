Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417057;
	b=FfogcbDsljb5wN69Xf2ufCPN2ktfVKlnfIGx0shijNb0s696pb3e8ons4+FceaZTEPs0
	 Zx7uXMnvrKkqRNP4k2AzPUlJv9nqO4DGzrwk+ESBs+IKHjYoJX392MLy5L67z4N7aSl+7
	 cEfgIw4CUQsdXHy8CUwutm0MH4QhWZBwq13sKNX7uPEO74e1dJiLbj4rXxgUOI/qRqA91
	 fIoytpY1UfzN4ciVgvgNC2jqbUEE/GRAed7G9fbGIijkZomZCXEzRSEg4KDHWkH9m4gmR
	 bjxdPvf2BoakSzF5fRffsiWkWHfVK1KVqIZmuGS00JWYwPLcHQiwHhPRVYiofOn8XNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
	b=Qt5LwTY6OdEEM/dGRy1syqiKuzujPcpPZtn7rUKEgK4IKzHCNrpKg6OiKI4c2XfYHpZ8
	 aniHk/dJPLu5Q2pv0ZJIRumd+pINsZeePeaIgHeFuSIejOw4G3ZVnHOjiQLedaFXWQr6E
	 tZEoS8lsij+OCXqhxi4pdi3Hf+c7HZXbsVA3LKjDDN92v5kS4iKqGymYMemoX5tuatRzn
	 Crp4l7+Z+t48WkTr8e37CGZkn6f1JjY/MVQDWw6jEDUdiVE9SQiRF1JMYyILV2n26dNni
	 PIpm5Hta5J4l8gpQrd3UoP72xAvW0JVOJXVvkfFGwkb3ZwBypUeywNomxQq0d7nYTTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM4hMyoh;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E0D60A2621
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E0D60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM4hMyoh
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so1389784f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417055; x=1797021855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
        b=iM4hMyohLiRH0t9XDpTKfl0iFBf5/MwJTadNQI7JSM66f1jItMu2n+zyWH/3gcJBX7
         tsjDdw21HzwtaHcRCVUo1Phog4OEuje6+404vxLi+UuKSRDctTjq9pUzQQjywNmuWCic
         imntUwPzOBY12m2VynKbqQlF613KmoPQjSwTTCe47ra4DJDcxydagbaE9nsmzbltybJM
         NgZQEc0VbJCqOABq+nCT8ftAX0sN9NpTbHBUhxe6k0jauj3j6LWrr6ch98Xnwzke5i59
         /jEJI91Fvh8Vp+6OE5NKy3gTNfRSk87OR/ON43BYSLzZdoyi/OVWowm5BT2+EJ5U/7Tj
         B+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417055; x=1797021855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qds+Zin9yQWTNvSgukRhknEnNHdBboiJNulsf5tWjZ4=;
        b=j/8GdRYllRWMBUiqQ5zm+0quT2Aw2Va87mBrpFHlVy959h+A6cccy+fGnBOz+9monl
         8IeCe+LwDR75gQi3f6/gfDJxmy7E61SkHJloty7BSkNtQ+G1NHhFmlUbTZr9oF5F8eE/
         vkqDxzIGE6wb4SfQtC+sFQFEbPyU0z6sFiu5c3cENr9KPBzagA8e5e7W0mcA3fEou4fu
         wqGvb2CO7GhkzhjcIJkisESBa42E8B0lJXDBjMIcJFnuDKphUdrrcdH8x+yBdzKWfhjD
         3m7oz9Kjto+d773SgcVH5Bg1iBAQTvbW2wb2lfMf6zKtENLumEXb6GalePB/qjHcD7aE
         xOKg==
X-Forwarded-Encrypted: i=1; AL+hErFwTc2q+/kM2tzPYf0VIupVcbmKeMS83R0F6NA3ub2sQn7pEun4kzz2MHOIQsW4zzj5LOm8v0YZ9JPvyr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjtloBEr5WBHNFDz0a4prQMU4DGBlOCzg3unD24NuoDdJwWhKi
	Yx3qEROIO+GUWyMUFSUinnOVA1NfSzXyJBo204GD8kQ5duOqW3wH6B9U
X-Gm-Gg: AZFdTZf19OT0lJsxPnARmvncmhRO1gDTRzdKWgSncTVTkjSFysh+Mw48L8URoNttjDl
	7dnMt0gMIvlvjqRzPDFXVglWpAnc3UGOa0ruLfuJmAo6jm5WwrFsoTb00GxBxGiSh6eZvjaGbpN
	pTsQuAjtXaO2RvpNXmY0W25Gwf2x49xSVgvTck7X62PJOZNndqzXfXi4bfCEj/2LMoOIehnqJXc
	qpvGDKmT83Fu5InPaSzKgGzdmqsZwDnGQ+m5dL3T3sWWyLaMfU8BMRIfRiCXP06nTQX+VuFEFO1
	eXSOeZtV45+lNbt0R8CIvqcfAZ/CQQbBTzDPX/WykgnSJmplcDAJ3xuokCoFmiw1ydwwc1uLrd/
	vtMmYE23c4g/SWbY5U0XLzl1P8gRPMMt/VXVgKNsX5GJW7souqrqK7lmG3EYItkasLehb9iiZtB
	bjH/UUfQOHbk3xiUxMH5WRLWxFj0kmYPprBf1xBkbnDUt78vMFJW8SJcNcVysBS8LzY1IsgyjOZ
	DS13orLdgaq5ibHZuc1SqzsSGOJgJFg2TVRPVLuMK0KqA6+McgoI4bsFBvP5alGyAW86vsNNGVa
	ExHDkXlwgAGjKWswQl9QXViGPAxZ6O3geievOP5oPpAH8L3UmwtJ5kVL0f3qIiVJ/1g=
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr5849326f8f.0.1796417054908;
        Fri, 04 Dec 2026 12:44:14 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:14 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 6/6] e1000e: add .ndo_xdp_xmit support
Date: Fri,  4 Dec 2026 21:44:00 +0100
Message-ID: <20261204204400.87468-7-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

Allow the device to be the target of XDP_REDIRECT, by implementing
.ndo_xdp_xmit, including frames spanning multiple buffers.

The redirected frames are placed on the Tx ring with the Tx queue lock
held, as it is shared with the regular transmit path, and are returned
on Tx completion. As the Tx ring is always available when the interface
is up, the feature doesn't depend on an XDP program being attached.

To make sure the Tx ring is not cleaned while frames are being placed on
it, e1000e_down() now takes the Tx queue lock when stopping the queue,
after flagging the device as down.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +-
 drivers/net/ethernet/intel/e1000e/netdev.c | 158 +++++++++++++++++++--
 2 files changed, 156 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h b/drivers/net/ethernet/intel/e1000e/e1000.h
index b11b0bb38d5e..fd33ed337248 100644
--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -129,6 +129,7 @@ enum e1000_boards {
 enum e1000_tx_buf_type {
 	E1000_TX_BUF_SKB = 0,
 	E1000_TX_BUF_XDP_TX,
+	E1000_TX_BUF_XDP_XMIT,
 };
 
 /* wrappers around a pointer to a socket buffer,
@@ -137,8 +138,12 @@ enum e1000_tx_buf_type {
 struct e1000_buffer {
 	dma_addr_t dma;
 	struct sk_buff *skb;
-	/* XDP_TX buffer, returned to its page_pool on completion */
-	netmem_ref netmem;
+	union {
+		/* XDP_TX buffer, returned to its page_pool on completion */
+		netmem_ref netmem;
+		/* frame from .ndo_xdp_xmit(), set on its first buffer */
+		struct xdp_frame *xdpf;
+	};
 	unsigned long time_stamp;
 	u16 length;
 	u16 next_to_watch;
diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 9926cd84ce21..607da8121d42 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -987,13 +987,21 @@ static void e1000_put_txbuf(struct e1000_ring *tx_ring,
 			dev_consume_skb_any(buffer_info->skb);
 		buffer_info->skb = NULL;
 	}
-	if (buffer_info->type == E1000_TX_BUF_XDP_TX) {
-		netmem_ref netmem = buffer_info->netmem;
-
-		page_pool_put_full_netmem(netmem_get_pp(netmem), netmem, false);
+	switch (buffer_info->type) {
+	case E1000_TX_BUF_XDP_TX:
+		page_pool_put_full_netmem(netmem_get_pp(buffer_info->netmem),
+					  buffer_info->netmem, false);
 		buffer_info->netmem = 0;
-		buffer_info->type = E1000_TX_BUF_SKB;
+		break;
+	case E1000_TX_BUF_XDP_XMIT:
+		if (buffer_info->xdpf)
+			xdp_return_frame(buffer_info->xdpf);
+		buffer_info->xdpf = NULL;
+		break;
+	default:
+		break;
 	}
+	buffer_info->type = E1000_TX_BUF_SKB;
 	buffer_info->time_stamp = 0;
 }
 
@@ -3790,7 +3798,8 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 		ew32(RCTL, rctl & ~E1000_RCTL_EN);
 	/* flush and sleep below */
 
-	netif_stop_queue(netdev);
+	/* also waits for .ndo_xdp_xmit() to release the Tx ring */
+	netif_tx_disable(netdev);
 
 	/* disable transmits in the hardware */
 	tctl = er32(TCTL);
@@ -6875,6 +6884,138 @@ static int e1000_xdp(struct net_device *netdev, struct netdev_bpf *xdp)
 	}
 }
 
+/**
+ * e1000_xdp_xmit_frame - place a redirected XDP frame on the Tx ring
+ * @tx_ring: Tx descriptor ring
+ * @xdpf: frame to transmit
+ *
+ * Must be called with the Tx queue lock held, as the ring is shared with
+ * the regular transmit path.
+ *
+ * Return: true on success, false if the frame was not placed on the ring.
+ **/
+static bool e1000_xdp_xmit_frame(struct e1000_ring *tx_ring,
+				 struct xdp_frame *xdpf)
+{
+	struct device *dev = &tx_ring->adapter->pdev->dev;
+	const struct skb_shared_info *sinfo = NULL;
+	u32 i, first, last, nr_frags = 0;
+	struct e1000_buffer *buffer_info;
+
+	if (unlikely(xdp_frame_has_frags(xdpf))) {
+		sinfo = xdp_get_shared_info_from_frame(xdpf);
+		nr_frags = sinfo->nr_frags;
+	}
+
+	if (unlikely(e1000_desc_unused(tx_ring) < nr_frags + 1))
+		return false;
+
+	first = tx_ring->next_to_use;
+	i = first;
+
+	for (u32 f = 0; f <= nr_frags; f++) {
+		dma_addr_t dma;
+		u32 len;
+
+		if (!f) {
+			len = xdpf->len;
+			dma = dma_map_single(dev, xdpf->data, len,
+					     DMA_TO_DEVICE);
+		} else {
+			const skb_frag_t *frag = &sinfo->frags[f - 1];
+
+			len = skb_frag_size(frag);
+			dma = skb_frag_dma_map(dev, frag);
+		}
+
+		if (dma_mapping_error(dev, dma))
+			goto unmap;
+
+		buffer_info = &tx_ring->buffer_info[i];
+		buffer_info->type = E1000_TX_BUF_XDP_XMIT;
+		buffer_info->xdpf = f ? NULL : xdpf;
+		buffer_info->dma = dma;
+		buffer_info->length = len;
+		buffer_info->mapped_as_page = !!f;
+		buffer_info->time_stamp = jiffies;
+		buffer_info->next_to_watch = i;
+		buffer_info->segs = 0;
+		buffer_info->bytecount = 0;
+
+		e1000_xdp_tx_desc(tx_ring, i, dma, len, f == nr_frags);
+
+		last = i;
+		if (unlikely(++i == tx_ring->count))
+			i = 0;
+	}
+
+	/* the frame is completed when its last descriptor is done */
+	tx_ring->buffer_info[first].next_to_watch = last;
+	tx_ring->buffer_info[last].segs = 1;
+	tx_ring->buffer_info[last].bytecount = xdp_get_frame_len(xdpf);
+
+	tx_ring->next_to_use = i;
+
+	return true;
+
+unmap:
+	/* the frame is freed by the caller */
+	tx_ring->buffer_info[first].xdpf = NULL;
+
+	while (i != first) {
+		if (i-- == 0)
+			i = tx_ring->count - 1;
+
+		e1000_put_txbuf(tx_ring, &tx_ring->buffer_info[i], false);
+	}
+
+	return false;
+}
+
+/**
+ * e1000_xdp_xmit - transmit XDP frames redirected from other devices
+ * @netdev: network interface device structure
+ * @n: number of frames to transmit
+ * @frames: frames to transmit
+ * @flags: XDP_XMIT_* flags
+ *
+ * Return: the number of frames placed on the Tx ring, negative on failure.
+ **/
+static int e1000_xdp_xmit(struct net_device *netdev, int n,
+			  struct xdp_frame **frames, u32 flags)
+{
+	struct e1000_adapter *adapter = netdev_priv(netdev);
+	struct e1000_ring *tx_ring = adapter->tx_ring;
+	struct netdev_queue *nq;
+	int nxmit = 0;
+
+	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
+		return -EINVAL;
+
+	nq = netdev_get_tx_queue(netdev, 0);
+	__netif_tx_lock(nq, smp_processor_id());
+
+	/* e1000e_down() takes the lock after setting the flag, so the Tx ring
+	 * can't be cleaned while the frames are being placed on it
+	 */
+	if (unlikely(test_bit(__E1000_DOWN, &adapter->state))) {
+		__netif_tx_unlock(nq);
+		return -ENETDOWN;
+	}
+
+	txq_trans_cond_update(nq);
+
+	while (nxmit < n && e1000_xdp_xmit_frame(tx_ring, frames[nxmit]))
+		nxmit++;
+
+	if (flags & XDP_XMIT_FLUSH)
+		e1000_xdp_ring_update_tail(tx_ring);
+
+	__netif_tx_unlock(nq);
+
+	return nxmit;
+}
+
 static const struct net_device_ops e1000e_netdev_ops = {
 	.ndo_open		= e1000e_open,
 	.ndo_stop		= e1000e_close,
@@ -6894,6 +7035,7 @@ static const struct net_device_ops e1000e_netdev_ops = {
 #endif
 	.ndo_set_features	= e1000_set_features,
 	.ndo_bpf		= e1000_xdp,
+	.ndo_xdp_xmit		= e1000_xdp_xmit,
 	.ndo_fix_features	= e1000_fix_features,
 	.ndo_features_check	= passthru_features_check,
 	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
@@ -7109,9 +7251,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	netdev->features |= NETIF_F_HIGHDMA;
 	netdev->vlan_features |= NETIF_F_HIGHDMA;
 
-	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
-			      NETDEV_XDP_ACT_REDIRECT |
-			      NETDEV_XDP_ACT_RX_SG);
+	libeth_xdp_set_features(netdev);
 
 	/* MTU range: 68 - max_hw_frame_size */
 	netdev->min_mtu = ETH_MIN_MTU;
-- 
2.56.1

