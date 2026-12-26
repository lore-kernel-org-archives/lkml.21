Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256048;
	b=tdihxlV5oaRT//Nok/PsKYy6urUKvSkhN3U27tTWtw9Uu16skqr9zgYj8/B/yZuOMBGO
	 uglHcmbiNp5XOToOeqyeSkOyJfe7hO4m8PZAZzHxXlB+K5GPiBM3CYlimlH4vyZMBNDaY
	 lIWPpbQa4rixd32jZdRV4ksKcjbNUROjPRFX5Rk3JAZJ50vIzincNkc6JRP4Y5tVBryAy
	 QR+2cqJfcWkpcJcprN6NSgC2ZGgzO0PzBvISgnfoKlW7juuFA2568bI7oWk9w8q4NBorz
	 qW/4Mq82jXdeU/8ak1BBmJadWuymGgdsQCEH9j63JhyMlMhvM+WOk3/M/MITrBxBlCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256048;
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
	bh=ASH6fJGmYqCS3YI8KtWLdhmHnPcJlZi+j9pPpZUjuF0=;
	b=AQjZroQZK79AIEpWVAi/W8AOKn26MQ3w+2Jg+SE+b4u7sQRcQsKAN6rUGOVTrDQC0tYk
	 6pP5ZdZz5eudU33qNnGrHqE4FBPbl1Tu0Zu1eGi9JIo/F7sbG5LK9csTNkvcDimPuexIk
	 Te59/TWw7xQdZuSeyJY1Zx6GpFio/Xze64DhcZg/vf1CdP2D/JSfYb5FJ2EzfkKMdSW7G
	 iMTmRoMOtZL2JRMNsyp1S/8PXbhFWWZK78t9IXWwiFMaiJ0yTjIqHfnKu4HSWKa2fE7cM
	 b820sSqd1OJ4omDlKc3asMSF8kMoj+Y6gzb4WrbXPYRp7hrCYwcdss8ZRXL+6kiEL6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SIPfzYYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3BB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SIPfzYYo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gkBroI/1pWcaFEJByiuRJVnifLAW1t+Jbk3s3UA8w2HJwXO5qHlvUORt0omfBtw6VmbYb+LFyRiv73p80w7mqYr5CATR4+dp7UfhI1QclKqC9l5am18VfUTNFsqYRtMR5qLsW68kHlAxSP84z+x5kFKVUfw6ATIf+H4jgPeMxTRUPoj/kmay82wsXB3pMEgwkCXqKmV6vb4DB3Dd5U3LUaAgCodfN8zEqloKOLWRfdYp9g9ncSw2lDY4yah1IgSQ6y7n/6jZ1tJtnm+Sbl7Day2wkrmsn7/B79Aqd8po6bZ/L8go9UwMPQMN4SqrxlJKNcb74IAX2+KFThtrF9CZzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ASH6fJGmYqCS3YI8KtWLdhmHnPcJlZi+j9pPpZUjuF0=;
 b=DRsHzJDBvhQnbo3vQmEGoZOlDBm7kGhYUapop52d0qWeXuvHLId4RR2eyJzO9vhjxI31Yq2tGumP/yI8aO2VuJBL+j8rkHPc3INMQ13J8DI0xFhnK3di8hRmpUZT3QS/GxAdsRJAaY4MWDYsZaVA3m/W6p6CjbvgiIkb4o/T7Uc6N1KLWYg0oMvqWkgPxXJ/f6i71UbXHfknYASHfO/nXAvFlQJ/fHhxN2N+a/+QCblNa2K2fgnMoQw9uIszkP/+K6tUJly6DLDOz6QgfiMQt8TEuACQg12j+W3JkXCaChsYT1uNPnfWID1BKAzXe0KTe0B/Mm26BjCO2SIm6W2f1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ASH6fJGmYqCS3YI8KtWLdhmHnPcJlZi+j9pPpZUjuF0=;
 b=SIPfzYYolFFv5OaXNCJ4bmSg0bXzc0jSWtuxW0PCFEzpK2SfEp36USANbN6O9ljj0Az/sBTgc1uNvxIaxBdy4tn4khOWeD/4/cbLD1Uab3aF2w/T0Zo5xYMnKokFb1ek2eCrHjrd1LEvGV3dpII8o4U891wTPHd1gpAV3hpvxt4=
Received: from SJ0PR13CA0006.namprd13.prod.outlook.com (2603:10b6:a03:2c0::11)
 by CH3PR12MB9251.namprd12.prod.outlook.com (2603:10b6:610:1bd::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sat, 26 Dec
 2026 03:34:04 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::81) by SJ0PR13CA0006.outlook.office365.com
 (2603:10b6:a03:2c0::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.6 via Frontend Transport; Sat, 26
 Dec 2026 03:34:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:34:03 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:34:03 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 04/11] x86/sev: Add a config option for Alternate Injection
Date: Sat, 26 Dec 2026 03:33:06 +0000
Message-ID: <32780e4b7328f65abcd22b81cf53729098c0bb50.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|CH3PR12MB9251:EE_
X-MS-Office365-Filtering-Correlation-Id: 926682d7-5911-414e-ec94-08df630116dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|261223233116899003|18002099003|22082099003|261026140227099003|261026121527099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mqU3LldQ/B9fEvADJ6AyQGeho2zJmqo4K6rdv2Zj+SjFRj5LsTbaktI8WSb/JajbWaK+QAGuJNgQWK5tzvvR7Y+WqmN67jdW6JvQuynx965yR0aCD7wCkKhOH31aAkADIAZ9IP9GrziwohqaP9DbpUnnd2zUp6+xiiP1DX3cKH6bymMVWzOH1CB3VTOnzI7jhLiajmmiC6PDQdAMSAvE/73BAM5ZRMbV7KW+g2KonmOjfV0D/o18qv7+fhMK3sW7j8DqwMfsJfx7bvr0ulxARz5YQ2BktycR7JYgufMJygMn/MwcnnANStaoRxgQl8V5uySL3JggI8Ykt2juYDKYNJ8Dc6IbCxMpLBXlozGjbaZIab6cBz2mz8ego7DIoK8TKrbpxGGS/DIv4k7jRIAMA3javlGExD1DiZRZFYBeGUyGADaE5IOB2tFyYpe+iM+g+3dG8wOsGVnVUruw4+BFJT7llsAxklwvteHRm07Nl5hisQaAoksGMacBs6NfSwCsyXe2U6GiZe1F6F5jOd4PGe2kzYCqmg4+HX5A+OnN62JOXItbK6acavc33jE7XSx0dAootOieKZvpQHA+g87GkWC1ANj+MnKw/MbUv5Q1jYVKW92Y3bBllHod/TvQP7OCfI66uZvcOZLSvL8WoLQgVyxNDlOwV57ZXDE4yF/dHOn/Ck7OSm8rQ74WQ8wIyNyUSKbQoAnkOdF8EcK57GE6yg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(261223233116899003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0Rk0jILKrFi+H793JoJdA6+rfmNYbo9uMkPvLxLbghHdolgmq44Ja0kKVgqfj85BowdOmefkz4dWkt9yDBT2d2dDLa72HpjWQW5nCWtVrlewCNaQleoPgky2KRkXq2yw06PQALgxDpVOjvu5tKpNEOeizHFwtQh5yZkpBSdVyRTbkAEXOeEBhPRQHYopBPeELiZNf40UJwNqKI3qHAX/7eIh0RGwtUOiy7bp/7L9uXKhTYibXOJkeQzg4GGXG2iq5fukVg1D87Wc8MXu1imMCpky6vi7REpCKOywdouDEJR6B3RaTPNQa68zltGnGNp5y7rKQcBFjljJ/1YsjA2xHkLkJpLNBc8IfkV5egDOSg3ZG0GwU1DDIagAHSMgYJomfSl5pIbHHmUQa09jmVHq3K5I+GduG2HPk2+AgGOv62JNhN97GU2LRTxwuBOe1ma0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:34:03.8278
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 926682d7-5911-414e-ec94-08df630116dc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9251

Alternate Injection is a method to protect a SNP guest from malicious
injection attacks by allowing the guest to control the injection.

When this feature is enabled, interrupts are injected with the help of
an agent called a Secure VM Service Module (SVSM) which executes in the
security realm of the guest and uses Restricted Injection as the sole
method to receive interrupts from the hypervisor.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/Kconfig                       | 14 ++++++++++++++
 arch/x86/boot/compressed/sev.c         |  2 +-
 arch/x86/coco/core.c                   |  3 +++
 arch/x86/coco/sev/core.c               |  2 +-
 arch/x86/include/asm/msr-index.h       |  4 ++--
 include/linux/cc_platform.h            |  8 ++++++++
 tools/arch/x86/include/asm/msr-index.h |  4 ++--
 7 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index ff90a8fef0f2..50da07983f56 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -494,6 +494,20 @@ config AMD_SECURE_AVIC
 
 	  If you don't know what to do here, say N.
 
+config AMD_ALTERNATE_INJ
+	bool "Support Alternate Injection"
+	depends on X86_X2APIC && AMD_MEM_ENCRYPT
+	help
+	  Enable AMD Alternate Injection support for SNP guests.
+
+	  The Alternate Injection feature of SEV-SNP enhances the security of
+	  a confidential VM by preventing the untrusted host from presenting
+	  unexpected interrupts or exceptions, while still preserving the
+	  standard interrupt dispatch semantics inherent to the x86
+	  architecture.
+
+	  If you don't know what to do here, say N.
+
 config X86_POSTED_MSI
 	bool "Enable MSI and MSI-x delivery by posted interrupts"
 	depends on X86_64 && IRQ_REMAP
diff --git a/arch/x86/boot/compressed/sev.c b/arch/x86/boot/compressed/sev.c
index 4e0fa5a5f70b..211df8182830 100644
--- a/arch/x86/boot/compressed/sev.c
+++ b/arch/x86/boot/compressed/sev.c
@@ -179,7 +179,7 @@ bool sev_es_check_ghcb_fault(unsigned long address)
 #define SNP_FEATURES_IMPL_REQ	(MSR_AMD64_SNP_VTOM |			\
 				 MSR_AMD64_SNP_REFLECT_VC |		\
 				 MSR_AMD64_SNP_RESTRICTED_INJ |		\
-				 MSR_AMD64_SNP_ALT_INJ |		\
+				 MSR_AMD64_SNP_ALTERNATE_INJ |		\
 				 MSR_AMD64_SNP_DEBUG_SWAP |		\
 				 MSR_AMD64_SNP_VMPL_SSS |		\
 				 MSR_AMD64_SNP_SECURE_TSC |		\
diff --git a/arch/x86/coco/core.c b/arch/x86/coco/core.c
index 989ca9f72ba3..aabda3ddc0e2 100644
--- a/arch/x86/coco/core.c
+++ b/arch/x86/coco/core.c
@@ -107,6 +107,9 @@ static bool noinstr amd_cc_platform_has(enum cc_attr attr)
 	case CC_ATTR_SNP_SECURE_AVIC:
 		return sev_status & MSR_AMD64_SNP_SECURE_AVIC;
 
+	case CC_ATTR_SNP_ALTERNATE_INJECTION:
+		return sev_status & MSR_AMD64_SNP_ALTERNATE_INJ;
+
 	default:
 		return false;
 	}
diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index 98627fc45c9c..a954d7be9589 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -78,7 +78,7 @@ static const char * const sev_status_feat_names[] = {
 	[MSR_AMD64_SNP_VTOM_BIT]		= "vTom",
 	[MSR_AMD64_SNP_REFLECT_VC_BIT]		= "ReflectVC",
 	[MSR_AMD64_SNP_RESTRICTED_INJ_BIT]	= "RI",
-	[MSR_AMD64_SNP_ALT_INJ_BIT]		= "AI",
+	[MSR_AMD64_SNP_ALTERNATE_INJ_BIT]	= "AI",
 	[MSR_AMD64_SNP_DEBUG_SWAP_BIT]		= "DebugSwap",
 	[MSR_AMD64_SNP_PREVENT_HOST_IBS_BIT]	= "NoHostIBS",
 	[MSR_AMD64_SNP_BTB_ISOLATION_BIT]	= "BTBIsol",
diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
index 82182af9140f..636594d4c9b7 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -730,8 +730,8 @@
 #define MSR_AMD64_SNP_REFLECT_VC	BIT_ULL(MSR_AMD64_SNP_REFLECT_VC_BIT)
 #define MSR_AMD64_SNP_RESTRICTED_INJ_BIT 5
 #define MSR_AMD64_SNP_RESTRICTED_INJ	BIT_ULL(MSR_AMD64_SNP_RESTRICTED_INJ_BIT)
-#define MSR_AMD64_SNP_ALT_INJ_BIT	6
-#define MSR_AMD64_SNP_ALT_INJ		BIT_ULL(MSR_AMD64_SNP_ALT_INJ_BIT)
+#define MSR_AMD64_SNP_ALTERNATE_INJ_BIT	6
+#define MSR_AMD64_SNP_ALTERNATE_INJ	BIT_ULL(MSR_AMD64_SNP_ALTERNATE_INJ_BIT)
 #define MSR_AMD64_SNP_DEBUG_SWAP_BIT	7
 #define MSR_AMD64_SNP_DEBUG_SWAP	BIT_ULL(MSR_AMD64_SNP_DEBUG_SWAP_BIT)
 #define MSR_AMD64_SNP_PREVENT_HOST_IBS_BIT 8
diff --git a/include/linux/cc_platform.h b/include/linux/cc_platform.h
index 559353ad64ac..80d9f1de2ae8 100644
--- a/include/linux/cc_platform.h
+++ b/include/linux/cc_platform.h
@@ -104,6 +104,14 @@ enum cc_attr {
 	 * to run SEV-SNP guests with full Secure AVIC capabilities.
 	 */
 	CC_ATTR_SNP_SECURE_AVIC,
+
+	/**
+	 * @CC_ATTR_SNP_ALTERNATE_INJECTION: AMD Alternate Injection enabled.
+	 *
+	 * A Secure VM Service Module (SVSM) has started the guest with
+	 * Alternate Injection enabled.
+	 */
+	CC_ATTR_SNP_ALTERNATE_INJECTION,
 };
 
 #ifdef CONFIG_ARCH_HAS_CC_PLATFORM
diff --git a/tools/arch/x86/include/asm/msr-index.h b/tools/arch/x86/include/asm/msr-index.h
index 1c7b5d29556e..86926fb73d61 100644
--- a/tools/arch/x86/include/asm/msr-index.h
+++ b/tools/arch/x86/include/asm/msr-index.h
@@ -730,8 +730,8 @@
 #define MSR_AMD64_SNP_REFLECT_VC	BIT_ULL(MSR_AMD64_SNP_REFLECT_VC_BIT)
 #define MSR_AMD64_SNP_RESTRICTED_INJ_BIT 5
 #define MSR_AMD64_SNP_RESTRICTED_INJ	BIT_ULL(MSR_AMD64_SNP_RESTRICTED_INJ_BIT)
-#define MSR_AMD64_SNP_ALT_INJ_BIT	6
-#define MSR_AMD64_SNP_ALT_INJ		BIT_ULL(MSR_AMD64_SNP_ALT_INJ_BIT)
+#define MSR_AMD64_SNP_ALTERNATE_INJ_BIT	6
+#define MSR_AMD64_SNP_ALTERNATE_INJ	BIT_ULL(MSR_AMD64_SNP_ALTERNATE_INJ_BIT)
 #define MSR_AMD64_SNP_DEBUG_SWAP_BIT	7
 #define MSR_AMD64_SNP_DEBUG_SWAP	BIT_ULL(MSR_AMD64_SNP_DEBUG_SWAP_BIT)
 #define MSR_AMD64_SNP_PREVENT_HOST_IBS_BIT 8
-- 
2.43.0

