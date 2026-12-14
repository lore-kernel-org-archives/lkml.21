Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250686;
	b=C03HxyoGiGL8EBYS8/g5o9T2BFqVVqU9g8Yp9+KgyqCvrGEkALOSQKsih7ndiFolHMOP
	 1AuatR3WyU1NfITYvrs53bg1kSJJ8It0vQAMeLudrNBSjVuyc2i8+Y1+lyAcfdh+Adx2v
	 Axxag3qC5zIUXl4HYSJXlEl7mKBKiEc3QTyJpGj/wKaWMaOE2h04SlvDI4MRabYbPjmvN
	 DtcG8AkhGH1n14EkF+oCwgXiOmbwzys4yA4NCEyj6mw9VCc/X7e8fTmhOQK7R7yLNz6Yg
	 9G4KJiIkZRuUhq9kDD0gGCHbU7j3v55BS8EN9lLkWbJQ6f9/bLalelsu01Vn4aNIIwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250686;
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
	bh=Xc8TkVyfwz9dJj5uwUjiJGyZX5J0B4DnnG+3OVQLmkA=;
	b=R87DSpvdrXs1HN0/8KrfD38t6vRXLzhHpYXKhJNjTNXZiRhV7srBOrj4j1aYXVit5GwL
	 W10thUhvCR38HGtAwkSW5CsR3/+Xwyv9FDYnC7YiqUfL6zaiuRtMc4SK6rxtB2I9da14W
	 2SW172yqbwwdrJdW9u1GTj8J0sM741z15oQG+xTlGfNATIazIX/mue/8dfWa806JDCVHT
	 k+P3WcbFyOkVrzJCKmWdGjKH+tfsU0lGAi/AnI9u+nYDizEJdwgXTJZuN7+WKWwIyDKAZ
	 2TVOAp0cgEK023oSC8RZgkNXVS+ROMf6kGgm4ugXKztlhwtZzBsWK6JBaMj1oX8Ygrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GFekY+1t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012024.outbound.protection.outlook.com [40.93.195.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A631606A31D;
	Mon, 14 Dec 2026 12:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A631606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GFekY+1t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hEkohEPUHDZtkrIYlzOQ8dZ8mIXVB5A30+dM/T4R5bqpt9iwPvnSdgpwTnkm1qSiDhX1A9BfnVPqXtOQ1Fg3rSQvb3REvv/CxCvlIzL8TWrvsRJ5E5wBYlNuxlbb6T4MLg8zUEmUjWjbkW4n6PXi4lpl60YxVrgJnQsmfBxJituMOzD6GG0JCGPhCcJ02wTmqZanf8pFqbQ1rOG2ArnsrHp0VAWrxu3EAIRElD7pTfOQLS7bu7MvPeXZytCHQJzLIRwEVQXTZGCoH2Ukym6VB6r00L+Zs7iZKMbPHCdsOROoe+1iVdRp0zrNNUmNQ7rw8BMWAd2wuN1EN+NiuDJSwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xc8TkVyfwz9dJj5uwUjiJGyZX5J0B4DnnG+3OVQLmkA=;
 b=XdlSHjS2J0Z2bEI6BV8dPHlK6PRXciybfwipV2EGGLtKUDfJC/nzlQgz/sNsm2gu9d/jnzSHU3RCPVBlPTz1cP7LfnMiZN4XZuGD5UIzPNRXi8NW9gznp9COs/AonJfn/kPOtcm56AqkitqQj08TKQzPwpEWR1ysGtwMbZbf8H4QYTN+Pmcw1OA10GPxcpc0U4z0d5CkngKj6EYMbTCX1cS0OzopCBvFZQ76W/BpKSuOVrJArI3cs1ITA6WlUFw47iOHDtYvxfyijPE1clnZMPHmS4Kb6LFpVwI0w3JISU1LUX5FrAQitC/WMVnh51YkN9AI2oy9JjlsP/N9NmQLTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xc8TkVyfwz9dJj5uwUjiJGyZX5J0B4DnnG+3OVQLmkA=;
 b=GFekY+1tOyWQDCcB5UGHJjrr7yUgHFbRLcOvKZzjr9RrWMZtvwUERvHdm0DJQlwMmUoJbMT7H+KM+cYRLoP+IQcuskiqqkc7Wj3KrW8q3hA6BYa+mS0frf/aV5S+K+JPUbXtiARG1M7/Cx8JKLKzJ85I7NSlssey3Ums7Sqqe38/07NnlrS8yvtarrrmSNf9K1IUyFMouvikyPgR8hAZJc+CQ/cPnnWPuLp6cwg0z5DbCHZKKJ+ERWtnrFgo37kIfFhcSPXDESGxfFatNDlUWN3+v/7IsLcaU/6f9wvdbgbY1LP1oICg5dObrfN5EAFYxf6rbRDhPtqc+qCkF07ESg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by BL1PR12MB5993.namprd12.prod.outlook.com (2603:10b6:208:399::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:18:02 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:18:02 +0000
Date: Mon, 14 Dec 2026 14:17:53 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v3 4/4] ipv6: keep a superseded pcpu dst working
 until its holders notice
Message-ID: <20261214121753.GA1131791@shredder>
References: <cover.1796977900.git.ralf@mandelbit.com>
 <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|BL1PR12MB5993:EE_
X-MS-Office365-Filtering-Correlation-Id: fd8a35c2-4a45-46a2-cbe9-08df59dc4c4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	nGjI7cCBUDpwWGJB96l7ZfyPUGNXMnu5SdV8pCGRv75YczXG5pp2bPIBXtITvDNx+NIf0j6J630nxlFVuYMu0mpTQpoTCn5GNU3BTtbw+MJ/Ef+8aiKfKBESK6CeYOhWYavtE6VlYN0SI6fxwgBDZYdkoos0wymtRY43sAcVyr0NHW0ZUdF72H3H/+rcwDB31747pnO3gaT3L6K9jaTjdRR1AJoF+YdbMJGpHHPk6SSiffw9FVCLsUYUekPg1SooP5hzGZxO4t2o5tWKmiT32katDSh+BHfP/x6VnCeRvWryU64MJLMS62BSb02J+eANYx+Fu+WMf+R1iA0nbJRJatvwOg6ueQy8VyC3i1qSKz3wFEAauPe7PSiDWoACT4PEYEADotsNG2VSWrn70qFW3HhBELcZPDl29ZHdqWGwpFRgNY2q34DkkOsUdK8uJJWn00RU9ynzpLniwzFuwVg1/NPL/YUczdSbT9HP0gNb/mfwnaAb1OTCyRItcjc37PwCv4/cdUILmfFVioHhfkdtmwUB8plccshQg1zV4g6lr5CW/gwLlyQbpnwIUyqwcElNkC6RdDXV+wjmT7Mggqt+jvVCcIYJ9B+ND8iboJoOvfCllkBo+Ibd1Sy3XidmNsw3DTFtwEwhkpbc0wnxoyqbnCnFLFPOqBnSbb03j4h1da8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4qZBqZiDNNcmeMImGACu8sRIQHrv9endqhok/XmqRlbr5Irol4pVS99K63Ki?=
 =?us-ascii?Q?noGhW+26Ed8t/+4DxaFmj1gd74lJNrpldN7W3V9n7726dsTU8k/C0FmBfG2z?=
 =?us-ascii?Q?LaFolmOe//yFHf5NuENIjBy+Mvf82Yvg6/cahP3VzTq5v7qT1VoPl/80r+rF?=
 =?us-ascii?Q?G+iqo4uYX7tFucUN2HUCFTrbQkEPWDBHpOAQxMunymaqZaSuUr1Ci/LDBuWp?=
 =?us-ascii?Q?//rDtwMu0Ueua7nReEVpzJ9pJuKqgpPB5Z72tUei7SUgUbE6jAg4U1ZeMPk1?=
 =?us-ascii?Q?g/XRJqxpgvDdkpB7H3SOByH2Y2HC08xpcVGhK21i64JckfRcaYoRUSq+jm1D?=
 =?us-ascii?Q?icZd0nbBUqzd1NOwyZT5vEUNqcIknNbP0a7pkmvQTk/5lkmPHcuVy1iuT6LP?=
 =?us-ascii?Q?uLXOAgV/ADVUSPyVkW1uDKLKkwJCVEkwtyYNvl6HIi4swP33LTsMRJR3ATjA?=
 =?us-ascii?Q?mJ93ph0qI+abpQCs4AEVTYREYJ7NNTQ35HIis/8OOHmNSFSgBS1ZGdU9e2Wt?=
 =?us-ascii?Q?qP+7sTUYBZF0VfK7JZor4+pF3B11KMkBj+pw+uBCLx+m1uTglYWVJ37DqhN1?=
 =?us-ascii?Q?JB+Rfmk/5ja9NA2Q0yyF717ABuY62XC5wa684GmWr4ja+us1p1GTPN97vpZr?=
 =?us-ascii?Q?+mkwrzd9DPNKnhvhevga0rVfoPDAu3i281YFSRXoFmLX25YXjG8Hy7J6wk8c?=
 =?us-ascii?Q?hOfM2R1iYysvYoNHvhvmNrsvgICbOyuiJk4GPJW133vpYa+lge84j7vMif81?=
 =?us-ascii?Q?+5U0YKv4wuD3vuIVCQnZvhABjABNHOzOM1IGoRQIyEv/0vHSOP985O4CwUPA?=
 =?us-ascii?Q?UlccOi3M7gaJSzRKDlg/KcqqSW3cC5RMShRjSwzazCY+hfa1/aWMmchaTIWc?=
 =?us-ascii?Q?9dvbbpz6oGg01ZIhgU7Iky1cq/fqUHuGu98V0fIj8x1uz4L29ZVvNu/oJgV+?=
 =?us-ascii?Q?ZHPSwe4yaAKn7MCkIWGHkHif2S0g/ekaywlbqsecUQN6NzHAhzOKzk0PVhno?=
 =?us-ascii?Q?ChNytRu4BRFmWJV1vv03i8sERMSahWaNQXfOn78WGHw5nFiO2rqn/EOgtomI?=
 =?us-ascii?Q?vNYP73OLA79EJoNVLAtvN8OqBaGKTy00v9UIC1g6Dwt8A/vflwQ8L61stq1F?=
 =?us-ascii?Q?aEZVXE3w3HlanAebFo5vnpqeTJ+e3A2B+3D3psI2xw8RmF/iBLp60Z8qR7ZA?=
 =?us-ascii?Q?Bl+3ehfSiObeVUdYH6Uy3X7pheZVIJZOEZyoGr6oOKwQ8Xy4Nykv6BwJk9MX?=
 =?us-ascii?Q?OCOLIiYcg1sryRIldi0L2QUiXTVrpWRO8fKrI2aY46TuFdLOFfyGbPm0r9Yh?=
 =?us-ascii?Q?yHOz5BSeSr4+gA0WFNyS9vJCgtNLPWg6ibZsdjPcL+A+incR5L/QISMt1F0G?=
 =?us-ascii?Q?4seYsAcjO23YiS53N2SB0tN0TNAs3oFEjAQ7g8hKvOsAnxuN3l5e2nJh9JO6?=
 =?us-ascii?Q?zK1A9czY1TYCvf4g8GmgoGv2eoNkhdaXPAYB/xzxqTSdl0tPk8yr5FweI+51?=
 =?us-ascii?Q?CBdrpJvGcdCMp8asVbHf3qxXUgct79AlO1vUZO5RD5SNBRPJkxLE6ZnFvF0M?=
 =?us-ascii?Q?yDARXiSMjbMr1H5dSk0iEoYfDqbBnnL/OFTBuDQs2YTz1ZWgaBv7QeyApR+d?=
 =?us-ascii?Q?SeuJHyQjzE0euvOjdVN/iYMS+r/PKhiZB2+yCeqCO9kHuZWekT1voFvtkDYp?=
 =?us-ascii?Q?gZKFaOqnDY8HgUp99o0ZVv7pJoGxJ9Zn4fuUnYPRbtbEHN8A?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd8a35c2-4a45-46a2-cbe9-08df59dc4c4a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:18:01.9924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tclFDB2QmpFaxMn9//5vw9LQWiprxMOKDkz3ZivhFcMr7nI0TBnsjfMoCiFq81G2baBSpYZOb/kA8Nw9n+1M2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5993

On Fri, Dec 11, 2026 at 10:37:44AM +0100, Ralf Lici wrote:
> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index c77c209afef2..03ecb26c1f9d 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1495,14 +1495,16 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
>  	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);
>  
>  	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
> -		struct rt6_info *prev, **p;
> +		struct fib6_info *from;
> +		struct rt6_info **p;
>  
>  		p = this_cpu_ptr(res->nh->rt6i_pcpu);
>  		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
> -		prev = xchg(p, NULL);
> -		if (prev) {
> -			dst_dev_put(&prev->dst);
> -			dst_release(&prev->dst);
> +		if (try_cmpxchg(p, &pcpu_rt, NULL)) {

If you need a v4, then please update the comment in
__fib6_drop_pcpu_from() which currently says:

"Paired with xchg() in rt6_get_pcpu_route()"

> +			from = unrcu_pointer(xchg(&pcpu_rt->from, NULL));
> +			fib6_info_release(from);
> +			rt6_uncached_list_add(pcpu_rt);
> +			dst_release(&pcpu_rt->dst);
>  		}
>  
>  		pcpu_rt = NULL;
