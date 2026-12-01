Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119839;
	b=OhW2JFrRNP02NQ52gHo/PMbly66H2l1o5F+GKLc95Egjg8fmo/ZEeU1w5+ji1t6bP5nh
	 QHeJ0jDkNoMOwzqe1ScdUn4DKqU7h/iDT5Er+g7oAzxj0kJuUH3go2WrG00jx5fh1vLvb
	 dxSrku55zhZznFwZtLnby7Pt4QiGmCsejujzToNjO88HzjWdYWifxOAOaI/k5N2PU1KWr
	 kvADSvq1KAc0mcUkISSCzWGZoWEKRvodOCtIAl8jZIGa7fKw90q60TMKcnshXaeINGoGT
	 EqD4YIclBwx4/HrFyFdOlIJQtvfjKtkRKg/6T2RSbrS6iExdZFriBR0dvA8uenQ+oLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119839;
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
	bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=;
	b=STDv0G9bu9RuoSlc7gY79z+xj0XHUyJsgKPFWFLd6AbWlXudv8oHBbjoRAhvq6ML1p4B
	 laassMWhYcQNSDbDdDawQyBeAlNiiIOp2xr+MpN+HftlTGmbVZlEku7ZgL9+ThaBZPi/6
	 DX5qXL7h1lGLCX9bTfYAHr31DGC+yKPFQBLROug1JSUBbrbiIXWUbAUJ3VQy1PSgU5oej
	 pIH1qZFk658tLrF4M04ITpJCjm7OFVDsVWEd/NFKxTSHr09lTCT156Noy3Nxbw9iWC4gd
	 EPZ5L7LzQJaNmLqX/TdSpHdFYebEn3HA81Ja7bRewVvTZq9aMn0WY83HYE0fcjYYpyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T4F7Adtn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.16
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6474606A31A;
	Tue,  1 Dec 2026 10:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6474606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T4F7Adtn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+HZZu4SW33lmD6ON1a2JW14Wgqb8VPsJGH1SnJm9qzqRNwFdLeC7YRhhZGi4/PKa3AfnCGUvgIFOY73XtZFYPRLQK4L703/s8+pH7JfLlsd7aQXQ62F//bk88hQpdPm92riYHr8MHIh/kA6Fbb0Z1w13WIZOZEvaDLuTVz8L7Ft09S8Ov5pOQ9raCBdkNGjnCHsBwnDC8XFpiFmhMr51IcWpWyQs+q+qojZ79HJRRgIWe4lKgk92z2eTZatgmxu3/O/l+eW5lNy7luES3NFqjMxuiF9Yh7MuzLKYnI+YGv+Io96/FaiPhGWLV78YreJm15oD/d79WcDstOHznbyPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=;
 b=SxdhLjocWUDmoXZidlVy0Tzf25d5h92W71W/pU3K3p/EoApz1DcWNyIrJDiM2JBSWZL75KAIO1QjSjQQn7vAXXNXTVpdZy3Ud3BVC3YDKJsHzQ9foo/wgQ5JdP++qlo5lpS325f9aG5+3lE+UX3ExNTGKQd5aglaXBxfZqfhCRXdcACVRJWLXmKHG4B6Y6mlfZ8NJRwhcax0M9/DZ0giupcHZJllLFYMHkL4XFKT8D3EUwfQnu5q0GfF2y+0XGJ4W8wG2dwg9xe7F2bSqoNPqx81/bPaNXjUjPd9p7Kvk2S9hnO46PEvlWn6yMg2Oh/8IJ/2w1x/EveczlSXsIw2HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBCom0Jgas+wEbvfE7VISxgOyEUo8seh3rXb0S2JpIU=;
 b=T4F7AdtnQjMZGoX52oOiO+t+uRRROPjMXmXHH13I1swqiixn9MxuXyqkkxaE2WQzw7bw84P7OlveX5kA+KYTCcoJ5IBTXLTA5Kg/Mfqhid9zeLw1eEJXsrhHzUekxDq9BOa06Nfkdltf679367Ql2ayZubimE2pTY6LSCoDs2MA=
Received: from DS7PR05CA0078.namprd05.prod.outlook.com (2603:10b6:8:57::24) by
 BN5PR12MB9486.namprd12.prod.outlook.com (2603:10b6:408:2ac::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:10:35 +0000
Received: from CY8PEPF00000050.namprd05.prod.outlook.com
 (2603:10b6:8:57:cafe::29) by DS7PR05CA0078.outlook.office365.com
 (2603:10b6:8:57::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:10:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF00000050.mail.protection.outlook.com (10.167.247.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:10:35 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:10:33 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 04:10:30 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<michal.simek@amd.com>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<Aravind.Thokala@amd.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>
Subject: [PATCH 0/2] char: xilinx_hwicap: remove the driver
Date: Tue, 1 Dec 2026 15:40:00 +0530
Message-ID: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.44.4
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000050:EE_|BN5PR12MB9486:EE_
X-MS-Office365-Filtering-Correlation-Id: c9a363de-e194-411c-709d-08df4f935760
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|30052699003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	TEd2vEulAwcZXG7lcrW0bgeeVzWfOPkMrojteu9gddn3pKIyRpiDLb9GbA1SdO8FdGuL+srVdbttVx4OATkbjt80p+NTWFnf1YvK6PLDEsEiHb2gNq1MfFCh2rPzJ9+8GRC3o1XmUJ1gZcoey5UU5hh6nHkIk9YIyUHmlYJPAO8U7Ec4PXkLxG3cd1hBRnpapQRM/J8JdBftS4ViMzYl7o1BjGCE/SQVlJKDquLzc2yeIlIw9nZHGQ4/9A6xKGOYSjBI+lau+yin7kcYM+f95kM+r14A28ELLOAwzxc4ZrZ/D04R+Xx9dl5PG+pfdvI7ZepScjGuAxjqTTlWAwDJMK5+E73iIcpHzAWuuhD0iXTgHQbN6qFzrFN41FrDdCcW6MYq7eEBNN9BQtpCBjvcA7Oi9IIrvEulAilZGIXTDfwrJh5X8yoVKbEZPppF1UNpPMfFzeB2Ll2GpURGlnhqh1BCAlXMmIRshto4K0l32Sm0rMrxk1hats4/AIbhKJ9H0rURoTP/DHDIvzF6NGnTtq/V7THr5VObBne+M7wHrnPbw0n2qmZCQ7RzQufXB1I1dtSj/mwpZfVkxNQeOfl+18hzfB2EgNwfpWzBsc8s4ty1QME1vjDzNTMjFKvyTaawy3CWRcJTSQkpK+ZUwEu8ZxJdjNLX+rl+H9pWE2dD0ZH3W0ArCEyNMf48wzJM1mr+AksJeX4VyrgmEYIwU+z7rQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(30052699003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WcWpVSdCHUEZtKwlSNn1XZ/JekQMCBUt9nodTke1WGHX4oLDgv88mLv7XAytFJ0Xt3y1c6g+SpJP3/eGENgvWrM3xMzPBfWLMzVRnJ+Y8AjAc4nrHnC8aSQSC/qKJRCzBq3IfbfHZ2QpnmcH5vRgHPFoV8qjsXA5ycudJy1O3YoSRCL1VB2EP8t20SJln0wmXkAwUj9gD/OlkL4XSJ3ggwojRtFHCUTdVE38BdrdUOETMXumyFRfYgAXexN/SBJ5R2e2qcsWKsInpgIoD3BLV8Xt9fnb3QLZK/hqzmoLvyaObKITk/4ZH5YW0Y136BAH2gg2o68GPgeWENpnpNW9tNgRI8myTLEVOKmdJJVvM/N7scgkBQ2d9wFCdxtwvAlpteknSbrL3SlKJ+XQsh4GEDs4EnQVgKCzWVohIocBtZvd0t6/I+PwK2i3BhWwMGOl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:10:35.3685
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9a363de-e194-411c-709d-08df4f935760
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000050.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9486

The Xilinx HWICAP driver drives the opb_hwicap and xps_hwicap soft IP
cores, which give access to the Internal Configuration Access Port of
Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs. Both cores require Xilinx
Platform Studio and the ISE Design Suite, discontinued years ago, and
the modern Vivado and Vitis toolchains support neither the OPB nor the
PLB bus these cores sit on, so no new design can instantiate them.

No in-tree device tree carries the "xlnx,opb-hwicap-1.00.b" or
"xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
MICROBLAZE.

Patch 1 removes the driver. Patch 2 removes the matching description
from the legacy xilinx.txt binding; with the framebuffer and USB host
controller descriptions already gone, hwicap was the last entry left
in that file, so the file is removed along with it.

The CONFIG_XILINX_HWICAP=y removal from the MicroBlaze mmu_defconfig will
be handled as a separate patch through Michal's tree.

Radhey Shyam Pandey (2):
  char: xilinx_hwicap: remove the driver
  dt-bindings: xilinx: Remove description for hwicap IP

 Documentation/devicetree/bindings/xilinx.txt |  18 -
 drivers/char/Kconfig                         |  10 -
 drivers/char/Makefile                        |   1 -
 drivers/char/xilinx_hwicap/Makefile          |   8 -
 drivers/char/xilinx_hwicap/buffer_icap.c     | 361 ---------
 drivers/char/xilinx_hwicap/buffer_icap.h     |  54 --
 drivers/char/xilinx_hwicap/fifo_icap.c       | 404 ----------
 drivers/char/xilinx_hwicap/fifo_icap.h       |  59 --
 drivers/char/xilinx_hwicap/xilinx_hwicap.c   | 796 -------------------
 drivers/char/xilinx_hwicap/xilinx_hwicap.h   | 224 ------
 10 files changed, 1935 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/xilinx.txt
 delete mode 100644 drivers/char/xilinx_hwicap/Makefile
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.c
 delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.h
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.c
 delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.h


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--
2.44.4

