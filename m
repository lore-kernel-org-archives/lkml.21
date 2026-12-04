Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402068;
	b=zwC2IIcBgxd9oAJFSJpFY05w1TeFT54NBACdEOdxIqn+fD2bcQxx5QCq/MusW4Xv7owY
	 lF/kFmMXvpt/yfL5LPeg8k9SYkv4OQS1Sr6ikgYTyaNi19qZJ+rXRxjTNPDDQPb2JJZuQ
	 U68OLeNwxb2Hpf/159c6oclXLCb+U39f1eSZ2/IMu4t96Pj0K43jVi5PzTM/VguxCwcRf
	 H6pWdT7D/7PoC4UTSkl/k/moCdlpu2KUBmQhdjqiHSOYORHJAfa43HbIYojVanMJ8MzxN
	 thxJUy14t0b+RsrirpfYRMRJeKD/ou+g3zJdwdpY2eTE/2e8T10kjwRoFKAhvgbxoGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402068;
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
	bh=Waw2iA+QtIQ0tt0/VjgJdJ1CbYGhS8vkc/tTx0Rzl1Y=;
	b=CyHHUPC2WcQ1naRSz75HTnj+inyMu2+IqZzKIulFSdOrl5Skf0vs/f96AzY9kpB1Q2Ad
	 kD8PHGIgvWJjJCOZsPhB6fgMpdOvKn5GqoAtZPtWew5+q/8SAdgoO1sROCATlLzZ6drAS
	 IFBFKA+n3IExhuyaTMqPGim9DWzBiQIaVWxWLddlUF12AIXPONxxKemnOHlRLZyILHfX2
	 NNpcnH21+RKS+RxpGIq9nLnc8WtSvuBQ65BlrOZoWTuTJffqvKcmHtz2nc/m9X5lvnsli
	 0114qkXUyOR+vixfSEI7PS2b3Rn5kUA7BRxbEZyDBIFAAEgwjD/jZhEg6dNbKhynbow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mv2RhfqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.50
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010050.outbound.protection.outlook.com [52.101.56.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F33606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mv2RhfqY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=USZvtBziRKov/e6d8OCgm+/kqr55WKsF4+RmvhFiEdm7KjnL5s40brXgKjDzAn0s6AwgirlElJ7vmOHfdunRdgJ3VDISSiI4ZMdtjEGtEhpr1tV7ZvTxgUtBAdaUAheEyPPyDyOD7hOEzM1tmMh9J1IsvT2zbdzHoruNTyaaBuzdLtuYszclqZDjsjH01t1ouxUEjACjeUyDCpTd4en46Q2zW+9UcV+jJN1wAWvFm3nYhSacjli/auOW5gukyXUuZzxbgTM6txQSgMnrsRJgC4pM+5df96F/VwNYmKsmKBmy/HyxuNjsBrTTW6SMnhBHXyfL2Ix8xrsfsjhmaHFyOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Waw2iA+QtIQ0tt0/VjgJdJ1CbYGhS8vkc/tTx0Rzl1Y=;
 b=YaxioxOVWRrKGeMa+A0xMoRRgUjB3NFRe5p5HhKg/tenbZBOMpYykZkGlDR40CB25NL3cihR7yuKzA3qmEGYZ5Cb72qLJw8Bj/lpNVmL2Ubr2PZ30ZUVuJgDRVw/StveWBc2EyBoVHz9Vm+a9EBR/282wFHvIkbnhBRXfiZ6E411zOXvutsI2248ysJiieofzsbxtdmlTN0HIE79pqrvGqNYz8F9oMPLE41iowBnCokBJ1UbwE2J07lnlYy+Xyr9hH8QSVGLGZ3MB+nYZojnQ4IWoN3Uo9/GzWYfBLrpy9DSDfKj6S3cXCkZnQPMZkAwovFFA7eQNOAuB/+wgxV4zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Waw2iA+QtIQ0tt0/VjgJdJ1CbYGhS8vkc/tTx0Rzl1Y=;
 b=mv2RhfqYnxNi60PL25z3kWzmCflQ6AFxfzdKTzw5K+AqtIG0QpmBUfFIylSNB+EF/fLURe1bsHv7fULycU7CtEYnfQk2IOaqMc1nq0FvJXpOdyygPswRYfTXZVb3xcjTXCL180WFqYqctJsimmVYri0+tsDks9whkZClS3GQ8ils7vDVPnqPhDSmdpwK5UfYXAb1Jkk1D8XiIkABcBdfds2zpK0njqe8BGWtozTSekjMtVwiyYK0FdpEP7/x/pXxsAYxIJnRxVhflOHLKO2KcfGytwlPzqHx0eusvGw7iMAkb/JZxp10kvkmHsSAq+jXH9OFMWgVzmyG3ATotBh2lA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY1PR12MB9602.namprd12.prod.outlook.com (2603:10b6:930:107::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:34:16 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:34:16 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>,
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 12/17] MAINTAINERS: remove inactive THP reviewers
Date: Fri, 04 Dec 2026 11:34:12 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <C75F8B39-0F61-45CD-8CA2-03D4A9251910@nvidia.com>
In-Reply-To:
 <20261201-cleanup-inactive-mm-maintainers-v1-12-a20c7610600e@kernel.org>
References:
 <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-12-a20c7610600e@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0551.namprd03.prod.outlook.com
 (2603:10b6:408:138::16) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY1PR12MB9602:EE_
X-MS-Office365-Filtering-Correlation-Id: 42bee57c-24ca-49b3-20d4-08df52247014
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	NqW0HuIQDk8z2ZI4FNzsIKnDlqVUVxGQbTlXxQsg1wKDfsaJBoQJJg5DMn55ePIFJ4sIrueXGwM8lEiDAb4RMGJ3qLhWEebK6PzeKcRhjoS5O6ScGxDEKKgLQV7L6STKb/hjvCU6XFmzWXZzG5NqPJfd/nu/5Dc27zzAuNoGxAmo4LTDxxq02O8U4MmTabv1M52w3gMvOiPwEML5ak6yi78DkYHfwdZKM5VsBO9igKMwjyf36P5IqPgaRP1263fNUQ3I45ZfLn7cDqtRz48ep+FgvYqMCnNLOmYFnBAI5JVdGoeKWu36ONFR6MgPyPiQfVbzNVn0gnMq7xux9NsqeHDyeqeR3OkoSQ/uuxYWSchLC38RB753qP2FLCQGVt6+OF0dUPY97Qx5gHMadDyFshSM5mu3HCWacL2G1ne21vr+epd9J9GNCXzvse9llI4D+g6BKyQc6QXSTQHhJBM9jIma14b775USW0nLepjIRgD0RS9y9oIdB1IJP9FKnX6lJb8JZIWqDQkn7anErj3xCfQbFH+l0BzR6Dm3sBemUZ3ha8YiWClexU8u8G3oiWrfqcBGhtLNdyZXcKBaG60H3rBzxd9uQN2EgHR8Az45HQz6MHB7lKB2oo6eauZExeQI1LK0WNleCJoxF5/abaHA7Y+rgGKpf7hG7+8cUljh2cs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Za5e+KxEXfp5mfN9QIVjWwYAM6VKsOAb6xQRYqG5zIOc7YR10n0KoJGW8ZMm?=
 =?us-ascii?Q?UmJyZovhxr0rHHlSNIBmSL/WaiHN1Tu3ml2j5LImr+FG554YvouGae+3Pg1f?=
 =?us-ascii?Q?3wqo56yvfjsTefkqUM0oHM47czkASzhQA60GhOz7fHHXKgUr429iyomjfzb8?=
 =?us-ascii?Q?zDqckY2aNqmhYDxRvYG3NsmmxLvjxqhKhCD6m4wrSqoylS3KP7rqSp5BInas?=
 =?us-ascii?Q?VEzzEpNsIDy+qE6jy9KLj2sRGRj4IggzDom/y8K7VqCY4SAoYf/30jucMRy8?=
 =?us-ascii?Q?yTXEIONJnYTqXNU0U2Sb9EFc6kkpwmxYgDzNeYSCdRE1ooLSvp2z/uJngd35?=
 =?us-ascii?Q?4ItrZr99xdIfylVrpilOgQ9/x2sCuZlwsLWEifAicn2p6RD6QVpKKI2f+gru?=
 =?us-ascii?Q?6xQqAm0ZeeFkl3iAf5XLqd4HJmPHxJyHi4TjL+KI9ljzLiwxDQHV2WnQt3hE?=
 =?us-ascii?Q?3L//beSXNNFyLA3PdRTXvl8km72h1PN7ZHrVlVtpbaJ0YLTR0oD8hg8VLPQ8?=
 =?us-ascii?Q?+bMtgxLscHkSMpeplW980tTqdaKTiNzr4poyJ0HG+ctTldSQ/ed13SatrwJ3?=
 =?us-ascii?Q?Ozln6SNq2FS5KeJdR7/fgh5BJAP3zl5ZknhLWD1FeHSBxw8/cbI3U4bs1QuH?=
 =?us-ascii?Q?vcEed4BIiIPbgZ7wBE+7DIMxT/CF8bfsnQKmwvtKkVbCfrKFtt6I4g1vGc8X?=
 =?us-ascii?Q?ri/9YqaMXm6itoFtm8ex/oxRW0TJS/aIZ/4PUYzG38351ooxoUxWY6+Rk0vf?=
 =?us-ascii?Q?MF+O8/2XJhq2+hkawc+oLe9zOlnT65OE+PnVCshY6H3Fq4tg4VkWZKBzUHhW?=
 =?us-ascii?Q?Sz/efW1aqHodkGyVStEpccdxxuWlYKYUjTuAzEXpcDYB/5xutO1bnMWEhCc/?=
 =?us-ascii?Q?cZwngP7aPL1qyqHmOXpQ8lp1mRQLNG3Oe9M0yaVMpAFmSXKk5nWL754IYKCr?=
 =?us-ascii?Q?SpnpyOVsQLxzXe2GMxhIFfkc0GlJPgnc6VW/DWwCCP81ffqd0e35gBoqsSv2?=
 =?us-ascii?Q?TVM0mZ/UfsutDNUWTA+3YKlgfu4Cnynr3KrOXlZ+JxnhnYlQ3ipHqhM4Df1i?=
 =?us-ascii?Q?Rru97NPmAilt5OHIVVh0RAbsZKzbl4LTtleXJz4kT8o6xk7W0mxcmIFkYNse?=
 =?us-ascii?Q?v6J/ncRUBKm7ObXA2rZGw+33nkoH/ZvrpXJkKzdThBhgYl/pUcKJpXYeMFtE?=
 =?us-ascii?Q?GqjIv0RqGcTV6RtgMwwlh1rVe1vT3Mbc+qXn+u7PwE7zxNqMlCL+cN+wuWwv?=
 =?us-ascii?Q?i67APZey3qJ4tuZCWSm0/4+4e0Yrf8+X2T7f+zLe4+wj93iSK3XJH0+WNTJ8?=
 =?us-ascii?Q?6Uoh2Gwl61O0SB5/xDU5fOsxztH5EymEVipFppIaInghP97vIfo2p0t9ZGTY?=
 =?us-ascii?Q?wzU5jdHj+hGDL0nWzjJVQ8tDyKuq8GS15s1gnco8KRrbTJVj/jun3QRCQ+br?=
 =?us-ascii?Q?rFnLQ5oy8/1rvYcmIkFd83kjr438l3wQAG+EK4jFExpbXevR99dl02+aCj8S?=
 =?us-ascii?Q?G5l+RXEslxZdm3nQbS55hxssI+IxfGSpr+XTkdDoa5wtrVANLDfiEBQG0yTw?=
 =?us-ascii?Q?JROz/55sWGIOfxlPQWiAIWcX07Q7Ank9NLcP+PWljmuYsSe/Z32db/1edH9Y?=
 =?us-ascii?Q?notKFuqGKVMs8GfYYXawr+SLjV0Tpjym+2lfqlLuJ9YjswartXWxrLFBoo40?=
 =?us-ascii?Q?xodlnV3F6F2dplJ8Pb6PbTapKoPKOE1QE9E6TFqnQnO00Xyr2MLxDBi6rywn?=
 =?us-ascii?Q?IDn8Inkxsw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42bee57c-24ca-49b3-20d4-08df52247014
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:34:16.4993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wreoTawD09WlPaUUwUKcKwxfY5Il0gIuHWaMmy8XjJMATBrODlIfJTPEnIHSP6oL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9602

On 1 Dec 2026, at 13:59, Lorenzo Stoakes (ARM) wrote:

> Over the past 12 months 624 series touched the THP entry, drawing 3,696
> replies (389 series, 2,180 replies over the past 6 months).
>
> Ryan Roberts - 7 replies.
> Liam R. Howlett - 10 replies, 3 over the past 6 months.
>
> Remove both as reviewers.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6f41e4cfb8b5..c0419f751b9e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17891,9 +17891,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
>  M:	David Hildenbrand <david@kernel.org>
>  M:	Zi Yan <ziy@nvidia.com>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> -R:	Liam R. Howlett <liam@infradead.org>
>  R:	Nico Pache <nico.pache@linux.dev>
> -R:	Ryan Roberts <ryan.roberts@arm.com>
>  R:	Dev Jain <dev.jain@arm.com>
>  R:	Barry Song <baohua@kernel.org>
>  R:	Lance Yang <lance.yang@linux.dev>
>
> -- 
> 2.56.1

Acked-by: Zi Yan <ziy@nvidia.com>



Best Regards,
Yan, Zi
