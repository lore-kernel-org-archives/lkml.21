Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670119;
	b=PbuA4AG19zRm2sIfI58XAvtVQim9OcHGtcL5zMtSFF8NDdLovIKgfdwIyAY9krD+rz+G
	 qOjQT0vGFwv9qYFA+A2yEq4sZDfx2+av6Ho5dwh1vvuNiVshlnjan5OSgnOO5eN5SheZp
	 3NEmeh3PH/v622E7a/T79UlHWx649YrXsr2OF27tKTSeJf9rrP4YLtn1gIsFNSCCCHY13
	 YVhp5qCV4zw9fcI+cnqG/HfUjhM0ImoAl+CPOkMAfQXBx0gzuhH6kVRgf6j8Cy2ReO8cx
	 EJ5Ti4jtm3fsJLQAZFgTDekDxZhwyEGJzadcCviu9bN2dOCG1dK0Cblpubd/ROARknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670119;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=HUjFMprTNUdyxRWevuYVEaReuUGk3ZdkFmvfFBiV+jY=;
	b=k7AC28lCLZSVnK3RuHNxKVqe6ruK94Lr185ToQ0gbeerHA6d9Dss2CIVc9zWGwdi1s5o
	 xEzvG7lVHoeI12ZKx4PoG5WK1niMWWH+q6pnHz7WulVHUGmdHV2J7EscqmrcjVVJ993j8
	 vcuxzjqoBm6pnk0YFW4UNvjUln8m/nxUrNoCwIgy90KF9tPDR8qCA/h6Codq3DklM5H/y
	 1aEfGLs+6aX3TmnswtiA+nFhuJ7GLuWyxHt63iRsxNHhDoXVJDw3XAZFi7cmtg6SYsxNA
	 3WXK2D+/mBlmscdkvIbj1HDhfA/ZtpN4G/8gsL7UqTsqaxBD7uZyP/FtK7dNghsGq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Y/ASBk0M";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884CF606A330;
	Mon,  7 Dec 2026 19:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Y/ASBk0M
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a6130d;
	Tue, 8 Dec 2026 03:01:53 +0800 (GMT+08:00)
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
Subject: [PATCH net] net: smsc9420: init spinlocks before register_netdev()
Message-Id: <3E0DE29C-0BDD-4170-8860-6D993EA99AAD@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 03:01:43 +0800
Cc: linux-kernel@vger.kernel.org
To: Steve Glendinning <steve.glendinning@shawell.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251e2481303a1kunm0eb0c1211265c1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTx8dVkIYT0JPShoZHUsYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Y/ASBk0MXccLLM62BKU0h5kHh7LbZV2r0U/7mM6KPi5BmiaxJGbnR4zgK8A+8fY3ONVt0vghIGVrBJN3jC2YSSQgVuvtcd7Phf9xI93crIID8Kv0MGZ4dHhQyC+wRUqaLRZg2pAdbT8vAfot5yeIbuHLwbaxjM8asas8Sn9A3A8=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=HUjFMprTNUdyxRWevuYVEaReuUGk3ZdkFmvfFBiV+jY=;
	h=date:mime-version:subject:message-id:from;

smsc9420_probe() calls register_netdev() before it initializes
pd->int_lock and pd->phy_lock.  register_netdev() releases RTNL
before it returns, so at that point the interface is visible to user
space and smsc9420_open() can run on another CPU while probe() has not
reached the two spin_lock_init() calls yet.  smsc9420_open() takes
pd->int_lock right away, so it then takes a lock that is still all
zeroes.

With CONFIG_PROVE_LOCKING this is reported, and lockdep disables
itself:

INFO: trying to register non-static key.
The code is fine but needs lockdep annotation, or maybe
you didn't initialize this object before use?
turning off the locking correctness validator.
Call Trace:
 <TASK>
 register_lock_class+0x6ae/0x7a0
 __lock_acquire+0xa1/0x1c40
 lock_acquire+0x187/0x2f0
 _raw_spin_lock_irqsave+0x40/0x60
 smsc9420_open+0xc8/0xe60 [smsc9420]
 __dev_open+0x231/0x460
 __dev_change_flags+0x2e9/0x390
 netif_change_flags+0x5e/0xc0
 dev_change_flags+0x64/0x110
 devinet_ioctl+0x959/0xbe0
 __x64_sys_ioctl+0xc6/0x110
 do_syscall_64+0x116/0x5f0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Without the lock debugging options a zeroed spinlock acts as unlocked;
that configuration was not tested.

Found by a static analysis of probe() ordering in network drivers.
The report was reproduced in a QEMU guest on v7.3 with lockdep: the
driver was bound to a spare PCI device whose BAR and register page
were faked by a test module, the probing CPU was held for 1 s after
register_netdev() returned with a kretprobe, and SIOCSIFFLAGS was
issued for the new interface from a second CPU as root.  Without the
hold the window is just pci_set_drvdata() and the two spin_lock_init()
calls; a tight SIOCSIFFLAGS loop on a second CPU hit it 3 times in
2620 rebinds (counted on this debug kernel; the initial bind of each
run is not included).  It was not observed on real hardware.
Reproducer available on request.

Move both spin_lock_init() calls ahead of register_netdev().

Fixes: 2cb377283f34 ("smsc9420: SMSC LAN9420 10/100 PCI ethernet =
adapter")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the same v7.3 debug kernel (KASAN + lockdep), with only this
change applied to the driver: the report above appeared in 10/10 runs
with the unmodified driver and in 0/7 runs with it patched, although
32 to 77 opens reached request_irq() inside the held window in each
of the patched runs.  Not tested on real LAN9420 hardware; kernel
selftests were not run.  Rechecked on Linux v7.4-rc6 (master,
292ac9b693fa) with the unmodified in-tree smsc9420.ko and the same
test modules as on v7.3: the report above appeared in 3/3 runs with
the same signature ("INFO: trying to register non-static key.") and
the same driver frames in the stack.  The register_netdev() /
spin_lock_init() order is unchanged on master (smsc9420.c L1586,
L1595/L1596).
---
 drivers/net/ethernet/smsc/smsc9420.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/smsc/smsc9420.c =
b/drivers/net/ethernet/smsc/smsc9420.c
index 0c97211b6254..6884e32ee513 100644
--- a/drivers/net/ethernet/smsc/smsc9420.c
+++ b/drivers/net/ethernet/smsc/smsc9420.c
@@ -1583,6 +1583,9 @@ smsc9420_probe(struct pci_dev *pdev, const struct =
pci_device_id *id)
=20
 	netif_napi_add(dev, &pd->napi, smsc9420_rx_poll);
=20
+	spin_lock_init(&pd->int_lock);
+	spin_lock_init(&pd->phy_lock);
+
 	result =3D register_netdev(dev);
 	if (result) {
 		netif_warn(pd, probe, pd->dev, "error %i registering =
device\n",
@@ -1592,9 +1595,6 @@ smsc9420_probe(struct pci_dev *pdev, const struct =
pci_device_id *id)
=20
 	pci_set_drvdata(pdev, dev);
=20
-	spin_lock_init(&pd->int_lock);
-	spin_lock_init(&pd->phy_lock);
-
 	dev_info(&dev->dev, "MAC Address: %pM\n", dev->dev_addr);
=20
 	return 0;
--=20
2.43.0

