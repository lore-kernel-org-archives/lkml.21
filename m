Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576620;
	b=D9EX39zdwuEeBOaZrh63kmvgyuEFwUapNPEr9vud+2zLuIFTd1hudpsXgVpch20YEM6O
	 P4GUdVHsEVyMXnrRJvJzufXQ67X9qkxXclQ+3qJRrBTYzlMJKJea3ID35eAQGXSphxbBP
	 1gsOFP02bhsCGKKu2uQ5pM+kuP4BVxUeM2TmJz1ei0yvGLBU2PDjHofa1IGibDsKZXn3o
	 Go6nCNBbfBzMulV94Hk8okjVDbBEqq5z7ofoAIvQKbYgkxk/pjA1C7aU5s0ZJPfuI225B
	 ngyOlgieIdNiP7uq0HCgVuLZodKv+Jo9g3g7YTU68lbEfcAWEFfkrWKTDq3OHVZ0b5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576620;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WN0e2Nm0x9YO8oUKIMASJMfbOCwDzL+9c9zVU583Jwg=;
	b=sN/u97j1E69Kpwt3hiQPvcgopFtnbZ21KslqlUtYAh3VxlEyGfwwaVXeSmq8opldmooU
	 O8J+ASPNW8Yk6rKrd6MWSXVNIEbIH1oZ4EWJIRrU8hjCZsRPk2WMC5TlR8Pm+3oMdfJGP
	 69Xr7VEnY6ACr9MtkZLq2gu6MLsTdAgcsB3nDm+fy7lRqgOWPIvufe/Qx+35iMNrzPJBJ
	 nOd/wCVnABxGtq+igzBeZ0P2oJvcl9RQOSsyv0W4BKi/BhwtEMRcebgccyuRWZH9hJ+iS
	 IXH/Za4oB9YxnasEEDfqjPYKKlSlii8NwBBE+tZddhITZeMM0E6r0nnfKNkQwn7g9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="Ub/0kS1F";
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F17F606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F17F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Ub/0kS1F
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id A78D560000AF;
	Fri, 18 Dec 2026 07:50:18 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3bM09gtRO9tx; Fri, 18 Dec 2026 07:50:17 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 03050600009C;
	Fri, 18 Dec 2026 07:50:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 03050600009C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576617;
	bh=WN0e2Nm0x9YO8oUKIMASJMfbOCwDzL+9c9zVU583Jwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ub/0kS1F08pDjNQlt3nF7joFWK2QjAh1NasprHZ2wwldj1StfJqukx1ios5E+SpkQ
	 HpxKtCqraWHSFVtg+VaTAQSaN2j1jKJMuasrFXS60WMQJHF4DZ3lSPC6qw6TW16ScD
	 MfuemsDMzDf4NndvfQf09plEpkw9q4oMEfiAKrKrscXBUiub5i+KedS9HNuC5Ax7Tr
	 kYAfXSZsGnKD74RcgpEjLDhfih6VGYgSqsHJUvZMY50yJDE5k4Ue1eF0pP17M8LPal
	 w6rSzaEsGdyJXzdS1hif/Q6J9ly2+pgnniaKdY/WZFJRZ/loe1x8c0RhjvcfB9KTHx
	 77PW7plvQ+OHA==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C7F7A1800079;
	Fri, 18 Dec 2026 14:50:15 +0800 (+08)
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
Subject: [PATCH v24 04/11] i3c: master: Separate firmware parsing from bus validation
Date: Fri, 18 Dec 2026 12:19:57 +0530
Message-Id: <20261218065004.3915317-5-lakshay.piplani@nxp.com>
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

i3c_master_add_i3c_boardinfo() both reads a firmware node and checks the
result against the bus it is building. The reading half is useful on its
own: a driver may need to know which addresses a firmware node asks for
on a bus it does not own, before any slot for them exists. An I3C hub is
the first such consumer.

Split the firmware reading into i3c_master_parse_i3c_boardinfo(), which
touches no bus state, and leave the address checks in the caller. The
caller also keeps updating master->addr_method, which describes how that
controller discovers its own devices.

Report the "assigned-address" property through a separate parameter
instead of inferring it from boardinfo->init_dyn_addr. The two differ:
SETAASA overwrites init_dyn_addr with the static address, and a device
that requests nothing gets 0, which is indistinguishable from an explicit
0. U32_MAX means the property is absent, so a caller can tell a requested
address from no request.

Also extract i3c_bus_addr_is_reserved(), which answers for an address
rather than for a slot, so it can be used before a bus exists.
i3c_bus_init_addrslots() now walks the address space and asks it instead
of open-coding the same rule.

Preserve the existing address validation rules, including checking the
static address slot only when a static address is specified. Address 0
continues to represent the absence of a static address.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/internals.h |   6 ++
 drivers/i3c/master.c    | 175 ++++++++++++++++++++++++++++------------
 2 files changed, 128 insertions(+), 53 deletions(-)

diff --git a/drivers/i3c/internals.h b/drivers/i3c/internals.h
index 24f67fef65bd..fc62109af882 100644
--- a/drivers/i3c/internals.h
+++ b/drivers/i3c/internals.h
@@ -20,6 +20,12 @@ void i3c_bus_normaluse_unlock(struct i3c_bus *bus);
 
 u32 i3c_dev_supported_xfer_modes_locked(struct i3c_dev_desc *dev);
 
+bool i3c_bus_addr_is_reserved(u16 addr);
+
+int i3c_master_parse_i3c_boardinfo(struct fwnode_handle *fwnode, u32 *reg,
+				   struct i3c_dev_boardinfo *boardinfo,
+				   u32 *assigned_addr);
+
 int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev);
 int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev,
 			    struct i3c_xfer *xfers,
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index ec2fb8c1925e..6cd6e73645d4 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -502,23 +502,46 @@ static int i3c_bus_get_free_addr(struct i3c_bus *bus, u8 start_addr)
 	return -ENOMEM;
 }
 
-static void i3c_bus_init_addrslots(struct i3c_bus *bus)
+/**
+ * i3c_bus_addr_is_reserved() - Tell whether an address is reserved by I3C
+ * @addr: Address to test, which must be within %I3C_MAX_ADDR.
+ *
+ * A property of the address itself, not of any bus, so it also answers for an
+ * address firmware describes before any slot exists.
+ *
+ * Return: true if no device may use @addr.
+ */
+bool i3c_bus_addr_is_reserved(u16 addr)
 {
 	int i;
 
 	/* Addresses 0 to 7 are reserved. */
-	for (i = 0; i < 8; i++)
-		i3c_bus_set_addr_slot_status(bus, i, I3C_ADDR_SLOT_RSVD);
+	if (addr < 8)
+		return true;
 
 	/*
-	 * Reserve broadcast address and all addresses that might collide
-	 * with the broadcast address when facing a single bit error.
+	 * The broadcast address, and all addresses that might collide with
+	 * the broadcast address when facing a single bit error.
 	 */
-	i3c_bus_set_addr_slot_status(bus, I3C_BROADCAST_ADDR,
-				     I3C_ADDR_SLOT_RSVD);
+	if (addr == I3C_BROADCAST_ADDR)
+		return true;
+
 	for (i = 0; i < 7; i++)
-		i3c_bus_set_addr_slot_status(bus, I3C_BROADCAST_ADDR ^ BIT(i),
-					     I3C_ADDR_SLOT_RSVD);
+		if (addr == (I3C_BROADCAST_ADDR ^ BIT(i)))
+			return true;
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(i3c_bus_addr_is_reserved);
+
+static void i3c_bus_init_addrslots(struct i3c_bus *bus)
+{
+	unsigned int addr;
+
+	for (addr = 0; addr <= I3C_MAX_ADDR; addr++)
+		if (i3c_bus_addr_is_reserved(addr))
+			i3c_bus_set_addr_slot_status(bus, addr,
+						     I3C_ADDR_SLOT_RSVD);
 }
 
 static void i3c_bus_cleanup(struct i3c_bus *i3cbus)
@@ -3207,6 +3230,82 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 	return 0;
 }
 
+/**
+ * i3c_master_parse_i3c_boardinfo() - Validate a firmware node description
+ * @fwnode: Firmware node describing an I3C device.
+ * @reg: The three "reg" cells of @fwnode.
+ * @boardinfo: Returns the addresses, PID and assignment method of the device.
+ * @assigned_addr: Returns the "assigned-address" property as firmware wrote
+ *		   it, left untouched when the property is absent. The caller
+ *		   must initialize it to %U32_MAX. This differs from
+ *		   @boardinfo->init_dyn_addr, the address the device ends up
+ *		   asking for: SETAASA replaces that with the static address,
+ *		   and a device that asks for nothing gets 0.
+ *
+ * Fill @boardinfo in from what firmware says, without consulting or modifying
+ * any bus state. This makes it usable both to create boardinfo and to find out
+ * which addresses a firmware node needs, which an I3C hub has to know about a
+ * device on a bus it does not own.
+ *
+ * Context: Any. No shared state is read or written.
+ *
+ * Return: 0 if @boardinfo was filled in, or -EINVAL if firmware does not
+ *	   describe a usable I3C device.
+ */
+int i3c_master_parse_i3c_boardinfo(struct fwnode_handle *fwnode, u32 *reg,
+				   struct i3c_dev_boardinfo *boardinfo,
+				   u32 *assigned_addr)
+{
+	u32 init_dyn_addr = 0, static_addr_method = 0;
+
+	if (reg[0] > I3C_MAX_ADDR)
+		return -EINVAL;
+
+	boardinfo->static_addr = reg[0];
+
+	if (!fwnode_property_read_u32(fwnode, "mipi-i3c-static-method", &static_addr_method))
+		boardinfo->static_addr_method = static_addr_method &
+					(I3C_ADDR_METHOD_SETDASA | I3C_ADDR_METHOD_SETAASA);
+
+	if (!fwnode_property_read_u32(fwnode, "assigned-address", &init_dyn_addr)) {
+		/*
+		 * When a device advertises both SETDASA and SETAASA, an explicit
+		 * dynamic address selects SETDASA (MIPI DISCO prefers it); drop
+		 * SETAASA so it is not used for this device.
+		 */
+		if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETDASA)
+			boardinfo->static_addr_method &= ~I3C_ADDR_METHOD_SETAASA;
+
+		if (init_dyn_addr > I3C_MAX_ADDR)
+			return -EINVAL;
+
+		*assigned_addr = init_dyn_addr;
+	}
+
+	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
+		/* For SETAASA, static address is taken as the dynamic address. */
+		init_dyn_addr = boardinfo->static_addr;
+	}
+
+	boardinfo->pid = ((u64)reg[1] << 32) | reg[2];
+
+	/* For SETAASA devices, validate the static address instead of PID */
+	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
+		if (!boardinfo->static_addr)
+			return -EINVAL;
+	} else {
+		if (!I3C_PID_MANUF_ID(boardinfo->pid) ||
+		    (boardinfo->pid & GENMASK_ULL(63, 48)) ||
+		    I3C_PID_RND_LOWER_32BITS(boardinfo->pid))
+			return -EINVAL;
+	}
+
+	boardinfo->init_dyn_addr = init_dyn_addr;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(i3c_master_parse_i3c_boardinfo);
+
 static void i3c_master_put_boardinfo_fwnode(void *data)
 {
 	struct i3c_dev_boardinfo *boardinfo = data;
@@ -3259,70 +3358,40 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	struct i3c_dev_boardinfo *boardinfo;
 	struct device *dev = &master->dev;
 	enum i3c_addr_slot_status addrstatus;
-	u32 init_dyn_addr = 0, static_addr_method = 0;
+	u32 assigned_addr = U32_MAX;
 	int ret;
 
 	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
 	if (!boardinfo)
 		return -ENOMEM;
 
-	if (reg[0]) {
-		if (reg[0] > I3C_MAX_ADDR)
-			return -EINVAL;
+	ret = i3c_master_parse_i3c_boardinfo(fwnode, reg, boardinfo,
+					     &assigned_addr);
+	if (ret)
+		return ret;
 
+	/*
+	 * The bus is still being brought up, so every address firmware
+	 * describes has to be free. "assigned-address" is checked as firmware
+	 * wrote it, so address 0 is not read as "no address requested".
+	 */
+	if (boardinfo->static_addr) {
 		addrstatus = i3c_bus_get_addr_slot_status(&master->bus,
-							  reg[0]);
+							  boardinfo->static_addr);
 		if (addrstatus != I3C_ADDR_SLOT_FREE)
 			return -EINVAL;
 	}
 
-	boardinfo->static_addr = reg[0];
-
-	if (!fwnode_property_read_u32(fwnode, "mipi-i3c-static-method", &static_addr_method))
-		boardinfo->static_addr_method = static_addr_method &
-					(I3C_ADDR_METHOD_SETDASA | I3C_ADDR_METHOD_SETAASA);
-
-	if (!fwnode_property_read_u32(fwnode, "assigned-address", &init_dyn_addr)) {
-		/*
-		 * When a device advertises both SETDASA and SETAASA, an explicit
-		 * dynamic address selects SETDASA (MIPI DISCO prefers it); drop
-		 * SETAASA so it is not used for this device.
-		 */
-		if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETDASA)
-			boardinfo->static_addr_method &= ~I3C_ADDR_METHOD_SETAASA;
-
-		if (init_dyn_addr > I3C_MAX_ADDR)
-			return -EINVAL;
-
+	if (assigned_addr != U32_MAX) {
 		addrstatus = i3c_bus_get_addr_slot_status(&master->bus,
-							  init_dyn_addr);
+							  assigned_addr);
 		if (addrstatus != I3C_ADDR_SLOT_FREE)
 			return -EINVAL;
 	}
 
-	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
-		/* For SETAASA, static address is taken as the dynamic address. */
-		init_dyn_addr = boardinfo->static_addr;
-	}
-
 	/* Update the address methods required for device discovery */
 	master->addr_method |= boardinfo->static_addr_method;
 
-	boardinfo->pid = ((u64)reg[1] << 32) | reg[2];
-
-	/* For SETAASA devices, validate the static address instead of PID */
-	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
-		if (!boardinfo->static_addr)
-			return -EINVAL;
-	} else {
-		if (!I3C_PID_MANUF_ID(boardinfo->pid) ||
-		    (boardinfo->pid & GENMASK_ULL(63, 48)) ||
-		    I3C_PID_RND_LOWER_32BITS(boardinfo->pid))
-			return -EINVAL;
-	}
-
-	boardinfo->init_dyn_addr = init_dyn_addr;
-
 	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
 	if (ret) {
 		devm_kfree(dev, boardinfo);
-- 
2.25.1

