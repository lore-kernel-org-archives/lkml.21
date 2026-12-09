Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806301;
	b=zGt33bW0HpF5xDWf1KKxW0o/K+rAPHs6CvwlLqcN+GGM+wLoxiX7uoKSn1Trwm7MsZ2g
	 Z95bvuK35Ux2TB9lDpvT1cW+FfHcpoI8SBQ2q2PydlTbdQpa2rnFpZItrPN71ItHM2sNn
	 lh6aLomsOuOchBmXUzQnpHTNDblAyWaqc3KCMZrhudmDAcyue92HjZPZI9XAhOPu+UzCO
	 No/geSjQe9fFraZsTN1TZNMLSAJaLbxu5axkdT2BcpituiGMfFyGHaC9hEb9LZUqg2Kic
	 rLR7sbfBuwNzANBTmHNUhF1JOYz961y8a5BUNhlN5zSikSir/u1+/G5XE7EwxHN0ZbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806301;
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
	bh=BQzn5WXq1DNYC/DMyJ8cuz3nIoxsNkJPPveTrqzMhP8=;
	b=A9WZ6rhA/fhIkz0HXewdvi15Au6uQa5196Yc5uq5zco2AUJfwgormjrAfsc6TfjpuQ9E
	 2TBif9S4vt+8s22mGkAhkL3fNDEj6rCT/WHC2MM6vpRLF2Mz7hp+KpGZhO+jYbfqQqpqm
	 uLcJaxqgQWlyNpq+XHMeV9TvMpPBKFeyLfnkZkz/WXPE9Ykt0WZm+d83Lx4sqWryJAfCa
	 6aCw16j5o2Ps3t6yHrWHvP/j0lUpQIMzyF91H4d3lK3P01A5rhXU+w8rHT8F557LeZwh6
	 sSMp+9FPBL7DTgNpmLVElr/N0g7HwiVABF397wGu1srTolqv2cq5J6ItDh+C1x9HqmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QFz5thaK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.42
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012042.outbound.protection.outlook.com [52.101.53.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE053606A31D;
	Wed,  9 Dec 2026 08:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE053606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QFz5thaK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h29MNxBoXI/QqwoEx2l7dWJYgsRhxJrqDMmYQV4zsfwdqK2I020nMikMFofuzhk5QBDn46zFscbOrwAEd8ZNfH5DedXkpa4ymo32l5/9Dmr52v7G/Cnt86NPlXkyiCJnpU+qjJ+okLnqQuyl+OV47mnRSGmPK3Qz9x2c/NHZDXCrW97ki77jplYfdmvUfQnUJ2AFWjZbTKZVWB46tXySsqmmnA9sHBsKhRvt5UMId1Y4OFM7lGD478Gv7nfx1rRBF0CNdqJC8RFhWIb2JUH91j4qckAVH5uRCdgaVcrZTi6gwETrKmCG8adtLh5VHy/nDxTdoHU1035oCbxfbzMEaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQzn5WXq1DNYC/DMyJ8cuz3nIoxsNkJPPveTrqzMhP8=;
 b=QyDOsCnsrqJXkzqU4rCVAWnXolkCUzFfdttSS2bbqBmTpHEDYQ6Z1eudEXPaeKNeTQJIo87b06ZuNcUjQaPhW+C/sIZDjNvUb4Um/FeZDcvhac+KNKr7DGI8bj0ucuRsCdg4UZicvAk31ey8MWjGATCiRHdlo8M8j4AamFlBVsMcC1ynObjgYA3d2fS7AFwXqlPVwlKR6H4HCYg1/vfPtueHMqp6r/cUPobXPj5jrHI37R2tHJpG89ktNAakO64fR4lzE0wc0bp0+5X7aX+8vjW8a44eUggy5aaBbAj6MNcMfi7QABheyErgzfwrC/mhlRR69I+d1sfJKW+KYX9WHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQzn5WXq1DNYC/DMyJ8cuz3nIoxsNkJPPveTrqzMhP8=;
 b=QFz5thaK633PP9CFmYWKfo4wTlZgX1iwImxrY1AMvpHVUqsKvuPEbgrIDgUeTA2dOuYMGi8MYFk7fGmzQSNaahkmcgHz5H+sJz5UsJ0XhOIXdkZGK/x6FaUFdvNLAdYCYFjFdCXDW20qyZQuyTVKPCRIKeI7taCB9vr9bP34IeS46dTUENwvAEoK+c/7vfjCwcQwKN6hvQ6aNCWWFZhyWjK7STKbqyIZvOHd9tqzaju1jNoz9uejXDfecf1qxaFO2smQX2/gKrksvExvHLDAZq8U5CpIpGOnXChqCKrwlBpJ0nWqZgYAT7xYbnTyEMafZ8Zdku5yyTCaTeVDEhQ9fQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by BL1PR12MB5851.namprd12.prod.outlook.com (2603:10b6:208:396::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:51:38 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:51:37 +0000
Date: Wed, 9 Dec 2026 10:51:28 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ip_tunnel: fragment IPv6 payload when the tunnel MTU
 is below IPV6_MIN_MTU
Message-ID: <20261209085128.GA1348296@shredder>
References: <20261203-ip-tunnel-ipv6-min-mtu-df-v1-1-ef4b415911a5@jamessawyer.co.uk>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-ip-tunnel-ipv6-min-mtu-df-v1-1-ef4b415911a5@jamessawyer.co.uk>
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|BL1PR12MB5851:EE_
X-MS-Office365-Filtering-Correlation-Id: 21a194c3-2a87-476e-c93a-08df55d1a2bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261102123227099003|10067099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XGeRR7BEWyFd4QWltey4zeB4EyaxBrifPUT+aZjR7+vThVKvuRsDdG2u2LclcQQwj6aTtRQb0wT/YbacUyBo5GQv5AO0I/8USxgilEovlol1NNDV1XQ28tnwVTavgScYcmGQl4tLrRXhk4AGs3RYhsX56C1vZ6EhD6wbJBlEUTS9WfXrVO8mDSPcpoUPBWl3gOdQhQGPm5tsYzudFghRnVNX2H6JEWPiq7GTqaUI/XfL2CBKAB8acahrlwThXxsj/Sq7TtC9Atq6vze92DrsY0WVCL/h6cDD1qOLGPhmPxDDH2ThD0CT3u/3QEfCuvAoytIOy25m1Tnh9xhXiELM5pwzbLy5HjZgYzKo2LQoBHxlaeNLFyvTEW2610H3gelGErcGbIB+eZAu51VOg5qHREHiyhIGRtrnCSo8BBFqrlKYnpjK7QR8WHbFMZgASrMqE1zkDdV5dGBLNus4jU2Oa9a5Dd20YuZX2Ay8zoF1XcZCPg6dWV66FAmEonYyT8R03PnHeFvRrjiEeg2aotqWgKFq/Ygaa4MkJ0HP/whsnKWjnblZv48q/JM2TtvTt3I7PHZZoleDzB4cKfvjdTUJsWclICrwpp4uW5VTz8A/aHuq/Db/ZhGs22MVf04EJUUxwaVTwzEkLzzPqb4G+P3KNziyZfHnx5scsXNi5x4WWKw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DmlD2ycP5TbeSzNWwHdQk9bsvJ97PjTIlk3zpLgbjl6dIAc9Gu4k0zFpvm/o?=
 =?us-ascii?Q?mO9QPAVGinauEYMSGzFvnaRroU8e76u8JfNBPbU+uD23yAJV9Uia6kAmJAbo?=
 =?us-ascii?Q?OG1cs9GGD5tgSoZDjn2nAynou7ZRx+6FaS72w/De8fui8uFVi9DO/5LEBTpI?=
 =?us-ascii?Q?8zBTk/Nxw0B7vaGZ3OjOFjCCZIIGwMQVvAUekimSwe/EP5YwBVGyBAMtaf1E?=
 =?us-ascii?Q?DowyZQxv1+1tsnmdd33IrKUkHgn1eCFkV0w5vKrD1f0KM4CZtxX5wM0+dXra?=
 =?us-ascii?Q?3w+mMwglszuxkn8BU/8r65pLYFkLunO/qTcBOiU60V8NS2pwYa1UWTJXr7cJ?=
 =?us-ascii?Q?5qtkJ7dozY500g1JjSQYCprMqTpYuCufcjWswrTAMDKOtvPWw00gPyFqH9mj?=
 =?us-ascii?Q?jt4gjiaz6WkmnXscZBhIN+2PF2SsTNga+nDJQIAKE3zYZGFxiLLfQvIP5MOZ?=
 =?us-ascii?Q?wewo2zgJmhxIfJmryFAHM4GyeNPAX8UKM5IZnL1T56tttbIIdwhl485+yRGm?=
 =?us-ascii?Q?eQECf+rHD0F/imKcRVGTHUlRaMy4OkGLu6vg8H9RZeKlNfLqhA0U9mDUQV2P?=
 =?us-ascii?Q?xQvSeXFAvSBw5xR/vt19rNAZ9M102L0f4+9vHR0obLghi1wqpaovKsKF9plL?=
 =?us-ascii?Q?wG6V0Mlf8fgOSyCTeWCCaiIM9DqiomRDfAo6aZC5tVUhoyvKYWAvgGSXQUCf?=
 =?us-ascii?Q?BA/+1SPwVueoQxjcZipm4IXc4tlsEarTKoDaKLkfr8JYkaK6wKdd2omj0lPb?=
 =?us-ascii?Q?K1m46AYVkepvXIah9brLNhicYcTgxNBBgnvnI4dN4k1sDbGKjaMS1iO8iHDq?=
 =?us-ascii?Q?+cK3TzpLnas2+ln2JPfio4CUlokyQlbRMHvisrvnvOablrQoF5tYnMAWQNGO?=
 =?us-ascii?Q?QjpFdfxiq1WKLs3ophUJ8UfBAdF94OHmfRs83Td+q1dC+gTQiyE2GahYi5uo?=
 =?us-ascii?Q?0ng38djQK0Lmn2FjzoQmHCpeTjVyztqMbVNUXdRNsB49v5F08190DSotpNAB?=
 =?us-ascii?Q?2E8pQ7UNDyQHZ/Njkxrr1hSo9TYGHSUXQccPx2LPP4/3o+gimqWvk07d9QBA?=
 =?us-ascii?Q?/IS9r1EQom/RG/R56TC70aIE/GBixSyy/SLRXXxzfoKkhrr025JNFfYsRTI3?=
 =?us-ascii?Q?vupOAocTl2ANJDjrRFQVZVMTuZ0gAK1kzlm/o48PLhCj6zJrodDDZPNzqet9?=
 =?us-ascii?Q?jnmC2+OgySUFYXFpLqD1w6kA5OsaRRhw3RI/jOI21v3DKeZ1C5Kf3HH42m0L?=
 =?us-ascii?Q?e2tB8PX1FgAmu1HVG6Gf1HmvMfZtegg0Qqlj77H055s+phnbz0G5+3VsoGbt?=
 =?us-ascii?Q?gVQG/xTmqqUrJ7EvjMvD5CvH6s4TjK1sQx/PSM6C8IL8ltIlmVsOJzLrhbm1?=
 =?us-ascii?Q?SPp/cO5Fh4l+VV2apza0T/7djnGb1swv4XFw92nFOG2uCJhob4aP/VY6+7MP?=
 =?us-ascii?Q?O0sto/QaZsieBFcrxOXckXMuB121Q5eLzycpWUBp+Mkj8MZe9r9YuffXxMKT?=
 =?us-ascii?Q?bPWRJM+aHjpcCB0B7hbGFFKQMvohZmn/AWGOUX5BqairsMBx1qxcvQg4vNl4?=
 =?us-ascii?Q?Zbm6dSps8M4nkBzMvsTg54/r5IPYjsWfnS316ZY2JIekIRmnGE0P0Rh45txg?=
 =?us-ascii?Q?4xj6dd3mGXL3xKLmfc13Ol8QTtN8db0tMEZ+CVuF/RASD+2tIeLZjTBPScHo?=
 =?us-ascii?Q?VIOP8rSmmMFxv1SF6W2fqNtrYZEZnaJ2GvoeefDsuTFTcRx5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21a194c3-2a87-476e-c93a-08df55d1a2bc
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:51:37.8146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GhTaKL/GpGtVHLzYbMyeGUOSHuZXMjn7gUME1gfHSDOZmVK6xvPjdIvyltIgYSQb3P9uoytcObICFUtm9LvZZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5851

On Thu, Dec 03, 2026 at 11:59:13AM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> When the path MTU to the tunnel peer leaves less than IPV6_MIN_MTU for
> an IPv6 payload, tnl_update_pmtu() cannot send a Packet Too Big (IPv6
> has no smaller MTU to report) and returns 0 with the outer DF still
> set. The encapsulated packet is then dropped by ip_fragment() and the
> sender gets no signal at all: IPv6 over GRE silently blackholes every
> packet larger than the remaining MTU.
> 
> The path MTU can be lowered this way by one forged ICMP
> fragmentation-needed message to the tunnel endpoint quoting the
> tunnel's outer packet. With plain GRE (24 bytes of overhead) any
> unlocked value from 552 to 1303 triggers it. Values below 552 are
> stored locked, so iptunnel_xmit() already clears DF in that case.
> 
> sit already handles this case by clearing DF ("if (mtu < IPV6_MIN_MTU)
> { mtu = IPV6_MIN_MTU; df = 0; }"). Do the same for ip_tunnel users, so
> the outer packet is fragmented instead of dropped. tnl_update_pmtu()
> now takes df by reference. For collect_md tunnels this also overrides
> IP_TUNNEL_DONT_FRAGMENT_BIT in this one case, as sit does.
> 
> Reproduced on 7.0.0-43-generic with network namespaces: after one
> forged ICMP with MTU 1000 to the GRE endpoint, 1232-byte UDP payloads
> over IPv6 were sent without error and 0 of 3 arrived; a capture on the
> sender showed no ICMPv6 Packet Too Big (4 runs).
> 
> Tested on v7.4-rc1 in QEMU: unpatched, IPv6 1232-byte payloads over
> GRE after a forged MTU of 1000 were 0 of 3 delivered and ping6 lost
> 3 of 3; with this patch 3 of 3 were delivered and ping6 passed. IPv4
> over the same tunnel is unchanged (frag-needed with mtu = 976 is still
> returned). Built with W=1 (net/ipv4/ip_tunnel.o) without warnings.
> 
> This issue was found and the fix written with AI assistance.
> 
> Fixes: c54419321455 ("GRE: Refactor GRE tunneling code.")

This is not a regression. Always broken. Please remove the Fixes tag and
target v2 at net-next.

> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

[...]

> @@ -553,6 +553,13 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
>  					   NULL;
>  		daddr = md ? dst : tunnel->parms.iph.daddr;
>  
> +		/* IPv6 cannot signal a path MTU below IPV6_MIN_MTU, so no
> +		 * Packet Too Big can be sent below. Fragment the outer packet
> +		 * instead of dropping it, as sit does.
> +		 */

Please drop the comment. The commit message explains the rationale.

And the two comments from Sashiko look valid. Authors need to respond to
AI feedback (like any other feedback).

pw-bot: cr

> +		if (mtu < IPV6_MIN_MTU)
> +			*df = 0;
> +
>  		if (rt6 && mtu < dst_mtu(skb_dst(skb)) &&
>  			   mtu >= IPV6_MIN_MTU) {
>  			if ((daddr && !ipv4_is_multicast(daddr)) ||
