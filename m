Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991667;
	b=U54Xr/yuWkQ2JG3MNn49XSXeACA3kkrHvXriAInv/QCX0QLVX/shgiJ+tHfCLT+uLDND
	 OhZnIrVUnl/S93bn8qoByzyFATHfxQmjcLpTxYP2VYGINlnKefJ4par+gv+gd2g7ouETM
	 /MILgjmi0CbcBDlEmyiBi3oCBkUTOHbHBjamvhyw57b0CvP9KejhFOAHeDGv8iND5CDJ/
	 an2IWp1cuHLihPD0oFlO8aqLXZtFgkF2E5TMTLpbz60W/70XneibvI1iCqnnDWIYrUUXo
	 p/rs2E18ivK1yeoYbWvQ+QV20npTslkpoFt/BUbzcKWriLzBL70wJArxBnSvkPb4/lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991667;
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
	bh=SJKEMrY7gKzLex7CAebOJ2iaEpQZu0QFgPI8C/uXSS0=;
	b=S0O5pWmWm8luRBGEM+5RE+EQubNfnnskaeJ8JdAWr4f75ORUvQKzWxfIlE9UiyyRHeBK
	 BzpIDAGZzbrAl3ryzLvEX48FFRCLs7kLMIbrQZuEq9EPbFmw1RhbMZZIi1oaSreA+gIYW
	 iMqml4L7d8IGV/d/6Z9svNgsGAbHdXiCub4j/vUQa4/VLnYmoo59GTTYsiwYA8vi54pMI
	 KPIO1dYrly2yu5NcelRygjF+Eo9CsKXCYkkMHZObLOVJ+sqeQFw040b156r1DK8oymzXL
	 W5sAct5k1GdaHKd4GhJLKk0IAn4C1/WPJnkIS9HUz+POFAC5QpH52wnzpcTTebPWeMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tUgBwm0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE70B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE70B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tUgBwm0w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZuEl6C5qjQFibOfaCuObxRDcPs1ab5Ur8Y1U8HI0f/Fa0EVZn9xYTBZ5buA4ITY6CGJfPL2cYVpDP16d6s87/N8bSMxeZ+magzh3YH8vGDUh5XkChQRAqvVvPZYtg3kuMfquUxGSliiAU/uQ6uUy3N4ga7pUUTePQB+G9u7VvvoaK9aAjQYWKo1uLJG/EBVHwglXOEHlk4dGF9Q/lfW1XTF3rdWvH+1BnJ2WwnWNMrgYgwTTApZnBiRejLj05mlppNMHnv7m1MXjqltYtu8woYvO8bKzFwMXYZcbaiyazMc6pziNO37SUI9FO7z/ea5T1+hN+dQTyAiR5KQ485JYLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SJKEMrY7gKzLex7CAebOJ2iaEpQZu0QFgPI8C/uXSS0=;
 b=mzzpOQnph+ZkQleKvO7sDJ5YotXgvUfAJtATQEctO46KBSm1TJmAm8W8MLHrnox1ltIdvEI8S4BfMPr2pI35/R+1fRO60B2QasHqnfQpoGb/HHNKVMwsb+VOrl2ZufYqWD0IO2yH0/inqYJIArAXiRjqWig1Gh2PhMllUhzCtFmIC06ewq9YuNkuwDBcDQ06c9fdx9LeVbY8zVIEmIQohWNDp4RFkm2sxSzxHPJYEAW08fexcwZFNf1gz/iUQOz7/m+nsGgUFlqmUbPIA+ZJb177Kr8cCNKBpd0he7/ddwDgB2hXyPICBa1j/N+7o6Iqrh0G2Noz4sWLiHZfUj51qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SJKEMrY7gKzLex7CAebOJ2iaEpQZu0QFgPI8C/uXSS0=;
 b=tUgBwm0wlMUZadzJtMw3lUYyULxqMmVPqd4VEscPZPr4sDFRXNI/xbthzn/Ou4O1jW8/7PUpiKfiIUn9yLOHUs/MG5rSRD1OMZRP5xn60fJfdcPsp8+RcOc1t1cViGdnJ+Glu7NWafn3iW9b0+DzZlAP24281d6rqgDSculjdfk=
Received: from DS1PR06CA0021.namprd06.prod.outlook.com (2603:10b6:8:23e::6) by
 DM4PR12MB5914.namprd12.prod.outlook.com (2603:10b6:8:67::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 22:34:20 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:8:23e:cafe::a8) by DS1PR06CA0021.outlook.office365.com
 (2603:10b6:8:23e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:34:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:34:19 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:34:15 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 14/27] x86/ftrace,livepatch: Use CET helpers for ftrace regs->ip and trampoline redirection
Date: Sun, 29 Nov 2026 22:29:39 +0000
Message-ID: <20261129222953.9124-15-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|DM4PR12MB5914:EE_
X-MS-Office365-Filtering-Correlation-Id: 01555ed2-bfaf-487d-e5a6-08df4e68e8ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|10067099003|56012099006|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	uDWNsSDJI48i9BijmS3tJqyGN86ZoYLVgf89lo1dwF5A8mtT22MJ/yeagghDvdrz5uGMaYQzkC2ymAHwVb2Y9KzvtpM1ELtgmdt2AndwtypOs72ApsLcCGQhiiF5hlTn8vONE4kyCyySW0vUlfzYWLMQyTvIEdoDkpH3J3OaNf/NXQgTtWYdeSANggBCTXMTgE2UHhsxbdRfGrD8dFUxfdR6W4P5XNVu61yUOpEW0kgwgtzZeV7kPqqfm4ZVhASy2IRxiMxXmkkk/ZqqcAqzDNKbzt9zxcHe1HDpJT+4Xe0+Fzlxe8NaVOf5uCneslePOvefyvxbMg5WfchpygkXWnbagdZlXwvVVa/7ylq1dvkTWIOEng1myZ6GnWCgpnHMRYg37XvxPWcfSpB+pQuqQs6ce77LMPLSkUKVZKa86nDu8bgoL8qhEB+CwyVnNoeNIHhGNG+Wtim3ksu5JBJgK/NC/q0dJgigpXcE14t+FRVlg2cGvd5xffNDcvmZFvvTnQh37q7FzMfz1dojBUkGpaiE50LrjNDMRFsenamimQRqRs8oE/z1ys/+V/MlOlnTrs/OOp+1rDSMddyXTYYaUhDr+ds9RAh48FnWrNJ0oCvGbl/NJxasrvUeCjN6aFG69T3OY4aNg7OUxDsbMAKJtcr+Z4ZhDjtXmI/fKVQUuhxESXvkQ5Y+mvqe00/dwNgYOqqZi+xAcBOaL/PY9qDF+w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sjRdhuoJa2n11V1DvJW37njkx7ZUtw/sYXsHpcRpFKzniWmzAFB5kB+tyoUMyxTuLciTgX7KMASMA8hx4iCQODwVj3IOvQMevaNC4ghIJAYJjiPFpfG8GSESc5+wbLfLqf+ztEJrJhiZlWylkYdp1tnnVMAqwLcUk6uZDPxOMzlPkKPtgzkI+ZnY2nLIHRhXnCD3JEBP1gR9849tenI1WtWYliC2l3rSz2KFCoocFYtVWMcmYoR7HOQY3tuk6cjz8RnaAOkJvQ5YValQ3rT+zfF9Uew8o4P1nc92ddmwPaabM67AAENyBnD8zKdndQ5tSOkxKbG3c7nCoM+dngzgdbgkbL5YBMuslO7Xn8I67pCdUzLMOB34DwcaOnOtzzdp78pEKIzRYZGee89EwufeV9v61hMlV9VH3lQvDoZJMy78Djz2fzCfdRf6dhSVhZw2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:34:19.6170
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01555ed2-bfaf-487d-e5a6-08df4e68e8ab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5914

Ftrace core uses ftrace_regs_set_instruction_pointer() to redirect
regs->ip both from ftrace_caller and from ftrace_return_to_handler
return trampoline. Use regs_set_return_ip() to redirect function
execution while correcting the shadow stack.

Livepatch too uses ftrace_regs_set_instruction_pointer() to redirect the
execution to the livepatched function. As a consequence, using CET
helper for the regs->ip redirection also enables livepatching.

Use regs_set_ret_trampoline() to insert the return_to_handler
trampoline.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/include/asm/ftrace.h |  7 +++++--
 arch/x86/kernel/ftrace.c      | 20 ++++++++++++++++++--
 kernel/trace/fgraph.c         |  1 +
 3 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/arch/x86/include/asm/ftrace.h b/arch/x86/include/asm/ftrace.h
index c56e1e63b893..de4f71566a36 100644
--- a/arch/x86/include/asm/ftrace.h
+++ b/arch/x86/include/asm/ftrace.h
@@ -68,9 +68,12 @@ arch_ftrace_get_regs(struct ftrace_regs *fregs)
 		(_regs)->flags = 0;			\
 	} while (0)
 
-#define ftrace_regs_set_instruction_pointer(fregs, _ip)	\
-	do { arch_ftrace_regs(fregs)->regs.ip = (_ip); } while (0)
 
+void ftrace_regs_set_instruction_pointer(struct ftrace_regs *fregs,
+					 unsigned long ip);
+
+#define ftrace_regs_set_instruction_pointer \
+	ftrace_regs_set_instruction_pointer
 
 static __always_inline unsigned long
 ftrace_regs_get_return_address(struct ftrace_regs *fregs)
diff --git a/arch/x86/kernel/ftrace.c b/arch/x86/kernel/ftrace.c
index 17d6edfcb7e0..245deb44075f 100644
--- a/arch/x86/kernel/ftrace.c
+++ b/arch/x86/kernel/ftrace.c
@@ -651,11 +651,16 @@ void prepare_ftrace_return(unsigned long ip, unsigned long *parent,
 	if (unlikely(skip_ftrace_return()))
 		return;
 
+	/*
+	 * This is only used for !CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS
+	 * (implying !X86_64) and does not need shadow stack handling.
+	 */
 	if (!function_graph_enter(*parent, ip, frame_pointer, parent))
 		*parent = return_hooker;
 }
 
 #ifdef CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS
+
 void ftrace_graph_func(unsigned long ip, unsigned long parent_ip,
 		       struct ftrace_ops *op, struct ftrace_regs *fregs)
 {
@@ -668,9 +673,20 @@ void ftrace_graph_func(unsigned long ip, unsigned long parent_ip,
 		return;
 
 
-	if (!function_graph_enter_regs(*parent, ip, 0, parent, fregs))
+	if (!function_graph_enter_regs(*parent, ip, 0, parent, fregs)) {
+		regs_set_ret_trampoline(regs, return_hooker);
 		*parent = return_hooker;
+	}
 }
-#endif
+
+void ftrace_regs_set_instruction_pointer(struct ftrace_regs *fregs,
+					 unsigned long ip)
+{
+	struct pt_regs *regs = &arch_ftrace_regs(fregs)->regs;
+
+	regs_set_return_ip(regs, ip);
+}
+
+#endif /* CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS */
 
 #endif /* CONFIG_FUNCTION_GRAPH_TRACER */
diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index ed455b53513b..2ec8140e5c33 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -822,6 +822,7 @@ __ftrace_return_to_handler(struct ftrace_regs *fregs, unsigned long frame_pointe
 		ftrace_graph_stop();
 		WARN_ON(1);
 		/* Might as well panic. What else to do? */
+		ftrace_regs_set_instruction_pointer(fregs, (unsigned long)panic);
 		return (unsigned long)panic;
 	}
 
-- 
2.43.0

