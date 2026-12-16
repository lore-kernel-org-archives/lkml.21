Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449770;
	b=YouHAQSp/rcfNVug5rh7PyN9VHEZVzo+6e9bmMu6+rcSCi8AFPIhCynOvNeVYFAq68kz
	 snxTL8Tz2/QfJkHqQTsj0H+Z2yoC7/amqdDbfJ3jniF1QfQxdQxchwPWNoFTBFKf7pJMQ
	 eYZBuPFOha44M9qL64pg8/qdbf+ZqvQRxuIY9c94oENX746XsSJrL9GUhgPPh39Yey8mb
	 ZV5sWacupUIP5PbKa4P/Iwclyc3SnG/RSYyHAgNKxrchMeQG1hnfyuyggMBzI1mGOm4qU
	 Q1CRjUBoQanm6KgWiZ1MBzLQRWeb5xQtPC+h1qOK+PoTIQ5VpPTgvY2KiaqwFnk8I+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449770;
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
	bh=wPo3AejSTGAwUBJjffRJtl9zEsSwJzjA3tDOWgqTVHk=;
	b=OMobHWzXZb15OsqSXVmiBj6daNWQe4+m7wNPD7hrv5WdNVu9HIEpa6sTV08sC84rGACD
	 ThYlftsq7/MY4F5KqzJrFtlfNYL1xxCAlRJ3uh1THb8Mfi3RAprkF2v30zSPJMPZ7R7ww
	 s4/sQktJC2eSLpBcHAiTL+rq8wRZd4qWR4k3CXXDLy/x7EjoMOqgMGNTfd5b0V8fJIMrh
	 QYXT0y4JfB2CWL3TAq/GMbWGBluw3yRKoYjRmX86EUUuNbHFIPtDMBwB8upsXnfVxiR6a
	 MJGsqk21yOBPqcb68ewGqtX0fNGOYx+Sp/vi7Oz3bzVWR20zH40syhJTudJubvMHW6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rmlszu7L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012044.outbound.protection.outlook.com [40.107.200.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32504606A31D;
	Wed, 16 Dec 2026 19:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rmlszu7L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qsVu65wUnE6G+xRXIfgKy82QufbUWF1Q8vPkPcN9J2Y7Gy3YFhEv0bytFd9Ock09+9t2d7ooBkAJDqqebVb3pyWXJHPs5fJsVlLk5jMcytaanuZUCcmq0ISApEAM7+w2aFDHgxjXwqRH0WrH8enlja5PRAyhcBrs27IB/5hq1hdd4mXtw/v0Yhh90qx8+zjg4y2C0EdIlK8LMcKaiHpe4AN0nGRKrmZeKmGYbuudFshwe2yH46n91Sq6sCkxmHoKsNWWW9BA+bR8J3Gyrr3kZ4+H035dEbkh4I9SsJzpplkNwyb5HGKzmZJ5aV+g2QW3gxsJ2HR2oL5a3h9o00jjjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wPo3AejSTGAwUBJjffRJtl9zEsSwJzjA3tDOWgqTVHk=;
 b=tNIs7UH35qVkVtE+gJfaJjS73F0m7OjsM/Smg0vOa57uw8a5M8v5s0Rb4KAYyM+TUEhdBsWErLsLRAMvWmvbRJSqJJsOMMtU+x3yOta9XAt9kDDGwKn0vZ1qE1fVSuH4L+gzs8zW4tkmYAUL8WnYxsA6hcNNK4oTJhsPYp53vmMBbslji1x9sE68aBPfswvSjrXq88iE/0hq/78MiJm1kgfZOP/SilU8fj0zMiPqLuy1PwDB4yDzvcf5msTT8CnIH411+TJ/KCkr0cp/pmZ3HQYnzKPnc6V+zaXAikhab0JOXT6rJ8Zf7VBXIaHFgvHj8E9POSeqwu+tJEK/SPiQ3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wPo3AejSTGAwUBJjffRJtl9zEsSwJzjA3tDOWgqTVHk=;
 b=Rmlszu7LSe0ofx8VdIwM/B3BUB0E0qYqc/YlJvbTgzTcRs9ujvZdjfEyWDOtlu+VzWMOeMGjEBZpjHpy04aDENwtWxEuO9Z54gArqhvflj5/5eZERbw4sqRyKvmM35qn/dGxZAzDmowyFX31cQRwyQYNrVX9sUKHh1Mx2ZhwE8s=
Received: from DM6PR01CA0030.prod.exchangelabs.com (2603:10b6:5:296::35) by
 PH7PR12MB9255.namprd12.prod.outlook.com (2603:10b6:510:30c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 19:36:00 +0000
Received: from CH01EPF000BE94F.namprd02.prod.outlook.com
 (2603:10b6:5:296:cafe::55) by DM6PR01CA0030.outlook.office365.com
 (2603:10b6:5:296::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:36:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94F.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:35:59 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:35:58 -0600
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
Subject: [PATCH v8 06/20] fs/resctrl: Introduce data structures for kernel mode configuration
Date: Wed, 16 Dec 2026 13:33:39 -0600
Message-ID: <cdde6a5cc7eeddfdddbb6bc01c20c864723d488f.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94F:EE_|PH7PR12MB9255:EE_
X-MS-Office365-Filtering-Correlation-Id: bf24065d-00b7-4a1a-32aa-08df5babd02f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|7416014|23010399003|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+WSiBQckkZRZfG+UPHvJtFVEe7GjiPnIJmCTkUhErB8+3JZtAuJeYeyJpE4IhutxlAwzRjHisBMpiq2B8Dan5PMiT75Fkn/sQcAkJ29oLverwyVjNENaVH8Ni6SSoLK65O07SEY+nTAE0ul9mbEN9KcNvijOtp1XnrF2VPyl+xLTHrb4fnqFTxWw0gAteqbdbFNIcnThmbMf2XdcR+M0AzhZNpM1+rpj/bk0wIh9W4YqdfSv/dj8ilSPiWRfwI1woMYUHDsmpLLg1ZoEBV/bOPLeFOU0QPWyOX5hnOKNav6ocIVv5LF1Dq4OQNHWJw3d7H/+hBfqyOPBFJ67cbTgxea4fKXbqitlm6eAqLOKNIYAm3EgDX8H19lllErPU96Q2/WEEf9S7eU/iKvBQ56PEcxJcNP9tRdsmZ2Tqh/wXcy0cV6gUm3jlISDNs5NaqvbtLy9T2xhuwN8rqmoMFmqo8aZb8YutX/epvE0BOXnt2ErsZr1ipKzkLavXUhW7R1dc9kG+a/wVypf/Kb/HpZywpmaxwf0TeIWQMcKnGHnZH9Z3qMisRvv59ktWliqGVzD/7wNEDxNtd1vZnvB0FkbFVTolr5qu1vDRhIyaAq6ah7IC5owuuWV58RRLC/WicekgEagIpBJn6iCiw5PHEGwEA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(7416014)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wMNss5dNiFAgEiT9DzcX/tExgzx5p57onfZJ4T3SqJXMBRVmtNMwHuGKVNHTCX8IrYcMt8LWHYt4XdFHo9a3FXXBb9lANAuhvu0i5WUD9emeBZcBpP9GdofH2GEnmxVqT/YTwQt+hIA+0DJIgJWvdjc3YaUDFV62KVGxfWBYYTj3nTbKHVT4KlSepK+6PlRTS4L+CcC08V8wEkHyS1czk7ombt+WhBk01ZZUabHX8ccO1z9v81MOGjooJSNSX2WaDxg9kv1g3LApeTQ3zzBv71NQ1RNkl7PMjTEawZKImve5fmoTFlEQtIHV/JBX1hx1FkcT6/on4/WKduri1tXBdfGC1SNLOqmHg1PSQkt1mZIWSb9juXf2x1S4RnxuW7gxHozVpJaaQZpwuFlLjB6oHX7LnovbOmpTZff3isAHAW6QqaJmSKYTDab0YhXZJhgt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:35:59.9626
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf24065d-00b7-4a1a-32aa-08df5babd02f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9255

The resctrl filesystem needs to track the supported kernel modes, the
active mode, and whether the backing group's CLOSID and RMID are assigned
or inherited.

Introduce struct resctrl_kmode_cfg to represent supported kernel modes and
their configuration.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Updated code comments for kmode_state.
    Added cpu_mask in resctrl_kmode_cfg data structure.

v7: Changed kmode_sup -> supported, kmode_cur -> active.
    Updated the changelog.
    Removed resctrl_kmode_init().
    Updated the code comments.

v6: Drop ctrl_en/mon_en and use resctrl_arch_alloc_capable() /
    resctrl_arch_mon_capable() directly. Flatten caps/active into
    resctrl_kmode_cfg. Rename resctrl_kcfg to resctrl_kmode, ctrl_mode
    to ctrl, mon_mode to mon, and k_rdtgrp to rdtgrp. Comments describe
    the objects, not a member list. Rewrite changelog.

v5: Replace per-mode registration helpers with a single resctrl_kmode_cfg
    structure. Derive ctrl_en and mon_en from resctrl_arch_alloc_capable()
    and resctrl_arch_mon_capable() during filesystem init. Update code
    comments and changelog.

v4: New patch to initialize supported kernel modes.
    https://lore.kernel.org/lkml/737a4228-52fb-4583-ac64-8efe79c107e6@intel.com/
    Changed the kmode_cur to enum resctrl_kernel_mode in resctrl_kmode_cfg.
    Moved the resctrl_kmode_cfg to filesystem code.
---
 fs/resctrl/internal.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277dee85..68a3fe65dd0b 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -314,6 +314,38 @@ struct mbm_state {
 	u32	prev_bw;
 };
 
+/**
+ * enum kmode_state - Source of a CLOSID or RMID used by kernel work.
+ * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
+ * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
+ */
+enum kmode_state {
+	KMODE_INHERIT,
+	KMODE_ASSIGN
+};
+
+/**
+ * struct resctrl_kmode_cfg - Kernel mode configuration
+ * @supported:	Bitmap of supported kernel modes.
+ * @active:	Currently active kernel mode.
+ * @ctrl:	CLOSID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
+ * @mon:	RMID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
+ * @rdtgrp:	Resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU.
+ *		Points to the default resource group when
+ *		%RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
+ * @cpu_mask:	CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
+ *		Contains only online CPUs. Empty while
+ *		%RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
+ */
+struct resctrl_kmode_cfg {
+	DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
+	enum resctrl_kernel_mode	active;
+	enum kmode_state		ctrl;
+	enum kmode_state		mon;
+	struct rdtgroup			*rdtgrp;
+	struct cpumask			cpu_mask;
+};
+
 extern struct mutex rdtgroup_mutex;
 
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
-- 
2.43.0

