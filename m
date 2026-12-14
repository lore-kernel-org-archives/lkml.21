Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269543;
	b=a5WBQJNhdM5sVaacedXA+jEpsTLrHgD2O0oOJuYdBqcujPDkNd32neZ9Ka4++8vHclP4
	 KRAfSpEI6Kt8WJ4O9ygcPIfrYH04bXy5EOWW6dkDIe5qurDyyDmvaRh7MeMXOc4CybFYR
	 WLkm2u5xwYvdXXwg3mAt6EtOVj78B3jEazbMKDpveRGDeIiUV67jMjsXtJySpGep/7YNO
	 aC0WKTPfidad+ry7ykkJKz3k04KOW1Nuov50jphMun0JAjBkzoEbJe+oZNIt/VsCH9a80
	 CiCz5uoQDOwkHld8NXhGR5VwZIgMNLw+uIRf9FzukVz5Im5nP//wkmdNceH4XpMz2iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269543;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
	b=3iVSZW8vUPU8/4a3+PF0KN5Ov7O1omm+asGK3MhT33Tt11mrczkwLOrjaBwWq0pbtiR0
	 qcuGJYx/zwWKQQ/lqJcT8fdiOaZUAO6ErvRQTjYxxLwxjguqokcjWeTvfvdSRxyMVm/1D
	 TIIk80NEiIPXSl7G6+TgCBKV5/x2LygwgtPkXA5AzXIt0YiL7MAm1wIcZtR6eRbZEO9nz
	 trCJ92YAHfgLrGsWz5RhBh9oT2ajpZIZSWdOXTgeepnG5lIApZImAONz7ALD5gDe/OHDz
	 CRjFLlLy6jtchIu4lpTyUP4AoiicDkPS+JYluITfAunLV5/vlpwJyxjiEbuI4najGNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i08udLPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.12
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010012.outbound.protection.outlook.com [52.101.201.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F0D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i08udLPM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4FmUqKHkMuW8z4MCtJy0rAB672/0QhmlHXCtJvl7ptGmtcyO+p+aWwOx9G3mj0+GAG1y8WG6ep7AfXsrwcsZxUZub3iBJdoGaAbTpWv5fMsATwsVRbc6q8//8uE4FWqC5gE/fEfxdn5lCKakARlM70WZEXh5GmjlyjyS3S1CGJifrRWxPAknA9U+kiZjZ3xb7Cmw4ragjC/y3oBj1sRFpXPPwwfF8gxiDLGgyUKZXHsmI0xTpa8FTnj1naUfXAL+bd2WEI5weoThP2LyHjuo38Y5af54L7JUiciH/MaNSVGHU7Z1tkPKiNC9Gb7Cw3IvrOMKfgQNT9d3KDRve77/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
 b=KUVOheYBekEoaDkr4sLdRbKWl/wVLRQng36rSkgOtnpprgKDYG2U4aCWoU2A1fCN9PTcN9PRnJdCWJLkQm2RP/BN9W9V1zDrTPbbw2nk5tsqm7LwSiw01K/a/2+WGweGLuyT/yFMn21VYf0oSxRemN9IYXTTXW11u1Zkpp1LJeylNBMaBSusNThtyhv/iCO1p+Kve5KcSqDGkkU+wPDOc4heOMJ+QP2dGaOElrbl5jd19gF/uYlYfbpXk7X5POsB5pwB31p4h/DBU03Evr2Jf6onX8UAm5X0dPJvCWkRuuA4Fxf/yQaFt5iLoIoTn4pPEYLw2yUGxmwzie616VmtTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P2dTisH3cxETH5cXktEGIBDKfSjleIYA6m8jOcI8bdU=;
 b=i08udLPM9mtTIQ1388XyukFU/XfDRTSS+6mmkxklyI4RKDzMKJViXXpHl6oc17OOI080H4Yfg1GXuyID7/Fr07mXTAfYC8GE/yI3isoNNALRPeccBNJqHbZyn+SlXztPb9rgJSaAwALrxYwhmwQcWR32JEV2/rOZQlKBuxp4HbDUGHfcwVLEbCKWByalnpuZWp5V853rVSKpmZUkd4mHOxGg8yRVvSNlGMSSs58ZJK9XKHOFfJQbHus3me75XR75BfkgDKDzhFJCsg3xuR6G66AbOfVm2Jo/A3gQ4JWQBDKXaHBB8K92H9CX50E22p1aXHUaitKIjjHVJFrg6A0unA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH8PR12MB6770.namprd12.prod.outlook.com (2603:10b6:510:1c5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:32:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 17:32:12 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, david@kernel.org,
 chrisl@kernel.org, kasong@tencent.com, ljs@kernel.org, linux-mm@kvack.org,
 chenhuacai@kernel.org, ying.huang@linux.alibaba.com,
 Baoquan He <baoquan.he@linux.dev>, willy@infradead.org,
 youngjun.park@lge.com, hannes@cmpxchg.org, riel@surriel.com,
 shakeel.butt@linux.dev, alex@ghiti.fr, kas@kernel.org, baohua@kernel.org,
 dev.jain@arm.com, baolin.wang@linux.alibaba.com,
 Nico Pache <nico.pache@linux.dev>, "Liam R . Howlett" <liam@infradead.org>,
 ryan.roberts@arm.com, Vlastimil Babka <vbabka@kernel.org>,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, nphamcs@gmail.com,
 shikemeng@huaweicloud.com, yosry@kernel.org, qi.zheng@linux.dev,
 luizcap@redhat.com, kernel-team@meta.com
Subject: Re: [PATCH v9 00/32] mm: PMD-level swap entries for anonymous THPs
Date: Mon, 14 Dec 2026 12:32:08 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <312F6FC9-E9D7-4093-9751-8B094FACEB34@nvidia.com>
In-Reply-To: <20261214172425.3716147-1-usama.arif@linux.dev>
References: <20261214172425.3716147-1-usama.arif@linux.dev>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR18CA0015.namprd18.prod.outlook.com
 (2603:10b6:208:23c::20) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH8PR12MB6770:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b507725-d841-42f6-6413-08df5a082fbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	FE9u5S+bUwgfj8u6jj5HEPbQM5Q9fHPVWwL42d+UNgXtiwBCDF6MyEf4Ls98+YF0T515Sd5qfXz4/XjbBBNHXMzbAJUximyJkhqKgQpVWjBdk+9ec2P+uEvblbOQ3Xnmd2s8ly7egkTEtTnw4gKTKMUNSIKjiYkItZgW07TVq+KkdKaHxBAl9hTEVoS6XmHBCKqubXZ4r9MlXqncDjS/m7Koe+D049fgV8OaCeRmK607fhJyHIzc63quODyOYq8XLMy6a8aH9Mr0jCBKfDH1PhG9nVFRNx8Iw0qtLntlkAR1Dg+53OeCIZnVvbIwzvMYf74s/9IKlnaPBwb1GPXkLYjkWF3tcNtUYAky0lTd8YuB/Go2tCcAl8WQ8iVbha45i9Ls/EYmsJestx6Mxl11sIDfn7+KFeWGD9mi5jSAMMqO2rIIP5zuWFqu4+rft5/1FM0w6L4Or09MK5npA3zp17yqRRqf5sQvOk6+Dkex/66jvHYC/dE3O7Hv+pgA8YcSrLY9Tez21tWGo2Bs8ry1R9o9pXeC8JT+MQzIBBjH5g/aoBWzgCIVbDbjHMZX+gT4EZz5wfZMmepFV4Bl6kGWZYRtpEqe6popiwdFSK1s/IvZmEnQjIoqGuGSxE6YYvva0e+1RVNK/kOUNAEGWPwYHVJzCzpbfUP0nVrlI2qqi10=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L8+N0+PULAh/XDL638x1hik2Rs7E7Be1Slztxf1y/nfPjTP6IKC55fg3syJh?=
 =?us-ascii?Q?XcP5sq8iNNkBiPBA5p4ljq3UCk0ZP9nXaRflVX61MgtawwatmGSmUx5b340Q?=
 =?us-ascii?Q?DNYUKMTwkanJCezm8SVRegd3PzFtXhkRqynE7E6IJl4n1sbsN3o7/Cqqxsvu?=
 =?us-ascii?Q?BhiplSk/0ovenWvoJRxIn5YgLhZyqIVhVGER/utjGI2YLbg39WXMrVIhgyzK?=
 =?us-ascii?Q?ApeZTFV466l8KzpzE6exKxWA1QV9nWhoB9QDnBR7sroemQAxT0LiVKFE+b2I?=
 =?us-ascii?Q?Ob7UBHDg6DllDluRwT6s5yXsBvv130ZE8O+uHenez06c+ZYG5ZR8CxoDrQgJ?=
 =?us-ascii?Q?Ht8TLUlCIgUCrmD/J/P4PA2ffpCJ1VrJ+Sa3l1BUbvjuPATBWkOMcizeJzfm?=
 =?us-ascii?Q?ACM60TkAfsc5VTg/XiJ67nlYrZ5eiwGhitpCSTx8pESzt+nZ7Yw4GafNRkM9?=
 =?us-ascii?Q?rxpO70MiPHEMLrMMsXtsrMi2E53TQKICACR9Dq4KwNkfYpPIUqoJ4odGiKMb?=
 =?us-ascii?Q?64mERlK2T1CSzIgiWi3f6ph8j9JVuBzrodkGN7ZD+pt0XCBEIVJSH/2KE8GC?=
 =?us-ascii?Q?T5zYsInx33odTdoj9EzPVtPjMBoIcY6DftAKJEdwOUpyKlKCjLGeVdv2HNKb?=
 =?us-ascii?Q?UUkIr/gaDAe4UALi2YKR3TQVcUOJQT99POcqmscp57TwLrANI6JDBXwYP/IU?=
 =?us-ascii?Q?GURWWjGHJpYXSc8P3CswEYVg523U7c1Bhz3cb0M+Da5YL5ImQeTDSWz/1QU2?=
 =?us-ascii?Q?Hi2c+GDrnLFi/4SvBINTl6iXnbPcc2c9DppfDtXNetKOAzrissi/uo+eT1Wk?=
 =?us-ascii?Q?s2OWjbm/+59CqfErosAoVdNu0HuW7XPsAmUZDOjx035mHwHwCum3LIWFXb1i?=
 =?us-ascii?Q?FIJa2JCQi9bTjoxzDdByR+/qvOU2tGQW5YeDSgT78XOydqTOPFJXuEGtf9Vn?=
 =?us-ascii?Q?jXm4OiVrmQqB4GRq6XNw4ZaQLGq67W47yhTsD4rz1eHW9PDGc/4QQiX3HWX9?=
 =?us-ascii?Q?zTuj89KC0vNvoowBvbr1hv5tq9DII7JP8H7FvuhWUYwQDJ1B8Vy1/5vo70OO?=
 =?us-ascii?Q?fEbn9bRRz05ykz6zlvSkfWG8NCMJX8iaTyv5dE16obsPu186TTGhf41NlhX8?=
 =?us-ascii?Q?3+nFe2ynN0T1QpC/CWBGrIdFwAxE2zJk4ROsZNbW2j55DxjlCZoHJ2pufd/Q?=
 =?us-ascii?Q?l5TTkINpUxi0qkI9NrevA3+JHAWEOG3K0F00g9TWKfAdPcCj6Gn9LI6QCsg5?=
 =?us-ascii?Q?1vLobtlNNXr+23LVkOIBmyGWsPWLc/v5RIFfpqowkzaY2bHj99IkgKKCJMn+?=
 =?us-ascii?Q?wzBnyU3LeFFtvKXGfMXR2xqoMZv3ah+15PzyQ2avijJLXN75BqgIob8CxVV+?=
 =?us-ascii?Q?ecXDMrBqUzUUB64Wr9DvXEqHwkTPkmBTvdLkVbiK3JI+w8/z931cg3nChNp1?=
 =?us-ascii?Q?wKjtkrhbRDcUGTvzvDjzJImblne9MwL5hDU8fqiha7DTqsC02c+WA1uOBDjT?=
 =?us-ascii?Q?01Ln3h48cbNwWjU3V+Hp9HYnQobZnarHH5HRkCmB3CVSKNTgHPSQOttqQC/v?=
 =?us-ascii?Q?WBc3kL9dgyaFpMTkPxNXr9mdNWCXeo/u1WxSyYEbq7vJefTmv9tU07K/cz1o?=
 =?us-ascii?Q?QXOvbLz4jyVmer4tCLPEkL13C2vYgSgZ/uPLzo9YrnQl1F4gPWW6WTXSbvhP?=
 =?us-ascii?Q?qv/t9KJt4dfO3OLx60C7532atuqII6Ado7wa5uPb7JMP0tPj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b507725-d841-42f6-6413-08df5a082fbe
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:11.9686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LUC38aXF9oCi2ZB+0c6gXD9Xf9a4/elRC6WvzHTl/Z5rxTvn2Q9Ma6zApWXy/ljN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6770

On 14 Dec 2026, at 12:24, Usama Arif wrote:

> On Thu,  5 Nov 2026 10:38:44 -0800 Usama Arif <usama.arif@linux.dev> wrote:
>
>> When reclaim swaps out a PMD-mapped anonymous THP today, the PMD is
>> split into HPAGE_PMD_NR PTE-level swap entries via TTU_SPLIT_HUGE_PMD
>> before unmap. This series introduces a PMD-level swap entry so the
>> huge mapping can survive the swap round-trip and do_huge_pmd_swap_page()
>> can restore the PMD mapping directly on swap-in, without waiting for
>> khugepaged to collapse the range later.
>>
>
> Hello!
>
> The fixes from this series are now merged in the respective trees.
>
> Are there any objections to me rebasing and sending this series next week
> (with sashiko feedback addressed) when the merge window opens?
>
> I know we have been in firefighting mode with all the bug fixes but I do
> hope we can target this for next release.
>

Sounds good to me. Thank you for working on this.

I will be out from 18th until next year, so my response will be slow.

Best Regards,
Yan, Zi
