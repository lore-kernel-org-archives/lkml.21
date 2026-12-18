Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556112;
	b=1VG51ELlCto71huqRIMRU+oHwQN/TYlFdrffpBB/IpmKga/YDUtJBNTuFOwbq4DP+6Kc
	 qZ793lGqpG2kINWjxtBUnNVUsd6XqX7YOOwlR2lWjr0sRnH2VyftxnOCkTPFUTU2nFstw
	 P/BmIXsKW1o883YQCH5KfwqdTo9lSvTSmycTYUpDInIcdFLCb/iuTP2tvodnS3Hdi1Cev
	 YbQGFXvlaT3AKqPNh/evootdUiX/cebv2pGr4HsIpGD3ImL8jLhNF6JaM+qDbQDmNbRkn
	 OXwgAb6vA42i0D/xgWb2ERWW4HVAlEMu9K4tj1T59T72CV38uF9Dclg7tPr8AUwqXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556112;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=60J/W9MvVNRv198AVT3MLxqdDqmaJejw/wr7fOIL3Fg=;
	b=PnO89a0CIwwhTPD6ZZUTjFos/vuLyOgk/3Xf32cQza0bUueznXspO/imU9PNbIfN1I8X
	 jhGmI10qOeCObM6PqmSedzqVnVxrowBBdPJOJUcGhnwbUILidoHJZ/k5UDgTJSHoth3AQ
	 JsuwCQmyNXpX+4g95mKeECjIsD3abiscICtjc4rCvzEhf4silWA3GezsMits0parC2iFs
	 IDj+DQn10AQHnrsVBujrb8sIyjSVWwt04lAaWgXabzUJuQPVrn/1Ub4nMrgvr1WhSDLOX
	 A3/YVONY/otlbANH99VkdEf1Y/OdjtuJG99IRwoaz+11QcmGxFc+AnucrNlGMoh6Wcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nebula-matrix.com;
	spf=pass smtp.mailfrom=nebula-matrix.com;
	arc=none smtp.remote-ip=115.124.28.172
Received: from out28-172.mail.aliyun.com (out28-172.mail.aliyun.com [115.124.28.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A8F606A33F;
	Fri, 18 Dec 2026 01:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A8F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nebula-matrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebula-matrix.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06712908|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0178044-0.00103781-0.981158;FP=16173267101985365746|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=illusion.wang@nebula-matrix.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kQaVbMx_1797556106;
Received: from localhost.localdomain(mailfrom:illusion.wang@nebula-matrix.com fp:SMTPD_---.kQaVbMx_1797556106 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 09:08:27 +0800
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
Subject: [PATCH v36 net-next 8/8] net/nebula-matrix: add common dev start/stop operation
Date: Fri, 18 Dec 2026 09:08:03 +0800
Message-ID: <20261218010807.4605-9-illusion.wang@nebula-matrix.com>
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

Add nbl_dev_start() and nbl_dev_stop(), called from nbl_probe() and
nbl_remove() through nbl_core_start() and nbl_core_stop().

Start configures the device MSI-X map, resolves the VSI/ETH identity,
allocates the MSI-X vectors and arms the mailbox interrupt.  Stop does
the reverse: release the kernel vectors, destroy the hardware map and
free the mailbox IRQ.

The startup RPCs run in polling mode because they reprogram this
function's own mailbox MSI-X routing.  Errors are propagated as they
are, -ETIMEDOUT included: nbl_probe_chip_deps() already held this PF in
-EPROBE_DEFER until function 0 finished its whole probe, including its
own nbl_core_start(), so a timeout here means the peer is not answering
rather than not ready yet.

Teardown releases the kernel vectors before destroying the hardware
map, so the PCI core's MSI-X shutdown - which writes the MSI-X table and
reads it back - reaches the function while its pcompleter entry is still
valid.  Start mirrors that order: cfg_msix_map runs before
pci_alloc_irq_vectors_affinity().

The destroy is best-effort and runs even when the configure RPC failed:
a timeout only means the ACK never arrived, while the responder runs to
completion before ACKing.  The coherent map table is never freed on this
path; it is kept for the function's lifetime and released by
nbl_intr_mgt_stop() with bus mastering off, so a failed rollback strands
host-side resources of the control PF, not memory the device is still
fetching.

nbl_probe() now also rejects a function with neither the ctrl nor the
net capability with -EOPNOTSUPP before touching hardware.  nbl_dev_init()
drops its setup_err label and renames setup_ctrl_dev_fail to
out_remove_common_dev to match what those paths do.

Signed-off-by: illusion wang <illusion.wang@nebula-matrix.com>
---
 .../nbl/nbl_channel/nbl_channel.c             |  11 +-
 .../net/ethernet/nebula-matrix/nbl/nbl_core.h |  11 +
 .../nebula-matrix/nbl/nbl_core/nbl_dev.c      | 386 +++++++++++++++++-
 .../nebula-matrix/nbl/nbl_hw/nbl_interrupt.c  |   4 +-
 .../nbl/nbl_include/nbl_def_dev.h             |   2 +
 .../net/ethernet/nebula-matrix/nbl/nbl_main.c |  49 ++-
 6 files changed, 447 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
index bbb4fabf7..0d9eac961 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_channel/nbl_channel.c
@@ -395,10 +395,13 @@ int nbl_chan_teardown_queue(struct nbl_channel_mgt *chan_mgt,
 	 * base has just been cleared.  Joining it first makes the stop
 	 * below the last access to the RX side.
 	 *
-	 * Nothing can be queued once Step 1 has run: both queue_work()
-	 * sites (the sender's ACK poll and the worker's own self-requeue)
-	 * check shutdn and clean_task under state_lock, and Step 1 cleared
-	 * both.
+	 * Nothing can be queued once Step 1 has run: the sender's ACK poll
+	 * and the worker's own self-requeue both check shutdn and clean_task
+	 * under state_lock, and Step 1 cleared both.  The mailbox hardirq
+	 * (nbl_dev_clean_mailbox()) is a third queue_work() site that checks
+	 * neither - it cannot take state_lock - so it is covered from above:
+	 * nbl_dev_stop() frees the IRQ before this teardown runs, and the
+	 * nbl_dev_start() rollback does the same on err_free_irq.
 	 */
 	if (task)
 		cancel_work_sync(task);
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
index 2a4392b33..b6c420344 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core.h
@@ -39,4 +39,15 @@ struct nbl_adapter *nbl_core_init(struct pci_dev *pdev,
 				  struct nbl_init_param *param);
 void nbl_core_remove(struct nbl_adapter *adapter);
 
+/*
+ * Single-shot start/stop pair, called once each from PCI probe/remove.
+ * Not repeatable, but not because the MSI-X core would refuse a second
+ * start: nbl_dev_stop() releases the vectors with pci_free_irq_vectors().
+ * What the pair brackets is the device's active lifetime, and
+ * nbl_core_stop() is only ever followed by nbl_core_remove(), which
+ * destroys the mailbox channel and the resource state that start needs.
+ */
+int nbl_core_start(struct nbl_adapter *adapter);
+void nbl_core_stop(struct nbl_adapter *adapter);
+
 #endif
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
index 11e4d83e8..ef1379075 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dev.c
@@ -6,6 +6,17 @@
 #include <linux/pci.h>
 #include "nbl_dev.h"
 
+static void nbl_dev_clean_mailbox_schedule(struct nbl_dev_mgt *dev_mgt);
+
+/* ----------  Interrupt config  ---------- */
+static irqreturn_t nbl_dev_clean_mailbox(int irq __always_unused, void *data)
+{
+	struct nbl_dev_mgt *dev_mgt = (struct nbl_dev_mgt *)data;
+
+	nbl_dev_clean_mailbox_schedule(dev_mgt);
+	return IRQ_HANDLED;
+}
+
 static void nbl_dev_init_msix_cnt(struct nbl_dev_mgt *dev_mgt)
 {
 	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
@@ -19,6 +30,228 @@ static void nbl_dev_init_msix_cnt(struct nbl_dev_mgt *dev_mgt)
 	msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num = 1;
 }
 
+static int nbl_dev_request_mailbox_irq(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	struct nbl_common_info *common = dev_mgt->common;
+	u16 lvec;
+	int irq_num;
+	int err;
+
+	if (!msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num)
+		return 0;
+
+	lvec = msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].base_vector_id;
+	irq_num = pci_irq_vector(common->pdev, lvec);
+	if (irq_num < 0) {
+		dev_err(common->dev, "Failed to get mailbox IRQ vector: %d\n",
+			irq_num);
+		return irq_num;
+	}
+
+	snprintf(dev_common->mailbox_name, sizeof(dev_common->mailbox_name),
+		 "nbl_mailbox@pci:%s", pci_name(common->pdev));
+	err = request_irq(irq_num, nbl_dev_clean_mailbox, 0,
+			  dev_common->mailbox_name, dev_mgt);
+	if (err)
+		return err;
+
+	return 0;
+}
+
+static void nbl_dev_free_mailbox_irq(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	struct nbl_common_info *common = dev_mgt->common;
+	u16 lvec;
+	int irq_num;
+
+	if (!msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num)
+		return;
+
+	lvec = msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].base_vector_id;
+	irq_num = pci_irq_vector(common->pdev, lvec);
+	if (irq_num >= 0)
+		free_irq(irq_num, dev_mgt);
+}
+
+static int nbl_dev_enable_mailbox_irq(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	u16 lvec;
+	int ret;
+
+	if (!msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num)
+		return 0;
+
+	lvec = msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].base_vector_id;
+	/*
+	 * Enable sequence: perform set_mailbox_irq RPC in polling mode first.
+	 * Only set NBL_CHAN_IRQ_RDY after RPC succeeds, mirroring disable path.
+	 * This avoids waiting for an interrupt which has not been armed yet.
+	 */
+	ret = disp_ops->set_mailbox_irq(dev_mgt->disp_ops_tbl->priv,
+					lvec, true);
+	if (ret)
+		return ret;
+	nbl_chan_set_queue_state(dev_mgt->chan_mgt, NBL_CHAN_IRQ_RDY,
+				 NBL_CHAN_TYPE_MAILBOX, true);
+	return 0;
+}
+
+static int nbl_dev_disable_mailbox_irq(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	u16 lvec;
+
+	if (!msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num)
+		return 0;
+
+	lvec = msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].base_vector_id;
+	/*
+	 * Clear the software READY flag before masking the hardware
+	 * interrupt; the order must not be reversed.
+	 *
+	 * nbl_chan_set_queue_state() wakes every per-slot wait queue on the
+	 * transition, and nbl_chan_send_msg() tests the flag ahead of its
+	 * timeout branch, so an interrupt-mode sender returns -EIO right
+	 * away instead of waiting out NBL_CHAN_ACK_WAIT_TIME (3s) and
+	 * reporting a bogus -ETIMEDOUT / "Channel waiting ack failed".
+	 * Masking first would leave that sender asleep on an interrupt that
+	 * is already masked.
+	 *
+	 * An ACK that arrives after the wake-up finds a non-WAITING slot
+	 * and is dropped by the receive path, so this yields a bounded,
+	 * deterministic failure rather than delivery - which is what
+	 * teardown needs.  Only nbl_dev_stop() calls it; nbl_dev_start()'s
+	 * unwind leaves IRQ_RDY clear and frees the IRQ without coming
+	 * here.
+	 */
+	nbl_chan_set_queue_state(dev_mgt->chan_mgt, NBL_CHAN_IRQ_RDY,
+				 NBL_CHAN_TYPE_MAILBOX, false);
+
+	return disp_ops->set_mailbox_irq(dev_mgt->disp_ops_tbl->priv,
+					 lvec, false);
+}
+
+static int nbl_dev_cfg_msix_map(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	bool mask_en = msix_info->serv_info[NBL_MSIX_NET_TYPE].hw_self_mask_en;
+	u16 msix_net_num = msix_info->serv_info[NBL_MSIX_NET_TYPE].num;
+	u16 msix_not_net_num = 0;
+	int err, i;
+
+	msix_info->serv_info[NBL_MSIX_NET_TYPE].base_vector_id = 0;
+	/*
+	 * Calculate base_vector_id for each MSIX service type.
+	 * This relies on NBL_MSIX_TYPE enum being ordered sequentially,
+	 * starting from NBL_MSIX_NET_TYPE.
+	 */
+	for (i = NBL_MSIX_NET_TYPE + 1; i < NBL_MSIX_TYPE_MAX; i++)
+		msix_info->serv_info[i].base_vector_id =
+			msix_info->serv_info[i - 1].base_vector_id +
+			msix_info->serv_info[i - 1].num;
+
+	for (i = 0; i < NBL_MSIX_TYPE_MAX; i++) {
+		if (i == NBL_MSIX_NET_TYPE)
+			continue;
+		msix_not_net_num += msix_info->serv_info[i].num;
+	}
+
+	err = disp_ops->cfg_msix_map(dev_mgt->disp_ops_tbl->priv,
+				     msix_net_num, msix_not_net_num,
+				     mask_en);
+
+	return err;
+}
+
+static int nbl_dev_destroy_msix_map(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+
+	return disp_ops->destroy_msix_map(dev_mgt->disp_ops_tbl->priv);
+}
+
+static int nbl_dev_init_interrupt_scheme(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dev_common *dev_common = dev_mgt->common_dev;
+	struct nbl_msix_info *msix_info = &dev_common->msix_info;
+	struct nbl_common_info *common = dev_mgt->common;
+	struct irq_affinity affd = { 0 };
+	int needed = 0;
+	int err;
+	int i;
+
+	for (i = 0; i < NBL_MSIX_TYPE_MAX; i++)
+		needed += msix_info->serv_info[i].num;
+
+	/*
+	 * The mailbox vector is the trailing administrative vector;
+	 * reserve it via post_vectors so it is excluded from managed
+	 * affinity spreading. A managed vector can be shut down when
+	 * its last assigned CPU goes offline, which would stall every
+	 * mailbox RPC while NBL_CHAN_IRQ_RDY stays set.
+	 */
+	affd.post_vectors = msix_info->serv_info[NBL_MSIX_MAILBOX_TYPE].num;
+
+	err = pci_alloc_irq_vectors_affinity(common->pdev, needed, needed,
+					     PCI_IRQ_MSIX | PCI_IRQ_AFFINITY,
+					     &affd);
+	if (err < 0) {
+		dev_err(common->dev,
+			"pci_alloc_irq_vectors failed, err = %d\n", err);
+		return err;
+	}
+	if (err != needed) {
+		dev_err(common->dev, "pci_alloc_irq_vectors got %d vecs, need %d\n",
+			err, needed);
+		return -ENOSPC;
+	}
+	return 0;
+}
+
+/*
+ * Release the kernel-side MSI-X vectors here, before the hardware
+ * pcompleter map is destroyed.  pci_free_irq_vectors() ends in
+ * pci_msix_shutdown(), which masks every descriptor by writing the
+ * vector control word in the MSI-X table and then reads mask_base
+ * back to flush that write; those MMIO accesses should reach the
+ * function while FUNCTION_MSIX_MAP is still valid.  This mirrors
+ * nbl_dev_start(), where cfg_msix_map runs before
+ * pci_alloc_irq_vectors_affinity(): the opposite order leaves the
+ * core poking the MSI-X table after destroy_msix_map() has cleared
+ * the valid bit and invalidated the info entries, and how the device
+ * reacts to that is hardware-specific.
+ *
+ * This is not a double free of the devres action.  probe uses
+ * pcim_enable_device(), so pci_alloc_irq_vectors() also registers
+ * pcim_msi_release, but that only calls pci_free_irq_vectors()
+ * again, and pci_disable_msix() returns early once msix_enabled is
+ * clear.
+ *
+ * No handler is registered when this runs.  nbl_dev_stop() frees the
+ * mailbox IRQ before calling it, and on the nbl_dev_start() error path
+ * every exit that lands on err_destroy_map happens before request_irq()
+ * succeeded - including the failure of the request itself - while the
+ * only failure after the handler was installed, enable, goes through
+ * err_free_irq, which frees it first.
+ */
+static void nbl_dev_clear_interrupt_scheme(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_common_info *common = dev_mgt->common;
+
+	pci_free_irq_vectors(common->pdev);
+}
+
 /* ----------  Channel config  ---------- */
 static int nbl_dev_setup_chan_qinfo(struct nbl_dev_mgt *dev_mgt, u8 chan_type)
 {
@@ -109,6 +342,14 @@ static void nbl_dev_clean_mailbox_task(struct work_struct *work)
 	nbl_chan_clean_queue_subtask(chan_mgt, NBL_CHAN_TYPE_MAILBOX);
 }
 
+static void nbl_dev_clean_mailbox_schedule(struct nbl_dev_mgt *dev_mgt)
+{
+	struct nbl_dev_common *common_dev = dev_mgt->common_dev;
+	struct nbl_common_info *common = dev_mgt->common;
+
+	queue_work(common->wq, &common_dev->clean_mbx_task);
+}
+
 /* ----------  Dev init process  ---------- */
 static int nbl_dev_setup_common_dev(struct nbl_adapter *adapter)
 {
@@ -150,10 +391,12 @@ static int nbl_dev_setup_common_dev(struct nbl_adapter *adapter)
 				   &common_dev->clean_mbx_task);
 	/*
 	 * VSI/ETH identity is deliberately not fetched here but in the
-	 * start path, which is where it is used: the IDs only feed MSI-X
-	 * and queue setup.  Responder availability is not what defers it -
-	 * nbl_probe_chip_deps() keeps a sibling in -EPROBE_DEFER until
-	 * func 0 is bound, and driver_bound() only runs after func 0's
+	 * start path, which owns the device-level state and unwinds a
+	 * failure through the same rollback as the rest of start.  Nothing
+	 * consumes these ids yet; they are the input to the MSI-X and queue
+	 * setup that later work adds.  Responder availability is not what
+	 * defers it: nbl_probe_chip_deps() keeps a sibling in -EPROBE_DEFER
+	 * until func 0 is bound, and driver_bound() only runs after func 0's
 	 * whole probe, this function included, has returned.
 	 */
 	dev_mgt->common_dev = common_dev;
@@ -284,15 +527,16 @@ int nbl_dev_init(struct nbl_adapter *adapter)
 	 */
 	ret = nbl_dev_setup_common_dev(adapter);
 	if (ret)
-		goto setup_err;
+		return ret;
 
 	if (common->has_ctrl) {
 		ret = nbl_dev_setup_ctrl_dev(adapter);
 		if (ret)
-			goto setup_ctrl_dev_fail;
+			goto out_remove_common_dev;
 	}
 
 	return 0;
+
 /*
  * A failure after the QINFO routing was programmed leaves those entries
  * in hardware: driver_status never goes 1 -> 0 on these paths, so
@@ -305,9 +549,8 @@ int nbl_dev_init(struct nbl_adapter *adapter)
  * nbl_dev_setup_chan_qinfo() cheap: its retry reprograms the routing
  * before anything can route through it.
  */
-setup_ctrl_dev_fail:
+out_remove_common_dev:
 	nbl_dev_remove_common_dev(adapter);
-setup_err:
 	return ret;
 }
 
@@ -337,3 +580,130 @@ void nbl_dev_remove(struct nbl_adapter *adapter)
 	if (common->has_ctrl)
 		nbl_dev_remove_ctrl_dev(adapter);
 }
+
+/* ----------  Dev start process  ---------- */
+int nbl_dev_start(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dispatch_ops *disp_ops = dev_mgt->disp_ops_tbl->ops;
+	struct nbl_dispatch_mgt *priv = dev_mgt->disp_ops_tbl->priv;
+	struct nbl_dev_common *common_dev = dev_mgt->common_dev;
+	struct nbl_common_info *common = dev_mgt->common;
+	int cleanup_ret;
+	int ret;
+
+	/*
+	 * Startup RPCs run in polling mode because they reprogram this
+	 * function's own mailbox MSI-X routing.  Errors are propagated as
+	 * they are, -ETIMEDOUT included: nbl_probe_chip_deps() already held
+	 * this PF in -EPROBE_DEFER until function 0 finished its whole
+	 * probe, including its own nbl_core_start(), so a timeout here means
+	 * the peer is not answering, not that it is not ready yet.
+	 */
+	ret = nbl_dev_cfg_msix_map(dev_mgt);
+	if (ret)
+		goto err_destroy_map;
+
+	/* Fetch VSI/ETH identity after cfg_msix_map */
+	ret = disp_ops->get_vsi_id(priv, NBL_VSI_DATA, &common->vsi_id);
+	if (ret)
+		goto err_destroy_map;
+	ret = disp_ops->get_eth_id(priv, common->vsi_id, &common->eth_num,
+				   &common->eth_id, &common->logic_eth_id);
+	if (ret)
+		goto err_destroy_map;
+
+	ret = nbl_dev_init_interrupt_scheme(dev_mgt);
+	if (ret)
+		goto err_destroy_map;
+
+	ret = nbl_dev_request_mailbox_irq(dev_mgt);
+	if (ret)
+		goto err_destroy_map;
+
+	ret = nbl_dev_enable_mailbox_irq(dev_mgt);
+	if (ret)
+		goto err_free_irq;
+
+	return 0;
+
+err_free_irq:
+	/*
+	 * nbl_dev_enable_mailbox_irq() only fails before it sets
+	 * NBL_CHAN_IRQ_RDY, so there is no interrupt-mode sender to release
+	 * and no software state to revoke.  Any peer-side routing the failed
+	 * RPC did install is disabled by the destroy below, which runs
+	 * whatever way the enable failed.
+	 */
+	nbl_dev_free_mailbox_irq(dev_mgt);
+err_destroy_map:
+	/*
+	 * Ask the peer to drop this function's MSI-X map even when the
+	 * configure RPC failed: -ETIMEDOUT only means the ACK never arrived,
+	 * while the responder runs to completion before ACKing.  The destroy
+	 * is best-effort and never frees the coherent table, so a failed
+	 * rollback strands host-side resources of the control PF, not memory
+	 * the device still fetches.
+	 *
+	 * Kernel vectors go first: the PCI core's MSI-X shutdown writes the
+	 * MSI-X table and reads it back, and those accesses should land
+	 * while this function's pcompleter entry is still valid.
+	 * NBL_CHAN_IRQ_RDY is never set on a rollback path, so a
+	 * non-control PF does all of this in polling mode;
+	 * pci_clear_master() has not run yet and is not needed here, since
+	 * nothing is freed.
+	 */
+	nbl_dev_clear_interrupt_scheme(dev_mgt);
+	cleanup_ret = nbl_dev_destroy_msix_map(dev_mgt);
+	if (cleanup_ret)
+		dev_err(dev_mgt->common->dev,
+			"rollback: destroy MSI-X map failed: %d\n",
+			cleanup_ret);
+
+	cancel_work_sync(&common_dev->clean_mbx_task);
+	return ret;
+}
+
+void nbl_dev_stop(struct nbl_adapter *adapter)
+{
+	struct nbl_dev_mgt *dev_mgt = adapter->core.dev_mgt;
+	struct nbl_dev_common *common_dev = dev_mgt->common_dev;
+	int ret;
+
+	ret = nbl_dev_disable_mailbox_irq(dev_mgt);
+	if (ret)
+		dev_err(dev_mgt->common->dev,
+			"Failed to disable mailbox IRQ: %d\n", ret);
+	nbl_dev_free_mailbox_irq(dev_mgt);
+
+	/*
+	 * Release the kernel vectors before destroying the hardware map:
+	 * pci_msix_shutdown() writes the MSI-X table and reads it back, and
+	 * those accesses should land while the pcompleter entry is still
+	 * valid (see nbl_dev_clear_interrupt_scheme).
+	 */
+	nbl_dev_clear_interrupt_scheme(dev_mgt);
+
+	/*
+	 * Destroy the hardware MSI-X map: masks all device vectors and
+	 * clears the pcompleter entry.
+	 *
+	 * Best-effort.  On failure the control PF still owns this function's
+	 * resources and collects them on the function's next configuration
+	 * or in nbl_intr_mgt_stop() when the control PF is removed.  The
+	 * coherent table is not freed here at all: it is kept for the
+	 * function's lifetime, which is also why nbl_remove() may clear bus
+	 * mastering after this function returns.
+	 */
+	ret = nbl_dev_destroy_msix_map(dev_mgt);
+	if (ret)
+		dev_err(dev_mgt->common->dev,
+			"Failed to destroy MSI-X map: %d\n", ret);
+
+	/*
+	 * destroy_msix_map() sends ack-requested messages which may
+	 * requeue clean_mbx_task via polling send path.  Drain work
+	 * after the operation.
+	 */
+	cancel_work_sync(&common_dev->clean_mbx_task);
+}
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c
index 672b17f53..15db14dc7 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_interrupt.c
@@ -353,8 +353,8 @@ int nbl_res_intr_destroy_msix_map(struct nbl_resource_mgt *res_mgt,
  * configuration intact).  The bitmap pools are therefore sized for peak,
  * not maximum, concurrent use: a reconfigure of the same or a smaller
  * size still fails with -EAGAIN when the pool is nearly exhausted.  The
- * expected use is one non-net vector per PF, far below
- * NBL_MAX_OTHER_INTERRUPT.
+ * in-tree caller (nbl_dev_cfg_msix_map(), from nbl_dev_start()) asks for
+ * one non-net vector per PF, far below NBL_MAX_OTHER_INTERRUPT.
  *
  * Serialization: this function takes intr_mgt->lock internally to
  * protect the global vector bitmaps and per-function state against
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h
index 51cf04e4c..a66c633a0 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_include/nbl_def_dev.h
@@ -10,5 +10,7 @@ struct nbl_adapter;
 
 int nbl_dev_init(struct nbl_adapter *adapter);
 void nbl_dev_remove(struct nbl_adapter *adapter);
+int nbl_dev_start(struct nbl_adapter *adapter);
+void nbl_dev_stop(struct nbl_adapter *adapter);
 
 #endif
diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
index 5b54b433f..f83abf764 100644
--- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
+++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_main.c
@@ -16,6 +16,16 @@
 #include "nbl_include/nbl_def_common.h"
 #include "nbl_core.h"
 
+int nbl_core_start(struct nbl_adapter *adapter)
+{
+	return nbl_dev_start(adapter);
+}
+
+void nbl_core_stop(struct nbl_adapter *adapter)
+{
+	nbl_dev_stop(adapter);
+}
+
 struct nbl_adapter *nbl_core_init(struct pci_dev *pdev,
 				  struct nbl_init_param *param)
 {
@@ -296,6 +306,27 @@ static int nbl_probe(struct pci_dev *pdev,
 
 	nbl_get_func_param(pdev, id->driver_data, &param);
 
+	/*
+	 * Reject a function with neither capability before touching any
+	 * hardware.  nbl_disp_refresh_ctrl_ops() leaves every dispatch op NULL
+	 * for such a function, while nbl_dev_start() reaches cfg_msix_map,
+	 * get_vsi_id, get_eth_id and (on unwind) destroy_msix_map through
+	 * those pointers.  The state is reachable through driver_override:
+	 * binding this driver to a function that is absent from nbl_id_table
+	 * makes pci_match_device() pass the dummy ID whose driver_data 0
+	 * leaves has_ctrl and has_net both clear.  That means a VF, or a
+	 * foreign device at a function other than 0: a PF of this device
+	 * always matches nbl_id_table, and new_id rejects a driver_data the
+	 * table does not contain.  A foreign non-VF device at function 0 is
+	 * unaffected: nbl_get_func_param() gives it has_ctrl, so it is not
+	 * rejected here and still runs nbl_core_init() and nbl_core_start()
+	 * with the local control dispatch ops.
+	 */
+	if (!param.caps.has_ctrl && !param.caps.has_net) {
+		dev_err(dev, "Function has neither ctrl nor net capability\n");
+		return -EOPNOTSUPP;
+	}
+
 	/*
 	 * Resolve the chip-wide dependency before the device is enabled or
 	 * bus mastering is turned on: a sibling PF waiting for its
@@ -358,8 +389,16 @@ static int nbl_probe(struct pci_dev *pdev,
 	}
 
 	pci_set_drvdata(pdev, adapter);
-
-	return 0;
+	err = nbl_core_start(adapter);
+	if (err) {
+		/*
+		 * Same order as nbl_remove(): stop bus mastering before the
+		 * teardown that frees the MSI-X map tables.
+		 */
+		pci_clear_master(pdev);
+		nbl_core_remove(adapter);
+	}
+	return err;
 }
 
 static void nbl_remove(struct pci_dev *pdev)
@@ -370,6 +409,7 @@ static void nbl_remove(struct pci_dev *pdev)
 		return;
 	pci_set_drvdata(pdev, NULL);
 
+	nbl_core_stop(adapter);
 	/*
 	 * Stop bus mastering before the teardown in nbl_core_remove()
 	 * releases the map tables.
@@ -382,6 +422,11 @@ static void nbl_remove(struct pci_dev *pdev)
 	 * nbl_intr_quiesce_wait()).  Clearing Bus Master Enable first
 	 * keeps the device from starting a new fetch at all, so that
 	 * residual window only covers requests already in flight.
+	 *
+	 * nbl_core_stop() above has already torn down this function's own
+	 * map, so what is left to protect here is the control PF's table of
+	 * per-function entries, freed from nbl_intr_mgt_stop() inside
+	 * nbl_core_remove().
 	 */
 	pci_clear_master(pdev);
 
-- 
2.51.0.windows.1

