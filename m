Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576625;
	b=ZoxnRV7zzcxUCYRHCvVQYAsy2tKKm2FbZO99idX0dxW6Lvd2Glxf2odmStFebcCdCmS0
	 mXxReAczBwbE9eZHP5EH0IDemD5HyPfkvK5sz0AHIjPemhC+c93x5R2T6UIOv9PPPho+6
	 W+BB/893mxnYYHl3Ere4NFgWQqfLeyS7glcHcAPZ2+on46LkHbEjXOMW8VSGaZj30gC7Y
	 N1p7Nd4esbbR3J2mHGhaQgJRhX6UaHaS8DwzguKkoKYaJamO1C8IC7k+uxsRoIojEUTjC
	 ZclQcOFvv9Yjt79oJ6xNbLajXzoaVxxHPFgHsVi0w8qIcTrhPZDBgAOjmJDzE/i9Daw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576625;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0HVg8JJUX6Wxq4PmUGz/ALiA64XxZ5AB67MOKtQDD0c=;
	b=TNux/Y23IxNrBwSdzzXIvtcOAglG3ae5P1lEUU1G964twObR94iaa1F9Xg6gc5q6V7hn
	 n+DQl+Qj9xzivsiyyI8eIF74s3VyLby0vqdMpMwIBWI3THbT4HnX7cfASIAItR0pLz7s9
	 TZvB8wdMqfhlo9TVbejK5VZDXAYX5sOsPVu4BV4FH49/QeUGciVYO3IS7NcxeNisZHzHe
	 ZGFb/DVEfTs5NEWvg5sb53mZFL2ea01pkCLvYtrhTMM4Y5FJJg464Qts/7PLZ4xOwdLzC
	 UYYqrMm3pKj93NUR3YQeJLYt1tBlf+INZj+SqjmAyS5oXjmJjeQtmT6UwpEVvKZCw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=UEoJAHdV;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F492606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F492606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=UEoJAHdV
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id A3C1B60000B5;
	Fri, 18 Dec 2026 07:50:22 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Ht6FVzL0sO9; Fri, 18 Dec 2026 07:50:21 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 735B160000B6;
	Fri, 18 Dec 2026 07:50:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 735B160000B6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576620;
	bh=0HVg8JJUX6Wxq4PmUGz/ALiA64XxZ5AB67MOKtQDD0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UEoJAHdVevrY8oXlDynJHkbPMSWv2PFc7d2ytTqq32ywIIAn+4sz33T48INVqAKdn
	 kteUn6ll9vNJpxuMtu232aQ4zw/AaNDuI71RTCt5N2REhquKZLp+VyB9E/rNvKnJPL
	 ILZFrZVGVUz+BalRcpE07lW6lrvfziqVK9vZAIDkCFptvFllljf6S4HsAB/0VLhcUB
	 KyWSPtXGf7UgKYRp3VV1kdU0HiPiLHBv7SpV5sXciOE/0fYj4djYefA01Tq1FjlJpg
	 rB6DmVHKV1jRUqN5c2/3US6lFgnWiFU+zmFP4uZGZCI2Sv9rcdIZpIHm4xmQ6gTVIE
	 bWTFep2jxUcHw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 30F301800079;
	Fri, 18 Dec 2026 14:50:19 +0800 (+08)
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
Subject: [PATCH v24 06/11] i3c: hub: Fix downstream address reservations on parent bus
Date: Fri, 18 Dec 2026 12:19:59 +0530
Message-Id: <20261218065004.3915317-7-lakshay.piplani@nxp.com>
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

An I3C hub forwards transfers for its downstream buses to the physical
parent controller, so every downstream device shares the parent's single
address space. The hub did not tell the parent about those addresses, so
the parent was free to hand the same address to a device it discovered
itself, and two devices then answered to it.

Reserve on the parent bus the addresses that firmware describes for the
downstream buses, before any virtual controller is registered, and
distinguish what firmware is actually promising:

 - A device firmware describes for SETDASA or SETAASA is configured to a
   known address, so take a hard reservation for it. That is a commitment,
   so a conflicting hard reservation is an error and the whole scan is
   refused. For SETDASA the static address is reserved too while it
   differs, as the target answers there until the dynamic address is
   applied.

 - A device firmware describes for ENTDAA only prefers an address, so mark
   it as desired. The slot stays free, dynamic address assignment avoids it
   while a device that wants it may still appear, and address
   reconciliation does not mistake it for an orphaned device. Two nodes may
   therefore prefer the same address, or prefer one already in use, without
   failing the scan. Introduce i3c_bus_set_addr_slot_desired() for this,
   which sets only the desired flag and leaves the status alone.

A hard reservation belongs to the hub rather than to any device descriptor.
It is taken once from firmware and normally survives for the hub's
lifetime, including a descriptor attach failure and port switching;
descriptors only claim and release it. A scan that fails part way through
releases what it took, so a partially failed probe leaves no stale
reservation, and a rebind takes the reservations again from the same
firmware.

Releasing is conditional on the downstream ports being isolated. While a
port is still connected a downstream device remains reachable from the
parent, so giving its address back would let the parent reuse an address a
target still answers at. In that case the reservation records are freed but
the parent slots are deliberately left reserved for the remaining life of
the parent bus.

Also fix the parent-facing descriptor on a failed reattach. The virtual bus
learns a new dynamic address as soon as the target takes it, while the
parent only learns it from a successful reattach, so a failed callback left
the parent-facing descriptor naming an address the controller was never
programmed with, and the detach callback was then given the wrong address.
Keep a separate record of the last address the parent controller was
successfully programmed with, restore the previous descriptor information
when the callback fails, and refuse private transfers and new IBI requests
while the two disagree. Only the software snapshot is restored; a partial
hardware change the callback made before failing is not undone.

Describe the addresses with the shared firmware-node parser so that the hub
accepts exactly what the parent controller accepts, and refuses a
protocol-reserved address before anything is reserved or marked.

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>

---
Changes in v24:
 - Establish downstream address reservations during the Device Tree scan
   rather than device attachment, as suggested by Frank.
 - Maintain hub-owned reservations independently of device descriptor
   lifetime, retaining them across attach failures, detach and port
   switching.
 - Use the shared I3C core firmware parser and protocol-reserved address
   validation helper.
 - Reserve the effective dynamic address for SETAASA devices, including
   those without assigned-address.
 - Reserve distinct static and dynamic addresses for SETDASA devices.
 - Treat SETDASA and SETAASA addresses as hard reservations and ENTDAA
   addresses as preferences.
 - Collect desired-address markings during scanning and commit eligible
   markings after all target-port scans succeed.
 - Introduce reservation lifecycle helpers for the vendor driver to scan
   all ports before virtual controller registration.
 - Release hard reservations only after successful downstream port
   isolation, retaining reserved slots if isolation fails.
 - Validate reservation ownership before updating the parent-facing
   descriptor during reattach.
 - Track the dynamic address from the last successful parent attach or
   reattach and restore the previous descriptor information on reattach
   failure.
 - Reject private transfers and new IBI requests when the logical and
   tracked parent dynamic addresses disagree.
 - Use the tracked parent dynamic address during detach.
 - Split downstream ENTDAA boardinfo forwarding into patch 7, using the
   core support introduced in patches 2-5.
 - Defer reservation propagation across stacked hubs.
 - Rebase onto v7.4-rc7. 

Changes in v23:
 - Track parent bus address ownership per downstream I3C device.
 - Reserve addresses during attach before SETDASA or SETAASA.
 - Update parent address reservations during reattach.
 - Use I3C_ADDR_SLOT_RSVD to prevent occupied downstream addresses
   from being allocated or treated as orphaned parent-bus devices.
 - Release only device-owned parent address reservations during detach.
 - Document parent-owned ENTDAA discovery and address assignment.
 - Add the Fixes tag.
 - Rebase onto v7.4-rc4.

Changes in v22:
 - Add a generic I3C core fix for downstream DT-assigned address handling
   on the parent bus.
 - Introduce i3c_bus_set_addr_slot_desired() to set
   I3C_ADDR_SLOT_EXT_DESIRED without changing slot occupancy.
 - Avoid treating downstream addresses as orphaned parent-bus devices
   during DAA reconciliation.
 - Preserve downstream address preferences across parent DAA.
---
---
 drivers/i3c/hub.c          | 849 +++++++++++++++++++++++++++++++++----
 drivers/i3c/master.c       |  20 +
 include/linux/i3c/hub.h    |  17 +
 include/linux/i3c/master.h |   2 +
 4 files changed, 816 insertions(+), 72 deletions(-)

diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
index 539028768084..d7b88ef8b654 100644
--- a/drivers/i3c/hub.c
+++ b/drivers/i3c/hub.c
@@ -3,27 +3,262 @@
  * Copyright 2026 NXP
  * Generic I3C Hub core implementing virtual controller operations.
  */
+#include <dt-bindings/i3c/i3c.h>
+#include <linux/bitmap.h>
 #include <linux/i3c/device.h>
 #include <linux/i3c/hub.h>
 #include <linux/lockdep.h>
+#include <linux/of.h>
+#include <linux/property.h>
+#include <linux/slab.h>
 
 #include "internals.h"
 
+/*
+ * Address ownership model
+ *
+ * A hub exposes one virtual controller per target port but owns no address
+ * domain: all downstream devices share the dynamic address space of the
+ * physical parent controller.
+ *
+ * - A device firmware describes for SETDASA or SETAASA gets its address from
+ *   early address assignment and is registered on its target port's virtual
+ *   bus. Only such devices reach the attach, reattach and detach callbacks.
+ * - A device found by ENTDAA stays owned by the parent controller, which
+ *   i3c_hub_do_daa() forwards discovery to, whether or not firmware describes
+ *   it.
+ *
+ * Parent bus addresses are therefore reserved from the Device Tree before any
+ * virtual controller is registered. A reservation belongs to the hub, lives in
+ * i3c_hub.addr_resv and normally survives for the hub's lifetime, including
+ * descriptor attach failures and port switching; descriptors only claim and
+ * release it. Teardown returns the addresses once every target port has been
+ * isolated, so a rebind can reserve the same set. If isolation fails, the
+ * reservation records are freed but the parent slots stay reserved for the
+ * remaining life of the parent bus
+ * (see i3c_hub_release_parent_addrslots()).
+ */
+
+struct i3c_hub_dev_data;
+
+/**
+ * struct i3c_hub_addr_resv - One parent bus address reserved by a hub
+ * @node: Entry in i3c_hub.addr_resv.
+ * @fwnode: Firmware node this address was reserved for, with a reference
+ *	    held. It is the only identity the hub can prove, so an unowned
+ *	    reservation may only be claimed for the same firmware node.
+ * @owner: Descriptor currently using @addr, or NULL if none does.
+ * @addr: Reserved parent bus address.
+ */
+struct i3c_hub_addr_resv {
+	struct list_head node;
+	struct fwnode_handle *fwnode;
+	struct i3c_hub_dev_data *owner;
+	u8 addr;
+};
+
 /**
  * struct i3c_hub_dev_data - Per-downstream-device hub state
  * @parent_desc: Permanent parent-facing descriptor whose master points at the
  *		 physical parent controller, used to forward controller-specific
- *		 operations there.
- *
- * The logical descriptor on the virtual hub bus keeps its master aimed at the
- * virtual hub controller and is never modified. This separate descriptor lets
- * the controller-only core helpers resolve the physical parent without racing
- * concurrent readers on the virtual bus.
+ *		 operations there. The descriptor on the virtual bus keeps its
+ *		 master aimed at the virtual controller and is never modified,
+ *		 so the controller-only core helpers resolve the physical
+ *		 parent without racing readers on the virtual bus.
+ * @resv: Reservation this device claimed, or NULL if it has no address. The
+ *	  reservation belongs to the hub and outlives this descriptor.
+ * @parent_dyn_addr: Dynamic address the parent controller was last
+ *		     successfully programmed with, or 0 for the
+ *		     static-address fallback. The virtual bus runs ahead of
+ *		     the parent after a failed address change, so refreshes of
+ *		     @parent_desc.info clamp to this value (see
+ *		     i3c_hub_publish_parent_info()).
  */
 struct i3c_hub_dev_data {
 	struct i3c_dev_desc parent_desc;
+	struct i3c_hub_addr_resv *resv;
+	u8 parent_dyn_addr;
 };
 
+/**
+ * i3c_hub_find_addr_resv() - Look up a reservation by address
+ * @hub: Hub owning the reservation list.
+ * @addr: Parent bus address to look for.
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ *
+ * Return: The reservation for @addr, or NULL if this hub has not reserved it.
+ */
+static struct i3c_hub_addr_resv *i3c_hub_find_addr_resv(struct i3c_hub *hub,
+							u8 addr)
+{
+	struct i3c_hub_addr_resv *resv;
+
+	list_for_each_entry(resv, &hub->addr_resv, node) {
+		if (resv->addr == addr)
+			return resv;
+	}
+
+	return NULL;
+}
+
+/**
+ * i3c_hub_create_addr_resv() - Reserve a parent bus address from firmware
+ * @hub: Hub reserving the address.
+ * @parent: Physical parent controller whose address space the hub shares.
+ * @fwnode: Firmware node the address is reserved for.
+ * @addr: Address the downstream device will use on the parent bus.
+ *
+ * Mark @addr as I3C_ADDR_SLOT_RSVD so that the parent does not assign it to
+ * another device. A reserved slot is skipped by both passes of the parent
+ * address allocator and ignored by address reconciliation, which would treat
+ * an I3C_ADDR_SLOT_I3C_DEV slot with no parent descriptor as an orphaned
+ * device and register it on the parent bus. Any I3C_ADDR_SLOT_EXT_DESIRED
+ * marking is preserved.
+ *
+ * Only the Device Tree scan reserves addresses, so an already reserved address
+ * means a second firmware node asks for the same one, which is a conflict.
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ *
+ * Return: 0 on success, -EINVAL if @addr is not a valid dynamic address,
+ *	   -EBUSY if it is already reserved or in use, or -ENOMEM.
+ */
+static int i3c_hub_create_addr_resv(struct i3c_hub *hub,
+				    struct i3c_master_controller *parent,
+				    struct fwnode_handle *fwnode, u8 addr)
+{
+	struct i3c_hub_addr_resv *resv;
+
+	lockdep_assert_held_write(&parent->bus.lock);
+
+	if (!addr || addr > I3C_MAX_ADDR)
+		return -EINVAL;
+
+	if (i3c_hub_find_addr_resv(hub, addr))
+		return -EBUSY;
+
+	if (i3c_bus_get_addr_slot_status(&parent->bus, addr) !=
+	    I3C_ADDR_SLOT_FREE)
+		return -EBUSY;
+
+	resv = kzalloc_obj(*resv);
+	if (!resv)
+		return -ENOMEM;
+
+	INIT_LIST_HEAD(&resv->node);
+	resv->fwnode = fwnode_handle_get(fwnode);
+	resv->addr = addr;
+
+	i3c_bus_set_addr_slot_status(&parent->bus, addr, I3C_ADDR_SLOT_RSVD);
+	list_add_tail(&resv->node, &hub->addr_resv);
+
+	return 0;
+}
+
+/**
+ * i3c_hub_claim_addr_resv() - Take over a reservation this hub already holds
+ * @hub: Hub owning the reservation list.
+ * @parent: Physical parent controller whose address space the hub shares.
+ * @fwnode: Firmware node of the downstream device, or NULL if firmware does
+ *	    not describe it.
+ * @owner: Descriptor asking for the address.
+ * @addr: Address the downstream device uses on the parent bus.
+ * @resvp: Returns the reservation now owned by @owner.
+ *
+ * The Device Tree scan has already reserved every address a virtual-bus
+ * descriptor can use, so nothing is allocated here and no address slot is
+ * touched: a descriptor only takes ownership of an existing reservation.
+ *
+ * Ownership is handed over only when @owner already holds the reservation, or
+ * when nobody holds it and it was made for this very @fwnode. A NULL @fwnode
+ * is never proof of identity, so a descriptor firmware does not describe
+ * cannot take over an address another target may still answer at.
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ *
+ * Return: 0 on success, or -EBUSY if this hub has not reserved @addr for
+ *	   @owner.
+ */
+static int i3c_hub_claim_addr_resv(struct i3c_hub *hub,
+				   struct i3c_master_controller *parent,
+				   struct fwnode_handle *fwnode,
+				   struct i3c_hub_dev_data *owner, u8 addr,
+				   struct i3c_hub_addr_resv **resvp)
+{
+	struct i3c_hub_addr_resv *resv;
+
+	lockdep_assert_held_write(&parent->bus.lock);
+
+	resv = i3c_hub_find_addr_resv(hub, addr);
+	if (!resv)
+		return -EBUSY;
+
+	if (resv->owner) {
+		if (resv->owner != owner)
+			return -EBUSY;
+	} else if (!fwnode || resv->fwnode != fwnode) {
+		return -EBUSY;
+	}
+
+	resv->owner = owner;
+	*resvp = resv;
+
+	return 0;
+}
+
+/**
+ * i3c_hub_free_addr_resv() - Drop a reservation and free its address
+ * @parent: Physical parent controller whose address space the hub shares.
+ * @resv: Reservation to drop.
+ *
+ * Return the slot to I3C_ADDR_SLOT_FREE so that the parent can assign the
+ * address again. Any I3C_ADDR_SLOT_EXT_DESIRED marking is preserved.
+ *
+ * The caller must have established that no downstream target still answers at
+ * this address: the hub does not forward broadcast RSTDAA downstream, so a
+ * target keeps its address when it leaves the hub.
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ */
+static void i3c_hub_free_addr_resv(struct i3c_master_controller *parent,
+				   struct i3c_hub_addr_resv *resv)
+{
+	lockdep_assert_held_write(&parent->bus.lock);
+
+	i3c_bus_set_addr_slot_status(&parent->bus, resv->addr,
+				     I3C_ADDR_SLOT_FREE);
+	list_del(&resv->node);
+	fwnode_handle_put(resv->fwnode);
+	kfree(resv);
+}
+
+/**
+ * i3c_hub_put_dev_addr_resv() - Give up the reservation a descriptor owns
+ * @parent: Physical parent controller whose address space the hub shares.
+ * @data: Descriptor giving its reservation up.
+ *
+ * A descriptor owns at most one reservation, named by @data->resv: it claims
+ * an address at attach and only ever reattaches to that same address.
+ *
+ * The address itself stays reserved, as a target keeps whatever address it was
+ * given. The slot is only returned to the parent allocator at hub teardown
+ * (see i3c_hub_release_parent_addrslots()).
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ */
+static void i3c_hub_put_dev_addr_resv(struct i3c_master_controller *parent,
+				      struct i3c_hub_dev_data *data)
+{
+	lockdep_assert_held_write(&parent->bus.lock);
+
+	if (!data->resv)
+		return;
+
+	data->resv->owner = NULL;
+	data->resv = NULL;
+}
+
 /*
  * All i3c_bus rw_semaphores are initialized from a single call site in the
  * I3C core, so lockdep assigns them one shared class. When a hub forwards an
@@ -132,13 +367,61 @@ static void i3c_hub_master_bus_cleanup(struct i3c_master_controller *controller)
 	controller->this = NULL;
 }
 
+/**
+ * i3c_hub_publish_parent_info() - Refresh the parent-facing device information
+ * @data: Hub state of the downstream device.
+ * @info: Information the virtual bus currently holds for the device.
+ *
+ * Copy @info to the parent-facing descriptor, but keep the dynamic address the
+ * parent controller was last successfully programmed with. The virtual bus
+ * updates the address as soon as the target takes it, while the parent only
+ * learns about it from a reattach, so a failed reattach leaves the two
+ * disagreeing.
+ *
+ * The parent addresses a device as "dynamic address if it has one, static
+ * address otherwise", so publishing an address it has not programmed would
+ * make it talk to the wrong one and hand the wrong one to the detach callback.
+ * Clamping keeps the descriptor naming the address the parent controller was
+ * last successfully programmed with; a @parent_dyn_addr of 0 selects the
+ * static-address fallback.
+ *
+ * Context: The caller must hold the hub routing mutex.
+ */
+static void i3c_hub_publish_parent_info(struct i3c_hub_dev_data *data,
+					const struct i3c_device_info *info)
+{
+	data->parent_desc.info = *info;
+	data->parent_desc.info.dyn_addr = data->parent_dyn_addr;
+}
+
+/**
+ * i3c_hub_attach_i3c_dev() - Attach a downstream device to the parent
+ * @dev: Downstream device descriptor on a virtual hub bus.
+ *
+ * Allocate the parent-facing state for @dev, claim the reservation of the
+ * address it uses on the parent bus and forward the attach to the parent
+ * controller. The Device Tree scan has already reserved that address for this
+ * firmware node, so an address this hub does not hold is a firmware error and
+ * is refused.
+ *
+ * A failed parent callback does not tell the hub what the target did: a
+ * SETAASA target takes its address on the broadcast SETAASA regardless, and a
+ * failing SETDASA leaves it unknown whether the address was taken. The address
+ * is therefore kept reserved rather than assumed free, and only the claim is
+ * given up.
+ *
+ * Return: 0 on success, or a negative error code.
+ */
 static int i3c_hub_attach_i3c_dev(struct i3c_dev_desc *dev)
 {
 	struct i3c_master_controller *controller = i3c_dev_get_master(dev);
+	struct i3c_hub_addr_resv *resv = NULL;
 	struct i3c_hub_controller *hub_controller;
 	struct i3c_hub_dev_data *data;
 	struct i3c_master_controller *parent;
+	struct fwnode_handle *fwnode;
 	struct i3c_hub *hub;
+	u8 addr;
 	int ret;
 
 	hub_controller = dev_get_drvdata(&controller->dev);
@@ -164,26 +447,78 @@ static int i3c_hub_attach_i3c_dev(struct i3c_dev_desc *dev)
 	data->parent_desc.common.master = parent;
 	data->parent_desc.info = dev->info;
 
+	/*
+	 * An existing dynamic address stays in use; otherwise the core is about
+	 * to apply init_dyn_addr, which for SETAASA is the static address.
+	 */
+	addr = dev->info.dyn_addr;
+	fwnode = dev->boardinfo ? dev->boardinfo->fwnode : NULL;
+	if (!addr && dev->boardinfo)
+		addr = dev->boardinfo->init_dyn_addr;
+
 	i3c_bus_maintenance_lock(&parent->bus);
+	if (addr) {
+		ret = i3c_hub_claim_addr_resv(hub, parent, fwnode, data, addr,
+					      &resv);
+		if (ret) {
+			i3c_bus_maintenance_unlock(&parent->bus);
+			dev_err(&controller->dev,
+				"parent address 0x%02x is not reserved for this device\n",
+				addr);
+			goto err_free_data;
+		}
+	}
+
+	data->resv = resv;
+
 	ret = i3c_master_attach_i3c_dev_controller_locked(&data->parent_desc);
-	i3c_bus_maintenance_unlock(&parent->bus);
 	if (ret) {
-		mutex_destroy(&data->parent_desc.ibi_lock);
-		kfree(data);
-		return ret;
+		/* The address stays reserved; only the claim is given up. */
+		i3c_hub_put_dev_addr_resv(parent, data);
+		i3c_bus_maintenance_unlock(&parent->bus);
+		goto err_free_data;
 	}
 
+	data->parent_dyn_addr = dev->info.dyn_addr;
+	i3c_bus_maintenance_unlock(&parent->bus);
+
 	/* Link the hub-private data (see struct i3c_hub_dev_data). */
 	i3c_dev_set_master_data(dev, data);
 
 	return 0;
+
+err_free_data:
+	mutex_destroy(&data->parent_desc.ibi_lock);
+	kfree(data);
+
+	return ret;
 }
 
+/**
+ * i3c_hub_reattach_i3c_dev() - Tell the parent a downstream device is ready
+ * @dev: Downstream device descriptor on a virtual hub bus.
+ * @old_dyn_addr: Address the device used on the virtual bus before the change,
+ *		  or 0. Not used: the parent callback needs the address the
+ *		  parent controller holds, which is tracked separately.
+ *
+ * Called once the core has given @dev the address firmware asked for, which is
+ * the address attach already claimed the reservation of. Nothing is claimed or
+ * released here; the address is only checked against the reservation @dev
+ * holds, and a device arriving at an address this hub does not hold for it is
+ * refused rather than programmed into the parent controller.
+ *
+ * @parent_dyn_addr is advanced only once the parent callback has accepted the
+ * address, so it keeps naming what the parent is known to hold.
+ *
+ * Return: 0 on success, or a negative error code.
+ */
 static int i3c_hub_reattach_i3c_dev(struct i3c_dev_desc *dev,
 				    u8 old_dyn_addr)
 {
 	struct i3c_hub_dev_data *data = i3c_dev_get_master_data(dev);
 	struct i3c_master_controller *parent;
+	struct i3c_device_info old_info;
+	u8 new_addr;
 	int ret;
 
 	if (!data)
@@ -202,20 +537,58 @@ static int i3c_hub_reattach_i3c_dev(struct i3c_dev_desc *dev,
 	if (WARN_ON_ONCE(data->parent_desc.ibi))
 		return -EBUSY;
 
-	/*
-	 * Re-sync device information after the address change and reattach
-	 * under the parent bus lock so both updates are applied as one
-	 * operation with respect to parent controller state.
-	 */
+	new_addr = dev->info.dyn_addr;
+
 	i3c_bus_maintenance_lock(&parent->bus);
+
+	if (new_addr && (!data->resv || new_addr != data->resv->addr ||
+			 data->resv->owner != data)) {
+		i3c_bus_maintenance_unlock(&parent->bus);
+		dev_err(&parent->dev,
+			"downstream device %llx reattached to parent address 0x%02x this hub does not hold for it\n",
+			dev->info.pid, new_addr);
+
+		return -EBUSY;
+	}
+
+	/* The parent callback must see the device it is asked to reprogram. */
+	old_info = data->parent_desc.info;
 	data->parent_desc.info = dev->info;
+
 	ret = i3c_master_reattach_i3c_dev_controller_locked(&data->parent_desc,
-							    old_dyn_addr);
+							    data->parent_dyn_addr);
+	if (ret) {
+		/*
+		 * A failed callback does not say how far the parent controller
+		 * got, so @parent_dyn_addr keeps naming the last address it
+		 * was successfully programmed with. Only this software
+		 * snapshot is restored; any hardware change the callback made
+		 * before failing is not undone. While the tracked addresses
+		 * disagree, private transfers and new IBI requests are
+		 * refused. The reservation is untouched, as the target may
+		 * answer at either address.
+		 */
+		data->parent_desc.info = old_info;
+		i3c_bus_maintenance_unlock(&parent->bus);
+
+		return ret;
+	}
+
+	data->parent_dyn_addr = new_addr;
+
 	i3c_bus_maintenance_unlock(&parent->bus);
 
-	return ret;
+	return 0;
 }
 
+/**
+ * i3c_hub_detach_i3c_dev() - Detach a downstream device from the parent
+ * @dev: Downstream device descriptor on a virtual hub bus.
+ *
+ * Forward the detach to the parent controller and release the reservation
+ * @dev owns. The address stays reserved for its firmware node and is picked
+ * up again by the next attach.
+ */
 static void i3c_hub_detach_i3c_dev(struct i3c_dev_desc *dev)
 {
 	struct i3c_hub_dev_data *data = i3c_dev_get_master_data(dev);
@@ -234,11 +607,19 @@ static void i3c_hub_detach_i3c_dev(struct i3c_dev_desc *dev)
 	 */
 	WARN_ON_ONCE(data->parent_desc.ibi);
 
-	if (parent) {
-		i3c_bus_maintenance_lock(&parent->bus);
-		i3c_master_detach_i3c_dev_controller_locked(&data->parent_desc);
-		i3c_bus_maintenance_unlock(&parent->bus);
-	}
+	/*
+	 * A detach callback is given no address and derives it from the
+	 * descriptor, falling back to the static address. Point it at the
+	 * address the parent controller was last successfully programmed with,
+	 * which after a failed address change is not what the virtual bus
+	 * reports.
+	 */
+	data->parent_desc.info.dyn_addr = data->parent_dyn_addr;
+
+	i3c_bus_maintenance_lock(&parent->bus);
+	i3c_master_detach_i3c_dev_controller_locked(&data->parent_desc);
+	i3c_hub_put_dev_addr_resv(parent, data);
+	i3c_bus_maintenance_unlock(&parent->bus);
 
 	i3c_dev_set_master_data(dev, NULL);
 	mutex_destroy(&data->parent_desc.ibi_lock);
@@ -284,13 +665,9 @@ static int i3c_hub_do_daa(struct i3c_hub *hub,
 	 * across all downstream devices, even when they are behind different
 	 * target ports.
 	 *
-	 * The current hub model shares the parent controller's dynamic-address
-	 * domain and does not support independent per-port DAA domains, so a
-	 * DAA result does not go stale behind a port toggle. Addresses reserved
-	 * from the Device Tree are held for the lifetime of the parent bus and
-	 * are never released on a port toggle, so enabling or disabling a port
-	 * only gates reachability and never causes an address to be handed out
-	 * twice.
+	 * A reservation is never released on a port toggle, so enabling or
+	 * disabling a port only gates reachability and never causes the parent
+	 * allocator to hand the same address out twice.
 	 */
 	ret = i3c_master_do_daa(parent);
 	i3c_hub_disable_port(controller);
@@ -360,6 +737,15 @@ static int i3c_hub_send_ccc_cmd(struct i3c_hub *hub,
  *
  * Refreshes the parent-facing device info (while no IBI is pending) and
  * forwards private transfers through the hub to the parent controller.
+ *
+ * When the dynamic address on the virtual bus differs from the last address
+ * the parent controller was successfully programmed with, the transfer is
+ * rejected rather than put on the wire, because it is not known which address
+ * the target answers at. Only the tracked software addresses are compared; no
+ * probe of the target is attempted.
+ *
+ * Return: 0 on success, -EIO if the tracked addresses disagree, or a negative
+ *	   error code.
  */
 static int i3c_hub_master_priv_xfers(struct i3c_dev_desc *dev,
 				     struct i3c_xfer *xfers,
@@ -390,12 +776,27 @@ static int i3c_hub_master_priv_xfers(struct i3c_dev_desc *dev,
 	/* Lock order: hub routing mutex before the parent bus lock (see do_daa). */
 	mutex_lock(&hub->lock);
 
+	/*
+	 * After a failed reattach the target and the parent controller
+	 * disagree about the address, so refuse under the same lock that
+	 * publishes the information, before any parent operation.
+	 */
+	if (dev->info.dyn_addr != data->parent_dyn_addr) {
+		mutex_unlock(&hub->lock);
+		dev_err(&parent->dev,
+			"downstream device %llx unreachable: parent holds 0x%02x, target uses 0x%02x\n",
+			dev->info.pid, data->parent_dyn_addr,
+			dev->info.dyn_addr);
+
+		return -EIO;
+	}
+
 	/*
 	 * Only refresh the parent-facing info while no IBI is requested; once
 	 * parent_desc.ibi is set it must stay immutable (see i3c_hub_request_ibi()).
 	 */
 	if (!data->parent_desc.ibi)
-		data->parent_desc.info = dev->info;
+		i3c_hub_publish_parent_info(data, &dev->info);
 
 	i3c_hub_enable_port(controller);
 
@@ -492,6 +893,13 @@ static bool i3c_hub_master_supports_ccc_cmd(struct i3c_master_controller *contro
  * descriptor references the same IBI object so the physical controller uses
  * the logical workqueue, pending counter and client device during
  * asynchronous IBI delivery.
+ *
+ * When the tracked addresses disagree the request is refused, as for a private
+ * transfer (see i3c_hub_master_priv_xfers()), rather than leaving the parent
+ * watching an address the target may have left.
+ *
+ * Return: 0 on success, -EIO if the tracked addresses disagree, or a negative
+ *	   error code.
  */
 static int i3c_hub_request_ibi(struct i3c_dev_desc *desc,
 			       const struct i3c_ibi_setup *req)
@@ -524,7 +932,18 @@ static int i3c_hub_request_ibi(struct i3c_dev_desc *desc,
 	 * controller may use the descriptor asynchronously.
 	 */
 	mutex_lock(&hub->lock);
-	data->parent_desc.info = desc->info;
+
+	if (desc->info.dyn_addr != data->parent_dyn_addr) {
+		mutex_unlock(&hub->lock);
+		dev_err(&parent->dev,
+			"downstream device %llx unreachable: parent holds 0x%02x, target uses 0x%02x\n",
+			desc->info.pid, data->parent_dyn_addr,
+			desc->info.dyn_addr);
+
+		return -EIO;
+	}
+
+	i3c_hub_publish_parent_info(data, &desc->info);
 	data->parent_desc.dev = desc->dev;
 	data->parent_desc.ibi = desc->ibi;
 	mutex_unlock(&hub->lock);
@@ -740,8 +1159,9 @@ static void i3c_hub_set_routing_lock_class(struct i3c_hub *hub)
  * @ops: Vendor callbacks used to connect and disconnect target ports
  * @hub_dev: I3C device representing the hub on the parent bus
  *
- * Store the vendor callbacks and the hub device in @hub and initialize the
- * routing mutex used to serialize port switching and forwarding.
+ * Store the vendor callbacks and the hub device in @hub, initialize the
+ * routing mutex used to serialize port switching and forwarding, and start
+ * with an empty set of parent bus address reservations.
  *
  * @hub_dev must be a registered I3C device, so it already has a descriptor
  * and a parent controller.
@@ -753,77 +1173,362 @@ void i3c_hub_init(struct i3c_hub *hub,
 	hub->ops = ops;
 	hub->hub_dev = hub_dev;
 	mutex_init(&hub->lock);
+	INIT_LIST_HEAD(&hub->addr_resv);
+	bitmap_zero(hub->desired_pending, I3C_MAX_ADDR + 1);
 
 	i3c_hub_set_routing_lock_class(hub);
 }
 EXPORT_SYMBOL_GPL(i3c_hub_init);
 
+/**
+ * enum i3c_hub_dt_mode - How the core gives a Device Tree device its address
+ * @I3C_HUB_DT_ENTDAA: The device is found by ENTDAA. An "assigned-address" is
+ *		       only the address firmware prefers; the core asks for it
+ *		       with SETNEWDA once the device has shown up.
+ * @I3C_HUB_DT_SETDASA: The core sends SETDASA to the static address to move
+ *			the device to its "assigned-address". This is the
+ *			default for a device with both addresses, whether or not
+ *			"mipi-i3c-static-method" is present.
+ * @I3C_HUB_DT_SETAASA: The device takes its static address as its dynamic
+ *			address on the broadcast SETAASA.
+ */
+enum i3c_hub_dt_mode {
+	I3C_HUB_DT_ENTDAA,
+	I3C_HUB_DT_SETDASA,
+	I3C_HUB_DT_SETAASA,
+};
+
+/**
+ * struct i3c_hub_dt_dev - What a Device Tree node says about its addresses
+ * @mode: How the core will give the device its dynamic address.
+ * @static_addr: Static address from the first "reg" cell, or 0.
+ * @init_dyn_addr: Dynamic address the core will configure or ask for, which
+ *		   is the core's boardinfo init_dyn_addr: the static address
+ *		   for SETAASA, "assigned-address" otherwise, or 0 if firmware
+ *		   does not request one.
+ */
+struct i3c_hub_dt_dev {
+	enum i3c_hub_dt_mode mode;
+	u8 static_addr;
+	u8 init_dyn_addr;
+};
+
+/**
+ * i3c_hub_parse_dt_dev() - Work out which addresses a DT node needs
+ * @node: Device Tree node of a downstream device on a target-port bus.
+ * @out: Returns the addresses and the address assignment mode of the device.
+ *
+ * The node is read with the core's own parser, so the addresses this hub
+ * protects are by construction the ones the core later derives from it. No
+ * boardinfo is created; the core does that when the virtual controller is
+ * registered.
+ *
+ * The assignment method is chosen here because the core chooses it in
+ * i3c_master_bus_init() rather than while parsing: SETAASA when firmware asks
+ * for it, SETDASA for a device with both a static address and an address to
+ * move to, ENTDAA otherwise.
+ *
+ * The "assigned-address" firmware wrote is checked as written, not only
+ * through the effective init_dyn_addr, because a SETAASA node overrides that
+ * with its static address and would otherwise hide an address the parent
+ * controller refuses.
+ *
+ * Return: 0 if @out was filled in, -ENOENT if the node describes an I2C
+ *	   device, or a negative error code if the core would not accept it.
+ */
+static int i3c_hub_parse_dt_dev(struct device_node *node,
+				struct i3c_hub_dt_dev *out)
+{
+	struct i3c_dev_boardinfo boardinfo = {};
+	u32 assigned_addr = U32_MAX;
+	u32 reg[3];
+	int ret;
+
+	ret = of_property_read_u32_array(node, "reg", reg, ARRAY_SIZE(reg));
+	if (ret)
+		return ret;
+
+	/*
+	 * Devices with neither a PID nor a discovery method are I2C devices,
+	 * as decided by i3c_master_add_of_dev().
+	 */
+	if (!reg[1] && !of_property_present(node, "mipi-i3c-static-method"))
+		return -ENOENT;
+
+	ret = i3c_master_parse_i3c_boardinfo(of_fwnode_handle(node), reg,
+					     &boardinfo, &assigned_addr);
+	if (ret)
+		return ret;
+
+	/*
+	 * @assigned_addr is only written when the property exists, so an
+	 * explicit 0 is rejected rather than read as "no address requested".
+	 * The range is tested first because the reserved-address predicate
+	 * takes a narrower type. This refuses what the parent controller
+	 * refuses (see i3c_master_add_entdaa_boardinfo_locked()), before the
+	 * caller reserves or marks anything.
+	 */
+	if (assigned_addr != U32_MAX &&
+	    (assigned_addr > I3C_MAX_ADDR ||
+	     i3c_bus_addr_is_reserved(assigned_addr)))
+		return -EINVAL;
+
+	if (boardinfo.static_addr_method & I3C_ADDR_METHOD_SETAASA)
+		out->mode = I3C_HUB_DT_SETAASA;
+	else if (boardinfo.static_addr && boardinfo.init_dyn_addr)
+		out->mode = I3C_HUB_DT_SETDASA;
+	else
+		out->mode = I3C_HUB_DT_ENTDAA;
+
+	out->static_addr = boardinfo.static_addr;
+	out->init_dyn_addr = boardinfo.init_dyn_addr;
+
+	return 0;
+}
+
+/**
+ * i3c_hub_reserve_dt_addr() - Reserve one address a DT device will use
+ * @hub: Hub reserving the address.
+ * @parent: Physical parent controller whose address space the hub shares.
+ * @node: Device Tree node of the downstream device.
+ * @addr: Address to reserve.
+ *
+ * Context: The caller must hold the parent bus maintenance lock.
+ *
+ * Return: 0 on success, or a negative error code.
+ */
+static int i3c_hub_reserve_dt_addr(struct i3c_hub *hub,
+				   struct i3c_master_controller *parent,
+				   struct device_node *node, u8 addr)
+{
+	int ret;
+
+	ret = i3c_hub_create_addr_resv(hub, parent, of_fwnode_handle(node),
+				       addr);
+	if (ret)
+		dev_err(&parent->dev,
+			"%pOF: cannot reserve parent address 0x%02x (%d)\n",
+			node, addr, ret);
+
+	return ret;
+}
+
 /**
  * i3c_hub_reserve_parent_addrslots_from_dt() - Reserve child addresses in parent bus.
  * @hubc: I3C hub controller for a target-port virtual bus.
  * @node: Target-port bus Device Tree node.
  *
- * Reserve parent bus address slots for the assigned dynamic address of each
- * downstream I3C device described in the Device Tree, so that parent DAA does
- * not hand the same address to another device. Downstream devices behind hub
- * target ports share the parent controller's dynamic address space.
+ * Protect the parent bus addresses of the downstream I3C devices described
+ * under @node before any virtual controller is registered. Devices behind hub
+ * target ports share the parent controller's dynamic address space, so an
+ * address a later port will use must be protected from the parent DAA that an
+ * earlier port registration triggers.
+ *
+ * How an address is protected depends on how the core assigns it (see
+ * i3c_hub_parse_dt_dev()):
+ *
+ * - a SETAASA device takes its static address and a SETDASA device its
+ *   "assigned-address", so that address is reserved. For SETDASA the static
+ *   address is reserved too when it differs, as the target answers there until
+ *   the dynamic address is applied, and again after a power cycle;
+ * - an ENTDAA device has no guaranteed address, so its "assigned-address" is
+ *   only recorded as desired and the slot is left free.
+ *
+ * A desired marking cannot be withdrawn, so it is collected in
+ * @hub->desired_pending and applied by i3c_hub_commit_parent_addrslots() once
+ * every target-port scan has succeeded.
+ *
+ * An address occupancy conflict fails the scan for a hard reservation:
+ * an address a SETDASA or SETAASA device needs must be free and not
+ * already reserved for another node, as that address is a commitment.
+ * An ENTDAA preference is not, so it may overlap another node's preference
+ * or name an address already in use without failing the scan; dynamic
+ * address assignment then settles the conflict.
  *
- * The reservations describe a fixed Device Tree topology and are kept for the
- * lifetime of the parent bus; they are not released when a target port is
- * disconnected. If the hub is removed and probed again it re-reads the same
- * Device Tree and reserves the same addresses, so repeated probing does not
- * consume additional address space.
+ * This scan only decides which addresses to protect; it is not the full
+ * firmware validation. The core parses the same nodes again when each virtual
+ * controller is registered, so a node accepted here can still be rejected
+ * later, after earlier ports have been registered.
  *
- * Only the assigned dynamic addresses are reserved here. A hub that supports
- * hot-joining downstream devices would additionally have to reserve the static
- * addresses of every device that may appear. Supporting runtime hub hotplug
- * would also require tracking ownership of these reservations and releasing
- * them when a hub is removed.
+ * Only the addresses firmware describes are protected.
  *
  * Return: 0 on success, or a negative error code.
  */
 int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
 					     struct device_node *node)
 {
-	struct i3c_master_controller *parent = hubc->parent;
-	enum i3c_addr_slot_status status;
-	u32 assigned_addr;
-	u32 reg[3];
-	int ret;
+	struct i3c_master_controller *parent;
+	struct i3c_hub_dt_dev dt_dev;
+	struct i3c_hub *hub;
+	int ret = 0;
 
-	if (!parent || !node)
+	if (!hubc || !hubc->hub || !hubc->hub->hub_dev || !node)
 		return -ENODEV;
 
+	hub = hubc->hub;
+	parent = hubc->parent;
+
+	if (!parent)
+		return -ENODEV;
+
+	/*
+	 * Reserve the whole set this port needs as one step, so that a parent
+	 * DAA cannot run between two children of the same port.
+	 */
+	i3c_bus_maintenance_lock(&parent->bus);
+
 	for_each_available_child_of_node_scoped(node, child) {
+		ret = i3c_hub_parse_dt_dev(child, &dt_dev);
+		if (ret == -ENOENT) {
+			/* Nothing to protect for this node. */
+			ret = 0;
+			continue;
+		}
+
+		if (ret) {
+			dev_err(&parent->dev,
+				"%pOF: invalid downstream I3C device description (%d)\n",
+				child, ret);
+			break;
+		}
+
 		/*
-		 * Only consider addressable bus nodes: a valid "reg" is
-		 * required to describe a device, but its static-address value
-		 * does not affect the reservation below.
+		 * The core prefers init_dyn_addr for its own boardinfo, so the
+		 * parent should too, whatever the assignment mode.
 		 */
-		ret = of_property_read_variable_u32_array(child, "reg", reg, 1, 3);
-		if (ret < 0)
+		if (dt_dev.init_dyn_addr)
+			__set_bit(dt_dev.init_dyn_addr, hub->desired_pending);
+
+		/*
+		 * ENTDAA: the address is a preference, not a commitment, so
+		 * the slot stays free and nothing is reserved here.
+		 */
+		if (dt_dev.mode == I3C_HUB_DT_ENTDAA)
 			continue;
 
-		ret = of_property_read_u32(child, "assigned-address", &assigned_addr);
+		ret = i3c_hub_reserve_dt_addr(hub, parent, child,
+					      dt_dev.init_dyn_addr);
 		if (ret)
-			continue;
+			break;
+
+		/* Transient, so reserved but not recorded as desired. */
+		if (dt_dev.mode == I3C_HUB_DT_SETDASA &&
+		    dt_dev.static_addr != dt_dev.init_dyn_addr) {
+			ret = i3c_hub_reserve_dt_addr(hub, parent, child,
+						      dt_dev.static_addr);
+			if (ret)
+				break;
+		}
+	}
+
+	i3c_bus_maintenance_unlock(&parent->bus);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(i3c_hub_reserve_parent_addrslots_from_dt);
+
+/**
+ * i3c_hub_commit_parent_addrslots() - Apply the collected desired markings
+ * @hub: Hub whose target-port scans have all succeeded.
+ *
+ * Mark the addresses collected by i3c_hub_reserve_parent_addrslots_from_dt()
+ * as desired on the parent bus. A desired marking is only a preference, but it
+ * cannot be withdrawn, so it is applied once the hub is known to keep all of
+ * its reservations rather than during the scan that discovers them.
+ *
+ * Only a free address, or one this hub has reserved, is marked, so an address
+ * belonging to something else is left alone. On a reserved address the marking
+ * takes effect once the reservation is released, steering the parent allocator
+ * away from it while other addresses are still free.
+ */
+void i3c_hub_commit_parent_addrslots(struct i3c_hub *hub)
+{
+	struct i3c_master_controller *parent;
+	unsigned int addr;
+
+	if (!hub || !hub->hub_dev)
+		return;
+
+	parent = i3c_bus_to_i3c_master(hub->hub_dev->bus);
+
+	i3c_bus_maintenance_lock(&parent->bus);
+
+	for_each_set_bit(addr, hub->desired_pending, I3C_MAX_ADDR + 1) {
+		enum i3c_addr_slot_status status;
+
+		status = i3c_bus_get_addr_slot_status(&parent->bus, addr);
+		if (status == I3C_ADDR_SLOT_FREE ||
+		    i3c_hub_find_addr_resv(hub, addr))
+			i3c_bus_set_addr_slot_desired(&parent->bus, addr);
+	}
+
+	bitmap_zero(hub->desired_pending, I3C_MAX_ADDR + 1);
+
+	i3c_bus_maintenance_unlock(&parent->bus);
+}
+EXPORT_SYMBOL_GPL(i3c_hub_commit_parent_addrslots);
 
-		/* Skip nodes without a usable dynamic address. */
-		if (!assigned_addr || assigned_addr > I3C_MAX_ADDR)
+/**
+ * i3c_hub_release_parent_addrslots() - Give back the addresses a hub reserved
+ * @hub: Hub being torn down.
+ * @ports_isolated: Set if every target port was successfully disconnected, so
+ *		    that no downstream target can still be reached through the
+ *		    hub.
+ *
+ * Drop every reservation this hub still holds, so that repeated bind and
+ * unbind cycles do not leak parent bus address space. No record survives the
+ * unbind, so each address is handled only according to whether the downstream
+ * targets can still be reached.
+ *
+ * With @ports_isolated set the addresses go back to the parent allocator,
+ * which is what makes unbind and rebind work: the next probe reads the same
+ * Device Tree and reserves the same addresses. A disconnected target keeps its
+ * address but cannot answer, and the desired markings left by
+ * i3c_hub_commit_parent_addrslots() steer the allocator away meanwhile. Should
+ * an address be taken regardless, the next probe fails the scan with a
+ * conflict rather than reconnecting a target onto it.
+ *
+ * Without @ports_isolated the routes could not be cleared and a target may
+ * still answer at any address this hub handed out, so all of them are
+ * quarantined: the records are freed, but the parent slots are deliberately
+ * left I3C_ADDR_SLOT_RSVD for the remaining life of the parent bus.
+ */
+void i3c_hub_release_parent_addrslots(struct i3c_hub *hub, bool ports_isolated)
+{
+	struct i3c_hub_addr_resv *resv, *tmp;
+	struct i3c_master_controller *parent;
+	unsigned int quarantined = 0;
+
+	if (!hub || !hub->hub_dev)
+		return;
+
+	parent = i3c_bus_to_i3c_master(hub->hub_dev->bus);
+
+	i3c_bus_maintenance_lock(&parent->bus);
+
+	list_for_each_entry_safe(resv, tmp, &hub->addr_resv, node) {
+		if (!ports_isolated) {
+			/* Keep the slot reserved; only drop the record. */
+			quarantined++;
+			list_del(&resv->node);
+			fwnode_handle_put(resv->fwnode);
+			kfree(resv);
 			continue;
+		}
 
-		i3c_bus_maintenance_lock(&parent->bus);
-		status = i3c_bus_get_addr_slot_status(&parent->bus,
-						      assigned_addr);
-		if (status == I3C_ADDR_SLOT_FREE)
-			i3c_bus_set_addr_slot_status(&parent->bus,
-						     assigned_addr,
-						     I3C_ADDR_SLOT_I3C_DEV);
-		i3c_bus_maintenance_unlock(&parent->bus);
+		i3c_hub_free_addr_resv(parent, resv);
 	}
-	return 0;
+
+	bitmap_zero(hub->desired_pending, I3C_MAX_ADDR + 1);
+
+	i3c_bus_maintenance_unlock(&parent->bus);
+
+	if (quarantined)
+		dev_warn(&parent->dev,
+			 "%u downstream address(es) quarantined: target ports still connected\n",
+			 quarantined);
 }
-EXPORT_SYMBOL_GPL(i3c_hub_reserve_parent_addrslots_from_dt);
+EXPORT_SYMBOL_GPL(i3c_hub_release_parent_addrslots);
 
 MODULE_AUTHOR("Aman Kumar Pandey <aman.kumarpandey@nxp.com>");
 MODULE_AUTHOR("Vikash Bansal <vikash.bansal@nxp.com>");
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index b1d5b12aa274..a1c279fb01e1 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -449,6 +449,26 @@ void i3c_bus_set_addr_slot_status(struct i3c_bus *bus, u16 addr,
 }
 EXPORT_SYMBOL_GPL(i3c_bus_set_addr_slot_status);
 
+/**
+ * i3c_bus_set_addr_slot_desired() - Mark an I3C address as desired
+ * @bus: I3C bus.
+ * @addr: I3C address preferred by a device.
+ *
+ * Record that a device would like @addr without claiming that a device
+ * already uses it. Dynamic address assignment then avoids @addr while it
+ * is still free, but address reconciliation does not treat it as an
+ * orphaned device.
+ *
+ * The caller must hold the bus maintenance lock.
+ */
+void i3c_bus_set_addr_slot_desired(struct i3c_bus *bus, u16 addr)
+{
+	/* Narrow mask: set the desired flag without touching the status. */
+	i3c_bus_set_addr_slot_status_mask(bus, addr, I3C_ADDR_SLOT_EXT_DESIRED,
+					  I3C_ADDR_SLOT_EXT_DESIRED);
+}
+EXPORT_SYMBOL_GPL(i3c_bus_set_addr_slot_desired);
+
 static bool i3c_bus_dev_addr_is_avail(struct i3c_bus *bus, u8 addr)
 {
 	enum i3c_addr_slot_status status;
diff --git a/include/linux/i3c/hub.h b/include/linux/i3c/hub.h
index a368ea9e5ef7..03632c56b923 100644
--- a/include/linux/i3c/hub.h
+++ b/include/linux/i3c/hub.h
@@ -7,7 +7,9 @@
 #define _LINUX_I3C_HUB_H
 
 #include <linux/i3c/master.h>
+#include <linux/list.h>
 #include <linux/mutex.h>
+#include <linux/types.h>
 
 /**
  * struct i3c_hub - Generic I3C hub context
@@ -15,11 +17,22 @@
  * @hub_dev: I3C device representing the hub on the parent bus
  * @lock: Serializes hub port routing/forwarding; its lockdep class is keyed
  *        per hub nesting depth in i3c_hub_init().
+ * @addr_resv: Parent bus addresses this hub reserved for its downstream
+ *	       devices, each recording the firmware node it belongs to.
+ * @desired_pending: Addresses to mark as desired on the parent bus once every
+ *		     target-port scan has succeeded. A desired marking cannot
+ *		     be withdrawn, so it is applied by
+ *		     i3c_hub_commit_parent_addrslots().
+ *
+ * @addr_resv and @desired_pending are protected by the parent bus maintenance
+ * lock, which also guards the address slots they describe.
  */
 struct i3c_hub {
 	const struct i3c_hub_ops *ops;
 	struct i3c_device *hub_dev;
 	struct mutex lock; /* Serializes hub port routing. */
+	struct list_head addr_resv;
+	DECLARE_BITMAP(desired_pending, I3C_MAX_ADDR + 1);
 };
 
 struct i3c_hub_controller {
@@ -89,4 +102,8 @@ void i3c_hub_init(struct i3c_hub *hub,
 
 int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
 					     struct device_node *node);
+
+void i3c_hub_commit_parent_addrslots(struct i3c_hub *hub);
+
+void i3c_hub_release_parent_addrslots(struct i3c_hub *hub, bool ports_isolated);
 #endif
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index fc8b0bf8c435..a5abd360a337 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -805,6 +805,8 @@ i3c_bus_get_addr_slot_status(struct i3c_bus *bus, u16 addr);
 void i3c_bus_set_addr_slot_status(struct i3c_bus *bus, u16 addr,
 				  enum i3c_addr_slot_status status);
 
+void i3c_bus_set_addr_slot_desired(struct i3c_bus *bus, u16 addr);
+
 void i3c_bus_maintenance_lock(struct i3c_bus *bus);
 void i3c_bus_maintenance_unlock(struct i3c_bus *bus);
 #endif /* I3C_MASTER_H */
-- 
2.25.1

