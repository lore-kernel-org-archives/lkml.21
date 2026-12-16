Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401379;
	b=iN65wQMBuTcT0YQbZKtxSbHLTdsOziiLORRc++wGYvVT4CMigSAugPiG5IE9WyOhFGNx
	 9uvKhwGdGTpKTvP4rU6VxmBcRpVg1cUGznp96To87EQpBwLKGmfkTXwMzu7E0Y9S2PKfe
	 d6Z6T25zl5xvDgT3V1HgDmM/yx1Mjrcv6S2VKlaET20fMVkRgzZh+QUcoCzOL3SVT/f/6
	 ihfTbEQRg2/2E/vWiAZeng6YOlQMJ097KlZK8w0vjVUe4B8la0zEoks7OgMe4Vj+8gh/N
	 R1MVjOgNnPG+7wsInO12FEaD3BUNyoo7O9SMEcF04EbX8NpxNUorQweUd8GYn+MZV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401379;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hhwO8+HHq9lNKS3W+WyL2ormOb2EAT4Lq2unoFXzDRA=;
	b=LPQ2BtXyrbxcYoAdWcsK0G+Itsv3qCZnEGiqnlY0+5X7MAKnru7FguQ2ZXv6BD4q49oW
	 kNsgcDZ+zfMN6EDXWU5zo1ixWaI+JD3HUF1uu5QQN+cTBrGkG5AsIddqoORUDrLJLa9ju
	 l/0Lmb/N4PQbEAinD7DUQV08zvn0dMUzXLRLV8sl4SpC0nOKUXMNMwdVAnZSStBNLrWkJ
	 bmgtw57rUcACIP8XTujSPv3o24Dc6jALBZp5GDCpy2iuSXaJveMrCYQWAggv4U0g72Npr
	 uoB80+DuHINdpeHaoVf2XaRBoE9VWP8NtNo/bBPsW/dH9RZ1KvIc6/Zt0D4IilNaxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KVowcOM1;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66D5606A31D;
	Wed, 16 Dec 2026 06:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KVowcOM1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hh
	wO8+HHq9lNKS3W+WyL2ormOb2EAT4Lq2unoFXzDRA=; b=KVowcOM1Etoxjvxau7
	Wax/4fNdhCYghJpVMsSBY4xHW4ubXlHzo7r6BAbDQmHa6OOl2nzsdl0oNPWURLku
	FAhYFn0jbD6VpcdsxRzZd2W8peB7RvmI3OBEB/FwGkHCR0Ww+O1ggpGX7AVHoN7e
	w+UcYmf83WfFTsGWEFjAcJ0gQ=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3PzAPKyJrHUuhLQ--.6759S2;
	Wed, 16 Dec 2026 14:09:20 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] wifi: rtlwifi: pci: free TRX ring resources in err_free_rings
Date: Wed, 16 Dec 2026 14:09:21 +0800
Message-ID: <20261216060921.405-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PSgvCgD3PzAPKyJrHUuhLQ--.6759S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw4UXFyDXry7ArW3tw4ktFb_yoWxZFyUpF
	WYga1DKFy0yryUArWktF1fAF1YyF4rJa97W3y7Kw10kFWavFnYgF9Fkr42qFWUurWDWr4a
	vw4I9anxXr45WFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxZ2-UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9BAyIGsiKxAIDAAA3A

From: Yi Lu <amatri@whu.edu.cn>

TRX ring initialization can leak coherent DMA buffers and RX SKBs when
a descriptor ring fails the 0xFF alignment check or when RX ring setup
fails midway, and err_free_rings returns positive 1 instead of a
negative error code.

Record TX ring allocations before the alignment checks and release
partially initialized RX and TX rings via _rtl_pci_deinit_trx_ring() on
error with NULL checks on descriptor rings.

Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new drivers")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v2: https://lore.kernel.org/r/20261214074813.398-1-cod2643377464@163.com
v1: https://lore.kernel.org/r/20261213074634.379-1-cod2643377464@163.com
Changes in v3:
- Shorten commit message to focus on why the fix is needed (Ping-Ke Shih).
- Call _rtl_pci_deinit_trx_ring() in err_free_rings and minimize the
  diff in _rtl_pci_free_rx_ring() and _rtl_pci_init_tx_ring() (Ping-Ke Shih).

Changes in v2:
- Consolidate TX and RX ring error cleanup in err_free_rings (Ping-Ke Shih).
- Propagate negative ret from err_free_rings instead of returning 1.
 drivers/net/wireless/realtek/rtlwifi/pci.c | 76 +++++++++++-----------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index d3b79d0..26d9313 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -1164,12 +1164,17 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 	u32 nextdescaddress;
 	int i;
 
+	rtlpci->tx_ring[prio].entries = entries;
+
 	/* alloc tx buffer desc for new trx flow*/
 	if (rtlpriv->use_new_trx_flow) {
 		buffer_desc =
 		   dma_alloc_coherent(&rtlpci->pdev->dev,
 				      sizeof(*buffer_desc) * entries,
 				      &buffer_desc_dma, GFP_KERNEL);
+		rtlpci->tx_ring[prio].buffer_desc = buffer_desc;
+		if (buffer_desc)
+			rtlpci->tx_ring[prio].buffer_desc_dma = buffer_desc_dma;
 
 		if (!buffer_desc || (unsigned long)buffer_desc & 0xFF) {
 			pr_err("Cannot allocate TX ring (prio = %d)\n",
@@ -1177,9 +1182,6 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 			return -ENOMEM;
 		}
 
-		rtlpci->tx_ring[prio].buffer_desc = buffer_desc;
-		rtlpci->tx_ring[prio].buffer_desc_dma = buffer_desc_dma;
-
 		rtlpci->tx_ring[prio].cur_tx_rp = 0;
 		rtlpci->tx_ring[prio].cur_tx_wp = 0;
 	}
@@ -1187,17 +1189,16 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 	/* alloc dma for this ring */
 	desc = dma_alloc_coherent(&rtlpci->pdev->dev, sizeof(*desc) * entries,
 				  &desc_dma, GFP_KERNEL);
+	rtlpci->tx_ring[prio].desc = desc;
+	if (desc)
+		rtlpci->tx_ring[prio].dma = desc_dma;
 
 	if (!desc || (unsigned long)desc & 0xFF) {
 		pr_err("Cannot allocate TX ring (prio = %d)\n", prio);
 		return -ENOMEM;
 	}
 
-	rtlpci->tx_ring[prio].desc = desc;
-	rtlpci->tx_ring[prio].dma = desc_dma;
-
 	rtlpci->tx_ring[prio].idx = 0;
-	rtlpci->tx_ring[prio].entries = entries;
 	skb_queue_head_init(&rtlpci->tx_ring[prio].queue);
 
 	rtl_dbg(rtlpriv, COMP_INIT, DBG_LOUD, "queue:%d, ring_addr:%p\n",
@@ -1304,11 +1305,13 @@ static void _rtl_pci_free_tx_ring(struct ieee80211_hw *hw,
 	}
 
 	/* free dma of this ring */
-	dma_free_coherent(&rtlpci->pdev->dev,
-			  sizeof(*ring->desc) * ring->entries, ring->desc,
-			  ring->dma);
-	ring->desc = NULL;
-	if (rtlpriv->use_new_trx_flow) {
+	if (ring->desc) {
+		dma_free_coherent(&rtlpci->pdev->dev,
+				  sizeof(*ring->desc) * ring->entries,
+				  ring->desc, ring->dma);
+		ring->desc = NULL;
+	}
+	if (rtlpriv->use_new_trx_flow && ring->buffer_desc) {
 		dma_free_coherent(&rtlpci->pdev->dev,
 				  sizeof(*ring->buffer_desc) * ring->entries,
 				  ring->buffer_desc, ring->buffer_desc_dma);
@@ -1331,17 +1334,20 @@ static void _rtl_pci_free_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 		dma_unmap_single(&rtlpci->pdev->dev, *((dma_addr_t *)skb->cb),
 				 rtlpci->rxbuffersize, DMA_FROM_DEVICE);
 		kfree_skb(skb);
+		rtlpci->rx_ring[rxring_idx].rx_buf[i] = NULL;
 	}
 
 	/* free dma of this ring */
-	if (rtlpriv->use_new_trx_flow) {
+	if (rtlpriv->use_new_trx_flow &&
+	    rtlpci->rx_ring[rxring_idx].buffer_desc) {
 		dma_free_coherent(&rtlpci->pdev->dev,
 				  sizeof(*rtlpci->rx_ring[rxring_idx].buffer_desc) *
 				  rtlpci->rxringcount,
 				  rtlpci->rx_ring[rxring_idx].buffer_desc,
 				  rtlpci->rx_ring[rxring_idx].dma);
 		rtlpci->rx_ring[rxring_idx].buffer_desc = NULL;
-	} else {
+	} else if (!rtlpriv->use_new_trx_flow &&
+		   rtlpci->rx_ring[rxring_idx].desc) {
 		dma_free_coherent(&rtlpci->pdev->dev,
 				  sizeof(*rtlpci->rx_ring[rxring_idx].desc) *
 				  rtlpci->rxringcount,
@@ -1351,6 +1357,21 @@ static void _rtl_pci_free_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 	}
 }
 
+static int _rtl_pci_deinit_trx_ring(struct ieee80211_hw *hw)
+{
+	u32 i, rxring_idx;
+
+	/*free rx rings */
+	for (rxring_idx = 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_idx++)
+		_rtl_pci_free_rx_ring(hw, rxring_idx);
+
+	/*free tx rings */
+	for (i = 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++)
+		_rtl_pci_free_tx_ring(hw, i);
+
+	return 0;
+}
+
 static int _rtl_pci_init_trx_ring(struct ieee80211_hw *hw)
 {
 	struct rtl_pci *rtlpci = rtl_pcidev(rtl_pcipriv(hw));
@@ -1363,7 +1384,7 @@ static int _rtl_pci_init_trx_ring(struct ieee80211_hw *hw)
 	for (rxring_idx = 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_idx++) {
 		ret = _rtl_pci_init_rx_ring(hw, rxring_idx);
 		if (ret)
-			return ret;
+			goto err_free_rings;
 	}
 
 	for (i = 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++) {
@@ -1375,30 +1396,9 @@ static int _rtl_pci_init_trx_ring(struct ieee80211_hw *hw)
 	return 0;
 
 err_free_rings:
-	for (rxring_idx = 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_idx++)
-		_rtl_pci_free_rx_ring(hw, rxring_idx);
-
-	for (i = 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++)
-		if (rtlpci->tx_ring[i].desc ||
-		    rtlpci->tx_ring[i].buffer_desc)
-			_rtl_pci_free_tx_ring(hw, i);
-
-	return 1;
-}
-
-static int _rtl_pci_deinit_trx_ring(struct ieee80211_hw *hw)
-{
-	u32 i, rxring_idx;
-
-	/*free rx rings */
-	for (rxring_idx = 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_idx++)
-		_rtl_pci_free_rx_ring(hw, rxring_idx);
-
-	/*free tx rings */
-	for (i = 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++)
-		_rtl_pci_free_tx_ring(hw, i);
+	_rtl_pci_deinit_trx_ring(hw);
 
-	return 0;
+	return ret;
 }
 
 int rtl_pci_reset_trx_ring(struct ieee80211_hw *hw)
-- 
2.43.0

