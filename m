Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256231;
	b=Mv4i4jibJUwf28TZc5iOT38NWO8jvd7LFml2/z3ABLHyxibTAaMQRKc091IO2ry2iVo0
	 DDMjsTJ19f7RyMH/Om1fe099SXQGkLxMs0P0QqktOy5ZB35MZFFuJkv+ilDf+E7/6ZI/m
	 kGGmVh3npc8t6m/VItu/Gbpe27i4OBwOx9Zv8tDLdhIOr+dg1BxO0cukYir+xcookbbsr
	 +11xb0yZJ0gcHMGqiI4P70/IOMomKWl0wSNkDXtTph5G3VhNLBkU6gzKt3VThUKPV4W05
	 k8TKmWg/VIARnwl0a/7CA+gqdqcQLuLSDGeHs+V4/poEydhp+KDYI86PW7awFQla1Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256231;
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
	bh=nUfjRLuREtXlaJM51Ns7NpEeeGQBT68tNMA7StKqwzE=;
	b=QNnnYrAfrU4qJY2dLUI7+Di/taXPqMEuFFRre4WHpWzBoIK/lWqCqmyuSSkVxcmQiqev
	 /AiZbH90g7meqDxdBRNwk9jWW332z02898LEF7LiPj9WF+fsUc7Y1rx8Nfu18eV9H7qra
	 Qc1Uv1tXdRT+yrgQEc34x5HqMhDOCqcoJVpAklpZSak2QipiydYtR0u3l48yefAnfFSK6
	 MEqcg8xvjcDMZ5uGwjkRd0vaL8VI9j8wG2oMLj84yGEDaCo98QLpvIGbmHqxq15/5YE60
	 zpJ004C4v5g7geVvGMHgp2wqeThOoscBOOh5rkaJd6MGYpcriKtgwTYEyXDWq8+qlxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZHMdlaqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.47
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010047.outbound.protection.outlook.com [52.101.56.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D81606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZHMdlaqP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KERXOE6xziaF1Qkjl0bYxS5RWjtovncnavRA4FC+EAdOV0WEqAt0HnracXiLtL7tTc6DAIWl+EX9hxN3kpiMvB89jvAllRGvG05Vc+RWCWXu3Bq2J1ONyvefIv2Y+DpPnQt1EvIHVz0l+5FinDLIGnAtFz8ZN81TVDvdLq33QYXeJIaqnvKry548X2fop8NHj/BMkFOo6QNWSZHCI4PsZUiAuvqBu6imkKCkmx0DV2iY0K6pduziCIRTy0ziUbM8E7sXOmKXtwmTkKpLGVVV8RZdgwJR34z+UkjJAhVn8kBBQg47LQ8DGQBNlpFtfg5tQkEpDvFLYxgXI6o3bcCxSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUfjRLuREtXlaJM51Ns7NpEeeGQBT68tNMA7StKqwzE=;
 b=BPS26o9DaN2umqT7jtEKX2MPN63s96Mk4YipXZXQMtIawGNshhmJW/nXXtgnSTu73V4lT843qFQn4ZComfwSypRpx9EOYGLv7QdtfjA3tM1Ix36n0dVdRe0O0lB80f1XrTscrV+YNwbHQ+JLkTZGDlpczKGrRLwUV21Pezyld5GUheYQV1+X7ds++cpb4tG3ZWaF5Khilkm/Pk94sasDJuO95ekV+ggniSsTTqgdEED6IXqptMillgH5yiLtEzwNo/dRzverCaV/cRu0rzloCwgieOpSXsOA87SYNRTrVmRpVPxeyV3XsKWRCEv+ap0vlFRPD0xY2gM3LKl/IbkO0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nUfjRLuREtXlaJM51Ns7NpEeeGQBT68tNMA7StKqwzE=;
 b=ZHMdlaqPVr1anLbH2ux/GnqXRjTjnzrBkgS4Pf5qTHWuvKXf1YsqkPo0GypfVt5O4sLdty0k16Bpd/MlpoP7feeOtqCZ7o58Zu54/RmIT/tjtpCbSb5Uql6PM8BWpaIi8M+wSa+bZ8p+vGycol8bjBP3MikBs9XnB6+F9jfaTb0=
Received: from BY3PR05CA0019.namprd05.prod.outlook.com (2603:10b6:a03:254::24)
 by MW3PR12MB4379.namprd12.prod.outlook.com (2603:10b6:303:5e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sat, 26 Dec
 2026 03:37:07 +0000
Received: from PH7PEPF0000000C.namprd04.prod.outlook.com
 (2603:10b6:a03:254:cafe::63) by BY3PR05CA0019.outlook.office365.com
 (2603:10b6:a03:254::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.6 via Frontend Transport; Sat, 26
 Dec 2026 03:37:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000C.mail.protection.outlook.com (10.167.243.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:37:06 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:37:06 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 11/11] x86/kvm: Do not use KVM PV EOI and PV IPI on Alternate Injection guests
Date: Sat, 26 Dec 2026 03:33:13 +0000
Message-ID: <57eb2d5c13b69bdaa85992d32f5392ce26010920.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000C:EE_|MW3PR12MB4379:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cfbf064-fa43-4afc-f9b2-08df630183d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|36860700016|1800799024|23010399003|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IVA8aU0i2GBlivpwQAKFSG3ZQmgV5cJ6JvTFnTC0QsAjvqzesQ1sNN1XSVpGmUfE0ovY49NVw5dgNkDDDv5g1lFKCUSC30L5+zDTPyinLoA1DvhmtEM3+giVwV2qUsrwNkWP3sAIk/s2+0KsT4ko87BkCYx3fX4Xho1GCJaPYev3DDreAsu3Ew7T3O/L3VWukCM/NsTQ8gsuJJ/qDKjEory04PxZhL6DuaAoEa6E3GHJ/1jyhQ6MDWP+w4VNz3NPjEWXU6lfmXJKAfnrQ3aCb0gQeccNPHz2Nx6DcLTKlzm7t6roqnjo9/xMYTjGeHL30RrJXJpocgSf60+tc43VVrjeaI9gW21dxMPcmL2ZpoBU2Kgpq47k4mmW6IX7iTZacg1LWF937Ul8/35rCiERK2OmGttwlDZ38tXmV/2viUACVADjToV9GkYKc6FYrCwQM2Oj0ULT4lCvSm38PdTkQAElqsWoElJ2yUaDmgHvqwDn2CGJjLVhrvbqok8hVLBhrFjyvbk1KcxPX7qm98SLmWBGDyE+pTeh2AxjH3zwU+nY/YY9yZUv9XcsKiIfWwlua0OqfrCSSgxSNSmjpA0S8KPvStPrRxwxilME8ml0DCSKSnhRrk/GnO+uSTUg1N2KrY0pBwscbRAmYE01n9ZxGgUMoUClu9HoN7dxGr/pQDR2CUBDzsY7F0y2k42sjJFJZzN8J1xV/k1OUW5+Qrnd0A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vlyELH8WdlK9iq93OkvmVSwLNZKND/Yy1Lvss7SahaBtYL2PQAL3U+Z3mH/yUmmjwhEaSbRq+8k0WE6s+o1IauamALiBNcM2mwHsl9QR5B6lQivuh6cDXsDUM/R/LvAALRdvzPVvUMKuINl8/zzMPHEYluK3MxJ6DthtLNSPXeEY3goUPk6eiwel/eiFhWDz34V1GD/J7QBz2CI7hygE+mPjPyKvCRa05cWi+jSSMKdPVUOCjz7HQVkLAAvOrDbAK3sOWECjp8RvinppAFi0nLb8s6V3dICIs5OapqX0AkeHkss92WCcjvStzcx6Wxw5JyxA3Eo6hVU/pouw7nTW1v6LsUYiW+UcHynluzrSKmFPeVDNEQdHAes496yh+gyjVHEktnwqVIE4bbfgPYzfFGAIO9teNxUNENJkWyx98JmLOEH0AcEEvW04xQa8axrj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:37:06.7207
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cfbf064-fa43-4afc-f9b2-08df630183d6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4379

KVM paravirtualized EOI and IPI features are a performance improvement to
decrease VMEXIT counts, and, to allow guests to send IPIs, respectively.

However, confidential guests like a SNP Alternate Injection ones which
provide interrupt security do not trust the hypervisor and thus do their
EOI and IPI handling themselves, or, in the AI case, with the help of
a SVSM.

The confidential VM APIC is not be controlled by the hypervisor, so
disable PV EOI and PV IPI when Alternate Injection is enabled for the
guest.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/kernel/kvm.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/kvm.c b/arch/x86/kernel/kvm.c
index ce98631561da..126b0672458d 100644
--- a/arch/x86/kernel/kvm.c
+++ b/arch/x86/kernel/kvm.c
@@ -384,6 +384,17 @@ static notrace __maybe_unused void kvm_guest_apic_eoi_write(void)
 	apic_native_eoi();
 }
 
+static bool kvm_guest_owns_apic(void)
+{
+	return cc_platform_has(CC_ATTR_SNP_ALTERNATE_INJECTION);
+}
+
+static bool pv_eoi_supported(void)
+{
+	return kvm_para_has_feature(KVM_FEATURE_PV_EOI) &&
+	       !kvm_guest_owns_apic();
+}
+
 static void kvm_guest_cpu_init(void)
 {
 	if (kvm_para_has_feature(KVM_FEATURE_ASYNC_PF_INT) && kvmapf) {
@@ -404,7 +415,7 @@ static void kvm_guest_cpu_init(void)
 		pr_debug("setup async PF for cpu %d\n", smp_processor_id());
 	}
 
-	if (kvm_para_has_feature(KVM_FEATURE_PV_EOI)) {
+	if (pv_eoi_supported()) {
 		unsigned long pa;
 
 		/* Size alignment is implied but just to make it explicit. */
@@ -486,7 +497,7 @@ static void __init sev_map_percpu_data(void)
 static void kvm_guest_cpu_offline(bool shutdown)
 {
 	kvm_disable_steal_time();
-	if (kvm_para_has_feature(KVM_FEATURE_PV_EOI))
+	if (pv_eoi_supported())
 		wrmsrq(MSR_KVM_PV_EOI_EN, 0);
 	if (kvm_para_has_feature(KVM_FEATURE_MIGRATION_CONTROL))
 		wrmsrq(MSR_KVM_MIGRATION_CONTROL, 0);
@@ -522,7 +533,8 @@ static bool pv_tlb_flush_supported(void)
 static bool pv_ipi_supported(void)
 {
 	return (kvm_para_has_feature(KVM_FEATURE_PV_SEND_IPI) &&
-	       (num_possible_cpus() != 1));
+	       (num_possible_cpus() != 1)) &&
+	       !kvm_guest_owns_apic();
 }
 
 static bool pv_sched_yield_supported(void)
@@ -871,7 +883,7 @@ static void __init kvm_guest_init(void)
 #endif
 	}
 
-	if (kvm_para_has_feature(KVM_FEATURE_PV_EOI))
+	if (pv_eoi_supported())
 		apic_update_callback(eoi, kvm_guest_apic_eoi_write);
 
 	if (kvm_para_has_feature(KVM_FEATURE_ASYNC_PF_INT) && kvmapf) {
-- 
2.43.0

