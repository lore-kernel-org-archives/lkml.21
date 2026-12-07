Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679530;
	b=hHHDsfevNt2uzQghUbcEiIMIlTwyR11MGcEl0BBMLWPdK2eVnu34l9OdrB+B2KqbImZw
	 TcizAzorsVXcMIEkwRM2DlUDNnloy3omkgwyL4//XXf/WUwxNZwJnb5yv2fbUmCFwCyFS
	 SQ40dHUsfTFsYBXvS3nHUqqEBKoKli3kKHwLZF1gqjPIBUw0M+Xy99h/PPPOZrJ6GeIUm
	 3zjxAlWZzEiecA4Lo+L+tjBve60D7rB6r0s0SxcgaX7cFPeD25wGH76LAmrDATHqwDZRZ
	 tf4VmpEzwLjIH3brStV92/CgSprBHTZEQHe/vlijBECgYuGrT5vMGw3XTelngbAiIAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679530;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NQvEZQMK+uRzUO9nDn/DPxM2hV915RksKpT7dkanht4=;
	b=VwS8BNLHx4w9HrRituEuJy4ssd/8og+fw0bPznGxhfvDJO9ebooeMBqtuzfRN1SryCGw
	 qBjlUfJNdR7q4bo48Iy/P6He3RakTUqoD+LjkunsSzHeuKxW90xDQpNd46cUdPT1U6KPr
	 4z/aSVIhYHxrFLeOlwZQHgjCzKjNr2ZlthYtQtH0dj9NiZUTQwt+94v5BWqVPxR/LXfS4
	 kaYW/nle4/UmpE6pulIZbKGZMPv+PD6xjSOs2ifQUMx358bdiE3dCWiPsaLaTfF+XyqXu
	 gj1ilMVfdOmyj/FSOvwu3DC+CdDuBUrDNLAft8b24aeS/4vQocfBgA+EhicrDjUo2zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nLMeP4eF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BA8606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BA8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nLMeP4eF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kKuxljLBj/jNjfdhh16RcS+qc9FKeIWUDpJJusqfiXB6lPseVezpMImYfB+gRwg4pQzJAJr0RWgYg60I8Q1MTiGnEQ0QeIwTZi/XJosh5tIgdYFa5egioMJOeIzJ9sz+hQcoDaL5O0GmeSDh/b+ub0LF4CY1YGw4WR5PL2SjH8dR0KDr/rhotARuPvL7JYGhK/CZwuF2L1VlrSMNduJyBV6jAM1Xc4fml3uUx4rfco4v+qpOCLnjrJVY2FoQ9OPaP02T17a4CYBZzXIP5qqz/dsoz7AxywiT633CpWWWHiYkPziXq/bAaklI3obdEZS/O8TWuU/Wnu+1o5aN10dk0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NQvEZQMK+uRzUO9nDn/DPxM2hV915RksKpT7dkanht4=;
 b=KCz9T9IFmocH9rSQLSIQhvxcQsCZ+ORIdbiQ7DroD7LY66lqOno/n3IDDIM8J1CEKTJUOdAsVDR7ublo4IsLWOR7Qu3rmZAXis4eJhgTqEEvsUsFtREQich9o2CQC2AK3XSTrKYrZvXL2UxH3zal+yG+S6DqJPJc7qR0XDAivVRCJcQD4r779CVZR/vUZu7LVNssnYGPkn99xFjoskdUta4avtmDzk9Juj5YtypvY+sgX5hz5/iCvZg/46Gog/OnHzgLV7nMjcUf1MBwKT/KVt7HUXzuTA6IpZ7rpqGtkgkYqvZT4hLQrGOnGD1aizZk6LZ3GaKYaILo5le4GvV2tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NQvEZQMK+uRzUO9nDn/DPxM2hV915RksKpT7dkanht4=;
 b=nLMeP4eFTc1ANLO4FezOG/ZSPbhSKJgArw0CM9eKFd/ypgkWYSFytjCpa0lRSziokN+QUyk+VPjuwdJNxNOpsHykPwEAl1nHld8Jh+ubJV78lNQtVa7S9Liy8ztbYkVfTRlKf4yJCujykMI1Ap0sEX90624xn7QUQF9unpE4i+GgwMe+Y+xRWbKKZ+3vQwxbgTytfmYLAeJWxIqJHnfQ6NfgRD1OFryzjiUTCnW57KJNOel4NFoZK83buY9LLtJk/wWC4GWyb1kOwcA6hIHAMrEfr6dlaMGod575lBa3NbeXrJR+/lcxYFaqDXqFCndRdoAaWvu9+GHlu645zyaIwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:40 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:40 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:11 -0500
Subject: [PATCH v3 10/10] mm/huge_memory: add a helper to invalidate a PMD
 and sync with GUP-fast
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-10-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR04CA0017.namprd04.prod.outlook.com
 (2603:10b6:208:52d::10) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 0202ef6b-9f30-4965-a837-08df54aa73ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A2d8dQbnIAjxVDbyunomQ6ahFEIVIUAYGgq4WzChZrILnjQMajpKLKvMJXQEbTsD11y5k8o7hLtXO7Ifu0otqK958kX5y56Y5YoZnt4rpb7S28ai2IJyEJ1sVAAGMX2lJqM+7gLXlIKvOwr7E1gWzPXZth6InCL8dOwb0B2Y+htBIook19xggoPQDhehGiN2eOpSk0OFfyHB6CY/pF4dEpDeWMHG1wL6az0kLIP9MDmCJkr0wTCVa71cEtC70Sa+ZrlRy5Z11aoj0vEkT7iCeL6J67YENCcurLToBebxFWnW7ZsA+QI/Q9pZudir63Y5jHQJaWuDQcx9kzYgwMNTrN9DPpZdsDwUI4rafOEdjNjroSPSg/66ItPDLmtxKwvGnQUdwzfUnbQAcVdugzRXlGiKFrPpdKRoV0c29Hs5QC22xVlGPTPlIw8vQknlVOgqP2JN/TQLs7bDPHAF0bPlkRvuP2OJI87hpH+bz71y4WXHEEsbtwNchZEsy+0rmQNiXKZxKtY12XAX4EubKr0GGRYw/uL04IJcGBbhxMswow4R+ZJGEV00wfc2kteqeOaNNY44ncJcrI/QIQTvxoqI+2vbBYo7VaF1M9fMJUf8Daxe/+ZzB/KPOXrPi/hNIi2M1gKcAyp6SsYAcvOIwyJ8hc39mxywBcXq7SoAXq03tnbtrR2uxTVHoVWE51p43CSAUkJxEiOBhPWXatf9OV+0Jg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZWh2N0l0bnJILzBjQ2hLQllYcTAzM2MrTXEwdGFqRXVEcFNyR256TFl6dDl5?=
 =?utf-8?B?dGRrS2NLUTQ2eDYreTNjQ0hBM2VmV3NYcnptSGxsZTBqT2ZJMnBiMjd6d1l0?=
 =?utf-8?B?cmNBVmo4VUx6QkVINjkzTGZMZmRtYUUvcVc3a0pHRnJDNlBaQmZqa1NCQVRa?=
 =?utf-8?B?YlFnTjVjc0FydVBBaTh6MForTFcyTCtXeDV5MzlmNU1LanpZcXFQY2tLVlRV?=
 =?utf-8?B?WDE3UkFsUFpRbTE3NkxISTNVRVFSc04rd2xTbVhnYVdlNlpqcUhPU1RuVTZC?=
 =?utf-8?B?Z2RGR0NNR1YzT2M2aDVXT1RZS09MSWE0WlNKT05QYkY1dzJ4ckd1OHdiTTQ0?=
 =?utf-8?B?am1BeEdMSzFUWEs0aEZmY0t6d0tnVlo4L2lEV1kxcHJYRS9Xb1E2Si9WUFJH?=
 =?utf-8?B?U3pCcHFELzFwRU5EdGEyek44aFJBT3ljZDc1dmNmQUtYT1FGUzRqeEJMYkZ6?=
 =?utf-8?B?ZklSeGFDSStRSFd2OEk0SWw2MmpoWDhJWkxUTkszU29tdkpzbmRqUU9qcm0y?=
 =?utf-8?B?b3JqTy9VQWwzaEk5dVdTWlVRV1duekk3MEh3VW1LelVtWnlPR3ViVGNrMkdP?=
 =?utf-8?B?WGoySHc1U2pUYmFwUGdZejN6bkl5bTFDREtTS1NGQy9LTEdtcHBZeWhlOXlV?=
 =?utf-8?B?N1JDN0ROTFEwRGVVMDMzYmhLcjJNL014VlJKZFU2NVRyVWY5U1ZQK3JQanhR?=
 =?utf-8?B?UkpodERlSXhvRUlCUmM1YmVuOEhycE82SGdFL09PTm9LcFRvVzdtYTJNSlE4?=
 =?utf-8?B?NWFJajRyeXZFcENQelAvM3huaUM4U041TW85RjNmSG1vSFVZcStEWi8rbTA0?=
 =?utf-8?B?ai8xc0VycDhWRllBRHpQazJ0SmF6c1FYd2RDOW13VkJLV1JGa0ZvMTRaRzk0?=
 =?utf-8?B?SG55M1dIVDh1M1ZwM2hKR1I5WUV3VUFmWEJIQlVqNXp0VlRaZ3czN3hHTi9z?=
 =?utf-8?B?ZjlqclQxdUR1MTlHUkIwT3VaQk1hSVV5KzJGcm9DUnJHajdaaDlLdjRoempX?=
 =?utf-8?B?VFQ1NmIxbENkSllDenFpVkYvQTY1QUZQRXlPWTlOU083UHU2YUROM0pBS1Np?=
 =?utf-8?B?MmRiOGdHUTErRXczaEl1djJHVEFNSFlBSndwTDR2NHpXMHVvcmErb1gvMEN3?=
 =?utf-8?B?NUFGdThlbXc0N09ENklTWHhMTS96dlczMUxaUnNlVXVxRXhlQ0pwR0xUOVVW?=
 =?utf-8?B?MVpyejBOY1IxdVZjMU85WDFlREZJV2loQ3hrdWkzOWtXSFQweDR1UVZ5Z2V6?=
 =?utf-8?B?c25mOXhsWXR4ancxVnFhRnhnbVBFSUVTSEdGYlU4eVZnZmFKdXBhb2d0UmRx?=
 =?utf-8?B?RWJuWkIrNW9SaU8xdWFTdVU3bnVibEJqeVI4US9sbE1yTHJjZ1VtSnpvemd2?=
 =?utf-8?B?VGpnV2hySG9kajFWMU1QcVlmZ0J4cDZlcStXUVd1Q0wwM1VkZ2FKS2xHMURR?=
 =?utf-8?B?NTNMZW5tYmhWOGdYeDRqczJqZ0NpRkdsV0JDWTVhaUNvckFib1FSSnBwUWE1?=
 =?utf-8?B?elp1STJuOGtBeFI2Nm5VeE81SW42UkxOUmdHR1dVYU5OSDBFdGdtRGlhTkJL?=
 =?utf-8?B?c3ltcmx6MHJyNG5YN0lTSEI0YnhSa0hYWGlnU3FRRlpvWXQ4bzJOUGp3emtu?=
 =?utf-8?B?V21rczhrOHdtTXlHTVBKQWZpeTBNSHlRWGV2S2ZOQTV2UitSd3ZzdEJ4ZEps?=
 =?utf-8?B?VStSZDFVQU9pb0ZnYkZ6NmhNQUJyMDBSUDlWeVpRaXBrZ21rcGNlaCs1VjJj?=
 =?utf-8?B?VmRpQUNSak9UVFdjc1Z6a2JTOWdPenIxQTNRUU1jVmttYjdKUEl6UUZFYVVo?=
 =?utf-8?B?S1U0QUdoOHA0TG1iVDFCdk95SGpSbXhubW00WnZ4bC82ZEZXSnM1V0hjLzI4?=
 =?utf-8?B?UnJXSVAwejM2WFRWTFJYSWdDSDdiZlVrYjZLSUFBS0FESzJIR1BaVGo4VVE4?=
 =?utf-8?B?UjlZUmU2VEIzbU5zaTQyNnFpWHJLYWxXamNnSWhCeHhvdFY4YzlIZkxuUnFh?=
 =?utf-8?B?cDlhV0V2eUdVZ0s0WHNaWDRMUmpKMGxCcEgyVGk4TUJ0YkpDNWJpTkRLYUFq?=
 =?utf-8?B?clRjRk1vMVhEVkxsVk1rakN5TWNRUlNtNzhXa1dNckMrbnlVVUpaajA3MmJ0?=
 =?utf-8?B?Qnc2VkpzTi90eGs3N0tvMkV0OXh2TWpEY00zYS9JTmtVcWRQYVJtUVBVdTA4?=
 =?utf-8?B?dWdRbTBDd2srZ0lCUGYxTTh1d05RNE5qdks2TGNCYTlIZ251S0JHU2pjWklC?=
 =?utf-8?B?SDF3NUJ5djdxRXFva0FJdTVjaTFuN1dxemZJZGpOYkt2RjV4R1ZVK0NUaXpT?=
 =?utf-8?Q?8cxij55Q7jc7iOVeLR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0202ef6b-9f30-4965-a837-08df54aa73ca
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:37.4895
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gOShAm33SsX1B4435xWVMwyZFmcLPDJZmT5JcuDf2E82aTRBZ4v4THNftNIxGaOK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844

__discard_anon_folio_pmd_locked() and move_pages_huge_pmd() both
invalidate a PMD and then issue smp_mb() before reading the folio
refcount or pincount, so that a concurrent GUP-fast either sees the
invalidated PMD or its reference is seen by the caller.

Move the pair and the comment describing the barrier pairing into
pmdp_invalidate_sync_gup_fast().

No functional change intended.

Suggested-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 40 +++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index da406bc8c40ed..dc82f051473c1 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2907,6 +2907,26 @@ int change_huge_pud(struct mmu_gather *tlb, struct vm_area_struct *vma,
 }
 #endif
 
+/*
+ * Invalidate a PMD before the caller reads the folio refcount or pincount, so
+ * that either a concurrent GUP-fast sees the invalidated PMD and backs off, or
+ * the caller sees the reference GUP-fast took.
+ */
+static pmd_t pmdp_invalidate_sync_gup_fast(struct vm_area_struct *vma,
+		unsigned long addr, pmd_t *pmdp)
+{
+	pmd_t old_pmd = pmdp_invalidate(vma, addr, pmdp);
+
+	/*
+	 * Syncing against concurrent GUP-fast, paired with
+	 * try_grab_folio_fast():
+	 * - invalidate PMD; barrier; read refcount/pincount
+	 * - inc refcount/pincount; barrier; read PMD
+	 */
+	smp_mb();
+	return old_pmd;
+}
+
 #ifdef CONFIG_USERFAULTFD
 /*
  * The PT lock for src_pmd and dst_vma/src_vma (for reading) are locked by
@@ -2999,14 +3019,8 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		 * PTL until the move has either completed or been aborted and
 		 * the entry restored.
 		 */
-		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
-		/*
-		 * Syncing against concurrent GUP-fast, paired with
-		 * try_grab_folio_fast():
-		 * - invalidate PMD; barrier; read pincount
-		 * - inc pincount; barrier; read PMD
-		 */
-		smp_mb();
+		src_pmdval = pmdp_invalidate_sync_gup_fast(src_vma, src_addr,
+							   src_pmd);
 
 		/* Folio got pinned from under us. Put it back and fail the move. */
 		if (folio_maybe_dma_pinned(src_folio)) {
@@ -3676,15 +3690,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
 	}
 
 	flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE);
-	orig_pmd = pmdp_invalidate(vma, addr, pmdp);
-
-	/*
-	 * Syncing against concurrent GUP-fast, paired with
-	 * try_grab_folio_fast():
-	 * - invalidate PMD; barrier; read refcount
-	 * - inc refcount; barrier; read PMD
-	 */
-	smp_mb();
+	orig_pmd = pmdp_invalidate_sync_gup_fast(vma, addr, pmdp);
 
 	ref_count = folio_ref_count(folio);
 	map_count = folio_mapcount(folio);

-- 
2.53.0

