Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279255;
	b=kgjycfhWAfT0TaFt1qnpjdCDVEhtlKxiCNSL7CSwKNarlYuHWpO5woCvzJ+I+V8ArddD
	 kayDsVieJDL3NagcdU2oMgUv8k9LvdhT8f4/UI1yp5fzesccAbmt/Es6PWTdveY6viaTj
	 5PXqWHbeXTvvzC8fC/EfotB8Y39rvWaUk9+xB8C25EQacOYmNiw5CsD8ieJe3A8+wvRcR
	 l7c+GuipNA7kxjNGeFI8Oz+EEG/6Ginjnq/sZt5uSmafIUKDbhV+TtnhaXQGs1RBCpDV1
	 WElfkA/ljiYl+8le6mxeNHyWwTfTKz1lZRATARyTmWhD8xxVkzODPw8lLzRpCjbhxmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279255;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cbf0r2/WCJFCjOmqzeyKvTJXEG1CrgbH+lXsxk5Ok7g=;
	b=K9vq+pPhXg5mEZimvAdq9EIl3fXhGyUoDhJrzw2Wua+QCtQfrWPRp44XmOgUmFERnpc4
	 w4IevknAUAun3XYR8MqhHQjNhAeNyG0VlG0lROFW+RQZNInFMtiuiBtCHt1Cuv2tCl0nN
	 KD6eUwzXI+E26cpDDuHILbrXpWovh6YrqPE8ivpyBEDKcVAzZMMond9UNr/KHW1equ/4J
	 Dqj40aw0SD9cO8UhSMcdJnPA++Q7tQEGejzwBGSS0pn73btA2s65JCQrnUKu2Yi2R3sib
	 KSYizXp2Xipzy/7TzZSig0KBBUCSSpvQskCES1ZQqcyN1LV+fULEooxqMvAX4cMtb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AthbBZS2;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED3A606A33F;
	Thu,  3 Dec 2026 06:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED3A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AthbBZS2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cb
	f0r2/WCJFCjOmqzeyKvTJXEG1CrgbH+lXsxk5Ok7g=; b=AthbBZS2YJZmR+B+n3
	0DUMsbJN8JZI1N7vNibd5+OZv35Qz4VRmfR5cuEiaSdvBrt3A7fNXeb/iNftOODd
	+BJiXWr/ZpKy8x7n08vMfPuXFWBO18iMqMwgTM6ZDJ2pLwCfEJerlRspiGzAgvRL
	OJAhgU/aI43Md0+8KUIkc8qYM=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_3acCxFrkx5aMA--.29802S7;
	Thu, 03 Dec 2026 14:26:41 +0800 (CST)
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
Subject: [PATCH net 5/5] t7xx: fix handshake races and skb double-free on TX/RX
Date: Thu,  3 Dec 2026 14:26:35 +0800
Message-ID: <d100bc515f0499ef3178de8d6cb36ac3d052380b.1796279181.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3_3acCxFrkx5aMA--.29802S7
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWDAw1rWr48WF13GryfWFg_yoW3Cry3pa
	1UJa4ayrWkAa1kuw4UJrWIvF13uw4Ivay2gr1ak3s3Wr90yry5Cr4v9Fy2vF43AFsrWFW3
	Jr4Uta9rCF1jkrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_ApnNUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9AEKYWsRC6HzygAA33

This is the Fibocom handshake and skb-lifetime set. F.3 is not
copied here; CLDMA work UAF on stop is handled by the preceding
teardown patch.

F.1  MHCCIF can re-queue handshake work while the first run is
     still active. Mask ASYNC_MD_HK after queue_work. Do not add
     a second t7xx_cldma_stop() in the work: switch_cfg already
     stops CLDMA.

F.2  core_ap.ready can stay set across reset, so handshake work
     races t7xx_cldma_reset(). Clear AP handshake state, append
     AP_HS2_EXIT, and always drain handshake works then reset
     CLDMA even if the HS2_EXIT append fails.

F.4  A sleep-disable timeout after the skb is already in the
     CLDMA TX ring lets the caller and completion both free it.
     Wait for sleep-disable before publishing the skb.

F.5  Dedicated recv_skb that frees then returns an error makes
     CLDMA redeliver and free again. Return 0 after consume/drop.
     Stop AP CLDMA before switching to NORMAL ports on LINUX
     stage entry.

F.6  DPMAIF TX peek/unlink lets completion free an skb still on
     tx_skb_head. Dequeue before DRB insert and re-queue on
     failure.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/net/wwan/t7xx/t7xx_hif_cldma.c     | 15 +++++---------
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c |  5 +++--
 drivers/net/wwan/t7xx/t7xx_modem_ops.c     | 23 +++++++++++++++++++---
 drivers/net/wwan/t7xx/t7xx_port_proxy.c    |  3 ++-
 drivers/net/wwan/t7xx/t7xx_state_monitor.c |  1 +
 5 files changed, 31 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_cldma.c b/drivers/net/wwan/t7xx/t7xx_hif_cldma.c
index 622cb8ee0282..2074ad590f51 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_cldma.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_cldma.c
@@ -992,6 +992,11 @@ int t7xx_cldma_send_skb(struct cldma_ctrl *md_ctrl, int qno, struct sk_buff *skb
 	spin_unlock_irqrestore(&md_ctrl->cldma_lock, flags);
 
 	do {
+		if (!t7xx_pci_sleep_disable_complete(md_ctrl->t7xx_dev)) {
+			ret = -ETIMEDOUT;
+			break;
+		}
+
 		spin_lock_irqsave(&queue->ring_lock, flags);
 		tx_req = queue->tx_next;
 		if (queue->budget > 0 && !tx_req->skb) {
@@ -1002,11 +1007,6 @@ int t7xx_cldma_send_skb(struct cldma_ctrl *md_ctrl, int qno, struct sk_buff *skb
 			queue->tx_next = list_next_entry_circular(tx_req, gpd_ring, entry);
 			spin_unlock_irqrestore(&queue->ring_lock, flags);
 
-			if (!t7xx_pci_sleep_disable_complete(md_ctrl->t7xx_dev)) {
-				ret = -ETIMEDOUT;
-				break;
-			}
-
 			/* Protect the access to the modem for queues operations (resume/start)
 			 * which access shared locations by all the queues.
 			 * cldma_lock is independent of ring_lock which is per queue.
@@ -1019,11 +1019,6 @@ int t7xx_cldma_send_skb(struct cldma_ctrl *md_ctrl, int qno, struct sk_buff *skb
 		}
 		spin_unlock_irqrestore(&queue->ring_lock, flags);
 
-		if (!t7xx_pci_sleep_disable_complete(md_ctrl->t7xx_dev)) {
-			ret = -ETIMEDOUT;
-			break;
-		}
-
 		if (!t7xx_cldma_hw_queue_status(&md_ctrl->hw_info, qno, MTK_TX)) {
 			spin_lock_irqsave(&md_ctrl->cldma_lock, flags);
 			t7xx_cldma_hw_resume_queue(&md_ctrl->hw_info, qno, MTK_TX);
diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 236d632cf591..e1cb6e59c4cf 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -378,12 +378,13 @@ static int t7xx_txq_burst_send_skb(struct dpmaif_tx_queue *txq)
 	for (i = 0; i < DPMAIF_SKB_TX_BURST_CNT; i++) {
 		struct sk_buff *skb;
 
-		skb = skb_peek(&txq->tx_skb_head);
+		skb = skb_dequeue(&txq->tx_skb_head);
 		if (!skb)
 			break;
 
 		send_drb_cnt = t7xx_skb_drb_cnt(skb);
 		if (drb_remain_cnt < send_drb_cnt) {
+			skb_queue_head(&txq->tx_skb_head, skb);
 			drb_remain_cnt = t7xx_txq_drb_wr_available(txq);
 			continue;
 		}
@@ -394,11 +395,11 @@ static int t7xx_txq_burst_send_skb(struct dpmaif_tx_queue *txq)
 		if (ret < 0) {
 			dev_err(txq->dpmaif_ctrl->dev,
 				"Failed to add skb to device's ring: %d\n", ret);
+			skb_queue_head(&txq->tx_skb_head, skb);
 			break;
 		}
 
 		drb_cnt += send_drb_cnt;
-		skb_unlink(skb, &txq->tx_skb_head);
 	}
 
 	if (drb_cnt > 0)
diff --git a/drivers/net/wwan/t7xx/t7xx_modem_ops.c b/drivers/net/wwan/t7xx/t7xx_modem_ops.c
index e5065bf55bd6..31936a0406f4 100644
--- a/drivers/net/wwan/t7xx/t7xx_modem_ops.c
+++ b/drivers/net/wwan/t7xx/t7xx_modem_ops.c
@@ -115,6 +115,7 @@ int t7xx_pci_mhccif_isr(struct t7xx_pci_dev *t7xx_dev)
 		if ((md->exp_id & D2H_INT_ASYNC_MD_HK) && !(mask & D2H_INT_ASYNC_MD_HK)) {
 			md->exp_id &= ~D2H_INT_ASYNC_MD_HK;
 			queue_work(md->handshake_wq, &md->handshake_work);
+			t7xx_mhccif_mask_set(t7xx_dev, D2H_INT_ASYNC_MD_HK);
 		}
 	}
 	spin_unlock_bh(&md->exp_lock);
@@ -503,8 +504,10 @@ static int t7xx_core_reset(struct t7xx_modem *md)
 {
 	struct device *dev = &md->t7xx_dev->pdev->dev;
 	struct t7xx_fsm_ctl *ctl = md->fsm_ctl;
+	int ret;
 
 	md->core_md.ready = false;
+	md->core_ap.ready = false;
 
 	if (!ctl) {
 		dev_err(dev, "FSM is not initialized\n");
@@ -512,13 +515,19 @@ static int t7xx_core_reset(struct t7xx_modem *md)
 	}
 
 	if (md->core_md.handshake_ongoing) {
-		int ret = t7xx_fsm_append_event(ctl, FSM_EVENT_MD_HS2_EXIT, NULL, 0);
+		ret = t7xx_fsm_append_event(ctl, FSM_EVENT_MD_HS2_EXIT, NULL, 0);
+		if (ret)
+			dev_err(dev, "Failed to append MD HS2 exit: %d\n", ret);
+	}
 
+	if (md->core_ap.handshake_ongoing) {
+		ret = t7xx_fsm_append_event(ctl, FSM_EVENT_AP_HS2_EXIT, NULL, 0);
 		if (ret)
-			return ret;
+			dev_err(dev, "Failed to append AP HS2 exit: %d\n", ret);
 	}
 
 	md->core_md.handshake_ongoing = false;
+	md->core_ap.handshake_ongoing = false;
 	return 0;
 }
 
@@ -732,15 +741,23 @@ static struct t7xx_modem *t7xx_md_alloc(struct t7xx_pci_dev *t7xx_dev)
 int t7xx_md_reset(struct t7xx_pci_dev *t7xx_dev)
 {
 	struct t7xx_modem *md = t7xx_dev->md;
+	int ret;
 
 	md->md_init_finish = false;
 	md->exp_id = 0;
 	t7xx_fsm_reset(md);
+
+	ret = t7xx_core_reset(md);
+
+	cancel_work_sync(&md->handshake_work);
+	cancel_work_sync(&md->ap_handshake_work);
+
 	t7xx_cldma_reset(md->md_ctrl[CLDMA_ID_MD]);
 	t7xx_cldma_reset(md->md_ctrl[CLDMA_ID_AP]);
 	t7xx_port_proxy_reset(md->port_prox);
 	md->md_init_finish = true;
-	return t7xx_core_reset(md);
+
+	return ret;
 }
 
 /**
diff --git a/drivers/net/wwan/t7xx/t7xx_port_proxy.c b/drivers/net/wwan/t7xx/t7xx_port_proxy.c
index 4fc131f9632f..fa056f315562 100644
--- a/drivers/net/wwan/t7xx/t7xx_port_proxy.c
+++ b/drivers/net/wwan/t7xx/t7xx_port_proxy.c
@@ -398,7 +398,7 @@ int t7xx_port_proxy_recv_skb_from_dedicated_queue(struct cldma_queue *queue, str
 	port = &port_prox->ports[0];
 	if (WARN_ON_ONCE(port->port_conf->rxq_index != queue->index)) {
 		dev_kfree_skb_any(skb);
-		return -EINVAL;
+		return 0;
 	}
 
 	port_conf = port->port_conf;
@@ -406,6 +406,7 @@ int t7xx_port_proxy_recv_skb_from_dedicated_queue(struct cldma_queue *queue, str
 	if (ret < 0 && ret != -ENOBUFS) {
 		dev_err(port->dev, "drop on RX ch %d, %d\n", port_conf->rx_ch, ret);
 		dev_kfree_skb_any(skb);
+		return 0;
 	}
 
 	return ret;
diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
index 091d7cabd630..c284f971e347 100644
--- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
+++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
@@ -417,6 +417,7 @@ static void fsm_routine_start(struct t7xx_fsm_ctl *ctl, struct t7xx_fsm_command
 				break;
 			t7xx_cldma_hif_hw_init(md->md_ctrl[CLDMA_ID_AP]);
 			t7xx_cldma_hif_hw_init(md->md_ctrl[CLDMA_ID_MD]);
+			t7xx_cldma_stop(md->md_ctrl[CLDMA_ID_AP]);
 			t7xx_port_proxy_set_cfg(md, PORT_CFG_ID_NORMAL);
 			ret = fsm_routine_starting(ctl);
 			break;
-- 
2.53.0

