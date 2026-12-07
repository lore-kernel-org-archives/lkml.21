Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659042;
	b=B8dH7tW7z2rBWhvGcKj9kkRGeUmuJ7ZzC5QFPhRQ2pXkEPpOxXntkHC/4cIxi+5yTcp8
	 oYBd4kgfkHnJ/d8dxtl+2OEBLAU4I+lTuiyHwJwHXd0ursdxJ5LhUzhRCW2blC26drcyc
	 VtwmjPfYHg6gb6g0fZ+ggJmP6sBn0NUYgDTRrcjO9h4/Je19GIcyspskFA4EjVqpsJudw
	 WjpZMnBFqJU3CNMgBxg80M15EfTmaZ7mfcPNLY7e6Wi47eGh9nEvSRtKSDJbl57lQ4R1u
	 dRNQry6UJ2GK9D3VO62+RGdwc01b/77toKNEgBFNCJ5sJwJL9Sus4BhRPjAJj1PL3Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659042;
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
	bh=OSzOdiBjwwre0jy8tSC2MpEc3v6bS11C1VUeOGmCaeM=;
	b=4RCz8rP57wwC4z7dpATUhKQULKSKBIIuEqMovMHOwpb6EQTpsk9onpmkeSiaNfJZJcMa
	 yOz7AvRyYa35jo3+Qw2mc+ZI1wbCCz2/QQsadZ2997AzOJWMiiACyZd+LlHLOi8ICCDkI
	 bLcQklqj0DAGIf53MvZuo8nUMh3xH+EEX8Df3JZi1EMvqEi3n+nwEpezCDEqo+sYsnfNX
	 yehID+ugWhAlfO6Ie2WGmvfcFnZrB34jxDnqC8K4kybagBQkpgQit280FrIrZnAoh5gPt
	 3fRSdGvEtBRudsIv72Wat5LV2FN6fgunn+HrV6Fmuu8bWsxhjpeuEHYlv2CcR3LlLQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PtJErJ2k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.60
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012060.outbound.protection.outlook.com [40.93.195.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684BE606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 684BE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PtJErJ2k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VFNkh9ay44V0UxDqxOwHZa4587fzDgaZOFYy5DgDN585LgcCoejNA5pN2AfvGhfHmzQhYNK+fCbYRXUr1nJtErBvdP2mkMPJF3ElU2aZAtN5LPVpW1+xv5knWdeJkVP4MSBuZDlDd8jBNMAzoDBvsAu9wDN6F6st/szlPKar/fUJ4J8Xu8QYqS0wYrVqv5QUWbxOiz1OpXLhINSLd3AJW8gIWHQ0XVoNHUgaVIrNvt2HwYfk2K+uoVKn9co5heDO8KoROlpOEIF/Qg1Iqq85GvLfiA3S8tSqJOrc7DwH++CU54t4diGsOIc5r6/WbAtrISTk8VNahuSEhiy6/qHfCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OSzOdiBjwwre0jy8tSC2MpEc3v6bS11C1VUeOGmCaeM=;
 b=x89vEecTZitQjI+oJHvL5xuw+swRBPRJIye2yGQ9k0Peof+J9cHe4Zv+fU88d4PNBL01+jd02sHildHDgRR27XukL2k4R9v2WLFh4slVy8yA7rRmQWvdJ912i2HqCy2OOEeOfCef6/Pmx93PtzqrFKbrDXW8/JLVfwxZwZv6TzwWVJonknafJIfKrAaZ6i1njayQF5gxYKnFtLIFrZNR8e/79TspJiCql830v8rZ6al7K3EIdd5ZnPwjHCP00kgHnGbEa6TAJaEmgomWHS0pyBPnu89uSGbIJxed/pj87YS8k+qhQwwEYYvmbjLxZNye7ZMJi8pRNAErJ36rCvajKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OSzOdiBjwwre0jy8tSC2MpEc3v6bS11C1VUeOGmCaeM=;
 b=PtJErJ2kFIwHVi2I724uoDEn5IN7scHed5EgIdGQBA1a8KhsgU2CqdJqSMRaNfA+703wihVXpM737QHIX8A8iW0ztozrVixJK5tOm7RnYRRTHRQtQzOSNf92plBTWrcLrOuiEmHfYV6YW7w6MyKAhKHFd3U0sEU54531di/YBSmfVfRjALqFwFcbANE11qw4qf2IBhp40YblyHK+T/ZqPBPGm7zWlY3Je1IhCCUmiziBxlPYJnVW/7AyFyRlj5BBEvo7ie8KK5oJ0ENKMMNRL3sRltaL0wRVcYNobWaH+91RG985q16nGsvNQVkWyPCpAc//Bckg51GydrWGgyPyzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by PH7PR12MB9256.namprd12.prod.outlook.com (2603:10b6:510:2fe::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:57:02 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:57:02 +0000
From: Fenghua Yu <fenghuay@nvidia.com>
To: Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Will Deacon <will@kernel.org>,
	Dave Martin <Dave.Martin@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Kevin Huang <kevinhuan@nvidia.com>,
	Shaopeng Tan <tan.shaopeng@fujitsu.com>,
	Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Fenghua Yu <fenghuay@nvidia.com>
Subject: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when it comes online
Date: Mon,  7 Dec 2026 07:56:35 -0800
Message-ID: <20261207155635.28851-1-fenghuay@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR01CA0054.prod.exchangelabs.com (2603:10b6:a03:94::46)
 To DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|PH7PR12MB9256:EE_
X-MS-Office365-Filtering-Correlation-Id: b382a278-2249-4ffc-c44e-08df547abb63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9aAYyECTg1ExSoCR+7XViVURvUSZcHs2eZuNjlBj79TrUoezRu6Fqn0QSV3rydEcuPAKoglkdujLB/79wLow6xjYY71DErCp//Io+JQcX6NsGTqFmSZ3UehFZ+iAANrOgJv4r14WeeRcPWyG9a9T2+hct+T6LfFLBd6O+KO4OqHtcMqJnSXL5ZXyPR5GJoYqkUCvb9lBgMHX7097QsmoVa3UnR1rWdi1guuEKfE5XGVtoNt85h56X74dj6oK83LqLFseImvgDlA8kr5IqInMnErG2mLESSinvUhxgakAtEh7tS2qJ4ZE8kdle8+4zUD4tnWdGgR66+Yx2CUgis/HS/9Dz7lzVOAKxGQnXgwCOMTjJGutUDOiqrdhJHdVNjbor4IEGGQCuUC0vonD+PAOH6CDP4x9wphRCDN6J5OpHvZDy6P/2qhUA9zOIdvNYI2FqvrHHGw6HZpz2GkBZWzMeJxdjELeA536WXnYWh+VYuOL6TjgO4ZyIKmrfGZavUZ1YxRK8h/ZAXXVBlZJWjKZSVOLYDM2Hd9n0WB9dMU+go8Z38DeocnK4N//aWga8Bng45bvxd/F3P+/X1ZfWZq4m0WL693zh5G+fW5NExQF3J9UBIDnD2de89bG1AO8WcEnWvUi1EpmGhDU97gYT1CuJ7vrlkyWuNZZVkblVMDqVus=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/8Www9UZ+7IOWT7LykmomjxXFERZBj0U8ZKBNVMQk+evsJMlSGzZj3MUrT8O?=
 =?us-ascii?Q?HaDIYDvp10zLI6f/WPEPs6ozz6bYtGMnjfdxV418KYlxhimo/WvxK63UJj+5?=
 =?us-ascii?Q?yAyUcRTFZ4fIppXTewM0lhO1sO7SXyxWCJgq1brQGZRd/fmix7jUBwJDd7+Z?=
 =?us-ascii?Q?2glHRc/7p2ZBlLqu0fe6Lz+GTecmww8h3xU7gxR7S8e47Pk9bUocuAITpM6V?=
 =?us-ascii?Q?C6Ut2tsXFubxj/BULr6edqEMHTuf+ls0VTFPdiDAfs55nYTYIQL/bqD56a8w?=
 =?us-ascii?Q?FhNFep4X0bODxLaWdJq7nRw4oYktnrHPQlPg8/fuVHzJrRU0fGNIiodVBUTV?=
 =?us-ascii?Q?uVGWiF3I99quy0cX+kLVcqHPnmrBcHAeKewXoxE3UUF7XHs3JfZDqVq2wjXJ?=
 =?us-ascii?Q?AKoUFC89qemxUptbzKMhz4yY/grvHarK6GPohNanYZfpyZ6mqz9Q4FYobuLL?=
 =?us-ascii?Q?QyktILxZaTsDHsUXPRntJ1MPw9CD/PTzzaWXd+H4iyvfmdDelZO7syiCuUHd?=
 =?us-ascii?Q?O/63eSwKbraXaUhVYVuMbw0ois1zYyAfBjEpb44Y/ZxfqQqDOpkc834PVtKC?=
 =?us-ascii?Q?CHYoSoSZ2zsyKe4lcoweQwJ875/hIVc7m5SPJ0QauwvQYd0BIRukyW7hEsgY?=
 =?us-ascii?Q?M0hqmfb+dzxISbMwGglT2zvGvA8cNs2lnu6W4fJZuEI9+a13UIlggldYHirJ?=
 =?us-ascii?Q?QniauLqtOGVXwwh8MkXOfAW1wW9pgQ014qp4CMt8TWBWT38/ZY6reJUTyNwU?=
 =?us-ascii?Q?Ez31ORCs/Ulxi2GG+Y7apa/gQ853t1Xfz3kW9QogJxc6f3hplkg81twJEmeq?=
 =?us-ascii?Q?5I19NRAksqqn0q9lbS06pFMC0BrXObZWjoCoF7l3uW/GLCJU/Btsyg/eaNDt?=
 =?us-ascii?Q?32AYrRfvQLv9uTazIVxHWgJvct+fI16bUjXLsZiBosymyDj0c8ENOD4i7f73?=
 =?us-ascii?Q?Wt1gEKJyejMS+pohcCEwUkZamqsaNjunLaxhkBzYjx5mb2rQ1DQYeLH1WAjk?=
 =?us-ascii?Q?CWKbzsy58EgxTCqXs89/tslujQdossTkVso5XlRyL42tqt04n/bmReOENqfB?=
 =?us-ascii?Q?h6wp36Ils9muOwbWV7x20y+ToPpQm6IB4w9QAtvTtnnJe01wfTJO4E9D2ku0?=
 =?us-ascii?Q?jtVMcHs1HQFkxNLXXBowbetLekXoo0kt1abAKmiS85i66lXZ0q8dRTxXB6gy?=
 =?us-ascii?Q?EstgjhEAyRBvv52nrVpSmiYDhlLtw7UkDKirai2yoYn43pfklc4MtmI95BcG?=
 =?us-ascii?Q?PQO/9EVUWvirKXv8jbIN1Hvr6Ope9xQR9skHn7tpG60CDc1PWupzcWZ5fTRo?=
 =?us-ascii?Q?UQ2CrTAaVyyDq4YTVLp3OG0FRhsqDdFQu0JK0mK3Pvx1w7BG/YGfg40Gu7a4?=
 =?us-ascii?Q?o7ZQgHtSFChuWGnW1BBdHFuK9m/UZ8QC6bJ/7E40CL9NootO3ZUJFM1GXhZD?=
 =?us-ascii?Q?E0GsnuB6bj2EgOLlfDv7I/riFVrbFOu88eQ42Gs+qBcioWhzblk+cPDVe8p/?=
 =?us-ascii?Q?OyF/vX5thQiksftog3mDa1O0OMds2rvnzmXgjf2kxeZyoCXVmNm7zRN3Umw7?=
 =?us-ascii?Q?B0p+0vozqo1ONmeur88FpWyI9T7D3V36SWAOnZoy0aFSa2HBl21G8cuxyz6h?=
 =?us-ascii?Q?Hu/kcn7gBTLRhBh0uu86urcrv073kUL5fr3B49FoqsNHAhh5XcD715JeJY+u?=
 =?us-ascii?Q?AG93esMz1IbOIseEe1P44A2SwJg0lWcszhURqYmwEhGXohl8nXkxKFgpQZYp?=
 =?us-ascii?Q?spjSCr1JCA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b382a278-2249-4ffc-c44e-08df547abb63
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:57:01.8111
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xfUv/8JeEkvby4UPf77cF7g0zUN5N/pbpvZYLGz35JoanOcDv4cwwgIGRKA2OE/k50MXKCQS41YmB9kVKxjpqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9256

The per-CPU default PARTID/PMG survives CPU offline, and
mpam_thread_switch() installs it for a default-group task. resctrl puts
an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
resets the per-CPU value, so a CPU offlined from a group with a bandwidth
limit comes back in the default group still applying the old group's
PARTID. A default-group task on it stays throttled until the CPU is
explicitly reassigned.

Reset the CPU to the default group's closid/rmid from the arch online
hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
in resctrl_arch_online_cpu().

Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
---
 drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..63d3846b4e3a 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
 		}
 	}
 
+	/*
+	 * The per-CPU default PARTID/PMG outlives CPU offline and is what
+	 * mpam_thread_switch() installs for a default-group task. resctrl
+	 * puts an onlined CPU in the default group, so give the CPU the
+	 * default group's values too. Otherwise it keeps the policy of the
+	 * group it was in when it went offline.
+	 */
+	resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
+						 RESCTRL_RESERVED_RMID);
+
 	resctrl_online_cpu(cpu);
 
 	return 0;
-- 
2.43.0

