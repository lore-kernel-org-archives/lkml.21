Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279251;
	b=V9+icEo5vswb9LX2xeMVSX6ZwFYSE6zZTtwCqZvs3R/VJffH8uuBzt75ZM/cIQPTOnYb
	 TXeGaJNjtBWiuKhzm3pDbF84hBQ5L0EJzajbKXF5zf/LiJsa3KoZmecNKATl0gxNPZkT+
	 Y4fYkwuss3FV+aNXnYSUc8LO71xajC9EttsciEptoB4P1FHsHx+8q3ccEpA5QplldXy8G
	 GwhLdrXf3+vV8k+eL/+S6ukULsVLiKZgrAmBH8pn19aC8s57e344te+wniN8BFUtc7FB1
	 zN7YgkYLpzXfumfYrztsL56dQx3zQXFXq74ZiFYJpebSwsXR57MQqB3anAi1kxinZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=am6TprTjHjP1P+3Ehj5GoLt6id39poRh5083+Ac5R/c=;
	b=nCA+gRu6HEJZz1EEAz3SAft5Um3/13bBbUQqooHiNTraurp010wBUjw9swPU1eRnwD2o
	 G1i60v+2IqGJUdRnP7CA5PCCGovnknrRkzLDbQZ2s3Om4WuTBd5wKl26dsH6qLYlSec3C
	 bl+pyBV4jY6ekEvUjTu3HLHCm9tUMcqrD9r+xBbP1Q3pyhQO2VF9usx1LG3qzgNaRgIJx
	 6CK/LFZ4e7H8oh1g19WVJ1Tt9ZRInYPMmCaWr7HxFFehWeAMRL9vjQqsgpesic/9sVyhY
	 TtMcjbS22a3eq+heUqv+oksF71Mm3u56g9emB1Gg88jd3Pks//M61e1hqX7KOadh8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R160SsQh;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FDB606A32C;
	Thu,  3 Dec 2026 06:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R160SsQh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=am
	6TprTjHjP1P+3Ehj5GoLt6id39poRh5083+Ac5R/c=; b=R160SsQhh4ZTEojB9k
	7o9mUsMvkdB+cTjaHjiESJRsDoxlINX/H1KMOaZwoz7C3gJObJg+xA/3Elb+Tzty
	gpq7EhFLR6sdMs5m0GskWLvkx/MMmW5UxaA8RsdnSeGZbUDyFm5i1Ad/3VzjIt1C
	Rfn2GgWoVMBHQexFmbWxnSAWw=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_3acCxFrkx5aMA--.29802S3;
	Thu, 03 Dec 2026 14:26:38 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: netdev@vger.kernel.org
Cc: chandrashekar.devegowda@intel.com,
	haijun.liu@mediatek.com,
	ricardo.martinez@linux.intel.com,
	loic.poulain@oss.qualcomm.com,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	zwq2226404116@163.com
Subject: [PATCH net 1/5] t7xx: validate PIT/BAT ids and restore failed RX BAT refill
Date: Thu,  3 Dec 2026 14:26:31 +0800
Message-ID: <0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796279181.git.zwq2226404116@163.com>
References: <cover.1796279181.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3_3acCxFrkx5aMA--.29802S3
X-Coremail-Antispam: 1Uf129KBjvAXoWfJrWUAFyxKr1DAr13GrWruFg_yoW8CrWfXo
	WfCr1Yg3WFqw17CrWDGF4j9w1rXws5A3y8Zw48Zan09FWDW345KFy7Gw43JFWkZw45KFW8
	GFyrG34UAay7CFsxn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTR58n7UUUUU
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9B4JYGsRC57zhgAA3Z

This is the DPMAIF RX data-path half of the v1.0.33 host checks. It
does not touch the control-message path.

A.1.a  A malformed PIT buffer_id was used as an array index before
       it was range-checked. Reject an out-of-range or empty BAT id
       without writing the occupancy bitmap.

A.1.c  A partial BAT refill left already-released slots off the free
       pool, so RX capacity shrank over time. Restore the unallocated
       tail of bat_release_rd_idx and retry via bat_pending_refill.

B.4    Modem PIT data could make skb_add_rx_frag() exceed MAX_SKB_FRAGS.
       Unmap and drop a bad payload, then still consume a valid BAT id.

B.5    A 32-bit DMA offset truncated a 64-bit address into the skb.
       Validate the range with u64 addresses before skb_put /
       skb_add_rx_frag.

A valid BAT id is always consumed after cleanup. An illegal id is not.
A.1.b (netif / ccmni_inst[]) is already handled in t7xx_ccmni_recv_skb().

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c    |   4 +-
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h    |   1 +
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c | 231 ++++++++++++++++-----
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h |   7 +-
 4 files changed, 190 insertions(+), 53 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c
index 7ff33c1d6ac7..a27b36ea7a8b 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c
@@ -326,14 +326,14 @@ static int t7xx_dpmaif_start(struct dpmaif_ctrl *dpmaif_ctrl)
 
 	bitmap_zero(dpmaif_ctrl->bat_req.bat_bitmap, dpmaif_ctrl->bat_req.bat_size_cnt);
 	buf_cnt = dpmaif_ctrl->bat_req.bat_size_cnt - 1;
-	ret = t7xx_dpmaif_rx_buf_alloc(dpmaif_ctrl, &dpmaif_ctrl->bat_req, 0, buf_cnt, true);
+	ret = t7xx_dpmaif_rx_buf_alloc(dpmaif_ctrl, &dpmaif_ctrl->bat_req, 0, buf_cnt, true, NULL);
 	if (ret) {
 		dev_err(dpmaif_ctrl->dev, "Failed to allocate RX buffer: %d\n", ret);
 		return ret;
 	}
 
 	buf_cnt = dpmaif_ctrl->bat_frag.bat_size_cnt - 1;
-	ret = t7xx_dpmaif_rx_frag_alloc(dpmaif_ctrl, &dpmaif_ctrl->bat_frag, buf_cnt, true);
+	ret = t7xx_dpmaif_rx_frag_alloc(dpmaif_ctrl, &dpmaif_ctrl->bat_frag, buf_cnt, true, NULL);
 	if (ret) {
 		dev_err(dpmaif_ctrl->dev, "Failed to allocate frag RX buffer: %d\n", ret);
 		goto err_free_normal_bat;
diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h
index 0ce4505e813d..58ae73213687 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h
@@ -86,6 +86,7 @@ struct dpmaif_bat_request {
 	unsigned int		bat_size_cnt;
 	unsigned int		bat_wr_idx;
 	unsigned int		bat_release_rd_idx;
+	unsigned int		bat_pending_refill;
 	void			*bat_skb;
 	unsigned int		pkt_buf_sz;
 	unsigned long		*bat_bitmap;
diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c
index 5af90ca6e063..aa7231f07939 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c
@@ -78,6 +78,79 @@ static unsigned int t7xx_normal_pit_bid(const struct dpmaif_pit *pit_info)
 	return value;
 }
 
+static void t7xx_dpmaif_drop_normal_slot(const struct dpmaif_rx_queue *rxq,
+					 unsigned int cur_bid)
+{
+	struct dpmaif_bat_request *bat_req = rxq->bat_req;
+	struct dpmaif_bat_skb *bat_skb = bat_req->bat_skb + cur_bid;
+	struct device *dev = rxq->dpmaif_ctrl->dev;
+
+	if (!bat_skb->skb)
+		return;
+
+	dma_unmap_single(dev, bat_skb->data_bus_addr, bat_skb->data_len,
+			 DMA_FROM_DEVICE);
+	dev_kfree_skb_any(bat_skb->skb);
+	bat_skb->skb = NULL;
+}
+
+static void t7xx_dpmaif_drop_frag_slot(const struct dpmaif_rx_queue *rxq,
+				       unsigned int cur_bid)
+{
+	struct dpmaif_bat_request *bat_frag = rxq->bat_frag;
+	struct dpmaif_bat_page *page_info = bat_frag->bat_skb + cur_bid;
+	struct device *dev = rxq->dpmaif_ctrl->dev;
+
+	if (!page_info->page)
+		return;
+
+	dma_unmap_page(dev, page_info->data_bus_addr, page_info->data_len,
+		       DMA_FROM_DEVICE);
+	put_page(page_info->page);
+	page_info->page = NULL;
+	page_info->offset = 0;
+	page_info->data_len = 0;
+}
+
+static bool t7xx_dpmaif_rx_data_range_valid(u64 data_addr, u64 base_addr,
+					    u32 data_len, u32 buffer_len,
+					    u32 *data_offset)
+{
+	u64 offset;
+
+	if (data_addr < base_addr)
+		return false;
+
+	offset = data_addr - base_addr;
+	if (offset > buffer_len || data_len > buffer_len - offset)
+		return false;
+
+	*data_offset = (u32)offset;
+	return true;
+}
+
+static void t7xx_dpmaif_restore_bat_release(struct dpmaif_bat_request *bat_req,
+					    unsigned int restore_cnt)
+{
+	unsigned long flags;
+	unsigned int i, index;
+
+	if (!restore_cnt)
+		return;
+
+	spin_lock_irqsave(&bat_req->mask_lock, flags);
+	index = bat_req->bat_release_rd_idx;
+	for (i = 0; i < restore_cnt; i++) {
+		if (!index)
+			index = bat_req->bat_size_cnt;
+		index--;
+		set_bit(index, bat_req->bat_bitmap);
+	}
+	bat_req->bat_release_rd_idx = index;
+	bat_req->bat_pending_refill = restore_cnt;
+	spin_unlock_irqrestore(&bat_req->mask_lock, flags);
+}
+
 static int t7xx_dpmaif_update_bat_wr_idx(struct dpmaif_ctrl *dpmaif_ctrl,
 					 const unsigned int q_num, const unsigned int bat_cnt)
 {
@@ -163,12 +236,15 @@ static void t7xx_unmap_bat_skb(struct device *dev, struct dpmaif_bat_skb *bat_sk
  * * -ERROR	- Error code.
  */
 int t7xx_dpmaif_rx_buf_alloc(struct dpmaif_ctrl *dpmaif_ctrl,
-			     const struct dpmaif_bat_request *bat_req,
+			     struct dpmaif_bat_request *bat_req,
 			     const unsigned int q_num, const unsigned int buf_cnt,
-			     const bool initial)
+			     const bool initial, unsigned int *allocated_cnt)
 {
 	unsigned int i, bat_cnt, bat_max_cnt, bat_start_idx;
-	int ret;
+	int ret, alloc_ret = 0;
+
+	if (allocated_cnt)
+		*allocated_cnt = 0;
 
 	if (!buf_cnt || buf_cnt > bat_req->bat_size_cnt)
 		return -EINVAL;
@@ -193,8 +269,10 @@ int t7xx_dpmaif_rx_buf_alloc(struct dpmaif_ctrl *dpmaif_ctrl,
 
 		cur_skb = (struct dpmaif_bat_skb *)bat_req->bat_skb + cur_bat_idx;
 		if (!cur_skb->skb &&
-		    !t7xx_alloc_and_map_skb_info(dpmaif_ctrl, bat_req->pkt_buf_sz, cur_skb))
+		    !t7xx_alloc_and_map_skb_info(dpmaif_ctrl, bat_req->pkt_buf_sz, cur_skb)) {
+			alloc_ret = -ENOMEM;
 			break;
+		}
 
 		cur_bat = (struct dpmaif_bat *)bat_req->bat_base + cur_bat_idx;
 		cur_bat->buffer_addr_ext = upper_32_bits(cur_skb->data_bus_addr);
@@ -202,12 +280,15 @@ int t7xx_dpmaif_rx_buf_alloc(struct dpmaif_ctrl *dpmaif_ctrl,
 	}
 
 	if (!i)
-		return -ENOMEM;
+		return alloc_ret ? alloc_ret : -ENOMEM;
 
 	ret = t7xx_dpmaif_update_bat_wr_idx(dpmaif_ctrl, q_num, i);
 	if (ret)
 		goto err_unmap_skbs;
 
+	if (allocated_cnt)
+		*allocated_cnt = i;
+
 	if (!initial) {
 		unsigned int hw_wr_idx;
 
@@ -224,11 +305,15 @@ int t7xx_dpmaif_rx_buf_alloc(struct dpmaif_ctrl *dpmaif_ctrl,
 		}
 	}
 
+	if (alloc_ret)
+		return alloc_ret;
+
 	return 0;
 
 err_unmap_skbs:
 	while (i--)
-		t7xx_unmap_bat_skb(dpmaif_ctrl->dev, bat_req->bat_skb, i);
+		t7xx_unmap_bat_skb(dpmaif_ctrl->dev, (struct dpmaif_bat_skb *)bat_req->bat_skb,
+				   (bat_start_idx + i) % bat_max_cnt);
 
 	return ret;
 }
@@ -279,7 +364,7 @@ static int t7xx_frag_bat_cur_bid_check(struct dpmaif_rx_queue *rxq,
 	struct dpmaif_bat_request *bat_frag = rxq->bat_frag;
 	struct dpmaif_bat_page *bat_page;
 
-	if (cur_bid >= DPMAIF_FRG_COUNT)
+	if (cur_bid >= bat_frag->bat_size_cnt)
 		return -EINVAL;
 
 	bat_page = bat_frag->bat_skb + cur_bid;
@@ -318,12 +403,16 @@ static void t7xx_unmap_bat_page(struct device *dev, struct dpmaif_bat_page *bat_
  * * -ERROR	- Error code.
  */
 int t7xx_dpmaif_rx_frag_alloc(struct dpmaif_ctrl *dpmaif_ctrl, struct dpmaif_bat_request *bat_req,
-			      const unsigned int buf_cnt, const bool initial)
+			      const unsigned int buf_cnt, const bool initial,
+			      unsigned int *allocated_cnt)
 {
 	unsigned int buf_space, cur_bat_idx = bat_req->bat_wr_idx;
 	struct dpmaif_bat_page *bat_skb = bat_req->bat_skb;
 	int ret = 0, i;
 
+	if (allocated_cnt)
+		*allocated_cnt = 0;
+
 	if (!buf_cnt || buf_cnt > bat_req->bat_size_cnt)
 		return -EINVAL;
 
@@ -376,6 +465,12 @@ int t7xx_dpmaif_rx_frag_alloc(struct dpmaif_ctrl *dpmaif_ctrl, struct dpmaif_bat
 
 	bat_req->bat_wr_idx = cur_bat_idx;
 
+	if (!i)
+		return -ENOMEM;
+
+	if (allocated_cnt)
+		*allocated_cnt = i;
+
 	if (!initial)
 		t7xx_dpmaif_dl_snd_hw_frg_cnt(&dpmaif_ctrl->hw_info, i);
 
@@ -392,32 +487,36 @@ int t7xx_dpmaif_rx_frag_alloc(struct dpmaif_ctrl *dpmaif_ctrl, struct dpmaif_bat
 
 static int t7xx_dpmaif_set_frag_to_skb(const struct dpmaif_rx_queue *rxq,
 				       const struct dpmaif_pit *pkt_info,
-				       struct sk_buff *skb)
+				       struct sk_buff *skb, unsigned int cur_bid)
 {
-	unsigned long long data_bus_addr, data_base_addr;
+	u64 data_bus_addr, data_base_addr;
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
 	struct device *dev = rxq->dpmaif_ctrl->dev;
 	struct dpmaif_bat_page *page_info;
-	unsigned int data_len;
-	int data_offset;
+	u32 data_len, data_offset;
 
-	page_info = rxq->bat_frag->bat_skb;
-	page_info += t7xx_normal_pit_bid(pkt_info);
+	page_info = rxq->bat_frag->bat_skb + cur_bid;
 
 	if (!page_info->page)
 		return -EINVAL;
 
-	if (shinfo->nr_frags >= MAX_SKB_FRAGS)
-		return -EINVAL;
-
-	dma_unmap_page(dev, page_info->data_bus_addr, page_info->data_len, DMA_FROM_DEVICE);
-
 	data_bus_addr = le32_to_cpu(pkt_info->pd.data_addr_h);
 	data_bus_addr = (data_bus_addr << 32) + le32_to_cpu(pkt_info->pd.data_addr_l);
 	data_base_addr = page_info->data_bus_addr;
-	data_offset = data_bus_addr - data_base_addr;
-	data_offset += page_info->offset;
 	data_len = FIELD_GET(PD_PIT_DATA_LEN, le32_to_cpu(pkt_info->header));
+
+	if (!t7xx_dpmaif_rx_data_range_valid(data_bus_addr, data_base_addr, data_len,
+					     page_info->data_len, &data_offset) ||
+	    shinfo->nr_frags >= MAX_SKB_FRAGS) {
+		dev_err_ratelimited(dev,
+				    "invalid frag: bid=%u addr=%llx base=%llx len=%u buf=%u nr_frags=%u\n",
+				    cur_bid, data_bus_addr, data_base_addr, data_len,
+				    page_info->data_len, shinfo->nr_frags);
+		return -EINVAL;
+	}
+
+	dma_unmap_page(dev, page_info->data_bus_addr, page_info->data_len, DMA_FROM_DEVICE);
+	data_offset += page_info->offset;
 	skb_add_rx_frag(skb, shinfo->nr_frags, page_info->page,
 			data_offset, data_len, page_info->data_len);
 
@@ -435,25 +534,32 @@ static int t7xx_dpmaif_get_frag(struct dpmaif_rx_queue *rxq,
 	int ret;
 
 	ret = t7xx_frag_bat_cur_bid_check(rxq, cur_bid);
-	if (ret < 0)
+	if (ret < 0) {
+		dev_err_ratelimited(rxq->dpmaif_ctrl->dev,
+				    "invalid frag BAT id: %u\n", cur_bid);
 		return ret;
+	}
 
-	ret = t7xx_dpmaif_set_frag_to_skb(rxq, pkt_info, skb_info->cur_skb);
+	ret = t7xx_dpmaif_set_frag_to_skb(rxq, pkt_info, skb_info->cur_skb, cur_bid);
 	if (ret < 0) {
 		dev_err(rxq->dpmaif_ctrl->dev, "Failed to set frag data to skb: %d\n", ret);
-		return ret;
+		t7xx_dpmaif_drop_frag_slot(rxq, cur_bid);
 	}
 
 	t7xx_dpmaif_set_bat_mask(rxq->bat_frag, cur_bid);
-	return 0;
+	return ret;
 }
 
 static int t7xx_bat_cur_bid_check(struct dpmaif_rx_queue *rxq, const unsigned int cur_bid)
 {
-	struct dpmaif_bat_skb *bat_skb = rxq->bat_req->bat_skb;
+	struct dpmaif_bat_request *bat_req = rxq->bat_req;
+	struct dpmaif_bat_skb *bat_skb;
+
+	if (cur_bid >= bat_req->bat_size_cnt)
+		return -EINVAL;
 
-	bat_skb += cur_bid;
-	if (cur_bid >= DPMAIF_BAT_COUNT || !bat_skb->skb)
+	bat_skb = bat_req->bat_skb + cur_bid;
+	if (!bat_skb->skb)
 		return -EINVAL;
 
 	return 0;
@@ -575,11 +681,12 @@ static int t7xx_dpmaif_pit_release_and_add(struct dpmaif_rx_queue *rxq)
 
 static int t7xx_dpmaif_bat_release_and_add(const struct dpmaif_rx_queue *rxq)
 {
-	unsigned int bid_cnt;
+	struct dpmaif_bat_request *bat_req = rxq->bat_req;
+	unsigned int bid_cnt, allocated_cnt = 0;
 	int ret;
 
-	bid_cnt = t7xx_dpmaif_avail_pkt_bat_cnt(rxq->bat_req);
-	if (bid_cnt < DPMAIF_BAT_CNT_THRESHOLD)
+	bid_cnt = t7xx_dpmaif_avail_pkt_bat_cnt(bat_req);
+	if (bid_cnt < DPMAIF_BAT_CNT_THRESHOLD && !bat_req->bat_pending_refill)
 		return 0;
 
 	ret = t7xx_dpmaif_release_bat_entry(rxq, bid_cnt, BAT_TYPE_NORMAL);
@@ -588,7 +695,13 @@ static int t7xx_dpmaif_bat_release_and_add(const struct dpmaif_rx_queue *rxq)
 		return ret;
 	}
 
-	ret = t7xx_dpmaif_rx_buf_alloc(rxq->dpmaif_ctrl, rxq->bat_req, rxq->index, bid_cnt, false);
+	ret = t7xx_dpmaif_rx_buf_alloc(rxq->dpmaif_ctrl, bat_req, rxq->index, bid_cnt,
+				       false, &allocated_cnt);
+	if (allocated_cnt < bid_cnt)
+		t7xx_dpmaif_restore_bat_release(bat_req, bid_cnt - allocated_cnt);
+	else
+		bat_req->bat_pending_refill = 0;
+
 	if (ret < 0)
 		dev_err(rxq->dpmaif_ctrl->dev, "Allocate new RX buffer failed: %d\n", ret);
 
@@ -597,11 +710,12 @@ static int t7xx_dpmaif_bat_release_and_add(const struct dpmaif_rx_queue *rxq)
 
 static int t7xx_dpmaif_frag_bat_release_and_add(const struct dpmaif_rx_queue *rxq)
 {
-	unsigned int bid_cnt;
+	struct dpmaif_bat_request *bat_frag = rxq->bat_frag;
+	unsigned int bid_cnt, allocated_cnt = 0;
 	int ret;
 
-	bid_cnt = t7xx_dpmaif_avail_pkt_bat_cnt(rxq->bat_frag);
-	if (bid_cnt < DPMAIF_BAT_CNT_THRESHOLD)
+	bid_cnt = t7xx_dpmaif_avail_pkt_bat_cnt(bat_frag);
+	if (bid_cnt < DPMAIF_BAT_CNT_THRESHOLD && !bat_frag->bat_pending_refill)
 		return 0;
 
 	ret = t7xx_dpmaif_release_bat_entry(rxq, bid_cnt, BAT_TYPE_FRAG);
@@ -610,7 +724,14 @@ static int t7xx_dpmaif_frag_bat_release_and_add(const struct dpmaif_rx_queue *rx
 		return ret;
 	}
 
-	return t7xx_dpmaif_rx_frag_alloc(rxq->dpmaif_ctrl, rxq->bat_frag, bid_cnt, false);
+	ret = t7xx_dpmaif_rx_frag_alloc(rxq->dpmaif_ctrl, bat_frag, bid_cnt, false,
+					&allocated_cnt);
+	if (allocated_cnt < bid_cnt)
+		t7xx_dpmaif_restore_bat_release(bat_frag, bid_cnt - allocated_cnt);
+	else
+		bat_frag->bat_pending_refill = 0;
+
+	return ret;
 }
 
 static void t7xx_dpmaif_parse_msg_pit(const struct dpmaif_rx_queue *rxq,
@@ -627,24 +748,32 @@ static void t7xx_dpmaif_parse_msg_pit(const struct dpmaif_rx_queue *rxq,
 
 static int t7xx_dpmaif_set_data_to_skb(const struct dpmaif_rx_queue *rxq,
 				       const struct dpmaif_pit *pkt_info,
-				       struct dpmaif_cur_rx_skb_info *skb_info)
+				       struct dpmaif_cur_rx_skb_info *skb_info,
+				       unsigned int cur_bid)
 {
-	unsigned long long data_bus_addr, data_base_addr;
+	u64 data_bus_addr, data_base_addr;
 	struct device *dev = rxq->dpmaif_ctrl->dev;
 	struct dpmaif_bat_skb *bat_skb;
-	unsigned int data_len;
+	u32 data_len, data_offset;
 	struct sk_buff *skb;
-	int data_offset;
 
-	bat_skb = rxq->bat_req->bat_skb;
-	bat_skb += t7xx_normal_pit_bid(pkt_info);
-	dma_unmap_single(dev, bat_skb->data_bus_addr, bat_skb->data_len, DMA_FROM_DEVICE);
+	bat_skb = rxq->bat_req->bat_skb + cur_bid;
 
 	data_bus_addr = le32_to_cpu(pkt_info->pd.data_addr_h);
 	data_bus_addr = (data_bus_addr << 32) + le32_to_cpu(pkt_info->pd.data_addr_l);
 	data_base_addr = bat_skb->data_bus_addr;
-	data_offset = data_bus_addr - data_base_addr;
 	data_len = FIELD_GET(PD_PIT_DATA_LEN, le32_to_cpu(pkt_info->header));
+
+	if (!t7xx_dpmaif_rx_data_range_valid(data_bus_addr, data_base_addr, data_len,
+					     bat_skb->data_len, &data_offset)) {
+		dev_err_ratelimited(dev,
+				    "invalid pkt: bid=%u addr=%llx base=%llx len=%u buf=%u\n",
+				    cur_bid, data_bus_addr, data_base_addr, data_len,
+				    bat_skb->data_len);
+		return -EINVAL;
+	}
+
+	dma_unmap_single(dev, bat_skb->data_bus_addr, bat_skb->data_len, DMA_FROM_DEVICE);
 	skb = bat_skb->skb;
 	skb->len = 0;
 	skb_reset_tail_pointer(skb);
@@ -652,6 +781,8 @@ static int t7xx_dpmaif_set_data_to_skb(const struct dpmaif_rx_queue *rxq,
 
 	if (skb->tail + data_len > skb->end) {
 		dev_err(dev, "No buffer space available\n");
+		dev_kfree_skb(skb);
+		bat_skb->skb = NULL;
 		return -ENOBUFS;
 	}
 
@@ -669,17 +800,20 @@ static int t7xx_dpmaif_get_rx_pkt(struct dpmaif_rx_queue *rxq,
 	int ret;
 
 	ret = t7xx_bat_cur_bid_check(rxq, cur_bid);
-	if (ret < 0)
+	if (ret < 0) {
+		dev_err_ratelimited(rxq->dpmaif_ctrl->dev,
+				    "invalid normal BAT id: %u\n", cur_bid);
 		return ret;
+	}
 
-	ret = t7xx_dpmaif_set_data_to_skb(rxq, pkt_info, skb_info);
+	ret = t7xx_dpmaif_set_data_to_skb(rxq, pkt_info, skb_info, cur_bid);
 	if (ret < 0) {
 		dev_err(rxq->dpmaif_ctrl->dev, "RX set data to skb failed: %d\n", ret);
-		return ret;
+		t7xx_dpmaif_drop_normal_slot(rxq, cur_bid);
 	}
 
 	t7xx_dpmaif_set_bat_mask(rxq->bat_req, cur_bid);
-	return 0;
+	return ret;
 }
 
 static int t7xx_dpmaifq_rx_notify_hw(struct dpmaif_rx_queue *rxq)
@@ -959,6 +1093,7 @@ int t7xx_dpmaif_bat_alloc(const struct dpmaif_ctrl *dpmaif_ctrl, struct dpmaif_b
 	bat_req->type = buf_type;
 	bat_req->bat_wr_idx = 0;
 	bat_req->bat_release_rd_idx = 0;
+	bat_req->bat_pending_refill = 0;
 
 	bat_req->bat_base = dma_alloc_coherent(dpmaif_ctrl->dev,
 					       bat_req->bat_size_cnt * sizeof(struct dpmaif_bat),
diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h
index f4e1b69ad426..d781c7dbfeef 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h
@@ -99,11 +99,12 @@ int t7xx_dpmaif_rxq_init(struct dpmaif_rx_queue *queue);
 void t7xx_dpmaif_rx_clear(struct dpmaif_ctrl *dpmaif_ctrl);
 int t7xx_dpmaif_bat_rel_wq_alloc(struct dpmaif_ctrl *dpmaif_ctrl);
 int t7xx_dpmaif_rx_buf_alloc(struct dpmaif_ctrl *dpmaif_ctrl,
-			     const struct dpmaif_bat_request *bat_req,
+			     struct dpmaif_bat_request *bat_req,
 			     const unsigned int q_num, const unsigned int buf_cnt,
-			     const bool initial);
+			     const bool initial, unsigned int *allocated_cnt);
 int t7xx_dpmaif_rx_frag_alloc(struct dpmaif_ctrl *dpmaif_ctrl, struct dpmaif_bat_request *bat_req,
-			      const unsigned int buf_cnt, const bool first_time);
+			      const unsigned int buf_cnt, const bool initial,
+			      unsigned int *allocated_cnt);
 void t7xx_dpmaif_rx_stop(struct dpmaif_ctrl *dpmaif_ctrl);
 void t7xx_dpmaif_irq_rx_done(struct dpmaif_ctrl *dpmaif_ctrl, const unsigned int que_mask);
 void t7xx_dpmaif_rxq_free(struct dpmaif_rx_queue *queue);
-- 
2.53.0

