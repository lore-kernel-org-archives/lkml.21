Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576618;
	b=3FDADgCFbu892qoVLuMbvm30j16wtsrGFR7Ckn/0QTtLOSqMcYETMZ1IFucGuh3nWtLS
	 w6RNgRNGJGCAM/QN+hrRa0/8xVFOfsgVHhwEDCXohXESXEOR2TLISfmJe6/kD5K8BfHMK
	 68IlLLD1twcQ10Lv5LLxv4HSZx4VWgmopgBIwpiKbSiOOGWigU+ZyyOdp4IScFWTOFCxe
	 6CxgK4R/SVuu3FWGHqcqWEHKHvtvlWrdolAgE3jDTPj8XIQ63jbK6bGUjfznsSLpl0OwK
	 WO9dt8BlRrTA4DAaq7a0wMxdBdLRl6pUUJ5/0m244w0LpbZCp45rMdEx/dVRkwv3wJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576618;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tJUz7DZbjk2Islzyu9p0LR6y+O4ufmrLezhLN4JuwZM=;
	b=p9sqQq6vHmZJt/RrWy6ccf4YiY7WEGJE3qIT3hJ1OYdLjXhBIByZR+X8EgrlLqJr1If9
	 XDepJBb/vT7CPjLJGsi3GoEfAvHsvUxRfDEPGKGAuiC/oMFOy4/u86vPt+W6X7RF/hIEE
	 tDzoAAnX9tSbQDpueNcWW+lRBugea11o/HB8zvsg5SB1cRd/Tl7WdSAY36pYlYFYBdR/t
	 Sq+j+GQLLiHQClBOdY8ZwEJoOaMGh9vMbeNf6T9UJ5NujBqqOy6BuPtV5gFCSJ20ysgy4
	 ZZbOFFx+KhhW3xqmKmfdFLrAimptXtTMP5kzVDFcnI40Dnne6DcYxkVrtr75UkPFCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=jzVTiuPz;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB25606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB25606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=jzVTiuPz
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id DB19E600008F;
	Fri, 18 Dec 2026 07:50:15 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gHthp48iXjyI; Fri, 18 Dec 2026 07:50:15 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 16CE160000A3;
	Fri, 18 Dec 2026 07:50:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 16CE160000A3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576615;
	bh=tJUz7DZbjk2Islzyu9p0LR6y+O4ufmrLezhLN4JuwZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jzVTiuPz/bq7lG40ohnQAC79FRugasV/S23NUDztuovPi9sSL53+L41lY0i8AhipV
	 02aasDy/8VLYFYHUyAhY8JUlv9OZE2C0q2k0WXvp0qvLZJa3nf6pJ8ZQY1yw2EMAqm
	 kML8j3SNJsvAu/0HmcDT77ikEVtMlCOizDZWQk9DuH2DMbEZgV1UW/wUegK8hA6GT6
	 9Qd/+AUiL+4vEz3aka6E0PRmfTohpaUcGcJoDgmHD8yB3a5wxf4k1KRikB1IfLVGYW
	 nJ2u0Ra0BE72pqw38NlR4TH0l14ng7xyaA99w/gIpFhOiyZ9sJ3spZvO/HYC2U7mbS
	 6rOFr2TGVtGqA==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id DB8AA18000AC;
	Fri, 18 Dec 2026 14:50:13 +0800 (+08)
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
Subject: [PATCH v24 03/11] i3c: master: Track device address slot ownership
Date: Fri, 18 Dec 2026 12:19:56 +0530
Message-Id: <20261218065004.3915317-4-lakshay.piplani@nxp.com>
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

i3c_master_put_i3c_addrs() releases address slots based on the addresses
in the device descriptor, which is not proof that this controller ever
took them.

i3c_master_attach_boardinfo() copies boardinfo->static_addr into
info.static_addr after the slots were taken, so detaching a device frees
a static address slot it never claimed. Freeing it while its real owner
still uses it lets dynamic address assignment hand the same address to a
second device.

boardinfo->init_dyn_addr is only the address firmware prefers, not proof
of ownership. A device may never receive it, and the slot may instead
hold an I2C device or an address another driver reserved on this bus.
Releasing it on detach drops a reservation this controller does not own.

Record the slots actually acquired in i3c_master_get_i3c_addrs() and
release exactly those. A static address slot that was already taken is
not recorded, so the pre-reserved init_dyn_addr case still attaches
without claiming ownership. i3c_master_reattach_i3c_dev_locked() gives
back an old dynamic address only when this device is what took it.

With the slots now released on detach, i3c_master_detach_free_devs() no
longer needs to release boardinfo->init_dyn_addr separately.

Also stop dereferencing dev->boardinfo unconditionally in
i3c_master_get_i3c_addrs(). A device discovered through dynamic address
assignment has no boardinfo until i3c_master_attach_boardinfo() runs.

Fixes: 9da36a7ec421 ("i3c: master add i3c_master_attach_boardinfo to preserve boardinfo")
Fixes: 3082990592f7 ("i3c: master: Fix miss free init_dyn_addr at i3c_master_put_i3c_addrs()")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c       | 71 +++++++++++++++++++++++++++++---------
 include/linux/i3c/master.h | 10 ++++++
 2 files changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 1be196661b92..ec2fb8c1925e 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -1885,24 +1885,48 @@ static bool i3c_master_i3c_dev_present(struct i3c_master_controller *master, uns
 	return false;
 }
 
+/**
+ * i3c_master_put_i3c_addrs() - Give back the address slots of a device
+ * @dev: I3C device descriptor being detached or rolled back.
+ *
+ * Release only the slots this controller acquired for @dev. The addresses in
+ * the descriptor are not proof of ownership: a static address may have been
+ * copied in from boardinfo after the slots were taken, and an init_dyn_addr
+ * the device never received may belong to an I2C device or an address
+ * reservation made by another driver.
+ *
+ * Context: The caller must hold the bus lock.
+ */
 static void i3c_master_put_i3c_addrs(struct i3c_dev_desc *dev)
 {
 	struct i3c_master_controller *master = i3c_dev_get_master(dev);
 
-	if (dev->info.static_addr)
+	if (dev->taken_static_addr) {
 		i3c_bus_set_addr_slot_status(&master->bus,
-					     dev->info.static_addr,
-					     I3C_ADDR_SLOT_FREE);
-
-	if (dev->info.dyn_addr)
-		i3c_bus_set_addr_slot_status(&master->bus, dev->info.dyn_addr,
+					     dev->taken_static_addr,
 					     I3C_ADDR_SLOT_FREE);
+		dev->taken_static_addr = 0;
+	}
 
-	if (dev->boardinfo && dev->boardinfo->init_dyn_addr)
-		i3c_bus_set_addr_slot_status(&master->bus, dev->boardinfo->init_dyn_addr,
+	if (dev->taken_dyn_addr) {
+		i3c_bus_set_addr_slot_status(&master->bus,
+					     dev->taken_dyn_addr,
 					     I3C_ADDR_SLOT_FREE);
+		dev->taken_dyn_addr = 0;
+	}
 }
 
+/**
+ * i3c_master_get_i3c_addrs() - Take the address slots a device needs
+ * @dev: I3C device descriptor being attached.
+ *
+ * Claim the slots @dev is about to use and record them, so that
+ * i3c_master_put_i3c_addrs() gives back exactly what was taken.
+ *
+ * Context: The caller must hold the bus lock.
+ *
+ * Return: 0 on success, or -EBUSY if an address is in use.
+ */
 static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
 {
 	struct i3c_master_controller *master = i3c_dev_get_master(dev);
@@ -1918,12 +1942,17 @@ static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
 		 * equal, allow this case to pass.
 		 */
 		if (status != I3C_ADDR_SLOT_FREE &&
-		    dev->info.static_addr != dev->boardinfo->init_dyn_addr)
+		    (!dev->boardinfo ||
+		     dev->info.static_addr != dev->boardinfo->init_dyn_addr))
 			return -EBUSY;
 
 		i3c_bus_set_addr_slot_status(&master->bus,
 					     dev->info.static_addr,
 					     I3C_ADDR_SLOT_I3C_DEV);
+
+		/* Only a slot that was free is recorded as taken by this device. */
+		if (status == I3C_ADDR_SLOT_FREE)
+			dev->taken_static_addr = dev->info.static_addr;
 	}
 
 	/*
@@ -1941,15 +1970,18 @@ static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
 
 		i3c_bus_set_addr_slot_status(&master->bus, dev->info.dyn_addr,
 					     I3C_ADDR_SLOT_I3C_DEV);
+		dev->taken_dyn_addr = dev->info.dyn_addr;
 	}
 
 	return 0;
 
 err_release_static_addr:
-	if (dev->info.static_addr)
+	if (dev->taken_static_addr) {
 		i3c_bus_set_addr_slot_status(&master->bus,
-					     dev->info.static_addr,
+					     dev->taken_static_addr,
 					     I3C_ADDR_SLOT_FREE);
+		dev->taken_static_addr = 0;
+	}
 
 	return -EBUSY;
 }
@@ -2056,9 +2088,15 @@ int i3c_master_reattach_i3c_dev_locked(struct i3c_dev_desc *dev,
 		i3c_bus_set_addr_slot_status(&master->bus,
 					     dev->info.dyn_addr,
 					     I3C_ADDR_SLOT_I3C_DEV);
-		if (old_dyn_addr)
+		/*
+		 * @old_dyn_addr may name a slot owned by something else, so
+		 * only give it back if this device is what took it.
+		 */
+		if (old_dyn_addr && old_dyn_addr == dev->taken_dyn_addr)
 			i3c_bus_set_addr_slot_status(&master->bus, old_dyn_addr,
 						     I3C_ADDR_SLOT_FREE);
+
+		dev->taken_dyn_addr = dev->info.dyn_addr;
 	}
 
 	ret = i3c_master_reattach_i3c_dev_controller_locked(dev, old_dyn_addr);
@@ -2463,13 +2501,12 @@ static void i3c_master_detach_free_devs(struct i3c_master_controller *master)
 
 	list_for_each_entry_safe(i3cdev, i3ctmp, &master->bus.devs.i3c,
 				 common.node) {
+		/*
+		 * Detaching releases the slots taken for the device, so
+		 * boardinfo->init_dyn_addr needs no separate release.
+		 */
 		i3c_master_detach_i3c_dev(i3cdev);
 
-		if (i3cdev->boardinfo && i3cdev->boardinfo->init_dyn_addr)
-			i3c_bus_set_addr_slot_status(&master->bus,
-					i3cdev->boardinfo->init_dyn_addr,
-					I3C_ADDR_SLOT_FREE);
-
 		if (i3cdev != master->this)
 			i3c_master_free_i3c_dev(i3cdev);
 	}
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index d58070a72a49..81ea4be996b0 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -215,12 +215,20 @@ struct i3c_dev_boardinfo {
  *	 code should manipulate it in when updating the dev <-> desc link or
  *	 when propagating IBI events to the driver
  * @boardinfo: pointer to the boardinfo attached to this I3C device
+ * @taken_static_addr: static address slot this controller acquired, or 0.
+ *		       Not the same as @info.static_addr, which boardinfo may
+ *		       name without the slot having been taken.
+ * @taken_dyn_addr: dynamic address slot this controller acquired, or 0. An
+ *		    init_dyn_addr is only a firmware preference.
  *
  * Internal representation of an I3C device. This object is only used by the
  * core and passed to I3C master controller drivers when they're requested to
  * do some operations on the device.
  * The core maintains the link between the internal I3C dev descriptor and the
  * object exposed to the I3C device drivers (&struct_i3c_device).
+ *
+ * Only an address recorded in @taken_static_addr or @taken_dyn_addr is given
+ * back on detach, so cleanup cannot release another device's slot.
  */
 struct i3c_dev_desc {
 	struct i3c_i2c_dev_desc common;
@@ -229,6 +237,8 @@ struct i3c_dev_desc {
 	struct i3c_device_ibi_info *ibi;
 	struct i3c_device *dev;
 	const struct i3c_dev_boardinfo *boardinfo;
+	u8 taken_static_addr;
+	u8 taken_dyn_addr;
 };
 
 /**
-- 
2.25.1

