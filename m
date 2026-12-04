Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401793;
	b=BwQL07q2/vfnv7NdE7UcgANbbAtNGUja2oQXR24tIt9zpo0lXwrDyHCIub+7K52scXq+
	 wMLGMQfYf4OYtXCFJH79x+FJyZN3UbRE5dGpTLZNnzlfa+QW6YEu8g+bPeE9GwkdQtD6t
	 Vfta2VlXIHMnVpKEEXoR0TGDzTY9zjsFYnaHXEfzAN/Y7Tt5JZo4cPva1MmJv6Fyn+SJb
	 YsplIBF7xuIhhOkvC4q5jJsuGcQtJZoAqtQjYLDWeXCUiXYGXn8ON/VHMKa8Y9QJeO2aK
	 3xv3Ar8DGlUuN4MTPPcC/Ju0GEuO62J5HpIG79ZUR+PK3T5d5qSeEpaRmdV4sAPI8Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401793;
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
	bh=lffUtY6eLgc2Ei4DGbvs7/e4JcQ9Xpd+vzRYMy2SuoE=;
	b=3rzUukX0VtSTXQv6RovNjyp/yXuSBLhIfk6cfQf7ysjmp55+OSXdITBk4CM8GxBAC0S0
	 pppVgUUm4n8EqL67oSguMTelSC2zENOzA2S+K5AFyCjblU/K6gkRu+FKAgCjhXUqyCoq+
	 U4FF2Gqbzx3URcfqDb+0Y9RpU9cM9APbrcxgf/ma1cmGCwj1/cv8PDIIkJmIIkq8fyRqz
	 lZCxErfNMAEjDhF/rnbR9Gys2b3TGhVKxRzkKdRD7pooqAHoe3g/M9EpJV7DF/qEFCD/M
	 CpvBx5E4IvJ7G5l81LdjKQhPQE9fdBtryvSMaZrOQI7oN3Ic3woe1L72gHjKBEgHICQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WA9bhgWU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.67
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012067.outbound.protection.outlook.com [52.101.43.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF959606A33C;
	Fri,  4 Dec 2026 16:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF959606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WA9bhgWU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W19XPqETIuky2WMZeyjPJjTH4rayw9ze+Mrf1pHs6hou4G4wNmoFCGn27PbPSRFu0AOBCNz0Fn03zH0rVzJij0LL1AhD0lMorSx6ZuJkiDb0XwtTZi+R86oRUNXWv4syo55Va4LNn5uavR7AYyL2ajNRLBUfCTNJuWp1Vlxh1fmQ61LY2/WzpBtPQnUSmwQbXiVeFO+mOSr49XSxQqDrAI0LGUWMhHRi13D5wZWzvIIHYsMLz0VJBsEPYkMvFs5W3Ws8pUCvz6Rbqt6/FnBjNTMcSVgiBCs2eSwDqWHweqCWh5SQhw8RfOeU6rEKLKPTLZMXQtxO7kQJDNoFyI/7HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lffUtY6eLgc2Ei4DGbvs7/e4JcQ9Xpd+vzRYMy2SuoE=;
 b=lwZoITSB7TAn3mUzz0NnLSt850N1EZU6vjdDs/knPIG/FFBgAT7CTnSLJr3I6zhN58IbKR+V3JkikYDns6WKJtB36zyyvTebAwMjM99wj3Arz3dgNhP1ILZeCFjqIDxBKCJQoHSQHQrPIaKCrPM7QQS29/eqMWIG9mJ9bQ1bk11YW3JW0FwvbxA3s2v2fW0KhehPe1czc++DhuP4ZYEGlY/atZqyJx5iLLQXgmI7qe6XkcUyiUFZHKQLadvmR9IYFAVZgrKj6t/4NUq2YRv/4L0aOc14Xn90L//qWM1OT4io6RFBT7/e+Q1AYK5cvfjedusYlhLuNcYKhZjARFH3UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lffUtY6eLgc2Ei4DGbvs7/e4JcQ9Xpd+vzRYMy2SuoE=;
 b=WA9bhgWUqxehpUmKOH1hGM2/Lpk07nW5+pCR9gppZN3DL6DmTCR+qTC0v56DEI30OvalerrRElqrW9LtYyN3EPapo409Gj9JvgWG6Fp6hNqIIxD5oBUO51FnwhhsnrY5zG5Y4CA0Hms/jGItsJcZ1Y09BF6tM3cRYmZJOm31MjM=
Received: from CH2PR20CA0006.namprd20.prod.outlook.com (2603:10b6:610:58::16)
 by LV0PR12MB999068.namprd12.prod.outlook.com (2603:10b6:408:32d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:29:49 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::a1) by CH2PR20CA0006.outlook.office365.com
 (2603:10b6:610:58::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:29:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:29:49 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:29:46 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <tony.luck@intel.com>, <x86@kernel.org>,
	Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH 4/4] x86/MCE/AMD: Add new SSBDCI McaType
Date: Fri, 4 Dec 2026 10:29:33 -0600
Message-ID: <20261204162933.372518-5-yazen.ghannam@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|LV0PR12MB999068:EE_
X-MS-Office365-Filtering-Correlation-Id: 262ba028-9393-4e7b-d793-08df5223d140
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	0QqUwppBfLgjCa4ttP4c2ApfZRCUpTVmas+7kZpOhdcSfwBQruTU0FZk7RrdRitTwuXEcVKrEuUTEi/HbmgFQ6m8g03rkCFmNtvwjVszvWj1bcN7iLlaMxX0/hxpUrzkzpWoHyv6S2L7ScSEtDMoiMZMYUC29yXDJURl1xE15PrGwo6yb+SL2j3IaSiU98p/4k5tsb8ZXipMpX9xpVHHsg2pCAh6ZKnM76cXlkQQT+fF88z0/9sN0SgthMpyLac2ATAyw0aykcPPV8iYUuuZ/QPNV4cwXYI8uEq97xxsiFbDkcfAeURCc+5gylAcNbVdwg9LI0qAg/rkaYQdYxYu3ysJInmdc3WXRP097g2hezwjiWZXEPQWw1Tjww/w6rFSkqgSq1/McfBCk864rTOAd6+malUqdg4WWEyqs+Qztux3RvQuTA98kkw5Xn2+MvakeO1UctoK+554v8j9yYVG4es6a4iCVPvgTf+09VaIf0w8CupgwZKiuoUY2dYEUmM9eD9j8nNe+SKE7qzfkfpCV5/77CmuIGBl3zz8/Ffw/PecLUTj4OiRX8CxRQsk8Mwau4nQEJl8egx2YJAiiyjhUrmqR3SF/Nv+MNVG+7CfY6sjQO6mYgRv4M9k63eM6PmLgHFUeqi/zYI1Hr+FcEWt4KljDsf4aKlFuy31Q0y7HDFBntFhmGAOIwMBbZSsLiM2Ba2hhAvcdkULyq2SglWZHA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MnaJtiF5G+9/GXdi8jcE88xGwEMF7EdY+9VwEhBsggcRwaFQ/lG2iYjiWUmaKQ8dZoWgW8VXwcy+qh/7fSU7+txjYj0OrjHa6LKVKFr+eiNtGMy2/NI0noDoUQw7sTJu36TDs+GSZCyZCQl/KKXjV1lDsG8loFgSINGfSrNRqgPT2zLVzygiycBXk6+9mtCaLtP1LEDIIOTd5nrJigMsb/GTi5KdFVe4bPqmSBxh2VOmWGWsu5u2IAxOehxosh4YkHxHl1h09UNqIxkgbP8Q+7VQooQ2iKLmixTOAHPEKFNjY6xKkx6mw634DBbZvWJOzG2UleZuFB9fm5PWrlh7jCWNE1f5MN4wqtC4y0J7kLnVv0s7HEFZltYp9qL1fDEJJcjsn7wq+g+nipm1eK/Tt3ktUkCs5wPxItdllVObOVIBEDfVk1+VvhG7z9eOf9RX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:49.7374
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 262ba028-9393-4e7b-d793-08df5223d140
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999068

Add the (HWID, MCATYPE) tuple for a new version of the SSBDCI bank type.
Reuse the same name, since it is logically the same to the user.

Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 arch/x86/kernel/cpu/mce/amd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/mce/amd.c b/arch/x86/kernel/cpu/mce/amd.c
index 1cc20b855b7e..76d2bbd2ffd7 100644
--- a/arch/x86/kernel/cpu/mce/amd.c
+++ b/arch/x86/kernel/cpu/mce/amd.c
@@ -209,6 +209,7 @@ static const struct smca_hwid smca_hwid_mcatypes[] = {
 	{ SMCA_SMU,	 HWID_MCATYPE(0x01, 0x0)	},
 	{ SMCA_SMU_V2,	 HWID_MCATYPE(0x01, 0x1)	},
 	{ SMCA_SSBDCI,	 HWID_MCATYPE(0x5C, 0x0)	},
+	{ SMCA_SSBDCI,	 HWID_MCATYPE(0x5C, 0x1)	},
 	{ SMCA_UMC,	 HWID_MCATYPE(0x96, 0x0)	},
 	{ SMCA_UMC_V2,	 HWID_MCATYPE(0x96, 0x1)	},
 	{ SMCA_USB,	 HWID_MCATYPE(0xAA, 0x0)	},
-- 
2.55.0

