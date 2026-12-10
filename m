Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889721;
	b=g0fUiOw1OiPFWZP5IfY+x34xqmX3lfUG0JLZ9Q/gKcxffGmEz0aqjtkv7oXBHNvQIhKu
	 6B9aHDmyICZ47TDYSGIplbnF3G7/n+B/fdiEE8LTOMUC/uPw523xL3vhpr2eVhBMPmDRG
	 kotfU1NJfhcclbk/l/U6Hq8wtTT8Ww5+GttitYsHDpG4pFmATfwnb26h7yNyfVqID9xWt
	 xMZe+iKbUVmOaEYanvbKk5A8f66em/JBQY8kH5ToRTRrdyKjhsPgB5EdM33usWSRLm/nl
	 +cmoViV3rE8a5RA/KYzpkBZZOxjeGvDZYv1QyIXErLXP98eJWNRB59jXnF9mqwGcZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889721;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tgiPHPEFx7raiPav7WkdbkAEOhidgTB/yGVR9hNWNjk=;
	b=A00NDokvtAqNawOGNO2r94swRWIS2iVCthNf7Nakfi0y6TiagtqKKrrU7qvavIHvLye6
	 TVp2wDxil27wsZdCUIUU+bD2gdJMEeJ2E9l0OUgkpyR+9nA6906258sLOKc5oX6r2klwu
	 HJmKHCICS5pfrkTingJqwhzkUUfMag2Dq/45Lk2PiD2tUAcMs+jVJ3NeHusF75Lwvkuml
	 Kep0BGKSYzEMhxHOcqMJXZnpuHCu/5ZGrcHwjlrPcep9MwDzHAMMAXyRlR8NjwwksCAsY
	 Qvhup9Oh3TpdwX8U56U0Zx7uzaM/dZHPIxYYcsOpy62MKpoBhyE00s0b1Z2eYNZ0fqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="FuXn3a/B";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C21606A682;
	Thu, 10 Dec 2026 08:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C21606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FuXn3a/B
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d3b2d2;
	Thu, 10 Dec 2026 16:01:55 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH net] net: dsa: ar9331: free parent IRQ before removing IRQ domain
Date: Thu, 10 Dec 2026 16:01:51 +0800
Message-ID: <20261210080153.4191709-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25ef9236003a1kunm582eb41482fbc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGksaVktJGUhPTR0YGRhOH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FuXn3a/BEuuBAT9UwOArTIgh8pROQsbdSYDQzmuBKUl1g1JvvFXI8KalbEx5Z1tFxlmdQ719wIqumMu99K4bl5CJ7dYYn5eg0kjRni9bb3CQ6D+zH58BDxGBY6Ivp9swMrI6r916gL6LsfcYfRTAL2FqThePIUEwQ3TWiThXcpc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=tgiPHPEFx7raiPav7WkdbkAEOhidgTB/yGVR9hNWNjk=;
	h=date:mime-version:subject:message-id:from;

ar9331_sw_irq_init() requests the threaded interrupt ar9331_sw_irq with
devm_request_threaded_irq() and only afterwards creates priv->irqdomain.
Both teardown paths, ar9331_sw_remove() and the err_remove_irq rollback
of ar9331_sw_probe(), call irq_domain_remove(priv->irqdomain) while the
parent interrupt is still armed: the devm action that frees it runs only
after probe/remove returns, in devres_release_all(). irq_domain_remove()
frees the irq_domain object, so from that call until the driver is fully
torn down the handler can run against freed memory.

When the parent interrupt fires in that window, ar9331_sw_irq() reads
the switch interrupt status and then calls
irq_find_mapping(priv->irqdomain, 0), which reads the revmap_size field
of the already freed domain. With a KASAN kernel this reports a
slab-use-after-free: a 4-byte read of the kmalloc-512 irq_domain object
freed through irq_domain_remove().

Found by a static analysis of remove() ordering in network drivers.

Reproducing this needed error injection and a widened window: with an
out-of-tree stub MDIO bus, dsa_register_switch() made to fail, and a
3 s delay after the return from irq_domain_remove(), a KASAN kernel
under QEMU reports the use-after-free in 3 of 3 runs. With this patch
the same run no longer does. Not exercised on hardware with DSA
registered.

  BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x64/0x210
  Read of size 4 at addr ffff888007e90108 by task irq/26-ar9331_s/83
  Call Trace:
   __irq_resolve_mapping+0x64/0x210
   ar9331_sw_irq+0x137/0x180 [ar9331]
   irq_thread_fn+0x45/0xb0
   irq_thread+0x28f/0x4b0
  ...
  Allocated by task 82:
   irq_domain_create_linear.constprop.0+0x9f/0xe0 [ar9331]
   ar9331_sw_probe+0x16d/0x450 [ar9331]
  Freed by task 82:
   kfree+0x324/0x510
   ar9331_sw_probe+0x3ec/0x450 [ar9331]
  The buggy address belongs to the object at ffff888007e90000

Create the IRQ domain before requesting the interrupt and store the
parent IRQ number in priv->irq. In ar9331_sw_remove(), unregister the
switch first, quiesce the MIB delayed work with
disable_delayed_work_sync() instead of cancel_delayed_work_sync() so
the work can no longer be re-armed, then devm_free_irq() the parent
interrupt, and remove the IRQ domain last. The err_remove_irq rollback
path frees the IRQ the same way before removing the domain. Apart from
that, only the teardown order changes.

Fixes: ec6698c272de ("net: dsa: add support for Atheros AR9331 built-in switch")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU on x86_64 with a
KASAN-enabled debug kernel that does not build CONFIG_NET_DSA. The
ar9331 driver was compiled unchanged from the tree; an out-of-tree
stub MDIO bus driver registered an mdio_device so that
ar9331_sw_probe() ran, and dsa_register_switch() was made to return an
error there so the probe took the err_remove_irq rollback path. An
out-of-tree device-tree stub fired the parent interrupt line every
5 ms, the MDIO stub reported a pending PHY interrupt on every status
read, and a debug module delayed the return from irq_domain_remove()
by 3 s to widen the window. Before the patch, this run hit the KASAN
slab-use-after-free below in 3 of 3 runs. After the patch, with the
ar9331 module as the only change, the same run showed no KASAN or
warning output; probe still failed at dsa_register_switch() as before
and teardown completed. Normal operation of the driver with a working
DSA registration was not exercised, because the test kernel does not
build CONFIG_NET_DSA. The patched driver builds, and checkpatch
--strict reports no issues on the patch. The kernel selftests were not
run.

A reproducer is available privately on request.

[   17.149443] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x64/0x210
[   17.149454] Read of size 4 at addr ffff888007e90108 by task irq/26-ar9331_s/83
	...
[   17.149483] Call Trace:
[   17.149550]  __irq_resolve_mapping+0x64/0x210
[   17.149560]  ar9331_sw_irq+0x137/0x180 [ar9331]
[   17.149613]  irq_thread_fn+0x45/0xb0
[   17.149631]  irq_thread+0x28f/0x4b0
	...
[   17.149768] Allocated by task 82:
[   17.149809]  irq_domain_create_linear.constprop.0+0x9f/0xe0 [ar9331]
[   17.149820]  ar9331_sw_probe+0x16d/0x450 [ar9331]
	...
[   17.150058] Freed by task 82:
[   17.150087]  kfree+0x324/0x510
[   17.150093]  ar9331_sw_probe+0x3ec/0x450 [ar9331]
	...
[   17.150317] The buggy address belongs to the object at ffff888007e90000
[   17.150317]  which belongs to the cache kmalloc-512 of size 512
[   17.150322] The buggy address is located 264 bytes inside of
[   17.150322]  freed 512-byte region [ffff888007e90000, ffff888007e90200)
---
 drivers/net/dsa/qca/ar9331.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/net/dsa/qca/ar9331.c b/drivers/net/dsa/qca/ar9331.c
index 0222cba5b367..93028d91b02e 100644
--- a/drivers/net/dsa/qca/ar9331.c
+++ b/drivers/net/dsa/qca/ar9331.c
@@ -240,6 +240,7 @@ struct ar9331_sw_priv {
 	struct dsa_switch ds;
 	struct dsa_switch_ops ops;
 	struct irq_domain *irqdomain;
+	int irq;
 	u32 irq_mask;
 	struct mutex lock_irq;
 	struct mii_bus *mbus; /* mdio master */
@@ -814,14 +815,8 @@ static int ar9331_sw_irq_init(struct ar9331_sw_priv *priv)
 	}
 
 	mutex_init(&priv->lock_irq);
-	ret = devm_request_threaded_irq(dev, irq, NULL, ar9331_sw_irq,
-					IRQF_ONESHOT, AR9331_SW_NAME, priv);
-	if (ret) {
-		dev_err(dev, "unable to request irq: %d\n", ret);
-		return ret;
-	}
-
-	priv->irqdomain = irq_domain_create_linear(dev_fwnode(dev), 1, &ar9331_sw_irqdomain_ops,
+	priv->irqdomain = irq_domain_create_linear(dev_fwnode(dev), 1,
+						   &ar9331_sw_irqdomain_ops,
 						   priv);
 	if (!priv->irqdomain) {
 		dev_err(dev, "failed to create IRQ domain\n");
@@ -830,6 +825,16 @@ static int ar9331_sw_irq_init(struct ar9331_sw_priv *priv)
 
 	irq_set_parent(irq_create_mapping(priv->irqdomain, 0), irq);
 
+	ret = devm_request_threaded_irq(dev, irq, NULL, ar9331_sw_irq,
+					IRQF_ONESHOT, AR9331_SW_NAME, priv);
+	if (ret) {
+		dev_err(dev, "unable to request irq: %d\n", ret);
+		irq_domain_remove(priv->irqdomain);
+		return ret;
+	}
+
+	priv->irq = irq;
+
 	return 0;
 }
 
@@ -1083,6 +1088,7 @@ static int ar9331_sw_probe(struct mdio_device *mdiodev)
 	return 0;
 
 err_remove_irq:
+	devm_free_irq(&mdiodev->dev, priv->irq, priv);
 	irq_domain_remove(priv->irqdomain);
 
 	return ret;
@@ -1096,14 +1102,16 @@ static void ar9331_sw_remove(struct mdio_device *mdiodev)
 	if (!priv)
 		return;
 
+	dsa_unregister_switch(&priv->ds);
+
 	for (i = 0; i < ARRAY_SIZE(priv->port); i++) {
 		struct ar9331_sw_port *port = &priv->port[i];
 
-		cancel_delayed_work_sync(&port->mib_read);
+		disable_delayed_work_sync(&port->mib_read);
 	}
 
+	devm_free_irq(priv->dev, priv->irq, priv);
 	irq_domain_remove(priv->irqdomain);
-	dsa_unregister_switch(&priv->ds);
 
 	reset_control_assert(priv->sw_reset);
 }
-- 
2.43.0

