Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667501;
	b=mW6rdf/m8Ju2SGR7mlLc60atnUKRtvhIaz7PbG61I2iRsSleBcAjmDC2XlzYZPNHLFIw
	 5L7ChbrY1D/KbL4SjBZ9py11lcAPIRl2LTC1P4dHOhXLew5eW7BI9AQPf/t4N8xU36XVy
	 EqXAdMN698WCbLWTlYoZ0NoLkS8Ry3QCuAlXs7dFfzo5OnjjVrtsar8f/d4XQHCVg6+1w
	 h/WsTqLTScJY7gOwHMGNBut1AoPTwAMbbhIp/5pHszI551raoT/KXDb4V6jBrhMYQnZJk
	 riSa2tahbm644VGSL7r+3/fOtwkotfbEBV/nP5JP7ECZl6piR+BAtQdSBv/OA7zxmUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667501;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fK8dsWjwLfagykXur8NWKpAl3B+Ktt3uUgstnUyIkTI=;
	b=4/X/ttXu2Vc1mpu68oAHtVMnKC5qrf5BX4ZtYC9Uqh6qhLxbbs2cGUVoqv2314arLG4D
	 R30AJFAneNWp/6MxGxAOatey/qYrn1pygi7u9uqpbojHDshAGZcHKf4tFmIvMHCD1gtJf
	 jiHLuiDmvu2TI3k+0VG67rwtfe5HK/8ennpBzG17M2mPml8gglceOCXn8kjIBty1VPn5W
	 gf3hUzsb7bCxbV/1JCAlxUdDTVlWPlTj5ctNfJSYxB1wxLYRvLJmg+uvk/DVJcYkbII5J
	 MEjqMcGyIDLHCttTuowWzXCbsVYN/xp2cLVWUHrtMzwdCCO5PWfNN5vak/NA+DeghvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XO+4A6tP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.18
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013018.outbound.protection.outlook.com [40.93.201.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511FA606A684;
	Mon,  7 Dec 2026 18:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511FA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XO+4A6tP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WTRNq2WY7aWy4jX4rFKTQRhwHVmDJdmG9LuSk8FuMD6NR8TEtbK+08H8mFmXrSvKYv3s1JbnrNskjOkzlvljcGnnICb2JMux/roaz5gsTMEsZKSpkf0vpAZTMVkpD6ccuC0Pw9EWBR+jsq258OL890mX5gQe92QHNbBWp7C0xDFgdD30C9tsni2jckabaHiQUNgnJWQyfrSXTjXntNXBOChAO0Pu5+/FzGbe0+jUZvLkzE3/emayr7kCTq76h4P3ANnB15KnmeaQKAgyOcNspGMQSExdyGQdYfN0CQPX/uVCeS5/lJiiigoZNGALbK5ghbgxY0NKqRMmgAUNJwYBJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fK8dsWjwLfagykXur8NWKpAl3B+Ktt3uUgstnUyIkTI=;
 b=vuZBjdXk77I7G/uwmQKwpi5xZcrurOonlfRzG8n2t3p6Syook0iUQkyTTrzv0OKYmBkrdJldxjl+//xJsShSiwffFgtI3NwA5J4zOrb/oLxEVQ2Aioea/14PPeFpviFyXhVpO8GphYfHMMaDc/CzZOR0n/LJz2yiRtPV0b1xjqX8CCZ866EtrMPo8nPy4in5EecFRrEr893kl8K0E/FMzrxmbCmguG++j7bpHWZ+Hu0ZPx/TrJn5xGHKWCBU7M9cfHqcHl8r81lA85hAdlM0OULbuFPB9JUbrS4LnaHNf74xYVCKJE4Ttfph6638yx3L43c3kdmaCUhOpx4EJ2P7fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fK8dsWjwLfagykXur8NWKpAl3B+Ktt3uUgstnUyIkTI=;
 b=XO+4A6tPsHVl/ezWCVI547BCkXOrUu3KR+iD96Lp/z2d7a4luQsg6pP+gMr22s7LjsKRxl7HfNzyUY9L5H+mJRMm6lSMHH2elPmfe4rEbyvkZKtXd2xrbxDI1TQ1ngbDNvH/taZpvZUDY6Ub3K23rn9YEjw7CVyxUDVFaOO3dpY=
Received: from CH0P220CA0029.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::17)
 by DM3PR12MB9352.namprd12.prod.outlook.com (2603:10b6:0:4a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:18:07 +0000
Received: from BL2PEPF000352D6.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::aa) by CH0P220CA0029.outlook.office365.com
 (2603:10b6:610:ef::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Mon, 7
 Dec 2026 18:18:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL2PEPF000352D6.mail.protection.outlook.com (10.167.254.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:18:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:04 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:03 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:17:58 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Mon, 7 Dec 2026 23:47:35 +0530
Subject: [RFC PATCH net-next 1/4] net/sched: add act_tss for TSN per-stream
 transmit scheduling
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
Message-ID: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-1-a984b1f35bbf@amd.com>
References: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-0-a984b1f35bbf@amd.com>
In-Reply-To: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-0-a984b1f35bbf@amd.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, Nagadheeraj Rottela
	<nagadheeraj.rottela@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
	<neelisrinivas18@gmail.com>
CC: <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	Srinivas Neeli <srinivas.neeli@amd.com>, <git@amd.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D6:EE_|DM3PR12MB9352:EE_
X-MS-Office365-Filtering-Correlation-Id: ca04d45a-eed0-4217-9aa5-08df548e6fe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|36860700016|1800799024|11063799006|6133799003|261009223027099003|3023799007|921020|22082099003|18002099003|56012099006|261028144727099003|10067099003|261102123227099003|261022113327099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	0eWBDnsR5IBw3NLzKYpu/JQZa1xY9hupNTjnV1Ln9ae0+SaKl2silw7Q6sTPmZNbOvSjUJjVCRhmDOWWKL99w0RIBYEbuIo8572brTxxNH/RF8jDQZ1yYK7+IvtZ7g0CFx890nbx2YXioVqC4KdMy0a270g1PIKHzdnJlHTsn3oLUPeDvHQvu/nux4areqZu7MlANxgHKHa0obL8x1EN2LCruEP8lAOuplcsUh9MD/cPBJ7Vve9EsmWUdSTcRWku9J4juz6ZKh60f6oH5vU89FvRZKlJyho+Sb2ar3EFHxJZyzjIQbHDhP5YfJtwN1RB9i02kprZrxfHc75egyayOztLbuBnbXlsAe5wKScMVjrQwSo607hf6qSCQTmVuk5AJf86g3VSck29FMHaUHmTJ/qqqCS9wZfYRJbkQyVskebfE5Wi7IOKmXh2clitYqq0Whjxik3LwKFAsflYDDXqNcN7tqI0Ym4t09uh/3Uz/msjgZpzsTiZn66AqpO5MPmArdCkaC1nWQKmnBvzVGK8UxMU/+K/ODsijolfhgsJHHRCGHLvJ1x1K4QpWYiOwMDO1NUnRGAtA9AnYnLqJMnReBrmulAgBA9u8Uz/cLJnxW1IPhTfkRe13L4+Bm+bblTZk5LtHVhpU0YU+hlqJJSPjGidlpJ7MdMWWydDoRcBoEsSrpr5x7VeQTaSRgQ+mFsQ+mk2mKacZqCaQrruMLXrOqQnUA9whtL/ls+wach/SwI3N4bVcQkYEK86InmUukZt
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261022113327099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TxwhECF5QnSZc+w541JnHqhxNg0cHeWLOjsJrWxx5hv6ePZgferfdqNUhuLVZ3MtJ/kCK1JHTwG6Z5t2PBbegZllBEBquwue/kzco38gd/mPwwMAva9jG7nFvBNmFL3NH5TRB/FhTd7PlAZy5m+1xVdp8fOU0KR+zJ1nfNTlfnF8TeRUsFNz8xur/TsLjQV5sEDXjW0E2jSz9FGqdXHnwlyIz3aCk0/SOAz0YQGdYg8cFiK5CQXotPu9KhODF4W2J6eubR/V0OBdFyc5Ooq+hwllsB6ahwM2oLM3uxO6fmaDK/GkC7C4Opk2SBOhNKt0hNCM795vaT6VPhSYXT39NIiU2b+indX+Didm4CLwMTIQI58K7l9k1r/M7iHimKR+ELG9Nwjyg30E/3vrN6Y33c19AAHqcidVDTD1xCfisDy5otMTF2sSRhZQd91u5Zd0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:18:04.8543
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca04d45a-eed0-4217-9aa5-08df548e6fe0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9352

Some TSN endpoint hardware schedules transmission per stream. Each
stream is programmed with a period and an offset, and the hardware
holds the stream's frames and transmits them at that offset in every
period, without software involvement per frame.

The existing TC offloads do not describe recurring per-stream transmit
schedules.

Add act_tss, a tc action that carries the per-stream transmit schedule
of a time-aware Talker as defined by the TSN configuration of IEEE
802.1Q-2022 (clause 46, introduced by 802.1Qcc-2018), and passes it to
drivers through the new FLOW_ACTION_TSS entry. TSS (Time-aware Stream
Scheduling) is a name chosen for this action, not an 802.1Q term.
Annex U.1.3 (informative) describes the per-stream scheduling Talker
it targets. The classifier match identifies the stream and its traffic
class, for example the destination MAC address, VLAN ID and VLAN
priority of the DataFrameSpecification (46.2.3.4).

The action carries the following Talker values:

  Interval (46.2.3.5.1): the stream period, mandatory. 802.1Q defines
  it as a rational number of seconds, the same type it uses for the
  gate cycle time (8.6.9.4.3), so it is carried as u64 nanoseconds like
  the act_gate and taprio cycle times.

  TimeAwareOffset (46.2.5.3.5): the transmit offset after the start of
  each interval, mandatory, u32 nanoseconds as in 802.1Q. It must be
  smaller than Interval.

  MaxFramesPerInterval (46.2.3.5.2): maximum number of frames
  transmitted in each interval, starting at TimeAwareOffset. Optional,
  default one.

  MaxFrameSize (46.2.3.5.3): maximum frame size in bytes excluding
  media framing overhead. 802.1Q lists it as a required element of the
  TrafficSpecification, the Talker's promise used to allocate
  resources (46.2.3.5). The action makes it optional. If it is not
  given, FLOW_ACTION_TSS reports 0 and drivers use the device MTU.
  Drivers whose per-interval capacity depends on the frame size use
  it, together with MaxFramesPerInterval, to validate the schedule.

Intervals are referenced to the PTP time of the device (TAI): they
start at whole multiples of Interval from the PTP epoch (46.2.3.5.1).
There is no separate base time. TimeAwareOffset alone sets the phase
of the stream within the interval.

802.1Q defines MaxFramesPerInterval and MaxFrameSize as uint16. They
are u32 netlink attributes, and the policy limits them to 1..65535.
Hardware-specific limits are reported by the driver through extack.

TSS does not implement software timed release. Set skip_sw on the
filter so it is installed only if a driver accepts the offload.

Replacing an action that is bound to a filter is rejected because the
new values would not reach the hardware rule. Replace the filter instead.

The UAPI adds TCA_ID_TSS and the TCA_TSS_INTERVAL,
TCA_TSS_TIME_AWARE_OFFSET, TCA_TSS_MAX_FRAMES and TCA_TSS_MAX_FRAME_SIZE
attributes.

Example: schedule the stream to 00:0a:35:00:01:01, VLAN 4, PCP 7 with
a 1 ms interval (1000000 ns) and an 875 us offset (875000 ns), at most
one frame per interval:

  tc qdisc add dev eth0 clsact
  tc filter add dev eth0 egress protocol 802.1Q flower skip_sw \
      dst_mac 00:0a:35:00:01:01 vlan_id 4 vlan_prio 7 \
      action tss interval 1000000 time_aware_offset 875000 \
          max_frames 1

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 include/net/flow_offload.h         |   7 +
 include/net/tc_act/tc_tss.h        |  47 ++++++
 include/uapi/linux/pkt_cls.h       |   1 +
 include/uapi/linux/tc_act/tc_tss.h |  47 ++++++
 net/sched/Kconfig                  |  17 ++
 net/sched/Makefile                 |   1 +
 net/sched/act_tss.c                | 338 +++++++++++++++++++++++++++++++++++++
 7 files changed, 458 insertions(+)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee14308..ebeb937652f4 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -179,6 +179,7 @@ enum flow_action_id {
 	FLOW_ACTION_MPLS_MANGLE,
 	FLOW_ACTION_GATE,
 	FLOW_ACTION_PPPOE_PUSH,
+	FLOW_ACTION_TSS,
 	FLOW_ACTION_JUMP,
 	FLOW_ACTION_PIPE,
 	FLOW_ACTION_VLAN_PUSH_ETH,
@@ -329,6 +330,12 @@ struct flow_action_entry {
 		struct {				/* FLOW_ACTION_PPPOE_PUSH */
 			u16		sid;
 		} pppoe;
+		struct {				/* FLOW_ACTION_TSS */
+			u64		interval;          /* ns, 802.1Q Interval */
+			u32		time_aware_offset; /* ns, 802.1Q TimeAwareOffset */
+			u16		max_frames;        /* MaxFramesPerInterval */
+			u16		max_frame_size;    /* bytes, 0 = device MTU */
+		} tss;
 	};
 	struct flow_action_cookie *user_cookie; /* user defined action cookie */
 };
diff --git a/include/net/tc_act/tc_tss.h b/include/net/tc_act/tc_tss.h
new file mode 100644
index 000000000000..94131ca248ad
--- /dev/null
+++ b/include/net/tc_act/tc_tss.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Kernel-internal definitions for the Time-aware Stream Scheduling (TSS)
+ * tc action (IEEE 802.1Q-2022 46.2.3.5 and 46.2.5.3.5).
+ */
+
+#ifndef __NET_TC_TSS_H
+#define __NET_TC_TSS_H
+
+#include <net/act_api.h>
+#include <linux/tc_act/tc_tss.h>
+
+struct tcf_tss_params {
+	u64	interval;		/* ns - Interval */
+	u32	time_aware_offset;	/* ns into interval - TimeAwareOffset */
+	u16	max_frames;		/* MaxFramesPerInterval */
+	u16	max_frame_size;		/* bytes, 0 = device MTU - MaxFrameSize */
+};
+
+struct tcf_tss {
+	struct tc_action	common;
+	struct tcf_tss_params	params;
+};
+
+#define to_tss(a) ((struct tcf_tss *)(a))
+
+static inline u64 tcf_tss_interval(const struct tc_action *a)
+{
+	return to_tss(a)->params.interval;
+}
+
+static inline u32 tcf_tss_time_aware_offset(const struct tc_action *a)
+{
+	return to_tss(a)->params.time_aware_offset;
+}
+
+static inline u16 tcf_tss_max_frames(const struct tc_action *a)
+{
+	return to_tss(a)->params.max_frames;
+}
+
+static inline u16 tcf_tss_max_frame_size(const struct tc_action *a)
+{
+	return to_tss(a)->params.max_frame_size;
+}
+
+#endif /* __NET_TC_TSS_H */
diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 28d94b11d1aa..4209855b84e3 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -139,6 +139,7 @@ enum tca_id {
 	TCA_ID_MPLS,
 	TCA_ID_CT,
 	TCA_ID_GATE,
+	TCA_ID_TSS,
 	/* other actions go here */
 	__TCA_ID_MAX = 255
 };
diff --git a/include/uapi/linux/tc_act/tc_tss.h b/include/uapi/linux/tc_act/tc_tss.h
new file mode 100644
index 000000000000..b5e3c44c48a5
--- /dev/null
+++ b/include/uapi/linux/tc_act/tc_tss.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.0+ WITH Linux-syscall-note */
+/*
+ * TC action for Time-aware Stream Scheduling (TSS).
+ *
+ * Carries the per-stream values an IEEE 802.1Q-2022 time-aware Talker
+ * applies in its datapath. Interval, MaxFramesPerInterval and MaxFrameSize
+ * come from the Talker TrafficSpecification (46.2.3.5). TimeAwareOffset
+ * comes from the Status InterfaceConfiguration (46.2.5.3.5). Intervals
+ * align to the PTP epoch (46.2.3.5.1). Annex U.1.3 (informative) describes
+ * the per-stream scheduling Talker this action targets.
+ *
+ * The action is hardware only. It must be created with TCA_ACT_FLAGS_SKIP_SW
+ * and used in a classifier with TCA_CLS_FLAGS_SKIP_SW.
+ */
+
+#ifndef __LINUX_TC_TSS_H
+#define __LINUX_TC_TSS_H
+
+#include <linux/pkt_cls.h>
+
+struct tc_tss {
+	tc_gen;
+};
+
+enum {
+	TCA_TSS_UNSPEC,
+	TCA_TSS_TM,			/* struct tcf_t */
+	TCA_TSS_PARAMS,			/* struct tc_tss */
+	TCA_TSS_PAD,
+	TCA_TSS_INTERVAL,		/* u64, ns: Interval */
+	TCA_TSS_TIME_AWARE_OFFSET,	/* u32, ns after interval start:
+					 * TimeAwareOffset
+					 */
+	TCA_TSS_MAX_FRAMES,		/* u32, 1..65535: MaxFramesPerInterval,
+					 * default 1
+					 */
+	TCA_TSS_MAX_FRAME_SIZE,		/* u32, 1..65535 bytes excluding
+					 * preamble, header, VLAN tag, CRC
+					 * and IFG: MaxFrameSize. Optional,
+					 * the device MTU applies when absent
+					 */
+	__TCA_TSS_MAX,
+};
+
+#define TCA_TSS_MAX (__TCA_TSS_MAX - 1)
+
+#endif /* __LINUX_TC_TSS_H */
diff --git a/net/sched/Kconfig b/net/sched/Kconfig
index 6ddff028b81a..7706ec7f8a17 100644
--- a/net/sched/Kconfig
+++ b/net/sched/Kconfig
@@ -939,6 +939,23 @@ config NET_ACT_GATE
 	  To compile this code as a module, choose M here: the
 	  module will be called act_gate.
 
+config NET_ACT_TSS
+	tristate "Time-aware Stream Scheduling (TSS) tc action"
+	depends on NET_CLS_ACT
+	help
+	  Say Y here to enable the TSS tc action for IEEE 802.1Q-2022
+	  per-stream time-aware TX scheduling. The action carries the Talker
+	  values Interval, TimeAwareOffset, MaxFramesPerInterval and the
+	  optional MaxFrameSize. It is intended for hardware offload on
+	  devices that support per-stream time-triggered TX such as TSN
+	  endpoint hardware. The action is hardware only and has no software
+	  fallback. Set skip_sw on the filter. The TC core passes this flag
+	  to actions created inline with the filter.
+
+	  If unsure, say N.
+	  To compile this code as a module, choose M here: the
+	  module will be called act_tss.
+
 config NET_IFE_SKBMARK
 	tristate "Support to encoding decoding skb mark on IFE action"
 	depends on NET_ACT_IFE
diff --git a/net/sched/Makefile b/net/sched/Makefile
index 5078ea84e6ad..17da3205018d 100644
--- a/net/sched/Makefile
+++ b/net/sched/Makefile
@@ -31,6 +31,7 @@ obj-$(CONFIG_NET_IFE_SKBTCINDEX)	+= act_meta_skbtcindex.o
 obj-$(CONFIG_NET_ACT_TUNNEL_KEY)+= act_tunnel_key.o
 obj-$(CONFIG_NET_ACT_CT)	+= act_ct.o
 obj-$(CONFIG_NET_ACT_GATE)	+= act_gate.o
+obj-$(CONFIG_NET_ACT_TSS)	+= act_tss.o
 obj-$(CONFIG_NET_SCH_FIFO)	+= sch_fifo.o
 obj-$(CONFIG_NET_SCH_HTB)	+= sch_htb.o
 obj-$(CONFIG_NET_SCH_HFSC)	+= sch_hfsc.o
diff --git a/net/sched/act_tss.c b/net/sched/act_tss.c
new file mode 100644
index 000000000000..4afed09f98df
--- /dev/null
+++ b/net/sched/act_tss.c
@@ -0,0 +1,338 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Time-aware Stream Scheduling (TSS) tc action.
+ *
+ * Carries the per-stream values of an IEEE 802.1Q-2022 time-aware Talker:
+ *
+ *   Interval             - stream period in ns (46.2.3.5.1)
+ *   TimeAwareOffset      - TX offset in ns into the interval (46.2.5.3.5)
+ *   MaxFramesPerInterval - maximum frames per interval, default 1 (46.2.3.5.2)
+ *   MaxFrameSize         - optional maximum frame size in bytes, the device
+ *                          MTU when unset (46.2.3.5.3)
+ *
+ * Annex U.1.3 (informative) describes the per-stream scheduling Talker this
+ * action targets. The schedule is implemented only by hardware offload, so
+ * the action is hardware only and must be created with skip_sw, like the
+ * receive side queue_mapping of act_skbedit. A filter carrying it is then
+ * installed only if a driver accepts the offload.
+ */
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/rtnetlink.h>
+#include <linux/skbuff.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <net/act_api.h>
+#include <net/netlink.h>
+#include <net/pkt_cls.h>
+#include <net/tc_act/tc_tss.h>
+
+static struct tc_action_ops act_tss_ops;
+
+/* 802.1Q defines MaxFramesPerInterval and MaxFrameSize as uint16. */
+static const struct netlink_range_validation tss_u16_range = {
+	.min = 1,
+	.max = U16_MAX,
+};
+
+static const struct nla_policy tss_policy[TCA_TSS_MAX + 1] = {
+	[TCA_TSS_PARAMS]		= NLA_POLICY_EXACT_LEN(sizeof(struct tc_tss)),
+	[TCA_TSS_INTERVAL]		= NLA_POLICY_MIN(NLA_U64, 1),
+	[TCA_TSS_TIME_AWARE_OFFSET]	= { .type = NLA_U32 },
+	[TCA_TSS_MAX_FRAMES]		= NLA_POLICY_FULL_RANGE(NLA_U32, &tss_u16_range),
+	[TCA_TSS_MAX_FRAME_SIZE]	= NLA_POLICY_FULL_RANGE(NLA_U32, &tss_u16_range),
+};
+
+static int tcf_tss_init(struct net *net, struct nlattr *nla,
+			struct nlattr *est, struct tc_action **a,
+			struct tcf_proto *tp, u32 flags,
+			struct netlink_ext_ack *extack)
+{
+	struct tc_action_net *tn = net_generic(net, act_tss_ops.net_id);
+	u16 max_frames = 1, max_frame_size = 0;
+	bool bind = flags & TCA_ACT_FLAGS_BIND;
+	struct nlattr *tb[TCA_TSS_MAX + 1];
+	struct tcf_chain *goto_ch = NULL;
+	struct tcf_tss_params *p;
+	u32 time_aware_offset;
+	struct tcf_tss *tact;
+	struct tc_tss *parm;
+	bool exists = false;
+	int ret = 0, err;
+	u64 interval;
+	u32 index;
+
+	if (!nla) {
+		NL_SET_ERR_MSG_MOD(extack, "TSS action requires attributes");
+		return -EINVAL;
+	}
+
+	/* The TC core passes the filter's skip_sw flag to inline actions. */
+	if (!(flags & TCA_ACT_FLAGS_SKIP_SW)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TSS action is hardware only, use skip_sw");
+		return -EOPNOTSUPP;
+	}
+
+	err = nla_parse_nested(tb, TCA_TSS_MAX, nla, tss_policy, extack);
+	if (err < 0)
+		return err;
+
+	if (!tb[TCA_TSS_PARAMS]) {
+		NL_SET_ERR_MSG_MOD(extack, "Missing TSS params");
+		return -EINVAL;
+	}
+	parm = nla_data(tb[TCA_TSS_PARAMS]);
+	index = parm->index;
+
+	/*
+	 * The action attaches a schedule to the stream and makes no verdict
+	 * on its frames, so pipe is the only meaningful control action.
+	 */
+	if (parm->action != TC_ACT_PIPE) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TSS action supports only the pipe control action");
+		return -EOPNOTSUPP;
+	}
+
+	err = tcf_idr_check_alloc(tn, &index, a, bind);
+	if (err < 0)
+		return err;
+	exists = err;
+	if (exists && bind)
+		return ACT_P_BOUND;
+
+	if (!exists) {
+		ret = tcf_idr_create_from_flags(tn, index, est, a,
+						&act_tss_ops, bind, flags);
+		if (ret) {
+			tcf_idr_cleanup(tn, index);
+			return ret;
+		}
+		ret = ACT_P_CREATED;
+	} else if (!(flags & TCA_ACT_FLAGS_REPLACE)) {
+		tcf_idr_release(*a, bind);
+		return -EEXIST;
+	} else if (atomic_read(&(*a)->tcfa_bindcnt) > 0) {
+		/*
+		 * The schedule of a bound action lives in the hardware rule of
+		 * its filter, and a standalone action replace does not reach
+		 * it. Changing it requires replacing the filter.
+		 */
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TSS action is bound to a filter, replace the filter instead");
+		tcf_idr_release(*a, bind);
+		return -EBUSY;
+	}
+
+	err = tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);
+	if (err < 0)
+		goto release_idr;
+
+	tact = to_tss(*a);
+
+	/* Validate into locals first so a failed replace leaves params intact. */
+	if (!tb[TCA_TSS_TIME_AWARE_OFFSET]) {
+		NL_SET_ERR_MSG_MOD(extack, "Missing TSS time_aware_offset");
+		err = -EINVAL;
+		goto release_idr;
+	}
+	if (!tb[TCA_TSS_INTERVAL]) {
+		NL_SET_ERR_MSG_MOD(extack, "Missing TSS interval");
+		err = -EINVAL;
+		goto release_idr;
+	}
+	time_aware_offset = nla_get_u32(tb[TCA_TSS_TIME_AWARE_OFFSET]);
+	interval = nla_get_u64(tb[TCA_TSS_INTERVAL]);
+
+	/*
+	 * The policy enforces the 802.1Q uint16 range of MaxFramesPerInterval
+	 * and MaxFrameSize, and a non-zero Interval. Hardware specific limits
+	 * are enforced by the offloading driver on FLOW_ACTION_TSS handling.
+	 */
+	if (tb[TCA_TSS_MAX_FRAMES])
+		max_frames = nla_get_u32(tb[TCA_TSS_MAX_FRAMES]);
+	if (tb[TCA_TSS_MAX_FRAME_SIZE])
+		max_frame_size = nla_get_u32(tb[TCA_TSS_MAX_FRAME_SIZE]);
+
+	if (time_aware_offset >= interval) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "time_aware_offset must be less than interval");
+		err = -EINVAL;
+		goto release_idr;
+	}
+
+	/* Commit under tcf_lock, consistent with the read side in tcf_tss_dump(). */
+	spin_lock_bh(&tact->tcf_lock);
+	p = &tact->params;
+	p->interval          = interval;
+	p->time_aware_offset = time_aware_offset;
+	p->max_frames        = max_frames;
+	p->max_frame_size    = max_frame_size;
+	goto_ch = tcf_action_set_ctrlact(*a, parm->action, goto_ch);
+	spin_unlock_bh(&tact->tcf_lock);
+
+	if (goto_ch)
+		tcf_chain_put_by_act(goto_ch);
+
+	return ret;
+
+release_idr:
+	if (goto_ch)
+		tcf_chain_put_by_act(goto_ch);
+	tcf_idr_release(*a, bind);
+	return err;
+}
+
+/*
+ * The action is created with skip_sw only, so the software datapath does
+ * not run it (tcf_action_exec() skips skip_sw actions). Keep a minimal
+ * implementation that updates statistics and returns the control action.
+ */
+static int tcf_tss_act(struct sk_buff *skb, const struct tc_action *a,
+		       struct tcf_result *res)
+{
+	struct tcf_tss *tss = to_tss(a);
+	int action = READ_ONCE(tss->tcf_action);
+
+	tcf_lastuse_update(&tss->tcf_tm);
+	tcf_action_update_bstats(&tss->common, skb);
+
+	if (action == TC_ACT_SHOT)
+		tcf_action_inc_drop_qstats(&tss->common);
+
+	return action;
+}
+
+static int tcf_tss_dump(struct sk_buff *skb, struct tc_action *a,
+			int bind, int ref)
+{
+	unsigned char *b = skb_tail_pointer(skb);
+	struct tcf_tss *tact = to_tss(a);
+	struct tcf_tss_params *p = &tact->params;
+	struct tc_tss opt = {
+		.index   = tact->tcf_index,
+		.refcnt  = refcount_read(&tact->tcf_refcnt) - ref,
+		.bindcnt = atomic_read(&tact->tcf_bindcnt) - bind,
+	};
+	struct tcf_t t;
+
+	spin_lock_bh(&tact->tcf_lock);
+	opt.action = tact->tcf_action;
+
+	if (nla_put(skb, TCA_TSS_PARAMS, sizeof(opt), &opt))
+		goto nla_put_failure;
+
+	if (nla_put_u64_64bit(skb, TCA_TSS_INTERVAL, p->interval, TCA_TSS_PAD))
+		goto nla_put_failure;
+
+	if (nla_put_u32(skb, TCA_TSS_TIME_AWARE_OFFSET, p->time_aware_offset))
+		goto nla_put_failure;
+
+	if (nla_put_u32(skb, TCA_TSS_MAX_FRAMES, p->max_frames))
+		goto nla_put_failure;
+
+	if (p->max_frame_size &&
+	    nla_put_u32(skb, TCA_TSS_MAX_FRAME_SIZE, p->max_frame_size))
+		goto nla_put_failure;
+
+	tcf_tm_dump(&t, &tact->tcf_tm);
+	if (nla_put_64bit(skb, TCA_TSS_TM, sizeof(t), &t, TCA_TSS_PAD))
+		goto nla_put_failure;
+
+	spin_unlock_bh(&tact->tcf_lock);
+	return skb->len;
+
+nla_put_failure:
+	spin_unlock_bh(&tact->tcf_lock);
+	nlmsg_trim(skb, b);
+	return -1;
+}
+
+static size_t tcf_tss_get_fill_size(const struct tc_action *act)
+{
+	return nla_total_size(sizeof(struct tc_tss)) +
+	       nla_total_size_64bit(sizeof(u64)) +
+	       3 * nla_total_size(sizeof(u32));
+}
+
+static int tcf_tss_offload_act_setup(struct tc_action *act, void *entry_data,
+				     u32 *index_inc, bool bind,
+				     struct netlink_ext_ack *extack)
+{
+	if (bind) {
+		struct flow_action_entry *entry = entry_data;
+
+		if (act->tcfa_action != TC_ACT_PIPE) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "TSS offload supports only the pipe control action");
+			return -EOPNOTSUPP;
+		}
+
+		entry->id = FLOW_ACTION_TSS;
+		entry->tss.interval          = tcf_tss_interval(act);
+		entry->tss.time_aware_offset = tcf_tss_time_aware_offset(act);
+		entry->tss.max_frames        = tcf_tss_max_frames(act);
+		entry->tss.max_frame_size    = tcf_tss_max_frame_size(act);
+		*index_inc = 1;
+	} else {
+		struct flow_offload_action *fl_action = entry_data;
+
+		fl_action->id = FLOW_ACTION_TSS;
+	}
+
+	return 0;
+}
+
+static struct tc_action_ops act_tss_ops = {
+	.kind		=	"tss",
+	.id		=	TCA_ID_TSS,
+	.owner		=	THIS_MODULE,
+	.act		=	tcf_tss_act,
+	.dump		=	tcf_tss_dump,
+	.init		=	tcf_tss_init,
+	.get_fill_size	=	tcf_tss_get_fill_size,
+	.offload_act_setup =	tcf_tss_offload_act_setup,
+	.size		=	sizeof(struct tcf_tss),
+};
+MODULE_ALIAS_NET_ACT("tss");
+
+static __net_init int tss_init_net(struct net *net)
+{
+	struct tc_action_net *tn = net_generic(net, act_tss_ops.net_id);
+
+	return tc_action_net_init(net, tn, &act_tss_ops);
+}
+
+static void __net_exit tss_exit_net(struct list_head *net_list)
+{
+	tc_action_net_exit(net_list, act_tss_ops.net_id);
+}
+
+static struct pernet_operations tss_net_ops = {
+	.init      = tss_init_net,
+	.exit_batch = tss_exit_net,
+	.id        = &act_tss_ops.net_id,
+	.size      = sizeof(struct tc_action_net),
+};
+
+static int __init tss_init_module(void)
+{
+	return tcf_register_action(&act_tss_ops, &tss_net_ops);
+}
+
+static void __exit tss_cleanup_module(void)
+{
+	tcf_unregister_action(&act_tss_ops, &tss_net_ops);
+}
+
+module_init(tss_init_module);
+module_exit(tss_cleanup_module);
+
+MODULE_AUTHOR("AMD/Xilinx");
+MODULE_DESCRIPTION("Time-aware Stream Scheduling tc action (IEEE 802.1Q-2022)");
+MODULE_LICENSE("GPL");

-- 
2.43.0

