Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398199;
	b=LZ5d7Dro393c1/dUcaz+cKb0LxiC7FbB96HjZFeX/d5K7/6NiSiKjdSKKxjbwrKm4YMC
	 L4BjNq436aSSVH/xoNHrslzsninDm6kml+Ngmrsj5L6uiCj/D27Fv6bEQ+w0Xq9ZG2z2h
	 p5QNAeZRK62IqWZoazJvBVVjC/ZYwa+GAXYeu4fHkBaUcF669H7nFB6/zRAmvcxRZwYab
	 x9tfCr7BhngKVu1mMSHlBjr3bWl3Fibkcgp/MTtLbD2QPJ5TfnCQkkkjHlXTqSnC0OzOU
	 5L28B6r/eZS50KvorqvZFwYMuo5PEMbzefFrXcN20B91yTXDqlcVx/g9eH8y0XPXbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=K+31UT1Du3zJV8xBCbrHCjKPFcwWzuUUJjydtqaigVE=;
	b=P9+o+C5pj8kzhwMsg2rOAm0FiVSIIbiRIJYA0FFz5o2vkAN0IqmF+G/Ev4Yo/IMSoLWi
	 NWnwX2LgMdlhMUlFuT0Dm7ntTgnxAa7gqYdUOx39n4KQ+Rec/JuwGh52JqQjGPwRc1JAV
	 9Alpnw5a147PNrfCe/08OpXg+4z4XBt5XelNkbcJkJZoNy/hm0FpOyiZoQ1k3T+WCgAKt
	 ZStxcBSug73GfWNituPV3CoBwxfpnwtsFF2f4QeO9FYvGt/+LfTibkBW3Z9FTzD2P7Dzy
	 G+BNrG/ln99w4WhLuMXOraN1fCjDEpXehJuGSclSs8sCxKsshjcCYn2nzXgMzZeWLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=JCo8FwiE;
	arc=none smtp.remote-ip=173.38.203.51
Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30CB606A689;
	Fri,  4 Dec 2026 15:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30CB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=JCo8FwiE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=22976; q=dns/txt;
  s=iport01; t=1796398198; x=1797607798;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=K+31UT1Du3zJV8xBCbrHCjKPFcwWzuUUJjydtqaigVE=;
  b=JCo8FwiEQWKAzd2WI7keeY7WRsGw+FPpo20Qhdd5s4FfZsU2i7DSIg8B
   19wYpdBSqVaUAmyNHPgm87OXN53gy9Sb8qWHIbuGzuOxBgZZ3lSTEjEiq
   uYX/mkXJmdR0QC8PKpqU6iSlSxOhU9c3zXbRvWaGmtn+9rjlhVdYzJZlg
   vTaiofXkw5lKj9APZEAJlU+AQPbiXvneAlbKaPfL5WDtOr3pIREoc1s8w
   kRasiF2nR19xcm9lt66W2VYE0jCmYgWY1ZBLrgVZiT3umZHAjgrO83NCR
   GuirIzo5FV1LaVXgFGmD7XGZsMtltZhbmEI07tHbL8DwTLDWcxxEoGFDm
   w==;
X-CSE-ConnectionGUID: 2ZbS3FUbQ22O9SfmNeVqkQ==
X-CSE-MsgGUID: Nyz84q1NQ+uICtEkF1kA1g==
X-IPAS-Result: =?us-ascii?q?A0ADAAA52xJr/85K/pBaGgEBAQEBAQEBAQEDAQEBARIBA?=
 =?us-ascii?q?QEBAgIBAQEBgXwFAQEBAQsBglaBVUNJhFmIG4c4giGRVIxZFIFqDwEBAQ9RB?=
 =?us-ascii?q?AEBhQUCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4Th?=
 =?us-ascii?q?lyQEwIBAxoJBFIQJQImAgJGEAYBEoMCgnUDuQZ6fzOBAYR+2UuBaAELFAGBC?=
 =?us-ascii?q?i4BhXOCbgGBcoQKO4RDJxuBSUSBFYNqhBsEC4N1gmoEgxwSglaFN5F3CT+BA?=
 =?us-ascii?q?hwDWSwBVRMNCgsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBH?=
 =?us-ascii?q?HMUBBOBEoEDW4ErJl0BIYEGToEoAgaCS4IAAgFGQQ4HRVMJJUMSRyQiCBIJA?=
 =?us-ascii?q?RMaLAqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXD?=
 =?us-ascii?q?gIoBhUhC4ELGgUHNBgNSBEsNwYPGQQ9AW4HlHqCLQFRHwEBDQgXJgcbGkIJM?=
 =?us-ascii?q?EEdFQoEEwQWBQEuHAInklcMHSaCc0mNXWuBNZ9chC2BaaARM4QEk2aTCZkII?=
 =?us-ascii?q?4I2oRgGDwkBAk2Ea4FoPIFZMxoIGxU7gmdTGQ+OLhaTHQG8BCcyPQEBBwIHD?=
 =?us-ascii?q?gMLgWiQAAEBAwwXB4FRAQE?=
IronPort-Data: A9a23:GGNgb6L3kWlF+T/uFE+RLZQlxSXFcZb7ZxGr2PjKsXjdYENS02cBm
 zBLUGuFOfaJNDPyc9h2Oo/i9B4BsMLVzNBnQQMd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN00PksNZqMl8N8tW0Yfz
 vIdDj0zdxO60rfeLLKTEoGAh+wqIdOuOMYUvWttiGmES/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3MnwsYDUXUrsTIIk3gOazhnr/WzZZs1mS46Ew5gA/ySQvjOa3aoWJK7RmQ+1zj1TI+
 nuf2V26HzAxKPGc52OG2yuj07qncSTTHdh6+KeD3vJjnlCW7mAaFhATUVy1vb+/h1LWc8lTJ
 WQa/S8vpqg/6gquQ7HVQBy8pHOBtDYTXN1fF+B84waIooLZ7xucD3oJUhZCZcYguctwQiYlv
 neJmMnsHhRsvaeTRHbb8a2bxRuxJCIcBWwPfykJSU0C+daLiIg1ggjCUZVlHbK5g8PdHSz2x
 XaBrEAWn7wZgMgK/7+28VDOn3SnoZ2hZgo04BjHG2Go9AV0YKa7aIGyr1vW9/BNKMCeVFbpl
 H4Jh8ST8sgQApyX0i+AWuMAGPeu/fntDdHHqVdiBdwlsj+q4XPmJd0W6zBlL0AvOcEBEdP0X
 HLuVcpqzMc7FBOXgWVfOupd1+xCIXDcKOnY
IronPort-HdrOrdr: A9a23:NgAz2q/D4Jf5dNwKqQxuk+AuI+orL9Y04lQ7vn2ZhyYlFvBw8P
 rOoB1773HJYVkqNU3I9errBEDEewK/yXcX2+Ys1MmZPDUO0VHAROpfBMnZsl7d8kbFmtK1u5
 0QFpRWOZncAUd3iMDi7BL9MdoxqeP3iZyAtKPyw2hgSAdyZ7ol1Qd2DQ6HDlZ7LTM2Y6bRbK
 DsgfZvln6HZWkdaNi9Cz0uWujOoMCOqbfdCCR2fyLOLGK1/EmVAHmQKWni4isj
X-Talos-CUID: 9a23:kwvAlG7TNaI8PFA/E9ssrnweIZsLT3fkli33cnS2DEBkdqSWcArF
X-Talos-MUID: 9a23:5En98Qb8VmQSlOBTkS7+1G17beFRoLmPI1wgkrtfuODdOnkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64622749"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:56 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id CFD0E1800021A;
	Fri,  4 Dec 2026 15:29:52 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Fri, 04 Dec 2026 07:29:27 -0800
Subject: [PATCH net-next v6 7/7] enic: configure V2 VF receive mode over
 mailbox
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
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-7-ca38950bbe07@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=23833;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=6ZYTLHF40TV6xz6v8SppqHGVQmx38LBrMWSxr1BbB6A=;
 b=skD5oNh8yZqODAInKhCwG50yK+otMXdmtC2cTQAPBMCc+HkRwyYazjz44MxR9iMkV7SeG/HCa
 wWDVAocheeYCIIDABcPbHKDD31i0QxoRI83aCCHloXhC5qOQi6x3/2s
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

V2 VFs cannot program receive filters directly. Add an asynchronous
receive-mode callback that sends unicast and multicast address changes and
packet-filter settings through the VF's one-request-at-a-time mailbox
path.

Complete all phases required for one address-list snapshot before
reporting success from the callback. Retryable errors request the bounded
netdev-core retry path rather than claiming convergence. Process every
stale delete before new adds and reserve capacity for 31 secondary unicast
and 32 multicast entries, because deployed async PFs count the station
address in the same 32-entry unicast table. Install that finite exact-
filter subset even when broad coverage is required or denied, leaving
overflow entries unsynchronized for later convergence.

Use only validated applied packet-filter state when ordering broad-mode
transitions. Enable newly required broad coverage before exact-filter work
and withdraw stale broad coverage before installing its finite
replacement. If a combined transition cannot establish the new broad mode
while an old one must be withdrawn, reconnect so stale acceptance cannot
survive. Log refused broad modes at debug level during open and runtime
updates. Coverage depends on the applied mask reported by the PF.

Track detailed per-address results so idempotent outcomes converge and
stable policy denials alone do not consume the retry budget. Supported PFs
reject whole requests before applying operations and report individual
operation failures separately. Require fresh registration after a request-
wide -EIO involving DELETE, retiring stale filters from the previous
snapshot. Keep local pre-submit and add-only rejections on the normal
retry path. Keep the station address out of both secondary address lists.

Exclude an all-zero MAC from requested counts and operation collection
before projecting exact-filter occupancy. The PF rejects that address as
INVALID, so reserving capacity for it would crowd out a later valid
address on every update.

Require the individual/group bit to match the netdev address-list class
before counting an address or collecting its operations. The PF tracks
a single filter per raw MAC. Counting the same MAC in both lists can
reserve capacity twice and removing one reference can delete the filter
while the other list still considers it synchronized.

Select the asynchronous netdev operations only for V2 VFs. A failed
internal reopen can leave IFF_UP and VF registration set while the
datapath is closed. Skip that callback without spending its retry
budget. Replay receive mode after a successful internal reopen.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      |   3 +
 drivers/net/ethernet/cisco/enic/enic_main.c | 499 +++++++++++++++++++++++++++-
 2 files changed, 490 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 96813592101a..feece70330be 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -397,6 +397,9 @@ struct enic {
 	 */
 	struct enic_mac_addr *mbox_reply_mac_addrs;
 	u16 mbox_reply_mac_count;
+	u16 vf_pkt_filter_requested;
+	u16 vf_pkt_filter_applied;
+	bool vf_pkt_filter_valid;
 	bool mbox_initialized;
 
 	/* PF: per-VF MBOX state, allocated when SRIOV V2 is enabled */
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index 0ee2ea5b2468..116666be6034 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1048,6 +1048,8 @@ void enic_reset_addr_lists(struct enic *enic)
 	enic->uc_count = 0;
 	enic->flags = 0;
 	netif_addr_unlock_bh(netdev);
+
+	enic->vf_pkt_filter_valid = false;
 }
 
 static int enic_set_mac_addr(struct net_device *netdev, char *addr)
@@ -1664,17 +1666,425 @@ static int enic_set_mac_address(struct net_device *netdev, void *p)
 	return enic_dev_add_station_addr(enic);
 }
 
+static u16 enic_rx_mode_to_pkt_filter(struct net_device *netdev,
+				      unsigned int uc_count,
+				      unsigned int mc_count)
+{
+	u16 flags = CMD_PFILTER_DIRECTED;
+
+	if (netdev->flags & IFF_MULTICAST)
+		flags |= CMD_PFILTER_MULTICAST;
+	if (netdev->flags & IFF_BROADCAST)
+		flags |= CMD_PFILTER_BROADCAST;
+	if ((netdev->flags & IFF_PROMISC) ||
+	    uc_count > ENIC_UNICAST_PERFECT_FILTERS)
+		flags |= CMD_PFILTER_PROMISCUOUS;
+	if ((netdev->flags & IFF_ALLMULTI) ||
+	    mc_count > ENIC_MULTICAST_PERFECT_FILTERS)
+		flags |= CMD_PFILTER_ALL_MULTICAST;
+
+	return flags;
+}
+
+/* Deployed async PFs count the station MAC in the 32-entry UC table. */
+static bool enic_vf_uc_needs_promisc(unsigned int uc_count)
+{
+	return uc_count > ENIC_UNICAST_PERFECT_FILTERS - 1;
+}
+
+static int enic_vf_set_pkt_filter(struct enic *enic, u16 flags,
+				  u16 *applied_flags)
+{
+	u16 applied;
+	int err;
+
+	/* The PF can change trust policy independently and thereby withdraw
+	 * broad modes. Always refresh those requests so the returned applied
+	 * flags remain authoritative. The other modes are not trust-gated and
+	 * can be reused for ordinary address-list churn.
+	 */
+	if (!(flags & (CMD_PFILTER_PROMISCUOUS |
+		       CMD_PFILTER_ALL_MULTICAST)) &&
+	    enic->vf_pkt_filter_valid &&
+	    enic->vf_pkt_filter_requested == flags) {
+		if (applied_flags)
+			*applied_flags = enic->vf_pkt_filter_applied;
+		return 0;
+	}
+
+	err = enic_mbox_vf_set_pkt_filter(enic,
+					  !!(flags & CMD_PFILTER_DIRECTED),
+					  !!(flags & CMD_PFILTER_MULTICAST),
+					  !!(flags & CMD_PFILTER_BROADCAST),
+					  !!(flags & CMD_PFILTER_PROMISCUOUS),
+					  !!(flags & CMD_PFILTER_ALL_MULTICAST),
+					  &applied);
+	if (err)
+		return err;
+
+	enic->vf_pkt_filter_requested = flags;
+	enic->vf_pkt_filter_applied = applied;
+	enic->vf_pkt_filter_valid = true;
+	if (applied_flags)
+		*applied_flags = applied;
+
+	return 0;
+}
+
+static void enic_vf_report_pkt_filter_denial(struct net_device *netdev,
+					     u16 requested, u16 applied)
+{
+	if ((requested & CMD_PFILTER_PROMISCUOUS) &&
+	    !(applied & CMD_PFILTER_PROMISCUOUS))
+		netdev_dbg(netdev, "PF policy denied promiscuous receive mode\n");
+	if ((requested & CMD_PFILTER_ALL_MULTICAST) &&
+	    !(applied & CMD_PFILTER_ALL_MULTICAST))
+		netdev_dbg(netdev,
+			   "PF policy denied all-multicast receive mode\n");
+}
+
+struct enic_vf_mac_op {
+	struct netdev_hw_addr *ha;
+	unsigned int *filter_count;
+};
+
+static bool
+enic_vf_secondary_addr_valid(const struct enic *enic,
+			     const struct netdev_hw_addr *ha)
+{
+	u8 type = is_multicast_ether_addr(ha->addr) ?
+		  NETDEV_HW_ADDR_T_MULTICAST : NETDEV_HW_ADDR_T_UNICAST;
+
+	/* The PF stores one exact filter per MAC. Admit it from the list
+	 * matching its Ethernet address class, and leave the station separate.
+	 */
+	return ha->type == type && !is_zero_ether_addr(ha->addr) &&
+	       !(enic->vf_station_addr_valid &&
+		 ether_addr_equal(ha->addr, enic->vf_station_addr));
+}
+
+static unsigned int
+enic_vf_addr_list_count(const struct enic *enic,
+			const struct netdev_hw_addr_list *list)
+{
+	const struct netdev_hw_addr *ha;
+	unsigned int count = 0;
+
+	netdev_hw_addr_list_for_each(ha, list)
+		if (ha->refcount > ha->sync_cnt &&
+		    enic_vf_secondary_addr_valid(enic, ha))
+			count++;
+
+	return count;
+}
+
+static int enic_vf_collect_mac_ops(struct enic *enic,
+				   struct netdev_hw_addr_list *list,
+				   bool add,
+				   unsigned int *filter_count,
+				   unsigned int *projected_count,
+				   unsigned int max_filters,
+				   struct enic_mac_addr *macs,
+				   struct enic_vf_mac_op *ops,
+				   u16 *num_ops)
+{
+	struct netdev_hw_addr *ha;
+	u16 pos = *num_ops;
+
+	netdev_hw_addr_list_for_each(ha, list) {
+		if (!enic_vf_secondary_addr_valid(enic, ha))
+			continue;
+		if (add) {
+			if (ha->sync_cnt || *projected_count >= max_filters)
+				continue;
+		} else {
+			if (!ha->sync_cnt || ha->refcount != ha->sync_cnt)
+				continue;
+			WARN_ON_ONCE(!*projected_count);
+		}
+		if (pos == ENIC_MBOX_MAX_MAC_OPS)
+			return -E2BIG;
+
+		ether_addr_copy(macs[pos].addr, ha->addr);
+		macs[pos].flags = add ?
+			cpu_to_le16(ENIC_MAC_ADDR_FLAG_ADD) : 0;
+		ops[pos].ha = ha;
+		ops[pos].filter_count = filter_count;
+		pos++;
+		if (add)
+			(*projected_count)++;
+		else if (*projected_count)
+			(*projected_count)--;
+	}
+
+	*num_ops = pos;
+	return 0;
+}
+
+static int enic_vf_sync_mac_filters(struct enic *enic,
+				    struct netdev_hw_addr_list *uc,
+				    struct netdev_hw_addr_list *mc)
+{
+	unsigned int projected_mc = enic->mc_count;
+	unsigned int projected_uc = enic->uc_count;
+	struct enic_vf_mac_op *ops;
+	struct enic_mac_addr *macs;
+	bool permanent_add = false;
+	bool retryable_add = false;
+	bool has_delete = false;
+	bool reconnect = false;
+	u16 num_ops = 0;
+	unsigned int i;
+	int err = 0;
+
+	/* A class can contribute at most its installed perfect filters as
+	 * deletes and its finite perfect-filter limit as adds. Keep the wire
+	 * batch large enough for both classes so an update always fits in one
+	 * transaction and -E2BIG remains only a defensive state-corruption
+	 * check.
+	 */
+	BUILD_BUG_ON(ENIC_MBOX_MAX_MAC_OPS <
+		     2 * (ENIC_UNICAST_PERFECT_FILTERS - 1 +
+			  ENIC_MULTICAST_PERFECT_FILTERS));
+
+	macs = kcalloc(ENIC_MBOX_MAX_MAC_OPS, sizeof(*macs), GFP_KERNEL);
+	if (!macs)
+		return -ENOMEM;
+	ops = kcalloc(ENIC_MBOX_MAX_MAC_OPS, sizeof(*ops), GFP_KERNEL);
+	if (!ops) {
+		err = -ENOMEM;
+		goto free_macs;
+	}
+
+	/* Collect all stale deletes before any add. Projected occupancy reserves
+	 * only replies which could fit after those deletes; actual counts change
+	 * below only for successful per-operation results.
+	 */
+	err = enic_vf_collect_mac_ops(enic, uc, false, &enic->uc_count,
+				      &projected_uc, 0,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	err = enic_vf_collect_mac_ops(enic, mc, false, &enic->mc_count,
+				      &projected_mc, 0,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	has_delete = num_ops != 0;
+
+	err = enic_vf_collect_mac_ops(enic, uc, true, &enic->uc_count,
+				      &projected_uc,
+				      ENIC_UNICAST_PERFECT_FILTERS - 1,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	err = enic_vf_collect_mac_ops(enic, mc, true, &enic->mc_count,
+				      &projected_mc,
+				      ENIC_MULTICAST_PERFECT_FILTERS,
+				      macs, ops, &num_ops);
+	if (err || !num_ops)
+		goto free_ops;
+
+	/* Keep exact-filter operations in one MAC request. Packet-filter mode
+	 * transitions may issue separate requests in the same callback.
+	 */
+	err = enic_mbox_vf_add_del_macs(enic, macs, num_ops);
+	if (err) {
+		/* Supported PFs reject a whole request before applying operations.
+		 * A rejected DELETE batch leaves stale acceptance from the previous
+		 * snapshot. Fresh registration retires it; ADD-only rejections retry.
+		 */
+		if (err == -EIO && has_delete &&
+		    !READ_ONCE(enic->mbox_tx_poisoned) &&
+		    !READ_ONCE(enic->vf_mbox_reconnect_required))
+			enic_mbox_vf_require_reconnect(enic);
+		goto free_ops;
+	}
+
+	for (i = 0; i < num_ops; i++) {
+		u16 flags = le16_to_cpu(macs[i].flags);
+		bool add = flags & ENIC_MAC_ADDR_FLAG_ADD;
+
+		if (flags & ENIC_MAC_ADDR_FLAG_SKIPPED) {
+			if (add)
+				retryable_add = true;
+			else
+				reconnect = true;
+			continue;
+		}
+		if (flags & ENIC_MAC_ADDR_FLAG_PERMANENT_MASK) {
+			if (add)
+				permanent_add = true;
+			else
+				reconnect = true;
+			continue;
+		}
+
+		if (add) {
+			ops[i].ha->sync_cnt++;
+			ops[i].ha->refcount++;
+			(*ops[i].filter_count)++;
+		} else {
+			ops[i].ha->sync_cnt--;
+			ops[i].ha->refcount--;
+			if (WARN_ON_ONCE(!*ops[i].filter_count))
+				err = -EIO;
+			else
+				(*ops[i].filter_count)--;
+		}
+	}
+
+	/* A failed DELETE can leave hardware accepting an address no longer in
+	 * the requested list.  Registration is the fail-closed cleanup boundary.
+	 * A skipped ADD changes no acceptance state and can use the bounded core
+	 * retry path.  Permanent ADD denials remain stable policy results.
+	 */
+	if (reconnect) {
+		enic_mbox_vf_require_reconnect(enic);
+		err = -EIO;
+	} else if (err != -EIO) {
+		/* Do not let a retryable or permanently-denied ADD overwrite an
+		 * installed-filter counter inconsistency (-EIO) detected above.
+		 */
+		if (retryable_add)
+			err = -EAGAIN;
+		else if (permanent_add)
+			err = -EACCES;
+	}
+
+free_ops:
+	kfree(ops);
+free_macs:
+	kfree(macs);
+	return err;
+}
+
+static int enic_set_vf_rx_mode(struct net_device *netdev,
+			       struct netdev_hw_addr_list *uc,
+			       struct netdev_hw_addr_list *mc)
+{
+	struct enic *enic = netdev_priv(netdev);
+	unsigned int uc_count = enic_vf_addr_list_count(enic, uc);
+	unsigned int mc_count = enic_vf_addr_list_count(enic, mc);
+	u16 flags = enic_rx_mode_to_pkt_filter(netdev, uc_count, mc_count);
+	bool uc_overflow = enic_vf_uc_needs_promisc(uc_count);
+	u16 broad_modes = CMD_PFILTER_PROMISCUOUS |
+			  CMD_PFILTER_ALL_MULTICAST;
+	bool target_filter_updated = false;
+	bool broad_enable_needed;
+	bool broad_withdrawal;
+	u16 prefilter_flags;
+	bool filter_needed;
+	u16 applied_broad;
+	u16 applied_flags;
+	int err;
+
+	/* IFF_UP can survive a failed internal reopen. The next successful
+	 * open will replay receive mode after the datapath is ready.
+	 */
+	if (!READ_ONCE(enic->datapath_open))
+		return 0;
+
+	if (uc_overflow)
+		flags |= CMD_PFILTER_PROMISCUOUS;
+
+	if (!READ_ONCE(enic->vf_registered))
+		return -ENODEV;
+
+	filter_needed = !enic->vf_pkt_filter_valid ||
+			 enic->vf_pkt_filter_requested != flags ||
+			 (flags & broad_modes);
+	applied_broad = enic->vf_pkt_filter_valid ?
+		enic->vf_pkt_filter_applied & broad_modes : 0;
+	broad_enable_needed = flags & broad_modes & ~applied_broad;
+	broad_withdrawal = applied_broad & ~flags;
+	if (broad_enable_needed) {
+		/* Establish newly required broad coverage before an independent
+		 * exact-address rejection can block it. Retain currently applied
+		 * broad modes while establishing the newly required modes.
+		 */
+		prefilter_flags = flags;
+		prefilter_flags |= applied_broad;
+		err = enic_vf_set_pkt_filter(enic, prefilter_flags,
+					     &applied_flags);
+		if (err) {
+			/* A combined transition retains the old applied broad mode
+			 * until the new one is established. If that request fails, the
+			 * stale mode may remain active outside the requested policy.
+			 */
+			if (broad_withdrawal &&
+			    !READ_ONCE(enic->mbox_tx_poisoned) &&
+			    !READ_ONCE(enic->vf_mbox_reconnect_required))
+				enic_mbox_vf_require_reconnect(enic);
+			return err;
+		}
+		target_filter_updated = prefilter_flags == flags;
+		enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+	}
+
+	if (broad_withdrawal) {
+		/* Withdraw stale broad acceptance before installing its finite
+		 * replacement. Complete both phases in this callback so a synchronous
+		 * receive-mode operation cannot return between them.
+		 */
+		err = enic_vf_set_pkt_filter(enic, flags, &applied_flags);
+		if (err) {
+			/* The previously applied broad mode may still be active.  Do
+			 * not rely on the core's bounded retry budget to narrow it.
+			 * Fresh registration is the fail-closed policy boundary.  A
+			 * local send timeout is already terminal and cannot use ordinary
+			 * reconnect recovery.
+			 */
+			if (!READ_ONCE(enic->mbox_tx_poisoned) &&
+			    !READ_ONCE(enic->vf_mbox_reconnect_required))
+				enic_mbox_vf_require_reconnect(enic);
+			return err;
+		}
+		target_filter_updated = true;
+		enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+	}
+
+	/* Install and retain the finite exact-filter subset even for an
+	 * overflowing class. Broad mode covers the remaining addresses when PF
+	 * policy permits it. Deletes are applied first so later updates can fill
+	 * newly available exact-filter slots.
+	 */
+	err = enic_vf_sync_mac_filters(enic, uc, mc);
+	if (err == -EACCES) {
+		/* Do not spend the core retry budget repeating an exact operation
+		 * that the PF rejected permanently. Finish any independent packet
+		 * policy change below before returning success.
+		 */
+		err = 0;
+	}
+	if (err)
+		return err;
+
+	if (!target_filter_updated && filter_needed) {
+		err = enic_vf_set_pkt_filter(enic, flags, &applied_flags);
+		if (err)
+			return err;
+	} else if (!target_filter_updated) {
+		applied_flags = enic->vf_pkt_filter_applied;
+	}
+
+	enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+
+	return 0;
+}
+
 /* netif_tx_lock held, BHs disabled */
 static void enic_set_rx_mode(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
-	int directed = 1;
-	int multicast = (netdev->flags & IFF_MULTICAST) ? 1 : 0;
-	int broadcast = (netdev->flags & IFF_BROADCAST) ? 1 : 0;
-	int promisc = (netdev->flags & IFF_PROMISC) ||
-		netdev_uc_count(netdev) > ENIC_UNICAST_PERFECT_FILTERS;
-	int allmulti = (netdev->flags & IFF_ALLMULTI) ||
-		netdev_mc_count(netdev) > ENIC_MULTICAST_PERFECT_FILTERS;
+	u16 filter_flags = enic_rx_mode_to_pkt_filter(netdev,
+					       netdev_uc_count(netdev),
+					       netdev_mc_count(netdev));
+	int directed = !!(filter_flags & CMD_PFILTER_DIRECTED);
+	int multicast = !!(filter_flags & CMD_PFILTER_MULTICAST);
+	int broadcast = !!(filter_flags & CMD_PFILTER_BROADCAST);
+	int promisc = !!(filter_flags & CMD_PFILTER_PROMISCUOUS);
+	int allmulti = !!(filter_flags & CMD_PFILTER_ALL_MULTICAST);
 	unsigned int flags = netdev->flags |
 		(allmulti ? IFF_ALLMULTI : 0) |
 		(promisc ? IFF_PROMISC : 0);
@@ -2287,9 +2697,13 @@ static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	bool vf_mac_added = false;
+	unsigned int vf_mc_count;
+	unsigned int vf_uc_count;
 	bool clear_cqs = false;
-	unsigned int i;
+	u16 vf_filter_applied;
+	u16 vf_filter_flags;
 	int stop_err = 0;
+	unsigned int i;
 	int err, ret;
 	unsigned int max_pkt_len = netdev->mtu + VLAN_ETH_HLEN;
 	struct page_pool_params pp_params = {
@@ -2386,7 +2800,6 @@ static int enic_open(struct net_device *netdev)
 
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_add_station_addr(enic);
-
 	if (enic_is_sriov_vf_v2(enic)) {
 		if (!READ_ONCE(enic->vf_registered)) {
 			netdev_err(netdev, "VF is not registered with its PF\n");
@@ -2419,9 +2832,31 @@ static int enic_open(struct net_device *netdev)
 		enic_vf_station_addr_set(enic, netdev->dev_addr);
 		enic_vf_station_sync_reset(enic);
 		vf_mac_added = true;
+
+		netif_addr_lock_bh(netdev);
+		vf_uc_count = enic_vf_addr_list_count(enic, &netdev->uc);
+		vf_mc_count = enic_vf_addr_list_count(enic, &netdev->mc);
+		netif_addr_unlock_bh(netdev);
+
+		vf_filter_flags = enic_rx_mode_to_pkt_filter(netdev,
+							     vf_uc_count,
+							     vf_mc_count);
+		if (enic_vf_uc_needs_promisc(vf_uc_count))
+			vf_filter_flags |= CMD_PFILTER_PROMISCUOUS;
+		err = enic_vf_set_pkt_filter(enic, vf_filter_flags,
+					     &vf_filter_applied);
+		if (err) {
+			netdev_err(netdev,
+				   "Failed to configure VF packet filter: %d\n",
+				   err);
+			goto err_out_disable_wq;
+		}
+		enic_vf_report_pkt_filter_denial(netdev, vf_filter_flags,
+						 vf_filter_applied);
 	}
 
-	enic_set_rx_mode(netdev);
+	if (!enic_is_sriov_vf_v2(enic))
+		enic_set_rx_mode(netdev);
 
 	netif_tx_wake_all_queues(netdev);
 
@@ -2622,6 +3057,7 @@ static int enic_stop(struct net_device *netdev)
 
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
 {
+	struct enic *enic = netdev_priv(netdev);
 	bool running = netif_running(netdev);
 	int err = 0;
 
@@ -2638,6 +3074,8 @@ static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
 		err = enic_open(netdev);
 		if (err)
 			return err;
+		if (enic_is_sriov_vf_v2(enic))
+			netif_rx_mode_schedule_update(netdev);
 	}
 
 	return 0;
@@ -3273,6 +3711,12 @@ static void enic_reset(struct work_struct *work)
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after reset: %d\n", err);
 		goto reset_out;
+	} else if (reopen && enic_is_sriov_vf_v2(enic)) {
+		/* Internal reset bypasses __dev_open(), which normally schedules the
+		 * asynchronous receive-mode upload after ndo_open. Schedule an update
+		 * after enic_reset_addr_lists() marked the lists unsynchronized.
+		 */
+		netif_rx_mode_schedule_update(enic->netdev);
 	}
 
 	/* A PF reopens its admin channel after the datapath and re-pushes link
@@ -3410,6 +3854,8 @@ static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after hang reset: %d\n", err);
 		goto hang_reset_out;
+	} else if (reopen && enic_is_sriov_vf_v2(enic)) {
+		netif_rx_mode_schedule_update(enic->netdev);
 	}
 
 	/* A PF reopens its admin channel after the datapath and re-pushes link
@@ -3693,6 +4139,30 @@ static const struct net_device_ops enic_netdev_dynamic_ops = {
 	.ndo_features_check	= enic_features_check,
 };
 
+static const struct net_device_ops enic_netdev_vf_v2_ops = {
+	.ndo_open		= enic_open,
+	.ndo_stop		= enic_stop,
+	.ndo_start_xmit		= enic_hard_start_xmit,
+	.ndo_get_stats64	= enic_get_stats,
+	.ndo_validate_addr	= eth_validate_addr,
+	.ndo_set_rx_mode_async	= enic_set_vf_rx_mode,
+	.ndo_set_mac_address	= enic_set_mac_address_dynamic,
+	.ndo_change_mtu		= enic_change_mtu,
+	.ndo_vlan_rx_add_vid	= enic_vlan_rx_add_vid,
+	.ndo_vlan_rx_kill_vid	= enic_vlan_rx_kill_vid,
+	.ndo_tx_timeout		= enic_tx_timeout,
+	.ndo_set_vf_port	= enic_set_vf_port,
+	.ndo_get_vf_port	= enic_get_vf_port,
+	.ndo_set_vf_mac		= enic_set_vf_mac,
+#ifdef CONFIG_NET_POLL_CONTROLLER
+	.ndo_poll_controller	= enic_poll_controller,
+#endif
+#ifdef CONFIG_RFS_ACCEL
+	.ndo_rx_flow_steer	= enic_rx_flow_steer,
+#endif
+	.ndo_features_check	= enic_features_check,
+};
+
 static const struct net_device_ops enic_netdev_ops = {
 	.ndo_open		= enic_open,
 	.ndo_stop		= enic_stop,
@@ -4377,7 +4847,9 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 */
 	enic->rx_coalesce_usecs = enic->tx_coalesce_usecs;
 
-	if (enic_is_dynamic(enic) || enic_is_sriov_vf(enic))
+	if (enic_is_sriov_vf_v2(enic))
+		netdev->netdev_ops = &enic_netdev_vf_v2_ops;
+	else if (enic_is_dynamic(enic) || enic_is_sriov_vf(enic))
 		netdev->netdev_ops = &enic_netdev_dynamic_ops;
 	else
 		netdev->netdev_ops = &enic_netdev_ops;
@@ -4541,9 +5013,12 @@ static void enic_remove(struct pci_dev *pdev)
 
 		/* Close the admin channel and unregister from the PF before
 		 * unregister_netdev() to prevent a late PF notification from
-		 * touching a netdev that is being torn down. VF_UNREGISTER is the
+		 * touching a netdev that is being torn down.  VF_UNREGISTER is the
 		 * protocol teardown operation: the PF removes all VF-requested
 		 * configuration, including the station address, before replying.
+		 * Detach first while holding RTNL so any running asynchronous
+		 * receive-mode update has completed and queued updates cannot enter
+		 * the mailbox callback.
 		 */
 		if (enic_is_sriov_vf_v2(enic)) {
 			enic_vf_admin_mac_quiesce(enic);

-- 
2.43.0

