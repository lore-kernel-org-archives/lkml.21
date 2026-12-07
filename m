Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667484;
	b=HdOVUkiqugukQfo1gH6/f7I/IWSeBol0XHtp6rq8Um0YzOfbeo3SHHzPaTe6C1iLHSOb
	 4BUggsnB/TQsJ9C5q3lNOsr22ibicefBqIaRDYbnEj/SUstXAmHudSobHEQxGH/H56AwR
	 9jZAPWLMV+l110lAA2r7YT+xcELgizon/nBYVWfQBig8n71ZZTtFMqlgJSlxdoZwQf0gj
	 VAqvpBU69U8aJOTAhag8ayhR8TPnwYcKCf9Hj2mrN5hwWKGA4QMLNCko8lr/gGaUjg8Aj
	 5x6ajn6pBSY510Mh07WShb8Nt8O/nvYv5DwVx1PdWhnhzkGhQFvA7vZvAE5Yy7E6BwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667484;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=2mut6ZEpR9VVPMeukDx/BGSjcfb9J9jdwSgung9m9EU=;
	b=K6G2SKCx1H9E2SHM+r1VXPo74QwcPI29oZns1vJZvO4Nd0GHWphGAVn6VxhQ81KPSria
	 3Mj1defmHiL3byzW7kYFFpwv5hEdcN8Pp/zOM2pnv8AxW/lywNWT0FRsIWbTP9k/1XmhO
	 aiFeVqPWQEIA4jWF5Ipm0lZ0z39xPQKQTCHgRNjvTaBNsONMJcO0xbAYlnEoWtM2RV/BG
	 zdah5cHXJE4IeOVTfcZVkmHCad36Mj4PAJJISkGKAlc0t1+sAgG6cSN5muym/RiTTo0Vd
	 DIU/4iNPSyRdGQg3WgmEmXeEWvMsFv1QvFRr08B/Pb4PPdbOM2piRGHGTme+XX1f73w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NQOcjsRB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.17
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1A1606A31D;
	Mon,  7 Dec 2026 18:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE1A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NQOcjsRB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aIRDnN1Zj80o02gp7TUGOxbGvSoZVSChQnNeLH6KCPrc2qxEcowsTtz4dbiWumx+iUnHPRWw8KBuQhpgJSEw46eJLowgGoLPp4WzyP5GcEFQYfFziyv5wsw8NyXqx1pKSUDDYIwKD070eMneS9q9HMwhZjnhxq08R8mlp2SRFnKEXS+UMr4HzRfWpofaC8e5xkvUdNwigoqnUBR3BEkf2mmM5DuKvGTe8NjAMVPCyeIiLe7WI+jqg9VAb9BA3EJQplxeFF6+5+VOMN6nkORyIUWTf05mtjn1jBpePOWZm0+B9tJme8+jlzhOVO4JTmkzaBNYaG/jffxNirXMzYeVAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2mut6ZEpR9VVPMeukDx/BGSjcfb9J9jdwSgung9m9EU=;
 b=D5slHpivSOnA6Ioku7+ijPHI7frj7WiSecgRYlDJAc100PlhWnom8fTU5osLKpTUxwg8SycgV0+Yk6N8G8bNAZFpQGmLsmKTNNaxR/CTS/zZ13z+NfWhenDRqALbSeYbbi4ehUfYEI00LesrIUHk6CbkaC5qqQPBYC9JfIatEIrBgsyczKnjovAXOYKM8bQqqms4yvYI18pZhjFELyBA94iaktFfNVjM6q52PMp/JxwY5aNC2ibc/muo9Ib67rzg1VpObJk637ttWi/8WknmPSsBe2jxlafdr51jWmBQyIcToMORLbhr8VSa6XkcmSfnGBxZuXKQnd3EyLSM0ybIiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2mut6ZEpR9VVPMeukDx/BGSjcfb9J9jdwSgung9m9EU=;
 b=NQOcjsRBIhwtHqQgfXxL3BTOe5y/HUuWgwEYaG+FSyFj/5AA/TfG8Q63x20fLSTsckXCFpUUcuUY0XGs2/Y+S/xMiAerkQmaaniprn6HuyTqVLJEqbm//qdkmFPHm+N59cxeRS8Znyeh2EAgB+e+XVvEmDvT9LPywtR45DPWcgg=
Received: from CH8P221CA0031.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::39)
 by DM6PR12MB4331.namprd12.prod.outlook.com (2603:10b6:5:21a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:17:59 +0000
Received: from BN3PEPF0000B370.namprd21.prod.outlook.com
 (2603:10b6:610:25c:cafe::29) by CH8P221CA0031.outlook.office365.com
 (2603:10b6:610:25c::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon, 7
 Dec 2026 18:17:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF0000B370.mail.protection.outlook.com (10.167.243.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:17:59 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:17:58 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:17:53 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Subject: [RFC PATCH net-next 0/4] net/sched: TSN per-stream transmit
 scheduling with act_tss
Date: Mon, 7 Dec 2026 23:47:34 +0530
Message-ID: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-0-a984b1f35bbf@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAD/4FmsC/y2P3UrEMBCFX6Xk2kiatukPiygL4qWId7KESTKxk
 TatSbauLPvutuvezRlmznfOmUQMDiPpsjMJuLjoJr+K/C4jugf/idSZVRPOuMg5q2mKUfY/kx9
 +5TKAl3NwkwxWS927wVCLQhiFWGrNyGoyB7TudAV8kLfn/bZ7fXrfv2yDx0Q9nhI5/F/Go/pCn
 Tbe7Tfg93HNlG4GCiJSPY2jS12mm8Ya0TYtILS8qEEwKJuqzYsWuKiUVbUxmqnNasQY4Vqmy3b
 XLnle0BmS7jHKhcs1BQYPA11KymgllOLCspJD+QijuV+ZD+RwufwBWvrUdDABAAA=
X-Change-ID: 20261207-tss_hwonly_vlan_prio_rfc_child-fe66dbee4cc0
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
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B370:EE_|DM6PR12MB4331:EE_
X-MS-Office365-Filtering-Correlation-Id: 980bd7b2-d8d9-49cb-d216-08df548e6c78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	J8lENieyiPpR7jjAd/rpjQzb1nE5xaZTHZzSxs5h4+x7An/uqoBarK9qMf5r6unSKt6VCsNqMfikHqHU0JNZHodIJzPPaoI9xtcqoMIQx6VP6XXEGYs+npNitBvWOkbtVrNIKu0tEsPDAfSKmFs7TRVgefPT1PVyHeAl1185fZGy0W1lLoxbfFsDsuFwmCol28XZmSB4jHQL2xOp2+dpklVKH6qA+LzbbcaBI/8ytqaCWJ/fl4ZwLIbCeppbVOF0GJefWTSU9zs9jsGaJhBOuXJVQkbgKkRX8yOf2Gh05kjyT54EE2eE6qGABN5N796bhZ7x1eJYNQGuIuy/YTISi8k9DscKZdgZfOuxoPbibzat1082IEx9+MzPvWVgJ3F0XNtlvP23D61/IuQrlzlR9lQk1pRUle4DA1JYDT2jc2am58L0nJZrShzjXsTrc7MAZLqbxa+nJt4UFJvhU1VVDSt7wSFZywu+pmZojzYvhI6zaGzMigks97Hy7nJYies7OVQwFV+38aVk9tyk1RCQ4DkglXux8jt/WJeCvWOTK/7Z4/4fd+qGai0Mzu/ir/gDNeJDf0va+OQb6iw7uTgxfNB0vB4rKeboQ651OxMS3a3pKUn+r2L6iC2X8E6sRbGUxFjJqvWNue8+96ZuEob7UTLm+aznfq9Kj+ZDVcVP1pviw2ce4tJpXBQ8tI4MVY94HIAoAp/AEjHSNWHqWDKITw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jZnb2UJCfYPvLb4imtnVRGVrLiyO0lKYg8zLr1ueSnZQb28CgLMsibLuacSxV0hY0dR7R/I/IWSpuFSOiMWAkLYmnbMKfJ6rhpxzUrnGI3459hGRuuAL/TmHQECwkDHYZVzQabx81gjTuj5QDsr/NdpvesN4FavYIRF4MntqGP7x7C/DnQJDcx+in1dMb8pufAZrfHQ7xkb66escHondOCE+6ZSX4mlfYnC8Q2r7H4QRtrBWHAkvbIZsEHeeQlzpdbnALv9wZFZsv7HyitHom257oFT1fC/i1l9hYp8Beyt0lFTU/VCBiuagTmcVcAI+OkQkI3Gj1RN5InWg66GUU12E98202waAD0WiyNZbHfHvPZ4D+Aku7PtDpfoM7R+RtngncYr96dpPLQJKR96efLT+oldGZyvtcWvJSKmBHJfm+nSNoWwR9Za4/MG+mcTL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:17:59.1429
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 980bd7b2-d8d9-49cb-d216-08df548e6c78
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF0000B370.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4331

This RFC proposes act_tss, a tc action for recurring per-stream
transmit schedules, and demonstrates how the AMD/Xilinx TSN endpoint's
Time-Aware DMA (TADMA) engine would consume it. The focus is the TC
interface and the Device Tree binding. The driver checks the requested
schedule and prepares it in kernel memory. It does not write the
schedule to TADMA or use TADMA to transmit frames.

Motivation:
Some TSN endpoints schedule streams in hardware. Multiple streams can
share a transmit queue while using different offsets within the same
cycle. Applications enqueue frames without supplying a launch time for
each packet. Existing TC offloads do not describe recurring transmit
schedules per stream.

TC interface:
The action carries the time-aware Talker parameters in IEEE 802.1Q-2022
clause 46. Annex U.1.3 describes the per-stream scheduling model. TSS
(Time-aware Stream Scheduling) is the Linux name for the action.
FLOW_ACTION_TSS carries Interval (u64 ns), TimeAwareOffset (u32 ns),
MaxFramesPerInterval (default one), and optional MaxFrameSize. Intervals
are referenced to the device's PTP epoch, so the action does not take a
separate base time.

The classifier identifies the stream. TSS has no software fallback.
Set skip_sw on the filter so the rule is installed only if a driver
accepts the offload.

The following shows the proposed syntax for a 1 ms interval, an offset
of 875 us, and at most one frame per interval. It assumes endpoint
queue 7 is backed by TADMA and uses the companion iproute2 support:

  tc qdisc add dev eth0 clsact
  tc filter add dev eth0 egress protocol 802.1Q flower skip_sw \
      dst_mac 00:0a:35:00:01:01 vlan_id 4 vlan_prio 7 \
      action tss interval 1000000 time_aware_offset 875000 \
          max_frames 1

TADMA binding and driver:
TADMA has its own AXI register window, but it serves only the TSN
endpoint transmit path and relies on the subsystem's dedicated
interface for cycle timing and transmit FIFO flow control. Describe it
as an optional TSN child and map its independently assigned AXI window
through a separate ranges entry. In the binding example, tadma@40000
maps to parent AXI address 0x90000000.

The endpoint looks for an enabled TADMA child only when a TX queue
selects xlnx,tadma-output-channel. MCDMA-only designs do not need a
TADMA node.

The TSN wrapper's existing child population creates a platform device
for the TADMA node, but no separate driver binds to it. The endpoint
driver manages the engine's resources directly.

The endpoint takes a single TSS action on a chain-zero clsact egress
flower rule, matching destination MAC, 802.1Q VID and VLAN PCP exactly.
The PCP selects the endpoint TX queue and the Device Tree maps that
queue to the TADMA output. The driver checks the supported frame count,
8 ns timing alignment, a common interval, distinct offsets, and
capacity. It stages Stream Fetch Memory entries in order of offset.
This consumer does not use MaxFrameSize in this revision.

TADMA takes its cycle start from the external Qbv schedule. The driver
does not verify the active Qbv cycle length or phase yet. Even when a
rule passes all checks, the driver reports "Operation not supported"
because TADMA activation is not implemented yet. TADMA transmit queues
stay stopped.

Base:
This series is based on v4 of the Xilinx TSN endpoint series [1] and
the DSA patches from v1 of the Xilinx TSN series [2].

I would appreciate feedback on whether act_tss is the right TC interface
for per-stream transmit scheduling

[1] https://lore.kernel.org/lkml/20261113-patches_v2_external-v4-0-56bb26f042a4@amd.com/
[2] https://lore.kernel.org/lkml/20260807104431.157230-2-nagadheeraj.rottela@amd.com/

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
Srinivas Neeli (4):
      net/sched: add act_tss for TSN per-stream transmit scheduling
      dt-bindings: net: xlnx,tsn: add TADMA as an optional child
      net: xilinx: tsn: probe the TADMA engine from the endpoint
      net: xilinx: tsn: add TSS stream configuration handling

 .../devicetree/bindings/net/xlnx,ta-dma.yaml       |  87 +++
 .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        | 116 +++-
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/xilinx/tsn/Makefile           |   2 +-
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c    | 193 ++++++-
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c | 600 +++++++++++++++++++++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h | 103 ++++
 include/net/flow_offload.h                         |   7 +
 include/net/tc_act/tc_tss.h                        |  47 ++
 include/uapi/linux/pkt_cls.h                       |   1 +
 include/uapi/linux/tc_act/tc_tss.h                 |  47 ++
 net/sched/Kconfig                                  |  17 +
 net/sched/Makefile                                 |   1 +
 net/sched/act_tss.c                                | 338 ++++++++++++
 14 files changed, 1543 insertions(+), 17 deletions(-)
---
base-commit: c88fd6989aea9237a60a4859139a265bfb7ddc0b
change-id: 20261207-tss_hwonly_vlan_prio_rfc_child-fe66dbee4cc0
prerequisite-message-id: <20261113-patches_v2_external-v4-0-56bb26f042a4@amd.com>
prerequisite-patch-id: e3c8ef969ceb84c5fe69acf096480e69887efc3d
prerequisite-patch-id: 01a9d476732823f8bb0c3b1f2cf2b402233c9339
prerequisite-patch-id: e242c0de2d6fad97996661a7d830e9a53c659bb9
prerequisite-patch-id: 8817d9fffbd6cd527fc8c34f88ef61d482eea99a
prerequisite-patch-id: 19a32e2a45ba8c099494a71aaa5a592a3ac51b3d
prerequisite-patch-id: c8d3c13aada24ec135dd580de293a624b1ead57f
prerequisite-patch-id: 34501d08b90e1c2e65c593319ec1a8e795895be2
prerequisite-patch-id: 54053be3114cfc8b6f3d072d5a5fbbf94f09cb6f

Best regards,
--  
Srinivas Neeli <srinivas.neeli@amd.com>

