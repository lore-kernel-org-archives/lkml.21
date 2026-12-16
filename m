Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449818;
	b=WtTWQ+OR7WqpHKo0Gxnlu7/HRkKUiePMNmzC/cS+hYG04FuV49yS7vHL0V2UGCduNS/G
	 qr2xPJYPZVhN9ls9lhTJlF0GhLX4yC07EjD24SmmK7DzmVKD4fUfHEIniHK1I0CkGgE2E
	 atWvk3kAVydOnb6RnN24FaxuEXGvRxQK9rKENtLXkHIaAHYzHz3LLkFTLa+Tc1jyPtMCI
	 +LTxOpRL4Elg5MCEw51RL6G3sNUmWo6qnGicK9YUYTsmdoqiPGFvxi96MnTSRHvkodxpk
	 Ul94sQUGZpDZuYvHH+A6WH24jHynVWQlpoBuAwi4RvlSuKEqKinWgE+OGrkVtxkNJuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449818;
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
	bh=0sa8EorQlOeIv52s+acZcsvAgyDxs2MLeka51Ot+o78=;
	b=qduDtfRjqhC7POIndmmOdWdF5ac+fbwkdbloUd0s4LIL727Vaarr0A9fptA53Hirj02O
	 D2dneS5VzS4fuBSVCJneIbJhgC6lvpPyXNeSp4UuoHxXhsv6tkW4nfrd1HVFd//roRng9
	 tbk3e0Mw5gzb9VVWW/x7em1i6WAZOII/HvMOKhSEYO6uLg7wt5ek5VKy46vuBSs3JYS1o
	 GvOG88YEGQImisRGAq1Q5/GhwfVRCi5+e5ZAbjr9UWlnSdonNGf5klfsyjZvvtlJkDYkx
	 TupR/Flzm/rUQHQNqdvG/s6P9h6bO4ggdNR6/FiBvHno6uf7tzeF5nRR9Bc+1ajXCIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0ve7gNm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C42606A332;
	Wed, 16 Dec 2026 19:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0ve7gNm0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O1avUGJO719RuOoUENr0Y4EbzUA30p2I7txt97GmUg0WCudhPh8a9yRnze7i1tgrbi9wL005lhkHnklDC4OJ5vWjdRp47H87+BDtB3fUOZVtd+cjSKOcfzu/4rr6phDK8RKxKslUfWGblKbjWg4U4G8/IsSKUp17sy4S9/D613so4EAA7WtsYPIFftW+nfJj1PB6iruUyNDtjpLYJg28N+uo7taIekcAO34lzFf8Ec7BnjxnUJ+MT6H7N3t3/b+GVzHXCjwSEWENOumjb+bBmYi/MEzlSymD6qGLRc1GRTAmZjtnUBfai12m4r0V32MIP0KavcGprYnRsPQtMRRHxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0sa8EorQlOeIv52s+acZcsvAgyDxs2MLeka51Ot+o78=;
 b=OBe9bf5O/pJX/C91HVn7qqWFCOVK4Ey8Gj+bIFLbaO8S+WGMHgFMft9CUAavJMNMU72hjNx3KAH5KLKyyH98eajNzsX/4OP7+VPhqoZ5FCPcwJr9i5PI89U/fx3//WXLuSOQHe3heYzRocqR4iD3Z/AzA9DqGrO2xBKRoPC+iQDRfOb1jPfnwRPmnleFpMO71ei4Ccy4Sw+0zoQUPNzoeh8nh6mf2BlfbchBD/6vis7MbsQ6bUX1b+tgxmmhhdnRGhVT9mfOvSThhzsRyQzCqA29z63XBlvmuHO0beSeGjzxnWalvvcTq9Fr6I8+UfeU9lvD3KSQ+7bf4K+L3Frh8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0sa8EorQlOeIv52s+acZcsvAgyDxs2MLeka51Ot+o78=;
 b=0ve7gNm0cvAyH0jBtGDBStsmeUvM76tlD7U5ueKLSDDC/+Zh8RbQSGvsRtEuVEc1MZSDOqhm8PCAp85xKcNOfRZcqAlHN6nM2QQkjhwLFpqB9bVWqb7/ZZ/Et7WH8TRw9oBQRinp6v12HvAP16nq8OWAsVUCtB0q6x6hloUtpb0=
Received: from DM6PR01CA0013.prod.exchangelabs.com (2603:10b6:5:296::18) by
 PH9PR12MB145095.namprd12.prod.outlook.com (2603:10b6:510:415::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 16 Dec
 2026 19:36:51 +0000
Received: from CH01EPF000BE94F.namprd02.prod.outlook.com
 (2603:10b6:5:296:cafe::a4) by DM6PR01CA0013.outlook.office365.com
 (2603:10b6:5:296::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:36:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94F.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:36:50 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:48 -0600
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
Subject: [PATCH v8 11/20] fs/resctrl: Add support for hidden resource group files
Date: Wed, 16 Dec 2026 13:33:44 -0600
Message-ID: <351166930f93e1e3d8f11ae4e6238ee6c02acf0b.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94F:EE_|PH9PR12MB145095:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d125f9c-04ff-46b6-77be-08df5babee53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|7416014|11063799006|56012099006|5023799004|6133799003|18002099003|22082099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pq2+Sz2ZLb0+ikxuAzR40cmLTx0UJm41ZTvPt3VxQOjbhFUOtjYf7K4tda1T+biTkC7t9R4LxSdCUXk+jfKh+VBuzzM+MPX7VX8NiALr2U07QR8EAcVzLiDbinM6MD8/1qlFluZYSii1EvAwhQe7CQE5qygr2/ASUljKZN1OuT1Ej9MFKdiIGzBlhW/putw52JBszEfiZq9YH1bY180bCDrY//4Mua0pYaFsv53wsMAtfMynJnWCM5tEo/owm5aWa+u55ZL3TrbO+E70NomQt/puUnW8l9cHOzToKZeOX0ypjDDc44HlBPcQwKyaGZFztxnX17zyo/AGEZLs9SBxsppyDbPUFpaQUcNAAbiA9C+vDIRXzzymjXiRlFwwAFaqOOyuuGJLfDAe+c+nLSFyHHfEPv078BpH2O92gwcTQo03F3kPf+7Hzd0/AKZIOZAzBUxArcjaf+A7hpLPVgKiLqSZuus6KM+wwV/CQuLCZ/7vPjkMbbnv6TnSv/vh3yFUNuH9g6QW25krE/GXhhUIDmrShoDTTEnyNqIAVyMQR7+wzGNKTQDff0CrwV1JRBzsH1CoUyHHFBED7Z8GZ3yt1lJvtWsqTYsI0ZMf+jnF1amj6HFKQyVQSz17JMNB+HpF6lDkNfOpQYkNeqBJyI/f1Q6KrtPtHx3ALUwP/OHCWYUmnu7wNLVFE1noFP8wt6b/eUc9Z1yBL7UIbtlcXy9iKA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(7416014)(11063799006)(56012099006)(5023799004)(6133799003)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cTCJ6K21ySNoUwT+FlswNHcUBufVqFQ0FA79rqDXt82KVJC6ec6HUK0A7dEfcORgQRnyxKD7cIEIVKr7b+/nDVx0RwCGVmzAswgF4nE+h+Vmz/wEomR0NYvZLGSngDrgdXXeijQhwFCOTkT/ekgdfN4tzfViNpzxYnmFQz4rWc8HIfvJIhnOxueiye/1eEJUqzbL9vkEncuP46t7jBA6Gr4ZH/ZI+HsFxhchfdNVV8pfTCCB96/+TehGwR9G4t+td7vrJ+fY4TEdQR5sQNKmMIfybC790lF0818U6mViSqncMn52XxIRg6f0k8XEAO3FPbtSvGAKK1LlDylYnOXFRd77xgQ6bkcyUdCPACxLZc/E2yZLmnRcyu1pOO1PtdO0k1wpNxozIg4havAuQIL5jxrXUoclvKL2n/DiVItLek2JRVmQ6ZDC5FGsFg4tVJTo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:50.5048
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d125f9c-04ff-46b6-77be-08df5babee53
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB145095

A resctrl file is visible to user space as soon as its resource group
directory is activated. A file can only be hidden after it has been
created, as is done for the info directory's BMEC event configuration
files.

In the global_enable_per_cpu kernel mode, kernel work running on CPUs where
the mode is active uses the CLOSID and/or RMID of a single backing resource
group. The files needed to display and modify the CPUs on which this kernel
mode is active are only meaningful in that group. Visible in every resource
group, the files would return errors when accessed in any group other than
the one backing the active kernel mode. Creating the files when the kernel
mode is activated, and removing them when it is deactivated, would add
failure paths to kernel mode activation that showing and hiding existing
files does not have.

Allow a resource group file to be marked as hidden so that it is hidden
when created, before its directory is activated, and is never visible to
user space until resctrl restores its visibility. This provides the
foundation in preparation for kernel mode support that shows the kmode_cpus
and kmode_cpus_list files only in the resource group backing the active
kernel mode.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Minor changelog update (Reinette).

v7: Updated the changelog (Reinette's input with minor update in second
    paragrapj).

v6: Removed resctrl_hidden_files_set_visible() from the patch.
    It will be separate patch.
    Re-wrote the changelog.

v5: New patch to add support for creating hidden files.
---
 fs/resctrl/internal.h | 2 ++
 fs/resctrl/rdtgroup.c | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 68a3fe65dd0b..d849171ca5cd 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -283,6 +283,7 @@ extern int max_name_width;
  * @kf_ops:	File operations
  * @flags:	File specific RFTYPE_FLAGS_* flags
  * @fflags:	File specific RFTYPE_* flags
+ * @hidden:	Hide file at creation; visibility may be restored later
  * @seq_show:	Show content of the file
  * @write:	Write to the file
  */
@@ -292,6 +293,7 @@ struct rftype {
 	const struct kernfs_ops	*kf_ops;
 	unsigned long		flags;
 	unsigned long		fflags;
+	bool			hidden;
 
 	int (*seq_show)(struct kernfs_open_file *of,
 			struct seq_file *sf, void *v);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 0118933be629..cb736657e75c 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -314,6 +314,9 @@ static int rdtgroup_add_file(struct kernfs_node *parent_kn, struct rftype *rft)
 		return ret;
 	}
 
+	if (rft->hidden)
+		kernfs_show(kn, false);
+
 	return 0;
 }
 
-- 
2.43.0

