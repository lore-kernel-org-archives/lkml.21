Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727470;
	b=CQWMiQe0skyjC0r/SzjEUMJ2Ww0SGuQNqlB5owOA5cuiuLSIeYoX4zskSaTz2QS1ePrB
	 QYzUZokiJJ/NJAIWAaTAQeOpjEZKsgWHRU9VXcoUO6S2YeO/zczrGrOhKn0Kh1aC5/d6g
	 iZh3KFI+zp6TpXfCFogOg/PV+VRwbWwHLYcaHF4T3fSh2kcORxA8dqDCv8WLe33ssLGqC
	 lXjo9SYF/XI0QRvO3G529YDm4U25M5scFZzVD0nsGAN1zECLS4Z5ZnojXmqnpu/KMEAP7
	 hrkGoWunLLFjFWDN6O95iVetrfnXGt4F9gqR1gqIl7WIr7INdM1ZEVBybAg/mpOyKhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727470;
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
	bh=eiichCpFEufgtsRX6Cpr0Qu2aG8hhO7OLkFNk4UaSV8=;
	b=3Fxa9OSMujbLgyVXKWR3TknkVWICIKk1Po0nisbC7JV4D1AbfcfGiA/IvJFaYgmd2wpU
	 QisieVYx99pRDD95oKKetMh9z/Vkx88z6QwFtbR1Y95PvKi4hfAsZNwXHzlv+5nw+ueeW
	 qWJzoa2KcDG77HFOpLWz6ao6/DbjLrGiEDaqfzMzhgA5gvAaaU2UpObnk4223qibsl9xY
	 BjrRgztlc/o4y7Tjx0YAbqWf/1+ahnA5u7HzJaALo7gneTf1cdupJ+wIiNHbK8JfiNqq0
	 becFyiuT9ACM8Nf0KXeGIaUAAuVaHUM0vsSQG69xx+e7fcjOab82OlK8p9zicdLFaGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d4uNyR6w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.4
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010004.outbound.protection.outlook.com [52.101.61.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DD5606A31D;
	Tue,  8 Dec 2026 10:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d4uNyR6w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbBX8iyVqbZxbf/g+hVYFHG3BRy83fihPAQzXEGy+8bbd03yWF7QRkammZOI7AMEq/XIi2xx0jg11YlvXaRZT+tTluwMnmeFekthQxBT5ccz4Ve/M4zcoUFXRucLya+61GUFE2aMkX/C2hWvWpdv3ErjLUH0zwEwPT4dr0ZmFx29JhkJnG7X1c2uw2/gYd1YnZ3cu8zNoaT7Npc6yi58T/nLscmj7bVbZthQ7Zom6T8U6XxTvMIk+zsBndA4MM/okZcKqoAVanvpqkjWzrBQ1p19FRs9f9QGiAX4DsQdjzJVMYit5mYVCtUdbslkYw2lTeUz+hNpXOwnoTuayaEnCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eiichCpFEufgtsRX6Cpr0Qu2aG8hhO7OLkFNk4UaSV8=;
 b=m4JlyfSiNaTWVoJQnhEkbnKRzfSlzGT3ZAy3JuJOMWniAB2OBMU6q/yFPb+fVeBxzr6/iKsH+S9U6jt1GetkORRAJW4HCKAb5tz3nQKB5XrlZjB//lTKNl0MPFGP8TJUDhGpHYzF2r59rOQ0m6hLCNgP30HmYklqux61uy1U98wRCORfdJAfGoa3PefJFjh47u7SnxoUdB/fWiMk1ZwZg8UbA8qAjkamBp3alAGI4R2LYdEDZPM34jWV/hKH7NF4Vmcmh7ADU5PEkPZ+0n+wsVZOeQaS4Y7gZGAS7J2fcq/UH5BqOYH9KJniAJZgBMI4gDlX7yvc58Gc4q3AYJfdSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eiichCpFEufgtsRX6Cpr0Qu2aG8hhO7OLkFNk4UaSV8=;
 b=d4uNyR6w6s3GJYONdXXXU8H0lFXJ1Gl5nqCtwkjIZYBe4au6cFKPOGzoy/Aom+hZcCAGmfI9D3gCXjuZUJXK+lP5vymko1hp4EIdrsY9nwVVYDKNSU04/fzrUMjphlxp9ifIm0V1Ovg32F8OABgJCZ6IH5Rnfu1ucR/dZUxQ+1vIpwKPJJkkAKdi8f+PuSsO3Wbg2v4tdUHjVTaaeD50HDU9bgUjd4MR76rqJN956DYkXsQWHyl/pbB4qIfQOi6KDfSCsWflFeicxwrlDp/drmeBf/X7evdHriIlJQNDKBzk6oAg8M/NUIkGYZwKij0LElrKFb0t9AemyZStNEba4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB6640.namprd12.prod.outlook.com (2603:10b6:8:8f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:57:45 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:57:44 +0000
Date: Tue, 8 Dec 2026 12:57:34 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH net-next 1/2] ipv6: stamp the default route node with a
 fresh serial on link failure
Message-ID: <20261208105734.GB919883@shredder>
References: <cover.1796382778.git.ralf@mandelbit.com>
 <9b0213020e4e2965acea95513181eba738a54a38.1796382778.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b0213020e4e2965acea95513181eba738a54a38.1796382778.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB6640:EE_
X-MS-Office365-Filtering-Correlation-Id: 5835beae-6489-476e-b40a-08df551a161e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	/k4leKtJ3cO+VzF/pmlyw+taFoaH36Lc7dCiQISr/ZSpHnj3wThBjla3JmT0qyEbhYUnZoykoGv0QyE08E/4+wlRvMN04e4ujD92UrTVB1M8Jl/RrIEQtc3t2zakwFoAzxJuHL4eh1WVwjKZUZyeB4f7LWrwgDYWZ+y64Yqeb0FCZiF4KGAB0je7yy3UxFVMNC/DxAsCA3kkq8guG9WROqxHprSlXODZCddTUUWCOsPqS5urOlyVuPGsCZpN8+bNdgJfucewmMSHAHDZnnQAptNHRyeNlQKwTVrvvHSpxmZpQ7e37djzW9Lw+3l0cLbSSRa4Fr8X+5NVigRtzdRG1r5sXaW5twTAj2Bgpj7OOANJbGaJfukUpt85mZ4L/FUKdyt9EBJ4/wUsWngQYVS3YgcANcUpeNnO097Ya4mu6Js9bbbaHrDmE0VBymnC/dKbnAWpqygCEUpukNvnc7JkMKDDJllnW7l0mCLP65wFnAD4RcR9nZ/dmby3TjMIFy3ZNDIb9nRSuL4eEkSZbonXJixd8bSPcbhLpyvw2vpWoV4KyIZqgtTQIVulsbKqHjC7VPRsuGONqNz805R/AemRKYAg4QDXW7PMtH5tC7bSDIVJH0g4FxF91obOIGr+adxZVy3oj0CB+Sw8PgSAjK2eKv/MWtE3dW18VAIimQn6UgI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?knJ0VOJIS0EBi9zjpHIQVh7wDQhmWlKEBrgaA9kPdZmy86bhAhqK31+1+wCA?=
 =?us-ascii?Q?V6BKWumrmIPlMa3hQyo8FpoKec9quXbJHGH1mBGDBm28ACHykzOqEIC92qdp?=
 =?us-ascii?Q?MhFn4eJDMWH+IZFBBCRBKlXBQsZ+wmiPeQr6Ex+JeE6lILpzdxUHBJacdEMy?=
 =?us-ascii?Q?xiSVRdHNfJzd/RCzoibTIpOhLul2EMYjdgD+U+7IG6RD45bBazzr1nggX8ub?=
 =?us-ascii?Q?lWdmjD/49kJplVcjHfspPE4sfKZlI/8umFttXR1J/RylgXsJYbYIngpovhPM?=
 =?us-ascii?Q?sXCsfSx33yH73FDkEDQHpLQaWpzHYFUxe7AhzlfKaMbNHSDW5taxTbfuHVGx?=
 =?us-ascii?Q?XB5MlLCvqOiz+snpb/a13Ew9Hr/+Y67sfeFTP7rvolbUuhiZYwMG5U8aQfcE?=
 =?us-ascii?Q?ITNp8x2KcuiA3udjvorKLjio+1CLD0vtify6KbMnYyUjz+Y8QAZ+yUb4v4C8?=
 =?us-ascii?Q?YMl2x2B1qdhT7lQxLlT9kA01TmE0KDtdpMaEijP+sGVEtSJpz++NV6ZEv9OR?=
 =?us-ascii?Q?yMCe1m5b7s1qARVEzskfOmUn01Yoc9oU5Yae/aFdTBeySM5lxGA09nMkxKOE?=
 =?us-ascii?Q?nftO0J0zlUR/BzLIsFQKBS/Brd/EFGaRsK1Gc+U5crDpCOLzQ08WNLf7tWGj?=
 =?us-ascii?Q?iyEs1xKGvizdvvSk+Sw3Zrjs6D00EZu9B5MXh4pmt7teXDG2ycC759P/CmmU?=
 =?us-ascii?Q?5USMK7fN6+eedaOOQXP55+6a0jdx9urqKKr9wK6d1MlJ3jXpfs40bqWr1VYK?=
 =?us-ascii?Q?PtFxMs1z9r6opgMTBTM5AOGU1iD0arn/W7DkbNEbIPbX+W3tDrTGoa+EikZq?=
 =?us-ascii?Q?hpzfJHkjhVpxqlI2WH8pagjDJGmL2yb6cei79FV5Q6YMzKfb4ujnQ3Af2v64?=
 =?us-ascii?Q?z/+fs90vDJ+snpVOWsY96FVKMv2qbjL7hFwAN3+fqzTSREg3uiScwa+cnZqy?=
 =?us-ascii?Q?ngd78Wp3CWlYUrGO3Ky1qW7NTikllz7TZqPQ3UQV++2k9+KZ/WPHQa/+P/wB?=
 =?us-ascii?Q?3UwZot+Ov0BqbWIBHE1xPqe/91i6lj3Ur9nJr2HxssahwkxLLMj745BulWHY?=
 =?us-ascii?Q?y1UxzH4E4uFXS7nEBhNWrunKsArBhAKjO/Cv1PS7asiKefeRqh42UrRlGvo9?=
 =?us-ascii?Q?gBPK5K/ivaz4sLV+Bhj5ix+ffT8aT8c9fM06hCNS7hsxL7PSPOZYY8Aj3cTX?=
 =?us-ascii?Q?U8h+jS2eKuj7V0wN7X4Wu5wgYb+rHD6pal9DqxFKHHaVU0C+vCQNofPsNKq9?=
 =?us-ascii?Q?Gg2OvA7IYnrjadIHPW2GM8ZkDHOyVaScu64919uH9uifwu5A643WRlbIQpdM?=
 =?us-ascii?Q?pb3GNH2PIC25j8seR/R8Rnn0yrcYccMoqZrnP+FkSWFIYNWnxpeFWnT5e2NC?=
 =?us-ascii?Q?OH5lGINvE9a9E21qcKUftv5ie1L148QMkjEF2hLrND5z2303IdEXBUxngi23?=
 =?us-ascii?Q?yOY7FcmnIGFFZ556uVTTRPGjZapefC5H985UAdEtPeCzoxnTfq/P5VUrZF1m?=
 =?us-ascii?Q?0npec2KBMH/uC/QGxVhkNaysWFWnRxUzFj8mvALiMBAJHAv3q0jCF+9tvlls?=
 =?us-ascii?Q?d3HewMIM4c028YjIrQDXn5omIW7FomeSKEU21+XHUvAM8Xv8jlQBdvprdgFG?=
 =?us-ascii?Q?HlivqMg9JikCehPssM44d4/sVwnxgd4hxc7wcDQNlhoerwuFbpkEFBBgfrv1?=
 =?us-ascii?Q?0iOmGSem2+hOxCCAt12GCe6YZ4qfZr3KuWB79QZDfitYhaRT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5835beae-6489-476e-b40a-08df551a161e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:57:43.9975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sKoL2w0dCZOBGb0+zkpAlBoYv+4oMMFYa1EAOkyejlDsB1feiyJjJNPmP2AWlaSQ8VOkjYT5XgkEEA8d9D7HNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6640

On Fri, Dec 04, 2026 at 12:28:03PM +0100, Ralf Lici wrote:
> ip6_link_failure invalidates the cached dsts of an RTF_DEFAULT route by
> writing -1 into the node's fn_sernum. Once the node already holds -1,
> another link failure leaves the serial unchanged, so dsts cached with
> that cookie can survive subsequent failures. The assignment also leaves
> net->ipv6.fib6_sernum unchanged, and -1 is outside the range that
> fib6_new_sernum allocates from, so the serial cannot be ordered against
> the namespace generation.
> 
> Use fib6_update_sernum under tb6_lock to allocate and stamp a fresh
> serial instead.
> 
> Advancing the namespace generation also invalidates unrelated dsts using
> nexthop objects, which are validated against that generation. This
> happens once per ip6_link_failure call: once per queued skb when the
> neighbour of the default router fails, and once per packet on the
> tunnel transmit error paths that call dst_link_failure, some of which a
> remote host can trigger with ICMP errors. These are error paths and add
> no cost to the fast path.
> 
> This is a preparation for validating dsts by comparing serials by age,
> which needs every node serial to come from fib6_new_sernum.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>
> ---
>  net/ipv6/route.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index d3c77941d2cf..b641df277483 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1532,9 +1532,11 @@ static struct rt6_info *rt6_make_pcpu_route(struct net *net,
>   */
>  static DEFINE_SPINLOCK(rt6_exception_lock);
>  
> -/* Exceptions are accounted to the netns their dst was allocated in.
> - * Unlike dev_net(dst->dev), it does not change when the device moves to
> - * another netns or when dst_dev_put() points the dst to blackhole_netdev.
> +/* Return the netns the dst was allocated in, which owns the fib6 table of
> + * its route. Exceptions are accounted to it, and ip6_link_failure advances
> + * its generation. Unlike dev_net(dst->dev), it does not change when the
> + * device moves to another netns or when dst_dev_put() points the dst to
> + * blackhole_netdev.
>   */
>  static struct net *rt6_exception_net(const struct rt6_info *rt)
>  {
> @@ -2874,13 +2876,13 @@ static void ip6_link_failure(struct sk_buff *skb)
>  			rt6_remove_exception_rt(rt);
>  		} else {
>  			struct fib6_info *from;
> -			struct fib6_node *fn;
>  
>  			from = rcu_dereference(rt->from);
> -			if (from) {
> -				fn = rcu_dereference(from->fib6_node);
> -				if (fn && (rt->rt6i_flags & RTF_DEFAULT))
> -					WRITE_ONCE(fn->fn_sernum, -1);
> +			if (from && from->fib6_table &&

Nit: No need to test for 'from->fib6_table'. It's always initialized
before the FIB entry is published and never cleared.

> +			    (rt->rt6i_flags & RTF_DEFAULT)) {
> +				spin_lock_bh(&from->fib6_table->tb6_lock);
> +				fib6_update_sernum(rt6_exception_net(rt), from);
> +				spin_unlock_bh(&from->fib6_table->tb6_lock);
>  			}
>  		}
>  		rcu_read_unlock();
> -- 
> 2.56.1
> 
