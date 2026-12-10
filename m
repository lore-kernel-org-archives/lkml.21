Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919085;
	b=U/TuRBCeCHBDBpfYU78Bl8rxv7gd5+T+4E62qX+KQV9lw6vVzofsd9a+++mQQT8U5fQ8
	 P6lrEQh9i+zJdd8QoRtdIKRcwbLJ/9N8Nvg8ht8PVlp92qRZe5lxL1AmmP+IFEFIljZYP
	 Azoym6VA+vGaZSDdJmFIxl4n9GSd/AvDouIB9SUNHD1i7Ob649RmCIphWJrRmS+1YRmU+
	 1WcYfhmzWSdJnpRoqJOudGCnXHKdK0Spn/G0Qd0IQ3cCaIefD6draQaqCfddrYscXB/pE
	 792JOjb9WFgY14QFR83127p0oBlMaYgCrEXrSnrO6d0acJPuHOErKPgY9/gCB0qFoww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919085;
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
	bh=7XDRKb737VC4RSEnS9djktx0nskxhk85EXX5MvUZwOY=;
	b=1q5gdfykwcG752f8DsbxP1ci9xR6HjhwdFkIuYCbgT2f3mry0vMYyYonbEr0ne+qVO1K
	 nYeZ/j//mpCDI7K6/ET/oQUXy931T78o5DktbmAmnoitzpvDALIA3dhbCCDSksp0IfoTH
	 xphMIbBjnYUBThv/mdiINONuDB6lf4Urd9aB9k3PnLknFWNo68uW9trg96SLJbNEfXTXP
	 QQ9pvgSvn5JLmbeDrWNqGzUBFcOCjyHGBqJanfxlO1xg071gilRizDlB3CaMf8AJSkgjY
	 jpuKJ7B4CxX71J5RluonO5biaot0M0HvrQfrjuBMbAF9IOXjK2acVkXpKffbIYTluDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Js2O3IAb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.62
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011062.outbound.protection.outlook.com [40.107.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276F3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Js2O3IAb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UJbj/LajwY0LBQk5Cd7aQ4kOQNks+QD386WoEklxlXW2ZqBSqTqhxNCrPhktanu1AIw7xSz2ioOIheMV4Ow+k2jV7+cFAEGRb0Isk0HPRu/lpFM28Hir4/P8lnfGCZU9OmTNtPQBMyCvKdxvm2koR2ffF7VxcgJVyihPPVarZRh3RDXzyv7SFjH3c/euigDXcLsXPogJDQjwIWW1ENNIPkaOwmNbtKsasEY/IWsCTrp5X0gv+SUA8ZrU0B8HKYioH2hxReEKcfcq/HHdmc0Dx8J+LSB4OVyVQMkaXORVcKyIQf+G5pgGU57+i/r63HiqP5TR0ba5JPY6nuH0OrMhWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7XDRKb737VC4RSEnS9djktx0nskxhk85EXX5MvUZwOY=;
 b=ZDNAnqWgzTo7gtgK+Ve1Otf2gicKjS8Igq4bsxnaYaeV9QheUnMcaCEFUzVpuAsz3vKKVDw0WeX3ZtibAWlCslFIS6ZqR75d6jQP0WuvE42BOP6Vfa4RWt/SxU1oJ+oqDi/FKWhEwg2r40x4SFUr6eOGWkI44dAgWpPxq5jJPfoLYhbsWOJmg0zincDdnRiDbvfbthv2bJDRlMJMHT2kxdBxPJ41k6AghQpXi1hj31sLAOX1DpGAoiRevMc5s72wou91toyF7hPKxR2L4ccKzPmeo6AA48g5bHXJwTSkqS41+WYJwKRhqOcRivl1p8XNM+rB8b2lauZGjer9eyVaCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7XDRKb737VC4RSEnS9djktx0nskxhk85EXX5MvUZwOY=;
 b=Js2O3IAbWeEMe1urBVSpDuVOovbtU3mTwxEvfDsvxxbGAxxB7XT6PdWrYbkNgzKecEgjLKy2PcbYe4EcZuMHWL08DX79nO84qsAbrHFnhkhykYs5WG2UlyJZFhyixnb6SCHKqwX01UwetszpYs4AICQ5l2Femku27ALdlj/4gmFkn35N5fntrb7fOb2Qw3RNoO8aEL0khuR8DRVzWmRfaewU5lNQlYnDd6QMov7kXvYpzfjNsENDVsTjNUN9Ea26gz932wvp2eAIYpo1ZdpcHskqim0XWpAgw8XWfQSesYWNYRFLWZnWdrahTRst01cbdP5aZy2qB2DrKZkY1F9Urg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ0PR12MB7475.namprd12.prod.outlook.com (2603:10b6:a03:48d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:11:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 16:11:20 +0000
From: Zi Yan <ziy@nvidia.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>,
 Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Date: Thu, 10 Dec 2026 11:11:16 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN0PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:408:e6::32) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ0PR12MB7475:EE_
X-MS-Office365-Filtering-Correlation-Id: c7cc7f9c-7554-4222-8bdf-08df56d83a2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	4+D0aOLqscfzRlFmW2bF1WFfHqk+003mwY5p/8DbYT7Q4qdKbEof4c4V//YkYlwQUmc8sKiuyEhrfmdY/zgJN67hqtCir8dc/IamxLrozDfAx3tTwS8mQh5Nq4dQa6GyERtTl4wvtFqB7btSDNanVp89kitm2o0SjjZgdmhj2X7Nm8FLDzY0uXl7N5P1ZXy1tfcR9N6MN/zR9qsz4BPxhmg54ocoEtpyI/EeP649xskgyVfwitJnutx29nk0+j73Y71bevlJjv2NYiuF4HZU/Hz92cuZYd4jdA6jchmvu0FK4b50oluC470hrh7gJhIktk7VYnorK5gAjIG8L81PSLEogx4Xxrt2a0eJ65Uda8o4VpSLaY6OtzbBOvprMh115+muSgu4P2y5YnPPMcAM2S/DTT1Hu+JP79Aj5USHLuBGSivAAKpGUwV9bx2fnjm+14/16WWnCLW5+77V36m6LWRwDq6JiEw3IWwh1eSBirbdxuA1tY4qKVsZVUELthu9DXJTnTWgF2euIZBfG/pvfUIFJBk9jJiHCXP/ezwAV5l4iQ9tX/xAdEehjs+giC0OBfKcYKrmGFDT9QqlHryT9p1j/kfTCSoSgzwFPw9VsXjiZUSLQQMuqzy0sxSDzz12HGcZQ+KcjgBSQAcXg8Kdx9CjNhV2v8f3mtwwamPxuoM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zuNKKuwQwukeJVfEQ9cSZSnuPBGhZFxGEpjUeYF1LyOFUH9zpfFwVUQ9hH30?=
 =?us-ascii?Q?bh3EI6AgcYmrTQVsKgHU/oWTVRU3L/FQQJ3QiluRszm8BDUKiiZZCEym7u0N?=
 =?us-ascii?Q?40jWdqf3IznqSErPEOvGMLWwxduk/ZMmT5OIHyIyZVG5kPb8fI/ZleN1u+wS?=
 =?us-ascii?Q?fgwHmG/HYWOJZz3AX1Mxzk5lPND8bSMRcNJ8FbTWEt8h69sYTwokoPfUu9Eo?=
 =?us-ascii?Q?ECy0Dw41FFrz6EJiTquUOYK20FrqPCE2RjY9Mx85YdJLeIEoJtW/mrq1U7n1?=
 =?us-ascii?Q?zQwkRzjCPmrjkQ3fBRaA6PbTjbocT1+YFaleOUVoBaqPdP1t9rlEzApzOxhT?=
 =?us-ascii?Q?kRYLsnYCe+Qj0NnSn7iyEVKOKiRCa9h6Lc7Jr7k3sYSEFpV0OMgW9qkwm5hb?=
 =?us-ascii?Q?+yv3NNznnZ4RPLsR+j1kJEOWmmfcsGfKNX+Mt97ND2FdOAkIDVjDaE1tzYKU?=
 =?us-ascii?Q?ZodueZEVjvprmB0V+dCsSRDuHZGD1uM4BCjaWidkke8m7fweyr4mqu9XzVYT?=
 =?us-ascii?Q?M33yRyav5aMN4fn5gf0k/ZxD/zXhXdi+rKiHjY/yu94XqG38AzmfiqJHJolc?=
 =?us-ascii?Q?VcbfLmxi/V3Js5EG9xabeyxw5qMTNtlNGDYIwstg+gj7GpE3/BKaiL2BR0Ba?=
 =?us-ascii?Q?E5WrFqeQPnULnhigVNW5s5EDN1K512uqcmr1YzmKRGhbkWo1TTc9C9SiLBcq?=
 =?us-ascii?Q?kROdguIELN2k4c39jyhs7P9UFoIZkRZdOioRAKHc+htCSfztKqYqkA0ziad/?=
 =?us-ascii?Q?oDmLX/GzoNY+vUC1vG5MMqLfpLn+1C86YHwuieU6KScf71enbHUOLsG3iR1b?=
 =?us-ascii?Q?dPamvRKU11rNOHETAbs0wPS7yqgmVkSjYgisKolM3IGw0bXQ14il5mPx9zZJ?=
 =?us-ascii?Q?XM5vaKCx0eLsMoeqZd2lzbrunB6B21yVz5/5xQe+B++x3pzlA9nufk/6Kn/R?=
 =?us-ascii?Q?hcajbFgZlMtbgVvc25uyb2JHW+Ao8qC5O0tXMHV3p3Mt59aIvOjEiiYbSk0O?=
 =?us-ascii?Q?RLaETGNTJ5EmK6TjeUtK/lopemn/eBymTYX//tJfIY0yoOFkC/cx61+AinKd?=
 =?us-ascii?Q?fPr45hNFBjiGXgILa8kB9hi3oeq33kJJOuNHjqOFtdaGMqezKLsRTPbNdzh5?=
 =?us-ascii?Q?ofe0t2mLBRRiUE56RG5A70tPYHH3pdoTbPdPq8U7S2/QFzr3btzGzd7C4uTD?=
 =?us-ascii?Q?qwt0Y6PG9thzS5r1kwEgz203fsFOU8ilDAJHYxphjnRMx8dmkR5hFHz3ykOF?=
 =?us-ascii?Q?R3NAyftLQGg431M5huYh8wUG8lgLlsUbF7kFybhz8p+BNWJRMco9xLg4UdL3?=
 =?us-ascii?Q?HEoswhopfqpCvmCEInsYbBZ/e65X3G8oyJNo0vXrWIO6yIkTZexMnvKgGnBs?=
 =?us-ascii?Q?2p8DEz3h59Jkchpb8bQdDDM7f+xYsNt/bp2t9UrVJyigFBnzOZjxrY8Dzv4S?=
 =?us-ascii?Q?9I2u/ue6zdMYObxXXiX8P2PJB17edTO2spBm9Jy94yZfsUdrsvT3VnxY7BEX?=
 =?us-ascii?Q?BTn4hwCKnkwaOifrMe4vvtkoHIWhGwH23caq5d/i7T6ubWTpkrt+hAKJrDQy?=
 =?us-ascii?Q?gpYW5YA3S3s+q5wyaVBEzf8TAHO+AfXh5kRV0k2RP5XqggDOQC9KTNi0Ia37?=
 =?us-ascii?Q?AE0J+yUOBtfCjBu+hGTVafdrO5WCRgwFx13Au2ML8SI/h+4jFL0gWkYmZCQg?=
 =?us-ascii?Q?jBBeM0TmnmZQq+SnXnKSWqueHtzAaxFIn+yXLdsm8AYohfWv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7cc7f9c-7554-4222-8bdf-08df56d83a2e
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:11:20.0839
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6w30DcL0l75nzk1ArYqOsGHmpAjOXS5qkluUydv1rgP13Wjm8Br8XC1+Qu6F2BtJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7475

On 8 Dec 2026, at 7:14, Joshua Hahn wrote:

> When a memcg hits a memory limit, reclaim demotes folios from toptier
> nodes and only swaps out the ones it fails to demote. This is so that
> limit reclaim participates in the cross-node LRU aging process.
>
> But demoted folios still stay charged, so it does not bring the memcg
> closer to the limit. It still counts towards reclaim progress though:
> - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
>   the pages are not swapped out.
> - try_charge_memcg(): Demoted pages count towards progress, so retries
>   are not used up.
>
> When toptier nodes have room, this is the undercommit case that commit
> 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> describes at the end. A memcg at its limit keeps demoting its own memory
> to the lower tier with no bound, as long as demotion target nodes have
> capacity to take the demotions. This leads to memcg-limit bound
> workloads on otherwise empty machines to run mostly out of the lower
> tier. If NUMA balancing tiering mode is on, the demotions constantly
> churn against promotion that then brings those pages back to DRAM.
>
> This has been observed in Meta production workloads, where we see
> pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> continuously being hammered while DRAM still has 60% of its memory free.
>
> In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> node whose free pages are above WMARK_PROMO plus a watermark step, as
> long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> tiering mode. The extra step keeps a node that kswapd has just balanced
> from immediately counting as having room.
>
> The tradeoff is that while the toptier node has room, cold pages that
> the memcg already has on the lower tier (e.g. from proactive reclaim
> or earlier pressure on the node) can stay resident while warmer toptier
> pages get swapped out first.

This approach looks like a hack to me. A proper solution should make
memcg memory tiering aware and use a proper policy, e.g., counting
lower tier memory usage as N% of the actual memory size. With that,
demoting actually reducing the memory usage below the memory limit.
Otherwise, someone in the future will come up with a patch trying to
work around this tradeoff and the code is going to be a mess.

>
> This still leaves 3 participants in the cross-node aging process:
> proactive reclaim, kswapd / global direct reclaim, and memcgs that
> cannot swap out.
>
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
> v2 --> v3:
> ==========
> - Made sure not to let the watermark underflow. I opted to leave a
>   comment there since it wasn't really obvious to me that this could
>   happen.
> - Wordsmithing
>
>  mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..ddaca0d4806f0 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
>  	}
>  }
>
> +/*
> + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> + * more free pages than the promotion watermark, plus one extra step. The extra
> + * step keeps a node that kswapd just balanced from counting as having room.
> + * Proactive reclaim and memcgs that cannot swap still demote.
> + */
> +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> +				    struct mem_cgroup *memcg)
> +{
> +	struct zone *zone;
> +	int z;
> +
> +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> +		return false;
> +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> +		return false;
> +
> +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> +		unsigned long promo = promo_wmark_pages(zone);
> +		unsigned long high = high_wmark_pages(zone);
> +		/* A concurrent watermark update can leave promo < high */
> +		unsigned long mark = promo + (promo > high ? promo - high : 0);
> +
> +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static bool can_demote(int nid, struct scan_control *sc,
>  		       struct mem_cgroup *memcg)
>  {
> @@ -250,6 +281,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>  	if (nodes_empty(allowed_mask))
>  		return false;
>
> +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> +		return false;
> +
>  	/* Filter out nodes that are not in cgroup's mems_allowed. */
>  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
>  	return !nodes_empty(allowed_mask);
> -- 
> 2.53.1-Meta


Best Regards,
Yan, Zi
