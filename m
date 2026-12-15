Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330734;
	b=SLkHMmzWf722BYIff48e59NKNx+j+QbleU2HeKOXKOGrDBQxDR63LNA9kUd0Qxe2g3/O
	 6q5BkXF1yzNXQ0dxEhYYcKJgiAyRJEyiVM+lMbM2AC0stbOZbXPJ7UptyDxPHZcuoExIP
	 FbFU0+/H6bhGkT0RGRAXvazv+6M1u+GhWEYUmK7Xu8lAF0TeAdj1f5K9L8w7k0Dq5B7k+
	 2+UdzenTNz8R47kXyBEozbtxh0ZGQ/4aYWBHT8xvKULVjkLR0XejhDJ3PmH7kjvP/bqRr
	 nL0ShBtooyQoMe0/d9deFFKT3/GTQJcS9nsE2ep7F5rycAp7TuExJRVxrikFfm42vxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330734;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=h3hcSOzHy2prqmxZjFhfDwRFgI3JBcl2CEpygRMnoNA=;
	b=f0b1HXJfZHjigklrDxro0mlxjZnIt36TXmuMy7i4yyVLW9lVnWGlTpiaaMFt8o2X+cQb
	 ji73B1F+adq1jGdvR34W3duFysENW3oZ1AoAm6h6eadrN81fpFlNjbF9g+K4ORiAmQP5A
	 nMgqUe1pkWSMkMjF3WKvpuo+CaKa5+nWHIwUUVPP9NCV0U77heuWREpyI0IdVAAiU1wIw
	 n4MPcY1JDZnT6fZM0gXGJu9jAcLrY1IecHPK+lNr1tXNX/6OeAJOREwNMya7/t5VDVFt6
	 KkcmgdHZ3x0S233xfa9Pf5gCQ2PFUiR+Fut97h6e4ZPL+dI1fpExnzUNQWakajgeGag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KUdvLXnG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.65
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012065.outbound.protection.outlook.com [40.93.195.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EEA606A33E;
	Tue, 15 Dec 2026 10:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EEA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KUdvLXnG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XcU7Tko55LrTGYHA6XPEsQrQ9aX7Bf5VjaMcryIuXuZfTUw+vnoE5pTun0/GV5xuAy7MZq98oHdlgHYkZ//4VImPSONx1AbpTfH23H2Rg0MfKfgiTXRwQCtcQ4iyi76TBbZdOYnGbVP0Q2Owm/rjvcvKNekMoIntVZOEakopgnksNiBrtkDcsaUjk8w4syKzxYnUp0QJSyibZ6GLHXwAVJl3QlSuOlnnKVwTgKnT2pY88PAzQq36r1QRmvIrGIyCsuxj0DsKXv7/WVA9+Rmv+rtufwXGV3xIWBCGXCZmyPYYqRuYXTma/KjQ4M2fWBxcVCuARzjtRnUU4LrPU22YsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h3hcSOzHy2prqmxZjFhfDwRFgI3JBcl2CEpygRMnoNA=;
 b=hffU/JksJhethW6ncyAxRu2t7mw+97Bmvi5C+ZUrt5XOVAPC10GwJYBq/vHJu8yOsdYt1UMnpQqU4V38mFCb6RlGp4be+ViGThUIltWWsoY0s/5/q3trxkI4fQ/J9AyIPKfusBS11knQwSA+8sZ3lFD/3s51VJhDrfNyq2BZpVPiOXL3ncm0uNvIQsBAkjNCsv1ZeiLmfGIHJy1dBACtsUapjVE/4OrQW9y93hmJ+89U2lQ3MIm7Vkizpqk94ak6g4KyGa0n19sCcCUn3S4rhtjlSOTzNmvDQ2bbPpnmixmgkSQFzxATpEgMjQ4RhJeemjjzKH+4zJ+8+TtHHwl3Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h3hcSOzHy2prqmxZjFhfDwRFgI3JBcl2CEpygRMnoNA=;
 b=KUdvLXnGRKYEtOlNMjWWR90Oe90A/v41CPJmn8IxfH2rWbuF4PM9vY6Iwo8ej2U82+r28j5/pomuojkJ67MyX5mWUY2nlCCpF9zkIDzOrtNCDKGKpNHaE03rTDw3w1tVI5Lo551yODXiTCQ0FrI3pWW/ipTdzUDY1eDErxv1ri0=
Received: from DS1PR07CA0028.namprd07.prod.outlook.com (2603:10b6:8:44d::17)
 by DS4PR12MB999101.namprd12.prod.outlook.com (2603:10b6:8:2fb::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:32:08 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:8:44d:cafe::78) by DS1PR07CA0028.outlook.office365.com
 (2603:10b6:8:44d::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:32:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:32:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:31:59 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:31:56 -0600
From: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Conor Dooley <conor.dooley@microchip.com>, Russell King
	<linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <vineeth.karumanchi@amd.com>
Subject: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause frame transmission support for GEM
Date: Tue, 15 Dec 2026 16:01:15 +0530
Message-ID: <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DS4PR12MB999101:EE_
X-MS-Office365-Filtering-Correlation-Id: a346b40e-a08a-49b6-e1b7-08df5a96ac07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|7416014|1800799024|376014|23010399003|10067099003|11063799006|3023799007|56012099006|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261009221227099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	EJqEKVNoWyYjspzsd3zrOG5fjvaWB8sAkDzFZtzQcZKysfw58nsWRL5cHSF7tc9PStcZIICzIxyAYakuH1IB0ymthiQgnfDQyO/prp+r/7T8aSPzaEXS+KmyuQ0vXlrVG7FMUgptujRgJDG2jMFqOCn2oN17Y2d9vw6QfWdnpOMge+RxkGMRKys3pqsmhgfspOq/DExi829SYWYG4i7YM/QtF1xRgHCX2s8qFfXM1Y+1ir2E6MQTPwv9JMQvCvue3TXOKaK2MDxjSWZkazAiGyg9H5tcXAsS9+JScgORJE0s7VN9Z+dog4YEYFLsj4M5lI6edkp8rpm0+2e+j/metW5gyGAsqBe+b5fSMoICfjazx0oMyyMbIsSOBA4DArDC/3PticygvHAIowf6rmGLcVfkrTKGktuna5dniXlRxtXmg4WIKVn85wHuGQaeipTu/YjE5n+YqsAGuVP+oKqAc1jdGaZe4vtk2BQOmm/R/JKJutFvnMC/0waS0bQzmZ+4M1si1aiQWfh+SdWu8zfKApF1wwU8aF39qal8x58O3I4XzRGwoDYZw9lT55lOyUR20HFvmTmjH/om3T0hubFklGTCVVeXMSF2RZrB+aOWNyKVH7ABGPVOjPPqiQPCyDDLbI/Vctv/GiNJKX/gGB9gU/tULyLbUzxCrhIEF+BBldB+sp2uTe6quMiqJjiJj/t+z5tw4rWbwXl+BgYE76SOCg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(7416014)(1800799024)(376014)(23010399003)(10067099003)(11063799006)(3023799007)(56012099006)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261009221227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XrwRRzUnsvNBGdQKMPnQZwA7BUSC6BZDh3+5MuNPMgu5RolXk74W0MIcJFlbLIVNVKr2k64ZBYyhVBdiqfEMI0cW/NnAbF3uxrJqc50WzbT07YtZ+VNvb6C08u2TFddMTzL7uW6NKh4JLSQgTAUm3X3sSBKUhiGpWl+8Ezs8ACrglOsTQbQ4Ev398jVYjxYbkjMeUxLYKOmlLtbhLhskJOVx51lsF8juvlvzxjClqPoxymxI1LaEn5Q7zA03KgAWUylTiq+C2WYWB2tN4CMMn2d4++SbRnxPFU+4k317c1DLpk3Rk2Wn7gweVP/rholGi5gLdUD01tXafbn25ItINl1PUk0olragPH3t2CbXLzvJRhMIoACXVvM3yv8LJEMvrhNKIK/JumMUBkvzF/htbEYGsMU8Bexbzi4FqE7f8X9KiYUVMaLH5VOIT3I8aSF5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:32:08.6836
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a346b40e-a08a-49b6-e1b7-08df5a96ac07
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB999101

The driver does not support automatic transmission
of IEEE 802.3 pause frames for GEM. Some GEM platforms provide
an rx_water_mark register that triggers automatic generation of
IEEE 802.3 pause frames when the RX DPRAM fill level crosses
the thresholds programmed in rx_water_mark register.

Implement gem_set_tx_pause() function for automatic transmission
of IEEE 802.3 pause frames for GEM using the rx_water_mark (GEM_RXWMARK)
and tx_pause_quantum (GEM_TXPAUSE) registers.

Since rx_water_mark register is not implemented on all
platforms and cannot be detected from designcfg_debug registers,
define MACB_CAPS_GEM_HAS_RXWMARK capability to limit
rx_water_mark register programming to platforms that implement
the register.

Add platform configuration parameters for the pause quantum
and RX watermark threshold percentages. Use the configured
RX DPRAM depth from designcfg_debug2 register to convert
percentage-based watermark thresholds into absolute hardware
RX watermark values.

Enable this support for Versal using a pause quantum of 0x7fff
and RX watermark thresholds of 90% and 50%. These values were
selected through platform validation to provide sufficient
hysteresis and avoid excessive pause frame generation under
traffic.

Signed-off-by: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
---
 drivers/net/ethernet/cadence/macb.h      | 18 ++++++++++
 drivers/net/ethernet/cadence/macb_main.c | 42 +++++++++++++++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb.h b/drivers/net/ethernet/cadence/macb.h
index 30ad6c7a8548..a855a0d54e83 100644
--- a/drivers/net/ethernet/cadence/macb.h
+++ b/drivers/net/ethernet/cadence/macb.h
@@ -79,9 +79,11 @@
 #define GEM_NCFGR		0x0004 /* Network Config */
 #define GEM_USRIO		0x000c /* User IO */
 #define GEM_DMACFG		0x0010 /* DMA Configuration */
+#define GEM_TXPAUSE		0x003C /* Transmit Pause Quantum */
 #define GEM_PBUFRXCUT		0x0044 /* RX Partial Store and Forward */
 #define GEM_JML			0x0048 /* Jumbo Max Length */
 #define GEM_HS_MAC_CONFIG	0x0050 /* GEM high speed config */
+#define GEM_RXWMARK		0x007C /* Receive Watermark Register */
 #define GEM_HRB			0x0080 /* Hash Bottom */
 #define GEM_HRT			0x0084 /* Hash Top */
 #define GEM_SA1B		0x0088 /* Specific1 Bottom */
@@ -489,6 +491,15 @@
 #define MACB_CLKEN_OFFSET			1
 #define MACB_CLKEN_SIZE				1
 
+/* Bitfields in RXWMARK */
+#define GEM_RXWMARK_HIGH_OFFSET			0
+#define GEM_RXWMARK_HIGH_SIZE			16
+#define GEM_RXWMARK_LOW_OFFSET			16
+#define GEM_RXWMARK_LOW_SIZE			16
+
+/* Default Pause Quantum Value */
+#define GEM_TXPAUSEQUANTUM_DEFAULT		0xFFFF
+
 /* Bitfields in WOL */
 #define MACB_IP_OFFSET				0
 #define MACB_IP_SIZE				16
@@ -787,6 +798,7 @@
 #define MACB_CAPS_USRIO_HAS_MII			BIT(26)
 #define MACB_CAPS_USRIO_HAS_REFCLK_SOURCE	BIT(27)
 #define MACB_CAPS_USRIO_HAS_TSUCLK_SOURCE	BIT(28)
+#define MACB_CAPS_GEM_HAS_RXWMARK		BIT(29)
 
 /* LSO settings */
 #define MACB_LSO_UFO_ENABLE			0x01
@@ -1246,6 +1258,9 @@ struct macb_config {
 	unsigned int		max_tx_length;
 	int	jumbo_max_len;
 	const struct macb_usrio_config *usrio;
+	u16	txpause_quantum;
+	u16	rx_watermark_high_percent;
+	u16	rx_watermark_low_percent;
 };
 
 struct tsu_incr {
@@ -1434,6 +1449,9 @@ struct macb {
 
 	struct macb_pm_data pm_data;
 	const struct macb_usrio_config *usrio;
+	u16	pause_quantum;
+	u16	rx_watermark_low;
+	u16	rx_watermark_high;
 };
 
 #ifdef CONFIG_MACB_USE_HWSTAMP
diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index f89ce9633fb4..901f12c69650 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -955,6 +955,22 @@ static void gem_shuffle_tx_rings(struct macb *bp)
 		gem_shuffle_tx_one_ring(queue);
 }
 
+static void gem_set_tx_pause(struct macb *bp, bool tx_pause)
+{
+	u32 pause_quantum = GEM_TXPAUSEQUANTUM_DEFAULT;
+	u32 rx_watermark = 0;
+
+	if (tx_pause) {
+		pause_quantum = bp->pause_quantum;
+		rx_watermark = GEM_BF(RXWMARK_LOW, bp->rx_watermark_low) |
+			GEM_BF(RXWMARK_HIGH, bp->rx_watermark_high);
+	}
+
+	if (bp->caps & MACB_CAPS_GEM_HAS_RXWMARK)
+		gem_writel(bp, RXWMARK, rx_watermark);
+	gem_writel(bp, TXPAUSE, pause_quantum);
+}
+
 static void macb_mac_link_up(struct phylink_config *config,
 			     struct phy_device *phydev,
 			     unsigned int mode, phy_interface_t interface,
@@ -991,6 +1007,8 @@ static void macb_mac_link_up(struct phylink_config *config,
 			if (speed == SPEED_1000)
 				ctrl |= GEM_BIT(GBE);
 
+			gem_set_tx_pause(bp, tx_pause);
+
 			ctrl |= GEM_BIT(DCPF);
 		}
 
@@ -5402,6 +5420,17 @@ static int macb_init(struct platform_device *pdev,
 		return macb_init_dflt(pdev);
 }
 
+static void macb_init_rx_watermark(struct macb *bp, const struct macb_config *macb_config)
+{
+	u16 rx_pbuf_addr_width;
+	u32 total_words;
+
+	rx_pbuf_addr_width = GEM_BFEXT(RX_PBUF_ADDR, gem_readl(bp, DCFG2));
+	total_words = 1U << rx_pbuf_addr_width;
+	bp->rx_watermark_high = (total_words * macb_config->rx_watermark_high_percent) / 100;
+	bp->rx_watermark_low = (total_words * macb_config->rx_watermark_low_percent) / 100;
+}
+
 static const struct macb_usrio_config at91_default_usrio = {
 	.mii = MACB_BIT(MII),
 	.rmii = MACB_BIT(RMII),
@@ -6203,11 +6232,15 @@ static const struct macb_config versal_config = {
 		MACB_CAPS_GEM_HAS_PTP | MACB_CAPS_BD_RD_PREFETCH |
 		MACB_CAPS_NEED_TSUCLK | MACB_CAPS_QUEUE_DISABLE |
 		MACB_CAPS_QBV |
-		MACB_CAPS_USRIO_HAS_MII,
+		MACB_CAPS_USRIO_HAS_MII |
+		MACB_CAPS_GEM_HAS_RXWMARK,
 	.dma_burst_length = 16,
 	.init = init_reset_optional,
 	.jumbo_max_len = 10240,
 	.usrio = &at91_default_usrio,
+	.txpause_quantum = 0x7FFF,
+	.rx_watermark_high_percent = 90,
+	.rx_watermark_low_percent = 50,
 };
 
 static const struct macb_config eyeq5_config = {
@@ -6410,6 +6443,13 @@ static int macb_probe(struct platform_device *pdev)
 		bp->configured_tx_ring_size = DEFAULT_TX_RING_SIZE;
 	}
 
+	if (bp->caps & MACB_CAPS_GEM_HAS_RXWMARK)
+		macb_init_rx_watermark(bp, macb_config);
+
+	bp->pause_quantum = macb_config->txpause_quantum;
+	if (!bp->pause_quantum)
+		bp->pause_quantum = GEM_TXPAUSEQUANTUM_DEFAULT;
+
 #ifdef CONFIG_ARCH_DMA_ADDR_T_64BIT
 	if (GEM_BFEXT(DAW64, gem_readl(bp, DCFG6))) {
 		err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(44));
-- 
2.44.4

