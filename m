Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449724;
	b=Q0sf/jUmoSn5TdD2l+xtd2aZF8i+SJWaW9MmElFCOa94hU6FuOD6BqyZGV+z62oifUL0
	 wfjU9IiwoZZIr6iaUT3y3ea8+AjJ96P2tyNsx8ra25jQoI5TygxcLpJzyxSOF47QEdssG
	 I3icM0m3+pyKa48xsYcfU5gHagDc7VuDPESBm6zq7C/Pr32pkp4qzck97NlEa4fC7zNEz
	 6Fzyy/ZsACd7bhkG8R0faV+F2okAxZaaeMinoPVkR+p/Wbe4MzEBcDtt0/hs5mB0YZQAg
	 X5OF/KQPKwj43vwaQv4iqLeuLQ8pp/QdNA0szw59Uki9CBlOnVjsOxmvrplAeVIfLVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449724;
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
	bh=yjTyiixMHCDeAom8/h8awXUnIBFIyaNahTSlt15qG/s=;
	b=ptPfLOPiM58SLCixyMqsWhXI2ISI/QV8UmIbhwS+LwhofmMj2vk3EcEOKncoAygkTIY9
	 10aZZmWughCoEpD+SmoarYqHi367PizIyaerSPiZGc/pdTXIKQ7oTpE8nnx5OCL5vTOOW
	 Wo+1LGtg+fothuK0HJAGT+2H2PepMU8FPc+sTqOPlxKgs7R7cl2ZHLWel9bIiKMG+2kwd
	 hFME78F4iwIMIBWnqMtSluZhay74PLJb1mE5XCQ4sW6XUIPafMsafu9T0r5fFnp0B0vzY
	 lKrvESMQfP4i8yW0aSzU8STna1I63rht5HOpAZMqI5DSvhplnG5wd1DtZ4U4ymTHmQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=21PVzFKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.18
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012018.outbound.protection.outlook.com [52.101.48.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1126F606A6A5;
	Wed, 16 Dec 2026 19:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1126F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=21PVzFKv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nuRR57nQR58CaB25yaeTTGa33uwdv76hmGE1GCj1xjzyT3ZTq/d2an3F9oVWdyrJi78IcsgrJcv6IESm6cEV/loqCrKSyAiAGxg/TiUmrq2EyjKecknbawT5dGUGOuqCAx6E5IqTF7uK8oFBFR8onMHp3FfIL8Ki0SqV6uUs+Uda8HfQbVBZtzUhhQWJCndrlUh/QqhOzm48nW4iMeQtLDLdnz0L2H/zxfN3QKHofYVb5+cOXMk8blmOcq16HEiXB/ZGvKZLSjMRPaF87fmBO4QrMab3yXeKD1Z8PbNPh1OfZeSO2g8e0gzV/y/TPBDI8hGsJg+I6zqORer9VQMb+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yjTyiixMHCDeAom8/h8awXUnIBFIyaNahTSlt15qG/s=;
 b=YmzIk532OZQ9LVlu2skxbRqlh3G/yznwouZq09QPKJRD3hdhzpXO8X5BDDjKuRloSIGM7Z0YTAW4d55eWHxPYPQVnpCQ4jTvFhwkHgSt1lIOvPpNR8h5F5M3IdN/W71RbHE+4bsd5/kjRsUEmt4zM/f5WiKOS+DcRwKTX8q7cXXug2WHxRjCXLjZYfjE74WZV9zgLLP9q8TnxYUqf8QdFHUG/u7In3BxcwQX2gb+ovAgIt5ics6B2VWKIokuuRU5V3hMIAf1tEiAhoy2qeMKxfQ1dJ6v2NcyrRKaupK1sS+/zSXoHipnvxY9fHeGydyD6HKBzRuInfoCE8m8YnAARg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yjTyiixMHCDeAom8/h8awXUnIBFIyaNahTSlt15qG/s=;
 b=21PVzFKv0UiBnBSXk6GYcVFL698a7fwhisiiQhfTE5zHbMjCJID0+IRua/Hmy3BhS5ZbrLLoGCI2r3lZxQPvTlDQxNcpwH831Ngp4yZzo5mg0ERIiiPITqDs3A9SJYd/wnmy4qvmcxgIW/6ZrBzt7LKjtb+eAyOMTBvyRobctnw=
Received: from CH0P220CA0015.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::35)
 by CH3PR12MB8911.namprd12.prod.outlook.com (2603:10b6:610:169::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 19:34:54 +0000
Received: from CH01EPF000BE948.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::47) by CH0P220CA0015.outlook.office365.com
 (2603:10b6:610:ef::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:34:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE948.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:34:53 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:34:51 -0600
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
Subject: [PATCH v8 03/20] x86/resctrl: Add PLZA MSR definition and field layout
Date: Wed, 16 Dec 2026 13:33:36 -0600
Message-ID: <5fd23f0fc64a286df3ce12a0a53adb8e2cb32b6f.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE948:EE_|CH3PR12MB8911:EE_
X-MS-Office365-Filtering-Correlation-Id: 586b4bc0-feb5-4377-9af1-08df5baba8b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|22082099003|10067099003|261026121527099003|260925022911599003|260925021311599003|260925021911599003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	QFle45pv+ZkWqP/ITrDrhhswdz3KzfiuB39XDqXcXkKfy/+fkBDz6q4A3QSq9YMSX2Od32pG7eByeh/9fKXMufuYGitQ4T+NtVArLCHnihXD19jxl0eJbyIz4L38S+kO77ulyxrcMSRkBzkJo7OcCS8OgMsN9BpK9WXa/UiLRhzD6F1Su6p+ogES0tglbsZQQC103rVp4lk8CYAQk7fDDWxPiprZbCh/BBqkxDPiZvo0PiLLz0/Eg2nGeJT/BzLU80yp6uwWdFDyP9ncoN9dtb84y+XpxCUTCr0OF5bs5xCrqX0/mQMOMBabyvyrC9tslgYvsZE7JwntFgqcBoo1oXemKSsqSRI3+c2UyqG76UIOMhESo6IMYFNYrt9XjlJsB22/zjegpx57JL4aIUlG86AZJsDdkAXDH3s6zRumBmkXayq6tI/UB1idOvyTcQxUwjaequvPwGqmQiAHuqv86bryx5VrnyRoM7gk0AgSAjj+CQLLzErC3vsyb6dX2H9EqkBAPHaDvAjv6fDgHAABiu8rUs0dIGeEiadaunGCpqAslC868MtwKk0I627YQykpO2bB+uKo0NiBBV2vtAhnSgZoxGNeGq/kXUxDlbxYj1BhvViT7RIQ4IY2Uw2qXIqAVHjaLw5zOhilPgNB7r8iEg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(260925022911599003)(260925021311599003)(260925021911599003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/G6vvPeQG+CIv4mqtmaUw5TvGh5onCS0dneGl2ypb9F4RVhGBM3Jp9MlHFbaNxENuOFuzNaNYRkMnOFNgNh3HEUs4GTz7I8ARQ8sHBL+Do6cXAS+QUxwOc8GYfW4YPZmbq0SohKTz6KF1N9oqcQiFe+zKl7xiLKId9luxgJB0xLWRvgoRInGrZTINaJr8QCnuYYCh036iqY9DGgj5l17AnMBPTBx2YI0afRWUFC3OEAXM2l8qSmbko00LjyAJwDMWSOKL0w70354u3KbG10lvvIbKzfhGpBgC/ilgOG3wQQlkh5R77oMM+7zbkOo76KfSHvUxpm5a4MqCHNlc9B+uFnKmAaqjvqi2o5LmkD8wGoUdHIPgshS/UbemShTnHk8R0nhaL4jzZc9UKnZyH7emugfcurPeByWh6P/Qoxy9YC2M2LdZX/a8H1naCRaElWS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:34:53.7537
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 586b4bc0-feb5-4377-9af1-08df5baba8b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE948.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8911

Privilege Level Zero Association (PLZA) enables a CPU to use a different
CLOSID and/or RMID when executing in kernel mode than those used in user
mode.

PLZA is programmed per-CPU through MSR_AMD64_PQR_PLZA_ASSOC, which contains
the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
enables PLZA on the CPU. All fields except the PLZA enable bit must be
programmed identically on every CPU in a domain.

Make the register and its field layout available in preparation for resctrl
support of PLZA.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Rename MSR_IA32_PQR_PLZA_ASSOC to MSR_AMD64_PQR_PLZA_ASSOC and all its
    references.

v7: Updated changelog(Reinette) with minor changes.
    Minor code comment update.

v6: Updated the code comments to match general format (members first and
    details after).
    changelog update.

v5: Sashiko reported:
    https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=3
    Fix the union truncate issue on 32 bit systems by using u64.
    Updated the changelog and code comments.

v4: Re-wrote the changelog and code comment.

v3: No code changes. Patch order changed. Improved changelog.

v2: No changes. Just rebasing on top of the latest tip branch.
---
 arch/x86/include/asm/msr-index.h       |  1 +
 arch/x86/kernel/cpu/resctrl/internal.h | 49 ++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
index 82182af9140f..406b5bac26f8 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -1308,6 +1308,7 @@
 /* - AMD: */
 #define MSR_AMD64_MBA_BW_BASE		0xc0000200
 #define MSR_AMD64_SMBA_BW_BASE		0xc0000280
+#define MSR_AMD64_PQR_PLZA_ASSOC	0xc00003fc
 #define MSR_AMD64_L3_QOS_ABMC_CFG	0xc00003fd
 #define MSR_AMD64_L3_QOS_EXT_CFG	0xc00003ff
 #define MSR_AMD64_EVT_CFG_BASE		0xc0000400
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index 729ba81e7c19..90f7107056b8 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -228,6 +228,55 @@ union l3_qos_abmc_cfg {
 	unsigned long full;
 };
 
+/*
+ * Privilege Level Zero Association (PLZA) is configured via
+ * MSR_AMD64_PQR_PLZA_ASSOC.
+ *
+ * @rmid		: RMID programmed for PLZA.
+ * @reserved1		: Reserved.
+ * @rmid_en		: Enable RMID for PLZA.
+ * @closid		: CLOSID programmed for PLZA.
+ * @reserved2		: Reserved.
+ * @closid_en		: Enable CLOSID for PLZA.
+ * @reserved3		: Reserved.
+ * @plza_en		: Enable PLZA. When enabled, PLZA applies to the
+ *			  given CPU.
+ *
+ * MSR_AMD64_PQR_PLZA_ASSOC must be programmed on every CPU in a QoS
+ * domain. Each domain supports a single PLZA CLOSID and/or RMID, and all
+ * the fields except @plza_en must be programmed identically in a domain
+ * to ensure consistent behavior.
+ *
+ * CLOSID and RMID selections are controlled independently. When PLZA is
+ * enabled (@plza_en = 1), CPL0 uses CLOSID and RMID values from
+ * MSR_AMD64_PQR_PLZA_ASSOC depending on the corresponding enable bits.
+ * When PLZA is disabled (@plza_en = 0), the CLOSID and RMID are always
+ * taken from MSR_IA32_PQR_ASSOC regardless of privilege level.
+ *
+ * - @rmid_en = 1: use the RMID from MSR_AMD64_PQR_PLZA_ASSOC if @plza_en = 1.
+ * - @rmid_en = 0: use the RMID from MSR_IA32_PQR_ASSOC.
+ * - @closid_en = 1: use the CLOSID from MSR_AMD64_PQR_PLZA_ASSOC if @plza_en = 1.
+ * - @closid_en = 0: use the CLOSID from MSR_IA32_PQR_ASSOC.
+ *
+ * This allows PLZA to override only RMID, only CLOSID, or both. If both
+ * @rmid_en and @closid_en are clear, the effective behavior is the same as
+ * when PLZA is disabled, with RMID and CLOSID used from MSR_IA32_PQR_ASSOC
+ * irrespective of privilege level.
+ */
+union msr_pqr_plza_assoc {
+	struct {
+		u64	rmid		:12,
+			reserved1	:19,
+			rmid_en		: 1,
+			closid		: 4,
+			reserved2	:11,
+			closid_en	: 1,
+			reserved3	:15,
+			plza_en		: 1;
+	} split;
+	u64	full;
+};
+
 void rdt_ctrl_update(void *arg);
 
 int rdt_get_l3_mon_config(struct rdt_resource *r);
-- 
2.43.0

