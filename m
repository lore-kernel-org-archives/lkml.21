Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798255500;
	b=sOP7Qt3eYPeOlVegAX0Jaqar3D6/LhI8vMZ8rnlfFSzsnbDbfRxhnoV9SSGfY5N1p6mJ
	 qoeRYeJr1Ge8NbyOkEucupnGmo/+lErmdMZp+KIktBKeOMaF1HmlhiT3TDZy4sKv94bJN
	 3Ok4ukBi7X7dMg59XyBsNZ+GtJxE9lKAVz3T5MTkd9oLpIPmTkkN65J4WcpoP+4CjvSHV
	 bmqkioeijr+YQv3+1W3pXsU3V91Wc8wA9zGZkE2bnpkTmaanG1EbQ6noLHweG2HspSQOd
	 5F4gZmHthCFajzIUvCv0Jj2YF4y74CnTp48SOZwxe3yGwUqkwvA26ky9PIyo56eCifQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255500;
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
	bh=YzJ3b+brHE7jdy1AJqtOOISPw/X2vrz+ryPwh2mRJ5Y=;
	b=zpg/w/d4MgqTuYVjX7HrkWC6QCDSRpA+027SY2Sj/w8VV/X+VXDhDyG/5VhTDWAFsVjU
	 1WmxXRGRXYQCRZ4D/pwdUWjmUbi7dw6soyD0fIdg6VtACOBgm/ijUfNlEhQy+lN3LnhiZ
	 lcDFDvVF7yWOUFLVKcO2gcg43260WeeHQTo/aBtKlvJq/Wwq09fQbcReJPpfYlrf1OUky
	 GuG5I7m2p2eWdT0T65pQvYz5vuwHDWPRbwEOjOR/MO8131TNMWCnjjt+vM48slJXimDZw
	 Ei5ojzxd1vEMDUpYGm1KNSGYwqBzdObhKaimwNUyJSVQQ8gIfkhVvDdxhuMIi17eRqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Srvw53c5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.49
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010049.outbound.protection.outlook.com [40.93.198.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A088606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Srvw53c5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wv109++i8vBMBp4W0VFHuU4NFpBmEms0cdDe+6LDrLQ0KAHFSoY9tFMGYMXF0m7zLHlw7jSqx2i3F1/U5yMETE2dT8Wb38zUbeQt0ohDvOBQ6PaAcH8V5hsRkgL8L0YwhvYtpa2TgN1S8dVdXlZTRxkKVdXfiFfweoGdeHxL6vLUDYti7b79aXiGT1O7qftoi+McKBjZqF5JZiDQZ5HTZ/SGr0MNTl9CjpEZ5e8GJrY0uUgq7Yoqbiew7Z5pWqUGu2xv+6JGg6/j2y3cRR015r6RhpX6atSyEcxm2VW5wZCY3osVg8IzRr+efwrpEYVDzhunRD+Mgo/bL+qPWfoG1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YzJ3b+brHE7jdy1AJqtOOISPw/X2vrz+ryPwh2mRJ5Y=;
 b=LuwGif51robZUgLKnIu0WAgUaKICs/no3tuLCDLs8My6wsk3tm0JmeqJuj265lGyT4QXMO4e3XnBy/pvyCAZDpo29UxTLTX55cQmJKd5rtAfVqvNQB/Og5T0NC0IlLQeD0NkAL4JeoDphXU4QxxRj1LtB8TiRuF8RJZFemvMb6rQ/6BZADOf5B/zxN76tmuoMfUNjF3v/1qQGdLFfGz1C8A+67sx6m59lN6lAtTHpvEf/wqPQTpUW+o5ENioCcZxmmEjDIxy/iee5SyZjdrIO3KPpCepUbVnpHRBeqePBEMQO9Se1NnWdlutU+G7pjmBt6xkmdOoVr0kVBqgyNtV4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YzJ3b+brHE7jdy1AJqtOOISPw/X2vrz+ryPwh2mRJ5Y=;
 b=Srvw53c5abMEIOnLehexj4dN3/tTfEcw2LY/SOlM63HCiNyzCJbODiHKScIUollLCpW9tu6GxVCzclmHGwrIQz6hV+cRQ83f82EFnerRAed4u6GvF4W/L6VLbrWi87/zgJzQdgA4mqUwLWC4nlQjCv99jsXoU2ZpG2zfuXdkqVE=
Received: from CH2PR16CA0030.namprd16.prod.outlook.com (2603:10b6:610:50::40)
 by PH0PR12MB8822.namprd12.prod.outlook.com (2603:10b6:510:28d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 26 Dec
 2026 03:24:54 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::7d) by CH2PR16CA0030.outlook.office365.com
 (2603:10b6:610:50::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:24:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:24:53 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:24:52 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 01/11] x86/sev: Add per-CPU CA runtime data and CA get/put helpers
Date: Sat, 26 Dec 2026 03:23:34 +0000
Message-ID: <9d49d5431777841e750cc965d5e505191beefd15.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|PH0PR12MB8822:EE_
X-MS-Office365-Filtering-Correlation-Id: 94398910-6b60-4085-e84f-08df62ffce86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|376014|261223233116899003|1800799024|6133799003|56012099006|5023799004|11063799006|3023799007|13003099007|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	D1Ie9PAPTnWFlcSRJKkvKiyxVsuHliXP3RX/rEJDMNi5Y1GJ+mXeC5/+0NGU6+mynqT2G4ffgCsluuepKxPkjdactlHR3jBtVrbdnNErtobWVZ9HFV3Mf3iZ4Y3JGH2WSISEUw6X8dDOczeABDDmx8vauaqMqwYmL0vINS1k1qVux4iqUOBS8MHJG8L5JciYdNTLJZ0SrVDVO5naDIvcna1cV1tsnK+yrgAUcYOSaSQCMHkGEMKp0Pbq5hMoGTk0iFpnRl6CPW3XiKHF//u5Pz3oFt8Gw87V89jPFBi1U1v7bJP16/RIxHQyURqeNmDUQp3WgWmzfufHpoMonjY4kwhPDdjySNOBzQKZSzjAZT6aK69QR7i3lNlqgHcu9Fyo+opUiT25zBRjRpD8pwGxgDBRqr6hu30oj2pZ5KB8MIueXSZYXM2JvaAdU3K1KlZ0I6RH+jYPpKFc2EVq97JrztEMAp0q2fViXBnbWOAw2IKt3CuiT8eNGC4bZA04oCQE49p6N7jQuZy86ACrPhqC28szzInVOuPSbSSqHejcFFtiDOpcrov8VxUoOL4bpVtcaE+W6Zyul6lqYdX/d+a2M7O3G0eJhorZqWoyBggwmap9kgk+YGKkfJ+67HWSWr/NfWdNkqyRMrD9SwC4F7rROw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(261223233116899003)(1800799024)(6133799003)(56012099006)(5023799004)(11063799006)(3023799007)(13003099007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4gd3DBjEVCSIuQ/iWVASjm1R2iAHCawMj6C4DPhcyogBhTNzErGtxj/9UkFzopclhgBC97zK7MoSIGsS7zRDn1lO0hUKyooUt4mdxcAl6E/iKoXelUODYn7TQpgIvDDze+uRm8kQPZEptmNQYKCg5+HpKzfcDwGyQeESaykR0fDxjgG1ezW9DDgmzROTacF+llAe0bJh1pUqIOd8+VV0d6jkS5gkwhN69hFSgIgZNNpWd/dMJs9h5DIHG0xebcFXhycNMxae7LmZGwFkXy1yA1wbEMVe9Ryq9YipflOh3QMbSoGdWFpCHc8KqPq63vumZ3LRbR1wtuoxSvSgF+luKeYSeApare/yOw9X5fEQQR49gndY+1jgL/8S5zS9X5BzBf17warQkyWUyw/vIfugO3JSk9kEXXqg+aPKaLLRJXh0xGaXYobXAmf8kp3IP2Do
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:24:53.0384
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94398910-6b60-4085-e84f-08df62ffce86
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8822

SVSM calls pass their arguments through a Calling Area (CA). The CA is
per-CPU, so a nested SVSM call on the same CPU clobbers the arguments of
the call it interrupted. For that let me quote Sashiko:

If an NMI arrives after call->caa->call_pending = 1 is set (or between
-EAGAIN retries) and the NMI handler raises an IPI or self-IPI, for
example via:

 irq_work_queue()
  -> arch_irq_work_raise()
   -> __apic_send_IPI_self(IRQ_WORK_VECTOR)
    -> svsm_apic_send_IPI_self()
     -> svsm_apic_msr_write(APIC_SELF_IPI, vector)
      -> svsm_perform_call_protocol()

 the nested call resues the same per-cpu svsm_caa and clears
 call->caa->call_pending to 0 upon completion. When the NMI returns to
 the interrupted svsm_issue_call(), vmmcall executes with call_pending
 == 0, causing the SVSM to ignore the request and leave the non-zero
 call ID in rax_out. svsm_process_result_codes() then returns -EINVAL,
 and svsm_apic_msr_write(), svsm_apic_msr_read(), or
 __svsm_apic_icr_rw() calls sev_es_terminate().

 See:
 https://sashiko.dev/#/patchset/cover.1793926736.git.huibo.wang%40amd.com

IOW, This can happen in the SVSM CALL -> NMI -> SVSM CALL case: the NMI
hits while the interrupted context is using the CA, and the NMI handler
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

