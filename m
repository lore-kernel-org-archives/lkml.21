Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530749;
	b=yBL6/iBitOkxByXXg2Z4SOLgXCy5P9u9dszfeoSn0A9OhgCwdqEH9xlx3W35lAOAG2R2
	 4nmUBbyczoB7tKLLAhIUMz5YHqN1gBi1+Csa7+nR8QJEGW8oL6ypbqCMH7QjPN2bufPcp
	 b6ySXaW+oBzYPHY9HAKfYErv1Aav6Gjqw8nxRRxp6Oeqc5DIDg0IJhY2oG+niMPPi0vsf
	 Rur4jV9BYeSNp417F4zms/c5V+sSaEjuo8Xe2jTNJAdkdlSbuW2NyzdImhWf4HNK3BvW/
	 ztkL7htHWhrQu4U/qjB3YA1fmJHVnZetO/H4tFhg4ZGGC50oN1F0rhruFLuaFwm4thA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530749;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=WwjPPqES0MS30MPjvCVeekmrnjhk527dw/GB6ddyK3Y=;
	b=NvjDA21GpfmqsrgEC/3uYy/CJniXwU76hKFz24QXManuJcNslYq53Xf8heTh2At0cQiF
	 gCi8lMgcEX3cbXd0w6kSuELQQNTxlHESc/EL6cWsaM/d3vJM/U7Wdr2tMNlTdb8yVSRVO
	 /myektxSQG9RV6MFznqWks+1511sCHaLnYpQ4mGGszFrKVstFw6+zA+Vu0Q9nkjTpFomm
	 MURodoB5uSfcpPF/dJTM/qU1zqzctT1k4yHcGJ49CUXS0kHWcNVNEFQSm0SPNgPo50EA9
	 XYSji0ZXIh/i65qbeY6p3+JWma7DDcn2gI2M3HcSDazCyK1XqTmg3zvSWbejRy+SGLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q16J8ozB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.61
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5714D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5714D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q16J8ozB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BkNQB9toYO1vzms+/iwZ85CdjucmlY8xt0dZLdOu9KUqru6SbBVsebg3ApdSF44bCSVpzR2T3zc6pGYSLb8T+sNLsPsP2WHlkhrrwAau4cUItAZzyfCU5E2PHOcWEwGJ4lyECpHegWR89x4g6GiNAostY642V+AvvD72rP4DrGZw2au+jctaEwGcTHsQecykmxXR9Uv+CZlv4tOlnA7XPt4Yg5mUg9vWYXiTWayWXcOoVm/kXz0xYgtHSVhBRmsk0gkkFFhBoDlIT1IA7qLs3oe/2XGY3uLdviZHZWTq6Tmt2tkFTHJ4RkOanHFvG53yVPHVD2xOqAHhEhMrgDcLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WwjPPqES0MS30MPjvCVeekmrnjhk527dw/GB6ddyK3Y=;
 b=dgy9lQ82nSHSsQB5yVcgeBMQnYbRVo/60fLeYZBLLqYW61vp8kApS0AiRFHtaCPNO7Fp0FhCkEgCkBPw9jdCF9BNLF83dWwDMHV5GhODViLqufO8T45XQ55XQdiNmpg9abMbBVs/2AaHQg3lkUMNjdqezzCWYt8cOOjB4VjbVuWO2IKOkR+w7gE7gbrfRcLVud1YsrC+KR5llHTNccZtzvb+QK5DFRuHKvVrf4lxnjnQIRlFthzE3f8JIXl5rHcNpQiNE1MgLeS62AcEe/Elu/x1mCX8ELA6JCGbDXDTJu67iUQHQFqtQAO9s4EheyWndcaNic1fzaL1nwUEYOwdbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WwjPPqES0MS30MPjvCVeekmrnjhk527dw/GB6ddyK3Y=;
 b=q16J8ozBgXR87/aAorE5B43tlAgwRpYUFNykNPXfdCsVyJjUgJijZPvlsTmzro8N0F7soTgolqVj1wtvuabFvsywiNC9lwxIn280wcZqAFvAmKlWmoRSMYocI5FU//JjX+2OB5ioz5GWM6BF8adTaEyF+JwOeIYkrxDiGKOSZF0=
Received: from IA4P221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:559::16)
 by MN2PR12MB4485.namprd12.prod.outlook.com (2603:10b6:208:269::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:52:25 +0000
Received: from IA0PEPF0000003D.namprd03.prod.outlook.com
 (2603:10b6:208:559:cafe::46) by IA4P221CA0001.outlook.office365.com
 (2603:10b6:208:559::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 07:52:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF0000003D.mail.protection.outlook.com (10.167.249.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 07:52:24 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:52:24 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:52:23 -0800
Received: from xhdlc220225.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:52:20 -0600
From: Srikanth Boyapally <srikanth.boyapally@amd.com>
Subject: [PATCH v3 0/2] mtd: spi-nor: Add flash reset support during resume
Date: Tue, 29 Dec 2026 13:22:03 +0530
Message-ID: <20261229-ospi_reset_v2-v3-0-da68eb241b3d@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAKRmM2sC/3WNzQqDMBCEX0X23JQk/lB66nsUEZNs6hY0kk2lR
 Xz3RnsuzOWDmW9WYIyEDNdihYgLMYUpQ3kqwA799EBBLjNoqRulpRKBZ+oiMqZu0cIb7XvnfIV
 oIW/miJ7eh+/e/phf5ok27ZK9MRCnED/H4aL33j93jhQWjWzq6uLqUt360Z1tGKHdtu0L3SlFD
 boAAAA=
X-Change-ID: 20261201-ospi_reset_v2-fb2faddf4eec
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Srikanth Boyapally
	<srikanth.boyapally@amd.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798530739; l=1609;
 i=srikanth.boyapally@amd.com; s=20261106; h=from:subject:message-id;
 bh=qCeb49hbeAVKLsn/dDOq2GDCnSxJH0ussbaPNrZgoZc=;
 b=DOOdDrsE01Yzvd6COnRz/7yyT0EtKDZc3e9T4gr2N5OLlxIw0XVYQUYWMtal6LAUXZnYyf+BY
 GjDablD8ZwgBXj1BGazqkZWTfeokDrm4Ij1qcAY96YLaV+yH4lZquh3
X-Developer-Key: i=srikanth.boyapally@amd.com; a=ed25519;
 pk=VZiIwz5+m6FvZJ+3hzpXDQl0u531OPVeBcB2OVGeZVk=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003D:EE_|MN2PR12MB4485:EE_
X-MS-Office365-Filtering-Correlation-Id: edec7895-d4e0-4a4e-f57d-08df6580ad0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|13003099007|18002099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	w+y9M1dv7deIsCjbR/SSV4lNNVwIaNuNXh/wm/2d7t17hXabjVmRwxgD4ay9Eguf3v6sWSP28UdSbjjA7do4bSWANVlfCPJBEdTMzIhzE1I6va3h+h2o29TZAxYX7Dt2x1rhS3yZ3yKUu//0Ifwaq+4uIPiEXFaSWmpz0kL6Ea6Lg/OvAlEs78OdjlHUgr25SzgqKBBWbNVkZSLx++H7GykykdOPlvsFe1yAFRTCOj/JGcSyub0udzJWrdkNvoOXvVzIR7xYC9pMzDQApDipgRuz5BTFEjlu7+7rGPmiP1zs91ZEms70ES/QQhzHEHQrb1ckQo7HF81G9mcVzoCOF7k7THfR8UzIHJwFoyf09vvPZnOIVUjkspoaSbguFeK0a8p33YgABJV9kqvhhoFxF7oUSDNaZD4KvSmu7ONhrwwPXGSiKeM7ScA0b2heXIo2xdGz0UpDh8Cpb7W0YvlyYbu/t2o5KYPVk6WHJNSOMudj+kfI+CvwGhdmtibO45LNHOubfol1IkSlDG568mJy9glZGMBpA6mvDvvXLa17eeY9mGlXg3C050dpgtxrH0Qz6ElY4wfESmyLOuLHwcKNnTzQkz5aZ3v8tSv2nxbU2E+r3RVPBcAuzRrQyaK5y2lidYJVmIao5EOCe2h0bYGa8A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(13003099007)(18002099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lkGlMjklzOwkQVXi1NBFP1Jg/stibI6x9O25AFmUKTOJOm4mnu+u4SWL9IzL1F1KiJtoSilaErp18KagzF8p4XqBhg0KQlWhbw9v38Cs8hZGWxk8SRXGfaM3HjE5qvMtGeEoUUFIOMV7kZ/CV+Q6epIW9I1U4Y6xb12XQ4YypYEXq5pYiUoWQzix71guNGQCpYoYkiYV2/FhL6+o/GF1iKQxay19w4vXkGhQcmeQqoz1TIdHN4KQppXCM7FE8MFeNuJc9V7xiGwnC56F2a5Hp8ZI8fd2/+RStR1R42XbTnfIgVMBLHmP49GKevjiK/1/ZuEFd0KsaJMTVHhtdejCvOquMy0S9cjgSJejKwTSqE8KxmXkMWFJfjB45XTUiU4X5YofTNKWyKrL1B0IXqZ2jyw1YlBFHQ/gNb8+5iQf2COQB6rK1fNHzSOxru+wCmIu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:52:24.3033
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: edec7895-d4e0-4a4e-f57d-08df6580ad0d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4485

This series adds support for resetting SPI NOR devices during resume.

The first patch stores the reset GPIO information required to reset the
flash device, and the second patch uses it to perform the reset during resume.

---
Changes in v3:
- Do not call spi_nor_init() from resume if entering 4-byte address
  mode again fails, to avoid register writes with a wrong address width
  (Sashiko)

Changes in v2:
 - Get the reset GPIO once in spi_nor_scan() and
   restore 4-byte address mode after the resume reset.

Link to v2: 
 - https://lore.kernel.org/all/20261201-ospi_reset_v2-v2-0-ceb06548d531@amd.com/
---

To: Pratyush Yadav <pratyush@kernel.org>
To: Michael Walle <mwalle@kernel.org>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: michal.simek@amd.com
Cc: git@amd.com
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>

---
Amit Kumar Mahapatra (1):
      mtd: spi-nor: Store GPIO info for resetting device during resume

Sai Krishna Potthuri (1):
      mtd: spi-nor: Reset flash device on resume

 drivers/mtd/spi-nor/core.c  | 42 ++++++++++++++++++++++++++++++++----------
 include/linux/mtd/spi-nor.h |  2 ++
 2 files changed, 34 insertions(+), 10 deletions(-)
---
base-commit: ded8be76c0fa9ec26ffa03e8da27c0f60f0c8c1a
change-id: 20261201-ospi_reset_v2-fb2faddf4eec

Best regards,
--  
Srikanth Boyapally <srikanth.boyapally@amd.com>

