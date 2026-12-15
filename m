Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368787;
	b=zjBFSFG/3kyG24kWX0AhlJN58ZNnGDNTN1+jKikBNh3H5SayK1vCErSxrhE6F02rqKK3
	 7TFGLw76X/THQtdlEaa/+o+AyLEumDHknj0NWQV4rmDTzTIdBDKpOLpYRWZXP2b7vVYaC
	 CEuJKKGC0xIQSlMW1csZqFUGdoZAHgY2b5FMOhANUjJkwqysTQW4tKvg/L4LeDSIpAYBX
	 mm7zA67wx0bUHprG+ZhbUG4paby8gOdSTsQqP3JG0VwAXizFLO4BYpnABhgY2wsL9lMo7
	 oVdyWUjMCjJT7K+vwemQxC+NI2RY8CRPSI6Ni2RQbKo+euz2v4dmMUZtdsxSDHOvFEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368787;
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
	bh=VmG4DAhab2wZRYu/TDHSRh1g6QOfjBTJ62Ys6MsJg0k=;
	b=KwfEqSQCgw8kCzXQ55HnjMOdSluqyvQeeoGhfmNkFTHVQfV5FgnCAgmBBd4YcWW3fnBd
	 1rF5vBgWMrT42ttTMmDeA5gSUesFu4oRNZFY4OeBGR/NKG/xf1G1PSGWDkyioiD9E0DX1
	 6f76ose24hfM6HIIuIkrgrOTrHW6mbuDdNDbNeB6ne6K1/JUCRPiO4krr/TAv2ke2heKE
	 Nbuhsu/8E+P9CcJaDb3DprtrOIipBLJ+IW9+OdJ4I6D8ipT7K7F5FENSDga+Wu2eMSzxO
	 Yc8IGw5eEJXSLkOv4VbIKmlFhUxyBgfTltTOSjBX1PZfywqhQXHHMLC3qhXgN/DoZgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b8hbVW87;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.29
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012029.outbound.protection.outlook.com [40.107.200.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E448606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E448606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b8hbVW87
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j4VLgRECPzLQXxWD7lncDtyiXzjbpyGM7VqnAaWgcro2bje9joR5oaOpmuteAn7O3XgK3jziw2X7deJb4D99Jy4l1l6OaA695bCSxT4Uqqx2rd//sojpkUDEMId3lCOQCmpGKiGR2Xj2+QJUtMJrEIbst5KwGDOFjN3qUp7Fw3YVdrvvQ4Vhb0M8S7H9auEhssUMBJMIIojOGgE5wLNetRa6lvaXrM6molLrdtCJ2XYO+RIQICBk0X5RMKpxXYWR8/aDSzMb4X0elz8BbhKi2C88xqTMDUkFEy9cSR+szfe6EXc0UcaXvNluDiUgEWG040/7kuJB1tNfOLjNaaCtpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VmG4DAhab2wZRYu/TDHSRh1g6QOfjBTJ62Ys6MsJg0k=;
 b=scqzfpFIyB1S/ZkykbhqjRtJKHya1esR8ex1QUdmgEP4Ok70Ydwr8gBrJy46SKsg58+rkZRVn//343klILVH7bTV9JuoQREvNYbXdZ0RYXQe5bQSTjzKfAU98CS8MAQGxsVpsRvmBOe9IT/ifNFlow+9Dg4ddLULCjNWCzZrP/A9KSUf8cWS5kWpVvhLMovRW2N7TgDF47FGOyNZTTAZA5ftvAwpmXdsnkb//8oM28nsNwb6wflsdky+TfevEJMPqAAU9A05GdLrdBQrf5FMJsqLHizk1m6Hpa5bweSgnwhySnkKTJA+wy7D/l70yzCSxqJsWRH/EahaFHk+g6pAMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VmG4DAhab2wZRYu/TDHSRh1g6QOfjBTJ62Ys6MsJg0k=;
 b=b8hbVW87wlzUZDGAMRKaNpJiZbHJID92c/jT7yqi8pSG5azZiiqSTXCTAuJOZE/PY0Wma2SVLh411s3BAXD8hkYvruJcCMME83KduJ9IhraAcG0UPDFf1M/dYLaMruTcetyhmigpgvBs78kDj/YXMX8jHCH1cfRkU2ljy81n0xwzeDS97mjzMD30C4ishiZq+8+YZU39mqSA597IS3HZ/zo/fxQ/m+rcodN24db4v/d1yIUORoF24D5PGs6kP/wF1X0Bi0zuP7pvn+FVZ2+w28LL/yOxo1HIpT9Lo5mdq8iIbq+pTagAn5/qob5g5WSB0x/vQKDU1pgq5xxbg6u+pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH3PR12MB9729.namprd12.prod.outlook.com (2603:10b6:610:253::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:06:22 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 21:06:22 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Date: Tue, 15 Dec 2026 16:06:19 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
In-Reply-To: <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9P221CA0008.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:10a::30) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH3PR12MB9729:EE_
X-MS-Office365-Filtering-Correlation-Id: 7339d45a-f292-4e06-bbfd-08df5aef4566
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|56012099006|11063799006|22082099003|18002099003|260925021911599003|261021123027099003|260925022911599003|260925021311599003|261026121527099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	THUwO7rlLNTD5iA8D16Q4dmARO8b6fUHrG77OaJo5PN9Vr6SZwXzVnLXw37At3k6GUEqiLeaaEgrVPlKSQGYG7nJ/5ygZ3u/XiSPIiJNQMxqVYebgZAPR8Z5HDEKMj8R16t1scTKaMFuYXa0MmFQf2Z4m1pMmiEsnVHLYQ9561X4Mssj+Iue43BqEKzOxHuVDpiVaqraFYasRBAaHXJv/HDqFCDDhkbxrTaWReR5TOv+YUOMUIGGoaaoxmEWLN8CGWIHNBcW2RJiaTEo7tsKEDNn2zRzlVA6lPGiN+DlhsaOgEUKFVUrTBryTNEX0979n8PnW3YtvRrxBiakXhsOhRuYTTK49nw3o98FHqccCn3hA/y4ehptx74uPtFvUkiMiqAXnfkzlRwytT5vaPKi6zgwcMZbiXjns8ZmaTw//V2kT1QUuVflqrhmQEchwY6qefATSKRiE0aNCZ8Bu+P36OmbxjVhTzodPdKmWf8JbvI432VJHb2cFSOYCXpyG/9wqcVNFs9nf5rnRpj8MGj2jH/gTT96u6zQIfr/mRZMNGBaqdPigVa6+LyjeLxh0vFRSTuckRdbG3EotB7mFsiHM88QRzkeUq+rY4frNq8d7RWrbsD4qhLDE/AVw+qiz4sZJlc7iC5WGAdO2NyzZKt822Yv4Y60Zz5dROE32yObORM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(260925021911599003)(261021123027099003)(260925022911599003)(260925021311599003)(261026121527099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9attNbYD92xk+HXbulwqjNjdXXb4CO78XpaJnoIfA/Uar4b+O5Hj5q1nXqTp?=
 =?us-ascii?Q?4NnVDfN8BR5vZZsx2Ib1Jg4VSSAdwXH79Nv0G0MqcC2gWxDBqczQcT8FK76V?=
 =?us-ascii?Q?nDbOGpvh9IG3CyRJH13Pupf/EDOnrPee47QNq1JVzRNufDowTIR+SYBtEXZb?=
 =?us-ascii?Q?RFm5e3DeMdnK5ROzkye+yNEnseqVF4B5wMJsMA7malA7vYEOKq943sRbAHqg?=
 =?us-ascii?Q?D6Uj725ZQtVCzTWfFYUiIUIQcM3n50eHmkfA5Fw8B5m3UBWHuCKhHkuxmXvs?=
 =?us-ascii?Q?R7KmBV99BU9VXdLYUivpmNmduGnrVIapvr9CY3YyLrE/1dNpxQCZurqZ5uvi?=
 =?us-ascii?Q?rhgI0FiRxg2gb4kFY8l+cwt4yzCfB0Yx5euqkdzR8EhkoEQx1Z6f/QCPvLrF?=
 =?us-ascii?Q?OTS6zK2JM8ykINXJraSHtuafHXqB8rirZx8n2D5kiVyVxnEbRqN7fF1f+9a4?=
 =?us-ascii?Q?4qUkAQLo70ADzMjbgk1t5+4HvndfdaXUWRA795gCZnwA1N8L3tMQ08t1yRHl?=
 =?us-ascii?Q?5Sb983JP7XY9vlQ6kj7Tzz1OvClkFYH5mJ33S3clv3XIGHU4Kf5VAvDyavge?=
 =?us-ascii?Q?lNp1HIGdzLwiJfz9a7dOGCvoGoCersLRigHXPECDvSAW6SOqQj4YKWUD8P2D?=
 =?us-ascii?Q?9RPzIco6rOqgPP11cd6Ucbr8BQX1ktJC62Aw2nSn5L5zyzll05TSWx0tP6zP?=
 =?us-ascii?Q?ybPh1Fyz5qglxICMDevGkWU4mcobKV9PZOMj8XgQ0QJFUzBZo0bkSq4pwLoF?=
 =?us-ascii?Q?fADFhvfPI5wfpuGqHW5HhxWZTnnT/m/myUidgPD9h5i6A1ZwPfb/y32M0vXe?=
 =?us-ascii?Q?17rDr0QSynrQKzX/yPoMDA6gkLBClgctuME1yru5JMNrYq8PcHl045EOAczZ?=
 =?us-ascii?Q?6ruBzrP/JMJqsK9KJbJBSkGJQTD02lXOn88fBE+jwqHPckrwUFnsru1mxeuW?=
 =?us-ascii?Q?3UERo3ec5+L/x6i55gDL5I7+zpwtyliCTbiUG1YSD4TN6k7ZB0V8W68dqeJe?=
 =?us-ascii?Q?XjobuBs9NHK+0j91bkzbFDDiF8hWcTZ+DVtF7nKEJoYwsjwdsOnqyJPZAO4r?=
 =?us-ascii?Q?jokm2Ik4jKPNUNCCG84+fjJY7AgmTZkWFotoK3iU/d6IkNDEnIQiI7u42w5d?=
 =?us-ascii?Q?mm8CGEzn5cTzrNHVJckZAu10LRz70zUEiDH9aLeA5cZQTzoEQkDoDuH7kPXK?=
 =?us-ascii?Q?tZj2nrSBM7JQhAXcdJgltvJQWTnV2BFoCOdrFuffqNRmaa/6urEPrulOsPV+?=
 =?us-ascii?Q?xtKBP81yTPR/sWgovwVn9kwUBaCCSswAR3II9OmMfRYPQJh+ORXK1vWDyQGU?=
 =?us-ascii?Q?5iUmggj3rtTO5H5EhdZvfHI667MzSsLDejwl/goYvNalwE/pjVaNievY8Zql?=
 =?us-ascii?Q?ykZlQ7IkWD2KjWvvQZHAg/iF4684QHGj+bnM/5/HleaqHTv3L+NgtjKZVfdn?=
 =?us-ascii?Q?Mzq0RlCNpHdH30cqLEt7c+QN91xHayx0RGLYzfmw8kPQLx5e+F50czSZORQs?=
 =?us-ascii?Q?wnSxRfpPwyNeWK36uMAp5xXPtRX8/h9YMnXy7U0+2PXsmz9XBn5WGhk12y1q?=
 =?us-ascii?Q?g7bdn9Hyg/CuQRzFbpcWTSb7Fx2NO2bUVy8Qu9iN43NqEbV2xkIA6CoICzbh?=
 =?us-ascii?Q?i/7NmHeXhxmNAMcw0JCSjIqe8ergmbrpXu3//XXtr19h9BZ/IenCFGPMS1+t?=
 =?us-ascii?Q?rgoMc3USRSL3JapYBEMYnVbpU6M+mAI+XfYjxN6gFHdNS0fn?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7339d45a-f292-4e06-bbfd-08df5aef4566
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:06:22.4464
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sQ88lZILC7JPWS1Lyv9DRbMbGpJJybWP3wXDo6mlQ7FMoRc/+of23jnvxKeGnTa5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9729

On 15 Dec 2026, at 15:34, David Hildenbrand (Arm) wrote:

> On 12/15/26 21:16, Linus Torvalds wrote:
>> On Tue, 15 Dec 2026 at 11:02, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>>
>>> Okay, that's would be a 7.4 fix .... we're quite late and the fix need a proper
>>> thought.
>>
>> Well, if the oops is reproducible, and there's a simple patch with a
>> fix, the answer seems obvious: apply the fix.
>
> Not that one, too shaky.
>
> We have two other alternatives in the meantime.
>
> I tend to prefer my simpler fix (don't split something that is getting freed
> already, doesn't make any sense to split in that case):
>
> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
>
> Seems to restore the 7.3 behavior,


Right. The only caveat is that migration code can still leave a weird
folio with refcount == 1 not on LRU without PG_active/PG_unevictable
for speculative getters.

For example, such a folio can be kept on ksm stable tree until
something gets rid of it, like all processes unmaps it. The code
interleaving can be:

   migrate_pages_batch()                 ksmd: cmp_and_merge_page()
    ---------------------                 --------------------------
    folio_ref_count(kfolio) == 1
                                          stable_tree_search()
                                            ksm_get_folio(KSM_GET_FOLIO_TRYLOCK)
                                              kfolio->mapping == expected_mapping
                                              folio_try_get(kfolio)  // 1 -> 2
                                              folio_trylock(kfolio)  // succeeds
                                            folio_unlock(kfolio)
                                            return kfolio
    folio_clear_active(kfolio)
    folio_clear_unevictable(kfolio)
    list_del(&kfolio->lru)
    migrate_folio_done(kfolio, reason)
      NR_ISOLATED_ANON -= 1
      folio_put(kfolio) // 2 -> 1 (off-LRU)
                                          try_to_merge_with_ksm_page()
                                            try_to_merge_one_page()
                                              replace_page()
                                                folio_get(kfolio)    // 1 -> 2
                                                folio_add_anon_rmap_pte(kfolio)
                                                set_pte_at(..., newpte)
                                          folio_put(kfolio)          // 2 -> 1

>
> As an alternative, the reworked original fix by Zi:
>
> https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com
>

This should prevent it.

Best Regards,
Yan, Zi
