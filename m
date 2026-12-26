Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256168;
	b=kxyqkBfuoa9jCUNh6aBWCu+vbzbpY1Ecu8fphCIvl4UqLPFgAzfqkXHic7hvoibYWO+J
	 rbRU+mnHoqw6jJbpAPiuVE5iFyQMchtyWByUC3WGsBOdKVYuP/ITQu45BWJBJUxe6x2pt
	 awGlT3yo1r97cGmOF22MR3j7McQyW+dSRj3WP9CaYfzp01mpW15cftiwMfqOyb8WNI1KW
	 XtM08CmP93KezKlZ1iNTUBsIPkyp3nuNeIRpAyxSyBsGGlZQDpys9sb68VZwpc2mvxns6
	 6gi5URqQGgEuWAJzE00bhvb2o5LMr5I/QqF0zdpv97qDNkgnkd727nDo+v6pt1SxlTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256168;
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
	bh=6DaVfJAkn4B1cULfV4lI6e09Qf2K25nf3ReLgVE8/3I=;
	b=ZDb4e3z0ddwQxH648rj4RkiQKSnvnGaBtrqkzW1wb6XHi9vO9g0qXWO8O5K0Ol4MOZDs
	 Mpgvdv5bgp4WTTXBoSSPdM4P4FVH1dbyKwYLkoDRcMdN59ciGk68ELmqPxHclypN+uClc
	 WFOUSlOK0USO19uKWgq81PoOdBOXkVYMl5aMT1Ghf/30XunqHoLG49g1Pzk4IU5TeoF4X
	 YdCQD4FJgDm8skqlUJxuK3jA7ajBpI+e/vOktVlx8gLr9edwNSkKxX3oEUHrF0cuC0KX0
	 2/MbAO8yPxkw3eIYaEH9jpfa3xIY/Mwkiy2OoYJD0wr9jArMalB2G4aR/0ZJFyNPk+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Vmjd0NfZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.43
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010043.outbound.protection.outlook.com [52.101.61.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F0D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Vmjd0NfZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQ5uMRLytOCXJvc7bh5r99lz9q3S+yPvDklKTgBHZleAFQJE6qmcBifA1OreQGK+MDk7I3NYILlVjGUSigtMFBlIGndHVrizI/x5JlV0NKJqlEtF2bJNtFXbjOujUUYFSt3G3o/f9fS4gte1iXNmdARKeQa7n5GVVWRHxLj25g0ePV4Ro4xY8Yp6O2mgCu2bcnhKpbKA914qzHaE0K66SYNpad/NG4cMK7LT5njgEu/ISf+cGkdqha9vkSbr/013H+2ZAZYcnUw2MccHpxxEmWcH6NhKymeXMMNXU1dl6bqtOvFiSCV452dE95gCou21NtsSeiYwvzSrr0+kG26j0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DaVfJAkn4B1cULfV4lI6e09Qf2K25nf3ReLgVE8/3I=;
 b=cNJZ6/m6tp8qdV0S9DNoN3RvwV4IRSn5vC6mfaMIYQZGRb1X5pbtrbr36C9hZT0l7fCPfh2sdCQZ8R3Pk/YbSxNFld01R1ocI0rB1i4DAsYY2SfNawP+o38sHJWOqdDL8Oxbsg9YJPfmZn7iDp9KWxrkDhXDYdqnksU6B3c+auk1wnbNK6AbOWHDRACY3SaFhcxDUI/nsfLhiMbxY9W3xnQGdm/tpcNxZlNCFM0SVjpbugAAYD6iaLMJlaIifh1a9EIx45S3vPF5EWr3lQr/oTcaXxxAIBFoAGNjPsXVvskfYov6m2VXTu5RsUMbDDhlmwe43tQR4IDUgmU0rZvRlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DaVfJAkn4B1cULfV4lI6e09Qf2K25nf3ReLgVE8/3I=;
 b=Vmjd0NfZ02FTEuqlxtiUktjx+VfzT0drXJKTFu66BrTNXVCPoX/anvvWOaUZ35Cy6L/ofxD9xy9xaolnvacdtNrnboX0T/8Np9tX1QISIoiS+A8/H9n/IyjlfiqhAo/SHPWEjNoIpowP7m4gTVHF7EKB43wJK0Gy8wKLbbHhC8E=
Received: from PH7P220CA0147.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::21)
 by SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sat, 26 Dec
 2026 03:36:03 +0000
Received: from PH2PEPF00048919.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::81) by PH7P220CA0147.outlook.office365.com
 (2603:10b6:510:327::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:36:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH2PEPF00048919.mail.protection.outlook.com (10.167.243.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:36:02 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:36:02 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 09/11] x86/sev: Allow the guest to configure interrupt vectors for the hypervisor
Date: Sat, 26 Dec 2026 03:33:11 +0000
Message-ID: <0834a931cbec4e47a09958fec3a9b02bc7e548d3.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048919:EE_|SN7PR12MB6837:EE_
X-MS-Office365-Filtering-Correlation-Id: 43aed324-0566-4388-b375-08df63015db8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|261223233116899003|1800799024|82310400026|23010399003|261022075727099003|18002099003|22082099003|10067099003|261028144727099003|261021123027099003|3023799007|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|11063799006|56012099006|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	/ul4yd94aW8oLgxoKeZ3uYOuVdK8Y0Ywa/28RCHbhmIujV2hNptMXk8hi+aJWDZsrsKpaOucKnKbTfMsgXSBsJJ54je6rnHVhtzjibPj+VHdyYOo11h4BskAXhLb1CfibDnL1IEdk+60zah06hK6cvBMx3NvFaSGML4JtIhWL/et4XaRp1eSHJLT8QemYPpcPQCr2rdTFNaBfI9LObWy9yBUYFgVDI3qpvUyBVLJCSlMMK1FUnxdCpm0S9TZpwoEXYRl5A04A9H15lLSLu8FH84vlc5DYFGcWEvagS34O3EM1vfLpJvVP26tY+/OOyPVD/fT3uKe5Wauh1QN6eYvckkgkY9Bau94Dh6OScc3VzCad0lSxkqvx78rMpxe32+6aHjTysK+EBQRk80WXLn3SdUm6b/ghrSNE+xRjcs8zQ3N57iem1sd960PLF27IFlWZwPUzLQdmyhJFyEjbSdJCdJOFkMVgdBlm9XuBDLrbz5W5lmwHSVg2hfP9gK1DNP8wqBiHD28KGNF8D93b/4Xwm8ARF/u1a02fNAXHhypoVO+UlTyCHkypR2P+r3PsmEIqyw4d9ykcyzJcuvtPX/9SanP4dblx+0aAMo0W5t2Ch0ZSW6jXnRPxeD98xp95DzFt2G2kaOSW6piYleg2lkhjZgyYX9JWJ5MKoWsqFe8fbMseMtA+0tvyXJ4W0uJ5pwsfgwWZOrjogGNNfIf1Ucxig==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(261223233116899003)(1800799024)(82310400026)(23010399003)(261022075727099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021123027099003)(3023799007)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	am/5V9Gopq41PB5n3aLJFTZQ6F0OXQaZKnlsH1bnI6lidZ9UlKBN/ZgMXGipz98Wwwa7XdwUkx28YutKqjTwqqsChlHRy6zy3hFIUbJwoIIM5mBJ+HsZW4tu+c/jtlJhx+CozQ6p/njM7iJ2DsRwZi5f4v/0MapgABD6Zfo4YioVbqLQ5TADU4R/5ok0SlCqBynCxe0KvXaoV6jhnZBQ6x0Xg5F4XSCFSwWmHhLt6wfNM0COBPI85i2O/aQqqYAiBvfESWBN75UFENvMMyggBU0TtgglMk3fOEmOkKE5qvS9kd+JRr5ocsu3bfqp0K4q4gQD2AmZuv7YVWUQ03FhBMLE5/8ZdMtbmx4NlR7/CXXGJA8MRvuCU7q2a6V8+rVBhHhdQVlHdy34Wr0bsyNNT+kfjRzc3RzhIJBD5FOqwh1FO0jJirgBkobfgiXKYRji
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:36:02.7515
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 43aed324-0566-4388-b375-08df63015db8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048919.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6837

The SVSM APIC protocol supports 5 API calls. SVSM_APIC_CONFIGURE_VECTOR
(shortened to SVSM_APIC_CONFIG_VECTOR for brevity), call 4, provides for
the guest to designate an interrupt vector permissible or impermissible
for hypervisor to deliver.

Implement this call, and make the default interrupt setting permissive
when detecting an SVSM.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/boot/startup/sev-startup.c | 20 ++++++++++++++++++++
 arch/x86/boot/startup/sme.c         |  3 +++
 arch/x86/include/asm/sev.h          |  9 +++++++++
 3 files changed, 32 insertions(+)

diff --git a/arch/x86/boot/startup/sev-startup.c b/arch/x86/boot/startup/sev-startup.c
index 789e99d38d17..bf11e5420dd2 100644
--- a/arch/x86/boot/startup/sev-startup.c
+++ b/arch/x86/boot/startup/sev-startup.c
@@ -191,6 +191,26 @@ static void __init svsm_setup(struct cc_blob_sev_info *cc_info)
 	boot_svsm_caa_pa = pa;
 }
 
+/*
+ * Configure all interrupts as permissive by default for Alternate Injection
+ * enabled SNP guest.
+ */
+void __init svsm_config_alt_inj_vectors(void)
+{
+	struct svsm_call call = {};
+	int ret;
+
+	if (sev_status & MSR_AMD64_SNP_ALTERNATE_INJ) {
+		call.caa = rip_rel_ptr(&boot_svsm_ca_page);
+		call.rax = SVSM_APIC_CALL(SVSM_APIC_CONFIG_VECTOR);
+		call.rcx = SVSM_IRQ_ENABLE_ALL << 8;
+
+		ret = svsm_call_msr_protocol(&call);
+		if (ret)
+			sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_ALT_INJ_FAIL);
+	}
+}
+
 bool __init snp_init(struct boot_params *bp)
 {
 	struct cc_blob_sev_info *cc_info;
diff --git a/arch/x86/boot/startup/sme.c b/arch/x86/boot/startup/sme.c
index 2d5cb3f7eee6..f11dbf901b09 100644
--- a/arch/x86/boot/startup/sme.c
+++ b/arch/x86/boot/startup/sme.c
@@ -566,6 +566,9 @@ void __init sme_enable(struct boot_params *bp)
 	physical_mask	&= ~me_mask;
 	cc_vendor	= CC_VENDOR_AMD;
 	cc_set_mask(me_mask);
+
+	if (snp_vmpl && IS_ENABLED(CONFIG_AMD_ALTERNATE_INJ))
+		svsm_config_alt_inj_vectors();
 }
 
 #ifdef CONFIG_MITIGATION_PAGE_TABLE_ISOLATION
diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index d916a5dcd6af..dec4c6b217f0 100644
--- a/arch/x86/include/asm/sev.h
+++ b/arch/x86/include/asm/sev.h
@@ -34,6 +34,13 @@ enum es_result {
 	ES_RETRY,		/* Retry instruction emulation */
 };
 
+enum svsm_vec_enable {
+	SVSM_IRQ_DISABLE_SINGLE,
+	SVSM_IRQ_ENABLE_SINGLE,
+	SVSM_IRQ_DISABLE_ALL,
+	SVSM_IRQ_ENABLE_ALL,
+};
+
 struct es_fault_info {
 	unsigned long vector;
 	unsigned long error_code;
@@ -518,6 +525,7 @@ void snp_set_memory_shared(unsigned long vaddr, unsigned long npages);
 void snp_set_memory_private(unsigned long vaddr, unsigned long npages);
 void snp_set_wakeup_secondary_cpu(void);
 bool snp_init(struct boot_params *bp);
+void svsm_config_alt_inj_vectors(void);
 void snp_dmi_setup(void);
 int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call, struct svsm_attest_call *input);
 void snp_accept_memory(phys_addr_t start, phys_addr_t end);
@@ -626,6 +634,7 @@ static inline void snp_set_memory_shared(unsigned long vaddr, unsigned long npag
 static inline void snp_set_memory_private(unsigned long vaddr, unsigned long npages) { }
 static inline void snp_set_wakeup_secondary_cpu(void) { }
 static inline bool snp_init(struct boot_params *bp) { return false; }
+static inline void svsm_config_alt_inj_vectors(void) { }
 static inline void snp_dmi_setup(void) { }
 static inline int snp_issue_svsm_attest_req(u64 call_id, struct svsm_call *call, struct svsm_attest_call *input)
 {
-- 
2.43.0

