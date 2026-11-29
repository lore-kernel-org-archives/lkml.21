Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991527;
	b=aTNpiGr1XNNlHRvkMtzePC9o1qZby2Fitds8GBRJvY4ENberD70TwIlGpwFo3Fl5qBic
	 DCCGZLJe0Ke8zMV/fDOL5OpOgJgKKpyCeRMfiZV4VugM3AbXCVSmP5PugxifzBfixfddf
	 ghZE7vNaKQDFtn4CFeAPtVTSTBMbNcNuvNnrN4zqO0yTmEcZk14S+ph0t96eyn5R1GXQN
	 cTFGZ4PF1l64JuOk0ZRtSII+jOVozHvuSOmVszHlanaFWwhLQvNrf7X7Uk4OWQb2X439p
	 nyNnbdMpWGcHr8ZeUbmMREwrnQlMVhbQ4CqMtH2Qxfjzz/B2z6o7xqXaufG2ncXZvdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991527;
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
	bh=v021QjE9nkMiGe/wC7norNrYg4i+MGu2FfpwFJ8aZJk=;
	b=ApkBQr4ZEZ1jPOsCS8+B3fe71d35ck5PERDwLO1tDqKp5KaqB+g8Qiyt68aZif0OuidU
	 1hJZ6AhOJPwXBE9Ww5ibc0Pdxw/7TwNLxR8H7v7KF8cHZMeZ30xivuLHZstJxDnEkRMZo
	 TX0yTCM+tKUns5mzpIc2pckqG2wqek27rtNBZRCDwt8o0b6PE/gPwISf8feGVMYSEbzic
	 0nJv061FOSSWE8f8mf/KWPqWY2FUiFDxSPxgnSXTbA0llTGohA+7J8xnp7vFIlwybvbLe
	 fG3OZXsGLms9gPWr3zvvfAyKaGDQ6YRQAsgiubj6oVrU25woEcVxybAUMsGRrVfaxag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OdpR4m5H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.25
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012025.outbound.protection.outlook.com [52.101.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24806606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24806606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OdpR4m5H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TN/AVZRVT/9TccoMIUlXtkiu0Z0d9ojnyP6/Gk54VLRREjlfg5jmpDepPVhE4rmjozf1wfnutLddp0B86VeOKxirD5pbRwqGKPc/WbRlua6meNJccEQGDLg38Yfda1nhM74LLJbqG3nAdDesO0RVQBw9lwZnGjHn2M7cPo/u2behQZYSncKPrm2hGFY+ScDgb6P/xww5lQ3xE+oQOydQnqV9RfCCWOBc9EDewhLNcg7EHPfiX0vJoLF2JBWEBYJM+FZRb+UHiWLMelu4FPa+5+GOhAKg3X58uoPgG3aMG62oVoLzL7Bafx5EvgrtZFsLxc3q5Zoa3RYK0ySHiNMtlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v021QjE9nkMiGe/wC7norNrYg4i+MGu2FfpwFJ8aZJk=;
 b=Nx+bU6+pgiaAkwyOitUslzDlHnVqGHvVvNEb53tvxc7EYp8bkVLS1tbpWeGNbGcO3HGGcBxrrz00yJHCMHiRssglvGJycYYvNg6bAGkqUrYI/QmpxNEdjz/sLVSWibKPyNImpZjcYOdkvm26mkHE5DiHTc6DZQMnJHAdRKLhBMcWYYdKdSugnI8xni8EXdHwq0S52w/cxvyrJK30wqz6f/iUPGLO/CYE8qyFej+h0a6C0v8qmYeRv/8gKE/FY3anxcY1pbhwxHagcudiBIxY0UAqih+ZUMrnBjZc9b4t4NXaWxsCs5qL2MCSy8cis1wrwzE0xiD1ARcSmmCC8rmXuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v021QjE9nkMiGe/wC7norNrYg4i+MGu2FfpwFJ8aZJk=;
 b=OdpR4m5HwOMN83agAT8khkPoVk6t/YkyMqoS6SugZyh2LcHSHwFf5+ITTH016G+CNe7ALSO4G01yYS7q6KVz/oiVl1SVH2qxfdlh0vjL1FZ3HcJCQ1lGUEBrs1NeRjGRSpFjs7H7n/whIkx+5OgwVBWN9LYf+cFbzH11HKnLl8c=
Received: from CH2PR11CA0008.namprd11.prod.outlook.com (2603:10b6:610:54::18)
 by CY8PR12MB7123.namprd12.prod.outlook.com (2603:10b6:930:60::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sun, 29 Nov
 2026 22:31:59 +0000
Received: from CH7PEPF0000001B.namprd21.prod.outlook.com
 (2603:10b6:610:54:cafe::64) by CH2PR11CA0008.outlook.office365.com
 (2603:10b6:610:54::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:31:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001B.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Sun, 29 Nov 2026 22:31:58 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:31:54 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 06/27] x86/process: Initialize and enable kernel shadow stack at boot
Date: Sun, 29 Nov 2026 22:29:31 +0000
Message-ID: <20261129222953.9124-7-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001B:EE_|CY8PR12MB7123:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dd1e203-e25e-4740-545a-08df4e6894ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|36860700016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|18092099006|18002099003|22082099003|3023799007|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003|261021121427099003|261102123227099003|261022115727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	HaWzHSl1GMwl3lRzCNXJIzBI1jsFgCJEoC4xLaVtuhu3Aegmtx8yIK1LDUlOBcXh2jq9OngTRboFVEfpzYtdE5xoho2LvudXNGB5lZ3AhkwR3mXo5esa30CTHMLHpCH4TgbjG+msj7MWz5Aylm863tK4Y0YWPJWxziqCLHES9BRG50DsY+xByhUtJoXWC9dDKVuETgt33wPBdwZmo/06AF8+1EG1zIvbHMx9RRUqVLl2LIFCnBDxCBOqkyHr1QGdJ58BzS/8Eeh0RLnmotUVEjchQRt8ySicya8/XVH9DfyQ+VM3MjjBwCfwsjKMPnApg4Exrn3IWDd+/xwIRBmEkyfsUhZVSZSdVliuKq5yFfbXFt2BY1kcBdoeQ0JZtTSsbhgCTYyuJeyPTD8Q/RIqjv9knUSzNIvqKY1NQs0bg8TiQGxvvia2F+n3bivcSISCFZkfyrQhGQe2RGcIu00DmEZLIaHKrhKC6+eJZ8AeoKtilkA1SShvcopnn0qTyBz/EEntApF6eWdCTlBk4/qP/s5hhHoCIn2Rg8s60wbnF80uv54Q/s2l7NomTZ2hOTeHv+wH6zJz91tcaiTugnCKZ6jBaJdXuwSy9Z1kLtkfOZ8avUMmHLPjAUwNBCqxjXnu7nkvtS8JLmhx84UWvXUp2korHpNkNtS00DIfqo8adKaQi6vRSXTwfMS5P6kWTNR2qnGO1nnFlLwzK5JmBBj6rA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(18092099006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IF4WpBR0UKdO1E4KMyPAeI+7rdlkKPwDRHhxBkmaiRvc15vNCLt99Gwo8yBJ3eCbxxmsGR/xTJtzh2SgYRtVmV+d7EEF1beN1e00d08XXrslm6ZcJjnpO25pNDwNIM3OiqMkBc67jFqdJHkDRtLAF+SX+OYgVWh8KwvmpmXWxAfxntLHTOeHHWEFSRqaEQttk+f80D6+04cTfwvSqyHhd05CNPAkRePva89zISY6lFrXOVVLWUcgugeIT4bvnAk/O8VQhnqYfGa5fY9iiMHJbi+j2JuqlucfQ6r1NxGULZrpaHykDrSnm6Amm5Wiq7QeIG0IIuN7W+igaQdm7yCN/e0DXEgZMPh7CG1cv5ukp7+LxquOQNohLPn8JjpjiB28mCgRZYUhH+g/jk8mIq4Ft0GHWXfp/j7AqN+WcC56FZS6gdFLKGNcs1jYsbXrQrN/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:31:58.7399
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dd1e203-e25e-4740-545a-08df4e6894ab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7123

Current scheme of dynamically toggling shadow stacks at context-switch
is heavy handed and unnecessary if all tasks start off with kernel
shadow stack initialized before the CPU can context-switch.

Initialize forked task with a restore token and enable shadow stacks
early into the boot after the CPU has been identified and feature flags
are patched.

This gets us the simple pattern for SSP handling at context-switch of:

  rstorssp -8(%rax)
  saveprevssp

The init_task has its shadow stack data mapped into the kernel image
and needs the CPA helper to change it to RO mapping unlike AP which goes
via copy_process() and has its shadow stack area vmalloced.

The first context switch is only possible after BSP has patched
alternatives and it is safe to patch out the shadow stack handling in
the switch path.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/entry/entry_64.S     | 88 ++++-------------------------------
 arch/x86/include/asm/cpu.h    | 62 ++++++++++++++++++++++++
 arch/x86/kernel/cpu/common.c  |  2 +
 arch/x86/kernel/process.c     | 54 ++++++++++++++++-----
 arch/x86/kernel/smpboot.c     |  2 +
 arch/x86/kernel/vmlinux.lds.S |  8 ++++
 arch/x86/mm/pat/set_memory.c  | 17 +++++++
 7 files changed, 141 insertions(+), 92 deletions(-)

diff --git a/arch/x86/entry/entry_64.S b/arch/x86/entry/entry_64.S
index 6d5c09cb9680..c255722cd66d 100644
--- a/arch/x86/entry/entry_64.S
+++ b/arch/x86/entry/entry_64.S
@@ -170,83 +170,14 @@ SYM_INNER_LABEL(entry_SYSRETQ_end, SYM_L_GLOBAL)
 	int3
 SYM_CODE_END(entry_SYSCALL_64)
 
-.macro SAVE_KERNEL_SHADOW_STACK
+.macro SWITCH_KERNEL_SHADOW_STACK
 #ifdef CONFIG_X86_KERN_SHADOW_STACK
-	/* kshstk_ssp==0 means no kernel shadow stack, skip handling */
-	cmpq	$0, TASK_thread_kshstk_ssp(%rdi)
-	je	.Lprev_no_shstk\@
-	rdsspq	%rax
-	movq	%rax, TASK_thread_kshstk_ssp(%rdi)
-.Lprev_no_shstk\@:
-#endif
-.endm
-
-.macro ENABLE_KERNEL_SHADOW_STACK
-	movl	$MSR_IA32_S_CET, %ecx
-	rdmsr
-	orl	$(CET_SHSTK_EN | CET_WRSS_EN), %eax
-	wrmsr
-.endm
-
-.macro DISABLE_KERNEL_SHADOW_STACK
-	movl	$MSR_IA32_S_CET, %ecx
-	rdmsr
-	andl	$~(CET_SHSTK_EN | CET_WRSS_EN), %eax
-	wrmsr
-.endm
-
-/*
- * Clobbers rax, rcx, rdx, r8, r9. rdi/rsi must survive for the rest
- * of __switch_to_asm.
- *
- * Dumb and slow. Always does WRMSR, regardless of if changes need to
- * be made.
- */
-.macro LOAD_KERNEL_SHADOW_STACK
-#ifdef CONFIG_X86_KERN_SHADOW_STACK
-	movq	TASK_thread_kshstk_ssp(%rsi), %r8
-	testq	%r8, %r8
-	jz	.Lnext_no_shstk\@
-
-	ENABLE_KERNEL_SHADOW_STACK
-
-	/*
-	 * This should be just a:
-	 *
-	 * 	rstorssp
-	 * 	saveprevssp
-	 *
-	 * sequence. But, currently, the previous task might not
-	 * have a valid SSP, like the init_task. This needs fixing.
-	 * But, for now, just hack a Prev-SSP token in.
-	 *
-	 * The right fix is to give all tasks a valid SSP universally
-	 * and then initialize the token once at task creation time,
-	 * probably near the spot that ret_from_fork_asm is also
-	 * written to the shadow stack.
-	 */
-	leaq	-8(%r8), %r9
-	movq	%r8, %rax
-	/*
-	 * Set type=0. Indicates a "Restore token" to satisfy RSTORSSP:
-	 * Set mode=1. Indicates 64-bit mode.
-	 * */
-	orq	$SHSTK_TOKEN_MODE64, %rax
-	wrssq	%rax, (%r9)
-
-	rstorssp (%r9)
-
-	/*
-	 * Discard the Previous-SSP token left by RSTORSSP.
-	 *
-	 * This will go away once SAVEPREVSSP is being used properly.
-	 */
-	movl	$1, %eax
-	incsspq	%rax
-	jmp	.Lshstk_done\@
-
-.Lnext_no_shstk\@:
-	DISABLE_KERNEL_SHADOW_STACK
+	ALTERNATIVE "jmp .Lshstk_done\@", "", X86_FEATURE_KERN_SHSTK
+	rdsspq	%rbx
+	movq	%rbx, TASK_thread_kshstk_ssp(%rdi)
+	movq	TASK_thread_kshstk_ssp(%rsi), %rbx
+	rstorssp -8(%rbx)
+	saveprevssp
 .Lshstk_done\@:
 #endif
 .endm
@@ -273,7 +204,7 @@ SYM_FUNC_START(__switch_to_asm)
 	movq	%rsp, TASK_threadsp(%rdi)
 	movq	TASK_threadsp(%rsi), %rsp
 
-	SAVE_KERNEL_SHADOW_STACK
+	SWITCH_KERNEL_SHADOW_STACK
 
 #ifdef CONFIG_STACKPROTECTOR
 	movq	TASK_stack_canary(%rsi), %rbx
@@ -289,9 +220,6 @@ SYM_FUNC_START(__switch_to_asm)
 	 */
 	FILL_RETURN_BUFFER %r12, RSB_CLEAR_LOOPS, X86_FEATURE_RSB_CTXSW
 
-	/* Note that this clobbers tons of stuff: */
-	LOAD_KERNEL_SHADOW_STACK
-
 	/* restore callee-saved registers */
 	popq	%r15
 	popq	%r14
diff --git a/arch/x86/include/asm/cpu.h b/arch/x86/include/asm/cpu.h
index 01313070b2da..5f2e5b150b61 100644
--- a/arch/x86/include/asm/cpu.h
+++ b/arch/x86/include/asm/cpu.h
@@ -9,6 +9,9 @@
 #include <linux/percpu.h>
 
 #include <asm/ibt.h>
+#include <asm/msr-index.h>
+#include <asm/thread_info.h>
+#include <asm/special_insns.h>
 #include <asm/cpuid/leaf_types.h>
 
 #ifndef CONFIG_SMP
@@ -62,6 +65,65 @@ static inline void init_ia32_feat_ctl(struct cpuinfo_x86 *c) {}
 
 extern __noendbr void cet_disable(void);
 
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+
+extern int set_init_task_shstk_attr(struct task_struct *tsk);
+extern void prep_kernel_shadow_stack(struct task_struct *tsk,
+				     unsigned long ret_addr,
+				     bool base_configured);
+
+/*
+ * This function should always be inlined. cpu_setup_kernel_shstk()
+ * soes not unwind the full stack and the shadow stack is only capable
+ * of handling a single unbalanced ret to _RET_IP_ of setup.
+ */
+static __always_inline void enable_kernel_shstk(unsigned long shstk_top)
+{
+	asm volatile ("rdmsr\n"
+		      "orl %1, %%eax\n"
+		      "wrmsr\n"
+		      "rstorssp	-8(%2)\n"
+		      "incsspq %3\n"
+		      :
+		      : "c" (MSR_IA32_S_CET),
+			"i" ((u32)(CET_SHSTK_EN | CET_WRSS_EN)),
+			"r" (shstk_top),
+			"r" (1ULL)
+		      : "eax", "edx", "cc", "memory");
+}
+
+/*
+ * Setup the shadow stack for this CPU.
+ *
+ * Note: The shadow stack is setup in a way that it can handle at
+ * most one retun to _RET_IP_. The expectations is that the caller
+ * returns to an noreturn function that sets up the idle task.
+ */
+static __always_inline void cpu_setup_kernel_shstk(bool boot_cpu)
+{
+	struct task_struct *tsk = current;
+	unsigned long shstk_top;
+
+	if (!cpu_feature_enabled(X86_FEATURE_KERN_SHSTK))
+		return;
+
+	prep_kernel_shadow_stack(tsk, _RET_IP_, !boot_cpu);
+	if (boot_cpu)
+		BUG_ON(set_init_task_shstk_attr(tsk));
+
+	/* All taks must have a valid shadow stack. */
+	BUG_ON(!tsk->thread.kshstk_ssp);
+	shstk_top = (unsigned long)tsk->thread.kshstk_ssp;
+
+	wrmsrq(MSR_IA32_FRED_SSP0, shstk_top);
+	enable_kernel_shstk(shstk_top);
+}
+
+#else /* !CONFIG_X86_KERN_SHADOW_STACK */
+
+static inline void cpu_setup_kernel_shstk(bool boot_cpu) { }
+
+#endif /* CONFIG_X86_KERN_SHADOW_STACK */
 struct cpu_signature;
 
 void intel_collect_cpu_info(struct cpu_signature *sig);
diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index b8b9364754e7..370a4301c55d 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -2648,6 +2648,8 @@ void __init arch_cpu_finalize_init(void)
 
 	alternative_instructions();
 
+	cpu_setup_kernel_shstk(true);
+
 	if (IS_ENABLED(CONFIG_X86_64)) {
 		USER_PTR_MAX = TASK_SIZE_MAX;
 
diff --git a/arch/x86/kernel/process.c b/arch/x86/kernel/process.c
index b5dd664c78c9..7b3a9f112451 100644
--- a/arch/x86/kernel/process.c
+++ b/arch/x86/kernel/process.c
@@ -167,13 +167,16 @@ __visible void ret_from_fork(struct task_struct *prev, struct pt_regs *regs,
 	syscall_exit_to_user_mode(regs);
 }
 
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+
 /*
  * The goal here is to build a shadow stack for the new thread. It
  * just needs to survive the first RET from ret_from_fork_asm().
  */
-static void prep_kernel_shadow_stack(struct task_struct *tsk)
+void prep_kernel_shadow_stack(struct task_struct *tsk,
+			      unsigned long ret_addr,
+			      bool base_configured)
 {
-#ifdef CONFIG_X86_KERN_SHADOW_STACK
 	unsigned long *ss_top_slot;
 	u8 *shstk_base_writable;
 	u8 *shstk_base_vmap;
@@ -183,24 +186,49 @@ static void prep_kernel_shadow_stack(struct task_struct *tsk)
 		return;
 
 	/* Start with the shadow stack permission mapping: */
-	shstk_base_vmap = &task_thread_union(tsk)->stacks.shadow_stack[0];
+	shstk_base_vmap = task_thread_union(tsk)->stacks.shadow_stack;
 
-	/* Walk the page tables and find the direct map alias of the sshstk */
-	shstk_base_writable = page_address(vmalloc_to_page(shstk_base_vmap));
+	/*
+	 * Walk the page tables and find the direct map alias of the sshstk
+	 * if permissions are already configured. Otherwise, use the
+	 * base vmap as is since it is writable as is the case of init_task.
+	 */
+	shstk_base_writable = (base_configured) ?
+			      page_address(vmalloc_to_page(shstk_base_vmap)) :
+			      shstk_base_vmap;
 
 	/* Point at the end of the shadow stack: */
 	ss_top = shstk_base_writable + TASK_SHADOW_STACK_SIZE;
 	/* Back up one ulong from the end to write the first return pointer: */
 	ss_top_slot = (unsigned long *)ss_top - 1;
 
-	/* Write the return address for the first RET: */
-	*ss_top_slot = (unsigned long)ret_from_fork_asm;
+	/*
+	 * Write the return address for the first RET: and point the task's
+	 * kshstk_ssp to the top slot.
+	 */
+	*ss_top_slot = (unsigned long)ret_addr;
+	tsk->thread.kshstk_ssp = task_shstk_top(tsk) - sizeof(unsigned long);
 
-	// Needs helper?
-	tsk->thread.kshstk_ssp = shstk_base_vmap + TASK_SHADOW_STACK_SIZE - sizeof(unsigned long);
-#endif
+	/*
+	 * Back up one more frame and write the token for rstorssp when this
+	 * shadow stack switches in. this token will be consumed when this
+	 * shadow stack is toggled busy.
+	 */
+	ss_top_slot -= 1;
+	*ss_top_slot = (unsigned long)tsk->thread.kshstk_ssp | SHSTK_TOKEN_MODE64;
+}
+
+#else /* !CONFIG_X86_KERN_SHADOW_STACK */
+
+static void prep_kernel_shadow_stack(struct task_struct *tsk,
+				     unsigned long ret_addr,
+				     bool base_configured)
+{
 }
 
+#endif /* CONFIG_X86_KERN_SHADOW_STACK */
+
+
 int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 {
 	u64 clone_flags = args->flags;
@@ -209,6 +237,7 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 	struct inactive_task_frame *frame;
 	struct fork_frame *fork_frame;
 	struct pt_regs *childregs;
+	unsigned long ret_addr;
 	unsigned long new_ssp;
 	int ret = 0;
 
@@ -216,10 +245,11 @@ int copy_thread(struct task_struct *p, const struct kernel_clone_args *args)
 	fork_frame = container_of(childregs, struct fork_frame, regs);
 	frame = &fork_frame->frame;
 
+	ret_addr = (unsigned long) ret_from_fork_asm;
 	frame->bp = encode_frame_pointer(childregs);
-	frame->ret_addr = (unsigned long) ret_from_fork_asm;
+	frame->ret_addr = ret_addr;
 	p->thread.sp = (unsigned long) fork_frame;
-	prep_kernel_shadow_stack(p);
+	prep_kernel_shadow_stack(p, ret_addr, true);
 	p->thread.io_bitmap = NULL;
 	clear_tsk_thread_flag(p, TIF_IO_BITMAP);
 	p->thread.iopl_warn = 0;
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index ba01a9e919b7..6ff2730a39c0 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -189,6 +189,8 @@ static void ap_starting(void)
 	/* Save the processor parameters. */
 	identify_secondary_cpu(cpuid);
 
+	cpu_setup_kernel_shstk(false);
+
 	/*
 	 * The topology information must be up to date before
 	 * notify_cpu_starting().
diff --git a/arch/x86/kernel/vmlinux.lds.S b/arch/x86/kernel/vmlinux.lds.S
index 2438b89a4620..3aff2d25ba98 100644
--- a/arch/x86/kernel/vmlinux.lds.S
+++ b/arch/x86/kernel/vmlinux.lds.S
@@ -185,6 +185,14 @@ SECTIONS
 		/* init_task */
 		INIT_TASK_DATA(THREAD_SIZE)
 
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+		/*
+		 * The rest of init_thread_union: init_task's shadow stack,
+		 * i.e. thread_union.stacks.shadow_stack[].
+		 */
+		. += TASK_SHADOW_STACK_SIZE;
+#endif
+
 		/* equivalent to task_pt_regs(&init_task) */
 		__top_init_kernel_stack = __end_init_stack - TOP_OF_KERNEL_STACK_PADDING - PTREGS_SIZE;
 
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index 4652487b5572..7258514ec414 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -24,6 +24,7 @@
 #include <linux/memregion.h>
 #include <linux/cleanup.h>
 
+#include <asm/cpu.h>
 #include <asm/e820/api.h>
 #include <asm/processor.h>
 #include <asm/tlbflush.h>
@@ -2823,6 +2824,22 @@ int __init kernel_unmap_pages_in_pgd(pgd_t *pgd, unsigned long address,
 	return retval;
 }
 
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+
+int set_init_task_shstk_attr(struct task_struct *tsk)
+{
+	int numpages = TASK_SHADOW_STACK_SIZE >> PAGE_SHIFT;
+	unsigned long addr;
+
+	addr = (unsigned long)task_thread_union(tsk)->stacks.shadow_stack;
+	return change_page_attr_set_clr(&addr, numpages,
+					__pgprot(_PAGE_DIRTY),
+					__pgprot(_PAGE_RW),
+					0, 0, NULL);
+}
+
+#endif
+
 /*
  * The testcases use internal knowledge of the implementation that shouldn't
  * be exposed to the rest of the kernel. Include these directly here.
-- 
2.43.0

