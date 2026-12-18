Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573202;
	b=tutyvYGZHZlQMTeUjPDQpo3qUnnt0rgdw6yeRM3XUf1tr9+loM6cwGQa9kxDepgNokXI
	 DRxTQPjVHoeC+e7wtkdsOI7slwfq3rDXjqtE4mAPYr3MxLb3kd5OZQFDkv2yWc8sWa4En
	 AWh+g2GvLalPCt7xEhsVrjvOWHeq2Mtnpv+lG22cP90VVv/9v7JP+/GxGT2Ega0FCAlH9
	 EWODdUYs1qhUNfiXxbrxn438oFXhv+fMwh2wmq93whv4SeIVR2p+eVG6qdNxxq+H6MDOj
	 WtDLK6itLq9gRQK+J30Puj87XB0TvO8/4br0xpLtF7Hp1agz1f/sqJQb9ZHM36JV4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573202;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=moTUWXJ/aMoitMB5wH6VlVnu1QFjryz7Yuc/OTxd8iQ=;
	b=a7AU00V3Lj4XSC7fiNC9/Y/AQdRQ0d0ezSV1CrynFs9ln9fE4DFiQ/Jh69NOr9I5YGZk
	 +hlwNC8/isAF3yU8h0VMBANNnv+GlfAvvG4nQvPEKAniS94UL4I7sopeP72eLwrDeYINz
	 BbNN/GM4ErWC8bhRcPwxfMrEjt19PTey8/FJ5Nh/Th3ikf0DiNXSBgkPnzdY3L3X7o5lM
	 g/Utkb4GZs6AgFxF9ZgmwnuY6ybIPfB6hZ60dvpJIwTxoIBUr6MAwTyKeQqQOk97Mkkyg
	 ZVoShNxYI9+ttn9bCnrIjzuzvCLGzIUhGXJcyD8rGOaLwXdzAJ0PGQbRunlXhYpxcgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=coN5U7hA;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53333606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53333606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=coN5U7hA
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3282db206d3so3964434eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:53:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573200; x=1798178000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=moTUWXJ/aMoitMB5wH6VlVnu1QFjryz7Yuc/OTxd8iQ=;
        b=VJ3EcFKGCj9W1Bny7iIU5RoNAv4HxZMErGH7gp4GPAziGKr2HoaE+77FTg9Ev5IfOM
         2+wJiOzeBPmpxvRpdBV6DhE0VKS88pRabuHMV1SiPcG+RXp5Eo1+4bxfN+fERSH/ov0x
         cO08aesRPpKjpveq8fzOFvQXY7h8AGz8cY1LdFnVxxM+cyF94ucsLML4AC0A+crarGZQ
         siTOQAD9LI36TFmlvb1O5gjCf3GH4HyoMb2bBgd75dcFPsdBcVmrLJulFVYdHGMv++db
         9Wcssfu+PhxzEZUH2n2rIWSbbFCUrnxJp8VJB6L2yJuMUcAcwB/jJMsvsUuHd79EdhnS
         sWyQ==
X-Forwarded-Encrypted: i=1; AL+hErH8Y0u4MWIikP9137vGZw1VHPPT1Ag7hf4frlDwglL9vHBuQfUJ7GMe9Pafrc98LqDAAsr4XN43KCX0CsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7oqFL3YXPGOJUdbHBkxQPei72ueHI23LllejYihX+SNKcXT1+
	rVsHknaZW9ngblYkisSG+19/E5mFZpizTYwFYqiZvLZ25fyoBeED5MBCai1cxcRhDnG+ynD+XmL
	WgNs3sLecwRlCd+bA/HEmqeOWbkh/KCm0h2vAsSaSo57BWSsf2iL7IXqHPaFqQ164dcPQg56ZGF
	W+71jKtbGK9gco6GaZ5jfSpjdGnYkp0NcNqV5wVgbtDzwbKIYMhrGd18JcJDXT+qPBszZ9LV9dB
	L1/H6poAKItXn86ug==
X-Gm-Gg: AZFdTZdzIEejJLiLAQCxs8UUZfJikQcNLa3DumGfO35r90SyGa9FXBcELQ9gS4UA8oL
	WVyTVvN9jKLM+oJOid/EAVMb38g6st/htgIfXcIQqiCwB7GuVuM195ioPewuVqqv0/N7IBycRXb
	9p/U6cAVyl7ufWZ38QKLolqrRjs0bEviOjRL7CpPjIU/MbtYszw+5PGQKGUjMvQwc9OULk+uIkH
	Rn9ez46P5r2iBiDc7ScOzhsJHhBcwOMwc4Cov7EbqotRtcab28C3l+w2mNoweK/VE+5Sypd8HbD
	fOAebl7gbDrFCD+NNYN7VNZy/xlemaKXmVMKH2HoTKU+AUc/PaWAqXr+jQO8MrL8kHmsYQ+vouj
	0bfTVFSQNL2eGC229FSjg9Bz4sOIBPNbkWuhVJktScoHPT73dg/i0tbOFqlNkc9MsbWs6xY2jtW
	57yxD3N6TWP+lZC3Qq5l75GTSObk0d0UDKROssVh4aNpH/
X-Received: by 2002:a05:693c:88c9:20b0:387:464a:9778 with SMTP id 5a478bee46e88-38a725c89f3mr3985141eec.13.1797573200272;
        Thu, 17 Dec 2026 21:53:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5f18sm1114454eec.7.2026.12.17.21.53.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:53:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f51aeea895so22246515ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573198; x=1798177998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=moTUWXJ/aMoitMB5wH6VlVnu1QFjryz7Yuc/OTxd8iQ=;
        b=coN5U7hAUepCTERT/0q86yiV4+DhwIszuF4Z6PmzOxN1nCDU+3IhIU0AQLC5BS+d+j
         5rmrpnFWKe9qLECkfBB4gGrK9evwtAO+quByJtq6cNn7eP+la/3LRm2Fb3YHsxZDGAGC
         SOgUd+FVh1MredUZrqyQ9QmzFC5eSrltevQqs=
X-Forwarded-Encrypted: i=1; AL+hErElSyZhqdjU41cgQ8luMrR8tziPjuG4Zp5gVNjfk6uq8vOYmHMkILx8PD4oYD/hgi3wwMdBWdJceDt+ehk=@vger.kernel.org
X-Received: by 2002:a17:903:22ce:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f548899459mr39816865ad.3.1797573197947;
        Thu, 17 Dec 2026 21:53:17 -0800 (PST)
X-Received: by 2002:a17:903:22ce:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f548899459mr39816585ad.3.1797573197298;
        Thu, 17 Dec 2026 21:53:17 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:16 -0800 (PST)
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
Subject: [PATCH net-next v2 8/8] bnge: add ethtool set_channels/get_channels support
Date: Fri, 18 Dec 2026 11:22:25 +0530
Message-ID: <20261218055227.1230321-9-vikas.gupta@broadcom.com>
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

Add the get_channels and set_channels ethtool ops so that the number of
RX, TX and combined channels can be queried and changed.

The NQ structures, NQ0, the IRQ table and the IRQ slots never change
with the channel count. A new count only changes how many NQs are in
use, the memory of the layout and which data IRQs the open requests.

While the interface is up, a change first builds all memory of the new
layout with bnge_dev_mem_build(), next to the running one: the ring
map, the descriptor rings, the page pools and the RX buffers.
bnge_calc_ring_layout() gives the ring counts of the new layout without
committing them. If the build fails, nothing has changed: the layout,
the RSS table, the RSS contexts and the user rules stay as they were,
and traffic keeps flowing. Only then is the old datapath closed, the
new counts committed with bnge_set_channel_count() and the prebuilt
memory brought up. Both layouts are held in memory for that moment.
While the interface is down, a change only commits the counts, and the
next open builds the memory.

The limits come from the resource pool and from what RoCE holds at that
moment. bnge_check_channels() checks a request against the pool rings
and against bnge_l2_nq_limit(), so a request that does not fit is
refused and nothing changes. The VNICs of the user's RSS contexts count
against the pool's RSS contexts, as when a context is created. Whoever
takes the netdev instance lock first keeps the free vectors: RoCE
registration claims the slots below the lowest slot L2 uses, and a
channel change cannot grow into slots RoCE holds until it unregisters.

Combined channels and separate RX and TX channels are both supported.
The size of the RSS tables follows the RX count in blocks of 64 entries.
The ethtool core checks the existing indirection tables before calling
set_channels. This includes default tables of additional RSS contexts
and the main table when it has been configured by the user. If an entry
references an RX queue that would be removed, the user must first update
or remove the context or reset the main table as appropriate. BNGE also
refuses a table size change while any user-configured indirection table
exists. For an accepted layout, rebuild the default tables to match the
new RX count and preserve user-configured tables.

In separate mode, ethtool -l reports an RX/TX pair that fits the shared
NQ budget. Growing the two limits together avoids advertising independent
maxima whose combination would overcommit the budget. RoCE registration
can lower the reported limits while keeping the current L2 layout. The
ethtool core carries omitted counts forward and checks them against the
new maxima before calling the driver. If the current RX count exceeds
the reported maximum, a TX-only update fails until RX is also supplied
within the reported limit. For example, if the active layout is RX 5
and TX 3 and the reported limits fall to RX 4 and TX 4, use
'ethtool -L eth0 rx 4 tx 2' to lower TX. The same rule applies to TX if
its current count exceeds the reported maximum.

The RX rings a channel needs follow the aggregation ring requirement.
bnge_max_channels() and bnge_check_channels() count one RX ring per
channel while jumbo frames and TPA are off, and two otherwise.

With separate channels the TX statistics of ethtool -S are named txq0,
txq1 and so on by TX queue, not by the number of the NQ that serves
them.

If bringing up the new layout fails after the old one is closed, for
example on a firmware error or a failed allocation, restore the old
counts and reopen with newly built memory. If that fails too, close the
interface. bnge_close() skips the datapath teardown when the datapath
is already down. Nothing the user set is dropped, so the restore only
has to bring the tables back to the old size.

Split the firmware handshake out of bnge_open_core(), so that a channel
change can reopen the datapath without sending FUNC_DRV_IF_CHANGE.
__bnge_open_core() takes the memory the caller built, or builds it
itself when given none.

The ethtool core must hold RTNL for the op, because the reopen calls
netif_set_real_num_queues().

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |  79 ++++++-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 135 +++++++++--
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   2 +
 .../net/ethernet/broadcom/bnge/bnge_resc.c    | 219 +++++++++++++++---
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |  10 +
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  52 +----
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   1 -
 7 files changed, 396 insertions(+), 102 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index a3067488b878..e4c23b8d193f 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -334,12 +334,17 @@ static bool is_rx_ring(struct bnge_dev *bd, u16 ring_num)
 	return ring_num < bd->rx_nr_rings;
 }
 
-static bool is_tx_ring(struct bnge_dev *bd, u16 ring_num)
+/* First NQ that serves a TX ring: the TX rings follow the RX rings when the
+ * channels are separate.
+ */
+static u16 bnge_tx_nq_base(struct bnge_dev *bd)
 {
-	u16 tx_base = 0;
+	return (bd->flags & BNGE_EN_SHARED_CHNL) ? 0 : bd->rx_nr_rings;
+}
 
-	if (!(bd->flags & BNGE_EN_SHARED_CHNL))
-		tx_base = bd->rx_nr_rings;
+static bool is_tx_ring(struct bnge_dev *bd, u16 ring_num)
+{
+	u16 tx_base = bnge_tx_nq_base(bd);
 
 	return ring_num >= tx_base && ring_num < (tx_base + bd->tx_nr_rings_per_tc);
 }
@@ -451,9 +456,11 @@ static void bnge_get_strings(struct net_device *dev, u32 stringset, u8 *buf)
 	struct bnge_dev *bd = bn->bd;
 	u32 i, j, num_str;
 	const char *str;
+	u16 tx_base;
 
 	switch (stringset) {
 	case ETH_SS_STATS:
+		tx_base = bnge_tx_nq_base(bd);
 		for (i = 0; i < bd->nq_nr_rings; i++) {
 			if (is_rx_ring(bd, i))
 				for (j = 0; j < NUM_RING_Q_HW_STATS; j++) {
@@ -464,8 +471,8 @@ static void bnge_get_strings(struct net_device *dev, u32 stringset, u8 *buf)
 			if (is_tx_ring(bd, i))
 				for (j = 0; j < NUM_RING_Q_HW_STATS; j++) {
 					str = bnge_ring_q_stats_str[j];
-					ethtool_sprintf(&buf, "txq%d_%s", i,
-							str);
+					ethtool_sprintf(&buf, "txq%d_%s",
+							i - tx_base, str);
 				}
 			num_str = bnge_get_num_tpa_ring_stats(bd);
 			if (!num_str || !is_rx_ring(bd, i))
@@ -2041,8 +2048,66 @@ static void bnge_get_regs(struct net_device *dev, struct ethtool_regs *regs,
 	}
 }
 
+static void bnge_get_channels(struct net_device *dev,
+			      struct ethtool_channels *channel)
+{
+	struct bnge_net *bn = netdev_priv(dev);
+	struct bnge_dev *bd = bn->bd;
+	u16 max_rx, max_tx;
+
+	channel->max_combined = bnge_max_channels(bd, true);
+
+	/* RX and TX channels share the NQs, so report a pair that can be set
+	 * together, not two values that each need the other side at 1.
+	 */
+	bnge_max_separate_channels(bd, &max_rx, &max_tx);
+	channel->max_rx = max_rx;
+	channel->max_tx = max_tx;
+	channel->max_other = 0;
+
+	if (bd->flags & BNGE_EN_SHARED_CHNL) {
+		channel->combined_count = bd->rx_nr_rings;
+	} else {
+		channel->rx_count = bd->rx_nr_rings;
+		channel->tx_count = bd->tx_nr_rings_per_tc;
+	}
+}
+
+static int bnge_set_channels(struct net_device *dev,
+			     struct ethtool_channels *channel)
+{
+	struct bnge_net *bn = netdev_priv(dev);
+	bool sh = !!channel->combined_count;
+	u32 rx, tx;
+	int rc;
+
+	if (channel->other_count)
+		return -EINVAL;
+
+	if (sh && (channel->rx_count || channel->tx_count))
+		return -EINVAL;
+
+	if (!sh && (!channel->rx_count || !channel->tx_count))
+		return -EINVAL;
+
+	rx = sh ? channel->combined_count : channel->rx_count;
+	tx = sh ? channel->combined_count : channel->tx_count;
+	if (rx > U16_MAX || tx > U16_MAX)
+		return -EINVAL;
+
+	rc = bnge_change_channels(bn, rx, tx, sh);
+	if (rc == -ENOSPC)
+		netdev_warn(dev, "Not enough resources for the channels\n");
+
+	return rc;
+}
+
 static const struct ethtool_ops bnge_ethtool_ops = {
 	.cap_link_lanes_supported	= 1,
+	/* A channel change calls netif_set_real_num_queues() when it reopens
+	 * the device, which needs RTNL; the instance lock alone is not enough.
+	 */
+	.op_needs_rtnl		= ETHTOOL_OP_NEEDS_RTNL_SCHANNELS,
 	.get_link_ksettings	= bnge_get_link_ksettings,
 	.set_link_ksettings	= bnge_set_link_ksettings,
 	.get_drvinfo		= bnge_get_drvinfo,
@@ -2077,6 +2142,8 @@ static const struct ethtool_ops bnge_ethtool_ops = {
 	.set_rxnfc		= bnge_set_rxnfc,
 	.get_regs_len		= bnge_get_regs_len,
 	.get_regs		= bnge_get_regs,
+	.get_channels		= bnge_get_channels,
+	.set_channels		= bnge_set_channels,
 };
 
 void bnge_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index d7ffa31b9457..56ca8c0f06d6 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -3269,10 +3269,42 @@ static int bnge_open_hw(struct bnge_net *bn)
 	return rc;
 }
 
+/* Bring up the datapath of the committed layout. @dm is memory that the
+ * caller already built for that layout, or NULL to build it here. Either way
+ * @dm is consumed. The firmware handshake is done by the caller.
+ */
+static int __bnge_open_core(struct bnge_net *bn, struct bnge_dev_mem *dm)
+{
+	struct bnge_dev_mem local = {};
+	int rc;
+
+	if (!dm) {
+		dm = &local;
+		bnge_get_ring_layout(bn->bd, &dm->lay);
+		rc = bnge_dev_mem_build(bn, dm);
+		if (rc) {
+			netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n",
+				   rc);
+			return rc;
+		}
+	}
+
+	bnge_nq0_suspend(bn);
+	bnge_dev_mem_publish(bn, dm);
+
+	rc = bnge_open_hw(bn);
+	if (!rc)
+		return 0;
+
+	bnge_dev_mem_unpublish(bn, &local);
+	bnge_dev_mem_free(bn, &local);
+	bnge_nq0_resume(bn);
+	return rc;
+}
+
 static int bnge_open_core(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
-	struct bnge_dev_mem dm = {};
 	int rc;
 
 	netif_carrier_off(bn->netdev);
@@ -3283,25 +3315,10 @@ static int bnge_open_core(struct bnge_net *bn)
 		return rc;
 	}
 
-	bnge_get_ring_layout(bd, &dm.lay);
-	rc = bnge_dev_mem_build(bn, &dm);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
-		goto err_if_change;
-	}
-
-	bnge_nq0_suspend(bn);
-	bnge_dev_mem_publish(bn, &dm);
-
-	rc = bnge_open_hw(bn);
-	if (!rc)
-		return 0;
+	rc = __bnge_open_core(bn, NULL);
+	if (rc)
+		bnge_hwrm_if_change(bd, false);
 
-	bnge_dev_mem_unpublish(bn, &dm);
-	bnge_dev_mem_free(bn, &dm);
-	bnge_nq0_resume(bn);
-err_if_change:
-	bnge_hwrm_if_change(bd, false);
 	return rc;
 }
 
@@ -3573,7 +3590,11 @@ static int bnge_close(struct net_device *dev)
 {
 	struct bnge_net *bn = netdev_priv(dev);
 
-	bnge_close_core(bn);
+	/* A channel change that could not restore its old layout leaves the
+	 * datapath down while the device is still up for the stack.
+	 */
+	if (test_bit(BNGE_STATE_OPEN, &bn->bd->state))
+		bnge_close_core(bn);
 	bnge_hwrm_shutdown_link(bn->bd);
 	bnge_hwrm_if_change(bn->bd, false);
 
@@ -3585,6 +3606,80 @@ static int bnge_close(struct net_device *dev)
 	return 0;
 }
 
+/* Move to a new channel layout. The NQ structures, NQ0, the IRQ table and the
+ * slots stay as they are. While the interface is up, all memory of the new
+ * layout is built first, while the old layout keeps carrying traffic, so that
+ * an allocation failure leaves the device as it was: same layout, same RSS
+ * table and contexts, same rules. Only then is the old datapath closed and the
+ * new one brought up. If that fails, the old counts come back and the RSS
+ * tables follow them again. A request whose RSS tables cannot follow the new
+ * size is refused first, with nothing changed. Called with the netdev instance
+ * lock and RTNL held.
+ */
+int bnge_change_channels(struct bnge_net *bn, u16 rx, u16 tx_per_tc,
+			 bool shared)
+{
+	bool old_shared = !!(bn->bd->flags & BNGE_EN_SHARED_CHNL);
+	bool running = netif_running(bn->netdev);
+	u16 old_tx = bn->bd->tx_nr_rings_per_tc;
+	u16 old_rx = bn->bd->rx_nr_rings;
+	struct bnge_dev *bd = bn->bd;
+	struct bnge_dev_mem *dm;
+	int rc;
+
+	rc = bnge_check_channels(bd, rx, tx_per_tc, shared);
+	if (rc)
+		return rc;
+
+	if (rx == old_rx && tx_per_tc == old_tx && shared == old_shared)
+		return 0;
+
+	rc = bnge_check_rss_resize(bd, rx);
+	if (rc)
+		return rc;
+
+	if (!running) {
+		/* No layout memory exists while the interface is down. */
+		bnge_set_channel_count(bd, rx, tx_per_tc, shared);
+		return 0;
+	}
+
+	dm = kzalloc_obj(*dm);
+	if (!dm)
+		return -ENOMEM;
+
+	bnge_calc_ring_layout(bd, rx, tx_per_tc, shared, &dm->lay);
+	rc = bnge_dev_mem_build(bn, dm);
+	if (rc) {
+		kfree(dm);
+		netdev_warn(bn->netdev,
+			    "Cannot build %u channels, rc: %d, layout unchanged\n",
+			    rx, rc);
+		return rc;
+	}
+
+	bnge_close_core(bn);
+	bnge_set_channel_count(bd, rx, tx_per_tc, shared);
+	rc = __bnge_open_core(bn, dm);
+	kfree(dm);
+	if (!rc)
+		return 0;
+
+	/* Bringing up the new layout failed after the old one was closed, for
+	 * example on a firmware error or a failed allocation. Bring the old
+	 * layout back.
+	 */
+	netdev_err(bn->netdev, "Channel change failed rc: %d, restoring %u\n",
+		   rc, old_rx);
+	bnge_set_channel_count(bd, old_rx, old_tx, old_shared);
+	if (__bnge_open_core(bn, NULL)) {
+		netdev_err(bn->netdev, "Old layout not restored, closing\n");
+		netif_close(bn->netdev);
+	}
+
+	return rc;
+}
+
 static void bnge_get_queue_stats_rx(struct net_device *dev, int i,
 				    struct netdev_queue_stats_rx *stats)
 {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
index 470502502ed6..52112437a422 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -464,6 +464,8 @@ struct bnge_net {
 int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs);
 void bnge_netdev_free(struct bnge_dev *bd);
 void bnge_set_ring_params(struct bnge_dev *bd);
+int bnge_change_channels(struct bnge_net *bn, u16 rx, u16 tx_per_tc,
+			 bool shared);
 
 #if (BNGE_PAGE_SHIFT == 16)
 #define MAX_RX_PAGES_AGG_ENA	1
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index d2e866863123..974148ab030d 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -304,6 +304,20 @@ void bnge_disable_roce(struct bnge_dev *bd)
 	bnge_release_roce_share(bd);
 }
 
+/* VNICs in use: the default and the NTUPLE VNIC, plus one per RSS context. */
+static u16 bnge_total_vnics(struct bnge_dev *bd)
+{
+	u16 vnics = BNGE_BASE_VNICS;
+
+	if (bd->netdev) {
+		struct bnge_net *bn = netdev_priv(bd->netdev);
+
+		vnics += bn->num_rss_ctx;
+	}
+
+	return vnics;
+}
+
 static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
 {
 	const struct bnge_hw_rings *pool = &bd->l2_res_pool;
@@ -325,15 +339,108 @@ static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
 	ch = min_t(u16, ch, pool->cmpl / (tcs + 1 + xdp));
 	ch = min_t(u16, ch, pool->stat / nq_per);
 	ch = min_t(u16, ch, BNGE_MAX_RSS_TABLE_ENTRIES);
-	/* Each RSS context addresses one block of the indirection table, and the
-	 * default and the NTUPLE VNIC each need a full set of them.
+	/* Each RSS context addresses one block of the indirection table, and
+	 * every VNIC needs a full set of them: the default, the NTUPLE and
+	 * those of the user's RSS contexts.
 	 */
-	while (ch && bnge_cal_nr_rss_ctxs(ch) * BNGE_BASE_VNICS > pool->rss_ctx)
+	while (ch && bnge_cal_nr_rss_ctxs(ch) * bnge_total_vnics(bd) >
+	       pool->rss_ctx)
 		ch--;
 
 	return ch;
 }
 
+/* Largest combined or separate channel count the pool and RoCE's current
+ * hold allow. A channel needs an aggregation ring behind its RX ring only
+ * while the device runs with jumbo frames or TPA, so the RX ring count per
+ * channel follows that state, like in bnge_check_channels().
+ */
+u16 bnge_max_channels(struct bnge_dev *bd, bool shared)
+{
+	return bnge_pool_channels(bd, shared, bnge_is_agg_reqd(bd));
+}
+
+/* Check @rx RX rings and @tx_per_tc TX rings per TC against the pool and the
+ * vectors RoCE leaves to L2. Shared channels run one RX and one TX ring on
+ * each NQ.
+ */
+int bnge_check_channels(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			bool shared)
+{
+	u16 rx_per = bnge_is_agg_reqd(bd) ? BNGE_POOL_RX_PER_CHAN : 1;
+	const struct bnge_hw_rings *pool = &bd->l2_res_pool;
+	u16 tcs = max_t(u8, bd->num_tc, 1);
+	unsigned int xdp_tx, tx, cmpl, nq;
+
+	if (!rx || !tx_per_tc || rx > BNGE_MAX_RSS_TABLE_ENTRIES ||
+	    (shared && rx != tx_per_tc))
+		return -EINVAL;
+
+	xdp_tx = shared && rcu_access_pointer(bd->xdp_prog) ?
+		 rx * BNGE_XDP_TX_PER_NAPI : 0;
+	tx = tx_per_tc * tcs + xdp_tx;
+	cmpl = rx + tx;
+	nq = shared ? rx * (1 + !!xdp_tx) : rx + tx_per_tc;
+
+	if (rx * rx_per > pool->rx || tx > pool->tx ||
+	    cmpl > pool->cmpl || nq > pool->stat ||
+	    nq > bnge_l2_nq_limit(bd) ||
+	    bnge_cal_nr_rss_ctxs(rx) * bnge_total_vnics(bd) > pool->rss_ctx)
+		return -ENOSPC;
+
+	return 0;
+}
+
+/* Find a pair of separate RX and TX limits that fit the shared pool
+ * together. Start with one of each and grow RX, then TX, while the
+ * pool has room. RoCE can take spare vectors and lower these limits
+ * below one of the current counts without changing the active layout.
+ */
+void bnge_max_separate_channels(struct bnge_dev *bd, u16 *max_rx, u16 *max_tx)
+{
+	u16 rx = 1, tx = 1;
+	bool grew;
+
+	*max_rx = 0;
+	*max_tx = 0;
+	if (bnge_check_channels(bd, rx, tx, false))
+		return;
+
+	do {
+		grew = false;
+		if (!bnge_check_channels(bd, rx + 1, tx, false)) {
+			rx++;
+			grew = true;
+		}
+		if (!bnge_check_channels(bd, rx, tx + 1, false)) {
+			tx++;
+			grew = true;
+		}
+	} while (grew);
+
+	*max_rx = rx;
+	*max_tx = tx;
+}
+
+/* Ring counts of a layout with @rx RX rings and @tx_per_tc TX rings per TC,
+ * without committing them. XDP needs shared channels. Each of them takes a
+ * second NQ for its XDP TX rings.
+ */
+void bnge_calc_ring_layout(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			   bool shared, struct bnge_ring_layout *lay)
+{
+	u16 tcs = max_t(u8, bd->num_tc, 1);
+
+	lay->rx_nr_rings = rx;
+	lay->tx_nr_rings_per_tc = tx_per_tc;
+	lay->tx_nr_rings_xdp = shared && rcu_access_pointer(bd->xdp_prog) ?
+			       rx * BNGE_XDP_TX_PER_NAPI : 0;
+	lay->tx_nr_rings = tx_per_tc * tcs + lay->tx_nr_rings_xdp;
+	lay->nq_nr_rings = shared ? rx * (1 + !!lay->tx_nr_rings_xdp) :
+				    rx + tx_per_tc;
+	lay->shared = shared;
+}
+
 /* The counts of the layout in use. */
 void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay)
 {
@@ -345,6 +452,82 @@ void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay)
 	lay->shared = !!(bd->flags & BNGE_EN_SHARED_CHNL);
 }
 
+/* Check that the RSS tables can follow a change to @rx RX rings. Their size
+ * changes in blocks of BNGE_RSS_TABLE_ENTRIES entries. A table that the user
+ * set, the default one or that of an RSS context, is not changed behind the
+ * user's back: the user resets it first. Nothing is changed here, so a
+ * refused request leaves the device as it was.
+ */
+int bnge_check_rss_resize(struct bnge_dev *bd, u16 rx)
+{
+	u32 new_size = bnge_cal_nr_rss_ctxs(rx) * BNGE_RSS_TABLE_ENTRIES;
+	u32 old_size = bnge_get_rxfh_indir_size(bd);
+	struct ethtool_rxfh_context *ctx;
+	unsigned long context;
+	bool user_ctx = false;
+
+	if (!bd->netdev || old_size == new_size)
+		return 0;
+
+	if (netif_is_rxfh_configured(bd->netdev)) {
+		netdev_warn(bd->netdev,
+			    "RSS table size change required, RSS table entries must be default to proceed\n");
+		return -EINVAL;
+	}
+
+	mutex_lock(&bd->netdev->ethtool->rss_lock);
+	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
+		if (ctx->indir_user_size) {
+			user_ctx = true;
+			break;
+		}
+	}
+	mutex_unlock(&bd->netdev->ethtool->rss_lock);
+
+	if (user_ctx) {
+		netdev_warn(bd->netdev,
+			    "RSS table size change required, entries of RSS context %lu must be default to proceed\n",
+			    context);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/* Commit a checked channel layout with the datapath down. For ethtool
+ * changes, the core first checks that existing RSS tables fit the new RX
+ * count, including default tables of additional contexts. Rebuild the
+ * default tables after committing the layout. User tables keep their
+ * size as enforced by bnge_check_rss_resize().
+ */
+void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			    bool shared)
+{
+	u32 old_size = bnge_get_rxfh_indir_size(bd);
+	bool rx_changed = rx != bd->rx_nr_rings;
+	struct bnge_ring_layout lay;
+	u32 new_size;
+
+	if (shared)
+		bd->flags |= BNGE_EN_SHARED_CHNL;
+	else
+		bd->flags &= ~BNGE_EN_SHARED_CHNL;
+
+	bnge_calc_ring_layout(bd, rx, tx_per_tc, shared, &lay);
+	bd->rx_nr_rings = lay.rx_nr_rings;
+	bd->tx_nr_rings_per_tc = lay.tx_nr_rings_per_tc;
+	bd->tx_nr_rings_xdp = lay.tx_nr_rings_xdp;
+	bd->tx_nr_rings = lay.tx_nr_rings;
+	bd->nq_nr_rings = lay.nq_nr_rings;
+	new_size = bnge_get_rxfh_indir_size(bd);
+
+	if (rx_changed || old_size != new_size) {
+		if (!bd->netdev || !netif_is_rxfh_configured(bd->netdev))
+			bnge_set_dflt_rss_indir_tbl(bd, NULL);
+		bnge_refill_dflt_rss_ctxs(bd);
+	}
+}
+
 /* Fewest usable vectors (K) that let L2 load, plus RoCE when it is enabled.
  * With fewer than that RoCE cannot load, and with none the probe fails.
  */
@@ -421,21 +604,14 @@ static int bnge_net_init_dflt_rings(struct bnge_dev *bd)
 	bool shared = bd->flags & BNGE_EN_SHARED_CHNL;
 	u16 channels;
 
+	/* The default layout is picked before the ring parameters are known, so
+	 * assume the aggregation rings are needed.
+	 */
 	channels = min_t(u16, netif_get_num_default_rss_queues(),
 			 bnge_pool_channels(bd, shared, true));
 	if (!channels)
 		return -ENOMEM;
-	bd->rx_nr_rings = channels;
-	bd->tx_nr_rings_per_tc = channels;
-	/* XDP TX rings run on the channels' own NQs, so XDP needs shared
-	 * channels.
-	 */
-	bd->tx_nr_rings_xdp = shared && rcu_access_pointer(bd->xdp_prog) ?
-			      channels * BNGE_XDP_TX_PER_NAPI : 0;
-	bd->tx_nr_rings = channels * max_t(u8, bd->num_tc, 1) +
-			  bd->tx_nr_rings_xdp;
-	bd->nq_nr_rings = shared ? channels * (1 + !!bd->tx_nr_rings_xdp) :
-				   channels * 2;
+	bnge_set_channel_count(bd, channels, channels, shared);
 
 	return 0;
 }
@@ -455,20 +631,6 @@ static int bnge_alloc_rss_indir_tbl(struct bnge_dev *bd)
 	return 0;
 }
 
-/* VNICs in use: the default and the NTUPLE VNIC, plus one per RSS context. */
-static u16 bnge_total_vnics(struct bnge_dev *bd)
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
 /* Check that the pool can hold one more RSS context. Every VNIC needs a full
  * set of RSS contexts for the ring groups. The pool was reserved at probe, so
  * nothing is reserved from the firmware here.
@@ -501,7 +663,6 @@ int bnge_net_init_dflt_config(struct bnge_dev *bd)
 	if (rc)
 		goto err_free_tbl;
 
-	bnge_set_dflt_rss_indir_tbl(bd, NULL);
 	bd->max_fltr = BNGE_MAX_NTUPLE_FLTRS;
 
 	return 0;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index ec529a664c72..929414e0b4fd 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -83,7 +83,17 @@ int bnge_reserve_nq(struct bnge_dev *bd);
 int bnge_reserve_resources(struct bnge_dev *bd);
 void bnge_disable_roce(struct bnge_dev *bd);
 u16 bnge_max_nqs(struct bnge_dev *bd);
+u16 bnge_max_channels(struct bnge_dev *bd, bool shared);
+int bnge_check_channels(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			bool shared);
+void bnge_max_separate_channels(struct bnge_dev *bd, u16 *max_rx,
+				u16 *max_tx);
+void bnge_calc_ring_layout(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			   bool shared, struct bnge_ring_layout *lay);
 void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay);
+int bnge_check_rss_resize(struct bnge_dev *bd, u16 rx);
+void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
+			    bool shared);
 void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id);
 int bnge_aux_alloc_msix(struct bnge_dev *bd);
 
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index e10eed09a582..19e19be0b585 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
@@ -54,9 +54,9 @@ void bnge_fill_hw_rss_tbl(struct bnge_net *bn, struct bnge_vnic_info *vnic)
 		else
 			j = bd->rss_indir_tbl[i];
 
-		/* Defensive fallback: custom contexts with stale indices are
-		 * invalidated via ethtool_rxfh_context_lost() during ring
-		 * reduction. Clamp here to prevent out-of-bounds array reads.
+		/* Defensive fallback: the ethtool core refuses a channel count
+		 * at or below the highest ring that a table uses, so this does
+		 * not trigger. Clamp it to prevent out-of-bounds array reads.
 		 */
 		if (j >= bd->rx_nr_rings)
 			j = ethtool_rxfh_indir_default(i, bd->rx_nr_rings);
@@ -246,46 +246,6 @@ void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn)
 	mutex_unlock(&bn->netdev->ethtool->rss_lock);
 }
 
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings)
-{
-	struct ethtool_rxfh_context *ctx;
-	unsigned long context;
-	struct bnge_net *bn;
-
-	if (!bd->netdev)
-		return;
-
-	bn = netdev_priv(bd->netdev);
-	mutex_lock(&bd->netdev->ethtool->rss_lock);
-	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
-		struct bnge_rss_ctx *rss_ctx = ethtool_rxfh_context_priv(ctx);
-		u32 *indir = ethtool_rxfh_context_indir(ctx);
-		bool lost = false;
-		u32 i;
-
-		if (!ctx->indir_user_size)
-			continue;
-
-		if (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
-		    bnge_cal_nr_rss_ctxs(new_rx_rings)) {
-			lost = true;
-		} else {
-			for (i = 0; i < ctx->indir_size; i++) {
-				if (indir[i] >= new_rx_rings) {
-					lost = true;
-					break;
-				}
-			}
-		}
-
-		if (lost) {
-			bnge_del_one_rss_ctx(bn, rss_ctx, true);
-			ethtool_rxfh_context_lost(bd->netdev, rss_ctx->index);
-		}
-	}
-	mutex_unlock(&bd->netdev->ethtool->rss_lock);
-}
-
 void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
 {
 	struct ethtool_rxfh_context *ctx;
@@ -306,9 +266,9 @@ void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
 	}
 	mutex_unlock(&bd->netdev->ethtool->rss_lock);
 
-	/* bnge_check_rss_ctxs_lost() already dropped every context with a
-	 * user table when the table size changed, even if the table could
-	 * have been folded. Only the default contexts are resized here.
+	/* The ethtool core checks the existing contexts before set_channels,
+	 * even when their tables are default. Refill default tables for an
+	 * accepted layout. bnge_check_rss_resize() guards user table sizes.
 	 */
 	if (resize) {
 		if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size)) {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
index e615690e6b93..8aed2d56d542 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
@@ -88,7 +88,6 @@ void bnge_modify_rss(struct bnge_net *bn, struct ethtool_rxfh_context *ctx,
 		     const struct ethtool_rxfh_param *rxfh);
 void bnge_del_one_rss_ctx(struct bnge_net *bn, struct bnge_rss_ctx *rss_ctx,
 			  bool all);
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings);
 void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd);
 void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn);
 void bnge_clear_rss_ctxs(struct bnge_net *bn);
-- 
2.52.0

