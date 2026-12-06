Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534094;
	b=DnB1N3jCDZEm4BTXc9A403YVTtrroJMpSNcqD/D7gDVN9pI+zPnmdqVilwThu9avLgxy
	 UNeVRwyJzW9eMfE9lxG6RC2y9Z+wZhQkAjGpoF2GQTFXs6hOK5zxNdleHqHN9MuUiMxP6
	 A6n6RCw8MGKDUL25TPNlMmfrLwSBtk+8NWcX9twvplcFh8lkPRySUejmjU5eKoq/PC6mY
	 7hjZPCUfHsWWsEdXtPJzYmbHrv0Gt46j6kjCLquqRUjq+ogHViomvMc6qKykjy97bv3T1
	 DY0JFWzVRO+uOOtfnxbVvE1dNesNFuA0y6Z9UNdpZTb3KYgkqxKB5Tyz8F/IYkLi4FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534094;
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
	bh=55e/uA7dVJDpu2hHA/9lUi0qVcrJua3Ivb6tlkh2VoQ=;
	b=hFwJDFE2ORO4FvYtq6MUc+ahdIQKrkf9wfefn9RG470NXDMYNzd5vdnQaasHiPumUppC
	 stxbtS+kAUR2p1gAj3LWJ8C2qzwvznMFHoAWxVAyREdmsABcA2v1LyBe140+JGe0Z+mC6
	 nhyDR+m0joV32JwUDKSiUOv58/BkJvvt3Sbib0QYG8Elv7Ee1DS7K4KHsM4DwFihwOK85
	 DbXXid1NsSeu/+SsZqS8A40t2uYgNSGVC/Ew6nurpPV0fK8IV96k8mMQcccwRe8qlVU6M
	 7XmwPMbgIBSCNe69mzL17byFN2CvC0aspMbMOXYq8fyleZHPOSO+w+eLSCS6XJZDVoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hv0SIjQh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012053.outbound.protection.outlook.com [40.107.209.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1DD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hv0SIjQh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NIa3kPM3Jg1NfPPW6hOo4ubMYt2HN1DE9FFSsz/SMuzw/YBhHQJt07nLzq7paIs9qaxUuPLHAy1UmCMn4Jb47odxxMaUiB2izxIbKU02C8cOyYTLTIMexqgk1imoBL3dIm2TqUE2tdGjdrR51HiNZ79HmWpVfy4cre4CbLhIZilMZNdqcqR7bxO1UedihPRVAK+wnQnvQXjbEEZ1YYAMEO+DwylOq58GbWX0aXq70UkguSt+FfWwMmZuYQNWNwziIavJ0OVGhH491kI/Q5+GJ5v8MYlpurWr87qVMy3HmdoIPdY9fTUCTZMTAxU59zt4GrXMtg8u2tWa2zXQKp7SVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=55e/uA7dVJDpu2hHA/9lUi0qVcrJua3Ivb6tlkh2VoQ=;
 b=lw1J/tGcl7az/ypl6scnEJGjJr8HFerg79zF8JaqIW/W1F0WcIJGjWhZiXWlmRGBC6/h2n5YX17Jxb4KLVOOIbQYks/2fomjy4V40leTQtOi7hbFjp5MBndIbn9c5Z1v6zfsL8XjsbHUK/0mv7ONDc6fh7VRhRWlWD8SRNCx0HRxPBaEAb565HXbH+yT5pH1o3UPqhFDIf3p84NuCUm9tfH+yvvzjTNbfthKJBIYbpmv69/CLtUqwP2bGvvLGLse0pXwGTDf9QLfxW5NTkQm7EBmSd2TJqySYR6frJ8iLzEaSbNdVU//FSmEN0IDmI5lBYmxj89yyGDsQTKAJhWkoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=55e/uA7dVJDpu2hHA/9lUi0qVcrJua3Ivb6tlkh2VoQ=;
 b=Hv0SIjQhGvPXXSTCGuvkjhMsgwDcS78iBwT2SbzMKXoyUC45SWO+EjirNLdixJh24CfGf9SaCG/HOYi0NPjwRxuqMIMsB7bq1yAEZXGzhZ7dAZKI2GcoF8h6zUxOS3EesD8eUmtt5QTtgfRgg4G+50Q8aYqzF1R5GEExn8NGZgc=
Received: from CH2PR20CA0006.namprd20.prod.outlook.com (2603:10b6:610:58::16)
 by CH4PR12MB540976.namprd12.prod.outlook.com (2603:10b6:610:51e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 05:14:49 +0000
Received: from CH1PEPF0005BD61.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::49) by CH2PR20CA0006.outlook.office365.com
 (2603:10b6:610:58::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 05:14:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD61.mail.protection.outlook.com (10.167.244.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:14:49 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:14:48 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 06/10] x86/sev: Route unsupported APIC register accesses to the hypervisor APIC emulation
Date: Sun, 6 Dec 2026 05:13:08 +0000
Message-ID: <ff3a40c4492725a4af772f0ecd5016b7c29e4b1e.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD61:EE_|CH4PR12MB540976:EE_
X-MS-Office365-Filtering-Correlation-Id: 120daee8-0a3d-4f4e-c114-08df5357da3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qGWJXNqLdJpDCOUkI44V8KHYR0vfmZZdjb1E73jdL+WFmbUCvFTWWxMPR2stMVVO4GBx90fJnhQaPGwkKgdSWuVDeUtbJ8eGmWv5psKpJ8oDT4vHibbOSdxA3ge5sPYCSootfT+4VURjFwgyuoU1r9hjTN8VTLriZoGdSnebh923P/Rqr+FX2iK4juT5i1/xUeYNDCQR8IKYLAuaSYqYgJqV/MVJ+ix66n1uNsPTx2/QAbfpqMa3kxxhWivzRlMFiUThcb4t9cCtF6ZrWg0DU8IwXdfR2YCyZr8toUQYDhMLtEKS2vopNFGua6ZGE7IcgSR+iVVUlMPjAqZGkHsm+T8wv4LiZRd0d8VDzEOT/6dXXnpreijt6DGxWtFTi/89OAoCSmNiFSRwm7I3tepG7ZQbkD/SLJnEp3CTYmR45Vjfw4c2fasix6PlBkqIYf9E6UEfY+totBF3ELcvZ03q1e53KVsgeG9IblHerZT/1v+dQ/wSHysbyLNLbP7n5aTfGFwyzpLJHVKDpDRNVv2IKz9dpHTh+LTyGn9x9feUAXxaEnJGAbQDDGlUSd/oEtDnCRyseqSjYlWqxuuGFLl8C5hIVBHg+Sl3qN1i/zVThCOF3R2+68VKK2msBDuDw3t5P09K3f56U1tuobw8SCxCYqbq/3n8aVx3T/CUv0duvaA4QhXQrr8zTLXPMH+z9XDWgd+CJlMv4xIl9ukDoaPFZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0rb5Sa6+kbJnXqI8U3eL7Sa3bZrHuhtn8Q9G1cmTQEJCAU44jzs2e0makvHkjhQwj//gVlpMoKlhhAF2n/pQBsFrLYd3zxDgQhidMjPPrL9rNJS8ktxIlh17pHP9Cts3UCLOcxMYBaV65iDM3xAoYhEaP4KjvaKVc4q10fHEBFJ2noxme5IYA3/LGC5e757iQRonceW/O5Ow7pKy3OpPKVX7ZhnrjuTkoBqkdFEB87BPZ6CTcLPy3Lix7nDd3CCctPVXgsD79H6ft33DAm9OtP05FFrade9DJkMT9nitCzPlYxZPZvHCY6qKew5PbKI0LausT0M4kW5ZT8fOxg4kf/dE8c1cccLcoPN3+zg4i0obrKTHMxE1WZxXhaJljXNggnb7NnFubGgHMveLrkyF4XQUuEyN+83we7pvs3cyDRRdN9kSL0z32OEFWtwC3dl3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:14:49.8140
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 120daee8-0a3d-4f4e-c114-08df5357da3e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD61.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB540976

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
index 6d2691170a95..c410aa42609e 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -978,7 +978,7 @@ int __init sev_es_efi_map_ghcbs_cas(pgd_t *pgd)
 	return 0;
 }
 
-u64 savic_ghcb_msr_read(u32 reg)
+static u64 __sev_apic_ghcb_msr_rw(u32 reg, u64 value, bool write)
 {
 	u64 msr = APIC_BASE_MSR + (reg >> 4);
 	struct pt_regs regs = { .cx = msr };
@@ -987,49 +987,37 @@ u64 savic_ghcb_msr_read(u32 reg)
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

