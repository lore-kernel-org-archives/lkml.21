Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991456;
	b=R0NxmtX62P4vdiCPx/SvotPTkrNRl3cIUw2cvQBZPtpSfdvt3u4Z9ECyyxpqpUFKFTEy
	 kg/CRmEdTFFzH5uBNPQuxxaeLlKYGGAK2f7wK4L6epQjkJ19WEes6tCkDImp42odwmjaI
	 mMqbA7FVU0OUalvZEXSdf4RE1UbmaDKDRpCxUSIrQsDyemXIg48tivOWRQxFXEQBnBuoj
	 /Iu5qjIVXNXnrn+8ww+FrpL9eNt1Zff20nORyRlt/trTEy8iGR5GDFz7Dz7MZzQOv8Ws7
	 4MPkvhk5i0U0AeT3nlQzAXs/yaR23xHQB6UNmAEsVbREueGzS4vMTUyAhea3YvQyoPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991456;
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
	bh=65ZDurZjNAlDLGXC4tkvC2aZgPE/PP0caRPUyYLOiEM=;
	b=pdySW4VnHBRmuOMVsWt8tf1lmcV6Vqs2KeLRwVdkULlQfahTyhPjFIXq8RdMjmyVmIWI
	 ytkZP3QqP1ah4dQ4bYj3N473F/Essx4Ns6sWM+AmjK4iYN9krF2Nw1QLK30oio0SEx6k0
	 +kq4zl6P7IB+tUU9i57zKMUoyJfbursiuPmJpZ4EbKLqfuijB2W1+zr0I5FMpDFSaKD2O
	 Wh8smpNvGdlgftzqGDE+m8gD3pRS3EtKohW4P6kEkS2x8Ody4K6fcYKdaM1e2QkrruYEJ
	 bMTVYyTtx0deCAS60mntXWsjD+RV/xjVQFv7HZeN+T/v92C/A/Tm0+wJuJgsV9xb3Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hMXy3sGo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.22
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843F6606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hMXy3sGo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A2SGG+FY+xIRZABjXIIkLrM/VQU7CFiCD0AYCLBN1f+ff2/jOt/Yc5tbGMePFFI5Ym+sB/sjz3S0rXecOk0adR53Xltt0MVmb2Px8SWsQXmLYtF2G8QFleK3UMnb8iswCq7s2TCbILKZSec9fNp8kltmEQ5GLYvUYD3ADo8S4uTufValRXE2kRGHrGnyTmtB2ZsAb+YY/xxorkvEWayMzyS4mkNqnwpK9LWzZzWaVUXOPAVSuBZvUMX9NtpMXXOvUfpy3umEMo2CuwDnhNbKHo0bsW2MILhecCek4U/3lcgAsXb37mXx0BVugscbZulP/bqZky3jAOL59SFzDX1dnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=65ZDurZjNAlDLGXC4tkvC2aZgPE/PP0caRPUyYLOiEM=;
 b=UobswdrrsGcPJrx6ILw6eozo1TXn903rzvr3hESXlJ11tNLtphzP4jiFV7KzfIjqiuXRq7Mq8X5OBOdiFB2MN/2ATKrgm8guB6ME4a8cqgGj0OhV967ibxiLbsSDpZ1G5IEOhtNtukHntYL8cUAoB+Ye7fBRER5NMFRunhq1nLxEusdUVC1ERFgZzSK6FzfQp2fahuKebLwEAAhBl8pjPcmP/moQzVni8RUIjxzY/9ne7ekHv9DBFwQdKbeF5IJkbipLRucom00Yd+6omcp3QYEIhHPqV8wEsCp3jOcYfEu4VIoM/5BYv2RV1B5RXkcodNobPN7jXbIpjzXeVYHVmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=65ZDurZjNAlDLGXC4tkvC2aZgPE/PP0caRPUyYLOiEM=;
 b=hMXy3sGomCAI5koxYvBs71cH2/XDtsEZdoQS7pghNfJuCDEq8yB6KrX87A2PeFCqH/OncFe8Gv3pFr7eQrRutzM0TF1zwX6ywqn5MY4NLYmBOVHiighDyvtdkNO99o+ZiXRZxzwWvflk9PiuPlVQf73nEfnfuSARmGOHtF0lxQU=
Received: from CH0PR03CA0207.namprd03.prod.outlook.com (2603:10b6:610:e4::32)
 by CYYPR12MB8961.namprd12.prod.outlook.com (2603:10b6:930:bf::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 22:30:49 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::82) by CH0PR03CA0207.outlook.office365.com
 (2603:10b6:610:e4::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 22:30:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 29 Nov 2026 22:30:48 +0000
Received: from BLRKPRNAYAK.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 16:30:44 -0600
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
	<tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Kees Cook <kees@kernel.org>, Pawan Gupta
	<pawan.kumar.gupta@linux.intel.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Subject: [RFC PATCH 02/27] x86/perf_regs: Rename pt_regs_offset array to prevent build failure
Date: Sun, 29 Nov 2026 22:29:27 +0000
Message-ID: <20261129222953.9124-3-kprateek.nayak@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|CYYPR12MB8961:EE_
X-MS-Office365-Filtering-Correlation-Id: 7801c9e4-731a-4119-1ff9-08df4e686ade
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	/y2yPzTWj8hy3ZA0XIsTAsOoFmMcJhc2s4vw7afajuZqqOfCPRUpp00DStKTveDFrDH8kCHhqHhz1ktVh1zlJBgS4Xw1J1vuQu/oIUoKa7TbKP8Zw/T0LEBPCh/vGhgFEc3pU5Bu0aeID1O9ikMYGb41tOnafi6WW3KLvAw0gKonCP9VEj+N029b2rtdM6xbGdO30vTvH5PjlrYRsUSjlZ3r6bcXfE1/BQ41BpPdUHVppqMRHizhdHIcx2SjskBxKO2foI01NGm0OkEPIsCxPhpw3mCWFeITg4TXdqDLPT20+hoTRTGoqjBTKkAlQiCX8P1QbhZGmCze2PLI8yrmv8wWfTCsljklTHb00Cgn0LAIDDTNaygdntK+bUu0S8LVCqf4YRFBu76q2adnDDjKyXr/KCa2vy1C2ZzRoW2n0jAnSzVLZRP4fjDtB+M3vhsc76mtYSfaXeNhVuDjD+XERNLB3fObvaMUEgH0vojN3q7nC7m4uiEHHCD7NPj6Q3bS3zaX4fvHaoxuX8egp1c65zI/ur8DuDDqUol2OgXjdGB6rAcfMnpibgXHmJrDvCvzvt3NZzFYsb8N7VAKcQX3WyoeUfYZr5Zxnoyim/81mtxC+NzCicvzON3VeiohmIwufIZw5sMIsrtyqebTmZiS+6jCTHNsVzvY7V93pLOJgUtVBGRkdrioE7OJDAx1wJWMUNCat9QuekJB8sBTdK7ymw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8uxmYT+WjARIYGVIa4ZkjCjTTXOBBEfGL7K425vkbeGixnU6nXnLPuQif+m1zDlKMTnhDNw2yuOApGcTc4Sv2A88scvsle6FhWbBHew9JnlZZ/EkuzZ92oxPN4Eb1mcL6O8bJsihXOfd6Nrwa2XprB1rKi242kPijk4ppMrEBAvZY8edlM4TUr2Xj8win4LOPf3rEBV+JV7WKPwA5pt9DxXps30XCpfqZ8vairkn44hRH+hCT0/3+CPqfMFnUfeA8qlFN6xB3eyaX5+04f4zWPTw8GV0egayPMf+jkccLcxH7QHTEyMUcmTGiGI8weGcrBl0ZHTisqVGCYXpUU+9CECv3aUOTvgKVxeDnT1vOAztKxFp+hwjadcRxoabiIDD7alZRv34RjyVEge3Fp8+UHACsA+6vaWEqIUrkX3ErZ00tBEFuHKeB9aALaldqpuL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 22:30:48.5867
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7801c9e4-731a-4119-1ff9-08df4e686ade
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8961

Subsequent patches will add header dependency that will conflict with
"pt_regs_offset" naming. Since "pt_regs_offset" is a static array used
only by perf_regs, rename it to "__pt_regs_offset" to prevent build
conflicts with asm/insn-eval.h version.

No functional changes intended.

Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
---
 arch/x86/kernel/perf_regs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/perf_regs.c b/arch/x86/kernel/perf_regs.c
index 624703af80a1..444f41a8fa72 100644
--- a/arch/x86/kernel/perf_regs.c
+++ b/arch/x86/kernel/perf_regs.c
@@ -17,7 +17,7 @@
 
 #define PT_REGS_OFFSET(id, r) [id] = offsetof(struct pt_regs, r)
 
-static unsigned int pt_regs_offset[PERF_REG_X86_MAX] = {
+static unsigned int __pt_regs_offset[PERF_REG_X86_MAX] = {
 	PT_REGS_OFFSET(PERF_REG_X86_AX, ax),
 	PT_REGS_OFFSET(PERF_REG_X86_BX, bx),
 	PT_REGS_OFFSET(PERF_REG_X86_CX, cx),
@@ -68,10 +68,10 @@ u64 perf_reg_value(struct pt_regs *regs, int idx)
 		return perf_regs->xmm_regs[idx - PERF_REG_X86_XMM0];
 	}
 
-	if (WARN_ON_ONCE(idx >= ARRAY_SIZE(pt_regs_offset)))
+	if (WARN_ON_ONCE(idx >= ARRAY_SIZE(__pt_regs_offset)))
 		return 0;
 
-	return regs_get_register(regs, pt_regs_offset[idx]);
+	return regs_get_register(regs, __pt_regs_offset[idx]);
 }
 
 #define PERF_REG_X86_RESERVED	(((1ULL << PERF_REG_X86_XMM0) - 1) & \
-- 
2.43.0

