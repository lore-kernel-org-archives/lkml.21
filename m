Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730032;
	b=tmw6tPG18oma16afmzj27uUCIbRMxOSsIy5vjVl7x6VjsrrENMTF1HwD2a5a+vALJB26
	 0RTZsGyTUkpXDuZjGgsgDEaOyXwa0NiDSZCASYYxtQtaNtnnH/0N2Itooz63o4e/gZ9/W
	 W+k4NlUip9u0qo2u5gjO/OFoyF29D05ndLAMv/BbUrTKuWA1tqZc/Hd4d+hig7Pc2of8M
	 cx+wgJNdJeHxTXxuJM36uK3/XAuXbBZwl1vuE0RQ/VPpZ/iirgjBY8AWo3n4hCiqe+u4b
	 i8rg/XlTJv5tl7LIQXf6o+LytI4Gf0qXv4VJXC4s3LiRkVMABkNuGYdypRIkC9QE/rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730032;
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
	bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
	b=JAFxbGWR3is9J+zgrQZ0S1dF8s0J/US2gFQO3cEBmrh0ry+ncUNRTdPxAJp80WpeBoMV
	 lhVfGKgWvT4xC3ov+Dt+ZV3YIs6RT8qrRy6cH1V/CwMY5ZghyCMLB6YUdPZInLV3prfB9
	 o2RI0k8tPWxiurI3P9iLftLXZF8HmGbl7/6XiAsw4PStwYgxb1DoZ4AiQG1W+Z8UuhVEb
	 o66iatEcbqsWeeSNsmqiUZ7rjmGEIxt4UWKJpVOsQAdZ5S+DmiNB2GNRTM8BK2cscvIEx
	 3co6srjY8srUWFvXNi2Wx9o2yGWtNughWmWH/n7b3fa5AN+eQbZXMfBKxs3vVUVlw6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="GlN6//m/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCAF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GlN6//m/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X0ApMMVhiTQjKrHDUNPugP/yyBcFayhmPSRstE57OYp0PBNoySMNu3a6LZ8SV0MK1/YYobHHdWgoJet1yenpKM7muhn4tNkM11Qt1FOJNHTPUSEOjtJWL12o1GYRANR9rFZigHgw0xO93IpHxgWrRegOC5V5jnJK2I1UAbHn4aTnvJfi6KnA8hnIAx9JYxcC/RRjj/FNQy8QcuO+vVp4g9FggWLf+WDEnHfMN7RPNTfDmpvDPk7kPXgI3ERV/Vc4j/A/yC6bW3dRTJRvtHjZ0RZfNsSMy2Ny5P6W3WJOj20tWXQMGO5WwQ1txqVZoNCOHsy3YNWfoq3crZpx5bZz+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
 b=hrZyPqOZ/eC+Gw0CKUVyamutlY0PrCz5DbBoInto2f/FqsuUAEu0WsjLExvzx6C1dvQXkNsI25yFqGs9XZWWBMTcd49kPA3JZR5fLnh4cSdpSOwYO1PaEjZtkbn6MMzgtizisuM3SvVGBgF3D4t/38+BfzE+vZhXIo8v8fFOD99SDlyZJGj2JY/lDRwHi5E0mPORQaI2bOWvad78r9j8AtJMa94AHy1tF2H+2YMG0yASH90SEVsMlrjtbL72sqExkAk3aGOudxiSnUy9CqewH7IQHpYAA52iiAbbsjg+oP+J5ZyNpjLJUnco3NLT78XYMA2qJIXeLZKHPesTBzrDIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
 b=GlN6//m/1iyKQQNgecJ3J7MMWY9FMynXli7uY0d8HhGvqe3K4CnD9ZmsAGdQOm3egnPyIt15ssnq6KK2/FTuJJnRt3GePTqwlKhHNjJDQZYUqaHNtCGBtzO4zC1w7vlIPGVA03f6KDgnk4dtqGsOO0Vi/J5VN1KB8VOdMwqANZujGIrMtFvGZJLDhI2aD8cEArqxC/0j/w5CaX7TweJ1nbU0ajQPusk7Uc9TqlH5azeQMyYY5Z7L7oI/p4a1lVCjG5ggPviMDVF7ibcvv5Zme0sbDH2SW6pRrLTczpZbD/Yi3ExA6D7upNHp/8w5WlNRs5nB9ZpqYX1Fzi0tS6kGog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 15:13:45 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 15:13:45 +0000
From: Zi Yan <ziy@nvidia.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Harry Yoo <harry@kernel.org>,
 Alexander Potapenko <glider@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Date: Thu, 31 Dec 2026 10:13:42 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <E7DA7E0B-EE72-44D2-9B55-D2E860C2EBFF@nvidia.com>
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1P222CA0030.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:2c7::35) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ecba353-b3ae-4100-b8b5-08df6750a97f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102124527099003|261102123227099003|261022075727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	rKJPnbNZl6INgR/f1XrCkET6q2O6Zpn9w9oiZKaPzE4eOfqMRyAKKLJ5BkSlxI9ZvVxawXkmnh7piIr+HG9kaIs97Vvm2iX6cniOA4WsbAkbo09VFpSZkhPYatq+jZK1TjjzvPnp5xbwbHy6Y4bvuTx/Fn4G5WpC2T9doeOxdHbhihC611eJqkAx33fSNUCjZEx5ECOPfi4Iop9p3uI004FGWttw2dPESMe41DHUa6WE6eFdcgy7ysevG0xWagn+OhPHrOMBJbc4PeFZnBmLpuQukv8WsVSWFNwtRSELOorkWpdaWmyDi9RugqC9gwnMKIwxBBGKRqzXoWe73pYF4F2M81rMU0ys/O5LAtS2Rqys0LSwZfuo4CHRnY3mUTD5z/9Fb11XeHrZZE40luoE4ygtA1WuBDBWiOEzbd29xS94sbbuEayukbPHKG+VK9mLupcM3XGuJVFi0CZUpplLNc1F3OkA1ApsWihf8iel9G9aNnNWHw9Y++/p4928QhEs8/Sr7MVnMi13keu0G+FShLlUu1nFa2xKBoMw4g+dxi8REEq28f7ncrxn+pFLkqBMbIia/vw1OUPkxTpQktOTYQf0AVBER+77Yh1nKFWVc1562XTFo7Af2XjvBb39M/lxbKWzNbQxImD/8vChd4HaomOjc6HeV+Y6Pi4n0Nog2KI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102124527099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Em9LwJnq3A6QBaOOlTiOrbN66UNwPdms+Gew0UBVzYWMgt+jWZwmXf4ii/9A?=
 =?us-ascii?Q?h3915i2HTRZLtColaBJxWH5gtn6PD7/5e3HVOD8SGuBtEN/0N4ddZksfA4Ex?=
 =?us-ascii?Q?C/7I2+QX7jQ9yvgRxbKKBBlafMdhoA38vK0a3TkkoFy0zlOy7MiI1HfOnYo5?=
 =?us-ascii?Q?VcvJdoWAz24PIjMIl+2tNxDDAi09a6M7ZKHgbwDOChY5dreYEPvc4F+TqIVx?=
 =?us-ascii?Q?jVuQzZfReQKFpdhpZVmACBjZljc8+PlyBVJMbx9/C14p4Al7d++D65kbGfgl?=
 =?us-ascii?Q?GdNHoXVtHE2wF4HDLprUtMBUXR4dqIpYuw2tctcmJyt4ewZ19FM3RxoT9tJH?=
 =?us-ascii?Q?ySUeQAcgAj1TfwtAz1sgabGnyctE8VKFrSKnFxhjRqlensfl54guaDw+UYUF?=
 =?us-ascii?Q?mk3WBRJS4WZv7oydbBWg5eBJUYZZlPllMpcWT/J6GvoCT3IseGIf2fTQGBfx?=
 =?us-ascii?Q?T4zIV0G7MSWXdrozAJjAIsWT1a9BfQGRjg4XO8JgWwSqKsFwVNmsag8QwMdN?=
 =?us-ascii?Q?ZaRw7CTsHk7+Kk70Vi91b8/FBwI/vZONV677ths6XcbtruD+JHB7kl26IbFP?=
 =?us-ascii?Q?AKuIrhfWZUW00WK07DnYAqypWHUDxnBg/otHHagbTs3NvlSUc0MxOUl0m/w+?=
 =?us-ascii?Q?dQV8IrEf+6/Wvc12B6Gali2Q78X8P0OMQ2YBctgbTv5XvkJ+jzYLYe4iQF1G?=
 =?us-ascii?Q?3Js+lvvLxMdS5de0+4/v3tbjKf/5Ux3Frl3zab3HUpQLcT+u54rokQgQzcBT?=
 =?us-ascii?Q?Fh0JDwDZ76rfLkKKte/LqD7HKwgsFruaXF0LDlqRgW3jMibe7g7oY5NZ3Wka?=
 =?us-ascii?Q?+VkdxdI1705tNOLpu4oHRZiOQBhEAFbxmJZBx0P3hHwNRwOZR0ZAOxNZTAIo?=
 =?us-ascii?Q?2jQRZple1jDt7ooVYNsgbDKagY6RJMZA81rcCv2f+h6EhXAJm9h0Utv1gesW?=
 =?us-ascii?Q?nZjSSmoM5bydSUqYMfHDPoxm1beQNcvi3VlT4nabImRXAymhQo6vqBW+Aefn?=
 =?us-ascii?Q?8cQpqhFEKg5FILhn6WsUep4VT6pm2CBwir2TItnrRibXYDR4fe9geVZsZUFQ?=
 =?us-ascii?Q?F34sroIhiPCUSZHq0gRFCUoMASTcF1zw5UeUGZzaxDbZHnS5FmU71Ogb093v?=
 =?us-ascii?Q?i99BjoJExOacpcQM4m1MznJqYne782j+UxYyYunpmc5Erda5A7BeiRHXPmh/?=
 =?us-ascii?Q?FT6tEsSIbMEiU+7dRk4UO/Mhqwg/VZY73Rejb2Rvpj+opAp6exPM6QocBX2m?=
 =?us-ascii?Q?tsL0SsgCpexTfoIw8sxKlSerWIlo146vWOP2A+WZy1K2pYawkYf/P/T8abBY?=
 =?us-ascii?Q?bF+abAxyk3HsNGo0lxxNj/kaGNXhfpruvyie8LOJ6IUZpYQad+5h8D27aDs+?=
 =?us-ascii?Q?pT31Ee0EeX5lIckRjETFHqxBn/J6YArzkS9s81c/0ghL1AzDbLGKKUthG4B/?=
 =?us-ascii?Q?ctMRF69qDy8HjDvKJvA8DKC/hLGChsnezFqcK/nHC+wYLkJF63ULf8AUGylz?=
 =?us-ascii?Q?atehe5inVYsZysYIDwG3tz9Jb3Qg3SFEbr4Q4xbWUpTfKaSjAAjEVFMuJuQs?=
 =?us-ascii?Q?RvdCb/7JN8jkVsuFklULxEd7UUn73rBmUk31wUriDwPSEyMPkr66oi9XiGHt?=
 =?us-ascii?Q?HoQ9VDhiML2pdtpTalFgW7s+IYV8rsbBEiTjfaYYnD1wQ+EBH7EDn4PtZ3j+?=
 =?us-ascii?Q?HsJeiDiuPajcmx/O1mHVlWWxWAI9AhQFemc+0117XEyyMYB3?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ecba353-b3ae-4100-b8b5-08df6750a97f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 15:13:45.0172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cYuLNXixPQtXKDTb4ZnTZtSb4h8t214l4oANhOntUMAfwGZUBge3vmeRpb1zjYQj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967

On 13 Dec 2026, at 5:36, Muchun Song wrote:

> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
>
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
>
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>  mm/page_ext.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
>
Makes sense.

Acked-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
