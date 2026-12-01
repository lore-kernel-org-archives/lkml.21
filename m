Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112534;
	b=dtOg8NGhMPXE7dmZ7QQKAsAdskH61SOm4BiyzpT426xy0R1FRx0XNrMmshoMfUBbysBf
	 vbQdyNBL4dPGkTmfeW5irnLT//B9Ek/BxaIglWGaOBEjdSrosf/IZfWx1JzGh27lA5LcU
	 Vb9aV8xDRgcLoEXiITiX18Pl+ty2yj4Wij7a65VFIbsYIz4XuqeQrs7gZz+NTcT3MeKpD
	 ALs3TAEOLkQ//Bg6SB1+OACRuH6zG67iLEWifKQphfQZiySp7cCM6m5vmrghwS6tK6o/W
	 m4iWjxfOBAU9NRxsCSw3a1YdQEZD69XHVMSGx02EIhnFTAMKkemiIwAoIDfyjEvT6Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112534;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aluqj1hP4oy/fNSlVjYrWDVNu6YIjqb9Ab8hR5h5c14=;
	b=vV1Pt2CDqIh2gQdEng+4urqIiZsVYHCTjtt3AO4IrED81X0TFJumPJ8xOMt+/kNa3y1O
	 LbFARYVOmA4ekSrdD6CVWVrUMAWa6LtTjdym78y1ciaXqhUgsDlkpP16mj2piP3IM3Q/3
	 Iticom9mI65OQE6FwwsaAmdnFzNg60uzzezWvZ3GeET7NbpVm8kUTfsoLq89ACA6g5ErG
	 LFfWp6D79ZiTsX/ZmOPdHYH7/bKTxuDjRYbWJbZWjShkmb5Yr0+F0K/OG/xcmENcJjs8m
	 oBs0U0jQIY1WI3bUCXRXenQiIXtZVsZDvCVQQ14HmU7qHk5CROKZaaDoZQU3aFaX6NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deeproute.ai;
	spf=pass smtp.mailfrom=deeproute.ai;
	dkim=pass header.d=deeproute.ai header.i=@deeproute.ai header.a=rsa-sha256 header.s=selector1 header.b=tMzPKZ0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.109
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2109.outbound.protection.partner.outlook.cn [139.219.146.109])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7AA606A69E;
	Tue,  1 Dec 2026 08:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7AA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=deeproute.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deeproute.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deeproute.ai header.i=@deeproute.ai header.a=rsa-sha256 header.s=selector1 header.b=tMzPKZ0u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XaeHEMgYdrCWvLlT6zvEdvApUZ5P4snX18yWoxs7CJG5k0QwHKnhuHFE3W2TwEWBCGL4FuDxIxbTCl1Sv6jpymIeoBGsksUtklXErnlU7nEEV3gYrnMlj1LQ8sqfh0MUf0OkZuFPqshHrKzAxn9V37U5om4lveURR9I17+rv1IqYIU8MjCLbm9QtrAiES0FB73/d48IGYG3zt8wPxAOdyZBGm+/oa3eGlphBf9c2jSbP89oDmprr3Z05JuC0ESsOBzYz8BzUyEfYLckikZ9Hdizl0SD+fqTF4gBOd45vgoF+Hoh8a1IKvtG7TE/7ROpl899y97ZCOEY1qVGqS8GhHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aluqj1hP4oy/fNSlVjYrWDVNu6YIjqb9Ab8hR5h5c14=;
 b=QLMoAGnWv4uQCdl4obFjvWgqgL7PzmRA+vmDMBTEtEklTux5wYxquoORapqLcXp9/vsOfSXcSh3TUmzu4+oC6+s9gOvGVAW8aFVn7XS9DT9lxuB0HOpojguIHba77FllW5ze0MQro6VceIm+6XOgpmxDzWJU0E8lw9Li414K675OnT9SuVhoKrHhE2DjEoNcBmSFzVLHcgSom8ECi0ivMT1AM95rPCNcFL3hlSk8aPVSpe0l1aMBPTiRXH4ZHxP83vo/YGbTdAlylnA75/XredUv+wgGweMtt1ho5bSk8nyxnaPCL38GuD0jXLAMPvLK1tc4ixyOF6hwl5zFGtcZjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=deeproute.ai; dmarc=pass action=none header.from=deeproute.ai;
 dkim=pass header.d=deeproute.ai; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=deeproute.ai;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aluqj1hP4oy/fNSlVjYrWDVNu6YIjqb9Ab8hR5h5c14=;
 b=tMzPKZ0udTPJIw/ecY6TQekYqyYYaRiBpO3rl8PIeziLDBzLopM/ipdkxusC+ptvHXjL/Q6I4OuF1is158STc0PxTtuGp5ghuOi4Z8rypmWjT4XrAGoNnQ2nD1gAQDUjAfYoFTgfPQckwGvokC+67uqLOCLp/CFu8xnepu8fDLQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=deeproute.ai;
Received: from ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:a::9) by ZQZPR01MB1025.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:9::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Tue, 1 Dec
 2026 08:08:42 +0000
Received: from ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn
 ([fe80::2dda:e54d:5a3c:d686]) by
 ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn ([fe80::2dda:e54d:5a3c:d686%4])
 with mapi id 15.21.0639.015; Tue, 1 Dec 2026 08:08:42 +0000
From: Jingxuan Xie <jingxuanxie@deeproute.ai>
To: netdev@vger.kernel.org
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	=?UTF-8?q?=E9=9F=A9=E5=B0=91=E9=98=B3?= <shaoyanghan@deeproute.ai>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] af_packet: prepare the virtio header before reserving an RX frame
Date: Tue,  1 Dec 2026 08:08:29 +0000
Message-ID: <20261201080829.51019-1-jingxuanxie@deeproute.ai>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0013.CHNPR01.prod.partner.outlook.cn
 (10.43.110.214) To ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn (10.2.2.201)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQZPR01MB0980:EE_|ZQZPR01MB1025:EE_
X-MS-Office365-Filtering-Correlation-Id: 977e436d-390e-4e44-88d5-08df4f82503c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|52116014|376014|23010399003|38350700014|10067099003|56012099006|261022075727099003|261021123027099003|261021133027099003|261022115727099003|261021135927099003|261021130227099003|261021121427099003|261026130827099003|261026140227099003|261026135527099003|261026121527099003|261022105027099003|261028144727099003|261022113327099003|261102123227099003|261009223027099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	taJKKXq6gquDEaI2MTFNXC1N5afc4xL9+R/+HQ9dDF3d0i9aYLR0+LNO8CYR7lp9SDVjm468M73IjrQbR0hRbEi7eO+3mpRCMdF4lElSqqTJngnp8byMUtZBCv+g/E1bQZswsVdSEiW12iHlfN33mrcdIDkooeAKuzTiCSKv9mtfgjHd0SX/y1h1MNQXN7iOxFkTYIfB2u/ZJKttj58BnR8+JElLJikZ6300GEaJRlQBiAAcAvs7KTMIDrqAConkWkmU+IO8YU8I1+uSaaykfsynqgVU77RpI0Th1NSX9XmNJXYl8akXUEIM9E0UJbyZvBDmXu67voW5gTZT+w8BRiBU8ag73DXbaRMKWssR4JOzC8jN4WFDOYMHGTEZ+PHS2rKCrthvl5gNkK5gwjIHi2RgYnUDphFajWjBYPnWO1n1QcrWwSigJbrwhbsLVQjDehqkZ/7WXPD2J2cMpp851jU+6GQrwMwNmQxBRS2zoE3vB+Ordbwl6ED3Xq6srqt3Qo7GH+flI/x4vGW22pAauRQ9P0Ds0oFmg5lIhuoeQF9DK70iSPQF3V4+A2JBkq6/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(52116014)(376014)(23010399003)(38350700014)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021133027099003)(261022115727099003)(261021135927099003)(261021130227099003)(261021121427099003)(261026130827099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022113327099003)(261102123227099003)(261009223027099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8SwW+UT28WTl6PTLISVFAw/H/ZVDeUEycCx9ghyOM/90BmBNxv4kZLWey2Zz?=
 =?us-ascii?Q?JJq3/pwsQgZKxfTurW0bud5OAR51QI4nOXcOeZwRdzaC8Rzx251Gqb8g8kDS?=
 =?us-ascii?Q?TKNDvDs7CpZaHwMV9sKMRDt3B9ybxW3p23NjGmF3pYQWvSZMAKMdOYAMjsog?=
 =?us-ascii?Q?JFHR7mvcaXNLiiUKi9mHWyKjVOkfyF7Uj21HblEvUT30rnW1F0yha2JGoDFI?=
 =?us-ascii?Q?MsT3dUDbEbuyh7fAuNx+ka29AelPDPXpFdgyYUC+MnOOpMQywkw884SjBRJr?=
 =?us-ascii?Q?sei/insFFpy7j7WwHtgHVUlvUQ4+qRkqk3eKWbf8YsSBhkHZGEYIujYG7bAd?=
 =?us-ascii?Q?n+c87pTNKybjJyaXmzS99jKyRw+OjdNqCr17kWO8xdh0IXzRXr4VJV180Dht?=
 =?us-ascii?Q?s56OG17NWr8M6JVy0TWorveXM3JS2V9ojYF2Jxw2TCYTp4Ydh1pxYohkT6JU?=
 =?us-ascii?Q?5j2jkI2IIGRIGedlNaX0bpzV28p0JsL//xSQmHUW5BjyC8MDJJ8O+MUjHSuu?=
 =?us-ascii?Q?gKg6iJHHH5JZyxrvojZUvBhcJIU/XyaJ6eK+mUqEtJQnPU1s3HcpDfUgOAyW?=
 =?us-ascii?Q?X25XO/y6dIqBdbEV6iK3iQsWwQ9zRTVdkGCVy3Mq4Jsma1peLb5N4bzHWL1e?=
 =?us-ascii?Q?8KmEnE11aFZ6E2SplRRPheVJPsMLIeosCivAvSz6bvxrjxk46hTVK7BjME56?=
 =?us-ascii?Q?zyrIJbPfw5kgyn7/3SFiqMSnLJ0rOu/mKfdGasPeaGUS7Vt0QGhBh5ulAZdE?=
 =?us-ascii?Q?2UE0BCf2Ml8+osq0v+uZ29QwW1/VunS/MIvNO7+2f/1c2+ZpvKw5fDE7DbmL?=
 =?us-ascii?Q?eERu0Lmli8EkID8C2Ffbv7ivDIoHKf5/7tGHHiQAE7lRYDQEHLYRLTkxTDGp?=
 =?us-ascii?Q?tMpLnBpVZsFAF4R4jn2J5o5Mhr724r8NDMAYeynkRkLlPzPIinT3ruRyxq7V?=
 =?us-ascii?Q?6+xtnMXCBuBSGjFshjJYSsR2VrNtVO81rB5QyMh7npaJKd75Rp6JQr5yGAVO?=
 =?us-ascii?Q?ZjZA0v9UwArUtokRpdDUn2ua6W5pdeyN7nTE/piY65Huiw6kDbUbFmUnWnvj?=
 =?us-ascii?Q?c+tmaR2XSh0YIPhkx1M94O50r8RkXihwg/n8PscXzzab57GY1TvPSQRhoFaO?=
 =?us-ascii?Q?1z3h5glT1ToDg4/x8w1oDoCn58DUPN6jsgG3Nl8Zxq7nyGCvIienUC6kmBta?=
 =?us-ascii?Q?KLX9ld7V0ZDGK88bZTTPCwroT+UY8Ir+WbpnDXvhvye/jYjk66zmRTDQJWgo?=
 =?us-ascii?Q?+sWM8NLxBN5AJssCcwLNwln9upHd9No5osZw73o5Szo0bLTCJ4sDV4w9q9u3?=
 =?us-ascii?Q?3EmjkHNTEEL4q8wR9Cm1C4q7QoqOfqv0anoZBC1boWNut/Q73u3f8FuMIQFZ?=
 =?us-ascii?Q?s+EId1jt9D1JABeZTRZywZevVfp/xDWp023tf0eJGPYkTSrXTH92kmo9+/5B?=
 =?us-ascii?Q?xvTIIN5S2T5pfOe2DnH+RsXz6w+QYZmLk5ktD58T/3ARWLJVLudLqrotRSrQ?=
 =?us-ascii?Q?zbpNfYwLk1H7fYfB8NJ0JGDkVNAaT4zUBFRw2O9LdN7fLW3+/e9S+a2XJelA?=
 =?us-ascii?Q?io9vkRCa2m10VTWG4e8JrWqsnD1VVJoJDxFf4qxOWIKxX/zwfoRRyWH/zc7a?=
 =?us-ascii?Q?Tb33A5+uczNvQ9sKjZPigYMZtL1+fk/Ex/9JbWlO4OKzz/R5pOeB1oBq9cFp?=
 =?us-ascii?Q?Pu1XVvQl4NQWWaCE0Jg9Dmg6liLw1TR7tBCXBJ0EqxnRHnba4+aelj37v1Mn?=
 =?us-ascii?Q?9WZzaheiJw=3D=3D?=
X-OriginatorOrg: deeproute.ai
X-MS-Exchange-CrossTenant-Network-Message-Id: 977e436d-390e-4e44-88d5-08df4f82503c
X-MS-Exchange-CrossTenant-AuthSource: ZQZPR01MB0980.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:08:42.1944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: df535b4a-68e6-4339-a092-afa4f2c24fcc
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JjIzGPVk4JscTFOYRzkyUo49HgJH2O/XAWD9x2StctOVM3tGfbyxJF+AE/uSZzqdUoutycx97cqSd/nPEESx4tXVCcvpbl9JL0FjPzdgMbs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQZPR01MB1025

tpacket_rcv() calls virtio_net_hdr_from_skb() after reserving a ring
frame with packet_current_rx_frame(). On TPACKET_V3,
__packet_lookup_frame_in_block() -> prb_fill_curr_block() has already
incremented BLOCK_NUM_PKTS(pbd), advanced BLOCK_LEN(pbd) and
pkc->nxt_offset, updated pkc->prev, written ppd->tp_next_offset, and
executed prb_run_all_ft_ops() (setting tp_status, VLAN fields, and
tp_rxhash). If virtio_net_hdr_from_skb() then fails (for example, on an
unsupported GSO type such as SKB_GSO_UDP), tpacket_rcv() only calls
prb_clear_blk_fill_status() to release blk_fill_in_prog_lock and jumps
to drop_n_account.

None of that TPACKET_V3 block state is reverted. When the block later
retires, BLOCK_NUM_PKTS(pbd) still includes the dropped frame and exposes
an incomplete record with unpopulated (zero or stale) tp_len,
tp_snaplen, tp_mac, timestamps, and payload to userspace. Worse, if the
failing packet was the last frame in the block, prb_close_block() uses
pkc->prev to zero tp_next_offset and populates h1->ts_last_pkt from that
incomplete header's unpopulated or stale timestamps.

Found by code inspection while working on TPACKET_V3 block retirement.

Move virtio_net_hdr_from_skb() before spin_lock(&sk->sk_receive_queue.lock)
into a stack virtio_net_hdr (after the snaplen < 0 clamps that clear
vnet_hdr_sz), and jump to a new drop_n_account_unlocked label right
after spin_unlock(&sk->sk_receive_queue.lock) on error. This preserves
tp_drops accounting, sk_data_ready(), copy_skb cleanup, drop reason, and
skb_head/skb_len restoration without reserving a frame or dirtying ring
memory. Copy the prepared header into the reserved frame with memcpy()
after packet_current_rx_frame() and rx_owner_map checks succeed, keeping
virtio_net_hdr_from_skb() outside the receive queue lock.

The unpopulated TPACKET_V3 frame and ts_last_pkt corruption were
reproduced on an unmodified kernel (without kernel instrumentation) in
ARM64 QEMU (with KASAN and lockdep) by injecting a VIRTIO_NET_HDR_GSO_UDP
packet via IFF_TAP | IFF_VNET_HDR, and confirmed resolved after applying
this fix across TPACKET_V3 (failing-only and mixed blocks,
PACKET_VNET_HDR and PACKET_VNET_HDR_SZ), TPACKET_V2 (normal and
truncated copy_skb paths, unshared and shared skb), plus psock_tpacket
and psock_fanout selftests.

Fixes: 58d19b19cd99 ("packet: vnet_hdr support for tpacket_rcv")
Signed-off-by: Jingxuan Xie <jingxuanxie@deeproute.ai>
---
Split out from the earlier RFC v2 series as a standalone net fix:
https://lore.kernel.org/r/20261030081704.251652-2-jingxuanxie@deeproute.ai

Changes since RFC v2 1/2:
- Add drop_n_account_unlocked label and jump there instead of open-coding
  drop accounting on virtio_net_hdr_from_skb() failure.
- Expand commit message with exact TPACKET_V3 block state left un-reverted
  and impact on userspace readers and ts_last_pkt.
- Add Fixes: tag and rebase onto latest net/main.

 net/packet/af_packet.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e0ebd0627..c93a7ff7b 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2289,6 +2289,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct ne=
t_device *dev,
 	unsigned short macoff, hdrlen;
 	unsigned int netoff;
 	struct sk_buff *copy_skb =3D NULL;
+	struct virtio_net_hdr vnet_hdr;
 	struct timespec64 ts;
 	__u32 ts_status;
 	unsigned int slot_id =3D 0;
@@ -2395,6 +2396,10 @@ static int tpacket_rcv(struct sk_buff *skb, struct n=
et_device *dev,
 			vnet_hdr_sz =3D 0;
 		}
 	}
+	if (vnet_hdr_sz &&
+	    virtio_net_hdr_from_skb(skb, &vnet_hdr, vio_le(), true, 0))
+		goto drop_n_account_unlocked;
+
 	spin_lock(&sk->sk_receive_queue.lock);
 	h.raw =3D packet_current_rx_frame(po, skb,
 					TP_STATUS_KERNEL, (macoff+snaplen));
@@ -2408,16 +2413,9 @@ static int tpacket_rcv(struct sk_buff *skb, struct n=
et_device *dev,
 		__set_bit(slot_id, po->rx_ring.rx_owner_map);
 	}
=20
-	if (vnet_hdr_sz &&
-	    virtio_net_hdr_from_skb(skb, h.raw + macoff -
-				    sizeof(struct virtio_net_hdr),
-				    vio_le(), true, 0)) {
-		if (po->tp_version <=3D TPACKET_V2)
-			__clear_bit(slot_id, po->rx_ring.rx_owner_map);
-		else
-			prb_clear_blk_fill_status(&po->rx_ring);
-		goto drop_n_account;
-	}
+	if (vnet_hdr_sz)
+		memcpy(h.raw + macoff - sizeof(vnet_hdr), &vnet_hdr,
+		       sizeof(vnet_hdr));
=20
 	if (po->tp_version <=3D TPACKET_V2) {
 		packet_increment_rx_head(po, &po->rx_ring);
@@ -2550,6 +2548,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct ne=
t_device *dev,
=20
 drop_n_account:
 	spin_unlock(&sk->sk_receive_queue.lock);
+drop_n_account_unlocked:
 	atomic_inc(&po->tp_drops);
 	drop_reason =3D SKB_DROP_REASON_PACKET_SOCK_ERROR;
=20

base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
--=20
2.25.1

