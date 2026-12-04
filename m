Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357917;
	b=hxoLyk/G033JImp/V1rZ8TJVuz5RtNK61QV3VFrSOmLR8M0+9tkUHv0cf9fNLsHx/5NE
	 DLa94Naw/R94we+rBa+ZGrDzi4rsd2y5J9B9cikmVLpc0fD+B1GpOwvkyD6X2c6UJ4Urq
	 zq+vWRhYTz7edQBIuP8GThctQT/Q3TnZ7bYA6N0guKAywSfQ7Zmlu/edoqMX8RZHu1Caa
	 Dm0r9BMAS0x5q0Kwa50ygURxVBF740i9bZE87cfvdEy/C7O/imi6gBKDVUjr++uN0Tw7E
	 L1yJ5xmS5U39GZqShJ/UlYszgJwgfODdXjCcE6TKStOMJP0Fn66043bhe5a9qpOs5+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357917;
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
	bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
	b=PqeYMwvVuKmsPDFk2U5Y8pEQNwZWDT9NDlOf2AxvSQxYde/Fvw0JcI1/9lD5sSiX67M/
	 iqNsGyYzbp6P1teNFya0uIRXsVXJejPNv+KcsXTUrr5gHaU9zcA8aD12MThD6ANQGnR+J
	 nGIRM3hjxedU3TI8/oWfDH0ux4WnCi1pV5s5pJttpKjOminOBK+kHzXH2DmL0yphIkITx
	 x74KMsWN81c7VZjSL+g2XDFCCbrD8kweEfVj1ocJrxpkZ8sAC1iMG6oAiGkfGAsek+t9h
	 JCPeRXzpc23s9MfNtDLDZBRdwIKLDUEUWRk0QtuZToKkKTwfxSgpTClM5kdpVjNbFzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WFKuWuWF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4540A606A6B2
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4540A606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WFKuWuWF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gFonFwnAChRujxcduS3CIp9uA6mSx1pXDsn3uIUhySSLj+Y20LS1BSvX2j3Sq+VRY8VnZvTCfuHLx0izjwvlMwytX6kdhV0lULVBLKExFSvE2kyNdLY+vLF6AZY6MaL1nDV//yH+5bryZK7gsKU/lkdLOrb2+lf9gqtvVlLqirCzWqtgk9tnmC7GlJ2QM3nkEkcAkHqzwrK/Ocy4KzzldwJIDLt9pfTaO7eYJIXFDszwuoqy5R4z1F3PSFPB+/rHD8f8S1K4bN//r4bOiuhOSEpC2YPGjKA42U1P/a3j+eKUBFXnYeXP/thNNGCM16AFPBpDE/oBb0Bds8boSGfgSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
 b=t8fYr7YmdAuyjigt8TDdHrwTYsir1EaVaarNEbsc/BIj8IW1MB1kKTSE18crn0Hv+LxnoQLmPrpjSgfgxzHMsoaGJ9ZSeYjaVhx/oc8MNEGqzHH/HDOWm0t5s6A6jLL7KgetE1ZR/0ZcHKfrApnfKO1iOgU8bnggt28npGee9vOYBUPdfu8AaHwKRpFgmS00Ba8Z5Lbe/hEnXafkcvohy21XmDNugSE4McZg96SLH050/i+AXsUn08aUSTdG9YXFK8WWkNv0sdaBcbiVkV546epRWx7ypyiEHHwhJbIuLkVwehoVjCO6Budz7AjBG9uJTeEtDk3lbXc5nhs0TsgoAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q/Qq85f3TN0zB26Oo1W7VkRU+6JyPmIg/iDQ9MbrxDs=;
 b=WFKuWuWFQFOWwISDRgPfzMRt7l3tiVWtUhOhIWAUf0o609EOW7qsDAYAhdPuwYQs9O68V3mqcBAWFJMIeFFGGkx2FcZM9sbkzNccRUvqLUF4lt7sVBJfuFjOM4fOSqaiTq4VSRfnbqAx28Bn5YKGU3oNiLUM6siUUQQFydObG2gVCuId3nYOSzO2GDLkraXIRics33Uvotd1k9WEDhJTQ1cU1tOQiqPr14rTzt/brcxdagdXx7gH8ISOd/ylkGMKi1JCF0XmTkiTrvtsJ/cfDrW4+IgPKRrLFwRIxnY7oG/qcDqFg+wEZyOz0RdgONp+OEkPWQAW+bxXTYDQvUDicQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:24 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:24 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:56 -0500
Subject: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BL1P221CA0037.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:5b5::12) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 2aab80fb-1720-4365-42ee-08df51bda395
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	3ehl/BbmWH0p3+GtILrZtsFah5yD4WdPAweQIwxjLChUCdqDmvApaa9rMn71uEzpBqWrjUPS6C1hmsdDWByxZxsAEQpsSPcvWbEH8yO8mVSFi6RAQqaP5M2ZmwxPOIFaQbnzGKgpG/eSLMldF+pBeWJX0K/M6gdt7BrQi82efomJPrQ7K5XlvvlqBGbUMtHPyseKlpmR/X0phzOWQTz/TvHPXBQhqXx72NqpqIPOkeJWjmJ4Mv5dMuqYPOd3r7DiyhpsEZW2xQ/ZKAqsd5cS6yrVdb+x6BBRnDewFyrpPeGkuDwECwaC/4A1CUb/x3OWZnzsxZy1O3k/veft9xUDSDK27YDm0wuJ1cceQMb/OvsJA75PG1XKiHR3D1urPQR+2iti2B3x/Tmb39ReeFpMUZx0esMoZWkrApwJpbILYHPCnuSZAIbzfg4GdCDha/v8yr/AHMIsjSlWn6zExKlnlghbi5bfN6zYQjpcWgm9NWDFyKTHY7RGqQar0Pt61mKHBicoyt61iuAqlS+F39NGcyGKfnaKPj1yZkNKSZ01vVArZNWungLm+v06R+30MJpgbR0eESmYmFLLzMg02p81Sk3rp/UnmVrbXQzcaJMjghsGBCNLoJgkj52JfKHX83OQTcFspURupXXzAVhPV6W63DFmxkXHDpihGTPrqxCeQBAPB48wHhtWfZPztvcgO20gAyS0YoELFx3G76bQTeprgA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGpqVktadms5SXEyVGRNMnJUVTcvaXdVem0wdENCREtMVkZ3UituS2F1ZnQ1?=
 =?utf-8?B?bzdQZVJsTStkSUhEY3Z3L01UUVdzTVZPbVFQM0dSK1NJTDdtOW9wK2FwM1JT?=
 =?utf-8?B?NWZkaHUvWG92RjVUNlZDMU81Mm8wU1NBQithVXorUHFmN2RDSHpPa3lQbHFv?=
 =?utf-8?B?SmlyN1oxMGRZS3NaOWF3VWFpdVA5eWYwZmpWSGZUODRoOWZPVGV2eC91MFB2?=
 =?utf-8?B?dGNuRm5HMkhOUUVmZ3Y1aTlxTmtxdGQvOXkwSmN5U2x3TCtaeHYyTmhEWHkz?=
 =?utf-8?B?REd1TVhOclVtaWZycm5Wek41bnV2b0xDbTN5eU8rRmc2R0sxaUhwRTZ0NDFh?=
 =?utf-8?B?TUlCTm82ZWRGNG1TVkxPc1BzcGhreDlwZUoxamZtOWVpQWRwSmxvUE9FK1dr?=
 =?utf-8?B?UHR4ZXQxVWJ4dGZqVlM1KzlkY2RXRFhIT2paV3dvc3MwNGN2R2VrdDlGOHR4?=
 =?utf-8?B?aCtpSDczcnJJZml4c2ZHcVhoR3dNcnFza1MvTlZzUmUwTHkxdSsvQXdsOTZn?=
 =?utf-8?B?YllMWmF1em5rWElNeENGdGs0ejNhS1hZMHRzQkpTOWx4ZEVucTRCeWlVV0dy?=
 =?utf-8?B?VjJ0enFaMTFHU0V5N2t0RWkyT2haTDlCR0hDRCtlYjhUVjBXeFNrTzBCNHJL?=
 =?utf-8?B?UW1ad0ZFOENXbm5BU0owLzV6bjlFa3BnYUF0cjRoSUl3TTdlalVhaE5HVGJ2?=
 =?utf-8?B?bXlqelJlczlDZEZBeVJrdjBMaEtkaTBVWkwzOUU0N3dHVFFWdkFGTzZ3NHVZ?=
 =?utf-8?B?WEJiNVkxVXhFUmZ0ay8xbks5MDNMOU9BZFNtT0xyQjlaVXVNSjhoczNwUmV1?=
 =?utf-8?B?aWZDWEc3QWJSK3JadU4yQVBBa3IveHFScE9sZEhlbVR3dzBpL1Jlb0JTb1FB?=
 =?utf-8?B?M05MMHU2SkIxUDZpTHNoZ2twYkNQZGFRTCt3Y1FpdzFobnR3cWVZNHAxeDcz?=
 =?utf-8?B?OFg2V0VsNXZjL0FTQXcrRko4dlcxaUdLQnJCVnIyTURQaDAyb2NpODNiSFFP?=
 =?utf-8?B?ZHpRTHdFdEJLMHdUQ3lUMjV6TVN6U0NlVXVyTFBNdWtrZnVpMGxVUXFoWHZa?=
 =?utf-8?B?NGRwSFZqSTg5Y1VIWmNyS3lJellqanI3akJBZXFpbTIvMXhLRmJGcmFaUi9O?=
 =?utf-8?B?UFAzeGg1WkcvZU5GcndqWkZZc0JJWWp5Z2lmVzNsVWx1Z1llNzdrcklrZ29N?=
 =?utf-8?B?OEVLRzhYVVV2aG1CUmt2WjRmM3ozbmpONmM1dklxMUt4WTcrNTcwZ3M5amdW?=
 =?utf-8?B?U2tLK0tDOEFqdUdZWm01d2t6ajVKQlB2MEFMbStLT3NNS1BjUlNCM2I5RlNk?=
 =?utf-8?B?MCtNaVRQczBwY2sxWThXOHFiTHpabmxBTlk0WUFpc3NxYjNrU2xoNlU4eFdu?=
 =?utf-8?B?dUZGVFNhMXdTa3hZRTF2ajMyNWpiTlozRHBlUzRJNXhibjhoQzQ5Q2N1RThH?=
 =?utf-8?B?NmtySmRCS29hREF5V3BmRmRDeEVyMVY3YVhRRVpBT3E2UkVBNGt6MktGajE2?=
 =?utf-8?B?WmdNcUtlMGpQckF3bDZ1NTBNS2YvY25ZVWlwbTk3NEh3K3JVMFdvMWxpcTlW?=
 =?utf-8?B?d3F5dzJOVUFKREdtOG9EbmpSQi8yTE9sSU83MlZqRS9pMUhIaGJjd1Rsblhm?=
 =?utf-8?B?VVFXSlQwUVNJTVNoWXFyYjRvcnFsQzVBeFd0SndtSnBYcFBUcnBoUVdqS21k?=
 =?utf-8?B?cWcyY3dqczlCMG5hRktNQ1hNbEdHMnNLV1JsdEpoRWdIR0tzMkJPZnk1ck5R?=
 =?utf-8?B?eVJDVkJxV1Z5VStNZE03TENPTXRlQ0NmeHJMY3V6M0FWQzRoc2ZiZzB4MW5y?=
 =?utf-8?B?c2ovZk5kMVN5NGdQNmFFYVRXMEsxcWEwNnNaVUVjUU80VnJ5WHIyTDUrUmxD?=
 =?utf-8?B?cFNtbVdJdk1zb2ErdU5UQmVXNWhhdTFrT1g1R1AyNjdIK3FEY09CYzNkd0FP?=
 =?utf-8?B?NFFSMnRqSlBmd3R1NjMxeC8vY0V2K3RCMjltM0ZoOFN3ZEFURU56NkZXZG81?=
 =?utf-8?B?eUVzMCthNjcxZmVhTlJtenE4ZGI3UjNnYmVlNTB6TEtVRHdsMzZnRWd0eHFx?=
 =?utf-8?B?b3k1SDcyd0ZqSVJVSDVoSHZ4QkVpN2FMS1paOEc3RzAwNmVWM3RvNTdPc0Nm?=
 =?utf-8?B?TTcvaEc4WWE0K1NxNDNMZ3dabmhsZFdhT1JWV2dXVFZDOHdSenE3aUdBNUtu?=
 =?utf-8?B?SG9FdTVKdzNHd0JydkJhVFVDc2tOanRmQ1FKSVc3SXJ3NndYZVhxaFozaE9Q?=
 =?utf-8?B?aHM3cm9ZVFdFdzQ3SENwTTN2b3FQSHVDY012TVlORFg0UXRJdzg2TlJpcHBK?=
 =?utf-8?Q?k6w6k/UmpVBJ94DM9y?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2aab80fb-1720-4365-42ee-08df51bda395
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:24.6081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ENWFbX4YNo35/hB+/wAcccOJUZVYz9JSVZgBio8e6Kh2QxDaZS6N05DbTYcjg8wM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled
the PMD-level discard, because it cleared the PMD before checking whether
the folio could be discarded, and munmap() or mremap() could skip that
transiently none PMD.

__discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
cleared, until the discard is committed, GUP-fast no longer follows an
invalidated PMD on any architecture, powerpc page table check no longer
counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
balanced when an invalidated PMD is set again or cleared. Discard lazyfree
THPs at PMD level again.

Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
PTE path does before lowering RSS. The PMD path has skipped it since the
PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
split lazyfree THP during shrink_folio_list()"), so a discard could lower
RSS without recording the high watermark first, and VmHWM could be
under-reported.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Kyle Zeng <kylebot@openai.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/rmap.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/mm/rmap.c b/mm/rmap.c
index f0c17d2e04847..32acae9efc313 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		}
 
 		if (!pvmw.pte) {
+			if (folio_test_lazyfree(folio)) {
+				/* Update high watermark before we lower rss */
+				update_hiwater_rss(mm);
+				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
+					goto walk_done;
+				/*
+				 * unmap_huge_pmd_locked has either already marked
+				 * the folio as swap-backed or decided to retain it
+				 * due to GUP or speculative references.
+				 */
+				goto walk_abort;
+			}
+
 			if (flags & TTU_SPLIT_HUGE_PMD) {
 				/*
 				 * We temporarily have to drop the PTL and

-- 
2.53.0

