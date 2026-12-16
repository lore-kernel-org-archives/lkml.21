Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449794;
	b=4tLfnBfl0dNkZvpYFGY/FE9oRU09itYGHH3BVnzzh3QpuDoagtKReeu+Inn6djaHv9SN
	 mbryGWuzpHhOngP2CzG45fvzCUNYN0ozEiMScM8oy/L3+SBQav9/dpHo9RUf9Ovwoy8Gl
	 IW789LjwlBTIacnizsAf1/5h0FtBaEto9nNghFL4aUIHD9mvdjrg81ScmnIEZGQOGBmw2
	 kv41yR8BpkgSif367zTH5wSFste9VFFLQcOSqmug9FahSPLbyH/wrr5tNqytV/IVN4iSW
	 vbE5u0X0p2cFeIFF4o6GaqN8suc/PsDhwTi/3/n4Qqyg1hjUEZ1fYu5VkC6DH/6kXeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449794;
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
	bh=ZbABmsgna4lioppparZpY3/P673oVqUDqDfR91YGrRw=;
	b=WDzAbpliB0blxWcpd4AmP9m+ndvdd7Ol9Ww/42cS0wc1DOytAahas9dBVVtbq2T0wQhW
	 5V9TQCpnj8iBzxptOsZe+tFKJ5yhNl5LFJfcjbZ8L4j+40PxWqfyOfMuFj0iBP4Vrq4hA
	 hGhQYKQsKbrEZh9kk94q5SKOcJip/hfY404SyV7uhe0RtJ5yXxtTo2H2kP6OSG7x4jYMw
	 OmWJnxBo+EEbjci6yUQ5UmHhUd+zfFV0pJsZKddKxPm1ZOQO292JGsNn9oZEBLTVgmash
	 vQbK1xzn2yM43oceDHnESV+rc5jkAfLowWOEAfjM12pGhZK6eBrG2ap4FWD+eXI9d/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DiaNHDaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.44
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D629606A31D;
	Wed, 16 Dec 2026 19:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D629606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DiaNHDaV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k1wk5dbkqtzqiLZrV6CVtN8IpKKa0KMWHJ+dloKnU0T1k8MYTqT7Cwx8SKMAe295dNeyiawTTVY6Hhppvte5PUqWOyyTW9bNUuCjXFv4A6zc+OmPY+36LF2MdMSS8XOeL5yA0Mch7xMd2gb5MbjA/jwMaS9Oifv7uqzhfDNJqPTwt5mbzxXB65Zr8oFG3mFkDOTPBZbE6+hDqSVWjmBHf28/QqlDg9bSEJz3xapqXc8X7EBJ0FhDmPnHRFr35DE6Y5ZZxKgXLEwxmrID7Nk+TPypm5Yhas24o3rb4HCPw9C00fgsMxqR2kNL5u9RR4lZ17AniAYh/3jGoJRwq1BCGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZbABmsgna4lioppparZpY3/P673oVqUDqDfR91YGrRw=;
 b=rfEXcL7BJ/ZHZQT18HA5t8lOWROpdtL2oWQSvPEqaKNoTdf/fbLRuRdF3wOjyE3j+4T1bwszJL1J1KlG7JPH+YsW+XHnq3tcLeHTdSva7L/LZuMFFTZIq3TO/06xFFCUoo2nLKKdL3xph6O2E+k+Hl3rmGPKZTRIyy/3W5ut6kuQ6OTkmMZUSWnWD7kbJSRwZDzDBxbYu2KpYQhXybZ7Fvj8kiTBnorhSDm3X/HZdtFddowjRZWxjRetwEmsXkZOfnI8YBRev3Cx/fFeTl7G2yN+2G0LG+JRqtwlNKCJbwaY+fc6YVw/jOIzxSwbbX/iWqLpaLaR4lNDRsvPqZLtCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZbABmsgna4lioppparZpY3/P673oVqUDqDfR91YGrRw=;
 b=DiaNHDaVuCSPX4xRkCoCoJZpZ0PH/LecKeFeLGnPsn3kCzWkWznjEky3zg0w3puql/vv6CUGRJF3d56pkXomuemVr1ITV+vfbn/tigQ1t6LzLfWwuu7598o0wQ5jsPzaVRlNWt8nriYZgBh7t95lz/Bqxe9jIdqByisetAttd+k=
Received: from PH0PR13CA0023.namprd13.prod.outlook.com (2603:10b6:510:343::13)
 by DM6PR12MB4420.namprd12.prod.outlook.com (2603:10b6:5:2a7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:36:29 +0000
Received: from PH7PEPF00000014.namprd21.prod.outlook.com
 (2603:10b6:510:343:cafe::18) by PH0PR13CA0023.outlook.office365.com
 (2603:10b6:510:343::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:36:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000014.mail.protection.outlook.com (10.167.243.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:36:28 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:27 -0600
From: Babu Moger <babu.moger@amd.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <kmehltretter@gmail.com>, <arnd@arndb.de>,
	<rppt@kernel.org>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <luiz.capitulino@linux.dev>, <seanjc@google.com>,
	<binbin.wu@linux.intel.com>, <ewanhai-oc@zhaoxin.com>, <nikunj@amd.com>,
	<ricardo.neri-calderon@linux.intel.com>, <ashish.kalra@amd.com>,
	<peterz@infradead.org>, <thomas.lendacky@amd.com>, <superm1@kernel.org>,
	<kim.phillips@amd.com>, <prsampat@amd.com>, <prathyushi.nangia@amd.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<eranian@google.com>, <peternewman@google.com>
Subject: [PATCH v8 09/20] fs/resctrl: Rearrange top-level files in info directory
Date: Wed, 16 Dec 2026 13:33:42 -0600
Message-ID: <019c6810f6d62779bd619819a5873abe2594ccf3.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000014:EE_|DM6PR12MB4420:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f3bbb60-884f-4b90-4395-08df5babe165
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|7416014|376014|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tpSFgXPrXn5bR+luEfHL8eyhpK16Ut+WPlL+iG5Ok9r+3ojmT3bpVAOJqUUPp7h/xml6xPTAVVn4SIFZkFsEfu5REtVxRoG3YdFDObV5frk1h3Camwmr6/Dxxvg7NBsAPmGLMWo+7smM56R3SXTNKjFjl6tNg0QUyJzoJZw3Tg4UIW7qKzQZKsvPRV/w/HLwlRzyKLx5LnRHly4a0phZ3qY0VJDO8hAbPhtcaGt5ZWVxNgYxjN+VfQIqOpOQNTqxXFHRyo+vgCjzsm3fXXZLFJz21RodySpEzRrFC+EuAjPIFXhYvEEh7ssqPwEszijeAsz7p1kLuLUTvROxfy3Mw0yKvQcgeGR+B//XNJedFQ0MBj+vJgz3QV5aiuRieZktL/G9WfzjvmmQ6aWy2L0WC8HrgQ/4yNz9XsQUo88I5awRLdem6JCGjrRNlG8+mLM2+LFCaOrOoxY4ICHW6kQ7XwNK42aK2ZOZtLt7Quy5ySMrwIEB/2erFgVyZluzCYbqFQCwK/DMg0mRjh0N4u0fHhNp5uxiFfbnyAKw0mgkMzPmR4LM6DmD61OUG3vYKAiq/J2oyrnMcgsCA2vcs4siUq0tEiHePdD5LBlKUR74APGrv8X+HviDJHRZgHd5MdnSd4f7kheu1NzcF9lg7hERCcExIGKEMOVesEyDkZGYTP0=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XV0LaOcbZg5q3lZgAiWSW8Tv1JR5/X6EeNUZOg+oCJCfQ+VtwZqD9/DN2FBwWnRoq3oNxXV1KuTur+wjUGFdaP3e8zWtcl4uJo4yL9Fc60JmGTELA1Lc2ODUbfZr8Z9n4Ow80xDH/hVvhrx+XxT86F1J1Wx+iDZRni007IIC9MyiqpnlgTkfAirPN2IjujLRFFhs7hab7X66uOTQvU8yxQrM5YOVsyXyGCfCt18GXwCnYjLNoLeSe29zYl8MK/rCWY0EoRgDHPUIVC4Gr0kynIH7nCM2fqJmwgQbeuTjLnM+O4E4gQBlHF86VFKFqHZWeaViEA5N8npA6MTdNRfGxPbUaqJt5SBEqEEfy1iTS4/4G3bFDpSqL2JF/zH1wcI54IX7Rhe+i2Mx2Df9OFX7UDq+YPqOl87mLNvkLE5XIzxZJBaiiTmNf942u/P3Jrc0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:28.8239
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f3bbb60-884f-4b90-4395-08df5babe165
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000014.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4420

The resctrl documentation describes the "info" directory's files directory
by directory and closes with "Finally, in the top level of the "info"
directory there is a file named "last_cmd_status"." The text assumes that
"last_cmd_status" is the only file in the top level of the "info"
directory, leaving no place to document another one.

Add a section for the files in the top level of the "info" directory, in
preparation for documenting additional top-level files, and move the
"last_cmd_status" documentation there.

While moving the text, fix the description to say that the file provides
more information "than" can be conveyed in the error returns.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rewrite the changelog to explain why the section is needed (Reinette).
    Fix the description to say that the file provides more information
    "than" can be conveyed in the error returns (Reinette).

v7:  New patch to move the last_cmd_status in new section.
---
 Documentation/filesystems/resctrl.rst | 29 +++++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index d13a4998ee7e..f3613c197b6f 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -529,18 +529,25 @@ with the following files:
 The upper bound for how many "CTRL_MON" + "MON" can be created
 is the smaller of the L3_MON and PERF_PKG_MON "num_rmids" values.
 
-Finally, in the top level of the "info" directory there is a file
-named "last_cmd_status". This is reset with every "command" issued
-via the file system (making new directories or writing to any of the
-control files). If the command was successful, it will read as "ok".
-If the command failed, it will provide more information that can be
-conveyed in the error returns from file operations. E.g.
-::
+Top level files
+---------------
+
+The top level of the "info" directory contains the following file(s):
+
+"last_cmd_status":
+	Status of the last command executed by the resctrl subsystem.
+
+	This file is reset with every "command" issued via the file
+	system (making new directories or writing to any of the control
+	files). If the command was successful, it will read as "ok".
+	If the command failed, it will provide more information than
+	can be conveyed in the error returns from file operations.
+	For example::
 
-	# echo L3:0=f7 > schemata
-	bash: echo: write error: Invalid argument
-	# cat info/last_cmd_status
-	mask f7 has non-consecutive 1-bits
+		# echo L3:0=f7 > schemata
+		bash: echo: write error: Invalid argument
+		# cat info/last_cmd_status
+		mask f7 has non-consecutive 1-bits
 
 Resource alloc and monitor groups
 =================================
-- 
2.43.0

