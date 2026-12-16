Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449824;
	b=DANll8ZkXTxTs8rTlSQYiocpqwjteqFoSl58LCZ2MxeFbKoPQCw9zVsYMxV5CHX2cwj3
	 YdUr6xiokWLdbplFmmF7BRMnNc1vmHj7V0awINEAOzcBmdbpZ3c4dFYmpBAftuwkoqkV4
	 mDbqVN/uK/063omGlYJDUkW0YRq1MK9KvksyjVrm7SMzsy3O6q8y99Hl+hW+mgchJvqvK
	 DjYq6P0i5jbhbe0s8cAom1l+5N8cubf3NKc97EHNmAqRWtS65WTtNF96Q0xHtMsdcXxIx
	 1ISvJhub5Dp0tubYnNdgxSxleGD99Ezp5ripuPIrTT6C2l7Rn/6GYVWyl4mMkh9cH6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449824;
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
	bh=oi4rF1iWeGBeiNKbMBtKfhAU8Ny5szq2EuzP5T8+l94=;
	b=mCjr2YA0zZviN/Zf2x0ZmUn6rZG/ykj4Xr/fS7EOIXsgEsmqAzfnOe3bHqH8AHeVfW6s
	 JE24AumvJOqgX41Grv14m922s4NlT/6E3sqA58VIG5jDt3MlK3+zw+5hASWcXse5xUxCh
	 +NPuXOyBNOVZzXlXmqyYjgxPCyF493CXO+5Ws5QTdlht/aJxpepqtapB2MlAix+p0dQ1o
	 HnPOnt2DtOXaT37uKasw2RfBVPUhw17CnBoTZHEaBt4XbOz7/hoHOj5OxTA+mPqxt2Ent
	 ZBhyghSuM/nA8VZevKlP4EMJ2SriR6EBCgP+G6s6ZpJnQK6C6YXUCPTTmmrz3nAetqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mKHDYi3x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.39
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010039.outbound.protection.outlook.com [52.101.201.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F8E606A338;
	Wed, 16 Dec 2026 19:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F8E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mKHDYi3x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L+B5r1wvaJoeb3QgtoL22uRAYDf74musVlZSbJZkfC0IXj6PC2KC6kCV0fwpDT2HfRspoxsBYaZxZs8Y+OgrYXDOGBrWeTsF6VLZLLsm//Ixh/gGdDUdLRubbggbgcBLCWk6GuhOKa83FCneJWnyT4J/0KPB4kdZdFw/OS1eKNpRRcwk7ETvqu9G48Ia1nhUktKiT2pRRvvavHyVuoJ2VsBj8GXI9BxWvoZ38Dpqa0IQAAo/7a5PR6UDYoWIKW/1kj2TT2UpilBEZNLTRMPk/+2yIIoQxY6MEDqTt4t7a68nJ+QkN114dXr0OKotAJpiibzYnPHNNE6nXcvxNLoMBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oi4rF1iWeGBeiNKbMBtKfhAU8Ny5szq2EuzP5T8+l94=;
 b=NYq3O/ZD7uT1mbfi0bu+DMAC5yGJCRODA7SWF8rg6ug66wCjmTg+IcxEYMFWOyc6BdeNMNm5l+SKDYhK4e8+GW7uB6Zm2cKkrnoEkBLhJU7nQc2fFqDFVNLhfehFXmg72KVCmUgW/GJBSlynouEOzOhvwXHwlUlLaEVc0/4pLsRNitbby+jPtTPif2NTz86CI5j7Bc0WQIpYFM/v1gD7MX8JO7hIMMIHsRBawsYLckcUEGmkJd/YTq7MhlDa2u3D+QhIVJq+9V4G+n7NMoIG3ayoT+N3/JkVYPwry+eCzNDcNaIX/4nN2ibPmqz40YtD5hbjoYBYrFzFEFui82pnmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oi4rF1iWeGBeiNKbMBtKfhAU8Ny5szq2EuzP5T8+l94=;
 b=mKHDYi3xSl9qXl2Ftz+MSTLz0V8gKZLZz/idEwvlsGxJAZBivvL4jNT7anbbN/mGEQOhn65/dPfMa6oodElZQc91OtlBX2uvKoAMOG1aP2FQ7Nsgtbd5GOc49OFpP5l2BsV9kvzvpLNQBhjT/n8qiwz4/5itzmykZnxCD990vU0=
Received: from DM6PR06CA0102.namprd06.prod.outlook.com (2603:10b6:5:336::35)
 by SA3PR12MB368938.namprd12.prod.outlook.com (2603:10b6:806:531::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:36:58 +0000
Received: from CH01EPF000BE94A.namprd02.prod.outlook.com
 (2603:10b6:5:336:cafe::50) by DM6PR06CA0102.outlook.office365.com
 (2603:10b6:5:336::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:36:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94A.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:36:58 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:56 -0600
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
Subject: [PATCH v8 12/20] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup
Date: Wed, 16 Dec 2026 13:33:45 -0600
Message-ID: <f10029797f444f44292ffe2b7fcbd83f38f84292.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94A:EE_|SA3PR12MB368938:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d9684df-5490-4c07-94f8-08df5babf31d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|6133799003|56012099006|11063799006|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	wl4th+ZKlOFbc2SSx30W72QR8qgA4zclorfotsPNmUvVTxOqdhocIJImyfDwnpq5lhD8o3wU7yAJPAT1F8+HkNPxocuUYn3Lnbsm6RllU8cxbPUgwn684+Z/Rttu2yVcM8chZjMm3WnTtVACHDlbY8q0xfUTv9vYzaIXmF0khhhE0MIvtrpr3zP6Mh7igWmTo74noyONORD4imAPJ+bJve9g4V4Frt8osX+uW47woAMJtwRvvkGOIvTGOoHbAXYBomQvTcNJdnB+EzpWpmslpsH0eQKuA8yhrXRE36M+t0iUsj6+G6wDl67277IhWGVyRxX2rUBeC2ZGq7VAOghvYeZlQvzrF4j4MYf/B8OhIMh4nKTaz96LV4hQ3nMe+6W6/KEItnoKXU9osYwXL8Dg5xbMb0iPRKPeTcA1HE7jE6BhxLVDKpZU0+X6QKgkQitGDoF7gx2Ah3oWrupG7CqkIh1GqXzn1/wOj1PjNSe6Dpjon8+N2esSY1emqx89q3nqJFMfWNuWAcdTXpkLeA7etx54+m2kDDUoiZ5TnRcxGin4xF4eKXkNXML1sQS9tqfTHLifNXGaaFrYZdrY/6d7THQYINRDjcd8cMkffDB24VanrAnSmEVVgpmvr6DuuRAJJZ8YAm/M/wwOJd48abzvmw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(5023799004)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QYSsM6pO00XjuMYXN2LczwtlPRH0FRh/5GwUh/zs2FzlkIkuzJVnMFKTmJQOm6ghJnfYmNRioOzNG475XKRKGuIoJqUDN/4wzgRqkxkhJqV32wWEjosiiNCw6ysUYg8ywlI0HttOoIItBDAFZ+jfGG0Axy3kJ6KtKa0D8NeHuXSnST3cHMn+do7ZEyLgh3L+yzBVepXPwEsQpY6KGT8astY4j7Q6DNpTSxghGW55oXn2hib6GgxfXt523Egr85ngrzFvTutnlSaooeH3+LAWdIQa54+2d3N+kYSaaAGm1H52IRMkYh1jGxHV9g32oJj8vLSshvQNzwEU1pQIF+XjhqMQP2x4j5UrpOZU9Wb61zDjiGepQ+PLI77MOXoKFGRdbZwolC2t1KAbdjjAR3Jxbt0fh2/mcTrk2l9OWm/VilNL9cUdml405z8hMY9DKEeY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:58.5588
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d9684df-5490-4c07-94f8-08df5babf31d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB368938

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. When
activated, all kernel work on the CPUs where it is enabled runs with the
CLOSID and/or RMID of a single resource group. Activating the mode enables
it on all online CPUs. User space needs to know on which CPUs the mode is
enabled.

Add kmode_cpus and kmode_cpus_list to display the CPUs on which the kernel
mode is enabled. Create the files hidden in every resource group in
preparation for showing them only in the resource group backing the active
kernel mode.

Only one resource group backs the mode at a time, so store the CPU mask
with the kernel mode configuration instead of in every resource group.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rewrite changelog and function comments.
    Move the CPU mask to struct resctrl_kmode_cfg. Add
    rdtgroup_backs_kmode_global() helper. Document the hidden file
    synchronization. Report an error in last_cmd_status when the group does
    not back the mode.

v7: Changelog updated with consistant terms.
    Code comment update.

v6: Drop rdtgrp::kmode. Rewrite changelog (not a bugfix; association).
    https://lore.kernel.org/lkml/ef8804d5-f20c-49a1-87cf-ab39437a5f0d@intel.com/

v5: Updated the changelog.
    Removed the RDT_MODE_PSEUDO_LOCKED check and added rdtgroup->kmode check.
    Files are created hidden.

v4: Rewrote the change to be generic.

v3: New patch to add "kmode_cpus" and "kmode_cpus_list" to support
    kernel_modes.
---
 fs/resctrl/rdtgroup.c | 70 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index cb736657e75c..01d869cb0ab8 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -391,6 +391,59 @@ static int rdtgroup_cpus_show(struct kernfs_open_file *of,
 	return ret;
 }
 
+/*
+ * Check if @rdtgrp is backing the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.
+ * Caller must hold rdtgroup_mutex.
+ */
+static bool rdtgroup_backs_kmode_global(struct rdtgroup *rdtgrp)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	return resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
+	       resctrl_kmode.rdtgrp == rdtgrp;
+}
+
+/*
+ * Display the CPUs on which the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
+ * is enabled.
+ * Supports both "kmode_cpus" (bitmap format) and "kmode_cpus_list"
+ * (range list format); the output format is selected accordingly.
+ *
+ * Return: 0 on success, or -ENOENT if the group was removed or does not
+ * back the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.
+ */
+static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
+				    struct seq_file *s, void *v)
+{
+	struct rdtgroup *rdtgrp;
+	int ret = 0;
+
+	rdtgrp = rdtgroup_kn_lock_live(of->kn);
+	if (!rdtgrp) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
+	/*
+	 * Hiding the file does not wait for a reader blocked on
+	 * rdtgroup_mutex. By the time the mutex is acquired, the kernel
+	 * mode may have been deactivated or moved to a different group.
+	 */
+	if (!rdtgroup_backs_kmode_global(rdtgrp)) {
+		rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu kernel mode\n");
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
+	seq_printf(s, is_cpu_list(of) ? "%*pbl\n" : "%*pb\n",
+		   cpumask_pr_args(&resctrl_kmode.cpu_mask));
+
+out_unlock:
+	rdtgroup_kn_unlock(of->kn);
+
+	return ret;
+}
+
 /*
  * Update the PGR_ASSOC MSR on all cpus in @cpu_mask,
  *
@@ -2251,6 +2304,23 @@ static struct rftype res_common_files[] = {
 		.flags		= RFTYPE_FLAGS_CPUS_LIST,
 		.fflags		= RFTYPE_BASE,
 	},
+	{
+		.name		= "kmode_cpus",
+		.mode		= 0444,
+		.hidden		= true,
+		.kf_ops		= &rdtgroup_kf_single_ops,
+		.seq_show	= rdtgroup_kmode_cpus_show,
+		.fflags		= RFTYPE_BASE,
+	},
+	{
+		.name		= "kmode_cpus_list",
+		.mode		= 0444,
+		.hidden		= true,
+		.kf_ops		= &rdtgroup_kf_single_ops,
+		.seq_show	= rdtgroup_kmode_cpus_show,
+		.flags		= RFTYPE_FLAGS_CPUS_LIST,
+		.fflags		= RFTYPE_BASE,
+	},
 	{
 		.name		= "tasks",
 		.mode		= 0644,
-- 
2.43.0

