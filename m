Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749281;
	b=bJJfgN0dJFdDTd02pGbF8YNKOqnxI+/+G/lPNg8yhZ/YaXDvVEvTSXWTVGcGNAlEBmLe
	 4uf2fDNuwFBlGM8vPvhFSxohNDf9W2mtAai938ytUBxyvWfaicTtY5YHVK0m0dJCvCaWU
	 h3zNJReMEO6OQxcqmVjO5/w+YnzQCiaqxwFfGwr17aobD77VInpDgFbrI8GIIBBbZzT8i
	 dd4ZLbKD17lWwJJ2hyl8qp1sk3tGDXurXBHMXtBcN9cqCTwD9F5VUaOFn2cvwUGo6b1vV
	 zuiyezT50bH7xftUG/csyt2AMLyClKa7nxyIIFEIG6SJtlYlXDpC6FJTbw8aV6qvOtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749281;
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
	bh=MyzFiW0n1VMlaiaLwzsFqNJ7AXn7kjqi4FY9id+7IzU=;
	b=U3IY/cwAgILdgW6e879djlYBR9C+RvXFrXTnqqg5bccuPhAycrRyF/S3VHdOHTJhMFXL
	 7HprG4sUjdHCUWIrpPUbnF0mrPoR/96HenuuEHKzuPHa3thLyEsmOZDJuZ9VKTIE16iI2
	 E40PnBMx658arR1fDjDlAwqSsNJzVl8hVxNS8lAe8nxV8Z86L6JbUre1tHzXFRZcp0Zdv
	 DoV3MOsSFXxG9RPFPGq7T5jPDPwPw07jB6v79jMjBWfIwlHeKdOgy/gM3DqPRs1IpBvfI
	 eAYNugqwIYgk688aZBiTwFtDz2mriltDKXtUGSAhw1kn/J4P1y3SHg7rThkcdh3vttQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HVDGO0rC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E13D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E13D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HVDGO0rC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eg+fzVs8JdsAcZFDKSIpM/6xF/lerqifAyObhfxTy449BdBQ6rBwbvP6VI84h72rlbortX21I8upzRMoeGx+dD1NFbRz/jBXTBUeDWoV9tMQQPCE0gR2DdRiAx9cqfABfzrL/GVHV+VmpzoNuI0ZePJHcJU6tuEx7eleVzPwsy+d/sGIfX/47a/PcCZ9zn1eQH4AhNjrUnLI1YEhRVrHVhn3DyD6PX2qLGtBoe0r+9Ia7F0q4uz1H8+77jMOCWeDXkshyKg0YFdqTl0xpUAAy+QtMwLNoDwNq40M+QrR3PS9ajsoIrKJAuita5bFUycg09o4/JXiZXE/oIY+J7WKAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MyzFiW0n1VMlaiaLwzsFqNJ7AXn7kjqi4FY9id+7IzU=;
 b=bcgIvtMnPFEXWm5yYryjtULN9p4oYli8uF1oHaBWpo6kgIxFi9s8OioQ9FiEZZ8LDggMac2WIV4Ooghy+QUSwWNEViejRTRJFMUAtDEJhBvjGLkWtsj9jqtNaOrSq3whrukxrj1j3olTMz3kqxfdyq7D4nVUH5PQFQSel3KMf/wGUGCInvuGZTkfoc/2xWhc2dM06ZR1AIvaZNWNGarHoDvTsHo3NVhBMrwBPK1AmhXImNHmqagb2oJjGNpMaeb/fVRE1AYowAqnzI2lWi9GUclr+TEHTH4WyYbuBfsL1IUVfBzrrPv4n3K9MVyb9811pZ25n6WXcj4oYbLt8aTiYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MyzFiW0n1VMlaiaLwzsFqNJ7AXn7kjqi4FY9id+7IzU=;
 b=HVDGO0rC38o7cRfUREFcnQOnvPyazuIFEaEaPyZ9eJCVxBhnNxzro81wqZfZ30cJ3VMbAGVTC16U8XfUz9LyrDwM3/bTUWKcms/Um9U96bJ7+yZZWLBbYE9f5QyNRPEQANw7fhoCjWRxEJEDwdpW6bho6bwhFRWFKQh/MTtcDZBGXNChERliI7vqi+1puUDtM2FqZ9MbJdBObXY+P/lxEmyhE6tGTq2lFHaYGFxm9m3jzABjViBl2tZzEwIAL40TuNG3Xwhi5uZMINVf+884jqHTkf5KtLzPnh+kpISMZ2kluzxbeCytrpIkHjHeEIGwFS/DC2Woq7zsU+0PE7ThGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB6845.namprd12.prod.outlook.com (2603:10b6:806:25c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:01:13 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:01:12 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Date: Tue, 08 Dec 2026 12:01:09 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <001A52F3-7B7D-416B-8AA6-125B554331B9@nvidia.com>
In-Reply-To: <axgwtyQINYREl4M1@shutemov.name>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
 <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
 <axgwtyQINYREl4M1@shutemov.name>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: CH0PR03CA0352.namprd03.prod.outlook.com
 (2603:10b6:610:11a::21) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB6845:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fe66058-a51e-410c-ecaa-08df554cdcf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	sQ8e+tY6bN4k6jVvF7EA47ZGZi+Iz6the5oMxkugqc34RZgQzl2+K8QHzsODNOI+Q2pcOC5RHYpFM1hgXQL/G0h5U3qkyLgS+37ANcLn+bPVmP0CCue0QLuhAu556y2s86SWiA/lJEJdwKuXhEJ+aAH+n11Nm7m+321/dtecrIOkGxYWwaxglQQUUad0HGtI30AD2rKmag+j0vy10UGJIVZaRm61AOa6JRtTAnohiP4U30zCC2SS9y+tDzrF2L1q+WNK6Z/mIDFodFZTlL/glGfQ57UP3vLPO1VUQnQtxl3SRmN4qx4Hpy1hu+bxsnl3iNqbEWOpxx4cbfkI00e1q3PrXlKqNfXSLKMuhNLP9ijx6EiJKqbgBchL/GRN3VFEVM+SfE9Jdy0iSErsDAeSI9wK73zVFyL/j68yfldTSXPI/y0re3DA3fizIUbDRKBNCOzNTRFy6TxeWxZ5iqpVH+DVHISB+v/aiocNJ2Ba9kk8/HxQegENsN8Ccp2CZMpaRG9SEEbCb1WUqfF2KAHLPH011cwzIxn/dhX4JJ/G3nBV4Q1UkfA/AqUoDIXynjIImGGv2rdTKBvMFSbcG1zGDf0Yfr+PCKvt7MG4CpPwFxD48PyaCwAASuEjDet0s3m1HQ/s9kCM8RcY4uZo7mgV8LBn1u71iQs99ueAQZVlKzg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eXuizehFrY4mUJ0MijkKCNG1l5Vzvf//cTuN9EAN9uq87rK7zebYd7PJJ3ew?=
 =?us-ascii?Q?achPsuX3Rr4ttjVRIVWwKOP+bT0t6g8KaRBKOU70p3qOSxU4ZvXtVPnth8AI?=
 =?us-ascii?Q?6qPKVkFLXzGYtplnn0Y+d2EhLRc1uWq8mqo0mBpDh1oSWrEoAb9w/tF4UA7E?=
 =?us-ascii?Q?iJmGyetQxex755bvc+0rym0yEeHAm+ZeufPcI5Hebvg1dcFn5V6fHBFdEIwP?=
 =?us-ascii?Q?xyMGO4sNqzXw0f5Rcb1EnFjPxYGHQc/hjotkVr3TTetN6HtAo6w1pJ5PXySM?=
 =?us-ascii?Q?EKGEOdsrBGwQZ2OTAi4YIpM6IdChRlGoHZGgflZcj2IeTOWmPw3eZlGp2MWw?=
 =?us-ascii?Q?eCgah8CR6W9p1XpgbFEPnYzHpQ1mhGJkjpW2WrsWmCdAbjcHcP6e8KTSYcNT?=
 =?us-ascii?Q?tt6x9Nd57FfGC1YgxZ7xCMjGzaPQXaub3qnYhnCGTRbGnzH6YbiBubsdyzyc?=
 =?us-ascii?Q?bmrHTA0dc0T3Hc3PW2WMKRdGssuDmA30BfshWVinWRoFdJ/RrVtK4yoQwIvC?=
 =?us-ascii?Q?ne3SmqKZnkn9SvcBu5+Lwjm9M5p0g7OArdqbTX7i6cphf639y6oJ8hSLtSYO?=
 =?us-ascii?Q?O1ecuU9LCFzo+f9zcxSx3AhN5nLoY5H3xmX+NFbVqvB35R39KD8HL0NpRVSX?=
 =?us-ascii?Q?P1jg5fFqyUhfNEqBeCGmY2bFmOXah9rs3nLIm6Qmqnux+rlIHL8BgHHxe11v?=
 =?us-ascii?Q?0g6gmS2vsjREJXvy/HBo2Vkj3qBrRZYwIXAcOrxaP4tS68KuJ7CQY3z5uxej?=
 =?us-ascii?Q?ZpE6zXe7W4XIiOCjoPCZUdmepgNJdBUpe4xGfkcQAsH52NeIX5MQjRJIpbJ9?=
 =?us-ascii?Q?vHVwxxdRSPvOkQTuBFarq7yWup7DFtNZ9xnrllml/7fy0Qig0v3IOTmEdJ1U?=
 =?us-ascii?Q?bQTw+0bchB2FB4hMKY9G5iIW+9fONplN/TqM4sii89R0sogK69LEuYVQQ9n4?=
 =?us-ascii?Q?BsDjt7pBic/4k1zO1cGXjfcYH2gblyKgKn9gTIpQF2H5fURdX1yG6S4hF4uO?=
 =?us-ascii?Q?fFLH8GKXEHbawXIbrNNvswf1OZmqtkIYST/dNlKl3/X9XiWI9c7p5B0WOCDg?=
 =?us-ascii?Q?E5LX6qx76Dx2s3pNe60LcB68dg6pFurRM+smAzHBIJRq0l9L/zYOSFeZ0eRP?=
 =?us-ascii?Q?dIgaXx6UhYYlHbgLVkXDEMJiU6XL044jAAWlwV8hb+SYhqgfN8CHjA8oVWm7?=
 =?us-ascii?Q?R4ViYetfXp9qTtYUXPXZf7kCRMLbriVuPMuNakSOJyHoRvZ3Xo9+Kf6Gqny7?=
 =?us-ascii?Q?NCHXkR3KZik5ByNKMz7jxORQNRP1EwboVSEFV5SUQFIltCOBeKBHzm6uJUQ8?=
 =?us-ascii?Q?fBoUzttmVGo96MXCOVv17AnSBaD+FK6g7/FwmQ9liJIrwnQSTt8vzMnpd/WD?=
 =?us-ascii?Q?wPWKiZSa1PZgu65TnCdFoS8IluHOgf4qI2TpoyVjWvDx0FOexIChbfyVFIbe?=
 =?us-ascii?Q?H5/I/6w6Mk/HaLNJm95n6MwKDYv/0zw8G/7MQB+v7xNSIjxlnqlPux1qhArz?=
 =?us-ascii?Q?oBJZI8iklWPvOax+wbXj+uBjDLUgsQo/A1TrygIkTcmzDymSQqse5dupMFb/?=
 =?us-ascii?Q?0ZKHok+X6ZXhJm2XGnew8kvVF4XUoDqHevCarUbN1POXd9++EUmrRc3BwzkC?=
 =?us-ascii?Q?JjwROaFSzb8htQcN8L22Ica9ZqyFjVz5dbZJdC1EG8g3mjlwXnsfEpuxftJI?=
 =?us-ascii?Q?Xhh673qHypZPNRGcu7m+yj/RKxKOe7/hVxqGtTCzc0R6jR0twnGfB8ZJfe56?=
 =?us-ascii?Q?OLBQGONIFQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fe66058-a51e-410c-ecaa-08df554cdcf8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:01:12.5676
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 08MjywO35uWDJeNiYjgHOxoPITTyyP3VJCxzr+RfHZULH8zx8JeGPSjYDU5kDvGz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6845

On 8 Dec 2026, at 11:35, Kiryl Shutsemau (Meta) wrote:

> On Mon, Dec 07, 2026 at 04:49:41PM -0500, Zi Yan wrote:
>>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>>> index 0d637b993df0..0bc2c81fe8f8 100644
>>> --- a/mm/page_alloc.c
>>> +++ b/mm/page_alloc.c
>>> @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc,=
 struct page *page,
>>>  	if (migratetype =3D=3D MIGRATE_HIGHATOMIC)
>>>  		return false;
>>>
>>> +	/*
>>> +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
>>> +	 * pageblock_order only its own migratetype, or a whole block to
>>> +	 * claim. Do not hand out what they would refuse.
>>> +	 */
>>> +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
>>> +	    order < pageblock_order && migratetype !=3D capc->migratetype)
>>> +		return false;
>>
>> (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
>> in multiple places across page_alloc.c and compaction.c. Does it make
>> sense to add a helper? No strong opinion about it.
>
> I tried, but I struggle to find a sensible name for it.
>
> own_migratetype_only() is the best I have so far. Other options I
> considered: fallback_too_small() and whole_block_only().
>
> Any better ideas?

no_partial_pageblock_steal() and the kernel-doc can be revised
to:

/*
 * Under ALLOC_NOFRAGMENT, a request may not take part of another
 * migratetype's pageblock: that would mix types in the block.  It may
 * take another migratetype's free page only by claiming a whole free
 * block, i.e. at pageblock_order or above.
 */




>
> Something like this:
>
> diff --git a/mm/compaction.c b/mm/compaction.c
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -2378,8 +2378,7 @@ static enum compact_result __compact_finished(str=
uct compact_control *cc)
>  			return COMPACT_SUCCESS;
>  #endif
>  		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
> -		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -		    order < pageblock_order)
> +		if (own_migratetype_only(cc->alloc_flags, order))
>  			continue;
>
>  		/*
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, st=
ruct page *page,
>  	 * pageblock_order only its own migratetype, or a whole block to
>  	 * claim. Do not hand out what they would refuse.
>  	 */
> -	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -	    order < pageblock_order && migratetype !=3D capc->migratetype)
> +	if (migratetype !=3D capc->migratetype &&
> +	    own_migratetype_only(capc->alloc_flags, order))
>  		return false;
>
>  	/*
> @@ -2413,7 +2413,7 @@ __rmqueue_claim(struct zone *zone, int order, int=
 start_migratetype,
>  	 * i.e. orders < pageblock_order. If there are no local zones free,
>  	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
>  	 */
> -	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
> +	if (own_migratetype_only(alloc_flags, order))
>  		min_order =3D pageblock_order;
>
>  	/*
> @@ -3692,8 +3692,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsig=
ned int order,
>  			continue;
>
>  		for (mt =3D 0; mt < MIGRATE_PCPTYPES; mt++) {
> -			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
> -			    mt !=3D migratetype && o < pageblock_order)
> +			if (mt !=3D migratetype &&
> +			    own_migratetype_only(alloc_flags, o))
>  				continue;
>  			if (!free_area_empty(area, mt))
>  				return true;
> @@ -3724,8 +3724,7 @@ bool __zone_watermark_ok(struct zone *z, unsigned=
 int order, unsigned long mark,
>  			 long free_pages)
>  {
>  	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt()=
 */
> -	VM_WARN_ON_ONCE(order && order < pageblock_order &&
> -			(alloc_flags & ALLOC_NOFRAGMENT));
> +	VM_WARN_ON_ONCE(order && own_migratetype_only(alloc_flags, order));
>  	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
>  				      alloc_flags & ~ALLOC_NOFRAGMENT,
>  				      free_pages, MIGRATE_MOVABLE);
> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
> --- a/mm/page_alloc.h
> +++ b/mm/page_alloc.h
> @@ -64,6 +64,17 @@
>  /* Flags that mean GFP_ATOMIC */
>  #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
>
> +/*
> + * Under ALLOC_NOFRAGMENT, a free page below pageblock_order may serve=
 only a
> + * request of its own migratetype.  Taking it for another would mix ty=
pes in
> + * its block; another migratetype's page can be taken only as a whole =
block.
> + */
> +static inline bool own_migratetype_only(unsigned int alloc_flags,
> +					unsigned int order)
> +{
> +	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
> +}
> +
>  /*
>   * Structure for holding the mostly immutable allocation parameters pa=
ssed
>   * between functions involved in allocations, including the alloc_page=
s*
> -- =

>   Kiryl Shutsemau / Kirill A. Shutemov

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
