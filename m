Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443320;
	b=YBJWrrQqcOOeX35Hz+GZRfNgc3AP4hHqjWN/KlnrNEsWfT1nJKlIdIg7ESu9Bxyejjfr
	 xmyR3dcLdHGSYvkRj0VsENiPzznQ1zbYWRLbx7miI9MtxfT+A5tL+o/tvqhApoGcoZU8I
	 Czwp1xw+3PrQHRsAoLJCsR718wKuudJi1OKD6u2C/4nhZAEBcdKcFsP+mbhJ2rg5qxPyN
	 rxU90grqfSSq6bj7HDUlo+3t1awWDiU1byF0MwEC6pECv5ajbGEsPJHR2UQ1cgU3sroiA
	 ynrmfnZlBkhh+oNSkjp6O4vI3e1Kai7qGG+eu/JoWnjwoFpSltOxBv+2i+C2r9/ZYCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443320;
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
	bh=LYU0Fw04gt9PkcJ9vpbzNgq1v157vDmpGTnWEBufta4=;
	b=xfGO6fVJCq0EYifHsi2wXliUNNL14G7OkGQCGf/ETR9PYbcAKft2gsgcrjzqRY3MiCX4
	 xJH2pXWN/uU67FAQ2CeQd2iByGz/eU5HxqF0etzUW2AlEpEsK4rb+yTSQ9PPxFh8GolaV
	 pkSXrlCIQxsFR5E8wMaiTXGK4WhpYC2+GL5L57MHFwypPs5o4XuLZ9M/jEOa52sCuNTp8
	 CphRA/Lr5wmxaUV+pQU7undkpyTOs22rWEX+NEWcQOy/oKtoE8glf0NDgCqeqcCgNTXJH
	 4hjJLEMjtdeNRASFDP4fz+lxK+dBqPkHgw19ncpkOGp4BKsBDaK1+HWLDZMIV/2REqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zX24ljic;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.42
Received: from DM5PR21CU001.outbound.protection.outlook.com (unknown [52.101.62.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31876606A31F;
	Mon, 28 Dec 2026 07:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31876606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zX24ljic
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zL8Upbo0LuS9H6GKplD1wgM6lgs9BsJTQRTE0g/sSy/xmUNWyte82qXaH87kDMda0W0cPosdKzx5YiOgHSACgiophIyf7dAUXiIgNxqKulJrx6bT1sfTfoFUbhE79I+Cel9JsAkPVq1yWAxpMqW/hOEmhiZ7WbooFfsthtFlBcM+HPTL6ONDBxSa02xJlDB36ZVHat7fTOXb01GOH9e9eRidBV0cujMKxAcZ8x00zPRWwotVg33OvH0ujc7MS0nLpjhevE3JWRLS9hlB3qLWrapdzTINI2f+3q0dedOTo9Ocgi7h2CzuMZKNIXoGppDpG5XdW0fK4BpdkEaXKazm0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LYU0Fw04gt9PkcJ9vpbzNgq1v157vDmpGTnWEBufta4=;
 b=cIDhUAJdkhD35JFRMLUS8uD0ge8hSnOEAZth+q4qjZJeUoqcVjwrgTwj+vf/5zsreVVIHLrYGqaJcBW434149aZ1mz3npiZ3AaMRKfQ9grw7Xw4bjviQaiOfZx5M5RNuWrxUTzTI2nS/7lINfKOFbfsImycff4+Ql9wOQMvqP8LymoVYFCIvBvC/8RBt0p3iHeA4p9BZR5DBjaTDlzXoajz7Y/IhtsicDo8QKaKKBE3iL2/KF+mYTxx1M/NRxmbiaTNoRKSPxGHcDTxKoM2ky9RPB29YsgBNJXou1d0A8ohFnz2UVUj5hB37sjzDK2CXJB2gKVUo4V1IwVKJK9vevg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LYU0Fw04gt9PkcJ9vpbzNgq1v157vDmpGTnWEBufta4=;
 b=zX24ljicX3U65F7FSg4N8vNmRucKzSpeJ4Z9TUI3K/pfR5taaYuNcR94I4O0aAAqbCH2NpBBq3lVnlMM1zbYhEeS3Uxc7j8EmfXxHf4eIxz16wPv/OF/JKZphccVJ3fvGxGaX2DU7K9AQOHwbuambswKLLe4It43d3R0XZBAX4o=
Received: from BN1PR10CA0003.namprd10.prod.outlook.com (2603:10b6:408:e0::8)
 by IA1PR12MB8262.namprd12.prod.outlook.com (2603:10b6:208:3f6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:32:43 +0000
Received: from BN3PEPF00022BD6.namprd03.prod.outlook.com
 (2603:10b6:408:e0:cafe::5c) by BN1PR10CA0003.outlook.office365.com
 (2603:10b6:408:e0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 07:32:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BD6.mail.protection.outlook.com (10.167.248.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:32:43 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:32:37 -0600
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 28 Dec 2026 01:32:34 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v7 3/3] EDAC/xilsem: Add Xilinx XilSEM error monitoring driver
Date: Mon, 28 Dec 2026 13:02:15 +0530
Message-ID: <1798443135-2867654-4-git-send-email-rama.devi.veggalam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD6:EE_|IA1PR12MB8262:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c001dca-3e6b-4a4f-4f35-08df64b4c2a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|7416014|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261026121527099003|261028144727099003|261022113327099003|261022075727099003|261021123027099003|261022115727099003|261021130227099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	H1nHNWv7xTEGA/cT7d0AnPCpuKVorPxHc1TgyHZIN+/VY35x6xwhcDGRu5QLdEXm4kngL7F4PVjhopX3e+USK7i8hNlXoYmIterjvYNVpiNKvzz9YiZvpFcKy3hwzfYh0wSJtog5vn2QO6hlTi5GKBLdFDwI9k1XnGiifnSvlaPufdEnD6tMA1l/89lodVIJdv8g3yrLacUF+d6RHT/g1XwDr0mBWzSv2uN2K1FmJwHGhI1URTaQA63J8JvfdVOqLVx6K3KVzNixxlLaGtUdYkU8s8P4mmBmaMWvjVkNctl80xX2AH1beeLvHoEV1hTsP0tZVYAZUzkEpYbVSgbmEtVUPWMW9fJ0pC92FFLCVSMzU4A2ycfvFRPC9VN4/olkI+qS25WO3Xc9QdPS+ZqcJGWQ7fu7W6NyvEq9hqnQLaz/J/KvViW6QZT6U+kE4AmAOiY2pM942krm8pctqDVtNDqPFPUU/ICZfK1mAhjGVDGkcIZJLilEP6u4YYe8ymARJy9ypBDInHiMS0iCCsP85BJe6bUjoNbYEUlxRYkn2NNsY1hXKmhV3Zb7i5OkxWEDeakx4g6npFQANZj0rpEW/zP5e/SxI4W3DePuQSNlN+tMqbrwMC94qlz78u31H58vbEh0+ahNJ+jZtJAQ6nNv6k0K3GcIk1c83QfedvUMy+NJMTrTJGu3HLvl+VN4VFnx3sAdtPTIl7cMne+/pHkHQw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(7416014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022075727099003)(261021123027099003)(261022115727099003)(261021130227099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GP9EKET+S6XtG0vzvSz8ANmeDOEi7FudBQhoJHdvIk/d8t+VIUup7MIgLqTom8SLJ1mfhuCLTEdZrLe6YJbnExD7V1iLO10F8wJ5gTvFQdRz027pkvrdFQ90MB5iOZQc43ImAqSQSZUQIdk/bwQwEQ5t3pgpA44Z3N3IrWd/AskzxpevD7c0em4sGMx5va6/1yYBQ7Nfi8UawB7MxCTpdey3ceY3Zx686dEC3sclH//p7JBTZowp9pSJLaZ7sDq4yWcvn8uRpCYLolk4vxpAmssMqaCyl7VUJItrU8qy28VVZ8k9kpiXLR4j0mGfQiEIXDNDil3EFEmmkA6ge+hPmYErVPoQ2pQXbeEqe+cCZFQbMgaW06tK8cuiaWcE8XWm5dxdkYL7wSwcKRlFzmEsTmoJP1665rUUnxipLWb2p0pU0O+n4Vt3MFOKYY/BEKOI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:32:43.2090
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c001dca-3e6b-4a4f-4f35-08df64b4c2a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8262

Add an EDAC driver for the Xilinx Soft Error Mitigation (XilSEM) block
on Versal and Versal NET devices. XilSEM runs in the PLM on the PMC and
scans the Configuration RAM (CRAM) and the NoC Programming Interface
(NPI) registers for soft errors. The driver reports correctable CRAM
errors and uncorrectable CRAM and NPI errors, received through the
firmware event notification interface, to the EDAC core, and provides
sysfs attributes to control the scans, inject CRAM errors and read the
status.

Only monolithic devices, with a single Super Logic Region (SLR), are
supported. Devices with more than one SLR (SSIT) are not, and the
firmware interface cannot report the SLR count, so the driver does not
check for them.

The PLM raises one event per corrected CRAM frame, which can hold up to
four CEs, and it can merge events. The driver therefore reports the CEs
from the CE count and reads their locations from the PLM log, which
keeps the last seven. A bitstream reload clears the count, and the
driver detects it when the new count is below the saved one. It cannot
detect a reload once the count has reached the saved value, as the RTCA
has no reload indicator.

The interfaces use sysfs, not debugfs, because they are meant for
runtime use on production systems. A write issues a request, to the
firmware or as a register read for the status, and a read returns the
last request with its result. CRAM error injection verifies the error
reporting while the system runs.

Signed-off-by: Rama devi Veggalam <rama.devi.veggalam@amd.com>
---
Changes in v7:
- Reset the saved CE count after a reload during the CE log read.
- Comment why the callback holds the lock while reporting.
- Document the CE count limit after a reload and the octal input.
- Fix the Kconfig help and commit message: NPI has no CE path.

Changes in v6:
- Use the EDAC/xilsem prefix and document the single-SLR limit
  and the CE count reset on bitstream reload.
- Select the SoC event masks from match data and validate the
  firmware family before mapping.
- Follow the reverse xmas declaration style and simplify
  comments.
- Show the last request and result in sysfs; reject invalid scan
  operations.
- Skip the locations with CE log slots masked by the PLM during
  reads.
- Remove the "Event received" message.
- Update the ABI dates, request/result formats, and error codes.

Changes in v5:
- Made XilSEM a separate driver, xilsem_edac, instead of an additional
  EDAC device in versal_edac.
- Made Kconfig depend on ZYNQMP_FIRMWARE && XLNX_EVENT_MANAGER.
- Dropped the SLR ID from the sysfs output.
- Removed the duplicate command enum and unused counters and fields.
- Rejected extra values in written input, and accepted repeated spaces
  and tabs.
- Reported every CRAM CE since the last event, each with its own
  location.
- Stopped printing unused data for CRAM uncorrectable errors.
- Moved the error event registration to the end of probe.
- Updated the ABI: -EIO on firmware errors, corrected frame ECC
  example.
- Documented that only monolithic devices are supported, and why the
  interfaces use sysfs.

Changes in v4:
- Registered a second, independent EDAC device for XilSEM alongside
  the existing DDRMC device, under the same driver module.
- Added drivers/edac/xsem_edac.h with XilSEM register/structure
  definitions.
- Added xsem_edac_probe()/xsem_edac_remove() and 8 xsem_* sysfs
  attributes, with matching ABI docs in sysfs-devices-versal-edac
  (same commit).
- Updated Kconfig help text and MAINTAINERS for the new files/
  maintainer.

Changes in v3:
- Merged Versal XilSem edac with Versal edac

Changes in v2:
- Patch created on top of dependent patch series
"enhance zynqmp_pm_get_family_info()"
- Fixed maximum length warning in patch description
- Added details for eprobe_defer conditions
- Updated copyright information
- Removed ARCH_ZYNQMP in dependent list of XilSEM Kconfig
- Added error code for invalid versal device type
- Removed redundant sysfs details in function headers
- Included MAINTAINERS to this patch
- Added more description in commit message
- Removed print for probe success
- Removed function comments for xsem_edac_remove()
---
 .../ABI/testing/sysfs-devices-xilsem-edac          | 184 +++++
 MAINTAINERS                                        |  12 +
 drivers/edac/Kconfig                               |  20 +
 drivers/edac/Makefile                              |   1 +
 drivers/edac/xilsem_edac.c                         | 880 +++++++++++++++++++++
 drivers/edac/xilsem_edac.h                         | 139 ++++
 6 files changed, 1236 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-xilsem-edac
 create mode 100644 drivers/edac/xilsem_edac.c
 create mode 100644 drivers/edac/xilsem_edac.h

diff --git a/Documentation/ABI/testing/sysfs-devices-xilsem-edac b/Documentation/ABI/testing/sysfs-devices-xilsem-edac
new file mode 100644
index 0000000..df3fd53
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-xilsem-edac
@@ -0,0 +1,184 @@
+What:		/sys/devices/system/edac/xilsem/xsem_scan_control_ops
+Date:		December 2026
+Contact:	rama.devi.veggalam@amd.com
+Description:
+		It is a read/write file.
+		Writing to this file causes the software to initiate a
+		request to the firmware for doing requested scan operation in
+		Configuration RAM (CRAM) or NPI of Versal and Versal NET monolithic devices.
+		User needs to provide the scan operation id (init, start,
+		stop).
+		Write format: <scan operation id>, in decimal, 0x-prefixed hex or
+		0-prefixed octal. Extra values are rejected with -EINVAL.
+		The scan operation id values are as given below:
+		1 - Initialize the scan
+		2 - Start CRAM scan
+		3 - Stop CRAM scan
+		5 - Start NPI scan
+		6 - Stop NPI scan
+		7 - Inject NPI error in first descriptor
+		Id 4 (CRAM error injection) is reserved for the separate
+		xsem_cram_injecterr attribute below; writing 4, or any other value not
+		listed above, returns -EINVAL.
+
+		When read, it shows the last operation id written and the result.
+		The format is
+		xsem_scan_control_ops: [<operation id>] =
+		[header][error code][status word 1][status word 2][status word 3]
+		where header is (0x10300 | operation Id) and the three trailing
+		status words are additional firmware status data. Before the first
+		write the request shows "none".
+		Example: xsem_scan_control_ops: [3] = [0x10303][0x0][0x0][0x0][0x0]
+		The different error codes are as given below:
+
+		==========  =====
+		Error Code  Cause
+		==========  =====
+		0x0         Scan operation success
+		0x1         Failure in NPI scan
+		0x80        Calibration timeout
+		0x2000      Internal error
+		0x500000    CRAM initialization not yet done
+		0x600000    Start scan failed
+		0x700000    Stop scan failed
+		0xF00000    Active CRC/UE error
+		0x1000000   ECC/CRC error detected during calibration
+		==========  =====
+
+		Note: Reading returns the last request and its result, shared by all
+		users of this file. Input rejected by the driver leaves them unchanged.
+		If the firmware call fails, the result is cleared to zeros (a valid
+		result has a non-zero header). If the firmware reports an error, the
+		write returns -EIO and the error code can be read back.
+
+What:		/sys/devices/system/edac/xilsem/xsem_cram_injecterr
+Date:		December 2026
+Contact:	rama.devi.veggalam@amd.com
+Description:
+		It is a read/write file.
+		Writing to this file causes the software to initiate a
+		request to the firmware for doing error injection in
+		Configuration RAM (CRAM) of Versal and Versal NET monolithic devices.
+		User needs to provide the location details of CRAM
+		(frame, qword, bit number, row number) to inject the error.
+		Write format: <frame> <qword> <bit number> <row number>,
+		space-separated, each value in decimal, 0x-prefixed hex or
+		0-prefixed octal. Extra values are rejected with -EINVAL.
+		The row number must be in the range 0 to 4; a larger value returns
+		-EINVAL.
+		When read, it shows the last location written and the result. The
+		format is
+		xsem_cram_injecterr: [<frame> <qword> <bit> <row>] = [header][error code]
+		with the location values in hex.
+		Example: xsem_cram_injecterr: [0x1234 0x2 0x5 0x1] = [0x10304][0x0]
+		The different error codes are as given below:
+
+		==========  =====
+		Error Code  Cause
+		==========  =====
+		0x0         Error injection success
+		0x2000      Internal NULL pointer error
+		0x500000    CRAM initialization not yet done
+		0x800000    Invalid row
+		0x900000    Invalid qword
+		0xA00000    Invalid bit
+		0xB00000    Invalid frame address
+		0xC00000    Unexpected bits flipped
+		0xD00000    Masked bit
+		0xE00000    Invalid block type
+		0xF00000    Active CRC/UE error in CRAM
+		==========  =====
+
+		Note: Reading returns the last request and its result, shared by all
+		users of this file. Input rejected by the driver leaves them unchanged.
+		If the firmware call fails, the result is cleared to zeros (a valid
+		result has a non-zero header). If the firmware reports an error, the
+		write returns -EIO and the error code can be read back.
+
+What:		/sys/devices/system/edac/xilsem/xsem_cram_framecc_read
+Date:		December 2026
+Contact:	rama.devi.veggalam@amd.com
+Description:
+		It is a read/write file.
+		Writing to this file causes the software to initiate a
+		request to the firmware for reading frame ECC values in
+		Configuration RAM (CRAM) of Versal and Versal NET monolithic devices.
+		User needs to provide the location details of CRAM
+		(frame, row number) to read the ECC values.
+		Write format: <frame> <row number>, space-separated, each
+		value in decimal, 0x-prefixed hex or 0-prefixed octal. Extra values
+		are rejected with -EINVAL.
+		The row number must be in the range 0 to 4; a larger value returns
+		-EINVAL.
+		When read, it shows the last location written and the ECC values
+		of the requested frame, on the lines after the request line.
+		The format is
+		xsem_cram_framecc_read: [<frame> <row>] =
+		followed by the header, the two ECC words and the status, with
+		the location values in hex.
+		Example:
+		xsem_cram_framecc_read: [0x1234 0x1] =
+		Read Frame ECC Cmd: [0x3030b]
+		Frame ECC Word_0: [0x52f245]
+		Frame ECC Word_1: [0x7c5a6b]
+		Cmd Status: [0x0]
+
+		Note: Reading returns the last request and its result, shared by all
+		users of this file. Input rejected by the driver leaves them unchanged.
+		If the firmware call fails, the result is cleared to zeros (a valid
+		result has a non-zero header). If the firmware reports an error, the
+		write returns -EIO and the error code can be read back.
+
+What:		/sys/devices/system/edac/xilsem/xsem_read_config
+Date:		December 2026
+Contact:	rama.devi.veggalam@amd.com
+Description:
+		It is a read/write file.
+		Writing to this file causes the software to initiate a
+		request to the firmware for reading Xilsem configuration.
+		Any value written triggers the read; the value is ignored.
+		When read, it shows the CRAM and NPI scan configuration, on the
+		lines after the request line "xsem_read_config: [read] =" ("none"
+		before the first write), as the header, the two configuration
+		words and the status.
+		Example:
+		xsem_read_config: [read] =
+		Read Config Cmd: [0x30309]
+		CRAM Scan Config: [0x2e]
+		NPI Scan Config: [0x5016]
+		Cmd Status: [0x0]
+
+		Note: Reading returns the last request and its result, shared by all
+		users of this file. Input rejected by the driver leaves them unchanged.
+		If the firmware call fails, the result is cleared to zeros (a valid
+		result has a non-zero header). If the firmware reports an error, the
+		write returns -EIO and the error code can be read back.
+
+What:		/sys/devices/system/edac/xilsem/xsem_read_status
+Date:		December 2026
+Contact:	rama.devi.veggalam@amd.com
+Description:
+		It is a read/write file.
+		Writing to this file reads the Xilsem status registers of the
+		requested module (no firmware call is made). User needs to
+		provide the module id for status. The module id values are as
+		given below:
+		1 - CRAM scan
+		2 - NPI scan
+		Write format: <module id>, in decimal, 0x-prefixed hex or 0-prefixed
+		octal. Any other value returns -EINVAL.
+		When read, it shows the last module id written and the status of
+		that module. The format is always
+		xsem_read_status: [<module id>] = [value 0][value 1][value 2]
+		For CRAM: value 0 is status, value 1 is CE count, value 2 is
+		always 0 (unused for this module). A bitstream reload clears the CE
+		count. The driver detects a reload only when the new count is below
+		the last reported one, so the EDAC CE statistics can be too low
+		after a reload.
+		Example: xsem_read_status: [1] = [0x10005][0x0][0x0]
+		For NPI: value 0 is status, value 1 is scan count, value 2 is
+		heartbeat count.
+		Example: xsem_read_status: [2] = [0xA01][0x10][0x1]
+
+		Note: Reading returns the last request and its result, shared by all
+		users of this file. Input rejected by the driver leaves them unchanged.
diff --git a/MAINTAINERS b/MAINTAINERS
index 1656342..cd6587c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30978,6 +30978,18 @@ F:	drivers/dma/xilinx/xdma.c
 F:	include/linux/dma/amd_xdma.h
 F:	include/linux/platform_data/amd_xdma.h
 
+XILINX XILSEM EDAC DRIVER
+M:	Rama devi Veggalam <rama.devi.veggalam@amd.com>
+R:	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
+L:	linux-edac@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-devices-xilsem-edac
+F:	Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
+F:	drivers/edac/xilsem_edac.c
+F:	drivers/edac/xilsem_edac.h
+F:	drivers/firmware/xilinx/zynqmp-sem.c
+F:	include/linux/firmware/xlnx-zynqmp-sem.h
+
 XILINX ZYNQMP DPDMA DRIVER
 M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
 L:	dmaengine@vger.kernel.org
diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 2337238..760813f 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -568,6 +568,26 @@ config EDAC_VERSAL
 	  Support injecting both correctable and uncorrectable errors
 	  for debugging purposes.
 
+config EDAC_XILSEM
+	tristate "Xilinx XilSEM (Soft Error Mitigation)"
+	depends on (ZYNQMP_FIRMWARE && XLNX_EVENT_MANAGER) || COMPILE_TEST
+	help
+	  Support for monitoring the XilSEM (Soft Error Mitigation) soft-error
+	  detection and correction block on Xilinx Versal and Versal NET, which covers
+	  configuration memory in the programmable logic (PL) fabric and the
+	  NoC Programming Interface (NPI) interconnect.
+
+	  Report correctable CRAM errors and uncorrectable CRAM and NPI
+	  errors. Sysfs files control the CRAM and NPI scans and inject CRAM
+	  and NPI errors, which user applications can use to run on-demand
+	  scan tests and which also help with debugging.
+
+	  The CE statistics can be too low after a bitstream reload, as the
+	  driver cannot always detect the reload.
+
+	  Only monolithic Versal and Versal NET devices are supported;
+	  multi-SLR (SSIT) devices are not.
+
 config EDAC_LOONGSON
 	tristate "Loongson Memory Controller"
 	depends on LOONGARCH && ACPI
diff --git a/drivers/edac/Makefile b/drivers/edac/Makefile
index 4020ea6..8f14990 100644
--- a/drivers/edac/Makefile
+++ b/drivers/edac/Makefile
@@ -90,6 +90,7 @@ obj-$(CONFIG_EDAC_DMC520)		+= dmc520_edac.o
 obj-$(CONFIG_EDAC_NPCM)			+= npcm_edac.o
 obj-$(CONFIG_EDAC_ZYNQMP)		+= zynqmp_edac.o
 obj-$(CONFIG_EDAC_VERSAL)		+= versal_edac.o
+obj-$(CONFIG_EDAC_XILSEM)		+= xilsem_edac.o
 obj-$(CONFIG_EDAC_LOONGSON)		+= loongson_edac.o
 obj-$(CONFIG_EDAC_VERSALNET)		+= versalnet_edac.o
 obj-$(CONFIG_EDAC_CORTEX_A72)		+= a72_edac.o
diff --git a/drivers/edac/xilsem_edac.c b/drivers/edac/xilsem_edac.c
new file mode 100644
index 0000000..835d937
--- /dev/null
+++ b/drivers/edac/xilsem_edac.c
@@ -0,0 +1,880 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Xilinx XilSEM EDAC driver
+ * Copyright (C) 2023 - 2026, Advanced Micro Devices, Inc.
+ */
+#include <linux/edac.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/firmware/xlnx-zynqmp.h>
+#include <linux/firmware/xlnx-zynqmp-sem.h>
+#include <linux/firmware/xlnx-event-manager.h>
+
+#include "edac_module.h"
+#include "xilsem_edac.h"
+
+#define EDAC_DEVICE	"Xilsem"
+
+/**
+ * xsem_show_req - Print "<name>: [<last request>] ="
+ * @data:	Output buffer
+ * @name:	Attribute name
+ * @req:	Last request written to the attribute
+ * @hex:	Print the values in hex, else in decimal
+ *
+ * Return: Number of bytes written.
+ */
+static int xsem_show_req(char *data, const char *name, const struct xsem_req *req, bool hex)
+{
+	int len = scnprintf(data, PAGE_SIZE, "%s: [", name);
+	u32 i;
+
+	if (!req->num)
+		len += scnprintf(data + len, PAGE_SIZE - len, "none");
+	for (i = 0; i < req->num; i++)
+		len += scnprintf(data + len, PAGE_SIZE - len, hex ? "%s0x%x" : "%s%u",
+				 i ? " " : "", req->val[i]);
+
+	return len + scnprintf(data + len, PAGE_SIZE - len, "] =");
+}
+
+/**
+ * xsem_scan_control_show - Shows scan control operation status
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ *
+ * Shows the scan control operations status
+ * Return: Number of bytes copied.
+ */
+static ssize_t xsem_scan_control_show(struct edac_device_ctl_info *dci, char *data)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int ret;
+
+	mutex_lock(&priv->lock);
+	ret = xsem_show_req(data, "xsem_scan_control_ops", &priv->scan_req, false);
+	ret += scnprintf(data + ret, PAGE_SIZE - ret, " [0x%x][0x%x][0x%x][0x%x][0x%x]\n",
+			 priv->scan_ctrl_status.hdr, priv->scan_ctrl_status.status,
+			 priv->scan_ctrl_status.status1, priv->scan_ctrl_status.status2,
+			 priv->scan_ctrl_status.status3);
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+/**
+ * xsem_store_prep - Copy a sysfs store() write into a kernel buffer
+ * @data:	Pointer to user data
+ * @count:	Number of bytes written
+ *
+ * Return: Pointer to a NUL-terminated kernel copy of data, to be freed by
+ * the caller with kfree(), or NULL on allocation failure.
+ */
+static char *xsem_store_prep(const char *data, size_t count)
+{
+	char *kern_buff;
+
+	/* One extra byte for the NUL terminator */
+	kern_buff = kzalloc(count + 1, GFP_KERNEL);
+	if (!kern_buff)
+		return NULL;
+
+	strscpy(kern_buff, data, count + 1);
+
+	return kern_buff;
+}
+
+/**
+ * xsem_parse_token - Parse the next space- or tab-separated token as an unsigned int
+ * @inbuf:	Pointer to the remaining unparsed buffer, advanced past the
+ *		consumed token
+ * @val:	Output value
+ *
+ * Sequences of spaces and tabs between tokens are skipped.
+ *
+ * Return: 0 on success, -EINVAL if there is no token left or it is not a
+ * valid unsigned integer.
+ */
+static int xsem_parse_token(char **inbuf, u32 *val)
+{
+	char *tok;
+
+	do {
+		tok = strsep(inbuf, " \t");
+	} while (tok && !*tok);
+
+	if (!tok)
+		return -EINVAL;
+
+	if (kstrtouint(tok, 0, val))
+		return -EINVAL;
+
+	return 0;
+}
+
+/**
+ * xsem_parse_end - Check that no unparsed input is left
+ * @inbuf:	Remaining unparsed buffer, as left by xsem_parse_token()
+ *
+ * Return: 0 if only whitespace is left, -EINVAL if there are extra values.
+ */
+static int xsem_parse_end(char *inbuf)
+{
+	if (!inbuf)
+		return 0;
+
+	return *skip_spaces(inbuf) ? -EINVAL : 0;
+}
+
+/**
+ * xsem_scan_control_store - Set scan control operation
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ * @count:	read the size bytes from buffer
+ *
+ * User-space interface for doing Xilsem scan operations
+ * (initialization, start, stop)
+ * Return: count argument if request succeeds, else error code
+ */
+static ssize_t xsem_scan_control_store(struct edac_device_ctl_info *dci,
+				       const char *data, size_t count)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	char *kern_buff, *inbuf;
+	u32 cmd;
+	int ret;
+
+	kern_buff = xsem_store_prep(data, count);
+	if (!kern_buff)
+		return -ENOMEM;
+
+	inbuf = kern_buff;
+
+	/* Read Scan command */
+	ret = xsem_parse_token(&inbuf, &cmd);
+	if (ret)
+		goto err;
+
+	ret = xsem_parse_end(inbuf);
+	if (ret)
+		goto err;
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
+		ret = -EINVAL;
+		goto err;
+	}
+
+	mutex_lock(&priv->lock);
+	priv->scan_req = (struct xsem_req){ .val = { cmd }, .num = 1 };
+	ret = zynqmp_pm_xilsem_cntrl_ops(cmd, 0, &priv->scan_ctrl_status);
+	mutex_unlock(&priv->lock);
+err:
+	kfree(kern_buff);
+
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+/**
+ * xsem_cram_injecterr_show - Shows CRAM error injection status
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ *
+ * Shows CRAM error injection status
+ * Return: Number of bytes copied.
+ */
+static ssize_t xsem_cram_injecterr_show(struct edac_device_ctl_info *dci, char *data)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int ret;
+
+	mutex_lock(&priv->lock);
+	ret = xsem_show_req(data, "xsem_cram_injecterr", &priv->inj_req, true);
+	ret += scnprintf(data + ret, PAGE_SIZE - ret, " [0x%x][0x%x]\n",
+			 priv->cram_errinj_status.hdr, priv->cram_errinj_status.status);
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+/**
+ * xsem_cram_injecterr_store - Start error injection
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ * @count:	read the size bytes from buffer
+ *
+ * User-space interface for doing CRAM error injection
+ * Return: count argument if request succeeds, else error code
+ */
+static ssize_t xsem_cram_injecterr_store(struct edac_device_ctl_info *dci,
+					 const char *data, size_t count)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	u32 row, frame, qword, bitloc;
+	char *kern_buff, *inbuf;
+	int ret;
+
+	kern_buff = xsem_store_prep(data, count);
+	if (!kern_buff)
+		return -ENOMEM;
+
+	inbuf = kern_buff;
+
+	/* Read Frame number */
+	ret = xsem_parse_token(&inbuf, &frame);
+	if (ret)
+		goto err;
+
+	/* Read Qword number */
+	ret = xsem_parse_token(&inbuf, &qword);
+	if (ret)
+		goto err;
+
+	/* Read Bit location */
+	ret = xsem_parse_token(&inbuf, &bitloc);
+	if (ret)
+		goto err;
+
+	/* Read Row number */
+	ret = xsem_parse_token(&inbuf, &row);
+	if (ret)
+		goto err;
+
+	ret = xsem_parse_end(inbuf);
+	if (ret)
+		goto err;
+
+	if (row > MAX_CFRAME_ROW_ID) {
+		ret = -EINVAL;
+		goto err;
+	}
+
+	mutex_lock(&priv->lock);
+	priv->inj_req = (struct xsem_req){ .val = { frame, qword, bitloc, row }, .num = 4 };
+	ret = zynqmp_pm_xilsem_cram_err_inj(0, frame, qword, bitloc, row,
+					    &priv->cram_errinj_status);
+	mutex_unlock(&priv->lock);
+err:
+	kfree(kern_buff);
+
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+/**
+ * xsem_cram_framecc_read_show - Shows CRAM Frame ECC
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ *
+ * Shows CRAM Frame ECC value
+ * Return: Number of bytes copied.
+ */
+static ssize_t xsem_cram_framecc_read_show(struct edac_device_ctl_info *dci,
+					   char *data)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int offset;
+
+	mutex_lock(&priv->lock);
+	offset = xsem_show_req(data, "xsem_cram_framecc_read", &priv->ecc_req, true);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset, "\n");
+	offset += scnprintf(data + offset, PAGE_SIZE - offset,
+			    "Read Frame ECC Cmd: [0x%x]\n", priv->cram_frame_ecc.hdr);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset,
+			    "Frame ECC Word_0: [0x%x]\n", priv->cram_frame_ecc.ecc0);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset,
+			    "Frame ECC Word_1: [0x%x]\n", priv->cram_frame_ecc.ecc1);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset,
+			    "Cmd Status: [0x%x]\n", priv->cram_frame_ecc.status);
+	mutex_unlock(&priv->lock);
+
+	return offset;
+}
+
+/**
+ * xsem_cram_framecc_read_store - Read CRAM Frame ECC
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ * @count:	read the size bytes from buffer
+ *
+ * User-space interface for reading CRAM frame ECC
+ * Return: count argument if request succeeds, else error code
+ */
+static ssize_t xsem_cram_framecc_read_store(struct edac_device_ctl_info *dci,
+					    const char *data, size_t count)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	char *kern_buff, *inbuf;
+	u32 frameaddr, row;
+	int ret;
+
+	kern_buff = xsem_store_prep(data, count);
+	if (!kern_buff)
+		return -ENOMEM;
+
+	inbuf = kern_buff;
+
+	/* Read Frame address */
+	ret = xsem_parse_token(&inbuf, &frameaddr);
+	if (ret)
+		goto err;
+
+	/* Read Row number */
+	ret = xsem_parse_token(&inbuf, &row);
+	if (ret)
+		goto err;
+
+	ret = xsem_parse_end(inbuf);
+	if (ret)
+		goto err;
+
+	if (row > MAX_CFRAME_ROW_ID) {
+		ret = -EINVAL;
+		goto err;
+	}
+
+	mutex_lock(&priv->lock);
+	priv->ecc_req = (struct xsem_req){ .val = { frameaddr, row }, .num = 2 };
+	ret = zynqmp_pm_xilsem_cram_read_ecc(0, frameaddr, row, &priv->cram_frame_ecc);
+	mutex_unlock(&priv->lock);
+err:
+	kfree(kern_buff);
+
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+/**
+ * xsem_read_status_show - Shows CRAM & NPI scan status
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ *
+ * Shows CRAM & NPI scan status
+ * Return: Number of bytes copied.
+ */
+static ssize_t xsem_read_status_show(struct edac_device_ctl_info *dci, char *data)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int ret;
+
+	mutex_lock(&priv->lock);
+	ret = xsem_show_req(data, "xsem_read_status", &priv->status_req, false);
+	ret += scnprintf(data + ret, PAGE_SIZE - ret, " [0x%x][0x%x][0x%x]\n",
+			 priv->xilsem_status[0], priv->xilsem_status[1],
+			 priv->xilsem_status[2]);
+	mutex_unlock(&priv->lock);
+
+	return ret;
+}
+
+/**
+ * xsem_read_status_store - Read CRAM & NPI scan status
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ * @count:	read the size bytes from buffer
+ *
+ * User-space interface for reading Xilsem status
+ * Return: count argument if read succeeds, else error code
+ */
+static ssize_t xsem_read_status_store(struct edac_device_ctl_info *dci,
+				      const char *data, size_t count)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	unsigned long flags;
+	u32 module;
+
+	if (kstrtouint(data, 0, &module))
+		return -EINVAL;
+
+	if (module != CRAM_MOD_ID && module != NPI_MOD_ID) {
+		edac_printk(KERN_ERR, EDAC_DEVICE, "Invalid module %u\n", module);
+		return -EINVAL;
+	}
+
+	mutex_lock(&priv->lock);
+	priv->status_req = (struct xsem_req){ .val = { module }, .num = 1 };
+	/* The event callback reads the same registers from hardirq context */
+	raw_spin_lock_irqsave(&priv->cnt_lock, flags);
+	if (module == CRAM_MOD_ID) {
+		priv->xilsem_status[0] = readl(priv->baseaddr + CRAM_STS_INFO_OFFSET);
+		priv->xilsem_status[1] = readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
+		priv->xilsem_status[2] = 0;
+	} else {
+		priv->xilsem_status[0] = readl(priv->baseaddr);
+		priv->xilsem_status[1] = readl(priv->baseaddr + NPI_SCAN_COUNT);
+		priv->xilsem_status[2] = readl(priv->baseaddr + NPI_SCAN_HB_COUNT);
+	}
+	raw_spin_unlock_irqrestore(&priv->cnt_lock, flags);
+	mutex_unlock(&priv->lock);
+
+	return count;
+}
+
+/**
+ * xsem_read_config_show - Shows CRAM & NPI configuration
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ *
+ * Shows CRAM & NPI configuration
+ * Return: Number of bytes copied.
+ */
+static ssize_t xsem_read_config_show(struct edac_device_ctl_info *dci, char *data)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int offset;
+
+	mutex_lock(&priv->lock);
+	offset = scnprintf(data, PAGE_SIZE, "xsem_read_config: [%s] =\n",
+			   priv->cfg_req ? "read" : "none");
+	offset += scnprintf(data + offset, PAGE_SIZE - offset, "Read Config Cmd: [0x%x]\n",
+			    priv->xilsem_cfg.hdr);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset, "CRAM Scan Config: [0x%x]\n",
+			    priv->xilsem_cfg.cram_cfg);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset, "NPI Scan Config: [0x%x]\n",
+			    priv->xilsem_cfg.npi_cfg);
+	offset += scnprintf(data + offset, PAGE_SIZE - offset, "Cmd Status: [0x%x]\n",
+			    priv->xilsem_cfg.status);
+	mutex_unlock(&priv->lock);
+
+	return offset;
+}
+
+/**
+ * xsem_read_config_store - Read CRAM & NPI configuration
+ * @dci:	Pointer to the edac device struct
+ * @data:	Pointer to user data
+ * @count:	read the size bytes from buffer
+ *
+ * User-space interface for reading Xilsem configuration
+ * Return: count argument if request succeeds, else error code
+ */
+static ssize_t xsem_read_config_store(struct edac_device_ctl_info *dci,
+				      const char *data, size_t count)
+{
+	struct xsem_edac_priv *priv = dci->pvt_info;
+	int ret;
+
+	mutex_lock(&priv->lock);
+	priv->cfg_req = true;
+	ret = zynqmp_pm_xilsem_read_cfg(0, &priv->xilsem_cfg);
+	mutex_unlock(&priv->lock);
+
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+/**
+ * xsem_handle_error - Handle XilSem error types CE and UE
+ * @dci:	Pointer to the edac device controller instance
+ * @p:		Pointer to the xilsem error status structure
+ *
+ * Handles the correctable and uncorrectable error.
+ */
+static void xsem_handle_error(struct edac_device_ctl_info *dci, struct xsem_error_status *p)
+{
+	char message[XILSEM_EDAC_MSG_SIZE];
+	struct xsem_ecc_error_info *pinf;
+	u32 i;
+
+	for (i = 0; i < p->ce_located; i++) {
+		pinf = &p->ceinfo[i];
+		snprintf(message, XILSEM_EDAC_MSG_SIZE,
+			 "\nXILSEM CRAM error type :%s\n"
+			 "\nFrame_Addr: [0x%X]\t Row_num: [0x%X]\t Bit_loc: [0x%X]\t Qword: [0x%X]\n",
+			 "CE", pinf->frame_addr, pinf->row_id,
+			 pinf->bit_loc, pinf->qword);
+		edac_device_handle_ce(dci, 0, 0, message);
+	}
+
+	if (p->ce_unlocated) {
+		snprintf(message, XILSEM_EDAC_MSG_SIZE,
+			 "\nXILSEM CRAM error type :%s\n"
+			 "\nLocation not available, log overwritten\n", "CE");
+		edac_device_handle_ce_count(dci, p->ce_unlocated, 0, 0, message);
+	}
+
+	/* CRAM and NPI UEs have separate info structs, so both are reported */
+	if (p->cram_ue) {
+		pinf = &p->cram_ueinfo;
+		snprintf(message, XILSEM_EDAC_MSG_SIZE,
+			 "\nXILSEM error type :%s\nstatus: [0x%X]",
+			 "UE (CRAM)", pinf->status);
+		edac_device_handle_ue(dci, 0, 0, message);
+	}
+
+	if (p->npi_ue) {
+		pinf = &p->npi_ueinfo;
+		snprintf(message, XILSEM_EDAC_MSG_SIZE,
+			 "\nXILSEM error type :%s\n"
+			 "status: [0x%X]\nError_Info0: [0x%X]\n"
+			 "Error_Info1: [0x%X]",
+			 "UE (NPI)", pinf->status, pinf->data0, pinf->data1);
+		edac_device_handle_ue(dci, 0, 0, message);
+	}
+}
+
+/**
+ * xsem_read_ce_log - Read one entry of the PLM correctable error log
+ * @priv:	Pointer to the xilsem private data
+ * @slot:	Log slot, 0 to XILSEM_MAX_CE_LOG_CNT - 1
+ * @info:	Output error information
+ */
+static void xsem_read_ce_log(struct xsem_edac_priv *priv, u32 slot,
+			     struct xsem_ecc_error_info *info)
+{
+	u32 error_word_0, error_word_1;
+
+	error_word_0 = readl(priv->baseaddr + CRAM_CE_ADDRL0_OFFSET + (slot * 8U));
+	error_word_1 = readl(priv->baseaddr + CRAM_CE_ADDRH0_OFFSET + (slot * 8U));
+
+	/* Frame is at 22:0 bits of SEM_CRAMERR_ADDRH0 reg */
+	info->frame_addr = FIELD_GET(CRAM_ERR_FRAME_MASK, error_word_1);
+
+	/* row is at 26:23 bits of SEM_CRAMERR_ADDRH0 reg */
+	info->row_id = FIELD_GET(CRAM_ERR_ROW_MASK, error_word_1);
+
+	/* bit is at 22:16 bits of SEM_CRAMERR_ADDRL0 reg */
+	info->bit_loc = FIELD_GET(CRAM_ERR_BIT_MASK, error_word_0);
+
+	/* Qword is at 27:23 bits of SEM_CRAMERR_ADDRL0 reg */
+	info->qword = FIELD_GET(CRAM_ERR_QWRD_MASK, error_word_0);
+}
+
+/**
+ * xsem_geterror_info - Get the current ecc error info
+ * @dci:	Pointer to the edac device controller instance
+ * @p:		Pointer to the Xilsem error status structure
+ * @mask:	mask indicates the error type
+ *
+ * Determines there is any ecc error or not
+ */
+static void xsem_geterror_info(struct edac_device_ctl_info *dci, struct xsem_error_status *p,
+			       u32 mask)
+{
+	u32 ce_total, ce_now, ce_unreported, lost, slot, i;
+	struct xsem_edac_priv *priv = dci->pvt_info;
+
+	if (mask & priv->cram_ce_mask) {
+		/* Read CRAM total correctable error count */
+		ce_total = readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
+
+		/*
+		 * Report every CE since the last report. The PLM log keeps only the last
+		 * XILSEM_MAX_CE_LOG_CNT locations. A count below the last one means a
+		 * bitstream reload cleared the RTCA. A reload is not detected once the
+		 * count has reached the last one, and the CE statistics are then too low.
+		 */
+		if (ce_total < priv->ce_total_reported)
+			ce_unreported = ce_total;
+		else
+			ce_unreported = ce_total - priv->ce_total_reported;
+		priv->ce_total_reported = ce_total;
+
+		/* Locations older than the log size have been overwritten */
+		if (ce_unreported > XILSEM_MAX_CE_LOG_CNT) {
+			p->ce_unlocated = ce_unreported - XILSEM_MAX_CE_LOG_CNT;
+			ce_unreported = XILSEM_MAX_CE_LOG_CNT;
+		}
+
+		/* CE number n (counting from 1) is logged in slot (n - 1) % log size */
+		for (i = 0; i < ce_unreported; i++) {
+			slot = (ce_total - ce_unreported + i) % XILSEM_MAX_CE_LOG_CNT;
+			xsem_read_ce_log(priv, slot, &p->ceinfo[i]);
+		}
+
+		/*
+		 * The PLM can overwrite log slots during the read. Read the count
+		 * again and drop the locations that may be wrong.
+		 */
+		ce_now = readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
+		if (ce_now < ce_total) {
+			/* A reload cleared the count, restart from zero */
+			lost = ce_unreported;
+			priv->ce_total_reported = 0;
+		} else if (ce_now - ce_total + ce_unreported > XILSEM_MAX_CE_LOG_CNT) {
+			lost = ce_now - ce_total + ce_unreported - XILSEM_MAX_CE_LOG_CNT;
+		} else {
+			lost = 0;
+		}
+		if (lost > ce_unreported)
+			lost = ce_unreported;
+		for (i = lost; i < ce_unreported; i++)
+			p->ceinfo[i - lost] = p->ceinfo[i];
+		p->ce_located = ce_unreported - lost;
+		p->ce_unlocated += lost;
+	}
+
+	/* Normally one event bit is set; each UE source has its own info struct */
+	if (mask & priv->cram_ue_mask) {
+		p->cram_ue = true;
+		p->cram_ueinfo.status = readl(priv->baseaddr + CRAM_STS_INFO_OFFSET);
+	}
+	if (mask & priv->npi_ue_mask) {
+		p->npi_ue = true;
+		p->npi_ueinfo.data0 = readl(priv->baseaddr + NPI_ERR0_INFO_OFFSET);
+		p->npi_ueinfo.data1 = readl(priv->baseaddr + NPI_ERR1_INFO_OFFSET);
+		p->npi_ueinfo.status = readl(priv->baseaddr);
+	}
+
+	if (!(mask & (priv->cram_ce_mask | priv->cram_ue_mask | priv->npi_ue_mask)))
+		edac_printk(KERN_ERR, EDAC_DEVICE, "Invalid Event received %x\n", mask);
+}
+
+/**
+ * xsem_err_callback - Handle Correctable and Uncorrectable errors.
+ * @payload:	payload data.
+ * @data:	controller data.
+ *
+ * Handles ECC correctable and uncorrectable errors.
+ */
+static void xsem_err_callback(const u32 *payload, void *data)
+{
+	struct edac_device_ctl_info *dci = (struct edac_device_ctl_info *)data;
+	struct xsem_error_status stat;
+	struct xsem_edac_priv *priv;
+	unsigned long flags;
+	u32 event;
+
+	priv = dci->pvt_info;
+	memset(&stat, 0, sizeof(stat));
+	/* Read payload to get the event type */
+	event = payload[2];
+
+	/* Callbacks can run on several CPUs at once, so the lock covers the reporting too */
+	raw_spin_lock_irqsave(&priv->cnt_lock, flags);
+	xsem_geterror_info(dci, &stat, event);
+	xsem_handle_error(dci, &stat);
+	raw_spin_unlock_irqrestore(&priv->cnt_lock, flags);
+}
+
+static const struct edac_dev_sysfs_attribute xsem_edac_sysfs_attributes[] = {
+	{
+		.attr = {
+			.name = "xsem_scan_control_ops",
+			.mode = (0644)
+		},
+		.show = xsem_scan_control_show,
+		.store = xsem_scan_control_store},
+	{
+		.attr = {
+			.name = "xsem_cram_injecterr",
+			.mode = (0644)
+		},
+		.show = xsem_cram_injecterr_show,
+		.store = xsem_cram_injecterr_store},
+	{
+		.attr = {
+			.name = "xsem_cram_framecc_read",
+			.mode = (0644)
+		},
+		.show = xsem_cram_framecc_read_show,
+		.store = xsem_cram_framecc_read_store},
+	{
+		.attr = {
+			.name = "xsem_read_status",
+			.mode = (0644)
+		},
+		.show = xsem_read_status_show,
+		.store = xsem_read_status_store},
+	{
+		.attr = {
+			.name = "xsem_read_config",
+			.mode = (0644)
+		},
+		.show = xsem_read_config_show,
+		.store = xsem_read_config_store},
+	{
+		.attr = {.name = NULL}
+	}
+};
+
+/**
+ * struct xsem_soc_data - Per SoC XilSEM event constants, selected by the compatible
+ * @family_code:	Firmware family code of the SoC
+ * @sw_event_node_id:	Error event node Id
+ * @cram_ce_mask:	Event bit mask for CRAM correctable error
+ * @cram_ue_mask:	Event bit mask for CRAM uncorrectable error
+ * @npi_ue_mask:	Event bit mask for NPI uncorrectable error
+ */
+struct xsem_soc_data {
+	u32 family_code;
+	u32 sw_event_node_id;
+	u32 cram_ce_mask;
+	u32 cram_ue_mask;
+	u32 npi_ue_mask;
+};
+
+/**
+ * xsem_edac_probe - Check controller and bind driver.
+ * @pdev:	platform device.
+ *
+ * Probe a specific controller instance for binding with the driver.
+ *
+ * Return: 0 if the controller instance was successfully bound to the
+ * driver; otherwise, < 0 on error.
+ */
+static int xsem_edac_probe(struct platform_device *pdev)
+{
+	struct edac_device_ctl_info *dci;
+	const struct xsem_soc_data *soc;
+	void __iomem *plmrtca_baseaddr;
+	struct xsem_edac_priv *priv;
+	u32 family_code;
+	int rc;
+
+	soc = device_get_match_data(&pdev->dev);
+	if (!soc)
+		return -ENODEV;
+
+	/* The firmware cannot report the SLR count; only monolithic devices are supported */
+	rc = zynqmp_pm_get_family_info(&family_code);
+	if (rc) {
+		/* Defer until the firmware driver is ready, unless it is not built */
+		if (rc == -ENODEV && IS_REACHABLE(CONFIG_ZYNQMP_FIRMWARE))
+			rc = -EPROBE_DEFER;
+		return rc;
+	}
+
+	/* The firmware family must match the compatible */
+	if (family_code != soc->family_code) {
+		edac_printk(KERN_ERR, EDAC_DEVICE,
+			    "Device family code %u does not match the compatible\n", family_code);
+		return -ENODEV;
+	}
+
+	plmrtca_baseaddr = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(plmrtca_baseaddr))
+		return PTR_ERR(plmrtca_baseaddr);
+
+	dci = edac_device_alloc_ctl_info(sizeof(*priv), XILSEM_EDAC_STRNG,
+					 1, XILSEM_EDAC_STRNG, 1, 0,
+					 edac_device_alloc_index());
+	if (!dci) {
+		edac_printk(KERN_ERR, EDAC_DEVICE, "Unable to allocate EDAC device\n");
+		return -ENOMEM;
+	}
+
+	priv = dci->pvt_info;
+	platform_set_drvdata(pdev, dci);
+	dci->dev = &pdev->dev;
+	priv->baseaddr = plmrtca_baseaddr;
+	dci->mod_name = "xilsem_edac";
+	dci->ctl_name = XILSEM_EDAC_STRNG;
+	dci->dev_name = dev_name(&pdev->dev);
+
+	mutex_init(&priv->lock);
+	raw_spin_lock_init(&priv->cnt_lock);
+
+	priv->sw_event_node_id = soc->sw_event_node_id;
+	priv->cram_ce_mask = soc->cram_ce_mask;
+	priv->cram_ue_mask = soc->cram_ue_mask;
+	priv->npi_ue_mask = soc->npi_ue_mask;
+
+	/* Report only CEs that happen from now on */
+	priv->ce_total_reported = readl(priv->baseaddr + CRAM_CE_COUNT_OFFSET);
+
+	/* Publish the sysfs attributes only after the event constants are set */
+	dci->sysfs_attributes = xsem_edac_sysfs_attributes;
+	rc = edac_device_add_device(dci);
+	if (rc) {
+		/* edac_device_add_device() returns a bare 1 on failure, not a negative errno */
+		rc = -ENODEV;
+		goto free_dev_ctl;
+	}
+
+	/* Register the event last, so nothing can fail once the callback is live */
+	rc = xlnx_register_event(PM_NOTIFY_CB, priv->sw_event_node_id,
+				 priv->cram_ce_mask | priv->cram_ue_mask | priv->npi_ue_mask,
+				 false, xsem_err_callback, dci);
+	if (rc) {
+		/* -EACCES: the event manager is not probed yet */
+		if (rc == -EACCES)
+			rc = -EPROBE_DEFER;
+		goto del_dev;
+	}
+
+	return 0;
+
+del_dev:
+	edac_device_del_device(&pdev->dev);
+free_dev_ctl:
+	edac_device_free_ctl_info(dci);
+
+	return rc;
+}
+
+/**
+ * xsem_edac_remove - Unbind driver from controller.
+ * @pdev:	Platform device.
+ */
+static void xsem_edac_remove(struct platform_device *pdev)
+{
+	struct edac_device_ctl_info *dci = platform_get_drvdata(pdev);
+	struct xsem_edac_priv *priv = dci->pvt_info;
+
+	/* On failure the callback is already gone */
+	xlnx_unregister_event(PM_NOTIFY_CB, priv->sw_event_node_id,
+			      priv->cram_ce_mask | priv->cram_ue_mask | priv->npi_ue_mask,
+			      xsem_err_callback, dci);
+	edac_device_del_device(&pdev->dev);
+	edac_device_free_ctl_info(dci);
+}
+
+static const struct xsem_soc_data xsem_versal_data = {
+	.family_code = PM_VERSAL_FAMILY_CODE,
+	.sw_event_node_id = VERSAL_EVENT_ERROR_SW_ERR,
+	.cram_ce_mask = XPM_VERSAL_EVENT_ERROR_MASK_XSEM_CRAM_CE,
+	.cram_ue_mask = XPM_VERSAL_EVENT_ERROR_MASK_XSEM_CRAM_UE,
+	.npi_ue_mask = XPM_VERSAL_EVENT_ERROR_MASK_XSEM_NPI_UE,
+};
+
+static const struct xsem_soc_data xsem_versal_net_data = {
+	.family_code = PM_VERSAL_NET_FAMILY_CODE,
+	.sw_event_node_id = VERSAL_NET_EVENT_ERROR_SW_ERR,
+	.cram_ce_mask = XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_CRAM_CE,
+	.cram_ue_mask = XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_CRAM_UE,
+	.npi_ue_mask = XPM_VERSAL_NET_EVENT_ERROR_MASK_XSEM_NPI_UE,
+};
+
+static const struct of_device_id xsem_edac_match[] = {
+	{ .compatible = "xlnx,versal-xilsem", .data = &xsem_versal_data },
+	{ .compatible = "xlnx,versal-net-xilsem", .data = &xsem_versal_net_data },
+	{ /* end of table */ }
+};
+MODULE_DEVICE_TABLE(of, xsem_edac_match);
+
+static struct platform_driver xilinx_xilsem_edac_driver = {
+	.driver = {
+		.name = "xilsem-edac",
+		.of_match_table = xsem_edac_match,
+	},
+	.probe = xsem_edac_probe,
+	.remove = xsem_edac_remove,
+};
+
+module_platform_driver(xilinx_xilsem_edac_driver);
+
+MODULE_AUTHOR("Advanced Micro Devices, Inc.");
+MODULE_DESCRIPTION("Xilinx XilSEM EDAC driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/edac/xilsem_edac.h b/drivers/edac/xilsem_edac.h
new file mode 100644
index 0000000..cdd28e26b
--- /dev/null
+++ b/drivers/edac/xilsem_edac.h
@@ -0,0 +1,139 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Xilinx XilSEM EDAC definitions
+ * Copyright (C) 2023 - 2026, Advanced Micro Devices, Inc.
+ */
+#ifndef _XILSEM_EDAC_H
+#define _XILSEM_EDAC_H
+
+#include <linux/bitfield.h>
+#include <linux/firmware/xlnx-zynqmp-sem.h>
+#include <linux/io.h>
+#include <linux/mutex.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#define XILSEM_EDAC_MSG_SIZE	256
+#define XILSEM_EDAC_STRNG	"xilsem"
+
+/* XilSem CE Error log count */
+#define XILSEM_MAX_CE_LOG_CNT	7
+
+/* Maximum CFRAME row number */
+#define MAX_CFRAME_ROW_ID	4
+
+/* XilSem_CRAM scan error info registers */
+#define CRAM_STS_INFO_OFFSET	0x34
+#define CRAM_CE_ADDRL0_OFFSET	0x38
+#define CRAM_CE_ADDRH0_OFFSET	0x3C
+#define CRAM_CE_COUNT_OFFSET	0x70
+
+/* XilSem_NPI_Scan uncorrectable error info registers */
+#define NPI_SCAN_COUNT			0x24
+#define NPI_SCAN_HB_COUNT		0x28
+#define NPI_ERR0_INFO_OFFSET	0x2C
+#define NPI_ERR1_INFO_OFFSET	0x30
+
+/* XilSem bit masks for extracting error details */
+#define CRAM_ERR_ROW_MASK	GENMASK(26, 23)
+#define CRAM_ERR_BIT_MASK	GENMASK(22, 16)
+#define CRAM_ERR_QWRD_MASK	GENMASK(27, 23)
+#define CRAM_ERR_FRAME_MASK	GENMASK(22, 0)
+
+/* XilSem Module IDs */
+#define CRAM_MOD_ID			0x1
+#define NPI_MOD_ID			0x2
+
+/**
+ * struct xsem_ecc_error_info - ECC error log information
+ * @status:	CRAM/NPI scan error status
+ * @data0:	Checksum of the error descriptor (NPI UE only)
+ * @data1:	Index of the error descriptor (NPI UE only)
+ * @frame_addr:	Frame location at which error occurred
+ * @row_id:	Row number
+ * @bit_loc:	Bit position in the Qword
+ * @qword:	Qword location in the frame
+ */
+struct xsem_ecc_error_info {
+	u32 status;
+	u32 data0;
+	u32 data1;
+	u32 frame_addr;
+	u8 row_id;
+	u8 bit_loc;
+	u8 qword;
+};
+
+/**
+ * struct xsem_error_status - ECC status information to report
+ * @ce_located:	Number of correctable errors with a location in @ceinfo
+ * @ce_unlocated:	CEs whose location was overwritten in the PLM log
+ * @cram_ue:	True if a CRAM UE was seen in this callback
+ * @npi_ue:	True if an NPI UE was seen in this callback
+ * @ceinfo:	Correctable error log information, oldest first
+ * @cram_ueinfo: CRAM uncorrectable error log information
+ * @npi_ueinfo:	NPI uncorrectable error log information
+ */
+struct xsem_error_status {
+	u32 ce_located;
+	u32 ce_unlocated;
+	bool cram_ue;
+	bool npi_ue;
+	struct xsem_ecc_error_info ceinfo[XILSEM_MAX_CE_LOG_CNT];
+	struct xsem_ecc_error_info cram_ueinfo;
+	struct xsem_ecc_error_info npi_ueinfo;
+};
+
+/**
+ * struct xsem_req - Last request written to a sysfs attribute
+ * @val:	Request values
+ * @num:	Number of values in @val, 0 if no request was written yet
+ */
+struct xsem_req {
+	u32 val[4];
+	u8 num;
+};
+
+/**
+ * struct xsem_edac_priv - Xilsem private instance data
+ * @baseaddr:	Base address of the XilSem PLM RTCA module
+ * @cram_errinj_status:	Buffer for CRAM error injection
+ * @scan_ctrl_status:	Buffer for scan ctrl commands
+ * @cram_frame_ecc:	Buffer for CRAM frame ECC
+ * @xilsem_status:	Buffer for CRAM & NPI status
+ * @xilsem_cfg:	Buffer for CRAM & NPI configuration
+ * @scan_req:	Last scan control operation
+ * @inj_req:	Last CRAM error injection location
+ * @ecc_req:	Last frame ECC read location
+ * @status_req:	Last status module id
+ * @cfg_req:	True once the configuration was read
+ * @sw_event_node_id:	Error event node Id
+ * @cram_ce_mask: Event bit mask for CRAM correctable error
+ * @cram_ue_mask: Event bit mask for CRAM uncorrectable error
+ * @npi_ue_mask: Event bit mask for NPI uncorrectable error
+ * @ce_total_reported:	CRAM CE count at the last report, protected by @cnt_lock
+ * @lock:	Serializes the sysfs show/store access to the request and result buffers
+ * @cnt_lock:	Protects the status registers and the EDAC calls against the event callback
+ */
+struct xsem_edac_priv {
+	void __iomem *baseaddr;
+	struct xsem_cram_errinj_response cram_errinj_status;
+	struct xsem_cntrl_ops_response scan_ctrl_status;
+	struct xsem_cram_readecc_response cram_frame_ecc;
+	u32 xilsem_status[3];
+	struct xsem_read_cfg_response xilsem_cfg;
+	struct xsem_req scan_req;
+	struct xsem_req inj_req;
+	struct xsem_req ecc_req;
+	struct xsem_req status_req;
+	bool cfg_req;
+	u32 sw_event_node_id;
+	u32 cram_ce_mask;
+	u32 cram_ue_mask;
+	u32 npi_ue_mask;
+	u32 ce_total_reported;
+	struct mutex lock;	/* protects the status fields above, read from sysfs show() */
+	raw_spinlock_t cnt_lock;	/* protects CRAM/NPI status regs */
+};
+
+#endif /* _XILSEM_EDAC_H */
-- 
1.9.5

