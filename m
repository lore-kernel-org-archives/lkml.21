Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667498;
	b=Zf4xEejeuWFBv3NwU7WMd8G+ERH62LwQrJjTDEn0Q8Zj8qX2gc+w+JMMkYUIatfJYiCD
	 teV0gR1e6hrINJuygZliYVmVIkeQx4OGB/MrmN3kqQWZSb8gDl/tFW6y+rU1Cvr7bZXul
	 5pFtm75z3Vid/srddccyHHaJCfR185UyDpoiU9DXWpGqqiBCyu0GGDbGB3uBQurmIKOjy
	 lysCJbeGPWY/hRq+0T2mMZ2kKeqcuf9m+NAwsb126v1Jmm5yie+NZoMSppuSyqXFrCEsm
	 kOSnpyhBxYmaiWFbcZcp4JCxGn0ks2CKkQ9M4xV7j0gIPJloX6NWeAtWiCI9uPYmX7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667498;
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
	bh=ZEr3Y+dBVJO1xX6M2hvZ6mQ1XzoIJnj3MmmK21yiRIY=;
	b=ul3jLdXTw4Til6dDJD3XnvHSUqD7+c9z++7MbMqd9nm7Syz33uiD15WaCtGW8mbABklJ
	 uotMTTMX3WpAv73uVb2+uzLLc3T8EcvcFHwAPrKcEoeL18cb4F0mNssRB+CzhVekj6mNm
	 zC+hUXQS/Hy6zwiSC9gl5bpPcRwAI2Yor0XXVIASoBOQNgPhCA4iMtcyZL9myiYNNuqpP
	 FFYS6Fyk+JOfCtWDYG0HxffUqhXl+DqAEjytt0Tuw3BCrJOTqQqobjs0vhmlPsFuyNjie
	 uqLXCNauKBAayuoqTlmbolaDG2gYtE6WP6vunYtoFlHCdYcUlegYZVVFHElvpkX//IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b+1zt9nG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.21
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DADF606A334;
	Mon,  7 Dec 2026 18:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DADF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b+1zt9nG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y59ibZe0/cohxzS/mAaWWFgzkl6MWMsv283/ykmExT4LgJcxjCzhSyLFnYa0prwkthl60kMpx0pyGl/Zw65tcIlCpRD4Dv9EGRL5JYIPp7d6bHBIIP966iWrCMhcDaib88C42qS7SiEdv0ZEvAT/V087UrQhlBCbg0mVvisR2NsvvmGoQcKHiDZZos76QIjXILEeDoEGXLE4idSRCxk1q01z1DcfKBcOfp9JSB1meF05f3BCnsv5usb0EU2glZyWaaBPRpMsWiiLzRBewdxlsP5qJB2az+RVhPa7Qf1+jWex3gJA1zGkPOwZUD3gXlprQOTpwpbr2ZZEL1NZ214rNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEr3Y+dBVJO1xX6M2hvZ6mQ1XzoIJnj3MmmK21yiRIY=;
 b=DKlUR2qhrdsnM35Et59XviTgs+Odr0zvv7OPk7GQQO/utRPyVtUmB9bS7xXohpzE8bfK7F1+dWhGE9bIhTy5/0Y7/nOAS/IxjVSqTeaKUnSOXsZZoup34VOz3OEL8Be2RKAemydqE95cQtz9feAdfd76W0qDPzLkbCEYiOArPEmz28+6Nb9tRH2YpRMGYk4h2dEarTGCbwUjj2ro8XemI9S8excz20/jzKPxFeS6rCmWpyXaWDPNUR3OtWXacGuT09fX66z9UIye7bzzMWO7g9wOm8xFe49TYHIyjuClwCGKYzuV6Gav4otjG757HYVPkO/ZjhpbaXHEPkiLOrytbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEr3Y+dBVJO1xX6M2hvZ6mQ1XzoIJnj3MmmK21yiRIY=;
 b=b+1zt9nGmtbmEJfrCmdFjoi2L059Bs32GgEFw4G89ZBZQJL1IOTviEZuCUVh8oUpHefnJvjZ6uFoajiw6K++Jvc6kzC44d+ANoc+Htrm82lVTdPOpE1PotCRMNbXkf0gD7z5iVc9S7DTwneeEKsC+2K26O/rDK2RqyXo6Q4fNC4=
Received: from MN2PR06CA0025.namprd06.prod.outlook.com (2603:10b6:208:23d::30)
 by DS0PR12MB7605.namprd12.prod.outlook.com (2603:10b6:8:13d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:18:10 +0000
Received: from BN3PEPF0000B373.namprd21.prod.outlook.com
 (2603:10b6:208:23d:cafe::48) by MN2PR06CA0025.outlook.office365.com
 (2603:10b6:208:23d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:18:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF0000B373.mail.protection.outlook.com (10.167.243.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:18:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:09 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:08 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:18:04 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Mon, 7 Dec 2026 23:47:36 +0530
Subject: [RFC PATCH net-next 2/4] dt-bindings: net: xlnx,tsn: add TADMA as
 an optional child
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
Message-ID: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-2-a984b1f35bbf@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B373:EE_|DS0PR12MB7605:EE_
X-MS-Office365-Filtering-Correlation-Id: cab690e5-619d-4490-3254-08df548e72f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|921020|261028144727099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|10067099003|261022105027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	L197BGHm3jGXWdNsKIcGE26AkWCAnL3L3U615rWs8JS6pToKgkffDv4eEeM1yQd6ZwYz+w8+PM1rPShHLUzCE4uoVa4NacRWIdizXA1o7nTp9vvoF5bc5aPR7rZg138b3aTRBob+RLZQayxDwM3TpfGw7me7dP81FGw5J2812mFVja+GMlH14BFwUETKPjJu7H5FT0P64CfwFRZNc8wmdI5+MW0hU5SZg1A2LgoecuZnDohLn/3smULsn5pQNUsu8MdStovyYxPl7xcRsDJC0WM9KYiMfyu9H0W4hhBF1/Yd4pK3SpFXXeNdEiE4ziO+BLapZi9YYnzd92dR77WM/0lPznMrdkqmLzNpu4Fubgofhq91cCooslhiaT2nj07zw4gCRik5R+UCJv5ReQHmEukTMNiH79H4KoA4W6LFXCSGO/cM7C01wFLceHYdKVEVqpiI8HKvjO3LEyu7ityg7ZOMNe0nmRWZ3SiYFXpXVzb9vG3WrZ2KdsPfrYP78BOQOB9qUqXocb9KdXWJaOLKzOIiDUzcWyoK/3GfS27Ujh0MhsxTfqGJRWHBZKwbVFt9pUfGlS9Z+Wjt2MP62NEbypGOveO+YPgBj3JyCt/8HoqHY3c97hAy0HvYNJ2pe+8Fbd+h6pKUSUIrr9YdQ7a7Yok/i/DJD1145lVQLYhDY9yTvf3e5FynbcV76csHWzLb
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(921020)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M10MdFkBErk0SJOMInIyhHaZGwwbBjV7X2SbYwr3TxkjUDLtNuqUCdvSbWN7WfnrfoaPV+5iwqmcIJwQiLwHs+6pdt6luDEzWfu5ZcYsyzmLZ5C8I406ZYBrfKo/RHygZ3GUunXc9omnhzXkMgCWVZtbWku6bmOt/mDjjjezWVBAFaoy77a1APioWD0LvQVMyMDZNEqYGEhsG0QWoEaBjN2M3aX3VqAFTKUf6MJlDQBc6q+WTTrzzTxfTc3CP8x1A55b36NA7aqHrj5UyxQmFfBYBqR4T9Q+SC6v02at2FwBg4dEguGj1CU70AIfpMBI4R4582Ahzg4vFRcuumaDgds6YfvLrf6Wd/7jVohqihLuCmK0VeScue6pfyJtFKOQawJ3NISkHknRmXbgcjoBCRoAw9F4c15q4P1fFNxC09ZFJ/fZPqTRErlTZaX2C7Ym
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:18:09.9980
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cab690e5-619d-4490-3254-08df548e72f1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF0000B373.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7605

Add a binding for the Xilinx Time-Aware DMA (TADMA) engine, which
fetches frames from memory into the TSN endpoint transmit FIFOs on a
per-stream schedule. Describe its registers, interrupt, clocks and
synthesized memory capacities in a dedicated schema.

Describe the engine as an optional child of the TSN subsystem. The
subsystem supplies schedule cycle start, schedule change and FIFO
space signals through the dedicated TADMA interface. Map the child's
register window through ranges to its assigned AXI base.

Use xlnx,tadma-output-channel to select a hardware output for each
TADMA-backed TX queue. Such queues require the subsystem's TADMA
child. TADMA output numbers are independent of MCDMA channel numbers.

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 .../devicetree/bindings/net/xlnx,ta-dma.yaml       |  87 ++++++++++++++++
 .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        | 116 +++++++++++++++++++--
 MAINTAINERS                                        |   1 +
 3 files changed, 195 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/xlnx,ta-dma.yaml b/Documentation/devicetree/bindings/net/xlnx,ta-dma.yaml
new file mode 100644
index 000000000000..9e67811db0e4
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/xlnx,ta-dma.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/xlnx,ta-dma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xilinx TSN endpoint Time-Aware DMA (TADMA) transmit engine
+
+maintainers:
+  - Srinivas Neeli <srinivas.neeli@amd.com>
+  - Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
+
+description: |
+  The Time-Aware DMA (TADMA) engine is a separately instantiated Xilinx IP
+  that feeds the transmit path of a Xilinx TSN endpoint. It is connected to
+  the dedicated TADMA interface of the TSN subsystem, which provides the
+  schedule cycle start, schedule change and transmit FIFO space signals.
+  Fetched frames are delivered through hardware queues 0, 1 and 2 into the
+  endpoint transmit FIFOs.
+
+  TADMA fetches frames from memory according to entries programmed in its
+  Stream Fetch Memory (SFM), supporting per-stream transmit scheduling as
+  described in IEEE 802.1Q-2022 Annex U.1.3. Each SFM entry references a
+  stream identifier (SID).
+
+  TADMA serves only the TSN endpoint transmit path and provides no DMA
+  channels to other devices. When present, it is a child of the TSN
+  subsystem.
+
+properties:
+  compatible:
+    const: xlnx,ta-dma-1.0
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Combined frame-fetch, scheduling and DMA error interrupt
+
+  interrupt-names:
+    const: introut
+
+  clocks:
+    items:
+      - description: DMA clock matching the TSN host TX FIFO clock frequency
+      - description: 125 MHz clock for internal scheduling timers
+
+  clock-names:
+    items:
+      - const: dma
+      - const: rtc
+
+  xlnx,num-streams:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [8, 16, 32, 64, 128]
+    description:
+      Total number of hardware stream identifiers (C_NUM_STREAMS). Each
+      stream has its own pointer state and ring of Address/Length entries.
+
+  xlnx,num-fetch-entries:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [8, 16, 32, 64, 128]
+    description:
+      Number of schedule entries in each Stream Fetch Memory bank
+      (C_NUM_FETCH_ENTRIES). Each entry selects a stream identifier and its
+      fetch parameters. Multiple entries may reference the same stream.
+
+  xlnx,num-buffers-per-stream:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [8, 16, 32, 64, 128]
+    description:
+      Number of Address/Length Memory (ALM) entries per stream
+      (C_NUM_BUFFERS_PER_STREAM). Each 64-bit entry describes a memory buffer
+      containing a complete frame or one segment of a frame.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - xlnx,num-streams
+  - xlnx,num-fetch-entries
+  - xlnx,num-buffers-per-stream
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
index 2fd22bc0d035..920283254e15 100644
--- a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
+++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
@@ -41,7 +41,10 @@ properties:
       - const: ref
       - const: s_axi
 
-  ranges: true
+  ranges:
+    description:
+      Maps the TSN child register windows into the parent address space.
+      If a TADMA child is present, include a mapping for its register window.
 
   '#address-cells':
     const: 1
@@ -66,7 +69,9 @@ patternProperties:
     unevaluatedProperties: false
     description:
       Endpoint MAC sub-node. Provides the host-side data path through the
-      DMA channels described by its dmas / dma-names.
+      MCDMA channels described by dmas / dma-names. For TADMA-backed transmit
+      queues, frames are fetched by the TSN subsystem's TADMA child and
+      delivered through the output selected by xlnx,tadma-output-channel.
     properties:
       compatible:
         const: xlnx,tsn-ep-mac
@@ -102,11 +107,15 @@ patternProperties:
           TX queue configuration node that maps IP priority queues to
           DMA TX channels. The TSN IP supports multiple priority queues for
           QoS scheduling. Each priority queue must be described exactly
-          once and map to a distinct TX channel listed in dma-names. Two
-          queues must not use the same TX channel. The mapping need not
-          follow the channel numbering. For example, queue0 with
-          xlnx,dma-channel-num set to 5 means priority queue 0 uses tx_chan5
-          for data transfer.
+          once. A queue served by MCDMA maps to a distinct TX channel listed
+          in dma-names, and two queues must not use the same TX channel. The
+          mapping need not follow the channel numbering. For example, queue0
+          with xlnx,dma-channel-num set to 5 means priority queue 0 uses
+          tx_chan5 for data transfer.
+          A TADMA-backed queue selects its hardware output using
+          xlnx,tadma-output-channel instead and requires an enabled TADMA
+          child of the TSN subsystem. TADMA output numbers are independent
+          of MCDMA channel numbers and dma-names.
 
         patternProperties:
           "^queue[0-7]$":
@@ -118,6 +127,9 @@ patternProperties:
               xlnx,dma-channel-num property specifies which DMA TX channel
               (tx_chan0 to tx_chan7) is connected to this queue for
               transmitting packets.
+              A TADMA-backed queue uses xlnx,tadma-output-channel instead
+              of xlnx,dma-channel-num.
+              Exactly one of these two properties must be present.
             properties:
               xlnx,dma-channel-num:
                 $ref: /schemas/types.yaml#/definitions/uint32
@@ -127,8 +139,21 @@ patternProperties:
                 minimum: 0
                 maximum: 7
 
-            required:
-              - xlnx,dma-channel-num
+              xlnx,tadma-output-channel:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                description:
+                  Physical output of the TSN subsystem's TADMA engine.
+                  Values 0, 1 and 2 select TADMA hardware queues
+                  0, 1 and 2, respectively. This value is independent of
+                  Linux TX queue indices, MCDMA channel numbers and TADMA
+                  stream identifiers.
+                enum: [0, 1, 2]
+
+            oneOf:
+              - required:
+                  - xlnx,dma-channel-num
+              - required:
+                  - xlnx,tadma-output-channel
 
         required:
           - queue0
@@ -293,6 +318,13 @@ patternProperties:
 
     unevaluatedProperties: false
 
+  "^tadma@[0-9a-f]+$":
+    type: object
+    $ref: xlnx,ta-dma.yaml#
+    description:
+      Optional Time-Aware DMA engine for the endpoint transmit path. Each
+      TSN subsystem has at most one TADMA engine.
+
 additionalProperties: false
 
 required:
@@ -305,6 +337,20 @@ required:
   - '#size-cells'
 
 allOf:
+  # TADMA output selectors require a TADMA child of the TSN subsystem.
+  - if:
+      patternProperties:
+        "^tadma@[0-9a-f]+$": false
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              patternProperties:
+                "^queue[0-7]$":
+                  properties:
+                    xlnx,tadma-output-channel: false
+
   - if:
       properties:
         xlnx,num-priorities:
@@ -534,3 +580,55 @@ examples:
             };
         };
     };
+
+  - |
+    tsn@80040000 {
+        compatible = "xlnx,tsn-endpoint-ethernet-mac-3.0";
+        clocks = <&misc_clk_2>, <&misc_clk_2>, <&misc_clk_1>, <&misc_clk_1>,
+                 <&misc_clk_3>, <&misc_clk_0>;
+        clock-names = "gtx", "gtx90", "host_rxfifo", "host_txfifo",
+                      "ref", "s_axi";
+        xlnx,num-priorities = <8>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x80040000 0x40000>,
+                 <0x40000 0x90000000 0x800000>;
+
+        ethernet@16000 {
+            compatible = "xlnx,tsn-ep-mac";
+            reg = <0x16000 0xa000>;
+            dmas = <&axi_mcdma_0 0>, <&axi_mcdma_0 1>, <&axi_mcdma_0 2>,
+                   <&axi_mcdma_0 3>, <&axi_mcdma_0 4>, <&axi_mcdma_0 5>,
+                   <&axi_mcdma_0 16>, <&axi_mcdma_0 17>, <&axi_mcdma_0 18>,
+                   <&axi_mcdma_0 19>, <&axi_mcdma_0 20>, <&axi_mcdma_0 21>,
+                   <&axi_mcdma_0 22>, <&axi_mcdma_0 23>;
+            dma-names = "tx_chan0", "tx_chan1", "tx_chan2", "tx_chan3",
+                        "tx_chan4", "tx_chan5",
+                        "rx_chan0", "rx_chan1", "rx_chan2", "rx_chan3",
+                        "rx_chan4", "rx_chan5", "rx_chan6", "rx_chan7";
+
+            tx-queues-config {
+                queue0 { xlnx,dma-channel-num = <5>; };
+                queue1 { xlnx,dma-channel-num = <4>; };
+                queue2 { xlnx,dma-channel-num = <3>; };
+                queue3 { xlnx,dma-channel-num = <2>; };
+                queue4 { xlnx,dma-channel-num = <1>; };
+                queue5 { xlnx,dma-channel-num = <0>; };
+                queue6 { xlnx,tadma-output-channel = <0>; };
+                queue7 { xlnx,tadma-output-channel = <1>; };
+            };
+        };
+
+        tadma@40000 {
+            compatible = "xlnx,ta-dma-1.0";
+            reg = <0x40000 0x800000>;
+            interrupt-parent = <&intc>;
+            interrupts = <8 2>;
+            interrupt-names = "introut";
+            clocks = <&misc_clk_1>, <&misc_clk_2>;
+            clock-names = "dma", "rtc";
+            xlnx,num-streams = <8>;
+            xlnx,num-fetch-entries = <8>;
+            xlnx,num-buffers-per-stream = <64>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index f649391fb0fe..eddb1ff89782 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30757,6 +30757,7 @@ M:	Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
 M:	Srinivas Neeli <srinivas.neeli@amd.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/net/xlnx,ta-dma.yaml
 F:	Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
 F:	drivers/net/dsa/xilinx/
 F:	drivers/net/ethernet/xilinx/tsn/

-- 
2.43.0

