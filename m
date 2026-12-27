Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798393742;
	b=N0A5S7M7Ypss50ZUNQmmhheLa4kR6+NyS8u7wox8VYUnwycgR2I9jPptwoxLfMEHOHg0
	 inc+CNOhT7fYVTH3fNqLaVsF4mb81CBgqdrZ16mAAkGt6e/CaGgAxmhG/JbG6oWOZFIC/
	 t3bLd0tvO2wMGbCO8upHn5OjFpwXzJF1Hpg1T21xQnDv237L3mNQvVWet5HvqWRo4NGO7
	 tqjQKwDTS14kcM5yWaZ6oT+ulJ7YFheVxKTEOgzxXCY3qD5WTD+Vbq6Kn98GFuNf+Xu82
	 TQ6v1/NUnZXIQhz1waUERSUzqe6kUEW4kdn4QV0n1F9NwxkAMJwDESa2JJ537S1a5Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393742;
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
	bh=kYz6drjBdmtT+ArroTE94vk4aL0ThQJtzqUVQ+RB1n8=;
	b=Otgz06sOcbcbS0UkaBy/SiyY/c1dfWptULhj/l9CPCaDXTsyxCUCKRaaGWJBEDe5PsyQ
	 9A8EEwO0SDYFW0e1/MsnkERJxa5nVoGyr4W15DpGFQjHagx97XpIppdjPO284Y7ILFjL0
	 RURs+fNwRHxzDo9zYDszEZLyfK1ADAaZrvGMIkxb43UnAtbSTXRym+vYWgY87VaEUR201
	 se7gcs+WKcqGA7WxWP2YAphOSNhisXpCAnvHHddtZqkOA4zXhmlabaZKQWycsm2q+Yu4J
	 9Le9+Uniw3okYmG7S4Ac3dbb0bceseDcEe8j1v2g6Jdepx83TU6eln/oW0JZmEZC0qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oJ+PfKVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.15
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012015.outbound.protection.outlook.com [40.107.209.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B1A606A31A;
	Sun, 27 Dec 2026 17:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oJ+PfKVW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ThrgQAoniZG5vClZUXRWGhxiU9XDFPLDM+2RbZvrGXct3pmVO7yztDNHo+JnEPyjqYWg9cAE04CWT3soD6aOO6FZtaWE67sgEEsLZTKPItPGgVPa3PQ8MZiOJYbmVq3hnaTtcU6kZPcOWN930xDO/nVGnTW6JCiUZ5lF2MyrxXG1vXTR+6djYV0nlm9/GQedb+8VWBETihDiebEZl0nnXaBF7nPULm4zE9V2YFBYKEZAmnEktqbLVo7qsB2tAQSv9k0WGedUWe+T61Lc46+uSYS5L7Tk9gI8dJotFnmQ3EELvWWPdMyrfGsHn8jZIaRuctfgb0WgLdf5cKEb4JyjUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kYz6drjBdmtT+ArroTE94vk4aL0ThQJtzqUVQ+RB1n8=;
 b=KNXGeR4PE/xp4U4snRDq+rFxvmivxZhzKJyahTqsEmcrAdZsmFh17/0akVi9C6kNd/nh58B7NgnFDmcF8vFv69iMUqTEv6YJfd3smbGiemgq/kYbDW4hZ0RcG59vno6ASrvK74B7wempKnRCms37hRNNfDLFGOscLGHczTpNuT1UIk7+KQ31yso8yTP8DP3SQ1zrb96RUBMRA9vir0p/4tKZRsK4Mb13wpigNYKl2ag9r/sXVUpV4CDwdbA2Ohk6czrhxLQ7liQhIlRy8YT8R23A5jS5lIB3K6h9rO0ekBXoI2UUk6siBc2ljCnqy4h+RCJR9Y88Um3t+H0brKLx2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kYz6drjBdmtT+ArroTE94vk4aL0ThQJtzqUVQ+RB1n8=;
 b=oJ+PfKVWTfe+lEgKW1FlelOZE/GfoN87k0rGBdBfPJe0FdN0yupjTaO5iflebo1DL6vFLssmfXTat/fgdmTCzijGwuu5Cep9KmWR3GvFKM+MDiDA/cWN1xYmy/gLV1OuKmv3Dh8k2SwiYdPkXe9cpOU3V0y6ITOdnsaR/a0Pnst0qdUDLyygKp0PJLh0iWgnI3uSSqcCL3oxu589CWU4gkEjsOKCTfNrzcnxA1WMe0AbErkYbJ2gmBjMVlqSuzODGRbt9iyET19TBF/5lE6sjYedbrMiiEe8ahryFLE5OKnXHDViFtqw4bqrFC+LJWjN7MpagtRnJ7IAuYGjfatsFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW4PR12MB6755.namprd12.prod.outlook.com (2603:10b6:303:1ea::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sun, 27 Dec
 2026 17:48:55 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 17:48:55 +0000
Date: Sun, 27 Dec 2026 19:48:46 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: ralf@mandelbit.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linux-kernel@vger.kernel.org, antonio@mandelbit.com,
	andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next 1/4] ipv6: advance the generation when a
 nexthop-object route is deleted
Message-ID: <20261227174846.GA24261@shredder>
References: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
 <179772747474.3147.2724439761969435975@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179772747474.3147.2724439761969435975@kernel.org>
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW4PR12MB6755:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e2338f4-9d05-4e76-1b54-08df6441ad49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|7416014|366016|23010399003|1800799024|5023799004|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vdvDEGNcN1t5034+exPMFrm7nGg7XMSN2d8APBYY5hl4VImpaj7plT6r5EQBnJfVH6oh/4UJX7KC2P9i9SO/ymVnNYXET8R4FgPalUTzFxG/GzXsLtoCvw4O+a3/z5nENncScwhq2yZmkYefVdhfwk8NE+BcGKz4/Od97ElUFipgJh0EPOM68p5444xoBVr5lpr3yVBTfgYz2UtOAPZp4onbvKDa9GImPsXqfC+RYjyvmxi/lxAwlSw4l81jSRZBj4wb+CWZYM8JyUpMnZEsYNr/sEyHWNJupiT342Op/Dpm0GVXpvo8mI+F1Jvoja8uoZnsorrpky1Oeya9cVuP2Agm2BXOnOWqSr66S6N9sckjOAPdrkuI+dhSTJgRylH++nwXHY/U0GscMxuShs0f7YrnVwzKAJH0Ou7byLRwx28P1U7YxmBaOEOcklozDoJWm4/4wVi/Yu+wdUoEcgIMQuODCTW7prm4+eulh2TS+f9e2SQXibEYnh/Ky709AVp7UNyr9nTsyUyo6fDN/vL9pjIcuazWd0LohTwoy+EDMKv+JnB4W+Zc+FP/leP3mTPs0U5b4doa3IAS4fJ6hXFV9OJrAllQcaj6H3oPTRAhsm7LtY8JCQf9R3tXQ5GOOugAu8ZgFGqpCLCl4+OB5pNehtmckw5myaEjYTVatM+W4v8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(7416014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nfwykB5xS/NqZnS9VoMNRltAkFAeUuGdgsj+FypHU5+IHreGYBDsdsr9GKRJ?=
 =?us-ascii?Q?+4MmM2TPscd7ZfHPqJPIZG2kGg8gjqXL2+pvyXsPu8gamil+y3g1ZnmLkfyp?=
 =?us-ascii?Q?xC/kPJZYF0ADSMEszhMFvFizHSmAQmsn0kpnS6/YWgNcfLzJ0zXa5ZP7xUUc?=
 =?us-ascii?Q?xO6c34QcWTxRMN2Xw+L+N45yjM9DdmFHKUkY8rIZqYd22xXnuvdUYCu3K1V2?=
 =?us-ascii?Q?F8GkX9YpAR42rGe7+6u7JpVBze7ntxKZh4JV3IQMduwvY1pHQh7WZGv9qFT5?=
 =?us-ascii?Q?L+46PTavnD5/7laf2OqsrYU15v3p2kMjbUY5lVKvLqr2luCHisyHKEJy8umo?=
 =?us-ascii?Q?mpU1NZvigu8P94nl8WWLB2glHu+5F9MdI1mCwg1TBRwAXKv/kf9Ex+mxUVBV?=
 =?us-ascii?Q?BQzGamGyHEa7BzJxVeeEqG3AdSfpXjJ1BLaqOQQXCQaQqnetwNs/LvgAHmtH?=
 =?us-ascii?Q?S9E5mz0eFyNnMlwgP3PCd+67YzMqXqvzy9+DnovZG8nd89k+cxSasevUxP8W?=
 =?us-ascii?Q?zW4FU6kR6GbpbeozNOvNH5sk+1Llx6JoNo0YQX9GWy0p6Fln5JhNwCW9B1qm?=
 =?us-ascii?Q?1tZYlqeEUWru4un/uV9m6rmXOFpcZlEo7bzqgnqfaUPAv+AhMIc8TleEfbEk?=
 =?us-ascii?Q?MvicRXZpBAQLLHsER2YLLBNbB4ESCr67Ep66HIbesTt80MhbbD1QlffSw6vN?=
 =?us-ascii?Q?Ba88nzi7xjTx5H84/nmsDrE0ja0CJrIN9L8wu8ph+TFi1Zn6f28zXM020LO6?=
 =?us-ascii?Q?uIjfpxd0iBEuMEb8vP5yL4bZr8PKVLQhT1OoQ8Pl1hZQcwQQDxuEjbguMqwS?=
 =?us-ascii?Q?b8+Sz2K+3LXTj9c1kILRKJRjGMUwKb5prL8W7yFQOdBV+2NnI4q9QfR6yy6I?=
 =?us-ascii?Q?xv+p/slmCGs58l4js2Pyb1dSkZH5DLVTCSg6ZVbhCCL5c6pJIM6FjyixS+DS?=
 =?us-ascii?Q?fHMNdXC7FsZei8xXd5te/NaU2rXYNyB8MvN27C6uOUVzG4Mm0GLlB51RiJvp?=
 =?us-ascii?Q?fRf07NAqvN04b59AX+VfLAgrEEbIPgIsD9gYIygZK0nbVFcsYv6m0NK9SQav?=
 =?us-ascii?Q?ZGcisdiIxd7cPjE4x3tSIbs8qYKsNQbXf6YlGCq1E5XHliCFgJ1UtJ77XUdC?=
 =?us-ascii?Q?PQ5rt8De0RtdhUBbwxWtsH372rQ3k57BhDtKa4/6pDC6h8RE1Ir/nP39MRPY?=
 =?us-ascii?Q?jB1h1uK16qJGfeM/Y/Az+Lk1fPD2Y7gQEW5L86VbJkJEpUnStqOCGmb52DEB?=
 =?us-ascii?Q?hnBWLt2XYzKgMIaUNbSO97U7beE5ZgA3Dby95kFB4ot9YrkwRugJH17N8eEd?=
 =?us-ascii?Q?sqgUt0has9Pc34w5sMmivZYLU1A4wyGVVCSecX9bWJfQ5yENMgZxJuYeOci6?=
 =?us-ascii?Q?tOVDPy2TTsiulg0diKSI+ztHeFFeLB5PKVAPuXPPVgCjE8VfOGoQBeoB59h6?=
 =?us-ascii?Q?PEY1fm3BYIMZLqe1tMtPjvE44hdQPZUbd1K+oOkHa4WBOtpRK90kBCtYPAgp?=
 =?us-ascii?Q?/zD59zSCMqq3Yl0tW7zGBh527aGL0S2L7oApwAnSq7MFKtbFODbyqgn9Sqnr?=
 =?us-ascii?Q?YbyNOVBCqr+hX0RLGTO9Bhd51PkdRV/SrIps+ZsmQptDtLG6n7U3GNhwvWiJ?=
 =?us-ascii?Q?9hExedRO4Cep3awlcCCOLh6osO/welSFba0RSG5nZ+K/sz2l96LLgPvV2I+1?=
 =?us-ascii?Q?1z9hqqB49RuShCtcUiR0LhMKprqB4B97CVuLBZsp4+AhC6uXQx8FhaVKL0bj?=
 =?us-ascii?Q?wPpZJ+0sTQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e2338f4-9d05-4e76-1b54-08df6441ad49
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 17:48:55.3825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZNGTiTWKySLZauuX/2G5MHzrBn7qd2n5SgdJG/mpieZfXLE2N2E64IaAm5g5h0rT954ejSHs37BmjLq30p5SPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6755

On Sun, Dec 20, 2026 at 12:44:34AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this also cover the RTF_CACHE exception dsts kept in the nexthop's
> shared fib6_nh bucket? They look like they have the same problem after a
> route is deleted.
> 
> ip6_rt_pcpu_alloc() sets rt->sernum for f6i->nh. ip6_rt_cache_alloc()
> does not:
> 
> net/ipv6/route.c:ip6_rt_cache_alloc() {
>     ...
> 	ip6_rt_copy_init(rt, res);
> 	rt->rt6i_flags |= RTF_CACHE;
>     ...
> }
> 
> For an exception, ip6_dst_check() therefore skips rt6_is_valid() and
> falls back to rt6_check(), which compares the cookie with from's
> fn_sernum:
> 
> net/ipv6/route.c:ip6_dst_check() {
>     ...
> 	if (rt->sernum) {
> 		dst_ret = rt6_is_valid(rt) ? dst : NULL;
> 		goto out;
> 	}
>     ...
> 		dst_ret = rt6_check(rt, from, cookie);
>     ...
> }
> 
> rt6_check() never reads the netns counter that fib6_new_sernum() bumps.
> 
> Consider routes A and B that both use nexthop N. Socket S matches B but
> holds the shared pcpu dst, whose from is A. An ICMPv6 Packet Too Big
> from a remote host reaches __ip6_rt_update_pmtu() with
> res.f6i = rt6->from = A. That inserts an exception for S's daddr into
> N's bucket with from == A.
> 
> On S's next lookup through B, rt6_find_cached_rt() returns that
> exception. It matches only on daddr and src_key and does not compare
> the exception's from with res->f6i:
> 
> net/ipv6/route.c:rt6_find_cached_rt() {
>     ...
> 	bucket = fib6_nh_get_excptn_bucket(res->nh, NULL);
> 	rt6_ex = __rt6_find_exception_rcu(&bucket, daddr, src_key);
> 
> 	if (rt6_ex && !rt6_check_expired(rt6_ex->rt6i))
> 		ret = rt6_ex->rt6i;
>     ...
> }
> 
> When B is deleted, the path below removes only exceptions whose from is
> B:
> 
> fib6_del_route()->fib6_purge_rt(B)->rt6_flush_exceptions(B)
>   ->fib6_nh_flush_exceptions()
> 
> net/ipv6/route.c:fib6_nh_flush_exceptions() {
>     ...
> 			if (!from ||
> 			    rcu_access_pointer(rt6_ex->rt6i->from) == from)
> 				rt6_remove_exception(bucket, rt6_ex);
>     ...
> }
> 
> The exception with from == A survives. Nothing in the delete path writes
> A's fn_sernum either. Its only writers appear to be fib6_update_sernum(),
> __fib6_update_sernum_upto_root() and fib6_clean_node().
> 
> Could S keep sending through nexthop N after B is deleted? This is the
> behaviour the commit message describes:
> 
>   "a socket that cached the shared dst through the deleted route keeps
>   sending traffic through that nexthop"
> 
> With a PMTU exception this would last until ip6_rt_mtu_expires (600
> seconds by default). A redirect exception has no RTF_EXPIRES, so it
> could last as long as the flow stays active.
> 
> Would it make sense to also give exception dsts of nexthop-object routes
> a sernum, or to flush or invalidate N's shared exceptions when any route
> using N is deleted?

These are not good solutions. Unlike per-CPU dst entries, exception dst
entries contain state that cannot be easily recreated. IOW, it's not
cheap to invalidate / flush them.

Instead, for dst entries that are not stamped but whose FIB entry
uses a nexthop object (i.e., exception / uncached dst entries), the dst
holder can take the cookie from the global serial number and validate it
against the global serial number.

Then, any FIB change forces another lookup, but the dst entry itself
survives since it's not stamped (unlike a per-CPU one).

This can be another patch in this series after patch #1.
