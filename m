Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449939;
	b=i9VE83iZBoj/Bn7toQRjlQ/QTo9svKFvRAd62az8n2/gyVLIYN+2crOUbkmaEJ1OE5fB
	 zBdWYThDM6MqzV0S6AbE0djvDhnNfLULyXA5ek5+l4s3atC24aT3wgwVe8YUPKXryIGIg
	 KSlgVEaFNZfcfWWO5OOzFiYmzGVF4BF5qMJPoBSfr7VOkYJCCyCJDn+p6u5Ta6CE+C8w5
	 7lMFMvK27UVWFKEWVKeiN06Z1TLrhNRQaE0t8/nU+6W1TGhsvczwtJXMR0rV2TacdNura
	 NyRSNJ6Iz+WjzUlsr7er65EZlEqwdvTwgdPmFwFPkt14FqSIgV57Y121U2aaYNDYRiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449939;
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
	bh=dD1A7LVQSOTuEWDWicZ7T7xrGIlki2LdSFOg1pZSVFs=;
	b=QUQBIlcLf5TXUsMkZRmEkh6XF03WPrNKJiLPVCi5OK435/X8xkqbPoH9T4uCXI1CSnBY
	 FmG/c60CybXWP1gnnlY3r7TUnXnUycY4lZbC6FXnIrj/VnXrUZ02IQHA+ZcLB+cRZWRy5
	 7uaXpxalS9LNt/jNBiMwqEFeAiGWwTexsRUywyCINi/z7yLRHEgJPLXuQQxRuTr1TetJp
	 NZDDIbBbpN8EOdj5Sda+Bg+MvlXYymbXWpQMNRCJXdj2by06b0aCL0gx2RS1kn1r5YOF9
	 TSg3dDUUtwaYHkAShyxIhyTTbwB/w5rCUwW6g03oxgxsnYqd4Wy8yJjrTn7c3f9ok8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5l9QtzlB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.70
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011070.outbound.protection.outlook.com [52.101.57.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD15606A31D;
	Wed, 16 Dec 2026 19:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5l9QtzlB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YSGrgz2Fv2OoF/VR1ROrXW4MKsIFXn481ub3j8ozJo1+4SJaRaQz3Wmi99M0WNZB+u3lOrnGc8BFMBRivK02NXJr870Yk2OT0qR2ukTlrxbsMpDTBEpEMcKgCp/jzgMjnDIeGRdgOoL6xFoUGRJiXx1FymxfhgxAtp3l3K8ZrMrvT0dVOPkwLPpYGZoRd7Dpao4ap+RlCkGquQw8E0wyb2kS1g8HZEWTF/Tu7mR+zfkGaNZBJ45qkYJC2FyP7l2GiVvx/ni15FFaUwtAxTRBBdUWoVLMhLFXvjp3cAIDU4GIT2JP0wIFb7aw/3067hUcpIyUSvUi9Ammo6txrI++zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dD1A7LVQSOTuEWDWicZ7T7xrGIlki2LdSFOg1pZSVFs=;
 b=n0HTfbGW4rn+EhZ5G+gizTLSNj4e0kJl5XyIwlSg+m60uYxYNSlSXtz3gRe0+g5aK/ALr12a1c7vsz2qF93TtlkSnsdgeBRVRLC3v5jH9kdeJgllVfyMyYi2Pk4LXCJV4yvVUxRCErQUmLtQGWHWFDGOXwlNxWiKwEcgBjymeLpUvoMlOHOKfdXzLEXJLLK2srnmj0A5Ig7jTD8fO1xzhVjVnV00Pu2hqNA+x2B4exHY8ueCtMuzEsSvCEbMPebMrqv+hBRVI2STRZ6M5B2FZ1NFpKE2YEFLp9usfFAaa2oV75LkOUTDNBP7f1S9As3MbECqUmEzRs8E0Z9OD/NyDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dD1A7LVQSOTuEWDWicZ7T7xrGIlki2LdSFOg1pZSVFs=;
 b=5l9QtzlBfnS5nEaKdnKFqk+c/Wa3/pgEPuHX+Q7wIQNeQSE55Crak9z8gcIE7UBIdLTHD0z1oUSrdPe3a3zrPXayoaz/cSZ1oq5jPMQ+vqv/+MesrXGi9kbfPXfSL1Ut3MoFfG8aZyFkw9Q1rLaYeqiRD2NrS0eByxfobWwlAeM=
Received: from DM6PR06CA0077.namprd06.prod.outlook.com (2603:10b6:5:336::10)
 by PH7PR12MB6394.namprd12.prod.outlook.com (2603:10b6:510:1fe::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:38:45 +0000
Received: from CH01EPF000BE94A.namprd02.prod.outlook.com
 (2603:10b6:5:336:cafe::50) by DM6PR06CA0077.outlook.office365.com
 (2603:10b6:5:336::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:38:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94A.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:38:45 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:38:43 -0600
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
Subject: [PATCH v8 17/20] fs/resctrl: Reject mode changes for groups backing kernel mode
Date: Wed, 16 Dec 2026 13:33:50 -0600
Message-ID: <4556fbf2acbdfcaa601ac91bf0fced3085f3c57b.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94A:EE_|PH7PR12MB6394:EE_
X-MS-Office365-Filtering-Correlation-Id: 156cad58-3ed2-471c-2662-08df5bac32f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|7416014|36860700016|23010399003|11063799006|260925022911599003|260925021911599003|18002099003|56012099006|22082099003|260925021311599003|6133799003|10067099003|13003099007|261102123227099003|261009223027099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	xcQ/qC+lsQqLelWsdIU8C0gI5TJ7DCMMzi/g5nbBdw7k1iPEndtYlLzJ7cEmVmrfMfh29dkekRUy8jMHJ0DsjNayfMMs5QZ4tE/kL++LyKB3Dnr6xThIx1UuEC1NA1EkPS4041NYgkECw8H9Rma4JdB9A7dxK7R+zNtAeD9Vh+MHqSiKl2VC5kxSC6Oh1mjVzg9Emv+YCdGuINRc+Inn+VW/o4ZwqVzdCK7CYS9xdLsq7zKkCTL/a07uo5HDakixfqNP6l+aOAJdhhRrL7G8QFYoDZMU3qDSxjXPtHHM/DoNwMqJo1FXRSdkKzP7zmf/sSbSFQZTLotDGP7kVMKOnB1IDMbpPZ8BhvY52UmLEs2l03irXZZNqTlW5V6UfuDBUR0c/uUAeS0ZMe+Pp7zVYr+wb5HOAk0irvV/g8mz8qMclr9XLj0SJihRPFqXTfF0+nnnxoAKXV76Lv3X9ZwMeu9yR8Qnizd/Qu6j4bUbhPW7rb7L05hT8nXEnfBnQMi0tDqZrvL7P7X0iXg9/OMX1w+2sqaFg9scZyZLZrpbnnU0A2IJhtctp40+d1jXtgkP2CHYsbEC+K7SRGA+mxt+V5TmMnmdxSoo7kq8Po3PFJCqo3qRGizcZl3cG+lQwE89SVsECzTMitVdo1dWSrG44Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(7416014)(36860700016)(23010399003)(11063799006)(260925022911599003)(260925021911599003)(18002099003)(56012099006)(22082099003)(260925021311599003)(6133799003)(10067099003)(13003099007)(261102123227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0j36l42H3xO78CaBke1yXzBHk7XL4tWKosBriPhxlnfQuGh0Cb7ifMY8y/aVBEfndqAb5g+haPIvQdajepcfMKBtbb6XxChLzpRa+OsSkpCYCugrn8mTwNxvv9yeWLGwc0h9h6uO0H3myrdTAtR00fcUNJmgYDDWRoMTRD5tsO3O9bCS5T91SDcJqIYxn5wO+8H/A9vPEGni8sil6qetWL8jZf/gNhkfbh+aYIXqSRI2zEzgXdBI0t0CqXSQVUHYoSZo6xD6JZcvBi8GNITCmwtAcu36h77wDrhakgj/fGl7yilXZuJcZxoVUUCGphXlG9Tn1+3dkZjGTVRiUHnpMcaXXJn3dMX3OkMoidzmv3h84GjtD7yijJXYZlqGqGGutoHPmQIUq8JBUmR0py8uRvgn2Q+XidD2Ru+rcghCAJrB8IWkxd26x2iTiaHe/YVe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:38:45.6414
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 156cad58-3ed2-471c-2662-08df5bac32f0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6394

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
CLOSID and/or RMID of its backing resource group. Since the CLOSID and RMID
are shared with the group's tasks, the backing group must remain shareable
while kernel mode is active.

Reject mode changes for a group backing the active kernel mode and for the
parent of a backing monitor group.

Also reject reparenting a backing monitor group, as it would change the
monitor group's parent and implicitly modify the active kernel mode
configuration.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rewrite the reason for rejecting mode changes so it does not depend on
    the shareable mode requirement.
    Use rdtgroup_backs_kmode_global() so the checks apply only when
    RESCTRL_GLOBAL_ENABLE_PER_CPU is active.

v7: Changelog update.
    Moved the patch after the kernel_mode modify interface.
    Added code comments to justify reparenting.

v6: New patch to fix sashiko feedback.
    https://sashiko.dev/#/patchset/cover.1787772750.git.babu.moger%40amd.com
---
 fs/resctrl/rdtgroup.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ef41ab887481..e2c9b38f9bb3 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -2046,6 +2046,24 @@ static bool rdtgroup_mode_test_exclusive(struct rdtgroup *rdtgrp)
 	return true;
 }
 
+/* True when @rdtgrp or one of its monitor groups backs the kernel mode. */
+static bool rdtgroup_has_kmode_global(struct rdtgroup *rdtgrp)
+{
+	struct rdtgroup *child;
+
+	if (rdtgroup_backs_kmode_global(rdtgrp))
+		return true;
+
+	if (rdtgrp->type != RDTCTRL_GROUP)
+		return false;
+
+	list_for_each_entry(child, &rdtgrp->mon.crdtgrp_list, mon.crdtgrp_list)
+		if (rdtgroup_backs_kmode_global(child))
+			return true;
+
+	return false;
+}
+
 /*
  * rdtgroup_mode_write - Modify the resource group's mode
  */
@@ -2086,6 +2104,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
 		goto out;
 	}
 
+	if (rdtgroup_has_kmode_global(rdtgrp)) {
+		rdt_last_cmd_puts("Cannot change mode for kernel mode backing group\n");
+		ret = -EINVAL;
+		goto out;
+	}
+
 	if (!strcmp(buf, "shareable")) {
 		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
 			ret = rdtgroup_locksetup_exit(rdtgrp);
@@ -4974,6 +4998,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
 		goto out;
 	}
 
+	/*
+	 * Changing the parent of a group backing the active kernel mode changes
+	 * the effective CLOSID and/or RMID configuration applied to kernel work.
+	 * Reject such moves and require kernel mode to be reconfigured explicitly
+	 * instead.
+	 */
+	if (rdtgroup_backs_kmode_global(rdtgrp) &&
+	    rdtgrp->mon.parent != new_prdtgrp) {
+		rdt_last_cmd_puts("Cannot move a group that backs kernel mode\n");
+		ret = -EPERM;
+		goto out;
+	}
+
 	/*
 	 * Allocate the cpumask for use in mongrp_reparent() to avoid the
 	 * possibility of failing to allocate it after kernfs_rename() has
-- 
2.43.0

