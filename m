Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449676;
	b=ibIPo+QfrQWXzM22V0PC+12Jgg+FTYYFvDAbbqvRDFDPWZVtk5rHJ/L18/pEq2hDzDm2
	 A3TaZLHKPaFx6Xt1ggzZlVoCZbZs3FtSxVH/Zazyo6aCfi06bhaIEwtFp5Q1m046VE6WX
	 uE2RNpniqIShFS7ak6Yx9LhuuQr/m5r6feiZg2Qd3aMiCRGIdCGlx9y3MYT1NXuDsrAPF
	 +a/SPx87UiU5J9FNG3JBfTJuA4sf435LLZ/OpAyBZDuMW2obA1+/xCTz8yOeP7cc93SFS
	 84T+pRoGRx4rGgforZoU6kywqlACtgFg1HWLpS8VFywSGb8RdwlzhjMJ+2B7hPS2IXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=SdfUb7TjtCn/f+Fj33LMBgLC4eBsxF/Jh1TUsY6Fdzc=;
	b=mE21iqOM1BDkXFcQMUM55UCVvxwWkV6cnJKTWyDdEii8uB6cYDvQ55kLgeVT8uJBtm+D
	 sj4TfmYdPAndBtvgTSd1WhwiDsbIKORR8j5dIKv8kiPNISmT+aZF0aPNk/KRjnY+gQ84T
	 hUEyUWDWrW7Tz0wF7HcII2dx2i7kvQEbMJ6bVyEIVlHmLhcHp831VS/2DRrN0c6zxojvd
	 KpWqi7al9p7dNx9CApsHuiINXLccCYxnAr6ucw0AE29zBSP8aziya2V3Bw4Pt62uFy8Ha
	 NcpxGCcr0d+w/+L117oT8aLXN+DBSy9DKN/tV9pPl/mn7W4Wn4ArpqGMPi+N/oyhvBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5RsVarWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.62
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012062.outbound.protection.outlook.com [52.101.48.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294B2606A324;
	Wed, 16 Dec 2026 19:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5RsVarWG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C+Xmn9QX756pvPiLyMxu+FGHA5RiYGM+jJn0kEUyOXQVHHPriKKIgipaM1Z12PfRLW0lOLgMNMSnPX/T0x1z/7CKPR0htqawMTQcriTFiX8nV6CBtSzuB/+lBO1eoheazvvm/aqmHTmPHSJBjM98t/p0ji+GJF0HXOyhPsUHj/wAichPjWq7wiC7cbvdGkMFNH1P2zG37V7E5OWy6J64l1DxNkemXdjtmGCkomK+MnQ7cDA516hmRfU6xn1GaI8GG+kWHQ88oQX9o9Qx8s6y4RTnsUXIlNRrExyHYIRZBXw4ltSqKFCQPNnfrZ44gLOs/ccGOd//Rpw+TtOZCT8nDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SdfUb7TjtCn/f+Fj33LMBgLC4eBsxF/Jh1TUsY6Fdzc=;
 b=Eg9Fi74oSYWXzzqNQxUaDRwlNApsQwdKl56MeSmWtT+4G9gHMZ5iEJSVwRR7zp6iLAzU5SdDzxmRJwv/GHWtVlN1FGqiFjdXRjEPCBSv4Gu77FssUPSe+T/oB2cVn+dV+jUst/V8Uq0h2mtnKawzfHxsu2FbFHOQCYfHaGb+3XrJsnCGJZ7MzDUD81ZMV1b8riL0P0CAjhgIYJByQUO9tKfnMzrtRjZYSvfAqp1G5TfExBpP/M+t+UWXQyKmmyHV3hB6XFACs7uzZIp/vbKofwbRYhhHwSEpWaDs6xXD0pOFasFh07d7mKawrf8njAf2OugJNaTC9rLaxcp8abBlsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SdfUb7TjtCn/f+Fj33LMBgLC4eBsxF/Jh1TUsY6Fdzc=;
 b=5RsVarWGzC08MdJsuWvB0UnIyKe4JzBxBN76PfgInHNDOGsJx8W1Awg3RUxBTvJefp2XuPUarSOPnNBsv69um1IlpzU4tUlB9BwIyNFR6Pnk6HJNlXnKRgiik6ck47sodE9VoKUC2uVnl/dw9Uf7xExwI2t7voAVANMwptYI1eE=
Received: from MW4PR04CA0200.namprd04.prod.outlook.com (2603:10b6:303:86::25)
 by PH7PR12MB8122.namprd12.prod.outlook.com (2603:10b6:510:2b7::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 19:34:29 +0000
Received: from PH7PEPF00000013.namprd21.prod.outlook.com
 (2603:10b6:303:86:cafe::8b) by MW4PR04CA0200.outlook.office365.com
 (2603:10b6:303:86::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:34:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000013.mail.protection.outlook.com (10.167.243.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:34:28 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:34:26 -0600
From: Babu Moger <babu.moger@amd.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <kmehltretter@gmail.com>, <arnd@arndb.de>,
	<rppt@kernel.org>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <luiz.capitulino@linux.dev>, <seanjc@google.com>,
	<binbin.wu@linux.intel.com>, <ewanhai-oc@zhaoxin.com>, <nikunj@amd.com>,
	<ricardo.neri-calderon@linux.intel.com>, <ashish.kalra@amd.com>,
	<peterz@infradead.org>, <thomas.lendacky@amd.com>, <superm1@kernel.org>,
	<kim.phillips@amd.com>, <prsampat@amd.com>, <prathyushi.nangia@amd.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<eranian@google.com>, <peternewman@google.com>
Subject: [PATCH v8 02/20] x86/resctrl: Add PLZA support to command-line options
Date: Wed, 16 Dec 2026 13:33:35 -0600
Message-ID: <dfb007c0a2215150f80bfa8d16138b74c9b0e8fa.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000013:EE_|PH7PR12MB8122:EE_
X-MS-Office365-Filtering-Correlation-Id: ec00c09b-4020-4d47-5cd8-08df5bab99c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|11063799006|6133799003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|3023799007|261022105027099003|261022075727099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5hzInxN97PLHbeAG3kwpjzSTFFZiK5cJiRQf7Y730EFAt3LZZJMfjdat3EPD2qw5SZqrPAUJNUw9PUHcuq0fL5QzPck1ZsmBUOnMxLGfoSzG320W2UoMF2LigzL1K6eaKXckmGdr5WhJz97HcXqMtKsFjly3wzuNSYpnw5SIg1kBoahByzOCr/vA6mmspdl0I2RnPVpWVFsHiZ9EIOm/TplQKiAPtNwW7+V1kU8f76vdmnVsz3H8DiuNHDdYVQafYSETZZmEqcFNlGwi2t1xMqU2IMwt2WUh5DbAWcvZsQA52ZY3oQXZgj1d2sh48hczC8ZDpMmEBnV75XqMavps53NoS23DJB0eVGG3C9lvTw9gVaxyLQzSUIgbfn/2fmbIMpsMm9gsCeuoiRcQSfM8gJ+rkLF0w7aQ+PIT0/7N0iW57vWZfO55sxBjqAVmptQUMsbo3cYdMmu3/WLhmeLZ8Z7Kht5gSwDmwqQk2+ec/b4598upOHPZeoeLbFgChH4IgIaNPT4KgH9X701rmSmeVgUAfovRGPOQTfq4DFmXXx1KlW1pvW5eV75lTYx/qve1xYukZOChny/LLGrO2lQwtj61XdXHZDKYWO6UV+DnScw8BYo4W+bGGUl0Dfnbc789Gw+57xULizr/1VE1yTB7aCfRWpXK+4dblnfpuGbLxQg=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(3023799007)(261022105027099003)(261022075727099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RBN4kZbbvJbYcVnyxvmf3mOB9i4G3+YIUHcnDB+w59pmAKhISMEKuKEDki9+qoif2Iq1JLgU0e66MQNoa6/zSJ/H4cax/jkyPfz0Ob6ey6bsiceChrJqE2vJL8wf1bHdbB+qB1pLxwFquYULp7wdZ2PFguC4RRdQNYV6CZKBvAubvzgmxYBQxaIIRvRmKgi5r91UUQyaN7x2HVI2PHX5sE0r9JZFedGoqrLMdDHbGY0LShrBQkRB6lb0uUducrtCK5fp1ByWdLfn2qjFCVoi4xwsRfHSWUmqBFiHzSL93Mi+XhJYLDS0YotJugvBNJs1IiGSR/K/nVVJeRNOrdyX5XyqT3XU/UasJHB0JMoU5QVe9Pqh/k4sxecrWXKzFuSRPMLIAVLWwnbljBp1T8e0CqiGIZ9rHisoEjS/Z3hPl3ENwRkAcfpld2Tcnwjc7l+T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:34:28.5232
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec00c09b-4020-4d47-5cd8-08df5bab99c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000013.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8122

Add "plza" to the rdt= command-line parameter so PLZA (Privilege Level Zero
Association) exposure to resctrl can be enabled or disabled at boot. PLZA
is exposed by default when supported; rdt=!plza suppresses it.

Signed-off-by: Babu Moger <babu.moger@amd.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
---
v8: No changes.

v7: Removed repetative lines.
    Added Reviewed-by: (Reinette).

v6: Updated the changelog.

v5: Updated the changelog to mention about rdt= options.

v4: Split the patch 1 from v3 into 2 patches.
    This patch contains changes for resctrl subsystem.
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 Documentation/filesystems/resctrl.rst           | 1 +
 arch/x86/kernel/cpu/resctrl/core.c              | 2 ++
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 18d29eab229e..913e1de25b34 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6441,7 +6441,7 @@ Kernel parameters
 	rdt=		[HW,X86,RDT]
 			Turn on/off individual RDT features. List is:
 			cmt, mbmtotal, mbmlocal, l3cat, l3cdp, l2cat, l2cdp,
-			mba, smba, bmec, abmc, sdciae, energy[:guid],
+			mba, smba, bmec, abmc, sdciae, plza, energy[:guid],
 			perf[:guid].
 			E.g. to turn on cmt and turn off mba use:
 				rdt=cmt,!mba
diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70..d13a4998ee7e 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -28,6 +28,7 @@ SMBA (Slow Memory Bandwidth Allocation)				""
 BMEC (Bandwidth Monitoring Event Configuration)			""
 ABMC (Assignable Bandwidth Monitoring Counters)			""
 SDCIAE (Smart Data Cache Injection Allocation Enforcement)	""
+PLZA (Privilege Level Zero Association)				""
 =============================================================== ================================
 
 Historically, new features were made visible by default in /proc/cpuinfo. This
diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index 6b5d359894b1..a35c65035475 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -772,6 +772,7 @@ enum {
 	RDT_FLAG_BMEC,
 	RDT_FLAG_ABMC,
 	RDT_FLAG_SDCIAE,
+	RDT_FLAG_PLZA,
 };
 
 #define RDT_OPT(idx, n, f)	\
@@ -799,6 +800,7 @@ static struct rdt_options rdt_options[]  __ro_after_init = {
 	RDT_OPT(RDT_FLAG_BMEC,	    "bmec",	X86_FEATURE_BMEC),
 	RDT_OPT(RDT_FLAG_ABMC,	    "abmc",	X86_FEATURE_ABMC),
 	RDT_OPT(RDT_FLAG_SDCIAE,    "sdciae",	X86_FEATURE_SDCIAE),
+	RDT_OPT(RDT_FLAG_PLZA,	    "plza",	X86_FEATURE_PLZA),
 };
 #define NUM_RDT_OPTIONS ARRAY_SIZE(rdt_options)
 
-- 
2.43.0

