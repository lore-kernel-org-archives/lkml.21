Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797865622;
	b=hm1yYJe6Bh0x3u3tjav7/0oIKFD6Ui3dfH7hOKpkaq7mOS4TYeIHH1sYNuS8zWNjcJ+P
	 biEvvoSrxUJ9QVU7qe7GgU3yo7Nb+lZ79jO+JD0+va0iAwBXVnXkkgj6gH+eg9L0ywhRD
	 Mop6Izjl8pOyHOjiWwfi1QGIKoSYwAuOquvF4Sk9kkGFAAQ5ZxTHrOLaJi7cCWqPG/Q9r
	 teB/o8RC8wDBHX1KGIScAJi5MsN7KuMUgLA0ERP2Vy4Dr8zaqbFI9pjMVS+bHGXwf6Dtd
	 CBCajoOD2bMubPIbe5/5aky45caYHgCdyLpOiI6TRE66lAMg/7pFfKkreO8w8Ncp7rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865622;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=lijCUh0wCPL5TpPHVm6YHWp0s73a27C7ZdJC1rqRKNo=;
	b=srkfpflGSBapyQMJ/zRJN9vfU87+ldlEYB0oGZCHEzOlqoTacj8T0LY48bL5OpxTY8Sw
	 k7v3eQ+vFh+XxJWN9rnACGtsfjn5PULlCqx+2mOtqmeoc0+U7pRg4ECgH70ri3F59HPh5
	 qcTH9ycIT9g45OdJwLmzLY9WFNTes5zK2EJNOQkMY0oGPvM7gxGSIBvGri6iTkIW2yvNN
	 vpfeEyl7WJ54k7sqG6hXNK5AVDWqOPHHzYuuTwAcV6lTAWTE3zAaePiBeoIzZdmetZ+Uc
	 /sJ+l5NSjfBWuARdahzP8AO39V8bJZVmw3ZFKBdLQ8vglLykiZNZAbVwq41xXDAEpdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VJiX4O21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.8
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013008.outbound.protection.outlook.com [40.93.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D652606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VJiX4O21
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LM2N8vUDiH+NrTdW/E845d0czbwxpMv70UFtq3SXBCvtfe3QW9ge/en944G83GiWntA0bfG9Itpfz6MZtLMQw+ifGSBJ0Lh6W+5p40pPWGW6/ikoiewjNimhWu6Sjk5VUBTrzMYQ87oCSo9X+Brg68Ah2a3aUobmLg4A5/34cUG1VNdUCy9dxfWGVTXYzhspPaIuOs3J2TC3tIf5XmDCVD9eV/y2WCacm5CXBWBtl2Y/YKwxNhPFA9h15/5SeL6tBDtUWlLdP+m784uFde4lzKfj+EnmbvNIfkPdiFr/QypN/xoqMXfam/9i2Yc6bCr5XQSrNhMxs3rPDipzxf5fhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lijCUh0wCPL5TpPHVm6YHWp0s73a27C7ZdJC1rqRKNo=;
 b=g1RcIXcQxmu1uISxyh3m9yAJdzV9gcDK7gmA4zGStPvprZXkFcltg5kqLRnVgBqRAZpqnqoQidYef97jA+YytN3FgT9ClcatliQAFOOABdQDOyTnHzWiz/oucUmZG+2eFTMeCMlWn3CjeJxORh9I0V6oAh8ecgCo9mwuzCbzUQbExomc4SO9gslanFTUP6YDOYatnD4nTA8PpiOQgSakf+x/XY3AxQjHy0auUCj0+FTK9vZ3cT+MhN7+NDsAYlc+ZkLi06cz+Kbg8h8ew6rl95vE06RqtE42lxlp9TZp0ai1EB45XOmDjwR0p9U/QWaxXGbt9p5gq+/Y9s5Ux6NliQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lijCUh0wCPL5TpPHVm6YHWp0s73a27C7ZdJC1rqRKNo=;
 b=VJiX4O21EJMU+UnlQtV++U9dloaEaiW40RDkBsaPPVRvEG4aXoi1UeJNNuOWszdZ66YJdk3GBSmDPdhC7+s1ajAmjmiFVVltb7/Dqlm+IMY5DAatcW0K9sST/HDNQ01eYoTgWNB9wEte7wW1L7yQ1cRuu+jP/b4cYA5WI9Uh0T7kgOjjiZmAg0e5v2G0/C5c6HjnDYdikoYEW63zaHh9jL+RLNgACP05rlgGVk0R8wRAp3hPjqmSVWv7XI21eQUXF4nuf2Bx90dXwp12Ba5x54DgzmoSbc8N6IBnl469vKn6zQjh3uS++WRP1UF0P9RGzVwSAwY2IxUOkmC6g4TuKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB7702.namprd12.prod.outlook.com
 (2603:10b6:8:130::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:06:52 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:06:51 +0000
Date: Mon, 21 Dec 2026 11:06:50 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Dongsheng Liu <2509730023@qq.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/interval_tree: skip nodes that cannot extend a used
 span
Message-ID: <20261221150650.GC130723@nvidia.com>
References: <tencent_17712B47FC3D1D2B355310CC4DB074903806@qq.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_17712B47FC3D1D2B355310CC4DB074903806@qq.com>
X-ClientProxiedBy: YT4PR01CA0106.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::12) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB7702:EE_
X-MS-Office365-Filtering-Correlation-Id: bb5c7c87-ba74-4d26-a8f2-08df5f740acf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|18002099003|22082099003|10067099003|260925022911599003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|261102130727099003|261026140227099003|261026121527099003|11063799006|56012099006|260925021311599003|260925021911599003;
X-Microsoft-Antispam-Message-Info:
	cnchqgNoowiSACNLbnj8dwCLDWL0S0eSe/KyPGd//KetFcucZf2n4LoDp9kT2Og20YWmWnA0ZUvDALx5j8FjQiXIveAv2w6FwqYUWBYbeYErb72SbPR6fot64a0s/vi8frm2UhTn3hIY17pFfS3++jR0UI/s6n6XOWHZDjtQAJs287KzxJm6DV52ed7TuEHB38ZOcBE9NVgM2OQ/tZhBbB+b/3BwAP53B5Zmh6MqP7D1Sdkw/3S6Rk0KOa4GcisaVBwqcdVx422QF6zZ24JcwbyiXqZgcj90AZpaJz3G2e/jLYbGkrkhDQa3AnWuiBDXb+3tQNvRiApiLVw/mEdPUzP55mg9nnnmud+RytCa6ILPNBvR7OjOhwgq8tgKmikkiH9l5y9/Gu01IBXGBflYSz9+gE9OPqPSTlk52qBJK9KtS53oWhsg6/L3lysJKHC32fPBGqYgARnHsSDK8FLPus298vBy2V/XhgoLTnXyHHSyVgLsmwa8jLSxdlsnLiDiXdTGrDL0HYsCoWER3iRmFVFfonvp9MNRVNrMTcYxx2UAr8uGM9jy+nj67UxnuV328R2USdNqFAm1vwf8VnZG74Jms2nsr96AtaWPtQwdrfp4gFGU5RwadlRa14J3d2CcYt4wFeRSRIZJLxjsVXySRzF17UmbTsd9+CjFIAghqng=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(260925022911599003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102130727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(260925021311599003)(260925021911599003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MI5E6ff6Kh4jvLw8g+9InlQ//00jsPG/ujhTznN4tB+DBewEM3ALrG6O5AlR?=
 =?us-ascii?Q?lgw9yl2uLheeLWSZaYGTypVUiknIgVDyML3a2uZtLG7lqu7lR+inHdo3Wa5x?=
 =?us-ascii?Q?eI1P9EcHOIZ2fpjzhGPN+MlegMog4y46h9kHr00yBhctR0JPquyKhsh18V+M?=
 =?us-ascii?Q?uzIjqjqxM/RCfrQIK82xsdU4tG3iA/Wb5r+GC5PmzYWm0UW6Qern7+cKRz2o?=
 =?us-ascii?Q?x3XCgL5tOP1T4B1wpqWPt3SUdscgcNUMr5c/nJixfcZzJCFHl7gWZT6Dl8Xd?=
 =?us-ascii?Q?JeEpnRDRLtX4D5S6zHxyrJv5l7SgEuy487gqCbvgNljQleBgjgWTlCAPdc+G?=
 =?us-ascii?Q?IrkYPPcMT7QL6yq6E3ARj+FcqXUZVNMMxvJCyk3Y+ZuHvA01pxzqq6UkZhni?=
 =?us-ascii?Q?TeITXlSFnaLhxxPpVfL46Q6mCtzL3OKp3ujkYU3lI2q4VwjpvJsapBEVp68K?=
 =?us-ascii?Q?rPGzNKezme76z8vMOfqeyG9Fkl0KVvuwhTHkXCV8k2hPZiVCdoA7sm/2fgSn?=
 =?us-ascii?Q?UJCRMJdPWGPuC8MlYONwzUucC3w3r/p0wtnMWdI+QKyVQqMdbPUVjZg/gB3h?=
 =?us-ascii?Q?Ysn2fNJQZ5Meu8hgGHVIIptqF/Dbss3q8dte5kb5UvSXWl6hU2XcGKX/Zohm?=
 =?us-ascii?Q?wonLOZBAARKXZM9+hMs8VEAgZyoDy1IsgdTnlSu1jruqfWBWgCrBqZtJifzQ?=
 =?us-ascii?Q?yKcrfsp+aWqBqTsrrLCii+ovxtAytS3YDGlVTzf/IvWxVhk1dV2MaKnZ1ohR?=
 =?us-ascii?Q?LNjVhyd/6a15j4WyGEIMWHfPVgPa85bs/nl7ZOog4nu0eFgrwBJQC5Z4ZpBr?=
 =?us-ascii?Q?nk/2uF8aTRKd1YS/lxRtxu1oqZzkNj77b3GPMfySjVMRc1XTgynpo4EVu6Iq?=
 =?us-ascii?Q?xhD7GzERuUXt10EnQ5IuVvN7piOO+dt5jMMxOmxyynXjwI9SAS6te+LutCkE?=
 =?us-ascii?Q?ozBA2lXxmqvbvnwBosl8XTnG/XSUh4Kd/3Mnm7hgE+J7r0fGCahrw5JLVKW+?=
 =?us-ascii?Q?rkKJHGOfW7je4MREvAKHYmmPha081zrdQCVgRxljgffjbyLK0Cri5R4NGOvK?=
 =?us-ascii?Q?MWnmyARNsAXPFY5lCWFOnMl49KTxGUeAXyFp6tWVI6ZSIknn9R7toZpguaWs?=
 =?us-ascii?Q?CoSidwOYHVsj6UwIoyxT6eItGIUPtin+OyEeC1FENEvWp1NeiC4ZFvgtdUwT?=
 =?us-ascii?Q?KQ6ayARC90CqY8W6khDgcvT60ptC8Q04J0AJ7ycUKWDYv+ZQI9bjemsV+fif?=
 =?us-ascii?Q?kFsN2skbuERbWvYZ1Anq3rRqqE3/74WWeHExEudy715dW7/+WA5r+LpDCo23?=
 =?us-ascii?Q?LAzHgU0LErEPTA/5Vmxm6MZRGwzQcXRRIdHYxPRzwXlcdIi6MXaVyU6NdZJN?=
 =?us-ascii?Q?Ol2yCMm/ZUGP2wqnEOPqasEmFUMDcDl7Qucfnna+bfCj/b3UsRAnZu5UhLk8?=
 =?us-ascii?Q?OIJVKN+pEkz+wyr6Ks//vQDFdE5uRyKKFOGrDEeTU9fA7Aq1gp1BLl/5my7m?=
 =?us-ascii?Q?xmViD8J+V6a6UwQMvDRzeoZ4Sojv1Ut+tzRL85qnJE7DRi2beifNHeSfel8/?=
 =?us-ascii?Q?k6/3va5ShgOnEw+Xg4PuOJKrodY4miVgN6uDOmW6lp7xy8mzhh0xHPb1a/HD?=
 =?us-ascii?Q?mkEsvD8LImXWqnalA2TFeikxVWpWWLHdTegRP3WR1xOTxpbkqhY2vOHXBT/f?=
 =?us-ascii?Q?rL22Em1d2/MJqC2HF9kPRulaR+gAiPfHrvw94xRdX52KYpiw?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb5c7c87-ba74-4d26-a8f2-08df5f740acf
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:06:51.3073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0hBoXfk1Z94ddJJlgHV3fKuFj8tMkJWPoeh6bvhWrGgaawnCxj4MDbyx2FmrlspX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7702

On Wed, Dec 16, 2026 at 12:18:38AM +0800, Dongsheng Liu wrote:
> From: Dongsheng Liu <2024015663@st.cupk.edu.cn>
> 
> interval_tree_span_iter_next_gap() asks for every node intersecting
> the original query, even after a node covers most of it. If a long
> interval contains many short ones, the iterator visits them all just
> to discard their end points. Overlapping access ranges are allowed
> in IOMMUFD, which walks spans when dropping an access.

Yeah, but this is not common at all, AFAIK.

> Look for the next intersection with [cur->last + 1, last_index].
> The subtree maximum lets interval_tree_iter_next() skip subtrees
> ending inside the span. Its current node only needs to start at or
> before last_index, which remains true as the lower bound advances.
> 
> Every returned successor ends strictly after cur. If it starts at
> or before the first uncovered index, it extends the span. Otherwise
> it is the first node after a hole. Stop before adding one when cur
> already covers last_index, including when last_index is ULONG_MAX.
> 
> For 4096 intervals [i, 8191 - i] and a query of [0, 8192], the last
> index is a hole. The old loop makes 4096 successor calls, whereas
> the new one makes one. Just stopping at the query end would still
> walk every node in this example.
> 
> OpenAI Codex identified the optimization, drafted the code and
> message, and generated and ran the userspace tests.
> 
> Signed-off-by: Dongsheng Liu <2024015663@st.cupk.edu.cn>
> ---
> Based on Linux v7.4-rc4 (b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f).
> 
> The request was to find a hardware-independent optimization, compare
> interval distributions and examine a kernel caller and code
> generation.

What request? Why are you working on optimising this? What is the use
case?

> For 4096 intervals with random start increments of 1 to 8 and lengths
> of 1 to 12 (90%) or 257 (10%), the median paired query time fell by
> 66% with GCC 13.2 and 59% with Clang 17. With 4096 disjoint points
> at even indices it rose by 4% with GCC and fell by 4% with Clang.
> These are eight-round Windows x86-64 host microbenchmarks at -O2,
> with 64-bit indices, not measurements of IOMMUFD throughput.

And you are doing development on windows? For Linux kernel patches?

> diff --git a/lib/interval_tree.c b/lib/interval_tree.c
> index 9ceb084b6b4e..39c24e544511 100644
> --- a/lib/interval_tree.c
> +++ b/lib/interval_tree.c
> @@ -29,21 +29,25 @@ EXPORT_SYMBOL_GPL(interval_tree_iter_next);
>   * If there is a tailing hole, nodes[1] is now NULL. A hole span is between
>   * nodes[0]->last and last_index.
>   *
> - * If the contiguous used range span to last_index, nodes[1] is set to NULL.
> + * Once the used span reaches last_index, there is no next node to report.
>   */
>  static void
>  interval_tree_span_iter_next_gap(struct interval_tree_span_iter *state)
>  {
>  	struct interval_tree_node *cur = state->nodes[1];
> +	unsigned long start;
>  
> -	state->nodes[0] = cur;
>  	do {
> -		if (cur->last > state->nodes[0]->last)
> -			state->nodes[0] = cur;
> -		cur = interval_tree_iter_next(cur, state->first_index,
> -					      state->last_index);
> -	} while (cur && (state->nodes[0]->last >= cur->start ||
> -			 state->nodes[0]->last + 1 == cur->start));
> +		state->nodes[0] = cur;
> +		if (cur->last >= state->last_index) {
> +			state->nodes[1] = NULL;
> +			return;
> +		}
> +
> +		/* Skip intervals that cannot extend the current span. */
> +		start = cur->last + 1;
> +		cur = interval_tree_iter_next(cur, start, state->last_index);

It may be that this works, but AFAIK it is not the idiomatic API to
call interval_tree_iter_next() with different arguments from
interval_tree_iter_first() ?

Jason
