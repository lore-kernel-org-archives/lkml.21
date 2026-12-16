Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449913;
	b=oQZoNeDIGivmpuqiebqTxyI0e4Uz4TFjFURInUR/CyCKoBpJz0pPvls2mX0Nur/8mbsR
	 BL1eGRerB0Kb8LHdLyGJ4nkCHM2Vq7OGTk+8KbZAPBgdyEv7CpBE6tkvyH5HDp2QuiK8k
	 UMMc/oFvI0VitU7dMUuwdZpNw+QdZeTyzVR/z7wjRIfw+x9ltDEGQcASgqO/RNotXkuSE
	 HNxtkhOVmuOLB94rnHW0iujPMhxvFUM0b9OpaHUDcHNu4SSl+5iDUErez6aV0AjYwy34h
	 LzAFx2pTppJll4DZr8edNcw5HXhZoINHlUYpi7m595YQteI8zPsK8Agb0DSXd8vuSNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449913;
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
	bh=bu/eF02EMVFn9mx84Z8ZrFYvysJ6kGYVc1ze2a0nlks=;
	b=RZ2TH9iwsaGja/l4IYx+NT4FEmdET3HYAslOdp3htcpMVo+KM6z3pEagG9N4wmv0oAUl
	 L9ObqnXV3CchPcVBTTUxZ7/zgbw3ePVys3XEGYIfY8ahKAeW4YEKB4U0+B8xDVeAVPR97
	 dPaArQQsFJ1ezh967YILd1MKHQSXHO5J5vku8OICXtQriurpIW14uzjgGGeGR/M0Ln1wf
	 q8Ecv2lBe0w0pbZX/yFPBRiczK5oykOFQaRQMlh6fCwxXUyxqjI26SbijsAESPWeMWkKd
	 1GrsXAo1m17zDnFmK9rC0g1iq4hzSdfUWPqcjjMoys6sx7CwUx/t4zwB4CAtT1lEGdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V74pvYTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.53
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013053.outbound.protection.outlook.com [40.93.196.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7749E606A320;
	Wed, 16 Dec 2026 19:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7749E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V74pvYTm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dXfaYkCgyxWLP3p4bzrgSDz9Ta+D9d+QV6O1cP+dWkmJW/Z0/jEZ3QthyMnp1GcehcPI9uDlpuuOxUDMHLQoDYLdndMQqwuT+xDrYXW5hWaqRtMdvVcCgbZRRXELj2OUvGdL/PI7rb8ngjwbsdXRdLeYBpcXCL2OxWcc0iJR2gUCokyAv1vdZQSMVgf4tG0PWEWumJXRxlCGYaO7zw44PehzEn+hC6ZC6EbaLcXyZXlkmm9Jki5oTmk8JfLxwELARB15j7x3bol2yu0SqKqGEaPlPruVluQtud4tWZeitmURLN6Zdqy3EBnyWdJ8w0cK1j46MRQWsSLjj9Pzi4WV1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bu/eF02EMVFn9mx84Z8ZrFYvysJ6kGYVc1ze2a0nlks=;
 b=Fc51SSsTtqEoLtt4mbVDuf8zV8TpAFHHRc7fXOGv1c0uA4DZm5RQ1t/Y+Fzm4ZbPNsPIhf4dg9ZPIHH9Qcc2ecX4cBixConiJtjWEUv/J5cIv3FW7gaPOyjmIYqQrAvGQMbuF5yP4jl3s5OAuM3wLVvIfJzV7T4/GGmldnU1QZGOmstf+7B/U0B3nk44VOp+DzY1vpYGSI1wtgXL701CC0/Q9+7oFj2ZrnOGPmZf+Cc99WWYI7EhYcfWnA23oadfsbAlGoDngR1w1FWELSwVK94gSf8h+qiUrcwunBAOPApX1OU9MWLpdwwnS8PiSMUj1BXjDcmp6/wBOo06LZaWZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bu/eF02EMVFn9mx84Z8ZrFYvysJ6kGYVc1ze2a0nlks=;
 b=V74pvYTmb4MuddVvRIdz5jAH9/uPIbkm7JC7/mgTmdwz075n3XCCgCD/MMqQ22KV7JO4q/rVZ/KuJWVgPd+a9nBqXExf+IF2BTrqILhnF167gddi+9DiL1JR15GzZKscld0McVKFgnl5A+9nvXmQE0xNgOj6d4MF9svyapQ17o8=
Received: from CH0P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::29)
 by SJ1PR12MB6051.namprd12.prod.outlook.com (2603:10b6:a03:48a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 19:38:19 +0000
Received: from CH01EPF000BE948.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::39) by CH0P220CA0014.outlook.office365.com
 (2603:10b6:610:ef::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Wed,
 16 Dec 2026 19:38:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE948.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:38:12 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:38:11 -0600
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
Subject: [PATCH v8 16/20] fs/resctrl: Extend info/kernel_mode to configure the kernel mode
Date: Wed, 16 Dec 2026 13:33:49 -0600
Message-ID: <abbcb6e1ee21e2e6e47802774bad2ba1ed3d9fad.1797449633.git.babu.moger@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE948:EE_|SJ1PR12MB6051:EE_
X-MS-Office365-Filtering-Correlation-Id: e7c43171-9df4-4c96-30cd-08df5bac1f63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|23010399003|82310400026|376014|56012099006|5023799004|11063799006|6133799003|3023799007|261009223027099003|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qFWARKZ0CtMZCIJQ33Qur2e5XVYbKqhmiqtOKr5hVSHuViTaMw7VyUokUn0JWsYVnphFtwSBxw5SRXGlA1mrYfH4sI4QwCzzQx4ohsJz9zNddGCtqsvRD5oA6xyUOH8Ns+0PaHQFlsBsR28wo74YxTekWlCnUiyRThlAvv+7qPSRWOW+wp9DeSAVcJYSqAVfzdXVM74C4bmXnlop5yyq8w37flZXL5oXhJUYH7rdfGVbUQj83aZzPscEb9SIUOPEkQmFprQxRopdx3drlgo7VxarAXy+GoYwarcQ72LLBvvSsJX9q6ibhy+yH/p/KF2HNrQihxsDanBMUDHVqPz9BdrtL3IoWWzLHGUBkXiqxOtkVn5sZdYGwcMuwAMnR7bmXJw+oMU5qUcaFkklj4dWN1XKoRiZqTkspUXqffBRb67OBoWMEXqR2Nwi43QaYJe43i3pP4pfncYSfe70aTfsKBmJoStPMLC8lBKOaAiusbG7najlCjj6oMolfAi6hqDEDETFz0Jzh0+pRGxbrwkj28M83lfRid4fD9w3a4AYbo78W1+C8Crh5ieMTn9caL++zspyqXEM4fXED0rQdvh12FbxW0u7/QokGnR89FnBHzIlHLrcqCIQSPwFLw5DxbEIBC/YS8tdwuB9DjwXq4Ymew==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(23010399003)(82310400026)(376014)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	U+tTTpNioBAo6lB1d2HWlL39iiUhLkA2xrr7l6u9lGKqQJJf94lJYufngtWq+/ybqJTUNiwGCzh6dAiJDImIF95oEWL5Q8bJlQ0EBa0hvW3ouZcKZwq7bsIS4G3kb2ThaXljpBffWkzU8rTKPrGjXC9HUlBQK6CweUmngY9kop1sitpVQOr6CbM3dCce5d4ZYD5xeGVOgflyKaABtB7TOLBB+7bEFhr3L4D+U3YiitQlojyicJGlC/VNKGY5STmamOTFvv/lMARYGqrTi76X2X9N1CGmGi9k+WaJlTDZMr1oHIAcM22iu2I9TJw5sXlNz9q9enf2irzJi1vtXODt0a+RGepcwh5UnpNLR4pE3RSo+JFtTt8ekff1fJ6JbILdNFxu0f75RoZLlOSmez1tvDmf39qPISkK+zkMvj8IHca3usNx9ncaXuJHK6uU2PoD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:38:12.8439
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7c43171-9df4-4c96-30cd-08df5bac1f63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE948.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6051

The resctrl file info/kernel_mode lists the supported kernel modes and the
active kernel mode configuration. Allow user space to select the kernel
mode and its configuration through the same file.

Add write support to info/kernel_mode. Accept "inherit_user" without
parameters and "global_enable_per_cpu" with optional "ctrl", "mon" and
"group" parameters. The ctrl and mon parameters select whether the CLOSID
and/or RMID of the group is assigned to kernel work, while group selects
the resource group providing them.

Keep the value shown in info/kernel_mode for a parameter that is not
written when global_enable_per_cpu is already active. Use the default
otherwise: assign for ctrl= and mon=, and the default group for group=.
Validate the configuration before replacing the active one so that a
rejected write leaves the active configuration unchanged.

Require the CTRL_MON group, or the parent of a MON group, to be in
shareable mode only when the CLOSID is assigned to kernel work. The CLOSID
is then used by kernel work as well as by the group's tasks, so it must be
shareable.

Document the interface in Documentation/filesystems/resctrl.rst.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Quite a bit of changes. May need at least one more revision.
    Rewrite the changelog to describe the interface.
    Keep omitted parameters at their active values.
    Represent an unsupported feature with a NULL pointer.
    Parse group= with str_has_prefix() and the other parameters with
    strsep() and strim().
    Apply the shareable mode requirement only when ctrl=assign.
    Report a configuration with neither ctrl= nor mon= assigned with a
    message that names the requirement.
    Reactivate without deactivating first when the backing group is
    unchanged, and return early when the configuration is unchanged.
    Initialize the configuration from resctrl_kmode without checking
    whether the mode is active.
    Return -EOPNOTSUPP when the requested kernel mode is not available.
    Document the omitted-parameter behavior and the shareable mode
    requirement.

v7: Refactored rdtgroup_kmode_global_activate and rdtgroup_kmode_global_deactivate().
    Removed resctrl_kmode_switch().
    Refactored resctrl_kmode_parse_group().
    Handled the "group=" as the last parameter.

v6: Use flattened resctrl_kmode and global_enable_per_cpu. Omitted
    parameters keep the values shown by reading the file. Drop the
    ctrl=inherit;mon=inherit no-op. Parse options with strsep(), as the
    other resctrl writers do, and split validation out of the write path.
    https://lore.kernel.org/lkml/3bc39dd7-b7b0-4203-a493-0bd872fdc644@intel.com/

v5: Adapt to the resctrl_kcfg caps and active split. Accept
    assign_global_enable_per_cpu:ctrl=;mon=;group=<ctrl>/<mon>/ writes.
    Treat both ctrl=inherit and mon=inherit as a no-op. Use group=// for
    the default control group. Show associated kmode files through
    resctrl_hidden_files_set_visible().
    Added kmode check in rdtgroup_locksetup_enter(), rdtgroup_mode_write()
    and rdtgroup_rename().
    Simplify kernel-doc for write and activate helpers.

v4: Validate input before tearing down the active association so failures
    retain the previous association. Allow assign_mon on CTRL_MON and MON
    groups; require a control group when control assignment is inherit.

v3: New patch to make info/kernel_mode writable.
---
 Documentation/filesystems/resctrl.rst |  51 +++++
 fs/resctrl/rdtgroup.c                 | 295 +++++++++++++++++++++++++-
 2 files changed, 345 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index a3bd42c84111..e6231aded406 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -606,6 +606,57 @@ The top level of the "info" directory contains the following file(s):
 		[inherit_user]
 		global_enable_per_cpu:ctrl=assign;mon=assign;group=//
 
+	Writes use the same line format as reads, without square brackets and
+	with a trailing newline. Errors are reported in "info/last_cmd_status".
+
+	"inherit_user":
+		Written without parameters.
+
+	"global_enable_per_cpu":
+		"ctrl=", "mon=", and "group=" are optional.
+
+		An omitted "ctrl=", "mon=", or "group=" defaults to "assign"
+		for "ctrl=" and "mon=", and "//" for "group=".
+
+		When "global_enable_per_cpu" is already active, an omitted parameter
+		retains its current value from "info/kernel_mode". Retained values must
+		still be valid for the new configuration.
+
+		For example, with "ctrl=inherit;mon=assign" active, writing
+		"global_enable_per_cpu:mon=inherit" is rejected because both "ctrl" and
+		"mon" would inherit.
+
+		If "mon=inherit", or monitoring is unsupported, "group=" must
+		reference a CTRL_MON group.
+
+		At least one of the supported "ctrl=" and "mon=" must be "assign".
+
+		A MON group requires "mon=assign".
+
+		"group=" must be the last parameter. When "ctrl=assign", the
+		CTRL_MON group, or the parent of a MON group, must be in
+		shareable mode.
+
+		Selecting a new kernel mode, parameter, or group replaces the active
+		mode and updates "kmode_cpus" to include all online CPUs.
+
+		Empty values are rejected.
+
+		Example::
+
+			# mkdir ctrl1
+			# echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
+				> info/kernel_mode
+
+			# cat info/kernel_mode
+			inherit_user
+			[global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//]
+
+			# echo "inherit_user" > info/kernel_mode
+			# cat info/kernel_mode
+			[inherit_user]
+			global_enable_per_cpu:ctrl=assign;mon=assign;group=//
+
 Resource alloc and monitor groups
 =================================
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c6af9c3c9bc5..ef41ab887481 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -449,8 +449,10 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
 					   bool enable)
 {
 	resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
+					    resctrl_arch_alloc_capable() &&
 					    resctrl_kmode.ctrl == KMODE_ASSIGN,
 					    rdtgrp->mon.rmid,
+					    resctrl_arch_mon_capable() &&
 					    resctrl_kmode.mon == KMODE_ASSIGN,
 					    enable);
 }
@@ -1232,6 +1234,296 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
 	resctrl_kmode.mon = KMODE_ASSIGN;
 }
 
+/*
+ * rdtgroup_kmode_global_activate() - Activate global kernel mode
+ * @rdtgrp:	Resctrl group to back the kernel mode.
+ * @ctrl:	Whether the CLOSID of @rdtgrp is assigned to kernel work.
+ * @mon:	Whether the RMID of @rdtgrp is assigned to kernel work.
+ *
+ * Make RESCTRL_GLOBAL_ENABLE_PER_CPU the active kernel mode backed by
+ * @rdtgrp, program it on every online CPU, and record the online CPUs as the
+ * CPUs on which the mode is enabled.
+ */
+static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
+					   enum kmode_state ctrl,
+					   enum kmode_state mon)
+{
+	resctrl_kmode.active = RESCTRL_GLOBAL_ENABLE_PER_CPU;
+	resctrl_kmode.ctrl = ctrl;
+	resctrl_kmode.mon = mon;
+	resctrl_kmode.rdtgrp = rdtgrp;
+
+	cpumask_copy(&resctrl_kmode.cpu_mask, cpu_online_mask);
+	resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask, rdtgrp, true);
+}
+
+static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)
+{
+	if (!strcmp(val, "assign")) {
+		*state = KMODE_ASSIGN;
+		return 0;
+	}
+	if (!strcmp(val, "inherit")) {
+		*state = KMODE_INHERIT;
+		return 0;
+	}
+	return -EINVAL;
+}
+
+/*
+ * Find the resource group named by @group, "<CTRL_MON>/" or
+ * "<CTRL_MON>/<MON>/". An empty <CTRL_MON> selects the default group. An
+ * empty or missing <MON> selects the <CTRL_MON> group itself.
+ */
+static int resctrl_kmode_parse_group(char *group, struct rdtgroup **rdtgrp)
+{
+	struct rdtgroup *rdtg, *parent = &rdtgroup_default;
+	char *ctrl, *mon;
+	size_t len;
+
+	len = strlen(group);
+	if (!len || group[len - 1] != '/') {
+		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
+		return -EINVAL;
+	}
+	group[len - 1] = '\0';
+
+	ctrl = strsep(&group, "/");
+	mon = strsep(&group, "/");
+	if (group) {
+		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
+		return -EINVAL;
+	}
+
+	if (ctrl[0] != '\0') {
+		parent = NULL;
+		list_for_each_entry(rdtg, &rdt_all_groups, rdtgroup_list) {
+			if (!strcmp(rdt_kn_name(rdtg->kn), ctrl)) {
+				parent = rdtg;
+				break;
+			}
+		}
+	}
+	if (!parent)
+		goto not_found;
+
+	if (!mon || mon[0] == '\0') {
+		*rdtgrp = parent;
+		return 0;
+	}
+
+	list_for_each_entry(rdtg, &parent->mon.crdtgrp_list, mon.crdtgrp_list) {
+		if (!strcmp(rdt_kn_name(rdtg->kn), mon)) {
+			*rdtgrp = rdtg;
+			return 0;
+		}
+	}
+
+not_found:
+	rdt_last_cmd_puts("Group not found\n");
+	return -EINVAL;
+}
+
+static int resctrl_kmode_parse_parameters(char *params, enum kmode_state *ctrl,
+					  enum kmode_state *mon,
+					  struct rdtgroup **rdtgrp)
+{
+	char *key, *tok;
+	size_t len;
+
+	while (params) {
+		params = skip_spaces(params);
+
+		/* group= is the last parameter and its value may contain ';'. */
+		len = str_has_prefix(params, "group=");
+		if (len)
+			return resctrl_kmode_parse_group(params + len, rdtgrp);
+
+		tok = strsep(&params, ";");
+		key = strim(strsep(&tok, "="));
+		/* Skip a blank segment, such as a trailing ';' or no parameters. */
+		if (!tok && key[0] == '\0')
+			continue;
+		/* A parameter needs a non-empty key followed by '=' and a value. */
+		if (!tok || key[0] == '\0') {
+			rdt_last_cmd_puts("Kernel mode parameter must be <key>=<value>\n");
+			return -EINVAL;
+		}
+
+		tok = strim(tok);
+
+		if (!strcmp(key, "ctrl")) {
+			if (!ctrl) {
+				rdt_last_cmd_puts("ctrl= is not supported\n");
+				return -EINVAL;
+			}
+			if (resctrl_kmode_parse_state(tok, ctrl)) {
+				rdt_last_cmd_puts("Invalid ctrl= parameter\n");
+				return -EINVAL;
+			}
+		} else if (!strcmp(key, "mon")) {
+			if (!mon) {
+				rdt_last_cmd_puts("mon= is not supported\n");
+				return -EINVAL;
+			}
+			if (resctrl_kmode_parse_state(tok, mon)) {
+				rdt_last_cmd_puts("Invalid mon= parameter\n");
+				return -EINVAL;
+			}
+		} else {
+			rdt_last_cmd_puts("Unsupported kernel mode parameter\n");
+			return -EINVAL;
+		}
+	}
+	return 0;
+}
+
+/*
+ * Validate the configuration of RESCTRL_GLOBAL_ENABLE_PER_CPU. @ctrl and
+ * @mon are NULL for a feature the system does not support.
+ */
+static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
+					 enum kmode_state *ctrl,
+					 enum kmode_state *mon)
+{
+	bool ctrl_inherit = !ctrl || *ctrl == KMODE_INHERIT;
+	bool mon_inherit = !mon || *mon == KMODE_INHERIT;
+
+	if (mon_inherit && rdtgrp->type == RDTMON_GROUP) {
+		rdt_last_cmd_puts("A monitor group requires mon=assign parameter\n");
+		return -EINVAL;
+	}
+	/*
+	 * The CLOSID is shared with the tasks of the control group only when
+	 * it is assigned, so the group mode matters only then.
+	 */
+	if (!ctrl_inherit && rdtgrp->mode != RDT_MODE_SHAREABLE) {
+		rdt_last_cmd_puts("The group is not in shareable mode\n");
+		return -EINVAL;
+	}
+	if (!ctrl_inherit && rdtgrp->type == RDTMON_GROUP &&
+	    rdtgrp->mon.parent->mode != RDT_MODE_SHAREABLE) {
+		rdt_last_cmd_puts("The parent group is not in shareable mode\n");
+		return -EINVAL;
+	}
+	if (ctrl_inherit && mon_inherit) {
+		rdt_last_cmd_puts("At least one supported ctrl= or mon= must be assign\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/**
+ * resctrl_kernel_mode_write() - Set the active kernel mode
+ * @of:		kernfs open file
+ * @buf:	Kernel mode line written by user space
+ * @nbytes:	length of @buf
+ * @off:	unused
+ *
+ * Return: @nbytes on success, negative errno on error.
+ */
+static ssize_t resctrl_kernel_mode_write(struct kernfs_open_file *of,
+					 char *buf, size_t nbytes, loff_t off)
+{
+	enum kmode_state ctrl_state, mon_state;
+	enum kmode_state *ctrl = NULL, *mon = NULL;
+	enum resctrl_kernel_mode mode;
+	char *mode_str, *params;
+	struct rdtgroup *rdtgrp;
+	int ret = 0;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+
+	rdt_last_cmd_clear();
+
+	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
+		rdt_last_cmd_puts("kernel_mode: Invalid input\n");
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+	buf[nbytes - 1] = '\0';
+
+	mode_str = strsep(&buf, ":");
+	mode_str = strim(mode_str);
+	params = buf;
+
+	for (mode = 0; mode < RESCTRL_NUM_KERNEL_MODES; mode++) {
+		if (!strcmp(mode_str, resctrl_kmode_str[mode]))
+			break;
+	}
+	if (mode == RESCTRL_NUM_KERNEL_MODES) {
+		rdt_last_cmd_puts("Unknown kernel mode\n");
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+	if (!test_bit(mode, resctrl_kmode.supported)) {
+		rdt_last_cmd_puts("Kernel mode not available\n");
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	if (mode == RESCTRL_INHERIT_USER) {
+		/* "inherit_user" does not support parameters */
+		if (params && strim(params)[0] != '\0') {
+			rdt_last_cmd_puts("Unsupported parameter\n");
+			ret = -EINVAL;
+			goto out_unlock;
+		}
+		if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
+			rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
+		goto out_unlock;
+	}
+
+	/*
+	 * Parameters that are not written keep the values of the active
+	 * RESCTRL_GLOBAL_ENABLE_PER_CPU configuration. resctrl_kmode holds
+	 * the defaults while RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
+	 */
+	ctrl_state = resctrl_kmode.ctrl;
+	mon_state = resctrl_kmode.mon;
+	rdtgrp = resctrl_kmode.rdtgrp;
+
+	/*
+	 * Only the features the system supports have a state. The state of an
+	 * unsupported feature is NULL and cannot be set by user space.
+	 */
+	if (resctrl_arch_alloc_capable())
+		ctrl = &ctrl_state;
+	if (resctrl_arch_mon_capable())
+		mon = &mon_state;
+
+	if (params) {
+		ret = resctrl_kmode_parse_parameters(params, ctrl, mon, &rdtgrp);
+		if (ret)
+			goto out_unlock;
+	}
+
+	ret = resctrl_kmode_global_validate(rdtgrp, ctrl, mon);
+	if (ret)
+		goto out_unlock;
+
+	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
+	    resctrl_kmode.rdtgrp == rdtgrp &&
+	    resctrl_kmode.ctrl == ctrl_state && resctrl_kmode.mon == mon_state)
+		goto out_unlock;
+
+	/*
+	 * Activating reprograms every online CPU. Deactivate first only when
+	 * the backing group changes.
+	 */
+	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
+	    resctrl_kmode.rdtgrp != rdtgrp)
+		rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
+
+	rdtgroup_kmode_global_activate(rdtgrp, ctrl_state, mon_state);
+
+out_unlock:
+	info_kn_unlock(of->kn);
+	return ret ?: nbytes;
+}
+
 void *rdt_kn_parent_priv(struct kernfs_node *kn)
 {
 	/*
@@ -2219,9 +2511,10 @@ static struct rftype res_common_files[] = {
 	},
 	{
 		.name		= "kernel_mode",
-		.mode		= 0444,
+		.mode		= 0644,
 		.kf_ops		= &rdtgroup_kf_single_ops,
 		.seq_show	= resctrl_kernel_mode_show,
+		.write		= resctrl_kernel_mode_write,
 		.fflags		= RFTYPE_TOP_INFO,
 	},
 	{
-- 
2.43.0

