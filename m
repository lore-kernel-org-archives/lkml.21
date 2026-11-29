Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991594;
	b=1hXbXPvEQlpKzA+N2BXkALD9Ok4BU2/R/Np8l1aG9KljCr0qmiL3Q+fDAJ4nWSWhTgBH
	 jALLjROLlXmNqHT3PW/7beBFM56ZtUHkWvs1SQJihuuCqDkIwCPTajvoGK9musYO8YYYU
	 hZn9x77M4yyFUc994jpbxHK0v5E/DrzGFEpzfvrGetuAZaFiDgzATc+bUovqt7G9Jue7/
	 nC2fjK9sLDqFkXPz2VjZf4H/qv1/JYE9GP26okDd9RzMAQq4O6gcIyx8ICGibw/16s4CR
	 +3++XkqlK9J0FoKbzumrNLZoEev6PQmUfs4dCu1e8grdA7sfXi2BMwH1C1IWQxrvfSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991594;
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
	bh=918Y9syIJoUu+gx2P4KVM/yX4P3oVpac8t67Nx2B1zc=;
	b=0fH+c2pjQWoWBzLlTqNkugWBVUvkv2+/WgRPZ4wgJUMaiZktvYVHTt0ll5ZUjI94X+9a
	 +s5LskADpHY8OVJ1qF4/zyGpkhyLVTeTperCjvRvL8KwWwec+CFLNbByyT+D0BPL+9zir
	 hOFUDqRF2RAPCGFvZo/j/8WFzA68cExiyqzDE1eEo4Ls3KJWrlz5Pqny3/OROeg7waJFU
	 a6m/hZWepsbdLUtwvG62LEg4gwOhIAHR+aZik9xlljG4qF+tk0U640CHsNFRZMZ4cxzaO
	 PYzq2wQ21Wh8d+12FRmd+51QfXWs8T/sV+3m7yrRCYBdaoPVuXSj7CMKiJg9hhJwO0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5edRRVYf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.43
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010043.outbound.protection.outlook.com [40.93.198.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA2C606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA2C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5edRRVYf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AD7pZ0AWxkdFI3xk+Pn7rtyyJP5BB4dBniXpfm+kG2li0oUruAWyy8f34miOd2+/pD3IItMXoSWBnYHQIkkjyL3udfFPQiBhAmlb8yA4q1TAlW7YZ2TmtetobhweNfzohjugrUEzWi22a5aEhQEfthpyAkvlxSnwV119/djGkDuTr/YfKX4pEpd2vVESWfHHfOsX81YlzZ/EfnKFrVR/k0QSd7zOqB77trMVGb+RBGMn4Y9jTZb5d8hMqh6IbeEaDYTJWPXKgr4tpuPYijBclgQIHn3HuLZ5f14SIV3pvEKmtpljQ4G3f1B6SY4fkWgzd3SS2MC0LO4wi2Fy8BWxIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=918Y9syIJoUu+gx2P4KVM/yX4P3oVpac8t67Nx2B1zc=;
 b=G8y7/ms+6y2CcLdgiCWRiXs8servVGHxPh6esh2sgeo8NC2f4TtpGMRfJad0sRnvz44YgaHrdcask+RsThIDEffw0tDiE4M+vN2UBSdYvdPNBDj+ZaLwJTZyn6w+zfjB51fiwKYKVMNBqnA7Ibffm/HLKi5g4T8kf5vb+9lRVBq0kUlK0BDKLXv5ByUxhRS/PucO86O2Z77RLjLePQmPS1P1xFTPKc9AGGziHCpjMhqdeUfqFI8Soy6A1sZ/EVQSQIKmAIza8xsCgyFlxHdU0cVvl68v+uJ1Ox1/ybRwUa1ycP0ekZdYZnyC6kf2fN2M2xdIuKoUtF8YGfQqHFRTRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=918Y9syIJoUu+gx2P4KVM/yX4P3oVpac8t67Nx2B1zc=;
 b=5edRRVYfgZtzh0rFdS8cIYnRbwReu4SsfsW3SO7ocmNmbtRzd4f+UY8YSDH8S1Qf/lw9/ToEdGXAy3HJk9Bjp3joYCqdG91r/o5PEoRa8ioJRXpgAfdEKDjrRbnkGVd70xFRr+wpByrk8FRRuUHAorJ6DhGz3pJjyBTWa3wtyxI=
Received: from CH0PR03CA0444.namprd03.prod.outlook.com (2603:10b6:610:10e::12)
 by BL3PR12MB6595.namprd12.prod.outlook.com (2603:10b6:208:38e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:33:10 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:10e:cafe::72) by CH0PR03CA0444.outlook.office365.com
 (2603:10b6:610:10e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:33:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Sun, 29 Nov 2026 22:33:09 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:33:05 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 10/27] x86/kprobes: Prepare optprobe trampoline to handle shadow stacks
Date: Sun, 29 Nov 2026 22:29:35 +0000
Message-ID: <20261129222953.9124-11-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|BL3PR12MB6595:EE_
X-MS-Office365-Filtering-Correlation-Id: 39448bf9-a36e-4db3-9d85-08df4e68becf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	q7+ERKduRmNNsVYwFABdb2H6rkwhnaYkwCgsRrfFuaTWaGpxTBSUC/18eZc0DZJsnLiowiba/lLpeCp49ld8aRBpUD5zJ83N+ajpk5Htxt5Wog/hn9d8hBoBMQys6eYrjhXAYd0RJ+pMDAS/BGN6vykld4cdnAfaZkuHPcdmYPfV2vLNTx56cnd9ZUSgJ9uOtT6ZiFynE3x3CzYdjWO00UjXwfYpznCCk2P9D9SOS5RJJ9KfGoq6Rp3t//N5BqRdGcjvXNTLPtC9gKYIs3q6s/OU4tMcyPaXTTwV1XfdCSf9KV6Bf6s5R6UEOx3vDnInR5vd/Y7CE3HKcLV6PGm19EQyh2oTTJ0FCE9/IhmHeAMwoPOedK8zEihrZIhrUouFGdF1WSZtsNyoFWu6DSPSmTqSiIAeltOow4vPjHKI9ZxDTQqtkreK3hXAMJqhWFEuYXDgRh1Bpc3+CX8KO/YY4hHKyK0PCea9DU09R+7nFPQTf0nbcOK21HY6rB0dMtCc3PzNHuUcxy4UMZxC/BHSmFWqhQE/jnm7c+47UPOkYcCSDXqJzVjMnpkpD+cn+iMkW3EOXfmQLZRGU4SzwHBzMsOpddhyR3mqZRJ3gxNZO6CpKy1gd/ywbwwz0JBQ1XkyCfocl1/B6uUZjweS06UBd+FL5i8OGc5BwMk5ZKs+9xSF2qvSUW1v8+Rck+CsU4CuGAG+cA51R12tqN/u6TIKng==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rPgnlLBJzYMbKcvCOi+kgvnoF1DFU4XBusjimCvhZ8iI7fd9Z+QrL5/941fFJ/d6xm3qBeS0VO4H6Dq5/9g76jEH1Ku9xUtSXyWWqUa96lWuE7IUcFVndACK0B3s0eEIQB5AvjNIo0hNoDoc2je2DPsjfyBt2+TSfo1xYm4Q5P9qNwvDVfNCniMfEtCL4aF0CvcQ+GVLm3V1/n6ErpgNrN5YfkV2fuDoHhdKB63hFcbpugSYmBkuJJi5ynjTiyDf9dCfdboFNNxRCOc5wb0xUyXQFPzD8M8YzMnWFwoM78Hjh2q9MGufNPfmFCBggpNipMF3cAb4oRqw8mAze3/g8sep0QCf9A+zq0DhE+QTcavPd6Ejm/zYK98yruCFWuwDvn94cthM/6pmY5ipA9KHCG172nEJ7WNSW8VERvc6jGrWjdEVC8KLN3ewVrGecfvx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:33:09.4419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39448bf9-a36e-4db3-9d85-08df4e68becf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6595

Optimized probes can be executed from a trampoline where, although it
cannot hijack the regs->ip to steer return from the caller, it can still
be used to attach a retprobe trampoline.

The path into the optprobe trampoline looks like:

  caller
    call traced_function
      jmp optprobe_template_entry

Similar to FRED frame, extend a container outside pt_regs to notify this
is an optprobe frame the handler is on using frame metadata.

The return trampoline will be populated at the top of SSP such that
traced function's return jumps to the return trampoline and the
trampoline can direct the return from within in case there are multiple
trampolines chained on the same function.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/cet.c         |  3 ++-
 arch/x86/kernel/ftrace_64.S   |  2 +-
 arch/x86/kernel/kprobes/opt.c | 26 ++++++++++++++++++++++++++
 3 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cet.c b/arch/x86/kernel/cet.c
index 66c9ce531249..b037508215c9 100644
--- a/arch/x86/kernel/cet.c
+++ b/arch/x86/kernel/cet.c
@@ -121,7 +121,8 @@ enum fred_exit_work {
 enum frame_context {
 	FRED_ENTRY = 1,
 	FTRACE_CALLER,
-	RETURN_TRAMPOLINE
+	RETURN_TRAMPOLINE,
+	OPTPORBE_TRAMPOLINE
 };
 
 /*
diff --git a/arch/x86/kernel/ftrace_64.S b/arch/x86/kernel/ftrace_64.S
index a6211070d6e5..9060c16d34b3 100644
--- a/arch/x86/kernel/ftrace_64.S
+++ b/arch/x86/kernel/ftrace_64.S
@@ -459,7 +459,7 @@ SYM_CODE_START(return_to_handler)
 	movq %rsp, %rdi
 
 	/*
-	 * Final RET will jump back to the old return address. Since, the return
+	 * Final RET will jump back to the old return address. Since the return
 	 * frame was hijacked, use a retpoline here to keep the RSB balanced.
 	 *
 	 * For shadow stack, this adds the frame to stuff the return address into.
diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
index 3f8fea52619f..5694cf566022 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -34,6 +34,30 @@
 
 #include "common.h"
 
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+
+/*
+ * Push a NULL on the stack to such that CET helpers will
+ * see Shadow stack pointer as NULL and skip shadow stack
+ * corrects internally.
+ */
+#define OPTPROBE_PUSH_SHSTK_FRAME		\
+	"	xor	%eax, %eax\n"		\
+	"	rdsspq	%rax\n"			\
+	"	pushq 	%rax\n"			\
+	"	pushq   $0x400\n"
+
+/* RAX is dead and will be restored after. */
+#define OPTPROBE_POP_SHSTK_FRAME		\
+	"	addq	$16, %rsp\n"
+
+#else /* !CONFIG_X86_KERN_SHADOW_STACK */
+
+#define OPTPROBE_PUSH_SHSTK_FRAME
+#define OPTPROBE_POP_SHSTK_FRAME
+
+#endif /* CONFIG_X86_KERN_SHADOW_STACK */
+
 unsigned long __recover_optprobed_insn(kprobe_opcode_t *buf, unsigned long addr)
 {
 	struct optimized_kprobe *op;
@@ -115,6 +139,7 @@ asm (
 			ASM_NOP3
 			SAVE_REGS_STRING
 			"	movq %rsp, %rsi\n"
+			OPTPROBE_PUSH_SHSTK_FRAME
 			".global optprobe_template_val\n"
 			"optprobe_template_val:\n"
 			ASM_NOP5
@@ -122,6 +147,7 @@ asm (
 			".global optprobe_template_call\n"
 			"optprobe_template_call:\n"
 			ASM_NOP5
+			OPTPROBE_POP_SHSTK_FRAME
 			/* Copy 'regs->flags' into 'regs->ss'. */
 			"	movq 18*8(%rsp), %rdx\n"
 			"	movq %rdx, 20*8(%rsp)\n"
-- 
2.43.0

