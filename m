Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259686;
	b=ArEla2RHzvVLQWr3CaHqtL3ORkI/RL8tXqAgYy9GSB/OC8Z+M++12DSwf/kUy5r/Aj5z
	 9A8sxrugO//L7O3uCZPMBjqsi7KloXHJLxh1U4SbQszf38B8eh1ZUJNRz1IkGobkhPKZs
	 18gSeY0zL3MhKR8PXHFUkEzaGLVGq3GVYLgixPVA99vYWMsq1q1yJ2f/kuEeGWBTQOKCL
	 6LdFc8vuwcwrcNe/Eq6pNdzPtgz5Vx8XQMp5cMqquGcNU8InIOmvJsssraf0pOnVYsSA/
	 4jO7OB8ludyohbj2DSxlhdVn25hBpJdN8NiPRIFegkME6iMK5TlijqGz18rYnj9enGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259686;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rNRYI08FzaNuM/l71qTB0F6DLL4ZwuKNCSQFXc7zXjI=;
	b=dwzGqMGFno75F7xueXJ3fS2KYXSorOYmH8RAAfB5eWJfyRMGRp/lAToi4CJQprCBnb06
	 OVtkB2MT50YJ/RPeA0fS/lp2T+z80quYEufblSpXp+K5mtYsvSUKngSjZ3kd9+WxrWvHv
	 WAOoSpCDV2lpFDacaDFO23OWmBO1IpZT8CCnE2SwA1DjEuVvqLNoA9ncRtQ8cggNSrcQk
	 s9BWzPXCVmTzCWOMff74Uz1U65Ko/EiiPWB7D80vRz5m9JBj5JK5h8HafCH7tAtZwFuSj
	 L5EdnMapjPtzILXlD3vM20u6f7d6NQ5k87hk1hWo9nrMH8GoVVsWrhgbDyk/NhR8EKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M5Nu2Atb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010011.outbound.protection.outlook.com [52.101.85.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD52606B8B3;
	Mon, 14 Dec 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD52606B8B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M5Nu2Atb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HT4IPiZPoyMnlCrfzbmBmUgCMpCMQ3VeGxQM8VRXENAVfWHW+89xscygw9br8YmDW8+EzI7WAWW5RPU+MHnZcqUFFZN4EFe44vGaakeP1EFPWvTHaK4pHw60ChbnLL8J+9eGcdbhfuLYr75bubbL9A7X+zr8ABtYA8dkIOUvOeBUQofd0/lSBCiac9VraZ4LC2IIaVlBQC6quGxsBKciqY7KboenWtr2V64B4RpajmwXdvA5Z9WMl1WKVvKS8ffR9wMG3Lc+nUU6Q9jKcCjecr2Lgir4wjDsHMm9e+u1fRbzH1MqEOHgJDsMLYMFZthhcLBnQep6wd7lmg7TEgHukA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rNRYI08FzaNuM/l71qTB0F6DLL4ZwuKNCSQFXc7zXjI=;
 b=SojZrnWoIGZud6Bky4It8Bty1YWPvBDdgkgl2Q9crqi0n7ayG/Wll3nq3JHbrNdOPvB7XKpb1Wf2tIQkwDgKivglT1wEMyHxHc64GpX4XZXgaqxHeZxH0ZfcxOiB6FbacIciMjZohBv3qjYZJHFMg2swXCczzzqWjlqyphUAorJ+Cr4ZvmP246DVLQgmMxsH6dkWWUNRHOGSrPl90UUVSfRY+v1aUPn7VkbJ/ryJyL3ABmn5yvIbqRTKWIcO28DHZU/NnG+LkI3u2sYvB9aafZC/c8Z0g+RFSwWPx09cylKOQBNxhONnLDYm91VnRZ8SptkPLiArcWfhOz5SBSFG8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rNRYI08FzaNuM/l71qTB0F6DLL4ZwuKNCSQFXc7zXjI=;
 b=M5Nu2AtbYT/Bpb5xPfDEdTX1VCmQlxKdTmUWPr9seUj7Tj/AnqYQxw7HQ89wYPSN8vbLMFiybQaG0Id8wemkSrfM3XEx2GbkyQdPfskMV7eZDc+iOrfkVTEV0DfK2M94gxKlB7r2J0MX90oPZG2IkwiD3i5+PxKAsat7J2zumWU=
Received: from MW4PR04CA0245.namprd04.prod.outlook.com (2603:10b6:303:88::10)
 by BL3PR12MB6524.namprd12.prod.outlook.com (2603:10b6:208:38c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:48:00 +0000
Received: from CO1PEPF00018861.namprd02.prod.outlook.com
 (2603:10b6:303:88:cafe::10) by MW4PR04CA0245.outlook.office365.com
 (2603:10b6:303:88::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 14:48:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018861.mail.protection.outlook.com (10.167.249.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 14:48:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 08:47:58 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 08:47:55 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
To: <radhey.shyam.pandey@amd.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <michal.simek@amd.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>
Subject: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length from residue in dmaengine path
Date: Mon, 14 Dec 2026 20:17:54 +0530
Message-ID: <20261214144754.501532-1-srinivas.neeli@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018861:EE_|BL3PR12MB6524:EE_
X-MS-Office365-Filtering-Correlation-Id: 04365a74-5221-4cfe-eb2a-08df59f13fd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|6133799003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	TQ2AA40FLY8jj58EjF1vV4Rc6TSTMEIXh9Md8S28L2RecftkPwjFi3KbouHP8LSSEWwcUDzGk9NHVjJrys6wFOXhhmysrsd8oKRibBVYqdOxXJ2b7FV4aKDS3zAk3aXr3Ox9FzEGg01Sy041sb7ja/Hmawrhd9wgcd/1xIgG5r/GK7sFonocOSVhjuHoQ4th0xTHBfwxHc0S6r6yoCBotwGTqFJ+lYJOQP6yQIbJY5arivuBF+hNomyd3b5xw2DX0fKSR2S6zr+9XtevH9W6VJeT0sf9OR3jNr9qRre3kT3sfZnBZb4MiTshwzbu0DFTx4bMjNKATTtjUp1EZgvl3WPxdPvkdfecq9AFizahaVNKqkJIcDQXR+WmwONGJL1Aqucpkj5pWa5QsTAS5fjIGilfuhgdxU97iZinIiTipLGFS2KfQgYc6lU1LTGp/mws8RO+OZW/InA7kgn5XKKoqKUhDv4467MB6D+bm3StithwO1qHgBoG2scyyhhaZPMlQh3RuAWo8NhBIzc7U4/uAydCObAUKcYIAI6HqVYNlJlKUblAhD08Wa7w9P3vby/ooqK10w95Cv/KR6AFXxIIEwg0tmkaRrLs4xNBjmi5gx8m0E8w3q9c1ldEhAotkt++eM9IPjBWwLChkV7dxXOv2A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	L5XPKSgBttyqbOmBqELDHsmyFKSD55fm8PSU40gP7VLSvfAquNpc4HyiECJ/ast+U6wheMsLBRkAXU1PGsUuFu/0WX6OirSsw8hnDT3aR6sUcDnNMCMGJOTqfwwcvpNIKS2l4vpDECnKPvUxtG87TrMFftp9QFaxNmraZ0GY0EoX7XehhmwTMHfX54W4lAbggffKZoQ6Fy8X2X1jHFFc4OkXFoyS8Bzu/p6eqI/HY6YTyoljzMPB7O8vYJNqFBgJ/1DldT2U9REbsQh6KRbRqYCTvI5ZnEPaur8hRaqbpksG1QddPCa5y0ezbcjNoAvpAHXk9hfUqj+85Jkf0CJlb1/1FNC4uooyWpx0KXLXGIGhdMDQoVH6sDaAxtxwyTJRO5MMKWLSMa4LsGMwAKmIH0DkB23Q7eZAFZeC5CxR+ImG0GisGFJGnk/fWzQudHfI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:48:00.1529
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 04365a74-5221-4cfe-eb2a-08df59f13fd5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018861.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6524

The dmaengine RX path derived the received frame length from the descriptor
APP metadata. That only works when the optional AXI4-Stream status/control
interface is present, because the hardware populates the APP fields solely
when that interface is enabled. On designs without it the length read back
is invalid.

The AXI DMA engine already reports how many bytes it wrote into the buffer
through the standard dmaengine residue mechanism. Compute the RX frame
length as the posted buffer length minus result->residue, which is
independent of the status/control interface.

Drop the descriptor metadata lookup, which was only used for this purpose.
Detect a failed transfer from dmaengine_result.result instead of the
metadata pointer return value, and remove the now unused LEN_APP macro.

The transmit path is unaffected. It still passes APP metadata for checksum
offload and derives its length from the skb.

Fixes: 6a91b846af85 ("net: axienet: Introduce dmaengine support")
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Reviewed-by: Suraj Gupta <suraj.gupta2@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
Changes in v3:
- Drop the "including multi-descriptor frames" claim from the commit
  message. This patch only removes the RX length dependency on the
  APP words, which are not populated when the AXI4-Stream
  status/control interface is absent. RX frames spanning multiple
  BDs in one dmaengine descriptor are not handled correctly by the
  existing code either. That pre-existing issue will be addressed in
  a separate series.
- No functional change from v2.

Changes in v2:
- Refresh the patch against next-20261120 to address the reported
  git am failure. No intended change to the RX logic.
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726

Apply failure reported in:
https://lore.kernel.org/lkml/20261123140311.GB31322@horms.kernel.org/

This patch was originally posted as part of the MCDMA series and can
be applied independently of the other patches in that series.
https://lore.kernel.org/lkml/20260818174151.1608971-4-srinivas.neeli@amd.com/
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 7e83c4b5f193..5b4998e2ca14 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -55,7 +55,6 @@
 #define TX_BD_NUM_MAX			4096
 #define RX_BD_NUM_MAX			4096
 #define DMA_NUM_APP_WORDS		5
-#define LEN_APP				4
 #define RX_BUF_NUM_DEFAULT		128
 
 /* Must be shorter than length of ethtool_drvinfo.driver field to fit */
@@ -1219,30 +1218,27 @@ axienet_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 static void axienet_dma_rx_cb(void *data, const struct dmaengine_result *result)
 {
 	struct skbuf_dma_descriptor *skbuf_dma;
-	size_t meta_len, meta_max_len, rx_len;
 	struct axienet_local *lp = data;
 	struct sk_buff *skb;
-	u32 *app_metadata;
+	size_t rx_len;
 	int i;
 
 	skbuf_dma = axienet_get_rx_desc(lp, lp->rx_ring_tail++);
 	skb = skbuf_dma->skb;
-	app_metadata = dmaengine_desc_get_metadata_ptr(skbuf_dma->desc, &meta_len,
-						       &meta_max_len);
 	dma_unmap_single(lp->dev, skbuf_dma->dma_address, lp->max_frm_size,
 			 DMA_FROM_DEVICE);
 	skbuf_dma->skb = NULL;
 
-	if (IS_ERR(app_metadata)) {
+	if (result->result != DMA_TRANS_NOERROR) {
 		if (net_ratelimit())
-			netdev_err(lp->ndev, "Failed to get RX metadata pointer\n");
+			netdev_err(lp->ndev, "RX DMA transfer failed\n");
 		dev_kfree_skb_any(skb);
 		lp->ndev->stats.rx_dropped++;
 		goto rx_submit;
 	}
 
-	/* TODO: Derive app word index programmatically */
-	rx_len = (app_metadata[LEN_APP] & 0xFFFF);
+	/* Actual length = posted buffer length - residue. */
+	rx_len = lp->max_frm_size - result->residue;
 	skb_put(skb, rx_len);
 	skb->protocol = eth_type_trans(skb, lp->ndev);
 	skb->ip_summed = CHECKSUM_NONE;
-- 
2.43.0

