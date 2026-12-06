Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796573604;
	b=asLEXzHxBxMvRmT3PL7GQTqn77uq6DJ/1QuMTUuH/oO4vZwy10TMI1X+BKbpEp28y6O4
	 UKAbBViiA3VIyrMl1Tw7Mfn5RbKAg+XeXV/pIKA7qj3K3o/DZAOcUdCyKn7agZX1tK63V
	 SQGg2ziXNXV/LpRNoRhRLlAKYiaMEC2AwerhnPnJeuUwJfmRhEjf7cz+zaSMOYG/fMm2V
	 jnfEcZvYUEUuF6eA8kdvu7IWdqb3GdIgnbH/IaNmGFIdMw+pKU/zshK5cdOx96KpJ64H/
	 dyNqd9XcdawGG7i8Q3PI8Z3cjJ0DQ/vfagp6xkpBUVYkfLEfWAT/6lvRGJZ1ksDXynQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573604;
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
	bh=Q+GVZIUobpExKgynJfpXdR0OJxVP3Bl9mnZWaXId3k0=;
	b=Dk+rjRrtKVVWz8FR6AgilL8MeRhdzUXrxGvAX0oBdTJOSP/Lug8sZLDYVqNwxxhThWNv
	 mYOrb9FquQGpmmGVdq/pf9MOkC+rQgtZaPZrcaB2Rz0Okq/inooYmQHmnSPkVhFBEYxzu
	 ZrhxukCUbWixSJFKx4puSuY1y8GXXF841zOeD+M51S1WXaSi83FPpNUVtQX7M7GvrrvsS
	 uFUnmCKhCXcGL/OWPMeUXrCG733wpgOEPTLblwa7etjbYVcTHUqgc/2WbIP2imDLWEDlF
	 98QpQaUn8k//ccerXtJ00/OL17AQgtyxk9Hcl3iLlphW/pxWhKVV9r5s+pzKm1bsVfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LGD+qsoq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013023.outbound.protection.outlook.com [40.93.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A088606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A088606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LGD+qsoq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NugfThz09QFFCbh1awbt6Qqip89tryr4lf0khhMr1F+FxxUCxm3m7xjuo0w7RenLVJA+xrwmVeLdh1V+eLdP3CPpW0fy9gV+Ubj3UED21knLe1fZxN2Df7+iUdiLJm+55Vgb5LO1obCfmJ3E88LbCfoqA7nWP3+8hyHo0qzACWSKnU//FxgyNPcuWIBDkMxlv8wX/v9Q+23EM9HXVaLO7qdF04qSHbJFOSlQmoerINwWp0B5VbxQ5r4V5bgUnPJvNZCGYxpuEjULN8lfDWCiNWE0DCRIo/yOYa0jj6FAIbuIc4iF87OcNzwXEZG/WlNYf5hhlqN5cVB2FBVR0Ryx0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q+GVZIUobpExKgynJfpXdR0OJxVP3Bl9mnZWaXId3k0=;
 b=F9qScbk7J+MsToOHYdnS3RhvHZK2bAkTFq22a7fPwL0akMdoKW2hvUTmgEkS5uUM53XeAuSZ/CfvTiSHvjiqG/UEZ38FSF609aG4LdaKS0lUYfBHSqLXiLIPRKx3C21v97L+MuHozzBTSdzPOasnGvkbE351FSWnL4d9sRR/siJN8hj017kUwqKV8PtSxEHDtqpY1SvzMoIzsA2YATPP0rq33yCn9t8ObsR7e0jKmkKYgHb2ErlLI53UxFU01Wb4IMVnJWHvYjOjg8tfIwSw5HF0nLQ94hBpP1CJz+1fb9NtN3gTPVEDD6MsMs308HW0ARunSaYudPyj9Bh05ULPTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q+GVZIUobpExKgynJfpXdR0OJxVP3Bl9mnZWaXId3k0=;
 b=LGD+qsoq/ewjIEF2Kwb3R5VDV6ZgHsXZOKE5i/xiVqfZtd/x1bN4TUccf/J0HrZ5KHBgPr+amkm9ZmvnGqaRWGZSzAVsuIZElYFuoHq22P0pZKrQxY1EyD8jUvmPnHYGZV0Fztw0AYoSMtXJGrJZKU2+g4Xt4aPikB1/ttbV3Po=
Received: from MW4PR04CA0042.namprd04.prod.outlook.com (2603:10b6:303:6a::17)
 by MW9PR12MB999209.namprd12.prod.outlook.com (2603:10b6:303:301::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 16:13:19 +0000
Received: from MWH0EPF000D894D.namprd05.prod.outlook.com
 (2603:10b6:303:6a:cafe::37) by MW4PR04CA0042.outlook.office365.com
 (2603:10b6:303:6a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 16:13:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000D894D.mail.protection.outlook.com (10.167.249.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 16:13:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:13:11 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 10:13:09 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v5 2/2] i3c: master: amd: Add hot-join support
Date: Sun, 6 Dec 2026 21:42:51 +0530
Message-ID: <20261206161251.3043714-3-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
References: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894D:EE_|MW9PR12MB999209:EE_
X-MS-Office365-Filtering-Correlation-Id: 5013b122-f050-48a4-9a0c-08df53b3d770
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|5023799004|11063799006|6133799003|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fVwGQQcUXpSeMBUBvYltnNJ5avH9LQ+u7XFH/tB9KjadvqTwqpqKVLKvgUJ54NMHGE283jKc2PPA4ljzxRKQTaGnXK9rhv2WRrC0fZq2uEyM40jTe4Y4xy4L7Mv7nlPD97D95xS/Ayx3Yz6YdZ+6gSWZ0egEyaJkSCvIB0ndRTbofVVzUsb2JPw8iDS7evesZjDpglEMk/fXN69I6AFZdInkFks3ZIlaL42SRlC6YTIJfxhq/PpNk2GYe0JuL6dJvjPCD+3QoHrQqFnGnipt2RRFyFPFqBqOf0FI6GWD+D4FuiMQ3Imr6y2PhIhmiXc42/j7SP2QqEXYaXg019A/rgfeS0QHLPdUw7P+2OE6Lblty1gfq1xhp4Gl+Tj3es+D7ZngvIdvXUDBpyM8o2AuXiyzJZNjpmYgJfo+esavQTtYs9i+jmBMTukGcELEJBnD2wnEfCJAZraWQDXnYocjACAhHafTCxA91pYjYDDlu4KUW6CLlob9HJbR630Iu93muH4a7F8qKS+G/UScg/RN5172pWPnxSarJzWsvdxOf1QJi3cpAACVDlLCGF0PYiUaTLVPJrnQJfVUVqioPotsp8bBrIwZXDctvjYPVRzqwFfIRz6rcbQpZ7mr5Ftvs/Hn12jDfS+pkVbvW89S0xjC/VfqXtbPc5G6I4ShC75VRU0RZI8G0ry7ywlona37UwhF+S7u56VxXp77I2VnvwZeUQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WOiiL5FmK6OamGZS3jj/6wKYcRcoxVbaTGFZbIyzKZ+LSK9lmpZIJMm8SvZ7OZxdIFsqL3YlyPJTf45Er3i7Qe/8HAlc8kpOrCBMXeXyVVRk/LzdsN/5DMYaiHdjbduSRuT5GgT9VLYIvDygxqYNnBdFhPgsg54fyxWFM2m3V/e2f2sLpkmDRtwKjgjSgsstp+dMgfPjjFqlh2S0qd+HRGxC9tg5u38D176Di8qBoYPIHH2PcEQ2qxfLRQ1fz2zYZfobtVNwCq8H2ZLjrDxYDQ4CRVwpxzyIjeo9AFBum2jMaZa8zq61aEqrPMfG6sFVX2YRsIr2pM3zG2/xiEIXsr3Uxa23PqjQaEv44TZjiM9f3QPdDB8M6D6CJLAlAuHh0kK6xCHF/Ldl9TGRWMTqroCna2igCxDfzajIPt2Qk3hdD/ZQfBjvEyRR5Nwo1cAu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 16:13:18.7275
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5013b122-f050-48a4-9a0c-08df53b3d770
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW9PR12MB999209

Add hot-join support for the AMD AXI I3C master controller.
By default, the hot-join acknowledgment is disabled. Users can use the
sysfs entry to enable it. A hot-join event is handed to the i3c core
with i3c_master_queue_hotjoin(), which runs DAA from the core workqueue
so the new device is enumerated.

Register Hot-Join callbacks only when a controller interrupt is
available and the Hot-Join ACK-enable bit reads back as set.
Runtime enable/disable stays on the controller ops / sysfs.

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Changes in V5:
- Detect Hot-Join support by writing the Hot-Join ACK-enable bit and
  reading it back. Register Hot-Join callbacks only when an IRQ is
  available and the bit reads back as 1.
- Update the commit desciption accordingly.

Changes in V4:
- Probe "xlnx,hot-join-capable" again, matching the restored v2 binding.
- Update the commit desciption accordingly.

Changes in V3:
- Probe "hot-join-capable" instead of the xlnx, property.
- Update the commit description accordingly.

Changes in V2:
- Use the core's i3c_master_queue_hotjoin() instead of a private work
  item, and only queue when hj_capable is set; the core owns the work
  and cancels it on unregister.
- Update the commit description accordingly.
---
 drivers/i3c/master/amd-i3c-master.c | 51 +++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
index 7dbf5bf44b65..8892e73fc973 100644
--- a/drivers/i3c/master/amd-i3c-master.c
+++ b/drivers/i3c/master/amd-i3c-master.c
@@ -55,10 +55,12 @@
 #define XI3C_CR_EN_MASK				BIT(0)	/* Core Enable */
 #define XI3C_CR_RESUME_MASK			BIT(2)	/* Core Resume */
 #define XI3C_CR_IBI_MASK			BIT(3)	/* IBI ACK enable */
+#define XI3C_CR_HJ_MASK				BIT(4)	/* Hot-Join ACK enable */
 #define XI3C_SR_RESP_NOT_EMPTY_MASK		BIT(4)	/* Resp Fifo not empty status mask */
 #define XI3C_SR_IBI_STS_MASK			BIT(7)	/* IBI in progress */
 #define XI3C_RD_FIFO_NOT_EMPTY_MASK		BIT(15)	/* Read Fifo not empty status mask */
 #define XI3C_INTR_IBI_MASK			BIT(7)	/* IBI event (INTR status/enable) */
+#define XI3C_INTR_HJ_MASK			BIT(8)	/* Hot-Join event */
 
 #define XI3C_BCR_MASK				GENMASK(23, 16)
 #define XI3C_DCR_MASK				GENMASK(31, 24)
@@ -189,10 +191,11 @@ struct xi3c_xfer {
  *		     been taken from the shared response FIFO. Guarded by @lock.
  * @xfer_resp: Response word claimed for the transfer in flight; valid while
  *	       @xfer_resp_valid is set. Guarded by @lock.
- * @irq: Controller interrupt line, used for IBI events; 0 when the controller
- *	 has none and runs in polling mode only.
+ * @irq: Controller interrupt line, used for IBI/Hot-Join events; 0 when the
+ *	 controller has none and runs in polling mode only.
  * @ops: Controller ops handed to the framework, assembled at probe time from
- *	 the base ops plus, when @irq is available, the IBI callbacks.
+ *	 the base ops plus the supported IBI and Hot-Join callbacks when
+ *	 @irq is available.
  * @ibi: In-Band Interrupt slot tracking.
  * @ibi.lock: Protects @ibi.slots against the IBI handler.
  * @ibi.slots: Per-device IBI registration, indexed by slot.
@@ -1244,14 +1247,15 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
 	struct xi3c_master *master = to_xi3c_master(m);
 
 	/*
-	 * Disarm all interrupt sources and the IBI ACK so the controller can't
-	 * assert once disabled; reset the refcount that tracks them.
+	 * Disarm the interrupts and the IBI/Hot-Join ACKs so nothing is left
+	 * armed for a later bus_init(); reset the refcount that tracks them.
 	 */
 	scoped_guard(spinlock_irqsave, &master->reg_lock) {
 		iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
 		iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
 		iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
-			  ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
+			  ~(XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
+			  master->membase + XI3C_CR_OFFSET);
 		master->ibi.enabled_count = 0;
 	}
 
@@ -1540,6 +1544,32 @@ static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
 		xi3c_master_resume(master);
 }
 
+static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
+		  XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+
+	return 0;
+}
+
+static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
+		  ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+
+	return 0;
+}
+
 static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
 {
 	struct xi3c_master *master = dev_id;
@@ -1560,6 +1590,9 @@ static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
 			xi3c_master_handle_ibi(master);
 	}
 
+	if (status & XI3C_INTR_HJ_MASK)
+		i3c_master_queue_hotjoin(&master->base);
+
 	return IRQ_HANDLED;
 }
 
@@ -1582,6 +1615,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
 		master->ops.disable_ibi = xi3c_master_disable_ibi;
 		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
 	}
+	if (caps & XI3C_CR_HJ_MASK) {
+		master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
+		master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
+	}
 }
 
 static int xi3c_master_probe(struct platform_device *pdev)
@@ -1634,7 +1671,7 @@ static int xi3c_master_probe(struct platform_device *pdev)
 					     "Failed to request IRQ\n");
 
 		/* With the core disabled, read back which ACK bits exist. */
-		iowrite32(XI3C_CR_IBI_MASK,
+		iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
 			  master->membase + XI3C_CR_OFFSET);
 		caps = ioread32(master->membase + XI3C_CR_OFFSET);
 		iowrite32(0, master->membase + XI3C_CR_OFFSET);
-- 
2.34.1

