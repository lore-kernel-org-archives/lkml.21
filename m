Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171557;
	b=ibNosSiYsdjY+WvWrxAqjt0RYqf3eTXGh5taZuj9OB0P1hwE6PkFwcyyJF/WCg7FarBv
	 elVEUiC1Tk7O7AWKbRQEBB4qtBegnkqGehHI8pJ6ld10i4pKgPNRi0Z8upRJ8jCTMIFPF
	 LgLeZLWB+Ln8NIqOoG4D+Ho8DgksYQ7e0RDRX623dbZ85gPjMgq9u2LyIO1uiqptanTrm
	 PWq16ie5j2m5C9rUFuChuZrhXTvaJSYdheDWCYqWnHke+TR7r1x4o7Zk9ZDjKnYblpaHo
	 FEWzV1kyh0/md+DPKyhci63CUx1pyAwbYXqoxhe/0A9v/W/15/xtxYcDkPZdY7FyMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171557;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=hWJFMLz34nMWImHqyLZ9YcWs5CrvwH1gADD2/L0xMAI=;
	b=sg3RLZc3Aot715RA79D5Xkq2yEZKLYPX56SVYgJ4cX22OaCM+srlWscLV3KctmD9xZBT
	 2IpkW9wafjNWDtHttLr5+S0gtVhFugl60NyWhieSjqzVbkhpj4lNkAekjgn4hLHjKMeJe
	 emiys9KIL3plFkXzoeTZSrexnzWjkPOEHq2XXbjdUdAISKHzHyLeJMICrH2NKT/WHGdcs
	 Nz6HUVE8szVJqHL4cSteAuAS5ABP6DHOQ6OQosnrQcNNo4la/NXPbqnKkxcWKQK5nro1Q
	 7ZPa4DpuMBEK6Jz47YyadzgszP9GD8NkG86OAx6jSVC7wYY2ZPyidC7CmywCkOjPEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CnJQ2GOU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7852C606A32C;
	Sun, 13 Dec 2026 14:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7852C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CnJQ2GOU
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb1e76c;
	Sun, 13 Dec 2026 22:19:12 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH net v2] xgmac: cancel tx timeout work on stop and suspend
Date: Sun, 13 Dec 2026 22:19:07 +0800
Message-Id: <20261213141907.3543705-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26fc59fd503a1kunm78b2425b15c8fe
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRgZVkpDH0hJQkoaQ05NTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=CnJQ2GOUz0u4jl5U5+qYrNJaJ6ASvjCG+LpUxAYtDZ4lummVPGKgOsZSxdHTncETHexfenPln9Ej0qPFqTkktsDd+vxlc5wRKVMXWqciibV979q0VqwofqZN+iGFi44hfDvwLXsi1sTc8l+SU+vq8Q8lnOBXX7R5QJQshloIe8o=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=hWJFMLz34nMWImHqyLZ9YcWs5CrvwH1gADD2/L0xMAI=;
	h=date:mime-version:subject:message-id:from;

xgmac_stop() and xgmac_suspend() stop the queues and disable NAPI without
cancelling priv->tx_timeout_work, and xgmac_remove() does not cancel it
either.  That work item is queued from xgmac_tx_timeout() (ndo_tx_timeout)
and from xgmac_interrupt() when a transmit process stop is reported; it
frees and resets the TX descriptor rings.  If it is still pending or
running when xgmac_stop() frees the rings - on "ip link set down" or
through unregister_netdev() - the two can free the same skbs twice, or the
worker can run desc_init_tx_desc() with priv->dma_tx already NULL.  If the
work item starts after xgmac_stop() has disabled NAPI, it spins forever in
napi_disable(), which also makes a later cancel_work_sync() or
disable_work_sync() hang; a work item left queued across free_netdev() is
executed on freed memory.

Mask XGMAC_DMA_INTR_ENA and synchronize with the interrupt handler before
cancelling the work item in xgmac_stop() and xgmac_suspend(): once the
handler has finished, xgmac_interrupt() cannot queue the work item again,
and cancel_work_sync() waits for a running worker while the descriptor
rings and NAPI are still valid.  Drop the INTR_ENA based NAPI test in
xgmac_stop(): it races with the worker clearing that register around its
own napi_disable(), and cancel_work_sync() leaves NAPI enabled either way
(a running worker calls napi_enable() after its napi_disable(), and a work
item cancelled before it starts has not disabled NAPI).  unregister_netdev()
closes the device, so xgmac_stop() also drains the worker during
xgmac_remove(); the work item is disabled there for good because the device
is going away, and the IRQs are freed after unregister_netdev() so that
xgmac_stop() can synchronize with the handler.

The worker takes no rtnl_lock: it only calls napi_disable() and
netif_tx_lock(), and neither xgmac_stop() nor the suspend callback holds
those while waiting, so cancelling it from ndo_stop() or the suspend
callback cannot deadlock.  xgmac_interrupt() only reads the DMA status
registers, schedules NAPI and the worker, so synchronize_irq() is safe
there as well.

Found by a static analysis of device removal ordering in network drivers
and validated by running the teardown paths in QEMU on 7.4-rc6 with the
unmodified driver bound to a fake platform device.

Fixes: 8746f671ef04 ("net: calxedaxgmac: fix race between xgmac_tx_complete and xgmac_tx_err")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
 - Cancel the timeout worker in xgmac_stop() and xgmac_suspend() as well,
   with the interrupt masked and synchronized first; unregister_netdev()
   then covers xgmac_remove().
 - Drop the INTR_ENA based NAPI test from xgmac_stop(); the cancel above
   leaves NAPI enabled, and the test races with the worker clearing the
   register around its own napi_disable().
 - Free the IRQs after unregister_netdev() so that xgmac_stop() can call
   synchronize_irq() on a still registered handler.
 - Keep disable_work_sync() in xgmac_remove(), now after unregister_netdev(),
   because the device is going away and no new work item may be queued.
 - Point Fixes: at 8746f671ef04, which introduced tx_timeout_work and
   INIT_WORK(); 85c10f282861 (the original driver) has no work item.
 - Describe the real failure modes (double free or NULL dereference of the
   descriptor rings, napi_disable() hang, use-after-free after free_netdev()).
   The previous "writel() after iounmap() through ndo_tx_timeout()" is not
   reachable from the real stack: unregister_netdev() stops the watchdog and
   the IRQ is freed before iounmap().

Tested in QEMU on 7.4-rc6 (292ac9b693fa, CONFIG_KASAN=y, CONFIG_LOCKDEP=y,
CONFIG_PROVE_LOCKING=y) with a fake calxedaxgmac platform device (fake MMIO
window and two fake IRQs) and the patched module built out of tree.  The
teardown paths were exercised while the driver's tx timeout worker was
already running; the test environment holds the worker after its entry so
that the cancel is reached with a genuinely running work item:
 - "ip link set dev eth1 down": the worker is already running when
   xgmac_stop() is entered, xgmac_stop() reaches cancel_work_sync() and waits
   for it, the interface is brought back up, and no
   lockdep/WARN/KASAN/hang is reported (2 of 2 runs);
 - unbind of the platform device: xgmac_remove() -> unregister_netdev() ->
   xgmac_stop() drains the same running worker, then disable_work_sync(),
   free_irq() and the rest of the teardown complete without
   lockdep/WARN/KASAN/hang (2 of 2 runs).
The unpatched driver with the same harness hangs: xgmac_stop() disables NAPI
first, the worker then spins in napi_disable() and holds the netdev instance
lock, and the following "ip link set dev eth1 up" never returns.  A plain
down/up and unbind lifecycle run with no injected work also completes
without WARN, KASAN or hang.  A reproducer is available privately on
request.

[    8.581067] l375_race: XGMAC_STOP ENTERED (cpu=2 comm=busybox) work_running=0 entries=0 env_INTR_ENA=0001a3ff env_STATUS=00000000
[    8.586836] l375_race: TX_TIMEOUT_WORK ENTERED hit#1 (cpu=1 comm=kworker/1:0), holding 600 ms
[    8.587074] l375_race: XGMAC_STOP waited 6 ms, work_running=1; entering cancel_work_sync()
[    9.187102] l375_race: TX_TIMEOUT_WORK EXIT (done=1)

 drivers/net/ethernet/calxeda/xgmac.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/calxeda/xgmac.c b/drivers/net/ethernet/calxeda/xgmac.c
index a2410fba6..864fb0633 100644
--- a/drivers/net/ethernet/calxeda/xgmac.c
+++ b/drivers/net/ethernet/calxeda/xgmac.c
@@ -1046,10 +1046,11 @@ static int xgmac_stop(struct net_device *dev)
 {
 	struct xgmac_priv *priv = netdev_priv(dev);
 
-	if (readl(priv->base + XGMAC_DMA_INTR_ENA))
-		napi_disable(&priv->napi);
-
 	writel(0, priv->base + XGMAC_DMA_INTR_ENA);
+	synchronize_irq(dev->irq);
+	cancel_work_sync(&priv->tx_timeout_work);
+
+	napi_disable(&priv->napi);
 
 	netif_tx_disable(dev);
 
@@ -1825,11 +1826,12 @@ static void xgmac_remove(struct platform_device *pdev)
 
 	xgmac_mac_disable(priv->base);
 
-	/* Free the IRQ lines */
+	unregister_netdev(ndev);
+	disable_work_sync(&priv->tx_timeout_work);
+
 	free_irq(ndev->irq, ndev);
 	free_irq(priv->pmt_irq, ndev);
 
-	unregister_netdev(ndev);
 	netif_napi_del(&priv->napi);
 
 	iounmap(priv->base);
@@ -1862,8 +1864,10 @@ static int xgmac_suspend(struct device *dev)
 		return 0;
 
 	netif_device_detach(ndev);
-	napi_disable(&priv->napi);
 	writel(0, priv->base + XGMAC_DMA_INTR_ENA);
+	synchronize_irq(ndev->irq);
+	cancel_work_sync(&priv->tx_timeout_work);
+	napi_disable(&priv->napi);
 
 	if (device_may_wakeup(priv->device)) {
 		/* Stop TX/RX DMA Only */
-- 
2.43.0
