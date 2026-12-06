Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534034;
	b=EhOMzvHSM7zyoPFlI/Uhj0wVGdl2xeoFWx0jEfgeuXn7aAjL0sTQBupUGV5oJSEs9xPC
	 pJw6X1IT2ty04xfojAHFSE9/q7WB/1ODVnV2XVUZc10+/K4B6HC1uayvVhWYa6ErxasI5
	 hv3dd1DiQk/bsoTreWlzmRousq51B5CBCxnvu4YiUMa4xr/+NaVKrub6dH+g8iFggvFXT
	 COSD/m54qyN4dPj7ZEkmULmPfdu7nkX+IhMgkPJYPiGMxAnTm3BU4pn4NR42hjhavlzqL
	 /mLDI1qCrkvNZZrNGAlEWKCX6HimmbcslONfshPWg1vVCDigWbWu+tUd39BDu6gusEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534034;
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
	bh=xtJtTKTSGJFPFoNSCzwBqKNRVRNtpXGLfDXCLFJ7PNI=;
	b=3tvlclooSwrv+y2EVNKdlMGJULV0OzYsrbHdY3pMGnLVpBu4vhmzfZ2KweBLjUrexWf6
	 jpUqsyap9eaWq5+nJF6Kt1/S5FZeJl/mCTUOKXe6hsjQhEexs20N+w/lQ41H9NfCJfcil
	 0207pB2vrZJ+g1K1AcUws8Zq5D53djgN/N/x/XXJfBzdujVDfvjDvSlmWJr8GYQO7TvGQ
	 cWwpxhIkKx8wT6FJgSXe5TZzRX9Z3J8CuDc9KsUaernNJgyK3/Y9+3Y9EfkpmXtpOpQxQ
	 Kv5x1GNVWkRqI5YwsdbJKA89TWI+wne4Y4AhgiaUTdfmEoWCCSV1PKuKMfYepwQXYlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZEeyqlB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.26
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010026.outbound.protection.outlook.com [52.101.85.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041BE606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZEeyqlB+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5hDFMC2uKu3ZPPlFd57lbyC7A7YbmHY9Z/dllmSEq2T2uqp5d5E1mBaXJuM+LUcSLUpmohHEc2U1nwoUBwrwGtmIZuAPT/q4nirN4stG9SQfrp72jyy+ETYdgARrWyQw1gZfBYLmDbdYD2cawyj2mAv2VApVBlpDmOHD9gZVooi/VsZCLWkk7gxpminFyOXt5i4BnYnrazGS99mpWy0V0qI/SUQeMc7ytWVt5q0x6pMwhpj6YYO8sIAbTK7EUFXmM/usJygyMTLNooriNIRvW46ge2h+Yic7crT9KoQSeNL1HeaJJo+xy5GECJgMBEWXfVDpCeQdpYNe9sJEmjPNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xtJtTKTSGJFPFoNSCzwBqKNRVRNtpXGLfDXCLFJ7PNI=;
 b=sOd/UgWpUPVcJRhF4iLNtJHInNgj1VSfdtmvOTE55N64/QckGE+LOiOVRAwX6fYL4kjBVEjkDe/c3RAYr/QVqEj8TN+uYxhKwhdeP5YbsjuOdxn6X0QSw3BYhjOJNX8wFa5V5Q3A6Z8q8z76GIS0Pd1v0qBGMobimawvtRY47YQyMCyeCq2fCPtYkZVXS65c9J/0DIfrrAsiyvNYncyYY4OsDfbOTxu3kaxBK8J9vqF32tJqPn61NvHm9l1+dDCbIBa31tuqI6s1j7ieo05DlCxKi3W5oh7v+oEVHqAx5koeYOLObdyIM8gQbFGFDsr7yGLNCUqkyqQQSkIdFZ4iJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xtJtTKTSGJFPFoNSCzwBqKNRVRNtpXGLfDXCLFJ7PNI=;
 b=ZEeyqlB+U9dgGvT85uFqYBxjS83GS11FXzpOmIAMmRllmczTsU3bVg0jLm6ST6vCxQtxFMzqo6iPR4do6GWP3zRtocw4SD5y7UI7YszlsoCWBSrYb02zY2YCo8kc0fXPfYnAGPYYNBkIxWlB6DcQfPX+3hdRMfbwwPp2CJngOQY=
Received: from CH0P223CA0009.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::35)
 by MW4PR12MB5668.namprd12.prod.outlook.com (2603:10b6:303:16b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 05:13:50 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::4a) by CH0P223CA0009.outlook.office365.com
 (2603:10b6:610:116::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sun, 6
 Dec 2026 05:13:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:13:49 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:13:48 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 02/10] x86/sev: Switch the CA from per-CPU variables to the per-CPU runtime data
Date: Sun, 6 Dec 2026 05:13:04 +0000
Message-ID: <c6243672f0ce0733861d668ca1abf9ac328f7e26.1796524449.git.huibo.wang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796524449.git.huibo.wang@amd.com>
References: <cover.1796524449.git.huibo.wang@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|MW4PR12MB5668:EE_
X-MS-Office365-Filtering-Correlation-Id: b059667e-da5e-49ca-c311-08df5357b664
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|5023799004|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ImtZTwfs9E4zeSM5kuFUhUKji43ARE7IK5pBFjgs7p8mdvc9ANiIE8QHblU1JCHsaPoaVVyw7luOIhPEyFEDDjVeYzem0KVlHtlXwe7/sWDVkJyKjc6ILMs4ellwsQMHnelYVU8SEx17cit8SyQxS8eh2e8xm6SfyUXGy0RtD5119zCu2sBFcyJvQaP+gRZwnJ/WLqLVVY84lK1HbFglXunZs/8V9YmKIUYSL1LMqgK6xU5sB5SYlhDO001EbBSnPEJdaCgkWpS8CH27V/MOl+Kc3iISAP3ZyrbUqu2H6n0tZ/kpYUZK7330UtBxW8hNmb1NCTqsNHH8g/e6c+1WvdsN/iBFUSuOdyUH8p03Xisy58aXZ6dH+faCZHWbLZsTWXzL6fyuzMVB/UAIfIEKBvot1O4yV5STGwon45wEXoaSyi+NuLB4zHdcltO0q9PKnhj97/IUBG1xQSzlVnJzOXcxLeiHF1QYb5jfFv+DOQijK7QyvEvLP1vpaf8kFhrUk0Zl4OEXsYDttUvAtDCpxpddrT5BN/Ue65494egWSoRdGmkF6j7JiRjQeUwNyT60nXVXNiO31u4adROZSaER2igdVJCKi2We6Ig9H1jyK5gcwt/7SEub6aZ5p+zmjhUGW3cbZDvg/2x4bZi6NuonFONzK75/DyL4wZIT497bg8Mj7E6tViM2C/MRPRXPHw3K8Avifu+QUU2LRiVPTpmVZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021123027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MSX8rGGlBhq07p3SA+Epf27yCgCoIhw1PsJfs371MW88x5CId5Bn9BKYE6kx9FMna/DAc/uIX1tSw15AD/M/oZ4uYNbNI97StKSqzxiKYq988vcB0uz44FUWCBOeDCshoWzzScExfdWd+Y+dHEPjYOVFHGKuIxGi6mmsJVSGc8Z+yMKnLVOCqjLcyKous0P40C6vGuovnOa8hC3zXaqnV+M74FZguds0YLXZR29UyUserofLiEUfoCffvCTtyVuOFGmkrNkZE9rQ/LwFhZSsRawOeFyI/immRrDUyJg11QjRlcAZDalP1KuuAaagsiK3Zwe8Qk7X/B0+rRNU/lHiPKtxEHUnLzJOy+Fc81aQZzREgbLJvNNkKlW4Rvnbs3o/dOoCjXPXdR/njpbgLKiVKMzGy7Uelm5UmX2h+ZRIgqq/2oJaPea8YiodDZwz/Hip
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:13:49.6667
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b059667e-da5e-49ca-c311-08df5357b664
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5668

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
 arch/x86/coco/sev/core.c      | 46 ++++++++++++++++++++++++-----------
 arch/x86/coco/sev/internal.h  | 25 +++++++++----------
 arch/x86/coco/sev/svsm.c      | 17 ++++++++-----
 arch/x86/coco/sev/vc-handle.c |  4 +--
 4 files changed, 57 insertions(+), 35 deletions(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index 6a13af13ca59..d4cd7a0d469f 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -386,14 +386,18 @@ static unsigned long __set_pages_state(struct snp_psc_desc *data, unsigned long
 
 static void set_pages_state(unsigned long vaddr, unsigned long npages, int op)
 {
+	struct caa_state ca_state;
 	struct snp_psc_desc desc;
 	unsigned long vaddr_end;
 
 	/* Use the MSR protocol when a GHCB is not available. */
 	if (!boot_ghcb) {
-		struct psc_desc d = { op, svsm_get_caa(), svsm_get_caa_pa() };
+		struct psc_desc d = { op, __svsm_get_caa(&ca_state), svsm_get_caa_pa() };
 
-		return early_set_pages_state(vaddr, __pa(vaddr), npages, &d);
+		early_set_pages_state(vaddr, __pa(vaddr), npages, &d);
+
+		__svsm_put_caa(&ca_state);
+		return;
 	}
 
 	vaddr = vaddr & PAGE_MASK;
@@ -472,8 +476,9 @@ static int vmgexit_ap_control(u64 event, struct sev_es_save_area *vmsa, u32 apic
 	return ret;
 }
 
-static int snp_set_vmsa(void *va, void *caa, int apic_id, bool make_vmsa)
+static int snp_set_vmsa(void *va, u64 caa_pa, int apic_id, bool make_vmsa)
 {
+	struct caa_state ca_state;
 	int ret;
 
 	if (snp_vmpl) {
@@ -482,13 +487,13 @@ static int snp_set_vmsa(void *va, void *caa, int apic_id, bool make_vmsa)
 
 		local_irq_save(flags);
 
-		call.caa = this_cpu_read(svsm_caa);
+		call.caa = __svsm_get_caa(&ca_state);
 		call.rcx = __pa(va);
 
 		if (make_vmsa) {
 			/* Protocol 0, Call ID 2 */
 			call.rax = SVSM_CORE_CALL(SVSM_CORE_CREATE_VCPU);
-			call.rdx = __pa(caa);
+			call.rdx = caa_pa;
 			call.r8  = apic_id;
 		} else {
 			/* Protocol 0, Call ID 3 */
@@ -497,6 +502,7 @@ static int snp_set_vmsa(void *va, void *caa, int apic_id, bool make_vmsa)
 
 		ret = svsm_perform_call_protocol(&call);
 
+		__svsm_put_caa(&ca_state);
 		local_irq_restore(flags);
 	} else {
 		/*
@@ -521,7 +527,7 @@ static void snp_cleanup_vmsa(struct sev_es_save_area *vmsa, int apic_id)
 {
 	int err;
 
-	err = snp_set_vmsa(vmsa, NULL, apic_id, false);
+	err = snp_set_vmsa(vmsa, 0, apic_id, false);
 	if (err)
 		pr_err("clear VMSA page failed (%u), leaking page\n", err);
 	else
@@ -757,8 +763,8 @@ static void *snp_alloc_vmsa_page(int cpu)
 static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 {
 	struct sev_es_save_area *cur_vmsa, *vmsa;
-	struct svsm_ca *caa;
 	u8 sipi_vector;
+	u64 caa_pa;
 	int ret;
 	u64 cr4;
 
@@ -794,7 +800,7 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned
 		return -ENOMEM;
 
 	/* If an SVSM is present, the SVSM per-CPU CAA will be !NULL */
-	caa = per_cpu(svsm_caa, cpu);
+	caa_pa = svsm_get_cpu_caa_pa(cpu);
 
 	/* CR4 should maintain the MCE value */
 	cr4 = native_read_cr4() & X86_CR4_MCE;
@@ -856,7 +862,7 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned long start_ip, unsigned
 	}
 
 	/* Switch the page over to a VMSA page now that it is initialized */
-	ret = snp_set_vmsa(vmsa, caa, apic_id, true);
+	ret = snp_set_vmsa(vmsa, caa_pa, apic_id, true);
 	if (ret) {
 		pr_err("set VMSA page failed (%u)\n", ret);
 		free_page((unsigned long)vmsa);
@@ -959,7 +965,7 @@ int __init sev_es_efi_map_ghcbs_cas(pgd_t *pgd)
 			return 1;
 
 		if (snp_vmpl) {
-			address = per_cpu(svsm_caa_pa, cpu);
+			address = svsm_get_cpu_caa_pa(cpu);
 			if (!address)
 				return 1;
 
@@ -1194,18 +1200,27 @@ static void __init alloc_runtime_data(int cpu)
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
+		svsm_data = memblock_alloc_node(sizeof(*svsm_data), PAGE_SIZE, cpu_to_node(cpu));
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
@@ -1221,6 +1236,9 @@ static void __init init_ghcb(int cpu)
 
 	data->ghcb_active = false;
 	data->backup_ghcb_active = false;
+
+	if (snp_vmpl)
+		data->ca_runtime_data->ca_active = false;
 }
 
 void __init sev_es_init_vc_handling(void)
@@ -1249,7 +1267,7 @@ void __init sev_es_init_vc_handling(void)
 	/* Initialize per-cpu GHCB pages */
 	for_each_possible_cpu(cpu) {
 		alloc_runtime_data(cpu);
-		init_ghcb(cpu);
+		init_ghcb_and_ca(cpu);
 	}
 
 	if (snp_vmpl)
diff --git a/arch/x86/coco/sev/internal.h b/arch/x86/coco/sev/internal.h
index 96e89977fc2a..540b1a2b1946 100644
--- a/arch/x86/coco/sev/internal.h
+++ b/arch/x86/coco/sev/internal.h
@@ -95,9 +95,6 @@ DECLARE_PER_CPU(struct sev_es_save_area *, sev_vmsa);
 void early_set_pages_state(unsigned long vaddr, unsigned long paddr,
 			   unsigned long npages, const struct psc_desc *desc);
 
-DECLARE_PER_CPU(struct svsm_ca *, svsm_caa);
-DECLARE_PER_CPU(u64, svsm_caa_pa);
-
 extern u64 boot_svsm_caa_pa;
 
 enum es_result verify_exception_info(struct ghcb *ghcb, struct es_em_ctxt *ctxt);
@@ -125,20 +122,22 @@ u64 get_hv_features(void);
 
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
index 2d493d55ff2e..cd38c6a03a53 100644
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
@@ -67,6 +64,7 @@ static int svsm_perform_ghcb_protocol(struct ghcb *ghcb, struct svsm_call *call)
 
 int svsm_perform_call_protocol(struct svsm_call *call)
 {
+	struct caa_state ca_state;
 	struct ghcb_state state;
 	unsigned long flags;
 	struct ghcb *ghcb;
@@ -80,7 +78,7 @@ int svsm_perform_call_protocol(struct svsm_call *call)
 	 * is fetched, always fetch 'caa' and then issue the SVSM call with
 	 * interrupts disabled. This ensures the correct 'caa' is used.
 	 */
-	call->caa = svsm_get_caa();
+	call->caa = __svsm_get_caa(&ca_state);
 
 	ghcb = __sev_get_ghcb(&state);
 
@@ -90,6 +88,7 @@ int svsm_perform_call_protocol(struct svsm_call *call)
 	} while (ret == -EAGAIN);
 
 	__sev_put_ghcb(&state);
+	__svsm_put_caa(&ca_state);
 
 	native_local_irq_restore(flags);
 
@@ -176,6 +175,7 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 	unsigned int i, pv_4k_count = 0;
 	struct svsm_pvalidate_call *pc;
 	struct svsm_call call = {};
+	struct caa_state ca_state;
 	unsigned long flags;
 	bool action;
 	u64 pc_pa;
@@ -194,11 +194,13 @@ void svsm_pval_pages(struct snp_psc_desc *desc)
 	 * the SVSM is invoked. This repeats until all entries in the descriptor
 	 * are processed.
 	 */
-	call.caa = svsm_get_caa();
+	call.caa = __svsm_get_caa(&ca_state);
 
 	pc = (struct svsm_pvalidate_call *)call.caa->svsm_buffer;
 	pc_pa = svsm_get_caa_pa() + offsetof(struct svsm_ca, svsm_buffer);
 
+	__svsm_put_caa(&ca_state);
+
 	/* Protocol 0, Call ID 1 */
 	call.rax = SVSM_CORE_CALL(SVSM_CORE_PVALIDATE);
 	call.rcx = pc_pa;
@@ -272,6 +274,7 @@ int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call,
 			      struct svsm_attest_call *input)
 {
 	struct svsm_attest_call *ac;
+	struct caa_state ca_state;
 	unsigned long flags;
 	u64 attest_call_pa;
 	int ret;
@@ -281,13 +284,15 @@ int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call,
 
 	local_irq_save(flags);
 
-	call->caa = svsm_get_caa();
+	call->caa = __svsm_get_caa(&ca_state);
 
 	ac = (struct svsm_attest_call *)call->caa->svsm_buffer;
 	attest_call_pa = svsm_get_caa_pa() + offsetof(struct svsm_ca, svsm_buffer);
 
 	*ac = *input;
 
+	__svsm_put_caa(&ca_state);
+
 	/*
 	 * Set input registers for the request and set RDX and R8 to known
 	 * values in order to detect length values being returned in them.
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

