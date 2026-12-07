Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668784;
	b=UCPRiStMnsoHJjHEJTcqzP5Sea6Q88CP1Y3zzs8CH+M4c5XVYH6r4Wwk9YOmD9OIcs9b
	 ZJjJuxb0/R2jDZd+6RNBmhdbUN9GDZHLUVHNj2tAaqsJFM67XWa4k829oc2c2s4hxqWAE
	 2T0qP4sTFRKO4KBdt7DNjvOIyUFgypdfXGM/R8+S/pp0rERv9wFyLgATYLTSnqWZ5E0UJ
	 PLr2V3yqQ4QDfxWaLxOja/yaBad9HdRrzy5uMJAvJss056au/NiLrzeipwcm2OR3CK9/Y
	 oa62AdodF20Ty40ZjlcBhiGFvKSVKa1orgf+W0DNmyUBY362NinA/YGi2fmzUFY7PCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668784;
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
	bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
	b=zh5PGJeEyiqbvq9MrY1wbmaeBm85PjJYJrpD+wPn4VJfS8DN2J9YRjWbw1kjfAfNBQ0y
	 Bc5AtfwuLl/qrFgxyh/8GTpB6ePxa+WUIpUNu8oPcfpPbIxZpaUFsa+nA3pb1qtFDXMYx
	 h9FxU1JJLuJ11fe64DrRqYWGTPlH/mylmNDUkai0T+v7MBp3IqgamvYw1/NGhphS8pFSj
	 NRu580YkiO8FxVjLO6ez3ArHnyhTDVXhv0PcVwmCy1K33XWaRmAVO6e+llAGn97/4a1Qe
	 i/+p8FGFWFvLG+mqp5DTMjJ/bJb0VCV1pZboSMFw75i56kYr9gEhOoMDzKenvSyhqSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iTRsvawZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.20
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013020.outbound.protection.outlook.com [40.93.196.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9755B606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9755B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iTRsvawZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkhlL/NkJU08UAN7kq+SDhnxnkJyswnMprGB/U01ZPdoiswfnMxHtIlHPnKPLugHx5wwVOW50JKsjxINOv1YFv+XYhi4KoH7hIk0IIiG+m0e6F9UxR5vEyoFDkbOWgpmmjqgahKJi6/qFR83nrWbduus0yCIfw1kBy9o1dQT0RWka2uBFyl7HrB6S7Lby+NbMeSLkdJ+SfSeo1tG18JV5QKGeCTnIJdMvhhzGTGih5kEpLxWsR9DaS8Z2ijZXPcs4ikaZ3WDe54Ch0u0ITXvWAS1b6+aUKT3ZFSI/zu/POtnLwDVOYWOEUPL3VbSw6j2Vq7DrNCPTGVeiHykR01HFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
 b=TNb3TBwRDqSkTCyOHB/b5HM5X//+W1KaqbMdzGWf99RjacAtwhc0S5uke3rBHLKCepUk5GpmjjVNi8iT+1TQWH0x6t/TSmjfTNsYc7lLDmAxeKeCHzhUm26GoSJLUczGojzyToXlf2brigdCgOnftdkmAgt5tltArRmwmI0e8mgqqhijX6N8UnwxBrMgyjLGgxaoFs5YR/5iimDfeHvFdXcYFLTXP7cIZJVcqKZ1CivWT2MeTrkd6SLxX+KPoDq4pzhj9gYMeDh5jPKJqMfoQkH8K2QdzbT4DUUQhrhO5sim19ot6NzPh2hlgMj35tOHHtVxWKQLdLD1ZW6KT4iRVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
 b=iTRsvawZKBDtYaiT5KX+v6pMiDdawZFIKbEVLbLeH3R2hUGwpIzurzrHxhjLOzO8+SSDs+7YS4vc55juMUsr9UnX6IHewPSU/ZhQ4deGhsvq8OC7mHruwvNcD4f3fBNQ4nvRZzdHkZO4pAb8poFeXNSsAGMiWo4sJbOOZYyiIaPwRuqMiCANH+4qYLq9kw+0pJ/JaiftEhuG0Bz+IeJX6yk8CJJXLOXijeJw69NEcsvohKNTZ7saBlS5xvIIQkHDpfmjBMMj72jYS95NZF6mpbsU86EcTEcD6jcgX3bEw2jpTUbx28NCWBgOTjQU/sVF6laLqZFlC8W6jbkFq7OKEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB6948.namprd12.prod.outlook.com (2603:10b6:806:24f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:39:35 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:39:35 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Date: Mon, 07 Dec 2026 13:39:33 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <1860F856-F780-478E-8BEF-D1B3C4058A1C@nvidia.com>
In-Reply-To: <axK4JpigOca73bxS@gremlin>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
 <axK4JpigOca73bxS@gremlin>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR05CA0038.namprd05.prod.outlook.com
 (2603:10b6:208:236::7) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB6948:EE_
X-MS-Office365-Filtering-Correlation-Id: 76b5779c-1f03-439c-d794-08df549170e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	LBjfQ8lhbun7ECdbGWxXKWtDv2OGbIbUHfvZR99VjPwJ1Q9o54ilC5b1Wo+hsuU+awiVvd1bhqdIzFzf+JOyQQ9Yw7W4t8xM0Tiarm78c+Zn1ZgdEFNLqiaLaoC3ohtkke+25aeR7/O3L6gB/K36/Qh5I9ArD7PALKQbKZiVX/VoD661gk5MTi4JaVNq1QIK/0VqUmfhhtuvOyo8zgWNAMzgmYQU1/yUJuKlzU/S2bVNTwByV2c0gzkaXS6kVQ5HT0HuaJ4Z8bjukVzMBPCLy1FicL2EgvQ2dTFUnd3f/NCPCGmSVi+xUpMTwlC5VWco1MpAEYT6/CJq25G7TNYwV7HO8vYLKHsPhsv+pIZUd+SigZOCylbFY+ll8hS3e7riBH1jcrHyJRnHT4crOn03hj5YLNMTy36zBUfzl6EPLjFUtBW9ChMMokYeIBta2mh/IXNOkg14//5aSRFexB+3PCCMEAPM7QIILOixtfrrcfRKrrrw828mGVvONBnXP9Tt09lN8oDNYNS5L8prxfE0H3SFRjo/n+t7qWiOYWvGEEPmxoK1sWROtzgh3oI2xRdzaHJJgagKbuQGhJ2I91clqPMm2z01GM+EatJrVjTjrXjbIruNG0hGhUE+a/jED2Y7CRANmmE567s50J7GypwJHaaeTnjn/Y37QYfP2hg7Myw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IDBXYZ3IC6TTrvapXR9ANcE/elIgxXMZ7T7vLAhMhyMbtxo33n9rUF2Zv4eP?=
 =?us-ascii?Q?eCC+espW64JspJHeUd56ztZzBRvDgngVXojN6/Rs58oos8J6hn3+b6D7wNjS?=
 =?us-ascii?Q?LYqqF6imakzCT1cXeNhf4OuRcFCjTomNAk+mePooVgPNAuZDu02TcolqoWGW?=
 =?us-ascii?Q?SDOl+lQkmCWId2WBZvRnhOWZWG6gk6BlBO6CfZrQ8UGMXJt6+triH/Ft9kzQ?=
 =?us-ascii?Q?H+ySYVLXsbPrE/alqX3/g9A+EXSZWqOa5Y+2xZo86o7Dbffp+QxnG4DleHsp?=
 =?us-ascii?Q?6esmIcWfZ0PUxUAwEZ+hlBXEEpwqyUNx/46ypJBMAqIqjlY1nEIVW7C66baH?=
 =?us-ascii?Q?GCeS14ftKNvzW3xagRKRNMZsQdat1NDmm6TrX7gXtEUIO9mKmqQuJ41q7ZS4?=
 =?us-ascii?Q?XzaKKQLQ9r5Lr8fI4Z14Jjpjts/gzvzJSoA07UTPpL/igP9ydyDQ71jXz+iW?=
 =?us-ascii?Q?iBjrefTcnrqU3Bl9I+tkHJ4p7Ou3z+nV+Bjg+rlsQkeOKyiwJFjo62XnvT9h?=
 =?us-ascii?Q?5ydLW3p8uGB0prmQFarNW2M3Aq+SwQeFET36k1idXpj5zRqqD8tlCWvDRmhM?=
 =?us-ascii?Q?aNIe6omusZP5JMT9DOt187Jjyj+6CyTcVmrWznVOykwbDAtexUAjRBGd78ps?=
 =?us-ascii?Q?iLT8T4DrAqycn8/MhfDdD+4O+PDGy2OHp8ToN7FytklwjbDGpN/KH0EkqLrg?=
 =?us-ascii?Q?ZtgiGx4Xi+8G4rIligut9BLpYBuziu6Ac+6gS0NqudQ3BM3QFV4KyDhcAEp5?=
 =?us-ascii?Q?T8zhv7DTy+36XNzKCQRkNFp24rqZ5klrurH+dZo0nAO/FLGy1blnNll0bJ/9?=
 =?us-ascii?Q?XlggNchBbHjc0PyXqeeyb5Alh2OCs0wMhLb8oW4RIBGDGpq9uNieZ3AsEVSc?=
 =?us-ascii?Q?MQhPUr3GcQW/HxPKo3n0Vs+eSbvRsC/QOhg48XbMXWPYPL6LT4HUSgObtioL?=
 =?us-ascii?Q?S6+YLdrrPFXhdt6JeqkGbdlw1iQhMNP/H9vQ0yo3ZhN362v2gWJ5UadymX2/?=
 =?us-ascii?Q?j0VBHimWSUhpEhnpaytCNFQyDZCB90OjSXBiYRnjrHfcgyz72eUetxj4jcdM?=
 =?us-ascii?Q?IZ2sKTevgd9j8Qh2OGckNo+LvKGDICUMHt9ZqiBBlQs98UArdWqOYRmdYAac?=
 =?us-ascii?Q?zj0eNsCJ+H08qI7o0gcFvMtreZz/qihREzMaYrDLtyAxQUR+4wJFhFK1HokN?=
 =?us-ascii?Q?pynWUMDVNbWcbF75BRPXk/+n4zeIxKBmX8AbeSbrJpAyIwkPvSZYls8NttPs?=
 =?us-ascii?Q?j/zHzAz9Es9MqNo00QgYkPrHZIaYoxjUemNNrtQhFyOnE7mYxhvoDbcaffJh?=
 =?us-ascii?Q?Ld/UsTU6mpM6QltW+OVaGQg7Nmt/wuof3xRHCUP8nqJFQ0pOoK40whSp//5F?=
 =?us-ascii?Q?gAJqKGBh04boGJYd5enNfNRLyBUT6spnkpqJwjBDB5T4Fu5DK8l6onevxnzy?=
 =?us-ascii?Q?D/+H8fnmrhfyclefJrT9k530A6T+M9EFnlygNQA7K1WroXk4OX/xsZ/TYK1l?=
 =?us-ascii?Q?9HSUN3McxkmJT3T4nZ031Q3Gb9Vs+a5y7pCAJ9WO/1CnWno1S+HPFqFMV7iK?=
 =?us-ascii?Q?D+JgJRoQhINB+lWfE6ip1DYy9IbUhFpW1xqvWJu/MpfkYXw4u96/FZQkXyL1?=
 =?us-ascii?Q?SeX7Xij1UqvPwLccQ+MAKorIXdAGPiok9CbNu16Y7RcR6tO9PKPN+VrZnyFp?=
 =?us-ascii?Q?kmgdCYyjESRAmQ/QEuprIa49xIkrwdmROR8KNFiAK2zy9ohw?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76b5779c-1f03-439c-d794-08df549170e8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:39:35.3939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eyvqC12Ue3TgVQKKehBdCfWBV75sS/maZBKh/dp9JZamoG5e0vNkXKBwGRTBjRKZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6948

On 4 Dec 2026, at 8:23, Lorenzo Stoakes (ARM) wrote:

> On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
>> From: Kyle Zeng <kylebot@openai.com>
>>
>> __discard_anon_folio_pmd_locked() clears and flushes a huge PMD before=

>> checking whether the folio can be discarded. If the folio was redirtie=
d
>> or has unexpected references, it restores the original PMD. Reclaim ho=
lds
>> the PMD lock and the anon_vma read lock, but not the owning mmap_lock.=

>>
>> Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
>> without taking its lock. A concurrent munmap() or whole-VMA
>> MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the sourc=
e
>> VMA from its anon_vma, leaving a restored mapping behind. The anon_vma=

>> write lock taken by unlink_anon_vmas() waits for reclaim to finish, bu=
t
>> does not repeat the skipped page-table walk. Once the remaining VMA
>> links are removed, the folio's positive mapcount no longer guarantees =
a
>> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
>> unprivileged user reproduces a KASAN use-after-free in
>> folio_lock_anon_vma_read().
>
> As usual, have to say that MREMAP_DONTUNMAP was probably a mistake :))

;)

>
>>
>> Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
>> the discard can still fail. Concurrent unmap and move operations then
>> have to synchronize on the PMD lock instead of skipping the mapping.
>> Clear the invalidated PMD only after the dirty and reference checks ha=
ve
>> succeeded, before removing the rmap and withdrawing the deposited page=

>> table. The full invalidation retains the TLB flush required for the
>> dirty and GUP-fast checks.
>>
>> Signed-off-by: Kyle Zeng <kylebot@openai.com>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>
> LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: David Hildenbrand <david@kernel.org>
>> To: Lance Yang <lance.yang@linux.dev>
>> Cc: Zi Yan <ziy@nvidia.com>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>> Cc: John Hubbard <jhubbard@nvidia.com>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>>  mm/huge_memory.c | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 716bcf6873656..72322bb86ff4f 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(st=
ruct vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
>> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);
>>
>>  	/*
>>  	 * Syncing against concurrent GUP-fast:
>> -	 * - clear PMD; barrier; read refcount
>> +	 * - invalidate PMD; barrier; read refcount
>>  	 * - inc refcount; barrier; read PMD
>>  	 */
>
> Similar to comment on other patch, could we have a 'paired with' and
> ref. to the GUP-fast function to keep with memory barrier convention? I=

> think in try_grab_folio_fast().

Will add it.

>
>>  	smp_mb();
>> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(stru=
ct vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>>  	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
>>  	zap_deposited_table(mm, pmdp);
>>  	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);
>>
>> --
>> 2.53.0
>>
>
> --
> Cheers, Lorenzo


Best Regards,
Yan, Zi
