Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449657;
	b=c5hh98ylRrrZM7yPW/QRvcHNZwAY65KAIs2aQrxCPK/a1MLg+7YXqVkUuaRxdEd5Zo3d
	 lQIBlx/AY5q0aQDA1J2dSewSmvOXW56GPbpsqW7kmRxdTlfEH3tRkC9ymq5xPeRY7BvEE
	 pQ2D/3ZVUHnk9t1/Yrru3tkn8QyJi4hZwhznZGIVkEHB3oKZIAg0DgPUjZ0FFecGy/FFC
	 SR8DJ+bkcuzGJWuk4H1oQ9gHB1ULEt/dsYRVZjswDsjXMieNa6I1v0Tf5S7iI97al5CMa
	 yRmjttoFotGa0pLfZoQTRYsmh6IM5QRzSdgrnjTz8DDESiBMhOzWlwYCgVEUb7aKlWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449657;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=uzkfx8Ic7K+BnGsZbCUG1m2Yg92G6lfQ1BBkTyQOOSM=;
	b=47nDv3fAOrYng7ks/8aEMRoNL4Mmd9CvUc0Y5OrHmoV69yB7aDkTW0qC8k+uu4XhhTFy
	 X0Sx0MzF+kurnBYpN4/+Mb7HT3JMtoeXR9uqa37oYnQ0Pg9rt3mesH2aAAvCHddnfOfEc
	 bBzbx+sOT/8p8RKSDisTso7eq85f6hDKVGBNDhdAtjodloXIoEVnbnlxRyUycplcgpl5w
	 Y6t/QhVlkrtStn9r7LUSaM0bi7dPLmtAZBhyiGZJPxrbpnCwYp9zOcrfEBMp/ZfMYiEEa
	 9chfss3CeFXi0DgiURi+Ab4QOnV0QopacbegFXGLQbl2Pb6BFQFCSGfL6IcLW5fAN9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TlfJO+21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012042.outbound.protection.outlook.com [52.101.48.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFAC606A31D;
	Wed, 16 Dec 2026 19:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TlfJO+21
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hlkLJpIRWwREQCqndbXHgoLqK7YK9fDYQ5E7OUuZAFQEPvBbA7Lwo0DiToqF2p87LipPHQy29ddK3zeD8gcY1CHGrjqoJhkIN7xmcWRTIKZDUk1mgwwtS2NwnZ3FBQOKqbH6LY/uY8zBczN0iO9kWaFDJQK7UtVUx4Ngg/wb+QpGEuvf+ppgWCegGQjlz5VTh5Kdg8VAQjuythTXXll0wiLRUaWrWfa/qnE2r1QoSJ1cwTZJsUc1LbFps7KfQQWb/ZwEXMgCPV3CrJW9fWP9XkxEr71aHnkfrvJ/ZcuU7bGUq0ntgUTqVaSIkSQVWXhY8DRMGPq9dHzg6sZ4pTDu0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uzkfx8Ic7K+BnGsZbCUG1m2Yg92G6lfQ1BBkTyQOOSM=;
 b=PFyPzn7ZY6/WcP+Oj+3ZCX167HaiknA+5CdgVqzMmBF33RYYHCKadF90hriBIjGJQOO6YXuann9JVOw312HtNtKkg0U0ivAzmBpqC4hsHYwJt/JwYunVxuOCsxc+9bB1Ef8QbIDSkZvurnFNT34GPVuVmfNXg124jtati89FVx9MH2sHUOW63AkQ898teheGz0NBAqETLJfVHYz/pUD2q47F+s6PL6cAJA3dW3ryRKX/rpEFJRRAmFQr5HdCb3cl6jVSFXkedfkrcbEY4USEhSXuyyhXMcecx1ym4iYgdLdcPqrctjsFFb8RhDUWZAj89rt+E/lSUhbT4YvA5335YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uzkfx8Ic7K+BnGsZbCUG1m2Yg92G6lfQ1BBkTyQOOSM=;
 b=TlfJO+21FuSp0LSzRArMpGKpwDDcnrCHz36zgHukGFjuJINgJ1cPJYuN6qokPbqs51m/WDmFDc5GCWvqqSaPxoOyoEBEzwQZN0iXPTdUJlNLp2iPy/cdFxT07QxSEs+DZPnIE+hfgmbx3YVDOB8XEh6ZYyL/cI1gIvAHejm/Ins=
Received: from PH8PR15CA0005.namprd15.prod.outlook.com (2603:10b6:510:2d2::12)
 by DS6PR12MB764263.namprd12.prod.outlook.com (2603:10b6:8:499::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 19:34:12 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:2d2:cafe::1) by PH8PR15CA0005.outlook.office365.com
 (2603:10b6:510:2d2::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:34:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:34:12 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:34:10 -0600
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
Subject: [PATCH v8 00/20] x86,fs/resctrl: Add kernel-mode (e.g., PLZA) support to the resctrl subsystem
Date: Wed, 16 Dec 2026 13:33:33 -0600
Message-ID: <cover.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|DS6PR12MB764263:EE_
X-MS-Office365-Filtering-Correlation-Id: 96c0a7af-49c7-40ec-aff6-08df5bab8ffc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|82310400026|36860700016|376014|261102124527099003|18002099003|260925022911599003|10067099003|261028144727099003|260925021311599003|260925021911599003|261022105027099003|261026140227099003|261022113327099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|6133799003|5023799004|11063799006|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	c60p0UMRM5klMTiltkPoAic/I6SHS5QDUomZolfSfolTecBKoaubfI3OMdogmADct9uA0pD3cDi9wtd0TJeA754JJZaj/TZVDWcFpT7hTH4Ta1Rotot5Sam7M8L+4P076slHMNZFLBs1IRVvOyEYldjSlTU9rwRVJJF6EYmhuJATZvdoh2EPK+/4wKrtwvDBdRUXJvBqRjCTfNR16xxjVxoj7pFhIwD+H++9YY6+ToSZZc0F5QroqO3tV9oapH93wJyw2zLBAUzh4OEyDgQzUeyUgGCrFjyd7qvjDDcY/qelzhRAKDAlqKGwGliAGaYHgWL65mwN/AIBm9oDv7wukaczJMyL3Vc3qrjtcupJgmSfkRknVCltzlkNytXVeNEiZHqKhHMHD5xid2Luv/J029RQmiuk0xZm6MvNyPDDb2YEwGMsy5Ro5YAoARehe4c8l0ozyk8GLgm+zORn87KElRJJZc/Tt8wLUla/NALz0qSWgpI9IjXV06Riv4hcmkioKPNLKVigJrxBXkEeZDiqp1snmM7F5i3hbPkfR0YiqZxyIZrt8YyklOuh+SwRw5E8k8rwfEJhb9LrKAYio6yvr1d0JLSOCp+JVDLPnomktGWcpEw/TleziPhNxHFAr3yRvPPJ2SBcS0i8hmhHHR8RTg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(82310400026)(36860700016)(376014)(261102124527099003)(18002099003)(260925022911599003)(10067099003)(261028144727099003)(260925021311599003)(260925021911599003)(261022105027099003)(261026140227099003)(261022113327099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CgYit6bAh6UfU1gprNFrLVuINPdyEArrnc/BQaedBqIhCSXb4rRi2enonWR1chWegcsegLlRfhFE+AqgcqxTjPlSDFdyaMHFnUXw9cqZQ00zR0GdAFo3nF9CoitrnSlDow5cBVWKCEprYRWITwiETKOpE2Y4aEZfaKUzvwq/2NAQMrljK6e6oHImVVj8FFFAqe0ozAC7lvvulg/6aNnRVBWutakMFf/oQMhF4kCCtIb3e+Q/5A/howNMeXV9kGRzcy6Rrr2yubVGjZYnKEZoi7TitbYom/85h+rrXxHjkv5yj2rh6YKtrs6hRNTegPVD8jKetFJjVKZmvilIQwZ9uBndZkCp1MYChFxEH1FpD2GFWJFmxt/qGOVHMwcCTJoFnTKrPWBJ5SkHVMa+B1lXfaD8v9G23zzapUnMg/zeb3HxiiilXk+amwEGrIqTgh5a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:34:12.2338
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96c0a7af-49c7-40ec-aff6-08df5bab8ffc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB764263


Hi All,

This series adds support for AMD's Privilege-Level Zero Association (PLZA),
which allows the CPU to use a different CLOSID and/or RMID than the ones it
uses in user mode while executing in kernel mode.

The implementation is integrated through a generic kernel mode ("kmode")
framework in fs/resctrl, enabling future architectures to support similar
functionality without requiring changes to the core resctrl code. The
intent is to provide a common infrastructure that architecture-specific
implementations can hook into, minimizing future resctrl core
modifications.

The features are documented in:

   AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
   Publication # 69193 Revision 1.00, Issue Date March 2026

available at https://bugzilla.kernel.org/show_bug.cgi?id=206537

The patches are based on top of commit (tip/master):

  7e22d14989b0 Merge branch into tip/master: 'x86/tdx'

Any feedback is appreciated.

Background
==========

When memory bandwidth associated with a CLOSID is aggressively throttled,
and a task with that CLOSID moves into kernel mode, the kernel operations
are also aggressively throttled. This can stall forward progress and
eventually degrade overall system performance.

Privilege-Level Zero Association (PLZA) allows the user to specify a CLOSID
and/or RMID for execution at Privilege Level Zero. When PLZA is enabled on
a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSOC.

Here is the generic scenario:

While ago, a customer reported significant increase in softirq CPU
utilization was observed on AMD  systems when memory bandwidth limits
were applied using PQoS. A network-intensive online workload was running
alongside a bandwidth-limited offline workload. Softirq utilization
increased from approximately 10% to 30%.

We identified this as a priority inversion issue, where the
bandwidth-limited offline workload negatively impacted the performance
of the higher-priority online workload. The issue was resolved by
applying the same maximum memory bandwidth limit to both workloads.

Design
======

A new sysfs file, info/kernel_mode, selects the kernel mode for resource
allocation and monitoring of kernel work and, when the mode needs one, the
resource group that backs it. Reads list the supported modes, with the
active mode in square brackets. Writes use the same line without the
brackets. Look at the thread below for design discussion.
https://lore.kernel.org/lkml/14a8ad0a-e842-4268-871a-0762f1169e03@intel.com/
https://lore.kernel.org/lkml/e4c95002-ae8a-48d0-bedd-772db58b937e@intel.com/

Two kernel modes are exposed:

- inherit_user: kernel work uses the allocation and monitoring
  associations of the user task on whose behalf it runs. It takes no
  parameters.

- global_enable_per_cpu: kernel work uses the allocation and/or
  monitoring association of a backing CTRL_MON or MON group. ctrl= and
  mon= select assign or inherit for each. group= names the group and
  must be the last parameter, because a group name may contain ';'.

  When mon=assign, a CTRL_MON group is shown as <CTRL_MON>// and a MON
  group as <CTRL_MON>/<MON>/. When mon=inherit, or monitoring is
  unsupported, a CTRL_MON group is shown as <CTRL_MON>/.

  An omitted ctrl=, mon=, or group= keeps the value shown in
  info/kernel_mode while global_enable_per_cpu is active. While it is
  not active, an omitted parameter takes the default: assign where the
  platform supports it, and the default CTRL_MON group. The resulting
  configuration is validated before it replaces the active one, so a
  rejected write, such as one leaving both ctrl and mon as inherit or
  one selecting a MON group with mon=inherit, leaves the current
  association in place. The CTRL_MON group, or the parent of a MON group,
  must be in shareable mode only when ctrl=assign, as only then is the
  CLOSID shared between kernel work and the tasks of the group.

Per-rdtgroup files kmode_cpus and kmode_cpus_list scope the association
to a subset of online CPUs. They are visible only on the group that
backs the active association. A write enables the association on CPUs
added to the mask and disables it on CPUs removed from the mask. An
empty mask disables the association on every currently online CPU. A
new global_enable_per_cpu association sets the mask to every online
CPU. A CPU that comes online later joins the association, including
after a narrowed or empty mask. A CPU that goes offline is removed from
the mask and returned to the default configuration.

A group that backs the association, or a control group whose monitor
group does, cannot change mode, including entering pseudo-lock setup.
Reparenting a backing monitor group is rejected. The backing group
cannot be renamed until the association is cleared. Removing the backing
group, or unmounting resctrl, deactivates the mode and restores
inherit_user.

The arch hook, resctrl_arch_configure_kmode_global(), keeps the
fs/resctrl layer arch-neutral. enable=false disables the mode on the
given CPUs and still writes the same CLOSID, RMID, and per-ID enables,
which is what the PLZA domain rule requires. It does not by itself
switch the active mode back to inherit_user.

resctrl_set_kmode_support() lets architecture code register each extra
mode during resctrl initialization. inherit_user is registered by
default. On AMD, PLZA registers global_enable_per_cpu when the feature
is available and the platform can allocate or monitor.

Only AMD PLZA is wired up here; Intel and ARM can add their own support
later by implementing the hooks.

Examples
========

(See Documentation/filesystems/resctrl.rst, "kernel_mode", "kmode_cpus",
and "Examples on working with kernel_mode", for the full UAPI.)

  # Mount resctrl
  # mount -t resctrl resctrl /sys/fs/resctrl
  # cd /sys/fs/resctrl

  # Read the supported modes.  The active mode is bracketed for display
  # only; do not include brackets when writing. While inherit_user is
  # active, the global_enable_per_cpu line lists the default values.
  # cat info/kernel_mode
  [inherit_user]
  global_enable_per_cpu:ctrl=assign;mon=assign;group=//

  # Create a CTRL_MON group and back kernel-mode allocation with it.
  # mon=inherit, so the group is shown as <CTRL_MON>/.
  # mkdir ctrl1
  # echo "global_enable_per_cpu:ctrl=assign;mon=inherit;group=ctrl1/" \
          > info/kernel_mode
  # cat info/kernel_mode
  inherit_user
  [global_enable_per_cpu:ctrl=assign;mon=inherit;group=ctrl1/]

  # kmode_cpus and kmode_cpus_list are visible only on the backing group.
  # ls ctrl1/kmode_cpus*
  ctrl1/kmode_cpus  ctrl1/kmode_cpus_list

  # Restrict the association to a CPU subset. The association is enabled
  # on CPUs added to the mask and disabled on CPUs removed from it.
  # echo 0-3 > ctrl1/kmode_cpus_list
  # cat ctrl1/kmode_cpus
  f
  # cat ctrl1/kmode_cpus_list
  0-3

  # Move the mode to a monitor group. ctrl= is omitted, so it keeps the
  # active ctrl=assign. A monitor group requires mon=assign.
  # mkdir ctrl1/mon_groups/mon1
  # echo "global_enable_per_cpu:mon=assign;group=ctrl1/mon1/" \
          > info/kernel_mode
  # cat info/kernel_mode
  inherit_user
  [global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1/mon1/]

  # A configuration that is not valid for the active group is rejected
  # and the active configuration is unchanged.
  # echo "global_enable_per_cpu:mon=inherit" > info/kernel_mode
  bash: echo: write error: Invalid argument
  # cat info/last_cmd_status
  A monitor group requires mon=assign parameter

  # Return to inherit_user. The inactive global_enable_per_cpu line
  # shows the defaults again.
  # echo "inherit_user" > info/kernel_mode
  # cat info/kernel_mode
  [inherit_user]
  global_enable_per_cpu:ctrl=assign;mon=assign;group=//

Tested on AMD with PLZA; builds on x86 without PLZA and does not expose
global_enable_per_cpu unless the feature is available.

Layout
======

  01-03  x86: PLZA CPU feature, command-line option, and MSR definitions.
  04-07  fs/resctrl: kernel mode enum, arch hook, kmode state, and
         resctrl_set_kmode_support().
  08     x86/resctrl: register global_enable_per_cpu when PLZA is
         available.
  09     fs/resctrl: document last_cmd_status under a top-level info
         section.
  10     fs/resctrl: info/kernel_mode read interface.
  11     fs/resctrl: hidden rdtgroup files.
  12     fs/resctrl: per-rdtgroup kmode_cpus/kmode_cpus_list.
  13     fs/resctrl: CPU hotplug for the active association.
  14     x86/resctrl: reset the PLZA association when a CPU comes online,
         which also clears it across kexec.
  15     fs/resctrl: deactivate the association when a group is removed.
  16     fs/resctrl: info/kernel_mode write interface.
  17     fs/resctrl: reject mode changes and reparenting while a group
         backs the association.
  18     fs/resctrl: show or hide kmode_cpus on the backing group.
  19     fs/resctrl: kmode_cpus/kmode_cpus_list writes.
  20     fs/resctrl: documentation and examples.

Changelog
=========
v8:
  - Rebase onto tip/master 7e22d14989b0 ("Merge branch into tip/master:
    'x86/tdx'").
  - Updated the changelogs and code comments in most of the patches based
    on the feedback from Reinette. Use "kernel mode" and
    "global_enable_per_cpu" consistently instead of "global per-CPU" and
    drop the "association and transition" wording.
  - Patch 1: Dropped the Reviewed-by and Acked-by tags because the commit
    message has changed. Please confirm if it is ok to restore them.
  - Patch 3: Rename MSR_IA32_PQR_PLZA_ASSOC to MSR_AMD64_PQR_PLZA_ASSOC
    and update all of its references.
  - Patch 4: Address the sashiko feedback and document
    @RESCTRL_KMODE_LAST.
    https://sashiko.dev/#/patchset/cover.1794437052.git.babu.moger%40amd.com?part=4
  - Patch 6: Add cpu_mask to struct resctrl_kmode_cfg and update the
    kmode_state comments.
  - Patch 10: Simplify the kernel_mode show handler now that rdtgrp is
    never NULL.
  - Patch 12: Move the CPU mask to struct resctrl_kmode_cfg and add the
    rdtgroup_backs_kmode_global() helper. Document the hidden file
    synchronization and report an error in last_cmd_status when the group
    does not back the mode.
  - Patch 13: Reset the kernel mode configuration of a CPU going offline
    with the new resctrl_reset_kmode_global(), and use
    resctrl_kmode::cpu_mask instead of rdtgroup::kmode_cpu_mask.
  - Patch 14: New patch. Split the kexec reset of
    MSR_AMD64_PQR_PLZA_ASSOC out of the hotplug patch as requested in
    review.
  - Patch 15: Deactivate the mode through rdtgroup_backs_kmode_global()
    and reset all online CPUs. Restore the default inherit_user state and
    document the removal behavior.
  - Patch 16: Significant rework, may need at least one more revision.
    Omitted parameters keep their active values. Represent an unsupported
    feature with a NULL pointer. Parse group= with str_has_prefix() and
    the other parameters with strsep() and strim(). Apply the shareable
    mode requirement only when ctrl=assign. Report a configuration with
    neither ctrl= nor mon= assigned with a message that names the
    requirement. Reactivate without deactivating first when the backing
    group is unchanged, and return early when the configuration is
    unchanged. Return -EOPNOTSUPP when the requested kernel mode is not
    available.
  - Patch 17: Reword the reason for rejecting mode changes so it does not
    depend on the shareable mode requirement, and apply the checks only
    when global_enable_per_cpu is active.
  - Patch 18: Rename the helper to rdtgroup_kmode_global_files_show() and
    explain in the changelog why the files are specific to
    global_enable_per_cpu and why they are created hidden.
  - Patch 19: Use resctrl_kmode.cpu_mask and
    rdtgroup_backs_kmode_global(), and fix the kernel-doc.
  - Patch 20: Add an example that moves the mode to a monitor group with
    ctrl= omitted, an example of a rejected configuration, and describe
    the default values listed while inherit_user is active.

v7:
  - Used "CLOSID and/or RMID association" throughout the series because
    feature operates on the MSR_IA32_PQR_PLZA_ASSOC association register.
    The association concept is already known in the resctrl subsystem.
    Please let me know if you see a better alternative.
  - Rebase onto tip/master c6279551a44c ("Merge branch into tip/master:
    'x86/sev'").
  - Document last_cmd_status in a new "Top level files" section of the
    info directory, before kernel_mode.
  - info/kernel_mode includes the monitor component of group= only when
    mon=assign. A CTRL_MON group then reads as <CTRL_MON>//. When
    mon=inherit, or monitoring is unsupported, it reads as <CTRL_MON>/.
  - An omitted ctrl=, mon=, or group= selects the defaults (assign
    where the platform supports it, and the default CTRL_MON group).
    A partial write restores the omitted fields and programs every
    online CPU.
  - Reject ctrl=inherit together with mon=inherit. With both enables
    clear, CPL0 keeps the user task's IDs, which is inherit_user.
  - group= is the last parameter, so a group name may contain ';'.
  - Drop resctrl_kmode_switch(). Deactivation restores inherit_user
    and the default ctrl and mon values.
  - Move kmode_cpus visibility to after activation and deactivation,
    and move the mode-change and reparent checks to after the
    kernel_mode write interface.
  - Clear MSR_IA32_PQR_PLZA_ASSOC from clear_closid_rmid() so a kexec
    boot does not keep a previous kernel's PLZA state.

v6:
  - Addressed all the comments as discussed in v5. Anything missing
    is not intentional. Please feel free to comment on any mistake.
  - Rename assign_global_enable_per_cpu to global_enable_per_cpu and
    describe the interface as a kernel mode rather than a policy.
  - Flatten kernel mode state into resctrl_kmode. The arch hook is
    resctrl_arch_configure_kmode_global().
  - An omitted ctrl=, mon=, or group= keeps the value shown by reading
    info/kernel_mode. inherit_user takes no parameters.
    ctrl=inherit;mon=inherit remains global_enable_per_cpu.
  - Selecting a new global_enable_per_cpu association sets that group's
    kmode_cpus to every online CPU. A CPU that comes online later joins
    the association even if user space had removed it from the mask.
  - kmode_cpus files are created hidden and shown only while the group
    backs the active association.
  - A monitor group requires mon=assign. Removing a control group
    detaches a child that backs the association before the parent's
    CLOSID is freed.
  - Reject a mode change when the group or one of its monitor groups
    backs the association.
  - Split kmode_cpus visibility and the mode-change rejection into
    their own patches.
  - Use the parsing similar to ctrlmondata.c:parse_line(),
    ctrlmondata.c:resctrl_io_alloc_parse_line(),
    monitor.c:resctrl_parse_mbm_assignment().
  - Re-wrote the changelog as a feature and not as a bug-fix.
  - Remove implementation details in function headers.

v5:
  - Collapse the two v4 global-assign modes into a single
    assign_global_enable_per_cpu policy with ctrl= and mon= options.
  - Use "association" terminology consistently in code, errors, and
    documentation.
  - Register assign_global_enable_per_cpu once during x86 resource
    discovery when PLZA is available.
  - Reject mon=inherit when group= selects a monitor group.
  - Split hidden-file support, deactivation-on-teardown, and PLZA mode
    registration into separate patches for easier review.
  - Fix msr_pqr_plza_assoc truncation on 32-bit systems by using u64.
  - Refresh documentation and add a readable end-to-end example walkthrough.
  - Block pseudo-lock setup on kernel-mode-associated groups.
  - Reject mode changes and rename while a group backs the active
    association.

v4:
  - Reorder and split the series into 15 patches: separate read-only
    info/kernel_mode display from the write path; add hotplug support
    when a CPU comes online; add an end-to-end documentation/examples
    patch.
  - Introduced resctrl_set_kmode_support() so architecture code can
    register supported kernel-mode policies during resctrl initialization.
  - info/kernel_mode write: validate group type; run fail paths before
    tearing down the active association so errors retain the old state.
  - kmode_cpus / kmode_cpus_list: writable with incremental enable/disable
    deltas; empty masks allowed; offline CPUs rejected.
  - Hotplug: newly online CPUs are added to the associated group's
    kmode_cpu_mask and programmed when assign_global_enable_per_cpu is
    active.

v3:
  - Generalise the layer beyond AMD: rename "PLZA mode" to "kernel mode"
    (kmode) in code, sysfs, and Documentation.
  - Reset the association when the associated rdtgroup is removed,
    instead of leaving stale state.

v2:
  - Similar to RFC with a new proposal; interface names were not final.
  - Separated Global Bandwidth Enforcement (GLBE) from PLZA; this series
    only adds PLZA support.
  - Used "kmode" instead of "PLZA" in the generic layer.

Previous versions:
v7: https://lore.kernel.org/lkml/cover.1794437052.git.babu.moger@amd.com/
v6: https://lore.kernel.org/lkml/cover.1790867441.git.babu.moger@amd.com/
v5: https://lore.kernel.org/lkml/cover.1787772750.git.babu.moger@amd.com/
v4: https://lore.kernel.org/lkml/cover.1783461016.git.babu.moger@amd.com/
v3: https://lore.kernel.org/lkml/cover.1777591496.git.babu.moger@amd.com/
v2: https://lore.kernel.org/lkml/cover.1773347820.git.babu.moger@amd.com/
v1: https://lore.kernel.org/lkml/cover.1769029977.git.babu.moger@amd.com/


Babu Moger (20):
  x86/cpufeatures: Support Privilege Level Zero Association (PLZA)
  x86/resctrl: Add PLZA support to command-line options
  x86/resctrl: Add PLZA MSR definition and field layout
  fs/resctrl: Introduce kernel mode enum
  arm,x86,fs/resctrl: Introduce arch hook to program global per-CPU
    kernel mode
  fs/resctrl: Introduce data structures for kernel mode configuration
  fs/resctrl: Introduce resctrl_set_kmode_support() to register
    supported modes
  x86/resctrl: Register RESCTRL_GLOBAL_ENABLE_PER_CPU when PLZA is
    available
  fs/resctrl: Rearrange top-level files in info directory
  fs/resctrl: Add interface to display kernel mode status
  fs/resctrl: Add support for hidden resource group files
  fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup
  fs/resctrl: Add CPU hotplug support for kernel mode
  x86/resctrl: Reset kernel mode configuration when a CPU comes online
  fs/resctrl: Deactivate kernel mode when the backing group is removed
  fs/resctrl: Extend info/kernel_mode to configure the kernel mode
  fs/resctrl: Reject mode changes for groups backing kernel mode
  fs/resctrl: Control visibility of global_enable_per_cpu group files
  fs/resctrl: Allow userspace to write kmode_cpus/kmode_cpus_list
  fs/resctrl: Add kernel mode documentation and examples

 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/filesystems/resctrl.rst         | 281 ++++++-
 arch/x86/include/asm/cpufeatures.h            |   1 +
 arch/x86/include/asm/msr-index.h              |   1 +
 arch/x86/kernel/cpu/resctrl/core.c            |   9 +
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +
 arch/x86/kernel/cpu/resctrl/internal.h        |  49 ++
 arch/x86/kernel/cpu/scattered.c               |   1 +
 drivers/resctrl/mpam_resctrl.c                |   7 +
 fs/resctrl/internal.h                         |  34 +
 fs/resctrl/rdtgroup.c                         | 736 ++++++++++++++++++
 include/linux/resctrl.h                       |  64 ++
 12 files changed, 1211 insertions(+), 12 deletions(-)

-- 
2.43.0

