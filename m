Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401793;
	b=a5cxmCKqWIlqoR6Qszht04qctBr/MxKB+ejecSswYAjZsK2xdnv5Q0ARV+2mApDxEvEJ
	 H4+JPmKNn2fE5MpnV1p3PEZeZOB64jdDEmme5PziZ/cVjHrROAHxGrCx5TNZkZZ9KOsZe
	 Ji2igk+WbYIBvMEN+pt6STMCtV08dPd7tvxr2Gc7eilBRRqqw9H5NBrAmTxdtSHB4pBjj
	 EzXwEdK2SC+zZpnrdzWbMw3sGRcG+Ud9X+DvE9UZh0vrE9Bvio6aMRRsaLWqZ942P/AyJ
	 8voeDWY0hfCQEDvSJj8md/TohT1xdehzS4v9eot6La+wRBaOz0EsdChEgzvp0CU08zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401793;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=0miRBjPl59xdbhRXCOQoxX271CA/SA663kbehicQUGg=;
	b=hDl/1wwM9k8702KyeCtx67+AMNENfGIHAG/wfCvAdSXSypdtrwy4Bbq3hV0rKDV4QGPD
	 FW144qo+4WzPrAn4XoiTJX2nnsRQVEuEb42ye/qoe4V6rQMEy6UpmbD8ZStK15Wxzd5tX
	 uzyJWkadBy2o4fbobFuAf+a+EKIvEvNk5q3KUSn+SNf6Mccr5yi1ReOb+kvKld97dLSAo
	 mxxQeMYIqzyZ4/0N1r3h+TB1+T3rpmi19r4vJf2yCsD2ECFrXljieTDOtWSPGj3tIRfWc
	 bKpgYTy8PBZVmmDgqfqBDMjC8KdDmnP1BB9FqL4Ie9droPsP/cf/zl3jXo6AYkGWnlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="RH1/76iO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.22
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011022.outbound.protection.outlook.com [52.101.57.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2316B606A33E;
	Fri,  4 Dec 2026 16:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2316B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RH1/76iO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cx9Qv5ywEIPMf/W/fjzxql9BdYb8KueUMqAQFYVGXopB0Bf7sfd7RzaayrGE319tqefw6pS0vvwNF/EJG2hA3CpOy2Tbgr+687mjvlJvjyX0op0yJpmhO1BLoU6yqEcXcI6q8bMAeBzaFakFMUXJRxpeL6HEF2lMIevDkzQZ9c4dNJcMpOCDaJ+1ZFcksHhS2WQYsdZSXwqt+D4UJ9QogF1Ige/+OspP6F46BQq7c+GVLbat+umOghTOYGla7yes2yq7Ime3nCMoA3IsTe0mt0RbdS0UbERu+XY6E2iAaf5Eq7VuucXBK9TmGMkap6KSbRiCOEUnNKKzRGOaq5NZbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0miRBjPl59xdbhRXCOQoxX271CA/SA663kbehicQUGg=;
 b=mwgfxgImbmvRuIbYp+h82GD1F/8YagGvwxMEPJ2V/tQjWE5cQV79G2thSnunKxZRlcPJ9aQoHcIHmU6YTSYxxo/KoO/DBMaNVVjDk7o7e30i2by0vDV0GELGbNBZrrcZXJ3j5UxvHDJESetBQhvLJiGpHj3KxJRDOrSrooULLIzG5gjhdWYA27thz8+4iDlhqaUqLCL5Jqzg2kR2K0y3olvHEo4BseKQyy/IMDhvOCI4brLq7kW3IrCv519+du2wHXXEgPpaiYO3031/nH21uuodH4zfenzYe8U2+yOn6WgRmFavb+MqtK1hsu9/AKP/wypKraA2BZr0dFN4DqRCug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0miRBjPl59xdbhRXCOQoxX271CA/SA663kbehicQUGg=;
 b=RH1/76iOgAAJiQ3RM7G9C+0gmJFE3Qwwx7fv8kLLDw6pCg5wcWCkmLhK1ZwEMk7ieaNLyYqQcHYIKifgIlPirLhBhpj5ZUzWW9HALrJWAr3mhIaggFTmxMh5Ut+iWXCu9kobvf62736cLvOjp8KzGgmsXxVe0SUxLOmKccgG+uo=
Received: from CH2PR14CA0021.namprd14.prod.outlook.com (2603:10b6:610:60::31)
 by CH3PR12MB8849.namprd12.prod.outlook.com (2603:10b6:610:178::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:29:45 +0000
Received: from CH01EPF000BE94C.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::8d) by CH2PR14CA0021.outlook.office365.com
 (2603:10b6:610:60::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:29:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94C.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:29:44 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:29:44 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <tony.luck@intel.com>, <x86@kernel.org>
Subject: [PATCH 0/4] EDAC/amd64: Add support for Family 1Ah Models 58h-5Fh and C8h-CFh
Date: Fri, 4 Dec 2026 10:29:29 -0600
Message-ID: <20261204162933.372518-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94C:EE_|CH3PR12MB8849:EE_
X-MS-Office365-Filtering-Correlation-Id: ada0794d-b21b-423d-8357-08df5223ce49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|56012099006|10067099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	428DKNG95yuKQakODDkhvfW1ZMjrjkm+x5GjR9/NMjtrIxje3VA/rNH71Zzl2mQGUjyX3tk4UmSQn8RLdpLPQfcbqzXYr1dbscjEeSnlX9p98fVaCRU/xQZU9zQQDrzDfwY7neI9SYa5vp1Ql8JGqBxXK/zPltEBbsX9wl8yyQXLe1ouYhg1or12Y/76NE3e127TQZTm847FknweLbcvSx/2HearzcJUWHhtNHUpklpKOvYeXaNBZgooiRZHWO0rHxA/G6OxjR/0ZENTrCgEJ+7/T0Er/ZtUz88KDlP8PPHBphSqAurRUoy4Vur+7+Skn8PwCUt5PvarCWP5Lq/FQk5Gu1FaAsEf26pByVl7xVzlOr2N2ZqF1FrcJfgJ1x7Td4+oMt6vGeUoFh6r0UX7Uge7v/DSZdNC+l+OwWUXMyXu3vhqxAFWlmL+G7d/ToC26tyTrV0p0Owcu0ylQwU6y6QEBqiJcbyPcCW3sxLCdgeckTuC42S9gwzTI8Zg+fX3gKiefRYFn209MZFDJC4WtwEeqO/h9s9gm8uY6YZnpu3pRc5+zzn/7wu8KIGgRSFE13PHQJLMHSk8zFHqLtLJwltBT0l1jPdtQsKh22IwMQ+GyeA/i/a7jxy0nvqGhuMJI7tIzh5b/AUFkE2txUUCNAZpdzf4m1BJZIraaXFQj5H2qG9cqo5+lqeuyBQUVVttp6zXfiN62vK2R+68HSPOsg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	d8r2DOA4kPE+yBUVnTVk7dfHM7gpInxVnsVeSbXw5AObS5A202T/OquTj/ZlEvZvs3UmTqgIB+gc7BLAevcWibGLW5HXFHNnZsmAwRJShXyO+WE6qzFd3GiKyVOn21PiRjaIa7Ay6lodClu6Ngt2YDDPPL2+CJbIHPUB8+l6sHZxY+Y5YdkGDTKmiqUAmplsMNaScAdK+iYMzzTOjebQ5p6gd24mV/73Unvjtao26oNWYdH8DPldTu2tj00K3hokhiWKne9WvFer1yC1PFIWa+nGjqeDUgvV3hnnJ1p3aHgQRd9G7A0I401WrmR/EWj6vIxu+mEd+bDGK22L72dOH/j9h5ysrOdWsUznbkfA/OPLR2I+ltXiE0EePFCZnm8jFX5yDowNDKMo4dEjgsZtDIHohEwQcy9lS+q1+pPLz81CbsoWVua4/laPhTnK5LNM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:44.7609
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ada0794d-b21b-423d-8357-08df5223ce49
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8849

Hi all,

This set includes a couple of fixes and updates. Also, it adds support
for another AMD model group to the AMD64 EDAC module. This group is the
first with a major layout difference for SMN addresses that future
systems will also use.

Thanks,
Yazen

Patch 1 adds the missing LPDDR5 string to edac_mem_types[].

Patch 2 adds LPDDR5 memory type detection. This also applies to existing
systems with the newer register offsets.

Patch 3 adds the models and reworks how the UMC SMN address and channel
number are derived.

Patch 4 recognizes a new SSBDCI McaType found on these systems.

Tested on a Family 1Ah Model 58h system. The driver loads on both nodes
and reports LPDDR5 on all UMCs. Software (mce-inject) and
hardware-injected DRAM ECC errors decode to the expected memory
controller and channel on every UMC.

An LLM coding assistant was used during development. It drafted parts of
the UMC address and channel decode changes, wrote test scripts, reviewed
the code against the hardware documentation, and edited the commit
messages. All changes were reviewed and tested by the author.

Yazen Ghannam (4):
  EDAC/mc: Add missing LPDDR5 entry to edac_mem_types[]
  EDAC/amd64: Detect LPDDR5 memory
  EDAC/amd64: Add support for Family 1Ah Models 58h-5Fh and C8h-CFh
  x86/MCE/AMD: Add new SSBDCI McaType

 arch/x86/kernel/cpu/mce/amd.c |  1 +
 drivers/edac/amd64_edac.c     | 59 ++++++++++++++++++++++++-----------
 drivers/edac/amd64_edac.h     | 21 +++++++++++--
 drivers/edac/edac_mc.c        |  1 +
 4 files changed, 62 insertions(+), 20 deletions(-)


base-commit: e80e7b243ef400acd0bf18983a0251390741b8c2
-- 
2.55.0

