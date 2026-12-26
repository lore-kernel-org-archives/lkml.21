Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256155;
	b=uhXRHvUKrlKc1bEAFzr4zH3u9DAX5x6kxcRhBOBtBBl8n+0JSp29GO5mUG6V6mkRim2z
	 mnR2xrdqR/7mB0f8CsJouODGYJ2MQg6BAcOhhQTgr95IuGm/j666PTdSzzSDF4wzlQ7yY
	 kULsd7pul6e85bsTk7L/nxHSC94lh/iIAtuTenYGnPMPKV4gOtctN5NIFaVA2zeZ/D1fS
	 9KhuISaJUD0TS15oGS2jcONIzVXlq00LO7Kw82PcI6ZuN13HPd6Z6DCuylVPxUqA3sRFs
	 /MRGsqkkv+/xH/B5fntZQqOjjcO2rolJgk8j36feqbiEROGYT6XIDvpa6VP0I4UMnkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256155;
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
	b=rxoVY2kS86uCw7YoesryT0EBTZOBKGHfD6dy2phoOXEOdW5Z9+PEdnwE0PLsDvbWGOAx
	 Q+dfyIJskxq9IixKsojVG6bg9GjdGuwjO+u1Hf5V8yfTtol+rFGbtD3SAzy0KuRECKCQ5
	 lc8gzN3eIBItqU+/eQNwky7YtzqN0Y2cCsEZnvBKoYVI9SD6eR+iI2M3P2RINqBx3zRlU
	 H16cV30mQNkp8pU60u1gbfFgzLjfyoC51Uwx9SZTKIEKs+dXASJuxd3+ckJjI2ETt0VrT
	 2bZaNm1XvOZm8ZgkikuiII0ilBe24Hy3ncIvJMeUhmMD8uhFlAHWkGl9cVqCZp0+Bxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uD7rWef2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012058.outbound.protection.outlook.com [52.101.43.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FD0606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uD7rWef2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tK3KelU6qwyQ9yoAMQJ8yhNZL8HmVtJO0PwMeMplgWl1IR4D/IuWYsBH5l+s5sWFiFHEECjfWZaX2qOtOLtCKNduDN1erra7LWbJ9/66Xn0La4lyncmAbTf62AMJ5GJAzvHfFsd/6paHwddpQ7L6YfUKjSs3rzyz8TloSRGRl5qbkYZX3/OiR5+7JVJkrhbwoSulYu5Mt5JTk6Pc8d7oAtuo72GoJZUkVx0ycTeT0gj/FO9HASp1rEk1GGFU+UvD/bX2BYBt/hxk93sR8cjzJklyFzHMS/Rdo7t1dc6U1Sv7kroP3D+Fa8Ba2u+IEk/pVacrxU2zAFNxUH7F+HBWjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7T5dO1NCafsKiGbpiBUeQENBTjJ6lYitYUmPetW8JA=;
 b=XCrdMRQwetdiGgQv6pwHP6i1jpZE1S/KRKPwmm99vSJWFexJ16L1zupqElP+LpcEY8V8SKS33igNkQUinxmOttgTORWFCcZJlFCFAzfgUW8R9uXkBYBqyo2Ci+1vSnjE+6BaMOqw2uQhshGvFVWf6BhUCPiYASQEpc5Lakx1mPpkQQPLU6HSdnPPTjsroDaz2h6CZuGIU/wwBqeOLhYeH+9Ebqq1FjnI7oskjcGLP6y6wkeaV8cWKzvA9lNPFIM7xhO5H9H9sCTZWAJsWLauhtJC6pFuL6GqQysqCa3bJq5ZaH5GdSj8igcAcbgvJpVq6kQvUsUJVYhy9CnKhCfT0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7T5dO1NCafsKiGbpiBUeQENBTjJ6lYitYUmPetW8JA=;
 b=uD7rWef2z1kTkEJxHZrBfKn72tKm9B+OrSyZw+vFXVmKXbKSCfvkiDCqFUpd7D0oMwQATm8+u5Pxu1pbB8SIi/TKhYmgf3MUeHV0QyD1AtFe5C5d9E/qNYFfWP5D/9b9KrluIGALtxp8rmg1ar8V9qiF8wKiUT2G1Hv6kjleRcA=
Received: from BY3PR05CA0015.namprd05.prod.outlook.com (2603:10b6:a03:254::20)
 by MW4PR12MB6852.namprd12.prod.outlook.com (2603:10b6:303:207::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sat, 26 Dec
 2026 03:35:52 +0000
Received: from PH7PEPF0000000C.namprd04.prod.outlook.com
 (2603:10b6:a03:254:cafe::90) by BY3PR05CA0015.outlook.office365.com
 (2603:10b6:a03:254::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Sat, 26
 Dec 2026 03:35:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000C.mail.protection.outlook.com (10.167.243.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:35:52 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:35:51 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 08/11] x86/sev: Register Alternate Injection protocol during OVMF boot
Date: Sat, 26 Dec 2026 03:33:10 +0000
Message-ID: <3bfddab03a0af5eec2dab758caf189851f5555b6.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000C:EE_|MW4PR12MB6852:EE_
X-MS-Office365-Filtering-Correlation-Id: b6e95a16-5c49-4bf1-d795-08df6301574d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|261223233116899003|82310400026|376014|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|6133799003|11063799006|56012099006|5023799004|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	NR2GZDJQlEsvHPfM6IEwEYfbBXNtqNtkc53Iw2kH39GHWvBgadHc7HiXoLMIDkNiYJQqwJKhW/WbV2p0hZzgKe5BORdGq1HneiuNVbKmCafWue3Pyv+TNxPaSqlHTvUrexxZsHJD64RvICiQtdlvvAknBazYpLCW3zgQTscfeu4fAM5OJtnhZ5vZ+wCcDdqU74Itq1dbq5H3xz9pAi63yFHJiJocs9eFEloPERctFdPOpRUOshc+CT8+Ts7OH3az3IjAZhIZJXoiiQOvuLL6lAsEYizhIp/6xSJdguPiYK69KMRtFu3/Qbb/mo0N7TDu4a0FwK5hnVginCBAb2VYROp+gtWrFNjA+cK08b6iftKVeWvjRiYJXro3XzNbnXrQJTWeomnwxFNgjqEHs13nXBICDzqeohnnqO638GQouEF4f/kFdYKInA4r/zqE4Doth1Dsb2YbTZUzYPaThxoBaDojZD3nkCt7JPtWxxV39bmfpvEI98943YZrNRVbo1DknKr9cVPvn71jHSZm2KjBaVnI7EHlorqguarTJvU4RGGKIfHJJ7JD5VB4G6iXs4DDeSvGZKbcL+/k/+IAMp67/uJQoNwnDOBglLZ+peI8Zj8GcZ+0W1anhJsbBofwv47mVt9XBP1bPYjxJ5mrSUbNiuEAF0tx7V+n5mCll/WfeZkPxIKVreR5xldp+kY9klJ7QIIJy23encS+5FPt48dKLg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(261223233116899003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(6133799003)(11063799006)(56012099006)(5023799004)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sCwP2VgD/xTYs+0u44stUV1p1RJ+y0HF7Zq8P42CxGC2aKGCVU1Aox4yLeDNm3PQ3MLLdnT63VPcdNf/pig0WV0SP48rUCnLSmsn7S73mViPs/qkGSbZQ6zoWsupvp6PTgPjCKbcs05t5FGRJ1UdlOOe+0DDSuwIhakLunvJHkGUQ19vji41+LyqKbzkiPOaOVl+MJgtOfLP0MS/niWs1BRgsoJYSNzStVtzMJ2b9C7O4VB2CshpYb29i1UT5mtW+4vwKYI46uuTnY3JtlhZNJHY5i2rC5cx1621zCQxujCCpP3kOz/I3D0+k44PCHKLF3AdIfX3eTBIgZssrGdKWPeiB255QyCXVl+SOJtvNs+iy4rQxHaANF7TCUzbME6X/hH2nG54WhYZTJmnA61VusQayQWyPJ9hG4vhKOWxl8T6h5uCElfz5h/DycyUHvHx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:35:52.0021
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6e95a16-5c49-4bf1-d795-08df6301574d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6852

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

