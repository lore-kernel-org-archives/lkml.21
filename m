Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234510;
	b=KAUegsm6Cb1xhtmyEGhhJavzO95Zieln4QxtSwvtoNn/L1CRQUb38GG+Go8S+3jNiEeY
	 oXUn4kO1DMcQSzoSPVQj4CvZIACd9O+NVAqJ1Ep4TEzy+enUzWqj5obAE8ol5Lauhnu9F
	 5ZYkhdF8AYngOVJ8+lCh0WzrFCCpY2DPJurJepVTXVrYSlzrP/OgqrvLXx3hnBsWvHxRz
	 jps6UwINrViPJvZruZuiMQv6KYCPlYVK22kEIRGv4M8xLdm6K7gTtCu1FT1IOMCvpxVOy
	 idqyId6QhfMcpH7TWCvkvoZv00OK6X3tUoX3LVPyi4ES4ESBOgrX7yPkEQxh6zH74kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234510;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jNBm7A3bHG/NBfWO3bPP0rbGRv7A6XX0oVxW3lC36As=;
	b=cM991//oT/yFWU1gg2Ndlya+ovWmk4vU5/0W1+u2sX+fE2+3QhdxH1gTO7Ks4oLQeiho
	 GwKrq0+1BAmlO93RjrD6HV+XzAN3fTfGwIrs0hSfIoQXRYQnxMcDpWnGUA1wcZtU85Ey3
	 ggo7C0ozYwet2IQB7bPO/cH/vm5SneSUSuTspsq3Mn4PdWxo/7+9P2UtV/nDe698zhM/f
	 8SKyylXYI4aOFBdPGpov/7HEupLNQfQ3QRettPL8qH3Dv25MeKzxaXjdOqsEt2+HBiuEz
	 /c6eMMmisM/59xgnZ9SJjwuwFAlsufz0eVnvjH0dwjDbetnRg4HZ4ZxYcyX86Y3gvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CqNJPbpu;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65F7606A692;
	Mon, 14 Dec 2026 07:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65F7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CqNJPbpu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jN
	Bm7A3bHG/NBfWO3bPP0rbGRv7A6XX0oVxW3lC36As=; b=CqNJPbpuqSDZ/Lwb4w
	eZlIquGl1kO8jcptfwEvcq08axmGjL/23UErBSLLJAQmAV9AxviXc239hEDs4rwV
	tsoqBdQkoIHcy6I9NIXURU+XMePG+QZOQ9oinYFv7hB1xWUSpp0PQ9pLGaSFMybw
	dbgT6v/54kdk/ZYe+0H9YQ/Y4=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f909nx9r4dRdOA--.16312S2;
	Mon, 14 Dec 2026 15:48:13 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] wifi: rtlwifi: pci: free TRX ring resources in err_free_rings
Date: Mon, 14 Dec 2026 15:48:13 +0800
Message-ID: <20261214074813.398-1-cod2643377464@163.com>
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
X-CM-TRANSID:_____wD3f909nx9r4dRdOA--.16312S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw4xtF4rGw48tFW7ArW5Jrb_yoW3Jr17pF
	WYgw4DtFy0y347Ar4DKF1fJr15AF48JF97Wry7Kw18CFWayFnYqFyDArW2qF95CrWDurWF
	vrs29wsrXr45Wa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jVbyAUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0h6Zh2sfnz5rPwAA3T

From: Yi Lu <amatri@whu.edu.cn>

Currently, TRX ring initialization can leak coherent DMA buffers and RX
SKBs on failure, or pass uninitialized ring state to cleanup:

1. In _rtl_pci_init_tx_ring(), buffer_desc and desc are checked against
   a 0xFF alignment mask before being stored in rtlpci->tx_ring[prio].
   If dma_alloc_coherent() returns a misaligned address, the buffer is
   not recorded in tx_ring[prio] and cannot be released by the caller.
   Moreover, entries and queue are initialized only after both
   allocations succeed; if buffer_desc succeeds and desc fails,
   err_free_rings invokes _rtl_pci_free_tx_ring() while ring->entries is
   still 0 and ring->desc is NULL.

2. In _rtl_pci_init_trx_ring(), _rtl_pci_init_rx_ring() failures return
   directly instead of jumping to err_free_rings, leaking any misaligned
   RX descriptor ring, partially allocated rx_buf SKBs, and previously
   initialized RX rings. In addition, err_free_rings returns positive 1
   instead of a negative errno, causing rtl_pci_probe() to return 1 to
   local_pci_probe() after freeing hw.

Consolidate cleanup in err_free_rings as suggested by Ping-Ke Shih:
initialize tx_ring[prio] metadata upfront and record TX ring pointers
before the alignment checks, route RX ring init failures to
err_free_rings, guard NULL descriptor rings in _rtl_pci_free_tx_ring()
and _rtl_pci_free_rx_ring(), and propagate the negative error code from
err_free_rings.

Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new drivers")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261213074634.379-1-cod2643377464@163.com
Changes in v2:
- Consolidate all TX and RX ring error cleanup through caller's
  err_free_rings in _rtl_pci_init_trx_ring() instead of freeing inline,
  and fix the partial TX ring cleanup (entries == 0 / NULL desc) when
  buffer_desc succeeds and desc fails (Ping-Ke Shih).
- Propagate negative ret from err_free_rings instead of returning 1.
 drivers/net/wireless/realtek/rtlwifi/pci.c | 66 ++++++++++++----------
 1 file changed, 36 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index d3b79d0..3e04bd4 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -1164,12 +1164,19 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 	u32 nextdescaddress;
 	int i;
 
+	rtlpci->tx_ring[prio].idx = 0;
+	rtlpci->tx_ring[prio].entries = entries;
+	skb_queue_head_init(&rtlpci->tx_ring[prio].queue);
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
@@ -1177,9 +1184,6 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 			return -ENOMEM;
 		}
 
-		rtlpci->tx_ring[prio].buffer_desc = buffer_desc;
-		rtlpci->tx_ring[prio].buffer_desc_dma = buffer_desc_dma;
-
 		rtlpci->tx_ring[prio].cur_tx_rp = 0;
 		rtlpci->tx_ring[prio].cur_tx_wp = 0;
 	}
@@ -1187,19 +1191,15 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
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
-	rtlpci->tx_ring[prio].idx = 0;
-	rtlpci->tx_ring[prio].entries = entries;
-	skb_queue_head_init(&rtlpci->tx_ring[prio].queue);
-
 	rtl_dbg(rtlpriv, COMP_INIT, DBG_LOUD, "queue:%d, ring_addr:%p\n",
 		prio, desc);
 
@@ -1304,11 +1304,13 @@ static void _rtl_pci_free_tx_ring(struct ieee80211_hw *hw,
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
@@ -1320,34 +1322,38 @@ static void _rtl_pci_free_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 {
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
 	struct rtl_pci *rtlpci = rtl_pcidev(rtl_pcipriv(hw));
+	struct rtl8192_rx_ring *ring = &rtlpci->rx_ring[rxring_idx];
 	int i;
 
 	/* free every desc in this ring */
 	for (i = 0; i < rtlpci->rxringcount; i++) {
-		struct sk_buff *skb = rtlpci->rx_ring[rxring_idx].rx_buf[i];
+		struct sk_buff *skb = ring->rx_buf[i];
 
 		if (!skb)
 			continue;
 		dma_unmap_single(&rtlpci->pdev->dev, *((dma_addr_t *)skb->cb),
 				 rtlpci->rxbuffersize, DMA_FROM_DEVICE);
 		kfree_skb(skb);
+		ring->rx_buf[i] = NULL;
 	}
 
 	/* free dma of this ring */
 	if (rtlpriv->use_new_trx_flow) {
-		dma_free_coherent(&rtlpci->pdev->dev,
-				  sizeof(*rtlpci->rx_ring[rxring_idx].buffer_desc) *
-				  rtlpci->rxringcount,
-				  rtlpci->rx_ring[rxring_idx].buffer_desc,
-				  rtlpci->rx_ring[rxring_idx].dma);
-		rtlpci->rx_ring[rxring_idx].buffer_desc = NULL;
+		if (ring->buffer_desc) {
+			dma_free_coherent(&rtlpci->pdev->dev,
+					  sizeof(*ring->buffer_desc) *
+					  rtlpci->rxringcount,
+					  ring->buffer_desc, ring->dma);
+			ring->buffer_desc = NULL;
+		}
 	} else {
-		dma_free_coherent(&rtlpci->pdev->dev,
-				  sizeof(*rtlpci->rx_ring[rxring_idx].desc) *
-				  rtlpci->rxringcount,
-				  rtlpci->rx_ring[rxring_idx].desc,
-				  rtlpci->rx_ring[rxring_idx].dma);
-		rtlpci->rx_ring[rxring_idx].desc = NULL;
+		if (ring->desc) {
+			dma_free_coherent(&rtlpci->pdev->dev,
+					  sizeof(*ring->desc) *
+					  rtlpci->rxringcount,
+					  ring->desc, ring->dma);
+			ring->desc = NULL;
+		}
 	}
 }
 
@@ -1363,7 +1369,7 @@ static int _rtl_pci_init_trx_ring(struct ieee80211_hw *hw)
 	for (rxring_idx = 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_idx++) {
 		ret = _rtl_pci_init_rx_ring(hw, rxring_idx);
 		if (ret)
-			return ret;
+			goto err_free_rings;
 	}
 
 	for (i = 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++) {
@@ -1383,7 +1389,7 @@ err_free_rings:
 		    rtlpci->tx_ring[i].buffer_desc)
 			_rtl_pci_free_tx_ring(hw, i);
 
-	return 1;
+	return ret;
 }
 
 static int _rtl_pci_deinit_trx_ring(struct ieee80211_hw *hw)
-- 
2.43.0

