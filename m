Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067882;
	b=KZvzrSq997UPx5N6QkTHz7hTNq6SIz2h+UA7F6MJ3HXh4wgR/AxTdAkv+hGz4dBUlcep
	 HCvpuK1r6e+luoVHWyaqAySBUu9DqJAc/83lUTAXHGuSfoCXygNPN6ZpZ5j+TvDr08Y4l
	 T2/3MHY2mRYQgC0LLHuEwekS/DJejhH+AlwiZQy8SHm/sxEWJy3IN/SV72JqA6n4prB1i
	 7CUrfw0C3JXrWpl9c/E6gSIU3Qq7Q5PDnbyqLz5OfvhNkDRoIT0MSiqjFZAS52Aacti77
	 GqqFX7W6C10LWr9YAWyX2ucOno6TlU7lGjeQSv8gTGo7OZqytF6pqzassdzkfGC/OVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067882;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=02s+2xk27jUOwZnSe4jQ22svZ5a1WzILqyPPuEOPalg=;
	b=cHo/INKoA1p8JzgV2HLI4bswDXI4TPGtG14zdZBe1SelG1Ry4NOfXFYv/W+8WsidA5Hb
	 OGOmbI3FMTs6Ye8mpHGTo87FwatuyGXB00BoG8hQoLVhhuW04PahUQrkw6sRzRqMnxYTz
	 sUg/KiGCEREjoBFVt2GoBMSP2bUCebc5B/Gt0umt1NGGdSu+hksIqfHKM+LZJDIPk3WKz
	 vLvBACzhg4mZ1MxSqgXPELLSJhXn3qd3+nIY1q662bcdqSMej8JLW/d/HqkkrxynTGlpq
	 ICbLc7IR4OcLrg4VUXLdS/G25LACTH+xhUbLVXCBGUuJWjs4nQ7OhSBLSqTCMEswgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gLLwtUYy;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E0F606A325;
	Sat, 12 Dec 2026 09:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E0F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gLLwtUYy
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9aa6f;
	Sat, 12 Dec 2026 17:31:17 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] xgmac: disable tx timeout work before unregistering netdev
Date: Sat, 12 Dec 2026 17:31:16 +0800
Message-Id: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26997ac6003a1kunm2bcbb7d1111316
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0MaVkgaTUJPGB1OTh0YGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=gLLwtUYys1vu6BDgl/8Of+6fPCtq6NB+amXLqBO7Ars025tfLfN/UCdLgkiTM4KQkQNew40FMPgXljZ6tTUP2om4UFBejtsV9hyLUoe2Mm/zazQLpvQmTfjENovuHVAAkG1w9qRUUozgMUBj2HZxTnglnZl7LCqV3sl37aFo/fc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=02s+2xk27jUOwZnSe4jQ22svZ5a1WzILqyPPuEOPalg=;
	h=date:mime-version:subject:message-id:from;

xgmac_remove() frees both IRQs, unregisters the net device and unmaps the
device registers, but it never cancels priv->tx_timeout_work.  That work item
is queued from xgmac_tx_timeout() (ndo_tx_timeout) and from xgmac_interrupt(),
and it starts with napi_disable() followed by
writel(0, priv->base + XGMAC_DMA_INTR_ENA).  A work item that is still queued
or running when xgmac_remove() reaches iounmap(priv->base) writes to an
unmapped address, and the workqueue worker takes a page fault.

Found by a static analysis of device removal ordering in network drivers and
validated by reproducing the fault in QEMU on 7.4-rc6 with the unmodified
driver.  The kernel is not modified: the driver is bound to a fake platform
device created by a loadable module, and the remove path is held open after
iounmap() from the test environment so that the driver's own
ndo_tx_timeout() can queue the work item inside that window.

Disable the work item before unregistering the net device.
disable_work_sync() is called after free_irq(), which synchronizes the
interrupt handler, and before unregister_netdev(): at that point the netdev
is still up, so it waits for a running work item to finish or drops a queued
one while the DMA descriptor rings and the register mapping are still valid,
and it also prevents the work item from being queued again.  The latter
closes the window: ndo_tx_timeout() can still be called while the netdev
watchdog is armed, so a schedule_work() that races with a plain
cancel_work_sync() can put the work item back on the queue after the cancel
returns.  Once the work item is disabled, such a queue attempt fails and the
work cannot run after iounmap().

The disable cannot be placed after unregister_netdev(): unregister_netdev()
closes the device, and xgmac_stop() frees the descriptor rings and sets
priv->dma_tx to NULL, so a work item queued before xgmac_remove() would still
race with that free and dereference NULL in desc_init_tx_desc().  The change
adds one line and no locking; xgmac_remove() runs in process context.

Fixes: 85c10f282861 ("net: add calxeda xgmac ethernet driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with a
fake calxedaxgmac platform device that supplies an MMIO window and two fake
IRQs; the driver source and the module under test were not changed, only the
test environment was.  The remove() path was held open after iounmap() by a
kretprobe in the test environment only, and the work item was queued from
ndo_tx_timeout() inside that window.  Without this patch the worker faults in
writel() at xgmac_tx_timeout_work+0x3f in 3 of 3 boots.  With the patch the
teardown completes without the page fault in 2 of 2 boots; those runs still
arm the synthetic trigger inside the iounmap() window, and the work item is
not queued because schedule_work() fails on the disabled work item.  A KASAN
variant of the same environment, in which the worker is held at napi_disable()
until after free_netdev(), reports a slab-use-after-free in
xgmac_tx_timeout_work() with the unpatched driver and no driver use-after-free
with the patch.  The racing watchdog callback that could try to queue the work
between the disable and the watchdog deactivation is not sampled dynamically;
disabling the work is what makes such a queue attempt fail.  The ndo_stop()
path is unchanged.  The driver has no kernel selftest; a reproducer is
available privately on request.

[    8.760094] BUG: unable to handle page fault for address: ffffc90000055f1c
[    8.770274] #PF: supervisor write access in kernel mode
[    8.773909] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
[    8.779413] Workqueue: events xgmac_tx_timeout_work [xgmac]
[    8.780585] RIP: 0010:xgmac_tx_timeout_work+0x3f/0x200 [xgmac]
[    8.784898] RAX: ffffc90000055000
[    8.791479] CR2: ffffc90000055f1c
[    8.792173] Call Trace:
[    8.792616]  process_one_work+0x5a2/0xcf0
[    8.794733]  worker_thread+0x30a/0x5a0
[    8.796832]  ret_from_fork+0x3c5/0x530

 drivers/net/ethernet/calxeda/xgmac.c | 1 +
 1 file changed, 1 insertion(+)
diff --git a/drivers/net/ethernet/calxeda/xgmac.c b/drivers/net/ethernet/calxeda/xgmac.c
index a2410fba6..aafec9e6e 100644
--- a/drivers/net/ethernet/calxeda/xgmac.c
+++ b/drivers/net/ethernet/calxeda/xgmac.c
@@ -1829,6 +1829,7 @@ static void xgmac_remove(struct platform_device *pdev)
 	free_irq(ndev->irq, ndev);
 	free_irq(priv->pmt_irq, ndev);
 
+	disable_work_sync(&priv->tx_timeout_work);
 	unregister_netdev(ndev);
 	netif_napi_del(&priv->napi);
 
-- 
2.43.0
