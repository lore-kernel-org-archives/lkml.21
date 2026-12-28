Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443167;
	b=i5ypRJdmbXLYullXX1bGkjv84qn5F7JG4xcM1pf0n/hPoXi8KW9taQdsu4PVJ71k/wi1
	 9s0ugJsmu1BWFFVXLzWdHIbDOdM+Bwb84JcL8FC3+fDwXWBaZPKJnsSvDWpoQ1odYw6Op
	 F5wzdxbs9igySp9E5CAu4VjPNuMQVZW4vIAJ+COUb41thiRKK5xSjb+Fg35QHY+ctCUSL
	 Dr05DVTYBAXy/MuxyMYMw/+pNrNg2JiQODhVnMyZqx77WhKi9Qd6vf2Wim7uIzN/GxhDO
	 +PlkbqeY1Sbz3wF2M2unEwJQH9w2PhIJqjm6dVKwbB+3R8CQIe5YK23wFLVtWQ1wkFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:X-EOPAttributedMessage:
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
	bh=UEkoLaXZ9zXGKDI2ezwiHWqVU8rfHckrDH5fRu7PItY=;
	b=bzYo30e/VtaU0aHtYflec7Fwxb8N7eK4+u9dsn6r96I0T02KyU7mlTgjzhyZoEifqQlW
	 OuDv1a4DILJR+mOLwGFdAzd7Mbk/KzZbxhxvc0KDuMT4MXPEg6/NntJuUaFfkGRWs/VoY
	 88pl/2Dcsw0eShqWYRlU2cfaV+0i/mAICCTv4sEbsHgDeGwelEg/hlWv2wTgD0G8bncF4
	 jeYFBsBbNwl074zms9mm9c03ZBrc3b2LAwAhX+YTEW7zDesL7YMzhEV09aEsTHRkUrCoP
	 /1IU2iIw/HxXhqB3VvOJwaRNYQ1rFK5/O2q8mIjtK/jkxdoGMSsyOAvJ5iKubOS7gKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z1bmslfC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013067.outbound.protection.outlook.com [40.107.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E695606A31F;
	Mon, 28 Dec 2026 07:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E695606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z1bmslfC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T18ihRmQqrkWUnd+OhNrR74ia/sNXwl58Ks4XwPpqDEU+8Diaa/0bdJ6Owl8fBTm3L0m5Xqlvc1yJlLWUIO3V83QTnSumOz4RQrPKtnpbMaA8BzaHWc+5wfQkIlLePwrH+eOw7wJpdiOkzm00TCfEER3rVATUSueX1+B7jteXXlC47M7QqK482OYeY2kY+1EeBefVkcxhP8JMoNNjOg7VhUDGuCSUMJFEazdlWk4d0F1dI5JH49DzyCMjycwSNKV+cMYuMNumm/30po9z/cTYuCQskLBX/bMZ97Z7SMboiATVh0eNzD9EjpyzG4sXkarGGAODGE6jM9+waK+6QcW0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UEkoLaXZ9zXGKDI2ezwiHWqVU8rfHckrDH5fRu7PItY=;
 b=EokavZELe/i2nO7Ohb+ibDbjb3wEwPX/Cyb9vrKwwjRen9Yr+duRiZq80LyaVIzrnHLQafW8x+ZNdOncusnT0d4dCQNrIevLfcT9b5UifA7VJHzU7+Q6yWVesp6QqZlnqWf4zK6b+XhF+vUFmkJioBdC2ILJiZo21fpXCgawb1My0cEbzvTwv9SOYk4kuHXc5vHagKpzUhDcBmb8qCveVFhVLMLFbV4YY8uPuXxieo7duCbNHv6/Qkv/bLJvh5vZJnB2cyy1OM/XRx2EIW+HZQcEcshAp8uOZiOhggkF5kHLk6UaWLAtvoL0khvnlppw76LO6jF2DLPIyedaXYpfgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UEkoLaXZ9zXGKDI2ezwiHWqVU8rfHckrDH5fRu7PItY=;
 b=Z1bmslfCG72KglK+kcEJqhLIhQTWlBdoVqXh2Z1288Lg++zPYotmEVUAt3KEzqjVKFe4GUXNJEx4mR+raGAGSmLtUoXaol8eoxoh+YPuYX/koG9LI5sAbmkYmlERkfInuJfDNxKv64UnqtXtQOy3eoib9BLMk0TUxLKdYn9EWPY=
Received: from BN9PR03CA0494.namprd03.prod.outlook.com (2603:10b6:408:130::19)
 by SJ1PR12MB6124.namprd12.prod.outlook.com (2603:10b6:a03:459::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:32:37 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::16) by BN9PR03CA0494.outlook.office365.com
 (2603:10b6:408:130::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 07:32:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:32:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:32:33 -0600
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 28 Dec 2026 01:32:30 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v7 2/3] firmware: xilinx: Add XilSEM firmware interface
Date: Mon, 28 Dec 2026 13:02:14 +0530
Message-ID: <1798443135-2867654-3-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
In-Reply-To: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
References: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|SJ1PR12MB6124:EE_
X-MS-Office365-Filtering-Correlation-Id: e52107d7-492b-4478-bb33-08df64b4bed0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261022075727099003|261022113327099003|261022115727099003|261026130827099003|261021133027099003|261021123027099003|261022105027099003|261026140227099003|261021135927099003|261021130227099003|261021121427099003|261026121527099003|261026135527099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	uDUlXx7mv69MWWXnAXcPQCB72MFTY+j7x6XflNLA3a/+0BPyD5msN95JbVfgPJJzm4qvtDuKHPxAMvnd8KPyNWAzLtSvnjLKA25fRhGb+bVnhphOtBU0Rf2UVrXARU0Tnl/+mGEc/GQdmpZy6rWHxcRcFcM2NUZ0mzqAlq25u/pMyktW/jFoNkZoXA0h/nECNIQsFIrl9SeFbQfEjlhE/xqwrSbqaNH9H6RXoYscqFVhsdV0Dz1iOWShtrgmnrBQGsyWJBfA5bnQyDQ9EhtjmS5KCQK2CzYSszvQBAwOO2RGfC8aYfTZqm0jIbOahePv8DoCnqx0LM3CRSp+wUv52FW4MVLigFQ8gq6r/GvZRDty3ITnw2mUoljQtrStRGF37D5i3lAMsLH/dTJ/IO0qr5zQN41eNcc2ol0TtgytxZJqI/Fd4u8FTKa8me6zsvi+Z1jH7x0e982+KNUBiixAA0LzD0zX/b8+hIcELDt7Ky/yoJJl5F9E4kcRY+t4iXaywrO6B1vuAgvCub0J2f1pHjbKFwPoLTcjgbu3pQjN99TJ2e4aFbUcaBkEMDH9a4IX4q5mz49Ysd0cZVawJv1AG/vS4GqHuyMbk5/Km4b2kUKxF93ns1PU56Ss7IvM+qM8QEdocLeNVSkxxaOtnnyof1+vX1dOq4VL6MeoFtM5yuJQ+oUqFSk8CFKmAvoBwvMqwapJ9+faQI13RvE8Ls+dhw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022113327099003)(261022115727099003)(261026130827099003)(261021133027099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021135927099003)(261021130227099003)(261021121427099003)(261026121527099003)(261026135527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xUyTaYCVs3HmxV2GqlBSQLL/4yq+eag4dJ3Mapf36USym/6s8YL+KE5oVxvYsh7gPFRsvX2hCZgMh1iZy4zaeiTgnVAzBzSrScbYEyeWjc1GIb3hDURodK+w6CRGJ+T8ntSVSyHzctEiKgokyrOID1UPNsMKT2o0g7h7M/IfQegiNrRrYVpBdPY9sgjI70ykMh0ddDWXlZNEtNywMjt6GzbmDTcmNciyEX+Bgb0LQKkKVpd9eBeoN+zGnvRZdJM51Q5yt4MLMVUgpgc5BKqkr4DTkNljcgAWGc3BrNV1aewJeyF7K9/OsfA4vNf1I1rhkeoSSWhsTR06q2VZyKX9Np7ypr9LqtwWPvvkZlhTqFetEMuZLbJoM7Rjq24NV6oI9CxyxZlDdDKDKTKa8IFX1Ec5co3nNCTf4+LW+EbcbuaW1hHB4EQhYf6cj+mSX5js
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:32:36.7740
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e52107d7-492b-4478-bb33-08df64b4bed0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6124

Add the firmware interface used by the Xilinx Soft Error Mitigation
(XilSEM) EDAC driver on Versal and Versal NET devices. XilSEM runs as
part of the Platform Loader and Manager (PLM) on the Platform
Management Controller (PMC) and performs Configuration RAM (CRAM) and
NoC programming interface (NPI) scan and error injection operations on
request from Linux.

Add zynqmp_pm_xilsem_*() wrappers for scan control, CRAM error
injection, frame ECC read and configuration read. Add the XilSEM error
event node IDs and masks, and update xlnx_event_manager.c to accept the
new software error node ID as a valid error event on both families.

Signed-off-by: Rama devi Veggalam <rama.devi.veggalam@amd.com>
---
Changes in v6:
- Simplify the kernel-doc descriptions and remove the redundant
  comments in the wrappers.
- Define the commands as bare IDs and apply the module prefix
  with PM_XSEM_API().
- Remove the _5/_6/_7 suffixes from the Versal XSEM event masks
  and trim their comments.

Changes in v5:
- Replaced the SLR ID with a reserved id argument (must be 0) in the
  zynqmp_pm_xilsem_*() wrappers and response structs.
- Dropped SSIT support.
- Cleared @response at the start of each zynqmp_pm_xilsem_*() wrapper,
  so a failed call leaves no data from an earlier call.
- Returned -EIO when the firmware reports a non-zero status, keeping
  the firmware's code in the response.

Changes in v4:
- Added XilSEM error-event node ID and error masks to the existing
  include/linux/firmware/xlnx-zynqmp.h, used to register for error
  event notification.
- Updated xlnx_event_manager.c to recognize the new SW_ERR node ID as
  a valid error event for both Versal and Versal NET.
- Added full SSIT (multi-die) support.
- Changed all firmware responses to use typed struct xsem_*_response *
  output parameters (7 response structs) instead of raw buffers.
- Added xsem_narrow_dma_addr() to validate and narrow coherent DMA
  addresses for the two calls that take a DMA buffer.
- Added NPI error injection as its own scan-control operation, CRAM
  error injection has its own dedicated call and is not reachable
  through the generic control-ops entry point.

Changes in v3:
- created separate file for Xilsem ATF EEMI calls.

Changes in v2:
- Patch created on top of dependent patch series
"enhance zynqmp_pm_get_family_info()"
- Removed non-relevant SOB names in error event header files
- Updated copyright information
- Merged Versal and Versal NET error event definitions to firmware
patch
---
 drivers/firmware/xilinx/Makefile         |   2 +-
 drivers/firmware/xilinx/zynqmp-sem.c     | 125 +++++++++++++++++++++++++++++++
 drivers/soc/xilinx/xlnx_event_manager.c  |  10 ++-
 include/linux/firmware/xlnx-zynqmp-sem.h | 124 ++++++++++++++++++++++++++++++
 include/linux/firmware/xlnx-zynqmp.h     |  10 +++
 5 files changed, 268 insertions(+), 3 deletions(-)
 create mode 100644 drivers/firmware/xilinx/zynqmp-sem.c
 create mode 100644 include/linux/firmware/xlnx-zynqmp-sem.h

diff --git a/drivers/firmware/xilinx/Makefile b/drivers/firmware/xilinx/Makefile
index 8db0e66..a71919a 100644
--- a/drivers/firmware/xilinx/Makefile
+++ b/drivers/firmware/xilinx/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 # Makefile for Xilinx firmwares
 
-obj-$(CONFIG_ZYNQMP_FIRMWARE) += zynqmp.o zynqmp-ufs.o zynqmp-crypto.o
+obj-$(CONFIG_ZYNQMP_FIRMWARE) += zynqmp.o zynqmp-ufs.o zynqmp-crypto.o zynqmp-sem.o
 obj-$(CONFIG_ZYNQMP_FIRMWARE_DEBUG) += zynqmp-debug.o
diff --git a/drivers/firmware/xilinx/zynqmp-sem.c b/drivers/firmware/xilinx/zynqmp-sem.c
new file mode 100644
index 0000000..e700b6e
--- /dev/null
+++ b/drivers/firmware/xilinx/zynqmp-sem.c
@@ -0,0 +1,125 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Firmware layer for XilSEM APIs.
+ *
+ * Copyright (C), 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <linux/export.h>
+#include <linux/firmware/xlnx-zynqmp.h>
+#include <linux/firmware/xlnx-zynqmp-sem.h>
+#include <linux/string.h>
+
+/**
+ * zynqmp_pm_xilsem_cntrl_ops - PM call to perform XilSEM operations
+ * @cmd:	Command for XilSEM scan control operations
+ * @id:	Reserved for future use, must be 0
+ * @response:	Output response
+ *
+ * Return: 0 on success, -EIO on a non-zero firmware status, or another negative errno.
+ */
+int zynqmp_pm_xilsem_cntrl_ops(u32 cmd, u32 id, struct xsem_cntrl_ops_response *response)
+{
+	u32 ret_buf[PAYLOAD_ARG_CNT];
+	int ret;
+
+	switch (cmd) {
+	case PM_XSEM_CRAM_INIT_SCAN:
+	case PM_XSEM_CRAM_START_SCAN:
+	case PM_XSEM_CRAM_STOP_SCAN:
+	case PM_XSEM_NPI_START_SCAN:
+	case PM_XSEM_NPI_STOP_SCAN:
+	case PM_XSEM_NPI_ERR_INJECT:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	memset(response, 0, sizeof(*response));
+
+	ret = zynqmp_pm_invoke_fn(PM_XSEM_API(cmd), ret_buf, 1, id);
+	if (ret)
+		return ret;
+
+	memcpy(response, &ret_buf[1], sizeof(*response));
+	return response->status ? -EIO : 0;
+}
+EXPORT_SYMBOL_GPL(zynqmp_pm_xilsem_cntrl_ops);
+
+/**
+ * zynqmp_pm_xilsem_cram_err_inj - PM call to perform CRAM error injection
+ * @id:	Reserved for future use, must be 0
+ * @frame:	Frame number
+ * @qword:	Word number
+ * @bit:	Bit location
+ * @row:	CFRAME row number
+ * @response:	Output response
+ *
+ * Return: 0 on success, -EIO on a non-zero firmware status, or another negative errno.
+ */
+int zynqmp_pm_xilsem_cram_err_inj(u32 id, u32 frame, u32 qword, u32 bit, u32 row,
+				  struct xsem_cram_errinj_response *response)
+{
+	u32 ret_buf[PAYLOAD_ARG_CNT];
+	int ret;
+
+	memset(response, 0, sizeof(*response));
+
+	ret = zynqmp_pm_invoke_fn(PM_XSEM_API(PM_XSEM_CRAM_ERRINJ), ret_buf, 5, id, frame, qword,
+				  bit, row);
+	if (ret)
+		return ret;
+
+	memcpy(response, &ret_buf[1], sizeof(*response));
+	return response->status ? -EIO : 0;
+}
+EXPORT_SYMBOL_GPL(zynqmp_pm_xilsem_cram_err_inj);
+
+/**
+ * zynqmp_pm_xilsem_cram_read_ecc - PM call to perform CFRAME ECC read
+ * @id:	Reserved for future use, must be 0
+ * @frame:	Frame number
+ * @row:	CFRAME row number
+ * @response:	Output response
+ *
+ * Return: 0 on success, -EIO on a non-zero firmware status, or another negative errno.
+ */
+int zynqmp_pm_xilsem_cram_read_ecc(u32 id, u32 frame, u32 row,
+				   struct xsem_cram_readecc_response *response)
+{
+	u32 ret_buf[PAYLOAD_ARG_CNT];
+	int ret;
+
+	memset(response, 0, sizeof(*response));
+
+	ret = zynqmp_pm_invoke_fn(PM_XSEM_API(PM_XSEM_CRAM_RD_ECC), ret_buf, 3, id, frame, row);
+	if (ret)
+		return ret;
+
+	memcpy(response, &ret_buf[1], sizeof(*response));
+	return response->status ? -EIO : 0;
+}
+EXPORT_SYMBOL_GPL(zynqmp_pm_xilsem_cram_read_ecc);
+
+/**
+ * zynqmp_pm_xilsem_read_cfg - PM call to perform Xilsem configuration read
+ * @id:	Reserved for future use, must be 0
+ * @response:	Output response
+ *
+ * Return: 0 on success, -EIO on a non-zero firmware status, or another negative errno.
+ */
+int zynqmp_pm_xilsem_read_cfg(u32 id, struct xsem_read_cfg_response *response)
+{
+	u32 ret_buf[PAYLOAD_ARG_CNT];
+	int ret;
+
+	memset(response, 0, sizeof(*response));
+
+	ret = zynqmp_pm_invoke_fn(PM_XSEM_API(PM_XSEM_RD_CONFIG), ret_buf, 1, id);
+	if (ret)
+		return ret;
+
+	memcpy(response, &ret_buf[1], sizeof(*response));
+	return response->status ? -EIO : 0;
+}
+EXPORT_SYMBOL_GPL(zynqmp_pm_xilsem_read_cfg);
diff --git a/drivers/soc/xilinx/xlnx_event_manager.c b/drivers/soc/xilinx/xlnx_event_manager.c
index f733dc4..4f69ffc 100644
--- a/drivers/soc/xilinx/xlnx_event_manager.c
+++ b/drivers/soc/xilinx/xlnx_event_manager.c
@@ -75,6 +75,10 @@ struct registered_event_data {
 	struct hlist_node hentry;
 };
 
+/*
+ * Node ids are per family: 0x28110000 is VERSAL_EVENT_ERROR_SW_ERR and
+ * VERSAL_NET_EVENT_ERROR_PSM_ERR2.
+ */
 static bool xlnx_is_error_event(const u32 node_id)
 {
 	u32 pm_family_code;
@@ -85,7 +89,8 @@ static bool xlnx_is_error_event(const u32 node_id)
 		if (node_id == VERSAL_EVENT_ERROR_PMC_ERR1 ||
 		    node_id == VERSAL_EVENT_ERROR_PMC_ERR2 ||
 		    node_id == VERSAL_EVENT_ERROR_PSM_ERR1 ||
-		    node_id == VERSAL_EVENT_ERROR_PSM_ERR2)
+		    node_id == VERSAL_EVENT_ERROR_PSM_ERR2 ||
+		    node_id == VERSAL_EVENT_ERROR_SW_ERR)
 			return true;
 	} else if (pm_family_code == PM_VERSAL_NET_FAMILY_CODE) {
 		if (node_id == VERSAL_NET_EVENT_ERROR_PMC_ERR1 ||
@@ -94,7 +99,8 @@ static bool xlnx_is_error_event(const u32 node_id)
 		    node_id == VERSAL_NET_EVENT_ERROR_PSM_ERR1 ||
 		    node_id == VERSAL_NET_EVENT_ERROR_PSM_ERR2 ||
 		    node_id == VERSAL_NET_EVENT_ERROR_PSM_ERR3 ||
-		    node_id == VERSAL_NET_EVENT_ERROR_PSM_ERR4)
+		    node_id == VERSAL_NET_EVENT_ERROR_PSM_ERR4 ||
+		    node_id == VERSAL_NET_EVENT_ERROR_SW_ERR)
 			return true;
 	}
 
diff --git a/include/linux/firmware/xlnx-zynqmp-sem.h b/include/linux/firmware/xlnx-zynqmp-sem.h
new file mode 100644
index 0000000..b0a7280
--- /dev/null
+++ b/include/linux/firmware/xlnx-zynqmp-sem.h
@@ -0,0 +1,124 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Firmware layer for XilSEM APIs.
+ *
+ * Copyright (C), 2026 Advanced Micro Devices, Inc.
+ */
+
+#ifndef __FIRMWARE_ZYNQMP_SEM_H__
+#define __FIRMWARE_ZYNQMP_SEM_H__
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/errno.h>
+#include <linux/firmware/xlnx-zynqmp.h>
+#include <linux/types.h>
+
+/* XilSEM commands */
+#define PM_XSEM_API(id)			(FIELD_PREP(MODULE_ID_MASK, XSEM_MODULE_ID) | (id))
+#define PM_XSEM_CRAM_ERRINJ		0x4
+#define PM_XSEM_RD_CONFIG		0x9
+#define PM_XSEM_CRAM_RD_ECC		0xB
+
+enum pm_xsem_cntrl_op {
+	PM_XSEM_CRAM_INIT_SCAN = 1,
+	PM_XSEM_CRAM_START_SCAN = 2,
+	PM_XSEM_CRAM_STOP_SCAN = 3,
+	PM_XSEM_NPI_START_SCAN = 5,
+	PM_XSEM_NPI_STOP_SCAN = 6,
+	PM_XSEM_NPI_ERR_INJECT = 7,
+};
+
+/**
+ * struct xsem_cntrl_ops_response - Response to zynqmp_pm_xilsem_cntrl_ops()
+ * @hdr:	Command header
+ * @status:	Error code or status, non-zero if the firmware reported a failure
+ * @id:	Reserved
+ * @status1:	Reserved
+ * @status2:	Reserved
+ * @status3:	Reserved
+ */
+struct xsem_cntrl_ops_response {
+	u32 hdr;
+	u32 status;
+	u32 id;
+	u32 status1;
+	u32 status2;
+	u32 status3;
+};
+
+/**
+ * struct xsem_cram_errinj_response - Response to zynqmp_pm_xilsem_cram_err_inj()
+ * @hdr:	Command header
+ * @status:	Error code or status, non-zero if the firmware reported a failure
+ * @id:	Reserved
+ */
+struct xsem_cram_errinj_response {
+	u32 hdr;
+	u32 status;
+	u32 id;
+};
+
+/**
+ * struct xsem_cram_readecc_response - Response to zynqmp_pm_xilsem_cram_read_ecc()
+ * @hdr:	Frame ECC read command header
+ * @ecc0:	First ECC word
+ * @ecc1:	Second ECC word
+ * @status:	Status, non-zero if the firmware reported a failure
+ */
+struct xsem_cram_readecc_response {
+	u32 hdr;
+	u32 ecc0;
+	u32 ecc1;
+	u32 status;
+};
+
+/**
+ * struct xsem_read_cfg_response - Response to zynqmp_pm_xilsem_read_cfg()
+ * @hdr:	Config read command header
+ * @cram_cfg:	CRAM scan configuration
+ * @npi_cfg:	NPI scan configuration
+ * @status:	Status, non-zero if the firmware reported a failure
+ */
+struct xsem_read_cfg_response {
+	u32 hdr;
+	u32 cram_cfg;
+	u32 npi_cfg;
+	u32 status;
+};
+
+#if IS_REACHABLE(CONFIG_ZYNQMP_FIRMWARE)
+int zynqmp_pm_xilsem_cntrl_ops(u32 cmd, u32 id, struct xsem_cntrl_ops_response *response);
+int zynqmp_pm_xilsem_cram_err_inj(u32 id, u32 frame, u32 qword, u32 bit, u32 row,
+				  struct xsem_cram_errinj_response *response);
+int zynqmp_pm_xilsem_cram_read_ecc(u32 id, u32 frame, u32 row,
+				   struct xsem_cram_readecc_response *response);
+int zynqmp_pm_xilsem_read_cfg(u32 id, struct xsem_read_cfg_response *response);
+#else
+static inline int zynqmp_pm_xilsem_cntrl_ops(u32 cmd, u32 id,
+					     struct xsem_cntrl_ops_response *response)
+{
+	return -ENODEV;
+}
+
+static inline int zynqmp_pm_xilsem_cram_err_inj(u32 id, u32 frame, u32 qword, u32 bit,
+						u32 row,
+						struct xsem_cram_errinj_response *response)
+{
+	return -ENODEV;
+}
+
+static inline int zynqmp_pm_xilsem_cram_read_ecc(u32 id, u32 frame, u32 row,
+						 struct xsem_cram_readecc_response *response)
+{
+	return -ENODEV;
+}
+
+static inline int zynqmp_pm_xilsem_read_cfg(u32 id,
+					    struct xsem_read_cfg_response *response)
+{
+	return -ENODEV;
+}
+#endif
+
+#endif /* __FIRMWARE_ZYNQMP_SEM_H__ */
diff --git a/include/linux/firmware/xlnx-zynqmp.h b/include/linux/firmware/xlnx-zynqmp.h
index 41a1cd8..14657a3 100644
--- a/include/linux/firmware/xlnx-zynqmp.h
+++ b/include/linux/firmware/xlnx-zynqmp.h
@@ -121,6 +121,7 @@
 #define VERSAL_EVENT_ERROR_PMC_ERR2	(0x28104000U)
 #define VERSAL_EVENT_ERROR_PSM_ERR1	(0x28108000U)
 #define VERSAL_EVENT_ERROR_PSM_ERR2	(0x2810C000U)
+#define VERSAL_EVENT_ERROR_SW_ERR	(0x28110000U)
 
 #define VERSAL_NET_EVENT_ERROR_PMC_ERR1	(0x28100000U)
 #define VERSAL_NET_EVENT_ERROR_PMC_ERR2	(0x28104000U)
@@ -129,6 +130,7 @@
 #define VERSAL_NET_EVENT_ERROR_PSM_ERR2	(0x28110000U)
 #define VERSAL_NET_EVENT_ERROR_PSM_ERR3	(0x28114000U)
 #define VERSAL_NET_EVENT_ERROR_PSM_ERR4	(0x28118000U)
+#define VERSAL_NET_EVENT_ERROR_SW_ERR	(0x2811C000U)
 
 /* ZynqMP SD tap delay tuning */
 #define SD_ITAPDLY	0xFF180314
@@ -146,6 +148,14 @@
 #define XPM_EVENT_ERROR_MASK_NOC_NCR		BIT(13)
 #define XPM_EVENT_ERROR_MASK_NOC_CR		BIT(12)
 
+#define XPM_VERSAL_EVENT_ERROR_MASK_XSEM_CRAM_CE		BIT(5)
+#define XPM_VERSAL_EVENT_ERROR_MASK_XSEM_CRAM_UE		BIT(6)
+#define XPM_VERSAL_EVENT_ERROR_MASK_XSEM_NPI_UE			BIT(7)
+
+#define XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_CRAM_CE		BIT(7)
+#define XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_CRAM_UE		BIT(8)
+#define XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_NPI_UE		BIT(9)
+
 /* Node ID for all peripheral devices */
 #define PM_DEV_ALL_PERIPH	0x18224FFFU
 
-- 
1.9.5

