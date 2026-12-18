Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564531;
	b=Oqc8dXicMW7rhV9gtN8qPAoZzVKNe6OGAvG2XtCPYZ9PByBfB93gMHXed+ZpLlza42Yu
	 YZejODJVqgDtjOxlvhhCmJfCIWFqUjhv+LxCWjg876fGUv4FFLkhnOzFUHD0fPDp+tFCQ
	 SZBoH1178qbWZkqJs29F8sFh/GqSUzg2HTTgeTMVqchpnkDpOA+TC5frGBVxdcmVowAjR
	 US5rVLJFB4SZi/VMuK7XrLGX1cuN8TerwjSNYZXtMRkTEPL1zQHwsFJ+Gv6OjAbQr3BqN
	 OHwh6YxplENduO67a5G9pRB+CEPcuYE55xfa7N4YkGXK1oO8yEJwlgJPbmGMMEhEN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
	b=OCr67xi/63dnCuMIsPBr/mKYoX2S3VJsegXwJTV8Fbad/19udToZ4zfLRPQzC7Kn9yBF
	 0tOsDJEABao6APXdn2s0qB30IYM+Bvp+2glQeHyvxhkgnyNdg6m5PN4vZS0JpKxlJYCOt
	 4wokOee/uu7gAXQ+zXm7maBXCkbOA/Q6ipL9D05HTdk+qxwcqYtwKuoN6Kyjef96mvIhX
	 0nYW0AneMjVgi0gLwvYFNDXZa5kfLP1eraXxgT+UaFPS+F4WWpxYp31e4fVOK61kVCnVX
	 L71L3m1KqeLh6h8UYJhMeQwyZXk514Qjq/TbzWbCb3gZudlNCmG4dBdUflRm9N25xkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkkzU1Jq;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209C260A260D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209C260A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkkzU1Jq
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5272b99fabso178606466b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564529; x=1798169329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
        b=gkkzU1JqWyUblRQWp/odPvay103V+0vejgGYzFxe+FRZTBM2LpJvOVgBg9K8FsdXWc
         ARLJk+AgYrute05a16SaMvPSLNWYhghkENxWOhsqczbDOutvIKvitYqn+W5uJJflSkm6
         79cnMPLzHQbZEniAPGPWLh6o6SiqkzjTf/6cs2wVJW91L2NWMLM2sI2Rgp/lSi/O4rqy
         MMy2njF1lPKXiWHwaBnXxt1M2d5i5K5YmOsuooYD4+Y7tqf1s/cH31YamwJwhYhyojXO
         wili4hsDo2hmFByNQG6Q70J3p8G+vDQu7MD807h8m1md+qnH+OwZBwUaOj8u+BiFCFKw
         mezQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564529; x=1798169329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S36CQhistSH8OFiCygIPBUbryYm6q91xgmpO/4IyXTg=;
        b=fwNsc038oKUj8ha5czwe1V704RzdWMUJRgV4jnpQmgYGW1s0KjUnFrR8aDq4TM+JYy
         3TJdFjCMsKR23ZjrxM3Tuq0wE9USV2si4cOy91t2fx3yKWzvDHR2yijVzXTleEjtahiX
         Fwo1iI9uJX8frCskmnDu9XFdu9wcfhBVJrim3eIBjC6htAIOI7Tq3H4Z0ntPwsNlbv5X
         M9bDtFI+ClDUOG8OBGzylwA8QTdTGudz0Qt6wRVkEB7Z4zyrJp8exahHQCDgOigAgZ1U
         n/XWtoNFqog9CuvHvQLWKxPL96LXaPkDiyT8H78PcTL9Wh997+zNlOgssiJy9w+tXyiN
         Yj5A==
X-Forwarded-Encrypted: i=1; AL+hErGb3X+JfSfOppvcPr9o+jbvSbcNWiWOGZbIwYHMIE3kFHu+Q6Ns8LcJ6ldhXAm0dEGYeukTECR+nA5PqGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVDPXoXCIqnK4uGlY6Bw1w+yJGwSrYN69RgpnIr25xszvnXsK6
	LQvh4Io1kndtNNyYuYt06/U1L/wZoT6HJU32obwD2mSEULlgBT+2QUz4tiK1oy+/ytM=
X-Gm-Gg: AZFdTZcidN6G12B5nqoZvejWoV/1KGxhx11D1CMo5ACjJWikItr9Dq7Gb3vWe4+uJSo
	+RXqufVCYsnvHLjbdtxKIR3wC+bLnTGckeIFgUZHLEVNEdiJxE1uA0V/0wremLVdVqTC1covN8K
	DJTYR24T9uB5WFpXwOvJ936QhPi0N0lyLOr03r+ulSKTXZbbmXfMVF8SvRCf5M7viWlbrZ97qHt
	wTco86cfPCabiXwFd1pGOTcItB12zHQC2Cqy4voY0qWZLaKVtvxJng0Kums9KDrxXE5iQmxoWSs
	j+xCryV7JV5PpUrRy/Dfk02eMyW2ggOIDmRCIISpaGt+2lHUMoukg+erORaHb85KwY/eKg6VQq8
	ZMvBmlKiHNO9G3SOH52Za9bx1S+yiruJdd7sfhRttW6w7lYQI/ggvxDReWx0W9Te+F6aXrnJc2o
	AZSq6lr/YdjTbX36jOsaqG/WGCRlbYcBZHxLjodfEe53cwv2kuNGb+JB2RxU+2IDkO1aH4pJE1v
	C5NX1eJonrVslcwrm/oqxb/Arb7jqFnRDpvEZs/IaQS39YhY0EfDa85jD8gLsB2Qrhn6MOk0ryw
	+PWPZqYoIIhE/5vxp/x2O/J56UooCNY09gsOqPMVStZiKM7Itl7q4zHYG1zVwhb/j8X9Vku8ckM
	Bj4tU1kho6+Z1O8FLQ1XQya/mTS6jDUhaM768bbXR2hYPP0LnvwveQUPhWURBXA==
X-Received: by 2002:a17:907:d716:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c56bfc86c2fmr43379566b.38.1797564529584;
        Thu, 17 Dec 2026 19:28:49 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:49 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next v2 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
Date: Fri, 18 Dec 2026 06:29:15 +0300
Message-ID: <20261218032916.44339-6-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

Previously netxen_nic_xmit_frame() mapped all SKB fragments into
pbuf->frag_array[] via netxen_map_tx_skb(), then performed a second loop
over pbuf->frag_array[] with i % 4 and a switch(k) to populate TX
hardware descriptors. Meanwhile netxen_process_cmd_ring() zeroed every
frag->dma field on TX completion, and netxen_release_tx_buffers() relied
on frag_array[0].dma != 0.

Map the linear head directly into first_desc and populate paged fragment
descriptors in the same pass (skipping the fragment loop altogether for
linear packets). Establish the invariant that cmd_buf->skb != NULL
exclusively tracks live DMA mappings:
- netxen_nic_xmit_frame() assigns pbuf->skb only after all fragments map
  successfully (all other writers already set skb = NULL).
- netxen_release_tx_buffers() gates unmapping on cmd_buf->skb != NULL.
- netxen_process_cmd_ring() skips zeroing frag->dma on completion.

These three changes are interdependent and must stay together.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (8s):
  Before: ping min/avg 0.334/0.553 ms, TX4 896 Mbps, RX4 639 Mbps
  After:  ping min/avg 0.277/0.396 ms, TX4 906 Mbps, RX4 647 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  |  28 ++---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 108 +++++++-----------
 2 files changed, 53 insertions(+), 83 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index b94871cd3ae5..ffda9703612d 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -123,25 +123,21 @@ void netxen_release_tx_buffers(struct netxen_adapter *adapter)
 	spin_lock_bh(&adapter->tx_clean_lock);
 	cmd_buf = tx_ring->cmd_buf_arr;
 	for (i = 0; i < tx_ring->num_desc; i++) {
-		buffrag = cmd_buf->frag_array;
-		if (buffrag->dma) {
-			dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
-					 buffrag->length, DMA_TO_DEVICE);
-			buffrag->dma = 0ULL;
+		if (!cmd_buf->skb) {
+			cmd_buf++;
+			continue;
 		}
+		buffrag = cmd_buf->frag_array;
+		dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
+				 buffrag->length, DMA_TO_DEVICE);
 		for (j = 1; j < cmd_buf->frag_count; j++) {
 			buffrag++;
-			if (buffrag->dma) {
-				dma_unmap_page(&adapter->pdev->dev,
-					       buffrag->dma, buffrag->length,
-					       DMA_TO_DEVICE);
-				buffrag->dma = 0ULL;
-			}
-		}
-		if (cmd_buf->skb) {
-			dev_kfree_skb_any(cmd_buf->skb);
-			cmd_buf->skb = NULL;
+			dma_unmap_page(&adapter->pdev->dev,
+				       buffrag->dma, buffrag->length,
+				       DMA_TO_DEVICE);
 		}
+		dev_kfree_skb_any(cmd_buf->skb);
+		cmd_buf->skb = NULL;
 		cmd_buf++;
 	}
 	spin_unlock_bh(&adapter->tx_clean_lock);
@@ -1764,12 +1760,10 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 			frag = &buffer->frag_array[0];
 			dma_unmap_single(&pdev->dev, frag->dma, frag->length,
 					 DMA_TO_DEVICE);
-			frag->dma = 0ULL;
 			for (i = 1; i < buffer->frag_count; i++) {
 				frag++;	/* Get the next frag */
 				dma_unmap_page(&pdev->dev, frag->dma,
 					       frag->length, DMA_TO_DEVICE);
-				frag->dma = 0ULL;
 			}
 
 			adapter->stats.xmitfinished++;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index c41f48e9625d..91f06ec2938b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -1966,56 +1966,6 @@ netxen_tso_check(struct net_device *netdev,
 	barrier();
 }
 
-static int
-netxen_map_tx_skb(struct pci_dev *pdev,
-		struct sk_buff *skb, struct netxen_cmd_buffer *pbuf)
-{
-	struct netxen_skb_frag *nf;
-	skb_frag_t *frag;
-	int i, nr_frags;
-	dma_addr_t map;
-
-	nr_frags = skb_shinfo(skb)->nr_frags;
-	nf = &pbuf->frag_array[0];
-
-	map = dma_map_single(&pdev->dev, skb->data, skb_headlen(skb),
-			     DMA_TO_DEVICE);
-	if (dma_mapping_error(&pdev->dev, map))
-		goto out_err;
-
-	nf->dma = map;
-	nf->length = skb_headlen(skb);
-
-	for (i = 0; i < nr_frags; i++) {
-		frag = &skb_shinfo(skb)->frags[i];
-		nf = &pbuf->frag_array[i+1];
-
-		map = skb_frag_dma_map(&pdev->dev, frag, 0, skb_frag_size(frag),
-				       DMA_TO_DEVICE);
-		if (dma_mapping_error(&pdev->dev, map))
-			goto unwind;
-
-		nf->dma = map;
-		nf->length = skb_frag_size(frag);
-	}
-
-	return 0;
-
-unwind:
-	while (--i >= 0) {
-		nf = &pbuf->frag_array[i+1];
-		dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
-		nf->dma = 0ULL;
-	}
-
-	nf = &pbuf->frag_array[0];
-	dma_unmap_single(&pdev->dev, nf->dma, skb_headlen(skb), DMA_TO_DEVICE);
-	nf->dma = 0ULL;
-
-out_err:
-	return -ENOMEM;
-}
-
 static inline void
 netxen_clear_cmddesc(u64 *desc)
 {
@@ -2029,12 +1979,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 	struct netxen_adapter *adapter = netdev_priv(netdev);
 	struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
 	struct netxen_cmd_buffer *pbuf;
-	struct netxen_skb_frag *buffrag;
+	struct netxen_skb_frag *nf;
 	struct cmd_desc_type0 *hwdesc, *first_desc;
 	struct pci_dev *pdev;
-	int i, k;
+	int i, k, nr_frags;
 	int delta = 0;
 	skb_frag_t *frag;
+	dma_addr_t map;
+	unsigned int headlen, len;
 
 	u32 producer;
 	int frag_count;
@@ -2071,24 +2023,37 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 	pbuf = &tx_ring->cmd_buf_arr[producer];
 
 	pdev = adapter->pdev;
+	nr_frags = frag_count - 1;
+	headlen = skb_headlen(skb);
 
-	if (netxen_map_tx_skb(pdev, skb, pbuf))
+	map = dma_map_single(&pdev->dev, skb->data, headlen, DMA_TO_DEVICE);
+	if (dma_mapping_error(&pdev->dev, map))
 		goto drop_packet;
 
-	pbuf->skb = skb;
-	pbuf->frag_count = frag_count;
+	pbuf->frag_array[0].dma = map;
+	pbuf->frag_array[0].length = headlen;
 
 	first_desc = hwdesc = &tx_ring->desc_head[producer];
-	netxen_clear_cmddesc((u64 *)hwdesc);
+	netxen_clear_cmddesc((u64 *)first_desc);
 
 	netxen_set_tx_frags_len(first_desc, frag_count, skb->len);
 	netxen_set_tx_port(first_desc, adapter->portnum);
+	first_desc->buffer_length[0] = cpu_to_le16(headlen);
+	first_desc->addr_buffer1 = cpu_to_le64(map);
 
-	for (i = 0; i < frag_count; i++) {
+	for (i = 0; i < nr_frags; i++) {
+		frag = &skb_shinfo(skb)->frags[i];
+		len = skb_frag_size(frag);
+		map = skb_frag_dma_map(&pdev->dev, frag, 0, len, DMA_TO_DEVICE);
+		if (dma_mapping_error(&pdev->dev, map))
+			goto unwind;
 
-		k = i % 4;
+		nf = &pbuf->frag_array[i + 1];
+		nf->dma = map;
+		nf->length = len;
 
-		if ((k == 0) && (i > 0)) {
+		k = (i + 1) & 3;
+		if (k == 0) {
 			/* move to next desc.*/
 			producer = get_next_index(producer, num_txd);
 			hwdesc = &tx_ring->desc_head[producer];
@@ -2096,25 +2061,28 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 			tx_ring->cmd_buf_arr[producer].skb = NULL;
 		}
 
-		buffrag = &pbuf->frag_array[i];
-
-		hwdesc->buffer_length[k] = cpu_to_le16(buffrag->length);
+		hwdesc->buffer_length[k] = cpu_to_le16(len);
 		switch (k) {
 		case 0:
-			hwdesc->addr_buffer1 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer1 = cpu_to_le64(map);
 			break;
 		case 1:
-			hwdesc->addr_buffer2 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer2 = cpu_to_le64(map);
 			break;
 		case 2:
-			hwdesc->addr_buffer3 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer3 = cpu_to_le64(map);
 			break;
 		case 3:
-			hwdesc->addr_buffer4 = cpu_to_le64(buffrag->dma);
+			hwdesc->addr_buffer4 = cpu_to_le64(map);
 			break;
 		}
 	}
 
+	/* Only commit skb after all DMA mappings succeed; skb != NULL
+	 * tracks live mappings for netxen_release_tx_buffers().
+	 */
+	pbuf->skb = skb;
+	pbuf->frag_count = frag_count;
 	tx_ring->producer = get_next_index(producer, num_txd);
 
 	netxen_tso_check(netdev, tx_ring, first_desc, skb);
@@ -2126,6 +2094,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 
 	return NETDEV_TX_OK;
 
+unwind:
+	while (--i >= 0) {
+		nf = &pbuf->frag_array[i + 1];
+		dma_unmap_page(&pdev->dev, nf->dma, nf->length, DMA_TO_DEVICE);
+	}
+	dma_unmap_single(&pdev->dev, pbuf->frag_array[0].dma,
+			 headlen, DMA_TO_DEVICE);
+
 drop_packet:
 	adapter->stats.txdropped++;
 	dev_kfree_skb_any(skb);
-- 
2.55.0

