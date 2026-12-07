Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674663;
	b=360bzQk08sGN9SUZBuWvd5qApMqQvPklumdCoO7q1SKvhLxz1ECwiMmiHqhC5X6P99T0
	 q5ZJhU56dMIKj4NNA3Te4lkSgMe7a2EJ0BdlKJM1QwqwBVLnhW4USOTO5VeYtVuqV90gh
	 XwScx7ERpBx120HP/5vBunYz8R8+VIaVtKbdsGEM4uGbx1uVnF89IX4M+13gmUder35E3
	 BvRGNciM1cJqtH4kvHLdUtNp2TsDM923NZZk6yuMHC21FSyPAK7drDeE8HGHjbHGuUshq
	 2czatrKO0Hnj6w6tLhrfuUMdRELvM6MkoqLUCAOFU3ZSAvhQ6bYxIGuN6gRAHLDRb8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=5ISV5ohOYG4fjDUaS2i/Jy5bLLcKZQZ3TF98MImOHLA=;
	b=jsIGR0pkxk9GA5mPvhN+GZOQ0CCnVfPwSBDhBAJwtDgKmOctXQO0jE7z6C1XRJfWvgGS
	 le3SkJFQGx7SL+waMgYVEKSDxZd8Kgj23+8Y0mjeS1SmIakIDq+DjUIbjVQWblPRpOn5x
	 zxPau5f6373+pNxKo2B6PAWSVPGmEHiuUdm4lYfl4OD2OcmLWrJgYyRcoFk1Fpa7H+eaK
	 UnoWlVysDolEfYjcvV03FDHzt5N7syOgf13SIfGlrHPQ4yiX3NlhXIrxSGWqm7fDCoz6J
	 snuPC3Uqg5oWHBdzObBZqvBXkWnYuZKpTyXnXxMzRBAQaoszUwlWOLqxufOY+3Woiqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VGUfNw2F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5EF606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5EF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VGUfNw2F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CD9uhm7CdlfWqrrpH0DickVWgbXmhtiNlf0y5SzJEhmPugsQL4MP29ubRxrXmclXhuDGBPZZfGeS0kohF8RwGbjrWnzDzE5ptOoOuJuSGcjkrXSuzRWEVbsBygI+sigqww+g+0yoeYOQ3tyXZ69R7aVHwzBDgxIzoDAYk6Qm8yQBTVflM9F/ZXP0awpeWWkUZ5jAt4kY0DqVnoc0b7GRJUOou3dcMI1NPHP0DG+AKQ2ywWm8N0x2jlc+283OgkK/zl21CkJWzaHZi4xYMxZvGzk8WAcwP+To+ivQfaPP62BsKBNObRL4b7uZ+eL5XiUAq7UovELvXcpafCkUjJNUTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ISV5ohOYG4fjDUaS2i/Jy5bLLcKZQZ3TF98MImOHLA=;
 b=rfbQyKcWR/P+MQuuEVLyOqfNhYipF4DTIH0u1K2cuXfOe5SUbdC/nG90BIMfFeyepDGufnYC7PnFE31KY8MS7rChdvECW8mphnMfHez0Ef0+Gr+FHWntk/DbolWld6fPftUSAdx4fv/F/RwxtSuam4AhPl0bbnG3A3nkURIfN18P/WKzvGVaSuA9OBKz5nCpFV0aOQGbu6V4V+gxwlk8bMMhmGULSNpSQCcUHXfJThZTei8wxSK9m6kcplQbZZ38aqAUiyeoVrJI+aZEMYOIVMrMLHPvpJOACtifs/dxpIJ81YUf/dk4e8q/SjkKfiJ7QXZ9FcPqFiLppH0NmA5Djw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ISV5ohOYG4fjDUaS2i/Jy5bLLcKZQZ3TF98MImOHLA=;
 b=VGUfNw2F+WC5Kfr3SqL6AkwWkTeGBc++pEwLfcUYRu2cdDyZXG+1FsnP7kajHqZRikpYkxf4ldVrhVn4s19cFxlM3O/GhJdWYhjcVkISyEqbH9YocHRf/lqf7DlFOL/r5czqbXeAaOwY5wiHsnx+mBf/6TW0+ZKwMnRO538+cZwLRjtloI8Tv6UVRIzq04T0ACYu7mvN9R8hvRr/KaNslgH9IIT/UMi4se4BfRCJglmZVbpjsgHgXr2GKAAW1IzSjDF+EtYAXIBZzAAhCPc5dffSkWvl1u3HFHK00A5vi7QtD4c32pVY17bDvKb2GQ254bzosfCGiMTZ3GpPcUoIEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LV2PR12MB5824.namprd12.prod.outlook.com (2603:10b6:408:176::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:17:17 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:17:16 +0000
From: Zi Yan <ziy@nvidia.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: kylebot@openai.com, david@kernel.org, baolin.wang@linux.alibaba.com,
 liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org,
 ljs@kernel.org, riel@surriel.com, vbabka@kernel.org, harry@kernel.org,
 jannh@google.com, akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, jhubbard@nvidia.com, peterx@redhat.com,
 jgg@ziepe.ca
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Date: Mon, 07 Dec 2026 15:17:14 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <69771A91-0BED-44A1-947E-F73453B463F2@nvidia.com>
In-Reply-To: <20261205052029.86370-1-lance.yang@linux.dev>
References: <20261205043547.70919-1-lance.yang@linux.dev>
 <20261205052029.86370-1-lance.yang@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR03CA0024.namprd03.prod.outlook.com
 (2603:10b6:208:23a::29) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LV2PR12MB5824:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e435049-9b72-45cd-9ad5-08df549f168c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|13003099007|22082099003|18002099003|261028144727099003|56012099006|10067099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	cd0alnofb7N1vfrN7NXepK7Kt8/2Orfc3f6ylTvGus93VermNrRqjAMTukCjvf7a4JjMFLbEaUKRJvyYBA1f9hrZnVJD4e0Vq0wZki2/SD112huKldZWTkNxUYCnoM39e51xAgPDMycMGDonFxE8qY6tw7eyX4wr1tQ+B3xT1rwKyOo0JWr6WMisK3IHL1CjfFAWtsX/K1EBVQbGIa8z46KQMk7q4oanWnRTQbx3BDcbW8fg5sx/GTM6b1OS0KaiCRcdWkO2BXLV0Xvjk8tbZTyH6EB5kIAs7G8V3JYoX9Vo+lsA/qBpRN9J6Tf8wmL+koE9Itt3Lt9wXPbMgVY06Gpu+b1hup1TGjVhanRDCzFjdoe95DK9gJGRiVsuWBo+CiCWA61GBWiaG/hcZai4M/N6EQJq28xEMwXn0+gN5IZOSnoPfm9X1Lwrn8908F4SOtN33O9h3M6/UoKrKr1Aj2MuUxeye8wi/U1ovzl9zsyVqlmyB6u/DpDZYI2pv89ByK3xt58CdMGrUbpVYbV266ygHK2tGG6GGFhWmzy/xT0Agc+CZLDvNm9j4814MxTKTWHaBGfcxGCvJwT3UcEr8UfAaT0i9ycA4x/MbMJZM/j1uu45HefbZT2CVvTRNXAOZLKN8RJXcJULy0E25XcUX5RE8Me7hi7utepCqlIILxY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(13003099007)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?p1Gof5ur0ztnv8Hgnov+v/0JB4UB4+5lOHxZT8oKuvMKfcYWbkI1rza1S61Q?=
 =?us-ascii?Q?17VS0Dk0ZCrMfD5LdRiXKbxOiRWVgj0wpIfTlVrubLLsdageSgY+KynIfi3m?=
 =?us-ascii?Q?obVJquGCpIq5emJzM94YDJwVJTLZNqYGWmKaDruDjVAe5c4yTvCR+TmZ6DxH?=
 =?us-ascii?Q?lFxWRIO7yM9kg1yC4gJmbieNzVeRSUC0Lbo1/ZWQJi65W6gYNaqohfCdPmng?=
 =?us-ascii?Q?e9cqaD2RIwbMJjYdV25fzBbhwD2GC61uglbJYc1YGdRSPILD9Xgm/0dC1r5y?=
 =?us-ascii?Q?sB7brOy8LiMLppBb1/oUkAz3Ga8GlQISBBa/OBJZJtrJh8gU1IWoD4YlXWW5?=
 =?us-ascii?Q?UHJTuOf+LL16n7zzojqNsBIaFk9HAQ5jZeI/PDGJ6CRKtl2eseXG8x6nWyKJ?=
 =?us-ascii?Q?MxP1jzrRO6w4LPZc/IldmYGtHHJb/Nws87fIta3Psb2IJO5QwAMzqM8D3h3J?=
 =?us-ascii?Q?ZZ/h9IN/pc7DZF81zWR2qZFobC7wNkfdC9Z7UDhY4R60u4sqbcVfzgF9EuG0?=
 =?us-ascii?Q?feu4MRfyJFnkcxpilSp0ZTBkCQy4HRSn0x1HDxEMuVUrbU4dGgwjHnIskCPn?=
 =?us-ascii?Q?5syqBVVNn50C/bV72XMJDu5hqdwUL65BBo5vciemdApkQTCG0dXqbmVKcKHk?=
 =?us-ascii?Q?W9xo52SCn+SFtm6nLsEX0x5rgJVs/J2HX79AXEKtVWc5Kkn2RNS9bebUpUau?=
 =?us-ascii?Q?9m2/QcmXeiIVt1jap2DVwxQLTuIhA6n4bZE5cDfQvasGRYqUBSyuW5davKvJ?=
 =?us-ascii?Q?PRyofVEcFhaRjJ6yK7cO179gRwAPe9MqeHodhbJS+XMdUGGj1Wjjd5y2B19m?=
 =?us-ascii?Q?1jrVr4TqSR/fs8m5uP320Grnlh3ylrD5m+lSLAVNVYViwhHkFXndhuiEHHFR?=
 =?us-ascii?Q?LFlTrn3CBgjZ2VYOwTOuLzMnE29SPB2iBXo4R5mKaRAIQWAULJYpbRJB7Aam?=
 =?us-ascii?Q?mMMV2/QRCxeaYqBX4WycmxIp67YzrgSGX2wJtg4pgDhV1QXJeVaNgEEz+Oj+?=
 =?us-ascii?Q?MTFRacpnultdaZ336q6ioKBlZCW6aUuVN5GiAYegJcw1+R3guqOcrTUt1KCQ?=
 =?us-ascii?Q?rYikQLEv0gi0erbB1eEMUdtyM6OnGmFVcqCr3wd9vSE3BzpSSQ88yvi9q4AB?=
 =?us-ascii?Q?wfaxhdw3a8Ae8YsN0qbDnQAVwSbzK8PaVbt9g5dRl8/vvdw53I9awGVagZp6?=
 =?us-ascii?Q?9FkKi2OwQBm0EWDRffMyEKmRPw5ZyaET2Qn/zlthAAf1cAC+ceOudwUyRe+o?=
 =?us-ascii?Q?xPbc/kQIWgjg1I0fVEbSAs+2C5VwYiVTVhqE1l6l5fxl7fi1SvT2qBaKr9/C?=
 =?us-ascii?Q?byqaeRy1MgjHO74mFjvZ8NxNipknJQQmbxs//MUAV7BRbzxqhGZAt8cBMSpU?=
 =?us-ascii?Q?iVmBjYDT4M8cSn/5fL6Ekip4OdVVuVHs3O5xOCgh3SGv185417ockCvR0Ry3?=
 =?us-ascii?Q?pyzwINXs+oPj4g74qmJgDEPFCcJK7AkjqPH/M+ILCBkK+UUcmkZkJOwIL9h4?=
 =?us-ascii?Q?sIBJ1gfVlGv+MPSzm/nIeCGeFGeGm7ejstbZw6rEtV619zJrJjPit13sziTR?=
 =?us-ascii?Q?T3E2g1ygk79Oedi13Zsb01LOruFYc0EOUG9cNQ42tjV01vMB69zG4eG09/Ir?=
 =?us-ascii?Q?HCqubJg3WoGuHXA0O4rJWYIMgFqw/72/LlXhpjvrFoBKct27i4lMc9oN+y9Z?=
 =?us-ascii?Q?XjQY9LFzuDxpda62Vdn837rFnk/P19FdoJTNrugCLWevI6QvSdzjlNxHnCf5?=
 =?us-ascii?Q?jos9rYkNWw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e435049-9b72-45cd-9ad5-08df549f168c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:17:16.6396
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZUh70KCxGZkMC+IzcKDEiZ7hKg+PW/K7er/CkoYi+VRk8n1xy7wPzQ+wSUAGCtHh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5824

On 5 Dec 2026, at 0:20, Lance Yang wrote:

> On Sat, Dec 05, 2026 at 12:35:47PM +0800, Lance Yang wrote:
>>
>> On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
>>> From: Kyle Zeng <kylebot@openai.com>
>>>
>>> __discard_anon_folio_pmd_locked() clears and flushes a huge PMD befor=
e
>>> checking whether the folio can be discarded. If the folio was redirti=
ed
>>> or has unexpected references, it restores the original PMD. Reclaim h=
olds
>>> the PMD lock and the anon_vma read lock, but not the owning mmap_lock=
=2E
>>>
>>> Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
>>> without taking its lock. A concurrent munmap() or whole-VMA
>>> MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the sour=
ce
>>> VMA from its anon_vma, leaving a restored mapping behind. The anon_vm=
a
>>> write lock taken by unlink_anon_vmas() waits for reclaim to finish, b=
ut
>>> does not repeat the skipped page-table walk. Once the remaining VMA
>>> links are removed, the folio's positive mapcount no longer guarantees=
 a
>>> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an=

>>> unprivileged user reproduces a KASAN use-after-free in
>>> folio_lock_anon_vma_read().
>>>
>>> Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while=

>>> the discard can still fail. Concurrent unmap and move operations then=

>>> have to synchronize on the PMD lock instead of skipping the mapping.
>>> Clear the invalidated PMD only after the dirty and reference checks h=
ave
>>> succeeded, before removing the rmap and withdrawing the deposited pag=
e
>>> table. The full invalidation retains the TLB flush required for the
>>> dirty and GUP-fast checks.
>>>
>>> Signed-off-by: Kyle Zeng <kylebot@openai.com>
>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>> To: Andrew Morton <akpm@linux-foundation.org>
>>> To: David Hildenbrand <david@kernel.org>
>>> To: Lance Yang <lance.yang@linux.dev>
>>> Cc: Zi Yan <ziy@nvidia.com>
>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>> Cc: Nico Pache <nico.pache@linux.dev>
>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>> Cc: Dev Jain <dev.jain@arm.com>
>>> Cc: Barry Song <baohua@kernel.org>
>>> Cc: Usama Arif <usama.arif@linux.dev>
>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>> Cc: John Hubbard <jhubbard@nvidia.com>
>>> Cc: Peter Xu <peterx@redhat.com>
>>> Cc: linux-mm@kvack.org
>>> Cc: linux-kernel@vger.kernel.org
>>> ---
>>> mm/huge_memory.c | 5 +++--
>>> 1 file changed, 3 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>> index 716bcf6873656..72322bb86ff4f 100644
>>> --- a/mm/huge_memory.c
>>> +++ b/mm/huge_memory.c
>>> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(s=
truct vm_area_struct *vma,
>>> 		return false;
>>> 	}
>>>
>>> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
>>> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);
>
> Ouch ... Sashiko has a point on flush_cache_range() in patch #08 [1].
>
> Just like set_pmd_migration_entry(), we should call flush_cache_range()=

> before pmdp_invalidate() in __discard_anon_folio_pmd_locked() so caches=

> get flushed while the mapping is still valid (on archs where it isn't a=

> no-op) ...
>
> Something like:
>
> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
> +	flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE);
> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);

Yep, will add it here.

>
> [1] https://lore.kernel.org/all/sashiko-outbox-251076@kernel.org/
>
>>>
>>> 	/*
>>> 	 * Syncing against concurrent GUP-fast:
>>> -	 * - clear PMD; barrier; read refcount
>>> +	 * - invalidate PMD; barrier; read refcount
>>> 	 * - inc refcount; barrier; read PMD
>>> 	 */
>>> 	smp_mb();
>>> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(str=
uct vm_area_struct *vma,
>>> 		return false;
>>> 	}
>>>
>>> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>>
>> Right. Clearing the PMD while we could still bail out was kinda asking=
 for
>> trouble without mmap_lock (that one's on me ...) ;) Thanks!
>>
>> I would assume the arch issues Sashiko flagged [1] aren't hard to fix =
:P
>>
>> Invalidate first, then clear once we're sure. That's how it should wor=
k
>> anyway.
>>
>> [1] https://lore.kernel.org/all/sashiko-outbox-251076@kernel.org/
>>
>> Reviewed-by: Lance Yang <lance.yang@linux.dev>
>>


Best Regards,
Yan, Zi
