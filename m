Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913277;
	b=VIc7PY1IIO3iiEd5tj9gUZ6zQ/TPxqZ7S+PFX+56QW77KFXrBEH/oicAV2ffjEQmLZF8
	 YAu3eUSepXhJPQYFqiVDiG9S1UKymFDbpmW7rAZagvMIRit9UtlTsEL8A5Xn3bfQOI4kh
	 djm8ZdGorVn4B/iSYv/zub6EMc8e3nbq8YRB/iTwfmuGcpU2uU92wV+MggLYDwWbfF+Jp
	 24largvnBy7pFiM11P0i0OiPaYjq++a7Dyw6wyk9lyOOZ5vmCC7eCa+thZgGgrBHHhagE
	 0iXl+27zCqWdjAWbMWzrbYjSOdcz8kZMIxDDPrCbdLdIvD3J6PptIRON/qVxqKmhH3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913277;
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
	bh=vkX6Fqj6RReGDyQLjamN9A/XKWs3qywP3X5Hl4CQkO8=;
	b=rk78iHjBFCoC0k4DNxeOstkDcmvdG+VKCo2UlqbuEBx/sguTW1eNWsAZVCyD3yEXNq3C
	 9apduNzA1y00bEl1OUP74QPUp0F2pvyfU03JVG/srl9lKUHrv3ZFZ4GFkiBLaWJIr9NlQ
	 eDlvdAK5xdz7nx0sHFcYsNiFk0848wIA3AJIdMN2VZ+pBQGKaTXP+bxI07QY1lT2uJ015
	 ua6dgLM0b63jgInigMbtdLD72eCdJ4XTvGGmTslWtezT5UmbpSjOddREOTA82jyM8feY5
	 YeCfFHH7vz7+o2qZuUqWFkFXSeDVUCq2HL2CqbpHa6/3sLKYaEWS/GUH0nwmJyh4E5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pwcIW5QZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.4
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010004.outbound.protection.outlook.com [52.101.56.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F8C606A327;
	Thu, 10 Dec 2026 14:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F8C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pwcIW5QZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E+9kQsHNT6qyDY81XIJcovRt6onFdcqyT6LWr8wzG3F9uujbh0EufwNJQu0eoM7hpxxjYVDxpDsdWa6nvlR9gO3NwTDuZylA7GBFbGyoo2TcT5TcjEU0qEp9uz/rOV+eYkSmR/teoTv80iSKYryRvAC0FxuTB7DJZwoUc178U+SwU48ikHNxsmjWbxKZTnnCPi8J0pznyYW8+x0yN9c79eo3EV7Afh0CXHTYAxIb0PTrCcpvEzbB3gEg83lGpo0pooGT93eNpxcTTLpFIsOLRHtvhdiqDJ54jcWoc81D4oSKCFfsDRd3ZPsJs3fz/GiiS4eXpiNWO7Jk4a51kBY1ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vkX6Fqj6RReGDyQLjamN9A/XKWs3qywP3X5Hl4CQkO8=;
 b=Zx19I9uaQEJZrEvHF/et4l75zOUAs3ynA/md8kEyPTjPQCEzlimHOGytaSBPk84mdb5Arpdi3CIMshyF1yuAsltGOua/gNtpQaljXW5mjAEUP1fl2aj/Iha0uIm2WH0tAR8s0Y8Ph6bLQzfUPgJ6GVvuFbjMGntwaY/yBoeiuGFrls1/AlGkGuK/bBBrUjDRF+fi7roi0koZIFy4553N6Lro7O3rF+q9tPErWf1B/pDNmMTv4p5UGpBOh1gCxwVAB8AbnJjZ+ZGjNl+w00j/88vfdvgKejm8pmDCFNhDx9Nrnb5Tk6n3/SUSgNiZ/KsACGkw4PWNTPG8oqmVwsY35Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vkX6Fqj6RReGDyQLjamN9A/XKWs3qywP3X5Hl4CQkO8=;
 b=pwcIW5QZ6d5eph8wsWvX2fyf6STkuXQgUJ6QndWI0pEhtwIWJS/F2ppAijMM9/MjFKa/KRP+3PiWByd0Tkww+GRytlyWHC6lRc3Xu/aR4EN89c/q3yU2XHkz7gyvHxG8J1OYIa4GB/Yo3UVvN0uclloqe7nPy8OkybibRMdQeTSoLzDQfbCnie0m7GXqdCa5ZfSnYD4H3RWzRtGTtK0Nq6PwFdLhfAfQ6SBkZeFqSL10d7iNvFu2F21b0Fiocs1fYCK66PaW3x3o2jSOIft+8AwWpgYZlFugO0qJis89Zz8khnEb1diRaBMjFXVHxbUAILesiKGfx96+Iq4OwZnnSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA1PR12MB8077.namprd12.prod.outlook.com (2603:10b6:208:3f4::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:34:30 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:34:29 +0000
Date: Thu, 10 Dec 2026 16:34:20 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v3] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
Message-ID: <20261210143420.GA2213542@shredder>
References: <20261210-ip-tunnel-ipv6-min-mtu-df-v3-1-86f86eed3a00@jamessawyer.co.uk>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-ip-tunnel-ipv6-min-mtu-df-v3-1-86f86eed3a00@jamessawyer.co.uk>
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA1PR12MB8077:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d7be55b-2a60-4224-9921-08df56cab2ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|10067099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	T+zm+ofYAFuaYPtJJJQiVprePNhs8XfuFaY+ceG2BY76r1iPkcXPOuPJDJhY9IadI6RbbAlK/l+q0OmYnTz/uAfrA4sAHgsykelRWeBGa6ywfk/elsZ4UoJRc0dwHdY5CGOcQoq/lL04SuEkFk6W6PB3rSkiQLJ2eAWYhFHPEWQuwUaaMSeWGdGSEPtwnBvBfgAJgaGvyXbbqg5iUmhLapSxec/Fe/do2l9giQYwhhlgug6OsVl/T9iV4x0p9yl7Gsg0rciXZldS/wjfcTczpVOev1GrN3hss0Ymgl3HRxDNF9urLoPuuADg/BIzdrv3hwG04I81N8do4nsg7r2z7T+gfcy94CoXzBjPxOHgsrPcNfaf0i9drEeI9WJkGOAhw7VYnQC86hPaOCb6RNLOxJP4jZhHQC4qFEe/Ijw6cgspHgBJJ2d24/XNG2xrp17M5k4jfr42PTAHMFoA0lKzXhdv3Ho2KRNNn60bOU7eY7ja5Z1Stavb4jHobTTpq3he3XNIdRy68IXtQ8w/AKuU0veActf5TAF1P/vLX0vRIPvQLsmE2wlDQFx85GAuw5sO2J8xlnaFWECCmcZjO6u3FWgsI+vD9AWTWCG41sIUimZexQEfwJV0puzHWmAs8ZxK8Ut0mVHuqpE0WEqqDDsbIKmkvfg92fS2RvOr+f6/ijo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0dSIowzL7/x4W3PK5Esl7R6KtSow3udD8DpcOU4uqsiwDY5DG1R+PLR7UXU1?=
 =?us-ascii?Q?BoqA4zQZLbD8Ux0rUEF9ZM1edX4e3cl+xPfeH6yEQb2Z0rSvaoZzIaWJK3W2?=
 =?us-ascii?Q?HGJJz7Jbzp0oozzprUhxaHJCiwtGJUec+wYigD1hSHlI9golhCcClCSXpcsn?=
 =?us-ascii?Q?0hnTGnVubGDGJAG0ILP/yydSbGFVj80LK5dvprGl2XKFLqg0r2fwfaQyplHg?=
 =?us-ascii?Q?ArcFhch1fW2XuAkz+DJTKegk+VXGmASPD2V+gC2cs5ZAptd3YJhfCC5L1cop?=
 =?us-ascii?Q?WE4Qpx97FpnrVoE0ZOQU5rr60MCGXJRew8egiEpuXycfzjl8fGZ7DsG9zQyd?=
 =?us-ascii?Q?E7RiI6XhYO+mu3pCK2GyYNlBeHCkXhSJezjQqHC7X1NfKOWErk8TFp9B0vBs?=
 =?us-ascii?Q?JcgpCekzVcjUNBGR+dauS3lPq7QUnTtFc02qwinzbVsEXdw4y3qoXu+X+R1J?=
 =?us-ascii?Q?uNibnpuu6CTXFuJn82Ek473jb+jHBcRu291Nr9Ba0Wzrz/8VHP2IXELizxfn?=
 =?us-ascii?Q?MZihh/4SR5bOAeABL6S+boVrpDiRP7Edrl/1qULi5KWM7GCeb8oH/s05C7QG?=
 =?us-ascii?Q?o2bLSThlI3Nb0s55M+thllWEccdcdhE2+SNH+CbJ/YiYNrM7wrnOZxRDp/ci?=
 =?us-ascii?Q?+AE3x9BnHDPB5ur47BaGL9yRIM2vLIPPjikianCfveUiQMqcX4qFV8laNy1E?=
 =?us-ascii?Q?ccwDHuAL5QoeXf+Q/LVnG10reJf07BDvkvi2XecXElU8G++BzkmZYX/jMoLK?=
 =?us-ascii?Q?SRRFzBsEDoS23v7bBPc+vYljgDS3Qd0ubfnA3t0Gt9t89Lv4jDjMtTHjSSgw?=
 =?us-ascii?Q?LOFcQPrQfndNnZdddWcujb/vTxM2JNXaMUqUJ/+4Bsd/YabXSTz25AZmg3uy?=
 =?us-ascii?Q?Gf+UVYgvwoBW2/JDZXkK8o8dKy/yMPzEzL4QuYsTRkMtbmZYmlJNznKNGwu4?=
 =?us-ascii?Q?TLiiqPUamRXI35e3tn5FjjSY4TvcmHaI4+tGB7c0wR9azQ3n1JUhNwmLYhhF?=
 =?us-ascii?Q?WWCOjZ4CrQBO5MI+Sx6XZai5cLvLSBdr0e250FCjeWhtl9gMU2uVVwOfpDYl?=
 =?us-ascii?Q?3vcH8DR5D1jJdpuK80ybBFFkefhv8fxI6c2TzCwOgv1nP68Av96bKB2Mrllz?=
 =?us-ascii?Q?3ZeOmcBovZgcMAsSyeglhWdGHt/RR9vzA2gzWjoggVcr9Nv5rxbjMujksPs6?=
 =?us-ascii?Q?Bxo9haSTaEDw47Ctq2+i03rlzwzzmn8m9y3FZkm1xeIqXDrC//cREyBTEOBr?=
 =?us-ascii?Q?6r85SyLzp5Ql0sMrizILrinhuSPj7FsvJusCXb56Ry3ef80ClwNW8uaiGzLV?=
 =?us-ascii?Q?ftLyNyQy+lGmak/r4n6N+T/j4kUkB6QyMW4gMu3dKyT0n9xNL5ir8exdPs/r?=
 =?us-ascii?Q?kwv07IvojRN9vqRMHrpeM3gVo09PleHAnXWP74TM6SIUqaDlrBxlNoWfR0vJ?=
 =?us-ascii?Q?C2B1prk2yD3MV0kZai3GaQgRMAjNvSzcni9mVlX6huLJEWVhiZ0rQ+A+BgZH?=
 =?us-ascii?Q?0MTRnYJmzU6r4BgGHyZOP+zS3TtG7wEOqsUIHgxF6JQHtt0AD8UXf8/bbMa9?=
 =?us-ascii?Q?dmbAEL5e/02A3RjtFkF7QtkD5dTfUC39TXEnoUNhfuathY3LWraAIPI2e0tH?=
 =?us-ascii?Q?sSuaAOIhfAfJpOknVdijHygiLfE9YBI3phon7lrCdJuvxD02DsOmmexxvIdS?=
 =?us-ascii?Q?R4LSd2ul2WHA8J0OaH6k+pzAGnqHnFa3TP2c8AZY04AvvQRe?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d7be55b-2a60-4224-9921-08df56cab2ec
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:34:29.6222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CCONN0j5huI7+HmnOfHfhkh2nLhCvEakP+kJ0nplt7lbxvk9OigSlnhuOAU+cf21XtpPnIUg1yYWIZmUUEMo7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8077

On Thu, Dec 10, 2026 at 12:02:31PM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> When the path MTU to the tunnel peer leaves less than IPV6_MIN_MTU for
> an IPv6 payload, tnl_update_pmtu() computes an MTU that IPv6 cannot use.
> __ip6_rt_update_pmtu() ignores it, the rt6 metric update and the Packet
> Too Big are both skipped because they require mtu >= IPV6_MIN_MTU, and
> the outer DF stays set, so ip_fragment() drops the encapsulated packet.
> IPv6 over GRE then silently blackholes every packet larger than the
> remaining MTU and the sender gets no signal at all.
> 
> The underlay path MTU can be lowered to such a value by an ICMP
> fragmentation-needed message for the tunnel's outer packet. With plain
> GRE (24 bytes of overhead) any value from 552 to 1303 triggers it; values
> below 552 are stored locked and iptunnel_xmit() already clears DF then.
> 
> sit handles this case in ipip6_tunnel_xmit() by raising the MTU to
> IPV6_MIN_MTU and clearing DF. Do the same in tnl_update_pmtu() for IPv6
> payloads, before the MTU is used, so the existing paths behave as in
> sit: the inner route PMTU becomes 1280, a packet larger than that gets
> a Packet Too Big (1280), and a packet of 1280 bytes or less is sent with
> the outer packet fragmented. tnl_update_pmtu() now takes df by
> reference.
> 
> Collect-md tunnels are left unchanged: there df is set only when the
> tunnel key carries IP_TUNNEL_DONT_FRAGMENT_BIT, which is an explicit
> request for DF that geneve also honours, so it is not overridden.
> 
> This issue was found and the fix written with AI assistance.
> 
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

[...]

> @@ -537,9 +537,14 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
>  	pkt_size = skb->len - tunnel_hlen;
>  	pkt_size -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
>  
> -	if (df) {
> +	if (*df) {
>  		mtu = dst_mtu(&rt->dst) - (sizeof(struct iphdr) + tunnel_hlen);
>  		mtu -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
> +		if (!md && skb->protocol == htons(ETH_P_IPV6) &&
> +		    mtu < IPV6_MIN_MTU) {
> +			mtu = IPV6_MIN_MTU;
> +			*df = 0;
> +		}
>  	} else {
>  		mtu = skb_valid_dst(skb) ? dst_mtu(skb_dst(skb)) : dev->mtu;
>  	}

There's a low severity comment from Sashiko (Gemini):

"
Should this IPv6 check be guarded with IS_ENABLED(CONFIG_IPV6)?
The matching mtu < pkt_size rejection later in tnl_update_pmtu() is
compiled out when CONFIG_IPV6=n, while bridged IPv6 frames over gretap
still reach ip_tunnel_xmit() with skb->protocol == htons(ETH_P_IPV6)
via gre_tap_xmit() -> __gre_xmit() -> ip_tunnel_xmit().

When the underlay PMTU drops below IPV6_MIN_MTU plus tunnel overhead on a
CONFIG_IPV6=n kernel, clearing *df without that size check causes
iptunnel_xmit() and ip_fragment() to silently fragment IPv6 packets larger
than 1280 bytes instead of rejecting them or honoring DF.
"

With the suggested guard, the DF bit will not be cleared, ip_fragment()
will drop the encapsulated packet, no ICMPv6 PTB will be sent (given
CONFIG_IPV6=n) and the node will act as a blackhole.

Without the guard (v3 as-is), the node will at least fragment the
oversized encapsulated packet.

https://sashiko.dev/#/patchset/20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487%40jamessawyer.co.uk
