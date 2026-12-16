Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391658;
	b=prvxIQpG1iyLSKN0JGP75HbwYPD/FpXxtPdTSxWLvC7db/9sYtMQBPS52cJu4RDaBEq5
	 gcvVhZGj5l0HW0uC416ZWR0Tvj7p3Rf9qbEJl7bGhP3Xh/HsMGrnacyTQ4QTP0b6S84am
	 EI0O84kS4nMQmal9rEDbR7yuBhJcjP3S/zcTCSZew3eDj7sNbYLfU7/6jTfoB0YHgzh2C
	 C4yotYnKBc/w+CpIz2yO6AWrvukOF9C8yQDpHBxs799XLE9BGcNbYwPO0G5BaFLlui/s4
	 vrLdDv7bzzoYHZygngAq6Qa//jhfP9SHQJHPmR7PRsg5tVRMFoWer9a3eftJ25tN29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391658;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=akfo9g41h8hLR2bwuetBA+jHgJRJJXtz3wc2dYXTA4w=;
	b=1lBpqPV9S+Uo6QQi8RLhBx+BUEoLnUrgdItNxJpIigN8pK/+bbiNgp/wQdV7nH9Udj6U
	 34SeXctbsR9qljKVnHFJhcBZC21LU6OqVMaGUHgWsxoGm7/OpOxOMac1QdKwr5eVUM+bX
	 OgjWCNdBpAU/5slEHDRd/3fuZKfuzcuhqFYBXxoJhu8rCsv7JWDGD2ZkCY5uY/VV3N5Yh
	 vgr2PtWz9qMIRzEwfLw5SK9kxcq/avO94b9OfZQ8wRamjJA3Dv5/hwpXUieXdJPEZpV2l
	 PpJzPfYx64sr+kaTAnIwfQJ9J8gGLz/lyUo0ZSCBqjLW5snWLBroO5NlWr74c0gPFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mkIo8nqf;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81216606A324;
	Wed, 16 Dec 2026 03:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81216606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mkIo8nqf
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=akfo9g41h8hLR2bwuetBA+jHgJRJJXtz3wc2dYXTA4w=;
	b=mkIo8nqfa5gH+RtFJEGYXhAVoT1Gy2vR3vis2h+fzWLbSJBwtt46cmToVF8J6aiyqJ2o8P3QB
	k+vgIciQT1oEYt0hCI6Em+y95t+2BmNHE0KKTr8/21vSu8grP3a6osNsbFLrBgg9zf5FwF3gdVx
	Mj3KPJQ5pAF+lUXaAGdZvjY=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jpzpK17c8zKm6K;
	Wed, 16 Dec 2026 11:26:01 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id BB3E540586;
	Wed, 16 Dec 2026 11:27:34 +0800 (CST)
Received: from localhost.huawei.com (10.90.31.46) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 11:27:34 +0800
From: Jijie Shao <shaojijie@huawei.com>
To: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>
CC: <shenjian15@huawei.com>, <liuyonglong@huawei.com>,
	<chenhao418@huawei.com>, <yangshuaisong@h-partners.com>,
	<ningwei15@huawei.com>, <fengzheng6@huawei.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <shaojijie@huawei.com>
Subject: [PATCH net-next 3/3] net: hibmcge: add RX recovery via RX_DROP interrupt
Date: Wed, 16 Dec 2026 11:26:54 +0800
Message-ID: <20261216032654.2892229-4-shaojijie@huawei.com>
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

Sustained page allocation failures can exhaust the RX ring and
hardware FIFO.  Once the FIFO is empty, hardware drops incoming
packets without producing a completion descriptor, so no normal RX
interrupt fires and NAPI is never rescheduled -- the driver has no
opportunity to retry the allocation.

Handle the RX_DROP interrupt by scheduling NAPI as a recovery
mechanism, so the driver can refill buffers even when the FIFO is
already exhausted.

Signed-off-by: Jijie Shao <shaojijie@huawei.com>
---
 drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
index 2d67c7557b72..351e2660d453 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
@@ -35,6 +35,13 @@ static void hbg_irq_handle_rx_buf_val(struct hbg_priv *priv,
 	hbg_hw_irq_enable(priv, irq_info->mask, true);
 }
 
+static void hbg_irq_handle_rx_drop(struct hbg_priv *priv,
+				   const struct hbg_irq_info *irq_info)
+{
+	hbg_irq_handle_rx(priv, irq_info);
+	hbg_hw_irq_enable(priv, irq_info->mask, true);
+}
+
 #define HBG_IRQ_I(name, handle) \
 	{#name, HBG_INT_MSK_##name##_B, false, false, false, handle}
 #define HBG_ERR_IRQ_I(name, need_print, need_reset) \
@@ -56,7 +63,7 @@ static const struct hbg_irq_info hbg_irqs[] = {
 	HBG_ERR_IRQ_I(REL_BUF_ERR, true, false),
 	HBG_ERR_IRQ_I(TXCFG_AVL, false, false),
 	HBG_ERR_IRQ_I(TX_DROP, false, false),
-	HBG_ERR_IRQ_I(RX_DROP, false, false),
+	HBG_IRQ_I(RX_DROP, hbg_irq_handle_rx_drop),
 	HBG_ERR_IRQ_I(RX_AHB_ERR, true, false),
 	HBG_ERR_IRQ_I(MAC_FIFO_ERR, true, true),
 	HBG_ERR_IRQ_I(RBREQ_ERR, true, true),
-- 
2.33.0

