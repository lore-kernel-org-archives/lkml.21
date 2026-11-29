Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991686;
	b=F+k9MRBptz3HdPkrmg0m/PygnEzbmMfQtLXrEcg4iKiwVGWkdyiwc/3lxiOIpxHXlFKE
	 NJVzMXdMWmL+zROefoSGQRGiZxZflh/cBotKVzeTJoLfwNhvX9XRWxQPQQ6x4X/1fCGtJ
	 Y60hnS9I2W/iU+sPWNmhEyJ8ijepvxE5OIKeDRAwl5cVm7eGbc0CAU4VUdoI4JIJ2z9hr
	 3rwe0jpoSTUeesoUKwODottFEbKfh6XtgAcpAT4I29P+X1guFkv+0xOmkqQ75sPrYgZAo
	 NJZRpAlyEH87nRZe6CqY7UKxRMubNPfEU90TBQiEyTpMBY30qhgadVv0KHQMBSOXlag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991686;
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
	bh=r2vj6R1Ei5yTUodQ3r5TcFps3yRYNwW+UUU7AluFiL8=;
	b=QNS0Vowq5qrsncj2YZphrXmrSzrVYIIY/sl4zpo5T3yNNUTPdLzCj1ZRArvOwEWPGoCx
	 MeXDFw742kN7a4Ss3ulu1Zpy4tsCUzBxfbup1Fd4tfTY3OL8vlX+uEqUAses5QdKqIjoq
	 X8VU0qHDo0NQraB+YEbmiEQHQYBMi9Ff5plNrA0KAubYSKrDZH9Wn90kTvzkLGWU9ohdc
	 YiP6/svO4AVQSLEH5mIH5T7pPbawgxbCUXhrLnneJgRUm9xMyTFiKERNUl62GxR1B8N8P
	 G7EgrqDJusmMxBztxmk26Mob3XBALk8gnM1heAzos/F7mVYvJtSqXvPzAhjgdHcUnRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A910LH7H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010013.outbound.protection.outlook.com [52.101.61.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CCE606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A910LH7H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V8QWlBrtDtGJXTrlNiPs6CC9R/u9Hz1te0Jf1TbUlArE3Ch5CTtv51y1Xl00HPn3hcl2t0tWeeThITzOPW4Azf8dy3PL7J/BVgtoO3x7MwH6ypSPTjzi73sT/d+QUi9rUP7Vy9oP90YtlM+mgzSwzZmYwh9gi6x/q/yoHKUrhBNzbq+Ujr8G6u//vSXyRWqVot40AIvn1YssIEjB6yl5JL665HEiZodbpqcpK2OHPkcQ5BkhiBT4Sl9Ggf4XNZ4jSt/YDElHQDrJtoMbQazv3sqQEOj/KqLd4yrtzBuAbwfwsMmvZ/dmpVHKg9M+NQmYb6INJhWy1IWncr42KWhthg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r2vj6R1Ei5yTUodQ3r5TcFps3yRYNwW+UUU7AluFiL8=;
 b=h+RbnkKDI0BmGmxyayPlve+/jtQV9RXXGYQQajWz2LeCHJJXa9mw0Zl72wKzSVeoZJRwdbWxq7TTT/Xp75bOAt8qR7pEcsVGjRyJGiem6oam9PHtDIgEM7orARMx7QNekG49AYitw5ru+qhDvzl0cl/gnYL4XmpGNRMEpM5ryMYjG8r+4LLztGoaIcubnDZAyu3ZswzR04Jck3HestlhOlayskDVo4JUlsDhNP4ZRTiQq0O06OnlJ/1yclKgAYOFRd/23DNxP30iwjSisN8qEe7CCWmu8l7Cty/KdYv0/iGKNVI7JPOjHRXYIkXwszyfht3cgzIxhdJPBDhomy/teA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r2vj6R1Ei5yTUodQ3r5TcFps3yRYNwW+UUU7AluFiL8=;
 b=A910LH7HO0RRbHp51bd6PjD+TyDDzAqLraQniWMisoV6tZqLoVye3F3KURfanP1DFVgCQvBZ9vyXhYmG3P0nKfYY9fWMca2dEryJT1kL5UyU8CpWB7SGz/3G3MPVMbVAsRD3A6x1Ukan5AQKqI1XToaSTcqNiv2mXvZ0jfyIzro=
Received: from CY5PR20CA0021.namprd20.prod.outlook.com (2603:10b6:930:3::8) by
 PH8PR12MB6962.namprd12.prod.outlook.com (2603:10b6:510:1bd::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 22:34:37 +0000
Received: from CY7PEPF000000F0.namprd05.prod.outlook.com
 (2603:10b6:930:3:cafe::31) by CY5PR20CA0021.outlook.office365.com
 (2603:10b6:930:3::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:34:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F0.mail.protection.outlook.com (10.167.247.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:34:36 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:34:32 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 15/27] x86/rethook: Make the trampoline insert and return shadow stack aware
Date: Sun, 29 Nov 2026 22:29:40 +0000
Message-ID: <20261129222953.9124-16-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F0:EE_|PH8PR12MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b9ab1d6-4436-4452-fab4-08df4e68f2f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	/jLB7wTjzIQa0JYMliANxBm9FL8XN3sDD4uff2g8CJx+5gdifSiR9T12Vqv+VMnjDXhkbGhFq3kJX7IKtZcOuS24qNg0t6UKxSflLHgJ2WyLHY4UFWSCiR5bCl2OsirgfflaNd0o4mw1zFjFT+IQxlJOzE/4CPS4AQJPsG8awng8882/kb0Q3g0m7TZ3Wj7CF+WzM6ZWVcxAYsCFRin9cykBwSCtU7+76fw76HI5iNrh34bI7plLbTqxBGV4CtM2DHGenuXVOkPRcXDpURbudxyKFHx9SkqkP964gY3/YZny6dC5+2vMqcKVGnPOVEK1L43Qpv++sC9pI+z69zBx/S0PrFZrR5BC1QRSGTAdNPtu2Xtl9qty5jv54drqebw3kQvCmt03EbH+GtDtJFnHCQpFMivkW5YNrZTx+Y+cnhHvDATpYx+Vruqchsmj5cu2gMaS6AJmEgEB6e/3Ja86bnwDP8gLntaWSG9hdcu4xkV7XgFxIn4MvSX17BuDWGrmalEknOzlpCj10GpoBjTa+h+7EpKD8yPRltYmkH6OSpk2S+YpKxIT/YcRaF6XrNHmLp7ge3KwloeBhUYUjo1lu/xAWxjX3vU78faJggI9/8MDX/DNUejr24CVkA6PY7ov0ROIktD9ksHqVQW7SSauUZMju2bC7DTAl7rg+O3JDAoEPNQMkRDO7SG4Sf95iNjVPH6Lw9B9JNAZgqzM3ErHag==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LNd+TArqQGT8YJkRLiSilCIpKsqUjf1OrHjBkxKFD2Uk+2ymtnc3E5dRZqviLhRumBgHFlt/P8qn8/zuoazeHRT55HgltwNln3nikCV4rLiTblNsvJ4hok6gsPqCVdRcoCa/CwyBn7106gM1358SxBTKi2BQIgVa37RcTSXRsA7oZJh8sE6fP51s/ae/6bsPhPCSnhXjhLsoGVEWfybTXN2OgccsOHV8MNr6NjtZjPfh/MvbwRncCRTxXBmHGLDIm1T3j7TrlG5rfX24WCeDQe8en1nzmqqRyyW4tEDPuAWypZh2M/ZFvu5btRdaCbtoW0rOJvNo2xlc3YcEwGqG3cj8DoMGeCZu77Q+3V/DvkomnRsSqBwCiObrgN/xF0/l/bl3U8A0MZ92RG/KpdFklf0o55Q7YJst7bSD0ZtaQ//Y6Yma8ImtYwS8DB8yTmAq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:34:36.8624
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b9ab1d6-4436-4452-fab4-08df4e68f2f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6962

Use the CET helper regs_set_ret_trampoline() to insert the rethook
trampoline and regs_set_return_ip() to correct the return address to the
caller from the return trampoline's handler.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/rethook.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 974ef400b1b3..a5f92c3feedd 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -145,17 +145,23 @@ void arch_rethook_fixup_return(struct pt_regs *regs,
 
 	/* Replace fake return address with real one. */
 	*frame_pointer = correct_ret_addr;
+	regs_set_return_ip(regs, correct_ret_addr);
 }
 NOKPROBE_SYMBOL(arch_rethook_fixup_return);
 
 void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mcount)
 {
+	unsigned long ip = (unsigned long)arch_rethook_trampoline;
 	unsigned long *stack = (unsigned long *)regs->sp;
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	stack[0] = ip;
+
+	/* First return trampoline; Override shadow stack. */
+	if (rh->ret_addr != ip)
+		regs_set_ret_trampoline(regs, ip);
 }
 NOKPROBE_SYMBOL(arch_rethook_prepare);
-- 
2.43.0

