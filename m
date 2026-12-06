Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534132;
	b=BqAy4U/F1GYqeRnZ7dRy+HL7OFnKFoHy17hFfrpmCKftYPdH6IVbsH9yIMLRP1LNs/E5
	 rceodi0LfRFHVVWbhcRa5hJiTZyNXA41cztWNy0SVM0o47SvM+JON12cK6vn0QlPkaAbS
	 cGTsHL7v0Xo+dVUqDLluxm1U5Wh9JlMRaHa0+1dv+nCsArtS8PiZbJ9eqiJOwyKBC2T72
	 I1S/EapXOtx8mUqCoq9CwC9jYi8lqQQzrr1Y7rW+ELMvp55jwUuUwKzA0YTIXnTW2f916
	 az9ZseRY38Cv0worJRjUArEA6QnEHRk9NlPRbpBKcMYg4WkCh91wY6wCTvSRzrLoN+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534132;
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
	b=0/t9fvOc+5dZmETJPJefMUkGw0V8+Ym53C/umUYPRC/6T3YJny/FNPrsLH4WVFRV/neE
	 8DwEjPYySl5DLQ7F2JkusaXXwWGMi8sHXKuC19KELMSsRoxGnzPa2Rme/r4ZHdR9ObB+v
	 tsj+bR5KcyCJgY5KK6njKbfAe21O5k1ozhpwzLVRJZ162m5L36OvMKwMmSXD67eJoYv1Q
	 QvMwij4NkjF8dzqx3jlQnl7i5Ib28q+D/xXkhO47Ex9Q0CV2/4NKC9i2ckVeRtwcLhgwq
	 A4Xh+eSA1SM4FoXDpEJKW+CcM2HYyOOCukngzr0hetOLQe0iimDl/QsSQN7PP+RbkbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35t7MS2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.56
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013056.outbound.protection.outlook.com [40.93.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92945606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92945606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35t7MS2N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=voSTyo1FlagoiDHMEEB2XNhJbFFKC0ckG+QoP/IVU3C1kaRDL4L90sfLdgYk67IUBm/5CwkFueCmBT8F5REaghVE4jFhQtsK9IYbhkMJC6xuTOwsVuse2EvJldyrAcWhoj6753ZCtJ+1b3epfA+vmh+BszIY0uhVSNO03g6bP2aj+tPsR0jCwFkirIgBTn4H6Bx5m80uQf4NR+2p+4RfBB6tVLm9R5IRJZbsU15IPLnichTPPA7hT4aK7BFEGcLx/o4TusheA+dOlPHaEn8H2+19G+x1RmX3+uX2gxj9EnUiOP5V17xFePKFzk7qTTKB87EtTQcTTta19UWNfbszqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DaVfJAkn4B1cULfV4lI6e09Qf2K25nf3ReLgVE8/3I=;
 b=IEVoGCMMslfgihoVrJXdXynswIPTIwflHQLV9C4EIQfxkq1qCFNNjXRh3sxhOEIQdiYTsEr9AUTq9hfV1pA/dTFTCQsE9DCCC0NOxSBrg4EfKZ+JLYUP0BN32GzmoIZRCLZPP5mpEjpIVd5V4WZqyTl5b3kD1Kn6jvc4sgifJV9bc/PZ0XeE8JAgDV9J4DXMgpB6yyh+LUb29ia1kIMwceYwSPMFwn0QlRFiK+11QEheKhtSZXRUejqcmn0/kkj52Ml3S+QjdpCLG8hbSwXDKlTZYSDGkzjd4ZRvrZlKbpvmZ216Ot4Omjve69pAJG4aVqcKPoV0sBKW7KzDcZGdsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DaVfJAkn4B1cULfV4lI6e09Qf2K25nf3ReLgVE8/3I=;
 b=35t7MS2NKa5oWUPDTbqFqsMbt6jdMRP3Vy6QjvUbMv+A0+KzBJf/498ep0GjXZz2k+lXcALholpN4Jjs4jNsDy1jkju1h0/ak/I2VDK1mlqpLcETU1Gyo3IQftGjeDnImSB/fPPdVSuYJpyJ+wnFTb3IbXuBoubtU4WoCRtv1VE=
Received: from CH0PR04CA0002.namprd04.prod.outlook.com (2603:10b6:610:76::7)
 by CH3PR12MB9027.namprd12.prod.outlook.com (2603:10b6:610:120::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 05:15:28 +0000
Received: from CH1PEPF0005BD62.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::5e) by CH0PR04CA0002.outlook.office365.com
 (2603:10b6:610:76::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 05:15:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD62.mail.protection.outlook.com (10.167.244.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:15:28 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:15:27 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 09/10] x86/sev: Allow the guest to configure interrupt vectors for the hypervisor
Date: Sun, 6 Dec 2026 05:13:11 +0000
Message-ID: <4007c93239e0ba37e4ae0abe28917b1090d277a5.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD62:EE_|CH3PR12MB9027:EE_
X-MS-Office365-Filtering-Correlation-Id: c12ff42e-3e1a-47c7-8abb-08df5357f135
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|11063799006|3023799007|22082099003|18002099003|56012099006|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9n7nOnSjYrI7W+9NMZyirkRTlZQjFis/AxYoOUCjvb4+m18keFgp4ifb1ZqFjYU9+RrgyR7Eu3W/D4hbAyLpIAw0eI/DfCgmx9xRTSl6rcNPDS5lZwslsVkuKArqKXtOoej7L2LiM7sIJgCmpocNdgyyHKHIskVIiO/z1e0Yqi7PO/iHAmMOtIpk+0cXDDa8gBXV3C2YPbDSdTyC/ZvBcn7B/ZmYkmlz+zw4uJ5X/ZmMmyndfK+LIjIXwmxIoX8uG+YXu2i5HjdT4PL1otN+jKqphTLUAfjyIj4Y3+bRPI6iNqeYgDxksweGp0cTg2a3/zO8Yxyu+0mejuves3WfPvkQ+6Ykg2P5yuG55O4lN+GjfguVA5SWhL9XI/tP8qvRs3OdE4ZqZVtuciSzGVuPpKBZtUVKIRQeOArcGoov+c68FXMhqLL1RNNUzR0BHKS6gXV9lN9AAbowB1sQqKdlvr2TSvAJka4n2ujtNQATmtB4xKGsw6i/+mzClP8Nh2+N8zNiqgzKhW/ghUIBSk3jWJ+EO+OTJ6G7bYd/hxSbjLDopXw0AVR/2EQclE4yTx/kNWxiXml2x4gTYR5g59zgJsZysUYnX2VmYd5nw9DA3AVA2N9/4/+k8qq9iQJfYCLONp3nCkv7ROeJzCzYKcq4ysAMDo2yQ3xZClm1Uz/lDp/nsma7/u5b/qyZQRjJUfHfVqwpOYlNQclOwXy0Au+H8A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(11063799006)(3023799007)(22082099003)(18002099003)(56012099006)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ljDXQQ464shtONho121G4TOvPsqbw+pVjU9NcdFoJZbAHMIVGo1NNQWhjeqsHSQgr1H+1kzhKAYIRG/+hvS9zXTQVHqsWfn4vx8UzFPP/YwB5RWHQe4J0hey7XuUVNVVgOZhwqGZI2ztWRDL5qZFjwpOHWib3PKb7bPz6rlX+ASV8nWMK07wDnGEnzRIkPByiG30P+YfaWo945CM51vv7QqrXrLYo8I7rYrrHEmodmLlWFjjO99q95VXeNVKL8vUNa5fghXNsPshAdzM9QHCmLAknttbRZSwNRRo5eR3NlFcYYn54H5X+0YkFrOvrxkCyEiHFbD0o9BzPvPpw+/pT0j0kHu2PaDPiBiYFQpnLwecxD9qCmPGLRCZRTwAJy4iZPif3BtlqjWwJ435p6Yy1m/MxsZSh0S1D+IsYGqnWAs+FbwDw+JrIbAhKGvr+LnE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:15:28.3429
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c12ff42e-3e1a-47c7-8abb-08df5357f135
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD62.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9027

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

