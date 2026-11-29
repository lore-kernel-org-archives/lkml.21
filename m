Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991822;
	b=t3S4GgKmyOzI61Txrvg6YdVskCo4EATZP5Bkkoqd0IVqIg97Wml7aUOWbVMz92wiZ/tW
	 xFOIM4A1XJVB8Kv/2hTwmO584xYg12XzqxjtvrqloFeHLDlXHl9D219laOVhf1ZEiQ7dm
	 T8cGki4c4fGlxGpNELh/2ky9PEGGrcPEcw6Vv84jbqf5XbUhMDZyaPcpp1hLrR5YL2ARa
	 NISYZDJn4CJg97QfQ6edzmLJIrQZm+5+CKzCQHeWEFWCwVr2vprpIQWu1m4eYwJSDUqkW
	 2kUb6KMwhmhqNR8ozARb/PJlfatznodNKUrSTt2Xs79Zh3/cRo4FpQwk9MZR55ALBOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991822;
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
	bh=P1pGM8wn0PZd+6qezYPlm/ulTRwUcAk1HQw8Saosb8M=;
	b=Ft3YxtVIJMPzIolm+/XcH8mp0eImxwk88h/WT4SGHYz6O4jt4WEcQrezkQfA2sISjgXT
	 rgikq24GPZOTTvO5qEvucnWVGTcBURHaICa2TqMSdBqZQ+yNUfjPQFvEkeho5PNeAxLT6
	 NQP3CY+Mm5IHuuAbEqYJn02rh2yhy5ADdA0s75wLFt7BroJqf+LIRJbqyGgSyX8k0IAne
	 Iar8bBRA4i5l/HXz4Q/cv59gevv8k9Cal6qzK19g4e59GxVzbH+2Ky9UTX9MZ8uQvFMt7
	 L8/r9+K4E3HXPEkmiQ1tsV7FCCemcEsLXrIaHHMg9tpSjitjFTEo21DmsMKZyYEI6cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sdGtUT2D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.5
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012005.outbound.protection.outlook.com [52.101.43.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22876606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22876606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sdGtUT2D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YqXIAIT2KriYS8ctmI+H34ZraaMgyzdiJqORUY+psr/fUGPBLZ6aLlpoD6WoINzS1nrxw/cTlj+kgYqvCZkGi/XKLSyUqvq8/TqUv9hs03xjBOCSrc5SBXeFRmcMjAaiAs6ox/A/kao6kSIUX/aFU4dHLssZu4kXIKpvKu7jpQ46YDEdEQlJdzTMYkkD0w8yWXEnpX2/XvbJ7Nz8Ytu5cLuNu3OIK/qrfNRIeA0GGU5X9/Ocq9ZPjzMdii6hTygq4f18Y3gn+DVU2k2Tyf9Jj+pUCmb6PMMPgiSxUQuYT/WDYDxBCEtIxqtM4X4ydph2filx0DoonlFrUDcS8KQssw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P1pGM8wn0PZd+6qezYPlm/ulTRwUcAk1HQw8Saosb8M=;
 b=UKolpJVacEQ/WsXpc3DqaGn6hoAb4CZok0y//WEq0xyHC7Sd2jKWdZx61d/mBY4IGTou1Rc35/4izLeDIAn0SR2PAbrdqSDOq7xXJ99xkkQYPzE390QwRCsMMGRCingEa+g83svjHUdvnpnYTcNywkpGz7bxg36biHmD7DaC3WS9w8YsTroT54vl7D9O5fAf+rBB22MwlLBIvteAgSIVvvhUBASuJdp3dDCIqITWuCA8CCW0C6mwavgZviYkK2LTwgH1C+Qz5LR71pGl9V4xN2NcNMdWbdjMUBIt2ojT1tN8Vn43SG9ta/1MFAO9Q0ox6Q5y77tQPxZdBBevzXNBYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P1pGM8wn0PZd+6qezYPlm/ulTRwUcAk1HQw8Saosb8M=;
 b=sdGtUT2D+IY3PxGFNSatlW5ORfwug6JZ5+mGSoIDIm9w1YDObg4nIQQnUPTHuf5TPTBK5iesCZQmgJrAqDYA17ieJibi+ePxGbB9lHyVwBMh+CoPWYuAR0RmRPuHgveyitpHnoJrcU0zE7fahr8ZF2oLbu0PaLuwSzz8FE/yuMM=
Received: from CY8PR02CA0004.namprd02.prod.outlook.com (2603:10b6:930:4d::21)
 by DS4PR12MB9563.namprd12.prod.outlook.com (2603:10b6:8:282::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:36:57 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:930:4d:cafe::92) by CY8PR02CA0004.outlook.office365.com
 (2603:10b6:930:4d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:36:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:36:56 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:36:51 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 23/27] x86/idt: Map MCE shadow stack and populate the INT_SPP table
Date: Sun, 29 Nov 2026 22:29:48 +0000
Message-ID: <20261129222953.9124-24-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|DS4PR12MB9563:EE_
X-MS-Office365-Filtering-Correlation-Id: 141b0114-bbb9-4c59-01ab-08df4e694655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261022113327099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	7JZ8oVCwNbz3F2oxzyh84zUmFbBZhCuV7a4crXxy4jZwtgpGve2deiA7f1TVCh715pRpIdiZxoGc8IzdsqKBMQkOVyZjurCOCk50GFcpyNTpdcxljjT2+W18WURLisEZI0c2WqYrJRyVPKBWpUxqmUsMmg1qEwntTv1UMPy4ZOfMSxBjddQ9u8Lla+/Hb3w80TokLtipJZcbqAJsuhdmx8rEYUdvYGXLXTnozz8luhPwasdq//FkBw675vvi6ra/KToZXIRv0rnx+UI1l7TpZHGzR8xy4oHrtbL0bGaChdJzc1zGxQq11bjPx9FdzPDE2IaEtdBtFlHjxNPlbFUoeETPFooyQQj1vT9f/deNI3U5tR7/b+jOtY11qIF9DavAkVaYcO1QwHyzoYYuH6MpH1grEbxZQ21O5Srs2TPh9SlM9EYd7yMTcBHAgn9GLu1GNB2U3bMG+etfjhS4XXr2AocLtoyLHcHOwErCcJNgq0nYcmHF1TyZAhnMFucRXuZC9lkJQOLaaiXw4XIxJhIZ5+DISSNWqOvgZYZygkLlfD8eD+OquZo5asvZCc5Np8m6K9T4orloNjaRK7uGfY+IGfNJXjiac5VtpTUwVnZKTj5lRHlDToP7iVzLUvdjClIsBEzfUHBX2K/j8Qs0kJt7W4eLeMbV2xrctgahnDmaQqzoOIOcIimPIE5yXjbnwC6EoRY8QNSSOusFF5FveVjKtA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022113327099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/1TW5sNREJEM6FlWYS+Uf9DuU49xOiZYM8TlxMkls84DcCUhyolvJ7r6VkV5BtG3txbdA3SRFPhrD1x83PaFMhsxVzF9S8+zzqhDoeZ9OVpfZwRqA0oR8TFfd8sRKOKK5o3JQ8msNAWVSj9bVJRvmh4HyfIZvSdkCpZQaVFlnSUVm10GGQ1zkoBdh0HY2PjQjGBuotQdyVuui4xC3a9yoYTYB7o5oVQBnrv6wpQKx6QvBqFn0TKHclk6u5w+85u/lA1juFSXXnrHC3pB6ZvSIzBr1d6iy00UDuMd7yF/C3Z2AObN4vVJ4hWKwchytuaS6EYap1k3B1Zcgci4gYpmrqqlD5HIci4GS+r2h68ep7X2h7tshWYnpL9LrzyKgphmOLCThx34CA9hOGUKSCAq3c/s/1hBI/oYCMBKRUvABpMraxmlg+6c7c+VcOy4Avmj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:36:56.7536
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 141b0114-bbb9-4c59-01ab-08df4e694655
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9563

In preparation for IDT handling of shadow stacks, allocate the MCE
shadow stack too and map it similar to other shadow stack areas on IDT
init path.

IDT systems need a supervisor token to mark shadow stack busy at the top
entry. Use the R/W estacks alias to populate the entry corresponding to
the linear address of the top slot.

IDT systems additionally require populating the INT_SSP table that maps
the shadow stacks to IST gates. Initialize the SSP table in
MSR_IA32_INT_SSP_TAB before enabling shadow stacks.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/include/asm/cpu.h            |  2 ++
 arch/x86/include/asm/cpu_entry_area.h |  2 ++
 arch/x86/include/asm/traps.h          |  1 +
 arch/x86/kernel/idt.c                 | 30 +++++++++++++++++++++++++++
 arch/x86/mm/cpu_entry_area.c          | 27 ++++++++++++++++++++++++
 5 files changed, 62 insertions(+)

diff --git a/arch/x86/include/asm/cpu.h b/arch/x86/include/asm/cpu.h
index e9b0907b1a2b..e8227cc1336b 100644
--- a/arch/x86/include/asm/cpu.h
+++ b/arch/x86/include/asm/cpu.h
@@ -9,6 +9,7 @@
 #include <linux/percpu.h>
 
 #include <asm/ibt.h>
+#include <asm/traps.h>
 #include <asm/msr-index.h>
 #include <asm/thread_info.h>
 #include <asm/special_insns.h>
@@ -150,6 +151,7 @@ static __always_inline void cpu_setup_kernel_shstk(bool boot_cpu)
 	BUG_ON(!tsk->thread.kshstk_ssp);
 	shstk_top = (unsigned long)tsk->thread.kshstk_ssp;
 
+	load_ssp_table();
 	wrmsrq(MSR_IA32_FRED_SSP0, shstk_top);
 	enable_kernel_shstk(shstk_top);
 }
diff --git a/arch/x86/include/asm/cpu_entry_area.h b/arch/x86/include/asm/cpu_entry_area.h
index 676feba17d27..014212159fe5 100644
--- a/arch/x86/include/asm/cpu_entry_area.h
+++ b/arch/x86/include/asm/cpu_entry_area.h
@@ -34,6 +34,7 @@
 	char	DB_shadow_stack[EXCEPTION_SHADOW_STKSZ];	\
 	char	DB_stack[EXCEPTION_STKSZ];			\
 	char	MCE_stack_guard[guardsize];			\
+	char	MCE_shadow_stack[EXCEPTION_SHADOW_STKSZ];	\
 	char	MCE_stack[EXCEPTION_STKSZ];			\
 	char	VC_stack_guard[guardsize];			\
 	char	VC_stack[optional_stack_size];			\
@@ -145,6 +146,7 @@ DECLARE_PER_CPU(struct cpu_entry_area *, cpu_entry_area);
 DECLARE_PER_CPU(struct cea_exception_stacks *, cea_exception_stacks);
 
 extern void setup_cpu_entry_areas(void);
+extern void init_idt_shadows_stacks(unsigned int cpu);
 extern void cea_set_pte(void *cea_vaddr, phys_addr_t pa, pgprot_t flags);
 
 extern struct cpu_entry_area *get_cpu_entry_area(int cpu);
diff --git a/arch/x86/include/asm/traps.h b/arch/x86/include/asm/traps.h
index 3f24cc472ce9..0f99535fe31f 100644
--- a/arch/x86/include/asm/traps.h
+++ b/arch/x86/include/asm/traps.h
@@ -19,6 +19,7 @@ asmlinkage __visible noinstr struct pt_regs *vc_switch_off_ist(struct pt_regs *e
 
 extern int ibt_selftest(void);
 extern int ibt_selftest_noendbr(void);
+extern void load_ssp_table(void);
 
 #ifdef CONFIG_X86_F00F_BUG
 /* For handling the FOOF bug */
diff --git a/arch/x86/kernel/idt.c b/arch/x86/kernel/idt.c
index 90a22e24a9eb..85aaf841f813 100644
--- a/arch/x86/kernel/idt.c
+++ b/arch/x86/kernel/idt.c
@@ -180,10 +180,40 @@ static struct desc_ptr idt_descr __ro_after_init = {
 	.address	= (unsigned long) idt_table,
 };
 
+#define INT_SSP_TABLE_SIZE	8
+
+struct int_ssp_table {
+	unsigned long	*int_ssp[INT_SSP_TABLE_SIZE];
+};
+
+static DEFINE_PER_CPU(struct int_ssp_table, ssp_table);
+
+#define load_int_ssp_table(_vec)								\
+	do {											\
+		unsigned long *__shstk = (unsigned long *)__this_cpu_shadow_top_va(_vec);	\
+		table->int_ssp[IST_INDEX_ ##_vec + 1] = __shstk - 1;				\
+	} while(0)
+
+void load_ssp_table(void)
+{
+	struct int_ssp_table *table = this_cpu_ptr(&ssp_table);
+
+	if (cpu_feature_enabled(X86_FEATURE_FRED))
+		return;
+
+	load_int_ssp_table(DB);
+	load_int_ssp_table(NMI);
+	load_int_ssp_table(DF);
+	load_int_ssp_table(MCE);
+
+	wrmsrq(MSR_IA32_INT_SSP_TAB, (u64)table->int_ssp);
+}
+
 void load_current_idt(void)
 {
 	lockdep_assert_irqs_disabled();
 	load_idt(&idt_descr);
+	init_idt_shadows_stacks(smp_processor_id());
 }
 
 #ifdef CONFIG_X86_F00F_BUG
diff --git a/arch/x86/mm/cpu_entry_area.c b/arch/x86/mm/cpu_entry_area.c
index 7c1f04e7651a..f182e2f82f12 100644
--- a/arch/x86/mm/cpu_entry_area.c
+++ b/arch/x86/mm/cpu_entry_area.c
@@ -167,6 +167,29 @@ static void __init percpu_setup_exception_stacks(unsigned int cpu)
 	cea_map_stack(DB,  shadow_stack, PAGE_KERNEL_SHSTK);
 	cea_map_stack(NMI, shadow_stack, PAGE_KERNEL_SHSTK);
 	cea_map_stack(DF,  shadow_stack, PAGE_KERNEL_SHSTK);
+	cea_map_stack(MCE, shadow_stack, PAGE_KERNEL_SHSTK);
+}
+
+#define shstk_get_top_slot(ptr, stack)				\
+	(unsigned long *)((u8*)(ptr)->stack## _shadow_stack +	\
+			  EXCEPTION_SHADOW_STKSZ) - 1
+
+#define cea_init_shadow_stack(name) do {						\
+		unsigned long *estacks_alias = shstk_get_top_slot(estacks, name);	\
+		unsigned long *cae_alias = shstk_get_top_slot(&cea->estacks, name);	\
+		*estacks_alias = (unsigned long)cae_alias;				\
+	} while (0)
+
+void init_idt_shadows_stacks(unsigned int cpu)
+{
+	struct exception_stacks *estacks = per_cpu_ptr(&exception_stacks, cpu);
+	struct cpu_entry_area *cea = get_cpu_entry_area(cpu);
+
+	/* Map the per-CPU exception shadow stacks: */
+	cea_init_shadow_stack(DB);
+	cea_init_shadow_stack(NMI);
+	cea_init_shadow_stack(DF);
+	cea_init_shadow_stack(MCE);
 }
 #else
 static void __init percpu_setup_exception_stacks(unsigned int cpu)
@@ -176,6 +199,10 @@ static void __init percpu_setup_exception_stacks(unsigned int cpu)
 	cea_map_percpu_pages(&cea->doublefault_stack,
 			     &per_cpu(doublefault_stack, cpu), 1, PAGE_KERNEL);
 }
+
+void init_idt_shadows_stacks(unsigned int cpu)
+{
+}
 #endif
 
 /* Setup the fixmap mappings only once per-processor */
-- 
2.43.0

