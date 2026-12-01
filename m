Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119851;
	b=fSGyMd/Mr6xp2HlCjAx7kn7oHFI8zrJGZAxtBh+5hOWvkfgtfOxmwlHH3MBDqYD31dfp
	 f9iaPFB1gmu4E01DKEiCnrBvcWyo1lQiDIhfvOjo5RP65JdkQoDEWTzrHAYQMBqqWg0ck
	 nuqOFBf9P78ZFVqiYZYx0E2fbEXfjoHSoUJNljc3DyufsfraW0u8e7JPn6Giojo3TKlTG
	 2m3x1y0LrLeegZjY2Xl5zhhXy0LI7zn2g08aeZxvwgW8epETpymwv7T/FEwxKddKqiyGS
	 e93aD2rcw6VbEUcKwbsTMmzNh+AJJVGSQOgsK3AsDyg1fk8TdmqKX23Nsw5BwGkFlSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119851;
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
	bh=JDbjg1eb6YJXNslNcFrIDEmiD9bO0nd9T+Ex8aHw9EI=;
	b=de/5wgT+8yb+UVeq6M/AGpfH5w9I8rXJuIPz43rtLYYjEasizTBCkivjqrr8KCXGKJon
	 GtK4TYVtSYP3fKW45dlVNirA+YE+6f6a+/3w+zFPYfDD6sZLxSQ5gaq8kgKRx0j/0RVP/
	 /1pHV3zgYlGUNMBUdA3sxszmCUN1+K7O75hbvGJw1jNxtj9I7gUCD3apbjMHc4xQojb3v
	 YN7sskjn7mjTEmX19extuOlrDArQ+px4ujMocj6rSqHizQFm4m9qqJfz9tYweBiMM26ka
	 2+3plRXDr1jEtKtTwZrBzyZS+D4reL8+Oa5WnbBo8SfbpXHbsLXeOBVxYiWWwJP4FqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MFDVMuPj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.40
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010040.outbound.protection.outlook.com [40.93.198.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DBE606A332;
	Tue,  1 Dec 2026 10:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DBE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MFDVMuPj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=om248Z2o4uXD2xhPwFMA8NOER9cnzT1puq1OgjLxk6Kp4itViMNwlC1AwshLJwaIMSp0TIZDUzzUrBavBQ8kIKSvALe53MaNhv5Q2nyh156KNy5MT096onsjBebFbpvlLCaOojqrh+3pY3TKX8bXcq2L8UoQ+K03dSuNibrMHKxQIskg+nsroD65h528BuRi4d7sbulIKbo9r/BvPx380xg0sckqR3lNyHMIeK/XVJl45yylOUd7+RW5995kqjaQ24obAPan3FRaYjT3UYy1Yg488vwJLlpdsjyEvQc6aVAYJzM5uT8jRIVJS/StTiVSvEQRkOLBLNkeK1A/Osa3Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JDbjg1eb6YJXNslNcFrIDEmiD9bO0nd9T+Ex8aHw9EI=;
 b=yUwLd1H/eWOSz4QZ7l+O4SNg8AKJRoZIEJIWmSjVJCfUv/uo1UdqiYvVRp/aHeHAZLbDx1O6Osfy2mClHxV6mBGfBtSYUO6AxD2MHtyq/bEbhmQ86pTsYoaVM+T/D80udzXI4eBsrehvFgeyhy8rsdNzs+Z4Cgc+rOddndiXmNvsmZslGXbtOH2PEZ+bp/ntBq67Bx97A96Fb7FBskdojCNEEff6xdaIRsOKFDr1oNCpaTdwd371tvTx2G2K7Zy+vlUAUH6jO9Duc8CZW3TLzmR8shCQyDuAB8ALbzNIDznxTGKhP8TsUOELcMCJfVJVmvmtP4AqJrxg8Gq1xJPVkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JDbjg1eb6YJXNslNcFrIDEmiD9bO0nd9T+Ex8aHw9EI=;
 b=MFDVMuPjODdJZOjkB+jzVECEMaZzjUNGz4eBFRgAk9UOl4ZVgReXC+6CNqjMmVZ8uImsglRYqqbDGbYPJeBGoJz+2wJ5tk00S9hgb1iJTB6q0QcRb3Bt2L0qnPQVd6b976YImtjTW/fi0fx4lFPat0A0kj5AkMmTO/9d5ECeZ3A=
Received: from BN9PR03CA0673.namprd03.prod.outlook.com (2603:10b6:408:10e::18)
 by DS0PR12MB7769.namprd12.prod.outlook.com (2603:10b6:8:138::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 10:10:39 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:10e:cafe::3d) by BN9PR03CA0673.outlook.office365.com
 (2603:10b6:408:10e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:10:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:10:38 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:38 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:37 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 04:10:34 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<michal.simek@amd.com>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<Aravind.Thokala@amd.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>
Subject: [PATCH 1/2] char: xilinx_hwicap: remove the driver
Date: Tue, 1 Dec 2026 15:40:01 +0530
Message-ID: <20261201101002.336643-2-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|DS0PR12MB7769:EE_
X-MS-Office365-Filtering-Correlation-Id: 5df9bc04-e457-4920-12f3-08df4f93595c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|18002099003|14102099009|22082099003|3023799007|56012099006|261028144727099003|261021135927099003|261021121427099003|261026130827099003|261021130227099003|261021133027099003|261026135527099003|261022115727099003|10067099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261021123027099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	GLeT3KeOBmcwaPqKH8pGjLQtH1+bOSiukEW6nUYpK4+3R0H+AaCEAz7q3L4e2h9x5VTzjvXlrDpSY35bsP9JarS28+FGeNyM780bdrGiMtKXamQZ1IFq+Y50BAzchPpmlsgzO290HoEDwZkSZTa4tF5E3HxPH8xCSAADzXfHcKqRYQo2V5/ywt62feSzyyFUgN7eYtV1m5XpxUNnZKTGx7mGkaqzAvBgILw+Rc19pJR7TnBJTpG6V18LWEwvcGMh5W5SyQrMsr0X2CYQ0VSr1vC3f42//X1VHtAkskcysPYGdlgmhssnrAhXCyEyNYZRHcE8AM/IESNZNm1AaFUnGEqXQKQSeGVxar8UEQE8yIyVUQnzk51PdSR3kQgOxXk6ycs4rChhvJYNwY04/6O7dCch0R/0SfB754M2AfXvjt2x1AWpgZg4GY7Kq2TnSPdcRBP9glYfHVmHHM9trILQ6cR4+UcLwHivrqhrbP2qYbcwAUxejAAHZSIO7yinLxamtXVJ10RoC8Dqeyb3Kuku/sx1N+4K5HuxDDBufwX5JLnxkh8KTu9NMcpvMOKUqas1GY2BzsbvKYI0Hnl8B2tSz8FRv03Zs8mRIf0JAlbfA9puFC5TjpxzKA+bUMnvaRDUz7b0LjYoq1s+eCR5lY6MoIuHmyIYH1YEsdloaZbwrTHeXuxP6tD1h12pJwPZEfm8
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(14102099009)(22082099003)(3023799007)(56012099006)(261028144727099003)(261021135927099003)(261021121427099003)(261026130827099003)(261021130227099003)(261021133027099003)(261026135527099003)(261022115727099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022113327099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hDCFl5JGEVrhJxSOpC2s1ge86uvVFOTtfgP2wiy+rpDEE3SXNVROqVHBmTE3ApDj7mpJuLE9qTFnZnHsBVIB2gBzE4C96IpnjzJBt/SWyZ+TbQFDBa1r13+/cvSug5G3UKIwwKji0zAwXtGSIOK55f3aLn+kICr7mpWfegb0/UhR/IllGsm2BpNrLW9bHmw6hBn9pY+dEAiL5WM/IcBVHmn9ROu94ZN1G8XwRtiANbbLrgLKpItvN9hTH6NXsWsJkix+MzdCzES+/U/3kGuXGPIDWNez1EP8uPNivkA7LUUNbaXwjtoHUYEe52rW5upK4lKNHbntehw4WH0oyu2xzgtnEiBkD8f+6w2g9ftK7wGe1K3s4nof+kKs/ZYXiVMtgThj8RjJ2WhQHCj04W+0HoM4j/zmxigct1GGS5Miyb5UDT5JnJKcAk7xKzUgvYFf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:10:38.7435
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5df9bc04-e457-4920-12f3-08df4f93595c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7769

The Xilinx HWICAP driver provides access to the Internal Configuration
Access Port of Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs through the
opb_hwicap and xps_hwicap soft IP cores.

These IP cores rely on Xilinx Platform Studio (XPS) and the ISE Design
Suite, both of which were discontinued by Xilinx years ago. Furthermore,
modern AMD toolchains (Vivado Design Suite and Vitis) provide no support
for the legacy OPB and PLB (Processor Local Bus) architectures used by
these cores. As a result, no new hardware designs can be built using
this IP.

Nothing in the upstream tree carries the "xlnx,opb-hwicap-1.00.b" or
"xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
MICROBLAZE, so it has had no users outside those discontinued designs.

Given the complete obsolescence of the supporting hardware development
tools and the lack of upstream users, remove the dead driver.

Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
 drivers/char/Kconfig                       |  10 -
 drivers/char/Makefile                      |   1 -
 drivers/char/xilinx_hwicap/Makefile        |   8 -
 drivers/char/xilinx_hwicap/buffer_icap.c   | 361 ----------
 drivers/char/xilinx_hwicap/buffer_icap.h   |  54 --
 drivers/char/xilinx_hwicap/fifo_icap.c     | 404 -----------
 drivers/char/xilinx_hwicap/fifo_icap.h     |  59 --
 drivers/char/xilinx_hwicap/xilinx_hwicap.c | 796 ---------------------
 drivers/char/xilinx_hwicap/xilinx_hwicap.h | 224 ------
 9 files changed, 1917 deletions(-)
 delete mode 100644 drivers/char/xilinx_hwicap/Makefile
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.c
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.h

diff --git a/drivers/char/Kconfig b/drivers/char/Kconfig
index 073ac08d08d2..62b0f52e6a29 100644
--- a/drivers/char/Kconfig
+++ b/drivers/char/Kconfig
@@ -199,16 +199,6 @@ config NWFLASH
 
 source "drivers/char/hw_random/Kconfig"
 
-config XILINX_HWICAP
-	tristate "Xilinx HWICAP Support"
-	depends on MICROBLAZE
-	help
-	  This option enables support for Xilinx Internal Configuration
-	  Access Port (ICAP) driver.  The ICAP is used on Xilinx Virtex
-	  FPGA platforms to partially reconfigure the FPGA at runtime.
-
-	  If unsure, say N.
-
 config SONYPI
 	tristate "Sony Vaio Programmable I/O Control Device support"
 	depends on X86_32 && PCI && INPUT && HAS_IOPORT
diff --git a/drivers/char/Makefile b/drivers/char/Makefile
index e388a7cbad84..ce80cd2da278 100644
--- a/drivers/char/Makefile
+++ b/drivers/char/Makefile
@@ -18,7 +18,6 @@ obj-$(CONFIG_APM_EMULATION)	+= apm-emulation.o
 
 obj-$(CONFIG_SONYPI)		+= sonypi.o
 obj-$(CONFIG_HPET)		+= hpet.o
-obj-$(CONFIG_XILINX_HWICAP)	+= xilinx_hwicap/
 obj-$(CONFIG_NVRAM)		+= nvram.o
 obj-$(CONFIG_TOSHIBA)		+= toshiba.o
 obj-$(CONFIG_DS1620)		+= ds1620.o
diff --git a/drivers/char/xilinx_hwicap/Makefile b/drivers/char/xilinx_hwicap/Makefile
deleted file mode 100644
index cc4513889a42..000000000000
--- a/drivers/char/xilinx_hwicap/Makefile
+++ /dev/null
@@ -1,8 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-#
-# Makefile for the Xilinx OPB hwicap driver
-#
-
-obj-$(CONFIG_XILINX_HWICAP) += xilinx_hwicap_m.o 
- 
-xilinx_hwicap_m-y := xilinx_hwicap.o fifo_icap.o buffer_icap.o
diff --git a/drivers/char/xilinx_hwicap/buffer_icap.c b/drivers/char/xilinx_hwicap/buffer_icap.c
deleted file mode 100644
index 35981cae1afa..000000000000
--- a/drivers/char/xilinx_hwicap/buffer_icap.c
+++ /dev/null
@@ -1,361 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2003-2008 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-#include "buffer_icap.h"
-
-/* Indicates how many bytes will fit in a buffer. (1 BRAM) */
-#define XHI_MAX_BUFFER_BYTES        2048
-#define XHI_MAX_BUFFER_INTS         (XHI_MAX_BUFFER_BYTES >> 2)
-
-/* File access and error constants */
-#define XHI_DEVICE_READ_ERROR       -1
-#define XHI_DEVICE_WRITE_ERROR      -2
-#define XHI_BUFFER_OVERFLOW_ERROR   -3
-
-#define XHI_DEVICE_READ             0x1
-#define XHI_DEVICE_WRITE            0x0
-
-/* Constants for checking transfer status */
-#define XHI_CYCLE_DONE              0
-#define XHI_CYCLE_EXECUTING         1
-
-/* buffer_icap register offsets */
-
-/* Size of transfer, read & write */
-#define XHI_SIZE_REG_OFFSET        0x800L
-/* offset into bram, read & write */
-#define XHI_BRAM_OFFSET_REG_OFFSET 0x804L
-/* Read not Configure, direction of transfer.  Write only */
-#define XHI_RNC_REG_OFFSET         0x808L
-/* Indicates transfer complete. Read only */
-#define XHI_STATUS_REG_OFFSET      0x80CL
-
-/* Constants for setting the RNC register */
-#define XHI_CONFIGURE              0x0UL
-#define XHI_READBACK               0x1UL
-
-/* Constants for the Done register */
-#define XHI_NOT_FINISHED           0x0UL
-#define XHI_FINISHED               0x1UL
-
-#define XHI_BUFFER_START 0
-
-/**
- * buffer_icap_get_status - Get the contents of the status register.
- * @drvdata: a pointer to the drvdata.
- *
- * The status register contains the ICAP status and the done bit.
- *
- * D8 - cfgerr
- * D7 - dalign
- * D6 - rip
- * D5 - in_abort_l
- * D4 - Always 1
- * D3 - Always 1
- * D2 - Always 1
- * D1 - Always 1
- * D0 - Done bit
- **/
-u32 buffer_icap_get_status(struct hwicap_drvdata *drvdata)
-{
-	return in_be32(drvdata->base_address + XHI_STATUS_REG_OFFSET);
-}
-
-/**
- * buffer_icap_get_bram - Reads data from the storage buffer bram.
- * @base_address: contains the base address of the component.
- * @offset: The word offset from which the data should be read.
- *
- * A bram is used as a configuration memory cache.  One frame of data can
- * be stored in this "storage buffer".
- **/
-static inline u32 buffer_icap_get_bram(void __iomem *base_address,
-		u32 offset)
-{
-	return in_be32(base_address + (offset << 2));
-}
-
-/**
- * buffer_icap_busy - Return true if the icap device is busy
- * @base_address: is the base address of the device
- *
- * The queries the low order bit of the status register, which
- * indicates whether the current configuration or readback operation
- * has completed.
- **/
-static inline bool buffer_icap_busy(void __iomem *base_address)
-{
-	u32 status = in_be32(base_address + XHI_STATUS_REG_OFFSET);
-	return (status & 1) == XHI_NOT_FINISHED;
-}
-
-/**
- * buffer_icap_set_size - Set the size register.
- * @base_address: is the base address of the device
- * @data: The size in bytes.
- *
- * The size register holds the number of 8 bit bytes to transfer between
- * bram and the icap (or icap to bram).
- **/
-static inline void buffer_icap_set_size(void __iomem *base_address,
-		u32 data)
-{
-	out_be32(base_address + XHI_SIZE_REG_OFFSET, data);
-}
-
-/**
- * buffer_icap_set_offset - Set the bram offset register.
- * @base_address: contains the base address of the device.
- * @data: is the value to be written to the data register.
- *
- * The bram offset register holds the starting bram address to transfer
- * data from during configuration or write data to during readback.
- **/
-static inline void buffer_icap_set_offset(void __iomem *base_address,
-		u32 data)
-{
-	out_be32(base_address + XHI_BRAM_OFFSET_REG_OFFSET, data);
-}
-
-/**
- * buffer_icap_set_rnc - Set the RNC (Readback not Configure) register.
- * @base_address: contains the base address of the device.
- * @data: is the value to be written to the data register.
- *
- * The RNC register determines the direction of the data transfer.  It
- * controls whether a configuration or readback take place.  Writing to
- * this register initiates the transfer.  A value of 1 initiates a
- * readback while writing a value of 0 initiates a configuration.
- **/
-static inline void buffer_icap_set_rnc(void __iomem *base_address,
-		u32 data)
-{
-	out_be32(base_address + XHI_RNC_REG_OFFSET, data);
-}
-
-/**
- * buffer_icap_set_bram - Write data to the storage buffer bram.
- * @base_address: contains the base address of the component.
- * @offset: The word offset at which the data should be written.
- * @data: The value to be written to the bram offset.
- *
- * A bram is used as a configuration memory cache.  One frame of data can
- * be stored in this "storage buffer".
- **/
-static inline void buffer_icap_set_bram(void __iomem *base_address,
-		u32 offset, u32 data)
-{
-	out_be32(base_address + (offset << 2), data);
-}
-
-/**
- * buffer_icap_device_read - Transfer bytes from ICAP to the storage buffer.
- * @drvdata: a pointer to the drvdata.
- * @offset: The storage buffer start address.
- * @count: The number of words (32 bit) to read from the
- *           device (ICAP).
- **/
-static int buffer_icap_device_read(struct hwicap_drvdata *drvdata,
-		u32 offset, u32 count)
-{
-
-	s32 retries = 0;
-	void __iomem *base_address = drvdata->base_address;
-
-	if (buffer_icap_busy(base_address))
-		return -EBUSY;
-
-	if ((offset + count) > XHI_MAX_BUFFER_INTS)
-		return -EINVAL;
-
-	/* setSize count*4 to get bytes. */
-	buffer_icap_set_size(base_address, (count << 2));
-	buffer_icap_set_offset(base_address, offset);
-	buffer_icap_set_rnc(base_address, XHI_READBACK);
-
-	while (buffer_icap_busy(base_address)) {
-		retries++;
-		if (retries > XHI_MAX_RETRIES)
-			return -EBUSY;
-	}
-	return 0;
-
-};
-
-/**
- * buffer_icap_device_write - Transfer bytes from ICAP to the storage buffer.
- * @drvdata: a pointer to the drvdata.
- * @offset: The storage buffer start address.
- * @count: The number of words (32 bit) to read from the
- *           device (ICAP).
- **/
-static int buffer_icap_device_write(struct hwicap_drvdata *drvdata,
-		u32 offset, u32 count)
-{
-
-	s32 retries = 0;
-	void __iomem *base_address = drvdata->base_address;
-
-	if (buffer_icap_busy(base_address))
-		return -EBUSY;
-
-	if ((offset + count) > XHI_MAX_BUFFER_INTS)
-		return -EINVAL;
-
-	/* setSize count*4 to get bytes. */
-	buffer_icap_set_size(base_address, count << 2);
-	buffer_icap_set_offset(base_address, offset);
-	buffer_icap_set_rnc(base_address, XHI_CONFIGURE);
-
-	while (buffer_icap_busy(base_address)) {
-		retries++;
-		if (retries > XHI_MAX_RETRIES)
-			return -EBUSY;
-	}
-	return 0;
-
-};
-
-/**
- * buffer_icap_reset - Reset the logic of the icap device.
- * @drvdata: a pointer to the drvdata.
- *
- * Writing to the status register resets the ICAP logic in an internal
- * version of the core.  For the version of the core published in EDK,
- * this is a noop.
- **/
-void buffer_icap_reset(struct hwicap_drvdata *drvdata)
-{
-    out_be32(drvdata->base_address + XHI_STATUS_REG_OFFSET, 0xFEFE);
-}
-
-/**
- * buffer_icap_set_configuration - Load a partial bitstream from system memory.
- * @drvdata: a pointer to the drvdata.
- * @data: Kernel address of the partial bitstream.
- * @size: the size of the partial bitstream in 32 bit words.
- **/
-int buffer_icap_set_configuration(struct hwicap_drvdata *drvdata, u32 *data,
-			     u32 size)
-{
-	int status;
-	s32 buffer_count = 0;
-	bool dirty = false;
-	u32 i;
-	void __iomem *base_address = drvdata->base_address;
-
-	/* Loop through all the data */
-	for (i = 0, buffer_count = 0; i < size; i++) {
-
-		/* Copy data to bram */
-		buffer_icap_set_bram(base_address, buffer_count, data[i]);
-		dirty = true;
-
-		if (buffer_count < XHI_MAX_BUFFER_INTS - 1) {
-			buffer_count++;
-			continue;
-		}
-
-		/* Write data to ICAP */
-		status = buffer_icap_device_write(
-				drvdata,
-				XHI_BUFFER_START,
-				XHI_MAX_BUFFER_INTS);
-		if (status != 0) {
-			/* abort. */
-			buffer_icap_reset(drvdata);
-			return status;
-		}
-
-		buffer_count = 0;
-		dirty = false;
-	}
-
-	/* Write unwritten data to ICAP */
-	if (dirty) {
-		/* Write data to ICAP */
-		status = buffer_icap_device_write(drvdata, XHI_BUFFER_START,
-					     buffer_count);
-		if (status != 0) {
-			/* abort. */
-			buffer_icap_reset(drvdata);
-		}
-		return status;
-	}
-
-	return 0;
-};
-
-/**
- * buffer_icap_get_configuration - Read configuration data from the device.
- * @drvdata: a pointer to the drvdata.
- * @data: Address of the data representing the partial bitstream
- * @size: the size of the partial bitstream in 32 bit words.
- **/
-int buffer_icap_get_configuration(struct hwicap_drvdata *drvdata, u32 *data,
-			     u32 size)
-{
-	int status;
-	s32 buffer_count = 0;
-	u32 i;
-	void __iomem *base_address = drvdata->base_address;
-
-	/* Loop through all the data */
-	for (i = 0, buffer_count = XHI_MAX_BUFFER_INTS; i < size; i++) {
-		if (buffer_count == XHI_MAX_BUFFER_INTS) {
-			u32 words_remaining = size - i;
-			u32 words_to_read =
-				words_remaining <
-				XHI_MAX_BUFFER_INTS ? words_remaining :
-				XHI_MAX_BUFFER_INTS;
-
-			/* Read data from ICAP */
-			status = buffer_icap_device_read(
-					drvdata,
-					XHI_BUFFER_START,
-					words_to_read);
-			if (status != 0) {
-				/* abort. */
-				buffer_icap_reset(drvdata);
-				return status;
-			}
-
-			buffer_count = 0;
-		}
-
-		/* Copy data from bram */
-		data[i] = buffer_icap_get_bram(base_address, buffer_count);
-		buffer_count++;
-	}
-
-	return 0;
-};
diff --git a/drivers/char/xilinx_hwicap/buffer_icap.h b/drivers/char/xilinx_hwicap/buffer_icap.h
deleted file mode 100644
index d4f419ee87ab..000000000000
--- a/drivers/char/xilinx_hwicap/buffer_icap.h
+++ /dev/null
@@ -1,54 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2003-2008 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-#ifndef XILINX_BUFFER_ICAP_H_	/* prevent circular inclusions */
-#define XILINX_BUFFER_ICAP_H_	/* by using protection macros */
-
-#include <linux/types.h>
-#include <linux/cdev.h>
-#include <linux/platform_device.h>
-
-#include <asm/io.h>
-#include "xilinx_hwicap.h"
-
-/* Loads a partial bitstream from system memory. */
-int buffer_icap_set_configuration(struct hwicap_drvdata *drvdata, u32 *data,
-			     u32 Size);
-
-/* Loads a partial bitstream from system memory. */
-int buffer_icap_get_configuration(struct hwicap_drvdata *drvdata, u32 *data,
-			     u32 Size);
-
-u32 buffer_icap_get_status(struct hwicap_drvdata *drvdata);
-void buffer_icap_reset(struct hwicap_drvdata *drvdata);
-
-#endif
diff --git a/drivers/char/xilinx_hwicap/fifo_icap.c b/drivers/char/xilinx_hwicap/fifo_icap.c
deleted file mode 100644
index 7bd786fa1be8..000000000000
--- a/drivers/char/xilinx_hwicap/fifo_icap.c
+++ /dev/null
@@ -1,404 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2007-2008 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-#include "fifo_icap.h"
-
-/* Register offsets for the XHwIcap device. */
-#define XHI_GIER_OFFSET	0x1C  /* Device Global Interrupt Enable Reg */
-#define XHI_IPISR_OFFSET 0x20  /* Interrupt Status Register */
-#define XHI_IPIER_OFFSET 0x28  /* Interrupt Enable Register */
-#define XHI_WF_OFFSET 0x100 /* Write FIFO */
-#define XHI_RF_OFFSET 0x104 /* Read FIFO */
-#define XHI_SZ_OFFSET 0x108 /* Size Register */
-#define XHI_CR_OFFSET 0x10C /* Control Register */
-#define XHI_SR_OFFSET 0x110 /* Status Register */
-#define XHI_WFV_OFFSET 0x114 /* Write FIFO Vacancy Register */
-#define XHI_RFO_OFFSET 0x118 /* Read FIFO Occupancy Register */
-
-/* Device Global Interrupt Enable Register (GIER) bit definitions */
-
-#define XHI_GIER_GIE_MASK 0x80000000 /* Global Interrupt enable Mask */
-
-/*
- * HwIcap Device Interrupt Status/Enable Registers
- *
- * Interrupt Status Register (IPISR) : This register holds the
- * interrupt status flags for the device. These bits are toggle on
- * write.
- *
- * Interrupt Enable Register (IPIER) : This register is used to enable
- * interrupt sources for the device.
- * Writing a '1' to a bit enables the corresponding interrupt.
- * Writing a '0' to a bit disables the corresponding interrupt.
- *
- * IPISR/IPIER registers have the same bit definitions and are only defined
- * once.
- */
-#define XHI_IPIXR_RFULL_MASK 0x00000008 /* Read FIFO Full */
-#define XHI_IPIXR_WEMPTY_MASK 0x00000004 /* Write FIFO Empty */
-#define XHI_IPIXR_RDP_MASK 0x00000002 /* Read FIFO half full */
-#define XHI_IPIXR_WRP_MASK 0x00000001 /* Write FIFO half full */
-#define XHI_IPIXR_ALL_MASK 0x0000000F /* Mask of all interrupts */
-
-/* Control Register (CR) */
-#define XHI_CR_SW_RESET_MASK 0x00000008 /* SW Reset Mask */
-#define XHI_CR_FIFO_CLR_MASK 0x00000004 /* FIFO Clear Mask */
-#define XHI_CR_READ_MASK 0x00000002 /* Read from ICAP to FIFO */
-#define XHI_CR_WRITE_MASK 0x00000001 /* Write from FIFO to ICAP */
-
-
-#define XHI_WFO_MAX_VACANCY 1024 /* Max Write FIFO Vacancy, in words */
-#define XHI_RFO_MAX_OCCUPANCY 256 /* Max Read FIFO Occupancy, in words */
-/* The maximum amount we can request from fifo_icap_get_configuration
-   at once, in bytes. */
-#define XHI_MAX_READ_TRANSACTION_WORDS 0xFFF
-
-
-/**
- * fifo_icap_fifo_write - Write data to the write FIFO.
- * @drvdata: a pointer to the drvdata.
- * @data: the 32-bit value to be written to the FIFO.
- *
- * This function will silently fail if the fifo is full.
- **/
-static inline void fifo_icap_fifo_write(struct hwicap_drvdata *drvdata,
-		u32 data)
-{
-	dev_dbg(drvdata->dev, "fifo_write: %x\n", data);
-	out_be32(drvdata->base_address + XHI_WF_OFFSET, data);
-}
-
-/**
- * fifo_icap_fifo_read - Read data from the Read FIFO.
- * @drvdata: a pointer to the drvdata.
- *
- * This function will silently fail if the fifo is empty.
- *
- * Returns: 32-bit data from the Read FIFO
- **/
-static inline u32 fifo_icap_fifo_read(struct hwicap_drvdata *drvdata)
-{
-	u32 data = in_be32(drvdata->base_address + XHI_RF_OFFSET);
-	dev_dbg(drvdata->dev, "fifo_read: %x\n", data);
-	return data;
-}
-
-/**
- * fifo_icap_set_read_size - Set the size register.
- * @drvdata: a pointer to the drvdata.
- * @data: the size of the following read transaction, in words.
- **/
-static inline void fifo_icap_set_read_size(struct hwicap_drvdata *drvdata,
-		u32 data)
-{
-	out_be32(drvdata->base_address + XHI_SZ_OFFSET, data);
-}
-
-/**
- * fifo_icap_start_config - Initiate a configuration (write) to the device.
- * @drvdata: a pointer to the drvdata.
- **/
-static inline void fifo_icap_start_config(struct hwicap_drvdata *drvdata)
-{
-	out_be32(drvdata->base_address + XHI_CR_OFFSET, XHI_CR_WRITE_MASK);
-	dev_dbg(drvdata->dev, "configuration started\n");
-}
-
-/**
- * fifo_icap_start_readback - Initiate a readback from the device.
- * @drvdata: a pointer to the drvdata.
- **/
-static inline void fifo_icap_start_readback(struct hwicap_drvdata *drvdata)
-{
-	out_be32(drvdata->base_address + XHI_CR_OFFSET, XHI_CR_READ_MASK);
-	dev_dbg(drvdata->dev, "readback started\n");
-}
-
-/**
- * fifo_icap_get_status - Get the contents of the status register.
- * @drvdata: a pointer to the drvdata.
- *
- * The status register contains the ICAP status and the done bit.
- *
- * D8 - cfgerr
- * D7 - dalign
- * D6 - rip
- * D5 - in_abort_l
- * D4 - Always 1
- * D3 - Always 1
- * D2 - Always 1
- * D1 - Always 1
- * D0 - Done bit
- *
- * Returns: the 32-bit ICAP status register
- **/
-u32 fifo_icap_get_status(struct hwicap_drvdata *drvdata)
-{
-	u32 status = in_be32(drvdata->base_address + XHI_SR_OFFSET);
-	dev_dbg(drvdata->dev, "Getting status = %x\n", status);
-	return status;
-}
-
-/**
- * fifo_icap_busy - Check the ICAP busy status.
- * @drvdata: a pointer to the drvdata.
- *
- * Returns: %true if the ICAP is still processing a transaction,
- *	otherwise %false
- **/
-static inline u32 fifo_icap_busy(struct hwicap_drvdata *drvdata)
-{
-	u32 status = in_be32(drvdata->base_address + XHI_SR_OFFSET);
-	return (status & XHI_SR_DONE_MASK) ? 0 : 1;
-}
-
-/**
- * fifo_icap_write_fifo_vacancy - Query the write fifo available space.
- * @drvdata: a pointer to the drvdata.
- *
- * Returns: the number of words that can be safely pushed into the write fifo.
- **/
-static inline u32 fifo_icap_write_fifo_vacancy(
-		struct hwicap_drvdata *drvdata)
-{
-	return in_be32(drvdata->base_address + XHI_WFV_OFFSET);
-}
-
-/**
- * fifo_icap_read_fifo_occupancy - Query the read fifo available data.
- * @drvdata: a pointer to the drvdata.
- *
- * Returns: the number of words that can be safely read from the read fifo.
- **/
-static inline u32 fifo_icap_read_fifo_occupancy(
-		struct hwicap_drvdata *drvdata)
-{
-	return in_be32(drvdata->base_address + XHI_RFO_OFFSET);
-}
-
-/**
- * fifo_icap_set_configuration - Send configuration data to the ICAP.
- * @drvdata: a pointer to the drvdata.
- * @frame_buffer: a pointer to the data to be written to the
- *		ICAP device.
- * @num_words: the number of words (32 bit) to write to the ICAP
- *		device.
- *
- * This function writes the given user data to the Write FIFO in
- * polled mode and starts the transfer of the data to
- * the ICAP device.
- *
- * Returns: %0 on success or %-errno on failure.
- **/
-int fifo_icap_set_configuration(struct hwicap_drvdata *drvdata,
-		u32 *frame_buffer, u32 num_words)
-{
-
-	u32 write_fifo_vacancy = 0;
-	u32 retries = 0;
-	u32 remaining_words;
-
-	dev_dbg(drvdata->dev, "fifo_set_configuration\n");
-
-	/*
-	 * Check if the ICAP device is Busy with the last Read/Write
-	 */
-	if (fifo_icap_busy(drvdata))
-		return -EBUSY;
-
-	/*
-	 * Set up the buffer pointer and the words to be transferred.
-	 */
-	remaining_words = num_words;
-
-	while (remaining_words > 0) {
-		/*
-		 * Wait until we have some data in the fifo.
-		 */
-		while (write_fifo_vacancy == 0) {
-			write_fifo_vacancy =
-				fifo_icap_write_fifo_vacancy(drvdata);
-			retries++;
-			if (retries > XHI_MAX_RETRIES)
-				return -EIO;
-		}
-
-		/*
-		 * Write data into the Write FIFO.
-		 */
-		while ((write_fifo_vacancy != 0) &&
-				(remaining_words > 0)) {
-			fifo_icap_fifo_write(drvdata, *frame_buffer);
-
-			remaining_words--;
-			write_fifo_vacancy--;
-			frame_buffer++;
-		}
-		/* Start pushing whatever is in the FIFO into the ICAP. */
-		fifo_icap_start_config(drvdata);
-	}
-
-	/* Wait until the write has finished. */
-	while (fifo_icap_busy(drvdata)) {
-		retries++;
-		if (retries > XHI_MAX_RETRIES)
-			break;
-	}
-
-	dev_dbg(drvdata->dev, "done fifo_set_configuration\n");
-
-	/*
-	 * If the requested number of words have not been read from
-	 * the device then indicate failure.
-	 */
-	if (remaining_words != 0)
-		return -EIO;
-
-	return 0;
-}
-
-/**
- * fifo_icap_get_configuration - Read configuration data from the device.
- * @drvdata: a pointer to the drvdata.
- * @frame_buffer: Address of the data representing the partial bitstream
- * @num_words: the size of the partial bitstream in 32 bit words.
- *
- * This function reads the specified number of words from the ICAP device in
- * the polled mode.
- *
- * Returns: %0 on success or %-errno on failure.
- */
-int fifo_icap_get_configuration(struct hwicap_drvdata *drvdata,
-		u32 *frame_buffer, u32 num_words)
-{
-
-	u32 read_fifo_occupancy = 0;
-	u32 retries = 0;
-	u32 *data = frame_buffer;
-	u32 remaining_words;
-	u32 words_to_read;
-
-	dev_dbg(drvdata->dev, "fifo_get_configuration\n");
-
-	/*
-	 * Check if the ICAP device is Busy with the last Write/Read
-	 */
-	if (fifo_icap_busy(drvdata))
-		return -EBUSY;
-
-	remaining_words = num_words;
-
-	while (remaining_words > 0) {
-		words_to_read = remaining_words;
-		/* The hardware has a limit on the number of words
-		   that can be read at one time.  */
-		if (words_to_read > XHI_MAX_READ_TRANSACTION_WORDS)
-			words_to_read = XHI_MAX_READ_TRANSACTION_WORDS;
-
-		remaining_words -= words_to_read;
-
-		fifo_icap_set_read_size(drvdata, words_to_read);
-		fifo_icap_start_readback(drvdata);
-
-		while (words_to_read > 0) {
-			/* Wait until we have some data in the fifo. */
-			while (read_fifo_occupancy == 0) {
-				read_fifo_occupancy =
-					fifo_icap_read_fifo_occupancy(drvdata);
-				retries++;
-				if (retries > XHI_MAX_RETRIES)
-					return -EIO;
-			}
-
-			if (read_fifo_occupancy > words_to_read)
-				read_fifo_occupancy = words_to_read;
-
-			words_to_read -= read_fifo_occupancy;
-
-			/* Read the data from the Read FIFO. */
-			while (read_fifo_occupancy != 0) {
-				*data++ = fifo_icap_fifo_read(drvdata);
-				read_fifo_occupancy--;
-			}
-		}
-	}
-
-	dev_dbg(drvdata->dev, "done fifo_get_configuration\n");
-
-	return 0;
-}
-
-/**
- * fifo_icap_reset - Reset the logic of the icap device.
- * @drvdata: a pointer to the drvdata.
- *
- * This function forces the software reset of the complete HWICAP device.
- * All the registers will return to the default value and the FIFO is also
- * flushed as a part of this software reset.
- */
-void fifo_icap_reset(struct hwicap_drvdata *drvdata)
-{
-	u32 reg_data;
-	/*
-	 * Reset the device by setting/clearing the RESET bit in the
-	 * Control Register.
-	 */
-	reg_data = in_be32(drvdata->base_address + XHI_CR_OFFSET);
-
-	out_be32(drvdata->base_address + XHI_CR_OFFSET,
-				reg_data | XHI_CR_SW_RESET_MASK);
-
-	out_be32(drvdata->base_address + XHI_CR_OFFSET,
-				reg_data & (~XHI_CR_SW_RESET_MASK));
-
-}
-
-/**
- * fifo_icap_flush_fifo - This function flushes the FIFOs in the device.
- * @drvdata: a pointer to the drvdata.
- */
-void fifo_icap_flush_fifo(struct hwicap_drvdata *drvdata)
-{
-	u32 reg_data;
-	/*
-	 * Flush the FIFO by setting/clearing the FIFO Clear bit in the
-	 * Control Register.
-	 */
-	reg_data = in_be32(drvdata->base_address + XHI_CR_OFFSET);
-
-	out_be32(drvdata->base_address + XHI_CR_OFFSET,
-				reg_data | XHI_CR_FIFO_CLR_MASK);
-
-	out_be32(drvdata->base_address + XHI_CR_OFFSET,
-				reg_data & (~XHI_CR_FIFO_CLR_MASK));
-}
-
diff --git a/drivers/char/xilinx_hwicap/fifo_icap.h b/drivers/char/xilinx_hwicap/fifo_icap.h
deleted file mode 100644
index 4c9dd9a3b62a..000000000000
--- a/drivers/char/xilinx_hwicap/fifo_icap.h
+++ /dev/null
@@ -1,59 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2007-2008 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-#ifndef XILINX_FIFO_ICAP_H_	/* prevent circular inclusions */
-#define XILINX_FIFO_ICAP_H_	/* by using protection macros */
-
-#include <linux/types.h>
-#include <linux/cdev.h>
-#include <linux/platform_device.h>
-
-#include <asm/io.h>
-#include "xilinx_hwicap.h"
-
-/* Reads integers from the device into the storage buffer. */
-int fifo_icap_get_configuration(
-		struct hwicap_drvdata *drvdata,
-		u32 *FrameBuffer,
-		u32 NumWords);
-
-/* Writes integers to the device from the storage buffer. */
-int fifo_icap_set_configuration(
-		struct hwicap_drvdata *drvdata,
-		u32 *FrameBuffer,
-		u32 NumWords);
-
-u32 fifo_icap_get_status(struct hwicap_drvdata *drvdata);
-void fifo_icap_reset(struct hwicap_drvdata *drvdata);
-void fifo_icap_flush_fifo(struct hwicap_drvdata *drvdata);
-
-#endif
diff --git a/drivers/char/xilinx_hwicap/xilinx_hwicap.c b/drivers/char/xilinx_hwicap/xilinx_hwicap.c
deleted file mode 100644
index 36b309c17838..000000000000
--- a/drivers/char/xilinx_hwicap/xilinx_hwicap.c
+++ /dev/null
@@ -1,796 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2002 Xilinx Inc., Systems Engineering Group
- *     (c) Copyright 2004 Xilinx Inc., Systems Engineering Group
- *     (c) Copyright 2007-2008 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-/*
- * This is the code behind /dev/icap* -- it allows a user-space
- * application to use the Xilinx ICAP subsystem.
- *
- * The following operations are possible:
- *
- * open         open the port and initialize for access.
- * release      release port
- * write        Write a bitstream to the configuration processor.
- * read         Read a data stream from the configuration processor.
- *
- * After being opened, the port is initialized and accessed to avoid a
- * corrupted first read which may occur with some hardware.  The port
- * is left in a desynched state, requiring that a synch sequence be
- * transmitted before any valid configuration data.  A user will have
- * exclusive access to the device while it remains open, and the state
- * of the ICAP cannot be guaranteed after the device is closed.  Note
- * that a complete reset of the core and the state of the ICAP cannot
- * be performed on many versions of the cores, hence users of this
- * device should avoid making inconsistent accesses to the device.  In
- * particular, accessing the read interface, without first generating
- * a write containing a readback packet can leave the ICAP in an
- * inaccessible state.
- *
- * Note that in order to use the read interface, it is first necessary
- * to write a request packet to the write interface.  i.e., it is not
- * possible to simply readback the bitstream (or any configuration
- * bits) from a device without specifically requesting them first.
- * The code to craft such packets is intended to be part of the
- * user-space application code that uses this device.  The simplest
- * way to use this interface is simply:
- *
- * cp foo.bit /dev/icap0
- *
- * Note that unless foo.bit is an appropriately constructed partial
- * bitstream, this has a high likelihood of overwriting the design
- * currently programmed in the FPGA.
- */
-
-#include <linux/module.h>
-#include <linux/kernel.h>
-#include <linux/types.h>
-#include <linux/ioport.h>
-#include <linux/interrupt.h>
-#include <linux/fcntl.h>
-#include <linux/init.h>
-#include <linux/poll.h>
-#include <linux/proc_fs.h>
-#include <linux/mutex.h>
-#include <linux/sysctl.h>
-#include <linux/fs.h>
-#include <linux/cdev.h>
-#include <linux/of.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
-#include <linux/slab.h>
-#include <linux/io.h>
-#include <linux/uaccess.h>
-
-#include "xilinx_hwicap.h"
-#include "buffer_icap.h"
-#include "fifo_icap.h"
-
-#define DRIVER_NAME "icap"
-
-#define HWICAP_REGS   (0x10000)
-
-#define XHWICAP_MAJOR 259
-#define XHWICAP_MINOR 0
-#define HWICAP_DEVICES 1
-
-/* An array, which is set to true when the device is registered. */
-static DEFINE_MUTEX(hwicap_mutex);
-static bool probed_devices[HWICAP_DEVICES];
-static struct mutex icap_sem;
-
-static const struct class icap_class = {
-	.name = "xilinx_config",
-};
-
-#define UNIMPLEMENTED 0xFFFF
-
-static const struct config_registers v2_config_registers = {
-	.CRC = 0,
-	.FAR = 1,
-	.FDRI = 2,
-	.FDRO = 3,
-	.CMD = 4,
-	.CTL = 5,
-	.MASK = 6,
-	.STAT = 7,
-	.LOUT = 8,
-	.COR = 9,
-	.MFWR = 10,
-	.FLR = 11,
-	.KEY = 12,
-	.CBC = 13,
-	.IDCODE = 14,
-	.AXSS = UNIMPLEMENTED,
-	.C0R_1 = UNIMPLEMENTED,
-	.CSOB = UNIMPLEMENTED,
-	.WBSTAR = UNIMPLEMENTED,
-	.TIMER = UNIMPLEMENTED,
-	.BOOTSTS = UNIMPLEMENTED,
-	.CTL_1 = UNIMPLEMENTED,
-};
-
-static const struct config_registers v4_config_registers = {
-	.CRC = 0,
-	.FAR = 1,
-	.FDRI = 2,
-	.FDRO = 3,
-	.CMD = 4,
-	.CTL = 5,
-	.MASK = 6,
-	.STAT = 7,
-	.LOUT = 8,
-	.COR = 9,
-	.MFWR = 10,
-	.FLR = UNIMPLEMENTED,
-	.KEY = UNIMPLEMENTED,
-	.CBC = 11,
-	.IDCODE = 12,
-	.AXSS = 13,
-	.C0R_1 = UNIMPLEMENTED,
-	.CSOB = UNIMPLEMENTED,
-	.WBSTAR = UNIMPLEMENTED,
-	.TIMER = UNIMPLEMENTED,
-	.BOOTSTS = UNIMPLEMENTED,
-	.CTL_1 = UNIMPLEMENTED,
-};
-
-static const struct config_registers v5_config_registers = {
-	.CRC = 0,
-	.FAR = 1,
-	.FDRI = 2,
-	.FDRO = 3,
-	.CMD = 4,
-	.CTL = 5,
-	.MASK = 6,
-	.STAT = 7,
-	.LOUT = 8,
-	.COR = 9,
-	.MFWR = 10,
-	.FLR = UNIMPLEMENTED,
-	.KEY = UNIMPLEMENTED,
-	.CBC = 11,
-	.IDCODE = 12,
-	.AXSS = 13,
-	.C0R_1 = 14,
-	.CSOB = 15,
-	.WBSTAR = 16,
-	.TIMER = 17,
-	.BOOTSTS = 18,
-	.CTL_1 = 19,
-};
-
-static const struct config_registers v6_config_registers = {
-	.CRC = 0,
-	.FAR = 1,
-	.FDRI = 2,
-	.FDRO = 3,
-	.CMD = 4,
-	.CTL = 5,
-	.MASK = 6,
-	.STAT = 7,
-	.LOUT = 8,
-	.COR = 9,
-	.MFWR = 10,
-	.FLR = UNIMPLEMENTED,
-	.KEY = UNIMPLEMENTED,
-	.CBC = 11,
-	.IDCODE = 12,
-	.AXSS = 13,
-	.C0R_1 = 14,
-	.CSOB = 15,
-	.WBSTAR = 16,
-	.TIMER = 17,
-	.BOOTSTS = 22,
-	.CTL_1 = 24,
-};
-
-/**
- * hwicap_command_desync - Send a DESYNC command to the ICAP port.
- * @drvdata: a pointer to the drvdata.
- *
- * Returns: '0' on success and failure value on error
- *
- * This command desynchronizes the ICAP After this command, a
- * bitstream containing a NULL packet, followed by a SYNCH packet is
- * required before the ICAP will recognize commands.
- */
-static int hwicap_command_desync(struct hwicap_drvdata *drvdata)
-{
-	u32 buffer[4];
-	u32 index = 0;
-
-	/*
-	 * Create the data to be written to the ICAP.
-	 */
-	buffer[index++] = hwicap_type_1_write(drvdata->config_regs->CMD) | 1;
-	buffer[index++] = XHI_CMD_DESYNCH;
-	buffer[index++] = XHI_NOOP_PACKET;
-	buffer[index++] = XHI_NOOP_PACKET;
-
-	/*
-	 * Write the data to the FIFO and initiate the transfer of data present
-	 * in the FIFO to the ICAP device.
-	 */
-	return drvdata->config->set_configuration(drvdata,
-			&buffer[0], index);
-}
-
-/**
- * hwicap_get_configuration_register - Query a configuration register.
- * @drvdata: a pointer to the drvdata.
- * @reg: a constant which represents the configuration
- * register value to be returned.
- * Examples: XHI_IDCODE, XHI_FLR.
- * @reg_data: returns the value of the register.
- *
- * Returns: '0' on success and failure value on error
- *
- * Sends a query packet to the ICAP and then receives the response.
- * The icap is left in Synched state.
- */
-static int hwicap_get_configuration_register(struct hwicap_drvdata *drvdata,
-		u32 reg, u32 *reg_data)
-{
-	int status;
-	u32 buffer[6];
-	u32 index = 0;
-
-	/*
-	 * Create the data to be written to the ICAP.
-	 */
-	buffer[index++] = XHI_DUMMY_PACKET;
-	buffer[index++] = XHI_NOOP_PACKET;
-	buffer[index++] = XHI_SYNC_PACKET;
-	buffer[index++] = XHI_NOOP_PACKET;
-	buffer[index++] = XHI_NOOP_PACKET;
-
-	/*
-	 * Write the data to the FIFO and initiate the transfer of data present
-	 * in the FIFO to the ICAP device.
-	 */
-	status = drvdata->config->set_configuration(drvdata,
-						    &buffer[0], index);
-	if (status)
-		return status;
-
-	/* If the syncword was not found, then we need to start over. */
-	status = drvdata->config->get_status(drvdata);
-	if ((status & XHI_SR_DALIGN_MASK) != XHI_SR_DALIGN_MASK)
-		return -EIO;
-
-	index = 0;
-	buffer[index++] = hwicap_type_1_read(reg) | 1;
-	buffer[index++] = XHI_NOOP_PACKET;
-	buffer[index++] = XHI_NOOP_PACKET;
-
-	/*
-	 * Write the data to the FIFO and initiate the transfer of data present
-	 * in the FIFO to the ICAP device.
-	 */
-	status = drvdata->config->set_configuration(drvdata,
-			&buffer[0], index);
-	if (status)
-		return status;
-
-	/*
-	 * Read the configuration register
-	 */
-	status = drvdata->config->get_configuration(drvdata, reg_data, 1);
-	if (status)
-		return status;
-
-	return 0;
-}
-
-static int hwicap_initialize_hwicap(struct hwicap_drvdata *drvdata)
-{
-	int status;
-	u32 idcode;
-
-	dev_dbg(drvdata->dev, "initializing\n");
-
-	/* Abort any current transaction, to make sure we have the
-	 * ICAP in a good state.
-	 */
-	dev_dbg(drvdata->dev, "Reset...\n");
-	drvdata->config->reset(drvdata);
-
-	dev_dbg(drvdata->dev, "Desync...\n");
-	status = hwicap_command_desync(drvdata);
-	if (status)
-		return status;
-
-	/* Attempt to read the IDCODE from ICAP.  This
-	 * may not be returned correctly, due to the design of the
-	 * hardware.
-	 */
-	dev_dbg(drvdata->dev, "Reading IDCODE...\n");
-	status = hwicap_get_configuration_register(
-			drvdata, drvdata->config_regs->IDCODE, &idcode);
-	dev_dbg(drvdata->dev, "IDCODE = %x\n", idcode);
-	if (status)
-		return status;
-
-	dev_dbg(drvdata->dev, "Desync...\n");
-	status = hwicap_command_desync(drvdata);
-	if (status)
-		return status;
-
-	return 0;
-}
-
-static ssize_t
-hwicap_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
-{
-	struct hwicap_drvdata *drvdata = file->private_data;
-	ssize_t bytes_to_read = 0;
-	u32 *kbuf;
-	u32 words;
-	u32 bytes_remaining;
-	int status;
-
-	status = mutex_lock_interruptible(&drvdata->sem);
-	if (status)
-		return status;
-
-	if (drvdata->read_buffer_in_use) {
-		/* If there are leftover bytes in the buffer, just */
-		/* return them and don't try to read more from the */
-		/* ICAP device. */
-		bytes_to_read =
-			(count < drvdata->read_buffer_in_use) ? count :
-			drvdata->read_buffer_in_use;
-
-		/* Return the data currently in the read buffer. */
-		if (copy_to_user(buf, drvdata->read_buffer, bytes_to_read)) {
-			status = -EFAULT;
-			goto error;
-		}
-		drvdata->read_buffer_in_use -= bytes_to_read;
-		memmove(drvdata->read_buffer,
-		       drvdata->read_buffer + bytes_to_read,
-		       4 - bytes_to_read);
-	} else {
-		/* Get new data from the ICAP, and return what was requested. */
-		kbuf = kzalloc(PAGE_SIZE, GFP_KERNEL);
-		if (!kbuf) {
-			status = -ENOMEM;
-			goto error;
-		}
-
-		/* The ICAP device is only able to read complete */
-		/* words.  If a number of bytes that do not correspond */
-		/* to complete words is requested, then we read enough */
-		/* words to get the required number of bytes, and then */
-		/* save the remaining bytes for the next read. */
-
-		/* Determine the number of words to read, rounding up */
-		/* if necessary. */
-		words = ((count + 3) >> 2);
-		bytes_to_read = words << 2;
-
-		if (bytes_to_read > PAGE_SIZE)
-			bytes_to_read = PAGE_SIZE;
-
-		/* Ensure we only read a complete number of words. */
-		bytes_remaining = bytes_to_read & 3;
-		bytes_to_read &= ~3;
-		words = bytes_to_read >> 2;
-
-		status = drvdata->config->get_configuration(drvdata,
-				kbuf, words);
-
-		/* If we didn't read correctly, then bail out. */
-		if (status) {
-			kfree(kbuf);
-			goto error;
-		}
-
-		/* If we fail to return the data to the user, then bail out. */
-		if (copy_to_user(buf, kbuf, bytes_to_read)) {
-			kfree(kbuf);
-			status = -EFAULT;
-			goto error;
-		}
-		memcpy(drvdata->read_buffer,
-		       kbuf,
-		       bytes_remaining);
-		drvdata->read_buffer_in_use = bytes_remaining;
-		kfree(kbuf);
-	}
-	status = bytes_to_read;
- error:
-	mutex_unlock(&drvdata->sem);
-	return status;
-}
-
-static ssize_t
-hwicap_write(struct file *file, const char __user *buf,
-		size_t count, loff_t *ppos)
-{
-	struct hwicap_drvdata *drvdata = file->private_data;
-	ssize_t written = 0;
-	ssize_t left = count;
-	u32 *kbuf;
-	ssize_t len;
-	ssize_t status;
-
-	status = mutex_lock_interruptible(&drvdata->sem);
-	if (status)
-		return status;
-
-	left += drvdata->write_buffer_in_use;
-
-	/* Only write multiples of 4 bytes. */
-	if (left < 4) {
-		status = 0;
-		goto error;
-	}
-
-	kbuf = kmalloc(PAGE_SIZE, GFP_KERNEL);
-	if (!kbuf) {
-		status = -ENOMEM;
-		goto error;
-	}
-
-	while (left > 3) {
-		/* only write multiples of 4 bytes, so there might */
-		/* be as many as 3 bytes left (at the end). */
-		len = left;
-
-		if (len > PAGE_SIZE)
-			len = PAGE_SIZE;
-		len &= ~3;
-
-		if (drvdata->write_buffer_in_use) {
-			memcpy(kbuf, drvdata->write_buffer,
-					drvdata->write_buffer_in_use);
-			if (copy_from_user(
-			    (((char *)kbuf) + drvdata->write_buffer_in_use),
-			    buf + written,
-			    len - (drvdata->write_buffer_in_use))) {
-				kfree(kbuf);
-				status = -EFAULT;
-				goto error;
-			}
-		} else {
-			if (copy_from_user(kbuf, buf + written, len)) {
-				kfree(kbuf);
-				status = -EFAULT;
-				goto error;
-			}
-		}
-
-		status = drvdata->config->set_configuration(drvdata,
-				kbuf, len >> 2);
-
-		if (status) {
-			kfree(kbuf);
-			status = -EFAULT;
-			goto error;
-		}
-		if (drvdata->write_buffer_in_use) {
-			len -= drvdata->write_buffer_in_use;
-			left -= drvdata->write_buffer_in_use;
-			drvdata->write_buffer_in_use = 0;
-		}
-		written += len;
-		left -= len;
-	}
-	if ((left > 0) && (left < 4)) {
-		if (!copy_from_user(drvdata->write_buffer,
-						buf + written, left)) {
-			drvdata->write_buffer_in_use = left;
-			written += left;
-			left = 0;
-		}
-	}
-
-	kfree(kbuf);
-	status = written;
- error:
-	mutex_unlock(&drvdata->sem);
-	return status;
-}
-
-static int hwicap_open(struct inode *inode, struct file *file)
-{
-	struct hwicap_drvdata *drvdata;
-	int status;
-
-	mutex_lock(&hwicap_mutex);
-	drvdata = container_of(inode->i_cdev, struct hwicap_drvdata, cdev);
-
-	status = mutex_lock_interruptible(&drvdata->sem);
-	if (status)
-		goto out;
-
-	if (drvdata->is_open) {
-		status = -EBUSY;
-		goto error;
-	}
-
-	status = hwicap_initialize_hwicap(drvdata);
-	if (status) {
-		dev_err(drvdata->dev, "Failed to open file");
-		goto error;
-	}
-
-	file->private_data = drvdata;
-	drvdata->write_buffer_in_use = 0;
-	drvdata->read_buffer_in_use = 0;
-	drvdata->is_open = 1;
-
- error:
-	mutex_unlock(&drvdata->sem);
- out:
-	mutex_unlock(&hwicap_mutex);
-	return status;
-}
-
-static int hwicap_release(struct inode *inode, struct file *file)
-{
-	struct hwicap_drvdata *drvdata = file->private_data;
-	int i;
-	int status = 0;
-
-	mutex_lock(&drvdata->sem);
-
-	if (drvdata->write_buffer_in_use) {
-		/* Flush write buffer. */
-		for (i = drvdata->write_buffer_in_use; i < 4; i++)
-			drvdata->write_buffer[i] = 0;
-
-		status = drvdata->config->set_configuration(drvdata,
-				(u32 *) drvdata->write_buffer, 1);
-		if (status)
-			goto error;
-	}
-
-	status = hwicap_command_desync(drvdata);
-	if (status)
-		goto error;
-
- error:
-	drvdata->is_open = 0;
-	mutex_unlock(&drvdata->sem);
-	return status;
-}
-
-static const struct file_operations hwicap_fops = {
-	.owner = THIS_MODULE,
-	.write = hwicap_write,
-	.read = hwicap_read,
-	.open = hwicap_open,
-	.release = hwicap_release,
-	.llseek = noop_llseek,
-};
-
-static int hwicap_setup(struct platform_device *pdev, int id,
-		const struct hwicap_driver_config *config,
-		const struct config_registers *config_regs)
-{
-	dev_t devt;
-	struct hwicap_drvdata *drvdata = NULL;
-	struct device *dev = &pdev->dev;
-	int retval;
-
-	dev_info(dev, "Xilinx icap port driver\n");
-
-	mutex_lock(&icap_sem);
-
-	if (id < 0) {
-		for (id = 0; id < HWICAP_DEVICES; id++)
-			if (!probed_devices[id])
-				break;
-	}
-	if (id < 0 || id >= HWICAP_DEVICES) {
-		mutex_unlock(&icap_sem);
-		dev_err(dev, "%s%i too large\n", DRIVER_NAME, id);
-		return -EINVAL;
-	}
-	if (probed_devices[id]) {
-		mutex_unlock(&icap_sem);
-		dev_err(dev, "cannot assign to %s%i; it is already in use\n",
-			DRIVER_NAME, id);
-		return -EBUSY;
-	}
-
-	probed_devices[id] = 1;
-	mutex_unlock(&icap_sem);
-
-	devt = MKDEV(XHWICAP_MAJOR, XHWICAP_MINOR + id);
-
-	drvdata = devm_kzalloc_obj(dev, struct hwicap_drvdata);
-	if (!drvdata) {
-		retval = -ENOMEM;
-		goto failed;
-	}
-	dev_set_drvdata(dev, drvdata);
-
-	drvdata->base_address = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(drvdata->base_address)) {
-		retval = PTR_ERR(drvdata->base_address);
-		goto failed;
-	}
-
-	drvdata->devt = devt;
-	drvdata->dev = dev;
-	drvdata->config = config;
-	drvdata->config_regs = config_regs;
-
-	mutex_init(&drvdata->sem);
-	drvdata->is_open = 0;
-
-	cdev_init(&drvdata->cdev, &hwicap_fops);
-	drvdata->cdev.owner = THIS_MODULE;
-	retval = cdev_add(&drvdata->cdev, devt, 1);
-	if (retval) {
-		dev_err(dev, "cdev_add() failed\n");
-		goto failed;
-	}
-
-	device_create(&icap_class, dev, devt, NULL, "%s%d", DRIVER_NAME, id);
-	return 0;		/* success */
-
- failed:
-	mutex_lock(&icap_sem);
-	probed_devices[id] = 0;
-	mutex_unlock(&icap_sem);
-
-	return retval;
-}
-
-static struct hwicap_driver_config buffer_icap_config = {
-	.get_configuration = buffer_icap_get_configuration,
-	.set_configuration = buffer_icap_set_configuration,
-	.get_status = buffer_icap_get_status,
-	.reset = buffer_icap_reset,
-};
-
-static struct hwicap_driver_config fifo_icap_config = {
-	.get_configuration = fifo_icap_get_configuration,
-	.set_configuration = fifo_icap_set_configuration,
-	.get_status = fifo_icap_get_status,
-	.reset = fifo_icap_reset,
-};
-
-static int hwicap_drv_probe(struct platform_device *pdev)
-{
-	const struct config_registers *regs;
-	const struct hwicap_driver_config *config;
-	const char *family;
-	int id = -1;
-
-	config = device_get_match_data(&pdev->dev);
-
-	of_property_read_u32(pdev->dev.of_node, "port-number", &id);
-
-	/* It's most likely that we're using V4, if the family is not
-	 * specified
-	 */
-	regs = &v4_config_registers;
-	if (!of_property_read_string(pdev->dev.of_node, "xlnx,family", &family)) {
-		if (!strcmp(family, "virtex2p"))
-			regs = &v2_config_registers;
-		else if (!strcmp(family, "virtex4"))
-			regs = &v4_config_registers;
-		else if (!strcmp(family, "virtex5"))
-			regs = &v5_config_registers;
-		else if (!strcmp(family, "virtex6"))
-			regs = &v6_config_registers;
-	}
-	return hwicap_setup(pdev, id, config, regs);
-}
-
-static void hwicap_drv_remove(struct platform_device *pdev)
-{
-	struct device *dev = &pdev->dev;
-	struct hwicap_drvdata *drvdata;
-
-	drvdata = dev_get_drvdata(dev);
-
-	device_destroy(&icap_class, drvdata->devt);
-	cdev_del(&drvdata->cdev);
-
-	mutex_lock(&icap_sem);
-	probed_devices[MINOR(dev->devt)-XHWICAP_MINOR] = 0;
-	mutex_unlock(&icap_sem);
-}
-
-/* Match table for device tree binding */
-static const struct of_device_id hwicap_of_match[] = {
-	{ .compatible = "xlnx,opb-hwicap-1.00.b", .data = &buffer_icap_config},
-	{ .compatible = "xlnx,xps-hwicap-1.00.a", .data = &fifo_icap_config},
-	{},
-};
-MODULE_DEVICE_TABLE(of, hwicap_of_match);
-
-static struct platform_driver hwicap_platform_driver = {
-	.probe = hwicap_drv_probe,
-	.remove = hwicap_drv_remove,
-	.driver = {
-		.name = DRIVER_NAME,
-		.of_match_table = hwicap_of_match,
-	},
-};
-
-static int __init hwicap_module_init(void)
-{
-	dev_t devt;
-	int retval;
-
-	retval = class_register(&icap_class);
-	if (retval)
-		return retval;
-	mutex_init(&icap_sem);
-
-	devt = MKDEV(XHWICAP_MAJOR, XHWICAP_MINOR);
-	retval = register_chrdev_region(devt,
-					HWICAP_DEVICES,
-					DRIVER_NAME);
-	if (retval < 0)
-		goto failed_class;
-
-	retval = platform_driver_register(&hwicap_platform_driver);
-	if (retval)
-		goto failed;
-
-	return retval;
-
- failed:
-	unregister_chrdev_region(devt, HWICAP_DEVICES);
-
- failed_class:
-	class_unregister(&icap_class);
-
-	return retval;
-}
-
-static void __exit hwicap_module_cleanup(void)
-{
-	dev_t devt = MKDEV(XHWICAP_MAJOR, XHWICAP_MINOR);
-
-	class_unregister(&icap_class);
-
-	platform_driver_unregister(&hwicap_platform_driver);
-
-	unregister_chrdev_region(devt, HWICAP_DEVICES);
-}
-
-module_init(hwicap_module_init);
-module_exit(hwicap_module_cleanup);
-
-MODULE_AUTHOR("Xilinx, Inc; Xilinx Research Labs Group");
-MODULE_DESCRIPTION("Xilinx ICAP Port Driver");
-MODULE_LICENSE("GPL");
diff --git a/drivers/char/xilinx_hwicap/xilinx_hwicap.h b/drivers/char/xilinx_hwicap/xilinx_hwicap.h
deleted file mode 100644
index 6b963d1c8ba3..000000000000
--- a/drivers/char/xilinx_hwicap/xilinx_hwicap.h
+++ /dev/null
@@ -1,224 +0,0 @@
-/*****************************************************************************
- *
- *     Author: Xilinx, Inc.
- *
- *     This program is free software; you can redistribute it and/or modify it
- *     under the terms of the GNU General Public License as published by the
- *     Free Software Foundation; either version 2 of the License, or (at your
- *     option) any later version.
- *
- *     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
- *     AS A COURTESY TO YOU, SOLELY FOR USE IN DEVELOPING PROGRAMS AND
- *     SOLUTIONS FOR XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE,
- *     OR INFORMATION AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
- *     APPLICATION OR STANDARD, XILINX IS MAKING NO REPRESENTATION
- *     THAT THIS IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
- *     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
- *     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
- *     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
- *     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
- *     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
- *     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
- *     FOR A PARTICULAR PURPOSE.
- *
- *     (c) Copyright 2003-2007 Xilinx Inc.
- *     All rights reserved.
- *
- *     You should have received a copy of the GNU General Public License along
- *     with this program; if not, write to the Free Software Foundation, Inc.,
- *     675 Mass Ave, Cambridge, MA 02139, USA.
- *
- *****************************************************************************/
-
-#ifndef XILINX_HWICAP_H_	/* prevent circular inclusions */
-#define XILINX_HWICAP_H_	/* by using protection macros */
-
-#include <linux/types.h>
-#include <linux/cdev.h>
-#include <linux/platform_device.h>
-
-#include <linux/io.h>
-
-struct hwicap_drvdata {
-	u32 write_buffer_in_use;  /* Always in [0,3] */
-	u8 write_buffer[4];
-	u32 read_buffer_in_use;	  /* Always in [0,3] */
-	u8 read_buffer[4];
-	resource_size_t mem_start;/* phys. address of the control registers */
-	resource_size_t mem_end;  /* phys. address of the control registers */
-	resource_size_t mem_size;
-	void __iomem *base_address;/* virt. address of the control registers */
-
-	struct device *dev;
-	struct cdev cdev;	/* Char device structure */
-	dev_t devt;
-
-	const struct hwicap_driver_config *config;
-	const struct config_registers *config_regs;
-	void *private_data;
-	bool is_open;
-	struct mutex sem;
-};
-
-struct hwicap_driver_config {
-	/* Read configuration data given by size into the data buffer.
-	 * Return 0 if successful.
-	 */
-	int (*get_configuration)(struct hwicap_drvdata *drvdata, u32 *data,
-			u32 size);
-	/* Write configuration data given by size from the data buffer.
-	 * Return 0 if successful.
-	 */
-	int (*set_configuration)(struct hwicap_drvdata *drvdata, u32 *data,
-			u32 size);
-	/* Get the status register, bit pattern given by:
-	 * D8 - 0 = configuration error
-	 * D7 - 1 = alignment found
-	 * D6 - 1 = readback in progress
-	 * D5 - 0 = abort in progress
-	 * D4 - Always 1
-	 * D3 - Always 1
-	 * D2 - Always 1
-	 * D1 - Always 1
-	 * D0 - 1 = operation completed
-	 */
-	u32 (*get_status)(struct hwicap_drvdata *drvdata);
-	/* Reset the hw */
-	void (*reset)(struct hwicap_drvdata *drvdata);
-};
-
-/* Number of times to poll the done register. This has to be large
- * enough to allow an entire configuration to complete. If an entire
- * page (4kb) is configured at once, that could take up to 4k cycles
- * with a byte-wide icap interface. In most cases, this driver is
- * used with a much smaller fifo, but this should be sufficient in the
- * worst case.
- */
-#define XHI_MAX_RETRIES     5000
-
-/************ Constant Definitions *************/
-
-#define XHI_PAD_FRAMES              0x1
-
-/* Mask for calculating configuration packet headers */
-#define XHI_WORD_COUNT_MASK_TYPE_1  0x7FFUL
-#define XHI_WORD_COUNT_MASK_TYPE_2  0x1FFFFFUL
-#define XHI_TYPE_MASK               0x7
-#define XHI_REGISTER_MASK           0xF
-#define XHI_OP_MASK                 0x3
-
-#define XHI_TYPE_SHIFT              29
-#define XHI_REGISTER_SHIFT          13
-#define XHI_OP_SHIFT                27
-
-#define XHI_TYPE_1                  1
-#define XHI_TYPE_2                  2
-#define XHI_OP_WRITE                2
-#define XHI_OP_READ                 1
-
-/* Address Block Types */
-#define XHI_FAR_CLB_BLOCK           0
-#define XHI_FAR_BRAM_BLOCK          1
-#define XHI_FAR_BRAM_INT_BLOCK      2
-
-struct config_registers {
-	u32 CRC;
-	u32 FAR;
-	u32 FDRI;
-	u32 FDRO;
-	u32 CMD;
-	u32 CTL;
-	u32 MASK;
-	u32 STAT;
-	u32 LOUT;
-	u32 COR;
-	u32 MFWR;
-	u32 FLR;
-	u32 KEY;
-	u32 CBC;
-	u32 IDCODE;
-	u32 AXSS;
-	u32 C0R_1;
-	u32 CSOB;
-	u32 WBSTAR;
-	u32 TIMER;
-	u32 BOOTSTS;
-	u32 CTL_1;
-};
-
-/* Configuration Commands */
-#define XHI_CMD_NULL                0
-#define XHI_CMD_WCFG                1
-#define XHI_CMD_MFW                 2
-#define XHI_CMD_DGHIGH              3
-#define XHI_CMD_RCFG                4
-#define XHI_CMD_START               5
-#define XHI_CMD_RCAP                6
-#define XHI_CMD_RCRC                7
-#define XHI_CMD_AGHIGH              8
-#define XHI_CMD_SWITCH              9
-#define XHI_CMD_GRESTORE            10
-#define XHI_CMD_SHUTDOWN            11
-#define XHI_CMD_GCAPTURE            12
-#define XHI_CMD_DESYNCH             13
-#define XHI_CMD_IPROG               15 /* Only in Virtex5 */
-#define XHI_CMD_CRCC                16 /* Only in Virtex5 */
-#define XHI_CMD_LTIMER              17 /* Only in Virtex5 */
-
-/* Packet constants */
-#define XHI_SYNC_PACKET             0xAA995566UL
-#define XHI_DUMMY_PACKET            0xFFFFFFFFUL
-#define XHI_NOOP_PACKET             (XHI_TYPE_1 << XHI_TYPE_SHIFT)
-#define XHI_TYPE_2_READ ((XHI_TYPE_2 << XHI_TYPE_SHIFT) | \
-			(XHI_OP_READ << XHI_OP_SHIFT))
-
-#define XHI_TYPE_2_WRITE ((XHI_TYPE_2 << XHI_TYPE_SHIFT) | \
-			(XHI_OP_WRITE << XHI_OP_SHIFT))
-
-#define XHI_TYPE2_CNT_MASK          0x07FFFFFF
-
-#define XHI_TYPE_1_PACKET_MAX_WORDS 2047UL
-#define XHI_TYPE_1_HEADER_BYTES     4
-#define XHI_TYPE_2_HEADER_BYTES     8
-
-/* Constant to use for CRC check when CRC has been disabled */
-#define XHI_DISABLED_AUTO_CRC       0x0000DEFCUL
-
-/* Meanings of the bits returned by get_status */
-#define XHI_SR_CFGERR_N_MASK 0x00000100 /* Config Error Mask */
-#define XHI_SR_DALIGN_MASK 0x00000080 /* Data Alignment Mask */
-#define XHI_SR_RIP_MASK 0x00000040 /* Read back Mask */
-#define XHI_SR_IN_ABORT_N_MASK 0x00000020 /* Select Map Abort Mask */
-#define XHI_SR_DONE_MASK 0x00000001 /* Done bit Mask  */
-
-/**
- * hwicap_type_1_read - Generates a Type 1 read packet header.
- * @reg: is the address of the register to be read back.
- *
- * Return:
- * Generates a Type 1 read packet header, which is used to indirectly
- * read registers in the configuration logic.  This packet must then
- * be sent through the icap device, and a return packet received with
- * the information.
- */
-static inline u32 hwicap_type_1_read(u32 reg)
-{
-	return (XHI_TYPE_1 << XHI_TYPE_SHIFT) |
-		(reg << XHI_REGISTER_SHIFT) |
-		(XHI_OP_READ << XHI_OP_SHIFT);
-}
-
-/**
- * hwicap_type_1_write - Generates a Type 1 write packet header
- * @reg: is the address of the register to be read back.
- *
- * Return: Type 1 write packet header
- */
-static inline u32 hwicap_type_1_write(u32 reg)
-{
-	return (XHI_TYPE_1 << XHI_TYPE_SHIFT) |
-		(reg << XHI_REGISTER_SHIFT) |
-		(XHI_OP_WRITE << XHI_OP_SHIFT);
-}
-
-#endif
-- 
2.44.4

