Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492097;
	b=mZfnXyC6LwoDqIVMfbTNoKN07fZADFXTGB0FQXh2fQXexGdNbRJrasz9dy//zuGzVcjv
	 1gUgmbBM/iyPuRf8arj1/EGm4VGGJdfuwV3TG2K57e0DTwgnta4Lal1yPEJjw2VbZ6IQ4
	 y7gSq294YvDvaO4HQjMO9k7wZubpUfGFP2/VBpFBGzQpJ7RmYzpV4AC2R9ZL4dvYo0sXH
	 25CIDvst9uCt//1TH2hOO5vkdC19QO7lM4w1EoumvKLMNuqTyMI6jiwC7w3flIVbs2+DA
	 BMmHSWR/3Gdl0akNCAIQPMSJrCMF/ApoAzLD6ZnQc2u8cK1d0rYLWfPPEpJs+sGLYkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492097;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=c1TrK9ZgmJ8ByCpUgfF9ENf58U2DfVg8AT8EkmQD4XY=;
	b=cgh5KvmbVTf4stH0H6AGfF8THkhfC+GpVGQfPWWBF9/owOy+7eCbL7ol8ZKcRUv1WNr4
	 fdDTgl+XvpL0rtbuQq3VBw60Gaiy35rcFCY2MT00FKG/TEu38bfaTo/k2aBKQcG/LzPsT
	 oRJsjU0TKGVaqeU9m6tsIlYW3PBPR9F8zFwuzq5+d8egrzMnt4PowTyiR3NSzsqvR7kOi
	 OXkyUv+h+OFA53mTyP87gU2HISF7CJJiGPY1MOWWtfS2xJwExtNoO+2uUt+MXqzxuZu05
	 caCqwl06J+WNguVF03ML9j4E/T98ufj0aLsqE9sOBPVX0n3dXQRdUyVZz7crXBar1Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LjqdBzIo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.31
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011031.outbound.protection.outlook.com [40.93.194.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E059606A69F;
	Thu, 17 Dec 2026 07:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E059606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LjqdBzIo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iZe8EP35epDrFidrFNa2FCeKu0pymY0McPhaZV/re30rfZmqV4ytMYbaq7u6N/p+3q0Bs/OARv0GlBiqzdVC4TK7axt31H5gnfPKBkUr9+V3bO9NRI9EliGcQ5gYJqGrsesrX6qLOib027RLGPRw+6pokz3yix7inp3osdkkP5ey9JiV8dHnf4K542vYXB71ik7h2CxyVERzW4rEdohFZz3hFQ9BQqCMNnSHa8QYiK3/YqpMJnNchUNRDzkdxcI87s2SNd2q2mjbdBlAVnYyTcmmVRwiUStCvmDv6EdjdxUA6JmICwSTLVXkJ3GN0TxG0Y1kEkxWQWBruNeXzxsJoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c1TrK9ZgmJ8ByCpUgfF9ENf58U2DfVg8AT8EkmQD4XY=;
 b=BARABGaTe9lm1tyVDiSiVoU3cCn5oXlefolE+FJw278McywL76vcze7H7llS3xjQE42c5P8MhLEOlkXTjaiMCDuaIm92rUv8QUa0canRc0+lCt0FD4bKGrcDLhvdJ2pbJnd8HOcAAKasQiiPvdTbNUH5RMIiZzV22yDxJ2H1mQtRlDMDrNPuG0qgMCoHlpjIhwt14G6DnYVFn2J5KovW/75tHDHnEYIBiagwLqpcDjEP4j7SDUCt1WU++kio/sJ2y53ghGQY5T2dogUyx8SZ4DaoHivWuSNyD3+IZTOSDKTkmg6rEX+oWavczult800Y+kaPhi6ol5s4+wYt65gVQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c1TrK9ZgmJ8ByCpUgfF9ENf58U2DfVg8AT8EkmQD4XY=;
 b=LjqdBzIo5ZhuqSxibjcC3eLqEGz15nwE+Xb2Prpfu7+6iswgPgSwvLLO7xQ+YYsQP5+a3nvIi40N2g05pP4/g+rnod2lqTrSP2qTI4zyvVfwEEDwajs7BQz3NYdCwkMLAmoIssmq/G1Cd/cLCADHAJZIf9dy0q70pbxqPNazaQU=
Received: from DM6PR04CA0009.namprd04.prod.outlook.com (2603:10b6:5:334::14)
 by IA1PR12MB6625.namprd12.prod.outlook.com (2603:10b6:208:3a3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 07:21:30 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:5:334:cafe::64) by DM6PR04CA0009.outlook.office365.com
 (2603:10b6:5:334::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 07:21:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 07:21:29 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 01:21:29 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 23:21:28 -0800
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 01:21:24 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>
Subject: [PATCH net-next v6 2/5] dt-bindings: net: xlnx,xxv-ethernet: Add Xilinx XXV 10G/25G Ethernet
Date: Thu, 17 Dec 2026 12:51:11 +0530
Message-ID: <20261217072114.3620317-3-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217072114.3620317-1-suraj.gupta2@amd.com>
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|IA1PR12MB6625:EE_
X-MS-Office365-Filtering-Correlation-Id: 829240e2-4e11-43c3-c199-08df5c0e5eba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|11063799006|261021121427099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	dHvIxJhqu5IigsWFWqfcrWTw8fOLkfT4QKdLG9WFhMZF39L+t73hMNT2FUQPOFJEu8tXl16B+gjwcmfeTJD8i18Fq7kS3KLeqDxLlcMHSF+dD0G0K6YZQFR7unzNgLdZApv3iWsR28ArtKzvama8p5L5kjYxg0YGAy5nl5GF8f+BZ467zyT2+DGCTPbiZCxYCn/KIyJZbAxh7yLfGN97dumnqi9Fc00tEokQPW/PuwMsojKf6fZmPDQhSRgh7K7xWj2rPexTRcoCPFNvWzX3B/sMJpof0N9nTT7b6JVU9CLTnXZFiA2KgRsmDUACqprccaTj9hEanbjux3BU/gaJeOC72ZSmA5Fhalq/AtQ6OSmB9tV3oABXZM6TrqiRLy929tZLTv4+vI8rgV7yrlQr/utyZiNK8UNvWlC9sgkn/FYYQhvUV/t9/MoaqPfG6FLjPI7GvwpqtMHGk5Ba53yYjUeOF0IOn2MESheCxuHWUusSubOeYULpgK/dsqnGQqQqu/7fSjX9XnLrorsgVtVfCesDCcT33OsqO3CgCQUjKfm6XN3i3g/gzeYW02RNsvi4xV7j/ONM+BMTYKEPR7Cl/soRGNrKITLZlfEC04mBto3u6g+CfcYfNdjbgeETWyrR8dWcLewjkEKbdCIM1H81pA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(11063799006)(261021121427099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/OjPiz4j7crYrB6TSCkTN7S17QnrOVq79ruDa8dJCn/UouXC/gkJeFr2C9NiEw5wT0KTDyY/LPEAMd0m85rbPb6LhAy165flMykGVnSDcfpgJx/5qg2UoQ+ULVDqT0TSKSaSCyBk/LDtLKlMUmGILShf1ETCHrt6ZRGnxWWCWnSaV3I4BxFNnpSs7EEO7N2FRxySJmv91tcrYQ+BIGm1ASF21Id9X/6J4md0qVGRP7aXTjva+HoTKdFWvmXsTuCJ8ASw3PakRCkTovCmu/Hr1zMKySZutlBC5P6AE8f6g6ARb/4GkfdFrgYPDyoGa5W66OUe5AYIFRLIXgXCaJWMC3W0zxCt/SpOTAO3fRj/NxHiooY2JM0sAj61SnsK7nf3khUHAx9+yl1V+b27GOPzZFvR7hMs171ufL6j86ST7Niw1WLKCyHJJgP7NOFGndOl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:21:29.6963
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 829240e2-4e11-43c3-c199-08df5c0e5eba
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6625

The XXV Ethernet IP integrates a 10G/25G Ethernet MAC with an in-core
PCS/PMA driving a high-speed serial transceiver. Its data is moved by an
external AXI DMA or MCDMA controller referenced through dmas/dma-names.

Add the "xlnx,xxv-ethernet-1.0" compatible with the 10gbase-r and
25gbase-r phy-modes, the rx_core/drp/s_axi clocks and an optional "ref"
clock for the GT reference, for boards where Linux manages it.

The statistics counters are an optional build option of the IP and,
unlike the 1G MAC, no register reports whether they are present, so add
"xlnx,has-statistics-counters". Require "xlnx,rxmem", which the driver
needs to bound the MTU.

The subsystem has no MDIO bus and its PCS is in-core, so disallow
phy-handle (and its deprecated spellings), pcs-handle and fixed-link,
and constrain managed to in-band-status.

Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 149 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml

diff --git a/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
new file mode 100644
index 000000000000..0f969f480f63
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/xlnx,xxv-ethernet.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xilinx XXV 10G/25G Ethernet Subsystem
+
+maintainers:
+  - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
+  - Suraj Gupta <suraj.gupta2@amd.com>
+
+description:
+  The Xilinx XXV Ethernet Subsystem implements a 10G/25G Ethernet MAC with an
+  in-core PCS/PMA driving a high-speed serial transceiver. It supports the
+  10GBASE-R and 25GBASE-R line rates, with 25G operation following the 25G
+  Ethernet Consortium specification. Because the PCS/PMA is integrated into
+  the IP, the subsystem has no MDIO bus master and is not managed through an
+  external MDIO PHY; link state is read from the MAC's own status registers.
+  As there is no PHY to manage, the link is always managed in-band.
+  Any SFP module management (e.g. I2C) is handled by separate IP outside this
+  binding. Its payload is moved by an external AXI DMA (or multichannel DMA)
+  controller referenced through the "dmas" property.
+
+properties:
+  compatible:
+    const: xlnx,xxv-ethernet-1.0
+
+  reg:
+    maxItems: 1
+    description: MAC control and status register space.
+
+  clocks:
+    minItems: 3
+    items:
+      - description: RX AXI4-Stream clock.
+      - description: GT helper (dclk) stable clock.
+      - description: AXI4-Lite register clock.
+      - description: GT transceiver reference clock (refclk).
+
+  clock-names:
+    minItems: 3
+    items:
+      - const: rx_core
+      - const: drp
+      - const: s_axi
+      - const: ref
+
+  phy-mode:
+    enum:
+      - 10gbase-r
+      - 25gbase-r
+
+  # The subsystem has no MDIO bus master and its PCS is in-core, so neither
+  # an external PHY nor an external PCS can be attached. phy and phy-device
+  # are the deprecated spellings of phy-handle. The link state always comes
+  # from the in-core PCS, so a fixed link cannot be described either.
+  phy-handle: false
+  phy: false
+  phy-device: false
+  pcs-handle: false
+  fixed-link: false
+
+  managed:
+    const: in-band-status
+
+  xlnx,rxmem:
+    description:
+      Size in bytes of the Rx/Tx packet buffer memory built into the IP. It is
+      fixed by the hardware design and bounds the largest frame (jumbo MTU) the
+      device can accept.
+    $ref: /schemas/types.yaml#/definitions/uint32
+
+  xlnx,has-statistics-counters:
+    description:
+      The statistics counters are an optional part of the IP, selected by the
+      "Include Statistics Counters" build option, and the subsystem does not
+      advertise whether they were included. Present when the design was built
+      with them, in which case the driver reports the MAC counters through
+      ethtool and ndo_get_stats64.
+    type: boolean
+
+  dmas:
+    minItems: 2
+    maxItems: 32
+    description:
+      TX and RX DMA channel phandles, one per entry in "dma-names".
+
+  dma-names:
+    minItems: 2
+    maxItems: 32
+    items:
+      pattern: "^[tr]x_chan([0-9]|1[0-5])$"
+    allOf:
+      - contains:
+          const: tx_chan0
+      - contains:
+          const: rx_chan0
+    description:
+      Should be "tx_chan0", "tx_chan1" ... "tx_chan15" for DMA Tx channel and
+      "rx_chan0", "rx_chan1" ... "rx_chan15" for DMA Rx channel. The first
+      Tx/Rx channel pair ("tx_chan0" and "rx_chan0") is always required. There
+      is one name per entry in "dmas", in the same order.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - phy-mode
+  - xlnx,rxmem
+  - dmas
+  - dma-names
+
+allOf:
+  - $ref: /schemas/net/ethernet-controller.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  # Single AXI DMA channel pair
+  - |
+    ethernet@80000000 {
+        compatible = "xlnx,xxv-ethernet-1.0";
+        reg = <0x80000000 0x10000>;
+        clock-names = "rx_core", "drp", "s_axi";
+        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
+        dma-names = "tx_chan0", "rx_chan0";
+        dmas = <&axi_dma 0>, <&axi_dma 1>;
+        phy-mode = "25gbase-r";
+        managed = "in-band-status";
+        xlnx,rxmem = <0x8000>;
+        xlnx,has-statistics-counters;
+    };
+  # Multichannel DMA (MCDMA) with multiple Tx/Rx channels
+  - |
+    ethernet@80010000 {
+        compatible = "xlnx,xxv-ethernet-1.0";
+        reg = <0x80010000 0x10000>;
+        clock-names = "rx_core", "drp", "s_axi";
+        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
+        dma-names = "tx_chan0", "tx_chan1", "rx_chan0", "rx_chan1";
+        dmas = <&axi_mcdma 0>, <&axi_mcdma 1>,
+               <&axi_mcdma 16>, <&axi_mcdma 17>;
+        phy-mode = "10gbase-r";
+        managed = "in-band-status";
+        xlnx,rxmem = <0x8000>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..e723ea41c59c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30708,6 +30708,7 @@ M:	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
 M:	Suraj Gupta <suraj.gupta2@amd.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/xlnx,axi-ethernet.yaml
+F:	Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
 F:	drivers/net/ethernet/xilinx/xilinx_axienet*
 
 XILINX CAN DRIVER
-- 
2.25.1

