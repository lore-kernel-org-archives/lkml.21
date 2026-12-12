Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065782;
	b=JTPqAploI+vHz5lyf7pW0BfhMpEDpbdLDwnjQ7wgfhu+PZWqite6zt0i9wgUCweDHJpU
	 bLrzSkKRRmK98//KS5HmcG5n2FYkOHo9ixzeC5pQf8YXGp14q2RAeszhykeXM3OA/Ti97
	 04ZeI0YFr0NMWozydKbnMVgwBJja8wz1NcoiPNgTtmscEFtif3VEaoFq4zglsj/q9I7QZ
	 yCjFugQU5C5WD5Ebe/1tMhXsplg7wDjbkAY9iJUVcyJ8oxSBcEvNW0tLGo6PttFAS9EGa
	 Fym0onWDKODJ1jFw+8lH5PkjPQPerEOChwb+boQPhL8lXppJ6CzB4HNpZSwv2ZFoYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065782;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=+6PwNtomE9/f7Pct5T2DuOL6ESBw5xXPEGKj2Lw8HAY=;
	b=r/79LpnEsteZfC8WXXMQyrKrplaj2ivWNtqwRptkpLXNWzJCLFkjnNAVBXJZWTPuXmC+
	 Nq5TTcdHapbCsrrfXUZiwRtQc8TTZnUajTRMi+kOoWRZWQpVVfHLJR7oRqzazxr0rxdkd
	 hMasPAqhXlyqNcsZ6e+zrrKzEVkVEnJHHhZfvFYyNMk133iHFY1SjMNknUknXFJ3hVsku
	 Hb+H7IUe8PtZF64TL3A37fx7wTS6R2GXBoLZalk3K52dvvGMqRIoBC48i86lWqCQLSlOs
	 4KIYr1L8mTUGEpUn6L6G/HvMeYxxXUpgDAZoxSCx5eUPwgISLvwrLPzZP8Axgr0O2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DcOi4bCV;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877DE606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DcOi4bCV
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f046b0adc0so10338135ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065781; x=1797670581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6PwNtomE9/f7Pct5T2DuOL6ESBw5xXPEGKj2Lw8HAY=;
        b=hRoLsxgMFufsq0EKHHQt8a8mBsAH40HHaqowVrb5rk8ydVAXYfhDYSWInABGrgJT3s
         4EBH+kS6hIAz9xfo/fwDOMRjU2svZEyJzZfm+XLpkZ3qeIh/daOxAvxjHGQH4yEI0oB9
         QVF5xUxYruxnZWv4OiOgF7IHEl9KJFH3b7XdmX8wX8pgq2dHuCcVE8R+qD0UYUKO9LQg
         swowvjYxtIKIjlhFkl8MBPscnZieoPUkbPk56tjldFqpZT4UCXfBKy2BmN/dnYBrBbKl
         ZbT/Zde/jEsY17uPjsQpvQVUCg37TgqLriI95F3TOrWAo/fy+WH90Li6gQc0hFk1Ejx0
         QZQQ==
X-Forwarded-Encrypted: i=1; AL+hErGaKCBXdukjgSGMtu8bvUObjBF6PpRQTJC13f/jmC2F5OAZbSPp7DEQwdtkWulyYdMTU/BpxD6GBWv1P44=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS+tnkP2OZXdSSCtgdat/ywWu+lwpVqoEUISqfEvOqkxjZrivZ
	xyLFzZcO4j7jh8M43AYHahjon6YuO+gpIub12es4w4A4T5/Z1ukzWqcRjtDC6+5snZ83xhwgTF3
	yEM37JvosnUts78DlayEfEKpm1PrvDebXtPXLl2aE+DqX3V4AzvUmRpZTd8BPvMdGmSKk0PqVAt
	yC7alcAAf3LVfzAcHdlz1wNpwUG+mDZ4bg7/dfAGzAHNZiNCzX6b7kXM6g9WvE1SeN1PwdXA3vw
	TM03YrC06yCcv+Ksw==
X-Gm-Gg: AZFdTZchXNBBWMg5WpB56gY7pOdvW5kK5A8Prn5Zt74O54lu4WXavtWnVZNr8G3/ZrZ
	CABas0sdt0+83+XIm4QWhTMIbv0VSJu+ofOE91ublujox7Uhv9+IWx8HPNAo3Z4FIs7D4PRH1gP
	1p2XBKIiOTlWdpXNGf4F1A4AqrBuglPYbveyCoPHysr+yoynyTNTVpwI/oDgUhCpmZv/D5qb8EG
	s7tvZCixLfAUpA1Q5IPb19J8iiuASDFcjbiiZZ/WMVXoSzDWbgfB51ZLx/ug7n2mI8jowDFdfL3
	2fyRumKnjirbeJN83OuGE3zfihDP4BAx79jpmkFNzOuIwxr00Blb96ASnuGCxhp2UfPP2ZHHbY3
	iAI0d5rh5uK3/tf8AftNOGyP2fqDGna10dhG2JzCu0Mff2WvxHquJAlxAlolmcAV06S5oZuOl+B
	g8e2ogqOnR3M1TN4MQByXyPLRT3fpvwoB0aw==
X-Received: by 2002:a17:903:1b68:b0:2f0:2aca:6795 with SMTP id d9443c01a7336-2f49f5193cdmr9313945ad.18.1797065780825;
        Sat, 12 Dec 2026 00:56:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4ade79e04sm77105ad.50.2026.12.12.00.56.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 00:56:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so1275013c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797065779; x=1797670579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+6PwNtomE9/f7Pct5T2DuOL6ESBw5xXPEGKj2Lw8HAY=;
        b=DcOi4bCVDpCV9fGGJjWaEThzK2jW2Mw+g/UhSBOA3wiOYSK5iSsz37wNrAS9yNDmUz
         KZWI9hPP/G5EPewLdWtQ+BMpYkxanYRKfZYIAyXlbjjtY0z6dzQLwKQKlPut4Vn8F7wC
         cTbpyVXPD8DSLS3IddijOiY6b4rypsXuOQQUU=
X-Forwarded-Encrypted: i=1; AL+hErHXDOgVUN0zOOQuk9RIUl02OwKqW4KltMuwgbO17Ik65+6noeXSsEuBPomyB+d9GJ8VV4EbH9QmU1rn4TQ=@vger.kernel.org
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr1423601eec.18.1797065778550;
        Sat, 12 Dec 2026 00:56:18 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr1423568eec.18.1797065777768;
        Sat, 12 Dec 2026 00:56:17 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm5557193eec.26.2026.12.12.00.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:56:17 -0800 (PST)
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
Subject: [PATCH net-next 5/5] bnge: add ethtool set_channels/get_channels support
Date: Sat, 12 Dec 2026 14:25:37 +0530
Message-ID: <20261212085541.500764-6-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261212085541.500764-1-vikas.gupta@broadcom.com>
References: <20261212085541.500764-1-vikas.gupta@broadcom.com>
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
The size of the RSS tables follows the channel count in blocks of 64
entries. A change that alters the size is refused with -EINVAL, before
anything changes, while the user has set the table of the default
context or of an RSS context. The user resets it first, as with the
out-of-box driver. Tables that the user did not set follow the new
count.

ethtool -l reports the largest RX and TX counts that can be set
together. With separate channels every RX and TX ring takes an NQ from
one shared budget, so a count that is valid while the other side has one
ring is refused when both sides are large. bnge_max_separate_channels()
grows RX and TX from one each while bnge_check_channels() accepts, and
bnge_get_channels() reports that pair. The RX rings a channel needs
follow the aggregation ring need: bnge_max_channels() and
bnge_check_channels() count one RX ring per channel while jumbo frames
and TPA are off, and two otherwise.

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
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |  60 +++++
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 135 +++++++++--
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   2 +
 .../net/ethernet/broadcom/bnge/bnge_resc.c    | 221 +++++++++++++++---
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |  10 +
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  51 +---
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   1 -
 7 files changed, 384 insertions(+), 96 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index 53a202e383d8..29e3c97647b4 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -1863,8 +1863,66 @@ static int bnge_set_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd)
 	return rc;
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
@@ -1897,6 +1955,8 @@ static const struct ethtool_ops bnge_ethtool_ops = {
 	.remove_rxfh_context	= bnge_remove_rxfh_context,
 	.get_rxnfc		= bnge_get_rxnfc,
 	.set_rxnfc		= bnge_set_rxnfc,
+	.get_channels		= bnge_get_channels,
+	.set_channels		= bnge_set_channels,
 };
 
 void bnge_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 06bd384e4616..c6477334e6a0 100644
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
 
@@ -3577,7 +3594,11 @@ static int bnge_close(struct net_device *dev)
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
 
@@ -3589,6 +3610,80 @@ static int bnge_close(struct net_device *dev)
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
index 07898fa55956..dbb2354e3dce 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -467,6 +467,8 @@ struct bnge_net {
 int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs);
 void bnge_netdev_free(struct bnge_dev *bd);
 void bnge_set_ring_params(struct bnge_dev *bd);
+int bnge_change_channels(struct bnge_net *bn, u16 rx, u16 tx_per_tc,
+			 bool shared);
 
 #if (BNGE_PAGE_SHIFT == 16)
 #define MAX_RX_PAGES_AGG_ENA	1
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index f3bcb4c7e906..0f70e6b125a7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -297,6 +297,20 @@ void bnge_disable_roce(struct bnge_dev *bd)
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
@@ -317,15 +331,112 @@ static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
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
+/* Largest RX and TX channel counts that bnge_check_channels() accepts at the
+ * same time in separate mode. RX and TX rings each take an NQ from one shared
+ * budget, so a count that is valid on its own (the other side at 1) is not
+ * valid together with a large count on the other side. Start from one of each
+ * and give the next ring to RX, then to TX, while the pool still takes it.
+ * Every limit grows with the counts, so any RX up to *max_rx combined with any
+ * TX up to *max_tx is accepted too, and ethtool -l only shows values that
+ * ethtool -L takes.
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
+ * without committing them. XDP TX rings run on the channels' own NQs, so XDP
+ * needs shared channels.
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
@@ -337,6 +448,80 @@ void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay)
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
+/* Commit a checked channel layout. The datapath must be down. A table that the
+ * user set keeps its size: bnge_check_rss_resize() has refused a size change
+ * while one exists. The other tables follow the new count.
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
@@ -427,21 +612,14 @@ static int bnge_net_init_dflt_rings(struct bnge_dev *bd)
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
@@ -461,20 +639,6 @@ static int bnge_alloc_rss_indir_tbl(struct bnge_dev *bd)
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
@@ -507,7 +671,6 @@ int bnge_net_init_dflt_config(struct bnge_dev *bd)
 	if (rc)
 		goto err_free_tbl;
 
-	bnge_set_dflt_rss_indir_tbl(bd, NULL);
 	bd->max_fltr = BNGE_MAX_NTUPLE_FLTRS;
 
 	return 0;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index 9b3a1ba6756a..41a275172987 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -80,7 +80,17 @@ int bnge_reserve_nq(struct bnge_dev *bd);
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
 void bnge_irq_clear_affinity(struct bnge_irq *irq);
 void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id);
 int bnge_aux_alloc_msix(struct bnge_dev *bd);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index e10eed09a582..f544e47fad92 100644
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
@@ -306,9 +266,8 @@ void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
 	}
 	mutex_unlock(&bd->netdev->ethtool->rss_lock);
 
-	/* bnge_check_rss_ctxs_lost() already dropped every context with a
-	 * user table when the table size changed, even if the table could
-	 * have been folded. Only the default contexts are resized here.
+	/* bnge_check_rss_resize() refuses a size change while a context has a
+	 * user table, so only default contexts are resized and refilled here.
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

