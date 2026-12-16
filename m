Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449864;
	b=sHBpb335SVMPGTiHQbhvxpI0NQdAbA9wGvgx5HbU+bNak2EhqtiLM9LuK2yUL0MDpDhE
	 auhcUuzPuAf/+41v+6pxnAfSwUAR+ibvKx4pcG6dy0jBd+9j/D93VUG+gwiLMqI3YpJ9H
	 wgoTHNe1vg1Qy2E21OMy4/XXpOT5DgAM4Xn5KEk+/EeNhLpvHg97DDE0d5YTB0HST2z0j
	 KM1xizj8cD1xqUXKb7BvLOuNBQ3Cn+Pr2mEFyjpsGdyT3C+SfgRJ8lsEffL9V1FlZD3cm
	 i2l8tJOx49FOl1G9v4m8i9mQxlKuV6C+GbzV3Iqcw0F1+uh849Hw3LWrJMYFDyjbsZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449864;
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
	bh=EQiSy7sPrskXT1vzBt2o1wNeN1ZsNBPYS74X+BM2H7I=;
	b=pC3Y9WXREXOMrL28LyBfM8cOVdHWs4m/p/8B5EJNVu2A9GjDOOLxvBRfDY52oYXITAm2
	 jFhs3uHW2VFd0TwL0DKNOb01i3a+DSPIATfAH8EOhx86ql82z/6OgKUZzPN7DPtLxKc/U
	 DDSIHwX4NtUmtAOrIXNgGkoQENRsst8GUarBe5pvIPFNMMGObcri94AEe9QoF51IgUi2e
	 e5m9A9mRTSYmU4rdXTHVQ1tkvh6F0F+PHSI4shfC2R4UgjkAZLLOVDLJdZcZW0xeyU8yb
	 OmQKP7Uw14znD+zN0muysD8ErxHa01+eVVC7uAWM0NtXxyzaPn0u1cMZavdHIS42yIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ChV21Lnh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013046.outbound.protection.outlook.com [40.93.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4593D606A31D;
	Wed, 16 Dec 2026 19:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4593D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ChV21Lnh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KoAqNJEaJUGH5P8yC9TDadkhDYo8V0jkEv4GhLyvzYKbL5RhHQQ2+zySXGZmunnU2i/4S0MZ/6cSTh/Yr7eIE0eeR7hXeHQVtBft6yCKbCpATeOjQyxu8207akLYOXP0Atp6Fvpt6jXkYm6ngaXs6VK+HuuBxEV6rnv7ORk4DHXZ/AgH6kcH2QZXRss3NdlE+l5syuvNJMaGROTN4AFwsaNuITNEVefu/DLp2hHmLy3+QRMrtal72hpQko6iVVNnrQZusoNbpz2hQLwQZD5XI5vfoqcc8s1cHFsGtoWU4lsgGNJQsR4YGbTRSeuWBxZEuDK1jIM5jTwPy+njLrU4bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EQiSy7sPrskXT1vzBt2o1wNeN1ZsNBPYS74X+BM2H7I=;
 b=BIslYLmjA2mzO+pNIWSv+H9M/NaYY5n2kvcDweTXy1HtSPMQ4qJZE7ylIlSLLrzmvR10hNjsxJbE1+BI78/NhweNmtbN4Q6tfPbSWwI47jw+xw9ZBQJblwmbEI4mTxPEyRQJz63ZRYh4oKkdLemq7ud/uCTa6Fq+9UpNZ4uXm6hseg0Pz6B6ULoS76ODSN9PpGqbZP0g52xYqYjz1ikpQpw4FRKMeo6fbcEF1u3VZLC7e0ofnQXF7kyyO8WP7gBaNUVno8JLAsQkcNiR0oSKQ/nmnEXJoKSdT7jZraMzr1MzM5hJNx64jDcYzn3y8wZcV5s7klF0V59jiN0uoiq9Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EQiSy7sPrskXT1vzBt2o1wNeN1ZsNBPYS74X+BM2H7I=;
 b=ChV21LnhLOZ4dciiBrKfz8oUq0+w4oRAlOjw0hY2SpQB7a8bOlN+UPqhttlxhHwbcAJ8fcvP/5vUX6nwZjWcGsNnC0gnFWHAaMbRYfZex106sb/ItEOG+4wSXQwsK7UZjd7nQygPgRsSxok8Abz1DzZhIL3mdKdXvF3Spjr7WH8=
Received: from PH7PR13CA0017.namprd13.prod.outlook.com (2603:10b6:510:174::13)
 by MW4PR12MB7466.namprd12.prod.outlook.com (2603:10b6:303:212::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:37:37 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:174:cafe::2f) by PH7PR13CA0017.outlook.office365.com
 (2603:10b6:510:174::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:37:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:37:36 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:37:34 -0600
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
Subject: [PATCH v8 13/20] fs/resctrl: Add CPU hotplug support for kernel mode
Date: Wed, 16 Dec 2026 13:33:46 -0600
Message-ID: <4706956cd63c79f6421b542ac4959def58cfa77d.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|MW4PR12MB7466:EE_
X-MS-Office365-Filtering-Correlation-Id: bcf9df09-7eef-4552-6a90-08df5bac09f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|7416014|376014|36860700016|23010399003|5023799004|11063799006|56012099006|261009223027099003|6133799003|13003099007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PHOzxpmFGqj+03lfotslfUupxw5ZRXkR1gnZY5Wvlc3Wx8SuZLB59cnF3+LcxIqVAcCOGti2rfG5ST44NtZbboGdWrSJx1BTs5M6vALcUUFJJV6SDiYjlb/uWic8oGdh+lxl6l+DQP8wnCXk0h+NxqYu2jRblYtQrprAzd1sH8sThxnnCaETXEMJuzOihuN21Ltyo1a8nS6BWJus1/Mkhwc3GVsq2WZiURttsmBrhuwe0TmfJYttscyjCPT4SxHfpvvM20kvRv06EwiL9BRvRc0xFDiHGBLqePLtrXT1yqVb0e1y1bhDakmo2AhE3J6pVLe+aqUljkr0weBnL0+GX0rnJJbEl/ar6FiCk193KZmX7zd46Q3yv0nAX4mgepBH2nJHeTpN3FPDP4L6Zqs/ZmoNzKaV6ofhWkqmdyUMTjd8M+MVEiH2T9lbf6dNX94UCXb/R5lHPMMLSgcHDwQkpiNkg6cC6FY+h5zA7RXPThppdVKGL2vIdpgAamexV5D2G4bqK7XYg5bYlY5sKkCcqSWdSTt3hLlLdKaIAystI+oxxdeTr5k8ekNaFsLOzDSfT0MjI8yrf1NmKdhzVoTZ/ixqUAE8wPDgocLFxE0xckPbU9sHauTiPlUjD6rHb5xiCFzJbKdwoxBFklOfYnC0lA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(376014)(36860700016)(23010399003)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(13003099007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2hmF57AVb+3oiFjs4EEwHgDR1SQ4OCarYseU484ReLgVwbmIJ/CEF+FpE0oPTx1WBGOyrccuMzNY68DCAqC2+5EsDnJ1sgEQ5tP+j3CN7jIcDhDNGj2xOHP++ymDS3zMGAJlvNcq4/Hs/vJ1e2o7FG9KLg86ICJPegQBB1nCa207MRk+JqxbKq+vQAW/mo4uLVyxQ/8QeMXzwwPIPKO8X26CuddFpEy8eWIFy3/txmY7paSTKRfsxr5aKw638B4dVK3s8kQeXDP5zJuKRkWwzWDEPrdu+X+cADjSVLipFs1JxCF2h9AR/wgZU3D83GCAKqq7g18iiJQnL2V2Bh0XJ+Rpxo7eq1plPmS5chOsROD8cSqwkvjf+R5ex0vvUMWrUISY8CdwFugNtw74Y2ZxlQFXSsfl9Z1RiAJY/BDCATtwSm4qzz+dH682f2U9Zmt8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:37:36.8404
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bcf9df09-7eef-4552-6a90-08df5bac09f1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7466

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work on the CPUs
where it is enabled with the CLOSID and/or RMID of a single resource group.

Resctrl tracks these CPUs in resctrl_kmode::cpu_mask and keeps every online
CPU in the same configuration: all online CPUs hold the current kernel mode
CLOSID and RMID configuration and only whether the mode is enabled differs
per CPU. While the mode is not active, all CPUs retain the default
configuration, with all configuration values reset.

The mode has to follow CPUs as they come and go to keep this configuration.
A CPU that comes online while the mode is active needs the mode enabled. A
CPU that goes offline needs to be removed from resctrl_kmode::cpu_mask and
returned to the default configuration.

Introduce resctrl_kmode_global_online_cpu() and
resctrl_kmode_global_offline_cpu() and call them from resctrl_online_cpu()
and resctrl_offline_cpu(). Enable the mode on a CPU that comes online.
Remove a CPU that goes offline from the mask and return it to the default
configuration using the new resctrl_reset_kmode_global(), which programs
the default configuration.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rewrite the changelog.
    Reset the kernel mode configuration of a CPU going offline with the new
    resctrl_reset_kmode_global().
    Use resctrl_kmode::cpu_mask instead of rdtgroup::kmode_cpu_mask.
    Move the kexec reset of MSR_AMD64_PQR_PLZA_ASSOC to a separate patch.

v7: Changelog update.
    Code comment update.
    Added changes to reset the PLZA register during the bootup.

v6: Update the changelog in non-bugfix form.
    Update the code to remove rdtgroup->kmode.
    Introduce new wrapper resctrl_configure_kmode_global() to consolidate
    architecture calls.

v5: Added resctrl_kmode_offline_cpu() to disable the kernel mode
    association and update kmode_cpu_mask when an associated CPU goes
    offline.
    This addresses sashiko comments:
    https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=11
    https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=10
    Also moved the patch earlier than patch 10.
    [RESEND PATCH v4 10/15] fs/resctrl: Reset the kernel mode binding when an rdtgroup is removed
    That seemed much more clear.

v4: New patch in the series. Patch taken from:
    https://lore.kernel.org/lkml/20260611111706.1981788-5-qinyuntan@linux.alibaba.com/
    Updated the code to enable kernel mode by default whenever a CPU comes
    online when one of global-assign mode is enabled.
---
 fs/resctrl/rdtgroup.c | 74 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 01d869cb0ab8..9f8e6bcbbcd6 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -444,6 +444,36 @@ static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
 	return ret;
 }
 
+static void resctrl_configure_kmode_global(const struct cpumask *mask,
+					   struct rdtgroup *rdtgrp,
+					   bool enable)
+{
+	resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
+					    resctrl_kmode.ctrl == KMODE_ASSIGN,
+					    rdtgrp->mon.rmid,
+					    resctrl_kmode.mon == KMODE_ASSIGN,
+					    enable);
+}
+
+/*
+ * resctrl_reset_kmode_global() - Reset the kernel mode configuration of CPUs
+ * @mask:	CPUs to reset.
+ *
+ * Program the default configuration on @mask: the reserved CLOSID and RMID,
+ * not assigned to kernel work, with RESCTRL_GLOBAL_ENABLE_PER_CPU disabled.
+ *
+ * While the mode is active, every online CPU holds the same configuration
+ * and only whether the mode is enabled differs per CPU. While it is not
+ * active, the configuration is the default.
+ */
+static void resctrl_reset_kmode_global(const struct cpumask *mask)
+{
+	resctrl_arch_configure_kmode_global(mask,
+					    RESCTRL_RESERVED_CLOSID, false,
+					    RESCTRL_RESERVED_RMID, false,
+					    false);
+}
+
 /*
  * Update the PGR_ASSOC MSR on all cpus in @cpu_mask,
  *
@@ -1137,6 +1167,47 @@ static int resctrl_kernel_mode_show(struct kernfs_open_file *of,
 	return 0;
 }
 
+/*
+ * resctrl_kmode_global_online_cpu() - Enable kernel mode on @cpu
+ * @cpu: CPU that has just been brought online
+ *
+ * When RESCTRL_GLOBAL_ENABLE_PER_CPU is active, program the CLOSID and/or
+ * RMID of the backing resource group on @cpu, enable the mode on it, and add
+ * it to the CPUs on which the mode is enabled.
+ *
+ * When the mode is not active nothing is needed. All online CPUs hold the
+ * default configuration.
+ */
+static void resctrl_kmode_global_online_cpu(unsigned int cpu)
+{
+	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU)
+		return;
+
+	resctrl_configure_kmode_global(cpumask_of(cpu), resctrl_kmode.rdtgrp, true);
+
+	cpumask_set_cpu(cpu, &resctrl_kmode.cpu_mask);
+}
+
+/*
+ * resctrl_kmode_global_offline_cpu() - Reset the kernel mode configuration
+ *					of @cpu
+ * @cpu: CPU being taken offline.
+ *
+ * When RESCTRL_GLOBAL_ENABLE_PER_CPU is active, remove @cpu from the CPUs on
+ * which the mode is enabled and return it to the default configuration. A CPU
+ * on which the mode is disabled holds the same configuration as the CPUs on
+ * which it is enabled and is thus also reset.
+ */
+static void resctrl_kmode_global_offline_cpu(unsigned int cpu)
+{
+	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU)
+		return;
+
+	cpumask_clear_cpu(cpu, &resctrl_kmode.cpu_mask);
+
+	resctrl_reset_kmode_global(cpumask_of(cpu));
+}
+
 void *rdt_kn_parent_priv(struct kernfs_node *kn)
 {
 	/*
@@ -4894,6 +4965,7 @@ void resctrl_online_cpu(unsigned int cpu)
 	mutex_lock(&rdtgroup_mutex);
 	/* The CPU is set in default rdtgroup after online. */
 	cpumask_set_cpu(cpu, &rdtgroup_default.cpu_mask);
+	resctrl_kmode_global_online_cpu(cpu);
 	mutex_unlock(&rdtgroup_mutex);
 }
 
@@ -4937,6 +5009,8 @@ void resctrl_offline_cpu(unsigned int cpu)
 		}
 	}
 
+	resctrl_kmode_global_offline_cpu(cpu);
+
 	if (!l3->mon_capable)
 		goto out_unlock;
 
-- 
2.43.0

