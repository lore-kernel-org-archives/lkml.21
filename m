Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067891;
	b=2+Wv0UZjFj7TQEufxNnOVWt1q0AoLZCAmBy67hvLNtxALVyJA18iFQqpHAXuEbVyUNW/
	 Q8Mx2BPoFoh90mwDc6b2xqbbS1//9fT0Uxo+xoF9Gx5tRJAY2QhVH8cT4GPXxte8oeaqJ
	 lT0xlQ+BkSHU6oYTjoPmKrieow4o2gzcb+BViocZ0WUQy1WtOwoK8AF72p2xrFPOxVUBP
	 Scx7riECZxfXZgXVy+ryozwPQeR1j9Pd6P19OcTkQbKDlwGsa0YEdDE7r7c4bNAErdq1N
	 WEECRV9OEw9fpf9N1QxN8ra93s45cqh7985u9TOx7B71dVE12IqMXTSjU76mxI6XzMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067891;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=x6hwdL7prlDO2ROv6vUYCAjN4zUlOyi2j2K5RzAWrAo=;
	b=4iVcP/3daDIOTiG3qi8Fl6fRZrR1NsbPXGr5JXAEDDrec08qo9jFmhknhp/ffHFmKy3r
	 lRlYr/cNNoIcX1WQzQC7Hx6aj7yX6NfLq6BieGYfqHH4Osgh1rFdB2qmqzMQkS4ZWZIXY
	 nOObUp0MVdYo5WXNP7HJfKbUMJvs/o2c4Y6CfD+9rdFJmKclh5s9WHmpxicvpXHTESd2j
	 ZjQuw9s49dQ8AB2eSTBGROOti9SKueXIfCqDMGKuqK/PJ/dvBOc6t9btqV6pYDhRQYLrn
	 g3Szd0AeZY2RXEVb8/56Gf1DQuPTb1i0TzHQq+CmXZ9wug9SBwcSvqsxZ3POgyL8H1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ZHRvUvws;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FDA606A31A;
	Sat, 12 Dec 2026 09:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ZHRvUvws
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9a6d6;
	Sat, 12 Dec 2026 17:31:24 +0800 (GMT+08:00)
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
Subject: [PATCH net] net: enc28j60: cancel work queues before freeing the netdev
Date: Sat, 12 Dec 2026 17:31:23 +0800
Message-Id: <20261212093123.2754510-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26997c89b03a1kunm86caf98111132e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkpIVh5DHkoeSx5NGBgfSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=ZHRvUvwsaF9e+i1JJcrrwTaJ+h1IxnAzI31CjZ2FA399BlyT1jGrZ+xI31Mh5y6RfA9CVLBtl+XabDiuH9/a/L8vyYjd8XH/HFw9bofGqHi5CItUXN+muQABenu8FjZg1abJPtMEs1W56gN0nQJZVxJm7HPamoqrwMfQ637JJ14=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=x6hwdL7prlDO2ROv6vUYCAjN4zUlOyi2j2K5RzAWrAo=;
	h=date:mime-version:subject:message-id:from;

enc28j60_remove() frees the net device while the driver's own work items can
still be pending or running.  It calls unregister_netdev(), free_irq() and
then free_netdev() (enc28j60.c:1603-1605), and free_netdev() releases the
netdev private area that holds struct enc28j60_net.  Three works are queued
from paths that are not synchronised against removal: priv->tx_work from
enc28j60_send_packet() (:1298, the ndo_start_xmit path), whose handler reads
priv->tx_skb, priv->msg_enable and priv->netdev through enc28j60_hw_tx();
priv->restart_work from enc28j60_tx_timeout() (:1321), whose handler
dereferences priv->netdev and re-opens the device; and priv->setrx_work from
enc28j60_set_multicast_list() (:1402, the ndo_set_rx_mode path), whose
handler reads priv->rxfilter, priv->spi and priv->msg_enable and then writes
the receive filter registers.  A transmit, a tx timeout or a multicast filter
update that is still pending when the SPI device is unbound therefore runs
after free_netdev() and reads freed memory.

Found by a static analysis of device removal ordering in network drivers,
and validated by reproducing it in QEMU on 7.4.0-rc6 with the unmodified
driver bound to a fake SPI controller.  The same KASAN report still
reproduces on origin/master (07aa4b02beee), and enc28j60.c is unchanged
between 7.4-rc6 and that commit.

Fix this by cancelling all three works with cancel_work_sync() after
free_irq() and before free_netdev().  The cancels sit in the removal window
where priv is still valid, so they only wait for a handler that is already
running; unregister_netdev() has taken the device out of the transmit path,
deactivated the tx watchdog and removed it from the ndo_set_rx_mode path, and
free_irq() is ahead of the cancels, so nothing can queue any of the works
again afterwards.  No lock is added and the change is three lines.

Fixes: 3ec9c11da033 ("add driver for enc28j60 ethernet chip")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (x86_64, CONFIG_KASAN=y) with a fake SPI
controller standing in for the ENC28J60 chip; no real hardware was
available and the driver itself was not modified in either case.  Without
the patch, 3 out of 3 runs report the KASAN report below; with the patch,
3 out of 3 runs report no KASAN report and the unbind completes normally.
No kernel selftest covers this driver, so the fix was tested against the
reproducer only.  A reproducer is available privately on request.

[    8.515411] ==================================================================
[    8.515418] BUG: KASAN: slab-use-after-free in enc28j60_tx_work_handler+0x22b/0x4e0 [enc28j60]
[    8.515449] Read of size 4 at addr ffff88800c0e8f88 by task kworker/1:0/27
[    8.515582] Workqueue: events enc28j60_tx_work_handler [enc28j60]
[    8.515631] Call Trace:
[    8.515640]  <TASK>
[    8.515814]  enc28j60_tx_work_handler+0x22b/0x4e0 [enc28j60]
[    8.515841]  process_one_work+0x5a2/0xcf0
[    8.515944]  worker_thread+0x30a/0x5a0
 ...
[    8.516121] Allocated by task 80:
[    8.516179]  alloc_netdev_mqs+0x78/0x8b0
[    8.516192]  enc28j60_probe+0x87/0x550 [enc28j60]
 ...
[    8.516509]  kfree+0x31f/0x500
[    8.516521]  device_release+0x70/0x100
[    8.516535]  kobject_put+0xad/0x120
[    8.516548]  device_release_driver_internal+0x21b/0x2e0

[    8.516656] Last potentially related work creation:
[    8.516712]  queue_work_on+0x77/0x80
[    8.516722]  enc28j60_send_packet+0x93/0xa0 [enc28j60]

 drivers/net/ethernet/microchip/enc28j60.c | 3 +++
 1 file changed, 3 insertions(+)
diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index d6c949153..fdeb3f64c 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -1602,6 +1602,9 @@ static void enc28j60_remove(struct spi_device *spi)
 
 	unregister_netdev(priv->netdev);
 	free_irq(spi->irq, priv);
+	cancel_work_sync(&priv->tx_work);
+	cancel_work_sync(&priv->restart_work);
+	cancel_work_sync(&priv->setrx_work);
 	free_netdev(priv->netdev);
 }
 
-- 
2.43.0
