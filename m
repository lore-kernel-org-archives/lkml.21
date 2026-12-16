Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391658;
	b=fA+MhkL/FNki97+Qj9C/osYdxS8gqK8gm7mh0glPP+rtEhVzo+sTjHm1H+n6KoYtYtjM
	 KZveg6F/Kz/HAk9qr0USs8FDbSrYTImnJcMYZ/uZRH5UogVznrrck5BIxcDm1lbRuo+oF
	 kbrIwtzthbIvR6EG5D2HchWGI34FSH2qdqc1VI9EPGPEqsLJ6LSU9KYvbHfgaQcPVdZSs
	 nLPslXCwkvVgG19WoyYz4YN7DAudhvtXM48WSKN8pEFCCo19/LLajh1d9a681VJSp/T3O
	 R6VMBUTHNtyHnq4+nllkA6z/V9hyEBtdXO6knRlcGJSBO+vhbLx16C4iYAhJf2WqhQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391658;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=x43h0W5q7lBurgRIfOmL9T2IGIMMSXii085vN04n+T4=;
	b=r8Mzd46M68j6GfRAVB6nd3LskpRY8US6ZkMEMI2YglIyES/yACZ4keVbVzIOr+P+aAWV
	 CxUvn6gBCTew5VpGti+2xp8iKMAnS+wWdpUxdnbCSu35+BUsDi654vq69YXjUcIjDdjee
	 iFjvT7AbrSWEgeFd2AR1l2xtksSFE+XbRP7BsCpgrmWhNuuelx6B9nQI/OFxZOqzTbKJo
	 9YX5mM7WRPASlr3vsHzcG8BJLLCwhIbLCc2uhT5ikgEYDikgpqii6/ky8aCMNtMlVhSX3
	 bILXUp89YiCF88jAqUxHg02SjfeDWKaLqUwpgAVQFJjYgUHuks6UylBji8z0E9V/vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nWJQRL18;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A350F606A321;
	Wed, 16 Dec 2026 03:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A350F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nWJQRL18
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=x43h0W5q7lBurgRIfOmL9T2IGIMMSXii085vN04n+T4=;
	b=nWJQRL18tKAgJ9ITc5iAp+DMg5v3AAAh/jMqvRfO3bXcyV0wg392Nb6qLf1jK1FVnCqYVpN2I
	lYRmfjKW0PhlZBOh05ycgavf0kNupx4gnapgt1Udp0vGqEfdJaj8RthdfjQsSXiX7Jidcdei2M9
	ZZXfzDH8l0xSNEMQSAAfEkc=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jpzpC0n7MzmV89;
	Wed, 16 Dec 2026 11:25:55 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 3B65640586;
	Wed, 16 Dec 2026 11:27:34 +0800 (CST)
Received: from localhost.huawei.com (10.90.31.46) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 11:27:33 +0800
From: Jijie Shao <shaojijie@huawei.com>
To: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>
CC: <shenjian15@huawei.com>, <liuyonglong@huawei.com>,
	<chenhao418@huawei.com>, <yangshuaisong@h-partners.com>,
	<ningwei15@huawei.com>, <fengzheng6@huawei.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <shaojijie@huawei.com>
Subject: [PATCH net-next 2/3] net: hibmcge: use coherent TX pool to avoid swiotlb bounce
Date: Wed, 16 Dec 2026 11:26:53 +0800
Message-ID: <20261216032654.2892229-3-shaojijie@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261216032654.2892229-1-shaojijie@huawei.com>
References: <20261216032654.2892229-1-shaojijie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo500018.china.huawei.com (7.202.195.199)

The hibmcge NIC is a 32-bit DMA device, so TX dma_map_single consumes
a swiotlb bounce buffer for every packet.  Under high traffic the
bounce pool exhausts and TX stalls permanently.

Add a pre-mapped coherent TX buffer pool (one entry per TX ring,
sized for the maximum frame length) and memcpy each frame into it
instead of calling dma_map_single, avoiding swiotlb consumption for
bounced frames.  Expose the bounce count as tx_bounce_cnt via
ethtool -S.

Frames are bounced only when skb->len is within the standard ethtool
tx_copybreak threshold: 0 disables bouncing, and the default (maximum
frame length) bounces every frame.  Because the pool is sized for the
maximum frame length, tx_copybreak can be changed while the interface
is running.

If the pool cannot be allocated, fall back to dma_map_single and warn,
so the interface still works.

Signed-off-by: Jijie Shao <shaojijie@huawei.com>
---
 .../ethernet/hisilicon/hibmcge/hbg_common.h   |  5 ++
 .../ethernet/hisilicon/hibmcge/hbg_ethtool.c  | 36 +++++++++
 .../net/ethernet/hisilicon/hibmcge/hbg_main.c |  1 +
 .../net/ethernet/hisilicon/hibmcge/hbg_txrx.c | 73 +++++++++++++++++--
 4 files changed, 110 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_common.h b/drivers/net/ethernet/hisilicon/hibmcge/hbg_common.h
index 9ca04909774d..acb2e17c62fc 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_common.h
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_common.h
@@ -55,6 +55,9 @@ struct hbg_buffer {
 	struct sk_buff *skb;
 	dma_addr_t skb_dma;
 	u32 skb_len;
+	void *tx_bounce_buf;
+	dma_addr_t tx_bounce_buf_dma;
+	bool tx_bounced;
 
 	struct page *page;
 	void *page_addr;
@@ -265,6 +268,7 @@ struct hbg_stats {
 
 	u64 tx_timeout_cnt;
 	u64 tx_dma_err_cnt;
+	u64 tx_bounce_cnt;
 
 	u64 np_link_fail_cnt;
 	u64 reset_fail_cnt;
@@ -286,6 +290,7 @@ struct hbg_priv {
 	struct hbg_stats stats;
 	unsigned long last_update_stats_time;
 	struct delayed_work service_task;
+	u32 tx_copybreak;
 };
 
 void hbg_err_reset_task_schedule(struct hbg_priv *priv);
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c
index 1d62ff913737..fc2e99a21dbf 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_ethtool.c
@@ -83,6 +83,7 @@ static const struct hbg_ethtool_stats hbg_ethtool_stats_info[] = {
 	HBG_STATS_REG_I(tx_excessive_length_drop_cnt,
 			HBG_REG_TX_EXCESSIVE_LENGTH_DROP_ADDR),
 	HBG_STATS_I(tx_dma_err_cnt),
+	HBG_STATS_I(tx_bounce_cnt),
 	HBG_STATS_I(tx_timeout_cnt),
 	HBG_STATS_I(reset_fail_cnt),
 };
@@ -475,6 +476,38 @@ hbg_ethtool_get_rmon_stats(struct net_device *netdev,
 	*ranges = hbg_rmon_ranges;
 }
 
+static int hbg_ethtool_get_tunable(struct net_device *dev,
+				   const struct ethtool_tunable *tunable,
+				   void *data)
+{
+	struct hbg_priv *priv = netdev_priv(dev);
+
+	if (tunable->id != ETHTOOL_TX_COPYBREAK)
+		return -EOPNOTSUPP;
+
+	*(u32 *)data = priv->tx_copybreak;
+	return 0;
+}
+
+static int hbg_ethtool_set_tunable(struct net_device *dev,
+				   const struct ethtool_tunable *tunable,
+				   const void *data)
+{
+	struct hbg_priv *priv = netdev_priv(dev);
+
+	if (tunable->id != ETHTOOL_TX_COPYBREAK)
+		return -EOPNOTSUPP;
+
+	if (*(u32 *)data > priv->dev_specs.max_frame_len) {
+		netdev_err(dev, "tx copybreak %u exceeds max %u\n",
+			   *(u32 *)data, priv->dev_specs.max_frame_len);
+		return -EINVAL;
+	}
+
+	priv->tx_copybreak = *(u32 *)data;
+	return 0;
+}
+
 static const struct ethtool_ops hbg_ethtool_ops = {
 	.get_link		= ethtool_op_get_link,
 	.get_link_ksettings	= phy_ethtool_get_link_ksettings,
@@ -492,6 +525,9 @@ static const struct ethtool_ops hbg_ethtool_ops = {
 	.get_eth_mac_stats	= hbg_ethtool_get_eth_mac_stats,
 	.get_eth_ctrl_stats	= hbg_ethtool_get_eth_ctrl_stats,
 	.get_rmon_stats		= hbg_ethtool_get_rmon_stats,
+	.get_tunable		= hbg_ethtool_get_tunable,
+	.set_tunable		= hbg_ethtool_set_tunable,
+
 };
 
 void hbg_ethtool_set_ops(struct net_device *netdev)
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
index 536f74f0dd84..09289d29cfc4 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
@@ -376,6 +376,7 @@ static void hbg_init_user_def(struct hbg_priv *priv)
 	pause_param->autoneg = priv->mac.pause_autoneg;
 	hbg_hw_get_pause_enable(priv, &pause_param->tx_pause,
 				&pause_param->rx_pause);
+	priv->tx_copybreak = priv->dev_specs.max_frame_len;
 }
 
 static int hbg_init(struct hbg_priv *priv)
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c
index 2ea025fd964f..f6204cec684d 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_txrx.c
@@ -70,6 +70,12 @@ static void hbg_dma_unmap(struct hbg_buffer *buffer)
 	buffer->skb_dma = 0;
 }
 
+static bool hbg_tx_use_bounce(struct hbg_priv *priv,
+			      struct hbg_buffer *buffer, u32 len)
+{
+	return buffer->tx_bounce_buf && len <= priv->tx_copybreak;
+}
+
 static void hbg_buffer_free_page(struct hbg_buffer *buffer)
 {
 	struct hbg_ring *ring = buffer->ring;
@@ -154,10 +160,17 @@ netdev_tx_t hbg_net_start_xmit(struct sk_buff *skb, struct net_device *netdev)
 	buffer = &ring->queue[ntu];
 	buffer->skb = skb;
 	buffer->skb_len = skb->len;
-	if (unlikely(hbg_dma_map(buffer))) {
-		buffer->skb = NULL;
-		dev_kfree_skb_any(skb);
-		return NETDEV_TX_OK;
+	buffer->tx_bounced = hbg_tx_use_bounce(priv, buffer, skb->len);
+	if (buffer->tx_bounced) {
+		memcpy(buffer->tx_bounce_buf, skb->data, skb->len);
+		buffer->skb_dma = buffer->tx_bounce_buf_dma;
+		priv->stats.tx_bounce_cnt++;
+	} else {
+		if (unlikely(hbg_dma_map(buffer))) {
+			buffer->skb = NULL;
+			dev_kfree_skb_any(skb);
+			return NETDEV_TX_OK;
+		}
 	}
 
 	buffer->state = HBG_TX_STATE_START;
@@ -184,7 +197,8 @@ static void hbg_buffer_free_skb(struct hbg_buffer *buffer)
 static void hbg_buffer_free(struct hbg_buffer *buffer)
 {
 	if (buffer->skb) {
-		hbg_dma_unmap(buffer);
+		if (!buffer->tx_bounced)
+			hbg_dma_unmap(buffer);
 		return hbg_buffer_free_skb(buffer);
 	}
 
@@ -571,6 +585,49 @@ static int hbg_ring_page_pool_init(struct hbg_priv *priv, struct hbg_ring *ring)
 	return ret;
 }
 
+static int hbg_ring_tx_bounce_init(struct hbg_priv *priv, struct hbg_ring *ring)
+{
+	dma_addr_t tx_buffer_dma;
+	void *tx_buffer;
+	u32 size;
+	u32 i;
+
+	size = SKB_DATA_ALIGN(hbg_spec_max_frame_len(priv, HBG_DIR_TX));
+	tx_buffer = dma_alloc_coherent(&priv->pdev->dev,
+				       ring->len * size,
+				       &tx_buffer_dma, GFP_KERNEL);
+	if (!tx_buffer)
+		return -ENOMEM;
+
+	for (i = 0; i < ring->len; i++) {
+		ring->queue[i].tx_bounce_buf = tx_buffer + i * size;
+		ring->queue[i].tx_bounce_buf_dma = tx_buffer_dma + i * size;
+	}
+
+	return 0;
+}
+
+static void hbg_ring_tx_bounce_uninit(struct hbg_priv *priv,
+				      struct hbg_ring *ring)
+{
+	u32 size;
+	u32 i;
+
+	if (!ring->queue->tx_bounce_buf)
+		return;
+
+	size = SKB_DATA_ALIGN(hbg_spec_max_frame_len(priv, HBG_DIR_TX));
+	dma_free_coherent(&priv->pdev->dev,
+			  ring->len * size,
+			  ring->queue->tx_bounce_buf,
+			  ring->queue->tx_bounce_buf_dma);
+
+	for (i = 0; i < ring->len; i++) {
+		ring->queue[i].tx_bounce_buf = NULL;
+		ring->queue[i].tx_bounce_buf_dma = 0;
+	}
+}
+
 static void hbg_ring_uninit(struct hbg_ring *ring)
 {
 	struct hbg_buffer *buffer;
@@ -590,6 +647,9 @@ static void hbg_ring_uninit(struct hbg_ring *ring)
 	}
 
 	hbg_ring_page_pool_destroy(ring);
+	if (ring->dir == HBG_DIR_TX)
+		hbg_ring_tx_bounce_uninit(ring->priv, ring);
+
 	dma_free_coherent(&ring->priv->pdev->dev,
 			  ring->len * sizeof(*ring->queue),
 			  ring->queue, ring->queue_dma);
@@ -641,6 +701,9 @@ static int hbg_ring_init(struct hbg_priv *priv, struct hbg_ring *ring,
 
 	if (dir == HBG_DIR_TX) {
 		netif_napi_add_tx(priv->netdev, &ring->napi, napi_poll);
+		if (hbg_ring_tx_bounce_init(priv, ring))
+			dev_warn(&priv->pdev->dev,
+				 "failed to init tx bounce buffer, using dma_map\n");
 	} else {
 		netif_napi_add(priv->netdev, &ring->napi, napi_poll);
 
-- 
2.33.0

