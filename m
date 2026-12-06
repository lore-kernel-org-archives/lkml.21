Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534126;
	b=gWyKNto2dtxPhHXqFHfkq+cqliPDFJxds3nfH6qUbHi2sZfw3Yjl0ovzE8QugBm4tHlD
	 NiWwKRrdF4iqTlIFlwhUNdehXlXF11y4D1sg/E/UjYuWTbSxn5EDV3LOpp8Sn3CGqNWw0
	 c42OoK+N4c37xDIU1fcuqFSdtesyhvMKoDSg61erLMRC96naLmp5inVZUk1uDS/YYrfbX
	 bS7Tzdqk4lN1SqBe+eQB0CXwk7AVd2DvIUGPz8rEqFOIQknteDeMOFRQsZ2EPrBBqWhfB
	 LMUhmsihiU2G3970qJ/t5H0bda8fTSCHNdTqUVBlH8/d/+u7ea1RI442n0yqVy84tOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534126;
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
	bh=P7T5dO1NCafsKiGbpiBUeQENBTjJ6lYitYUmPetW8JA=;
	b=radkvhy5i6qAfySdGDIJLieZw6I79TzND7zQDPlgz4EGK8iHDkO79Tz/8Z3YTRRKsyxR
	 X7coIj/lwABLx7Z3R3en/NL2XbS/dDFxZnC2i6TI2skld3UAF9KBIy9s1W4sRv2x/6DdE
	 aqXyurL3O1CNQ5fe+jKY8HlV6DVf0LeR6knqbhJbbNulPGBqr3Sr5iR8MQkkVurYsunfj
	 0CEcwQeA3t/g31c0jyAojjI3QSrxR/Ljc7N8I+ECWKKtLsH5S5pimOQtpgjmsWbwoHwTz
	 rCKLgOdcaDFX6iwOEddT4ufFC/cP2clRcs8pjoYqmOwJ+Lt+qPbv81omRMmSByvIHtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LVTMDh0c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010032.outbound.protection.outlook.com [52.101.61.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7564606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7564606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LVTMDh0c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHsp6FzNwRmhLpiFYy/aIey57gNZvh18GlnsoAccbuH760ydP0LhHh1smnUY8nHKo5wR9JLzQFDfxPbs36j+ej4VGj3q6YqbpROLskKs3Lu49sFR0gG1yBRJgl2DPjkEth3oPgbrqEDJJhf8OSrYdGpeXEaCh+IrnN0pxyVRS+styLFgV3y4YFbbpsMN7wSxAsvtlxb2Tz5JSPfNPdr9IAOfRkv8+YHiyg1/m3vGHNtAFJnUwsrWbvsyCjgl/Fr+o++iDiVPJ6CNkbuSD/nQ4XUdQHsg4c8HOl+vDqXgBx9Rsgv0VLtnVazeHMmMxZfq0kuYlLqLOhMoe97yCkTj5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7T5dO1NCafsKiGbpiBUeQENBTjJ6lYitYUmPetW8JA=;
 b=pQ+JOsXBj1qbMwCRN5ti/VJhCj4pF42pHYoBnfgx5RMuo+5DQ3QFvkZKXTr2aHJwVDKQx45DF9fMxZRrxICSjYjQu5Bk2/Tj8ful/sEvQ+mO/sFu8+uwQIrcHjfj0BN0/kGsebyrpZrCEE13CCnd26U76/mIdfSvaxX5uO13k8iJ6kzS3UpSLTE94I9cySyGzsnAGCZoSGJUKOh3TcRlML5KNxXga1v51glYLw1XVngA1my644jChMw+tmMnZG6NhkCB6oH/vTLlJQnfcwewr8qyJg8102tpoGZAe922ttjyiylJeTR5uW/wZt7vJ0yVPcErvxBz1RzL6VLUCYt4/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7T5dO1NCafsKiGbpiBUeQENBTjJ6lYitYUmPetW8JA=;
 b=LVTMDh0cmosyNK9QgwI2rpYuQv69mQp2y0jLue52aQzZadS1b7qcnqX700BFuxhvvmgQkfHu4JFzI8FaqJUvstalY7wjPkw0UhHeOZGHbFe6JNWovjTKgYY1tT9t90Snvz3DMH3IdeobXLIfAfpoogyZBuArbjjsTDQ7LxsskAs=
Received: from CH0PR04CA0004.namprd04.prod.outlook.com (2603:10b6:610:76::9)
 by BY5PR12MB4308.namprd12.prod.outlook.com (2603:10b6:a03:20a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 05:15:17 +0000
Received: from CH1PEPF0005BD62.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::50) by CH0PR04CA0004.outlook.office365.com
 (2603:10b6:610:76::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sun, 6
 Dec 2026 05:15:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD62.mail.protection.outlook.com (10.167.244.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:15:17 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:15:16 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 08/10] x86/sev: Register Alternate Injection protocol during OVMF boot
Date: Sun, 6 Dec 2026 05:13:10 +0000
Message-ID: <2892342f07b920fc4a73dd9ebc65924e4ad4b677.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD62:EE_|BY5PR12MB4308:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f129419-6d1f-48e5-f662-08df5357ea9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	f2k63OCJLFUaS2goP2xp8BnXK96C6GhDI1eUV0N1gnIuSMTiMRsCtCdLFwJW2z8fVr5bjn2CjgtxOlqXWPGAE4aQmZ8lqgg+eh0T6AkH7JaTNjTPL+348MIrpoFEJo9UJP/pZ2NbXb8lRChPKUIUahg2S5zkPB5RhVcLR62bru4YVD8u8JlvygtYyqVMCXAlUd+B1NsnxqPFpkxHLj1plnW2iQvbQN/lXUnupsyqogm1xgG5S2KeD4ICu6JGaV+AogzjjUgOCgkdCJgoMJuOeDY7a9x5IumMqKw3DNxzdX+b+XgfobMLP7Ps+pIhzoBKtUkYxKYyR+sCzIGViPbDy1hUqEf0Sd7yQYa/DcO1XN9zK7p9AOgD37qJM5v8e5kjWKgvsj/krEEGwCZzUWPqbYsdzFm1miNqnsvbjWGfpY/9W40r1egCo87y2TLOzcf6COQyfNLKw6mSGFEFdj58fS/EafOM8h24Bj+F04PPHH5aqMzOe4ym3AKv72i6qbUZJjU/afo75SBpc/HhkyHit6E09QfsPUjNryLB8auDTd3+8KmtjqyR7YH0xthntmqSqf8iBt3T65osSAIywrXysWYy6kJWJVU2aJUdipLDs/RUTFlTmU0GS1uf/be/jnKMtSTvycBaBTl74US3dhnKT+j4BnF6pf8Ao12WbuECpLqhCskwwPX+/MqTIln169GWFD/JlKKXkyb3ny7lOw7kBw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7xa8+doYvgMgDncNuEF6jme9cf6IUulHLBkjNQaEg85rTqeg/UBYBu/NQyeLZ4q0bVrbAFwZkgv9bBRonpO9KUMeB1vMF1QHnIs3nZNk/kPYovaYXR0zGlLnCRoY3HipgHMTWzWRHxVl/1MSr7EfsIsfNtUlY2uWTJQ/DzCd6bqYz7Ii3XQXUNhG6izMDAjd/9tEHRAcLJaVT8C4UBZNn0VgeuQJ/3FLiIYejR5caa4um8qK3ZNJFx0npwuZDv14D7wEoEFP+wTPgMImvwMw0fnsO4e9PfgoGsrJbvg6fsYLpUWRkBsLjQMT2YP8q8ZPJqYsz+cMOL00OrJx81cQpdRghv7nHn6YiMepgLxokoLtevnqE0P+ctYaUA66AZ6LgNNYAuSq7ikQWMHPYfqhwArlcvshGsohFsKnY9s6JpOTwq3LERCBnatsjmowsrKc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:15:17.2758
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f129419-6d1f-48e5-f662-08df5357ea9c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD62.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4308

The SVSM provides the SVSM_APIC_CONFIG_EMULATION protocol to register
and deregister Alternate Injection. This configuration must be completed
before ExitBootServices() is called. Therefore, OVMF needs to invoke
this protocol early to set up Alternate Injection for SEV-SNP guests.

Implement this registration by default for guests that have SEV-SNP
Alternate Injection enabled.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 drivers/firmware/efi/libstub/efistub.h  | 11 +++++++
 drivers/firmware/efi/libstub/x86-stub.c | 39 ++++++++++++++++++++++++-
 include/linux/efi.h                     |  2 ++
 3 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index a3b589c7d81c..062c9806c5d4 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -177,6 +177,17 @@ void efi_set_u64_split(u64 data, u32 *lo, u32 *hi)
  */
 #define EFI_MMAP_NR_SLACK_SLOTS	32
 
+typedef union sev_alt_inj_register_protocol sev_alt_inj_register_protocol_t;
+union sev_alt_inj_register_protocol {
+	struct {
+		efi_status_t (__efiapi * sev_register_alt_inj)
+			(sev_alt_inj_register_protocol_t *);
+	};
+	struct {
+		u32 sev_register_alt_inj;
+	} mixed_mode;
+};
+
 typedef struct efi_generic_dev_path efi_device_path_protocol_t;
 
 union efi_device_path_to_text_protocol {
diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index 3c3259739d69..07a4aeec1ba7 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -786,6 +786,42 @@ static efi_status_t exit_boot(struct boot_params *boot_params, void *handle)
 	return EFI_SUCCESS;
 }
 
+/*
+ * When the guest is running at VMPL2 with Alternate Injection enabled,
+ * register Alternate Injection before ExitBootServices().
+ *
+ * Return true in the first conditional to mean that this is not an Alternate
+ * Injection guest and boot can continue. If it is an Alternate Injection guest,
+ * both failure to locate the protocol and to register it, means fail the boot.
+ */
+static bool svsm_register_alt_inj(void)
+{
+	efi_guid_t alt_inj_proto = OVMF_SEV_ALT_INJ_REGISTER_PROTOCOL_GUID;
+	sev_alt_inj_register_protocol_t *proto;
+	efi_status_t status;
+
+	if (!IS_ENABLED(CONFIG_AMD_ALTERNATE_INJ))
+		return true;
+
+	if (!early_is_sevsnp_guest() || !snp_vmpl ||
+	    !(sev_get_status() & MSR_AMD64_SNP_ALTERNATE_INJ))
+		return true;
+
+	status = efi_bs_call(locate_protocol, &alt_inj_proto, NULL, (void **)&proto);
+	if (status != EFI_SUCCESS) {
+		efi_err("Alternate Injection registration protocol not exist\n");
+		return false;
+	}
+
+	status = efi_call_proto(proto, sev_register_alt_inj);
+	if (status != EFI_SUCCESS) {
+		efi_err("Alternate Injection registration protocol failed\n");
+		return false;
+	}
+
+	return true;
+}
+
 static bool sev_prepare(void)
 {
 	u64 unsupported;
@@ -796,7 +832,8 @@ static bool sev_prepare(void)
 			unsupported);
 		return false;
 	}
-	return true;
+
+	return svsm_register_alt_inj();
 }
 
 static void efi_get_seed(void *seed, int size)
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 1bdb4639acef..3ceefc0066e2 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -444,6 +444,8 @@ void efi_native_runtime_setup(void);
 #define OVMF_SEV_MEMORY_ACCEPTANCE_PROTOCOL_GUID	EFI_GUID(0xc5a010fe, 0x38a7, 0x4531,  0x8a, 0x4a, 0x05, 0x00, 0xd2, 0xfd, 0x16, 0x49)
 #define OVMF_MEMORY_LOG_TABLE_GUID		EFI_GUID(0x95305139, 0xb20f, 0x4723,  0x84, 0x25, 0x62, 0x7c, 0x88, 0x8f, 0xf1, 0x21)
 
+#define OVMF_SEV_ALT_INJ_REGISTER_PROTOCOL_GUID		EFI_GUID(0x3cf00587, 0x2329, 0x4c44,  0xb1, 0x84, 0x8f, 0xd9, 0x87, 0x00, 0x42, 0xe0)
+
 typedef struct {
 	efi_guid_t guid;
 	u64 table;
-- 
2.43.0

