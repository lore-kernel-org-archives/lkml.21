Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357924;
	b=5ZTn8OweWeqQDFtOTro4IO7fcLks5ihEMR1I0nwvfc1jTGWroWlAnpDKb/hEbz8NgDBG
	 Go3kWpdnFOwPvRDxVpKYTDnC1b0y6EKOtQQdfzi1BKEZL10NqowrPJWC4CYpTspbt0ISY
	 hO2MLnqj9ROg9pPJSK8UzRr9oQbdgP2MCC/YAUQFpq5HHa4YBzEvjvTNsC4vOhVCBIITR
	 jFtYCaLasmAKuD7HcxQ7Q26F5mqQ1LmAsrk6Ihf8Km801EhgT/Yp1hEv/aV9XqAlYvCSS
	 OkL8waGMXcN8r3PizAuS0eyuBshUpw8TzRd7dmOaaTmjxabogzNE4oNQl4Jp5b5WoYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357924;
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
	bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
	b=OvDFynn45s4cw8GBz7FgSmyI3q4SVZTn5aVUM5OswILZNjFNeJaNbHT4CmuBwx03bD4w
	 9Y0sMgkQKJryx0idokM5vlvldCj9wB1uU0JxmpFa3DJLbWmsdJ87sn67cmFRDhsKZ9/8A
	 yWgR/tuJZp6OgMRq1Ajm9pMEHe7cToSd6wXuJCY7PKfOq8vWT+Fs8eLQgZh3bNGdUSIdr
	 dB6WbB+iLqeK5KymcziynTPSylCEAEuxX634WzOvCOwdl3uDZ/SpuSxo2VzQC6WfY+M5p
	 nBspzCOA4sv93E9Ud1baHOuRO0+ZwIG2n2+pkPrZWlIQEV0hCFiKr115UD8jxhvtN6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rIvslfDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B1E60A262D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B1E60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rIvslfDx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZDUHntjHWwzHJDQon7yaennVFvninq1MUhNfJ/fOOpOz5ghHOGoURa3mwSyuQy3Q/gwib+vKzLNmKwD87LMMNelnYP6ioQ/U5+NDebT6sx+4uw5DPVoLp/06s5iOm8cNW4achSdb87cuL7SK75onWNKAu5p97nJqmm5r3AX6xHh3ZjQ9ggta5T2Yl5Ee3425+VD/vvGpUlLrlksDj7ia+Fc0lVGfDWTPWxBF2RztCTWaJaD38XKhA14MBdZzOYUOlYRbYWKKUDSflye64we3Tl4LBvI9x6rbfHjDweNZ5clFpe5O5LBTaK+BCs39PLnqfJ5+O3zbQUG+VResoApHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
 b=ZInImdYIu7OnRPEQXzsxuctGIcjsb1f001yX2HHmCzvA/a61akBgABF0Pzcehcoh+wJ202vQT+W4cDmHDYFYsAeGVP7v5duuzRjQFKB7EQ3CL4WIqlLi0xYYBOX0z57Q3KUevSDZd5hpLQlvOvos2/yUx1OIEP2axDs84Nmn478Cy2hklnNxA0+mewsVrcqMionpfe0EXlLaUOgWCBdPgd8B0ixKd46h11iZjA/1DhJtJlWjC85U3ZR0dtyH0X5Tf9i1BJdAGM6rI3kiZ7Im3tvFosQNrhzKBcy5EB5pvv4RCmQf8q/alKBkPatkGIYueI7cXjQSoiXGKovqD21c2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
 b=rIvslfDxkGBbj4CXcMCqTWdJAmniTmWC4TnCc+hcJP7AsS8TV1w6WmGGQb4wDRyXAk3H8Frye0YBmANV/kbqv5ZZIvdtBGNZWKxlcdYLfWgv90mMiSsRTAcYHlNMpTA3uY2WHqK68yzXlU2Hx+mTk9zhqDf0XXifPlsSGbs3uQH+Vmnd4bXqygfx7UawZh5KKCVRYLJuM6WgGC0hY7b5ICuqaN1TQ18tkjKU9XUqsPMc3yDnbuPUXWt++onchHciReFe1humQByX8q/XlcNvFhADaI4zKOprSdckwk0U6HW1RSpbqMl9Wj2beD+uMsYplOZRoR1k+5ebIhxPLqy2Og==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:25 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:25 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:57 -0500
Subject: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Andrea Arcangeli <aarcange@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR05CA0064.namprd05.prod.outlook.com
 (2603:10b6:208:236::33) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 46cc988f-eead-458b-776e-08df51bda428
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	i8tNwf2oePeUIdEKKkKu6GAqHjlhtK8ys7lgbR8gJJlItF2JPvJFn3RKXjsoiEILlUMi+fo9XTrLbT6PSf/dwCuna6dhv5ACg1vrSiHtspkoAM0m+eJxZco0ssoIT/5RP8QUwUn+33LBVc0l/Id5gj6Kyo76XFewW0/4EKUJ31a27/gs/1Vpoctl/A1p0X+Y8sAD0cq3Q5JFCTe4eInOLdrdCH1LE9d4zgJZfPpcYEXNAtetCfOP3viAwhS9+NOEjQEElQI+ar7ezuy7aM2JoIEiK5a7uYnajXwx7XMu5AEhuPuID4HitGXBNKCl6eQUrzsn+qW/7xyPDVlXZO79rb79PxQwJxzYdUOltFXK0xUeFEcgoVEVTFfcMdicxBul3nGLypSCouH46BuS7udOWZXDkam7qI+GAHkxBwl6a132iXLlyMP/rl0vEZBX/YCzqQwSE6Qs6DulRipLvr4WPesJUf6b+cOMlYkeNYFBVS1tHWefvFp4XRkTr9cs9U9GLo3xIMGBfJkvkPZ/KUtrRlWRRww0LnQqTSoO7YY6mzJ6Y+1P/hFpdIRIhpNRFTG+EK11OJcvyY9biJ3yNxLedI1Z6nWdDH7FmjnA0ZI+FbCufT22CtxfeYAMAu4z6BaIjgjEaQM8GvP7X8WowdJ8TqiIv0YJcOAWAbn+GlQjNl0PKWhXwibHIa+RpwaaqH5MmnN4iNgOCs4bVYO3lFalAA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U05VQ2lyVXdpRjI2eE43NS9aWUNiU0tBRTlURDc5ZU8yVXZKWVpoWVV5Y2VU?=
 =?utf-8?B?c3d0NzdZRGxDdTc4L1lsTjRrVjBEMGVHLzlpN1h3ZzRPbERTNTFBTnFObWx1?=
 =?utf-8?B?dXZHbHFLWXBMNWExa202dWxrNEVzblJHbTVPa0I3T2tnKzBLSVAxdktxQUkv?=
 =?utf-8?B?d3JhZzQ1dXp6STU0aDFja0g1ZWI1ZjlLNGRFdTBJWGV4ZXVzcGxKdmpFY3p0?=
 =?utf-8?B?ZTBNMnpNNXlncHR6L1B4UDgxT1F1djBXNWNQcmxYam41R2RwZFhJRWRCY0Mw?=
 =?utf-8?B?N2Q0T2p1UXJ0U0l3MEpiZ1NUVHYzcWM0WDZuMWliN3dMQnpKVmgwTnZ6N2hV?=
 =?utf-8?B?VFNKcDdMbnlxT2o0dEQveWxJTFZQdVhmSkhadFprbFBPQUdEaWQ3emExamhZ?=
 =?utf-8?B?azVCaXpXZHFGL2ZOVjJFcVdXYitDNkdzUVJiTkw5OHZlZW0rWFJwRndrTTQv?=
 =?utf-8?B?RVhIQ3l4ZlhzS2NmSkdCcjhsTkVUUndvSzI3amxpd1ZhdU5GZnUrUHZKNE9r?=
 =?utf-8?B?dFBsUi9hem9md2I5ckpyQUlmR1p2Q2ZFNVhzN2tJWVdNUkNyOWJOQXk3SCsw?=
 =?utf-8?B?NVUvWFBVWWVkcnp3MmdsekRNRml3WURkSjI0Qmw3bnY5aTdQenBaTHBHL0tI?=
 =?utf-8?B?djR3bWVoK20vVElDaU80QXJaTVlPOFlvMlhnRktWc0RLSk5rN2k3cGYyYzAw?=
 =?utf-8?B?RUtUc1RqSHVNUVdWZ0txbnpwcDNzTHJ2SEd6bHMwMFZla1ZlSmZPdmtpSk9D?=
 =?utf-8?B?YWcyU2ZYSWhkMG1tL2JLQ0xXYWMvZWM4WVJ1Q01GL0I3WXhTZkw3dlpYZkZy?=
 =?utf-8?B?TE9TUG83N25TSWZjYTJOaWtHS3pXV2FZM0RMWVd2cEwyUXhOSU40SHRWNndM?=
 =?utf-8?B?VCtidUpVNEJicXhKTEZOYjBYenUzbGYyRFdvS1BZd1JIWU1uWTFEOWNQOG5z?=
 =?utf-8?B?WFppVThpcURLTXJHOHlQUW05N1ZJbkNDa3Z4ZkVqOG5iR2U3U1RVaEg1WHhT?=
 =?utf-8?B?bUhBSk1uckdNQnNBSlBRakhuUlNRUlozaThHU0ZJQnh2L29Ua1VhY0dWZ0V3?=
 =?utf-8?B?QWdGTjlwTTRlb2NwcVRIT05ZNitvZ0J0MzhEamN0RURNdHM2clFobUVpV2tt?=
 =?utf-8?B?NUVJOWV1SXh4V2V2VjdGVS82dzdOR2srTVlZM3lDR1ZWSzZMUGNZQkRxbnRF?=
 =?utf-8?B?MTROd28yTGVySzc2K0dwZWo0eEVCbTc1WlFEOHd2ZXozTENPTGN0UzVSRG1X?=
 =?utf-8?B?TFNmdTNwMnRvb0thQ3dIdGVNdEVUQ3NhSXJVVFZSQlN2bUQ2V3RUd1NsdGd2?=
 =?utf-8?B?NDlTSHRBdTNsS2ZidE1oUDVmaTM2bmo1N1lQdkp3bytKSEtrT3A5Yk95Tith?=
 =?utf-8?B?SXNRc0xsUjZTNTNNR3h1QjJ4dWUvTkMrMmUrM29sSWhldUozeFNUUThIR1d3?=
 =?utf-8?B?T21QbHNOdGt5RmN1UFFWU1JGUUFLV1Y3S3Y3RUdDeWZiOFhJWk1idHhSOVZs?=
 =?utf-8?B?ZnV2WDhtWkRFbnVYUTNmZ01GZmVlZ2VzYnRqNTJSdHVxU1Z1YzZ3a2JoOTU5?=
 =?utf-8?B?ZGxQREhVYWtpblZORmlaRGxvQzltM3JucVBrSlNMdktKRUpNOUxIVGYvM1Mv?=
 =?utf-8?B?bm1Oem5ZbzhZYWo3OGd0Q0xlQkoxckpJc29rdDdSSG5NVnRiOHJUZmJOVjE0?=
 =?utf-8?B?M3dKNEJTWll6Uk9FejgyRmJsUE1vNnQ4RHA3ZDZka2xvMnhyaTN6alFOaVVn?=
 =?utf-8?B?YW5yeGhUdWttbmJwblovMDh5blZ0ZFhkMTlKUnZwQ0hBWWdYQjEzRjgxSERW?=
 =?utf-8?B?UjErSkhMUkUzc2Y3TDhScmlaRDkyWG4xVHA2K3BOZnlic0Fra0gxcjIxNWJ1?=
 =?utf-8?B?QU03bmExb1N0ZnpwV0ZHOE5hRFNyd0NwUmxnWjREOWRUbUNUcGgza3pwZGZU?=
 =?utf-8?B?Wk8xYzlXWFpic2lkOEkzczVjSUlIM1g2d3ZnNWtpUndWdWFURVhZTGp3aDUr?=
 =?utf-8?B?QzFIaTE3RG5vL0VMNVI1c1BKMFgrWVhsS2hpNjB6dXhLbTJRN05iaFY0YUx5?=
 =?utf-8?B?N1ZLanEweHdEZncvTUZoMVpYelIrRjVFMEUwSWNNR3JlMU80Zk1SQVhVcUhN?=
 =?utf-8?B?aW1lRHo2T0hJaEpFdG1pVGVUV3JTYnB4MTh6MlhVQkVrTkFCWGFkQVZ4RmFs?=
 =?utf-8?B?VTZBeG1pZS9VWkxhN0FOQmZMb1hUUGppZWFjcEVicStIK3JjbUlaTm9ucTBR?=
 =?utf-8?B?d1FyMEwyQ253THRvTW5udWRHWkhlZGtpU093dHhRbDNqRG0rS2h2eXFSQWZ4?=
 =?utf-8?Q?lLNGkn1MDML/P/j/GT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46cc988f-eead-458b-776e-08df51bda428
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:25.6224
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HA7ztsYovQmakx5FiKnXSWxGvpLLtedlyj4fcin9+3TxfMgq7fsU6Xul3VX1qdTq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

UFFDIO_MOVE under the page table lock clears a PMD, checks if the folio is
DMA pinned, and restores it if that is the case. A concurrent zap can skip
a none PMD without taking the page table lock. Since UFFDIO_MOVE holds the
VMA or mmap read lock, those taking the read lock can race with it, e.g.,
MADV_DONTNEED. In the MADV_DONTNEED case, the affected memory can be
neither discarded nor zeroed.

Fix it by invalidating the PMD with pmdp_invalidate() instead. Also add
smp_mb() between pmdp_invalidate() and reading folio pincount to pair with
GUP-fast.

Fixes: adef440691bab ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Andrea Arcangeli <aarcange@redhat.com>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 72322bb86ff4f..6a9635c7e0b48 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 			goto unlock_ptls;
 		}
 
-		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
+		/*
+		 * Invalidate the PMD so that a concurrent zap does not skip it
+		 * in case a restore is needed afterwards.
+		 */
+		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
+		/*
+		 * Syncing against concurrent GUP-fast:
+		 * - invalidate PMD; barrier; read pincount
+		 * - inc pincount; barrier; read PMD
+		 */
+		smp_mb();
 		/* Folio got pinned from under us. Put it back and fail the move. */
 		if (folio_maybe_dma_pinned(src_folio)) {
 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
@@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		folio_move_anon_rmap(src_folio, dst_vma);
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
+		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);

-- 
2.53.0

