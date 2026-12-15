Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325142;
	b=PIyax1z8rnB5HoLemM6x5sDqFHxIdTH5q+kOGbpkbfejnDP6+TdaAKecHoEssS97o3Hf
	 mHgnRtwolU9AOcV91xA/r/FwiKlBllJsD/tS/puwNZ5lyC/IVUJT1UocWOsZGDsgSG9gK
	 FdyWee0vZmPci5i5TNyrMEwRh+l6+haxDOiv11TUlydDJSgu74nq13ngQdUUurbP+HRTZ
	 YoDmW+8cPz9p+1tOdBx2Nz8CL92Gs+mEtI72xDc9rLvDuQ9d61RDCvs3Fu0FgtidiMNng
	 XG+v4C/4bbxtsEvNerH5TTRYTA9njxhkQ+kDSMaEsnRtpLiL6HFwsp8qHAVwT/HRVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
	b=W6MYDsq7vUGpcUWokU3sz8KmgT4DbRki423swb+zgAS8fV9ecpYVhdZ2w9o3zZ2Y5GXA
	 ARvPctSo+QXTeYOER+OoTHHH6bEcFXEte5gAdYRyssZliMNRk/SjZ4S2wC8fQ+/obRtMz
	 q6xo/LKFBeL2v4YcUqvVHaVcV0i4WbVD1KrskmrwfuktfBknVrJ0HBfGgWhcxuG8+sGl9
	 qQr6Z8oS3akPFqzS+u5kBDBr0bqF+pfZFGEuq/lUxXDmWnsNFGbK6gBFjTqT7RqGtQtwU
	 QtMODzexh+omXER5xEiQnCCZwaLUCK49zbq6SFJNlSHKh6CofrbzCfm/jRv+B9G0EEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYkSzPqK;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7DD606A6A5
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7DD606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYkSzPqK
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c527383d51eso84117266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325140; x=1797929940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
        b=yYkSzPqK20eIF39xIN8WA9SCvYmzNU7Ha8IKBUOCyhLMsJOk1eEqZrJmehqPVEIIQr
         XQ71361L9OPE5x0XBjp7u9RykZVnwMsWzR0cC8USHFC56hnF+Lhoyi+dk0Fi3Rdu+aPy
         0XLQkW41vlsfizDFBn+y7QHjRHBUjHFscmAHn3xl45ZHni3I8ejN4+z14Wy3zh/Vt5uU
         IBM4f0AKmPmQYloTqyq6soglbEr+w6miItXIWZWol0jnACnrTxk5Q16QXDDBfT4DiQwA
         gV+xrZS5AIZpBnt1wngE3UvnOj1nFrnoi2X2vcLxv36yjtD9Xj02IPrmr2GEd88nakQl
         eu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325140; x=1797929940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+pjJhc4U7uWl6EwFWVU9Ejtf0m17BqzID+6LeqrbHM=;
        b=BkJ3k7WGGYDFd5gI3vKj1B+NnrGscBTfLIweKuBRtXVYZViAdKU7bPD9KAztgmtfzi
         fpcZdPCqZ5BAxQAuy/79SL6fwLCtq4grz8Hn4lqi7KYSfCOGQufQ+1p7shcXOoDal1sl
         Ysy9ldFcvGnlbB7cD8o6c0kWiPDWXfjqUHGexnPGvvo3TCs1IYM8697jyRQTvhqtwlft
         itApXmuV4WZX7+XajOy3OrUnDDOIbmWhCGJBW0qLhtVWavi1/rOMbdKQnxggIfic2Ct8
         63qjt2SEoQqF7zDP0WsgKzNknqb95+PMCTj+LA95hQ9o4NKwAeyvThDEcrrBM4Oes8zw
         zLoA==
X-Forwarded-Encrypted: i=1; AL+hErHBBo4wH+FojZATu/KZ6ofhAxKYeu1laG3gyqfsGXwHh6R6L5iCvoqSJwpUCF5cMnxuoysp6i8Mx/6TImw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBUyqSl7GHNSckiey852da28WHddv8IcL8MsmtO4MO4N6LlemH
	gmMvk3AGU0Dbr43EV7812ApsvL08U2n68pQ9Eh9yJKd+AJGAwJUgmvAH
X-Gm-Gg: AZFdTZc5u+yyLGonL7zBGyUvMRQcP15n2NppgrbEEKvKl+XHeNAmcxvvA63hmmkHpwT
	DWQZe+kBZxwDEGj/ZNtR5XLxuPd9UvFDkpad/kIlGCYc5CZ+FW9680UEMJS5QngwbfSMot3SyS1
	uXgqFnCqQfdr56yB9kRt0Vm2owE4504cwxxtnDUKIxKZZcOhui8gtAltiozDHEpsehGbECUZrEq
	Y8R4JHW5VjPS2CeLjIsax5BAeflVCJo+q/8k8BkeSvJwGbaPP3fsXqmoubNwr27kv5/qFjmmkWz
	5+nU8RsQWqhxPgYErmI8yDJRx6vUC5SxFScFsnLMDNhh6M6yHhrwkY7xScNYjW1jmXXMnFqnaKz
	P4vcsC+TxiFLWxUdrJ8+0NaTmtPGLULU0I//3u0zr3TgfwrDdZDKfyGVN6CbTtzDSlssZXR0mZ1
	N7NQRzGS8HeGZGIgWoNoNfQn3X8cjAkZPgwcRBdvq/cuKeRc3R9RQAIDRQrHLYtVhvu581rP95T
	n+CdpsrzE8vgK7fWdnXJ/ludaOCfvT4nM8u9qG7f6D++vhVdpxdPo98mKfM28GMDlSa5fo1hwIQ
	f7BDimZFNFQfXVZXNZIZHHsswVP0ApVDOXIlZGyWkayECOiPGRJbkZL3kHZKS3uYTYRbtgTfrMT
	Ib3CKnMw0P4DXYVATKYli2eDcHnaQ3oL3DBhLUBST
X-Received: by 2002:a17:907:728d:b0:c56:5a5f:fa38 with SMTP id a640c23a62f3a-c565a6060a2mr58170166b.14.1797325140270;
        Tue, 15 Dec 2026 00:59:00 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:59:00 -0800 (PST)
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
Subject: [PATCH net-next 5/6] netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
Date: Tue, 15 Dec 2026 11:59:12 +0300
Message-ID: <20261215085913.21936-6-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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
frag->dma field on TX completion even though cmd_buf->skb alone tracks
live TX buffers.

Map the linear head directly into first_desc and populate paged fragment
descriptors in the same pass (skipping the fragment loop altogether for
linear packets). Gate netxen_release_tx_buffers() on cmd_buf->skb so
the TX completion hot path no longer zeroes frag->dma entries.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (8s iperf3 + 40-packet ping, back-to-back A/B vs P1-P4):

  Test (eth2 -> 192.168.5.1)    Before (P1-P4)       After (P1-P5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg      0.334/0.553 ms       0.277/0.396 ms
  iperf3 TX 1 stream (8s recv)   628 Mbps             722 Mbps (+15.0%)
  iperf3 RX 1 stream (8s -R)     389 Mbps             615 Mbps
  iperf3 TX 4 streams (8s recv)  896 Mbps             906 Mbps
  iperf3 RX 4 streams (8s -R)    639 Mbps             647 Mbps

Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
(2 retr), RX4 655 (P1-P4) -> 673 Mbps.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  |  28 ++---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 105 +++++++-----------
 2 files changed, 50 insertions(+), 83 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index c8b383be1897..3779bf38c66d 100644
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
@@ -1763,12 +1759,10 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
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
index 62a265f577bb..694d2589dddc 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -1964,56 +1964,6 @@ netxen_tso_check(struct net_device *netdev,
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
@@ -2027,12 +1977,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
@@ -2069,24 +2021,37 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
@@ -2094,25 +2059,25 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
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
 
+	pbuf->skb = skb;
+	pbuf->frag_count = frag_count;
 	tx_ring->producer = get_next_index(producer, num_txd);
 
 	netxen_tso_check(netdev, tx_ring, first_desc, skb);
@@ -2124,6 +2089,14 @@ netxen_nic_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 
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

