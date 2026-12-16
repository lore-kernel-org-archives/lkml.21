Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449976;
	b=IwmDR8pyRXxTPzjmS5JaNjXAVE16qD3DbN7kcQDq9Ow4D1mTrSdQfkvgkcmiWFEvkqIj
	 AMycMJpqh5idRmdAjnB7nSCfelxorDkvqQfw4ZJt5d8/2/32KyK0bKuz53HzWy/6Q0Wf1
	 938wffP7iBfA5PWMdTjsm3TOby0xCTiygmZ30EKtwNtNLmbYWyYgtwN90Gpc04xXMdhCG
	 aBgmJyxrwjMzGZO4Q3pojP0QFpnYF0Pjqb4r3KlObNPRPTx7NS8KbfRcE2HlSEBatEsv7
	 24fvc341c3h0RUE6MzFgqGCBkk50eJIgT1zn4OAIGtsWg//P4anbj0l7QSE1PxNu0qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449976;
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
	bh=/dy1WugsPuRd3o++DaEWCT6fH1NQO2AuoS6E1Z5fuA0=;
	b=jqQaxcAAVMmNwsKd2I+fYIGSrCTeGDEBpO28UI1E1ROw5BU1RazuvG7eRtZ6C7DmoyvU
	 4494n6s+KDc3A8/DQtfj4J/MxYs3V/nIBvaqGg6iFlVqjgKvdFDqlwBY0Ez2rlzbPXB8b
	 TyQIWK5KFAgndA/WX6I/uB3ZXyWyb90FuGtamBvbXjp1Tv3MPOlnkRfT2e4bd6/cYsXrq
	 +1Hsu19cftoI2odB6SbcjAxU8aF3DJk44xJZxv3ahKJhqBJpjHcUBFE9gIPL+mla0j7c8
	 2VpOU1rBRDgeh3Zpbf9hky9z+G6YWDRURpH9esk7nTI6fy6RZGcwhpdVEXkHcmaZV0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0vCWaBs7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011013.outbound.protection.outlook.com [40.93.194.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543A9606A33A;
	Wed, 16 Dec 2026 19:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0vCWaBs7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcx587GvJKIzR3G7j4HjBurcCI88Tz2FPj+F4+2bz6++6Ufbl2w0EYgsEkSaqYfB8JDIMT3sJm0gSROJOGYu7YkljsN/NeLtTfsyGPa48TmdtM+tPgt1DemTRK9pO1YehMBvL743u32CTGn5CWHFd9f4bXnWir4PijSjV463nMKX2wfQDpquMxKGvRcq+QRMOnjUNypD77OWUwXSN2OZcSj57ojOgXkfRFnFC/Mir2ecPf02rmMaJkBjBB0cXD5yBN6wR55pxZOqzEnNW8RuDTiGUKn7GX1FDlIw7ih+7IKs/xumT0J8LDVmQQOydNEtm+95YIF7DoQqYJyXm+7+QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/dy1WugsPuRd3o++DaEWCT6fH1NQO2AuoS6E1Z5fuA0=;
 b=zR013rXoyR50j/S4l97sn+FRW5NQE83ROKB1ZsRwfO5ypSwizNHNLKq7WdJPwl458x6g1QYng7vDCK25DwZzER06V4g83iWa2bLcwUIzYQghtOhFib+DM28Fd6YeLv4g2FkGj21I6J+G0fkr6Uj9Wf5Y+vX18UYgfaDz4EzwsHgSY0ux+E6nupd6PJMzSHfsnZv9I4A02KR4ObxaRpntemikYwN805p9b8wTf2wyqCesU6jl1EBKSwkCRw2rdP1Gl9mphnk9BtdyU7Sh6Z+34oVKUGpNiLU6DycTFq98BhkPRCRh7P1gZ4fGSeEygenHIWkxbj81xdejIpWyzHnjKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/dy1WugsPuRd3o++DaEWCT6fH1NQO2AuoS6E1Z5fuA0=;
 b=0vCWaBs7VvTtmqFaodx05PbzCCJiFpknOpoEB1i4qlbzid5RfRyWf1CzrZD8I9ldNPpO0pDx0OS1U2C0xgjnzaV3APYSdCqnA+557SD8WT68+t40mtK9yLZ7YmcpR2u9u/Ovh/uRQ9965oXt09bI7sO0rKuHhnebXDtnl91a5Jw=
Received: from DS7PR03CA0269.namprd03.prod.outlook.com (2603:10b6:5:3b3::34)
 by LV2PR12MB5894.namprd12.prod.outlook.com (2603:10b6:408:174::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 19:39:27 +0000
Received: from CY5PEPF00000E74.namprd02.prod.outlook.com
 (2603:10b6:5:3b3:cafe::2a) by DS7PR03CA0269.outlook.office365.com
 (2603:10b6:5:3b3::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:39:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E74.mail.protection.outlook.com (10.167.247.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:39:26 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:39:24 -0600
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
Subject: [PATCH v8 19/20] fs/resctrl: Allow userspace to write kmode_cpus/kmode_cpus_list
Date: Wed, 16 Dec 2026 13:33:52 -0600
Message-ID: <64a70852cbbf43541109410c71103e0128acb070.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E74:EE_|LV2PR12MB5894:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c82cc99-6f98-410f-d67e-08df5bac4b5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|7416014|56012099006|11063799006|5023799004|6133799003|3023799007|13003099007|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/pfE4wIoEuNdybWmQVjVsC/H19OlGBvT30ypTAvlSOnWGCNfvPJt0neckKrRXjR3Y3H1bGZhqsyEz1TJwEzgaCih4efLiGq09ee8fIyeJBgBqqemrLj5NcoCtUn+gg+7XAahS4wzD2v7R5L1SQJmuLoPR+QYUbxtGF3N58Q8ASc4Iab3rbNAs9P0+D+xfTjqnvj0tiDuMyyTF04HFMId1JnsDQqRSX6BePBxgpbQmEWcBhyeW6cEa6Sq1jNZbX3vOIoCgAnygFZWjdReQt/Qht8Z9JGOeVk8+l6nenYFRdf7Q1TR0hbOfhrpaV6klfifR9ECsorvHi5q/BgJKNU170rj9I6dO+hafl9tPiKd/epfIME36IrUTmNcQX86LQaMrjV9YOHuBgTlF+Ps5hbvwCt7Hc10SS+HEn4aWzRbrvgZJzChCpksIqyrvp0DeR88fO6hymC53EqpgH4nW9am6K7yh0MYEq5UjRW5QZ/md9ecjDI0W1dw78cOW4GJF+RH8JXIqzLEqKQlqjSJ3QqciTzykDHkxMx/7Evw8PQhiRXBrTjPozoCmvN5d+7OK2nev0Lr4drgYiOO266N9sh3l/iohNuP1ZywNCRCc/RA4kgkwyDL9yCERf4phIb+hNhhBM5VRCMHX7CKtMuROADOAA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(7416014)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Bvt9NYw3KXaz0G/uxIvHl+/GlgufK02iTrMatD1ofEAot+7+r4igREMwygngV5N+8zYtVyczlOB6eI4ZRAVKGID/yW2C3lAAvbKlzfiA6PyGSkmjVGNx/4YG+kTANw6he+1H6E8A1e30RsHfPZs6z+3hn5H/0vIfLYX24DYFoIrVdOQ2txbCmJQM22LajmvxEZNo12TEEOQwEY1+CkwXL+X7qImwJi0BMukuCM4HiI7yWih1HLcsrpa1Won+/xvgf3y69HQ5tdAZsKChbPo5kjt4Mlk112IFasJF81Nyz9smOxo7YoszQQLRlfcEmFqE/G+TDW6zMq8Trh/O9+WxpCdCqo/PzI/w/wY8Y+ad6fCga6qltxC78aQtI6gvlB5PLv/Kq64crG2dRhhIvQ0kcgLkVsjgtEKMX/68C45cE2k7CTcjuG0FS5GNAXhN7Uhf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:39:26.6015
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c82cc99-6f98-410f-d67e-08df5bac4b5a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E74.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5894

The global_enable_per_cpu kernel mode runs kernel work with the CLOSID
and/or RMID of its backing resource group. The mode is enabled on a per-CPU
basis, and kmode_cpus and kmode_cpus_list show the CPUs on which the mode
is enabled.

Add write support so user space can change the CPUs on which the
global_enable_per_cpu kernel mode is enabled.

Document the interface in Documentation/filesystems/resctrl.rst.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Use "global_enable_per_cpu" instead of "global per-CPU" in the
    documentation and the last_cmd_status message.
    Use rdtgroup_backs_kmode_global() to check the backing group.
    Fix the kernel-doc to not imply rdtgroup::cpu_mask.
    Use "kernel mode" consistently.
    Use resctrl_kmode.cpu_mask, which replaced rdtgroup::kmode_cpu_mask.
    Reword the changelog.

v7: Changelog update.
    Last_cmd_status message update to keep the messages consistant.
    Minor changes to handle resctrl_kmode data structure changes.

v6: Use flattened resctrl_kmode and global_enable_per_cpu.
    Fix the sashiko reported issue.
    https://sashiko.dev/#/patchset/cover.1787772750.git.babu.moger%40amd.com?part=15
    Update the changelog.

v5: Adapt to the resctrl_kcfg caps and active split. Use
    resctrl_kcfg.active.ctrl_mode and mon_mode in kmode_cpus_write().
    Use full ctrl=/mon= syntax in the kmode_cpus example.

v4: Empty masks are now allowed and updated masks are in rdtgroup->kmode_cpu_mask.
    Updated the changelog.

v3: New patch to add "kmode_cpus" and "kmode_cpus_list" to support
    kernel_modes.
---
 Documentation/filesystems/resctrl.rst |  30 +++++++
 fs/resctrl/rdtgroup.c                 | 108 +++++++++++++++++++++++++-
 2 files changed, 136 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index e6231aded406..e2d60e387ae1 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -725,6 +725,36 @@ All groups contain the following files:
 "cpus_list":
 	Just like "cpus", only using ranges of CPUs instead of bitmasks.
 
+"kmode_cpus":
+	Accessible only within the resource group backing the active
+	global_enable_per_cpu kernel mode (see "info/kernel_mode").
+
+	Bitmask of the logical CPUs on which the global_enable_per_cpu kernel
+	mode is enabled. When kernel mode is activated through
+	info/kernel_mode, every currently online CPU is included. CPUs that
+	come online later are automatically added to the group.
+
+	Writing a mask replaces the CPU mask. The mode is enabled on CPUs
+	added to the mask and disabled on CPUs removed from it. An empty mask
+	disables the mode on all currently online CPUs. CPUs that come online
+	later are still automatically added to the group. The mask must
+	contain only online CPUs; masks naming offline CPUs are rejected.
+	Errors are reported in "info/last_cmd_status".
+	Example::
+
+	  # mkdir ctrl1
+	  # echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
+	        > info/kernel_mode
+	  # echo 0-3 > ctrl1/kmode_cpus_list
+	  # cat ctrl1/kmode_cpus
+	  f
+	  # cat ctrl1/kmode_cpus_list
+	  0-3
+
+"kmode_cpus_list":
+	Just like "kmode_cpus", only using ranges of CPUs instead of bitmasks.
+	Writable with the same semantics and restrictions as "kmode_cpus".
+
 
 When control is enabled all CTRL_MON groups will also contain:
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index b1918bf6beec..d28b0bf6845a 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -457,6 +457,108 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
 					    enable);
 }
 
+/**
+ * kmode_cpus_write() - Set the CPUs on which the kernel mode is enabled
+ * @rdtgrp:	Resctrl group backing the active kernel mode.
+ * @newmask:	New CPUs on which the kernel mode is enabled.
+ * @tmpmask:	Caller-allocated scratch cpumask used to compute the
+ *		incremental enable/disable deltas.
+ *
+ * Enable the kernel mode on CPUs added to the mask and disable it on
+ * CPUs removed from the mask.
+ */
+static void kmode_cpus_write(struct rdtgroup *rdtgrp,
+			     cpumask_var_t newmask, cpumask_var_t tmpmask)
+{
+	/* CPUs dropped from the mask: old & ~newmask. */
+	cpumask_andnot(tmpmask, &resctrl_kmode.cpu_mask, newmask);
+	if (!cpumask_empty(tmpmask))
+		resctrl_configure_kmode_global(tmpmask, rdtgrp, false);
+
+	/* CPUs newly added: newmask & ~old. */
+	cpumask_andnot(tmpmask, newmask, &resctrl_kmode.cpu_mask);
+	if (!cpumask_empty(tmpmask))
+		resctrl_configure_kmode_global(tmpmask, rdtgrp, true);
+
+	cpumask_copy(&resctrl_kmode.cpu_mask, newmask);
+}
+
+/**
+ * rdtgroup_kmode_cpus_write() - Write kmode_cpus or kmode_cpus_list
+ * @of: kernfs open file
+ * @buf: CPU bitmask or list from userspace
+ * @nbytes: length of @buf
+ * @off: unused
+ *
+ * Set the CPUs on which the kernel mode backed by this group is enabled.
+ *
+ * Return: @nbytes on success, negative errno on error.
+ */
+static ssize_t rdtgroup_kmode_cpus_write(struct kernfs_open_file *of,
+					 char *buf, size_t nbytes, loff_t off)
+{
+	cpumask_var_t tmpmask = CPUMASK_VAR_NULL, newmask = CPUMASK_VAR_NULL;
+	struct rdtgroup *rdtgrp;
+	int ret;
+
+	rdtgrp = rdtgroup_kn_lock_live(of->kn);
+	if (!rdtgrp) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
+	if (!buf) {
+		rdt_last_cmd_printf("%s: Invalid input\n",
+				    is_cpu_list(of) ? "kmode_cpus_list" :
+						      "kmode_cpus");
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
+	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL) ||
+	    !zalloc_cpumask_var(&newmask, GFP_KERNEL)) {
+		rdt_last_cmd_printf("%s: Kernel allocation failure\n",
+				    is_cpu_list(of) ? "kmode_cpus_list" :
+						      "kmode_cpus");
+		ret = -ENOMEM;
+		goto out_free;
+	}
+
+	if (!rdtgroup_backs_kmode_global(rdtgrp)) {
+		rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu kernel mode\n");
+		ret = -EINVAL;
+		goto out_free;
+	}
+
+	if (is_cpu_list(of))
+		ret = cpulist_parse(buf, newmask);
+	else
+		ret = cpumask_parse(buf, newmask);
+
+	if (ret) {
+		rdt_last_cmd_puts("Bad CPU list/mask\n");
+		goto out_free;
+	}
+
+	/* The kernel mode is only enabled on online CPUs. */
+	cpumask_andnot(tmpmask, newmask, cpu_online_mask);
+	if (!cpumask_empty(tmpmask)) {
+		rdt_last_cmd_puts("Can only assign online CPUs\n");
+		ret = -EINVAL;
+		goto out_free;
+	}
+
+	kmode_cpus_write(rdtgrp, newmask, tmpmask);
+
+out_free:
+	free_cpumask_var(tmpmask);
+	free_cpumask_var(newmask);
+out_unlock:
+	rdtgroup_kn_unlock(of->kn);
+
+	return ret ?: nbytes;
+}
+
 /*
  * resctrl_reset_kmode_global() - Reset the kernel mode configuration of CPUs
  * @mask:	CPUs to reset.
@@ -2738,17 +2840,19 @@ static struct rftype res_common_files[] = {
 	},
 	{
 		.name		= "kmode_cpus",
-		.mode		= 0444,
+		.mode		= 0644,
 		.hidden		= true,
 		.kf_ops		= &rdtgroup_kf_single_ops,
+		.write		= rdtgroup_kmode_cpus_write,
 		.seq_show	= rdtgroup_kmode_cpus_show,
 		.fflags		= RFTYPE_BASE,
 	},
 	{
 		.name		= "kmode_cpus_list",
-		.mode		= 0444,
+		.mode		= 0644,
 		.hidden		= true,
 		.kf_ops		= &rdtgroup_kf_single_ops,
+		.write		= rdtgroup_kmode_cpus_write,
 		.seq_show	= rdtgroup_kmode_cpus_show,
 		.flags		= RFTYPE_FLAGS_CPUS_LIST,
 		.fflags		= RFTYPE_BASE,
-- 
2.43.0

