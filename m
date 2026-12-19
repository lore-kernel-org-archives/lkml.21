Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606720;
	b=BTiHF1l+vjzJC27WCcnpLBgAhswHcyuIMX89p7tEHiEo+HYIP1+gjjR7SFcNqWkh3A/N
	 ZdcLnJFdhy5eK3efo0Tv8i0P0JK1cRYrbQB5IJo8pgoV+aLBo9i+L5qxfiSmqvvAcYHDq
	 kd7onvMOrgxhOQl7ASOfbwmp04GACz1Q1Ra06B8JhlgCqaYDdZil7ZRHzdZS8L4uZpMAO
	 Vj5/gSg74EWewe6adms7fSDtqQFLyH+DqZmXHht2dLQ82gRGsgiIfJwkr72c/SpuJFbRc
	 U/ZS9YqAWI/YEiau5200YHUqexvWthOBZCSEaECM8OFKxkkIm1FMxr5R+nLWi2Ar+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606720;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KaaH879OLm/lIrveHTHkT5ZCZcehmvTrlioUpnWzysA=;
	b=r/lN6sNio03nxWGhO85lUOix8uOMPEjQVNuj6rL0/BkQ59HFnfl4U7brbMzqJnuzLSkz
	 6xccn64WxxsGVqAXjOJzsBjjZmxyGhznlZiGJSA0Tl0dzW9RWw9ehXU03dZZLX7z/UvfJ
	 dQbZ2VZ3QTPo9iH/9yq0OxctZPrrRj8kFbUmHvPqA0bYTuQ8pirfM1F3hYbJeDErN3EN+
	 CGwonD1BIhWpxUkHwjvRC2BoFJdKGjqfrFtp9MT4MCbiFEDZlSYsCzcJdIuawb2WolhbL
	 JR9cmy4X6Ty5jFR0ltFfPMFrYC/nddOWy1E7HzQQab0+YLAb8oa3tqbHDt8PAaajdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4096A60A382D;
	Fri, 18 Dec 2026 15:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4096A60A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from mehrangarh-blr-asicdesigners-com.asicdesigners.com (mehrangarh.blr.asicdesigners.com [10.193.185.169])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIF8OqP010982;
	Fri, 18 Dec 2026 07:11:13 -0800
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
        ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com,
        horms@kernel.org, linux-kernel@vger.kernel.org, bharat@chelsio.com,
        harshitha.vr@chelsio.com
Subject: [PATCH net-next v7 15/15] cxgb4: select control queues by TID on T7
Date: Fri, 18 Dec 2026 19:40:42 -0500
Message-Id: <20261219004042.1464496-16-bharat@chelsio.com>
X-Mailer: git-send-email 2.39.1
In-Reply-To: <20261219004042.1464496-1-bharat@chelsio.com>
References: <20261219004042.1464496-1-bharat@chelsio.com>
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

On T7 adapters with more than one uP core, TIDs are distributed over
core groups and a work request of an offloaded connection must be sent
on an egress queue allocated in the core group owning its TID.
Firmware reports the TID bits selecting the group through the
TID_QID_SEL_MASK device parameter.

 - Query TID_QID_SEL_MASK on T7 adapters with multiple cores when
   offload, hash filter or ETHOFLD is enabled, and add helpers
   returning the core group and the control queue of a TID.  The
   mask is used only if it is contiguous and selects no more groups
   than there are uP cores, as control queues are allocated
   num_up_cores per port; otherwise it is ignored with a warning.  The
   mask is cleared before every query, so a re-initialisation does
   not keep a stale value.
 - The in-tree ULDs still select their control and Tx queues by port.
   On an adapter with more than one uP core that picks the wrong
   port's control queue and possibly the wrong core group, so cxgb4
   does not attach ULDs to such an adapter.  On a T7 with more than
   one uP core this means no RDMA (iw_cxgb4), iSCSI (cxgb4i, cxgbit),
   crypto (chcr), inline TLS (chtls), kTLS or IPsec offload; the NIC
   functions are not affected.  Offload Tx queues in every core
   group and helpers for ULDs to select their queues by TID will
   come with the ULD conversion.
 - Send CPL_TID_RELEASE on the control queue of the TID's group.
   uld_send() no longer forces control queue 0 when server filters
   are set up for firmware offloaded connections if queues are
   selected by TID, as queue 0 belongs to core group 0 only.
   The second argument of cxgb4_remove_tid() is the port whose control
   queues are used and is named so.  ch_ktls passed the Tx channel,
   which is the same number up to T6, and now passes the port.
 - Fix the TID used by the deferred TID release list: add tid_base to
   the table index, so the released TID and its core group are correct
   when TIDs do not start at 0.
 - Send filter work requests on the control queues of the filter's
   port.  Filter deletes stay on the management queue: firmware keeps
   one filter table for all cores, so any core can delete a filter.
 - Control queues are allocated num_up_cores per port.  Route the
   completions of all of them to the RDMA response queue; if this
   fails for any port, point them back to the default, free the RDMA
   response queues and fail the RDMA ULD setup.
 - Enable the T7 PCI device IDs now that T7 support is complete, and
   mention T7 in the Kconfig help.

Without TID based queue selection, on T4 - T6 and single core T7, the
control queue used for a TID is the first one of its port, as before.

Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
---
 drivers/net/ethernet/chelsio/Kconfig          |  8 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4.h    | 16 ++++
 .../net/ethernet/chelsio/cxgb4/cxgb4_filter.c | 13 ++-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   | 64 +++++++++++---
 .../net/ethernet/chelsio/cxgb4/cxgb4_pci.c    |  1 +
 .../net/ethernet/chelsio/cxgb4/cxgb4_uld.c    | 86 ++++++++++++-------
 .../net/ethernet/chelsio/cxgb4/cxgb4_uld.h    |  2 +-
 drivers/net/ethernet/chelsio/cxgb4/sge.c      |  6 +-
 .../ethernet/chelsio/cxgb4/t4_pci_id_tbl.h    | 27 ++++++
 drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h |  1 +
 .../chelsio/inline_crypto/ch_ktls/chcr_ktls.c |  8 +-
 11 files changed, 175 insertions(+), 57 deletions(-)

diff --git a/drivers/net/ethernet/chelsio/Kconfig b/drivers/net/ethernet/chelsio/Kconfig
index 96d7779cd2f0..aec2a416e705 100644
--- a/drivers/net/ethernet/chelsio/Kconfig
+++ b/drivers/net/ethernet/chelsio/Kconfig
@@ -67,7 +67,7 @@ config CHELSIO_T3
 	  will be called cxgb3.
 
 config CHELSIO_T4
-	tristate "Chelsio Communications T4/T5/T6 Ethernet support"
+	tristate "Chelsio Communications T4/T5/T6/T7 Ethernet support"
 	depends on PCI && (TLS || TLS=n)
 	depends on PTP_1588_CLOCK_OPTIONAL
 	select FW_LOADER
@@ -75,8 +75,8 @@ config CHELSIO_T4
 	select ZLIB_DEFLATE
 	help
 	  This driver supports Chelsio T4, T5 & T6 based gigabit, 10Gb Ethernet
-	  adapter and T5/T6 based 40Gb and T6 based 25Gb, 50Gb and 100Gb
-	  Ethernet adapters.
+	  adapter, T5/T6 based 40Gb, T6 based 25Gb, 50Gb and 100Gb, and T7
+	  based 200Gb and 400Gb Ethernet adapters.
 
 	  For general information about Chelsio and our products, visit
 	  our website at <http://www.chelsio.com>.
@@ -90,7 +90,7 @@ config CHELSIO_T4
 	  will be called cxgb4.
 
 config CHELSIO_T4_DCB
-	bool "Data Center Bridging (DCB) Support for Chelsio T4/T5/T6 cards"
+	bool "Data Center Bridging (DCB) Support for Chelsio T4/T5/T6/T7 cards"
 	default n
 	depends on CHELSIO_T4 && DCB
 	help
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
index 58dcad5935f3..c591f8e8cb23 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4.h
@@ -1507,6 +1507,22 @@ struct filter_entry {
 	struct ch_filter_specification fs;
 };
 
+static inline unsigned int cxgb4_tid_qid_group(const struct adapter *adap,
+					       u32 tid)
+{
+	return (tid & adap->params.tid_qid_sel_mask) >>
+	       adap->params.tid_qid_sel_shift;
+}
+
+static inline u16 cxgb4_tid_ctrlq_idx(const struct adapter *adap,
+				      unsigned int port, u32 tid)
+{
+	if (port >= adap->params.nports)
+		port = 0;
+	return port * adap->params.num_up_cores +
+	       cxgb4_tid_qid_group(adap, tid);
+}
+
 static inline int is_offload(const struct adapter *adap)
 {
 	return adap->params.offload;
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c
index 9d9c780de66f..717a149df6f6 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c
@@ -77,7 +77,8 @@ static int set_tcb_field(struct adapter *adap, struct filter_entry *f,
 	req->word_cookie = htons(TCB_WORD_V(word) | TCB_COOKIE_V(ftid));
 	req->mask = cpu_to_be64(mask);
 	req->val = cpu_to_be64(val);
-	set_wr_txq(skb, CPL_PRIORITY_CONTROL, f->fs.val.iport & 0x3);
+	set_wr_txq(skb, CPL_PRIORITY_CONTROL,
+		   cxgb4_tid_ctrlq_idx(adap, f->fs.val.iport, ftid));
 	t4_ofld_send(adap, skb);
 	return 0;
 }
@@ -956,7 +957,8 @@ int set_filter_wr(struct adapter *adapter, int fidx)
 	 * When we get the Work Request Reply we'll clear the pending status.
 	 */
 	f->pending = 1;
-	set_wr_txq(skb, CPL_PRIORITY_CONTROL, f->fs.val.iport & 0x3);
+	set_wr_txq(skb, CPL_PRIORITY_CONTROL,
+		   cxgb4_tid_ctrlq_idx(adapter, f->fs.val.iport, f->tid));
 	t4_ofld_send(adapter, skb);
 	return 0;
 }
@@ -1578,7 +1580,9 @@ static int cxgb4_set_hash_filter(struct net_device *dev,
 	}
 
 	f->pending = 1;
-	set_wr_txq(skb, CPL_PRIORITY_SETUP, f->fs.val.iport & 0x3);
+	/* TID is not known yet, use the port's first control queue */
+	set_wr_txq(skb, CPL_PRIORITY_SETUP,
+		   cxgb4_tid_ctrlq_idx(adapter, f->fs.val.iport, 0));
 	t4_ofld_send(adapter, skb);
 	return 0;
 
@@ -1865,7 +1869,8 @@ static int cxgb4_del_hash_filter(struct net_device *dev, int filter_id,
 		netdev_err(dev, "%s: could not allocate skb ..\n", __func__);
 		return -ENOMEM;
 	}
-	set_wr_txq(skb, CPL_PRIORITY_CONTROL, f->fs.val.iport & 0x3);
+	set_wr_txq(skb, CPL_PRIORITY_CONTROL,
+		   cxgb4_tid_ctrlq_idx(adapter, f->fs.val.iport, f->tid));
 	req = (struct cpl_set_tcb_field *)__skb_put(skb, wrlen);
 	INIT_ULPTX_WR(req, wrlen, 0, 0);
 	wr = (struct work_request_hdr *)req;
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
index df70c9b5260f..86829a755263 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c
@@ -1762,13 +1762,15 @@ EXPORT_SYMBOL(cxgb4_free_stid);
 
 /*
  * Populate a TID_RELEASE WR.  Caller must properly size the skb.
+ * @port is the port whose control queues are used.
  */
-static void mk_tid_release(struct sk_buff *skb, unsigned int chan,
-			   unsigned int tid)
+static void mk_tid_release(const struct adapter *adap, struct sk_buff *skb,
+			   unsigned int port, unsigned int tid)
 {
 	struct cpl_tid_release *req;
 
-	set_wr_txq(skb, CPL_PRIORITY_SETUP, chan);
+	set_wr_txq(skb, CPL_PRIORITY_SETUP,
+		   cxgb4_tid_ctrlq_idx(adap, port, tid));
 	req = __skb_put(skb, sizeof(*req));
 	INIT_TP_WR(req, tid);
 	OPCODE_TID(req) = htonl(MK_OPCODE_TID(CPL_TID_RELEASE, tid));
@@ -1778,7 +1780,7 @@ static void mk_tid_release(struct sk_buff *skb, unsigned int chan,
  * Queue a TID release request and if necessary schedule a work queue to
  * process it.
  */
-static void cxgb4_queue_tid_release(struct tid_info *t, unsigned int chan,
+static void cxgb4_queue_tid_release(struct tid_info *t, unsigned int port,
 				    unsigned int tid)
 {
 	struct adapter *adap = container_of(t, struct adapter, tids);
@@ -1786,8 +1788,8 @@ static void cxgb4_queue_tid_release(struct tid_info *t, unsigned int chan,
 
 	spin_lock_bh(&adap->tid_release_lock);
 	*p = adap->tid_release_head;
-	/* Low 2 bits encode the Tx channel number */
-	adap->tid_release_head = (void **)((uintptr_t)p | chan);
+	/* Low 2 bits encode the port number */
+	adap->tid_release_head = (void **)((uintptr_t)p | port);
 	if (!adap->tid_release_task_busy) {
 		adap->tid_release_task_busy = true;
 		cxgb4_work_queue(adap, &adap->tid_release_task);
@@ -1808,8 +1810,9 @@ static void process_tid_release_list(struct work_struct *work)
 	spin_lock_bh(&adap->tid_release_lock);
 	while (adap->tid_release_head) {
 		void **p = adap->tid_release_head;
-		unsigned int chan = (uintptr_t)p & 3;
-		p = (void *)p - chan;
+		unsigned int port = (uintptr_t)p & 3;
+
+		p = (void *)p - port;
 
 		adap->tid_release_head = *p;
 		*p = NULL;
@@ -1819,7 +1822,8 @@ static void process_tid_release_list(struct work_struct *work)
 					 GFP_KERNEL)))
 			schedule_timeout_uninterruptible(1);
 
-		mk_tid_release(skb, chan, p - adap->tids.tid_tab);
+		mk_tid_release(adap, skb, port,
+			       p - adap->tids.tid_tab + adap->tids.tid_base);
 		t4_ofld_send(adap, skb);
 		spin_lock_bh(&adap->tid_release_lock);
 	}
@@ -1829,9 +1833,10 @@ static void process_tid_release_list(struct work_struct *work)
 
 /*
  * Release a TID and inform HW.  If we are unable to allocate the release
- * message we defer to a work queue.
+ * message we defer to a work queue.  @port is the port whose control
+ * queues carry the release.
  */
-void cxgb4_remove_tid(struct tid_info *t, unsigned int chan, unsigned int tid,
+void cxgb4_remove_tid(struct tid_info *t, unsigned int port, unsigned int tid,
 		      unsigned short family)
 {
 	struct adapter *adap = container_of(t, struct adapter, tids);
@@ -1860,10 +1865,10 @@ void cxgb4_remove_tid(struct tid_info *t, unsigned int chan, unsigned int tid,
 
 	skb = alloc_skb(sizeof(struct cpl_tid_release), GFP_ATOMIC);
 	if (likely(skb)) {
-		mk_tid_release(skb, chan, tid);
+		mk_tid_release(adap, skb, port, tid);
 		t4_ofld_send(adap, skb);
 	} else
-		cxgb4_queue_tid_release(t, chan, tid);
+		cxgb4_queue_tid_release(t, port, tid);
 }
 EXPORT_SYMBOL(cxgb4_remove_tid);
 
@@ -5222,6 +5227,10 @@ static int adap_init0(struct adapter *adap, int vpd_skip)
 	if (caps_cmd.ofldcaps)
 		adap->params.offload = 1;
 
+	/* Set below if TID based queue selection is in use */
+	adap->params.tid_qid_sel_mask = 0;
+	adap->params.tid_qid_sel_shift = 0;
+
 	if (caps_cmd.ofldcaps ||
 	    (caps_cmd.niccaps & htons(FW_CAPS_CONFIG_NIC_HASHFILTER)) ||
 	    (caps_cmd.niccaps & htons(FW_CAPS_CONFIG_NIC_ETHOFLD))) {
@@ -5261,6 +5270,35 @@ static int adap_init0(struct adapter *adap, int vpd_skip)
 		adap->vres.ddp.size = val[4] - val[3] + 1;
 		adap->params.ofldq_wr_cred = val[5];
 
+		/* On T7 with multiple uP cores, each TID is owned by one core
+		 * group and TID bound work requests must be sent on an egress
+		 * queue of that group.
+		 */
+		if (CHELSIO_CHIP_VERSION(adap->params.chip) >= CHELSIO_T7 &&
+		    adap->params.num_up_cores > 1) {
+			params[0] = FW_PARAM_DEV(TID_QID_SEL_MASK);
+			ret = t4_query_params(adap, adap->mbox, adap->pf, 0, 1,
+					      params, val);
+			if (!ret && val[0]) {
+				u32 shift = ffs(val[0]) - 1;
+				u32 groups = val[0] >> shift;
+
+				/* Control queues are allocated num_up_cores per
+				 * port: the mask must be contiguous and select
+				 * at most num_up_cores groups.
+				 */
+				if ((groups & (groups + 1)) ||
+				    groups >= adap->params.num_up_cores) {
+					dev_warn(adap->pdev_dev,
+						 "ignoring TID_QID_SEL_MASK %#x for %u uP cores\n",
+						 val[0], adap->params.num_up_cores);
+				} else {
+					adap->params.tid_qid_sel_mask = val[0];
+					adap->params.tid_qid_sel_shift = shift;
+				}
+			}
+		}
+
 		if (caps_cmd.niccaps & htons(FW_CAPS_CONFIG_NIC_HASHFILTER)) {
 			init_hash_filter(adap);
 		} else {
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c
index d4268ae8f2c2..6428d8a54629 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c
@@ -307,6 +307,7 @@ static void cxgb4_pci_shutdown_one(struct pci_dev *pdev)
 static const struct pci_device_id cxgb4_pci_tbl[] = {
 #define CH_PCI_DEVICE_ID_FUNCTION CXGB4_UNIFIED_PF
 #define CH_PCI_DEVICE_ID_FUNCTION2 0x0
+#define CH_PCI_DEVICE_ID_T7
 
 #define CH_PCI_ID_TABLE_ENTRY(devid) \
 	{ PCI_VDEVICE(CHELSIO, (devid)), CXGB4_UNIFIED_PF }
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c
index 23244cdfc1bc..fb1c852d3c21 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c
@@ -105,6 +105,21 @@ static int uldrx_handler(struct sge_rspq *q, const __be64 *rsp,
 	return 0;
 }
 
+/* Free the first @n Rx queues of @rxq_info and their MSI-X entries */
+static void free_uld_rxqs(struct adapter *adap,
+			  struct sge_uld_rxq_info *rxq_info, unsigned int n)
+{
+	struct sge_ofld_rxq *q = rxq_info->uldrxq;
+
+	for ( ; n; n--, q++) {
+		if (q->rspq.desc)
+			free_rspq_fl(adap, &q->rspq,
+				     q->fl.size ? &q->fl : NULL);
+		if (q->msix)
+			cxgb4_free_msix_idx_in_bmap(adap, q->msix->idx);
+	}
+}
+
 static int alloc_uld_rxqs(struct adapter *adap,
 			  struct sge_uld_rxq_info *rxq_info, bool lro)
 {
@@ -159,17 +174,28 @@ static int alloc_uld_rxqs(struct adapter *adap,
 	}
 	return 0;
 freeout:
-	q = rxq_info->uldrxq;
-	for ( ; i; i--, q++) {
-		if (q->rspq.desc)
-			free_rspq_fl(adap, &q->rspq,
-				     q->fl.size ? &q->fl : NULL);
-		if (q->msix)
-			cxgb4_free_msix_idx_in_bmap(adap, q->msix->idx);
-	}
+	free_uld_rxqs(adap, rxq_info, i);
 	return err;
 }
 
+/* Route the completions of all control queues of @port to @cmplqid.
+ * Control queues are allocated num_up_cores per port.
+ */
+static int uld_set_ctrlq_cmplqid(struct adapter *adap, int port, u32 cmplqid)
+{
+	struct sge *s = &adap->sge;
+	int k, idx, ret = 0;
+
+	for (k = 0; k < adap->params.num_up_cores; k++) {
+		idx = port * adap->params.num_up_cores + k;
+		ret = t4_sge_mod_ctrl_txq(adap, s->ctrlq[idx].q.cntxt_id,
+					  cmplqid);
+		if (ret)
+			break;
+	}
+	return ret;
+}
+
 static int
 setup_sge_queues_uld(struct adapter *adap, unsigned int uld_type, bool lro)
 {
@@ -182,20 +208,20 @@ setup_sge_queues_uld(struct adapter *adap, unsigned int uld_type, bool lro)
 
 	/* Tell uP to route control queue completions to rdma rspq */
 	if (adap->flags & CXGB4_FULL_INIT_DONE && uld_type == CXGB4_ULD_RDMA) {
-		struct sge *s = &adap->sge;
-		unsigned int cmplqid;
-		u32 param, cmdop;
-
-		cmdop = FW_PARAMS_PARAM_DMAQ_EQ_CMPLIQID_CTRL;
 		for_each_port(adap, i) {
-			cmplqid = rxq_info->uldrxq[i].rspq.cntxt_id;
-			param = (FW_PARAMS_MNEM_V(FW_PARAMS_MNEM_DMAQ) |
-				 FW_PARAMS_PARAM_X_V(cmdop) |
-				 FW_PARAMS_PARAM_YZ_V(s->ctrlq[i].q.cntxt_id));
-			ret = t4_set_params(adap, adap->mbox, adap->pf,
-					    0, 1, &param, &cmplqid);
+			ret = uld_set_ctrlq_cmplqid(adap, i,
+						    rxq_info->uldrxq[i].rspq.cntxt_id);
+			if (ret)
+				goto unwind;
 		}
 	}
+	return 0;
+
+unwind:
+	/* Point the control queues updated so far back to the default */
+	for ( ; i >= 0; i--)
+		uld_set_ctrlq_cmplqid(adap, i, 0);
+	free_uld_rxqs(adap, rxq_info, rxq_info->nrxq + rxq_info->nciq);
 	return ret;
 }
 
@@ -214,18 +240,10 @@ static void free_sge_queues_uld(struct adapter *adap, unsigned int uld_type)
 	struct sge_uld_rxq_info *rxq_info = adap->sge.uld_rxq_info[uld_type];
 
 	if (adap->flags & CXGB4_FULL_INIT_DONE && uld_type == CXGB4_ULD_RDMA) {
-		struct sge *s = &adap->sge;
-		u32 param, cmdop, cmplqid = 0;
 		int i;
 
-		cmdop = FW_PARAMS_PARAM_DMAQ_EQ_CMPLIQID_CTRL;
-		for_each_port(adap, i) {
-			param = (FW_PARAMS_MNEM_V(FW_PARAMS_MNEM_DMAQ) |
-				 FW_PARAMS_PARAM_X_V(cmdop) |
-				 FW_PARAMS_PARAM_YZ_V(s->ctrlq[i].q.cntxt_id));
-			t4_set_params(adap, adap->mbox, adap->pf,
-				      0, 1, &param, &cmplqid);
-		}
+		for_each_port(adap, i)
+			uld_set_ctrlq_cmplqid(adap, i, 0);
 	}
 
 	if (rxq_info->nciq)
@@ -732,6 +750,16 @@ static void cxgb4_uld_alloc_resources(struct adapter *adap,
 		return;
 	if (type == CXGB4_ULD_ISCSIT && is_t4(adap->params.chip))
 		return;
+	/* With more than one uP core, control queues are allocated per core
+	 * and TIDs belong to core groups.  The in-tree ULDs still select
+	 * their control and Tx queues by port, so do not attach them.
+	 */
+	if (adap->params.num_up_cores > 1) {
+		dev_info(adap->pdev_dev,
+			 "ULD type %d not supported with %u uP cores\n",
+			 type, adap->params.num_up_cores);
+		return;
+	}
 	ret = cfg_queues_uld(adap, type, p);
 	if (ret)
 		goto out;
diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.h b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.h
index d7713038386c..047ba4a10bf6 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.h
@@ -246,7 +246,7 @@ int cxgb4_alloc_stid(struct tid_info *t, int family, void *data);
 int cxgb4_alloc_sftid(struct tid_info *t, int family, void *data);
 void cxgb4_free_atid(struct tid_info *t, unsigned int atid);
 void cxgb4_free_stid(struct tid_info *t, unsigned int stid, int family);
-void cxgb4_remove_tid(struct tid_info *t, unsigned int qid, unsigned int tid,
+void cxgb4_remove_tid(struct tid_info *t, unsigned int port, unsigned int tid,
 		      unsigned short family);
 struct in6_addr;
 
diff --git a/drivers/net/ethernet/chelsio/cxgb4/sge.c b/drivers/net/ethernet/chelsio/cxgb4/sge.c
index d8e767315287..efadaf8bc25b 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/sge.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/sge.c
@@ -3124,8 +3124,10 @@ static inline int uld_send(struct adapter *adap, struct sk_buff *skb,
 	unsigned int idx = skb_txq(skb);
 
 	if (unlikely(is_ctrl_pkt(skb))) {
-		/* Single ctrl queue is a requirement for LE workaround path */
-		if (adap->tids.nsftids)
+		/* Single ctrl queue is a requirement for LE workaround path,
+		 * unless the queue is selected by the TID's uP core group.
+		 */
+		if (adap->tids.nsftids && !adap->params.tid_qid_sel_mask)
 			idx = 0;
 		return ctrl_xmit(&adap->sge.ctrlq[idx], skb);
 	}
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4_pci_id_tbl.h b/drivers/net/ethernet/chelsio/cxgb4/t4_pci_id_tbl.h
index 0b1b5f9c67d4..833a3115f059 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4_pci_id_tbl.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4_pci_id_tbl.h
@@ -51,6 +51,10 @@
  *   -- If defined, create a PCI Device ID Table with both
  *   -- CH_PCI_DEVICE_ID_FUNCTION and CH_PCI_DEVICE_ID_FUNCTION2 populated.
  *
+ * CH_PCI_DEVICE_ID_T7 [optional]
+ *   -- If defined, include the T7 adapters in the table.  Only drivers
+ *   -- which support T7 should define this.
+ *
  * CH_PCI_ID_TABLE_ENTRY(DeviceID)
  *   -- Used for the individual PCI Device ID entries.  Note that we will
  *   -- be adding a trailing comma (",") after all of the entries (and
@@ -220,6 +224,29 @@ CH_PCI_DEVICE_ID_TABLE_DEFINE_BEGIN
 	CH_PCI_ID_TABLE_FENTRY(0x608a), /* Custom T62100-CR */
 	CH_PCI_ID_TABLE_FENTRY(0x608b), /* Custom T6225-CR */
 	CH_PCI_ID_TABLE_FENTRY(0x6092), /* Custom T62100-CR-LOM */
+
+#ifdef CH_PCI_DEVICE_ID_T7
+	/* T7 adapter */
+	CH_PCI_ID_TABLE_FENTRY(0x7000), /* T7-DBG */
+	CH_PCI_ID_TABLE_FENTRY(0x7001), /* T7250 */
+	CH_PCI_ID_TABLE_FENTRY(0x7002), /* S7250 */
+	CH_PCI_ID_TABLE_FENTRY(0x7003), /* T7450 */
+	CH_PCI_ID_TABLE_FENTRY(0x7004), /* S7450 */
+	CH_PCI_ID_TABLE_FENTRY(0x7005), /* T72200 */
+	CH_PCI_ID_TABLE_FENTRY(0x7006), /* S72200 */
+	CH_PCI_ID_TABLE_FENTRY(0x7007), /* T72200-FH */
+	CH_PCI_ID_TABLE_FENTRY(0x7008), /* T71400 */
+	CH_PCI_ID_TABLE_FENTRY(0x7009), /* S7210-BT */
+	CH_PCI_ID_TABLE_FENTRY(0x700a), /* T7450-RC */
+	CH_PCI_ID_TABLE_FENTRY(0x700b), /* T72200-RC */
+	CH_PCI_ID_TABLE_FENTRY(0x700c), /* T72200-FH-RC */
+	CH_PCI_ID_TABLE_FENTRY(0x700d), /* S72200-OCP3 */
+	CH_PCI_ID_TABLE_FENTRY(0x700e), /* S7450-OCP3 */
+	CH_PCI_ID_TABLE_FENTRY(0x700f), /* S7410-BT-OCP3 */
+	CH_PCI_ID_TABLE_FENTRY(0x7010), /* S7210-BT-A */
+	CH_PCI_ID_TABLE_FENTRY(0x7011), /* T7_MAYRA_7 */
+	CH_PCI_ID_TABLE_FENTRY(0x7012), /* T7-iNIC */
+#endif /* CH_PCI_DEVICE_ID_T7 */
 CH_PCI_DEVICE_ID_TABLE_DEFINE_END;
 
 #endif /* __T4_PCI_ID_TBL_H__ */
diff --git a/drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h b/drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h
index 8551f4148901..91d83958e579 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h
+++ b/drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h
@@ -1346,6 +1346,7 @@ enum fw_params_param_dev {
 	FW_PARAMS_PARAM_DEV_NUM_TM_CLASS = 0x2B,
 	FW_PARAMS_PARAM_DEV_FILTER = 0x2E,
 	FW_PARAMS_PARAM_DEV_KTLS_HW = 0x31,
+	FW_PARAMS_PARAM_DEV_TID_QID_SEL_MASK = 0x33,
 };
 
 /*
diff --git a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
index 4d645771596a..c57485f1ea74 100644
--- a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
+++ b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
@@ -386,7 +386,7 @@ static void chcr_ktls_dev_del(struct net_device *netdev,
 
 	/* clear tid */
 	if (tx_info->tid != -1) {
-		cxgb4_remove_tid(&tx_info->adap->tids, tx_info->tx_chan,
+		cxgb4_remove_tid(&tx_info->adap->tids, tx_info->port_id,
 				 tx_info->tid, tx_info->ip_family);
 
 		xa_erase_bh(&u_ctx->tid_list, tx_info->tid);
@@ -574,7 +574,7 @@ static int chcr_ktls_dev_add(struct net_device *netdev, struct sock *sk,
 				   &sk->sk_v6_rcv_saddr,
 				   1);
 #endif
-	cxgb4_remove_tid(&tx_info->adap->tids, tx_info->tx_chan,
+	cxgb4_remove_tid(&tx_info->adap->tids, tx_info->port_id,
 			 tx_info->tid, tx_info->ip_family);
 
 	xa_erase_bh(&u_ctx->tid_list, tx_info->tid);
@@ -670,7 +670,7 @@ static int chcr_ktls_cpl_act_open_rpl(struct adapter *adap,
 	if (tx_info->pending_close) {
 		spin_unlock(&tx_info->lock);
 		if (!status) {
-			cxgb4_remove_tid(&tx_info->adap->tids, tx_info->tx_chan,
+			cxgb4_remove_tid(&tx_info->adap->tids, tx_info->port_id,
 					 tid, tx_info->ip_family);
 		}
 		kvfree(tx_info);
@@ -2174,7 +2174,7 @@ static void clear_conn_resources(struct chcr_ktls_info *tx_info)
 
 	/* clear tid */
 	if (tx_info->tid != -1)
-		cxgb4_remove_tid(&tx_info->adap->tids, tx_info->tx_chan,
+		cxgb4_remove_tid(&tx_info->adap->tids, tx_info->port_id,
 				 tx_info->tid, tx_info->ip_family);
 }
 
-- 
2.39.1

