Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991472;
	b=jcApizlkYZ6iau/LLARzOFP4pyTyJ0vWersKFlBKPv33Vw+CFvobTBPNbmOWkNyQ83iP
	 q609IGr0jqG7hsrizR8y/1lUGjWwZbLaEDjN/bsDv7a6/C7+QpoO/kgcqEnmS8RlvHyYz
	 nbE8qycRMLIL6F9OH5S6RowaeXVxMX+WZwudOVAVnzFMy99aYv2BznKmvPF6APIDuObxy
	 G85tqmTCsF3YRHWIhVKSrxB7uaeQD9/jqVXdXZrlDFNXVAqL0I2jG/5GZ5q98AohjMe5q
	 BCvKmYod/52FmzrqRyokPKXUpMVzdxpjl3DoO/1zVfd9v7ajrS7XWDf39ifdEoODKhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991472;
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
	bh=U+n5VNTqr4Q9QMIvTN9zgolTXurG8pHualEeSZAIaCU=;
	b=ZdCjN9cw3WwtdVX/ulNNBaNAYev59IN5YypNKmqTTYcmwSIfTCNq6eWzK0O4o7TzPMg4
	 O8WPAchF9uiVYBa2Zofch1QwDG5qJi4eYcAAvsUPfXNF3KjLQou63yiQA2su+TfNwYzy8
	 wXE8i4A7YXvRU9rDH4S230eHcuFwTlF3TMwkWaO62CuJEwXfAtMjT/N4C03xOBxXEPDfQ
	 4Epfe/bWVQ81RZ4qclwoqs/ENwo80/rbw0lJBSNnQ6uiWTQxqZK+b2SG9z2EvjLnN/dCY
	 9kmjUvUKwo9phxvPRHQORU+snPDWHMYjc98FavsKZzEUuf5ZbkAZaHo3BeyigOUvQnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CZMOcLIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.57
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013057.outbound.protection.outlook.com [40.107.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E701606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E701606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CZMOcLIk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rlqiCYeVxowb6BoMQ7YzgEY4qvoAZ0BWErfFplcw+JZMe/pLYNAo95F8G4r5tALrybnCBPcUekvRuBg6ahXwYggC+7QKnMHOgjjlh1Sw7cKqd0XT3DHwovMqkuaEhfl4Qa0aCOMRXB0ovQ26YskxcLCUE8vSjUi7e+5EL3W0K9HZXXlw1AofZHt5Qp84ve2/voQj7AeVti26MqZ5n1fLq8Y1i1e2jCe4SBjrEERLATCEACcW++CAz3daEzGmcb9KW8t4qcfgmwMp4fK8ctIT1bHaEGNJd6jTizZdheiUvuFFv2EezPBrSVgCpt+k9JzyEr8y5hpxloc/3yBRuV8bTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U+n5VNTqr4Q9QMIvTN9zgolTXurG8pHualEeSZAIaCU=;
 b=ShRCfGxrsTvUl5OIG4/o3kL/XngFJO+ZaKBB6C2gg5sg1heOU61u+4TvwSKVwZe+r1m24JcrbzRb/LLv9dSYH9QGgob45Gi/whIZ4cCF1jAZPrBkDdQoiDQH9ge2NGcOL/+btBxkOT8D2wsykOWHfWRC8iv9V5dxbxDQEo6x+IX14b3oAPXrm4IjAxnmDI7FWkzGm2KdFg5U4g6nxebv1rwfUZJj+ZgZ6XXZb5W+vYae/lZZkG9a0UCgVUpg0GCqPWsEm0ccvoxBrGjJSzypGryW4iSDE3AStvrrGkRvth8WXto6dCHD+YpLiUdypAgrIk2mjuYVP+Bd1JoBDtovZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U+n5VNTqr4Q9QMIvTN9zgolTXurG8pHualEeSZAIaCU=;
 b=CZMOcLIkbD0RWC/febAMUznEj4PwrH3U0Dq4MgYcSVr+mYDTJkgew8Cz5qrfr8RmjMoVnIo/Nva0sMPpziVnyEDAW0VJ5NwPgXoZWzLjInxoP36f7CvVrgHHLQaLfMajrQywaNDuUDLMx63KN4G10bXgzoXxxbjAopMzfy09LJk=
Received: from CH0PR13CA0013.namprd13.prod.outlook.com (2603:10b6:610:b1::18)
 by CY8PR12MB8215.namprd12.prod.outlook.com (2603:10b6:930:77::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 22:31:06 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:610:b1:cafe::28) by CH0PR13CA0013.outlook.office365.com
 (2603:10b6:610:b1::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.8 via Frontend Transport; Sun, 29
 Nov 2026 22:31:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Sun, 29 Nov 2026 22:31:05 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:31:01 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 03/27] x86/cet: Fix build for KERN_SHADOW_STACK and !USER_SHADOW_STACK
Date: Sun, 29 Nov 2026 22:29:28 +0000
Message-ID: <20261129222953.9124-4-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|CY8PR12MB8215:EE_
X-MS-Office365-Filtering-Correlation-Id: b4cb36cc-6023-4609-5115-08df4e687521
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	E2rTo/c0OE3dx8l0UWSbV2GMxVz5ln3KCuJH/uCpV5MOCO9Lh2wdi+JRo0/JMV6Xf5mB+WzELF3wu9zTvj4NT43UApmYs48oaej3egZGOb/DIvUy6X+LY2UNXoAERvMSbBqGq3qDLn+yC9pN0mL1ci8hE+irVIjfMd4HZhzNJQ4AcQ2FRIZL8ifT/l1Ddi4ZFukuGOR8y9O+cbk/CJxub1Vm2VBx4RQ21N70APdrvydB7azXs34f1W3xjIzTa5k8tDwlqdZBYw3gz7lOAZKCXqdklXRPmkUPk2vXHTStxdaNzEBArW0fAnt5Gcf+DKLuSU7XUkIXZSzaHLy5XtdK4039Af007WmkMdwGUcrg2QZU/iN4K+ZCNqgSLS46LYWXP55mXimwqb1VsOZ9WA13CKPMdwP6xdGEky64UMFM6efoRrPKHKEFPJ30Ru0tnk1F6NitHTeYWTGYovInTpFusPY8ncBfn3lCVQIogh/xAGDaEkceFxj6QCz+2JUxr3Uv9sRvdVlkW1kyh8wItZV6DGSpP6BXz9oATjDNzmEYSqNSCv9HsJswUL0NdzNlik0Iv0KBaIcAYGbURi78OVhYcogpDD4dOVYZIlMqVWgzgGIh/QMpLO3aAZd9A24/SfTeeoRVTnwIH8DB7aERhaxQWt//iMk7ER9aansZgv/IzktGTcyQyIijLXtWOmwDjTyF59g0BUbFYgOF6EHsJs+BCw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8VgjAPjhjV1iAlvYFdMvstcUvXS0Xdd+O97yhAD+X2jipy2jrEIc0L08jzMICf8sV/0FjfeNBflCB86YbS4fhkAyoeDKnqfqFHktDwjQgCs++WUyYe45zq4eKfjGJ5PsaLq7Y9A9gg82OgDfqV7eLN3NYoTlzVrt5ZYR3VyYg+7Kw3PJW4r6q/gtuE9rCX9JrauSqpZ8F68WXpEW8Wv3DCGvyqmeFMHvJEmBbD/9/w5hgVevffS5YQFwO9ALncXwI9ZaSfhiLl0PSsFR2QYanQDLmpCqMZreo6EPPiRQWl4D0OYzx7n9wIugm4CUaLaoVhu8F4XpRMY5FDEkGzq41KShW5qDmPO0ZALxgHq0dv6JkgvJlNNGR6TA/Po5gtIvpSWSTVPCBK/nzi0Kp6fno5R7aGUap9m4ISYmMgKB+GXDjE9J+gwp02dfRIpoLfss
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:31:05.8262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4cb36cc-6023-4609-5115-08df4e687521
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8215

Since shstk.c is only compiled when X86_USER_SHADOW_STACK in enabled, a
build that only enables X86_KERN_SHADOW_STACK fails to link since
arch_init_thread_stacks() is not compiled in.

Add a defbool X86_SHADOW_STACK option that gets toggled when either
user, or kernel shadow stack support is toggled and use that to build
shstk.o.

No functional changes intended.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/Makefile | 3 +--
 arch/x86/kernel/shstk.c  | 8 +++++++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/Makefile b/arch/x86/kernel/Makefile
index 31f46fd00527..31c5f61a2756 100644
--- a/arch/x86/kernel/Makefile
+++ b/arch/x86/kernel/Makefile
@@ -167,8 +167,7 @@ obj-$(CONFIG_CFI)			+= cfi.o
 obj-$(CONFIG_CALL_THUNKS)		+= callthunks.o
 
 obj-$(CONFIG_X86_CET)			+= cet.o
-
-obj-$(CONFIG_X86_USER_SHADOW_STACK)	+= shstk.o
+obj-$(CONFIG_X86_CET)			+= shstk.o
 
 ###
 # 64 bit specific files
diff --git a/arch/x86/kernel/shstk.c b/arch/x86/kernel/shstk.c
index c89891b2ff55..ec3073ce2b89 100644
--- a/arch/x86/kernel/shstk.c
+++ b/arch/x86/kernel/shstk.c
@@ -26,6 +26,8 @@
 #include <asm/fpu/api.h>
 #include <asm/prctl.h>
 
+#ifdef CONFIG_X86_USER_SHADOW_STACK
+
 #define SS_FRAME_SIZE 8
 
 static bool features_enabled(unsigned long features)
@@ -631,7 +633,10 @@ bool shstk_is_enabled(void)
 	return features_enabled(ARCH_SHSTK_SHSTK);
 }
 
+#endif /* CONFIG_X86_USER_SHADOW_STACK */
+
 #ifdef CONFIG_X86_KERN_SHADOW_STACK
+
 static inline int set_shstk_pte(pte_t *ptep, unsigned long addr, void *data)
 {
 	set_pte(ptep, pte_mkwrite_shstk(pte_wrprotect(ptep_get(ptep))));
@@ -650,4 +655,5 @@ void arch_init_thread_stacks(struct thread_stacks *ts)
 				     set_shstk_pte, NULL);
 	flush_tlb_kernel_range(shstk_vaddr, shstk_vaddr + shstk_size);
 }
-#endif
+
+#endif /* CONFIG_X86_KERN_SHADOW_STACK */
-- 
2.43.0

