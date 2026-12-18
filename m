Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556117;
	b=YAB4FoiTOt9GunH2ZuqkFldRfd16yrN1essjF+6lnsh3R1/OVfXyFbkYxZKUgWbZfN3B
	 vN/dVQ0RjImwVuPQ+NVv8HX45doAUx/VSTQnsf7xzOSk8VO7X9yC17vjroEO5C7IKIjIa
	 CdpB7bW/4qHQb8AujO8uD9s0fcYIDFZe/d1QfNJDJsK8Ut1MhEfMCW4GfJwTCKF9hiKrZ
	 IY2jcHoIZ4rkytTS9ELebOs0Sw5I2SAfoIZ2InsoTumzIRRdCMaXaK8eg4ZPwmmPe1yKX
	 dGxfr1Qqj9Tal4oZ9B3T8b0fXAPWwubYe62ou9B9CYPp39nwIQ6xK702Ev6QJSv2m7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556117;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O0A6JvYrnE/je+K1PCy4KqgQ5qq277bK5dur6iyXrYg=;
	b=E4XB7NN8FBSEJV12TxHrhrPclcBw5lPGBmzM08FaGvSru6o2clwC3qkgItC39T3t8cBg
	 olGDibdhsI2RpMZIyM7fwMYLkDgNkPtTuW6mujkfw1brD6FWW0G+s6biBpXhit5hnGBAb
	 SxenbxRyicMmVdKx/bEzhY10Z11NcBpDJUj4jfCWr0zJzO5tSUmOla6D817UMoCM/PBSP
	 ptf/aCoOp+FDBwLnxtZhWbQ4mYqijU5eW+nHFCDxN+Qx1MoVqI8Lvd12r+r8oCtoHS244
	 lOw8Pjmt+o4jbeTIerub0SG2MDtZH25ls0KHI3EJf66SiMApNfbBX+QMmgeUhH0faYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nebula-matrix.com;
	spf=pass smtp.mailfrom=nebula-matrix.com;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD023606A33C;
	Fri, 18 Dec 2026 01:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD023606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nebula-matrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebula-matrix.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06712908|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0841627-0.00283275-0.913005;FP=14074838165237615794|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=illusion.wang@nebula-matrix.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kQaVbLd_1797556105;
Received: from localhost.localdomain(mailfrom:illusion.wang@nebula-matrix.com fp:SMTPD_---.kQaVbLd_1797556105 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 09:08:26 +0800
From: "illusion.wang" <illusion.wang@nebula-matrix.com>
To: dimon.zhao@nebula-matrix.com,
	illusion.wang@nebula-matrix.com,
	alvin.wang@nebula-matrix.com,
	sam.chen@nebula-matrix.com,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	corbet@lwn.net,
	kuba@kernel.org,
	horms@kernel.org,
	linux-doc@vger.kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	lukas.bulwahn@redhat.com,
	edumazet@google.com,
	enelsonmoore@gmail.com,
	skhan@linuxfoundation.org,
	hkallweit1@gmail.com,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v36 net-next 7/8] net/nebula-matrix: add common/ctrl dev init/remove operation
Date: Fri, 18 Dec 2026 09:08:02 +0800
Message-ID: <20261218010807.4605-8-illusion.wang@nebula-matrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218010807.4605-1-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-1-illusion.wang@nebula-matrix.com>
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

From: illusion wang <illusion.wang@nebula-matrix.com>

Add nbl_dev.c, nbl_dev.h and nbl_def_dev.h to host device-level
initialization and teardown logic, and wire the new nbl_dev_init() /
nbl_dev_remove() entry points into core init/remove.

Common device setup allocates per-device state, initializes the mailbox
cleanup work and creates the mailbox channel queue.  VSI/ETH identity
lookup and MSI-X vector allocation are deferred to the subsequent start
routine, which is the only place that consumes them: the IDs feed the
MSI-X and queue setup.  Responder readiness is not the reason for the
deferral - nbl_probe_chip_deps() already holds a sibling in
-EPROBE_DEFER until function 0 has finished probing - but deferring does
keep this commit probeable on its own, without depending on a peer's
start path.

Control-PF-only setup invokes chip-level module initialization and
programs the mailbox QINFO routing table entries that map PF bus/devid
to the mailbox queue.

Each routing entry is read back immediately after it is programmed, and
a write that does not stick is retried before the probe is failed with
-EIO.  The probe-time driver_status clear in nbl_hw_init_leonis() starts
an asynchronous firmware reclaim pass that zeroes these entries; if that
pass outlives its best-effort wait window (see the deinit_module() notes
in the chip-wide init commit), it can wipe routing this probe has just
written.  The hardware exposes no cleanup-complete status, so the
read-back is the only way to turn that race into a visible probe failure
instead of a mailbox that silently misroutes and only surfaces as RPC
timeouts on the sibling PFs.

nbl_hw_init_leonis() also quiesces this PF's mailbox TX/RX QINFO entries
before that stale driver_status clear.  Those entries carry a ring base,
a size and QUEUE_EN; they survive a kexec or an unload that never
reached deinit_module(), there is no .shutdown callback, and until
nbl_dev_init() reprograms them a stale entry still points at DMA memory
this kernel may already have reallocated.  Bus Master Enable is the only
thing keeping the device from walking it, so both queues are stopped
before it is turned on - MMIO only, exactly like the FUNCTION_MSIX_MAP
scrub, and the same reasoning covers both sources of stale bus-master
state.

Init/teardown ordering is dictated by a hardware constraint rather than
by strict symmetry.  Init: program mailbox QINFO (control PF only),
create the mailbox queue, then run control device init_module.  Teardown:
stop the mailbox channel and drain all in-flight DMA first, then call
deinit_module().  This ordering prevents the firmware from reclaiming
the routing under a live transfer, which would leave the device DMAing
into released memory.

The firmware reclaims per-PF state (mailbox QINFO routing, qinfo
registers and the like) asynchronously once driver status is marked
inactive.  It does not revert the chip-wide datapath registers
configured by init_module; those stay valid until chip reset (see
nbl_hw_deinit_module()).  The device link created during non-control PF
probe makes the driver core unbind all sibling PFs before the control PF
is removed.

Programming the mailbox queue hands DMA descriptors to the device, so
bus mastering has to be enabled in this path rather than after
nbl_core_init() returns.  It must still stay off while stale bus-master
state is scrubbed - FUNCTION_MSIX_MAP in the resource layer and, earlier,
the mailbox QINFO entries in the hw layer - so nbl_core_init() enables
it between nbl_res_init_leonis() and nbl_dev_init().

Signed-off-by: illusion wang <illusion.wang@nebula-matrix.com>
---
 .../net/ethernet/nebula-matrix/nbl/Makefile   |   1 +
 .../nbl/nbl_channel/nbl_channel.c             |  20 +-
 .../net/ethernet/nebula-matrix/nbl/nbl_core.h |   1 +
 .../nebula-matrix/nbl/nbl_core/nbl_dev.c      | 339 ++++++++++++++++++
 .../nebula-matrix/nbl/nbl_core/nbl_dev.h      |  55 +++
 .../nebula-matrix/nbl/nbl_core/nbl_dispatch.c |  32 +-
 .../nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c  | 117 ++++--
 .../nbl/nbl_include/nbl_def_channel.h         |   4 +-
 .../nbl/nbl_include/nbl_def_dev.h             |  14 +
 .../nbl/nbl_include/nbl_def_hw.h              |   8 +-
 .../net/ethernet/nebula-matrix/nbl/nbl_main.c |  41 ++-
 11 files changed, 592 insertions(+), 40 deletions(-)
 create mode 100644 drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
 create mode 100644 drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.h
 create mode 100644 drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h

diff --git a/drivers/net/ethernet/nebula-matrix/nbl/Makefile b/drivers/net/ethernet/nebula-matrix/nbl/Makefile
index b7eebd89b..71fbe3ee7 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/Makefile
+++ b/drivers/net/ethernet/nebula-matrix/nbl/Makefile
@@ -11,4 +11,5 @@ nbl-objs +=	nbl_common/nbl_common.o \
 		nbl_hw/nbl_interrupt.o \
 		nbl_hw/nbl_chip.o \
 		nbl_core/nbl_dispatch.o \
+		nbl_core/nbl_dev.o \
 		nbl_main.o
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
index d045af945..bbb4fabf7 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
@@ -257,12 +257,13 @@ static int nbl_chan_config_queue(struct nbl_channel_mgt *chan_mgt,
 	return nbl_hw_config_mailbox_rxq(p, addr, size_bwid);
 }
 
-void nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
-				  u8 bus, u8 devid)
+int nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
+				 u8 bus, u8 devid)
 {
 	struct nbl_hw_mgt *p = chan_mgt->hw_mgt;
 	u32 pf_mask = 0;
 	u8 func_id;
+	int ret;
 
 	/*
 	 * k_pf_mask rule: bit N == 0 means PF#N enabled, bit N == 1 masked out.
@@ -273,13 +274,22 @@ void nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
 	 * (0xfe/0xfc/0xf0).  nbl_res_init_pf_num() enforces that before
 	 * nbl_dev_setup_chan_qinfo() reaches this op, so no second check is
 	 * done here.
+	 *
+	 * Each op call also verifies the entry it programmed; the first
+	 * mismatch is propagated so the probe can fail instead of running
+	 * on routing that firmware has already reclaimed.
 	 */
 	nbl_hw_get_host_pf_mask(p, &pf_mask);
 	for (func_id = 0; func_id < NBL_MAX_PF; func_id++) {
-		if (!(pf_mask & (1 << func_id)))
-			nbl_hw_cfg_mailbox_qinfo(p, func_id, bus, devid,
-						 func_id);
+		if (!(pf_mask & (1 << func_id))) {
+			ret = nbl_hw_cfg_mailbox_qinfo(p, func_id, bus,
+						       devid, func_id);
+			if (ret)
+				return ret;
+		}
 	}
+
+	return 0;
 }
 
 /*
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
index 90eb90de7..2a4392b33 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
@@ -24,6 +24,7 @@ struct nbl_core {
 	struct nbl_hw_mgt *hw_mgt;
 	struct nbl_resource_mgt *res_mgt;
 	struct nbl_dispatch_mgt *disp_mgt;
+	struct nbl_dev_mgt *dev_mgt;
 	struct nbl_channel_mgt *chan_mgt;
 };
 
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
new file mode 100644
index 000000000..11e4d83e8
--- /dev/null
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
@@ -0,0 +1,339 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026 Nebula Matrix Limited.
+ */
+#include <linux/device.h>
+#include <linux/pci.h>
+#include "nbl_dev.h"
+
+static void nbl_dev_init_msix_cnt(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+
+	/*
+	 * Reserve one MSI-X vector for the mailbox.  Nothing here
+	 * allocates or requests it: the start path, still inside probe,
+	 * uses this count to allocate the vectors and attach the handler.
+	 */
+	msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num = 1;
+}
+
+/* ----------  Channel config  ---------- */
+static int nbl_dev_setup_chan_qinfo(struct nbl_dev_mgt *dev_mgt, u8 chan_type)
+{
+	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
+	struct nbl_common_info *common = dev_mgt->common;
+	int ret;
+
+	if (!nbl_chan_check_queue_exist(chan_mgt, chan_type))
+		return 0;
+
+	/*
+	 * common->hw_bus is the control PF's real bus number, captured in
+	 * nbl_res_ctrl_dev_pf_info_init() during nbl_res_init_leonis().
+	 * nbl_core_init() runs resource init before nbl_dev_init(), so the
+	 * value is always initialized when this control-PF-only path runs;
+	 * nbl_res_intr_cfg_msix_map() consumes it for cfg_msix_map() the
+	 * same way.
+	 *
+	 * The pass that reclaims this routing is driven by the driver_status
+	 * 1 -> 0 transition, so whether it can still be running here is what
+	 * common->fw_words_settled records: a probe that had to re-read the
+	 * board words saw a reset, which leaves driver_status clear and the
+	 * pass with nothing to reclaim, while a probe that inherited both is
+	 * the kexec or rebind case that can still race it.  That case waits
+	 * one more bounded window right before the write.
+	 */
+	if (!common->fw_words_settled)
+		nbl_hw_sync_fw_cleanup();
+
+	/*
+	 * The op programs one routing entry per unmasked PF and reads each
+	 * one back.  A mismatch that survives the op's own retries means the
+	 * entry did not stick, which would leave the inter-PF mailbox dead
+	 * and surface only as RPC timeouts on the sibling PFs.
+	 *
+	 * If the pass can still be in flight, ask for a deferred probe: the
+	 * retry reruns this function once the pass is over, and the rewrite
+	 * then sticks.  With no pass in flight the same mismatch is a
+	 * programming failure that a retry cannot fix.
+	 */
+	ret = nbl_chan_cfg_qinfo_map_table(chan_mgt, common->hw_bus,
+					   common->devid);
+	if (ret == -EIO && !common->fw_words_settled)
+		return -EPROBE_DEFER;
+
+	return ret;
+}
+
+static int nbl_dev_setup_chan_queue(struct nbl_dev_mgt *dev_mgt, u8 chan_type)
+{
+	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
+	int ret = 0;
+
+	if (nbl_chan_check_queue_exist(chan_mgt, chan_type))
+		ret = nbl_chan_setup_queue(chan_mgt, chan_type);
+
+	return ret;
+}
+
+static int nbl_dev_remove_chan_queue(struct nbl_dev_mgt *dev_mgt, u8 chan_type)
+{
+	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
+	int ret = 0;
+
+	if (nbl_chan_check_queue_exist(chan_mgt, chan_type))
+		ret = nbl_chan_teardown_queue(chan_mgt, chan_type);
+
+	return ret;
+}
+
+static void nbl_dev_register_chan_task(struct nbl_dev_mgt *dev_mgt,
+				       u8 chan_type, struct work_struct *task)
+{
+	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
+
+	if (nbl_chan_check_queue_exist(chan_mgt, chan_type))
+		nbl_chan_register_chan_task(chan_mgt, chan_type, task);
+}
+
+/* ----------  Tasks config  ---------- */
+static void nbl_dev_clean_mailbox_task(struct work_struct *work)
+{
+	struct nbl_dev_common *common_dev =
+		container_of(work, struct nbl_dev_common, clean_mbx_task);
+	struct nbl_dev_mgt *dev_mgt = common_dev->dev_mgt;
+	struct nbl_channel_mgt *chan_mgt = dev_mgt->chan_mgt;
+
+	nbl_chan_clean_queue_subtask(chan_mgt, NBL_CHAN_TYPE_MAILBOX);
+}
+
+/* ----------  Dev init process  ---------- */
+static int nbl_dev_setup_common_dev(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dev_common *common_dev;
+	int ret;
+
+	common_dev = devm_kzalloc(&adapter->pdev->dev, sizeof(*common_dev),
+				  GFP_KERNEL);
+	if (!common_dev)
+		return -ENOMEM;
+	common_dev->dev_mgt = dev_mgt;
+
+	/*
+	 * INIT_WORK must precede nbl_dev_register_chan_task() below:
+	 * registration publishes the work item to the channel, and the
+	 * channel may queue it from its send and receive paths as soon
+	 * as setup_queue() completes.
+	 */
+	INIT_WORK(&common_dev->clean_mbx_task, nbl_dev_clean_mailbox_task);
+
+	ret = nbl_dev_setup_chan_queue(dev_mgt, NBL_CHAN_TYPE_MAILBOX);
+	if (ret) {
+		/*
+		 * Nothing to unwind: chan_info->active is only set on a
+		 * successful setup_queue(), so a failed one left no
+		 * sender, no registered work item and no mailbox
+		 * traffic.  Calling teardown_queue() here would only
+		 * take its "channel not active" early exit and emit a
+		 * misleading duplicate-teardown warning.  The partially
+		 * allocated DMA rings are intentionally kept until devres
+		 * releases them at detach (chan_info->dma_allocated
+		 * blocks a re-setup).
+		 */
+		return ret;
+	}
+
+	nbl_dev_register_chan_task(dev_mgt, NBL_CHAN_TYPE_MAILBOX,
+				   &common_dev->clean_mbx_task);
+	/*
+	 * VSI/ETH identity is deliberately not fetched here but in the
+	 * start path, which is where it is used: the IDs only feed MSI-X
+	 * and queue setup.  Responder availability is not what defers it -
+	 * nbl_probe_chip_deps() keeps a sibling in -EPROBE_DEFER until
+	 * func 0 is bound, and driver_bound() only runs after func 0's
+	 * whole probe, this function included, has returned.
+	 */
+	dev_mgt->common_dev = common_dev;
+	nbl_dev_init_msix_cnt(dev_mgt);
+
+	return 0;
+}
+
+static void nbl_dev_remove_common_dev(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dev_common *common_dev = dev_mgt->common_dev;
+
+	if (!common_dev)
+		return;
+	cancel_work_sync(&common_dev->clean_mbx_task);
+	/*
+	 * nbl_chan_teardown_queue() never fails: it returns 0 both on the
+	 * early exit for a channel that never became active and on the
+	 * normal path, which drains every inflight sender before
+	 * returning.  There is therefore no partial-failure state that
+	 * could leave mailbox DMA in flight and nothing to report here.
+	 *
+	 * Unregistering the clean task is the channel layer's job too:
+	 * teardown_queue() clears clean_task under state_lock and then
+	 * cancel_work_sync()es it, after shutdn has blocked new queues.
+	 * No explicit unregistration is needed here precisely because
+	 * teardown_queue() does that clearing itself.  Passing NULL from
+	 * here would not be a no-op either: shutdn is only set inside
+	 * teardown_queue(), so nbl_chan_register_chan_task() would still
+	 * accept the write - it would just be clearing the same pointer a
+	 * second time.
+	 */
+	nbl_dev_remove_chan_queue(dev_mgt, NBL_CHAN_TYPE_MAILBOX);
+}
+
+static int nbl_dev_setup_ctrl_dev(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+
+	return disp_ops->init_module(dev_mgt->disp_ops_tbl->priv);
+}
+
+/*
+ * Tear down control device: deinit_module sets driver_status=false
+ * to notify firmware to clean all per-PF hardware state (including
+ * qinfo registers).  The qinfo map programmed in nbl_dev_init() via
+ * nbl_dev_setup_chan_qinfo() is not explicitly cleared; firmware
+ * handles it on driver_status change.
+ *
+ * Teardown ordering guarantee: every non-management PF creates a
+ * consumer->control PF device link in its probe path, so the driver
+ * core always unbinds all siblings before allowing the control PF to
+ * be detached (sysfs unbind, driver unregister and hot-unplug alike).
+ * nbl_probe_chip_deps() defers a sibling's probe until the control PF
+ * has finished probing (DL_DEV_DRIVER_BOUND) and adds the link while
+ * the sibling itself is probing, so it starts in
+ * DL_STATE_CONSUMER_PROBE and moves to DL_STATE_ACTIVE once the sibling
+ * binds - both of which device_links_busy() reports as busy.  That
+ * function is deliberately lock-free, so it is the link state, not a
+ * lock, that a supplier cannot slip past: it re-reads the supplier's
+ * links.status and the new link's status after device_link_add() and
+ * defers if the control PF started unbinding in between, so even a
+ * sibling's first probe cannot come out of it holding a
+ * SUPPLIER_UNBIND link.  A sibling therefore cannot
+ * reach its mailbox setup before the control PF is fully probed, nor
+ * race this deinit afterwards - the link forces it to be unbound
+ * first.  The link is a persistent managed link with
+ * DL_FLAG_AUTOPROBE_CONSUMER, so binding the control PF again makes
+ * the core re-probe the siblings; without it they would stay unbound
+ * until an admin rebound each one by hand.
+ *
+ * Direct control-PF FLR (which never runs driver teardown) cannot be
+ * guarded here.
+ */
+static void nbl_dev_remove_ctrl_dev(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+
+	disp_ops->deinit_module(dev_mgt->disp_ops_tbl->priv);
+}
+
+static struct nbl_dev_mgt *nbl_dev_setup_dev_mgt(struct nbl_common_info *common)
+{
+	struct nbl_dev_mgt *dev_mgt;
+
+	dev_mgt = devm_kzalloc(common->dev, sizeof(*dev_mgt), GFP_KERNEL);
+	if (!dev_mgt)
+		return ERR_PTR(-ENOMEM);
+
+	dev_mgt->common = common;
+	return dev_mgt;
+}
+
+int nbl_dev_init(struct nbl_adapter *adapter)
+{
+	struct nbl_common_info *common = &adapter->common;
+	struct nbl_dispatch_ops_tbl *disp_ops_tbl =
+		adapter->intf.dispatch_ops_tbl;
+	struct nbl_dev_mgt *dev_mgt;
+	int ret;
+
+	dev_mgt = nbl_dev_setup_dev_mgt(common);
+	if (IS_ERR(dev_mgt)) {
+		ret = PTR_ERR(dev_mgt);
+		return ret;
+	}
+
+	dev_mgt->disp_ops_tbl = disp_ops_tbl;
+	dev_mgt->chan_mgt = adapter->intf.channel_mgt;
+	adapter->core.dev_mgt = dev_mgt;
+	if (common->has_ctrl) {
+		ret = nbl_dev_setup_chan_qinfo(dev_mgt, NBL_CHAN_TYPE_MAILBOX);
+		if (ret)
+			return ret;
+	}
+	/*
+	 * Chip hardware initialization is completed by firmware at power-up.
+	 * Only driver functional table/register config follows here, safe to
+	 * access hardware registers before ctrl dev setup.
+	 *
+	 * The QINFO routing has to be programmed before the mailbox queue is
+	 * enabled: nbl_dev_setup_common_dev() sets QUEUE_EN, and a queue that
+	 * is live before its routing is in place would drop or misroute
+	 * traffic.
+	 */
+	ret = nbl_dev_setup_common_dev(adapter);
+	if (ret)
+		goto setup_err;
+
+	if (common->has_ctrl) {
+		ret = nbl_dev_setup_ctrl_dev(adapter);
+		if (ret)
+			goto setup_ctrl_dev_fail;
+	}
+
+	return 0;
+/*
+ * A failure after the QINFO routing was programmed leaves those entries
+ * in hardware: driver_status never goes 1 -> 0 on these paths, so
+ * firmware does not reclaim them.  This is harmless - firmware only
+ * routes once driver_status announces the driver, and no sibling PF can
+ * bind until this probe succeeds.  The next successful probe overwrites
+ * the entries, and a chip reset clears them.
+ *
+ * That overwrite is also what makes the deferred probe in
+ * nbl_dev_setup_chan_qinfo() cheap: its retry reprograms the routing
+ * before anything can route through it.
+ */
+setup_ctrl_dev_fail:
+	nbl_dev_remove_common_dev(adapter);
+setup_err:
+	return ret;
+}
+
+/*
+ * Teardown order: Stop mailbox channel and drain all inflight DMA first,
+ * then invoke deinit_module to notify firmware.
+ *
+ * This intentionally breaks strict init/teardown mirror symmetry due to
+ * a hardware constraint: firmware performs asynchronous *per-PF* cleanup
+ * (mailbox QINFO routing, qinfo registers and the like) once
+ * driver_status=false is set.  It does not revert the chip-wide
+ * datapath registers configured by init_module - those stay valid until
+ * chip reset (see nbl_hw_deinit_module()).  We must guarantee no ongoing
+ * mailbox DMA before deinit_module so firmware cannot reclaim the
+ * routing under a live transfer and leave the device DMAing into
+ * released memory.
+ *
+ * Init order: program mailbox QINFO routing (ctrl PF only) ->
+ *            create mailbox queue/common_dev -> ctrl dev init_module
+ * Teardown order: destroy mailbox queue/common_dev -> ctrl dev deinit_module
+ */
+void nbl_dev_remove(struct nbl_adapter *adapter)
+{
+	struct nbl_common_info *common = &adapter->common;
+
+	nbl_dev_remove_common_dev(adapter);
+	if (common->has_ctrl)
+		nbl_dev_remove_ctrl_dev(adapter);
+}
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.h
new file mode 100644
index 000000000..a95b2ad61
--- /dev/null
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.h
@@ -0,0 +1,55 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2026 Nebula Matrix Limited.
+ */
+
+#ifndef _NBL_DEV_H_
+#define _NBL_DEV_H_
+
+#include <linux/types.h>
+
+#include "../nbl_include/nbl_include.h"
+#include "../nbl_include/nbl_def_channel.h"
+#include "../nbl_include/nbl_def_hw.h"
+#include "../nbl_include/nbl_def_resource.h"
+#include "../nbl_include/nbl_def_dispatch.h"
+#include "../nbl_include/nbl_def_dev.h"
+#include "../nbl_include/nbl_def_common.h"
+#include "../nbl_core.h"
+
+#define NBL_STRING_NAME_LEN			32
+
+enum nbl_msix_serv_type {
+	NBL_MSIX_NET_TYPE,
+	NBL_MSIX_MAILBOX_TYPE,
+	NBL_MSIX_TYPE_MAX
+};
+
+struct nbl_msix_serv_info {
+	char irq_name[NBL_STRING_NAME_LEN];
+	u16 num;
+	u16 base_vector_id;
+	/* true: hw report msix, hw need to mask actively */
+	bool hw_self_mask_en;
+};
+
+struct nbl_msix_info {
+	struct nbl_msix_serv_info serv_info[NBL_MSIX_TYPE_MAX];
+};
+
+struct nbl_dev_common {
+	struct nbl_dev_mgt *dev_mgt;
+	struct nbl_msix_info msix_info;
+	char mailbox_name[NBL_STRING_NAME_LEN];
+	/* for ctrl-dev/net-dev mailbox recv msg */
+	struct work_struct clean_mbx_task;
+};
+
+struct nbl_dev_mgt {
+	struct nbl_common_info *common;
+	struct nbl_dispatch_ops_tbl *disp_ops_tbl;
+	struct nbl_channel_mgt *chan_mgt;
+	struct nbl_dev_common *common_dev;
+};
+
+#endif
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
index 410f24927..c7da0250e 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
@@ -586,5 +586,35 @@ int nbl_disp_init(struct nbl_adapter *adapter)
 
 void nbl_disp_remove(struct nbl_adapter *adapter)
 {
-	/* Dispatch structures are allocated via devm */
+	/*
+	 * Dispatch structures are devm-allocated and freed at detach.
+	 *
+	 * The five responders registered by nbl_disp_setup_msg() live in the
+	 * channel layer's handler xarray and are never unregistered here; the
+	 * xarray itself is destroyed later, by nbl_chan_remove_common().
+	 *
+	 * What keeps them from being entered is the queue teardown, which
+	 * happens earlier: nbl_dev_remove() - the first step of
+	 * nbl_core_remove() - calls nbl_chan_teardown_queue(), which sets
+	 * shutdn, resets the RX queue and joins the clean worker that is the
+	 * only context responders run in.  So by the time
+	 * nbl_res_remove_leonis() stops the interrupt layer and clears
+	 * res_mgt->intr_mgt, no responder can start, and one that started
+	 * before the teardown has already returned, because the worker was
+	 * joined.
+	 *
+	 * Note the order of the remaining steps: nbl_chan_remove_common()
+	 * runs after nbl_res_remove_leonis(), so the handler nodes outlive
+	 * intr_mgt.  That is fine - and it is why an empty xarray is not
+	 * what the safety argument rests on.
+	 *
+	 * The failure path in nbl_core_init() reaches the same order
+	 * (out_clear_master -> nbl_disp_remove -> nbl_res_remove_leonis ->
+	 * nbl_chan_remove_common) and is safe for the same reason.  The
+	 * queue is only marked active by a successful
+	 * nbl_chan_setup_queue(), so a failure at or before it leaves
+	 * nothing running; the only step after it,
+	 * nbl_dev_setup_ctrl_dev(), calls nbl_dev_remove_common_dev() on
+	 * failure, which tears the queue down.
+	 */
 }
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
index 1505fac63..cbacb3a92 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
@@ -907,6 +907,21 @@ static void nbl_hw_clear_stale_status(struct nbl_hw_mgt *hw_mgt)
 	usleep_range(NBL_FW_CLEANUP_SYNC_MIN_US, NBL_FW_CLEANUP_SYNC_MAX_US);
 }
 
+/*
+ * One more bounded wait for the same cleanup pass, as close as possible
+ * to the registers it reclaims.  nbl_hw_clear_stale_status() waits only
+ * from the probe that drives the driver_status 1 -> 0 transition, and a
+ * probe can inherit that transition instead of performing it: a kexec
+ * leaves the bit set but the board words valid, and an unbind runs the
+ * transition and its wait itself.  The caller decides whether that is the
+ * case - it knows whether the board words had to be re-read - so this
+ * helper only owns the delay, and is not a duplicate of the wait above.
+ */
+void nbl_hw_sync_fw_cleanup(void)
+{
+	usleep_range(NBL_FW_CLEANUP_SYNC_MIN_US, NBL_FW_CLEANUP_SYNC_MAX_US);
+}
+
 /*
  * Firmware brings the chip up at power-up, but the chip-wide datapath
  * registers this programs (SHAPING, DSCH, USTORE/DSTORE, DVN/UVN, UQM,
@@ -1276,25 +1291,67 @@ static void nbl_hw_get_real_bus(struct nbl_hw_mgt *hw_mgt, u8 *bus)
 	*bus = FIELD_GET(NBL_PCIE_BUS_MASK, data);
 }
 
-void nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
-			      u8 bus, u8 devid, u8 function)
+/*
+ * Program one mailbox QINFO routing entry and verify that the write stuck.
+ *
+ * Firmware reclaims these entries on the 1 -> 0 transition of the
+ * driver_status bit, and that pass is asynchronous: after a kexec the
+ * probe-time clear can return before the pass has finished, so the pass
+ * may zero the entry this function just wrote.  The hardware exposes no
+ * cleanup-complete status, so the only way to notice is a read-back.
+ *
+ * The read-back happens inside the same locked read-modify-write as the
+ * write, so another CPU writer cannot observe a half-programmed entry.
+ * Retrying is safe because the entry is a pure function of the
+ * arguments, and a pass that has already walked past this entry lets
+ * the rewrite stick.  A mismatch that survives the retries means the
+ * inter-PF mailbox would misroute, so report it and fail the probe
+ * rather than leave the caller with a dead mailbox that only shows up
+ * as RPC timeouts on the sibling PFs.
+ */
+#define NBL_QINFO_MAP_VERIFY_RETRIES	3
+#define NBL_QINFO_MAP_VERIFY_MIN_US	1000
+#define NBL_QINFO_MAP_VERIFY_MAX_US	2000
+
+int nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
+			     u8 bus, u8 devid, u8 function)
 {
+	u32 mask = NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK |
+		   NBL_MAILBOX_QINFO_MAP_DEVID_MASK |
+		   NBL_MAILBOX_QINFO_MAP_BUS_MASK |
+		   NBL_MAILBOX_QINFO_MAP_MSIX_IDX_MASK |
+		   NBL_MAILBOX_QINFO_MAP_MSIX_IDX_VALID_MASK;
+	u32 want = FIELD_PREP(NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK, function) |
+		   FIELD_PREP(NBL_MAILBOX_QINFO_MAP_DEVID_MASK, devid) |
+		   FIELD_PREP(NBL_MAILBOX_QINFO_MAP_BUS_MASK, bus);
 	u32 data = 0;
+	u32 got = 0;
+	int i;
 
-	spin_lock(&hw_mgt->reg_lock);
-	nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
-		       &data, sizeof(data));
-	data &= ~(NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK |
-		  NBL_MAILBOX_QINFO_MAP_DEVID_MASK |
-		  NBL_MAILBOX_QINFO_MAP_BUS_MASK |
-		  NBL_MAILBOX_QINFO_MAP_MSIX_IDX_MASK |
-		  NBL_MAILBOX_QINFO_MAP_MSIX_IDX_VALID_MASK);
-	data |= FIELD_PREP(NBL_MAILBOX_QINFO_MAP_FUNCTION_MASK, function) |
-	       FIELD_PREP(NBL_MAILBOX_QINFO_MAP_DEVID_MASK, devid) |
-	       FIELD_PREP(NBL_MAILBOX_QINFO_MAP_BUS_MASK, bus);
-	nbl_hw_wr_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
-		       &data, sizeof(data));
-	spin_unlock(&hw_mgt->reg_lock);
+	for (i = 0; i < NBL_QINFO_MAP_VERIFY_RETRIES; i++) {
+		spin_lock(&hw_mgt->reg_lock);
+		nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
+			       &data, sizeof(data));
+		data = (data & ~mask) | want;
+		nbl_hw_wr_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
+			       &data, sizeof(data));
+		nbl_hw_rd_regs(hw_mgt, NBL_MAILBOX_QINFO_MAP_REG_ARR(func_id),
+			       &got, sizeof(got));
+		spin_unlock(&hw_mgt->reg_lock);
+
+		if ((got & mask) == want)
+			return 0;
+
+		if (i + 1 < NBL_QINFO_MAP_VERIFY_RETRIES)
+			usleep_range(NBL_QINFO_MAP_VERIFY_MIN_US,
+				     NBL_QINFO_MAP_VERIFY_MAX_US);
+	}
+
+	dev_err(hw_mgt->common->dev,
+		"qinfo %u (bdf %u:%u.%u) mismatch, read 0x%08x\n",
+		func_id, bus, devid, function, got);
+
+	return -EIO;
 }
 
 /*
@@ -1464,11 +1521,29 @@ int nbl_hw_init_leonis(struct nbl_adapter *adapter)
 	spin_lock_init(&hw_mgt->reg_lock);
 
 	/*
-	 * Clear a stale driver_status now, while this is the only register
-	 * access this probe has done: the firmware cleanup the 1 -> 0
-	 * transition starts reclaims the mailbox QINFO routing and qinfo
-	 * registers that nbl_dev_init() programs later, so it must not be
-	 * deferred to init_module(); see nbl_hw_clear_stale_status().
+	 * The TX/RX QINFO entries carry a ring base, a size and QUEUE_EN, and
+	 * they survive a kexec or an unload that never reached deinit_module()
+	 * - there is no .shutdown callback.  Until nbl_dev_init() reprograms
+	 * them, a stale entry still points at DMA memory this kernel may
+	 * already have reallocated, and Bus Master Enable is the only thing
+	 * keeping the device from walking it.  Quiesce both queues here,
+	 * ahead of the pci_set_master() in nbl_core_init() and before the
+	 * stale driver_status clear below starts an asynchronous firmware
+	 * pass: this is MMIO only, so it does not need bus mastering.  The
+	 * stop helpers assert QUEUE_RST first, then drop the ring base and
+	 * flush the write with a read-back.
+	 */
+	nbl_hw_stop_mailbox_txq(hw_mgt);
+	nbl_hw_stop_mailbox_rxq(hw_mgt);
+
+	/*
+	 * Clear a stale driver_status now, before nbl_dev_init() programs
+	 * the QINFO routing: the firmware cleanup the 1 -> 0 transition
+	 * starts reclaims that routing and the qinfo registers, so the
+	 * clear must not be deferred to init_module().  This PF's own
+	 * QINFO entries have already been quiesced above, so the pass
+	 * cannot resume a stale queue while it runs; see
+	 * nbl_hw_clear_stale_status().
 	 */
 	nbl_hw_clear_stale_status(hw_mgt);
 
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_channel.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_channel.h
index 2ec189889..ef7586f1b 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_channel.h
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_channel.h
@@ -149,8 +149,8 @@ int nbl_chan_send_ack(struct nbl_channel_mgt *chan_mgt,
 		      struct nbl_chan_ack_info *chan_ack);
 int nbl_chan_register_msg(struct nbl_channel_mgt *chan_mgt, u16 msg_type,
 			  nbl_chan_resp func, void *callback_priv);
-void nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
-				  u8 bus, u8 devid);
+int nbl_chan_cfg_qinfo_map_table(struct nbl_channel_mgt *chan_mgt,
+				 u8 bus, u8 devid);
 bool nbl_chan_check_queue_exist(struct nbl_channel_mgt *chan_mgt,
 				u8 chan_type);
 int nbl_chan_setup_queue(struct nbl_channel_mgt *chan_mgt, u8 chan_type);
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h
new file mode 100644
index 000000000..51cf04e4c
--- /dev/null
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2026 Nebula Matrix Limited.
+ */
+
+#ifndef _NBL_DEF_DEV_H_
+#define _NBL_DEF_DEV_H_
+
+struct nbl_adapter;
+
+int nbl_dev_init(struct nbl_adapter *adapter);
+void nbl_dev_remove(struct nbl_adapter *adapter);
+
+#endif
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_hw.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_hw.h
index 6f8dc37f4..86f3d95d9 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_hw.h
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_hw.h
@@ -39,8 +39,9 @@ int nbl_hw_config_mailbox_txq(struct nbl_hw_mgt *hw_mgt,
 			      dma_addr_t dma_addr, int size_bwid);
 void nbl_hw_stop_mailbox_rxq(struct nbl_hw_mgt *hw_mgt);
 void nbl_hw_stop_mailbox_txq(struct nbl_hw_mgt *hw_mgt);
-void nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
-			      u8 bus, u8 devid, u8 function);
+void nbl_hw_sync_fw_cleanup(void);
+int nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
+			     u8 bus, u8 devid, u8 function);
 void nbl_hw_set_mailbox_irq(struct nbl_hw_mgt *hw_mgt, u16 func_id,
 			    bool en_msix, u16 gvec);
 
@@ -69,9 +70,6 @@ void nbl_hw_set_mailbox_irq(struct nbl_hw_mgt *hw_mgt, u16 func_id,
  */
 void nbl_hw_get_host_pf_mask(struct nbl_hw_mgt *hw_mgt, u32 *pf_mask);
 
-void nbl_hw_cfg_mailbox_qinfo(struct nbl_hw_mgt *hw_mgt, u16 func_id,
-			      u8 bus, u8 devid, u8 function);
-
 int nbl_hw_init_leonis(struct nbl_adapter *adapter);
 void nbl_hw_remove_leonis(struct nbl_adapter *adapter);
 
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
index bdc1f85de..5b54b433f 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
@@ -12,6 +12,7 @@
 #include "nbl_include/nbl_def_hw.h"
 #include "nbl_include/nbl_def_resource.h"
 #include "nbl_include/nbl_def_dispatch.h"
+#include "nbl_include/nbl_def_dev.h"
 #include "nbl_include/nbl_def_common.h"
 #include "nbl_core.h"
 
@@ -53,7 +54,31 @@ struct nbl_adapter *nbl_core_init(struct pci_dev *pdev,
 	ret = nbl_disp_init(adapter);
 	if (ret)
 		goto out_res_remove;
+
+	/*
+	 * Arm bus mastering before nbl_dev_init() hands the mailbox queues
+	 * to the hardware: it writes the ring addresses, sets QUEUE_EN and
+	 * rings the RX tail doorbell, and the device cannot fetch those
+	 * descriptors with Bus Master Enable clear - nothing re-kicks the
+	 * queue afterwards.
+	 *
+	 * This is the first point where it is safe to turn it on: both kinds
+	 * of stale bus-master state a previous kernel can leave behind are
+	 * already disabled - FUNCTION_MSIX_MAP by the scrub in
+	 * nbl_intr_setup_mgt() (called from nbl_res_init_leonis() above), and
+	 * this PF's mailbox TX/RX QINFO entries by nbl_hw_init_leonis().
+	 * See the comments there and in nbl_probe().
+	 */
+	pci_set_master(pdev);
+
+	ret = nbl_dev_init(adapter);
+	if (ret)
+		goto out_clear_master;
 	return adapter;
+
+out_clear_master:
+	pci_clear_master(pdev);
+	nbl_disp_remove(adapter);
 out_res_remove:
 	nbl_res_remove_leonis(adapter);
 out_chan_remove:
@@ -66,6 +91,7 @@ out:
 
 void nbl_core_remove(struct nbl_adapter *adapter)
 {
+	nbl_dev_remove(adapter);
 	nbl_disp_remove(adapter);
 	nbl_res_remove_leonis(adapter);
 	nbl_chan_remove_common(adapter);
@@ -290,12 +316,16 @@ static int nbl_probe(struct pci_dev *pdev,
 	dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
 
 	/*
-	 * Bus mastering is enabled only after nbl_core_init() returns.
+	 * Bus mastering stays off until both kinds of stale bus-master state
+	 * a previous kernel can leave behind have been disabled: the resource
+	 * layer scrubs FUNCTION_MSIX_MAP and nbl_hw_init_leonis() quiesces
+	 * this PF's mailbox QINFO entries.  nbl_core_init() enables it only
+	 * after both have run, right before the mailbox queues are armed.
 	 *
 	 * FUNCTION_MSIX_MAP survives a kexec or a forced unload without
 	 * FLR and there is no .shutdown callback to scrub it, so at this
 	 * point every map entry left VALID by a previous kernel still
-	 * holds a DMA address that this kernel has already reallocated.
+	 * holds a DMA address that this kernel may already have reused.
 	 * Those entries tag their table fetches as bus-master reads, and
 	 * the only thing standing between such a fetch and a read of
 	 * reused memory is Bus Master Enable, which an orderly kexec
@@ -307,9 +337,9 @@ static int nbl_probe(struct pci_dev *pdev,
 	 * hold the addresses the crashed kernel allocated.  In both cases
 	 * nbl_intr_setup_mgt() invalidates the entries from inside
 	 * nbl_core_init(); enabling bus mastering before that would
-	 * re-open the window.  Everything up to that point is host-side
-	 * setup plus MMIO and nothing in it waits for the device, so it
-	 * does not need bus mastering.
+	 * re-open the window.  What must not run with it off either is
+	 * nbl_dev_init(), which hands the mailbox rings to the device, so
+	 * nbl_core_init() turns it on between the two.
 	 */
 	adapter = nbl_core_init(pdev, &param);
 	if (IS_ERR(adapter)) {
@@ -327,7 +357,6 @@ static int nbl_probe(struct pci_dev *pdev,
 		return err;
 	}
 
-	pci_set_master(pdev);
 	pci_set_drvdata(pdev, adapter);
 
 	return 0;
-- 
2.51.0.windows.1

