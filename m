Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067703;
	b=oBp7sy00PDP/OWZMSdL1XL1122Yiq6fBaLINzJmjujEH7V7iL0mdrAbWDO56vb89q9bv
	 P66Fc4Kt+FGbaLt1fSc6pnmbdIt0/7N+ROdtinXJ+MRFoyt1XseqpB/j07/69ZchYUBer
	 Wqje02cOBN7JbUjzz65Q9Ue9Aolr7Ve5+AsfAk7JzFqJncY9oLuf9VpkzUnLwuDfblOAQ
	 O5nYSWgULlrT3ftqNgH/OgS2kXxDksMiJZggxKneBtJvEOvUBTa+DB86CGTLZs6Z+u+ul
	 l/FdfZoVE6eGsl/ZLB7d1KgzQDirwkBuml1mM1Mi7hGB7yFOTpKSWak+wYtaBGQdQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067703;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KGE2KdsB6oaWylzBPyEniGijcxkPgdAMIt1FCt5BB4o=;
	b=2gVzGY4x+g5OItNKz0aXtAwGQmSC+MOZL1POSJhKARCQmAGeFvT4Rp1NeDS/kdAMk2vw
	 zgMFk6AOnIRba5GupIp7WP2a0MEjOX7ikGIUHVM9kxoJ86l+6xVWC1ZSU/9xf66yXVQCU
	 jyDMlwCUdeMz2qyWB2nYglU7kj68tPaMz5DawOZX8+545Eka/kAzf1Gs94KApERC5kQLn
	 eGeCeuno9mOZy3a+yxM4fDfPZTvS4SzUvbfqTLj4/ohEu11cJRS5RXqAicdE/yGJAiQWk
	 PNhu1RU6lFARN9cTH2UqQFtlQcFOivamarKpJZiHyhpnmsIn2XjQzEjX4ZYcMejm+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ZOedE2xV;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB6606A31D;
	Sat, 12 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ZOedE2xV
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9137e;
	Sat, 12 Dec 2026 17:28:18 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: hip04: unregister the netdev before freeing the rings
Date: Sat, 12 Dec 2026 17:28:17 +0800
Message-Id: <20261212092817.2752866-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa26994f08b03a1kunm24ab1d9011108d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUMZVkMeTB0eGkJMGU5OS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=ZOedE2xVk8LFX9W2LhZFz3bEaj02Ss1q5SoT/Z9jwKBYr0X4iw/kVxLCWkdBis2tZvxLFi8mVy9dJnAK749H0RtejtGuAK/cou9VWMelvFaUKInrr789hfxlA/M/HhrP0Gojyx2Vj2Or6KR87k1yip03QJMxdIkLEcFUAvHq4rE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KGE2KdsB6oaWylzBPyEniGijcxkPgdAMIt1FCt5BB4o=;
	h=date:mime-version:subject:message-id:from;

hip04_remove() frees the transmit ring before it unregisters the net device.
It calls hip04_free_ring() first (hip04_eth.c:1039), which releases the
pending transmit skbs and dma_free_coherent()s priv->tx_desc, and only then
calls unregister_netdev() (:1040).  The close path that unregister_netdev()
runs reaches hip04_tx_reclaim() through ndo_stop() and through pending NAPI,
and hip04_tx_reclaim() reads desc->send_addr out of priv->tx_desc (:461-462),
so a transmit that is still pending at unbind time gets reclaimed from a ring
that has already been freed.

Found by a static analysis of device removal ordering in network drivers, and
validated by reproducing it in QEMU on 7.4.0-rc6.  Reproducing it does not
require changing the kernel: the unmodified driver is bound to a fake
platform device created by a loadable module, which then unbinds the device
while a transmit is pending.  The KASAN report is included below.

Fix this by unregistering the net device before freeing the rings.
unregister_netdev() closes the device first, so ndo_stop() reclaims the
pending transmits and disables NAPI while priv->tx_desc is still valid, and
dev_deactivate_many() drains any NAPI instance the transmit timer has already
scheduled.  hip04_free_ring() is then called with no path left that can touch
the ring.  The change is a single moved statement, adds no locking, and
matches the order used by other network drivers.

Fixes: a41ea46a9a12 ("net: hisilicon: new hip04 ethernet driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y) with a fake platform
device standing in for the hip04 controller; no real hip04 hardware was
available and the driver itself was not modified in either case.  Without the
patch, 5 out of 5 runs report the KASAN report below; with the patch, 2 out
of 2 runs report no KASAN report and the unbind completes normally.  No
kernel selftest covers this driver, so the fix was tested against the
reproducer only.  A reproducer is available privately on request.

[    8.532205] ==================================================================
[    8.532209] BUG: KASAN: use-after-free in hip04_tx_reclaim+0x112/0x320 [hip04_eth]
[    8.532223] Read of size 4 at addr ffff88800c1ec000 by task insmod/79
[    8.532258]  <IRQ>
[    8.532332]  hip04_tx_reclaim+0x112/0x320 [hip04_eth]
[    8.532342]  hip04_rx_poll+0x44/0x580 [hip04_eth]
[    8.532352]  __napi_poll.constprop.0+0x53/0x240
[    8.532363]  net_rx_action+0x5a9/0x730
[    8.532414]  handle_softirqs+0x12e/0x5f0
[    8.532455]  dev_deactivate_many+0x232/0x890
[    8.532486]  __dev_close_many+0xfe/0x3a0
[    8.532506]  netif_close_many+0x17f/0x3d0
[    8.532533]  unregister_netdevice_many_notify+0x32e/0xe90
[    8.532600]  unregister_netdev+0x18/0x40
[    8.532605]  hip04_remove+0x51/0x70 [hip04_eth]
[    8.532963] The buggy address belongs to the physical page:
[    8.532966] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xc1ec

 drivers/net/ethernet/hisilicon/hip04_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/net/ethernet/hisilicon/hip04_eth.c b/drivers/net/ethernet/hisilicon/hip04_eth.c
index 8f0fac38d..0a4ea7416 100644
--- a/drivers/net/ethernet/hisilicon/hip04_eth.c
+++ b/drivers/net/ethernet/hisilicon/hip04_eth.c
@@ -1036,8 +1036,8 @@ static void hip04_remove(struct platform_device *pdev)
 	if (priv->phy)
 		phy_disconnect(priv->phy);
 
-	hip04_free_ring(ndev, d);
 	unregister_netdev(ndev);
+	hip04_free_ring(ndev, d);
 	of_node_put(priv->phy_node);
 	cancel_work_sync(&priv->tx_timeout_task);
 	free_netdev(ndev);
-- 
2.43.0
