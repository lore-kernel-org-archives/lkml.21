Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534148;
	b=1DFTImUnvzCu/H8MElQWPUN6NUcDHbnohVUPSBWS149A5hZiTzEua6aHU0NzTw5FcUib
	 JvuGeRmJDBwDk8dMIm0fuK5vUVwlo4mMXmuG4jZbMSKrQ4HDVXM1TA6pRzF5jC3rcvxU3
	 T+userS8YAasEnT6qIya+4ZSQwR5LS2ZjX4QTosiHgUnRJhyX+FRMdHUZ1OC8WXgpndyr
	 JC5fXGQ6j3LYORGzHDVPbmFrAXYO731M7IGCEgaK7IVlAp8wBkkhK5DYXnTtsusnpDMA8
	 uEMw6A726HhiphYbjr7+9lw76eyvft9Y42EaNREABHH09qc2SaN+vMkiWJGomgmrwjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534148;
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
	bh=POkXr8B/ilmqJmWbOdrFsL2gRI8YjuDzRHktgGuIYjI=;
	b=RJEH0+3D2fQi0/YCTOjuIKRFLSZkCADEwN7Gt3571NQMmJsVHHUiK4yKktWzzPbQ46hW
	 Woz3GPFPwl4Fz9JSS0c7mpc2swICxTuXjE/1xQZ32qKg/dJWEsg789MJx8w16RrjftPnT
	 q7AJyJHGVZNX0O7X3Yv+vADHadCrIjb3AO5gQaSif90Qx2KsLFupPzHAvmjiMTmoUuNFm
	 /wfFEhYOokR30QwK/myu2v4PGeItytm/D6AGrI5AxByyeCZUx8lfSCqWBwVVhqB2PHuOC
	 ipXLTXlTfUMW+fFUGsolWP5EOW4/Vg1vth0GkkbC4dRU/pzny6P2tcBcsGZyhi/a2DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o0b1+aZT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.54
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012054.outbound.protection.outlook.com [40.107.200.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B29606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B29606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o0b1+aZT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cANIxcAHRaiLMQIEUAErz2pkwxYI5NOCGd9HGWaf80JjdMDbnPa08esBkqrPHjGaX3E+N7N7NzCeEQ5yi2R3PLVmdazf0ZdmSPk+3U5t+3eSmlh9H6ZuqKeBqlgmk6WJL6J0BWvkqJ4vCHoZ3pTABWCNqM5eQ5XwfYje94Ylu3H4XcUCwQqGURUNvjbvy3/M90lW7mzdYn9eolqgr0LcduWR1SmJ+d7N3pC7PJ8oGLSNzA8yhBVCgB2yDyrZg5opjVO7e5PNi5i0bNpakrov0JODtjEfMZehxC+HVgPmSNl/5G20b76JjE2mKnNlGecfIngRIrtc/ZjYtcFOadkZ9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=POkXr8B/ilmqJmWbOdrFsL2gRI8YjuDzRHktgGuIYjI=;
 b=GNY0rL5dQ2SfLjnND+i/dA5FqVYUWAXQ7otn7JF+0TsqONb8xMTebMh24qvqi47UJbFSofyJYHdT5cLBoVbVLGtE4KTjfwww+fqHd675DqjXiwWUWLOEMUp3NDKW0ooVLnfY6Fry5WK6+LZE6gN1q0x+Ch21AMMecO3HpjriTsCA/JrMG3DQczb8+/z5UH8B8kZk0hv0cqdD+FD6BLJxKlBiHmSiG2snOUoXkhUt9BSlVZV/nxMj5bzwgXPPpKe2/ljnR57ePqZKSYK4Gn3LvqVPHWDtHq/FKwoLfzn+Gtgsmfm2nTa0j7BwACK5IZd+CLKJx4A+Mu561KfMAGO4MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=POkXr8B/ilmqJmWbOdrFsL2gRI8YjuDzRHktgGuIYjI=;
 b=o0b1+aZTtKpbDhDQfDAK9To+GCLr4JuHnmUdjlG5J3sQ/TLjX9+Uj+FSQUzlnw4ykgIxwkqS8twVdIy3Xxb+QcTI/Ycb4F1BQmafCDE4olNflBU4EUHpSqDtN6Kd+3xFi/Vn/03rFQ7pJcSNVJDUDAhq7kFVNaydXqdGJmV+WA4=
Received: from CH0PR03CA0436.namprd03.prod.outlook.com (2603:10b6:610:10e::33)
 by DS3PR12MB999241.namprd12.prod.outlook.com (2603:10b6:8:38e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 05:15:44 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:10e:cafe::1a) by CH0PR03CA0436.outlook.office365.com
 (2603:10b6:610:10e::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 05:15:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:15:44 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:15:43 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 10/10] x86/sev: Indicate that Alternate Injection is supported in the guest
Date: Sun, 6 Dec 2026 05:13:12 +0000
Message-ID: <257506992872fb287363db338f5d3b237f3235d8.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|DS3PR12MB999241:EE_
X-MS-Office365-Filtering-Correlation-Id: fc36435c-c8d1-4e85-a5ad-08df5357fad0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7tZZIVzm9wluS1mopnPkNYV6fPO4ZSxlelMze2q2D8IBwAQ1htWz693bUGR/9KNEwZ4R7KuIjlzPRaUMKQU7p0iGIZvVJaQqPKq2YvmF6IuLK/HVKHVeScNIx4F3WpM7u2AYimq5X4IE99NvhHl89r1e/7wCSiozG9PAfDKMMe7u+vnY6sF6ZZ9QgwRnjUVIAKvrQEirI/5E6o45YpTgV/N5jLa60jXDmlqaCK0nbICjoEdqlmNijxigezD7HeDtFYJEc8mo3wAF5hYXE8S2spYzfXLjESzcScB/DEZEXF/DKraZyrRTHsBs1deaVIc1xWXNnQr8cX2zQpVaGonmqKxiNctJBxts2tUaQpo7JLOySjn8mm2EukCaVMj/EIZJvvrpC/l31trRhvvzprwMCmlSVXhhzAHyZowIrXAm4CPYi1jPGync6wcqZ5i56S3BN1Iec6ST0MKskp3Wa2Az3gNrDNMgB2egDICGii0vLqq08VJXzHX4TD3gpA5AQ6Au70bwHyEXKX+HIZKVGyVEeDfHbKAEfZ0Dc0E49ZYkf/4RKYNeFGMSYcUhXK+aaNmyfWshMlCAhsmNuyWtcJvgYdTwFG3qEH6CfhBJK04aAqGVVdJsmmZtNeLqD4q+ku2BH1l1kMlmFG/2C0qF0aI/vxEkVlUB8lN5NH6w8L5XN99oPqXBnBeQH28TsoVwscQg2qDu3MRCku2jD6fmVvnlMw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QJm5VZiYyJ3p7XhZAEKczYqxkHfbZlVYf7+7YI60liF3U9bp6SMeKc3CAfbzVmZP5pY9gfZcssk9PrCvT8pTL+gv3gnoS2/WTyzil6t5m+0xuNIpvU3xkKk5CTlZbu8KJpk/wb+2Pvz6bUzFLtADfG6dnCwVf1+X3bScMpSZlZ5vZsVQLJZ4oQ8Z5p6YG2fTv/fYfW9IHtS1/UcQm4drL5GaMUlcUVEn5NT3E0k5DXMJalkotoEEg/feBEJqc/GFx/in0iI71PrbRuXj9b/Xr8faYee3rbQ+wCoJBN4wC35prIliTEojD1dd01AZTST7i9u5VEcsWvnYo7TUe/sKVweYW2uBNWLKhbzBoVxf17tRSYzsmCQ9a4D+EW7tpOnCv5f04uLQ6yvscwrgm5wM7sdHEoxb/vcCEz7UbY63GnTf/UFike166Vlsr8LMijUX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:15:44.4570
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc36435c-c8d1-4e85-a5ad-08df5357fad0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999241

Now the Alternate Injection support is complete, add it to the present
SNP features.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/boot/compressed/sev.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/boot/compressed/sev.c b/arch/x86/boot/compressed/sev.c
index fc2029746c50..ba42a1aee7e9 100644
--- a/arch/x86/boot/compressed/sev.c
+++ b/arch/x86/boot/compressed/sev.c
@@ -197,6 +197,12 @@ bool sev_es_check_ghcb_fault(unsigned long address)
 #define SNP_FEATURE_SECURE_AVIC		0
 #endif
 
+#ifdef CONFIG_AMD_ALTERNATE_INJ
+#define SNP_FEATURE_ALTERNATE_INJ	MSR_AMD64_SNP_ALTERNATE_INJ
+#else
+#define SNP_FEATURE_ALTERNATE_INJ	0
+#endif
+
 /*
  * SNP_FEATURES_IMPL is the mask of SNP features that are implemented
  * by the guest kernel. As and when a new feature is implemented in the
@@ -204,7 +210,8 @@ bool sev_es_check_ghcb_fault(unsigned long address)
  */
 #define SNP_FEATURES_IMPL	(MSR_AMD64_SNP_DEBUG_SWAP |	\
 				 MSR_AMD64_SNP_SECURE_TSC |	\
-				 SNP_FEATURE_SECURE_AVIC)
+				 SNP_FEATURE_SECURE_AVIC |	\
+				 SNP_FEATURE_ALTERNATE_INJ)
 
 u64 snp_get_unsupported_features(u64 status)
 {
-- 
2.43.0

