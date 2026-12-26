Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256016;
	b=GanuXndzAh/hFYM8/XZcNSNTsBkmVy5XAqI/uaRq23G5EZfOdjTUFomjPtcvRKlRwoqh
	 veRQZ/Uy+lA+q1JXLGEOaG86oqhUxwlrJtoKnYw19BDlSgbfAJLis7AgXo2gaZiu33pYH
	 l2iLOtYjNAj+Hb576gwsm+izrOTbv5UcL3g8smB57RuYwwdJ4uG24Q9w6qw/mVQ868OHj
	 OBF6hi5us/wHa4sqTAgNAHma3bPBjNyveckTstrgRFmUVdxKhnGRrnWBlAakk49SIgVLf
	 Hnksb4LbVcZxp1i47gYXx7J0hZZvR83D29Nk76IA9Z5bVQ4ABsMN938NKZqEKcuxjrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256016;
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
	bh=knRQ9HHmUDU9nJ38lN+XE2XSTykHGQis57VHM4CWpKI=;
	b=o14bfXF7jZ4lxqBc7YHw79gfGEu3sdUQcJ9S7jYrfNzvZWVTLXmHv7AxTMVmhB/V7ljP
	 kTOA8kGtPWpRfs5TR1J82ABHo0YAuGkTStq5vm0dG0OepZ2agRtfMSdGr7gf+2B0AY6DB
	 CPyPvE+8W+9f6dwLUXzJ/XAObreDfTlF+zQO3SBcykE4dwW95oae8t58n4UxQ0iqUYNnE
	 3FyT3ydCX5usVM/TohSbHrHFpXxcKHJRy0LKAZJGhDa7O8L9Ib/gGDU6qO/zsslfM8ZtB
	 InNTigFGaLnRTij5vcwFRyRC/7WU0lcKGKKTlNkDKyuaC/YBjZEYcsPoI9mTxmbEAZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="1rD/kbDG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.66
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010066.outbound.protection.outlook.com [52.101.85.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26FE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C26FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1rD/kbDG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KkrkNcerZxoawvRaVUhA7Y+MLVWEB4c1g9N9sfLLNustF2fW1pP24heTVyAUbvo7YwhKdrzs3PhMxwY7g9UqzNmwBivmjhPc0Dqm+eM6fMVbC0j03KBpP0JcX/ii8fTndQXz2ZGYGIufWR210LU+Vzz0nbghhmgWN8IkNHqG8eAG+GNrcy3vAJicTRHAggKUyWC7Ik7UiMcb0cszTQEKqLy1bCbzNgQdmwDgxNgxubJB9c+M/E5/SLiEfhtfAdlmWPlCGD1rXkfOEnxndXJ9geGH/86F6TO/72dr2rm7ayQL1CyIvycf9iHSqExJgCYrwIS5e8R31owgxac7VkVW5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=knRQ9HHmUDU9nJ38lN+XE2XSTykHGQis57VHM4CWpKI=;
 b=NX+Hr5ObrkvjHFSvtm2DkDaQWcpnFOi0KklWwsrbPJVwSk7NTYmINfND/ckuM6su1bttsvOj0cqfpM4+2LR/Gj7LQDuvL4FDuhVCVN69jgIpMdQDGTeULD/FpefoZa598KKAsdwtn3MjmfppzhGPEj/l9B1PY2NjG9oGP0I9n/k2wwN6SRsLy2OHPiaewdGat3iOVc7bkEoAZTDi56qwx6o4xtCsFa65LIjfZh+eD48JLK3kxzn8HG5fRHv2PAMMgxCtJjLqq7da8fJ8YmEd6xg9suUJ6SDyvVoJ1o6+oAHsnakucjA7Qb95Ngs3xfLD4hEgqs+rMe1aWA8vFGte+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=knRQ9HHmUDU9nJ38lN+XE2XSTykHGQis57VHM4CWpKI=;
 b=1rD/kbDGJd+g2pcGNlkW8aQJmczw0y+10hOEe1YUKWIB6wrLgCsv/anx0T29zxKtY/uGrZUf4bWISElIgzf0OesJmd7nBzvfIRxo2IWRyHNs2HbbNZl5Ha7Yp5008SHlqaq/7rKFRPVLwhqqEt/lDcG4WScI8llOWSBzDJEjMy4=
Received: from SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::14)
 by BN3PR12MB9572.namprd12.prod.outlook.com (2603:10b6:408:2ca::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 03:33:31 +0000
Received: from CO1PEPF00018864.namprd03.prod.outlook.com
 (2603:10b6:a03:5db:cafe::13) by SJ2P221CA0004.outlook.office365.com
 (2603:10b6:a03:5db::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sat,
 26 Dec 2026 03:33:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018864.mail.protection.outlook.com (10.167.249.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:33:30 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:33:29 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 02/11] x86/sev: Switch the CA from per-CPU variables to the per-CPU runtime data
Date: Sat, 26 Dec 2026 03:33:04 +0000
Message-ID: <8556ee8c12cabd995bf34fe74afcc0ceefc692ff.1798253969.git.huibo.wang@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018864:EE_|BN3PR12MB9572:EE_
X-MS-Office365-Filtering-Correlation-Id: 924036eb-68eb-4153-708d-08df630102db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|376014|36860700016|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zKnwAjGKdeAH+pX1zm/PvVt+ifP1cYrINclS66rZEfZPY+fljWLgorPd6Tz/ZD0HsGlZHO6+zN5Uau66UqZkI2me9kPhEtfq6ruhmbzFVLdorz3mk8n4MHda5FnbsLN3dOf4rA4sqTP9qB0P0MOp7/kGS/4WzqVecw2LHBbNd6WWXeWN7IP+oZ+V11iuNwcEZLlNx4T7IpSQm6KUfN2QK5xop/84xKdRJzCd+EcZTP1UG+qirq5YLqjMSobhgYR+4t4CHnkbQgzDP4JeRbsLigTIDpcNQy1TILMWj6rpI5/Aqc2jKWf5B2OnV7l+l7v9QiAIcrVFiK7zrQTDCsM/0+WOWWiPcfogj6Ic/0mCs0whBxoi7sVLNPd+QR5e+dLgvERyQGJaW3Ej3bYm3xdD8winMn315VdZTnq1HY7hC9QBPlnAQj6fwGKz8TvwIFz9XD6DdpgzMtyRyRI6QYq8NtqLZRSrBDC1TG+q1G+fjXczI1wZyzNDj1eaHeLuIOBuzrHBGNRPZ9EhMBMt1ordVNH/yI/OL9v80tcpLIac9ANGqPnaoptKeKpl2HWIVgQDWv5VDT7bCFU4QoQE2p6xGpPbHyr3hM/abgB5Zuq3ld66tGEDJl/tyLNTHGZxm7a7+STCAY3FP0wNPuoJM/3AqFe23KiTagChTWaS+9dIFyAleAnUSyc3FsAgcMKi1fyLxRJuSA3vUbg2srAt27n6Ow==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fzIVX7Xud1vmMlmNDTLylGKrqDpUwxafzRTROTTJt6PrLZ6Fb4DaIv3Awv6hVImBI0Al5Kvxfsm4yR5s4GJ+7Tq9AeKQ8wsqNk9jbI9pLYP8ny5kYBXiSblZuMUXoAVgD1f2WLFt8Z59CMFFGK5s7M7QDfwk6LZEkxwQacZAAu7GLHiAvUi6T6ZQkcFFSj/76Fr8xyICjhEsyjbyH7o++YA4kQ4LBS+g28LwN5uvwcicCC4cSxIP9NKQP8W0HY5jKLw6p6YNHcLnxH6gjiX2QMFRaZhL+zY3ZXGoasr0lYfh8CpYUsee7QvepqLh9cTLxzQlTN5R/D4jxhe9Q1Mp8loCZItoGnC9knmGaDAwD1jVj0L4dNoDHQovQxPGzNs8MAbijd2deDgT+Qhj3yxU9F9EHxpRU5ISCqZpHUwMEAEqDViKJaPyAIK0Y8NP4FPR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:33:30.2558
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 924036eb-68eb-4153-708d-08df630102db
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018864.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9572

Nested-call detection needs the SVSM Calling Area's in-use state to be
reachable from the same noinstr code that fetches the CA. Today the CA
is tracked in standalone per-CPU variables (svsm_caa, svsm_caa_pa),
separate from the rest of the per-CPU #VC state in struct
sev_es_runtime_data.

Move the CA state into the runtime data so it lives in one place with
the other #VC state, allowing the in-use flag to be accessed safely from
noinstr context alongside the CA pointer.

No functional change intended.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/coco/sev/core.c      | 49 +++++++++++++++++++++++++----------
 arch/x86/coco/sev/internal.h  | 26 +++++++++----------
 arch/x86/coco/sev/svsm.c      | 49 +++++++++++++++++++++++------------
 arch/x86/coco/sev/vc-handle.c |  4 +--
 4 files changed, 83 insertions(+), 45 deletions(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index d5e258a0f610..cc660fa3577d 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -387,14 +387,24 @@ static unsigned long __set_pages_state(struct snp_psc_desc *data, unsigned long
 
 static void set_pages_state(unsigned long vaddr, unsigned long npages, int op)
 {
+	struct caa_state ca_state;
 	struct snp_psc_desc desc;
 	unsigned long vaddr_end;
+	unsigned long flags;
 
 	/* Use the MSR protocol when a GHCB is not available. */
 	if (!boot_ghcb) {
-		struct psc_desc d = { op, svsm_get_caa(), svsm_get_caa_pa() };
+		local_irq_save(flags);
+
+		struct psc_desc d = { op, __svsm_get_caa(&ca_state), svsm_get_caa_pa() };
+
+		early_set_pages_state(vaddr, __pa(vaddr), npages, &d);
+
+		__svsm_put_caa(&ca_state);
+
+		local_irq_restore(flags);
 
-		return early_set_pages_state(vaddr, __pa(vaddr), npages, &d);
+		return;
 	}
 
 	vaddr = vaddr & PAGE_MASK;
@@ -473,7 +483,7 @@ static int vmgexit_ap_control(u64 event, struct sev_es_save_area *vmsa, u32 apic
 	return ret;
 }
 
-static int snp_set_vmsa(void *va, void *caa, int apic_id, bool make_vmsa)
+static int snp_set_vmsa(void *va, u64 caa_pa, int apic_id, bool make_vmsa)
 {
 	int ret;
 
@@ -483,13 +493,12 @@ static int snp_set_vmsa(void *va, void *caa, int apic_id, bool make_vmsa)
 
 		local_irq_save(flags);
 
-		call.caa = this_cpu_read(svsm_caa);
 		call.rcx = __pa(va);
 
 		if (make_vmsa) {
 			/* Protocol 0, Call ID 2 */
 			call.rax = SVSM_CORE_CALL(SVSM_CORE_CREATE_VCPU);
-			call.rdx = __pa(caa);
+			call.rdx = caa_pa;
 			call.r8  = apic_id;
 		} else {
 			/* Protocol 0, Call ID 3 */
@@ -522,7 +531,7 @@ static void snp_cleanup_vmsa(struct sev_es_save_area *vmsa, int apic_id)
 {
 	int err;
 
-	err = snp_set_vmsa(vmsa, NULL, apic_id, false);
+	err = snp_set_vmsa(vmsa, 0, apic_id, false);
 	if (err)
 		pr_err("clear VMSA page failed (%u), leaking page\n", err);
 	else
@@ -758,8 +767,8 @@ static void *snp_alloc_vmsa_page(int cpu)
 static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 {
 	struct sev_es_save_area *cur_vmsa, *vmsa;
-	struct svsm_ca *caa;
 	u8 sipi_vector;
+	u64 caa_pa;
 	int ret;
 	u64 cr4;
 
@@ -795,7 +804,7 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned
 		return -ENOMEM;
 
 	/* If an SVSM is present, the SVSM per-CPU CAA will be !NULL */
-	caa = per_cpu(svsm_caa, cpu);
+	caa_pa = svsm_get_cpu_caa_pa(cpu);
 
 	/* CR4 should maintain the MCE value */
 	cr4 = native_read_cr4() & X86_CR4_MCE;
@@ -865,7 +874,7 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned
 	}
 
 	/* Switch the page over to a VMSA page now that it is initialized */
-	ret = snp_set_vmsa(vmsa, caa, apic_id, true);
+	ret = snp_set_vmsa(vmsa, caa_pa, apic_id, true);
 	if (ret) {
 		pr_err("set VMSA page failed (%u)\n", ret);
 		free_page((unsigned long)vmsa);
@@ -968,7 +977,7 @@ int __init sev_es_efi_map_ghcbs_cas(pgd_t *pgd)
 			return 1;
 
 		if (snp_vmpl) {
-			address = per_cpu(svsm_caa_pa, cpu);
+			address = svsm_get_cpu_caa_pa(cpu);
 			if (!address)
 				return 1;
 
@@ -1203,18 +1212,27 @@ static void __init alloc_runtime_data(int cpu)
 	per_cpu(runtime_data, cpu) = data;
 
 	if (snp_vmpl) {
+		struct svsm_ca_runtime_data *svsm_data;
 		struct svsm_ca *caa;
 
 		/* Allocate the SVSM CA page if an SVSM is present */
 		caa = cpu ? memblock_alloc_or_panic(sizeof(*caa), PAGE_SIZE)
 			  : &boot_svsm_ca_page;
 
-		per_cpu(svsm_caa, cpu) = caa;
-		per_cpu(svsm_caa_pa, cpu) = __pa(caa);
+
+		svsm_data = memblock_alloc_node(sizeof(*svsm_data), SMP_CACHE_BYTES, cpu_to_node(cpu));
+
+		if (!svsm_data)
+			panic("Can't allocate SVSM CA runtime data");
+
+		svsm_data->ca_page = caa;
+		svsm_data->caa_pa = __pa(caa);
+
+		data->ca_runtime_data = svsm_data;
 	}
 }
 
-static void __init init_ghcb(int cpu)
+static void __init init_ghcb_and_ca(int cpu)
 {
 	struct sev_es_runtime_data *data;
 	int err;
@@ -1230,6 +1248,9 @@ static void __init init_ghcb(int cpu)
 
 	data->ghcb_active = false;
 	data->backup_ghcb_active = false;
+
+	if(snp_vmpl)
+		data->ca_runtime_data->ca_active = false;
 }
 
 void __init sev_es_init_vc_handling(void)
@@ -1258,7 +1279,7 @@ void __init sev_es_init_vc_handling(void)
 	/* Initialize per-cpu GHCB pages */
 	for_each_possible_cpu(cpu) {
 		alloc_runtime_data(cpu);
-		init_ghcb(cpu);
+		init_ghcb_and_ca(cpu);
 	}
 
 	if (snp_vmpl)
diff --git a/arch/x86/coco/sev/internal.h b/arch/x86/coco/sev/internal.h
index 96e89977fc2a..e83a905e57ac 100644
--- a/arch/x86/coco/sev/internal.h
+++ b/arch/x86/coco/sev/internal.h
@@ -95,15 +95,13 @@ DECLARE_PER_CPU(struct sev_es_save_area *, sev_vmsa);
 void early_set_pages_state(unsigned long vaddr, unsigned long paddr,
 			   unsigned long npages, const struct psc_desc *desc);
 
-DECLARE_PER_CPU(struct svsm_ca *, svsm_caa);
-DECLARE_PER_CPU(u64, svsm_caa_pa);
-
 extern u64 boot_svsm_caa_pa;
 
 enum es_result verify_exception_info(struct ghcb *ghcb, struct es_em_ctxt *ctxt);
 void vc_forward_exception(struct es_em_ctxt *ctxt);
 void svsm_pval_pages(struct snp_psc_desc *desc);
 int svsm_perform_call_protocol(struct svsm_call *call);
+int __svsm_perform_call_protocol(struct svsm_call *call);
 bool snp_svsm_vtpm_probe(void);
 
 noinstr void kernel_exc_vmm_communication(struct pt_regs *regs, unsigned long error_code);
@@ -125,20 +123,22 @@ u64 get_hv_features(void);
 
 const struct snp_cpuid_table *snp_cpuid_get_table(void);
 
-static inline struct svsm_ca *svsm_get_caa(void)
+static inline u64 svsm_get_caa_pa(void)
 {
-	if (sev_cfg.use_cas)
-		return this_cpu_read(svsm_caa);
-	else
-		return rip_rel_ptr(&boot_svsm_ca_page);
+	if (!sev_cfg.use_cas)
+		return boot_svsm_caa_pa;
+
+	return this_cpu_read(runtime_data)->ca_runtime_data->caa_pa;
 }
 
-static inline u64 svsm_get_caa_pa(void)
+static inline u64 svsm_get_cpu_caa_pa(int cpu)
 {
-	if (sev_cfg.use_cas)
-		return this_cpu_read(svsm_caa_pa);
-	else
-		return boot_svsm_caa_pa;
+	struct sev_es_runtime_data *data = per_cpu(runtime_data, cpu);
+
+	if (!data || !data->ca_runtime_data)
+		return 0;
+
+	return data->ca_runtime_data->caa_pa;
 }
 
 struct svsm_ca *__svsm_get_caa(struct caa_state *state);
diff --git a/arch/x86/coco/sev/svsm.c b/arch/x86/coco/sev/svsm.c
index 2d493d55ff2e..3b46e1dd44ba 100644
--- a/arch/x86/coco/sev/svsm.c
+++ b/arch/x86/coco/sev/svsm.c
@@ -24,9 +24,6 @@ SYM_PIC_ALIAS(boot_svsm_ca_page);
 u64 boot_svsm_caa_pa __ro_after_init;
 SYM_PIC_ALIAS(boot_svsm_caa_pa);
 
-DEFINE_PER_CPU(struct svsm_ca *, svsm_caa);
-DEFINE_PER_CPU(u64, svsm_caa_pa);
-
 static int svsm_perform_ghcb_protocol(struct ghcb *ghcb, struct svsm_call *call)
 {
 	struct es_em_ctxt ctxt;
@@ -65,8 +62,10 @@ static int svsm_perform_ghcb_protocol(struct ghcb *ghcb, struct svsm_call *call)
 	return svsm_process_result_codes(call);
 }
 
-int svsm_perform_call_protocol(struct svsm_call *call)
+static int do_svsm_perform_call_protocol(struct svsm_call *call,
+					 bool fetch_caa)
 {
+	struct caa_state ca_state;
 	struct ghcb_state state;
 	unsigned long flags;
 	struct ghcb *ghcb;
@@ -74,13 +73,14 @@ int svsm_perform_call_protocol(struct svsm_call *call)
 
 	flags = native_local_irq_save();
 
-	/*
-	 * 'caa' is a per-CPU variable. To avoid using a stale or incorrect
-	 * 'caa' if the task is preempted or migrated to another CPU after it
-	 * is fetched, always fetch 'caa' and then issue the SVSM call with
-	 * interrupts disabled. This ensures the correct 'caa' is used.
-	 */
-	call->caa = svsm_get_caa();
+	if (fetch_caa)
+		/*
+		 * 'caa' is a per-CPU variable. To avoid using a stale or incorrect
+		 * 'caa' if the task is preempted or migrated to another CPU after it
+		 * is fetched, always fetch 'caa' and then issue the SVSM call with
+		 * interrupts disabled. This ensures the correct 'caa' is used.
+		 */
+		call->caa = __svsm_get_caa(&ca_state);
 
 	ghcb = __sev_get_ghcb(&state);
 
@@ -91,11 +91,24 @@ int svsm_perform_call_protocol(struct svsm_call *call)
 
 	__sev_put_ghcb(&state);
 
+	if (fetch_caa)
+		__svsm_put_caa(&ca_state);
+
 	native_local_irq_restore(flags);
 
 	return ret;
 }
 
+int __svsm_perform_call_protocol(struct svsm_call *call)
+{
+	return do_svsm_perform_call_protocol(call, false);
+}
+
+int svsm_perform_call_protocol(struct svsm_call *call)
+{
+	return do_svsm_perform_call_protocol(call, true);
+}
+
 static u64 svsm_build_ca_from_pfn_range(u64 pfn, u64 pfn_end, bool action,
 					struct svsm_pvalidate_call *pc)
 {
@@ -176,6 +189,7 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 	unsigned int i, pv_4k_count = 0;
 	struct svsm_pvalidate_call *pc;
 	struct svsm_call call = {};
+	struct caa_state ca_state;
 	unsigned long flags;
 	bool action;
 	u64 pc_pa;
@@ -194,7 +208,7 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 	 * the SVSM is invoked. This repeats until all entries in the descriptor
 	 * are processed.
 	 */
-	call.caa = svsm_get_caa();
+	call.caa = __svsm_get_caa(&ca_state);
 
 	pc = (struct svsm_pvalidate_call *)call.caa->svsm_buffer;
 	pc_pa = svsm_get_caa_pa() + offsetof(struct svsm_ca, svsm_buffer);
@@ -207,7 +221,7 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 		i = svsm_build_ca_from_psc_desc(desc, i, pc);
 
 		do {
-			ret = svsm_perform_call_protocol(&call);
+			ret = __svsm_perform_call_protocol(&call);
 			if (!ret)
 				continue;
 
@@ -246,12 +260,13 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 		while (pfn < pfn_end) {
 			pfn = svsm_build_ca_from_pfn_range(pfn, pfn_end, action, pc);
 
-			ret = svsm_perform_call_protocol(&call);
+			ret = __svsm_perform_call_protocol(&call);
 			if (ret)
 				svsm_pval_terminate(pc, ret, call.rax_out);
 		}
 	}
 
+	__svsm_put_caa(&ca_state);
 	native_local_irq_restore(flags);
 }
 
@@ -272,6 +287,7 @@ int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call,
 			      struct svsm_attest_call *input)
 {
 	struct svsm_attest_call *ac;
+	struct caa_state ca_state;
 	unsigned long flags;
 	u64 attest_call_pa;
 	int ret;
@@ -281,7 +297,7 @@ int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call,
 
 	local_irq_save(flags);
 
-	call->caa = svsm_get_caa();
+	call->caa = __svsm_get_caa(&ca_state);
 
 	ac = (struct svsm_attest_call *)call->caa->svsm_buffer;
 	attest_call_pa = svsm_get_caa_pa() + offsetof(struct svsm_ca, svsm_buffer);
@@ -296,9 +312,10 @@ int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call,
 	call->rcx = attest_call_pa;
 	call->rdx = -1;
 	call->r8 = -1;
-	ret = svsm_perform_call_protocol(call);
+	ret = __svsm_perform_call_protocol(call);
 	update_attest_input(call, input);
 
+	__svsm_put_caa(&ca_state);
 	local_irq_restore(flags);
 
 	return ret;
diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
index a233ea5c867e..080b7760aa06 100644
--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -345,8 +345,8 @@ static enum es_result __vc_handle_msr_caa(struct pt_regs *regs, bool write)
 	if (write)
 		return ES_OK;
 
-	regs->ax = lower_32_bits(this_cpu_read(svsm_caa_pa));
-	regs->dx = upper_32_bits(this_cpu_read(svsm_caa_pa));
+	regs->ax = lower_32_bits(svsm_get_caa_pa());
+	regs->dx = upper_32_bits(svsm_get_caa_pa());
 
 	return ES_OK;
 }
-- 
2.43.0

