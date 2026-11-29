Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991730;
	b=SSgGrxAOrdPq/enWUzt/9A/dURY71rxR716NPwPTZ6RoTJp21pxWBTm2wUOu2qIf5Wdz
	 qEW5WuZCRpHxEs/xugSopWWfywZM6NSHT/JkVXU5sAmfjELL8qOtmoqndx/vHGeUxNFFm
	 //iMvuYNcCg3owBhqSkx5QQq8fCQKb7eXe9wisINbnpXBy3TTjAAweaY+7fdzme1BKrNd
	 I5p+9y5Xlll24iwVvd5Zi84YKB6YwrIqGVS4IcL7XRX66cdQwon7eukuEUeJONLFbsEhg
	 CT6ZF5ehj4erp6rNOACZDdFUhDHfLxjwTjzh5qq802VvWoUWbHSdaYBR4m3cn5/2+EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991730;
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
	bh=RAgBV//EB/CW8mBn3KwlATZhluw+KBUaQhF+F2f2fXE=;
	b=B5meB8DPEj3znrYDsmZ8vjF6JjQ4dYVx5/CVocVLfgr1gios+KG7oyk85/tnYY7tmhU0
	 sNKhRJyUYLiVh76GHP9Xi9X/t15RQPvGNjgGvSC+33Ch67Knc5mNGiXbgcwopiUzeZj1p
	 Aq5Oj279sGj7WRXd2gNw1ScH2uRbghpIcFUcPzj7RlpbUWClfiVzqW/O7/8IxhlqvW4ai
	 LbQF52Zj0aLDZkPtdJ6WopvZ5cjUOF+k3MmXTunF2Z0kIn4cKQjFpJ9HPiK2fx7A3k0/L
	 13doxQha2LhMf8rUEblvhk3h8x7PPMzLoN3vIXB/BVPLzXNfZN0uCS1tjHqSCmcNySg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UghZbuYM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.48
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010048.outbound.protection.outlook.com [52.101.85.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF1C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UghZbuYM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fgd17FPHHCoKTmjy9S+Pw2BZhxE1XdmCfRcHpBAFrSFXMTTEY3XazrEUjCZ2yEeN+v0EGgvlYaNn9UYW+gLSysBD2ZFYdI3lDlm3cSDjwVnrFrypm7QIgz1ml7xa38YLYK62/ARc+mejhZTyEbXIN056FCKgJTe2ecHmxNtrdSsRvzUioiqd0pE8yrehY3P4lEIBeobPtkt0lNMLElGu2aPUZketCwNtuCu5DQ+96UbuXCzszdczrtKrDC7gGvILb2aDKA8vZndZWp71o3OUcGFAQY/EuaOvJIJhVrYB63A82PMYxoSr0Zb+UJli95Bi4hlDdh142US9pejmkWQ50Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RAgBV//EB/CW8mBn3KwlATZhluw+KBUaQhF+F2f2fXE=;
 b=WnEeJi3UVqfcQqzQJ9pu1o/5lXSG+CWpb4jVTodDqDt7YiJ/6AJt+mNrLvvHSXAaHgAmAlOC7IfDPSCkmYfdzxiu0YODEXg5WDR7wGTvWY8i6hSvsOPemi83oIFB3eQc3MpcmwAtJWRi6gwCFSp8OT0riARaphkI3rNLjRt5Q88559ewkKR67+RXU4rYgTI7I6oRBiXMOJ0Re+zEUKe60Kb1tALOc7G+j0u5TQE8qqpZtLIBUoEVFJA3d0L0JaJUfz5mjPOB6Dk/rfGzsL8jxIiKd/MpGG2C4wfF2VJJejgBFLrQsAMAuVj8UDwb+lrWx6uiey5G4csV8W9fjZK7fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RAgBV//EB/CW8mBn3KwlATZhluw+KBUaQhF+F2f2fXE=;
 b=UghZbuYM/mPcs0T4oSJNzAoOMKjmlu77yTnJu4q2EDQLy6Qma6jDK/KOZQvBP8t5Z7baXqz0fnc0hzzVJPYT+m3KJcqqlkmAh+sjTNrlUC7lfCu39rDcHqGv5Iu3y7CzS9YXDirsfAXxpx+vPNZP/o/HarfMz4ZX29LzKQPztNg=
Received: from CY5PR17CA0060.namprd17.prod.outlook.com (2603:10b6:930:12::27)
 by PH8PR12MB6724.namprd12.prod.outlook.com (2603:10b6:510:1cf::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:35:24 +0000
Received: from PH3PEPF00059619.namprd05.prod.outlook.com
 (2603:10b6:930:12:cafe::a4) by CY5PR17CA0060.outlook.office365.com
 (2603:10b6:930:12::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:35:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH3PEPF00059619.mail.protection.outlook.com (10.167.243.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:35:23 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:35:07 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 17/27] x86/kprobes: Use CET helpers in kprobe core to modify regs->ip
Date: Sun, 29 Nov 2026 22:29:42 +0000
Message-ID: <20261129222953.9124-18-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH3PEPF00059619:EE_|PH8PR12MB6724:EE_
X-MS-Office365-Filtering-Correlation-Id: 07c6f80f-ca5f-4201-ea26-08df4e690ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3AmTFinZlpQU/APFfHfouQzTG81BT33mzyrZgWNOwok/yXd6YY7SYqDiJqV/d4lPtFiOydwPR7evMZaDJqddSzbceyNfYwUPlcVe/Kkv/j5g5VtY2Kqm0jPmmQ7bzHHpk2atuzoClrKilCer7Rqc1sMWRoKw7eSrePqT7/dScSdEXNEI3FkvtXEBs2cnaDn6eh2dY5/IcI5By4EQ1h/foUs+3z+BhlcxU4kAzwwV3MGKv/n4K4dG9VJR5lzqjlzm8QFVUCJocYoomrwVnO5dC/rU2SLBCw3ybT9z/UGnHKzDYt9dPryaZUlubV5bu6Y8g+fko6xekXQZgGwuD/QZPZN3M+DKCA3fmVRYvbtlxRaC9zZElqYox3ERmNq2VaeSdQ56F3furS2zk3Ea0pA7rDpgVfyuHm8KUArzgHf0k7vrlvC7Un9isAKpgY7Vde540j2Q96IvAN3qp8O0d1EfnRxzmmQYtbIvfvDD5gi2yhSBhOG6nD2IoPAlVGHvBWj1McCtK830iWBLDEcsRPy/9NH5cPKGYa+/m4JQ1iFK+8CYqdmswXBe53cbR3Qadm1Reynbja4THdUoYake/sfVjM08U+XV1Tt7xdQ/ZRhb0h2eLJ1Jnlfa2Y4aKKiDlHp8sVpZneKmMZAPm0Mw7HjJPfr2F/UDtqFcHBUlymxQM7FMLtSjc6t+K2XQPcVput9lHZFxo7hWooNE+ECagF74Nw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kSP3b+foKOWxrAVOOQ1rVyXGs/23UBzcSKcYi8m8mnOLpY0N5s2psxcxcv0s3rPBpYr/WilSr03fYkir4xs1Ie3e95BannOUybkE0zkOkWC7150PslcDAQ6vJL+Bq7ubnN2Mqegyji3zosQlHIbqeHsLGWnDL8+3fX1cy7SSHr3lh+VLGQNAgtBQpBO/gui40J7B/TaVOqc2/jjkT2ZGi1sUukMU5DfeLbxuDfeecPh0DBkgMbMZX1IWdRtmlSidQrBid+zOP0dj5VBhKT8YIMtkaU8ZfB2ThIT3uYVty7Qe04KEY5iU13W7XM+a1GTeC0s/tqjCIcloCuaP4bhE/SFdynQ0w534nHJOFi+antLOYuJRT9zmCXb5UHowCamV2fMKiCGFfyMuH3g/Q6RGGIF9SAh4Lhtr1qswvv8GDtmookbXJEU/CsYxYpLIOKAA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:35:23.6275
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07c6f80f-ca5f-4201-ea26-08df4e690ed1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF00059619.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6724

Use regs_set_return_ip() in kprobe core to that modifies regs->ip.
Open-coded kprobe_emulate_call_indirect() has been converted to use
int3_emulate_call() to the indirect call target.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/kprobes/core.c   | 14 +++++++-------
 arch/x86/kernel/kprobes/ftrace.c |  2 ++
 arch/x86/kernel/kprobes/opt.c    |  2 +-
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kernel/kprobes/core.c b/arch/x86/kernel/kprobes/core.c
index 133ff20caccd..a365bd6cb56c 100644
--- a/arch/x86/kernel/kprobes/core.c
+++ b/arch/x86/kernel/kprobes/core.c
@@ -498,7 +498,7 @@ static void kprobe_emulate_ifmodifiers(struct kprobe *p, struct pt_regs *regs)
 		regs->flags = int3_emulate_pop(regs);
 		break;
 	}
-	regs->ip = regs->ip - INT3_INSN_SIZE + p->ainsn.size;
+	regs_set_return_ip(regs, regs->ip - INT3_INSN_SIZE + p->ainsn.size);
 }
 NOKPROBE_SYMBOL(kprobe_emulate_ifmodifiers);
 
@@ -593,9 +593,9 @@ static const int addrmode_regoffs[] = {
 static void kprobe_emulate_call_indirect(struct kprobe *p, struct pt_regs *regs)
 {
 	unsigned long offs = addrmode_regoffs[p->ainsn.indirect.reg];
+	unsigned long ret = regs->ip - INT3_INSN_SIZE + p->ainsn.size;
 
-	int3_emulate_push(regs, regs->ip - INT3_INSN_SIZE + p->ainsn.size);
-	int3_emulate_jmp(regs, regs_get_register(regs, offs));
+	int3_emulate_call(regs, ret, regs_get_register(regs, offs));
 }
 NOKPROBE_SYMBOL(kprobe_emulate_call_indirect);
 
@@ -872,7 +872,7 @@ static void setup_singlestep(struct kprobe *p, struct pt_regs *regs,
 		 * nor set current_kprobe, because it doesn't use single
 		 * stepping.
 		 */
-		regs->ip = (unsigned long)p->ainsn.insn;
+		regs_set_return_ip(regs, (unsigned long)p->ainsn.insn);
 		return;
 	}
 #endif
@@ -891,7 +891,7 @@ static void setup_singlestep(struct kprobe *p, struct pt_regs *regs,
 
 	/* Disable interrupt, and set ip register on trampoline */
 	regs->flags &= ~X86_EFLAGS_IF;
-	regs->ip = (unsigned long)p->ainsn.insn;
+	regs_set_return_ip(regs, (unsigned long)p->ainsn.insn);
 }
 NOKPROBE_SYMBOL(setup_singlestep);
 
@@ -922,7 +922,7 @@ static void resume_singlestep(struct kprobe *p, struct pt_regs *regs,
 	/* Restore saved interrupt flag and ip register */
 	regs->flags |= kcb->kprobe_saved_flags;
 	/* Note that regs->ip is executed int3 so must be a step back */
-	regs->ip += (orig_ip - copy_ip) - INT3_INSN_SIZE;
+	regs_set_return_ip(regs, regs->ip + (orig_ip - copy_ip) - INT3_INSN_SIZE);
 }
 NOKPROBE_SYMBOL(resume_singlestep);
 
@@ -1042,7 +1042,7 @@ int kprobe_fault_handler(struct pt_regs *regs, int trapnr)
 		 * and allow the page fault handler to continue as a
 		 * normal page fault.
 		 */
-		regs->ip = (unsigned long)cur->addr;
+		regs_set_return_ip(regs, (unsigned long)cur->addr);
 
 		/*
 		 * If the IF flag was set before the kprobe hit,
diff --git a/arch/x86/kernel/kprobes/ftrace.c b/arch/x86/kernel/kprobes/ftrace.c
index 2be55ec3f392..d28473960f0b 100644
--- a/arch/x86/kernel/kprobes/ftrace.c
+++ b/arch/x86/kernel/kprobes/ftrace.c
@@ -56,6 +56,8 @@ void kprobe_ftrace_handler(unsigned long ip, unsigned long parent_ip,
 			}
 			/* Recover IP address */
 			instruction_pointer_set(regs, orig_ip);
+			/* Recover the shadow stack too. */
+			regs_set_return_ip(regs, orig_ip);
 		}
 		/*
 		 * If pre_handler returns !0, it changes regs->ip. We have to
diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
index 5694cf566022..b77663d22f97 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -566,7 +566,7 @@ int setup_detour_execution(struct kprobe *p, struct pt_regs *regs, int reenter)
 		/* This kprobe is really able to run optimized path. */
 		op = container_of(p, struct optimized_kprobe, kp);
 		/* Detour through copied instructions */
-		regs->ip = (unsigned long)op->optinsn.insn + TMPL_END_IDX;
+		regs_set_return_ip(regs, (unsigned long)op->optinsn.insn + TMPL_END_IDX);
 		if (!reenter)
 			reset_current_kprobe();
 		return 1;
-- 
2.43.0

