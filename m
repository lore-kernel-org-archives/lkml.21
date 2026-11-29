Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991632;
	b=fHU5VyAFZVQFAN4KAXnQabH4uGqDlMo9YznvXIrJfXFWSM5XD/P++KGaVrj3dw6r+1dN
	 qwCElDOwTuYlGH1z6kFHKMiUn7GdnLZz1ntnpfXgfzbWUnbMYhErIRB9Zd78Zt63HYKJ3
	 Bk03ZwR3XOrQBnCKkS0FIrHglIxFERPCYbGfJOSxw0/agjamKRJg1NS+cNVVy5PZaVEos
	 x6MbK+Ri+OnYfkdLrueRKorx3llXda61frcKtA+/P5LgCpoYtQ18KHHXh74DP76sddF4Q
	 ykibZtXdx0bEBvTyhPBYjLZBKaAGxCOdjMhqBPsRRqk0A8QnRTozm08HO6UGQU7drJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991632;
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
	bh=Df7dkbY1PmOhjZ/WHW0BpqHA9qokibZ0YQyBNc1bJGg=;
	b=R3GrAgiFBiinjyICFlbs4N2DAP9KWEoywD8pUChdaizqnS10syiPiabeV/ntzl9YASFX
	 aPCtnzjENNeKTpdUPlNDYqIVL4g+y037v7+suoZo56HvBgo7p69oGdJntWyqSkpcYEfsv
	 yAmyNaMKIJ1M+yKy1844SxefWXv45zYhqEDY5jxx/fbfZiEKavT9xXxp0h/ykgOWs4Ili
	 An3ckU3JbvALItHIsXYVvAq7Iwp0d7g8jpVRm5BGorgMkFsZ/V6ueOi/fO66R0PvLmLnJ
	 Jt5ilnKEACwzubMWMae5aItblYDP+VhrfVRlwWrkRbCZ1BOCPanw7GJHzp6oVG2wUGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Ce7Lt/KH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013016.outbound.protection.outlook.com [40.93.201.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348D5606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348D5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ce7Lt/KH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dxG68KCrUZYVraBycU7neauX9eny6Sa1p4zYseZ74dMaulEvFpD7vzf3DlZJO7NrGKIlksc40VvKUkIxALg9Uhwgpz2EEObNTj9yEQlTT/1PDpuVb8LVwtainh9CsSe4JB8+30HZRgSlXl/3/8peHfnlxPTwrJWyWMYpP+IZZMMr70bOHHljCe9VE7uoIAfghm/2SxB04r6C37jdbqgcWfT+LyocLHfRoabYo9XAuRmYHOkjrsf1JQpoT6ayEkV6/Db+j2zIMyRlxhQOrykgwQVVNCo3BXsGxllTMF0i39wWCPMltA0t3lMVNnNko3d70q1rGSPzcbGCxKLQfDMrtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Df7dkbY1PmOhjZ/WHW0BpqHA9qokibZ0YQyBNc1bJGg=;
 b=iyY1kdEMy+3KHfz0hfQc6EXtREkBjul+HQsFn88NwUKXDk3JoLyYtk/sK129ZCYAp9Aa6Tz4eWRmyIWwRp8KkLmtBF/BwH0k2lnze4GU4jOHQRl2QoTPsjyz3kmMSEWdQ9P1ZYTJPhX4/b0AlzKD6HwdSSKlEm81Xo0UL2/0lcOBuT/W9gOmEcZpr7SBdMgYRpsIGH/KUKEYkrqGdh5Qh9Ix/TF2lacLpfy3QnaDCxPHVOIOIGRDEvS57vfOf5ue7DUviaXRW+zrGchPD8tzwUxvzsMkp1MFz46Z8og5MWhZD4bkmw7qmC1D1FsyfHInAuddqDp72eHPa1kvx1tgZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Df7dkbY1PmOhjZ/WHW0BpqHA9qokibZ0YQyBNc1bJGg=;
 b=Ce7Lt/KHVNfc6zezNB/di/1yMS5ZnK7aa3O+eL57GWuTSjzlca0DWeMR8l3izJIajB+FiHJngroGNQltNE4/mVQjCU0jdjorelmpwEDjoWXh3y/RWbOmf2vG9XfIIUl+f9ljyngRBGdbH+zBDQ6cLbU0v4RVIRSMK+Gpl+oy/AM=
Received: from PH8P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::24)
 by PH7PR12MB6609.namprd12.prod.outlook.com (2603:10b6:510:213::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:33:45 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::5f) by PH8P220CA0004.outlook.office365.com
 (2603:10b6:510:345::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:33:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 22:33:44 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:33:39 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 12/27] x86/cet: Make regs_set_return_ip() helpers context aware
Date: Sun, 29 Nov 2026 22:29:37 +0000
Message-ID: <20261129222953.9124-13-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|PH7PR12MB6609:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a8a065a-124c-413c-633f-08df4e68d3a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	mjck4M4sDLAO5vilN8Zo8iujyLNMewIQ4QGKRUJKIvO1wexbv2/tmz8mYGKO91bvQKm/YngjtcUeVo/0C72PFnMKO3irN04NMEk7oyiY+/uzwNTg1Od5Iy4WJC/xTpM0foARrdAzSBP/RxHN5otd4+MMSPK5qlOvuxS4zJpG60X5hD+dGCkHjvkVryZzSmeUFxAoW9TcQA8ka5wU9r6zdLVSFeYevuCt8pOVlmJvc9gbRVuZuMEL8OdzrGpfSJETd8lBTyi7nVvnUXWeUa/WxFqnckNYMPt6MhRBXsw2KnF9Sh6BJE0qvMd3Ec68PiK6dmYL2v3bmDVCjQOHaymsWWp2CM3ULxW0NgaQQvRzn9du+vXxcyh96DbN91jlQs/52Gk+FHViKrhGrbDBO2yrepgqb2x7B7PSbdAWqjDnW/QpCC2Ao+24INiMqtFEOATx3yjLyNjIJIgoFcd1XJePOLEP9TX1B5jDPXEtNdyMkCUvn5mfQX5fHmu3wmWpw+aF2oP789pSIgjjTnsgwVyFAGRvp2k7x+me4Td1GWgLIbG2EPMaIUK2nzRRESTQ+aaLnx9so9za3EJhF9qNY98cs3HnwH6491muTeM4gQPeGdtW8KMhaYleD5PRBKwLy6yt4op0E1Q9ci+La81hf+SrYTy9I37nfOV+1bu12A1Mo2ELz1oln5RGQMGpdtpZ+yIi2xFcAHuZoypkmkRXuDXIuA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B+djPDyQ+VXtZa4QhDa//5IMrajmNwJRHj2Sko42OD2Q7+cDuZmLA0docDCI3UmkaG+qdzgD6KcW6RnD6X634MVOaGZhYg/8xE/NwjyrpCBE6JdR++lWdoGFHHAO9FxbH40sfY7ZpMjrxkYN1PSQrMU7UZ3hG24ge+H6eZU1HUPVIXhqeQ8s2E54qbjGp3D49CWka+KhBGAZdq6jvcvzipvcmGYa1LKuLu0b3E0SjqLPPrOIUf+xtn6w8YbOLUnxI7GsuD6a2bCIPJNcLwqBWB6TrcP7BkCevETKrLiPVQv2Y4Pc3XvnnEJLEAU2amlTiWzse3PYrg77wc2ah4LFrF7w1L/9MhmMpH74sF1I9QMCv9CMtnC9RIdaN+k2HF09pzYk4eABrrkIckN1QAcMFa4ZsyASrRavr8R2tmuv3KQG4DYnFqGryEZNqMPL61Aw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:33:44.3552
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a8a065a-124c-413c-633f-08df4e68d3a7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6609

All the known locations that can genuinely change the control flow have
been instrumented to advertise their context. Use the context
information to set the return IP to the correct shadow stack slot from
regs_set_return_ip().

All the emulation helpers are still expected to be called from a #BP
that inserts a FRED frame and any violations from other contexts are
warned about to help debugs and any shadow stack adjustments for these
contexts are skipped.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/cet.c | 41 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/cet.c b/arch/x86/kernel/cet.c
index b037508215c9..fb80c841bbfb 100644
--- a/arch/x86/kernel/cet.c
+++ b/arch/x86/kernel/cet.c
@@ -275,6 +275,7 @@ DEFINE_IDTENTRY_ERRORCODE(exc_control_protection)
 noinstr void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
 {
 	struct fred_shstk_entry_frame *ssef;
+	struct kernel_event_frame *frame;
 
 	regs->ip = ip;
 
@@ -284,11 +285,34 @@ noinstr void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
 	/* Only kernel-mode events save the 'ssef' pointer. */
 	WARN_ON_ONCE(user_mode(regs));
 
-	ssef = container_of(regs, struct kernel_event_frame, regs)->ssef;
+	frame = container_of(regs, struct kernel_event_frame, regs);
+
+	ssef = frame->ssef;
 	if (!ssef)
 		return;
 
-	wrss(ip, &ssef->ssef_lip);
+	switch (frame->context) {
+	case FRED_ENTRY:
+		wrss(ip, &ssef->ssef_lip);
+		break;
+	case FTRACE_CALLER:
+		fallthrough;
+	case RETURN_TRAMPOLINE:
+		/*
+		 * In case of both RETURN_TRAMPOLINE and FTRACE_CALLER,
+		 * regs_set_return_ip() is used to hijack the return
+		 * from the current frame. Just set the location at SSP.
+		 */
+		wrss(ip, frame->ssp);
+		break;
+	case OPTPORBE_TRAMPOLINE:
+		/* regs->ip changes from optprobes are ignored. */
+		break;
+	default:
+		WARN_ONCE(1, "Unknown calling context %d! Expect #CP\n",
+			  frame->context);
+		break;
+	}
 }
 
 /*
@@ -317,6 +341,10 @@ noinstr void regs_emulate_call(struct pt_regs *regs, unsigned long ret, unsigned
 	if (!ssef)
 		return;
 
+	/* A CALL emulation for !INT3 events are ignored. */
+	if (WARN_ON_ONCE(frame->context != FRED_ENTRY))
+		return;
+
 	/* Someone else emulated a CALL for same frame? */
 	if (WARN_ON_ONCE(frame->fred_exit_work_flags))
 		return;
@@ -371,6 +399,7 @@ noinstr void regs_emulate_call(struct pt_regs *regs, unsigned long ret, unsigned
 noinstr void regs_emulate_ret(struct pt_regs *regs, unsigned long ip)
 {
 	struct fred_shstk_entry_frame *ssef;
+	struct kernel_event_frame *frame;
 
 	regs->ip = ip;
 
@@ -379,10 +408,16 @@ noinstr void regs_emulate_ret(struct pt_regs *regs, unsigned long ip)
 
 	WARN_ON_ONCE(user_mode(regs));
 
-	ssef = container_of(regs, struct kernel_event_frame, regs)->ssef;
+	frame = container_of(regs, struct kernel_event_frame, regs);
+
+	ssef = frame->ssef;
 	if (!ssef)
 		return;
 
+	/* A RET emulation for !INT3 events are ignored. */
+	if (WARN_ON_ONCE(frame->context != FRED_ENTRY))
+		return;
+
 	/*
 	 * Return target should point to the old SP on top of the shadow
 	 * stack that was popped from the regular stack.
-- 
2.43.0

