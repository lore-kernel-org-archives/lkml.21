Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576622;
	b=bCQnC6KDb97hppG37AUr7uYdt/nBk/DmfoeV3t2NutDjQzBbC7l1k33MkA2YbtLDzauV
	 dLZZ/lv334NOX3OHWmKyWBSgK6fLI7BkghkyGoJQ5vDY3sOpJixFxHBcfeNsRoFqmd0DN
	 dYe7xOPKHNx7ExKT4V/jS748AlMPbl/GcwxV5YsBSsZnUnxFR/VXmPsIQyXYzgWG5ujXI
	 ogwuArg41JxBkX+ut7osatxCnhFYzH0p2QZe5qvNtgOzSOAOfE8itocKU37zhf+GYS1Of
	 IhRQioOJhIYAy9X0vuCNOSk0FKhnzy4xZilt+qHhCO3fnhPwFFy9gJgGppc36BvB90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576622;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NRFya8t/C6wByusfFoPn54AtwV6ugX7yS4/op7UPjk0=;
	b=yrEAy62XFyIad+adWNhf2gNEDneXpF2gfHGNzB3jCRZO0DfZR2X9z7RsI47xekXpE04o
	 xVLl3XPPB8RJYIt9aGcJ1jfU0dUTQ5xdMjtuncCO1FUrPMbOUvppoUVk6aSxL5A1uQrzh
	 Zvpq+Au6oybO9Dxqttcn+uIk1L/Mfa/2zLePQ5M9OjADH+a/+JroaGntsi2hUpD5JLGJ+
	 rOaWDdQ7BY2jOdrMDuQZ7R9T90vnRrvawgdSAZeltoepHVb2Y7SUnYLm3ppQdIILJdAiP
	 u89Ynf/SW3cforjkD6aRNm3NDitfgXruPrLj4haKlwgJhgw6VQWMxWj9DccszypUNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ESL9+VMI;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FC7606A693
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FC7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=ESL9+VMI
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id D2DB76000098;
	Fri, 18 Dec 2026 07:50:20 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 23KjE2Piy2ND; Fri, 18 Dec 2026 07:50:18 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id B13E160000AA;
	Fri, 18 Dec 2026 07:50:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B13E160000AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576618;
	bh=NRFya8t/C6wByusfFoPn54AtwV6ugX7yS4/op7UPjk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ESL9+VMIqfttPbM+kMxO7WlWPbnm40MnfDPEXBppgN81dEHE3pmwm3DsM0XImF+Dq
	 8Elq8PFMkdd5PJPhp0x1tbxgcukQh7Bz6EQiPT+gqgKOlaZJRJJ6vWVxeBfYBc3v3D
	 kDV706YGwIEOb3aYIIOv50vMvr6HHoQdm50H2FyI6UrQYyk4iXLKncAqpeP9kFDbPy
	 gVdBWW65n6bOCpeGs06JVF9ahCMxNCN/oVA2/Vhmxs6+zwLrbIf2ocOEHd0nUq6C34
	 7jjz2pS4m1Y4ilcmte2qLyd38OXvKc0Zoy2msChstDa0JbBaoT88t0rByeg7K3nnBm
	 JlNspOrswnzIQ==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 7E3341800079;
	Fri, 18 Dec 2026 14:50:17 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 05/11] i3c: master: Allow describing a device another controller discovers
Date: Fri, 18 Dec 2026 12:19:58 +0530
Message-Id: <20261218065004.3915317-6-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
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

A controller matches a device it discovers against its own firmware
children. An I3C hub cannot use that: it forwards downstream discovery to
the physical parent controller, so the parent is the one that runs ENTDAA
and registers the device, but the device's firmware node is a child of the
hub, not of the parent. The parent therefore cannot match the device's
PID, honour its "assigned-address", or give the registered device a
firmware node.

Add i3c_master_add_entdaa_boardinfo_locked(), which lets a driver describe
such a device to the controller that will discover it.

Only an ENTDAA device may be described this way. A SETDASA or SETAASA
device is configured by the controller whose firmware node describes it,
so forwarding one would make the parent assign an address for a device it
does not own. For the same reason the parent's addr_method is not
touched.

The preferred address need not be free. The controller is already running
and the core falls back to the address it assigned if the requested one is
taken. An address the protocol reserves is still refused.

Entries are matched by firmware node so that rebinding the forwarding
driver reuses the existing entry rather than adding a duplicate, and a PID
already described by a different node is refused.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c       | 127 +++++++++++++++++++++++++++++++++++++
 include/linux/i3c/master.h |   2 +
 2 files changed, 129 insertions(+)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 6cd6e73645d4..b1d5b12aa274 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
+#include <linux/lockdep.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/pm_runtime.h>
@@ -3401,6 +3402,132 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	return 0;
 }
 
+/**
+ * i3c_master_add_entdaa_boardinfo_locked() - Describe a device another
+ *					      controller will discover
+ * @master: Controller that runs the discovery and owns the device.
+ * @fwnode: Firmware node of a device that is found by ENTDAA.
+ *
+ * Add firmware-described information for a device that @master discovers by
+ * ENTDAA but whose firmware node is not one of its own children. An I3C hub
+ * needs this: it forwards downstream discovery to the physical parent, so the
+ * parent registers the device and cannot otherwise match its PID, honour its
+ * "assigned-address" or give it a firmware node.
+ *
+ * Only an ENTDAA device may be forwarded. A SETDASA or SETAASA device is
+ * configured by the controller its firmware node belongs to, so forwarding it
+ * would make @master assign an address for a device it does not own; for the
+ * same reason @master->addr_method is left alone.
+ *
+ * Unlike @master's own firmware description, the preferred address need not be
+ * free, as @master is already running and the core then keeps the address it
+ * assigned (see __i3c_master_add_i3c_dev_locked()). An address no device can
+ * ever use is still rejected.
+ *
+ * Entries live as long as @master and are matched by firmware node, so that
+ * rebinding the forwarding driver reuses an entry. A PID already described by
+ * a different node is rejected rather than matching the wrong device.
+ *
+ * Context: The caller must hold @master's bus maintenance lock.
+ *
+ * Return: 0 on success, including when @fwnode is already described, -EINVAL
+ *	   if firmware does not describe an ENTDAA device, -EEXIST on a
+ *	   conflicting PID, or -ENOMEM.
+ */
+int i3c_master_add_entdaa_boardinfo_locked(struct i3c_master_controller *master,
+					   struct fwnode_handle *fwnode)
+{
+	struct i3c_dev_boardinfo *boardinfo, *existing;
+	u32 assigned_addr = U32_MAX;
+	struct device *dev;
+	u32 reg[3];
+	int ret;
+
+	if (!master || !fwnode)
+		return -EINVAL;
+
+	dev = &master->dev;
+
+	lockdep_assert_held_write(&master->bus.lock);
+
+	/*
+	 * Nothing to do when this node is already described, which is the
+	 * common case on a rebind. Checked before anything is allocated.
+	 */
+	list_for_each_entry(existing, &master->boardinfo.i3c, node) {
+		if (existing->fwnode == fwnode)
+			return 0;
+	}
+
+	ret = fwnode_property_read_u32_array(fwnode, "reg", reg, ARRAY_SIZE(reg));
+	if (ret)
+		return ret;
+
+	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
+	if (!boardinfo)
+		return -ENOMEM;
+
+	ret = i3c_master_parse_i3c_boardinfo(fwnode, reg, boardinfo,
+					     &assigned_addr);
+	if (ret)
+		goto err_free_boardinfo;
+
+	/*
+	 * Only an address the protocol keeps is an error here. It is examined
+	 * as firmware wrote it, so an explicit 0 is rejected rather than read
+	 * as "no address requested".
+	 */
+	if (assigned_addr != U32_MAX &&
+	    i3c_bus_addr_is_reserved(assigned_addr)) {
+		dev_err(dev, "%pfwP: assigned-address %#x is reserved\n",
+			fwnode, assigned_addr);
+		ret = -EINVAL;
+		goto err_free_boardinfo;
+	}
+
+	if (boardinfo->static_addr &&
+	    i3c_bus_addr_is_reserved(boardinfo->static_addr)) {
+		dev_err(dev, "%pfwP: static address %#x is reserved\n",
+			fwnode, boardinfo->static_addr);
+		ret = -EINVAL;
+		goto err_free_boardinfo;
+	}
+
+	/*
+	 * Mirror the core's own choice of assignment method: a device is only
+	 * found by ENTDAA when it is not configured with SETAASA, and not
+	 * configured with SETDASA either, which needs both a static address
+	 * and an address to move it to (see i3c_master_bus_init()).
+	 */
+	if ((boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) ||
+	    (boardinfo->static_addr && boardinfo->init_dyn_addr)) {
+		ret = -EINVAL;
+		goto err_free_boardinfo;
+	}
+
+	list_for_each_entry(existing, &master->boardinfo.i3c, node) {
+		if (existing->pid == boardinfo->pid) {
+			dev_err(dev,
+				"%pfwP: PID %llx is already described by %pfwP\n",
+				fwnode, boardinfo->pid, existing->fwnode);
+			ret = -EEXIST;
+			goto err_free_boardinfo;
+		}
+	}
+
+	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
+	if (ret)
+		goto err_free_boardinfo;
+
+	return 0;
+
+err_free_boardinfo:
+	devm_kfree(dev, boardinfo);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(i3c_master_add_entdaa_boardinfo_locked);
+
 static int i3c_master_add_of_dev(struct i3c_master_controller *master,
 				 struct fwnode_handle *fwnode)
 {
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index 81ea4be996b0..fc8b0bf8c435 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -651,6 +651,8 @@ int i3c_master_get_free_addr(struct i3c_master_controller *master,
 			     u8 start_addr);
 
 void i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master, u8 addr);
+int i3c_master_add_entdaa_boardinfo_locked(struct i3c_master_controller *master,
+					   struct fwnode_handle *fwnode);
 int i3c_master_do_daa(struct i3c_master_controller *master);
 int i3c_master_do_daa_ext(struct i3c_master_controller *master, bool rstdaa);
 struct i3c_dma *i3c_master_dma_map_single(struct device *dev, void *ptr,
-- 
2.25.1

