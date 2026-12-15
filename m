Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324715;
	b=EkYYgD9DYAPJ8gJasaDLynZOn7sEXERAiqi7d45YJykLKSCDXfwCB6uDQ0Y/l4/kJJht
	 dLK8zIsQsGRd8N8XFrri/gXkkqN5nVe15v7GuJSUmW+GnPyj1qfEUKYYF+fyn2McdKa3r
	 eIEGH9queRzp//DopMzIU7k1fK5fX47Aah/YpeK0Bh8JfjdtvKvfePHh6GVJPHn71g0t6
	 C3OJ9bhf6NVg3VTQDZw1vg6Ci8UWzPhHitpWNVQXrzx+335r69HI7EZ6lk7orPdArE3Bf
	 3nGg18Xo8AJl66UzIEPYLQdbQy3S1riWIp+kE31ezUChUzPQ4PZUHAUuaq5tV4CYEmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324715;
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
	bh=T0GfMRiBE0BTENfWcl2uGTNDLpm+YK/QW3mlGq+cV/8=;
	b=bspaVCL80QaLEjf92KwkAemvtg6FX+RAZHQeE1nXunxm5+HmZAnHjb2Rxh7brbHAmyBn
	 +winhf1r2UxwB/esmRnnvHZ+xkPbIkd6jiTg/ukNsAfcub+EQjgOlUWU3DlXvh1JLFUR5
	 krEyYv3yZQYCV60SB56sr4R4v/7V2fuw/vxqKihpe307vHOlmp07O/894YD9lqihcUpbc
	 AdgfTxa0hxNQSiLMv78KO49/Lko1FGMJEUkObhha5bf3diQ1VXABDLhbqFR/PX9tk+Cgc
	 DYWdp5LoQqQiZ04pn0una+DhGQFBGftkTa//S82p2QwuxY+RP55pkRkcspawO1OI3rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUrXolOx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012007.outbound.protection.outlook.com [52.101.48.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61A7606A31D;
	Tue, 15 Dec 2026 08:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUrXolOx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i1AqmQvRAwQzGMYLA629kW5fIyJzGhLbiuKOD6hpgt3cTexY+D9qOpu4YYn+rQn3gVQg7a15L85s7AbPDJMPR3YEsU0KnLa0a9/q9MzRPW95xEbm43Aaf9bWAvEwjXtmHg55gKcTCA8IoJCiOKT5D6qEyL1WtS8nJnvJJ0ZOGZRRlHtWVyYEmAwBuualvlEzeZTu3XgWdtiODeRtRpzGnE38gYGwAI10UhmiY5JZkRaoNUiHh3oGkbYzmhusKWthqEOCG0HRUtgaJLVh7+b4fDpPcRfJ1xnHCOK4OdhhzfZxM0KIquDOEcd1aEVvM8th6aUDx/NOgf3gUwOF1/1ohg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T0GfMRiBE0BTENfWcl2uGTNDLpm+YK/QW3mlGq+cV/8=;
 b=ClDFotoSWQRD7qdWzAybWsvlWp5Kuo/j6HrB4mTtypdbx+92z7VUDPcjw7iHx+Upj2hQQ1S/GU5XMxfre65gGTiOzIenUJQHdW1phgz3vA42t28Zlt8tpk+15/7APvdirvYTumhud8OhnBeLXJcSVtz0ai7V7TM0VAtc+x2Zo4NZxWYao/nr2j7hVB8erH+R4ry+pbz+oNMbaaNdzSDaPnWRM42rDmC3xEar1Mt97b4vrwy6mYs2P0quGZv6Vl81dfr9B9fk6iyd5XdRheZwUj//QCLy3wpGJndhulGy9Q2XWXw/wsYfhtI8Ho2bcHoIQmLkLrZiGBJbeN3gdm7y8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T0GfMRiBE0BTENfWcl2uGTNDLpm+YK/QW3mlGq+cV/8=;
 b=sUrXolOxHCGR24YFaLaI5IqJvmpFRC9mP57x1Grzxzi/vTh5VuWnnFAySiIrzCdydkT1+3H+fH9cEL3I6ec4OXY8gG/WrojhWh/NiuLK73CcUfUnpyMVwTB9Po1xQwKYUmSMApnchYveI3DRCVeueh5HS2U5hkKv/yJUezKKFfj96l7EuHC3wW3Eta2x0Me8QWB5WIZUNvsleUV/iFYLrwjBSPaUAMjZgf2s2xQW2a27yB0hI88nIUYCHPAk8kVnfuT0EkVe/+/gjdzXE1bR0es66/RnDxolXxCN5t9cge2hO/rCXMe5894+vXOEi14l+6kG6B3R5+C/2eJm9XIauQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA9PR12MB407125.namprd12.prod.outlook.com (2603:10b6:806:a6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 08:51:52 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:51:52 +0000
Date: Tue, 15 Dec 2026 10:51:43 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org, ralf@mandelbit.com
Cc: ralf@mandelbit.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linux-kernel@vger.kernel.org, antonio@mandelbit.com,
	dahern@nvidia.com, andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next v3 2/4] ipv6: check nexthop-object dsts under
 RCU and require their route
Message-ID: <20261215085143.GA1449774@shredder>
References: <369e06d51f803dcc77718bd6c298ab4edc1a0c7c.1796977900.git.ralf@mandelbit.com>
 <179732189987.3136.11351427959124798865@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179732189987.3136.11351427959124798865@kernel.org>
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA9PR12MB407125:EE_
X-MS-Office365-Filtering-Correlation-Id: e2d5a40f-9863-4635-3190-08df5a88a99b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	h/CwgDES9/NnJP1E8YnEiQW4TFoG3ApVHcEFQkz/vNEW8GG8y+ONdiBueSTBQtohpbSQuaCK8Vks1YUcpgSP/kjFISrtk62EVIjBlLUx17aL6v/0ywAy5B22csovt7qsOxY1U/ABlEc3OeQ9NVEPHL/vVXqNBAoBREGbzKkQhRTVaSNRcnE2Gu7iOIii9zIoS2tY386KfGgT6TjdftKW10YRW5u5UPVj+r74qiz52lqg5L9NknKA36nTso1hQ1mCEFNof6pWuJ41mVaNwWI4fXeo5vMRJZ1xLFgSdjNhDI7gR8CEszXLb4AiZJRSLJHqYTILyYorQ8IS7Zg3QzGY5Yg2aFz8Wd6uxvVDsvRsVxTfL6NPGXgHfFGzYs8J3OQOyzaiJabE92faV31SiyTPjQ/2mQu2U0LClXIx8wrAvzVm8RfQSDxEeDzG09e7J4dI8jOGYZH82PZicUmTmZ4+DXYR7aZZaLbOkgF0UyhR3VNs4x/VzNCQSZx6jiemvSR5McEoGRD7+06tlgcJKgAfevKgXstE+rIleuvdHw7t+t5CFPuS6G1zhEVcUXglf/futRYeyeaef7PZaEOjKcolTCXpvcxjgrk0Fx7IjOCwxYLbROZJr9BLKa10UVHUlWTT78CuQMUHTNzz2r2IiAC61Uywd7RrulE9TJKaW9VuPHM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Prr9a/zhMY/GoLtC6AzhN+nXf2dctIdCdwCUokH855LZdK5TB/TvmELj1Qv+?=
 =?us-ascii?Q?pmjjt5Ih8YHxTK6meY9KTU8/cDQRbbuMJfeeUsiuGxAAFphGQGvscYCvl7uo?=
 =?us-ascii?Q?d3jfe8wiqQFfgqusEFQCLgrPpG6cx+z42FUSIw/vdpJV6DwLvesOzLH/dHD7?=
 =?us-ascii?Q?JykauAHmguYj9GnY0qVUekogFG6eYLlIRFFS+uICJvLMizTXl8PT0BpttPrA?=
 =?us-ascii?Q?PBp4o7ayImP0qyhK+XnvsqUXZCqj1N9Y8N12qbkf3HRvPsCdHyiUnzljYE9u?=
 =?us-ascii?Q?2JxxiPicS+XHbJNwmjBetcuJn2BB/y5Oxl3ay06jYn+zNaHjt9mNoIrXr/jn?=
 =?us-ascii?Q?mA/xRmQPSZC80NA7ljr7/LUHPCh+ZJhID8/1F/iuAlPk9nkrBVAFRvI+MxRa?=
 =?us-ascii?Q?FJBa4kL+Z/vmoDT8U0lfMQBG5VX8jB7oGl7lD0R1YC7T9RVPRCnEdroogTpd?=
 =?us-ascii?Q?VBGm7r53VjM243bRTmlOqbNQyxFEDmW800eaNnrTuJYOHFKgXlx2V9RqFDz+?=
 =?us-ascii?Q?iRZehgBO1bFjQpVqQHVjmFKUUqN3TsYZG7iQCrXzY+TH0cE2/6ejaYP9EiSh?=
 =?us-ascii?Q?idf8jObtMF00lEoXDq9jJrNfl2E7wc6buhLa4OsfHN32IiYohCI3N4SAZfcU?=
 =?us-ascii?Q?saemV+tTMS4jj0jZedAJYLnyAioxDwBSWvpjjZJNkQHWxNwwWwxXhQEsavtm?=
 =?us-ascii?Q?mV5sk+pk6W9r54ly0hj69i71RfjMsfnGQ0o/fuxJcAaXc55xYNBpzGycOxcU?=
 =?us-ascii?Q?uFp5gYQbdD55XGHF7v4yDYVaqkoJ3v/R1jHeaG8ms+T/LBm2uWDjf8+RwIdI?=
 =?us-ascii?Q?DF2xFBbWsjVvIGYmjrhyngDJPGfgeDULTQTjOp3mdxiuhDK/C7k1lmh9Qv8A?=
 =?us-ascii?Q?LhdqXU42WcPky73zPOWcJNy8cIjUVvwFuhmjSHS13AVhcOH96KjFBhnsVMcu?=
 =?us-ascii?Q?JjPNxl/W5rdDPuo5v9cSbjWNSR+HeGS+tGNs6oEDJ1/mGGDIMAlNv43uYUiX?=
 =?us-ascii?Q?FAJnqMl5mDDDzfnfDyuQLE7bUpEIAdt0BpDNkKAaXdSjul8ShenC75sjN3lm?=
 =?us-ascii?Q?g8Ax03j+NIUae/bXs/0JX4yL85IGsIvrlSppAzcusYj2xksCSbkqRrrBlK2K?=
 =?us-ascii?Q?lzD/zW5bdujBDxI/d9Ue5F5XLJs4aKlK+j5h3w/UhYm6jSENITASsy2Uys4u?=
 =?us-ascii?Q?GgxgQ5YAoTHvAyVoW8KxhXu/ZMYNEPtLx04LEXPdn9sfLlTu0MSC1FV+yewm?=
 =?us-ascii?Q?7qM+OVpM5cyETuSRvtGSkzOJw/lsyd5CBRJ3nZdCLwHIXd+wdAg2rLxH864X?=
 =?us-ascii?Q?unArjwG9Ts5ssP1s4PloTHUPTdutstqS83jsSLiZHpSQi2bJNFDlX+W7x+6w?=
 =?us-ascii?Q?oeuJKsek/dThh7qe19fa1eCOVRexbPNfes2Nh9br8jXfk5DD2zl3Iz5Jt1kW?=
 =?us-ascii?Q?+Qe8T2XpVygjVy8Enxk3+9m6dEpS9WWbt82DZ4oZdNPfYcytJKYZnPZMUIB2?=
 =?us-ascii?Q?eMyTVMfhIUoY1ViQ4lJW+rarVuJTgPe9nFSbpLUwQ9Lu7eIg9cd/ckwMvzp8?=
 =?us-ascii?Q?NEux1Cu5D6Vk2axSMGDMYW+1jXeLaRjNnpdWKmft/Na+c6Hd3R7ghgyhrzlb?=
 =?us-ascii?Q?g+vZbrtE8TYQVAYrFUN07MyAnK2b1iMOvd8pWGyk1bELF9mtN6YSddjcg6Fx?=
 =?us-ascii?Q?onOX4DPL3rsjMGvb6fdhtYkjMi63d63CjmykiCpb35b1arZY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2d5a40f-9863-4635-3190-08df5a88a99b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:51:51.9971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ccvUqcZRegQ15JLV2tbza2xP7GijaolybLbndC7NXnztQwy7Cn9ou647iuX796g5I+HsIXmDRHWmBDvybj+onQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB407125

On Tue, Dec 15, 2026 at 08:04:59AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does the rt->from check cover deleting a route that did not create the
> shared per-CPU dst?
> 
> With nexthop objects, the per-CPU slot belongs to the nexthop's fib6_nh,
> and every fib6_info that uses that nexthop shares it.
> rt6_get_pcpu_route() returns whatever is in the slot and never compares
> pcpu_rt->from with res->f6i:

This is well-known.

> 
> net/ipv6/route.c:rt6_get_pcpu_route() {
>     ...
> 	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);
> 
> 	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
>     ...
> }
> 
> So a lookup that matches route B can return a dst whose from is route A.
> 
> When B is deleted, __fib6_drop_pcpu_from() clears from only if it
> matches the deleted route:
> 
> net/ipv6/ip6_fib.c:__fib6_drop_pcpu_from() {
>     ...
> 		if (pcpu_rt && rcu_access_pointer(pcpu_rt->from) == match) {
>     ...
> }
> 
> The fib6_del()->fib6_del_route()->fib6_purge_rt() path never calls
> fib6_new_sernum(), so net->ipv6.fib6_sernum does not advance. obsolete
> also stays at DST_OBSOLETE_FORCE_CHK. As a result, rt6_is_valid() keeps
> returning true for sockets that were using route B.
> 
> Here is an example. Routes 2001:db8:1::/64 (A) and 2001:db8:2::/64 (B)
> both use nhid 100:
> 
>   1. A lookup for A creates the per-CPU dst with from = A.
>   2. On the same CPU, a TCP socket connects to 2001:db8:2::1 and caches
>      that dst.
>   3. "ip -6 route del 2001:db8:2::/64" runs.
> 
> After step 3 the socket keeps sending through nexthop 100. It stops only
> when some unrelated FIB change bumps the netns generation. No later patch
> in the series appears to change this.

OK, but this is pre-existing and the patch doesn't make it worse.

> 
> The commit message describes this class of problem:
> 
>     Ignoring rt->from lets the dst validate after its route is gone.
>     Deleting the route clears rt->from but does not advance the generation
>     the dst is compared with, so its holders keep using it, and the dst
>     stays in the per-CPU slot of the nexthop, which other routes may share.
> 
> A dst records only one route, so can a non-NULL check on rt->from close
> the shared case? Would deleting a nexthop-object route need to advance
> the generation instead, similar to how IPv4 flushes rt_genid in
> fib_table_delete()?

Ralf, please look into submitting something like the below as a
follow-up:

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 7a13e813ea44..9215faf5f8c8 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2079,6 +2079,9 @@ static void fib6_del_route(struct fib6_table *table, struct fib6_node *fn,
 		fn = fib6_repair_tree(net, table, fn);
 	}
 
+	if (rt->nh)
+		fib6_new_sernum(net);
+
 	fib6_purge_rt(rt, fn, net);
 
 	if (!info->skip_notify_kernel) {

