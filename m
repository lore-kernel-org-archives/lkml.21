Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401797;
	b=LpnksSk/Adu1VEnupNppHEkfDzTdX44kcYQ22PXR3fmftkKgBIgY4xJ4W/frbYjVPglS
	 W/ImW9IOyD4ASkGy1bQ30ow+fhhdQbfT+hs5bMDpYp5FFXS9KNhMtElS0/fLsoevtBwCQ
	 57Le/3YFvwB/Wf2w23gc/EIty0OUsNPl8iXuu35scuc9mxp4xOcKqN4Ko8YNycFuR5YOG
	 PA8iHmX5vYNl3Vz4KV8R9vS1d21LfAu0W5eP0j3asCMm7bZruGgkKSK1yuZz66ys91zIn
	 H3Ox2cwbqtcKVpTUWLmL+mCRlzfDbeJekn6UUsj+cRnSTmAuNy66o5/501WoTTWgilw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401797;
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
	bh=kbsaTj+J+SMJXEBc9s9b3cdR4dOPZoz0mUJG205bC08=;
	b=0arJiv5azXOSvPbpLg0RyEQAjxtkkv5ZAa/7BeIJuuZh8AoITKpfqOJeyUdGFDdQVi3i
	 fCkP/nS+BC6480rdk12zArliIMRmcinkqqLBVv9CCl9z12viD2vlnEscfTItpb+Kr5GkU
	 hYoFkMer9u9WXrHF+kuEfFumTsYoATKNAWlfNVoimcExX8N/tdhg2FgG/w0riOKypyN6I
	 DdEC4K7x7XXZFdE2G/DDq1UgJsxo6pNM4kZS3J/p37ZUL6xmy+odH+ThBaNoDeb6KIfHb
	 zPmE3yx9DXK45krjhbx0ArG9412fx32XSacEMli3OgrSQDe6BbpjhRjcgm2kS7efY/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CDq2zh0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF060A2617;
	Fri,  4 Dec 2026 16:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF060A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CDq2zh0d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b/sH9joo08oD7hnbMjnQk2800yEPBKApBgfYOo9HRYTGKJGLhTYX+4K87r30M61aAxff6Z0OBu3C7EHywqfQEBL4FpGVjodEiVDrxtw+Vu/hwAvgvLnvhUSjbgnrQadMnFJq7at3QVX1TrrgQPmh4MsZ93E07HExP0IVlsFwbc5B66KqjC+BHXIcN/5b3epKgicPBTBkcnWZ7ofInKZeERH44nQnwxoKrbMSdLAdqFhlASNRo1b9RSgX19iwpd0br28/MmQkPW8aqGahWqtn9G93/Mn2FiaBFPyANmdFIj1hS56yuNG8p6lUT4H5dQm9XyK69l53efT+XZTJRhCFOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kbsaTj+J+SMJXEBc9s9b3cdR4dOPZoz0mUJG205bC08=;
 b=iqX3Btbm1o+MfaLz8YtW4jYbyUHTauPoR3V5gjP0x1Wd4FW37f+kLaWf3mSjOSHL3SOP7j4eKOt9UY5x6aCwYSEp/RNIKGHn6chZASzYHHbQHnZERt2b8uwdZJQnbQK02h26tMUWdWicgRPYdMcgF8tIiNfJ45qCwGvt+sK+8sCtqEQGI5X20tc4/Jq6VqQ16NVNWzQgtp6QhPh5s/SKY6p+An+UkJ8aksZTS+RqwGGIG1sDK1NR4jSmoYuk/b8irpME4miFcv2WZmcJZwSkVCrc9pbH+daidPvdhAJwpLWvbJNZ+3jya8naLX9sT07PMWYbB4P+fOeWxzbtmSRhZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kbsaTj+J+SMJXEBc9s9b3cdR4dOPZoz0mUJG205bC08=;
 b=CDq2zh0dgQN32S4MCs+Pyp+LNnjQqrPzuZ8JCID6dUnS1QyIepcth4Jh/0cCaV89TULD/lAdBaqbvPSwvxrpLfKjliaTaz1Tn3hTcY/4n+IS9Z6Y68OuqPyScu69/oPM2mcSUR/aWSMzh99OrQfB+hm8dozUyhYQbdHI2oweke0=
Received: from CH2PR20CA0004.namprd20.prod.outlook.com (2603:10b6:610:58::14)
 by BY5PR12MB4147.namprd12.prod.outlook.com (2603:10b6:a03:205::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:29:47 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::77) by CH2PR20CA0004.outlook.office365.com
 (2603:10b6:610:58::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:29:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:29:46 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:29:45 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <tony.luck@intel.com>, <x86@kernel.org>,
	Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH 2/4] EDAC/amd64: Detect LPDDR5 memory
Date: Fri, 4 Dec 2026 10:29:31 -0600
Message-ID: <20261204162933.372518-3-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204162933.372518-1-yazen.ghannam@amd.com>
References: <20261204162933.372518-1-yazen.ghannam@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|BY5PR12MB4147:EE_
X-MS-Office365-Filtering-Correlation-Id: 48958c0c-664c-4193-0ac8-08df5223cf2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	HE/OXTpDn06bA+9PGo182RfvHBu5cOQRsBIyaKLLHl22tQuhK3Vj8ih8XNsthUfywi5oC3VWSuBtj2pFtFi24HZAn8x1I02DSmV08mxiKnDDUFFLBLEsgFriTK3BOuIMD6/OlcijVNEOK1E+ZFtg5kG2iovsGDWmhbnCcSzLK/LGOZOHnc03QLlGJej8CMbLVONkvEDRQX9xQWeDLzzmw3QheWW0t/2BYjZsTzO2lujC23+jMU0VCYirK4YZxptViWRaiYKJrZ0RHiJd1w2eQiv1tlyyt5/0mMyKiIWpYzb0rQb99OoI5Kw/IKgIrUd3V9LiuVgOwFGBcJ+uw45xFCw3Itt/ZtJsCj4yBR580WVgZK1l+eqfDbUSw5sEhBs/K6nZ2raV7gXtay+Oeteo6hWb8HXtD+aONH7+76vA6oEOiGRmUNbsWZ4DRAr4vPDFQJ6tURQbAeZuN9vSiIi8xSm/EOw8mmIAzCoQ6O5qPILYPCtdTBapQK7RWEpKYXT1yllLLujZ4U5K9hOsJr2uF1FE6Bn2bG1hGaT0v15nZNBqFsYErWhxZcmGe1++cA9PezLx84kfxgviv1kKezAPNErjbKtH540dyIZxzze2UaU/5qQ5bn4zMN/EBanBMlBKhUtqTmb8f0WFF9Igbbf0IRXcw3a2YEe2KynZyGAGTmrGzpbp2H2VXL29Fe5UzHO7
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vHhr+vXgpsa3D3stgZoxU1jp21yE6EAg1PhYcGfQAgsN0YlKmi7KR2vjlCMdYma84KqxeaTxhN/fdBdAoKEHOaqGkqUOFIRhx7+PaBMWHcz3aNNCIrlwlsobudgZykuy089GC6RYaUr2ZzD3O77agnf1WfNXk7P7Cv2adbfj7d1aMzEZpCXoVngGWN1uv2U/bqzqSAcWs7bHt6Z3sNIGDQgFlKeusZzhyUF8J59ZGUKCKRySvirnqdG2B6uIBSVhJVcKgPjF3pc4jBmCbXf7BvPPtJwfCV7Hj8iLmILHT6DNrTyRulCrkwcELsCEfEtXLvhOyabeOXei/VBz375t8Zz+5AuwCTYWZFhYowi3CguYuaBusg/FNSnIh2RC/QQWTSXOGcuOyLQDtwbgtkmVtL35VY0W561MgDDZzUoBFRIwfe6a4yBtVsbMxxcOsRdo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:46.2652
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 48958c0c-664c-4193-0ac8-08df5223cf2f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4147

Systems using LPDDR5 memory are reported as having DDR4.

Rework the memory type decoding to recognize LPDDR5.

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/edac/amd64_edac.c | 14 ++++++++------
 drivers/edac/amd64_edac.h |  5 +++++
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index a8e76a79833b..2c11ca2d0696 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -1550,7 +1550,7 @@ static void dct_read_base_mask(struct amd64_pvt *pvt)
 static void umc_determine_memory_type(struct amd64_pvt *pvt)
 {
 	struct amd64_umc *umc;
-	u32 i;
+	u32 ddr_type, i;
 
 	for_each_umc(i) {
 		umc = &pvt->umc[i];
@@ -1560,11 +1560,13 @@ static void umc_determine_memory_type(struct amd64_pvt *pvt)
 			continue;
 		}
 
-		/*
-		 * Check if the system supports the "DDR Type" field in UMC Config
-		 * and has DDR5 DIMMs in use.
-		 */
-		if (pvt->flags.zn_regs_v2 && ((umc->umc_cfg & GENMASK(2, 0)) == 0x1)) {
+		/* Older systems encode DdrType differently. */
+		ddr_type = pvt->flags.zn_regs_v2 ?
+			   FIELD_GET(UMC_CFG_DDR_TYPE, umc->umc_cfg) : 0;
+
+		if (ddr_type == UMC_CFG_DDR_TYPE_LPDDR5) {
+			umc->dram_type = MEM_LPDDR5;
+		} else if (ddr_type == UMC_CFG_DDR_TYPE_DDR5) {
 			if (umc->dimm_cfg & BIT(5))
 				umc->dram_type = MEM_LRDDR5;
 			else if (umc->dimm_cfg & BIT(4))
diff --git a/drivers/edac/amd64_edac.h b/drivers/edac/amd64_edac.h
index 2c6b0429916e..f0be0fced65b 100644
--- a/drivers/edac/amd64_edac.h
+++ b/drivers/edac/amd64_edac.h
@@ -270,6 +270,11 @@
 
 #define UMC_SDP_INIT			BIT(31)
 
+/* UMC::UmcConfig[DdrType] */
+#define UMC_CFG_DDR_TYPE		GENMASK(2, 0)
+#define UMC_CFG_DDR_TYPE_DDR5		0x1
+#define UMC_CFG_DDR_TYPE_LPDDR5		0x6
+
 /* Error injection control structure */
 struct error_injection {
 	u32	 section;
-- 
2.55.0

