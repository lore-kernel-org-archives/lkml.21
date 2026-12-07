Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667506;
	b=eZq3UKmRO8o7kbb+5YK8dgTH0XED7Ohe/3yig76yvJluxb1pBTUyjdO75OtMj8E3DnJk
	 6uKOUkkDmQQGKoBJ5TtMz3N7EJs08/EkKWLhxwIY6TxGhiMbbHDc7MirgTxdbPUTwdd96
	 LTRzOHkb/4kZ7h9OL6BKq/ATHEs1PiYDehgPKB8d1O00o3YaiI2WXPiTODRtl+xpoJzPJ
	 Ffj/UH8z/o7lh0dI6kz84Iurv68LDMOd2Inpe5L5Gn1XWz1pXV289sEw8JGcs85lNzbPo
	 DMgQ259SU1ECSdo2Mpu6ZaOtaTg8M/cw4fD37AwX+bmh+RZgLqg+H70iNWt767htKoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667506;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=iRb57lngyw2nDjJUM+dmNrqgeZ43p7Thb3Z6RO3PkoA=;
	b=AavmvoVFPY1yaTFVUT3ESZn6taaQuoMYcPcO+uAORn+J4L7RBs9BQe07Qx6E5jOP3JCR
	 A0inAmE5SB5ekUve7pjbQ22/K8NydEpLE+vme+S9b2BdcAFyOCvTZf5wb2fiP4XqydE2q
	 Kb/l0BxMubxcNKW80nf9iC5pS3DIfd1yUsDfB8hQ7BWOzyJCV/Hm4PjOYcDN3mRiHjwcc
	 WJc/o2DU12QLaadYwsL1fw4As6WMl2O8z2ZW+/6j/fUaaXzJ+lZPFwQwKlN2lrSAgP5X5
	 vBdAv+l2QEE2nDrjl2/1w40NGQjuSZXMHcAXyQqihbNGvAxOWhYr7U6iyq/GEG6JIAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gn6sG5ny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012010.outbound.protection.outlook.com [40.93.195.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91357606A687;
	Mon,  7 Dec 2026 18:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91357606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gn6sG5ny
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mT50KNBbPHTQZ9uTEcvZUepvY1SIFgI2i8uVScVqdz3ShtQErnVIt7xiC0L91v3KI1jTldOlh5xsRUx2zJaYztn8Ezzp/id9zTbGPGgjNMI60B9jEEp5yhh25nfvRo0P1lJthKtEhVNM0WW5cKm3V1HsOqL5Jh4DwQ3zWJfspc66o36vY8mtdFSmp2lk9i+d9qx+sPqhf9yoUWdmYGqSNE+0pl6e1jW+1j/zSL5tRIpXN0PQCU/8WoE20JUcJle3KrsqsHyDQDWjgVUHG0CTo4AF6onjr9U5eZM5EQylVflFRkiBymezdOtRsN64uyM0jkukFTEdRNauKIfqUe4lJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iRb57lngyw2nDjJUM+dmNrqgeZ43p7Thb3Z6RO3PkoA=;
 b=esArvUBDFYrbmbHvS8Ov69gsl0B0Cq5PqXP58TrqXCSxWd+ZCJlfCWCXQ3BkGjt1TCktbAk54z1qmrDdS69PlRDe+B8WNSoMpApkhKk56TsO8xlqeNGa28tKOFvkZhO+zr2IQGjImXrucyFiHYICTmbFF+Y5NHqG1Eld6uMXt1NaKQABZLq4Yv1Dy8iAq6BmgN1vv2G88DQlqtJmFKJ/CU1PZSNZznPRqJ/nVmXY3o4fNVOChWHG7/Tf7FAMU/QrfSKH0K2GGF9qXqxJCmOHE2JHk1lBxqYnb4W/al4w0Sav+D3PfgYsZQm/6VF/zXouXzCyj1smB7s/SZn239F0Xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iRb57lngyw2nDjJUM+dmNrqgeZ43p7Thb3Z6RO3PkoA=;
 b=Gn6sG5nydkqWjPCEPeNItSMnSGHVUnagYr7z3IQoHENa0FAWtKJK2gsuljg7IwaQl673tD/JJJCvmjvZf9gUAj08U7BOw3oyGRQaGord9Xng1WWOFeHuhfq8XyTnJgIdKR4UFenuFbjbE2CmGmPOSHlJu2U5YIwayIIbBiB/3nk=
Received: from CH0P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::18)
 by SN7PR12MB6982.namprd12.prod.outlook.com (2603:10b6:806:262::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:18:17 +0000
Received: from BL2PEPF000352D6.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::77) by CH0P220CA0012.outlook.office365.com
 (2603:10b6:610:ef::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 7
 Dec 2026 18:18:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL2PEPF000352D6.mail.protection.outlook.com (10.167.254.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:18:15 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:14 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:18:09 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Mon, 7 Dec 2026 23:47:37 +0530
Subject: [RFC PATCH net-next 3/4] net: xilinx: tsn: probe the TADMA engine
 from the endpoint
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
Message-ID: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-3-a984b1f35bbf@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D6:EE_|SN7PR12MB6982:EE_
X-MS-Office365-Filtering-Correlation-Id: fdb8f604-e8ef-47fc-a537-08df548e7648
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|5023799004|6133799003|261009223027099003|3023799007|921020|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	etCvq1AEJJOBWCjkjZ8vyXO9+Qb0MFCrjpajlM39YEgw1Vo5tCrIwLGpjg5r5j0UfNgTmV32xECRppkmnR9T4OesDb4cZjKlIYxnv28zlKr+xJzW3vjDyoRLBJfTQp/9HKSSF0Az76FRSW3ajG1xojBB0hdZj0/nwYT1hNJfV6cWlK2z3JxgQPJsjR2uFKvwRuosmcO3uCQ7oupD9rZyFj8Oe0FZpsVe2RehH1ZAzGL96S2h90Vog0D6ASO3ifs7Vocj/a9GEYbanLTdvRUD8PJ9KhOv4uiBPoMLRrUZG+ywdj4TPKZRKEDtMnEyz+NECvfWZzY5pxXyHf2mPXTnS3VzwOPV1ES/kbPU8w4ETm1yXMSHGKARaC7ycC+oYynbtSNvfjOGYiO1VZlZMalnegllp+UTP5cvqMMPbN+ioDm5aqIJPE/9ACwz7Cp44si8aBL5Gy7vBJ/K6QOKF2GSCzfbF2zWdQNTFDPFA9nYesMcEf/Gj7/OfSpwWF0DqVQ77PlD/ICHJ/FUAUCObgMsEF3DE88AifpB1faLUCBRtyG4FJ/K5Y8UkndfhNZzxaO3igo6C8qd8E59LcjlJ6j6R7v++XsUArp7qmvYiqKgJJEw1ZupwgcW5XJiVzE/HQRJQZB6hal7zHFg2sDxAl2yWdVyrOqhxQg3Bq0D97dXstEDy4OY7e7sxylwc5B/oX1LWqWGTGYqOdpSa5gje6HBfogV+osvisute7L5dBe8o/rEgJEtrRXhXYh/GveThOig
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	97oKszvtqnq9mC/G4t3Irm2RjE9YOLns0JoJ/cFU7v8/Glrw5Rbx+SDrbDORSJqBuqV8YCpBPMxVXyTqm953T1oJuDohP0E7yEBWQrt6+GgYSIAxicDATwY5Ob3GzESn2Nq22qqUYus9BKCzMoheAnDH3X7Pt1IUj1EiCn5rE2Xjm3gBPG2mOAj5mL2GWF9w/KvxkaaK8KPnLGdvXxufJv/4dVhJlMUXETfoT2/9SBlhB5STHb8QlitpMiwoDvSxF0beHQG//RH+UK+Q96bpOv+/RWnWA+598rtMK6aHaTA6hk2X8BpxgJl0aemSBcZ26LtEXpY9nB46xOl2lOG5guUX998f8zgE2uiut6kzCWywOCF8YrG2dRBKlfPLe8dWHoe+BsxD9kMzJSNJ3gnfryzQ+S9VVwPVJDjxrIBdu6JIjMqxuOGaHRx2EjvKXYVD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:18:15.6024
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fdb8f604-e8ef-47fc-a537-08df548e7648
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6982

Parse the TADMA output selectors in tx-queues-config during endpoint
probe. If any queue selects a TADMA output, locate the single enabled
TADMA child under the endpoint's TSN parent. Validate the queue mapping
and engine geometry, enable the engine clocks, map its register and
memory window, and set the endpoint device's 40-bit DMA mask.

Keep ordinary TX on MCDMA and skip MCDMA channel requests and ring
allocation for TADMA queues. Leave those queues stopped until the
engine runtime support is added.

TADMA serves the endpoint transmit path, so the endpoint driver
manages the engine's resources directly.

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 drivers/net/ethernet/xilinx/tsn/Makefile           |   2 +-
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c    | 152 ++++++++++++-
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c | 240 +++++++++++++++++++++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h |  62 ++++++
 4 files changed, 448 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/tsn/Makefile b/drivers/net/ethernet/xilinx/tsn/Makefile
index 5886828b386f..4b1a126180b5 100644
--- a/drivers/net/ethernet/xilinx/tsn/Makefile
+++ b/drivers/net/ethernet/xilinx/tsn/Makefile
@@ -1,2 +1,2 @@
 obj-$(CONFIG_XILINX_TSN) += xilinx_tsn.o
-xilinx_tsn-y := xilinx_tsn_main.o xilinx_tsn_ep.o
+xilinx_tsn-y := xilinx_tsn_main.o xilinx_tsn_ep.o xilinx_tsn_tadma.o
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
index 0f4fd965b987..7d131c6de240 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -33,6 +33,7 @@
 #include <net/netdev_queues.h>
 
 #include "xilinx_tsn.h"
+#include "xilinx_tsn_tadma.h"
 
 #define DRIVER_NAME			"xilinx_tsn_ep"
 
@@ -124,13 +125,22 @@ struct xlnx_tsn_ep_dma_chan {
  *	and the TX completion callback stops waking a stopped queue
  * @port_md: per-TUSER-port METADATA_HW_PORT_MUX entries attached on RX,
  *	indexed by port_id (1 for MAC1, 2 for MAC2)
+ * @num_mcdma_tx: number of MCDMA-backed TX queues (from dma-names)
+ * @tx_tadma_output_map: Linux TX queue to TADMA hardware queue (0-2) map
+ * @mcdma_txq: default-selection index to MCDMA-backed TX queue map
+ * @tx_is_tadma: per TX queue flag, true if the queue is served by TADMA
+ * @tadma: TADMA time-triggered TX engine, NULL if the design has no TADMA
  */
 struct xlnx_tsn_ep {
 	struct net_device *ndev;
 	struct device *dev;
 	u32 num_tx_queues;
+	u32 num_mcdma_tx;
 	u32 num_rx_queues;
 	u32 tx_dma_chan_map[TSN_MAX_TX_QUEUE];
+	u32 tx_tadma_output_map[TSN_MAX_TX_QUEUE];
+	u16 mcdma_txq[TSN_MAX_TX_QUEUE];
+	bool tx_is_tadma[TSN_MAX_TX_QUEUE];
 	u32 max_frm_size;
 
 	struct dma_chan *tx_dma[TSN_MAX_TX_QUEUE];
@@ -142,6 +152,9 @@ struct xlnx_tsn_ep {
 	bool closing;
 
 	struct metadata_dst *port_md[XLNX_TSN_EP_PORT_MD_SLOTS];
+
+	/* TADMA time-triggered TX engine, NULL if the design has no TADMA. */
+	struct xlnx_tsn_tadma *tadma;
 };
 
 static inline struct skbuf_dma_descriptor *
@@ -485,6 +498,7 @@ static void ep_exit_dmaengine(struct xlnx_tsn_ep *ep);
 static int ep_open(struct net_device *ndev)
 {
 	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
+	unsigned int i;
 	int ret;
 
 	WRITE_ONCE(ep->closing, false);
@@ -496,7 +510,10 @@ static int ep_open(struct net_device *ndev)
 		return ret;
 	}
 
-	netif_tx_start_all_queues(ndev);
+	/* Start only the queues backed by an MCDMA channel. */
+	for (i = 0; i < ep->num_tx_queues; i++)
+		if (!ep->tx_is_tadma[i])
+			netif_start_subqueue(ndev, i);
 
 	return 0;
 }
@@ -507,8 +524,10 @@ static int ep_stop(struct net_device *ndev)
 	unsigned int i;
 
 	WRITE_ONCE(ep->closing, true);
+	/* TADMA queues have no MCDMA channel to terminate. */
 	for (i = 0; i < ep->num_tx_queues; i++)
-		dmaengine_terminate_sync(ep->tx_chans[i]->chan);
+		if (!ep->tx_is_tadma[i])
+			dmaengine_terminate_sync(ep->tx_chans[i]->chan);
 
 	netif_tx_disable(ndev);
 	ep_exit_dmaengine(ep);
@@ -523,10 +542,21 @@ static void ep_get_drvinfo(struct net_device *ndev, struct ethtool_drvinfo *ed)
 	strscpy(ed->driver, DRIVER_NAME, sizeof(ed->driver));
 }
 
+/* Select only MCDMA queues. Reserve TADMA queues for TSS streams. */
+static u16 ep_select_queue(struct net_device *ndev, struct sk_buff *skb,
+			   struct net_device *sb_dev)
+{
+	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
+	u16 queue = netdev_pick_tx(ndev, skb, sb_dev);
+
+	return ep->mcdma_txq[queue % ep->num_mcdma_tx];
+}
+
 static const struct net_device_ops ep_netdev_ops = {
 	.ndo_open		= ep_open,
 	.ndo_stop		= ep_stop,
 	.ndo_start_xmit		= ep_start_xmit,
+	.ndo_select_queue	= ep_select_queue,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_set_mac_address	= eth_mac_addr,
 };
@@ -673,6 +703,11 @@ static int ep_init_dmaengine(struct xlnx_tsn_ep *ep)
 	}
 
 	for (i = 0; i < ep->num_tx_queues; i++) {
+		/* Leave the slot NULL for TADMA queues, which have no MCDMA ring. */
+		if (ep->tx_is_tadma[i]) {
+			tx_allocated++;
+			continue;
+		}
 		ep->tx_chans[i] = ep_alloc_dma_chan(ep, ep->tx_dma[i], true,
 						    TX_BD_NUM_DEFAULT);
 		if (IS_ERR(ep->tx_chans[i])) {
@@ -747,6 +782,8 @@ static int ep_request_dma_chans(struct xlnx_tsn_ep *ep,
 	int ret;
 
 	for (i = 0; i < ep->num_tx_queues; i++) {
+		if (ep->tx_is_tadma[i])
+			continue;
 		snprintf(name, sizeof(name), "tx_chan%u", ep->tx_dma_chan_map[i]);
 		chan = dma_request_chan(ep->dev, name);
 		if (IS_ERR(chan)) {
@@ -777,9 +814,17 @@ static int ep_request_dma_chans(struct xlnx_tsn_ep *ep,
 static int ep_reset_dma_controller(struct xlnx_tsn_ep *ep)
 {
 	struct xilinx_vdma_config cfg = { .reset = 1 };
+	unsigned int i;
 	int ret;
 
-	ret = xilinx_vdma_channel_set_config(ep->tx_dma[0], &cfg);
+	/* Reset through an MCDMA channel because queue 0 may use TADMA. */
+	for (i = 0; i < ep->num_tx_queues; i++)
+		if (ep->tx_dma[i])
+			break;
+	if (i == ep->num_tx_queues)
+		return -ENODEV;
+
+	ret = xilinx_vdma_channel_set_config(ep->tx_dma[i], &cfg);
 	if (ret < 0)
 		return dev_err_probe(ep->dev, ret,
 				     "failed to reset DMA controller\n");
@@ -795,8 +840,10 @@ static int ep_reset_dma_controller(struct xlnx_tsn_ep *ep)
 static int ep_parse_tx_queue_config(struct xlnx_tsn_ep *ep,
 				    struct device_node *txcfg_np, u16 tx_present)
 {
+	DECLARE_BITMAP(output_seen, TSN_TADMA_NUM_QUEUES) = {};
 	DECLARE_BITMAP(queue_seen, TSN_MAX_TX_QUEUE) = {};
 	DECLARE_BITMAP(chan_seen, TSN_MAX_TX_QUEUE) = {};
+	unsigned int mcdma_count = 0;
 	unsigned int count = 0;
 	int ret;
 
@@ -815,6 +862,31 @@ static int ep_parse_tx_queue_config(struct xlnx_tsn_ep *ep,
 					     "tx-config: queue %u described twice\n",
 					     queue);
 
+		if (of_property_present(qnode, "xlnx,tadma-output-channel")) {
+			if (of_property_present(qnode, "xlnx,dma-channel-num"))
+				return dev_err_probe(ep->dev, -EINVAL,
+						     "tx-config: queue %u requires exactly one DMA selector\n",
+						     queue);
+
+			ret = of_property_read_u32(qnode, "xlnx,tadma-output-channel",
+						   &chan);
+			if (ret)
+				return dev_err_probe(ep->dev, ret,
+						     "tx-config: invalid TADMA output on queue %u\n",
+						     queue);
+
+			if (chan >= TSN_TADMA_NUM_QUEUES ||
+			    test_and_set_bit(chan, output_seen))
+				return dev_err_probe(ep->dev, -EINVAL,
+						     "tx-config: invalid or duplicate TADMA output %u\n",
+						     chan);
+
+			ep->tx_tadma_output_map[queue] = chan;
+			ep->tx_is_tadma[queue] = true;
+			count++;
+			continue;
+		}
+
 		ret = of_property_read_u32(qnode, "xlnx,dma-channel-num", &chan);
 		if (ret)
 			return dev_err_probe(ep->dev, ret,
@@ -832,6 +904,7 @@ static int ep_parse_tx_queue_config(struct xlnx_tsn_ep *ep,
 					     chan);
 
 		ep->tx_dma_chan_map[queue] = chan;
+		mcdma_count++;
 		count++;
 	}
 
@@ -840,6 +913,17 @@ static int ep_parse_tx_queue_config(struct xlnx_tsn_ep *ep,
 				     "tx-config: described %u queues but expected %u\n",
 				     count, ep->num_tx_queues);
 
+	if (mcdma_count != ep->num_mcdma_tx)
+		return dev_err_probe(ep->dev, -EINVAL,
+				     "tx-config: %u MCDMA queues but %u TX channels in dma-names\n",
+				     mcdma_count, ep->num_mcdma_tx);
+
+	/* Build a dense selection table even when MCDMA queues are interleaved. */
+	mcdma_count = 0;
+	for (count = 0; count < ep->num_tx_queues; count++)
+		if (!ep->tx_is_tadma[count])
+			ep->mcdma_txq[mcdma_count++] = count;
+
 	return 0;
 }
 
@@ -920,6 +1004,28 @@ static int ep_count_dma_channels(struct device *dev, u32 *out_tx, u32 *out_rx,
 	return 0;
 }
 
+/*
+ * Count TADMA-backed TX queues declared in "tx-queues-config". These
+ * queues select "xlnx,tadma-output-channel" and are served by the TADMA
+ * engine rather than an MCDMA channel, so dma-names does not list them.
+ */
+static unsigned int ep_count_tadma_tx_queues(struct device *dev)
+{
+	struct device_node *txcfg_np;
+	unsigned int tadma = 0;
+
+	txcfg_np = of_get_child_by_name(dev->of_node, "tx-queues-config");
+	if (!txcfg_np)
+		return 0;
+
+	for_each_child_of_node_scoped(txcfg_np, qnode)
+		if (of_property_present(qnode, "xlnx,tadma-output-channel"))
+			tadma++;
+
+	of_node_put(txcfg_np);
+	return tadma;
+}
+
 static void ep_free_port_md(struct xlnx_tsn_ep *ep)
 {
 	int i;
@@ -962,6 +1068,7 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 	struct xlnx_tsn_ep *ep;
 	u8 mac_addr[ETH_ALEN];
 	u16 tx_present = 0;
+	u32 num_tadma;
 	int ret;
 	int i;
 
@@ -985,12 +1092,20 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 				     "invalid xlnx,num-priorities %u\n",
 				     num_prio);
 
-	if (num_tx_dma_channels != num_prio)
+	num_tadma = ep_count_tadma_tx_queues(dev);
+	if (num_tadma > TSN_TADMA_NUM_QUEUES)
+		return dev_err_probe(dev, -EINVAL, "too many TADMA outputs\n");
+	if (num_tx_dma_channels + num_tadma > TSN_MAX_TX_QUEUE)
+		return dev_err_probe(dev, -EINVAL,
+				     "too many TX queues: %u MCDMA + %u TADMA (max %u)\n",
+				     num_tx_dma_channels, num_tadma, TSN_MAX_TX_QUEUE);
+
+	if (num_tx_dma_channels + num_tadma != num_prio)
 		return dev_err_probe(dev, -EINVAL,
 				     "TX channel count %u must equal num-priorities %u\n",
-				     num_tx_dma_channels, num_prio);
+				     num_tx_dma_channels + num_tadma, num_prio);
 
-	ndev = alloc_etherdev_mqs(sizeof(*ep), num_tx_dma_channels,
+	ndev = alloc_etherdev_mqs(sizeof(*ep), num_tx_dma_channels + num_tadma,
 				  num_rx_dma_channels);
 	if (!ndev)
 		return -ENOMEM;
@@ -999,11 +1114,13 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 	ndev->netdev_ops = &ep_netdev_ops;
 	ndev->ethtool_ops = &ep_ethtool_ops;
 	ndev->features = NETIF_F_SG;
+	netif_tx_stop_all_queues(ndev);
 
 	ep = netdev_priv(ndev);
 	ep->ndev = ndev;
 	ep->dev = dev;
-	ep->num_tx_queues = num_tx_dma_channels;
+	ep->num_tx_queues = num_tx_dma_channels + num_tadma;
+	ep->num_mcdma_tx = num_tx_dma_channels;
 	ep->num_rx_queues = num_rx_dma_channels;
 	ep->max_frm_size = TSN_MAX_VLAN_FRAME_SIZE;
 
@@ -1029,6 +1146,27 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_release_chans;
 
+	if (num_tadma) {
+		struct xlnx_tsn_tadma_qcfg qcfg[TSN_TADMA_NUM_QUEUES];
+		unsigned int n = 0;
+
+		for (i = 0; i < ep->num_tx_queues; i++) {
+			if (!ep->tx_is_tadma[i])
+				continue;
+			qcfg[n].txq = i;
+			qcfg[n].qno = ep->tx_tadma_output_map[i];
+			n++;
+		}
+
+		ep->tadma = xlnx_tsn_tadma_probe(dev, ndev, qcfg, n);
+		if (IS_ERR(ep->tadma)) {
+			ret = dev_err_probe(dev, PTR_ERR(ep->tadma),
+					    "failed to probe TADMA engine\n");
+			ep->tadma = NULL;
+			goto err_release_chans;
+		}
+	}
+
 	ret = of_get_mac_address(dev->of_node, mac_addr);
 	if (ret == -EPROBE_DEFER) {
 		goto err_release_chans;
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c
new file mode 100644
index 000000000000..1a196ff66195
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * AMD/Xilinx TSN Time-Aware DMA (TADMA) engine.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ *
+ * TADMA is a time-triggered TX engine. Software programs a per-stream
+ * schedule in the Stream Fetch Memory (SFM). For each frame, software
+ * puts a DDR buffer descriptor in the Address/Length Memory (ALM) and
+ * advances the stream write pointer. The engine fetches the frame from
+ * DDR at the scheduled cycle offset and transmits it autonomously. A
+ * completion interrupt lets the driver reclaim the buffer.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/dma-mapping.h>
+#include <linux/io.h>
+#include <linux/netdevice.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/slab.h>
+
+#include "xilinx_tsn_tadma.h"
+
+/* SFM stream fetch entry, mirrors the two hardware words. */
+struct xtadma_sfm_entry {
+	u32 tticks;
+	u32 cfg;
+};
+
+/* ALM address/length entry, mirrors the two hardware words. */
+struct xtadma_alm_entry {
+	u32 addr;
+	u32 cfg;
+};
+
+/**
+ * struct xlnx_tsn_tadma - TADMA engine instance
+ * @dev: endpoint device used for allocation and register mapping
+ * @ndev: conduit netdev the engine transmits on
+ * @regs: TADMA register/memory window
+ * @dma_clk: register, memory and AXI master clock of the engine
+ * @rtc_clk: 125 MHz clock running the engine schedule timers
+ * @irq: frame-fetch completion interrupt
+ * @num_streams: number of streams (SFM/pointer entries) in hardware
+ * @num_entries: number of SFM fetch entries in hardware
+ * @num_buffers: DDR buffers per stream (ALM ring depth)
+ * @queue_mask: bitmask of TADMA hardware queues present (BIT(qno))
+ * @qno_txq: TADMA hardware queue number -> Linux TX queue index
+ */
+struct xlnx_tsn_tadma {
+	struct device *dev;
+	struct net_device *ndev;
+	void __iomem *regs;
+	struct clk *dma_clk;
+	struct clk *rtc_clk;
+	int irq;
+
+	u32 num_streams;
+	u32 num_entries;
+	u32 num_buffers;
+
+	u32 queue_mask;
+	int qno_txq[TSN_TADMA_NUM_QUEUES];
+};
+
+static void xtadma_clk_put(void *clk)
+{
+	clk_put(clk);
+}
+
+static void xtadma_clk_disable(void *clk)
+{
+	clk_disable_unprepare(clk);
+}
+
+/*
+ * Look up clocks on the TADMA child node and tie their lifetime to the
+ * endpoint device, which controls the engine.
+ */
+static struct clk *xtadma_clk_get_enabled(struct device *dev,
+					  struct device_node *np,
+					  const char *name)
+{
+	struct clk *clk;
+	int ret;
+
+	clk = of_clk_get_by_name(np, name);
+	if (IS_ERR(clk))
+		return clk;
+
+	ret = devm_add_action_or_reset(dev, xtadma_clk_put, clk);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = clk_prepare_enable(clk);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = devm_add_action_or_reset(dev, xtadma_clk_disable, clk);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return clk;
+}
+
+/* Return a reference to the single enabled TADMA child. */
+static struct device_node *xtadma_find_node(struct device *dev)
+{
+	struct device_node *parent, *np = NULL;
+
+	parent = of_get_parent(dev->of_node);
+	if (!parent)
+		return ERR_PTR(-ENODEV);
+
+	for_each_available_child_of_node_scoped(parent, child) {
+		if (!of_device_is_compatible(child, "xlnx,ta-dma-1.0"))
+			continue;
+		if (np) {
+			of_node_put(np);
+			np = ERR_PTR(-EINVAL);
+			break;
+		}
+		np = of_node_get(child);
+	}
+	of_node_put(parent);
+
+	return np ?: ERR_PTR(-ENODEV);
+}
+
+struct xlnx_tsn_tadma *xlnx_tsn_tadma_probe(struct device *dev,
+					    struct net_device *ndev,
+					    const struct xlnx_tsn_tadma_qcfg *qcfg,
+					    unsigned int num_queues)
+{
+	struct xlnx_tsn_tadma *td;
+	struct device_node *np;
+	struct resource res;
+	unsigned int i;
+	int ret;
+
+	np = xtadma_find_node(dev);
+	if (IS_ERR(np))
+		return ERR_CAST(np);
+
+	td = devm_kzalloc(dev, sizeof(*td), GFP_KERNEL);
+	if (!td) {
+		ret = -ENOMEM;
+		goto err_put;
+	}
+
+	td->dev = dev;
+	td->ndev = ndev;
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	if (ret)
+		goto err_put;
+	for (i = 0; i < TSN_TADMA_NUM_QUEUES; i++)
+		td->qno_txq[i] = -1;
+
+	for (i = 0; i < num_queues; i++) {
+		enum xtadma_qno qno = qcfg[i].qno;
+
+		if (qno >= TSN_TADMA_NUM_QUEUES ||
+		    qcfg[i].txq >= ndev->num_tx_queues ||
+		    (td->queue_mask & BIT(qno))) {
+			ret = -EINVAL;
+			goto err_put;
+		}
+		td->queue_mask |= BIT(qno);
+		td->qno_txq[qno] = qcfg[i].txq;
+	}
+
+	td->dma_clk = xtadma_clk_get_enabled(dev, np, "dma");
+	if (IS_ERR(td->dma_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(td->dma_clk),
+				    "failed to enable TADMA dma clock\n");
+		goto err_put;
+	}
+
+	td->rtc_clk = xtadma_clk_get_enabled(dev, np, "rtc");
+	if (IS_ERR(td->rtc_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(td->rtc_clk),
+				    "failed to enable TADMA rtc clock\n");
+		goto err_put;
+	}
+
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		goto err_put;
+
+	ret = of_property_read_u32(np, "xlnx,num-streams", &td->num_streams);
+	if (ret)
+		goto err_put;
+	ret = of_property_read_u32(np, "xlnx,num-fetch-entries", &td->num_entries);
+	if (ret)
+		goto err_put;
+	ret = of_property_read_u32(np, "xlnx,num-buffers-per-stream",
+				   &td->num_buffers);
+	if (ret)
+		goto err_put;
+
+	if (!td->num_streams ||
+	    td->num_streams > FIELD_MAX(XTADMA_STR_ID_MASK) + 1 ||
+	    !td->num_entries ||
+	    td->num_entries > (XTADMA_LSFM_OFFSET - XTADMA_USFM_OFFSET) /
+			      sizeof(struct xtadma_sfm_entry) ||
+	    td->num_streams < num_queues ||
+	    td->num_entries < num_queues ||
+	    td->num_buffers < 2 ||
+	    td->num_buffers > FIELD_MAX(XTADMA_PM_WR_MASK) + 1) {
+		ret = -EINVAL;
+		goto err_put;
+	}
+
+	if (resource_size(&res) < XTADMA_ALM_OFFSET +
+	    td->num_streams * td->num_buffers * sizeof(struct xtadma_alm_entry)) {
+		ret = -EINVAL;
+		goto err_put;
+	}
+	td->regs = devm_ioremap_resource(dev, &res);
+	if (IS_ERR(td->regs)) {
+		ret = PTR_ERR(td->regs);
+		goto err_put;
+	}
+
+	td->irq = of_irq_get(np, 0);
+	if (td->irq <= 0) {
+		ret = td->irq ?: -EINVAL;
+		goto err_put;
+	}
+
+	of_node_put(np);
+	return td;
+
+err_put:
+	of_node_put(np);
+	return ERR_PTR(ret);
+}
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h
new file mode 100644
index 000000000000..59f65f69a3ae
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * AMD/Xilinx TSN Time-Aware DMA (TADMA) engine.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ *
+ * TADMA is a time-triggered TX engine. It fetches frames from DDR at a
+ * scheduled offset within a Qbv cycle and pushes them out on one of
+ * three AXI4-Stream master interfaces (queues 0-2).
+ * The schedule is programmed once per stream through the Stream Fetch
+ * Memory (SFM). The engine then transmits autonomously each cycle.
+ */
+#ifndef _XILINX_TSN_TADMA_H
+#define _XILINX_TSN_TADMA_H
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+/* Register / memory windows (byte offsets from the TADMA reg base). */
+#define XTADMA_USFM_OFFSET		0x1000	/* upper stream fetch memory */
+#define XTADMA_LSFM_OFFSET		0x2000	/* lower stream fetch memory */
+#define XTADMA_ALM_OFFSET		0x40000	/* address/length memory */
+
+/* Pointers memory: one 32-bit word per stream. */
+#define XTADMA_PM_WR_MASK		GENMASK(23, 16)
+
+/* Stream fetch memory entry (two 32-bit words: tticks, cfg). */
+#define XTADMA_STR_ID_MASK		GENMASK(7, 0)
+
+/*
+ * TADMA hardware queue numbers encoded in the SFM entry.
+ * These values are independent of Linux TX queue indices.
+ */
+enum xtadma_qno {
+	XTADMA_QUEUE0 = 0,
+	XTADMA_QUEUE1 = 1,
+	XTADMA_QUEUE2 = 2,
+};
+
+/* Number of TADMA hardware output queues. */
+#define TSN_TADMA_NUM_QUEUES		3
+
+struct device;
+struct net_device;
+struct xlnx_tsn_tadma;
+
+/**
+ * struct xlnx_tsn_tadma_qcfg - one TADMA-backed TX queue
+ * @txq: Linux TX queue index that feeds this TADMA output
+ * @qno: TADMA hardware queue number for this Linux TX queue
+ */
+struct xlnx_tsn_tadma_qcfg {
+	u16 txq;
+	enum xtadma_qno qno;
+};
+
+struct xlnx_tsn_tadma *xlnx_tsn_tadma_probe(struct device *dev,
+					    struct net_device *ndev,
+					    const struct xlnx_tsn_tadma_qcfg *qcfg,
+					    unsigned int num_queues);
+
+#endif /* _XILINX_TSN_TADMA_H */

-- 
2.43.0

