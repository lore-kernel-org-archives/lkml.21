Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991770;
	b=kkWaOjGtlLWvTIZ5GnAegML7LnUI7amzD+svSEWCcfRj7FJk+7B9iiTgPt6srUpt0mm1
	 gmyv2pQXTD6kD+dWBsq42ZXmxMEaTiOt3E8WWZvnL4xIYcg1KuAK+byZFH+TNNGutBGps
	 shcWrUMAH35bxQbIhiF7nxjcfZneWh7lwaRxt88Olq2Xy61d8o1m7Emn/cocxELWutF4l
	 HSgrsc8hPqCmuHTCkCOqIsMPJhVb/S4amEQOz5DDy3nQ8k2yyUrYO9AQoBLvW5R08OlxH
	 uAZlxZHnaMP4mEvmwpC31q7BSGlQ3XVoAEFVhgc5DYQr1PGWsFz75BeVEX0Q8OPAfhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991770;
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
	bh=kRmd4eAm6ip7J6Zcfdsj6kyyIS6YzOld0txUclLChkk=;
	b=P4sRDCyJJA3kod6xhFjopvYNtIdgRPEqh7z/Frgmyq/TNTnTx7iVW5sdJbuxFB3S1XCj
	 NtDaPDR+FhCAjXy8ztsgXKsPbL0LXJ2OBUm1Ow3Na+0m/AQ0n384E3e5Ac93f70Ls9ua/
	 NMkQA5RW6WIehj+DRXs3TwMAMOyhFUmt7iHysBlwFBvyvfi8TD64E2upY8S5cdHVLuSSz
	 dcMLDwUvyjbuZi2rlHWSwQdvKkhBshVZCDTEjTCvIBLF2Bgzz42IAGnS2Tgpa6nej9LBR
	 FG7mCE6wpr56SG13vFg3X14KPe5zLiJ1bdWhNVE4iVdnxOrES9yIgh7WulBUy+4NJSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bts+6LSo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012058.outbound.protection.outlook.com [52.101.43.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C6F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C6F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bts+6LSo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZkrYDw12eQwiRpKBtwKRhdUReKln+KRNTiDRRzLAMUd6A5IjC5VcwQbGf49IJpetPC7f3GV4d5Blh5609ZodGT5f6QFZol4WirFlgMT88DdlreIIPtPPPX7wnFj9wTD11MjPOkn63O3a9kxRpLbEr/pIKkqfxMMVr1pJdxeJzFsFrQu1+us9gvu7/4QGIvXFlHcwW4KMYnsHm8WJzWoBE5SQD+R5oM/+O92XdONavGsZ8942BAwTG2oucSMtAd4BXdVKjRANHpOVmfmzVckNAAIWl6F0mcmcJ+quq4NJXn5W+zgSbY4ltqrW5Ul1E5apRJFpbJJlwVy7KdTsHn17Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kRmd4eAm6ip7J6Zcfdsj6kyyIS6YzOld0txUclLChkk=;
 b=r0NRLeFbiCYMvLOd8AFFqL8b3cc3vgz95r1hPTu25eko1cWvUedWR9YssWHVdXMlr5n03V+vOEIOs1Pznbtck6bcud/U8PIayHzwGQ+L9d6oHcumnPytMLgTTfkgtOd0DkRS7A/WrgllVNnqz0r653EOVMkVGkvumzzNavZukY7d4gzHpFU6HY855r/RRycMUHdoKobazisPSOkHTgufSwaccakjtKGLDIMYTcpdQWl0EuhFehLE2wD5ltF5lccowXeTrBrfIVa1j7Cr72vmcGmZBL7JwPXR1M9QODf4G4LSYniVOpcN9kLmUSprMUDFnt2p75BGBA6mdxHwX7XP0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kRmd4eAm6ip7J6Zcfdsj6kyyIS6YzOld0txUclLChkk=;
 b=Bts+6LSoc2IMZ8BnOt8duJ3G43EyVUg9ouDtGbOpvxpaX9lCqDVTGt4zXcZ2llp9NyHML3N079NDYYXLyhFfIWVQSHdaFhDSsUAX7BBWpeXwi7NZxlERGG18vYf7EK5ksuDf27p52ISzGgBsTvPzf3OvpPnnbLjs3CU71vzVy7I=
Received: from CYXPR03CA0055.namprd03.prod.outlook.com (2603:10b6:930:d1::22)
 by IA1PR12MB7591.namprd12.prod.outlook.com (2603:10b6:208:429::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 22:36:04 +0000
Received: from CY7PEPF000000F6.namprd05.prod.outlook.com
 (2603:10b6:930:d1:cafe::a6) by CYXPR03CA0055.outlook.office365.com
 (2603:10b6:930:d1::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:36:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F6.mail.protection.outlook.com (10.167.247.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:36:04 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:35:59 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 20/27] x86/shstk: Disable kenrel shadow stack when CPU is offlined
Date: Sun, 29 Nov 2026 22:29:45 +0000
Message-ID: <20261129222953.9124-21-kprateek.nayak@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129222953.9124-1-kprateek.nayak@amd.com>
References: <20261129222953.9124-1-kprateek.nayak@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F6:EE_|IA1PR12MB7591:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a32d03c-5da1-49eb-3f79-08df4e6926e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	9BYyj/9Jd5DMfBvKfuQl8X2zoDyh5wpC04UUzrHtCwU9u96HIUnrov22xDWo/BIPyoe/T51HEtXMz8uR9LAQWpRbt9XenzmHOrhmrYV+QmbkhF17JhlcnmtqwogeTh+//2Vxlk0jn/3gBWxrmwj9fS7dF8iwOqeYAOhsdwf3TgPLF1Sv7KqPxNKMTn4WD6bsUuM8ivnv/PwS2jl0GiYLSAY9pT7QDV5IkY7LG+XoAg5s25lAkj6bV/W9uibW88LpgTKSgmOjs5IzU+KCnFscLwLrmVQTCO/CjOh0yIMyznymlVheBL55MRXV3ehB3hnRuQGIqezUsHI987UsWB2nHZ2LhupPUGC6rWx2TM4fKXSdduqRKtstJU+EGUQzx3rIzgnkiK/lv0e06SM5GeMV2agwB6nNulEXs8wRpjnEIOYzGd1Uhq4syhxeToN9W1kOyyUM28kCO8v3KNXb5KxQVYSt1Fit7LrJvyKl2BAqsWTFq6PilHBSttKimWp0iOlMpsE+hWX0ddtRgfP6Emf0/CNDCMg1PW/wnlxSv4E8b5f55NJC0drqCy6gnzXiLZlC98rLyuv2+vRvuRoP9QjBmJFmFpY140TKnYlEyL6PqpjwGTnQKdy1wAv9vN8+DdPfphxAgBOcJnCkiOu8syZhW8jwXRQLk5NxNjiU/gU9KqDGfHgPfAMf2P6FrEHExRg3aI/9d13kGbMEMcB0tfxFLg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZUkIbr3Y12hb4XPqseJbkZe1jTcLlLvGUstIFY/dGOD46Wi8xHe30vTTgP8j5QjSBsompRJZW5/F2mQLsNa6a4SyxQYfx6t8PM/Ap1a423qUEXrp9NoMPVM0AVmgkKtaIAi/iK3L5/Vu2e6WdHPxNjQ43UJbF7SEp0Pu98z5zxDptZ/1rfk6siuDQ9Egyq7t7TyUlsK2PFMHyUZJBTN+Q8AhgdTCCTkDiShvpfUiB4l0RIPFG8xElpONcX+8idZTc4S4+brq3RpdZw+NorDl/NiNLhmjoX6q2puNt7dWYp0puJiZYv1SG9qeGIE/RsOQp4rTL6dfxFZfIG99/96mz2YAetKY42G73KlEAToUnHmiVqJQYcTXpasqpEEDhUkZ1yyd/F+Bwu9hYOr9QImmGERDoyc0pHKZOpCeGKDCmm6hCo2+UqbrQbCdtRMJbukF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:36:04.0042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a32d03c-5da1-49eb-3f79-08df4e6926e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7591

Once the CPU is marked dead, disable kernel shadow stacks just before
the play_dead() noreturn function.

A subsequent online will setup the shadow stack again from
start_secondary. This prepares the hotplug path for subsequent suspend
resume / hibernation handling.

disable_kernel_shstk() is proactively made to push a restore token on
top of the shadow stack and return the pointer just below to allow for
error handling on the hibernation restore path if the switching to saved
image fails.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/include/asm/cpu.h | 40 ++++++++++++++++++++++++++++++++++++++
 arch/x86/kernel/smpboot.c  |  1 +
 2 files changed, 41 insertions(+)

diff --git a/arch/x86/include/asm/cpu.h b/arch/x86/include/asm/cpu.h
index 5f2e5b150b61..e9b0907b1a2b 100644
--- a/arch/x86/include/asm/cpu.h
+++ b/arch/x86/include/asm/cpu.h
@@ -79,6 +79,9 @@ extern void prep_kernel_shadow_stack(struct task_struct *tsk,
  */
 static __always_inline void enable_kernel_shstk(unsigned long shstk_top)
 {
+	if (!cpu_feature_enabled(X86_FEATURE_KERN_SHSTK))
+		return;
+
 	asm volatile ("rdmsr\n"
 		      "orl %1, %%eax\n"
 		      "wrmsr\n"
@@ -92,6 +95,38 @@ static __always_inline void enable_kernel_shstk(unsigned long shstk_top)
 		      : "eax", "edx", "cc", "memory");
 }
 
+/*
+ * This function should always be inlined. disable_kernel_shstk()
+ * returns the token to shstk_top that can be supplied later to
+ * enable_kernel_shstk() for error handling such that shadow stack
+ * can be re-enabled in the same function. Used for hotplug and
+ * and suspend-resume / hibernation.
+ */
+static __always_inline unsigned long disable_kernel_shstk(void)
+{
+	unsigned long ssp = 0, tok;
+
+	if (!cpu_feature_enabled(X86_FEATURE_KERN_SHSTK))
+		return ssp;
+
+	asm volatile ("rdsspq %0\n"
+		      "test %0, %0\n"
+		      "jz 1f\n"
+		      "lea 1(%0), %1\n"
+		      "wrssq %1, -8(%0)\n"
+		      "rdmsr\n"
+		      "andl %3, %%eax\n"
+		      "wrmsr\n"
+		      "1:"
+		      : "+r" (ssp),
+		        "=&r" (tok)
+		      : "c" (MSR_IA32_S_CET),
+			"i" (~(u32)(CET_SHSTK_EN | CET_WRSS_EN))
+		      : "eax", "edx", "cc", "memory");
+
+	return ssp;
+}
+
 /*
  * Setup the shadow stack for this CPU.
  *
@@ -121,6 +156,11 @@ static __always_inline void cpu_setup_kernel_shstk(bool boot_cpu)
 
 #else /* !CONFIG_X86_KERN_SHADOW_STACK */
 
+static inline void enable_kernel_shstk(unsigned long shstk_top) { }
+static inline unsigned long disable_kernel_shstk(void)
+{
+	return 0;
+}
 static inline void cpu_setup_kernel_shstk(bool boot_cpu) { }
 
 #endif /* CONFIG_X86_KERN_SHADOW_STACK */
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index 6ff2730a39c0..afd7c6740ed8 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1510,6 +1510,7 @@ void __noreturn native_play_dead(void)
 
 	play_dead_common();
 	tboot_shutdown(TB_SHUTDOWN_WFS);
+	disable_kernel_shstk();
 
 	/* Below returns only on error. */
 	cpuidle_play_dead();
-- 
2.43.0

