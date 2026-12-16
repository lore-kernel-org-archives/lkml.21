Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449941;
	b=M7jzIesgEiUHAGN8HIe0T0MJeT46c1zmtOBa4i3g4uI5c+k/ZuDK2G6lN94zxVOm3+RL
	 0Vukyjf4MhTZIWFSZmj/jidWpddrOMZ8+QY3IsTJEax9fzxiDBHA0cGTGy5N8wNus8Z6d
	 KzvWpWb6xRHYQP9yO2+I6INvwC+1BFlxM5W6YUv/to62nXlvCIFn5qpfX5nSjTch2BsDn
	 XVicKEKAhgIznSiFGkm2I4h4l2WfbzG/ETMjXSeL1PZapQXVDQb20ZjChGAhxAT0x1XHY
	 CfD0AeOdgjF71d6v0sbXezKaHvtf4huxt7blOZkL+klRLkZ92z6FU0nvp0EaofOylJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449941;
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
	bh=IyMOMx2vjfm0dDANiVq1p++39XrBDsDzSboqLZuqAEs=;
	b=ekmvjQUvRuZgvZDc7aJE3sgzpZ42yVZRhgIxDV30S46xk53lYO0kJy7u1R1CYn9uo+V7
	 hwRYzSTrvuxTmjtveLOHN2VMU0YTSQ9B8IRcg73ScIuLOYr9/NNn4Co6YrpHLlsVq0qoC
	 8K1uWKpaXQY/DGmCF9KQr99ljrLWmcMzeek0+qiyDjFICEf2MKN+zC4shkZHT6eBQxIlo
	 1bRj+ki6zzuuPZb+rXCo3mSeYB7GT4jzJzOlYWAUi+mBQHegE40n9bqOMuLFeyxqhFzKw
	 fAK4SgGfm56a5KPx5sl/uCPJWx2v2Z4bwsQNu1mzzUCuO7FajL5vsrbbx8w6u5EGMxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5sZZwzBB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.29
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012029.outbound.protection.outlook.com [52.101.53.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF979606A324;
	Wed, 16 Dec 2026 19:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF979606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5sZZwzBB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=li/yy6CEc5YxdqLdUrk0D6Q20EtM7XzlW6lSb3/DcsFCiPuoJpOHlCBegTMLiCWUNR9mSWmVW15wyAnnnIRvJoRXq+VHtisGvBOhbBn6q3buzzOyzgNz0IZM4m00tbJfmyJIkenj5DamVtYeki5C/hc3gYD1ju/QzsYPH1wHncQ11NBDJfUYRrVPz0xzZT5w71NsefI4l/610dkC88DNvYVQdu0gP0A/WMq3V96+MG8wxCgKnkcib8XwJFrsVYWc+q1y29FSheOtkuu9Rpk87PLPFl3Ju+rcUu08XnEOt32MyQ0Bn+lE0O/KFjJdLBrEAc5L5unaH9FaOc9rA9PlDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IyMOMx2vjfm0dDANiVq1p++39XrBDsDzSboqLZuqAEs=;
 b=CIocY27gCFlFO/5FJNldsQh4+2ZKTt4PArOB0I/hw/3R7PtQ4aEI1xIAzSTkz/sXIAe3bbi5JGASdbB/bwOlqRPEV/fV20WaZzy0oJMu+mCUdDc2nRy8rWgHnQTNHcMYdH5ZHlvPmYXqeUstW6uLH8PomeHI66sSO8QGpARjlvbNFy748oUbaphClxEip8h6iSvhVexjD+yu9TEz+su8TPqovtUhzNFQeuLdMdPHyirl0V1h1ksUWvuZU9IUD990HO5VYQNfsIdOBQdDAPAO3VSUbe0ZRYNCH2oqpQ+PphQaXKoCxoDqEBmLJGENZjw47mqWS/j4WE4GZv+TtucTQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IyMOMx2vjfm0dDANiVq1p++39XrBDsDzSboqLZuqAEs=;
 b=5sZZwzBBDOzLjR138biRIL4GNZlZO8eaDA6gahYpopVN7YRBkOmaag2Y6nDLM3eFn3Pb/MLi1LrBzrnAt2ZemuW87mLs5s4RlXaRS9GwmrvdQDZxQuWmCp7+dSOCEn0UcInBwOX98XysL043TssY7GkgHWEGG6x11jcvrQ1qbxk=
Received: from DS7PR06CA0022.namprd06.prod.outlook.com (2603:10b6:8:2a::10) by
 CH2PR12MB4309.namprd12.prod.outlook.com (2603:10b6:610:a4::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 19:38:54 +0000
Received: from CH01EPF000BE94B.namprd02.prod.outlook.com
 (2603:10b6:8:2a:cafe::3c) by DS7PR06CA0022.outlook.office365.com
 (2603:10b6:8:2a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:38:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94B.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:38:54 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:38:52 -0600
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
Subject: [PATCH v8 18/20] fs/resctrl: Control visibility of global_enable_per_cpu group files
Date: Wed, 16 Dec 2026 13:33:51 -0600
Message-ID: <b82d2e1592da52e3cbaa09427d7b545c4b36e7e7.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94B:EE_|CH2PR12MB4309:EE_
X-MS-Office365-Filtering-Correlation-Id: b8bfd900-be38-4d1c-0114-08df5bac380d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|22082099003|18002099003|10067099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6aagKols6aXdnLgc4GEWlZJNp9mXIrp+fzPA1ttyA3r93c7cUGt/YVKD7zcuV1wgWjTw7vYzclQAUhA0mMm0kRwr7r2kKSIXwx95pOow0Nx65841oNnJzKSSA1vkQDdd/WxAhU8FBKZ5iOSVJ+5b4yht7Mw+3C7v1ky9JtqH8lBYPkLoLOfFVxClT8rhsbWsU9OtKvSXsdtLv3qFUA3RJ+Q4AI+WLT1sK+0ZV6H/wIolA2BnNgCvpVI+L5H1jQiekR60BXXh59x/oQDqgbVJDe7gKj8Lt225Mps4ofznyQQDbKZITf9/3ggyYiXFxVtWuw23Zji6E8q3xkOL0DjYajhP1YM9/cE22GUjMp3XU+HWLinB/jlRbxZzKlyqTCc2UtbJHc1kpKNADM2g5bJPQeW5670l+OQEJlTEleIWUvcH3viBXEIMXNAsvgNxdq0G2/RQ5wLj+5Gw9mjwQpxH79HSCrnOq8bjhuKGDRtKR9frSzUzYNsaxQckb/A7LQctxH/8/h4kvDIWclvPhB+7WJMZG2gCmTvlSkGYX2SBAF7lN2H8Qd8UK/rV8qZ2sogOpwv1OrA41KuCRqzXup8kgckuoVR2Wlyg0+JFwd6ndHLZa7Lkn54Zjkh/nG+IIRoJvLleYLiN9zNOhcu3n/J5qw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	E+euvIEURZ6bNNo1JpzUHQorsPjnC3y3EusM26xezN0yulEJUlFpkVNEArPmm/E681vAjJnAAbJMUvDoQqp99EmvLuXB6L3k2t0WVBpIFGdm3RF/BIcg/FPfllY82oInk2veuXQmCkwFYuN9LfMLFzT7L713Xle4Q0wzrV43lVk1YZCa/V6exufD16XzBAYhWi1QWsDIHzr7orQrxsLNVHocQe27odCdWpv6vGrRhfTgA55rDm+VaZEdWu7T1O5HQpVs4uuDGUJEoVrTksX3T6h0iWGfkZXCemOVYckCoN0Qk5+1lRVucSti3ZahXMsYd2blazPaiObeeAa7j234EetDYFZP9vA0u7aXzEIMAf+RqP5t4NWSxiVk2hejhEYsIC+wCt53kOd7EMk8z4//OzcpRUFJNm/SBmqYd50H8QPtWrvMZbcmbW+Uepp5WD/H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:38:54.1683
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8bfd900-be38-4d1c-0114-08df5bac380d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4309

The kmode_cpus and kmode_cpus_list files are specific to the
global_enable_per_cpu kernel mode. User space uses them to enable and
disable the mode per-CPU. A resource group can be assigned to the
global_enable_per_cpu kernel mode only after it is created, via a separate
resctrl file, so the files are created in a hidden state when an rdtgroup
is created.

Introduce rdtgroup_kmode_global_files_show() to control the visibility of
these files for individual resource groups. Show the files only for the
group backing the active global_enable_per_cpu kernel mode and hide them
for all other groups.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rename the helper to rdtgroup_kmode_global_files_show() to match
    its struct rdtgroup parameter and fix the function comment.
    Add context to the changelog on why the files are specific to the
    global_enable_per_cpu kernel mode and why they are created hidden.
    Use "global_enable_per_cpu" instead of "global per-CPU" in the
    subject and changelog.

v7: Updated the prototype rdtgroup_kmode_global_files_show().
    Moved the patch after both rdtgroup_kmode_global_activate() and
    rdtgroup_kmode_global_deactivate() is Introduced, so the change is
    symmetrical.
    Updated the changelog.

v6: Helper named for the global per-CPU files instead of unhiding every
    hidden file on the group.
    https://lore.kernel.org/lkml/34aa4824-810b-4c81-8188-f2f37e1dc277@intel.com/
---
 fs/resctrl/rdtgroup.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index e2c9b38f9bb3..b1918bf6beec 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1169,6 +1169,24 @@ static int resctrl_kernel_mode_show(struct kernfs_open_file *of,
 	return 0;
 }
 
+/* Show or hide kmode_cpus and kmode_cpus_list on @rdtgrp. */
+static void rdtgroup_kmode_global_files_show(struct rdtgroup *rdtgrp, bool show)
+{
+	struct kernfs_node *kn_file;
+
+	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus");
+	if (kn_file) {
+		kernfs_show(kn_file, show);
+		kernfs_put(kn_file);
+	}
+
+	kn_file = kernfs_find_and_get(rdtgrp->kn, "kmode_cpus_list");
+	if (kn_file) {
+		kernfs_show(kn_file, show);
+		kernfs_put(kn_file);
+	}
+}
+
 /*
  * resctrl_kmode_global_online_cpu() - Enable kernel mode on @cpu
  * @cpu: CPU that has just been brought online
@@ -1227,6 +1245,7 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
 
 	resctrl_reset_kmode_global(cpu_online_mask);
 	cpumask_clear(&resctrl_kmode.cpu_mask);
+	rdtgroup_kmode_global_files_show(rdtgrp, false);
 
 	resctrl_kmode.active = RESCTRL_INHERIT_USER;
 	resctrl_kmode.rdtgrp = &rdtgroup_default;
@@ -1255,6 +1274,7 @@ static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
 
 	cpumask_copy(&resctrl_kmode.cpu_mask, cpu_online_mask);
 	resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask, rdtgrp, true);
+	rdtgroup_kmode_global_files_show(rdtgrp, true);
 }
 
 static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)
-- 
2.43.0

