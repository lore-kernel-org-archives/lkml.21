Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449711;
	b=jRNLQfeNLItLA//Cjm1tVFZ3Df4sm8yaZ0uRl+G4M8kxuZg3xJHbUh69nEeZsinfYlIP
	 ITRDslLcW17lVDGg+nb3ntBcErPbk6n4hgCfsSuDQqeBV2PqPXVBgnTKHiDf/pI6tS3T+
	 UeyHFuGTCjYkPD8bznmu0GswK5TXEOyujjQ/2Z75Y3+7w0OrlyQEHVHiZQIhXttYSw4Lt
	 qK7xaD+LC9N3pTqVuCsC1+KVAl+n5lBI55TKLbkaTuHM0vLHp2tmQGasDQNoyUbb/+GNB
	 RnH/D8IG1IHbXVesv2J6s7hUGpZgoJM1y/SuXTgH97H419+XAwfxfrw8CQzO7/Z0wCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449711;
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
	bh=0rYwa5QRWU7DAoZ3P4LntLR1zZ8+CDa5AShDoy/1Vp8=;
	b=lqjF1+zgpS6GuboPMRAxceV1NHzh9b5xis+U7nWGyH5Tp34pvgpsIDFnOiDxv99sQtx5
	 xWT6P38mF+IQvqeEykj3ya8pFBQNBdQ3KHc2dNQxVeBPDgCEjgOiDsE6Y+I8RYfHsEs4W
	 hvVz9bop9UHaWJ/DEXyWwbfzt6cfIc+FEoyTcW0o9mUHONkmzWbn7LfuC2CYtNCyl6Mlr
	 NccxZCaLr+W/cLjP6H8X2Euba8Dk0BCoBjGc9lhI6EFb4ZaOKMDmL4bxWyM8Aj/JX/dDz
	 jDLu7PdTIifwkBUk9ekf/3hYd5EVuzLOzxonlMfPpbx5jEeRrVoiIUYvc/AF9IZcqjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="x9Z9/mtr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.44
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6456606A31D;
	Wed, 16 Dec 2026 19:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6456606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x9Z9/mtr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M5niO26WMmlQm+OU/bXPl3xj3hthKGK5hpQIRjkptvfRkppTXWz+A1GrsNIPXKxadl5AzJem3MrDSPBXM8ksu3+VqUTsy1GZeyiNISgZh2Wa3ROnuWmtlBdt0nCS0a59YlzoG4wicbR3SRlarUi9SpPaGiT/Tt++KZzfl0Eehp6GS2YiKXiCB8otFvnLfmMrM5knY42RpiR65g5nxpyr/BZwyXEAv2OPWiQvZGY+p61UCjUXgercN/UnDDq2N4AMDGUYBt7igcdVp7+03K25dYJYAT+IYvAEQQVi9zF8QMhPprlGLxN8IZwN0mZS9hLxZFpXfPYMcZgOS+CPwH2HRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0rYwa5QRWU7DAoZ3P4LntLR1zZ8+CDa5AShDoy/1Vp8=;
 b=JsspMRoqjG4SWaCMIw74WaHHRJbMtNoPzkKR4cNie4Ofxb+SekihXxqeroTO8ZIkOE8EaOI4UueotK0g66YkSQ9Xq9xesVQOusnW7Uv1fCyPK5hd0KrOIiM5erPdqFOQwXZL1iTze8eqrA5armUV6A/ozkFJEb/CTWtB8p5s9fIyhcwMLclG1ClBKSChaRFT5Lm2UeNkUCq7c5rijLELbfZQfm9Rr7vbR61+awZgav5IMeza+/Q3Bp+ZSMmhwFiFE9y2ti+cfsI5hloXP+BA+yGKOtKGfN6DIPth4POT740FjyVtMUFh9WgpUqhGeNmcQtuZyo8dec7GCw+bPXZJzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0rYwa5QRWU7DAoZ3P4LntLR1zZ8+CDa5AShDoy/1Vp8=;
 b=x9Z9/mtrBJJ56LWPb1VlA8+C9ciJd+70dtaLi5QMoYaTS1F5PbyPIUc/U52MpSGCs7DeV87PMpndNicruqMN9Mn3gzPgXIkV+5PHa5EKmJcXrujSdh6D8nn8VIWwplv4+/YeJhGyPX6zZjxURa+qn5xfOAHnlcDtXyjPttsCkkw=
Received: from MW4PR03CA0314.namprd03.prod.outlook.com (2603:10b6:303:dd::19)
 by PH7PR12MB6719.namprd12.prod.outlook.com (2603:10b6:510:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 19:35:02 +0000
Received: from PH7PEPF00000010.namprd21.prod.outlook.com
 (2603:10b6:303:dd:cafe::30) by MW4PR03CA0314.outlook.office365.com
 (2603:10b6:303:dd::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:35:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000010.mail.protection.outlook.com (10.167.243.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:35:01 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:34:59 -0600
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
Subject: [PATCH v8 04/20] fs/resctrl: Introduce kernel mode enum
Date: Wed, 16 Dec 2026 13:33:37 -0600
Message-ID: <996ae7ddc1b4c32aac40a93f372fcaf79867c181.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000010:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 246053e4-760c-4803-d436-08df5babad74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|7416014|11063799006|56012099006|13003099007|261009223027099003|18002099003|22082099003|260925022911599003|260925021911599003|261022105027099003|260925021311599003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jLnFByuMvkp2B6y319WWsi+Sq92eWHb0m8HNFPAWNyW0+mYZ4w2BYdzwLZuzkui4BqQuqNJWy+fU9JZNAnaKjUxS2L8E/F1kPMXBRM47A75DZV6i+Kev78+YUXkefTzbiSfKMbPoYoPGCSqAxJnSh0J7Zmo5/xduxbQI1Mxlh6DpaYI4LuLC7MrFxh/zoD2yFzFYvQiDOA2recR6/ej5mzPeSDf41VRxM690MBQIgkuEEfD+4HLw99b2Mg5o61GSOVl3ZAgHb4bz87M40Atin07Xy95tQJzQ7uqJFLXuMLqpocoGQzLN7BNEqHGP6kl79BIlAxf2/dvdIED8unDTR/JgaBvdjphjS3RT4lZ0DCr7PolnQBiUO6twXeSPKXZ9H3oI9BK5Us6oSoXfXUkY9LoRYACSvhV/p39HFtbO6sy8XOGOEq4qkYhCFXte8n2qAmQ5Dxrg9i3gKvRzl7ypDmayZiprTYmOYE4P0WK/iQRTzdvO8QwoRT8r70IJIRUWuTSL147qo9XUnsglhFtKhEQxbwxLNEk/+/+e7NAyHXxnZ9QpfSpuL40AR5c1V/wrF14LdZCw2MuajO89PUjwlv2aPxaykNNfzn4LJTHzdaL1wh38SzzSKgPsreKG8aIb92mKvhhOsYr/hAnWnTHUZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(7416014)(11063799006)(56012099006)(13003099007)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(261022105027099003)(260925021311599003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zI8hOUg8H4bmrAk4maHG96bjGtWc7zmz4kM9LRhT+xTMuX7Z7vJ0cB8FOp6doSbDlIG/S2+s+8fieBrJUM/+3r0cQekLXzuq2M/A4jROgmhb6sM9oAMMF8pvHLh6CPQlk7Pb9L7FPDcp9fL5xq6jvCg31CR0j2d7Z1zRt1Sd7tITQNFVMVrSSnUvxjRL/diaVuuQT3v9D62hszeV3AULH2HIB2JK9YboILz2XpmoeyWQvan677Nl97qTZDmHnpnT3xxERYLFjAPbIiMbS0D4ub7dsiJ0a5xtlvFWzYOhUhSR0qAG7kEIfX2Sl3QY1ursDZW11ZZsdFn1ezH4TlOZFB0dFCGbgBOrDT7XFfYx5W5NDDt3/lw+BwqtnbucLHSIhuZyPG0GViuwgzqXeRZ7790lOOIxUhXyrsDYpabCHmODIetBGJiNZRM6CI2IWbsd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:35:01.6341
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 246053e4-760c-4803-d436-08df5babad74
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000010.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719

Kernel work need not use the CLOSID and RMID of the user task on whose
behalf it runs. On x86, Privilege Level Zero Association (PLZA) enables a
CPU to use a different CLOSID and/or RMID while executing at privilege
level zero.

Resctrl needs common definitions of how kernel work is managed so that
architectures can advertise the kernel modes they support and user space
can query them and select the one to use.

Introduce enum resctrl_kernel_mode with the behavior of every system today
and the behavior that PLZA supports:

- RESCTRL_INHERIT_USER: Kernel work uses the CLOSID and RMID of the user
  task. This is the only behavior available today and remains the default.
  Naming it allows it to be reported and selected again after another mode
  was in use.

- RESCTRL_GLOBAL_ENABLE_PER_CPU: All the kernel work uses the CLOSID
  and/or RMID of a single resource group, which may also have user tasks
  assigned to it. The mode can be enabled or disabled per-CPU; on a CPU
  where it is disabled, kernel work inherits the user task's CLOSID and
  RMID. This is the behavior PLZA supports, but the mode is named for the
  behavior so that any architecture that supports it can use it.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Changelog update (Reinette).
    Addresed the feedback from sashiko.
    https://sashiko.dev/#/patchset/cover.1794437052.git.babu.moger%40amd.com?part=4
    Added documentation for @RESCTRL_KMODE_LAST.

v7: Changelog update (Reinette) with minor changes.
    Code comment update.

v6: changelog update and code comment update.
    Renamed RESCTRL_ASSIGN_GLOBAL_ENABLE_PER_CPU to RESCTRL_GLOBAL_ENABLE_PER_CPU.

v5: Collapse the two global-assign modes into a single
    RESCTRL_ASSIGN_GLOBAL_ENABLE_PER_CPU value. Update the changelog to
    match the enum names and descriptions in the code.

v4: Updated the changelog to be generic as possible.
    Moved the enum resctrl_kernel_mode to include/linux/resctrl.h.
    Updated the code comments to be generic.
    Removed resctrl_kmode_cfg from the code. This definition can be fs
    specific only and architectures dont need to know.
    Changed enum name to resctrl_kernel_mode from resctrl_kernel_modes.

v3: Removed resctrl_kmode definition.
    Changed the kernel mode definitions to enum resctrl_kernel_modes.
    Used BIT() to set/test the features.
    Added details to changelog.

v2: New patch to handle PLZA interfaces with /sys/fs/resctrl/info/ directory.
    https://lore.kernel.org/lkml/2ab556af-095b-422b-9396-f845c6fd0342@intel.com/
---
 include/linux/resctrl.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5190..3e2da56427a6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -716,6 +716,31 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable);
  */
 bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r);
 
+/**
+ * enum resctrl_kernel_mode - Kernel modes
+ *
+ * @RESCTRL_INHERIT_USER:
+ *     Kernel work inherits the CLOSID and RMID of the user task.
+ *
+ * @RESCTRL_GLOBAL_ENABLE_PER_CPU:
+ *     All kernel work uses the CLOSID and/or RMID of a single resource
+ *     group, which may also have user tasks assigned to it. The mode can
+ *     be enabled/disabled per-CPU, all online CPUs are enabled by default.
+ *     When the mode is disabled on a CPU then the kernel work on that CPU
+ *     inherits the CLOSID and RMID from the user task, effectively the
+ *     kernel mode becomes RESCTRL_INHERIT_USER on that CPU.
+ *
+ * @RESCTRL_KMODE_LAST:
+ *     Alias for the last valid kernel mode.
+ */
+enum resctrl_kernel_mode {
+	RESCTRL_INHERIT_USER,
+	RESCTRL_GLOBAL_ENABLE_PER_CPU,
+	RESCTRL_KMODE_LAST = RESCTRL_GLOBAL_ENABLE_PER_CPU
+};
+
+#define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
+
 extern unsigned int resctrl_rmid_realloc_threshold;
 extern unsigned int resctrl_rmid_realloc_limit;
 
-- 
2.43.0

