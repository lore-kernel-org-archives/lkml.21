Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534033;
	b=UajIHOEPHWWjlIcxDf5smOtWvWYNyUa8gHLGObIKig66LHtlUG7hveEwwcIYCWI3YPw8
	 ec92o++VHTZkVmmn6aH4URmqNAqAO2mD5dcjfd22gwuItDG8KaobPHdPHRSoZJQ8SfMVE
	 B+uLeL9MMcKpg1BYyYPxJvHFzAfyUBcH5k4QhxA13PcAb7LOIO3ZxR2T9n8KbauZrRIXi
	 ULvkLd8orPIJIw3YFuaxuWKH/oyPa4puLPSfDOYMu/vnHfVvdZQvTRkXlXSUbpmpfV+jM
	 hWsQF0RFzal+TLSc9tu58L9eBFmEfLDlm80NX7xlllLAGqOQ4esB4e0G7LEztGbOhNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534033;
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
	bh=iMriaQWUifmTBDdwTKAHcFxZiVDNiQ6EQFsONyXgnz8=;
	b=ONmaCnj8qW+DoxMLHWb1JekmdmSaB7iDJVT1gU7Jt65BudJqRxqhyN+ky+8u7J8jWzTv
	 KHdbx2Rm/AoYdaMhjTK6h7xhdhWVLbg6o2j6eYPHApCMDNbGm4dWDPKU6Hjd1IaZlD/Gp
	 z6lL8F4KUsA6c+dL28a1FLs/u6kTDcznyIMSlQgbBdzq7RI3U2yF1qQ9DqQmCwxC4w8yG
	 x77D5D1LPeZAlgbN4MuqRbjj/lS+jjvdFZ3lzFiTl3gjIp2Ump4uN/4k0bZU/88iqRiJ+
	 ra/JZfguBnyBU/lgeEHk73qraaEizeZePLRg+4ru6U+h6Ry3CTQC3Alxtp5W2fdtg5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=40x1NLdU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.12
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010012.outbound.protection.outlook.com [52.101.46.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA655606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA655606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=40x1NLdU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WEEJ1s0PL/yDRBLJZ2+Rue5Qt9fyoffzmA5FLikwz38aE7C8nEKXnRssR4WpXSysjvyN41KX+kSJwuryno2F4MBX3F+dBnO9qkOhE0O3VFlLrIvfUOm3DB4FJ8eS1pdCgBrnilcm3+7RhJnovMbrXA9OpFmZ7z69M9Le8LsWxYn8TCnsDmaGgIBIg+diJ3ooW3vwq9pHnbGaFUblWmT4LVSnDPxTaVq5fmzXyvIHTqXqarcpp9KExyPIAQ9cGf1gIYKw8ApvcAqfQuZxm1qWF+pa729tkefeVGuT3B0HmDm+ycyQV7SYwd0K7+iZulzmrljocc8V34a2PbxtDjkDOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iMriaQWUifmTBDdwTKAHcFxZiVDNiQ6EQFsONyXgnz8=;
 b=pCyM0EE9WsOgbsuD+5V/OQXk8io5tF6zedL9mABQqUQgaYpbcV5jgzM4FoRHKYzC70YWxRA0DSol87cnevuELwIkRJDMZyPA/CAkuzPBT5IV4jYH3WH+3wWDurspI3O/UWVAyJ9MGqcWXHxesRVjoLuKAfQqZNmlvNp04oMRa3L4V8RiOFIAnMLZZCIuhvYYxZoU2HXbqxQez9xOtR/9iPtGjr4mrim01ttKI8IiAyoB1lZ3KIAjgftK10rfhfHShSpm6t0s2TCyiYGuZrgA1+lyBCgTCjm6K9So6RqB07QzvtRpRloAlvP7fxdCW7Le/k10e/tnkkBPDEfx7ehO0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iMriaQWUifmTBDdwTKAHcFxZiVDNiQ6EQFsONyXgnz8=;
 b=40x1NLdUzIVyGV8e/Bpc6uKRwGwiF7dJk9cAVE2lmrJCi+87v20zSv8AKvlFXXiElAnRt7zog0MF6Hs+3zF+ZAyhfMmwJMmBX3uRziqgsGU5e4VnM163m93KEDTt+7yfBBfdK2ObxKzgRCBXWTpj7WGkEj1dkjRGZ7tsQPaWkyw=
Received: from CH8P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:25d::35)
 by PH8PR12MB6721.namprd12.prod.outlook.com (2603:10b6:510:1cc::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 05:13:38 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:25d:cafe::78) by CH8P220CA0005.outlook.office365.com
 (2603:10b6:610:25d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 05:13:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:13:38 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:13:37 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 01/10] x86/sev: Add per-CPU CA runtime data and CA get/put helpers
Date: Sun, 6 Dec 2026 05:13:03 +0000
Message-ID: <74ca13f71d6eb43aa85ff906d33f27e469b5f163.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: c82d24dd-3056-4ba2-ee2e-08df5357afa2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	+sFPQYMukry80iS9KM31s1FpUaFnhVftqIK+YGYZuA+82ynoGDEB7dvzJ/bMhvlPVBsEL52FtBRXoRBMxNydJ4OOaYiy/pfEwcuzZmipSMs43WWLsydbnkodn3eq/heM6W++NZcEGli0gAzUYs2cC4aBqqVopVc5rhESiz1P+QPxo8fhcwijji15wrmTRLEret2O3ouBLxmRS419U20dN2FCJLc9volJ2oxi5tdawfb3hxZXY9CzqyiZtZregNYZz9bD5F24ITIfl9gBxdGPd+Y8z1zBIqgvdde2pld1jZyrrFCB/D9cypxDvpnwW8YGo4IKUbZpVKSe5FUOEtmXzL8MzByUgxEi/oUqNPrxAr63sT+CjF5GWStQMlseJQYvqHmLv+tv87t9qX/MoRaHucW86bpLjdO8b6SgJDfUHV2JpoZhzMQZqsTsQA3dWUnfFk2uyD4E1/0H8frK0HomuwykQfVZIvsRDQLvJOxD8sFhbaSxpIPEI2n8fHTwB+Zxhrbwvb+xu5NDVvgfR1yDUIL2ONU2o2RZUmIOPCLlxRmnt3MO7bmSxNU8vJbFXaeUGEN55j24BZjx3uyQVMsNO51aAVsv9lk0IU1iwEsZMc5p7bXJVPbOT1OHSo/Q09+DnMG4tfIOAEff4NxkvrFwfLrXmSNID70X9GmR8asIfbgQvBe51PTbr9LQigyprffek3GB5K3Q9V6icAXuyU3Z9g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XppowzeeKLwBz48lg7k9Bd5aWGJOTdexVEfhstuwHDVO1t0Q6Cm+wqb/bXtjsTkTQ2NvuMm4+DvN9a+RE/vOw245CbowBmeLfo3oqwMGBzUBkYF/mC7wnZG2jyQeNgWk5cUgEjTFgnDO95brxMqOJmj49/7F6WEzxqlTik7DwD3/TNFgGbTGeWchw9HlvENAsRjThYcQghWLAJiPAguHPAeR2QqSqIF/+JFKM1HhdZnRmPGU4HQwfU5VmfzhbwbokOkwieD5ms1u1XnCniNcjTiOFJ2WH0Ml0MRkVtzVHO+DRaHmMWw4b6v8hozUK2ExPBuh3HC6dIVNPRWi6LvyHGz9Nmpvg2yt1Z4jYtRfLXBflCcF7V5t4WzvV5TrbZuJG+5doKPhleu78IVfURd+7uH8DXIg19lyMrpm3CY9Vk8D0nGRN5UECWTqIytlJscA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:13:38.3278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c82d24dd-3056-4ba2-ee2e-08df5357afa2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

SVSM calls pass their arguments through a Calling Area (CA). The CA is
per-CPU, so a nested SVSM call on the same CPU clobbers the arguments of
the call it interrupted.

This can happen in the SVSM CALL -> NMI -> SVSM CALL case: the NMI hits
while the interrupted context is using the CA, and the NMI handler
itself raises a second SVSM call which overwrites the CA contents the
first call still needs. Interrupts are already disabled around SVSM
calls, but that does not keep NMIs out.

The GHCB has the same problem and solves it with a per-CPU backup page
plus an in-use flag. Do the same for the CA.

No functional change for guests running without an SVSM.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/coco/sev/internal.h | 39 ++++++++++++++++++++++++
 arch/x86/coco/sev/noinstr.c  | 57 ++++++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+)

diff --git a/arch/x86/coco/sev/internal.h b/arch/x86/coco/sev/internal.h
index 2e2ff48a7aae..96e89977fc2a 100644
--- a/arch/x86/coco/sev/internal.h
+++ b/arch/x86/coco/sev/internal.h
@@ -7,6 +7,36 @@
 extern u64 sev_hv_features;
 extern u64 sev_secrets_pa;
 
+struct svsm_ca_runtime_data {
+	/*
+	 * The CA registered with the SVSM for this CPU: the boot CA for the
+	 * BSP, registered via SVSM_CORE_REMAP_CA during early boot, and the
+	 * CA for each AP via SVSM_CORE_CREATE_VCPU.
+	 *
+	 * Unlike the GHCB, whose GPA is handed to the hypervisor on every
+	 * VMGEXIT, the CA GPA is registered state inside the SVSM. It cannot
+	 * be swapped for another page on the fly, only its contents can be
+	 * saved and restored.
+	 */
+	struct svsm_ca *ca_page;
+	u64 caa_pa;
+
+	/*
+	 * Mark the per-cpu CAs as in-use to detect a nested SVSM call.
+	 * There is no need for it to be atomic, because nothing is written to
+	 * the CA between the read and the write of ca_active. So it is safe
+	 * to use it when a nested SVSM call happens before the write.
+	 *
+	 * This is necessary for example in the SVSM CALL->NMI->SVSM CALL case
+	 * when the NMI happens while the first SVSM call uses the CA. When the
+	 * NMI code raises a second SVSM call it might overwrite the contents of
+	 * the CA written by the first SVSM call. To avoid this the content of
+	 * the CA is saved and restored when the CA is detected to be in use
+	 * already.
+	 */
+	bool ca_active;
+};
+
 /* #VC handler runtime per-CPU data */
 struct sev_es_runtime_data {
 	struct ghcb ghcb_page;
@@ -42,12 +72,18 @@ struct sev_es_runtime_data {
 	 * is currently unsupported in SEV-ES guests.
 	 */
 	unsigned long dr7;
+
+	struct svsm_ca_runtime_data *ca_runtime_data;
 };
 
 struct ghcb_state {
 	struct ghcb *ghcb;
 };
 
+struct caa_state {
+	struct svsm_ca *caa;
+};
+
 extern struct svsm_ca boot_svsm_ca_page;
 
 struct ghcb *__sev_get_ghcb(struct ghcb_state *state);
@@ -105,6 +141,9 @@ static inline u64 svsm_get_caa_pa(void)
 		return boot_svsm_caa_pa;
 }
 
+struct svsm_ca *__svsm_get_caa(struct caa_state *state);
+void __svsm_put_caa(struct caa_state *state);
+
 static inline void __pval_terminate(u64 pfn, bool action, unsigned int page_size,
 				    int ret, u64 svsm_ret)
 {
diff --git a/arch/x86/coco/sev/noinstr.c b/arch/x86/coco/sev/noinstr.c
index 8ff556d28780..fb178ee1e60a 100644
--- a/arch/x86/coco/sev/noinstr.c
+++ b/arch/x86/coco/sev/noinstr.c
@@ -190,3 +190,60 @@ noinstr void __sev_put_ghcb(struct ghcb_state *state)
 		data->ghcb_active = false;
 	}
 }
+
+/*
+ * Nothing shall interrupt this code path while holding the per-CPU
+ * CA. The backup CA is only for NMIs interrupting this path.
+ *
+ * Callers must disable interrupts around it.
+ */
+noinstr struct svsm_ca *__svsm_get_caa(struct caa_state *state)
+{
+	struct svsm_ca_runtime_data *data;
+	struct svsm_ca *caa;
+
+	WARN_ON(!irqs_disabled());
+
+	if (!sev_cfg.use_cas) {
+		state->caa = NULL;
+
+		return rip_rel_ptr(&boot_svsm_ca_page);
+	}
+
+	data = this_cpu_read(runtime_data)->ca_runtime_data;
+	caa = data->ca_page;
+
+	if (unlikely(data->ca_active)) {
+		/* CA is already in use - save its contents */
+		/* Backup CAA content */
+		*state->caa = *caa;
+	} else {
+		state->caa = NULL;
+		data->ca_active = true;
+	}
+
+	return caa;
+}
+
+noinstr void __svsm_put_caa(struct caa_state *state)
+{
+	struct svsm_ca_runtime_data *data;
+	struct svsm_ca *caa;
+
+	WARN_ON(!irqs_disabled());
+
+	if (!sev_cfg.use_cas)
+		return;
+
+	data = this_cpu_read(runtime_data)->ca_runtime_data;
+	caa = data->ca_page;
+
+	if (state->caa) {
+		/* Restore CAA from backup */
+		*caa = *state->caa;
+
+		state->caa = NULL;
+	} else {
+		data->ca_active = false;
+	}
+}
-- 
2.43.0

