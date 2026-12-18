Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573172;
	b=Oh7d/e3FydP1b2yRfSIyFA/NK2FVWGHmBTktGmzUjZhuAKXE4OGJPeIF41JwO1i/IS9V
	 2e3phSqv0sDD02UcepBM7MHRDtFpha+TfB5hH4Q/k+3eHsKbmHN1PBt94TaBJdKsDyih5
	 WeRLbRN27knwItY+sov9j0S2J5J7APubOuIAWar4xPgPWbH80QnA9BfWmoREeYlJU/FjG
	 XoBqTlNT9GxgJ1YaxvT9ey0RxCKmhBzOk+4eB0dCKe7yvcxmY4ig/C/DMMSHNoA/t/5QA
	 x+d+bnimGe/07OsDregPhfBbOaC8/URauNP1FwDD2B2XG1OjxXMWT8o4/D19MvBUB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573172;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=x/YP5cGVOmBTWzASxNvWew0HKuWxbmtA/tgNtnqMCLU=;
	b=10X481mCC/mvTOaiWAqt0LqfgXIWBmWpO54e6YUh4BsJzj+Xzhm9LokZtfCNWufgkEqd
	 Jjx2WBtU/sPWesKph0jZ231C6zhJXbl77QZbhVAPBs31WyKFE/MnUPTHXvW4lwMCrSxp/
	 tZilGIWDn6I+3S9hvyedeMX8rBh9mjuHMeb7t1VnQEdJmOaCq4hyTHxMmKL/9abjYmdB0
	 LDCrB12tnNse9mbOihLIbFShdufWluK6liWNygU5VACQ61HK5/Ba+VINo/TExvqDVHjes
	 wnEGjzG0BGtETkwlWZ6B0iaLzKFlEyZdzx1vBWmVZhVAOZ6W82W8WZqANOVAYOF8aEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BbHheNPe;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1488B606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1488B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BbHheNPe
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so663038a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573170; x=1798177970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/YP5cGVOmBTWzASxNvWew0HKuWxbmtA/tgNtnqMCLU=;
        b=sGVJatwddUcat4Dt9kKry3To9NWrA2+YWv2cWU80/Gr5C/LsBxjEIroZ0k06i8rjrz
         ZNyM1eeAfMbj0urdoi0pIsIFHZIkSh6sABcLNNX9XsYi7edlbSw5kIkCLRI1XzbVyl95
         dSM7/AXZ2MvVL+QktI6iUStKdB/EVVPRAMSC/mdhxwiDOcrZZnTb8lU0AaEMZqIxzch6
         WalimbqGh/OImy5BkPC5Fk8B1WJhv5EV+LGMYDwwCeqBKjAlZ1VIeOR0UzcZrAgdm37F
         XdWMWDjXti/lTTM2Dyre/kkZcj4RmJiFfbLtgQdsYp8rECDP+qU7OlwCF3iNOqbW4lCu
         WHww==
X-Forwarded-Encrypted: i=1; AL+hErExINBVdXLsyo2tV0A7QZdKG8+RkPjx+2JCh/iG+cHScd4PcPj1sU93ztjz58PzNY1KU9gr4BlnVbPpIkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQEEM+8JFYUDCr2EvXUX+fOYzYvoY5ucUZVwYI0hYf/R/rrBmX
	yzvfEa/gFbeNRChrLaFXsBMF1SYlejJxJ/tR8eYI5qeAzN6ry6AbP68zqQ/g7+KIwzURoAk7z6C
	mFXfRXs1YUXwgiMN2jqNz/G/2QQQ9AjiC16CRFQaBgNSFzz+HLtoCEhaX9ZLflyUHWTtIY3mws1
	cJW2wu24VCN1UOTmH7eYqnoE3RzEjnUiImUVYohQgb+UBMu/aa1mbU06VLAl5KtqM9zoZpHQM2F
	QkqnfOLPuYwZ0cmnw==
X-Gm-Gg: AZFdTZd26a0NGXdp6ky8XJLQoXbyTUFP+TCUhoVZ36u26/AmnThosJSXMp1ViQfmEUn
	r6tmLehhl/0jc7jDQMvjOvqrh2iqMR/H5gLh1yhRT6p5NXYKwVDn5ibU0EuNRlSxA1cX6Wf9cq6
	QxX6t0UGWzQq2pdVau4BWEHqMYt5PFgXCFSiUPf9eiU0u8aQbVIEy+D1osE3vtgWAcO8bo+hxEA
	DkInT6AnrZSrnAv+oaM02wXUz3ImJ4ZuKNNEwBQ2KKQEJTy3V1WF7RM8CXUsXDm4f7gbIrRv0WB
	V3BljMZ3wFnPbdkABIxyTMXY13fXLEivSIPPJn+KyVhBzsJu47L2c272SBJ+0BdXy5pkLkzRTnp
	RfYWtLNmgTTy0zVGWszi37lAtnf0HcDOaEkIvEn9N/j+v+qOYzUrX7+GwNGptOu9JXnc0NxT1oW
	rD7qZcfWUhHQwoMWI9Ow/DBjNHJOjagLDoYJmtRnP0HNro
X-Received: by 2002:a17:90b:1a85:b0:3b9:7f98:ba1d with SMTP id 98e67ed59e1d1-3b98f6ee7d7mr760286a91.61.1797573170363;
        Thu, 17 Dec 2026 21:52:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db5fc4fsm276508a91.4.2026.12.17.21.52.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1423973a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573169; x=1798177969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/YP5cGVOmBTWzASxNvWew0HKuWxbmtA/tgNtnqMCLU=;
        b=BbHheNPequtuoR8f/vtdyctE+aG05OrqwtSsQ+rnfJdbUKPDm8No+6X3iA2bk89sf6
         QnIo455B93LJi9/TttJ2OsQFBLWNp1tCtXDjbRP/bVf79CRNUxbbUosrxIOa7wtvipwj
         c3HPASRIuACqnaM+/Ue67T7GaVXfb6robkV88=
X-Forwarded-Encrypted: i=1; AL+hErGUzH1maDsa2rq1PIMU9C79xQKFAFXpIMymVxgjdPhM+EM0Dcu5Y/yR77/ogDKlMJXmn0T6Wzk/Q9Jflmc=@vger.kernel.org
X-Received: by 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id 98e67ed59e1d1-3b98f67974bmr770262a91.13.1797573167735;
        Thu, 17 Dec 2026 21:52:47 -0800 (PST)
X-Received: by 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id 98e67ed59e1d1-3b98f67974bmr770248a91.13.1797573166835;
        Thu, 17 Dec 2026 21:52:46 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:46 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 2/8] bnge: remove resource reservation from open
Date: Fri, 18 Dec 2026 11:22:19 +0530
Message-ID: <20261218055227.1230321-3-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

An open currently asks firmware to reserve rings for the active
configuration. Reserve one pool at probe instead and carve the default
rings from it, so open, close and later ring changes need no firmware
reservation.

Reserve the NQ ceiling first, then allocate PCI MSI-X vectors, size the
full reservation from the vectors PCI actually granted and read back the
firmware grant. Probe fails if the grant is below L2's minimum: one
channel with its RX, AGG and completion rings, one statistics context,
two VNICs and the RSS contexts that each of them needs for one channel.
The default rings are bounded by what the pool supports and committed
before the netdev is exposed.

Reserve the function's maximum rings, VNICs and RSS contexts and every
MSI-X vector PCI grants, so that open, close and later ring changes
are served from the pool without another firmware reservation.

The grant is kept until remove and is never shrunk or given back. The
driver asks for the function's own maximum from FUNC_RESOURCE_QCAPS and
does not read FUNC_RESOURCE_QCAPS_RESP_FLAGS_MIN_GUARANTEED, so what the
other functions of the device receive is decided by the firmware. A
kdump kernel is not special-cased: it reserves the same maximum and
takes every vector PCI grants, while the ring memory still follows the
default channel count.

The default and the NTUPLE VNIC each need a full set of RSS contexts.
The VNICs and RSS contexts for NTUPLE, aRFS and user RSS contexts come
from the same pool: a new RSS context is checked against it and nothing
is reserved from firmware at that time.

The IRQ table has one entry for every vector the function can use, which
can be more than a page, so it is allocated with kvzalloc() and freed
with kvfree().

Always reserve the AGG ring with each RX ring so that enabling LRO,
GRO-HW or jumbo frames later is satisfied from the pool.

Remove the open-time reservation as part of the switch so it cannot
resize the grant that backs the pool. Drop ring-group limits from
this accounting since firmware does not reserve ring groups.

Hold RoCE's TX ring, CQ and statistics contexts back from the pool and
return them if the auxiliary device cannot be added. RoCE needs three
MSI-X vectors, one NQ each, instead of the two it needed before:
BNGE_MIN_ROCE_CP_RINGS (2) becomes BNGE_MIN_ROCE_MSIX (3). bng_re itself
still accepts two vectors (BNG_RE_MIN_MSIX), but three NQs stay in the
pool and are held back from Ethernet, and RoCE is dropped at probe when
its share of three NQs does not fit the grant. At bng_re load the
registration fails with -ENOMEM when fewer than three slots are free;
RoCE stays enabled and the load can be retried after L2 releases
vectors. Lay the vectors out so neither side moves the other's IRQs: NQ0
in slot 0, RoCE upward from slot 1 (three at probe, up to
BNGE_MAX_ROCE_MSIX when it registers) and the Ethernet data NQs downward
from the top. The auxiliary device is added after the netdev is
registered, so a failed add gives the share back under the netdev
instance lock.

XDP is not usable yet. Reserve its resources now so that the pool never
has to be resized when it arrives. XDP needs shared channels, and only
they are counted with XDP rings. A channel with XDP takes two TX rings
and two CQs, and a second NQ, because its NAPI cannot also serve the
channel's regular TX rings. XDP therefore halves the channels that the
NQs can hold, so the TX ring and CQ request is the larger of the two
worst cases: every NQ a channel, or half as many channels with their XDP
rings. Keep L2's minimum first, then reserve RoCE's share when its rings
and NQs fit. XDP attachment and pool verification will be handled in a
subsequent patch series.

The probe minimum does not include XDP, so a grant that supports
plain L2 still loads.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge.h     |  22 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    |  21 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |   3 +-
 .../net/ethernet/broadcom/bnge/bnge_core.c    |  46 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |  31 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  |  21 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    | 835 ++++++------------
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |  32 +-
 8 files changed, 378 insertions(+), 633 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge.h b/drivers/net/ethernet/broadcom/bnge/bnge.h
index db55a5862f17..81847505bb61 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge.h
@@ -13,6 +13,8 @@
 #include "bnge_resc.h"
 #include "bnge_auxr.h"
 
+struct bpf_prog;
+
 #define DRV_VER_MAJ	1
 #define DRV_VER_MIN	15
 #define DRV_VER_UPD	1
@@ -161,6 +163,8 @@ struct bnge_dev {
 	u64			flags;
 
 	struct bnge_hw_resc	hw_resc;
+	/* Reserved capacity, independent of the active ring counts. */
+	struct bnge_hw_rings	l2_res_pool;
 
 	u16			tso_max_segs;
 
@@ -175,12 +179,15 @@ struct bnge_dev {
 	u16			rx_nr_rings;
 	u16			tx_nr_rings;
 	u16			tx_nr_rings_per_tc;
+	u16			tx_nr_rings_xdp;	/* part of tx_nr_rings */
 	/* Number of NQs */
 	u16			nq_nr_rings;
 
 	/* Aux device resources */
 	u16			aux_num_msix;
 	u16			aux_num_stat_ctxs;
+	/* RoCE's TX/CQ/stat share has been taken out of l2_res_pool. */
+	bool			roce_share_held;
 
 	u16			max_mtu;
 #define BNGE_MAX_MTU		9500
@@ -196,6 +203,9 @@ struct bnge_dev {
 	u16			max_tpa_v2;
 #define BNGE_SUPPORTS_TPA(bd)	((bd)->max_tpa_v2)
 
+	/* Attached XDP program; each channel then needs XDP TX rings. */
+	struct bpf_prog __rcu	*xdp_prog;
+
 	u8                      num_tc;
 	u8			max_tc;
 	u8			max_lltc;	/* lossless TCs */
@@ -290,7 +300,6 @@ static inline void bnge_db_write(struct bnge_dev *bd, struct bnge_db_info *db,
 }
 
 bool bnge_aux_registered(struct bnge_dev *bd);
-u16 bnge_aux_get_msix(struct bnge_dev *bd);
 
 /* irq_tbl index of the i-th aux vector, also used as its ring_idx */
 static inline int bnge_aux_irq_idx(int i)
@@ -298,15 +307,6 @@ static inline int bnge_aux_irq_idx(int i)
 	return BNGE_FIRST_OPEN_NQ + i;
 }
 
-/* irq_tbl index of NQ nq_idx. @aux_msix is a single bnge_aux_get_msix()
- * sample shared by all NQs of one allocation.
- */
-static inline int bnge_nq_irq_idx(u16 aux_msix, int nq_idx)
-{
-	if (nq_idx < BNGE_FIRST_OPEN_NQ)
-		return nq_idx;
-
-	return aux_msix + nq_idx;
-}
+int bnge_nq_irq_idx(struct bnge_dev *bd, int nq_idx);
 
 #endif /* _BNGE_H_ */
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
index d1cc2e8b6e9b..c2ab83af0e1f 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
@@ -8,6 +8,7 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/netdevice.h>
+#include <net/netdev_lock.h>
 #include <linux/rtnetlink.h>
 #include <linux/bitops.h>
 #include <linux/irq.h>
@@ -59,9 +60,16 @@ int bnge_register_dev(struct bnge_auxr_dev *auxr_dev,
 		goto exit;
 	}
 
+	rc = bnge_aux_alloc_msix(bd);
+	if (rc)
+		goto exit;
+
 	auxr_info = auxr_dev->auxr_info;
 	auxr_info->handle = handle;
 
+	/* RoCE owns irq_tbl[1 .. aux_num_msix], granted just above. L2's data
+	 * NQs sit above it, so the range cannot change until unregister.
+	 */
 	auxr_info->msix_requested = bd->aux_num_msix;
 
 	bnge_fill_msix_vecs(bd, bd->auxr_dev->msix_info);
@@ -85,6 +93,9 @@ void bnge_unregister_dev(struct bnge_auxr_dev *auxr_dev)
 	if (auxr_info->msix_requested)
 		auxr_dev->flags &= ~BNGE_ARDEV_MSIX_ALLOC;
 	auxr_info->msix_requested = 0;
+	/* Back to the minimum RoCE keeps while it is not loaded. */
+	if (bnge_is_roce_en(bd))
+		bd->aux_num_msix = BNGE_MIN_ROCE_MSIX;
 
 	mutex_unlock(&auxr_dev->auxr_dev_lock);
 	netdev_unlock(bd->netdev);
@@ -197,7 +208,13 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
 	if (rc) {
 		dev_warn(bd->dev, "Failed to add auxiliary device for ROCE\n");
 		auxiliary_device_uninit(aux_dev);
-		bd->flags &= ~BNGE_EN_ROCE;
+		/* The netdev is already registered: the resource paths run
+		 * under its ops lock and read the RoCE share, so change it
+		 * under the same lock.
+		 */
+		netdev_lock_ops(bd->netdev);
+		bnge_disable_roce(bd);
+		netdev_unlock_ops(bd->netdev);
 		return;
 	}
 
@@ -259,5 +276,5 @@ void bnge_rdma_aux_device_init(struct bnge_dev *bd)
 aux_dev_uninit:
 	auxiliary_device_uninit(aux_dev);
 exit:
-	bd->flags &= ~BNGE_EN_ROCE;
+	bnge_disable_roce(bd);
 }
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
index 13cb9289f5b8..cd4c4583e72d 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
@@ -6,7 +6,8 @@
 
 #include <linux/auxiliary_bus.h>
 
-#define BNGE_MIN_ROCE_CP_RINGS	2
+/* MSI-X vectors held back for RoCE: it needs three, bng_re accepts two. */
+#define BNGE_MIN_ROCE_MSIX	3
 #define BNGE_MIN_ROCE_STAT_CTXS	1
 
 #define BNGE_MAX_ROCE_MSIX	64
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_core.c b/drivers/net/ethernet/broadcom/bnge/bnge_core.c
index 73def5f4c10a..d5b1315a21df 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_core.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_core.c
@@ -316,29 +316,34 @@ static int bnge_probe_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 	max_irqs = bnge_get_max_irq(pdev);
 	bnge_set_max_func_irqs(bd, max_irqs);
 
-	/* Preserve L2 operation if the additional MPC rings cannot fit. */
-	if (bnge_is_roce_en(bd) &&
-	    (bd->hw_resc.max_tx_rings <= 1 ||
-	     bd->hw_resc.max_cp_rings <= 2)) {
-		dev_warn(bd->dev,
-			 "Not enough rings for RoCE MPC, disabling RoCE\n");
-		bd->flags &= ~BNGE_EN_ROCE;
-	}
+	/* Probe starts with combined channels. Use their minimum for MSI-X. */
+	bd->flags |= BNGE_EN_SHARED_CHNL;
 
-	bnge_aux_init_dflt_config(bd);
+	rc = bnge_reserve_nq(bd);
+	if (rc) {
+		dev_err(&pdev->dev, "Error reserving NQs rc = %d\n", rc);
+		goto err_fw_reg;
+	}
 
-	rc = bnge_net_init_dflt_config(bd);
+	rc = bnge_alloc_irqs(bd);
 	if (rc) {
-		dev_err(&pdev->dev, "Error setting up default cfg to netdev rc = %d\n",
-			rc);
+		dev_err(&pdev->dev, "Error IRQ allocation rc = %d\n", rc);
 		goto err_fw_reg;
 	}
 
+	bnge_aux_init_dflt_config(bd);
+	/* Size the full reservation from the vectors PCI actually allocated. */
+	rc = bnge_reserve_resources(bd);
+	if (rc) {
+		dev_err(&pdev->dev, "Error reserving resources rc = %d\n", rc);
+		goto err_free_irq;
+	}
+
 	rc = bnge_map_db_bar(bd);
 	if (rc) {
 		dev_err(&pdev->dev, "Failed mapping doorbell BAR rc = %d, aborting\n",
 			rc);
-		goto err_config_uninit;
+		goto err_free_irq;
 	}
 
 #if BITS_PER_LONG == 32
@@ -347,15 +352,16 @@ static int bnge_probe_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	bnge_rdma_aux_device_init(bd);
 
-	rc = bnge_alloc_irqs(bd);
+	rc = bnge_net_init_dflt_config(bd);
 	if (rc) {
-		dev_err(&pdev->dev, "Error IRQ allocation rc = %d\n", rc);
+		dev_err(&pdev->dev, "Error setting up default cfg to netdev rc = %d\n",
+			rc);
 		goto err_uninit_auxr;
 	}
 
 	rc = bnge_netdev_alloc(bd, max_irqs);
 	if (rc)
-		goto err_free_irq;
+		goto err_config_uninit;
 
 	bnge_rdma_aux_device_add(bd);
 
@@ -363,14 +369,14 @@ static int bnge_probe_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	return 0;
 
-err_free_irq:
-	bnge_free_irqs(bd);
+err_config_uninit:
+	bnge_net_uninit_dflt_config(bd);
 
 err_uninit_auxr:
 	bnge_rdma_aux_device_uninit(bd);
 
-err_config_uninit:
-	bnge_net_uninit_dflt_config(bd);
+err_free_irq:
+	bnge_free_irqs(bd);
 
 err_fw_reg:
 	bnge_devlink_unregister(bd);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
index 8526f2b5195a..e1a24c58e351 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
@@ -416,8 +416,6 @@ static int bnge_hwrm_get_rings(struct bnge_dev *bd)
 	struct bnge_hw_resc *hw_resc = &bd->hw_resc;
 	struct hwrm_func_qcfg_output *resp;
 	struct hwrm_func_qcfg_input *req;
-	u16 cp, stats;
-	u16 rx, tx;
 	int rc;
 
 	rc = bnge_hwrm_req_init(bd, req, HWRM_FUNC_QCFG);
@@ -434,35 +432,14 @@ static int bnge_hwrm_get_rings(struct bnge_dev *bd)
 
 	hw_resc->resv_tx_rings = le16_to_cpu(resp->alloc_tx_rings);
 	hw_resc->resv_rx_rings = le16_to_cpu(resp->alloc_rx_rings);
-	hw_resc->resv_hw_ring_grps =
-		le32_to_cpu(resp->alloc_hw_ring_grps);
 	hw_resc->resv_vnics = le16_to_cpu(resp->alloc_vnics);
 	hw_resc->resv_rsscos_ctxs = le16_to_cpu(resp->alloc_rsscos_ctx);
-	cp = le16_to_cpu(resp->alloc_cmpl_rings);
-	stats = le16_to_cpu(resp->alloc_stat_ctx);
-	hw_resc->resv_irqs = cp;
-	rx = hw_resc->resv_rx_rings;
-	tx = hw_resc->resv_tx_rings;
-	if (bnge_is_agg_reqd(bd))
-		rx >>= 1;
-	/* RoCE ring counts are adjusted after excluding MPC resources. */
-	if (!bnge_is_roce_en(bd) && cp < (rx + tx)) {
-		rc = bnge_fix_rings_count(&rx, &tx, cp, false);
-		if (rc)
-			goto get_rings_exit;
-		if (bnge_is_agg_reqd(bd))
-			rx <<= 1;
-		hw_resc->resv_rx_rings = rx;
-		hw_resc->resv_tx_rings = tx;
-	}
 	hw_resc->resv_irqs = le16_to_cpu(resp->alloc_msix);
-	hw_resc->resv_hw_ring_grps = rx;
-	hw_resc->resv_cp_rings = cp;
-	hw_resc->resv_stat_ctxs = stats;
+	hw_resc->resv_cp_rings = le16_to_cpu(resp->alloc_cmpl_rings);
+	hw_resc->resv_stat_ctxs = le16_to_cpu(resp->alloc_stat_ctx);
 
-get_rings_exit:
 	bnge_hwrm_req_drop(bd, req);
-	return rc;
+	return 0;
 }
 
 static struct hwrm_func_cfg_input *
@@ -585,7 +562,6 @@ int bnge_hwrm_func_resc_qcaps(struct bnge_dev *bd)
 	hw_resc->min_rx_rings = le16_to_cpu(resp->min_rx_rings);
 	hw_resc->max_rx_rings = le16_to_cpu(resp->max_rx_rings);
 	hw_resc->min_hw_ring_grps = le16_to_cpu(resp->min_hw_ring_grps);
-	hw_resc->max_hw_ring_grps = le16_to_cpu(resp->max_hw_ring_grps);
 	hw_resc->min_l2_ctxs = le16_to_cpu(resp->min_l2_ctxs);
 	hw_resc->max_l2_ctxs = le16_to_cpu(resp->max_l2_ctxs);
 	hw_resc->min_vnics = le16_to_cpu(resp->min_vnics);
@@ -594,7 +570,6 @@ int bnge_hwrm_func_resc_qcaps(struct bnge_dev *bd)
 	hw_resc->max_stat_ctxs = le16_to_cpu(resp->max_stat_ctx);
 
 	hw_resc->max_nqs = le16_to_cpu(resp->max_msix);
-	hw_resc->max_hw_ring_grps = hw_resc->max_rx_rings;
 
 hwrm_func_resc_qcaps_exit:
 	bnge_hwrm_req_drop(bd, req);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 8548f2e616a3..264f29a0ce05 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -530,8 +530,7 @@ static void bnge_free_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	bnge_free_nq_desc_arr(nqr);
 }
 
-static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq,
-			 u16 aux_msix)
+static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	struct bnge_ring_mem_info *rmem;
@@ -559,7 +558,7 @@ static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq,
 	}
 
 	ring->fw_ring_id = INVALID_HW_RING_ID_32BIT;
-	ring->map_idx = bnge_nq_irq_idx(aux_msix, bnq->index);
+	ring->map_idx = bnge_nq_irq_idx(bn->bd, bnq->index);
 	return 0;
 }
 
@@ -575,15 +574,10 @@ static void bnge_free_nqs(struct bnge_net *bn)
 static int bnge_alloc_nqs(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
-	u16 aux_msix;
 	int i, rc;
 
-	/* RoCE can be disabled concurrently; sample the aux vector count once
-	 * so every NQ gets a distinct irq_tbl index.
-	 */
-	aux_msix = bnge_aux_get_msix(bd);
 	bnge_for_each_open_nq(i, bd) {
-		rc = bnge_alloc_nq(bn, bn->bnq_array[i], aux_msix);
+		rc = bnge_alloc_nq(bn, bn->bnq_array[i]);
 		if (rc)
 			goto err_free_nqs;
 	}
@@ -2992,7 +2986,7 @@ static int bnge_nq0_init(struct bnge_net *bn)
 	 * Its ring size is fixed here; a later change to bn->cp_* must
 	 * re-create NQ0.
 	 */
-	rc = bnge_alloc_nq(bn, bnq, 0);
+	rc = bnge_alloc_nq(bn, bnq);
 	if (rc)
 		goto err_free_bnq;
 
@@ -3170,12 +3164,6 @@ static int bnge_open_core(struct bnge_net *bn)
 		return rc;
 	}
 
-	rc = bnge_reserve_rings(bd);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_reserve_rings err: %d\n", rc);
-		goto err_if_change;
-	}
-
 	disable_irq(vector0);
 	cancel_work_sync(&bn->nq0_work);
 
@@ -3243,7 +3231,6 @@ static int bnge_open_core(struct bnge_net *bn)
 	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
 	bnge_nq0_poll(bn);
 	enable_irq(vector0);
-err_if_change:
 	bnge_hwrm_if_change(bd, false);
 	return rc;
 }
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 1fe2242df738..f92a15d6c2f5 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -6,6 +6,7 @@
 #include <linux/pci.h>
 #include <linux/ethtool.h>
 #include <linux/netdevice.h>
+#include <net/netdev_lock.h>
 
 #include "bnge.h"
 #include "bnge_hwrm.h"
@@ -14,16 +15,6 @@
 #include "bnge_vnic.h"
 #include "bnge_filter.h"
 
-static u16 bnge_num_tx_to_cp(struct bnge_dev *bd, u16 tx)
-{
-	u16 tcs = bd->num_tc;
-
-	if (!tcs)
-		tcs = 1;
-
-	return tx / tcs;
-}
-
 static u16 bnge_get_max_func_irqs(struct bnge_dev *bd)
 {
 	struct bnge_hw_resc *hw_resc = &bd->hw_resc;
@@ -31,66 +22,63 @@ static u16 bnge_get_max_func_irqs(struct bnge_dev *bd)
 	return min_t(u16, hw_resc->max_irqs, hw_resc->max_nqs);
 }
 
-static unsigned int bnge_get_max_func_stat_ctxs(struct bnge_dev *bd)
-{
-	return bd->hw_resc.max_stat_ctxs;
-}
-
 bool bnge_aux_has_enough_resources(struct bnge_dev *bd)
 {
-	unsigned int max_stat_ctxs;
-
-	max_stat_ctxs = bnge_get_max_func_stat_ctxs(bd);
-	if (max_stat_ctxs <= BNGE_MIN_ROCE_STAT_CTXS ||
-	    bd->nq_nr_rings == max_stat_ctxs)
-		return false;
-
-	return true;
+	return bnge_is_roce_en(bd) &&
+	       bd->aux_num_msix >= BNGE_MIN_ROCE_MSIX &&
+	       bd->aux_num_stat_ctxs >= BNGE_MIN_ROCE_STAT_CTXS;
 }
 
-static unsigned int bnge_get_max_func_cp_rings(struct bnge_dev *bd)
+static int bnge_aux_get_dflt_msix(void)
 {
-	return bd->hw_resc.max_cp_rings;
+	return clamp_t(int, num_online_cpus() + 1, BNGE_MIN_ROCE_MSIX,
+		       BNGE_MAX_ROCE_MSIX);
 }
 
-static int bnge_aux_get_dflt_msix(struct bnge_dev *bd)
+/* Each usable vector needs both a PCI allocation and a firmware NQ. */
+static u16 bnge_avail_vectors(struct bnge_dev *bd)
 {
-	int roce_msix = BNGE_MAX_ROCE_MSIX;
-
-	return min_t(int, roce_msix, num_online_cpus() + 1);
+	return min(bd->irqs_acquired, bd->l2_res_pool.nq);
 }
 
-u16 bnge_aux_get_msix(struct bnge_dev *bd)
+/* An unloaded auxiliary driver lends its extra NQs to L2. */
+static u16 bnge_l2_nq_limit(struct bnge_dev *bd)
 {
-	if (bnge_is_roce_en(bd))
-		return bd->aux_num_msix;
+	u16 hold = bnge_is_roce_en(bd) ? bd->aux_num_msix : 0;
+	u16 vectors = bnge_avail_vectors(bd);
 
-	return 0;
+	return vectors > hold ? vectors - hold : 0;
 }
 
-static void bnge_aux_set_msix_num(struct bnge_dev *bd, u16 num)
+/* NQ0 owns slot 0. The data NQs are anchored at the top of the usable
+ * vectors, so RoCE grows up from slot 1 and L2 grows down without either
+ * having to move an IRQ the other already holds.
+ */
+int bnge_nq_irq_idx(struct bnge_dev *bd, int nq_idx)
 {
-	if (bnge_is_roce_en(bd))
-		bd->aux_num_msix = num;
+	if (nq_idx < BNGE_FIRST_OPEN_NQ)
+		return nq_idx;
+
+	return bnge_avail_vectors(bd) - nq_idx;
 }
 
-static u16 bnge_aux_get_stat_ctxs(struct bnge_dev *bd)
+/* Give RoCE the vectors from slot 1 up to the lowest slot L2's data NQs
+ * hold, at most what it asks for.
+ */
+int bnge_aux_alloc_msix(struct bnge_dev *bd)
 {
-	if (bnge_is_roce_en(bd))
-		return bd->aux_num_stat_ctxs;
+	int lowest = bnge_avail_vectors(bd);
+	int msix;
 
-	return 0;
-}
+	if (bd->nq_nr_rings > BNGE_FIRST_OPEN_NQ)
+		lowest = bnge_nq_irq_idx(bd, bd->nq_nr_rings - 1);
 
-static void bnge_aux_set_stat_ctxs(struct bnge_dev *bd, u16 num_aux_ctx)
-{
-	if (bnge_is_roce_en(bd))
-		bd->aux_num_stat_ctxs = num_aux_ctx;
-}
+	msix = min(bnge_aux_get_dflt_msix(), lowest - BNGE_FIRST_OPEN_NQ);
+	if (msix < BNGE_MIN_ROCE_MSIX)
+		return -ENOMEM;
 
-static u16 bnge_func_stat_ctxs_demand(struct bnge_dev *bd)
-{
-	return bd->nq_nr_rings + bnge_aux_get_stat_ctxs(bd);
+	bd->aux_num_msix = msix;
+	return 0;
 }
 
 static int bnge_get_dflt_aux_stat_ctxs(struct bnge_dev *bd)
@@ -107,103 +95,6 @@ static int bnge_get_dflt_aux_stat_ctxs(struct bnge_dev *bd)
 	return stat_ctx;
 }
 
-static u16 bnge_nqs_demand(struct bnge_dev *bd)
-{
-	return bd->nq_nr_rings + bnge_aux_get_msix(bd);
-}
-
-static u16 bnge_tx_rings_demand(struct bnge_dev *bd)
-{
-	u16 tx_rings = bd->tx_nr_rings;
-
-	if (bnge_is_roce_en(bd))
-		tx_rings += 1; /* For MPC TX ring */
-
-	return tx_rings;
-}
-
-static u16 bnge_cprs_demand(struct bnge_dev *bd)
-{
-	u16 cprs = bd->tx_nr_rings + bd->rx_nr_rings;
-
-	if (bnge_is_roce_en(bd))
-		cprs += 1; /* For MPC CQ ring */
-
-	return cprs;
-}
-
-static u16 bnge_get_avail_msix(struct bnge_dev *bd, int num)
-{
-	u16 max_irq = bnge_get_max_func_irqs(bd);
-	u16 total_demand = bd->nq_nr_rings + num;
-
-	if (max_irq < total_demand) {
-		num = max_irq - bd->nq_nr_rings;
-		if (num <= 0)
-			return 0;
-	}
-
-	return num;
-}
-
-static u16 bnge_num_cp_to_tx(struct bnge_dev *bd, u16 tx_chunks)
-{
-	return tx_chunks * bd->num_tc;
-}
-
-int bnge_fix_rings_count(u16 *rx, u16 *tx, u16 max, bool shared)
-{
-	u16 _rx = *rx, _tx = *tx;
-
-	if (shared) {
-		*rx = min_t(u16, _rx, max);
-		*tx = min_t(u16, _tx, max);
-	} else {
-		if (max < 2)
-			return -ENOMEM;
-		while (_rx + _tx > max) {
-			if (_rx > _tx && _rx > 1)
-				_rx--;
-			else if (_tx > 1)
-				_tx--;
-		}
-		*rx = _rx;
-		*tx = _tx;
-	}
-
-	return 0;
-}
-
-static int bnge_adjust_rings(struct bnge_dev *bd, u16 *rx,
-			     u16 *tx, u16 max_nq, bool sh)
-{
-	u16 tx_chunks = bnge_num_tx_to_cp(bd, *tx);
-
-	if (tx_chunks != *tx) {
-		u16 tx_saved = tx_chunks;
-		int rc;
-
-		rc = bnge_fix_rings_count(rx, &tx_chunks, max_nq, sh);
-		if (rc)
-			return rc;
-		if (tx_chunks != tx_saved)
-			*tx = bnge_num_cp_to_tx(bd, tx_chunks);
-		return 0;
-	}
-
-	return bnge_fix_rings_count(rx, tx, max_nq, sh);
-}
-
-static unsigned int bnge_get_max_func_rss_ctxs(struct bnge_dev *bd)
-{
-	return bd->hw_resc.max_rsscos_ctxs;
-}
-
-static unsigned int bnge_get_max_func_vnics(struct bnge_dev *bd)
-{
-	return bd->hw_resc.max_vnics;
-}
-
 int bnge_cal_nr_rss_ctxs(u16 rx_rings)
 {
 	if (!rx_rings)
@@ -214,48 +105,12 @@ int bnge_cal_nr_rss_ctxs(u16 rx_rings)
 		     BNGE_RSS_TABLE_MAX_TBL);
 }
 
-static u16 bnge_get_total_rss_ctxs(struct bnge_dev *bd,
-				   struct bnge_hw_rings *hwr)
-{
-	u16 rss_ctx = bnge_cal_nr_rss_ctxs(hwr->grp);
-
-	rss_ctx *= hwr->vnic;
-
-	return rss_ctx;
-}
-
-static u16 bnge_get_total_vnics(struct bnge_dev *bd)
-{
-	u16 vnics = BNGE_BASE_VNICS;
-
-	if (bd->netdev) {
-		struct bnge_net *bn = netdev_priv(bd->netdev);
-
-		vnics += bn->num_rss_ctx;
-	}
-
-	return vnics;
-}
-
 u32 bnge_get_rxfh_indir_size(struct bnge_dev *bd)
 {
 	return bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) *
 	       BNGE_RSS_TABLE_ENTRIES;
 }
 
-static u16 bnge_get_max_rss_ring(struct bnge_dev *bd)
-{
-	u32 i, tbl_size, max_ring = 0;
-
-	if (!bd->rss_indir_tbl)
-		return 0;
-
-	tbl_size = bnge_get_rxfh_indir_size(bd);
-	for (i = 0; i < tbl_size; i++)
-		max_ring = max_t(u32, max_ring, bd->rss_indir_tbl[i]);
-	return max_ring;
-}
-
 static void bnge_copy_reserved_rings(struct bnge_dev *bd,
 				     struct bnge_hw_rings *hwr)
 {
@@ -265,405 +120,291 @@ static void bnge_copy_reserved_rings(struct bnge_dev *bd,
 	hwr->rx = hw_resc->resv_rx_rings;
 	hwr->nq = hw_resc->resv_irqs;
 	hwr->cmpl = hw_resc->resv_cp_rings;
-	hwr->grp = hw_resc->resv_hw_ring_grps;
 	hwr->vnic = hw_resc->resv_vnics;
 	hwr->stat = hw_resc->resv_stat_ctxs;
 	hwr->rss_ctx = hw_resc->resv_rsscos_ctxs;
 }
 
-static bool bnge_rings_ok(struct bnge_hw_rings *hwr)
+/* Reserve just the firmware NQ ceiling for the PCI vector allocation. */
+int bnge_reserve_nq(struct bnge_dev *bd)
 {
-	/* The default and the NTUPLE VNICs each need a full set of RSS
-	 * contexts for the final number of ring groups.
-	 */
-	return hwr->tx && hwr->rx && hwr->nq && hwr->grp &&
-	       hwr->vnic >= BNGE_BASE_VNICS && hwr->stat && hwr->cmpl &&
-	       hwr->rss_ctx >= bnge_cal_nr_rss_ctxs(hwr->grp) * BNGE_BASE_VNICS;
-}
-
-static bool bnge_need_reserve_rings(struct bnge_dev *bd)
-{
-	struct bnge_hw_resc *hw_resc = &bd->hw_resc;
-	u16 cprs = bnge_cprs_demand(bd);
-	u16 rx = bd->rx_nr_rings, stat;
-	u16 nqs = bnge_nqs_demand(bd);
-	struct bnge_hw_rings hwr = {};
-
-	if (hw_resc->resv_tx_rings != bnge_tx_rings_demand(bd))
-		return true;
-
-	hwr.grp = bd->rx_nr_rings;
-	hwr.vnic = bnge_get_total_vnics(bd);
-
-	if (bnge_is_agg_reqd(bd))
-		rx <<= 1;
-	stat = bnge_func_stat_ctxs_demand(bd);
-	if (hw_resc->resv_rx_rings != rx || hw_resc->resv_cp_rings != cprs ||
-	    hw_resc->resv_vnics != hwr.vnic ||
-	    hw_resc->resv_rsscos_ctxs != bnge_get_total_rss_ctxs(bd, &hwr) ||
-	    hw_resc->resv_stat_ctxs != stat)
-		return true;
-	if (hw_resc->resv_irqs != nqs)
-		return true;
-
-	return false;
-}
-
-int bnge_reserve_rings(struct bnge_dev *bd)
-{
-	u16 aux_dflt_msix = bnge_aux_get_dflt_msix(bd);
-	struct bnge_hw_rings hwr = {0};
-	u16 rx_rings, old_rx_rings;
-	u16 nq = bd->nq_nr_rings;
-	bool indir_lost = false;
-	u16 aux_msix = 0;
-	bool rx_changed;
-	bool sh = false;
-	u16 tx_cp;
+	struct bnge_hw_rings res = { .nq = bnge_get_max_func_irqs(bd) };
 	int rc;
 
-	if (!bnge_need_reserve_rings(bd))
-		return 0;
-
-	if (!bnge_aux_registered(bd)) {
-		aux_msix = bnge_get_avail_msix(bd, aux_dflt_msix);
-		if (!aux_msix)
-			bnge_aux_set_stat_ctxs(bd, 0);
-
-		if (aux_msix > aux_dflt_msix)
-			aux_msix = aux_dflt_msix;
-		hwr.nq = nq + aux_msix;
-	} else {
-		hwr.nq = bnge_nqs_demand(bd);
-	}
-
-	hwr.tx = bnge_tx_rings_demand(bd);
-	hwr.rx = bd->rx_nr_rings;
-	if (bd->flags & BNGE_EN_SHARED_CHNL)
-		sh = true;
-	hwr.cmpl = bnge_cprs_demand(bd);
-
-	hwr.vnic = bnge_get_total_vnics(bd);
-
-	if (bnge_is_agg_reqd(bd))
-		hwr.rx <<= 1;
-	hwr.grp = bd->rx_nr_rings;
-	hwr.rss_ctx = bnge_get_total_rss_ctxs(bd, &hwr);
-	hwr.stat = bnge_func_stat_ctxs_demand(bd);
-	old_rx_rings = bd->hw_resc.resv_rx_rings;
-
-	rc = bnge_hwrm_reserve_rings(bd, &hwr);
+	rc = bnge_hwrm_reserve_rings(bd, &res);
 	if (rc)
 		return rc;
-
-	bnge_copy_reserved_rings(bd, &hwr);
-
-	/* Exclude the MPC reservation before adjusting the L2 rings. */
-	if (bnge_is_roce_en(bd)) {
-		if (hwr.tx <= 1 || hwr.cmpl <= 2)
-			return -ENOMEM;
-		hwr.tx--;
-		hwr.cmpl--;
-	}
-
-	rx_rings = hwr.rx;
-	if (bnge_is_agg_reqd(bd)) {
-		if (hwr.rx >= 2)
-			rx_rings = hwr.rx >> 1;
-		else
-			return -ENOMEM;
-	}
-
-	rx_rings = min_t(u16, rx_rings, hwr.grp);
-	hwr.nq = min_t(u16, hwr.nq, bd->nq_nr_rings);
-	if (hwr.stat > bnge_aux_get_stat_ctxs(bd))
-		hwr.stat -= bnge_aux_get_stat_ctxs(bd);
-	hwr.nq = min_t(u16, hwr.nq, hwr.stat);
-
-	/* Adjust the rings */
-	rc = bnge_fix_rings_count(&rx_rings, &hwr.tx, hwr.cmpl, false);
-	if (rc)
-		return rc;
-	rc = bnge_adjust_rings(bd, &rx_rings, &hwr.tx, hwr.nq, sh);
-	if (rc)
-		return rc;
-	if (bnge_is_agg_reqd(bd))
-		hwr.rx = rx_rings << 1;
-	tx_cp = hwr.tx;
-	hwr.nq = sh ? max_t(u16, tx_cp, rx_rings) : tx_cp + rx_rings;
-
-	/* One ring group per rx ring, so rss_ctx is checked against the final
-	 * rx ring count. Fail before the driver ring counts (tx, rx and nq) are
-	 * changed, so that a failed call does not leave reduced counts behind
-	 * for the next call to find unchanged.
-	 */
-	hwr.grp = rx_rings;
-	if (!bnge_rings_ok(&hwr))
+	if (!bd->hw_resc.resv_irqs)
 		return -ENOMEM;
 
-	bd->tx_nr_rings = hwr.tx;
-	if (!bd->num_tc)
-		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
-
-	rx_changed = rx_rings != bd->rx_nr_rings;
-	if (rx_changed) {
-		dev_warn(bd->dev, "RX rings resv reduced to %d than earlier %d requested\n",
-			 rx_rings, bd->rx_nr_rings);
-		indir_lost = bd->netdev &&
-			     netif_is_rxfh_configured(bd->netdev) &&
-			     (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
-			      bnge_cal_nr_rss_ctxs(rx_rings) ||
-			      bnge_get_max_rss_ring(bd) >= rx_rings);
-		bnge_check_rss_ctxs_lost(bd, rx_rings);
-	}
-
-	bd->rx_nr_rings = rx_rings;
-	bd->nq_nr_rings = hwr.nq;
-
-	if (old_rx_rings != bd->hw_resc.resv_rx_rings || rx_changed) {
-		if (!bd->netdev || indir_lost ||
-		    !netif_is_rxfh_configured(bd->netdev))
-			bnge_set_dflt_rss_indir_tbl(bd, NULL);
-		bnge_refill_dflt_rss_ctxs(bd);
-	}
-
-	/* Notify only now, so the notification reports the new ring count
-	 * and the reset indirection table.
-	 */
-	if (indir_lost)
-		ethtool_rxfh_indir_lost(bd->netdev);
-
-	if (!bnge_aux_registered(bd)) {
-		u16 resv_msix, resv_ctx, aux_ctxs;
-		struct bnge_hw_resc *hw_resc;
-
-		hw_resc = &bd->hw_resc;
-		resv_msix = hw_resc->resv_irqs - bd->nq_nr_rings;
-		aux_msix = min_t(u16, resv_msix, aux_msix);
-		bnge_aux_set_msix_num(bd, aux_msix);
-		resv_ctx = hw_resc->resv_stat_ctxs  - bd->nq_nr_rings;
-		aux_ctxs = min(resv_ctx, bnge_aux_get_stat_ctxs(bd));
-		bnge_aux_set_stat_ctxs(bd, aux_ctxs);
-	}
-
-	return rc;
+	bd->l2_res_pool.nq = bd->hw_resc.resv_irqs;
+	return 0;
 }
 
-int bnge_alloc_irqs(struct bnge_dev *bd)
+static u16 bnge_mpc_roce_rings(void)
 {
-	u16 aux_msix, tx_cp, num_entries, old_rx;
-	int i, irqs_demand, rc;
-	u16 max, min = 1;
-
-	irqs_demand = bnge_nqs_demand(bd);
-	max = bnge_get_max_func_irqs(bd);
-	if (irqs_demand > max)
-		irqs_demand = max;
+	return BNGE_ROCE_MPC_RINGS;
+}
 
-	if (!(bd->flags & BNGE_EN_SHARED_CHNL))
-		min = 2;
+/* The TX rings, and the same number of CQs, that the MPC channels of every
+ * user hold back from L2. Add the rings of a new MPC user here.
+ */
+static u16 bnge_mpc_total_rings(struct bnge_dev *bd)
+{
+	return bnge_is_roce_en(bd) ? bnge_mpc_roce_rings() : 0;
+}
 
-	irqs_demand = pci_alloc_irq_vectors(bd->pdev, min, irqs_demand,
-					    PCI_IRQ_MSIX);
-	aux_msix = bnge_aux_get_msix(bd);
-	if (irqs_demand < 0 || irqs_demand < aux_msix + min) {
-		rc = -ENODEV;
-		goto err_free_irqs;
-	}
+static bool bnge_l2_min_ok(const struct bnge_hw_rings *res)
+{
+	return res->nq >= BNGE_MIN_L2_NQS && res->tx >= BNGE_MIN_L2_TX_RINGS &&
+	       res->cmpl >= BNGE_MIN_L2_CMPL_RINGS &&
+	       res->rx >= BNGE_POOL_RX_PER_CHAN &&
+	       res->stat >= BNGE_MIN_L2_STAT_CTXS &&
+	       res->vnic >= BNGE_MIN_L2_VNICS &&
+	       res->rss_ctx >= bnge_cal_nr_rss_ctxs(1) * BNGE_MIN_L2_VNICS;
+}
 
-	num_entries = irqs_demand;
-	if (pci_msix_can_alloc_dyn(bd->pdev))
-		num_entries = max;
-	bd->irq_tbl = kzalloc_objs(*bd->irq_tbl, num_entries);
-	if (!bd->irq_tbl) {
-		rc = -ENOMEM;
-		goto err_free_irqs;
-	}
+static bool bnge_roce_min_ok(const struct bnge_dev *bd,
+			     const struct bnge_hw_rings *res)
+{
+	return res->tx >= BNGE_MIN_L2_TX_RINGS + bnge_mpc_roce_rings() &&
+	       res->cmpl >= BNGE_MIN_L2_CMPL_RINGS + bnge_mpc_roce_rings() &&
+	       res->stat >= BNGE_MIN_L2_STAT_CTXS + bd->aux_num_stat_ctxs &&
+	       res->nq >= BNGE_MIN_L2_NQS + BNGE_MIN_ROCE_MSIX;
+}
 
-	for (i = 0; i < irqs_demand; i++)
-		bd->irq_tbl[i].vector = pci_irq_vector(bd->pdev, i);
+static void bnge_roce_drop(struct bnge_dev *bd)
+{
+	dev_warn(bd->dev, "Insufficient reserved resources for RoCE\n");
+	bd->flags &= ~BNGE_EN_ROCE;
+	bd->aux_num_msix = 0;
+	bd->aux_num_stat_ctxs = 0;
+}
 
-	bd->irqs_acquired = irqs_demand;
-	/* Reduce rings based upon num of vectors allocated.
-	 * We dont need to consider NQs as they have been calculated
-	 * and must be more than irqs_demand.
+/* NQs are shared by TX traffic classes, but each TX ring needs a CQ. Reserve
+ * for the worst case of the two layouts: every NQ a channel with its TCs, or
+ * half as many channels that each also own their XDP TX rings (XDP takes a
+ * second NQ per channel), and the MPC rings of every user.
+ */
+static void bnge_build_max_res(struct bnge_dev *bd, struct bnge_hw_rings *res)
+{
+	u8 max_tc = clamp_t(u8, bd->max_tc, 1, BNGE_MAX_QUEUE);
+	struct bnge_hw_resc *hw = &bd->hw_resc;
+	u16 rx_per = BNGE_POOL_RX_PER_CHAN;
+	unsigned int tx, l2_tx, cmpl, tx_plain, tx_xdp, xdp_rx;
+	u16 rx;
+
+	res->nq = bd->irqs_acquired;
+	rx = min_t(u16, hw->max_rx_rings / rx_per, res->nq);
+	rx = min_t(u16, rx, BNGE_MAX_RSS_TABLE_ENTRIES);
+	res->rx = rx * rx_per;
+	/* With XDP each channel takes a second NQ, so only half of the NQs
+	 * are channels. Ask for the larger of the two worst cases: every NQ a
+	 * channel with its TCs, or half as many channels with XDP TX rings too.
 	 */
-	old_rx = bd->rx_nr_rings;
-	rc = bnge_adjust_rings(bd, &bd->rx_nr_rings,
-			       &bd->tx_nr_rings,
-			       irqs_demand - aux_msix, min == 1);
+	xdp_rx = min_t(unsigned int, rx, res->nq / 2);
+	tx_plain = res->nq * max_tc;
+	tx_xdp = xdp_rx * (max_tc + BNGE_XDP_TX_PER_NAPI);
+	l2_tx = max(tx_plain, tx_xdp);
+	/* Leave TX rings and CQs for the MPC channels. */
+	tx = l2_tx + bnge_mpc_total_rings(bd);
+	res->tx = min_t(unsigned int, hw->max_tx_rings, tx);
+	cmpl = max(rx + tx_plain, xdp_rx + tx_xdp) + bnge_mpc_total_rings(bd);
+	res->cmpl = min_t(unsigned int, hw->max_cp_rings, cmpl);
+	res->stat = min_t(unsigned int, res->nq, hw->max_stat_ctxs);
+	res->vnic = hw->max_vnics;
+	res->rss_ctx = hw->max_rsscos_ctxs;
+}
+
+int bnge_reserve_resources(struct bnge_dev *bd)
+{
+	struct bnge_hw_rings res = {};
+	int rc;
+
+	bnge_build_max_res(bd, &res);
+	rc = bnge_hwrm_reserve_rings(bd, &res);
 	if (rc)
-		goto err_free_irqs;
+		return rc;
 
-	/* The indirection table may point at rings that were just removed */
-	if (bd->rx_nr_rings != old_rx)
-		bnge_set_dflt_rss_indir_tbl(bd, NULL);
+	/* The QCFG reply after FUNC_CFG is the grant for every resource,
+	 * VNICs and RSS contexts included, as in bnxt_en. The pool must not
+	 * claim more than was reserved.
+	 */
+	bnge_copy_reserved_rings(bd, &res);
+	if (!bnge_l2_min_ok(&res))
+		return -ENOMEM;
 
-	tx_cp = bnge_num_tx_to_cp(bd, bd->tx_nr_rings);
-	bd->nq_nr_rings = (min == 1) ?
-		max_t(u16, tx_cp, bd->rx_nr_rings) :
-		tx_cp + bd->rx_nr_rings;
+	/* Preserve L2's minimum and admit RoCE. RoCE's NQs stay in the full
+	 * pool and bnge_l2_nq_limit() holds them from L2.
+	 */
+	if (bnge_is_roce_en(bd)) {
+		if (bnge_roce_min_ok(bd, &res)) {
+			res.tx -= bnge_mpc_roce_rings();
+			res.cmpl -= bnge_mpc_roce_rings();
+			res.stat -= bd->aux_num_stat_ctxs;
+			bd->aux_num_msix = BNGE_MIN_ROCE_MSIX;
+			bd->roce_share_held = true;
+		} else {
+			bnge_roce_drop(bd);
+		}
+	}
 
-	/* Readjust tx_nr_rings_per_tc */
-	if (!bd->num_tc)
-		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
+	bd->l2_res_pool = res;
 
 	return 0;
-
-err_free_irqs:
-	dev_err(bd->dev, "Failed to allocate IRQs err = %d\n", rc);
-	bnge_free_irqs(bd);
-	return rc;
 }
 
-void bnge_free_irqs(struct bnge_dev *bd)
+/* Give rings that were held back from L2 to the pool again. */
+static void bnge_pool_return(struct bnge_dev *bd, u16 tx, u16 cmpl, u16 stat)
 {
-	pci_free_irq_vectors(bd->pdev);
-	kfree(bd->irq_tbl);
-	bd->irq_tbl = NULL;
+	struct bnge_hw_rings *pool = &bd->l2_res_pool;
+
+	pool->tx += tx;
+	pool->cmpl += cmpl;
+	pool->stat += stat;
 }
 
-static void _bnge_get_max_rings(struct bnge_dev *bd, u16 *max_rx,
-				u16 *max_tx, u16 *max_nq)
+/* Give RoCE's TX/CQ/statistics share back to L2 once RoCE is disabled.
+ *
+ * RoCE is enabled only while the device is probed, so nothing can ask for
+ * the share again before a new probe rebuilds the pool from the firmware
+ * grant. A runtime re-enable path would have to carve the share out again.
+ */
+static void bnge_release_roce_share(struct bnge_dev *bd)
 {
-	struct bnge_hw_resc *hw_resc = &bd->hw_resc;
-	u16 max_ring_grps = 0, max_cp;
-	int rc;
+	if (!bd->roce_share_held)
+		return;
+
+	/* The flag may already be clear, so count the rings as they were held. */
+	bnge_pool_return(bd, bnge_mpc_roce_rings(), bnge_mpc_roce_rings(),
+			 bd->aux_num_stat_ctxs);
+	bd->aux_num_msix = 0;
+	bd->aux_num_stat_ctxs = 0;
+	bd->roce_share_held = false;
+}
 
-	*max_tx = hw_resc->max_tx_rings;
-	*max_rx = hw_resc->max_rx_rings;
-	*max_nq = min_t(int, bnge_get_max_func_irqs(bd),
-			hw_resc->max_stat_ctxs);
-	max_ring_grps = hw_resc->max_hw_ring_grps;
-	if (bnge_is_agg_reqd(bd))
-		*max_rx >>= 1;
+/* Turn RoCE off and give its share back to L2. */
+void bnge_disable_roce(struct bnge_dev *bd)
+{
+	if (bd->netdev)
+		netdev_assert_locked(bd->netdev);
 
-	max_cp = bnge_get_max_func_cp_rings(bd);
+	bd->flags &= ~BNGE_EN_ROCE;
+	bnge_release_roce_share(bd);
+}
 
-	/* Leave one TX ring and one completion ring for RoCE MPC. */
-	if (bnge_is_roce_en(bd)) {
-		if (*max_tx <= 1 || max_cp <= 2) {
-			*max_rx = 0;
-			*max_tx = 0;
-			return;
-		}
-		(*max_tx)--;
-		max_cp--;
-	}
+static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
+{
+	const struct bnge_hw_rings *pool = &bd->l2_res_pool;
+	u16 rx_per = agg ? BNGE_POOL_RX_PER_CHAN : 1;
+	u16 tcs = max_t(u8, bd->num_tc, 1);
+	u16 xdp, nq_per, ch;
 
-	/* Fix RX and TX rings according to number of CPs available */
-	rc = bnge_fix_rings_count(max_rx, max_tx, max_cp, false);
-	if (rc) {
-		*max_rx = 0;
-		*max_tx = 0;
-	}
+	/* A shared channel with XDP also owns its XDP TX rings and their CQs. */
+	xdp = shared && rcu_access_pointer(bd->xdp_prog) ?
+	      BNGE_XDP_TX_PER_NAPI : 0;
+	/* The NAPI of a channel with XDP cannot also serve its regular TX
+	 * rings, so XDP takes a second NQ per channel.
+	 */
+	nq_per = shared ? 1 + !!xdp : 2;
+	ch = bnge_l2_nq_limit(bd) / nq_per;
+
+	ch = min_t(u16, ch, pool->rx / rx_per);
+	ch = min_t(u16, ch, pool->tx / (tcs + xdp));
+	ch = min_t(u16, ch, pool->cmpl / (tcs + 1 + xdp));
+	ch = min_t(u16, ch, pool->stat / nq_per);
+	ch = min_t(u16, ch, BNGE_MAX_RSS_TABLE_ENTRIES);
+	/* Each RSS context addresses one block of the indirection table, and the
+	 * default and the NTUPLE VNIC each need a full set of them.
+	 */
+	while (ch && bnge_cal_nr_rss_ctxs(ch) * BNGE_BASE_VNICS > pool->rss_ctx)
+		ch--;
 
-	*max_rx = min_t(int, *max_rx, max_ring_grps);
-	*max_rx = min_t(int, *max_rx, BNGE_MAX_RSS_TABLE_ENTRIES);
+	return ch;
 }
 
-static int bnge_get_max_rings(struct bnge_dev *bd, u16 *max_rx,
-			      u16 *max_tx, bool shared)
+/* Fewest usable vectors (K) that let L2 load, plus RoCE when it is enabled.
+ * With fewer than that RoCE cannot load, and with none the probe fails.
+ */
+static u16 bnge_min_vectors(struct bnge_dev *bd, bool with_roce)
 {
-	u16 rx, tx, nq;
+	u16 min = bd->flags & BNGE_EN_SHARED_CHNL ? 1 : 2;
 
-	_bnge_get_max_rings(bd, &rx, &tx, &nq);
-	*max_rx = rx;
-	*max_tx = tx;
-	if (!rx || !tx || !nq)
-		return -ENOMEM;
-
-	return bnge_fix_rings_count(max_rx, max_tx, nq, shared);
+	return with_roce ? min + BNGE_MIN_ROCE_MSIX : min;
 }
 
-static int bnge_get_dflt_rings(struct bnge_dev *bd, u16 *max_rx, u16 *max_tx,
-			       bool shared)
+int bnge_alloc_irqs(struct bnge_dev *bd)
 {
-	int rc;
+	u16 min = bnge_min_vectors(bd, bnge_is_roce_en(bd));
+	u16 num_entries;
+	int i, vectors;
 
-	rc = bnge_get_max_rings(bd, max_rx, max_tx, shared);
-	if (rc) {
-		dev_info(bd->dev, "Not enough rings available\n");
-		return rc;
+	/* Vectors are allocated once and kept until bnge_free_irqs(). */
+	if (bd->irq_tbl)
+		return 0;
+	vectors = pci_alloc_irq_vectors(bd->pdev, min, bd->l2_res_pool.nq,
+					PCI_IRQ_MSIX);
+	if ((vectors == -ENOSPC || vectors == -ERANGE) &&
+	    bnge_is_roce_en(bd)) {
+		/* Too few vectors for L2 plus RoCE. L2 needs fewer, so retry
+		 * without RoCE rather than failing the probe. Any other error
+		 * is returned to the caller.
+		 */
+		dev_warn(bd->dev, "Not enough MSI-X vectors for RoCE\n");
+		bd->flags &= ~BNGE_EN_ROCE;
+		min = bnge_min_vectors(bd, false);
+		vectors = pci_alloc_irq_vectors(bd->pdev, min,
+						bd->l2_res_pool.nq,
+						PCI_IRQ_MSIX);
 	}
+	if (vectors < 0)
+		return vectors;
 
-	if (bnge_is_roce_en(bd)) {
-		int max_cp, max_stat, max_irq;
-
-		/* Reserve minimum resources for RoCE */
-		max_cp = bnge_get_max_func_cp_rings(bd);
-		max_stat = bnge_get_max_func_stat_ctxs(bd);
-		max_irq = bnge_get_max_func_irqs(bd);
-		if (max_cp <= BNGE_MIN_ROCE_CP_RINGS ||
-		    max_irq <= BNGE_MIN_ROCE_CP_RINGS ||
-		    max_stat <= BNGE_MIN_ROCE_STAT_CTXS)
-			return 0;
-
-		max_cp -= BNGE_MIN_ROCE_CP_RINGS;
-		max_irq -= BNGE_MIN_ROCE_CP_RINGS;
-		max_stat -= BNGE_MIN_ROCE_STAT_CTXS;
-		max_cp = min_t(u16, max_cp, max_irq);
-		max_cp = min_t(u16, max_cp, max_stat);
-		rc = bnge_adjust_rings(bd, max_rx, max_tx, max_cp, shared);
-		if (rc)
-			rc = 0;
+	num_entries = vectors;
+	if (pci_msix_can_alloc_dyn(bd->pdev))
+		num_entries = bd->l2_res_pool.nq;
+	bd->irq_tbl = kvzalloc_objs(*bd->irq_tbl, num_entries);
+	if (!bd->irq_tbl) {
+		pci_free_irq_vectors(bd->pdev);
+		return -ENOMEM;
 	}
+	for (i = 0; i < vectors; i++)
+		bd->irq_tbl[i].vector = pci_irq_vector(bd->pdev, i);
+	bd->irqs_acquired = vectors;
 
-	return rc;
+	return 0;
 }
 
-/* In initial default shared ring setting, each shared ring must have a
- * RX/TX ring pair.
- */
-static void bnge_trim_dflt_sh_rings(struct bnge_dev *bd)
+void bnge_free_irqs(struct bnge_dev *bd)
 {
-	bd->nq_nr_rings = min_t(u16, bd->tx_nr_rings_per_tc, bd->rx_nr_rings);
-	bd->rx_nr_rings = bd->nq_nr_rings;
-	bd->tx_nr_rings_per_tc = bd->nq_nr_rings;
-	bd->tx_nr_rings = bd->tx_nr_rings_per_tc;
+	pci_free_irq_vectors(bd->pdev);
+	kvfree(bd->irq_tbl);
+	bd->irq_tbl = NULL;
+	bd->irqs_acquired = 0;
 }
 
-static int bnge_net_init_dflt_rings(struct bnge_dev *bd, bool sh)
+static int bnge_net_init_dflt_rings(struct bnge_dev *bd)
 {
-	u16 dflt_rings, max_rx_rings, max_tx_rings;
-	int rc;
+	bool shared = bd->flags & BNGE_EN_SHARED_CHNL;
+	u16 channels;
 
-	if (sh)
-		bd->flags |= BNGE_EN_SHARED_CHNL;
-
-	dflt_rings = netif_get_num_default_rss_queues();
-
-	rc = bnge_get_dflt_rings(bd, &max_rx_rings, &max_tx_rings, sh);
-	if (rc)
-		return rc;
-	bd->rx_nr_rings = min_t(u16, dflt_rings, max_rx_rings);
-	bd->tx_nr_rings_per_tc = min_t(u16, dflt_rings, max_tx_rings);
-	if (sh)
-		bnge_trim_dflt_sh_rings(bd);
-	else
-		bd->nq_nr_rings = bd->tx_nr_rings_per_tc + bd->rx_nr_rings;
-	bd->tx_nr_rings = bd->tx_nr_rings_per_tc;
-
-	rc = bnge_reserve_rings(bd);
-	if (rc && rc != -ENODEV)
-		dev_warn(bd->dev, "Unable to reserve tx rings\n");
-	bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
-	if (sh)
-		bnge_trim_dflt_sh_rings(bd);
-
-	/* Rings may have been reduced, re-reserve them again */
-	if (bnge_need_reserve_rings(bd)) {
-		rc = bnge_reserve_rings(bd);
-		if (rc && rc != -ENODEV)
-			dev_warn(bd->dev, "Fewer rings reservation failed\n");
-		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
-	}
-	if (rc) {
-		bd->tx_nr_rings = 0;
-		bd->rx_nr_rings = 0;
-	}
+	channels = min_t(u16, netif_get_num_default_rss_queues(),
+			 bnge_pool_channels(bd, shared, true));
+	if (!channels)
+		return -ENOMEM;
+	bd->rx_nr_rings = channels;
+	bd->tx_nr_rings_per_tc = channels;
+	/* XDP TX rings run on the channels' own NQs, so XDP needs shared
+	 * channels.
+	 */
+	bd->tx_nr_rings_xdp = shared && rcu_access_pointer(bd->xdp_prog) ?
+			      channels * BNGE_XDP_TX_PER_NAPI : 0;
+	bd->tx_nr_rings = channels * max_t(u8, bd->num_tc, 1) +
+			  bd->tx_nr_rings_xdp;
+	bd->nq_nr_rings = shared ? channels * (1 + !!bd->tx_nr_rings_xdp) :
+				   channels * 2;
 
-	return rc;
+	return 0;
 }
 
 static int bnge_alloc_rss_indir_tbl(struct bnge_dev *bd)
@@ -681,37 +422,38 @@ static int bnge_alloc_rss_indir_tbl(struct bnge_dev *bd)
 	return 0;
 }
 
-/* Check and reserve hardware resources for a new RSS context */
-bool bnge_rss_ctx_capable(struct bnge_dev *bd)
+/* VNICs in use: the default and the NTUPLE VNIC, plus one per RSS context. */
+static u16 bnge_total_vnics(struct bnge_dev *bd)
 {
-	struct bnge_hw_rings hwr = {};
-	int max_vnics, max_rss_ctxs;
+	u16 vnics = BNGE_BASE_VNICS;
 
-	hwr.grp = bd->rx_nr_rings;
-	hwr.vnic = bnge_get_total_vnics(bd) + 1;
-	/* The RSS context count scales with hwr.vnic, set it first */
-	hwr.rss_ctx = bnge_get_total_rss_ctxs(bd, &hwr);
-	max_vnics = bnge_get_max_func_vnics(bd);
-	max_rss_ctxs = bnge_get_max_func_rss_ctxs(bd);
+	if (bd->netdev) {
+		struct bnge_net *bn = netdev_priv(bd->netdev);
 
-	if (hwr.vnic > max_vnics || hwr.rss_ctx > max_rss_ctxs) {
+		vnics += bn->num_rss_ctx;
+	}
+
+	return vnics;
+}
+
+/* Check that the pool can hold one more RSS context. Every VNIC needs a full
+ * set of RSS contexts for the ring groups. The pool was reserved at probe, so
+ * nothing is reserved from the firmware here.
+ */
+bool bnge_rss_ctx_capable(struct bnge_dev *bd)
+{
+	const struct bnge_hw_rings *pool = &bd->l2_res_pool;
+	u16 vnics = bnge_total_vnics(bd) + 1;
+
+	if (vnics > pool->vnic ||
+	    bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) * vnics > pool->rss_ctx) {
 		if (bd->rx_nr_rings > 1)
 			dev_warn(bd->dev,
 				 "Not enough resources to support RSS context\n");
 		return false;
 	}
 
-	if (hwr.vnic <= bd->hw_resc.resv_vnics &&
-	    hwr.rss_ctx <= bd->hw_resc.resv_rsscos_ctxs)
-		return true;
-
-	bnge_hwrm_reserve_rings(bd, &hwr);
-	if (hwr.vnic <= bd->hw_resc.resv_vnics &&
-	    hwr.rss_ctx <= bd->hw_resc.resv_rsscos_ctxs)
-		return true;
-
-	dev_warn(bd->dev, "Unable to reserve resources to support RSS context\n");
-	return false;
+	return true;
 }
 
 int bnge_net_init_dflt_config(struct bnge_dev *bd)
@@ -722,7 +464,7 @@ int bnge_net_init_dflt_config(struct bnge_dev *bd)
 	if (rc)
 		return rc;
 
-	rc = bnge_net_init_dflt_rings(bd, true);
+	rc = bnge_net_init_dflt_rings(bd);
 	if (rc)
 		goto err_free_tbl;
 
@@ -745,6 +487,5 @@ void bnge_net_uninit_dflt_config(struct bnge_dev *bd)
 
 void bnge_aux_init_dflt_config(struct bnge_dev *bd)
 {
-	bd->aux_num_msix = bnge_aux_get_dflt_msix(bd);
 	bd->aux_num_stat_ctxs = bnge_get_dflt_aux_stat_ctxs(bd);
 }
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index be9e753babc8..440be416059c 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -23,8 +23,6 @@ struct bnge_hw_resc {
 	u16	max_rx_rings;
 	u16	resv_rx_rings;
 	u16	min_hw_ring_grps;
-	u16	max_hw_ring_grps;
-	u16	resv_hw_ring_grps;
 	u16	min_l2_ctxs;
 	u16	max_l2_ctxs;
 	u16	min_vnics;
@@ -45,7 +43,6 @@ struct bnge_hw_resc {
 struct bnge_hw_rings {
 	u16 tx;
 	u16 rx;
-	u16 grp;
 	u16 nq;
 	u16 cmpl;
 	u16 stat;
@@ -71,8 +68,6 @@ struct bnge_irq {
 	struct irq_affinity_notify affinity_notify;
 };
 
-int bnge_reserve_rings(struct bnge_dev *bd);
-int bnge_fix_rings_count(u16 *rx, u16 *tx, u16 max, bool shared);
 int bnge_alloc_irqs(struct bnge_dev *bd);
 void bnge_free_irqs(struct bnge_dev *bd);
 int bnge_net_init_dflt_config(struct bnge_dev *bd);
@@ -83,6 +78,11 @@ int bnge_cal_nr_rss_ctxs(u16 rx_rings);
 bool bnge_aux_has_enough_resources(struct bnge_dev *bd);
 bool bnge_rss_ctx_capable(struct bnge_dev *bd);
 
+int bnge_reserve_nq(struct bnge_dev *bd);
+int bnge_reserve_resources(struct bnge_dev *bd);
+void bnge_disable_roce(struct bnge_dev *bd);
+int bnge_aux_alloc_msix(struct bnge_dev *bd);
+
 static inline u32
 bnge_adjust_pow_two(u32 total_ent, u16 ent_per_blk)
 {
@@ -94,8 +94,26 @@ bnge_adjust_pow_two(u32 total_ent, u16 ent_per_blk)
 	return roundup_pow_of_two(blks + 1);
 }
 
-#define BNGE_MAX_ROCE_MSIX		64
-#define BNGE_MIN_ROCE_CP_RINGS		2
 #define BNGE_MIN_ROCE_STAT_CTXS		1
 
+/* The pool always holds the AGG ring, so every RX ring counts twice. */
+#define BNGE_POOL_RX_PER_CHAN		2
+/* TX rings, each with its own CQ, that a channel gets while XDP is attached. */
+#define BNGE_XDP_TX_PER_NAPI		2
+
+/* What L2 needs from the grant to run at all: one channel (an RX ring with
+ * its AGG ring, and a CQ each for RX and TX), one statistics context, two
+ * VNICs and the RSS contexts that each of them needs for one channel. XDP is
+ * not needed to run: its rings are reserved when the grant has them, but they
+ * are not part of this minimum.
+ */
+#define BNGE_MIN_L2_NQS		1
+#define BNGE_MIN_L2_TX_RINGS	1
+#define BNGE_MIN_L2_CMPL_RINGS	2	/* RX, TX */
+#define BNGE_MIN_L2_STAT_CTXS	1
+#define BNGE_MIN_L2_VNICS	BNGE_BASE_VNICS
+
+/* One TX ring and one CQ for the RoCE driver's mid-path channel (MPC). */
+#define BNGE_ROCE_MPC_RINGS	1
+
 #endif /* _BNGE_RESC_H_ */
-- 
2.52.0

