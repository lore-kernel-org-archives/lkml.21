Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449881;
	b=kEL3msIeXs9N43GY+KPiMmHBlWivRdUVczSesMGoqsoWvlZLL1d1fgSYbFtTf5gKkFas
	 BEdHKnP1lidmFkvUdgxSBbQUlv3wc1SGV3ZOtjnIGlPIxghYsPo1eDIHUJpsJog9nsj7n
	 cPxZKN3PrpJKjYU8NWGa8ubpNuFqheQr+cvN4OtL9nB/zunBnzzEN9mFf7qM3KfFslwpJ
	 N3/jbUhgctsyvC4OrouQC28Jgw8r1fC6XtdL34siF4K3psvbROEC2tfeFS88SbzoL32/X
	 SeOy9NO7T9fxyC8KsihM7xjKzga+aSDl84pRS1HZweDhI+4Tng9wnR4q4KWKL3PKWZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449881;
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
	bh=hqMhoJjf+nsyE4u4BXNZ8tZa10vomx/L94XHXl9bEho=;
	b=mlE2Gt5igy8u9Ma2qype/kvbS8Lkckjk8GdQHE5GtJ9RcxQE3Xm7W3x+lnkZie550NDb
	 84l7lGt0JCbUuiosNKf17NnSOTsVbL+4dyF8hxMLOggTWD3Xzj4nRvs264iFE7SHs880w
	 TTufgIu1r5ITJt5cjCiBOEFwpx+3upDiSWH5gWZHc0Zfl+J0znnPO4X3d8yJpkGIDjxcm
	 orRZpS3P6lAFu51ybNZ5x2yGWQzKfdgqMMFxlKOKznEAK5tmE1ZtOb1oAXByo14AbPq45
	 Ca+oWsxlOOfkAyfNDs8vO34ZrhWPbGMoC11G2Mel3FqbobQFX5sxU+uQlcB+8VqANSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5LKZIWxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.61
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012061.outbound.protection.outlook.com [52.101.53.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DF606A32D;
	Wed, 16 Dec 2026 19:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5LKZIWxr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eFGUtxVoZlTIlEPNt+Ede3++sIWPICPuVOMw7bNllNAKDQG54uSqCa/9F3TiPb9FKmLddUhdgJy51DgVXXAeEbhavhnwpnsZhqunyMrLX70seWCjWF2Gn3FPT5f4uwkhk68mAtzu8kpk0gR5SxMxI5+N+ESwHuZ4qOWpFsew0D6JpdU0iirv2gRRQhtGtc1nfKs3icGhOcTUuoqvg7oPaGismmXdunq7fwsZ7Od6pi32V2bmQGE0Cc1Q2NJQutmc/dQFwVMKedzLzUlf8jKkmQyW2SR/jyB53iDhiEQJCKHyEtDw2aA6S7T5IWHombunbsk/iH216CEqt1ZfxmjC1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hqMhoJjf+nsyE4u4BXNZ8tZa10vomx/L94XHXl9bEho=;
 b=Ne6eZp+JqNLzFrE7eP8BlBGQfMwlDM9lS+4GNVYqX5t0Xnzs6ApxDId8VCMnlpxC9o8SBSUReo80q4KjbggTOsvXo6RvlQbE0dmpG5ZDJB7imJvU6o/1PqSQW9aQOv032EQcXpMwMztJciF9FH2A9GCbqUSX0iRkP+uiEXc4M4f4v2Lk/7zz4N0UDQ45ubnXrbXDa4lOK/3DzjbHQHfCu1uFz1WEzPOLXJ0T+j003aFmIE6kPsN83NveRVG83bWL7R7WN9jryMqojjhbp4vAqiTWgIFIdOHnVCHCINFWCQhD1g8KPl+oyyOlwa9HbFNMw2f/ALCVJmBz8UgBjlzqxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hqMhoJjf+nsyE4u4BXNZ8tZa10vomx/L94XHXl9bEho=;
 b=5LKZIWxrCsAeYJJmFVGmaBbnZH98Y7LuURpEvHuya1LUTfJx+R365wjsrM8j4EnWuZ+OWAHomYnAk+BgS48rkAljl+kimatMhkT2yDgrjAAkiw6B+9FkdM4zj41GccRO9bpPRZgQYY2/TlmEUFCoTqpEzgl7ZYkfsYunB5QO2kQ=
Received: from PH7PR13CA0014.namprd13.prod.outlook.com (2603:10b6:510:174::28)
 by CH3PR12MB8657.namprd12.prod.outlook.com (2603:10b6:610:172::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 19:37:45 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:174:cafe::8) by PH7PR13CA0014.outlook.office365.com
 (2603:10b6:510:174::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:37:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:37:44 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:37:42 -0600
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
Subject: [PATCH v8 14/20] x86/resctrl: Reset kernel mode configuration when a CPU comes online
Date: Wed, 16 Dec 2026 13:33:47 -0600
Message-ID: <79d3b037e16ea09f0c1fc5ad51bad7258c0192cb.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|CH3PR12MB8657:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b98dc2b-20d0-4ae8-5e34-08df5bac0ea9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Q1lb6cnnpnR8mC43Vboce4Z7RV7p6qnuHSeggX33+gheZhwYY0zMazWjEF6/2L+M21mYIg1ZFEeDy1o1ghzKKjkjWm8/pkXLCPSk8pF1yBr85eXlGZ/AtMfge8WbDyd11XuKiovtcNXCKojKGqdfCut2qxK/xRQOOY2cZ+9c1CEin1C5Mja5VAYzC8b3xPTTV2zekQSJupvre34pAa856HLvWKEQrEIB94LgoURVVrlIsAsm+O9G8XdioFQlZwmzfdNO0ptsZBTnd60mrXlVZVJI53Fmm3Qrpn1fHMYUhVjbzZerkCMEeOC2K+cDGSPTMLEwCQ0cHq8ArkNBISLBg3qEObd8E89sGMsWjm2CHNvLj4XF4kLKc6v8fq++RUTl6RsjyM6dWcagp7zNLQOEVCDV0SPo6SLzcYQC18FkPxpNCP8i478z2hmC8hXzpXNAIyAvRaRfcliOOTLoAo+G+x8gXgFABBSnmVJIYf9hI4YygHXr2+17G5vrXeBSLAuese7MrIYtzxK22mkqy2vgLZ8TRh86j++Renr2wEhXIaCz9jw5EulfVEZEMbaFW2RhzTmbRjr/EuD4xWgXAxFMSViGI4LEvo6ZoZC9+Xe25iFcNv5fyGxyR9DWD+7pXaUGCQIm9Laq+emV+sGmnrwMBvF+bGyEJDOp5WxFGNxCj3Md8yk77YSWO4K6A5dAzJfDQxdztBsO4sGb8j6+UG2hKQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lJojK2PyxiCJbXMn+q2ivq9cqKBhssfX01+xgyaU1I2yNUhKucrLLC+MfQDittdD5gB1bFHqQyv8Is/8oBUtZFBBgUrH9OSPMnqebz6UrpnldIP3+s2pTF6w4vH8iYYo0Ap/syZdn5yh25+bgd/ACIVu9eSLgBZEsxR59QaRhGPCoa+6ZkdKKeWUZCLMBBajvkSCYNKJyesX3TwbnGc15ayfFx/UVIBva4i/h54PdcqcbKnWRkjT4Be+bOybyzYWL7qie2NajUkfxFKJqRl18bnhQqD2fWcdkec1Jb7pJjs+O94uw7DwpvEncE8G+BwbGPtaHafGjrsbpZNdinQkn3wLSHIbTlNX16t+97ZQs4fQwIcDcBSct4vFLTflXGMyuMrmPTMpX6M5Az3Nuqw9hWI4K2Ts6oIAAc/H7cTxomG93WbVeUmbiUyRM3LAR3ks
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:37:44.6536
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b98dc2b-20d0-4ae8-5e34-08df5bac0ea9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8657

MSR_AMD64_PQR_PLZA_ASSOC stores the CLOSID, RMID, and their enable bits
used by a CPU for kernel work when kernel mode is enabled. Hardware expects
all online CPUs to hold the same configuration. When
RESCTRL_GLOBAL_ENABLE_PER_CPU is inactive, all online CPUs must retain the
default configuration, with all configuration values reset.

For example, if a user enables RESCTRL_GLOBAL_ENABLE_PER_CPU and then
kexecs into a second kernel, the new kernel does not reset the register. As
a result, CPUs retain the kernel mode configuration from the first kernel.
When resctrl is mounted, it reports the kernel mode state as
"inherit_user", resulting in an inconsistent software view of the hardware
state.

Reset the register in clear_closid_rmid() when a CPU comes online. Use
X86_FEATURE_PLZA instead of rdt_cpu_has(), which returns false when kernel
mode is disabled via the command line. If RESCTRL_GLOBAL_ENABLE_PER_CPU is
active, resctrl_online_cpu() reprograms the CPU with the appropriate
configuration. Also reset the register when a CPU goes offline to clear any
active kernel mode configuration. This ensures that the CPU does not retain
stale CLOSID, RMID, or enable bits when it is brought online again.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: New patch, split from "Add CPU hotplug support for kernel mode" as
    requested in review.
---
 arch/x86/kernel/cpu/resctrl/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index b84c458549f6..f7c18e10f664 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -704,6 +704,9 @@ static void clear_closid_rmid(int cpu)
 	state->cur_closid = RESCTRL_RESERVED_CLOSID;
 	state->cur_rmid = RESCTRL_RESERVED_RMID;
 	wrmsrq(MSR_IA32_PQR_ASSOC, val.q);
+
+	if (boot_cpu_has(X86_FEATURE_PLZA))
+		wrmsrq(MSR_AMD64_PQR_PLZA_ASSOC, 0);
 }
 
 static int resctrl_arch_online_cpu(unsigned int cpu)
-- 
2.43.0

