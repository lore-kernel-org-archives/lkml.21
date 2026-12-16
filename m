Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449812;
	b=tqOs4pAE6SQUk3QF7q0uknCyyOOp7os3eSRYbDizwAQ7q5Jj1f9pY0TDk/xR3FXBfT3Z
	 PwFRwoMzkMlD0AsEnquIOkuM4yma99HAJzgalMwxErH5MtwNZSsB0BUxtNtu+Q5cNaqeh
	 AOOWzJ6M3N2chDfEuOohNVBbhYBjWD3nNQ4A3X75WUAv7Gh0Q6mZkhAhwHNUXRMyFTC0n
	 3Hh4N3ccqgB0YvLn9Fkkax3XjS30GZWMy7scOlbzOYSlz82JVnuMAEU9Cl/Eqs7VDO5t7
	 kbHOqKSCa2Lr1GwGuBAnD3OpiEr4vNmp1WrQ6Zsnwfhg4N/VzvD1Q3Oe8Q+ZrViN+iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449812;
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
	bh=Hcx1EiMNEKj0xj5rCgITDJQwsACdObhwJWXf0eoT3rA=;
	b=KFVnRM25EVtKhJmEu3dESIp5Sh2BeWJOj5nl2Q7vWXzh8J8ThaPSLhegq9n9ZgZtEADR
	 K81HA6B0+e8BMJuLkDCWs8e+rxb0swWhCegHJKKKOaUruNem3Ceijd7v6GQr+AUjlWvXS
	 OjPyiFfLkUJcwzG+UiJPeWSOqHpGmcJxHo1Hsd9nF8PobdD7OnLkkRbdoKCg33AbMQpcd
	 bBBdOA9u8gRufxhL5Kd7FOWH5y2woDSx6OoRl2Wh40fWnQ42mYaUceS5uLoNJWWDfJhtM
	 fjUxFCxwhkyZu3liLljoIz2w8cP0j5Hcoj4mdsfgFmjLRRlNp3af0y+ncHMQyVW7hrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MJOs3pwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.68
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012068.outbound.protection.outlook.com [40.107.200.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2F4606A322;
	Wed, 16 Dec 2026 19:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MJOs3pwy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnDH/w36GxNXhB1Svll4kG3A8eokB2vErp3c06iCNUS08e96/tQBr6etmlt5mPEGlHnKD6h6BCSqNc3hfX2/AWtA8LOA4HOQYGUayXnG6B/Hx/DKe989lI67YCb9G2rDc4KyD3SLGqSYNz2P/9d/PmtHYoNPTNmCpTK+/OTEm1kf0PS0YLkVwjZ1qG9VAYGyRtthzYx3vXQhH1w4hWC+bC771DnYhJoObCd28l869Rb8xKEKsVORjv9OmcLVmpU5QEoQjgC4DEOpzBgX11ApjN7VL8K1QDJXgBYI68a4JvQnsmFijigz1jSjJORlbx74R23w/xoMPToTXmpmchco2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hcx1EiMNEKj0xj5rCgITDJQwsACdObhwJWXf0eoT3rA=;
 b=bYNLZfz9klq7JwvTxbbrTwiA1Zf6grWFrBSxZN5PlDIgcf0hoiTP4KN7fXBz7H6+prJ9zPQgt1TSLPfjUWjCDLFPRCj4CxaB0hzxuAozqwGTaeY5acGrYOL0ivC6WveyLjS7tLY4T+ERG4ojZwpgIKqZwuD0cUA9YygrSwURO5QwEEqmQmMjGfpjAcXyNf9JXrx2HkoIA2YjHBzorsjeX6d+PjntMzFAaNy8metO/0nkK+CGHvMmIsJVUsOVZoFsrhGjSfP3h8apB1TkQcAbXQZXpXiTk99o7YnSVy2Q9QElZQCwsZ4pchXmEZ86eCGgR/sLpNr05OdSdlAgXirm1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hcx1EiMNEKj0xj5rCgITDJQwsACdObhwJWXf0eoT3rA=;
 b=MJOs3pwyxXpzn+jnNV+tCV+V4pFmESgmf7QfxD2yfO66SCI8dXvZXJqjWdBypgIdoH8LCFNKLoecNrxvJKyFKhV6lU7pIIewtQOgGHjYnQwQnEfi+Rf3FUTZSjsctr+LEOwv7q9e++GL5a/Yjlvnm9G4Llgax8JPzgAz9xH9T+o=
Received: from PH0PR13CA0029.namprd13.prod.outlook.com (2603:10b6:510:343::11)
 by MW4PR12MB6976.namprd12.prod.outlook.com (2603:10b6:303:20a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:36:42 +0000
Received: from PH7PEPF00000014.namprd21.prod.outlook.com
 (2603:10b6:510:343:cafe::60) by PH0PR13CA0029.outlook.office365.com
 (2603:10b6:510:343::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:36:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000014.mail.protection.outlook.com (10.167.243.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:36:42 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:40 -0600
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
Subject: [PATCH v8 10/20] fs/resctrl: Add interface to display kernel mode status
Date: Wed, 16 Dec 2026 13:33:43 -0600
Message-ID: <571744fab21c80e3660557bcca116bfb130f142b.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000014:EE_|MW4PR12MB6976:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e9b8309-5660-4551-d9ed-08df5babe9a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|7416014|23010399003|82310400026|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022075727099003|6133799003|261026140227099003|261026121527099003|261021121427099003|8126099003|11063799006|5023799004|261022105027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	KXOurwqhpVzorLBpt5VygUY7bTajnWrgKXvglUmuQvI5e3PdYyjBhUbXG8+qhgm6NdZZ9mtEVuxAOa7Wnkp69LZE9e2bTNKzVus0cSSdH0vdglDF84UixhRRw+L/n/xzmZJ4xtXaJPL6Q+qv+1PKwJvfg+29oUGawTaCVN+JE/izANZCy3wb05nuQEnwYlFMopE9ICUeQImYQT/zPciSmMvOPuercIm7RriobTQUkp6d43VSy7vH2Tt+jTwml4FIAVWlhmZ5wN7pqjEr22fsh21ST/Go7LlclbDiiD5NpHGezS8oqafMrUuh98anBnzAaQRTvEVj15lACOVcFyY8fQ/7LmtMk+T22vhxNdIi5NrwAkF2P4CWpRF2MCUPBKqUG9jOiephX9+87hwvoehoAbg+n6WFQJLgR+uhpGPMyS+RKgGb/Vcg//lfPz3txybfslN9aZkKsFlNFCgurfHrVqJBWDE9KWNK/980PHxMi+zCxZLBfJ/PcbBv5OtaJiIiSmBfiXBfLkZM/Xdi/NAnYhMa13FbDmrAKnJhWpD4K1LnXFm3anwdUDsjZXnfqeqNdhza3R2sreHWPDC00MkbSXJIHJRZ1/hVCA9EQ5+/I5IRBjFgnUvF2Atyyx8fF+gp+90NI53Ckvvja/mDTdeZkkEf2VLoeAOOA2hhnXPgYDQ=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(7416014)(23010399003)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022075727099003)(6133799003)(261026140227099003)(261026121527099003)(261021121427099003)(8126099003)(11063799006)(5023799004)(261022105027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mMDLnUvj+qAgEx5+xLbXRhMv5noPF+snhdmwPS+Bji0Xsrw0asxmz0pFWkRML9HeIBfFzhD560pTi/JVqQOBkbCS7PiYKFfu8JFNlZN9j2QFFEsYFt/On9CFSo2y4f6HPqR6PFtKQlc9SK4+ds4yjbUMsoMra/DOsSvxGqfzfmBhCeur37Thbqs01UDWYbOwUtBcg8DGXvHhlHja87Ke7AtiFEcf0ZPf3NakP2SfS8EXtNOFwA/Z46jFUQwGpLF/jmr4/41UgVlR8e96e/yVGtKGVdmAa+0by5bYe/rtDeAVAgODXgRbWk2El7QmssP5fhiWT6UrdIZoktYKyuFmLIDexZ2QLoOCds3ojawBuspHjeFuLP0AfS4ElJiSE3uM3Nd8grf1U0hiCBtISV7DKVXAWTSYYor/iI2KEjKXyavs62GdHSpOgRHvVaHtjy/U
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:42.6264
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e9b8309-5660-4551-d9ed-08df5babe9a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000014.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6976

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work on the
CPUs where it is enabled with the CLOSID and/or RMID of a single resource
group. User space needs to know which kernel modes the system supports and
which one is active.

Add info/kernel_mode to expose the supported and active kernel modes
through the resctrl filesystem. List supported modes one per line, with the
active mode enclosed in square brackets.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rewrite the changelog (drop 'association' and 'transitioning', use imperative).
    Simplify the kernel_mode show handler now that rdtgrp is never NULL.
    Documentation: refer to resource groups, use 'allocations', reword the example

v7: Updated the changelog.
    kernel_mode prints the monitoring group only when mon == assign.

v6: Rewrote the changelog to make it as feature and not as a bug fix.
    Update the code to use the new name "global_enable_per_cpu".
    Display ctrl or mon only when allocation or monitoring is supportd.

v5: Use resctrl_kcfg.caps and resctrl_kcfg.active after the struct split
    from patch 0006. Rename resctrl_kmode_bind_str() to
    resctrl_kmode_state_str() and ctrl_bind/mon_bind to ctrl_state/mon_state.
    Used info_kn_lock()/info_kn_unlock().
    Add documentation update in resctrl.rst.

v4: Fixed the display of inherit_ctrl_and_mon policy. It is not
    associated with any group.
    Added "uninitialized" for the non-active group.
    Rewrote the changelog.

v3: New patch to handle the changed interface file info/kernel_mode.
    Changed the group name to "none" if kmode binding is not done.
    Reinette suggested "uninitialized". "none" seemed more relevent.
---
 Documentation/filesystems/resctrl.rst | 54 ++++++++++++++++
 fs/resctrl/rdtgroup.c                 | 89 +++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index f3613c197b6f..4f2529e89a01 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -549,6 +549,60 @@ The top level of the "info" directory contains the following file(s):
 		# cat info/last_cmd_status
 		mask f7 has non-consecutive 1-bits
 
+"kernel_mode":
+	Lists the kernel modes supported by the system, one per line, with
+	the active mode enclosed in square brackets.
+
+	A task is associated with a resource group, which determines the
+	resource allocation and monitoring applied to that task. Kernel
+	modes determine which resource group's allocation and monitoring
+	apply to kernel work.
+
+	Possible kernel modes are:
+
+	"inherit_user":
+		Default mode at boot. Kernel work uses the allocation
+		and monitoring of the user task on whose behalf it runs.
+
+	"global_enable_per_cpu":
+		Kernel work uses the allocation and/or monitoring of a backing
+		CTRL_MON or MON group. The mode can be enabled or disabled
+		per-CPU. The mode and its parameters are shown as::
+
+		  global_enable_per_cpu:ctrl=<assign|inherit>;mon=<assign|inherit>;group=<CTRL_MON>/<MON>/
+
+		"ctrl":
+			"assign" if kernel work uses the resource group's
+			allocations, or "inherit" if it uses the user task's
+			allocations. Present only on systems that support allocation.
+
+		"mon":
+			"assign" if kernel work uses the resource group's monitoring,
+			or "inherit" if it uses the user task's monitoring. Present
+			only on systems that support monitoring.
+
+		"group":
+			Path of the backing resource group, relative to the resctrl
+			mount point.
+
+			A MON group is shown as "<CTRL_MON>/<MON>/".
+
+			A CTRL_MON group is shown as "<CTRL_MON>//" when "mon=assign".
+
+			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
+			is shown as "<CTRL_MON>/".
+
+		When the mode is not active, the output lists the supported parameters
+		and their default values, which are used if the mode is activated
+		without new values.
+
+	Example of a system that supports allocation and monitoring, with
+	inherit_user mode active::
+
+		# cat info/kernel_mode
+		[inherit_user]
+		global_enable_per_cpu:ctrl=assign;mon=assign;group=//
+
 Resource alloc and monitor groups
 =================================
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 3bf99cbc12d5..0118933be629 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -999,6 +999,88 @@ static int rdt_last_cmd_status_show(struct kernfs_open_file *of,
 	return 0;
 }
 
+/* Names used in info/kernel_mode; indexed by enum resctrl_kernel_mode */
+static const char * const resctrl_kmode_str[] = {
+	[RESCTRL_INHERIT_USER]		= "inherit_user",
+	[RESCTRL_GLOBAL_ENABLE_PER_CPU]	= "global_enable_per_cpu"
+};
+
+static_assert(ARRAY_SIZE(resctrl_kmode_str) == RESCTRL_NUM_KERNEL_MODES);
+
+static const char *resctrl_kmode_state_str(enum kmode_state state)
+{
+	return state == KMODE_ASSIGN ? "assign" : "inherit";
+}
+
+static void resctrl_kmode_group_path(struct rdtgroup *rdtgrp,
+				     const char **ctrl, const char **mon)
+{
+	if (rdtgrp->type == RDTMON_GROUP) {
+		*ctrl = rdt_kn_name(rdtgrp->mon.parent->kn);
+		*mon = rdt_kn_name(rdtgrp->kn);
+	} else {
+		*ctrl = rdt_kn_name(rdtgrp->kn);
+		*mon = "";
+	}
+}
+
+/**
+ * resctrl_kernel_mode_show() - Display supported and active kernel modes
+ * @of:		kernfs open file
+ * @seq:	output seq_file
+ * @v:		unused
+ *
+ * Lists one line per mode and brackets the active mode. inherit_user
+ * has no parameters. global_enable_per_cpu prints ctrl= only when
+ * allocation is supported and mon= only when monitoring is supported,
+ * then group=. The MON group is included in group= only when monitoring
+ * is supported and mon is assign.
+ *
+ * Return: 0 on success, or -ENOENT on error.
+ */
+static int resctrl_kernel_mode_show(struct kernfs_open_file *of,
+				    struct seq_file *seq, void *v)
+{
+	const char *ctrl_grp, *mon_grp;
+	enum resctrl_kernel_mode mode;
+	bool active;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+
+	for (mode = 0; mode < RESCTRL_NUM_KERNEL_MODES; mode++) {
+		if (!test_bit(mode, resctrl_kmode.supported))
+			continue;
+
+		active = resctrl_kmode.active == mode;
+
+		seq_printf(seq, active ? "[%s" : "%s", resctrl_kmode_str[mode]);
+
+		if (mode == RESCTRL_GLOBAL_ENABLE_PER_CPU) {
+			resctrl_kmode_group_path(resctrl_kmode.rdtgrp,
+						 &ctrl_grp, &mon_grp);
+
+			seq_putc(seq, ':');
+			if (resctrl_arch_alloc_capable())
+				seq_printf(seq, "ctrl=%s;",
+					   resctrl_kmode_state_str(resctrl_kmode.ctrl));
+			if (resctrl_arch_mon_capable())
+				seq_printf(seq, "mon=%s;",
+					   resctrl_kmode_state_str(resctrl_kmode.mon));
+			seq_printf(seq, "group=%s/", ctrl_grp);
+			if (resctrl_arch_mon_capable() &&
+			    resctrl_kmode.mon == KMODE_ASSIGN)
+				seq_printf(seq, "%s/", mon_grp);
+		}
+
+		seq_puts(seq, active ? "]\n" : "\n");
+	}
+
+	info_kn_unlock(of->kn);
+
+	return 0;
+}
+
 void *rdt_kn_parent_priv(struct kernfs_node *kn)
 {
 	/*
@@ -1984,6 +2066,13 @@ static struct rftype res_common_files[] = {
 		.seq_show	= rdt_last_cmd_status_show,
 		.fflags		= RFTYPE_TOP_INFO,
 	},
+	{
+		.name		= "kernel_mode",
+		.mode		= 0444,
+		.kf_ops		= &rdtgroup_kf_single_ops,
+		.seq_show	= resctrl_kernel_mode_show,
+		.fflags		= RFTYPE_TOP_INFO,
+	},
 	{
 		.name		= "mbm_assign_on_mkdir",
 		.mode		= 0644,
-- 
2.43.0

