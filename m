Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256119;
	b=JiiioLqIKsSk47M+ckF6HVUmpF45OhorctmFBkKqTB2ymtCCuNKPytTcQxTFa0qQUUlr
	 /LvYv6CzMukeJGMAs3H5nmXGIzv+BY0zTUACJzn1QC4ORv8NMzVxNvrZCNhTSrinV+zh9
	 HNUQfG5y55eNHb+F5he8j6fhA9cem4aZLil/xhmkRy9iTjWysslX6fWvM2kbGYIEaodII
	 6WuWQhdhHx/nn9YCnpPGJTVFN/v8PrCvp+OkrV3eNHNWuw0pw1COyuHFJfz3Fu1kz+gNU
	 cDbdStfXkY2N26ur1TPdzkglH9NLaQr36becbawo/dE4QKUpkx//OtDNxag9bBKei3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256119;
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
	bh=gPnTV1Z7FCnL9kRwn7LxYh+7sxDiJ+HUjSoAxQwxv5g=;
	b=peRuaOoAH+MkkqfEe9+8rRKxveBenqBTgb+sf5e+xzfGqWdL9r2i7KS/LuDdb0a4sI6K
	 xmBU2Dm/T5lo08T970hEEPQaKYZ1gcKyow3NUTlAooyJXOudyvFyXbhak7Lvv+1WKcR8z
	 CrpRQ59a3NK9IJvPBbFV/AE73DVh7fesICCIMhZTByNOPaeBGjoUOviux0O5dRI/oScOw
	 6MtDCGYpZqhkY08Ja6bbYJcUPXw2b08+dfl22q/Oudv2f/ZxgxcsglbQhrOcq+SI0XBHu
	 xxU/WGcxd9dtpJtgEheg5nToZ0B7DAhJ7CE2bon/xs7kWsCREL5g5mq5TDGzJqzvr0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cT5ZO5nx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.18
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012018.outbound.protection.outlook.com [40.93.195.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26CB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cT5ZO5nx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GG0y8DJ6udIP+GwinnF5kQ5mm2x2AwRtN0gClhE84bA/D2Gy/VEoEPmTyjzGXe+Bt0+ftki1yHvH3lehdOPH3Y3KNU+gWPLNP2WUSiTs7bF69HmHYARMb/Xolvk+/n8fjerBqlZNE6OzsQYgWkhivgllw68GxzlWMPyKbi7lBi/90+X3po8E36U6VjglIIt0VaDJCoRJDBDdgsg19bueiU95Wt76tZOFcTS7NlOgdbBjduxG6UPYeyryhlq/DSpUrxpSt/IiFe5ouvb+PCaQVTQFd7buHTIVXpm+iOSPpS/wV2VJbAxXqMfSJfGrVM/Q0g/wQl/sKw8XOgarjFIGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gPnTV1Z7FCnL9kRwn7LxYh+7sxDiJ+HUjSoAxQwxv5g=;
 b=XdJiXjzq8PLWpEhL4HjtZLRcgXTBCJDAOhIn1D/8jNgyes77+DsGOde7q1h8zqmryiUIEuqsHvc5CP/tWnVZQebefnrQW8Njjy08ItjhAP16clJcZ7NRjgZhYleD1XDAjt3T0SKHOaoxa1PZLzxDtld4WyY0+gy/to5F2yS7q8G4kQm9f5Erc6SlNvA34P1uVAuUPybjBw0bDgRhIL6sCfL2+1XEpjefS1TdZKPZMI4fR7mb8wsMBH86lC6Jm4kyd9m/EPo1yKC+iL7T1ebc5fSol8h4wWClX/A0ACiwSexm3fHXBTQrtu/o84dXa8sFdB4fybpe4b1fOITo0WuwMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gPnTV1Z7FCnL9kRwn7LxYh+7sxDiJ+HUjSoAxQwxv5g=;
 b=cT5ZO5nxObTz1utHP6JQbR7S5lrPe3wrNX0qzIJ6VJeRIl1fkvfAtRowa6RKAiagpDOqMHVWxMH/tbT0vE2M3PMLD1NuwbGxuR0F/QWt41Xs/NBAv5/JIWdjq4JE3weZY6+08zlqNPO721Fv9cX0yMcCaZSF5rhUCXD3/kdn6f8=
Received: from PH8PR20CA0001.namprd20.prod.outlook.com (2603:10b6:510:23c::15)
 by DM6PR12MB4138.namprd12.prod.outlook.com (2603:10b6:5:220::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 03:35:13 +0000
Received: from PH2PEPF00048915.namprd05.prod.outlook.com
 (2603:10b6:510:23c:cafe::14) by PH8PR20CA0001.outlook.office365.com
 (2603:10b6:510:23c::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sat,
 26 Dec 2026 03:35:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH2PEPF00048915.mail.protection.outlook.com (10.167.243.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:35:12 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:35:12 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 06/11] x86/sev: Route unsupported APIC register accesses to the hypervisor APIC emulation
Date: Sat, 26 Dec 2026 03:33:08 +0000
Message-ID: <4ae5a64a0cb79233e760b833da0f42947cb6652a.1798253969.git.huibo.wang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798253969.git.huibo.wang@amd.com>
References: <cover.1798253969.git.huibo.wang@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048915:EE_|DM6PR12MB4138:EE_
X-MS-Office365-Filtering-Correlation-Id: ee11ade3-9ae7-4501-691a-08df6301400e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	J8FmX1/G/VZNcgL0WDCr/KlA4MBu5vItXTzt6sRMp3lFc8lvL/U8EFWYpDROft7rAYey4JLBydHbjs22t0eRkPhrKjlilRmdxbIlLKeBL/UsfZVPUQ98RqYF9MGySyFudTxJ7iYocrf6X3+DyM682SXzqJjvBAE6+Oy4+cv/JvwD9l5+eQez0/GMhHF18Hzjq/s1sB5gQBDmR7uwXr1fgRg6dGYJivlcN5bCXsJ8oSEtHN7d4rrb8w0En0vqy45/gopaxNTRerF+ZIwlkJF1u55u0fCZeNEQeztyxx2xyXteiLT7UkDsEFu8pFb63Mw4xqKGcgcKgnVQXdNfehg7d7j4WYxNzkWUFf6BhU+xjvFRkOi4tUbs2H8EMwu+IjmFc7yqHz2myQr1gex1MBJcS7a1rFCQnN6Qh3lJH8/4mCiBYA1/yN4Zi1q4sC4Jc8mA7XJy6jUwAHp+HaxreS5HJ5Se/KqUYtmEqvgbC08JCQs09iR/8+xe0cwTEOfcxQ7UOifSrzKVd6zmGOFo0KqWN0Zk9etoNNdj4s4w+QEICSpEqcuG+kDOazqSk1apfSJXAVQxcB/+HkvMRinJUQp/PCxAOcYp5VU1u3Henp1qxSw8QW7eVciZ3BAGSvb0/FRCTnxHhUcsmZ6xBrzIdtt+c9yBzePBGgWn/mZ9whCWjXHoGRiIHJQc7I1EtS15j7pk1gQrjauPCqlumdPXJuiepA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hOfGI2rw9OM8ES0Qw1tu50Ews864BP6fDREVnTWIRFrdj4e//1+rd8YDNuHLoITrBkgmTTOadFC67C7ehImWDw4E7VwgwEvDCPIIsIwHoLLLGUmGcARidZsdQ6q4FzRNNpFSyF/bH7lKKidLmm5jksrVmG+J5HInjDVIat5TdwaGM0it0zbRJYxzXHeypcjxFd+2KgMmAINQ7xFkiDhd8aKiqOttTQSD4+hj6jMcfe2CIUrZwjrAt3FaLs4jrAnskIRJz3sjmwZnLoDjZ73kJo9GbXbGcbwy20yTK7KOz1sCQ2qg5/W4nc9ieRSPgnbwYHCwpbeQUndWr3xLwmEM65E2Nj6+R8ZkmsMphmQMs26HqNxvGdB2k0b6cnhFyw7fPNtYK+WknDPbzjvDZUpSHa2jtFzQIaLRfdZscLhnMgamgxJl6trKb4Fh5o++i5Gn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:35:12.9414
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee11ade3-9ae7-4501-691a-08df6301400e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048915.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4138

The SVSM APIC emulation supports only a subset of the X2APIC MSRs.
Right now only basic APIC functionality related to interrupt delivery is
supported. Therefore, route the unsupported ones to the hypervisor's
X2APIC emulation.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/coco/sev/core.c            | 46 +++++++++++------------------
 arch/x86/include/asm/sev-common.h   |  1 +
 arch/x86/include/asm/sev.h          |  8 ++---
 arch/x86/kernel/apic/x2apic_savic.c |  8 ++---
 arch/x86/kernel/apic/x2apic_svsm.c  |  9 +++---
 5 files changed, 31 insertions(+), 41 deletions(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index a954d7be9589..7feab74a48e7 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -990,7 +990,7 @@ int __init sev_es_efi_map_ghcbs_cas(pgd_t *pgd)
 	return 0;
 }
 
-u64 savic_ghcb_msr_read(u32 reg)
+static u64 __sev_apic_ghcb_msr_rw(u32 reg, u64 value, bool write)
 {
 	u64 msr = APIC_BASE_MSR + (reg >> 4);
 	struct pt_regs regs = { .cx = msr };
@@ -999,49 +999,37 @@ u64 savic_ghcb_msr_read(u32 reg)
 	enum es_result res;
 	struct ghcb *ghcb;
 
+	if (write) {
+		regs.ax = lower_32_bits(value);
+		regs.dx = upper_32_bits(value);
+	}
+
 	guard(irqsave)();
 
 	ghcb = __sev_get_ghcb(&state);
 	vc_ghcb_invalidate(ghcb);
 
-	res = __vc_handle_msr(ghcb, &ctxt, false);
+	res = __vc_handle_msr(ghcb, &ctxt, write);
 	if (res != ES_OK) {
-		pr_err("Secure AVIC MSR (0x%llx) read returned error (%d)\n", msr, res);
-		/* MSR read failures are treated as fatal errors */
-		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_SAVIC_FAIL);
+		pr_err("APIC GHCB %s MSR 0x%llx: error %d\n", write ? "write" : "read", msr, res);
+		/* MSR read/write failures are treated as fatal errors */
+		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_APIC_MSR_FAIL);
 	}
 
 	__sev_put_ghcb(&state);
 
+	/* The return value will be ignored by the caller for a write */
 	return regs.ax | regs.dx << 32;
 }
 
-void savic_ghcb_msr_write(u32 reg, u64 value)
+u64 sev_apic_ghcb_msr_read(u32 reg)
 {
-	u64 msr = APIC_BASE_MSR + (reg >> 4);
-	struct pt_regs regs = {
-		.cx = msr,
-		.ax = lower_32_bits(value),
-		.dx = upper_32_bits(value)
-	};
-	struct es_em_ctxt ctxt = { .regs = &regs };
-	struct ghcb_state state;
-	enum es_result res;
-	struct ghcb *ghcb;
-
-	guard(irqsave)();
-
-	ghcb = __sev_get_ghcb(&state);
-	vc_ghcb_invalidate(ghcb);
-
-	res = __vc_handle_msr(ghcb, &ctxt, true);
-	if (res != ES_OK) {
-		pr_err("Secure AVIC MSR (0x%llx) write returned error (%d)\n", msr, res);
-		/* MSR writes should never fail. Any failure is fatal error for SNP guest */
-		sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_SAVIC_FAIL);
-	}
+	return __sev_apic_ghcb_msr_rw(reg, 0, false);
+}
 
-	__sev_put_ghcb(&state);
+void sev_apic_ghcb_msr_write(u32 reg, u64 value)
+{
+	__sev_apic_ghcb_msr_rw(reg, value, true);
 }
 
 enum es_result savic_register_gpa(u64 gpa)
diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
index ef9761a945f0..b53b05e2caaa 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -211,6 +211,7 @@ struct snp_psc_desc {
 #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
 #define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB */
 #define GHCB_TERM_ALT_INJ_FAIL		14	/* Alternate Injection-specific failure */
+#define GHCB_TERM_APIC_MSR_FAIL		15	/* APIC MSR failure */
 
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
 
diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index 6496b376452f..d916a5dcd6af 100644
--- a/arch/x86/include/asm/sev.h
+++ b/arch/x86/include/asm/sev.h
@@ -542,8 +542,8 @@ void __init snp_secure_tsc_prepare(void);
 void __init snp_secure_tsc_init(void);
 enum es_result savic_register_gpa(u64 gpa);
 enum es_result savic_unregister_gpa(u64 *gpa);
-u64 savic_ghcb_msr_read(u32 reg);
-void savic_ghcb_msr_write(u32 reg, u64 value);
+u64 sev_apic_ghcb_msr_read(u32 reg);
+void sev_apic_ghcb_msr_write(u32 reg, u64 value);
 
 static __always_inline void vc_ghcb_invalidate(struct ghcb *ghcb)
 {
@@ -652,8 +652,8 @@ static inline void __init snp_secure_tsc_init(void) { }
 static inline void sev_evict_cache(void *va, int npages) {}
 static inline enum es_result savic_register_gpa(u64 gpa) { return ES_UNSUPPORTED; }
 static inline enum es_result savic_unregister_gpa(u64 *gpa) { return ES_UNSUPPORTED; }
-static inline void savic_ghcb_msr_write(u32 reg, u64 value) { }
-static inline u64 savic_ghcb_msr_read(u32 reg) { return 0; }
+static inline void sev_apic_ghcb_msr_write(u32 reg, u64 value) { }
+static inline u64 sev_apic_ghcb_msr_read(u32 reg) { return 0; }
 
 #endif	/* CONFIG_AMD_MEM_ENCRYPT */
 
diff --git a/arch/x86/kernel/apic/x2apic_savic.c b/arch/x86/kernel/apic/x2apic_savic.c
index 4bc6d7e018a5..990e4a379e07 100644
--- a/arch/x86/kernel/apic/x2apic_savic.c
+++ b/arch/x86/kernel/apic/x2apic_savic.c
@@ -72,7 +72,7 @@ static u32 savic_read(u32 reg)
 	case APIC_LVT0:
 	case APIC_LVT1:
 	case APIC_LVTERR:
-		return savic_ghcb_msr_read(reg);
+		return sev_apic_ghcb_msr_read(reg);
 	case APIC_ID:
 	case APIC_LVR:
 	case APIC_TASKPRI:
@@ -193,7 +193,7 @@ static void savic_icr_write(u32 icr_low, u32 icr_high)
 
 	icr_data = ((u64)icr_high) << 32 | icr_low;
 	if (dsh != APIC_DEST_SELF)
-		savic_ghcb_msr_write(APIC_ICR, icr_data);
+		sev_apic_ghcb_msr_write(APIC_ICR, icr_data);
 	apic_set_reg64(this_cpu_ptr(savic_page), APIC_ICR, icr_data);
 }
 
@@ -210,7 +210,7 @@ static void savic_write(u32 reg, u32 data)
 	case APIC_LVTTHMR:
 	case APIC_LVTPC:
 	case APIC_LVTERR:
-		savic_ghcb_msr_write(reg, data);
+		sev_apic_ghcb_msr_write(reg, data);
 		break;
 	case APIC_TASKPRI:
 	case APIC_EOI:
@@ -316,7 +316,7 @@ static void savic_eoi(void)
 		 * interrupts. Return to the guest from GHCB protocol event takes
 		 * care of re-evaluating interrupt state.
 		 */
-		savic_ghcb_msr_write(APIC_EOI, 0);
+		sev_apic_ghcb_msr_write(APIC_EOI, 0);
 	} else {
 		/*
 		 * Hardware clears APIC_ISR and re-evaluates the interrupt state
diff --git a/arch/x86/kernel/apic/x2apic_svsm.c b/arch/x86/kernel/apic/x2apic_svsm.c
index 29ee7065e6f4..d22b60c78e24 100644
--- a/arch/x86/kernel/apic/x2apic_svsm.c
+++ b/arch/x86/kernel/apic/x2apic_svsm.c
@@ -71,7 +71,7 @@ static void svsm_apic_msr_write(u32 reg, u32 v)
 		}
 		break;
 	default:
-		pr_err("SVSM_APIC_WRITE_REGISTER 0x%x not supported\n", reg);
+		sev_apic_ghcb_msr_write(reg, v);
 		break;
 	}
 }
@@ -80,6 +80,7 @@ static u32 svsm_apic_msr_read(u32 reg)
 {
 	u32 msr = APIC_BASE_MSR + (reg >> 4);
 	struct svsm_call call = {};
+	u64 val;
 	int ret;
 
 	if (reg == APIC_DFR)
@@ -104,13 +105,13 @@ static u32 svsm_apic_msr_read(u32 reg)
 			pr_err("SVSM_APIC_READ_REGISTER: 0x%x, error: %d\n", reg, ret);
 			sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_ALT_INJ_FAIL);
 		}
+		val = call.rdx_out;
 		break;
 	default:
-		pr_err("SVSM_APIC_READ_REGISTER: 0x%x not supported\n", reg);
-		return 0;
+		val = sev_apic_ghcb_msr_read(reg);
 	}
 
-	return call.rdx_out;
+	return val;
 }
 
 static inline void svsm_apic_msr_eoi(void)
-- 
2.43.0

