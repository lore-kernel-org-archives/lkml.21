Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670025;
	b=05+AD+dMEf03VNivNIZFFbM2UZIVVkmacCcrQOAeMQFKlVOoUrOL+Rw5eZunJ5Ca41CI
	 nllWMsX7HdLLJOtbaho0b0OnwWfxSsS/Ferg6ymfnCVyBOAAB19CoMQ9xzHcO5NVie1IS
	 ia1Q4x5m1eaDUnqrbT1VJVcLrsTLCEx7XJDzjLVyZOHHGJRBN7ZsGE0lA9KfgVvoh5hvC
	 7UiX+MZzFc+tTKtp1eSNMDtr5XNsvhjs+z6PKBRAB2LO3kwr7UX19+hH38EqNtRSkEVGh
	 vOKFSB5CzdodUVieUfhJ3MTJQKQwnq3zM05sIDKtA55jy+QL4iLxOCun0Gk2qDs+KIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670025;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=NxRJOZC+A9MKtVU0SBuc7SnFHClBWAh6Mb8U6zgXrIo=;
	b=UgiuRojshc0R3oqsElkPDorhK5KDnU8fp1+sLfCGe32rJJyjw+drBQTpUvxK6FJsXDWP
	 Mu7iZeML0zhsdCsXC/taDlG2LrGcq6gTF7wOYeFgeuqM8mTc8LcuarCobd/181SSPPKsE
	 jMyB1v1oKG+cUiGrcsdS4DKtLX5skKZ1yeybQSHryN0PqY/8nZpuOYQlX9/4sOiY9pTq3
	 sO0IJwUzzImDz21oQAQY8qYpKzGOM1lRrQ1bY2K3FvL4QJhlTR6kYlxDFq/QQU+/r/bvv
	 qDw6rKUcIF0CCAa/ej8m6N/QjxzgZd6yCS6Cc3wCVLoHieP1cWAWHOdyiXyYkXlA69Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UNEiXm78;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E8A606A336;
	Mon,  7 Dec 2026 19:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E8A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UNEiXm78
Received: from smtpclient.apple (unknown [219.143.180.254])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a5a7b8;
	Tue, 8 Dec 2026 03:00:19 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH net] net: qla3xxx: init workqueue and timer before
 register_netdev()
Message-Id: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 03:00:08 +0800
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
To: GR-Linux-NIC-Dev@marvell.com,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251e0d62503a1kunmf21879b81264b3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTx9JVh9CSEofSB0dT09ISlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSkJVSk9IVUpDS1VJTk9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=UNEiXm788eDNG8rE8K7/q6B6Z1fo5H3w4d0/urm700hlSYejvQRjGCbnQFHyQJypuH9sf6XPEH7URNSGIM9KauZ3LAUd2TG7UF78lQ13UheytwsSo5CskewxEo9zqJy43pr6sr2pa534uuKmlwXKSgHOk4Q29zOEIAxSxxgDh8U=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=NxRJOZC+A9MKtVU0SBuc7SnFHClBWAh6Mb8U6zgXrIo=;
	h=date:mime-version:subject:message-id:from;

ql3xxx_probe() registers the netdev before it creates qdev->workqueue,
initialises the three delayed works and sets up qdev->adapter_timer.
Once register_netdev() has returned the netdev is visible to userspace,
so ndo_open() can run on another CPU while the rest of probe() is still
pending.  qdev comes zeroed from alloc_etherdev(), so until then
qdev->workqueue is NULL and the works and the timer are uninitialised.

ql_adapter_up() installs the interrupt handler before it initialises
the adapter.  ql3xxx_isr() queues qdev->reset_work whenever
ispControlStatus has ISP_CONTROL_FE or ISP_CONTROL_RI set.  If that
happens before probe() has got past register_netdev(), =
queue_delayed_work()
hands the NULL qdev->workqueue to __queue_work(), which dereferences it
and oopses.  ql3xxx_tx_timeout() and ql3xxx_timer() use qdev->workqueue
the same way.

Create the workqueue, initialise the delayed works and set up the timer
before register_netdev(), and destroy the workqueue if register_netdev()
fails.  ndev->name is still "eth%d" at that point, so name the workqueue
after the PCI device.

Discovered by a static analysis of probe() ordering in network drivers.
The oops was reproduced on v7.3 in a QEMU guest with
no QLA3xxx hardware and no modification of kernel or driver code: the
unmodified driver was bound to a virtio-9p-pci device, out-of-tree
kprobe modules made probe() pass its NVRAM tests, held it for 20 s
after register_netdev() and forced the branch the handler takes for
FE|RI, and the handler was entered through the CONFIG_DEBUG_SHIRQ call
in free_irq().  The race was not hit without holding probe(), and it
was not observed on real hardware.  Reproducer available on request.

BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
Read of size 4 at addr 00000000000001c0 by task ifconfig/2101
RIP: 0010:__queue_work+0x96/0x970
Call Trace:
 <TASK>
 queue_delayed_work_on+0x80/0x90
 ql3xxx_isr+0x2ce/0x300 [qla3xxx]
 free_irq+0x34e/0x4c0
 ql_adapter_up+0xc88/0x2c70 [qla3xxx]
 __dev_open+0x231/0x460
 __dev_change_flags+0x2e9/0x390
 ...
 dev_change_flags+0x64/0x110
 devinet_ioctl+0x959/0xbe0
 ...
 __x64_sys_ioctl+0xc6/0x110
 </TASK>
BUG: kernel NULL pointer dereference, address: 00000000000001c0
Oops: 0000 [#1] SMP KASAN NOPTI

Fixes: 5a4faa873782 ("[PATCH] qla3xxx NIC driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in the same QEMU set-up on v7.3 (KASAN, lockdep, DEBUG_SHIRQ):
13/13 runs without the patch oops as shown above, 4/4 runs with it do
not, and three bind/unbind cycles with no concurrent open behave the
same with and without it.  Compiled on master (d14d00a5fea1) with W=3D1,
no new warnings.  Not tested on real QLA3xxx hardware; the driver has
no selftests.  The unmodified driver still reproduces on master
v7.4-rc6 (292ac9b693fa): 3/3 boot runs hit the same signature with
the master-tree qla3xxx.ko loaded as is.
---
 drivers/net/ethernet/qlogic/qla3xxx.c | 32 ++++++++++++++++-----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qla3xxx.c =
b/drivers/net/ethernet/qlogic/qla3xxx.c
index 1466ec85de24..3d59e0962cf2 100644
--- a/drivers/net/ethernet/qlogic/qla3xxx.c
+++ b/drivers/net/ethernet/qlogic/qla3xxx.c
@@ -3844,20 +3844,13 @@ static int ql3xxx_probe(struct pci_dev *pdev,
 	if (qdev->pci_x)
 		pci_write_config_word(pdev, (int)0x4e, (u16) 0x0036);
=20
-	err =3D register_netdev(ndev);
-	if (err) {
-		pr_err("%s: cannot register net device\n", =
pci_name(pdev));
-		goto err_out_iounmap;
-	}
-
-	/* we're going to reset, so assume we have no link for now */
-
-	netif_carrier_off(ndev);
-	netif_stop_queue(ndev);
-
-	qdev->workqueue =3D create_singlethread_workqueue(ndev->name);
+	/* The device becomes visible to userspace once it is =
registered,
+	 * so the workqueue, the delayed works and the adapter timer =
must
+	 * exist before register_netdev() returns.  ndev->name is still
+	 * "eth%d" here, so use the PCI device name for the workqueue.
+	 */
+	qdev->workqueue =3D =
create_singlethread_workqueue(pci_name(pdev));
 	if (!qdev->workqueue) {
-		unregister_netdev(ndev);
 		err =3D -ENOMEM;
 		goto err_out_iounmap;
 	}
@@ -3869,6 +3862,17 @@ static int ql3xxx_probe(struct pci_dev *pdev,
 	timer_setup(&qdev->adapter_timer, ql3xxx_timer, 0);
 	qdev->adapter_timer.expires =3D jiffies + HZ * 2;	/* two =
second delay */
=20
+	err =3D register_netdev(ndev);
+	if (err) {
+		pr_err("%s: cannot register net device\n", =
pci_name(pdev));
+		goto err_out_destroy_workqueue;
+	}
+
+	/* we're going to reset, so assume we have no link for now */
+
+	netif_carrier_off(ndev);
+	netif_stop_queue(ndev);
+
 	if (!cards_found) {
 		pr_alert("%s\n", DRV_STRING);
 		pr_alert("Driver name: %s, Version: %s\n",
@@ -3879,6 +3883,8 @@ static int ql3xxx_probe(struct pci_dev *pdev,
 	cards_found++;
 	return 0;
=20
+err_out_destroy_workqueue:
+	destroy_workqueue(qdev->workqueue);
 err_out_iounmap:
 	iounmap(qdev->mem_map_registers);
 err_out_free_ndev:
--=20
2.43.0

