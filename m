Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256025;
	b=1eoAbq6MZgevSl5kZzVAbMOTq4wlNtJLxH+rOOQukeAqm7Q45L2ZD+zuSXdnE8SXe7U0
	 obYbOI5b+ZIGAroXv9S+56LCRu5Qkai359hCgAStgurR1g0p7QKLeubGqLmyHOYixarRd
	 gHRvKHJt6xFbCIskHSBOf9klUVk7sUqLeNYTPVcdSJjXL7pn4FKMk7XVrizfoWFV1zT4D
	 Kb89vgfkhzglwrbaV2wq0033EnEZHdWKCJNHE1s9Tz3GjH+MM84QjXI9xfla3TYrrvACf
	 QQD4+dn/DqpG4pDBaB4if+wgF8NMFSurLQIa9jFmcc7pplTFRxvzUyYxunnklW58/pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256025;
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
	bh=lwY/nDB/v1TgzabaTHoljKNa9PIoUPscnfFi51bxuYE=;
	b=Eo4tnme5FJp3ARXhtesnNw+p+V01Ot8TGrSb58vZh3E1uDtxo2UrE1EuzxH1HJ4dUgik
	 QjAF8NmSJBrKHYNSGXp5wu9Ofgu+NwsdagFEy51PeaRScuF+u+uG8PyJWm55mgmUNimn0
	 7jSoiVh5p0NEZO7vptNUcweapHPLeLUqXwAjE/YEKpFQU1c40Sa1dky1zlOQPfGXg3+Y1
	 v9lhNMqD1aGeQvOAyofPXYDN1rMfCGuhSCinc0O2rcrmWaBHRfSkwpjx7gdbwiKbeSK0G
	 g8ej7dx36HQ4CdjX0FiPRkKr5K+OATviUQfxd/uX90x5GQg0kf9ykynMqJyEPqYgM8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4twQjEfw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.38
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012038.outbound.protection.outlook.com [40.107.209.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614DE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4twQjEfw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cTpg++F1/JWznlfvJhvoB4w+3Yng/SPRWKsmRCJoVSqC3lIW1su3ZNYrBwy/pxynbQmkQYcEW9YUFBtWYmnpVXqqo4V5kiqMLyiwPzJm3J7uLWb3TvaSnnKGuJ870gCzkqlUss9XRho02Jzn6ay4pIa0o3Yk3p36UyUbQthm3btal4fWQ3gNEZbi6t69qHCTmhLMsL73N/mEIWjo/J4EQMzkXWGhn/i1WiKancLtDK42QDZ9wWvgS2BerlsSZsVe8OwRCj22prnnvZNM2xLbtqPGSFY4SerwzkjMJJTxYpIYzivPFxB5q5Uh87Qa88kSHlRTCZtdKwrEjlkJ7J/bGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lwY/nDB/v1TgzabaTHoljKNa9PIoUPscnfFi51bxuYE=;
 b=LJDgRl1hiyidl2Cru6HAxuqex2+LvtFLXUtigcJPnHsGvnWGiOXsJp72OpUcCajUmaez/keWnfB0NUIHa/M0Qc4dvLcfnyuoq8CIGtDkS4zjylCIUp+NyqRtQhsBAxkSyIla3BZKd/C4F03tUBTKMblZHuoG9/yR5gI42o/KtwlefyM2EbV3hprA48+1Fm1UIay9BUVP2gmU8Hg2Nqe0LDoEiex86Qm16qvvBxb1JT0yF5xayj6KSEt4I0lGpm7qLyT7rnNIxA/aNeC5AgfJlXXuvK+Qw/Mcejux/rTSxM83sanQw4J4QmLLuKS9kHuC0vK7q4i7xruSrdLaQ+h1OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lwY/nDB/v1TgzabaTHoljKNa9PIoUPscnfFi51bxuYE=;
 b=4twQjEfwyPif13/lua8sXVmjlC8Kw9c1MmouRppj++FWol4/AeZZZfwgmqkQLmzx1HaunHpi/arRjw16p3rK6k8PENPULHrJvkD6L3GOCZuhAVmxTsX+gGPfSWHqHED99/IydV1rwQkhXJ8PsTsi/qjImDWHH6WHiW7l4eEguE4=
Received: from PH2PEPF00003855.namprd17.prod.outlook.com (2603:10b6:518:1::75)
 by LY0PR12MB016253.namprd12.prod.outlook.com (2603:10b6:404:222::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 03:33:41 +0000
Received: from PH2PEPF00048912.namprd05.prod.outlook.com
 (2a01:111:f403:c95d::3) by PH2PEPF00003855.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:33:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH2PEPF00048912.mail.protection.outlook.com (10.167.243.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:33:40 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:33:40 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 03/11] x86/sev: Implement backup CA
Date: Sat, 26 Dec 2026 03:33:05 +0000
Message-ID: <9c9c334812f97f7983b54e6c54b3b1594cb3e9b3.1798253969.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048912:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: 01788858-5f80-41f9-1411-08df6301093e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261026121527099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	grAqDwWYB2Yt6H7pwMXdqS6FHwQCVAUHD/frdyh+AB8zVtPxnITUyOou1X29+GwT7LMvPx+KIbSyI1BdHOvOCl4mMeEL8bD341m3oXLVPK+9wOtqUP9LpoIC65X3LEpDYGUBykYXrxkSJKXIJDCo9vXfU3n0ruU5bgHfsPwg7+v19KDf3PS+WRYiMdXRFY4et+dxJ/pfY63rlUZYKeXrRystslC19mXwdZ9SWLnPUAU8RY59qB3cnXSR1IP8RCpHv19RD2fbRz8euxp6fTmtISazh04zEX4PZkUnfQcPPpuWGkPyI8PJ5gia4vln2ody5RrCpbPp58rGcDi/fZKzQfnDfYmvHM0JHxEHJ59UEWnmAR99+l5hGdjOrZQWGvXjKIVPIOg3NI7Y87xX8ARHKET/2ik0nhiBGN13+PkUyXBOy9g3NAmUvetufHiGf54LQeMwnOLL5OZf8wFpb3QAUt37oyBqDyrdSKQcKBS3epnE19K+B7VJYPnHynON/ABr9rxCOzBnMQHt41LKE4h9IJVmo718CrrGUUASSu1J5sAwS/kJko1f1wObs+O6L63gIb7MnF3fVYdIhzKi6UWap4PvT4MfHU3L+QCt891blAC2dBHwDIOlPiJQ9W0QagKTq4djy0pi4LJgYq9ZdrxvMPnNVBJ67xyuA47/lOXQrdxlLER0YeC82cUwvD2ZyyF/afgxM+H+5VS7PPMBahJbVw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cK4CRSd5+CEDj9MnQUHuDSLhGtXsA8RkxIdjzpI2KnPwdkt/8Hg6fWe7rIOmmIkwDAAV778lkkDlF5PKVadv73LxpOgA8XOJrALdvvGIzxBK0LslOrF4nLGBSkwtRKSdVZLkyLrT3eyNonPaOyZIVV4e/MBnoAv76t1LRdCG4qxP3n3dViK8CNIZ5HbZStjYXbPQ5O7RbQeUD91pvfz4RfcojyKihHIQ2QG+t+MwfUv+nuzuPRCsB6kVg6ES8zrCA1uNKXqoH1I3lj9htijQY3fAYM36aaRj4tRbvbsJ17MgUvVRD6MuBFkMiVwWW8XZZlV3RXCuNC6jH+8XYLgkKFVQM6EscnbdVKq8R5otb7TN1anJ1h/n47iitWunqg54tGrGq59EcKwX1j69zk19D3t0nsn8gOItJTYgSqKDsuFRTp+Ykgnri5rB5/T+IaIG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:33:40.9855
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01788858-5f80-41f9-1411-08df6301093e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048912.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253

Give each CPU a backup CA so an interrupting call can save and restore
the in-use CA around its own call. If both CAs are already in use there
is no safe way to proceed, so panic, as the GHCB code does.

No functional change for guests running without an SVSM.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/coco/sev/core.c     |  4 +++-
 arch/x86/coco/sev/internal.h | 10 ++++++++++
 arch/x86/coco/sev/noinstr.c  | 19 +++++++++++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index cc660fa3577d..98627fc45c9c 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -1249,8 +1249,10 @@ static void __init init_ghcb_and_ca(int cpu)
 	data->ghcb_active = false;
 	data->backup_ghcb_active = false;
 
-	if(snp_vmpl)
+	if (snp_vmpl) {
 		data->ca_runtime_data->ca_active = false;
+		data->ca_runtime_data->backup_ca_active = false;
+	}
 }
 
 void __init sev_es_init_vc_handling(void)
diff --git a/arch/x86/coco/sev/internal.h b/arch/x86/coco/sev/internal.h
index e83a905e57ac..417da42bf5b1 100644
--- a/arch/x86/coco/sev/internal.h
+++ b/arch/x86/coco/sev/internal.h
@@ -21,6 +21,15 @@ struct svsm_ca_runtime_data {
 	struct svsm_ca *ca_page;
 	u64 caa_pa;
 
+	/*
+	 * Reserve one page per CPU as backup storage for CA.
+	 * It is needed when an NMI happens while the SVSM call uses the real
+	 * CA, and the NMI handler itself is causing another SVSM call. In
+	 * that case the CA content of the first SVSM call needs to be backed up
+	 * and restored.
+	 */
+	struct svsm_ca backup_ca;
+
 	/*
 	 * Mark the per-cpu CAs as in-use to detect a nested SVSM call.
 	 * There is no need for it to be atomic, because nothing is written to
@@ -35,6 +44,7 @@ struct svsm_ca_runtime_data {
 	 * already.
 	 */
 	bool ca_active;
+	bool backup_ca_active;
 };
 
 /* #VC handler runtime per-CPU data */
diff --git a/arch/x86/coco/sev/noinstr.c b/arch/x86/coco/sev/noinstr.c
index fb178ee1e60a..861261d89e9f 100644
--- a/arch/x86/coco/sev/noinstr.c
+++ b/arch/x86/coco/sev/noinstr.c
@@ -215,6 +215,24 @@ noinstr struct svsm_ca *__svsm_get_caa(struct caa_state *state)
 
 	if (unlikely(data->ca_active)) {
 		/* CA is already in use - save its contents */
+		if (unlikely(READ_ONCE(data->backup_ca_active))) {
+			/*
+			 * Backup-CA is also already in use. There is no way
+			 * to continue here so just kill the machine.
+			 */
+			data->ca_active        = false;
+			data->backup_ca_active = false;
+
+			instrumentation_begin();
+			panic("CA and backup CA already in use. Giving up");
+			instrumentation_end();
+		}
+
+		/* Mark backup_ca active before writing to it */
+		WRITE_ONCE(data->backup_ca_active, true);
+
+		state->caa = &data->backup_ca;
+
 		/* Backup CAA content */
 		*state->caa = *caa;
 	} else {
@@ -242,6 +260,7 @@ noinstr void __svsm_put_caa(struct caa_state *state)
 		/* Restore CAA from backup */
 		*caa = *state->caa;
 
+		WRITE_ONCE(data->backup_ca_active, false);
 		state->caa = NULL;
 	} else {
 		data->ca_active = false;
-- 
2.43.0

