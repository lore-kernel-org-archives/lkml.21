Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991493;
	b=O73XiCCVlxZ8yBDtHO217kp8w4PBTH8Hj7G9NHHi/rZH4hhAv4u8SkCtP2m7Y/hkli6w
	 99UrxkPEMNiLSkF0vvZYSvepqUmAq6Yh1qWIuR3TfgRByaRmiSeIey7dn99tcySJ1+6/w
	 0aL+x79EhKtT1oDUUCtg2eXqb5NTwuEYOjN7RnZ+gQ2k5j7eaWvBLQfYazYxwSdJkug2S
	 GeWuTZPHIuz78mkK8P/q79GjFC6Z0SyVWPWgA6TVr5lCRvXXt9FvYZSvlqhGyyzLs6N2B
	 3xNhTt8RJoh1asZCawC+zXXdc4s1vjIQN9gtqS25c9vJI1uPl/BS1iaH/m8DCEAU22Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991493;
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
	bh=nKUf34zrLSvailfm2KdhSfidbNB/aEiCfLVlmHdHGT0=;
	b=ZzQMybxR7mDVtPHPyzWIGy19GurSYf4CUB46jlzAWgXOdW4tuN7zwg0rPPGmzVRhATa0
	 nB8x0MGsCzjPT0f0Oa64dCIte2ak6y+hBXGsslYOMTQzLSGXpYD43i9NOOfWivYh80J5A
	 kz2mZxhiXOgjoCiVPAAMmHuvHS5J8TXpOfQrHBZN6C3ag2Rm+bOgu7z9ELxEbRYUxa+pd
	 03iWKOTsG+aDi03zEXNkT71MmL+8JpTu/e4z7MQsNJOJCTlO7xCjar4Q3VmRc8qQcB8ou
	 dUQRiftisO72l3mKNaR6lFxgF3vXk6EDcQDzwB+6+FRvlfRyXyEbHbaRwcPE3nTchjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="mZZbX0B/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.65
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011065.outbound.protection.outlook.com [52.101.62.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC660606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC660606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mZZbX0B/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZ8FXRr0EmVWXi7CsrbNm/xmObcZJp9t54cNBTeu327IFTwc0A8B0kk+Woe+S9K4/zqMEr5bB+Bt4dcgDXai4UwBanADvV9MaRQufhKk+ALQt0gtzC/2dBwomQtfWnqLtoyl/zA/Z1U1Ab1aOw1jOKKWN7DM2l7fiKIV5uhboUEFfYwW3c2RgHp9VWcZBbdFQ4YIW2c4z/0NTRiNEqqvNeCmMku2dfdY3w87MIaiO5syAFS6DAK/MzW0iPjMxh0VszyLD/CYTyWlx/hdtCWEJHNVocC5ORhm+s6Ff3RwgEKBR/TgIOUbMPhbEeykJczyghcDCuZjBl/rDzqVkeueSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nKUf34zrLSvailfm2KdhSfidbNB/aEiCfLVlmHdHGT0=;
 b=cKjvekIX/mpbr7MYbj0NNSCQU27dyN4dOi4c3j0VGOnjC2zS2sdQlOk5yYdiX+tsuspO+wQksOZsfdrFPVHxZq943/S55hSoVW1cDBjouEXT9pNHfQx9lQFzWwUV3NSzeu90jGhPx2/faaDorzw9eqae4u+tlcHuABpGcv13GHUlVlLgfPlVn/yuqHrd6fPCuLdFsm/CCTzN6acSYmUESkkNnbOx46T4Hoja1sW8mI/2e0z5UuWQnGMAkPbtiQz9/PugIQb76z3bE6VCWkMrGltT06VOlYCtjw3oY9rp8nXUqRsrKO1dRYMt++oGAPP5aJVlHUZGed7EJS5FZMjN8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nKUf34zrLSvailfm2KdhSfidbNB/aEiCfLVlmHdHGT0=;
 b=mZZbX0B/tZf2K+IsBm8BOUEIcvsRhhXWaigsBPF+48wbkoDIkSzMhts9xMuaRml+15YqPBSirBtBY3V3MfsnvkLcIDvElXg+oLNDCxFRWSWO+iOxii5q0KMGH0aDuYLoqUF15YzFtbsLpTxLTgw3Hf3DhZUgcpQ1xjseIUQYWB8=
Received: from CH0PR03CA0252.namprd03.prod.outlook.com (2603:10b6:610:e5::17)
 by CY5PR12MB6203.namprd12.prod.outlook.com (2603:10b6:930:24::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 22:30:32 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:e5:cafe::a) by CH0PR03CA0252.outlook.office365.com
 (2603:10b6:610:e5::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:30:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Sun, 29 Nov 2026 22:30:30 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:30:26 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 01/27] x86/entry: Parameterize kernel shadow stack handling at FRED entry
Date: Sun, 29 Nov 2026 22:29:26 +0000
Message-ID: <20261129222953.9124-2-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|CY5PR12MB6203:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cc81271-857a-40d9-273e-08df4e686060
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	fPxA/7URvQuwIRxKXgTQ9Dvn7Y+1U1Tl4zj4B3xzxP2hZxDvJL3ZPEGu3JjN5lDQ5dE0O2HPkR5uL3OpeRK1G3sDINdVBZWDsWCudqrAaeamwi+riu8klpjgwdayFnFSYcNrkFwl7rzr0lU/6odpCwzLqlrblbO5r2LpjcPgcZgk/s5Ld7EgfOZ3qvBILZupzDDsPIvPOSdvxF72zL3W8KGAV+0Cz7fnri8/2eHGM6hDCVEUJK1sG6R3Vs8HeXsG46ebG6lhcv9SSfB1ZYnYPt2imm7+v9UYdmGebkEnMt14F+Jid5C+Uqmbfqk5gKvBaJgUfUDpSG3fp7aL5SGan5rFza9GwlZgoLVEeJsSkcRSobL0Jz0Mard6kAi111OOLx0zncXAegBn58RBK+U1L2Y/swLAoPM8ZS0y8ROhWI/Rwh0GcdKxxLJECIKhRDYVsS4lCovD2ImBnM6AC1hzlWRGUVGkwLO8nz+5ariZOCWHNWjQY321ojxjLLYyMcbyOmMci5Bxx0JAJlnuTvS9ci8BzD8igEBc+UXotFdPtXO8h/nJP7jI/w1UJ98m24yImDcn5tB0pfgXe0vevTxM9aMQOUkS96VQdA7c70ysbI7YugQVIbSquEA3d2h8fin/CgbgYjf+5W4YfeI1YuD2lw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QHFIXwzPixZpLO/DUkQLXNgUQqAhRlttK/d0WCQ5Tf4Ln0qwC2YbDxXiRBrB32g4ry62GzU8BSDRR7qTw1kcxnsbBEcFrXCKZQUQlJmQ7bY00cnzm+lRgXzgQ0WHKwR4eQEm1AswDM2QWnkcuRJo8ZEUuZMgStKM81c8ZjcvEcfmmuTcCqEDX32Zz0v/mP8U2EIvFhcDCtvoEDnLzp0mcmI6IEygpbTWdUOQr74A3Zaj2Pp8wDXaZprFAnagqZuIMc3al14Wl5AY9/Kh2EBkkZWxCVa4D599yzZ8Isz9zy65wBxBwZ9gdudaVMoCE28PopmkVG42zWLE45H2trUqJeJQ3pUleaMPIXWnTOHcmUxlUQStZuanG+GACGmWv/v1V08GJDpORAb9sH3iqvxbTuf+MRa0phhKC6scgRWX4WSSFbPH8Z+ZHBo112bq9h2d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:30:30.9830
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cc81271-857a-40d9-273e-08df4e686060
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6203

From: Andrew Cooper <andrew.cooper3@citrix.com>

Picked from feedback on Dave's RFC.

Link: https://lore.kernel.org/lkml/47f352d9-1ad8-44c9-bcf2-af1dbf14b626@citrix.com/
(Not-yet-)Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/entry/entry_64_fred.S | 42 +++++++++++++---------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/arch/x86/entry/entry_64_fred.S b/arch/x86/entry/entry_64_fred.S
index 1a2b39d9f7d3..9ff32e2a9103 100644
--- a/arch/x86/entry/entry_64_fred.S
+++ b/arch/x86/entry/entry_64_fred.S
@@ -16,35 +16,27 @@
 	.code64
 	.section .noinstr.text, "ax"
 
-/*
- * Kernel-mode events: save the SSP of the shadow stack frame FRED
- * pushed (old SSP, LIP, CS) just below pt_regs. See struct
- * fred_kernel_frame.
- */
-.macro PUSH_KERNEL_EVENT_SSP
-#ifdef CONFIG_X86_USER_SHADOW_STACK
-	xorl	%eax, %eax
-	rdsspq	%rax		/* nop if shadow stacks are off  */
-	pushq	%rax
-	UNWIND_HINT_REGS offset=8
-#endif
-.endm
-
-.macro POP_KERNEL_EVENT_SSP
-#ifdef CONFIG_X86_USER_SHADOW_STACK
-	addq	$8, %rsp
-#endif
-.endm
-
-.macro FRED_ENTER
+.macro FRED_ENTER ssp=0
 	UNWIND_HINT_END_OF_STACK
 	ANNOTATE_NOENDBR
 	PUSH_AND_CLEAR_REGS
 	ENCODE_FRAME_POINTER
 	movq	%rsp, %rdi	/* %rdi -> pt_regs */
+
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+       .if \ssp
+       rdsspq  %rax /* NOP if SHSTK is off.  Pre-zeroed. */
+       push    %rax
+       .endif
+#endif
 .endm
 
-.macro FRED_EXIT
+.macro FRED_EXIT ssp=0
+#ifdef CONFIG_X86_KERN_SHADOW_STACK
+       .if \ssp
+       pop     %rax /* Any dead register */
+       .endif
+#endif
 	UNWIND_HINT_REGS
 	POP_REGS
 .endm
@@ -73,11 +65,9 @@ SYM_CODE_END(asm_fred_entrypoint_user)
  */
 	.org asm_fred_entrypoint_user + 256, 0xcc
 SYM_CODE_START_NOALIGN(asm_fred_entrypoint_kernel)
-	FRED_ENTER
-	PUSH_KERNEL_EVENT_SSP
+	FRED_ENTER ssp=1
 	call	fred_entry_from_kernel
-	POP_KERNEL_EVENT_SSP
-	FRED_EXIT
+	FRED_EXIT ssp=1
 	ERETS
 SYM_CODE_END(asm_fred_entrypoint_kernel)
 
-- 
2.43.0

