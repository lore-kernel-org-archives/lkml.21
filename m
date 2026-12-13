Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148015;
	b=ocnRWHz5hqPRSvsa1Pwj2arjhThz52FM4YPW9uao5knyhVkQhA2oVSi9LeamcXuY+99/
	 dsEHf+UdBzs+vXnHUxMqg5qiEnfJuQ6NUqZebn1cqSNER3jbIyhMqyZ/6Z9otJFVoAZTD
	 k56xHwrbaZN/EIm0ORXn0DS2B9CpnNPuRUCE1e4gEIzFqlbkqDbvVBEyFWJmSKa43ThW5
	 nQOQ4HJeGRBIkuGfVEN6an17wp1u8Swu041J1aNPMrQMLVZn4K8MidaTP+r34bqnVj0Bc
	 ZoyCj3q1BQAfGWwxmHWAnOfVN34Iikc2mkpRuJ6Cm05lFHtncB2xHKw94YKdy+ma7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lK1dw2309H90DqpQ6qb7DuKxNCi3qppmUiCN+4WSF0o=;
	b=aleH6Y74QA+gyhkrD41CmLfnb0YrIk4S7gQKuo3jzSUwT/7KWjenzq+DDaSVzASll2qY
	 tkDZYEqu0gYyD0hXa6TmWPpIcDbOaNqCWCMABybVWBxDxsb3lS1STjYzh64/1Ynk+dPUF
	 hVnVi1rya2pEPzVNh6wAjkjeXWEC8fXhBLs30hpTf5P2eCuSML6fvTAGrTRRzpTPX5bnJ
	 zXq0hVSxR1muYkJvKeEw7kKuk/v9TdR5op/+dHfEEeiRSo1BRlT/hB3pP84+i+0notVmg
	 f8UC3ND4pZnhHJlcB+h7U7O4pkaNfOjKC3aSEfVyespWJ/H9xKTYvaUvqgln5Er0uzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jL2eNpF0;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023C5606A31D;
	Sun, 13 Dec 2026 07:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jL2eNpF0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=lK
	1dw2309H90DqpQ6qb7DuKxNCi3qppmUiCN+4WSF0o=; b=jL2eNpF0rTpqT+6p2f
	7j39btilRJ+/iaznmZxicE3ydj8DCvrJ2Y9uOvHxW+nusXjvPSBO+BsK4w48ek2p
	JdHjEe+NYHl4BMenK2iVH0E4K6OK5hF+64/SfsaFaQREnaTn4l4z5mOJmsXgrEnJ
	ORyXx7r8DV60lYNt/2GfefaEw=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nyhaTR5r+qO3OQ--.62259S2;
	Sun, 13 Dec 2026 15:46:35 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: rtlwifi: pci: free ring buffers that are not 0xFF aligned
Date: Sun, 13 Dec 2026 15:46:34 +0800
Message-ID: <20261213074634.379-1-cod2643377464@163.com>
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
X-CM-TRANSID:_____wD3nyhaTR5r+qO3OQ--.62259S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw17ZFW8ury5ZF15Gr4fGrg_yoWrXF18pF
	WYg3yqkF95Ary7Ar4qyF1rAF1rAFWxJFyxWryay34rCrW3JF1FqF9Fkry2qFyrCrWkWryY
	vw409anrGF15WFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jVg4fUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0hvLuWseTVs+XgAA34

From: Yi Lu <amatri@whu.edu.cn>

Both _rtl_pci_init_tx_ring() and _rtl_pci_init_rx_ring() check the
address returned by dma_alloc_coherent() against a 0xFF alignment mask
and return -ENOMEM when it is misaligned, across both the legacy
descriptor ring (desc) and the new TRX flow buffer descriptor ring
(buffer_desc).

When dma_alloc_coherent() succeeds with a misaligned address,
_rtl_pci_init_tx_ring() returns -ENOMEM before recording the buffer in
rtlpci->tx_ring[prio], so the caller's error unwind cannot release it.
In _rtl_pci_init_rx_ring(), the pointer is stored in
rtlpci->rx_ring[rxring_idx], but _rtl_pci_init_trx_ring() returns
directly on RX ring init failure without calling
_rtl_pci_free_rx_ring(), and rtl_pci_probe() jumps to fail4 (skipping
rtl_pci_deinit()). As a result, all four misaligned error paths leak the
coherent DMA allocation.

Free the buffer with dma_free_coherent() when the allocation succeeded
but failed the alignment check, and clear the stored rx_ring pointer in
_rtl_pci_init_rx_ring() so no dangling pointer is left behind.

Found by static analysis and compile-tested on x86_64 with
CONFIG_RTLWIFI=m, CONFIG_RTLWIFI_PCI=m, and CONFIG_RTL8192CE=m.

Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new drivers")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/net/wireless/realtek/rtlwifi/pci.c | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index d3b79d0..1230287 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -1174,6 +1174,11 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 		if (!buffer_desc || (unsigned long)buffer_desc & 0xFF) {
 			pr_err("Cannot allocate TX ring (prio = %d)\n",
 			       prio);
+			if (buffer_desc)
+				dma_free_coherent(&rtlpci->pdev->dev,
+						  sizeof(*buffer_desc) *
+						  entries, buffer_desc,
+						  buffer_desc_dma);
 			return -ENOMEM;
 		}
 
@@ -1190,6 +1195,10 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_hw *hw,
 
 	if (!desc || (unsigned long)desc & 0xFF) {
 		pr_err("Cannot allocate TX ring (prio = %d)\n", prio);
+		if (desc)
+			dma_free_coherent(&rtlpci->pdev->dev,
+					  sizeof(*desc) * entries, desc,
+					  desc_dma);
 		return -ENOMEM;
 	}
 
@@ -1223,6 +1232,7 @@ static int _rtl_pci_init_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 {
 	struct rtl_pci *rtlpci = rtl_pcidev(rtl_pcipriv(hw));
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
+	struct rtl8192_rx_ring *ring = &rtlpci->rx_ring[rxring_idx];
 	int i;
 
 	if (rtlpriv->use_new_trx_flow) {
@@ -1236,6 +1246,13 @@ static int _rtl_pci_init_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 		if (!rtlpci->rx_ring[rxring_idx].buffer_desc ||
 		    (ulong)rtlpci->rx_ring[rxring_idx].buffer_desc & 0xFF) {
 			pr_err("Cannot allocate RX ring\n");
+			if (ring->buffer_desc) {
+				dma_free_coherent(&rtlpci->pdev->dev,
+						  sizeof(*ring->buffer_desc) *
+						  rtlpci->rxringcount,
+						  ring->buffer_desc, ring->dma);
+				ring->buffer_desc = NULL;
+			}
 			return -ENOMEM;
 		}
 
@@ -1259,6 +1276,13 @@ static int _rtl_pci_init_rx_ring(struct ieee80211_hw *hw, int rxring_idx)
 		if (!rtlpci->rx_ring[rxring_idx].desc ||
 		    (unsigned long)rtlpci->rx_ring[rxring_idx].desc & 0xFF) {
 			pr_err("Cannot allocate RX ring\n");
+			if (ring->desc) {
+				dma_free_coherent(&rtlpci->pdev->dev,
+						  sizeof(*ring->desc) *
+						  rtlpci->rxringcount,
+						  ring->desc, ring->dma);
+				ring->desc = NULL;
+			}
 			return -ENOMEM;
 		}
 
-- 
2.43.0

