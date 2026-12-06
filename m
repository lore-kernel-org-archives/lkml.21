Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796534108;
	b=JkWcboo6R36gudvwGZocf5TefsIvC2sIW1XbHi8quVraFXeL0/DWNEadMQ6juWE1o9Yo
	 MisAYqVQ7qUBlpkXXo3J160gZ92y1/RC6AlHvFhNehVoBcbgBnStC7dHqF21YovX9T4+X
	 233ZsQGcEQ2M/2Z291RrX+Ocv6r2Bi/QCla6hX1O8hzaAq64EqzezqaWuzUgCqZjrYQmn
	 vUK3XvUNlRzPcjKxp6T7sxIfuZeW4NtniAClFk5vGgFZrDcut+s2ygEO/s6TYQg8Mp0du
	 wnP7f2f1GAKuJ1e4eex6/0vCAhJVMaxBdGD4mrXmbpRQLY9sf6nOi6wIXfaSXDeeQPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534108;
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
	bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
	b=TixTd6Sg2KtJKGqbnHZsh/n55NYEGGXXT+VBFig3kXwO9E3aCLcY3/sM/V/c5I+KiuXd
	 /N+FlICaFFxcgOBxsPuYBLmsCmalj7NwRidNhdY70pG9d9Fw9sblvD4fAQK94jiCUwsE4
	 DJg033V2e0XOR+16ymUq8dUXnqmHn2PJjI/b6DsjFLWgHVHMUBMtIpqZLoOHhiZ05Mhaw
	 5FsNyOSqL9oL/ERk6himmxjV0KLS0eTXY4xKG40LQlTNnxgsRz/zh0l3hzilc+tV0I3nt
	 tiFUMpEqVYvK/7hibstUqxVF7e6JY9UHmDZZI33QbyaMI4qw73tC86oFr6FQaIpI6MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aSJrUGkD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.38
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012038.outbound.protection.outlook.com [40.93.195.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01859606A335
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01859606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aSJrUGkD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x3i1kHae3W9hEskGX9R0BkorTotuH0BJZIo4ftd+S2u39mzLNw29la4VB496DcKMglYh35iZlMaaMFzXcBJITBosf5cAl6S5UgRuf8TouM9Iqae1PeB1H+iDVm1HykyJUtIq//5JXAyLzVoLw0AtMxvi4ld/OoOUxhWuzDRcZygjGOGxhTee8IbDIvTCnEXaqHftuvyYVZNfoycIXdI4iwgEueXf+Te6F9oibDrzVtbYUdrvAmUhPvUXdKKR6U7vUsYNoPsz0+hMd1d9H7OjncbGx5bqSmPbv/CVwIeD6XMygW6eGH6s0PwJnrBkKRQpJwrnZz+E5YT/X6odUihpNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
 b=Ayfusx8IRd2iNeD63lPK3xdDSV1Nm8LMO6IHfExkKQQkzytVGQjpGlczksISePU27mRjcKaVIb6qg78+ogUpktMMmXaI3vmlwNpvI+WVr4v7gj1RURebpMjbWFk71O4f8iHOOlr4gMyg+b7yV9c1QlyArCScMa9LL+eOJcMYRiaw59jHJzWmD63C6QrbPWkN23KKlRafMisfTSCVe3BhzzDPElbQ3AVMc+7EavUTgq9IMMwN44sByQxzzxQBwzcM3CsyNx5PDdm90Ro8U4545bAA7gOQeWNmIR4XkaJsBc0b2+MmvBiAVf6Gv55I2GbJHVmbBLWEChQPrEZF/dWUfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
 b=aSJrUGkDDbCW8xLfWUhEBH2MZJkh+riyqPLEFgq418f1/7bRBbZn1t4p+Lyt8v6Ki4jxhS+bilah9QWZqkIg2RlzfC01nYJELJyjhT+OK2vTAybfEc1J1l8LeC3gEKOtXdAGUfsfHmugi1wL7uyeDI1/d5NdWIy2fHpkJ2Yky98=
Received: from CH0PR03CA0432.namprd03.prod.outlook.com (2603:10b6:610:10e::20)
 by MN2PR12MB4063.namprd12.prod.outlook.com (2603:10b6:208:1dc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 05:15:01 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:10e:cafe::ad) by CH0PR03CA0432.outlook.office365.com
 (2603:10b6:610:10e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 05:15:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 05:15:01 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 23:15:00 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v7 07/10] x86/sev: Add a function to contain all SEV-specific setup operations
Date: Sun, 6 Dec 2026 05:13:09 +0000
Message-ID: <ed8ff701578f5ee67427fe265d67fca92a0affa6.1796524449.git.huibo.wang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|MN2PR12MB4063:EE_
X-MS-Office365-Filtering-Correlation-Id: 8450e7c0-696b-4345-80b4-08df5357e0f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	/bhqfpaPPExUiXBPRAJvCam5cKWlLWNlcJiuFtuKd8gUzeAjj8MeT4G0ptuzeb8wCWTSIuuyPWzwKoWWh4uVQkal3LFMMVbqEs0EZSSRex41d7Hb9l3DyIeHPtoGcbJLUbdLqn6QnHKfu7VboA+lQQzXThwkEpYfnyfqP0aqVihBQwERXe8qo4pYweu4HyMAOiy60KNsrZQhjiXda06AF7AT7bHxds2uZ7UPiiC6RyTycwKJANfnJGszC/q5jC3jusJ80+hQ5YGxiTwosbKbeKUMv2aDnlgrJvEaHpIuVbt5RGtRCs0z3CqsjvoKSGSNGezNtsFEufM8qBlWZILhDan3jcfuBw+qTTLr0dGRSe651m+9PBiEXpDv3e7EFwekCE2w9JkgKPB32fk1mgIvpSrMNOBxsROa5FafSWZ1oTs7Dd3QPatjGQJOyKokSo+cpWAMJd7grssJY981LxyV1OjqVpxryNwcUX24F50XX4a6Q7uXGJCjqTudUV5CY9BIAy5oJyUZa3kMC4m3rWI07FMWvOwDKPqkqS12CE2RJ1eTxVHWqOR1fy+EQX0yyn3/StD/N2P3VqxwuVVFDmRfd3tKAk9LNcRMHsn+OApLWRmqg8lJZ48Ezzacw7ZxGgyp7KUJOzlhR+lITX328VE0vcjAM0z+4qUFS4MJ+kAI+7+cuZ3LZrDB7ajBMT11iYw8GOhbMQsnqAtiwG/dSZVsaQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YMOyQfoEQxlohbyu5T167wVI9bdUzT9tu2kbFYcm/UIzG6LWMvjQT8zwIAN2BQAhOJ4R9TNfHWU2zVGQTIUXdOA3UEnj3g0vlgJDuFZczi21MchBTQNhm5zqXVmTry3l7N/0wkTKCnNcz/cK7debhLKx/VmzvZqgHAq95IMiUueh5Or9M+rWmNEnjdQguDs5aLZ77r4nXTU9qH2NXha07066opUWdKFW19QVHWLAAGudThN5qkwjLUd0o7YMJH4ubFcm2r4SKJGT56jVM1109eKJ5uPNJSgTKWF9wlxzhvgUDbJlis2gi9y7D1nP0Hio/RQEL8iwXjgPKLgrCSIScGs1w3OmGe7FKcWt+NyWJVbKtZvLWaIraVkgtal+ZD9LUr9zAU3Dq/uf2l/dxbOYO6jD0uZFFJW0/fBPmBNhZtpx115rwoycCp0d2dA4N0mX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 05:15:01.0736
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8450e7c0-696b-4345-80b4-08df5357e0f0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4063

To make the code clean in the boot phase, add a sev_prepare() wrapper
which contains early SEV-specific checks in order to have all that code
in a single place.

No functional changes.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 drivers/firmware/efi/libstub/x86-stub.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index 42a0ce40260a..3c3259739d69 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -786,7 +786,7 @@ static efi_status_t exit_boot(struct boot_params *boot_params, void *handle)
 	return EFI_SUCCESS;
 }
 
-static bool have_unsupported_snp_features(void)
+static bool sev_prepare(void)
 {
 	u64 unsupported;
 
@@ -794,9 +794,9 @@ static bool have_unsupported_snp_features(void)
 	if (unsupported) {
 		efi_err("Unsupported SEV-SNP features detected: 0x%llx\n",
 			unsupported);
-		return true;
+		return false;
 	}
-	return false;
+	return true;
 }
 
 static void efi_get_seed(void *seed, int size)
@@ -937,7 +937,7 @@ void __noreturn efi_stub_entry(efi_handle_t handle,
 
 	hdr = &boot_params->hdr;
 
-	if (have_unsupported_snp_features())
+	if (!sev_prepare())
 		efi_exit(handle, EFI_UNSUPPORTED);
 
 	if (IS_ENABLED(CONFIG_EFI_DXE_MEM_ATTRIBUTES)) {
-- 
2.43.0

