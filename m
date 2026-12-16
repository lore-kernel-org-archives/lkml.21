Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449730;
	b=WmNwDAjL5kDqoqO33FngD90qkLMCXIFrBmowxiTLUKo1kucUY/kGdreMe9ji/lQN90H0
	 5WH8KQEZvJO4c2RQY+nfBUPO6Y8Vn6hqzDzr4H1J7beZ0FaYlVYEoP7TC6gpFvBhJyN0i
	 roQPYvxQbeWCcf22JmrWUxlMYzzW6ktA6lCvbxFozYYhka8ucHxvYVcWXVXARF7fCxskv
	 /i4qXHIb2U8uNVkWyEnkE76B/dKRIy4TqwyfCHWBRNSFT+N+biCPAdDmhrpkWUVeLh1Dm
	 KWToQF1hMmEoobWuRYaFHogM0ENWv3xh3ZWP1Txjra6t3Avm35PTo+2HAsJMxHyxaIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449730;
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
	bh=LVHi3Kn1gM7dGIrIi0YYvjK2ePK9zBnni274cEYVPhk=;
	b=QHVDJg6gkKwb7xsTxNBzcH8NxP4hsbtGF3fjlyYZefIOXWJIkFhXAR+dtY5oNaujMA24
	 ALoNzHe7RAdSGF5AUgpCvTEyjxE5VnrITiryC/NTrZJoJgdS9KkOG/PkORuFA0uCt3mQd
	 bcQ55aIIfqcXK9Dk261Hisqk+SIIVNXs2y7qHyQFCtEB8QdMXCjRe0Zkqap5kQIK3Mzy3
	 WeyGuVJ9Bkn20AS7iYP2MPEqt+9XJJZTbCDbs4PQjsJCUxl1FKemybQoCK5ngVEYjmhn/
	 3NVmOFVopIaDh408W6oipJdJ0x0A0oQkYNK895hsCd9jygKp9NijtK7pAq3nYQy8Sug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wRhVQMH6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.11
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012011.outbound.protection.outlook.com [52.101.48.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46725606A332;
	Wed, 16 Dec 2026 19:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46725606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wRhVQMH6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ToZlCaukvkPMuB61/1S6WtZXE/RusE4HFojIlOVcj0T1OePCO8BrwaifTHyryKCocnC5yXLgVH+8DukuyK/isSZQXhNdqHgn4Q5++c7gdHIEEPChWw4gYaNFGS5XVKTBbrQ+HkfKlOp98S5YloJ0cLDcWcq4ONF5of/Ty3fwKuvPMSOd5K3GwuKtYkCJ8WHSRG9AR3iunoruul4AP+Iso7/L5qSCudB8mpCPt/EsdtU+t550BTchnYOXkaGhrgAtv5r/kZDOB3b+gRHfEm3OPI1hOsuWmFDnOmN090BiiRCkjavC2Et4bcXmDvQi5Cl0oyHBZI+OJ2JYAIJ1L8ocyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LVHi3Kn1gM7dGIrIi0YYvjK2ePK9zBnni274cEYVPhk=;
 b=ZTEb73Bh4/kpCDv6F0/tVNA4TGhckOOjs6dOWE/Fy0tbwhyIc4f7++Nuo1RSj/Ybc3FPoeZ1sbMwpZlP/1Ei3tVYkpZDmgz9EBQn9CaWwjsRJRtANT9WFxfRa+DOR1VzTEmdrFhjo1APCIKFIT+qupEYd1UTT7F9Ivm69pN4uvKH02uYSJ4ObfSM4WgeglphviwbSO6xZRtmUaXKYQYwEeA487SIbU7p45jiiuj8MnacAzWN718JCzm1ZIfxjAPXbdDLoxtZv6WiP9KOSUT5Jbuaw629txvxJHqcChWuJQzeCzFoZ+DEGJBQZ1pzEZf0fJJ5nr9UDag2dwVlFgSu7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LVHi3Kn1gM7dGIrIi0YYvjK2ePK9zBnni274cEYVPhk=;
 b=wRhVQMH6dR3eL2BP2FjenR7nIyncKVhcveMUpFvq79OArKdncwyujDWrQSZaI9Ypxrzt5WQAU3VO+ngL3PVHpU+B1PeYoLnMVQPzNgibpTXmnWdRrdlXR23ZoeXZOL20fbt0tWCxuI4SB9s1fsNkmSlrZtHs9vvQEHJ8/iBTLHE=
Received: from PH8PR15CA0014.namprd15.prod.outlook.com (2603:10b6:510:2d2::17)
 by SA3PR12MB7949.namprd12.prod.outlook.com (2603:10b6:806:31a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 19:35:22 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:2d2:cafe::80) by PH8PR15CA0014.outlook.office365.com
 (2603:10b6:510:2d2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:35:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:35:21 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:35:20 -0600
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
Subject: [PATCH v8 05/20] arm,x86,fs/resctrl: Introduce arch hook to program global per-CPU kernel mode
Date: Wed, 16 Dec 2026 13:33:38 -0600
Message-ID: <ddda3da7e3396fc847c1834785ee4753d2454be2.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|SA3PR12MB7949:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dfe9649-3791-4afe-fb2f-08df5babb980
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|22082099003|18002099003|261102123227099003|10067099003|260925021911599003|56012099006|260925021311599003|260925022911599003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|6133799003|261022075727099003|11063799006|261026140227099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nmMsqxyciLDwxD7/Ocpb1hA2yLyNWpDyFHc+s2AojSq8hzRvDMo+9lRZvdJdHZnHcvX/KOCltLsIKh6rmb+1vbbTSI7YHexDfolv08VkgZB1m8Hw/Qv37iYqgMrfgEh29N1omroSEuAu9L2sU1wsBr6MIIfnxDAnP9q1K9xC16VEvzqYL/D0Z5ftUcRY4cv+29dGWeDFKXyN/sCKWCDttEgx+/Mp7Ki7rZks/aWtgmE32SyGT9bsIMqP93SNi4QSBfROpJGTxuG7AJiow3zyGK7TGq5LPBAJa2bWJ7xdXVf3panWtx+c0zQmi6IVnRPrI9JBel4ZcuoZNvvAmbbf+TG4U9JFq77DXF9StXle8/C5CV8t2J9ZCEslJEhlF5/pTDX4012VQnGgKLZ7TsjiyLcNptp7wXJTrx6PNrXwjX47kz8e/zXMfeE0ChiX1dBWGDp5ge4yB1g8XYV5v4q2zdgH5tyEas79Xw9aPAKZNnR/rzMoN9Y62AuDlhEdTzDh1qEudMG7MyzUMezy1fjweeJnqvxqDQuOzdgsWBHvM15M1u0RwwLicoZzRe5MS13PaFFbHf1HJf3CtveGUBCUdqOozpGZLaEE/jQjiT1Djtu6zO+hqEhdZGpXbyq46D643UCWTseXz9TOlrefBXq6hNC2YzFrsi/nRdgOGTpSKYM=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(260925021911599003)(56012099006)(260925021311599003)(260925022911599003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(6133799003)(261022075727099003)(11063799006)(261026140227099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZH7U1cPmZ+Rx4D/yswvv52iD1XSKJ/eS3pQhkN27JeTSaLWm3ZEJd/cvDvU3IN7AK+mNDhn1jPY1I7qP6ElNQDWtNmRFoHFdXTaXyH0uud087Ukc087aSCQuXZeavzqn2FpbV92cBMjl7hr1jKhFS1ynHPgCQgLXQpttA81NV/vnExpv3uilCQpE3SbkrIUro9C9Eg/VC3difR5varIRkXhEw1+hYt5KpQX6bv0gv1gQX4jYI7ge0mSRaMFRl8qxxfRR8kb3/q3WMSKeCGej0I652Acz/T/eiL1kFVQ3eBYLx+fXWuWXAQnrlefkrD1CQu7xirFKx6m4qtcdxXmgg06eEQbLV8x/g4KNBcPzz1HAfPjCNXEHI21kTAv8GBlPRUSEyCmslE50J0RRncXfhxXk7rT5eiDt9dn3DDH1Avc+rk6wjvtZXkK4ZB287h6h
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:35:21.8862
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dfe9649-3791-4afe-fb2f-08df5babb980
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7949

RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode enables a CPU to use a different
CLOSID and/or RMID when executing in kernel mode than those used in user
mode. On x86, this mode corresponds to PLZA (Privilege Level Zero
Association).

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work on the
CPUs where it is enabled with the CLOSID and/or RMID of a single resource
group. Whether kernel work uses the group's CLOSID, its RMID, or both is
selected separately.

resctrl fs decides when the mode is activated and deactivated, and on which
CPUs it is enabled, but programming the hardware is architecture specific.

Add resctrl_arch_configure_kmode_global() for resctrl fs to request
enabling or disabling the mode on a set of CPUs with the CLOSID and RMID of
the backing resource group, and whether each of them is used. Implement it
on x86 by programming PLZA on each of the CPUs. Provide an empty stub for
MPAM, which does not support this mode.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Updated changelog (Reinette).
    Changed register name from MSR_IA32PQR_PLZA_ASSOC -> MSR_AMD64_PQR_PLZA_ASSOC.
    Code comment and Documentation update.

v7: Updated the changelog with consistant terms.
    Update changelog based on comments from Reinette with minor changes.

v6: Rename to resctrl_arch_configure_kmode_global(). Rewrite changelog
    for RESCTRL_GLOBAL_ENABLE_PER_CPU only (not a bugfix, not a code
    restatement). Add arm to the subject. Document parameters first;
    closid/rmid are always programmed. Split fs/arch contract from
    call scenarios and name the mode explicitly.

v5: Fix kernel-doc for resctrl_arch_configure_kmode(), wire assign_ctrl
    through to PLZA closid_en, and update the changelog.
    Add calling context in API doc.

v4: Added assign_mon parameter in resctrl_arch_configure_kmode() to program the RMID
    as discussed in below.
    https://lore.kernel.org/lkml/20260605100642.1103628-1-qinyuntan@linux.alibaba.com/
    Reintroduce independent monitoring assignment via assign_mon after removing
    the task-based PLZA approach in v3.
    Changed cpumask type to "const struct cpumask *cpu_mask".
    Added MPAM stub to avoid any linking issues when resctrl_arch_configure_kmode()
    is called from FS layer. Thanks to Qinyun.
    Re-wrote the changelog to be generic.
    Updated code comments.
v3: Removed task based PLZA implementation so related changes are removed.
    Per-task RMID handling is replaced by group type selection in the fs layer.
    Updated the change log with details.
    Removed resctrl_arch_set_kmode() as arch only provides the modes supported.
    It is FS which decided which mode to apply.
v2: Updated the commit message to include the sequence of steps to enable PLZA.
    Added mode code comments for clarity.
    Added kmode to function names to be generic.
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 38 +++++++++++++++++++++++
 drivers/resctrl/mpam_resctrl.c            |  7 +++++
 include/linux/resctrl.h                   | 27 ++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 46ec3fa368eb..a1d7324a989b 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -137,3 +137,41 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable)
 
 	return 0;
 }
+
+static void resctrl_kmode_set_one_amd(void *arg)
+{
+	union msr_pqr_plza_assoc *plza = arg;
+
+	wrmsrq(MSR_AMD64_PQR_PLZA_ASSOC, plza->full);
+}
+
+/*
+ * resctrl_arch_configure_kmode_global - Program Privilege Level Zero
+ *					 Association (PLZA).
+ * @cpu_mask:	CPUs whose MSR_AMD64_PQR_PLZA_ASSOC should be updated.
+ * @closid:	CLOSID programmed into MSR_AMD64_PQR_PLZA_ASSOC. Always
+ *		written; required even when @assign_ctrl is false.
+ * @assign_ctrl: Whether PLZA should program the kernel mode CLOSID.
+ * @rmid:	RMID programmed into MSR_AMD64_PQR_PLZA_ASSOC. Always
+ *		written; required even when @assign_mon is false.
+ * @assign_mon:	Whether PLZA should program the kernel mode RMID.
+ * @enable:	true to enable PLZA or false to disable PLZA.
+ *
+ * Program PLZA on @cpu_mask for %RESCTRL_GLOBAL_ENABLE_PER_CPU. See
+ * union msr_pqr_plza_assoc for the hardware field meanings.
+ */
+void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
+					 u32 closid, bool assign_ctrl,
+					 u32 rmid, bool assign_mon,
+					 bool enable)
+{
+	union msr_pqr_plza_assoc plza = { 0 };
+
+	plza.split.rmid = rmid;
+	plza.split.rmid_en = assign_mon;
+	plza.split.closid = closid;
+	plza.split.closid_en = assign_ctrl;
+	plza.split.plza_en = enable;
+
+	on_each_cpu_mask(cpu_mask, resctrl_kmode_set_one_amd, &plza, 1);
+}
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..548bfb336be5 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -139,6 +139,13 @@ bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r)
 	return false;
 }
 
+void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
+					 u32 closid, bool assign_ctrl,
+					 u32 rmid, bool assign_mon,
+					 bool enable)
+{
+}
+
 void resctrl_arch_pre_mount(void)
 {
 }
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 3e2da56427a6..43c41445c6fc 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -741,6 +741,33 @@ enum resctrl_kernel_mode {
 
 #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
 
+/**
+ * resctrl_arch_configure_kmode_global() - Program RESCTRL_GLOBAL_ENABLE_PER_CPU
+ *
+ * @cpu_mask:	Online CPUs on which to configure %RESCTRL_GLOBAL_ENABLE_PER_CPU.
+ * @closid:	CLOSID of the resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU
+ *		mode. Always provided, even when @assign_ctrl is false.
+ * @assign_ctrl: true to update the @closid for kernel mode; false to inherit the
+ *		CLOSID from the user task.
+ * @rmid:	RMID of the resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU
+ *		mode. Always provided, even when @assign_mon is false.
+ * @assign_mon:	true to update the @rmid for kernel mode; false to inherit the
+ *		RMID from the user task.
+ * @enable:	true to enable %RESCTRL_GLOBAL_ENABLE_PER_CPU on CPUs in @cpu_mask;
+ *		false to disable %RESCTRL_GLOBAL_ENABLE_PER_CPU.
+ *
+ * The callback programs %RESCTRL_GLOBAL_ENABLE_PER_CPU. A configuration starts
+ * when %RESCTRL_GLOBAL_ENABLE_PER_CPU is activated and ends when the mode is
+ * deactivated or userspace changes the backing resource group, @assign_ctrl, or
+ * @assign_mon. Each call for a given configuration uses the same @closid,
+ * @assign_ctrl, @rmid, and @assign_mon; only @cpu_mask and @enable differ.
+ * Before a configuration ends, it is disabled on every CPU where it is enabled.
+ */
+void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
+					 u32 closid, bool assign_ctrl,
+					 u32 rmid, bool assign_mon,
+					 bool enable);
+
 extern unsigned int resctrl_rmid_realloc_threshold;
 extern unsigned int resctrl_rmid_realloc_limit;
 
-- 
2.43.0

