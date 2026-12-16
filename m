Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420935;
	b=Gm5a7rvIv7Y34vrRNwH4GiSm527RFJAjkWLRPAAUGDkNEzm3QouNs58kZOIryVX/cg3V
	 VbCYxL4IsbTJMyXAqEhVK3EwKdn/Tp1i/2UOe3UcAyHpjDwxuP4PQBuhYr61oshl62dDs
	 CL7B4Cxk1Ll8TXiQs4P2gaip/NkwIHbvaq2SRJ8KLn5X7RozED5UqopBbWZAfeI1jd8Cm
	 koRqYTEOEksqO5yIMx0NYfKsBHMMXaxcQy52Cs6ODGC2b71ShB4wLiw/vOtUfvw4OZsKy
	 QJ68dlXkDap2PYugLD75rEZ5DM1R/m43lyREbMClzXlocwP23gi7Pqs5gFiveWkahkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420935;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=mBZlV1aZnXijixCHJf4FtVQDfK8g4hI/PI7zBhbuKlw=;
	b=iNMANwVYLMaKODZL9krthpE2OtaR1KHV7zR6runDmGMKDBKwfZRSL4inOBF2KCqqjUPD
	 nZcKl7TwiJFz1UsPZlh7nEV8EgTNqn48O1HZmtAFlvKbFbq6WC8dYi+COzfaEgCE5pAo0
	 zGqbz6EriorF+/C56jdQBnuLuUP1aMD5A4SLuLMU2Qo+mIS3hj0X3CXOSsAltVp5ySmn/
	 3q8Wr3Q00LllllvVsbeNqv4ycsqT22/2GPxjxOFuYGPNqPatpKQFDtdZOvvOnNI8o9wBb
	 IfwKBLOQuscCutpxR7W/xzV4Lt2/Qdey18KEmcnJauR1XeS0qNI23043wosTniAHqHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GgxiVXpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C464606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C464606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GgxiVXpZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WCjYXOYMaldr/3wX5PwQ3BHfWxcrF7ry39cUIHi2DKxbBc4DLkoB0BuZsiy5/V+zYs6O4Z7YZJc/muf95aOoTOiUVUdXuGgeCCZI5aMEP46A8dqgWMYj0G9JbA1Bb4m6Uc64cwUt10CpiFDt5ryLUm68UfhyC4X7ZICKHDuIhaCBStgMInqG4I3HIhElSRUThEZLG058ZATOvbDSubOTIdmtNqKYk9acrgdcd/ZM5ABxhCjQjk6KTNTRXw47n33NTlWlfhXOa2mvX/PyQx1I9/XruA2zNrHLe0r47u9rzrucZJ/XK6fQThuKDGrdrDP0YMdXhbfFRVU+LwBDfwmPaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mBZlV1aZnXijixCHJf4FtVQDfK8g4hI/PI7zBhbuKlw=;
 b=fQCnVuf5Zymb7d9sixJVsGOmaTrNBwy5enSIGfJmATUsKPsIr4VHN08NMQMIntgeTlhmKlAOpRt1Q/08renON+dMNQzdLfyL6fZmCfXKPLRjDrjCsW0yB9/ngiDdbPkKQZw67AGFnZKkIw5jVfaTHfYgwomLRunYZoL+8l4p46Pg1hC8rWG6zjizwZ4JWFwuKBzMSlqpstDclv+oDJagCCNW4sEBkTNlKM5FSP748kyVzv561L4sF6f/FtFfiHEGJd+P5UeFO3vAF9go5pnfUaGMHuJefg1F1iRZ2eGwow6HdYjPoFTRSvWq6BdIKhv22cNPCVkrRd9E1BSTeL8FWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mBZlV1aZnXijixCHJf4FtVQDfK8g4hI/PI7zBhbuKlw=;
 b=GgxiVXpZdVoVzIbvOJ6AZyGojpD4dObiGK0aEPgjKVA6CzZwNdVG/8VBmwdgy851/JfuGkWH+Wqm47/HwQf7fDxJO4RoRojQVqm5b08nydoUA+o5s/yWWuF+f8XdlzHQJ1KUuKwW2C36899H5QhwhAuPz0n8AnGETRsxWxbrUUg=
Received: from DM6PR08CA0054.namprd08.prod.outlook.com (2603:10b6:5:1e0::28)
 by PH7PR12MB9125.namprd12.prod.outlook.com (2603:10b6:510:2f4::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:35:32 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:5:1e0:cafe::8) by DM6PR08CA0054.outlook.office365.com
 (2603:10b6:5:1e0::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:35:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 11:35:31 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 05:35:28 -0600
From: Vishal Badole <Vishal.Badole@amd.com>
To: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>
CC: <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>, Vishal Badole
	<Vishal.Badole@amd.com>, <stable@kernel.org>
Subject: [PATCH] x86/topology: Read AMD CPU type when the CPUID leaf is available
Date: Wed, 16 Dec 2026 17:04:52 +0530
Message-ID: <20261216113452.3218876-1-Vishal.Badole@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|PH7PR12MB9125:EE_
X-MS-Office365-Filtering-Correlation-Id: a7a284d4-fab1-44a6-cd67-08df5b68b144
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DNYq9BKligeyzynYvLwL0kg9zPxxpp/Rfs60DSAN2oUMiD9WoqPFmWv56wdA84EsMOJEWk4rVd6lzak/FDiBE6O++n8GfCxJtHHQCne1x4duxZoKBmsSy6qEX6mapTj7Jb7qa3g8jj5nPsVhBruvlFBhGWRCSwge9Ev6lGsiSes4NACsCGOzdnxfnpNHWREfN11sOvcNuZVgxpyirj1KHpMSt6a0PKX0cDFo/77u+YAQkboSuKx4sO2mcuf67dm4AYHDY39AJsm+CM/UZTkL07HTS6QL+EPvIXQ8LtNhweYTc86YrNuEyel7LUZzzLay/D75/TBqzmybfzcST7IqqDPKDqlZR6SOnzx1dAqGzlWfiSa6GB1Z+fq1UYVDywdYyUTNBAF0v2LDe5vAenLRLzqMBc2kmcIXh5oYmGyer3yz1MN8d/UsXcUSy9hN791MMSklasyfV0cuf/5Dzd2ti7HNx6h2JQuOJaf4mcBjXgjPGxVbRQDka6Ivk/pLafg9VwfWvKpgurgTTkIve2s2egOwvQlTpJEhqTNywE5JnWV26lAzNj36igZyViDvZ3HaOXPZGG7aZVaKgZlvz6leMW3AnPrxnD/DkVzmmxb1ztNW4JdSAeTqh2NQrXTN/I3rcMPVlsOzpbsO7kUzGdOSHAa/4KCOvxc0VPVGp5N1LaFUzBQpjH1WN6wB7zGmI2gk94e6ek9nPvYrqaD1oILTcQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S00kJ0lSWI5nkKfTp9maZX1zlMM1cwK0fmcjX4NjvGs+c/1dvm30V9TdZCDZMq+/ND6N5qZI3ouN10CFb8gR34LT9sQQY8TnpOiInWcmo8e1v3r5T3fMb7ke+ZvzOcaoUuMaAuf/wk/UuzNEPrqNS051LDp00Wk8ouLts8ab9tzFY0AhOvrmVQslEeBNBcL+az+PwR4d2bflSmqqJxDCVDNCAfGWsf/vTUtlc9qnwo53Ovaqs+c/DFkJqucCaB0UoZsO2+v/TdywVbaUc0vhN/chNa2p14vI0vgOd0IhIVILB6QfAq03YyLcHMUG7O0p+P9j3+gTs2mZeWVPyNs5SSV9LYhYpg4gxHRtiEevaovqOHeWmMf+aOEfQNVrBO21+8COZDiphVtLOhFAomYNIHOsWyZ+ST6LS6FOM3/JL1KYwkJy0ujuX4U9OaRoMfoT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:35:31.8155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7a284d4-fab1-44a6-cd67-08df5b68b144
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9125

AMD processors can report a core type in CPUID leaf 0x80000026 without
advertising heterogeneous cores. However, parse_topology_amd() requires
X86_FEATURE_AMD_HTR_CORES before initializing the cached CPU type.

This leaves topo.cpu_type as TOPO_CPU_TYPE_UNKNOWN on the reported Zen 6
system with heterogeneous-core support disabled. Consumers of the cached
type cannot identify its performance cores, and CPU-type-specific
x86_cpu_id entries do not match.

Check the maximum extended CPUID leaf instead, and initialize both the
hardware and generic CPU types when leaf 0x80000026 is available.

Fixes: 598ebce64c4c ("x86/topo: Map vendor CPU types to generic Linux such types")
Cc: stable@kernel.org # 7.3+
Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
---
 arch/x86/kernel/cpu/topology_amd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/topology_amd.c b/arch/x86/kernel/cpu/topology_amd.c
index c5a6944df86a..4bfdfe98adaa 100644
--- a/arch/x86/kernel/cpu/topology_amd.c
+++ b/arch/x86/kernel/cpu/topology_amd.c
@@ -177,7 +177,7 @@ static void topoext_fixup(struct topo_scan *tscan)
 
 static void parse_topology_amd(struct topo_scan *tscan)
 {
-	if (cpu_feature_enabled(X86_FEATURE_AMD_HTR_CORES)) {
+	if (tscan->c->extended_cpuid_level >= 0x80000026) {
 		tscan->c->topo.hw_cpu_type = cpuid_ebx(0x80000026);
 		tscan->c->topo.cpu_type    = get_topology_cpu_type(tscan->c);
 	}
-- 
2.34.1

