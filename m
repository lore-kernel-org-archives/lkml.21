Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662519;
	b=jHLv5qSVjbdLxHqBQNCavBsCTJzMAQwt4H2XWY5P0yziKFDmoePrDSNa8I41bAg07s42
	 aPqLII1gmzF1S1SY41c46DJR5IrLcZdgeuef9x0wbOFBgtaL8xquuyhRTgUlggZx/GRXv
	 dq4y9OqfPyw+5v5YyOVfoO/hNoYWlVP/3lzHAQv+i20RltIOscGcyWKBE/zXI+VM2w6zU
	 2p89yGZUrRkSS7fkaLI1zscYm3u7GH12ls62X/nCcH4bR99kFmVWRP4KQ90G0N10ziCq0
	 BX4VHzBEtclHZymqZdabADsSp6EcRBbiK+Y3HCR6541azjLbZG5P5kMorCaWpd/5k4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662519;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fpGIo0XpPgDJVBbXADbJ4jn30cYSvFSONkDChvBo+i0=;
	b=5kIjzz+Ih0IgRsq1uMMAU9Xq1bni1Uh7oByt4ZIlhn+C30/utoHlR5PaM2FmLItTNL6B
	 wSRUO3Vop9TqwKm0dhWXxDaE0kjyijxBqg2Vc4vRMpLmN5UnYK8qDCYEELarPp8nCgqkD
	 h8PEyu5mkrf04eDK8HVMLGT/T9JLDeScBvZT9F9oaSzThMDd1wpECc01tTx+mIHiV7Rf5
	 Ni+LuPPPOr/ppHrEl7bECLm+ZjxpJpdg+3OADXfgw/A5rjsQJl1Oej+DLoNYue3im4quC
	 NrKz+XLgOMGuLH/XLk93Tcjy0FQ7++0uHvg7mysHOnhbFSmtoJyoB5U9sp005gnHGtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OkMag5is;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.44
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013044.outbound.protection.outlook.com [40.93.201.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318B7606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OkMag5is
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hlfmB7HTIW9jxcBOUb8OhA3oeXO6TzgN+wsOL8YwEYilOkz7wwMmp7+N10lsyJ3trvMcgHqILk8fVZ4l8Pgw+WyTz/ZKrfVS4mEn2g/RUO48J4Iiz5QObQv2RKdXoZ1P7Zu/YXAZDgOsSJ+UpScF0bJb+Mt/NslxcvV2OqiG+TrRD4IC0DhrZT/Be00QkWFVzDd1nQzfZ/Mx8QJ+qZlN22qcrXv/c167Xkvigdb2ajmLbeL8BW49jpj/XlHXCPF4OHHkpDqAheEpqWIQcLHs3h6QpX8q3PgY8MBPCXS4DCbzKAWNmHr5AUKLhz+TI1N7r2/eL0GHZS9rDo5i3rXlNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fpGIo0XpPgDJVBbXADbJ4jn30cYSvFSONkDChvBo+i0=;
 b=uiU7MKyhopKeyskZciNaSonW/Xs1TLH0d3EXjgLmd1nNrpozqWW9vZGFOWynsMiZWD67u7aBCjYQA3aVQLPk9CEvJW+CdpSNLFxvsikbr+ATY0M2YVm2sOJ2lllALTj9pqiNNPhTn4QZnVX8BvKtfOg0onueUiSKHwWsoHr6Z1tVJJ7HUV2asTBokflqQBAos5xPvpgQlKiF0AgLFciM82kta1yiSdxG+EtOZWOPsZJEtvscjZ339h6WnMUcjkne63GfF8MkkffxPMYwMezwpvBGpgb0+KVXwydlBENef2X9JDMwaXQcNNOaBNa30+UI5NBEdCnQkRWVWxYWl+qn0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fpGIo0XpPgDJVBbXADbJ4jn30cYSvFSONkDChvBo+i0=;
 b=OkMag5isjQEjtU/ePvKTKHNNe9V28lwzvcAlwv4h6HAGj5t45+heCzaRPVZIQhDs9qbCVGmQpWmKQZy1B0DoSavGV4HhRtNCQp0PQsM/64PUdguULEcKm/7jgnCiiFpfu2GPUjvqflWhl6tKWlrjNYQC4GosQiaWWbNxOHrPqOrFi4reF5XYL5+jUcrgfseFEfbMH93F87KSHUi8lnr2JIo//md/oCO3HQ6ZfxSE8P4uwGOV7OnO0JvqbeGQd1NdShOY4pRX3vyVslCGwqHcZyQ+iJZ1NsRcDU94zrT5BDCkhuWjLzk28aNLBY1Oce+WcLH/oFD5t56uK5UK18zeog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by SJ1PR12MB6074.namprd12.prod.outlook.com (2603:10b6:a03:45f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:55:14 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:55:14 +0000
From: Fenghua Yu <fenghuay@nvidia.com>
To: Reinette Chatre <reinette.chatre@intel.com>,
	Tony Luck <tony.luck@intel.com>,
	Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>,
	Babu Moger <babu.moger@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Will Deacon <will@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Kevin Huang <kevinhuan@nvidia.com>,
	Shaopeng Tan <tan.shaopeng@fujitsu.com>,
	Richard Cheng <icheng@nvidia.com>,
	Matt Ochs <mochs@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Fenghua Yu <fenghuay@nvidia.com>
Subject: [PATCH RFC] resctrl: refresh forked task's closid/rmid when it is published
Date: Mon,  7 Dec 2026 08:55:01 -0800
Message-ID: <20261207165501.38342-1-fenghuay@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0007.namprd07.prod.outlook.com
 (2603:10b6:a03:505::12) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|SJ1PR12MB6074:EE_
X-MS-Office365-Filtering-Correlation-Id: 97b64b54-54ee-438d-4952-08df5482dd32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|18002099003|921020|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261021121427099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	Q7FSTT03Tb81Rjy5er2+oMBMjAqlJ++QecxWUVvFLxPeDX7IP8gZBDTjbRB+ytcp7X4VNZQqTAecChc0EwN7MhtEdXiJn8WFWi1mkuicTUW4usCNHKp3OLoTVtunsSgVZ2sgQQWvPTBdPGOHgGzCMM1Ztv45VonAa5urJDhVqHpqKMiJF63IcGs79cnftLS1QpRfol4EnDUDojz9ND9WwLa/zwQ7eATZDJLrDRppLbazX+fgzu2peu4VAtGLOOyk0u6EJredXmdYjqz0+UGmlK2Xpb3AVFuAfRM2nD4LucKi+7vI/w8K+cZVPwkWNZI0TsmafqIUm0ZBmWwt7HPTOevkCyoAeOl5jL0O918AgRAren7UjB/hLqcBDMX7gRWAlF5gPzLIxbv1r9wacSQBx9m0UrjN5hcRNbCpjNPKSPejaKQOD+GPQY5Nwag5f8Mu3CG9kIeyKbdLaXswEvoZE+yHvdtui8UvyiFC2Zyx7T6fY7jLwLweP2CUll+IbUADXO6Ezur59ovJo/a7K3DKWzONYdZ7Tp9AHfSG1ZCR2Lh1IUB8O7zPR4+GuvlDJNEfd/N8nng7iASjaeNeYn930Zk6keTLJFTfL4qjCnX6rXPqz0KL3LgDpcWIAEplAPnMmXf/+f81vtREoM/QmRGJWTfNNYdifbVmjnhzYP9V75Dv9hPfbUART347ZxX4a+6DzPXgIDUxCudb23DT3va0qw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(18002099003)(921020)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jGUZr9HFeYo7+EbRzbpnvdLSJ/+wTJ+y3276yEn4SzSfhPxaXQ8G0ucnhnzY?=
 =?us-ascii?Q?t9xsn612SYUCF6sAyYfYny4itf0bO9h3RUbDDC4TakllKza2kPFKejxWjxYF?=
 =?us-ascii?Q?I1PW+T6lkDd6c/oaMC1dHAQmPAxQkqhkAe9GYRWE7Zdh2RsaBo9JtIj0NoaS?=
 =?us-ascii?Q?Zu1HCoqNZld4/pAYzYmjm4J9LvKtsDFsjV+lIao1Luuh/Fl4qTcFkxN1J+Xx?=
 =?us-ascii?Q?OiYxAOiKX8a8qhsbcOYI/wC6pDOmIFaDADcgCq65Y9G/AfbCb6Ewhoi1d7nE?=
 =?us-ascii?Q?aCuKHAOLSV7KTjr43fxYKa1FMtsHjp+kGKMIAI2Rz2COKnyF8nJnD+c/pgSS?=
 =?us-ascii?Q?cp1EpTozE19Sx+SCfmJN7AcEuc5HBp1o/jGUsrqMAsJ+lVxy2xEkTlrRBN83?=
 =?us-ascii?Q?p4hk5dQL+2nxIR9H/6wSktZU421Nu7ulKGIyprVr8X2eay3rlDSfAUtegjOL?=
 =?us-ascii?Q?itTBLK8qNZX0seKYHexLVG/innn06J7JHB99ppN1ufXgS9hsZgJGwYMFWtbK?=
 =?us-ascii?Q?sz2jkeLuK3EFRZqNA8XmkayJv/Sen5k3af5eB0apUlD9cNL/I0yPj/86Huxn?=
 =?us-ascii?Q?sK9zngekxTPqpvuFSw1/oSu5wStEHDGvMofnbK4jTzqCxW6WxIkAi7ByM79g?=
 =?us-ascii?Q?OIG0naXgjEwxv+50XNSymN0BCJpoH/HgGIM15hsXBYWwLaRtkiHK4+VefXS5?=
 =?us-ascii?Q?pxbGjJWCGAMc5X8ZdtMM6mOyCFEpamtd7BmFLPz8xfhyQUtO+ZqU9xo2Nq3A?=
 =?us-ascii?Q?g1eE9E9oiZsXLpdNEEj6R61+kd5WXRDmaKHO29s4JfT1QDTeu0IYlSUh1YLk?=
 =?us-ascii?Q?hzdZ3c3ZYzRyQTMmxgQW43GWMQYK+nr4tp3tA+kGg9LLKJTTWXpFcgFVEcjx?=
 =?us-ascii?Q?V1/m0YARAAUTFL7onexZnzLaqgAkJ1/PnCG77+y/GIs3kEyflnzy0EXLdQlo?=
 =?us-ascii?Q?Du/wlNeUOxouLEOKXYu0H2ed0deu8KLvFRsmVbY4kjoUs6IRPyrYOGYi5ske?=
 =?us-ascii?Q?5mZaMRd00W605vxfcmz3+tyExfCDwTXKP4Av64ObmcXZUNw8urIQjvsVcb8x?=
 =?us-ascii?Q?tzy6RSnWjaiwfL+TkjRaCep0C3mFXueBC/ubxgRhGPZ6q7YsZ555vgjwE2Lh?=
 =?us-ascii?Q?XcA+/ZbOsb7DQ6PBnpbrluG8m0EuWQN9id5BdrrP2lhafWpJPdZixjaLHKzI?=
 =?us-ascii?Q?yuQxfqFuCC6Cp7+l71zpuJSfc4prGQ37Xc5yCTh0xtS/f5K+28hO9AJgaWiV?=
 =?us-ascii?Q?vMKefNm2VujOxU3AwKSaP+5QPOX9thms83rZ3QuVo6zUSP7nr5wDZTIE9CLe?=
 =?us-ascii?Q?gew2dqNY29dtpmsO/OpTdkl4Ah1maz4W5/7iN3Wa0jY7NHuApLoivkBSa0v/?=
 =?us-ascii?Q?YxJagtyjvXrTirzhP6XR9GzmAo7QVEqVte40mZ4IBNy+Yi0JGx1ofb6v0B8u?=
 =?us-ascii?Q?zPw6AvM0o+d5Ck0pnat+ciuvV772QaBinQ/01DfK+R8x3c7oE/ZbLMw2V9ns?=
 =?us-ascii?Q?AZzdhemqW1Ygd0AU5S7WGSg/9fbmV/4RSYd/vJIdjNsCjHlu8BDWqziB2Ln4?=
 =?us-ascii?Q?DzBRzQkvPLUvKVaL0LM5pG8SM4lYAmyPnQn7+fDDHauIKL+DlX4VtB8uEKun?=
 =?us-ascii?Q?WWwBqVoCPzxpF52LquzoHgEpVpYO/u/3HFuWRKjpNre2w/CZgDGth9fKzo8n?=
 =?us-ascii?Q?aSDl1bRAXvO+bhyoesU6gjQTfouKq3pBLJxFcx1molo4VTMfkQlGnezVOflN?=
 =?us-ascii?Q?99JAJVmA9g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b64b54-54ee-438d-4952-08df5482dd32
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:55:14.4929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m3AUQ/URgI035NiG9tlq+KHDoGBk3uOKTTPt9Q/CyqnlDeq0T3hjy35KT5UEo/D72Hb3RQTYma2hCzwb/6ww7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6074

Removing a resctrl control group while its tasks fork can leave a live
child carrying the deleted group's CLOSID. Once rmdir succeeds the child
cannot be read back (its membership lookup fails with ENOENT), and when
a later group reuses that CLOSID the child silently shows up in the new
group's tasks file without any task-assignment write.

copy_process() calls dup_task_struct() to copy the parent, including its
resctrl closid/rmid (PARTID/PMG on arm64), well before the child is made
visible under the tasklist_lock write lock. rdt_move_group_tasks() walks
the visible tasks under a tasklist_lock read lock, so a child copied
before the rmdir scan but published afterwards is missed by the move,
and keeps an identifier that rmdir then frees.

Add resctrl_arch_task_fork() and call it right after the write lock is
taken, re-copying the parent's current closid/rmid into the child. The
resctrl scan and the publishing of the child now exclude each other:
either the scan ran first and has already moved the parent, so the child
inherits the new group, or the child is published first and the scan
sees and moves it.

Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
---
 arch/arm64/include/asm/mpam.h    | 13 +++++++++++++
 arch/arm64/include/asm/resctrl.h |  7 +++++++
 arch/x86/include/asm/resctrl.h   | 13 +++++++++++++
 include/linux/resctrl.h          |  3 +++
 kernel/fork.c                    | 11 +++++++++++
 5 files changed, 47 insertions(+)

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 70d396e7b6da..e63a450ae7bc 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -63,6 +63,19 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
 	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
 }
 
+/*
+ * dup_task_struct() copies the parent's PARTID/PMG into the child well before
+ * the child is visible to resctrl's task walks. Called under the tasklist_lock
+ * write lock that publishes the child, so a concurrent resctrl group move or
+ * removal has either already updated the parent or will see the child.
+ */
+static inline void mpam_fork_sync(struct task_struct *child,
+				  struct task_struct *parent)
+{
+	WRITE_ONCE(task_thread_info(child)->mpam_partid_pmg,
+		   mpam_get_regval(parent));
+}
+
 static inline void mpam_thread_switch(struct task_struct *tsk)
 {
 	u64 oldregval;
diff --git a/arch/arm64/include/asm/resctrl.h b/arch/arm64/include/asm/resctrl.h
index b506e95cf6e3..8db103f31030 100644
--- a/arch/arm64/include/asm/resctrl.h
+++ b/arch/arm64/include/asm/resctrl.h
@@ -1,2 +1,9 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #include <linux/arm_mpam.h>
+
+#include <asm/mpam.h>
+
+static inline void resctrl_arch_task_fork(struct task_struct *child)
+{
+	mpam_fork_sync(child, current);
+}
diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcdcfd87..862f92b0258f 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -153,6 +153,18 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
 	WRITE_ONCE(tsk->rmid, rmid);
 }
 
+/*
+ * dup_task_struct() copies the parent's closid/rmid into the child well before
+ * the child is visible to resctrl's task walks. Called under the tasklist_lock
+ * write lock that publishes the child, so a concurrent resctrl group move or
+ * removal has either already updated the parent or will see the child.
+ */
+static inline void resctrl_arch_task_fork(struct task_struct *child)
+{
+	resctrl_arch_set_closid_rmid(child, READ_ONCE(current->closid),
+				     READ_ONCE(current->rmid));
+}
+
 static inline bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
 {
 	return READ_ONCE(tsk->closid) == closid;
@@ -199,6 +211,7 @@ void resctrl_cpu_detect(struct cpuinfo_x86 *c);
 #else
 
 static inline void resctrl_arch_sched_in(struct task_struct *tsk) {}
+static inline void resctrl_arch_task_fork(struct task_struct *child) {}
 static inline void resctrl_cpu_detect(struct cpuinfo_x86 *c) {}
 
 #endif /* CONFIG_X86_CPU_RESCTRL */
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 10dfdca7f4bf..811c2aab510c 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -10,6 +10,9 @@
 
 #ifdef CONFIG_ARCH_HAS_CPU_RESCTRL
 #include <asm/resctrl.h>
+#else
+struct task_struct;
+static inline void resctrl_arch_task_fork(struct task_struct *child) { }
 #endif
 
 /* CLOSID, RMID value used by the default control group */
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..be4c2d3a46bc 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -64,6 +64,7 @@
 #include <linux/task_io_accounting_ops.h>
 #include <linux/rcupdate.h>
 #include <linux/ptrace.h>
+#include <linux/resctrl.h>
 #include <linux/mount.h>
 #include <linux/audit.h>
 #include <linux/memcontrol.h>
@@ -2466,6 +2467,16 @@ __latent_entropy struct task_struct *copy_process(
 	 */
 	write_lock_irq(&tasklist_lock);
 
+	/*
+	 * dup_task_struct() copied the parent's resctrl closid/rmid long ago.
+	 * resctrl moves tasks between groups (and removes groups) under a
+	 * tasklist_lock read lock, but only sees tasks that are already
+	 * visible. A group removed after the copy but before this point would
+	 * leave the child with a stale, possibly reused, closid. Refresh it
+	 * now; once the child is published resctrl will find it itself.
+	 */
+	resctrl_arch_task_fork(p);
+
 	/* CLONE_PARENT re-uses the old parent */
 	if (clone_flags & (CLONE_PARENT|CLONE_THREAD)) {
 		p->real_parent = current->real_parent;
-- 
2.43.0

