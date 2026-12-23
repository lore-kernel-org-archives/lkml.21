Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053333;
	b=V31mMKjm67huGkLQCd2lQ2g5y+oLb7QyyVeaQSbz787CxXHeiAsukuTbrhyzp9sY1FOs
	 SS620BdJKktK6lqQmePxctiRBm9sIiPof16hL89w37f+QJaYOBaafK8/X9JvCDznu5rVj
	 eI/T5SQ4eOFEGFS16ZWdsdL02gwuVtfXqCe634ElTEDWNl9Jl+JlWFJAjjKeky3D5mjlU
	 Lr7Amm5dkp4mKaxqKvScg2aUuRr+yqXVz7a8NbhyWb02iOI8Irr9f0D4A6aEau3A9sSKN
	 FSF9Jyjdgr4nEjjkM2qMZwDfIJstjDZu2h+DSlfjgYLt7qb7Ug/3QYAHiini3ydN3/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053333;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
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
	bh=4cdAHxxlAJfx6mu2eDdsX1iMuvwYVAcaZA45WOq2U7A=;
	b=lNI9Ora/iX59BAwx7hWXBJZrIG1srI+5vumhGh5VCp17ielHDjF7jq2nEShqNddOQQ8Q
	 XADAGBY4NQbMIvLg0mvbGOVAfyFVs2gNs9hzV17Ax/p1zuWxXpGHL/tMmd/9KkYFf2jar
	 tZdF1NFaC73uohje2p3s85VRtUnvBaDebC9PZ9Yj+X/XglmWebP5uDp6w3TCHrSHwCgOM
	 DnOdKAaKR0uu0+I1PObfW98Q45leuLE3MxNd5EizeAWH9Hfp9mz30ptVLRzsFEYq8yJdG
	 M8b32t8z2L/DGnEF20zQECG/3GMPO6+497eSPr7aBO5loKubMAcrMWzTc9pP95LO5XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CvLqq3z1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.55
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010055.outbound.protection.outlook.com [52.101.85.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63DB606A339;
	Wed, 23 Dec 2026 19:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CvLqq3z1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsZIBM5JSVaAX3f/X644io44by2/O8OyrZJZ4ypBWo2s8wk9pvnnUxYmnQKF3+x7bBmDv2OGHtGkJK1hgThleeN/2sEqNWvk5XrXI2NhRuXjAtvwxj8Qulge6OffgI2i4fLE+6RuKcKilu73u3wsRNHJDUJVc8dbq9qLkrCc49fNchKejjeFq31zhPep6mZ8fPjCM6Cf7bBbhRCRfqcGLPPjhSPt0EQ5ay9KOBO+lsel9mAIl64LCv37osZ4yAzjwSX9M5TQu57UinQRfEIiovmu51ydiZyipvpcMnSmBb3c6QSgJu8/k1PBS49JOm1LnEwS79f7HfqSZnmYjgolQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4cdAHxxlAJfx6mu2eDdsX1iMuvwYVAcaZA45WOq2U7A=;
 b=RD3zC7JcuOmZeLF4fuPTqtiBWVIO2/m0fMBPuGo3gquyFdXVEMUJPviaAT+lBaAEqim1wk0fcfiZ7VtTPF1I37eiwgxFby3NkDGfwU6YeYeIZDj7RWeV20E3niPlU5g7VooC7HiVFAgS4nk1NAbC1xA4nRrwRQzBQvahksM6a5Eae14rbIsqMHyQNRP+PXirI8oSsVcG3WZMOFq+U56wTlMFlelImOTJVWlbY+AMkEMQiN87jnMLpABMCFiawMLExXz/bVp791fd7RYMPmYkXYC+38SfLkUN+YgLT55HvEIJAuvhtpdE/V2evDI296goQ5ZHQbpEv+8TjAbWwoO/kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4cdAHxxlAJfx6mu2eDdsX1iMuvwYVAcaZA45WOq2U7A=;
 b=CvLqq3z1W6Z5T5XEfsK5wg/8IdeVL5jHLFVc98tjnTpVlnv8qg5Bbi0qE4m6Ny5lGep42MmFb2DB3MHr++JkFK7bTO6miKexOnfDeKxKtkKXOpeHzL7DwxNKfxJcursmjfZGyv63HIPBPZ8pyWNugZOrFe98ziJXadJ4w0kH4jQ=
Received: from BN9P222CA0029.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::34)
 by SAWPR12MB999291.namprd12.prod.outlook.com (2603:10b6:806:55f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 19:15:29 +0000
Received: from LV8PEPF0000006C.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::92) by BN9P222CA0029.outlook.office365.com
 (2603:10b6:408:10c::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 19:15:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000006C.mail.protection.outlook.com (10.167.248.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 19:15:29 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 13:15:18 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:15:17 -0800
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 23 Dec 2026 13:15:13 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v6 2/3] firmware: xilinx: Add XilSEM firmware interface
Date: Thu, 24 Dec 2026 00:44:33 +0530
Message-ID: <1798053274-1419621-3-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
In-Reply-To: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
References: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006C:EE_|SAWPR12MB999291:EE_
X-MS-Office365-Filtering-Correlation-Id: be6bea66-aad4-40c1-e998-08df61291b8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|7416014|261026130827099003|261102123227099003|261021121427099003|261021123027099003|261021133027099003|261009223027099003|261021130227099003|261021135927099003|10067099003|3023799007|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261102130727099003|11063799006|261026135527099003|261026140227099003|56012099006|261022113327099003|5023799004|261028144727099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	3vaxMp1JmsWzMEpb3m529/vsne9Ol31PC/b5v2Oi42solycBrjxBahnVYqtBG/5UThRaXzeIcU7exB3qt1uxSzRm1royF2vW/AhQUzHHNp3G6rNq3NrKkkTJN9Nj2/l4rXdYN4hiVyKVnEgnuLJpxt7HyVitdem06jSyUeG2A6aeptcgXetpLuf3fTCCoPlw1655QDbzav3uhK6LkgqBKG8HHZHhYUb0Tsc83tTvnrHE546dHkqsMFa3HUrJqLmec0cKHcJ/ZEzlNUh0Yye7bndJGXZf7Iz+PU2UKYEmlVbE644RcpfYvFJzkAUzariPes+hwapd7YpMZExzbzTUgryxrIBRP0Q6IEMzaO9pNdJdF9/YIo8hehClqHD3HW1VEMzGd72dmpEEoEDAZBM7Bh0PK/tM7h30jzap4Rd4Q98oRuaxsLPCXDKR02uk/uo+w8+aqmNCl11R0S4BxED7EPeFmpMWOcLunWEZuTDHq2IRjcEGGuG0r3FNvgNAMERKl5R+o8eBrZChEe3RCDAy3PEMiVN70EfdZwBzcUX8f0k8K5XnLmU7uFdMww3LrBUtwkU3q01UGl5JrxcQ3Qjp/13m51AqljdbLGS9GwG0miD8YWl7xejWnrWzrzlahIfJOSenVCP4JcpcqdvVcrcAcKJRtlXJSYbz0SSfHx8o97C796BNWEdbD1HSqa1s/GI4rHbNIsIj3aN3A0ldpLdYZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(261026130827099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021133027099003)(261009223027099003)(261021130227099003)(261021135927099003)(10067099003)(3023799007)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261102130727099003)(11063799006)(261026135527099003)(261026140227099003)(56012099006)(261022113327099003)(5023799004)(261028144727099003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2f6vMh1zySaepCA5r5MorNe3efjxT9YWAnxd9YeX/jzFoG9oNELHNxXUsIEe/x8eAgy6tLagxKnglt4cDrqKV6lLgbOFYrw1FZb+Hab4lkxg5/ko32MwHc/p91GPtKQgaiFPaql+ynuLgIhBqIDftHDjvCEe5JQG4qePICISSzAx91+qC1boP3ng1vSQGWbjaaxATOilfY7w2f6++KkZb3v9qpCss360fpP0tbpr4VFKHy/hOy3WEYXP68+V1tP/BPuZSIsKIti1rZqzIKHlJ5dBxXQJiY/HREkRkD4TFSlXApz+6dlAQaxxnu2GZ3p45QaMd7841lWHOzdI5B+lSe+mXSJld2EBo+Ww5cd0H6kA5zYDdjXf0a39Zt8A5yKVTECP9XvauJL+fp4C3OosNoF0CSZAwnwCm0MNhxiOYAoEvvItlrsDZvLz4orvi8uF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 19:15:29.3358
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be6bea66-aad4-40c1-e998-08df61291b8e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999291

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
 drivers/firmware/xilinx/zynqmp-sem.c     | 125 +++++++++++++++++++++++
 drivers/soc/xilinx/xlnx_event_manager.c  |  10 +-
 include/linux/firmware/xlnx-zynqmp-sem.h | 124 ++++++++++++++++++++++
 include/linux/firmware/xlnx-zynqmp.h     |  10 ++
 5 files changed, 268 insertions(+), 3 deletions(-)
 create mode 100644 drivers/firmware/xilinx/zynqmp-sem.c
 create mode 100644 include/linux/firmware/xlnx-zynqmp-sem.h

diff --git a/drivers/firmware/xilinx/Makefile b/drivers/firmware/xilinx/Makefile
index 8db0e66b6b7e..a71919a92efc 100644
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
index 000000000000..e700b6e923f2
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
index f733dc42b3b1..4f69ffc42ea4 100644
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
index 000000000000..b0a728040077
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
index 41a1cd810bda..14657a3b8cad 100644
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
2.43.7

