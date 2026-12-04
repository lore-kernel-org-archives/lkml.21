Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398193;
	b=eGhCmIUCSjHtKT0igIiwbdlkyTzD5zg3vFaHF6BJQp+YaVrr5P8kjKOBdwFa0yGd/oxB
	 XDXntDTrdvvB/Stkev5WqHfM4tSF6F+qpnnw7QmX3v6hFcnevafOfXkinyTeQ3pX4KVhQ
	 gTu5uZq5oa/DDhqLrzOcKQOT7zdWZfy9a1041YqKkq4XeA03wUsiN7KI+mBSsWe3Zfy9A
	 YSsQAFS5y03P7OXXDCCa3Spm0y0TaFmHDFR2+ir16/RxlKtJq/wOBG240abk5IiTc7usQ
	 Wu7pY2inGdZvA5mAwULm0fo2ttxiMAtqg6Ig5JiF/hT54pi1Z71L8YOtOEHRa2VumZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=BCU8QLNpkEIpoa8EGJm6LnGI2pmSp1cESCdKNoOqqsw=;
	b=w7ozs//BdnrtRu8/xL4X/o/9lGdZsqwPyLhXi3yvcJrRdw2P+wzHD9AZ5CkCAb+YoQe5
	 habP6PNRzJV9afoK6iXxNHiTEpblGE//ilShvMxz9GtBaMm0PdZNnb4kCJXfENcejR7LT
	 9YNHgs7Gk4IG/wYRC+aeHvXvtq5xap60ZpVBKa1TvWLiZxlaomnyKeudXBXBuPy3y2jM2
	 8YiOfypDQyzAxJnD4GzLoqssSYs517kNsTBZg4pN8MktfE3mbAiE1Q4OUMezv8O+CyHFQ
	 c4BjUwV3y2gx3GXVPONFbMIPcoP1mUYO96VPeYYa4vlrCkELeKdP+Jyazn2XFOxuKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Lwud6XtY;
	arc=none smtp.remote-ip=173.38.203.68
Received: from aer-iport-6.cisco.com (aer-iport-6.cisco.com [173.38.203.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B46606A335;
	Fri,  4 Dec 2026 15:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Lwud6XtY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=53309; q=dns/txt;
  s=iport01; t=1796398191; x=1797607791;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=BCU8QLNpkEIpoa8EGJm6LnGI2pmSp1cESCdKNoOqqsw=;
  b=Lwud6XtYlSpFlzBl/labZkXpwZZDsFxPLlcgEQ9UK26a5HT5Y8kooDpT
   9i6t/tZy5KYQ/4Gw4W9hkkYCaU1besqu04nVwSqTuKhwvWr6cQka8av0x
   x099rvwQkguqiSK9RNviBvogqkQH3JvS1FpfeB5X7+h6Prrk9uby0GmTj
   s789RoxDoqbLupN59dRXJW7ocxyQCMtZoRNmKx8sAf4WdLFe0QIU5ELIb
   oh229xPKagqQovGKzIR80+JpIDKYQxnQxliCDaS+Uvf6fHeGD3dkQ5Q3o
   0MfAnzJNzVCjbVabzRA/GXsUV56ER9Q87fmJip79z4xVKzveZQhig858s
   A==;
X-CSE-ConnectionGUID: AouY8zlLQMynOoRU+zyGyQ==
X-CSE-MsgGUID: WbgcyWzwTeSundAh9AsjiQ==
X-IPAS-Result: =?us-ascii?q?A0AaAADF2xJr/85K/pBQChwBAQEBAQEHAQESAQEEBAEBg?=
 =?us-ascii?q?XwHAQELAYIXP4FVQ0mEWYgbhziCIYEWkD6MWRSBag8BAQEPUQQBAYISgnMCj?=
 =?us-ascii?q?iQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4ThlyQEwIBA?=
 =?us-ascii?q?xoBCARAEhAlAiYCAkYQBgESgipYgnUDuQZ6fzOBAYR+2UuBaAELFAGBCi4Bh?=
 =?us-ascii?q?XOCbgGBcoQKO4NIeycbgUlEgRWCWRt2axoBgxAJC4N1gmoEgg2BDxKBUoEEg?=
 =?us-ascii?q?h6DGZF3CT+BAhwDWSwBVRMNCgsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnE?=
 =?us-ascii?q?ikXL1gbBgWBHHMUBBOBEoEDW4ErJl0BIYEGToEoAgaCS4IAAgFGQQ4HRVMJJ?=
 =?us-ascii?q?UMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmP?=
 =?us-ascii?q?BsHgQwnHRsXDgIoBhUhC4ELGgUHNBgNSBEsFCMGDxkEPQFuB5R6gicGATkYD?=
 =?us-ascii?q?hEBAQYHCBcCDhsBIgkLBwwICiYmCgQtAQMMCSkKBBQDFQUCAQYIBhkBCBMQG?=
 =?us-ascii?q?QOSQx0JAYMsSY1da4E1n1yELYFpoBEzhASTZpMJmQgjgjagcScGDwkBAk2Ea?=
 =?us-ascii?q?4FoPIFZMxoIGxU7gmdTGQ+OKwMLC5MdAbwEJzI+AQcCBw8CgXOQAAQNF4FYA?=
 =?us-ascii?q?QE?=
IronPort-Data: A9a23:u5pNEagaqmF2v+MUnCq6Q4ymX161nBEKZh0ujC45NGQN5FlHY01je
 htvD2GEP/qNYmLxfNojPdu19RwFvpPXyYBgSFNlr3g3QnhjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfrf8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUx/ftGUXNK0
 cU9OTYqaSq+xPCn76OCH7wEasQLdKEHPasWt2slyXTSCuwrBMieBa7L/tRfmjw3g6iiH96HO
 5ZfM2czKkucJUcXZD/7C7pm9AusrmL2bzxDqFGVjaE2+GPUigd21dABNfKLI4zaGZ4Ewy50o
 Er59WvyEy4IK+CS8ieD/lus18bUnyLCDdd6+LqQs6QCbEeo7mAaFhATfVeyv/S8jkmwR5RZJ
 lB80jEio4A880mqRdnwQVu9rRasoR8YX9dVGcU17waCzqeS6AGcbkAJQiNEYc4rqOc1SCYs2
 1vPmMnmbRRvt6eQUlqe+62SoDf0PjIaRUcBeCUNZQgI+d/upMc0lB2nZt9lHLS4kZ7zFC38z
 i6iqDU4gfMYjaYjz6yx8FbGqyihqpjAUkg+4QC/dmak6B5pIY2ofYql7XDF4vtaaoWUVF+Mu
 D4Dgcf2xOYDEZ2AigSTT+gXWrKk/fCINHvbm1EHInU63z2g4TunOItX+jw7fBovOccfcjiva
 0jW0e9M2KJu0LKRRfcfS+qM5w4ClMAMyfyNuijoU+dz
IronPort-HdrOrdr: A9a23:UxoF/6xibmHfuYwVQIYYKrPw2r1zdoMgy1knxilNoNJuA6ilfq
 eV/cjztCWbtN9/YhwdcLy7UpVoBEmsl6KdgrN/AV7dZmnbUQKTRekI0WKh+UyCJ8SUzIJgPM
 lbAs1DIey1IFRkgcP9+QWiV/Qt0LC8gdmVrNab4ntzQQRtcq16qz14BAGSD1FsSGB9dPwE/e
 Knl616jgvlX2gLZcKmAXRAde3Cq9rX0K/CW3c9dmYaAM3kt0LT1FY8eCLopSsjbw==
X-Talos-CUID: =?us-ascii?q?9a23=3A3ZQlvGn8tkiMSykU6yc/tEv3Ky7XOVTa0UaAMUu?=
 =?us-ascii?q?cMEN4TpqSc2LT6rJLgvM7zg=3D=3D?=
X-Talos-MUID: 9a23:dfaNwgWky0ZqKorq/ADmizpzC9V336mVFUYBuJVXktKGNBUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="61884395"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:42 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 6546F1800021A;
	Fri,  4 Dec 2026 15:29:38 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Fri, 04 Dec 2026 07:29:23 -0800
Subject: [PATCH net-next v6 3/7] enic: recover V2 VF mailbox after request
 failure
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-3-ca38950bbe07@cisco.com>
References: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
In-Reply-To: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=55022;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=gG5m0DzXJeoOKSRXKJo0nlubeU8JDDpcMzOy9X9ApgY=;
 b=NBUQKQ+PRKAzmg9UdRNBdzGuhCPtmRMxLyv45cZ49+LhNSS1yezsZJiw4VBWN/ihoR1hGvH7Z
 GB6uQYEBy5FDi18skVnN9Q5Zga6uAyruxqb3QrqFoBCHaN+SvLcgg0V
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

A mailbox send can complete and still lose its reply. The VF then cannot
know whether the PF changed its state. A send-completion timeout is
different because the admin-WQ descriptor may still belong to the device.

Reconnect after a lost or inconsistent reply. For a posted-send timeout,
retain the mapping on the admin WQ, block sends, and start recovery after
releasing the sender lock. The prerequisite admin fix releases that graph
only when both admin queues stop; a retained graph cannot be reset or
reopened, and a final remove-time recheck may reclaim it.

Run V2 VF mailbox recovery on its own work item while sharing the
hang-reset sequence with the Tx watchdog. Claim queued mailbox recovery
only while reconnect or poisoned-send state remains pending. Ordinary open
may already have consumed the fault while holding RTNL. Keep genuine
watchdog work separate so coalesced mailbox and Tx events cannot lose
their scheduling reasons.

The VF recovery path requires the hang-reset pair, so issue CMD_HANG_RESET
directly rather than through the generic capability probe. Keep generic
capability selection for other ENIC functions. Serialize reset start/status
commands under devcmd_lock on every path. Issue runtime INIT after soft
reset completes for non-dynamic functions; dynamic vNICs follow their
probe-time initialization contract. A reset or INIT failure detaches the
netdev until the driver is rebound. Skip HANG_NOTIFY for mailbox recovery
because it reports an actual Tx hang. Queue-error recovery can still
use CMD_SOFT_RESET on a V2 VF. That path requires a PF which permits the
command and its status/INIT sequence, and it detaches the VF if soft reset
fails.

Close admin and stop the datapath before reset. Check stop, reset, INIT,
registration and reopen results before proceeding. Close an admin channel
opened for a VF when its datapath reopen fails. After successful recovery,
queue a follow-up only while reconnect or poisoned-send state remains
pending. Fresh registration consumes faults from the prior channel; a
failed handshake leaves carrier off and RX gated. Avoid a reset loop
when a PF cannot complete registration. A later administrative
down/up may retry when the device and queue ownership allow it.

A QP_DISABLE error can be returned after both admin queues stop and the
old graph is released. During VF reconnect, use the resulting DOWN state
to permit reopen; keep a quarantined graph blocked.

Track committed software open/stop pairing with datapath_open. IFF_UP can
remain set after failed internal recovery, so later close must not disable
NAPI twice or program a live station filter on an actually closed VF. Free
existing IRQ callbacks before fallible queue-stop polling; on failure
detach the netdev and refuse open, reset and ring reconfiguration. This
bookkeeping does not prove DMA ownership or add generic queue or page-pool
quarantine. The generic queue-disable error path remains separate work.

A V2 VF can receive packets after CMD_ENABLE succeeds but before the final
mailbox-state check completes. Without late-unwind cleanup, a failed check
leaves completed entries in data CQs which a later open reuses. On this
late failure only, mask and synchronize datapath IRQs. After the existing
disable passes report every generic WQ and RQ stopped, clean TX buffers,
data CQs and interrupt credits. Do not perform that extra cleanup when any
queue fails to stop; this change does not establish ownership of DMA
memory for a stuck generic queue or its RX page pool.

A test-only mailbox fault after a real CMD_ENABLE left 4,080 RQ
completions under directed VF traffic. The late unwind cleared them; a
guarded reopen on the same allocation graph saw none and traffic resumed.
A physically stuck DMA engine was not tested.

Source review found that a successful open could leave RX ungated on
a later non-mailbox reset. Arm the VF receive gate before rebuilding
the datapath and clear it only after the final mailbox-state check.
Discard cached registration and PF link state when replacing the
admin channel so a fresh link notification controls carrier.
Later patches install the station address and initial packet filter before
traffic resumes, and schedule secondary address-list replay after open.
Defer ACK transmission off RX dispatch, authenticate PF completions from
CQ metadata, serialize runtime INIT, and update address-list counters
under their synchronization lock.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h         |  28 ++
 drivers/net/ethernet/cisco/enic/enic_admin.c   |  37 +-
 drivers/net/ethernet/cisco/enic/enic_ethtool.c |   5 +
 drivers/net/ethernet/cisco/enic/enic_main.c    | 610 +++++++++++++++++++++----
 drivers/net/ethernet/cisco/enic/enic_mbox.c    | 184 +++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h    |   2 +
 drivers/net/ethernet/cisco/enic/enic_rq.c      |  11 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.c     |  21 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h     |   2 +
 9 files changed, 787 insertions(+), 113 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 2ea2d22373b6..7fddd68e3213 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -254,6 +254,7 @@ struct enic {
 	struct timer_list notify_timer;
 	struct work_struct reset;
 	struct work_struct tx_hang_reset;
+	struct work_struct vf_mbox_recovery_work;
 	struct work_struct change_mtu_work;
 	struct msix_entry *msix_entry;
 	struct enic_msix_entry *msix;
@@ -314,6 +315,29 @@ struct enic {
 	enum enic_admin_chan_state admin_chan_state;
 	/* Blocks sends throughout close, partial open and timeout recovery. */
 	bool mbox_send_disabled;
+	/* A send timeout leaves WQ descriptor ownership unresolved until channel
+	 * shutdown proves that both admin queues stopped.
+	 */
+	bool mbox_tx_poisoned;
+	/* After a lost or inconsistent reply, the VF cannot know whether the PF
+	 * applied the request. Reconnect during the next open or reset.
+	 */
+	bool vf_mbox_reconnect_required;
+	/* Prevent a mailbox fault from scheduling another worker during
+	 * recovery. A failed recovery remains quarantined until a later
+	 * external recovery event or close/open.
+	 */
+	bool vf_mbox_recovery_active;
+	/* Detect a new fault during VF re-registration before clearing the
+	 * reconnect-required state.
+	 */
+	u32 vf_mbox_fault_generation;
+	/* One slow-path-owned predicate keeps the RX hot path fail-closed while
+	 * VF registration is lost or receive state may not match the PF.
+	 */
+	bool vf_rx_quarantined;
+	/* RTNL protects software open/stop pairing; this does not prove DMA stop. */
+	bool datapath_open;
 	struct vnic_wq admin_wq;
 	struct vnic_rq admin_rq;
 	struct vnic_cq admin_cq[2];
@@ -345,6 +369,10 @@ struct enic {
 	struct completion mbox_comp;
 	struct mutex vf_mbox_request_lock; /* serializes VF request lifetimes */
 	spinlock_t mbox_state_lock;	/* protects expected reply state */
+	spinlock_t vf_ack_lock;		/* protects vf_ack_list */
+	struct list_head vf_ack_list;
+	struct work_struct vf_ack_work;
+	unsigned int vf_ack_count;
 	u64 mbox_expected_msg_num;
 	u8 mbox_expected_reply;
 	bool mbox_initialized;
diff --git a/drivers/net/ethernet/cisco/enic/enic_admin.c b/drivers/net/ethernet/cisco/enic/enic_admin.c
index d4f3f58a0ec2..8b36dadb6463 100644
--- a/drivers/net/ethernet/cisco/enic/enic_admin.c
+++ b/drivers/net/ethernet/cisco/enic/enic_admin.c
@@ -134,14 +134,22 @@ unsigned int enic_admin_wq_cq_service(struct enic *enic)
  */
 #define ENIC_ADMIN_MSG_MAX	256
 
+static void enic_admin_rx_lost(struct enic *enic)
+{
+	if (enic_is_sriov_vf_v2(enic))
+		enic_mbox_vf_require_reconnect(enic);
+}
+
 static void enic_admin_msg_enqueue(struct enic *enic, void *buf,
 				   unsigned int len)
 {
 	struct enic_admin_msg *msg;
 
 	msg = kmalloc_flex(*msg, data, len);
-	if (!msg)
+	if (!msg) {
+		enic_admin_rx_lost(enic);
 		return;
+	}
 
 	msg->len = len;
 	memcpy(msg->data, buf, len);
@@ -154,6 +162,7 @@ static void enic_admin_msg_enqueue(struct enic *enic, void *buf,
 			netdev_warn(enic->netdev,
 				    "admin msg backlog full (%u); dropping\n",
 				    ENIC_ADMIN_MSG_MAX);
+		enic_admin_rx_lost(enic);
 		return;
 	}
 	list_add_tail(&msg->list, &enic->admin_msg_list);
@@ -167,6 +176,7 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 	struct vnic_rq *rq = &enic->admin_rq;
 	struct cq_enet_rq_desc *rq_desc;
 	struct vnic_rq_buf *buf;
+	u16 sender_vlan;
 	u16 bwf, bytes_written;
 	unsigned int work = 0;
 	void *desc;
@@ -186,6 +196,14 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		 */
 		dma_rmb();
 		buf = rq->to_clean;
+		rq_desc = desc;
+		sender_vlan = le16_to_cpu(rq_desc->vlan);
+
+		/* A V2 VF's only valid admin-channel peer is its PF. Drop any
+		 * other sender before malformed CQ state can trigger recovery.
+		 */
+		if (enic_is_sriov_vf_v2(enic) && sender_vlan != 0)
+			goto next_desc;
 
 		/* Decode the actual number of bytes hardware wrote into
 		 * the RX buffer.  buf->len is the static allocation size
@@ -193,11 +211,12 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		 * beyond the actual DMA payload.  bytes_written_flags is at
 		 * the same offset in every cq_enet_rq_desc[_32|_64] variant.
 		 */
-		rq_desc = desc;
 		bwf = le16_to_cpu(rq_desc->bytes_written_flags);
 		bytes_written = bwf & CQ_ENET_RQ_DESC_BYTES_WRITTEN_MASK;
-		if (bytes_written > buf->len)
+		if (bytes_written > buf->len) {
+			enic_admin_rx_lost(enic);
 			goto next_desc;
+		}
 
 		dma_sync_single_for_cpu(&enic->pdev->dev,
 					buf->dma_addr, buf->len,
@@ -212,23 +231,22 @@ unsigned int enic_admin_rq_cq_service(struct enic *enic)
 		if (bwf & CQ_ENET_RQ_DESC_FLAGS_TRUNCATED) {
 			netdev_warn_once(enic->netdev,
 					 "admin RQ: truncated message dropped\n");
+			enic_admin_rx_lost(enic);
 			goto next_desc;
 		}
 		if (!(rq_desc->flags & CQ_ENET_RQ_DESC_FLAGS_FCS_OK)) {
 			netdev_warn_once(enic->netdev,
 					 "admin RQ: bad FCS, dropping message\n");
+			enic_admin_rx_lost(enic);
 			goto next_desc;
 		}
 
 		if (enic->admin_rq_handler) {
-			u16 sender_vlan;
-
 			/* Firmware sets the CQ VLAN field to identify the
 			 * sender: 0 = PF, 1-based = VF index.  Overwrite
 			 * the untrusted src_vnic_id in the MBOX header with
 			 * the hardware-verified value.
 			 */
-			sender_vlan = le16_to_cpu(rq_desc->vlan);
 			if (bytes_written >= sizeof(struct enic_mbox_hdr)) {
 				struct enic_mbox_hdr *hdr = buf->os_buf;
 
@@ -726,6 +744,11 @@ int enic_admin_channel_close(struct enic *enic)
 		enic_admin_teardown_intr(enic);
 		cancel_work_sync(&enic->link_notify_work);
 		cancel_work_sync(&enic->admin_msg_work);
+		/* admin_msg_work is the sole VF ACK producer. Drain it before
+		 * the ACK worker so no producer can race the final purge.
+		 */
+		if (enic_is_sriov_vf_v2(enic))
+			enic_mbox_vf_ack_cancel(enic);
 		enic_admin_msg_drain(enic);
 	}
 
@@ -771,6 +794,7 @@ int enic_admin_channel_close(struct enic *enic)
 	}
 
 	enic_admin_channel_release(enic);
+	WRITE_ONCE(enic->mbox_tx_poisoned, false);
 	mutex_unlock(&enic->mbox_lock);
 
 	/* Firmware rejection does not undermine the WQ/RQ proof. */
@@ -797,6 +821,7 @@ int enic_admin_channel_final_recheck(struct enic *enic)
 	}
 
 	enic_admin_channel_release(enic);
+	WRITE_ONCE(enic->mbox_tx_poisoned, false);
 	mutex_unlock(&enic->mbox_lock);
 	netdev_info(enic->netdev,
 		    "Admin queues stopped during final teardown; releasing DMA graph\n");
diff --git a/drivers/net/ethernet/cisco/enic/enic_ethtool.c b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
index 61541fb8db7b..d69963755b6b 100644
--- a/drivers/net/ethernet/cisco/enic/enic_ethtool.c
+++ b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
@@ -381,6 +381,9 @@ static int enic_set_ringparam(struct net_device *netdev,
 	unsigned int tx_pending;
 	int err = 0;
 
+	if (!netif_device_present(netdev))
+		return -ENODEV;
+
 	if (ring->rx_mini_max_pending || ring->rx_mini_pending) {
 		netdev_info(netdev,
 			    "modifying mini ring params is not supported");
@@ -409,6 +412,8 @@ static int enic_set_ringparam(struct net_device *netdev,
 	}
 	if (running)
 		dev_close(netdev);
+	if (!netif_device_present(netdev))
+		return -ENODEV;
 	c->rq_desc_count =
 		ring->rx_pending & 0xffffffe0; /* must be aligned to groups of 32 */
 	c->wq_desc_count =
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index dde9098357d1..587c340854cb 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1038,12 +1038,13 @@ void enic_reset_addr_lists(struct enic *enic)
 {
 	struct net_device *netdev = enic->netdev;
 
+	netif_addr_lock_bh(netdev);
 	__dev_uc_unsync(netdev, NULL);
 	__dev_mc_unsync(netdev, NULL);
-
 	enic->mc_count = 0;
 	enic->uc_count = 0;
 	enic->flags = 0;
+	netif_addr_unlock_bh(netdev);
 }
 
 static int enic_set_mac_addr(struct net_device *netdev, char *addr)
@@ -1718,11 +1719,20 @@ static void enic_notify_timer_start(struct enic *enic)
 	}
 }
 
-/* rtnl lock is held, process context */
+static int enic_admin_chan_reopen(struct enic *enic);
+
+static void enic_detach_after_recovery_failure(struct enic *enic)
+{
+	netif_device_detach(enic->netdev);
+	netif_carrier_off(enic->netdev);
+}
+
 static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
+	bool clear_cqs = false;
 	unsigned int i;
+	int stop_err = 0;
 	int err, ret;
 	unsigned int max_pkt_len = netdev->mtu + VLAN_ETH_HLEN;
 	struct page_pool_params pp_params = {
@@ -1739,9 +1749,43 @@ static int enic_open(struct net_device *netdev)
 	/* Internal reopen paths also bypass the networking core's presence check. */
 	if (!netif_device_present(netdev))
 		return -ENODEV;
+	if (enic_is_sriov_vf_v2(enic)) {
+		WRITE_ONCE(enic->vf_rx_quarantined, true);
+		if (enic_admin_channel_is_quarantined(enic))
+			return -EBUSY;
+	}
+
+	/* A reply timeout invalidates the current request generation. Rebuild and
+	 * re-register before allocating datapath resources. A send timeout also
+	 * enters this path. Close releases it only after both queues stop;
+	 * otherwise it is retained for the final remove-time recheck.
+	 */
 	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		return -EBUSY;
+	    (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_LIVE ||
+	     READ_ONCE(enic->mbox_tx_poisoned) ||
+	     !READ_ONCE(enic->vf_registered) ||
+	     READ_ONCE(enic->vf_mbox_reconnect_required))) {
+		/* Re-registration makes the PF discard the old VF-requested
+		 * filters.  Clear the netdev-core synchronization state so the
+		 * receive-mode callback replays the current address lists.
+		 */
+		enic_reset_addr_lists(enic);
+		err = 0;
+		if (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_DOWN)
+			err = enic_admin_channel_close(enic);
+
+		/* Close has drained replies and link notifications from the
+		 * old channel. Discard their state even on a stop failure.
+		 */
+		WRITE_ONCE(enic->vf_registered, false);
+		enic_mbox_vf_link_state_reset(enic);
+		if (READ_ONCE(enic->admin_chan_state) != ENIC_ADMIN_CHAN_DOWN)
+			return err ?: -EBUSY;
+
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			return err;
+	}
 
 	err = enic_request_intr(enic);
 	if (err) {
@@ -1801,17 +1845,45 @@ static int enic_open(struct net_device *netdev)
 		netdev_err(netdev, "Failed to enable device: %d\n", err);
 		goto err_out_dev_enable;
 	}
+	if (enic_is_sriov_vf_v2(enic)) {
+		/* Keep RX gated until the final mailbox check. Hold the state
+		 * lock through the carrier transition so a later fault wins.
+		 */
+		spin_lock_bh(&enic->mbox_state_lock);
+		if (!READ_ONCE(enic->vf_registered) ||
+		    READ_ONCE(enic->mbox_send_disabled) ||
+		    READ_ONCE(enic->mbox_tx_poisoned) ||
+		    READ_ONCE(enic->vf_mbox_reconnect_required)) {
+			err = -EIO;
+		} else {
+			WRITE_ONCE(enic->vf_rx_quarantined, false);
+			enic_mbox_vf_link_state_set_running(enic, true);
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
+		if (err) {
+			netdev_err(netdev,
+				   "MBOX state changed during VF datapath open\n");
+			goto err_out_dev_disable;
+		}
+	}
 
 	for (i = 0; i < enic->intr_count; i++)
 		vnic_intr_unmask(&enic->intr[i]);
-
 	enic_notify_timer_start(enic);
 	enic_rfs_timer_start(enic);
-	if (enic_is_sriov_vf_v2(enic))
-		enic_mbox_vf_link_state_set_running(enic, true);
+	WRITE_ONCE(enic->datapath_open, true);
 
 	return 0;
 
+err_out_dev_disable:
+	/* The only caller reached this label after CMD_ENABLE succeeded. */
+	for (i = 0; i < enic->intr_count; i++) {
+		vnic_intr_mask(&enic->intr[i]);
+		(void)vnic_intr_masked(&enic->intr[i]);
+	}
+	enic_synchronize_irqs(enic);
+	clear_cqs = true;
+	enic_dev_disable(enic);
 err_out_dev_enable:
 	for (i = 0; i < enic->rq_count; i++)
 		napi_disable(&enic->napi[i]);
@@ -1821,8 +1893,11 @@ static int enic_open(struct net_device *netdev)
 	netif_tx_disable(netdev);
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_del_station_addr(enic);
-	for (i = 0; i < enic->wq_count; i++)
-		vnic_wq_disable(&enic->wq[i].vwq);
+	for (i = 0; i < enic->wq_count; i++) {
+		ret = vnic_wq_disable(&enic->wq[i].vwq);
+		if (ret)
+			stop_err = ret;
+	}
 err_out_free_rq:
 	for (i = 0; i < enic->rq_count; i++) {
 		ret = vnic_rq_disable(&enic->rq[i].vrq);
@@ -1830,8 +1905,21 @@ static int enic_open(struct net_device *netdev)
 			vnic_rq_clean(&enic->rq[i].vrq, enic_free_rq_buf);
 			page_pool_destroy(enic->rq[i].pool);
 			enic->rq[i].pool = NULL;
+		} else {
+			stop_err = ret;
 		}
 	}
+	if (stop_err) {
+		enic_detach_after_recovery_failure(enic);
+	} else if (clear_cqs) {
+		/* Every generic WQ/RQ stopped; old completions cannot be reused. */
+		for (i = 0; i < enic->wq_count; i++)
+			vnic_wq_clean(&enic->wq[i].vwq, enic_free_wq_buf);
+		for (i = 0; i < enic->cq_count; i++)
+			vnic_cq_clean(&enic->cq[i]);
+		for (i = 0; i < enic->intr_count; i++)
+			vnic_intr_clean(&enic->intr[i]);
+	}
 	enic_dev_notify_unset(enic);
 err_out_free_intr:
 	enic_unset_affinity_hint(enic);
@@ -1841,12 +1929,17 @@ static int enic_open(struct net_device *netdev)
 }
 
 /* rtnl lock is held, process context */
-static int enic_stop(struct net_device *netdev)
+static int __enic_stop(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	unsigned int i;
 	int err;
 
+	/* IFF_UP can outlive a failed internal recovery. Stop software once. */
+	if (!READ_ONCE(enic->datapath_open))
+		return 0;
+	WRITE_ONCE(enic->datapath_open, false);
+
 	for (i = 0; i < enic->intr_count; i++) {
 		vnic_intr_mask(&enic->intr[i]);
 		(void)vnic_intr_masked(&enic->intr[i]); /* flush write */
@@ -1871,23 +1964,25 @@ static int enic_stop(struct net_device *netdev)
 			napi_disable(&enic->napi[enic_cq_wq(enic, i)]);
 	netif_tx_disable(netdev);
 
+	/* Detach IRQ callbacks even if a later queue disable fails. */
+	enic_unset_affinity_hint(enic);
+	enic_free_intr(enic);
+
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_del_station_addr(enic);
 
 	for (i = 0; i < enic->wq_count; i++) {
 		err = vnic_wq_disable(&enic->wq[i].vwq);
 		if (err)
-			return err;
+			goto stop_failed;
 	}
 	for (i = 0; i < enic->rq_count; i++) {
 		err = vnic_rq_disable(&enic->rq[i].vrq);
 		if (err)
-			return err;
+			goto stop_failed;
 	}
 
 	enic_dev_notify_unset(enic);
-	enic_unset_affinity_hint(enic);
-	enic_free_intr(enic);
 
 	for (i = 0; i < enic->wq_count; i++)
 		vnic_wq_clean(&enic->wq[i].vwq, enic_free_wq_buf);
@@ -1902,6 +1997,18 @@ static int enic_stop(struct net_device *netdev)
 		vnic_intr_clean(&enic->intr[i]);
 
 	return 0;
+
+stop_failed:
+	/* Prevent another open from treating this partial stop as a clean one.
+	 * Generic queue DMA lifetime after a stop failure is separate work.
+	 */
+	enic_detach_after_recovery_failure(enic);
+	return err;
+}
+
+static int enic_stop(struct net_device *netdev)
+{
+	return __enic_stop(netdev);
 }
 
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
@@ -2036,12 +2143,81 @@ static int enic_dev_open(struct enic *enic)
 	return err;
 }
 
+static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	u64 a0 = (u32)arg, a1 = 0;
+	int err;
+
+	/* A V2 VF recovers with the hang-reset pair; issue CMD_HANG_RESET
+	 * directly to skip the generic helper's CMD_CAPABILITY round-trip on
+	 * the VF command path.
+	 */
+	spin_lock_bh(&enic->devcmd_lock);
+	if (enic_is_sriov_vf_v2(enic))
+		err = vnic_dev_cmd(vdev, CMD_HANG_RESET, &a0, &a1, 1000);
+	else
+		err = vnic_dev_hang_reset(vdev, arg);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+static int enic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	u64 a0 = 0, a1 = 0;
+	int err;
+
+	*done = 0;
+	spin_lock_bh(&enic->devcmd_lock);
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = vnic_dev_cmd(vdev, CMD_HANG_RESET_STATUS, &a0, &a1, 1000);
+		if (!err)
+			*done = a0 == 0;
+	} else {
+		err = vnic_dev_hang_reset_done(vdev, done);
+	}
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+/* The soft-reset poll shares the device-command registers with statistics and
+ * other netdev operations; serialize each step under devcmd_lock, matching the
+ * hang-reset and runtime-init paths.  Otherwise a concurrent CMD_STATS_DUMP can
+ * collide on the shared registers and make a reset spuriously report failure.
+ */
+static int enic_dev_soft_reset_start(struct vnic_dev *vdev, int arg)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_soft_reset(vdev, arg);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+static int enic_dev_soft_reset_done(struct vnic_dev *vdev, int *done)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_soft_reset_done(vdev, done);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
 static int enic_dev_soft_reset(struct enic *enic)
 {
 	int err;
 
-	err = enic_dev_wait(enic->vdev, vnic_dev_soft_reset,
-			    vnic_dev_soft_reset_done, 0);
+	err = enic_dev_wait(enic->vdev, enic_dev_soft_reset_start,
+			    enic_dev_soft_reset_done, 0);
 	if (err)
 		netdev_err(enic->netdev, "vNIC soft reset failed, err %d\n",
 			   err);
@@ -2049,12 +2225,17 @@ static int enic_dev_soft_reset(struct enic *enic)
 	return err;
 }
 
-static int enic_dev_hang_reset(struct enic *enic)
+static int enic_dev_hang_reset(struct enic *enic, bool *needs_init)
 {
 	int err;
 
-	err = enic_dev_wait(enic->vdev, vnic_dev_hang_reset,
-		vnic_dev_hang_reset_done, 0);
+	*needs_init = false;
+	err = enic_dev_wait(enic->vdev, enic_dev_hang_reset_start,
+			    enic_dev_hang_reset_done, 0);
+	if (!err && !enic_is_sriov_vf_v2(enic)) {
+		*needs_init =
+			vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
+	}
 	if (err)
 		netdev_err(enic->netdev, "vNIC hang reset failed, err %d\n",
 			err);
@@ -2062,6 +2243,21 @@ static int enic_dev_hang_reset(struct enic *enic)
 	return err;
 }
 
+static int enic_vnic_dev_init(struct enic *enic)
+{
+	int err;
+
+	/* Runtime init shares the device-command registers with statistics and
+	 * other netdev operations. Probe-time init has no concurrent callers and
+	 * intentionally remains direct.
+	 */
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_init(enic->vdev, 0);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
 int __enic_set_rsskey(struct enic *enic)
 {
 	union vnic_rss_key *rss_key_buf_va;
@@ -2209,18 +2405,17 @@ static bool enic_control_dma_unresolved(struct enic *enic)
 	       READ_ONCE(enic->sriov_stats_dma_unresolved);
 }
 
-/* Re-establish the admin/MBOX channel after a reset has re-created the data
- * path.  Mirrors the relevant part of the probe / SR-IOV-enable sequence:
- * reinitialise MBOX and reopen the channel, then for a VF re-run the PF
- * handshake (the reset wiped the VF's admin QP, so the VF must register
- * again), or for a PF re-push the current link state to registered VFs.
+/* Rebuild the admin channel and VF registration before VF datapath open.
+ * The PF calls this after datapath open to replay its current link state.
+ * Return an error if the channel or the VF handshake fails.
  */
-static void enic_admin_chan_reopen(struct enic *enic)
+static int enic_admin_chan_reopen(struct enic *enic)
 {
+	u32 recovery_generation = 0;
 	int err;
 
-	if (enic_admin_channel_is_quarantined(enic))
-		return;
+	if (enic_control_dma_unresolved(enic))
+		return -EBUSY;
 
 	/* Install the MBOX receive handler and clear pending reply state before
 	 * opening the channel, so the handler is in place before the admin
@@ -2238,31 +2433,62 @@ static void enic_admin_chan_reopen(struct enic *enic)
 	 */
 	if (enic_is_sriov_vf_v2(enic))
 		WRITE_ONCE(enic->vf_registered, false);
+	if (enic_is_sriov_vf_v2(enic)) {
+		spin_lock_bh(&enic->mbox_state_lock);
+		recovery_generation = enic->vf_mbox_fault_generation;
+		spin_unlock_bh(&enic->mbox_state_lock);
+	}
 
 	err = enic_admin_channel_open(enic);
 	if (err) {
 		netdev_err(enic->netdev,
 			   "admin channel reopen after reset failed: %d\n", err);
-		return;
+		return err;
 	}
 
 	if (enic_is_sriov_vf_v2(enic)) {
 		err = enic_mbox_vf_capability_check(enic);
 		if (err) {
+			int close_err;
+
 			netdev_err(enic->netdev,
 				   "MBOX capability check after reset failed: %d\n",
 				   err);
-			enic_admin_channel_close(enic);
+			close_err = enic_admin_channel_close(enic);
 			WRITE_ONCE(enic->vf_registered, false);
-			return;
+			return close_err ?: err;
 		}
 		err = enic_mbox_vf_register(enic);
 		if (err) {
+			int close_err;
+
 			netdev_err(enic->netdev,
 				   "MBOX VF re-registration after reset failed: %d\n",
 				   err);
-			enic_admin_channel_close(enic);
+			close_err = enic_admin_channel_close(enic);
+			WRITE_ONCE(enic->vf_registered, false);
+			return close_err ?: err;
+		}
+		enic_reset_addr_lists(enic);
+		/* The handshake establishes a new protocol generation.
+		 * Keep RX gated until the final open check.
+		 */
+		spin_lock_bh(&enic->mbox_state_lock);
+		if (enic->vf_mbox_fault_generation != recovery_generation ||
+		    READ_ONCE(enic->mbox_tx_poisoned)) {
+			err = -EAGAIN;
+		} else {
+			WRITE_ONCE(enic->vf_mbox_reconnect_required, false);
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
+		if (err) {
+			int close_err;
+
+			netdev_warn(enic->netdev,
+				    "MBOX state changed during VF re-registration\n");
+			close_err = enic_admin_channel_close(enic);
 			WRITE_ONCE(enic->vf_registered, false);
+			return close_err ?: err;
 		}
 	} else {
 		/* The link came back up during enic_open() above while MBOX
@@ -2271,135 +2497,343 @@ static void enic_admin_chan_reopen(struct enic *enic)
 		 */
 		schedule_work(&enic->link_notify_work);
 	}
+
+	return 0;
+}
+
+static bool enic_vf_mbox_recovery_begin(struct enic *enic,
+					bool mailbox_recovery)
+{
+	bool claimed = false;
+
+	/* Reset workers claim ownership only after taking RTNL. This state
+	 * lock still makes the handoff atomic with mailbox fault producers.
+	 */
+	spin_lock_bh(&enic->mbox_state_lock);
+	/* Open may have consumed a queued mailbox fault while holding RTNL. */
+	if (!enic->vf_mbox_recovery_active &&
+	    (!mailbox_recovery ||
+	     READ_ONCE(enic->vf_mbox_reconnect_required) ||
+	     READ_ONCE(enic->mbox_tx_poisoned))) {
+		enic->vf_mbox_recovery_active = true;
+		WRITE_ONCE(enic->vf_rx_quarantined, true);
+		claimed = true;
+	}
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	return claimed;
+}
+
+static bool enic_vf_mbox_recovery_finish(struct enic *enic, bool succeeded)
+{
+	bool restart;
+
+	spin_lock_bh(&enic->mbox_state_lock);
+	/* Restart only for a fault still outstanding after recovery. Fresh
+	 * registration may already have consumed a fault from the old channel.
+	 * A failed handshake remains quarantined for an external recovery event.
+	 */
+	restart = succeeded &&
+		  (READ_ONCE(enic->vf_mbox_reconnect_required) ||
+		   READ_ONCE(enic->mbox_tx_poisoned));
+	enic->vf_mbox_recovery_active = false;
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	return restart;
 }
 
 static void enic_reset(struct work_struct *work)
 {
 	struct enic *enic = container_of(work, struct enic, reset);
+	bool recovery_owned = false;
+	bool restart = false;
+	bool reopen;
+	int stop_err = 0;
+	int err = 0;
 
 	if (!netif_running(enic->netdev))
 		return;
-
 	rtnl_lock();
-
-	if (!netif_running(enic->netdev))
+	reopen = netif_running(enic->netdev);
+	if (!reopen || !netif_device_present(enic->netdev))
 		goto unlock;
 
-	/* Stop any activity from infiniband */
+	/* Serialize a live V2 VF protocol recovery and preserve its one bounded
+	 * late-fault follow-up.
+	 */
+	if (reopen && enic_is_sriov_vf_v2(enic)) {
+		recovery_owned = enic_vf_mbox_recovery_begin(enic, false);
+		if (!recovery_owned)
+			goto unlock;
+	}
+
+	/* Stop any activity from infiniband. */
 	enic_set_api_busy(enic, true);
 
-	/* Close the V2 admin/MBOX channel before the soft reset. Release its
-	 * DMA resources only after both queues report stopped; otherwise
-	 * quarantine the channel and abandon the reset.
+	/* Close the admin channel before reset without sending DEL_MAC; reset and
+	 * fresh registration discard the old VF-requested state. Release its DMA
+	 * resources only after both queues report stopped. Otherwise quarantine
+	 * the channel and abandon the reset.
 	 */
 	if (enic_has_admin_chan(enic)) {
-		enic_admin_channel_close(enic);
+		int close_err = enic_admin_channel_close(enic);
+
+		if (close_err && enic_admin_channel_is_quarantined(enic))
+			netdev_err(enic->netdev,
+				   "Admin queue did not stop: %d\n", close_err);
+		else if (close_err)
+			netdev_warn(enic->netdev,
+				    "Admin QP disable returned: %d\n",
+				    close_err);
 		/* Channel close has drained registration replies. */
 		if (enic_is_sriov_vf_v2(enic))
 			WRITE_ONCE(enic->vf_registered, false);
 	}
-	if (enic_admin_channel_is_quarantined(enic)) {
-		/* Core close excludes netpoll and clears __LINK_STATE_START first. */
-		dev_close(enic->netdev);
-		goto reset_out;
-	}
+	if (READ_ONCE(enic->datapath_open))
+		stop_err = __enic_stop(enic->netdev);
 
-	enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
+	if (stop_err || enic_control_dma_unresolved(enic)) {
+		err = stop_err ?: -EBUSY;
+		netdev_err(enic->netdev,
+			   "Recovery blocked after close (datapath stop %d)\n",
+			   stop_err);
+		goto reset_out;
+	}
+
+	err = enic_dev_soft_reset(enic);
+	if (err) {
+		enic_detach_after_recovery_failure(enic);
+		goto reset_out;
+	}
+	/* Firmware completes SOFT_RESET in OPEN state.  Non-dynamic vNICs need
+	 * CMD_INIT to recreate and enable their LIF before resource restore.
+	 */
+	if (!enic_is_dynamic(enic)) {
+		err = enic_vnic_dev_init(enic);
+		if (err) {
+			netdev_err(enic->netdev,
+				   "vNIC init after soft reset failed: %d\n",
+				   err);
+			enic_detach_after_recovery_failure(enic);
+			goto reset_out;
+		}
+	}
 
-	enic_dev_soft_reset(enic);
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
 	enic_set_rss_nic_cfg(enic);
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
-	if (enic_open(enic->netdev))
+	/* A V2 VF registers with the PF before reopening its datapath.
+	 * A V2 PF rebuilds its admin channel after datapath open.
+	 */
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			goto reset_out;
+	}
+
+	if (reopen)
+		err = enic_open(enic->netdev);
+	if (reopen && err) {
+		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
+			int close_err = enic_admin_channel_close(enic);
+
+			WRITE_ONCE(enic->vf_registered, false);
+			if (close_err)
+				netdev_warn(enic->netdev,
+					    "Admin close after datapath reopen failure returned: %d\n",
+					    close_err);
+		}
+		netdev_err(enic->netdev,
+			   "Failed to reopen datapath after reset: %d\n", err);
 		goto reset_out;
+	}
 
-	/* Re-establish the admin/MBOX channel after the data path is back up.
-	 * It was fully torn down by enic_admin_channel_close() above;
-	 * enic_admin_chan_reopen() reopens it and, for a PF re-pushes link
-	 * state, or for a VF re-runs the probe-time PF handshake.
+	/* A PF reopens its admin channel after the datapath and re-pushes link
+	 * state.  The VF handshake, which open depends on, completed above.
 	 */
-	if (enic_has_admin_chan(enic))
-		enic_admin_chan_reopen(enic);
-	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		dev_close(enic->netdev);
+	if (enic_has_admin_chan(enic) && !enic_is_sriov_vf_v2(enic)) {
+		int admin_err = enic_admin_chan_reopen(enic);
+
+		if (admin_err)
+			netdev_err(enic->netdev,
+				   "Failed to reopen PF admin channel after reset: %d\n",
+				   admin_err);
+		if (!err)
+			err = admin_err;
+	}
 
 reset_out:
 	/* Allow infiniband to fiddle with the device again */
 	enic_set_api_busy(enic, false);
 
-	call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
+	if (reopen)
+		call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
 
 unlock:
+	if (recovery_owned)
+		restart = enic_vf_mbox_recovery_finish(enic,
+						       !err &&
+						       !enic_control_dma_unresolved(enic));
 	rtnl_unlock();
+	if (restart)
+		schedule_work(&enic->vf_mbox_recovery_work);
 }
 
-static void enic_tx_hang_reset(struct work_struct *work)
+static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 {
-	struct enic *enic = container_of(work, struct enic, tx_hang_reset);
+	bool recovery_owned = false;
+	bool restart = false;
+	bool needs_init;
+	bool reopen;
+	int stop_err = 0;
+	int err = 0;
 
 	rtnl_lock();
-
-	if (!netif_running(enic->netdev))
+	reopen = netif_running(enic->netdev);
+	if (!reopen || !netif_device_present(enic->netdev))
 		goto unlock;
+	if (reopen && enic_is_sriov_vf_v2(enic)) {
+		recovery_owned = enic_vf_mbox_recovery_begin(enic,
+							     mailbox_recovery);
+		if (!recovery_owned)
+			goto unlock;
+	}
 
-	/* Stop any activity from infiniband */
+	/* Stop any activity from infiniband. */
 	enic_set_api_busy(enic, true);
 
-	/* Close the V2 admin/MBOX channel before the hang reset. Release its
-	 * DMA resources only after both queues report stopped; otherwise
-	 * quarantine the channel and abandon the reset.
+	/* Report an actual Tx hang before stopping and cleaning its queue. Mailbox
+	 * recovery reuses the VF-allowed hang-reset pair but must not report a
+	 * spurious Tx hang. As in the soft-reset path, skip DEL_MAC because reset
+	 * and fresh registration are the cleanup boundary. Release admin DMA only
+	 * after both queues report stopped; otherwise quarantine the channel and
+	 * abandon the reset.
 	 */
+	if (!mailbox_recovery)
+		enic_dev_hang_notify(enic);
 	if (enic_has_admin_chan(enic)) {
-		enic_admin_channel_close(enic);
+		int close_err = enic_admin_channel_close(enic);
+
+		if (close_err && enic_admin_channel_is_quarantined(enic))
+			netdev_err(enic->netdev,
+				   "Admin queue did not stop: %d\n", close_err);
+		else if (close_err)
+			netdev_warn(enic->netdev,
+				    "Admin QP disable returned: %d\n",
+				    close_err);
 		/* Channel close has drained registration replies. */
 		if (enic_is_sriov_vf_v2(enic))
 			WRITE_ONCE(enic->vf_registered, false);
 	}
-	if (enic_admin_channel_is_quarantined(enic)) {
-		dev_close(enic->netdev);
-		goto reset_out;
-	}
-
-	enic_dev_hang_notify(enic);
-	enic_stop(enic->netdev);
+	if (READ_ONCE(enic->datapath_open))
+		stop_err = __enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
+	if (stop_err || enic_control_dma_unresolved(enic)) {
+		err = stop_err ?: -EBUSY;
+		netdev_err(enic->netdev,
+			   "Recovery blocked after close (datapath stop %d)\n",
+			   stop_err);
+		goto hang_reset_out;
+	}
 
-	enic_dev_hang_reset(enic);
+	err = enic_dev_hang_reset(enic, &needs_init);
+	if (err) {
+		enic_detach_after_recovery_failure(enic);
+		goto hang_reset_out;
+	}
+	/* Native HANG_RESET preserves firmware's desired admin state and the
+	 * firmware reinitializes it.  Only the legacy SOFT_RESET fallback sets
+	 * needs_init and requires the deferred CMD_INIT below.
+	 */
+	if (needs_init && !enic_is_dynamic(enic)) {
+		err = enic_vnic_dev_init(enic);
+		if (err) {
+			netdev_err(enic->netdev,
+				   "vNIC init after hang reset failed: %d\n",
+				   err);
+			enic_detach_after_recovery_failure(enic);
+			goto hang_reset_out;
+		}
+	}
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
 	enic_set_rss_nic_cfg(enic);
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
-	if (enic_open(enic->netdev))
-		goto reset_out;
+	if (enic_is_sriov_vf_v2(enic)) {
+		err = enic_admin_chan_reopen(enic);
+		if (err)
+			goto hang_reset_out;
+	}
+
+	if (reopen)
+		err = enic_open(enic->netdev);
+	if (reopen && err) {
+		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
+			int close_err = enic_admin_channel_close(enic);
 
-	/* Re-establish the admin/MBOX channel after the data path is back up.
-	 * It was fully torn down by enic_admin_channel_close() above;
-	 * enic_admin_chan_reopen() reopens it and, for a PF re-pushes link
-	 * state, or for a VF re-runs the probe-time PF handshake.
+			WRITE_ONCE(enic->vf_registered, false);
+			if (close_err)
+				netdev_warn(enic->netdev,
+					    "Admin close after datapath reopen failure returned: %d\n",
+					    close_err);
+		}
+		netdev_err(enic->netdev,
+			   "Failed to reopen datapath after hang reset: %d\n", err);
+		goto hang_reset_out;
+	}
+
+	/* A PF reopens its admin channel after the datapath and re-pushes link
+	 * state.  The VF handshake, which open depends on, completed above.
 	 */
-	if (enic_has_admin_chan(enic))
-		enic_admin_chan_reopen(enic);
-	if (enic_is_sriov_vf_v2(enic) &&
-	    enic_admin_channel_is_quarantined(enic))
-		dev_close(enic->netdev);
+	if (enic_has_admin_chan(enic) && !enic_is_sriov_vf_v2(enic)) {
+		int admin_err = enic_admin_chan_reopen(enic);
 
-reset_out:
+		if (admin_err)
+			netdev_err(enic->netdev,
+				   "Failed to reopen PF admin channel after hang reset: %d\n",
+				   admin_err);
+		if (!err)
+			err = admin_err;
+	}
+
+hang_reset_out:
 	/* Allow infiniband to fiddle with the device again */
 	enic_set_api_busy(enic, false);
 
-	call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
+	if (reopen)
+		call_netdevice_notifiers(NETDEV_REBOOT, enic->netdev);
 
 unlock:
+	if (recovery_owned)
+		restart = enic_vf_mbox_recovery_finish(enic,
+						       !err &&
+						       !enic_control_dma_unresolved(enic));
 	rtnl_unlock();
+	if (restart)
+		schedule_work(&enic->vf_mbox_recovery_work);
+}
+
+static void enic_tx_hang_reset(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic, tx_hang_reset);
+
+	enic_hang_reset(enic, false);
+}
+
+static void enic_vf_mbox_recovery_work(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic,
+					vf_mbox_recovery_work);
+
+	enic_hang_reset(enic, true);
 }
 
 static int enic_set_intr_mode(struct enic *enic)
@@ -3289,6 +3723,7 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	enic_rfs_flw_tbl_init(enic);
 	INIT_WORK(&enic->reset, enic_reset);
 	INIT_WORK(&enic->tx_hang_reset, enic_tx_hang_reset);
+	INIT_WORK(&enic->vf_mbox_recovery_work, enic_vf_mbox_recovery_work);
 	INIT_WORK(&enic->change_mtu_work, enic_change_mtu_work);
 
 	for (i = 0; i < enic->wq_count; i++)
@@ -3465,6 +3900,7 @@ static void enic_remove(struct pci_dev *pdev)
 
 		disable_work_sync(&enic->reset);
 		disable_work_sync(&enic->tx_hang_reset);
+		disable_work_sync(&enic->vf_mbox_recovery_work);
 		disable_work_sync(&enic->change_mtu_work);
 		rtnl_lock();
 		netif_device_detach(netdev);
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
index d1b6f13c8002..3579d2980a24 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c
@@ -18,6 +18,8 @@
 #define ENIC_MBOX_POLL_TIMEOUT_US	5000000
 #define ENIC_MBOX_POLL_INTERVAL_US	100
 
+static void enic_mbox_vf_kick_recovery(struct enic *enic);
+
 static void enic_mbox_fill_hdr(struct enic *enic, struct enic_mbox_hdr *hdr,
 			       u8 msg_type,
 			       u16 dst_vnic_id, u16 msg_len, u64 msg_num)
@@ -43,6 +45,7 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 	size_t total_len = sizeof(struct enic_mbox_hdr) + payload_len;
 	struct vnic_wq *wq = &enic->admin_wq;
 	struct wq_enet_desc *desc;
+	bool vf_timeout_recovery = false;
 	bool reply_expected = false;
 	unsigned long timeout;
 	dma_addr_t dma_addr;
@@ -157,7 +160,20 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 		 * or free the buffer: the device may still DMA from dma_addr.
 		 * Mark the channel unusable so no further sends are attempted.
 		 */
+		spin_lock_bh(&enic->mbox_state_lock);
 		WRITE_ONCE(enic->mbox_send_disabled, true);
+		WRITE_ONCE(enic->mbox_tx_poisoned, true);
+		if (enic_is_sriov_vf_v2(enic)) {
+			/* The request may have changed PF receive policy even though
+			 * local descriptor ownership is still uncertain. Fail the VF
+			 * closed and do not turn this into an ordinary protocol
+			 * reconnect; the admin-channel lifecycle owns final reclamation.
+			 */
+			WRITE_ONCE(enic->vf_rx_quarantined, true);
+			enic->vf_mbox_fault_generation++;
+			vf_timeout_recovery = true;
+		}
+		spin_unlock_bh(&enic->mbox_state_lock);
 	}
 
 	netdev_dbg(enic->netdev,
@@ -174,6 +190,8 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 		spin_unlock_bh(&enic->mbox_state_lock);
 	}
 	mutex_unlock(&enic->mbox_lock);
+	if (vf_timeout_recovery)
+		enic_mbox_vf_kick_recovery(enic);
 	return err;
 }
 
@@ -192,6 +210,105 @@ static int enic_mbox_send_reply(struct enic *enic, u8 msg_type,
 				     payload_len, msg_num, true, 0);
 }
 
+struct enic_mbox_vf_ack {
+	struct list_head list;
+	u64 msg_num;
+	u16 ret_major;
+	u8 msg_type;
+};
+
+static void enic_mbox_vf_ack_work(struct work_struct *work)
+{
+	struct enic *enic = container_of(work, struct enic, vf_ack_work);
+	struct enic_mbox_vf_ack *pending;
+
+	for (;;) {
+		struct enic_mbox_generic_reply ack = {};
+		u8 msg_type;
+		int err;
+
+		spin_lock_bh(&enic->vf_ack_lock);
+		if (list_empty(&enic->vf_ack_list)) {
+			spin_unlock_bh(&enic->vf_ack_lock);
+			break;
+		}
+		pending = list_first_entry(&enic->vf_ack_list,
+					   struct enic_mbox_vf_ack, list);
+		list_del(&pending->list);
+		enic->vf_ack_count--;
+		spin_unlock_bh(&enic->vf_ack_lock);
+
+		if (READ_ONCE(enic->mbox_send_disabled)) {
+			kfree(pending);
+			continue;
+		}
+
+		msg_type = pending->msg_type;
+		ack.ret_major = cpu_to_le16(pending->ret_major);
+		err = enic_mbox_send_reply(enic, msg_type, ENIC_MBOX_DST_PF,
+					   &ack, sizeof(ack), pending->msg_num);
+		kfree(pending);
+		if (err && net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: failed to send ACK type %u: %d\n",
+				    msg_type, err);
+	}
+}
+
+static void enic_mbox_vf_queue_ack(struct enic *enic, u8 msg_type,
+				   u64 msg_num, u16 ret_major)
+{
+	struct enic_mbox_vf_ack *pending;
+
+	if (READ_ONCE(enic->mbox_send_disabled))
+		return;
+	pending = kmalloc_obj(*pending, GFP_ATOMIC);
+	if (!pending) {
+		if (net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: dropping ACK type %u: no memory\n",
+				    msg_type);
+		return;
+	}
+	pending->msg_num = msg_num;
+	pending->ret_major = ret_major;
+	pending->msg_type = msg_type;
+
+	spin_lock_bh(&enic->vf_ack_lock);
+	if (READ_ONCE(enic->mbox_send_disabled) ||
+	    enic->vf_ack_count >= ENIC_ADMIN_DESC_COUNT) {
+		spin_unlock_bh(&enic->vf_ack_lock);
+		kfree(pending);
+		if (net_ratelimit())
+			netdev_warn(enic->netdev,
+				    "MBOX: dropping ACK type %u: queue unavailable\n",
+				    msg_type);
+		return;
+	}
+	list_add_tail(&pending->list, &enic->vf_ack_list);
+	enic->vf_ack_count++;
+	spin_unlock_bh(&enic->vf_ack_lock);
+	schedule_work(&enic->vf_ack_work);
+}
+
+void enic_mbox_vf_ack_cancel(struct enic *enic)
+{
+	struct enic_mbox_vf_ack *pending, *tmp;
+	LIST_HEAD(discard);
+
+	if (!enic->mbox_initialized)
+		return;
+	cancel_work_sync(&enic->vf_ack_work);
+	spin_lock_bh(&enic->vf_ack_lock);
+	list_splice_init(&enic->vf_ack_list, &discard);
+	enic->vf_ack_count = 0;
+	spin_unlock_bh(&enic->vf_ack_lock);
+	list_for_each_entry_safe(pending, tmp, &discard, list) {
+		list_del(&pending->list);
+		kfree(pending);
+	}
+}
+
 static int enic_mbox_vf_send_request(struct enic *enic, u8 request_type,
 				     u8 expected_reply, void *payload,
 				     u16 payload_len)
@@ -201,6 +318,34 @@ static int enic_mbox_vf_send_request(struct enic *enic, u8 request_type,
 				     expected_reply);
 }
 
+static void enic_mbox_vf_mark_reconnect_locked(struct enic *enic,
+					       bool registration_lost)
+{
+	lockdep_assert_held(&enic->mbox_state_lock);
+
+	if (registration_lost)
+		WRITE_ONCE(enic->vf_registered, false);
+	enic->vf_mbox_fault_generation++;
+	WRITE_ONCE(enic->vf_mbox_reconnect_required, true);
+	WRITE_ONCE(enic->mbox_send_disabled, true);
+	WRITE_ONCE(enic->vf_rx_quarantined, true);
+}
+
+static void enic_mbox_vf_kick_recovery(struct enic *enic)
+{
+	bool schedule = false;
+
+	enic_mbox_vf_link_state_set_running(enic, false);
+
+	spin_lock_bh(&enic->mbox_state_lock);
+	if (!enic->vf_mbox_recovery_active && netif_running(enic->netdev))
+		schedule = true;
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	if (schedule)
+		schedule_work(&enic->vf_mbox_recovery_work);
+}
+
 static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 {
 	unsigned long left;
@@ -211,9 +356,9 @@ static int enic_mbox_wait_reply(struct enic *enic, unsigned long timeout_ms)
 	if (left)
 		return 0;
 
-	/* Invalidate a request that the handler has not already accepted.  A
-	 * delayed reply cannot match a later request because message numbers are
-	 * monotonic across channel reopen.
+	/* Invalidate a request that the handler has not already accepted. Whether
+	 * losing the reply invalidates the current protocol generation is an
+	 * operation-specific decision made by the caller.
 	 */
 	spin_lock_bh(&enic->mbox_state_lock);
 	if (enic->mbox_expected_reply) {
@@ -476,9 +621,8 @@ static void enic_mbox_vf_handle_link_state(struct enic *enic, void *payload,
 					   u64 msg_num)
 {
 	struct enic_mbox_pf_link_state_notif_msg *notif = payload;
-	struct enic_mbox_pf_link_state_ack_msg ack = {};
 	u32 link_state = le32_to_cpu(notif->link_state);
-	int err;
+	u16 ret_major = 0;
 
 	spin_lock_bh(&enic->vf_link_state_lock);
 	switch (link_state) {
@@ -499,16 +643,16 @@ static void enic_mbox_vf_handle_link_state(struct enic *enic, void *payload,
 	default:
 		netdev_warn(enic->netdev, "MBOX: unknown link state %u\n",
 			    link_state);
-		ack.ack.ret_major = cpu_to_le16(ENIC_MBOX_ERR_GENERIC);
+		ret_major = ENIC_MBOX_ERR_GENERIC;
 		break;
 	}
 	spin_unlock_bh(&enic->vf_link_state_lock);
 
-	err = enic_mbox_send_reply(enic, ENIC_MBOX_PF_LINK_STATE_ACK,
-				   ENIC_MBOX_DST_PF, &ack, sizeof(ack), msg_num);
-	if (err && net_ratelimit())
-		netdev_warn(enic->netdev,
-			    "MBOX: failed to send link state ACK: %d\n", err);
+	/* Notification dispatch must not wait behind a synchronous request send:
+	 * its matching reply may be queued behind this notification.
+	 */
+	enic_mbox_vf_queue_ack(enic, ENIC_MBOX_PF_LINK_STATE_ACK, msg_num,
+			       ret_major);
 }
 
 void enic_mbox_vf_link_state_reset(struct enic *enic)
@@ -533,6 +677,17 @@ void enic_mbox_vf_link_state_set_running(struct enic *enic, bool running)
 	spin_unlock_bh(&enic->vf_link_state_lock);
 }
 
+void enic_mbox_vf_require_reconnect(struct enic *enic)
+{
+	/* A fresh REGISTER transaction lets the PF discard any VF-requested
+	 * configuration whose final state became uncertain.
+	 */
+	spin_lock_bh(&enic->mbox_state_lock);
+	enic_mbox_vf_mark_reconnect_locked(enic, false);
+	spin_unlock_bh(&enic->mbox_state_lock);
+	enic_mbox_vf_kick_recovery(enic);
+}
+
 static bool enic_mbox_vf_payload_ok(struct enic *enic, u8 msg_type,
 				    u16 payload_len, size_t min_len)
 {
@@ -608,6 +763,8 @@ static void enic_mbox_recv_handler(struct enic *enic, void *buf,
 			netdev_warn(enic->netdev,
 				    "MBOX: truncated message (len %u < %zu)\n",
 				    len, sizeof(*hdr));
+		if (!enic->vf_state)
+			enic_mbox_vf_require_reconnect(enic);
 		return;
 	}
 
@@ -764,7 +921,12 @@ void enic_mbox_init(struct enic *enic)
 		mutex_init(&enic->vf_mbox_request_lock);
 		init_completion(&enic->mbox_comp);
 		spin_lock_init(&enic->mbox_state_lock);
+		spin_lock_init(&enic->vf_ack_lock);
+		INIT_LIST_HEAD(&enic->vf_ack_list);
+		INIT_WORK(&enic->vf_ack_work, enic_mbox_vf_ack_work);
 		enic->mbox_msg_num = 0;
+		if (enic_is_sriov_vf_v2(enic))
+			WRITE_ONCE(enic->vf_rx_quarantined, true);
 		enic->mbox_initialized = true;
 	} else {
 		reinit_completion(&enic->mbox_comp);
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.h b/drivers/net/ethernet/cisco/enic/enic_mbox.h
index 60409bad2f28..37bc41a900f4 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.h
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.h
@@ -90,6 +90,8 @@ int enic_mbox_send_msg(struct enic *enic, u8 msg_type, u16 dst_vnic_id,
 int enic_mbox_send_link_state(struct enic *enic, u16 vf_id, u32 link_state);
 void enic_mbox_vf_link_state_reset(struct enic *enic);
 void enic_mbox_vf_link_state_set_running(struct enic *enic, bool running);
+void enic_mbox_vf_ack_cancel(struct enic *enic);
+void enic_mbox_vf_require_reconnect(struct enic *enic);
 int enic_mbox_vf_capability_check(struct enic *enic);
 int enic_mbox_vf_register(struct enic *enic);
 int enic_mbox_vf_unregister(struct enic *enic);
diff --git a/drivers/net/ethernet/cisco/enic/enic_rq.c b/drivers/net/ethernet/cisco/enic/enic_rq.c
index ccbf5c9a21d0..80fe7e819c37 100644
--- a/drivers/net/ethernet/cisco/enic/enic_rq.c
+++ b/drivers/net/ethernet/cisco/enic/enic_rq.c
@@ -330,8 +330,6 @@ static void enic_rq_indicate_buf(struct enic *enic, struct vnic_rq *rq,
 	u16 bytes_written, vlan_tci, checksum;
 	u32 rss_hash;
 
-	rqstats->packets++;
-
 	cq_enet_rq_desc_dec((struct cq_enet_rq_desc *)cq_desc, &ingress_port,
 			    &fcoe, &eop, &sop, &rss_type, &csum_not_calc,
 			    &rss_hash, &bytes_written, &packet_error,
@@ -340,8 +338,15 @@ static void enic_rq_indicate_buf(struct enic *enic, struct vnic_rq *rq,
 			    &tcp_udp_csum_ok, &udp, &tcp, &ipv4_csum_ok, &ipv6,
 			    &ipv4, &ipv4_fragment, &fcs_ok);
 
-	if (enic_rq_pkt_error(rq, packet_error, fcs_ok, bytes_written))
+	if (enic_rq_pkt_error(rq, packet_error, fcs_ok, bytes_written)) {
+		rqstats->packets++;
+		return;
+	}
+	if (unlikely(READ_ONCE(enic->vf_rx_quarantined))) {
+		dev_core_stats_rx_dropped_inc(enic->netdev);
 		return;
+	}
+	rqstats->packets++;
 
 	if (eop && bytes_written > 0) {
 		/* Good receive
diff --git a/drivers/net/ethernet/cisco/enic/vnic_dev.c b/drivers/net/ethernet/cisco/enic/vnic_dev.c
index 92eec1455ceb..a78bd58f950f 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_dev.c
+++ b/drivers/net/ethernet/cisco/enic/vnic_dev.c
@@ -721,17 +721,23 @@ int vnic_dev_hang_reset(struct vnic_dev *vdev, int arg)
 {
 	u64 a0 = (u32)arg, a1 = 0;
 	int wait = 1000;
-	int err;
 
+	vdev->hang_reset_uses_soft_reset = false;
 	if (vnic_dev_capable(vdev, CMD_HANG_RESET)) {
 		return vnic_dev_cmd(vdev, CMD_HANG_RESET,
 				&a0, &a1, wait);
-	} else {
-		err = vnic_dev_soft_reset(vdev, arg);
-		if (err)
-			return err;
-		return vnic_dev_init(vdev, 0);
 	}
+
+	/* enic_dev_wait() polls SOFT_RESET_STATUS. INIT follows reset completion
+	 * in the driver, after the ordinary close has succeeded.
+	 */
+	vdev->hang_reset_uses_soft_reset = true;
+	return vnic_dev_soft_reset(vdev, arg);
+}
+
+bool vnic_dev_hang_reset_uses_soft_reset(struct vnic_dev *vdev)
+{
+	return vdev->hang_reset_uses_soft_reset;
 }
 
 int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
@@ -742,6 +748,9 @@ int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
 
 	*done = 0;
 
+	if (vdev->hang_reset_uses_soft_reset)
+		return vnic_dev_soft_reset_done(vdev, done);
+
 	if (vnic_dev_capable(vdev, CMD_HANG_RESET_STATUS)) {
 		err = vnic_dev_cmd(vdev, CMD_HANG_RESET_STATUS,
 				&a0, &a1, wait);
diff --git a/drivers/net/ethernet/cisco/enic/vnic_dev.h b/drivers/net/ethernet/cisco/enic/vnic_dev.h
index 6a4d7ce3b636..ca5a9d4bd39d 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_dev.h
+++ b/drivers/net/ethernet/cisco/enic/vnic_dev.h
@@ -95,6 +95,7 @@ struct vnic_dev {
 	dma_addr_t stats_pa;
 	struct vnic_sriov_stats *sriov_stats;
 	dma_addr_t sriov_stats_pa;
+	bool hang_reset_uses_soft_reset;
 	struct vnic_devcmd_fw_info *fw_info;
 	dma_addr_t fw_info_pa;
 	enum vnic_proxy_type proxy;
@@ -160,6 +161,7 @@ int vnic_dev_intr_coal_timer_info(struct vnic_dev *vdev);
 int vnic_dev_hang_reset(struct vnic_dev *vdev, int arg);
 int vnic_dev_soft_reset(struct vnic_dev *vdev, int arg);
 int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done);
+bool vnic_dev_hang_reset_uses_soft_reset(struct vnic_dev *vdev);
 int vnic_dev_soft_reset_done(struct vnic_dev *vdev, int *done);
 void vnic_dev_set_intr_mode(struct vnic_dev *vdev,
 	enum vnic_dev_intr_mode intr_mode);

-- 
2.43.0

