Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991875;
	b=ucwQRQWebASxhC/alq0KldKJhuvW1ZCnhUljWv13tARn6DfIDisQE3Z+DWAMfJ0Nvjx4
	 aFLnO5nf7aH8NjISUjYm688bO42KENB//7VsKEKg4zJ9YkJpYI7tAIneWYeDGEVBhcpJ/
	 1p6HQBm8EFnns+djBuaJy2WfrMJdDXorvAIXNPzeawCvyvLpvBEd3x5VBIxBsxIZ5cD+w
	 zdJI6rkWKXr5vQ5jIbq9KXDt/t/oDu+O/5hWSKDabVpE4CbbtHHeTZGsgj/SoHJnSV8W+
	 sJqrMVmruGJSeeM+ldBwQw6cGFzrBR8GnKPPKulXFPhEbcMKVwymi560/NX8byjowTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991875;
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
	bh=4v9rI9wcXFNP6jxBgxGgS3tMTkoUrmcwQpvdz6X6pjM=;
	b=brl7mqwAE4t7TCH77NB1FNAVRmyz/tsIYYTPlp0af6w4oRKsbTiit2h0+1Ero8Dc3d0v
	 gGBJUndQZighGWnVekj1/GgLl5Q+834idkDPi3J2z4yv8VCO0bbkTOYoodsfe6UiB77qn
	 KLXXr9345wBlZXve/MpgM+j2eXJxxd85yTSZjNNsLpPAH3EnF0MfFOalnWbU7r382awlC
	 WLnK1ZALbUPcJG4W4PAcZS25PEf9V7q2EFuyzFZubheM1mS2S4ag2jl4bjh0DInC2XfmX
	 Zu3Zo4nY1dCrysrcy+C1LJxehHHvgVGjIc8oDeKFBhA+7Cs4LbMSgT28YY1GC/ons0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aZyt0Iln;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50105606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50105606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aZyt0Iln
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=km8ohst788etPwMLzt+lvi7yUuA6DqLoH6UTRp5mDCPNgToOCODwTzh6D4Op8nVVNQNL99FqjneEbU0exl/yhdP70NuO8XtPHZW/zALxcyQWNyx8GvG5JDm1iQf/hwHNfwN7qCNGtmfKSSg/bxdTIsMKes+/CCglOR6XFlxcQp5hlqCNG1OYWIJGfFR2lAzF7XcQ2sj+GZl/5fpKE9JrXe9ouzz0p1mAkruE/tREhY3M0gW5GQpDrsOBMoinpdekfaFCqnSThRwfYhFJLqHnfTYcDKgBVFrNWm3Uw8zy9G1PmOGcT6NfRxvoAgHX179czNNXA2gQocMgFl8rd+ZKGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4v9rI9wcXFNP6jxBgxGgS3tMTkoUrmcwQpvdz6X6pjM=;
 b=jJNxKxuhFtn5W1AMSNv4iEFJgmk6u4JtI0wDeT7Jdu62906SfUuqxSwI1NcoC44rj86BIWUN8Dj2RyC0tjKzdQ3+ecg+tGJs/h4RJtIG7zZJTIUiSB11Il+LkaTSVCSSGzLbNi66ACfH8OCw1IY+L0oZ4/LuqFIx+GwlbKrFBGuApTqjIzobZ0zcHzgeidQqv2tEbuaAvbJaC8lFedSOebf+4ZXL0Lollbt6cteBCtl39pyPua1aF1F5e2TuR2DBP6VfqG08UDkZP/OA3GK73xEn1Fa2dJ1ztNTSgnPG1VzrWwLvnI6Pc/XyasMQtaFt5MPRhP6yOuRcYVYDZUdXIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4v9rI9wcXFNP6jxBgxGgS3tMTkoUrmcwQpvdz6X6pjM=;
 b=aZyt0IlnHmX+n3gM2ufPIsDgcAznBAXbCEa8reAFpLPdOcsNtS0sKZE20e9NCUa9PAJaA9lfdc6e9496Z+u6O2iJi9cCMfy1+ZsKAJM9ICw5H3TJwlt60UA1ApDSuNlSWfMQWU2Zo7t2T9WWQFImlRk2ippPOrCcdq4Vx2RVgWk=
Received: from CY5PR15CA0167.namprd15.prod.outlook.com (2603:10b6:930:81::13)
 by CH3PR12MB9430.namprd12.prod.outlook.com (2603:10b6:610:1cd::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:37:49 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::91) by CY5PR15CA0167.outlook.office365.com
 (2603:10b6:930:81::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:37:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:37:49 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:37:44 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 26/27] x86/syscall: Toggle shadow stack busy on entry and exit from syscall
Date: Sun, 29 Nov 2026 22:29:51 +0000
Message-ID: <20261129222953.9124-27-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|CH3PR12MB9430:EE_
X-MS-Office365-Filtering-Correlation-Id: 7715ee56-2971-402a-d507-08df4e6965aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|10067099003|56012099006|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	yIZHrYwf9xLrY6AFtAAtyAoDFvgceXcNCf+S3gEaax7STX53Jrg1SHpQm+oacoEBtdAVoT+OxSb5/+CtVa5mP8AshAM9kbYsNARcWvwaZDRZLqWAzwcoV9GR8G5yjLLEYMs4iQ7K+2bL34X4Hwsg3oIR9jrMB0Sz5PCxa6c6BBB77w1J5Zwfpsa+CUSVBGiXfbMIwzEKLJXODJkgD1dDEYNQpgmaOuYQEp80xcqFx7UA2Md5iZzgDgj71WOJuET1b1sfq2FpKuu3wSDtkU5IQcuIvfOMo3rWQjhgdmw7T4ALsWST0ZdYWJwf0vB3+TqzxhhiO9Y8lBcrTdgRbFSO629vDHqN3uR3Bqubf78cMP1jsZQnaYafr9kUQkDuoM9Y0zP0ZGLvE9kt82RKnrGbqu1BKSOG5jzRGb26v1/ftj46em631TbCBeqEkwdi+n4dYX+anLlXbN86xdhcOO7m2RRSAnVCR6dHdf5md+d6zbCH0zlrXgSySd/+aBDJpszM3FehK/X3OD3WPIr/9vnosRjcuFIwJJSwl3mb5PVzYBVOu90QGDdMAvW+9rVhVS68xw9PD5jvF/94FffmlXK9fZor1a/FMtjlTO7P9Gl4/eYNi07UjjtSLL4S9FATP8EsQfB7vtbWuZ0pR0Pvr0OIJmyKTu622s3TsCkpSoveSMjS63INoZC/4byK/8HMn9HdQYbPAeIp/S4LynXQbHI5aQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WCRyJCjVxKQq/3ozv2x9M2ne6ZmjbAOoB08kbeDdpmQ/oXJGR7q9BrrFKe6+6VDMtQ966MyIV7MKyMMUn0P3iOgF1218nfUNMejYMe1MfnjEVYyAeASS1MnMl0un21hOcFzEN4Q8m2i0ImaftuqpyOp+EkFtZLPxh2KIFFk8awMhcPlhcthXGXX5341hbKQ8DaAqNAM01o3TxBEvRdA23SLo5B/7nh2H1tWfTRPhISoJhyeKT+whQMI64peDFhYbCI130PTSPqUF0o64jgvGf60MyDzNaQ9NqfJ9g+Ky/DhB0g18u66mJphj40UIOrtCmZI5fiEgzqIerMWn9wYZQ2CylIGOFq7Jq3FyI/9sT4TmAoJC8I+xaiatH7pOgRt3sfeyTQk7LRjlc03eR/Hl4lswRzJsdF3N4dzDeJnZJrVuWba1SOrw+p+J2v3PZ2bx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:37:49.3242
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7715ee56-2971-402a-d507-08df4e6965aa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9430

On IDT systems, a syscall to Ring-0 will set SSP to 0. Intel SDM for
"SYSENTER - Fast System Call" reads:

  When shadow stacks are enabled at privilege level where SYSENTER
  instruction is invoked, the SSP is saved to the IA32_PL3_SSP MSR.
  If shadow stacks are enabled at privilege level 0, the SSP is
  loaded with 0.

Before IRQs are enable, execute a setssbsy to load the SSP0 shadow stack
and clear the busy status before SYSRET to allow IST Gate 0 events from
userspace to mark it busy.

Kernel events at level 0 will not inspect the busy bit.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/entry/calling.h         | 14 ++++++++++++++
 arch/x86/entry/entry_64.S        |  6 ++++++
 arch/x86/entry/entry_64_compat.S | 10 ++++++++++
 3 files changed, 30 insertions(+)

diff --git a/arch/x86/entry/calling.h b/arch/x86/entry/calling.h
index 402c08bac5b5..2d471ec9d8e8 100644
--- a/arch/x86/entry/calling.h
+++ b/arch/x86/entry/calling.h
@@ -453,6 +453,16 @@ For 32-bit we have the following conventions - kernel is built with
 	addq	$16, %rsp
 .endm
 
+.macro SET_SHSTK_BUSY
+	ALTERNATIVE "", "setssbsy", X86_FEATURE_KERN_SHSTK
+.endm
+
+.macro CLEAR_SHSTK_BUSY scratch_reg
+	ALTERNATIVE "",								\
+		    __stringify(rdsspq \scratch_reg; clrssbsy (\scratch_reg)),	\
+		    X86_FEATURE_KERN_SHSTK
+.endm
+
 #else /* !CONFIG_X86_KERN_SHADOW_STACK */
 
 .macro PUSH_KERN_SHSTK_FRAME
@@ -463,6 +473,10 @@ For 32-bit we have the following conventions - kernel is built with
 .endm
 .macro POP_USER_SHSTK_FRAME
 .endm
+.macro SET_SHSTK_BUSY
+.endm
+.macro CLEAR_SHSTK_BUSY scratch_reg
+.endm
 
 #endif /* CONFIG_X86_KERN_SHADOW_STACK */
 
diff --git a/arch/x86/entry/entry_64.S b/arch/x86/entry/entry_64.S
index 6ce8c523b2d6..53ea96470f15 100644
--- a/arch/x86/entry/entry_64.S
+++ b/arch/x86/entry/entry_64.S
@@ -109,6 +109,9 @@ SYM_INNER_LABEL(entry_SYSCALL_64_after_hwframe, SYM_L_GLOBAL)
 
 	PUSH_AND_CLEAR_REGS rax=$-ENOSYS
 
+	/* SYSCALL zeroed SSP; claim the task's supervisor token before any CALL. */
+	SET_SHSTK_BUSY
+
 	/* IRQs are off. */
 	movq	%rsp, %rdi
 	/* Sign extend the lower 32bit as syscall numbers are treated as int */
@@ -156,6 +159,9 @@ syscall_return_via_sysret:
 	 */
 	STACKLEAK_ERASE_NOCLOBBER
 
+	/* SYSRET does not free the token; SSP is back on it here. */
+	CLEAR_SHSTK_BUSY scratch_reg=%rdi
+
 	SWITCH_TO_USER_CR3_STACK scratch_reg=%rdi
 
 	popq	%rdi
diff --git a/arch/x86/entry/entry_64_compat.S b/arch/x86/entry/entry_64_compat.S
index a45e1125fc6c..59998d70c800 100644
--- a/arch/x86/entry/entry_64_compat.S
+++ b/arch/x86/entry/entry_64_compat.S
@@ -87,6 +87,9 @@ SYM_INNER_LABEL(entry_SYSENTER_compat_after_hwframe, SYM_L_GLOBAL)
 	PUSH_AND_CLEAR_REGS rax=$-ENOSYS
 	UNWIND_HINT_REGS
 
+	/* SYSENTER zeroed SSP; claim the task's supervisor token before any CALL. */
+	SET_SHSTK_BUSY
+
 	cld
 
 	/*
@@ -210,6 +213,9 @@ SYM_INNER_LABEL(entry_SYSCALL_compat_after_hwframe, SYM_L_GLOBAL)
 	PUSH_AND_CLEAR_REGS rcx=%rbp rax=$-ENOSYS
 	UNWIND_HINT_REGS
 
+	/* SYSCALL zeroed SSP; claim the task's supervisor token before any CALL. */
+	SET_SHSTK_BUSY
+
 	IBRS_ENTER
 	UNTRAIN_RET
 	CLEAR_BRANCH_HISTORY
@@ -271,6 +277,10 @@ SYM_INNER_LABEL(entry_SYSRETL_compat_unsafe_stack, SYM_L_GLOBAL)
 	 *
 	 * %r8/%r9 are zeroed before the sysret, thus safe to clobber.
 	 */
+
+	/* SYSRET does not free the token; SSP is back on it here. */
+	CLEAR_SHSTK_BUSY scratch_reg=%r8
+
 	SWITCH_TO_USER_CR3_NOSTACK scratch_reg=%r8 scratch_reg2=%r9
 
 	xorl	%r8d, %r8d
-- 
2.43.0

