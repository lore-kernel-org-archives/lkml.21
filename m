Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325927;
	b=rMFU0BG6B3FFxOdMSuONNb0btaOBA+d7kTB7hGOR2MvRi06rIDAZDnmM9P5ltz13IgFu
	 W6uRRhlMMUAvfdOgz0q6OZV0nKxqgDA1wHvxUMWBFAe3Ez4Avye+B5FnQRIV6BUABTqpf
	 8Cnfkglw3m3A+nYX8tGGxbP7wh/i7iqzIp8amiauhuX80hoReCHdfXaj3cU61DBc2lbBC
	 nUWj0HO3Siizj5G+FUTRIhZyilaTjHD3lO/u1mTaIqdM9hOu8bjCJ6Xyy1KhHnAKYW7Lp
	 SxfOjZ3/EU6pc+g73AxnW5WuYpux2MgFXkVhAum6uIsfeehx6aZGtvLQutfPhEO+oRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325927;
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
	bh=7PhaX8e5BLA8dJhKm/52H6uXDWQPIh67rfqQFqVW9wY=;
	b=iEcHbe5Xnnm9r3j7tVD3o59J8yL9Y4x9a573RbzEG6XOiWKsd9+iigRFor+HEouYP6qd
	 KChAqeohGt7kDRKLCMvPAmcQBaeRe53MPfel0t9B9qljnxfW+seuJgR80rrKOFFu9ZXSs
	 nApqqGAJRjmXd+JldY3ARtlqfCdzGp+8AGrKPLakKhqGv2VfEvmehjKnnHK9tw1kEStf0
	 7l6guENBcTwszZsvi4s6VA0dnpcnemXDeBrqFTT2mTEtredFXMKHK9CkfCfKvRraARMsy
	 DUeDeupbqQZDNqz4SFOLHlFzOXWv6xt7PHSfJ5ZqTAW9YFutyJ0sOUCrOadyAv5h9mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="N0+9T/eR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.33
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FC3606A322;
	Tue, 15 Dec 2026 09:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N0+9T/eR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+rfslLfMPSd4kbzl5MluMcE7yJvZ17COE3zEmpis2gWwBiPUgemNyLq77IpK7eUeiHdcsAssJxH8/aTqVmySDUFXQx6tzwq8IGxdepYZxw+cBaf3rubVoP5qWK8OwTcNV5/KyhKJ2/RMHcSczGWHA2KRnwAnSx/eZeBO3fU21FFGz+c0ZI/mnxaKT4N08+Sxi6gmQKLXj14GRDCjDKe7+PvuTRYA+fzpL5nw7gZHQ6lCbqP8DVXYhzzapHxqP0yFQQKwImhAPjWw/uPVp0I09CGNgZmogO33JcYInczv0OwNESXbWdj+QZcc3nEbrZvEAx4hy4fPvEgfEACVfYw2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7PhaX8e5BLA8dJhKm/52H6uXDWQPIh67rfqQFqVW9wY=;
 b=HK0ZxaV0y0rGpfsEczMUbVdHPtlAu/S7C2j6sGQl2/+LxY1S001snAQ99AyeKBfZpJBxIdCueaZV1VqkPfrvsfaOOKvWikz848OvXaW1Uydakz7IvuDd+m47PdK9qobb9d+QeiTrD5CJS4dTYXIo3axVJcnaJKF12Sl9cjfBNub41BkllSX/es2+DXcfktngdRdWBlQvtBpWZ3EMhyOc4QaagkFaolT06Z5mlP2SR6yzSGkTXbEmYXlOSHmUpFTIPG8s2CIBeIZFD8P2lu9GNrzUeCQ3l9bvlsGelJfFTj4J8vaJ232SlkZBr1XulqC0cAlPA8WFY2AVZN912HXNCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7PhaX8e5BLA8dJhKm/52H6uXDWQPIh67rfqQFqVW9wY=;
 b=N0+9T/eRkW9T32spWBpkMz36TAEvOcJYD+hSoM+RCNxk+pJmlRPiy5QnMo98wvRwQmvNpmg+ZXZjy8Ag+ni7osk51noXlC5mY6D9fjz2AXyZ/XE0bIX6rvvSFB6CA+XneR9qILbHuaZgkuG341Va+ZK5xctBrHu8n7mAXNCKrODI9XPqV2kEkRYQtJ9eBHcaWCJeSplrp5fSszPGm1gj5l2TuooTJLrHhxTaagYpbDnMhPxSl2qQA2sS5WRXnfSeFE3WfQyofTTodVeI8wVW4HJGeIte03zKcspXx+5OScb00GH3D2+lNvjIxuL2CN47l3nAqFoh5ZB8y82JBFKP0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV8PR12MB9205.namprd12.prod.outlook.com (2603:10b6:408:191::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 09:12:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:12:01 +0000
Date: Tue, 15 Dec 2026 11:11:51 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: ralf@mandelbit.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linux-kernel@vger.kernel.org, antonio@mandelbit.com,
	dahern@nvidia.com, andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next v3 4/4] ipv6: keep a superseded pcpu dst working
 until its holders notice
Message-ID: <20261215091151.GA1488030@shredder>
References: <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
 <179732190281.3136.8361322956284506500@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179732190281.3136.8361322956284506500@kernel.org>
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV8PR12MB9205:EE_
X-MS-Office365-Filtering-Correlation-Id: a3462f89-7faf-451c-14f6-08df5a8b79c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|260925021911599003|261022105027099003|260925022911599003|260925021311599003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZvkGQndjfbgLz0MF7TAfOt1RcP5hgLHktgjYLgVCUS2WQeBIYUwZTOeMyMJSnOZ1CUY0w+qBGn4+rP1PyugT+aMMH6uZfOdIr2paozQ7bsgUzbp1fBFAGKsqlFBMgXdcPHprw0ubVaTPxK6qTmU0KXuaAT3xRxDBcBt2mOms8kz9dsmLChQp5bU7AIGIEFbn4bidM8mb1zCT1mfLiDJe6QTbICJu60LD1Q5ZzEyz2UvABqsd9p9aO4qUIo1e641Cxqlr03kHhCA/4OXSqE+J7vFYNAMIV37lCuWah/Ujl1VVpQhIEhZKEL7Jk/x/bmEIXJCgK3Mm2szJfOiXv513okp/Qi+rDSiISIcHb3bGV84brUwKX56YEtXwowtFfb+XRCP7u5+rLL+Zp463xy8fU7bH93AZEkyYtlI7tCGImwKgIJlpXb7iRaeQTK/rXQRv5rzT0opixsmfw8+ISQvkVJovQRz6w70ENZC20ItQQaF2v7EJh1doAOk+NvUQ60XYmqK/dhNniTRGXhBNssF/LE1iYxIThNYNdww1B8cBjjjAUMpC8gyv6AOudhXOereJYzj+Ploi7xxs/djvOFS+TazJPu/ajS/1mHksNKMo/cY8N19heFWAN5ajFJ1S/gEhvkGej94v5/PsrXVsdpyckaJNJCGuh3FSOkVU7/YPU1M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(261022105027099003)(260925022911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i7QStLIXGEGeap3GBO0JGkQcZnIGE2mg6v7PUMOxL/wID+3OdwZrCE2YRBEG?=
 =?us-ascii?Q?xKSCfblxTA2TPu0Mt8Sv9BYeyFjsg7Jnuor1V43eJYlEqCbyVdcq+dv5roTr?=
 =?us-ascii?Q?dKvgUHSyBkpDZVrgzdjFyFQ0Tqe8jf/2ZRIeA/y7yaLgYw4lagLFmYe9U0tJ?=
 =?us-ascii?Q?k9OGpAfl/Fq5eq17R/d/idkrf2txDb18HoYHn1o4QRqxR04u/Bfih/vcxAws?=
 =?us-ascii?Q?Uz6EsubMNM6m8Uv8X1OU8LJUygInlIjam8imRQFsA0Ht6pyG4TuERfDLyKSR?=
 =?us-ascii?Q?wl7c6nEJ9MwAUcSDLv23Z2wHvGcVWnriNUvh6YjuoBw8Li3w3WiniBErlZqF?=
 =?us-ascii?Q?aQOKC6NeVHRSS7LBp2nByJ/x35XFUYYE3hzRrltW7IqKS3MtjsgtnEiNOq7p?=
 =?us-ascii?Q?aUZ7SiQQhPdifAMx4SnWUASvU/gUbkjULku1p4+5pwW8bSo0fQq0wrAYmRDZ?=
 =?us-ascii?Q?3yhRGxKhS96/ZEv/CUx8EAv+IUHlb6qwvtAuAbr9VD5JXiY07VQFpVCBEt3z?=
 =?us-ascii?Q?o7hXRu9wnjZcKiqrGpR3qyg2R2qwv1I+s7hyyQuo5iMB+60dqg2odV8WdVI+?=
 =?us-ascii?Q?BsLyl5hQnZfT0tqy+Qqdf0fEr4kUf3TE18zVbIJZq2BGU9p8LuWuOeApG6FQ?=
 =?us-ascii?Q?eJZbAwqKgf1jd1VauNqGq0sCiv0sebMJ63alEqS2ZT7ZOQl42MjefRocy373?=
 =?us-ascii?Q?Bvx4sZkRggCY5C46rGjspk5c0tC+KhnILaarEvwHjYIvMJ+wbS/B+whlC7zl?=
 =?us-ascii?Q?djrYWWwzVBpA0Dgj6xcHL7btQNQ1Eygv45TCimPwj9enyWuYzYfruUoAPq8d?=
 =?us-ascii?Q?RvMRZPThLglHeWYSGYBrPtdcUQqIQq6VaOZo9WYhZKnaF6VhvNSQQgxCq5Gb?=
 =?us-ascii?Q?VY11Ho5nWSEAHwqaPOpB7gKaXpnJErr+I9H7ZxZenAGDsbt757g3BV6kqTs0?=
 =?us-ascii?Q?nQs+KVbDveITJPt+bYY+mH3/yHGtOzmym7DyWA7/N21teZF2pjJ49pZj7ebW?=
 =?us-ascii?Q?Jp3w8wMObtm2ooDZWMxnzmC79Wvl4hIp+SCUTvIrj5dUo1sgf2BQHrqztyjQ?=
 =?us-ascii?Q?uJMj3oJerryJ4zdCM92mn8gSkSmBxeskEWsM6FdI2HcIAKVexwsvoFFTYGL4?=
 =?us-ascii?Q?bPYv780eJSEazDaEoxnayLtMai1xtdei6+5DldVqsB1vo3+qXMXdJdsJPOvT?=
 =?us-ascii?Q?KPxgEjOUn29m/1toyLF6BZHW9q0yaqbUCGcrgrqgNMm0HYaiVj4t+Rn7br1D?=
 =?us-ascii?Q?RcdHLbAUXLunyb4X3UXXukrhb9KgldR/VCyASYaEi6dRV+TCgBcRPAowQ/UY?=
 =?us-ascii?Q?Nkvvju4okzmy1NRUK12DUb0S7G9aHU7Hhjzz4OMi7yeQuYbDAtP0BQ+yUdbb?=
 =?us-ascii?Q?JeC5RMkzxwcBUuK8iLtU/5cg/6cLHxykbviFrVykVIOyixr+1ZqcPZvRsG/8?=
 =?us-ascii?Q?ENZF4QcrskoLDfVi26ZF4QC3enbNlyz4yTjDvlPHILzxB2D3oio6W+dhS+CR?=
 =?us-ascii?Q?8HGVGZZMizJMRcI9a1rZ25JG9qajjjJbZdl6jOFiZPfj8xy+xOVv7vAvTsQc?=
 =?us-ascii?Q?i44LjXhuXz3gioDWBJNev5c3rGJ+CFQLFOp+RIUTc3dP0WmcVT0bz9KJuViJ?=
 =?us-ascii?Q?XcqhbLNZHhS9s6nG9NIzFDOMuz//fEs1iZYGqZ4dtN6IK+mg6gVMsYfjv4rE?=
 =?us-ascii?Q?4ee2MUomKt1GBxWGSNNg1QkW23RRr4q3t4sUoFLnIlj1b6gC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3462f89-7faf-451c-14f6-08df5a8b79c8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:12:00.1759
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WAu/7aZL6G+Schr7W7rVgk2HmKSi1t0vKmKbEXuL9CBAAxHfk9LonyjAO50C1kB3hDbkNt6F/ypTMo7u3qIYJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9205

On Tue, Dec 15, 2026 at 08:05:02AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> 
> Does the IPv6 nexthop group replace path still blackhole superseded
> per-CPU dsts the old way?
> 
> An RTM_NEWNEXTHOP request with NLM_F_REPLACE goes through
> replace_nexthop(), which calls nh_rt_cache_flush(). That function bumps
> the IPv6 genid. It then releases the per-CPU dsts of every AF_INET6
> member of the old group, including members that stay in the new group:
> 
> net/ipv4/nexthop.c:nh_rt_cache_flush() {
>     ...
> 	nhg = rtnl_dereference(replaced_nh->nh_grp);
> 	for (i = 0; i < nhg->num_nh; i++) {
> 		...
> 		if (nhi->family == AF_INET6)
> 			fib6_nh_release_dsts(&nhi->fib6_nh);
> 	}
> }
> 
> fib6_nh_release_dsts() still does this:
> 
> net/ipv6/route.c:fib6_nh_release_dsts() {
>     ...
> 		pcpu_rt = xchg(ppcpu_rt, NULL);
> 		if (pcpu_rt) {
> 			dst_dev_put(&pcpu_rt->dst);
> 			dst_release(&pcpu_rt->dst);
> 		}
>     ...
> }
> 
> These dsts are removed from their slots before a later lookup can reach
> rt6_get_pcpu_route(), so the new retirement code never runs for them.
> 
> Some holders may still have one of these dsts: a socket, a tunnel
> dst_cache, an xfrm bundle, or an skb in flight (an NFQUEUE reinjection or
> async crypto). Their packets would then be discarded through
> blackhole_netdev, which is the failure the commit message describes.
> 
> Could fib6_nh_release_dsts() use the same retirement sequence? That means
> clearing and releasing rt->from, calling rt6_uncached_list_add(), then
> calling dst_release(). It would still drop the fib6_info references that
> nh_rt_cache_flush() is concerned about. On unregister,
> rt6_uncached_list_flush_dev() would detach the dst from the device.

Addressed in the cover letter [1]:

"fib6_nh_release_dsts keeps detaching the per-CPU dsts of the members of
a replaced nexthop group with dst_dev_put. Moving them to the uncached
list there is left for a follow-up, as its teardown caller has to keep
detaching them."

[1] https://lore.kernel.org/netdev/cover.1796977900.git.ralf@mandelbit.com/
