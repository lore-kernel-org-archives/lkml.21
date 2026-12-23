Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053292;
	b=HJ+KDr70vEPRg3JJwuyiH3Ta/ewPg28sFdeJoyqpOtQwe/XvZKHb4ydntFdYNFXhtisR
	 +93TahRbhdf2riOsX1xMBYjlja8/QJ7C29N+ivDUWReL0qk1ljn/P5dIk0VJRZLQRE2o+
	 JcN5pjDM4Z7OzSwaUrlNXLTvA9NcykNa6RkTI7jLmLTmIbNwAmmFTxEp6Z15wgYJfTzUB
	 ciA/+lICH6eCjn8nJjqFul5kTPVIt5wxGNvqnd0ung+G9kwSeymN4iw0aPiyGH5EZdyfc
	 CaRWNTrxDAFzEmcCqQNkMlqMga1FgSOfSDD1r0jtr5dsr6mTIOjguZVmY0FZ0FjjZFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053292;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-EOPAttributedMessage:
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
	bh=V744/XVE2dqFi3Z1oJoX62pUcB9khLkRrocKOBmkM98=;
	b=32atxA6dZ3rMCex7qidk9GrJCWwyGOMjEw/aU1pamhpQnkRHR7ToJi6X60IBCnMo2eHQ
	 G/5SmGJnIc9RB1uscyVLj+XBIjnEgt5hX/dynOBcw58aFFqlZs2bR8aJssibHZtOtoHLo
	 mEaQ9uepSPUpYESEn7rqDyiEL33V3QELO20yMTWEuecBX7aHlAK9c5iS7E8VYw9elhv0P
	 bOKc9kJXm2w8cO1q4M+fIthUspJDEB/NBBKdysXhPYU1phvaVr8GpRC3Y1vaPlePkLWDV
	 lZT8NbBjBiBQx71C7ccaA0I17QSlnSa4m0L4ekoVQPYEh8xbkJI3bdqnUyh/d9iSjww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dSX5J1TZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.26
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013026.outbound.protection.outlook.com [40.93.196.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4162606A31A;
	Wed, 23 Dec 2026 19:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dSX5J1TZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Szoq5T2xVJLkeVgq6ApDvewAtRFWplPV4tFYpSYUEpX+/ZGJlveaeVGvOmTY0X6t+oFvgcZIJFTb4qjFtTNgQcYdNFVPdw2AqhaOnLGqtppxpe4kiRCmG93ds0QLNCpeZPDURZYemA5SI/oAy45OG2vdbkA97EuLE4qbKSg0uQvO15t2tXpugUpSOuJAljVJRbQcVxGm4VTC2Vy8pR3nKSiQ/fILvlOlzHFmrNPCL2QVeYFnSkMg8IZZcWAdCWT+Q4jDWq1d6ZwPv3hsw8HcSDhqQTZFFnULcOPPxtYCT2KwRmZlbYdfpvuWBkkNRaxtGf002HayFxEUpWQ0Sqqe3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V744/XVE2dqFi3Z1oJoX62pUcB9khLkRrocKOBmkM98=;
 b=oYnF8ue9sAXUIb2I2TDSqZaGbdujHGmM1qTICX0fOxS4vW20X9JmhynivND+AA3h8UCPMx1d8s+jtIa1aizfYXMLBBIP6wiDdvQ2j4Ef/Xo1rP4Py2jqRlO5QgvvxPpCOfEtMxSDkG+1dNNPbXgxCOWOcM9fWtawY1ZhGVwYJLNa7A9zz8sQPcBtS+679x+jwfK5Vl7cyBHqVYaCyd3Nu3YpUSBqED0anfp3OGJaTuKvbyw3/BQc7eb39fWQZoZspWLV/xyNwJ+Prpyk981f+vCLfWAJSs7Q5Ukh87tjakoBlLtAsremA1LCn5rdRY1HpA2dOH3ybdnmJmxme7rF3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=alien8.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V744/XVE2dqFi3Z1oJoX62pUcB9khLkRrocKOBmkM98=;
 b=dSX5J1TZ2CI4dSAo/uZefnXOVKTnyRC2LMIvxXohwc3fkQyQxtNkEm0Tz9rEG4hQNmt/vdM/Ed7XSOzB2Ath3t/hP94HbnMk36oLHJXkE/4uo7XhZKPEO5RrQKgWKZgIPwp3mp0TwK0cXRpBcpmGZG9AmhShZoInzulSIJhODMQ=
Received: from PH7PR17CA0009.namprd17.prod.outlook.com (2603:10b6:510:324::17)
 by CH8PR12MB9792.namprd12.prod.outlook.com (2603:10b6:610:2b5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 19:14:48 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:324:cafe::56) by PH7PR17CA0009.outlook.office365.com
 (2603:10b6:510:324::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 19:14:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 19:14:47 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 13:14:47 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:14:46 -0800
Received: from xhdrveggala50x.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 23 Dec 2026 13:14:43 -0600
From: Rama devi Veggalam <rama.devi.veggalam@amd.com>
To: <bp@alien8.de>, <tony.luck@intel.com>, <michal.simek@amd.com>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.morse@arm.com>, <mchehab@kernel.org>,
	<rric@kernel.org>, <git@amd.com>, Rama devi Veggalam
	<rama.devi.veggalam@amd.com>
Subject: [PATCH v6 0/3] EDAC: Add Xilinx XilSEM error monitoring driver
Date: Thu, 24 Dec 2026 00:44:31 +0530
Message-ID: <1798053274-1419621-1-git-send-email-rama.devi.veggalam@amd.com>
X-Mailer: git-send-email 1.9.5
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|CH8PR12MB9792:EE_
X-MS-Office365-Filtering-Correlation-Id: ef6a9a85-517f-41ae-04e9-08df612902ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|7416014|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	m0FjM4sw7JyZbfKTheuJM+zWzQTnzGNZ0U4VFWoyTkYpwMVW0AdN0iVSnmq6QNn+xl04jylHP1Rrw1w/fkohsPDMWJ5OWIRGqNMAeEsjyrTQF106mmvMVtEmF1z+1DCosoA1RO1+aJdZxa55dBrWUqIq0aEp4AJ0GelhWtdzb/DOmzXzKCD34Ivzp/JpP+FcxAG6crP3VIdCULNzJRyDYmRVABHyuMTehNRJL2Rp/tUOgVEFBtkNIBrj0Utcu9BrsWX7EHPu8RbOUlc6pebTL9/b8D/5a/AhPc0WxhtEO+iq/fRAjYvHHhBSjKgro0FL9HoPPZrHSid08Fs4VZ+mNzEuY3Vdkg0OyI1YE94T40HJV3Q+jya4u50Ehjf2Uz3PBLm5gGbhy6OSKYSvPe2t0Dh9AUPOrzNQmGHNUfklHBjviqWXXwY5OrTN58dJmVfoS0tfTfpyoWsa8Fk/m05nrKHFbi762JaBuNlCtk6yMCXrUPavpS4PfAXEXBuhcAZ3QhOXY0YInVmoWOpZaOtnb3b5N4PxqUu/9WPyAMyXlmPcMSdRzw9OlPwQF3YOb942NerbJSgZzYzO0M5VKIKvcuzQRUQKlYzE9sxOhnTUnn6ngvBbEY4tZezCKwO9YcQ1/gujFMInYCYc7cdgENbkIQnAMLwbZnizfyB53y6nwMNJ02Yl/QUBhJpURW7y4mBwL77XF2LVCJIXaDgDt1PVEw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(7416014)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RP7TnCTcsp8gz+nAvsEe9x4C8u4yyK64a/Ljwb3uoZCAjiN9l+7wC+TkJx9aRVZNgGt9z0jELyw3j8Jj0KVIdVEjE6bsLFiOV6rT+oCV1dSw/BVtQ+X6dFCRhNB2pl5b1ld5A/QXjGCXoWh1oDll4d0M7PpfCSi168PFATz6xXiBhRgBScbtFvuBKqpC7zjE29X/jfNF/n+ERILNxS8glHLgY2ya7uV2pCAYENk9LLW4SIDggMU0rR9C4cyqL3FI/K4mN7KtZwlAwWJZo/wBvGx0ertILtb6fgd4KvgzfNy7uCg566Fm4yZi87fsPsPXKQfAL0pbBAg13k3GhCIxDfXnW6f5mmzShf5aUkEl3uBOuWFom5L4wIGpC48FT6K/Z126QD5AVZmdV7vGa1aPuxQyN9nWDyebQpJExilTZw62El98RZ4ZudthcEdGUSDW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 19:14:47.9535
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef6a9a85-517f-41ae-04e9-08df612902ef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9792

Add a driver for XilSEM (Xilinx Soft Error Mitigation) on Versal and
Versal NET devices. XilSEM runs as part of the Platform Loader and
Manager (PLM) on the PMC and monitors the Configuration RAM (CRAM) and
the NoC Programming Interface (NPI) for correctable (CE) and
uncorrectable (UE) errors. The driver reports these errors to the EDAC
core and provides sysfs attributes to control scans, inject CRAM errors
and read status.

It is a separate driver, matched through the SoC specific compatibles
"xlnx,versal-xilsem" and "xlnx,versal-net-xilsem". Only monolithic
(single-SLR) devices are supported.

Note on CE reporting after a bitstream reload:
The PLM clears the XilSEM RTCA, including the CE count, when a new
bitstream is loaded. The driver takes a count below the saved one as a
reload. If the count has already reached the saved value when the
callback runs, the reload is not detected and the EDAC CE count is too
low by that number. No CE is reported that did not happen. A complete
fix needs a reload counter in the RTCA, added in the XilSEM and PLM
source, so this driver is not changed for it.

Note on xlnx_unregister_event():
xsem_edac_remove() unregisters the event and then frees its state. This
is only safe if xlnx_unregister_event() does not return while a
callback is running on another CPU, which the event manager does not
guarantee today. The wait belongs in the event manager, where one fix
covers every client, and it is planned. Until it lands, unbinding the
driver while error events are raised is not safe. The probe path is not
affected.

This series contains:
- A new devicetree binding for the two XilSEM compatibles.
- The firmware (EEMI) interface and the XilSEM error event masks.
- The EDAC driver, with its sysfs ABI documentation.

Changes in v6:
- Use SoC specific compatibles, xlnx,versal-xilsem and
  xlnx,versal-net-xilsem.
- Address the review comments on the firmware interface and the
  driver.
- Show the last request and result in the sysfs attributes.
- Skip the CE locations the PLM may overwrite during reads.
- Update the ABI document and the commit descriptions.

Rama devi Veggalam (3):
  dt-bindings: edac: Add Xilinx XilSEM
  firmware: xilinx: Add XilSEM firmware interface
  EDAC/xilsem: Add Xilinx XilSEM error monitoring driver

 .../ABI/testing/sysfs-devices-xilsem-edac     | 181 ++++
 .../bindings/edac/xlnx,versal-xilsem.yaml     |  65 ++
 MAINTAINERS                                   |  12 +
 drivers/edac/Kconfig                          |  16 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/xilsem_edac.c                    | 876 ++++++++++++++++++
 drivers/edac/xilsem_edac.h                    | 139 +++
 drivers/firmware/xilinx/Makefile              |   2 +-
 drivers/firmware/xilinx/zynqmp-sem.c          | 125 +++
 drivers/soc/xilinx/xlnx_event_manager.c       |  10 +-
 include/linux/firmware/xlnx-zynqmp-sem.h      | 124 +++
 include/linux/firmware/xlnx-zynqmp.h          |  10 +
 12 files changed, 1558 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-xilsem-edac
 create mode 100644 Documentation/devicetree/bindings/edac/xlnx,versal-xilsem.yaml
 create mode 100644 drivers/edac/xilsem_edac.c
 create mode 100644 drivers/edac/xilsem_edac.h
 create mode 100644 drivers/firmware/xilinx/zynqmp-sem.c
 create mode 100644 include/linux/firmware/xlnx-zynqmp-sem.h

-- 
2.43.7

