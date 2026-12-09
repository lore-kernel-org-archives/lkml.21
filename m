Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822326;
	b=0jbjNytpGPMTQxGTD2YTJmZnE5iuHVAe3INAXe8p640pNxh5L1M/uwxXmIS/C2AmYSMn
	 mvc7wMPDfCuc3iS2y6IxrYWfyoBdO2embCNLxGDv28KzcNjjo22qSLwdTq8Bz028G7Ies
	 4eO8unD0ZZdSan0O5gBRcrfLrVk96j/yRVHxGazLHv7hqwZo+3EP/Rvv1B4yQyMO0JCut
	 88ryStCT4b3uT12PwVeiAQscJ2zrUUGN7ZzekF/JJeB+PgAuXo+/S7DOxlQXa6/0LriYt
	 JWhL8RLTUr38kGGysdO6O3VppA43LD7yxFAz+H5ivQmjl4d3pCd/HYimi5LzY0dIwAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822326;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fJ9OuDP1uFo2o4JS6VoRXqIpEq9Yg91pLEiDVz912Yk=;
	b=NaWghIfNJf3gokOTaBiwGoJ2trw6AbPLOUHMnLp5D/0DjzkhWXudSNzBRoZB20pKvD6s
	 QJyn6MxghkR0816U+MrjhAZZ6Nkt5bL4qeOW3ORzq5HmQmbXM3gNc3bRM7JKrTEDJOYaU
	 xpeafe4mzcTOC/RSRd6oQTwFZalVpyPEOtNkSTpHyyl8bw1kU8ycZDPqRn1cuhPYPxgt6
	 JN0XU9uW47loHJ/Pv4rEw58dCn73icukA11fowaZkxXp9zYixsgEt1LBG/fQLa3s0ZM4i
	 nq6h2ZSxFqs26cs78QjY6iRyltr2xGDDfb/P0kbszHrVZL3QjdM6CpANaRZIm5Q0QHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C3KPnYDr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012002.outbound.protection.outlook.com [40.107.200.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F72606A32D;
	Wed,  9 Dec 2026 13:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C3KPnYDr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hWKBEV17kp3NSkWpRnKpc10XWUP7nAujnViIwx8qrvVYKUoIljOWerbd6nKzwBr9LRGUyK6pZP1y/RctVk8Mggi/UmKXXTvAzes7NeucyQWGCMGfv9wURgAhE8ANlKprce9DKiWKc4+kVKzqWOrKpM0iwatReuPCjdmr+2FcSXikGp9EKKOxp782EwJITIQJDPJr7/Sfh/6enqP6Y7OmVvNJ3uneq4K61wjo1N09Qe+8sG0dFiKwlOH9C5REQtY/xxouykjYP3tiEtDIvAEiUzGwJsvCv0DsfIORNcaO3g9hg7yuNRAsZBQJmGWTBc95gOddjoonCJmEkch40WeTYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fJ9OuDP1uFo2o4JS6VoRXqIpEq9Yg91pLEiDVz912Yk=;
 b=Fp49Qf0obH8uBSn6g82X/Cj13bMVE8l7zCF1x7jAGeTosUfCwWyeTAZHm3jgv4Ml+KT6AAJfNDtPjAVGQS0wYAkHleuk5T6QKChNfVu8NJePZ/eK6aatmzq5cuYU6JStQmrj0CZ92RLOfutenjjLLvi7Rcz4POAA+fhUIspK/Gt+BC1gXuEG9SNb2kJkX3hz/9azIiqJbBAKqwAQzWguVzbcdhArqEkmrqfh4Y8gOYCmXKZhm2fgV4DGnyakr+bqCoV9FWYnSI6SJMh6oXInzwKOMqT2Fi7ukeTbMTW19oQYNBl2sMtnMeXlSjQghe/GhIsUl8Ror8ByMTIV8qoxXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fJ9OuDP1uFo2o4JS6VoRXqIpEq9Yg91pLEiDVz912Yk=;
 b=C3KPnYDrbYS8yPRI0y5jfAUeNl2BcaeoJMNowZv907TaP/gOcbCfi+GJddGzcSg3TDxmiouspd1R5wUUoeNPvooAQeLTLB30n/G39Zd9qBSMHWda0RrJFABHYkVuhiAUdwXQgXXyhf4iDlrBK7CyuwpgdTrdcWhaSx0a7iI7o6Y8npdzj4m8wRjbdI/6YnzhDuEM/r0X0HOjhevPdNi6DSTITFZzHUasOFntxtfMSFY8V0LnYD0Hw9s1gXmHn8nr9kQiJ1QZEor7Uvv7SSVWLRKl1LzfSgiw8e6k5Ro9gurJF/Q+RPwhPxll4NdepP1olzRFLd1C+T8ndHM/5uKtaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SJ0PR12MB6854.namprd12.prod.outlook.com (2603:10b6:a03:47c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:18:40 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:18:40 +0000
Date: Wed, 9 Dec 2026 15:18:31 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v2] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
Message-ID: <20261209131831.GA1597428@shredder>
References: <20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk>
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SJ0PR12MB6854:EE_
X-MS-Office365-Filtering-Correlation-Id: 098d0a9c-9c81-409c-8d33-08df55f6f0ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|261022105027099003|10067099003|261028144727099003|56012099006|261102123227099003|261009223027099003|261102130727099003|261026140227099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	KNPqrr1EiJWu3jZIOluW7uvJUBhyAmzcahdcAFkaF8dEQ14pMgrYYz5staI5jfneuG1DVCMa0qA6bMil9TB9QozVKfosjdp6MHbSXIW6qWDgl6CP2I6o987Dldm79PdTaKWXFPYEpLeMAV+KoWRdK2xrfFCdfoMDd7WgZEvOpKE5++I6oN43Sw2k4Lw823JfKoJ/NhYkfT10lkOQe1puHuWvH4P8EP2wHp7+BDxkw/FuHPQvWkt/xQHNLtWgJteGkdRYUXezUi1fnY6lS7LiQ0g5SzSxqEVEEpQAYqKMi3wycUa9R2s6tkdTRlfs9PXneXkWnjYq5OKl3MLQnBSx/I+WpsvzlVg5gZIXGAozXUlj7KojOeVn4ewgzjn948dsm2x2pnSPmNEojF57c8aUIMXaeVilA3mDgsqpxg6OEUEF/MStGFBQ9rPiFeGypHHs2jIFVQeuPSI84A38PKbacVH7s8rPxNNtPKZuoCgh1H9ZNMoG86rTuawiYOpdoKz147yY8DhRXyKsGUg6mw22QtLwAWvalB/hJPiuNheu7AWCgkmK/RxoJV403MHbYAjApO7jE643D51cLZru7HQlxX5GNpfXjJ0pQs+k5wnPxAPMDq1YAvLUggL9yNKQ71LBckZvKYHwvWIfg+Qc0O/WnyNUhmcPGeBvmj/PAXIt8nw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(261022105027099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261009223027099003)(261102130727099003)(261026140227099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1AvMnpBdmhsYVlPNWEyR1RlRWU0Q0dyRGw1aFhqdXZyaXhFSWtwVEZOblh3?=
 =?utf-8?B?SEpHRFRSZ0MxeXUrVFRsaGx1dmNLaERXY1dPd2dOSVdLanFxU24vTGtLc2dp?=
 =?utf-8?B?NGNFTXJ3UVQzNW9TNHQ2ODZMeDVsa2c2VDBJbThiYXp0b29WRkl0UldNV2FV?=
 =?utf-8?B?NU9VcHNFR09XQkU2dElLOWlNUDhDOEtNMnFackFERmdrZ2xXV2lmZDlTa2NJ?=
 =?utf-8?B?MXlhbkRoQW85UHVabHpvYjZLUUVzN1c2YklzTnlQM1RLQlVzanVWMUFRbVEw?=
 =?utf-8?B?K0x4a21wbUl4c21rSytIYmx6VWE5WnJhVFRaV0xkcFI5WGJNajA5dFR3M2hm?=
 =?utf-8?B?L09OVDN6Zk5ySWtoVXdXM3FxQmE1ZkhrK0pXQm9MWTF4WmNsYnFkYlUrVCtG?=
 =?utf-8?B?RUZBRk9LeU1HYWZodnBIUEJJQkNMaE9QQU9Va05MMjlaaVFEc3pXU1J1VmpK?=
 =?utf-8?B?elZRREZTMmhYKzJWOXcwNnQ3Qlh0R2FyeHB2Q2ExVVNsdzIzT0ppc3dibXJD?=
 =?utf-8?B?K3NoT0huSkNuTTRpQkN2M0dsRTRJMzdwM3p4WWNMSEdvcW1Vd3FXTkZPa0Fj?=
 =?utf-8?B?TmVJOUlTWUhxa2MralJQYldSMWpuWkJUMFJsOWdCMEZVQWNxWW1idWJvdHk4?=
 =?utf-8?B?dGNuR1BtZ1FlMGRjbGNOQmVIbWZmWTYwYjkyNlk2YStGYWRvd3JsaUFFKzB3?=
 =?utf-8?B?QnpmakFTQnNFQVVBNFJYZzdzWWNvWG82d3ZCZzd1bkxRa0VCK3RBdGFweXFm?=
 =?utf-8?B?dEQ5RzVRTXRJTkpEQWg3RzFJd0dCMXhBMW11THdXYnF0TmwvVUorZzd3Qjhx?=
 =?utf-8?B?UVBGKzZUWE1NeGVoSWl4a0lTbFlKQWJ6M2hZTFk3TlprZmYydlRTZnA5Sk5j?=
 =?utf-8?B?UXZ5c0NyUDdMRWVxSVJHd0VkRGo1ZG5LOG1nYmc2ZlZ5eWNibE5mM0VUenJV?=
 =?utf-8?B?d0Ewa04zOUF3QjJ5YzBmc1BVaGtraCs3SUhuOTd1eW9ib25HdVdBMEYxV1lm?=
 =?utf-8?B?L1YrK1MvTlJsZFo0S1NIM2VzazhYbUo4OFhZWitERWZrWlFVakljcGpMcHJI?=
 =?utf-8?B?MGZwRUpEOGUyZGhzYzlDNG1WV0w2Y1g3ampTUEhyQWd4VHVETHUrSGZaUWhk?=
 =?utf-8?B?eGl4TGNsdVFkeEtacmo1ZEdHTEhZNFY4cVBWMGc2WG1NNEhwTkRwbUZyaHZa?=
 =?utf-8?B?M0FQMDVLZUMzUmk2SjczQjJJQ1lRUUVXeWpOOUhJd2Y5cjRqUC9EYU5JRWlU?=
 =?utf-8?B?dVJpc0cxTWRaNmd2OEZ0dkt2Z1RZVzV3djlMWmtCL2IxdWg4VnA2VlVUY0NG?=
 =?utf-8?B?MG5oUGNFNFVvSVZYUlR6dUJkem5rSUJtdnBDZW5oTUdKT2p3VHFESUZRNVY2?=
 =?utf-8?B?OGFXbDNDTmVlckdRWDZEN1A1MGl6c0ZlblJVb0VTMXBUWjR1MUo2VjU5eDli?=
 =?utf-8?B?b2dFYkpzTjJsclRpNnV1akZuWVFKZjc3SkZnZy9tZVpaMHhrS0I4TExqQVJz?=
 =?utf-8?B?eU9xZFFMU0Y4TWQxenlqM2tkMkdWUGpaSktLU2hmdzEzK2QzSk01ZHcySVlj?=
 =?utf-8?B?SWxqOHZ0MUdlam9HWHdxcjBTNU1KTTBIN3ZGZTFJM3dPN2ExNWpIVkRoZlZl?=
 =?utf-8?B?NldOcEIrMm1HSHRQQlA5NEQ2eldBL2RvWkRLVjRsWVhKc2E5MUZIV3dheG5s?=
 =?utf-8?B?S09zZlMrV1ZQaWVTRE9mWWp6QitCcFdEVzk3VC8wMlNJRmMxblA1RThrNm01?=
 =?utf-8?B?WHBuTHRmTXZPTTFWdkdMSS9JUFc0ZDlWTWZEYk56dm1LZHpzQW1vYTRYc1A5?=
 =?utf-8?B?cHRSUUVwYXh2Z0FvdTZoL2c1c1RiZ25xaEFRb3RWVlluems1YUd0THMwd2dQ?=
 =?utf-8?B?YnUrNHF5NlpQUTZpNUhxbDBvdTNBb3oybnNDb3hnNHlkL29DWjBIMktRVzQw?=
 =?utf-8?B?YWczeW5pdTN2dWM4c2NqUC9UQjdqNjF3MXZJWDJiY2ZUWjBkcmRHYXE2U0hx?=
 =?utf-8?B?dkJDcVM2bU93THE5ZlJmVkkwUUFrL1lwM0x2eXpaMzJ5SlFKcThjRzFYd05o?=
 =?utf-8?B?RVdyNnJmZ3BaSkZPcVRjK05IbE5aWEQ5RWVDeTdzKzhoTGwvblgvZDBtZ3g0?=
 =?utf-8?B?ZGl6dUFoZHJKM2xiOExvdm5BL1VRb2k4S0JJM25yMGNOcllsRVZTa0JkQ0la?=
 =?utf-8?B?Y0VIbTVtVllFcW5HbEtZK3pvTlhpTVVWZ0NHMW1KRjMxTHplZ0l2ZFlCZ3dI?=
 =?utf-8?B?WGthK1k1NnptOWx3cHpBejZHVXVjVzcxWkM4WTdYL2FmQTM3SThFeXllTEVI?=
 =?utf-8?Q?VJ53wDzrv5XDq63dXe?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 098d0a9c-9c81-409c-8d33-08df55f6f0ad
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:18:39.9965
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Doqpmds4m+ejOVwFnRzKahwPrgHTTbAgxVQZ+5FYvJRg0eSSbj8lXL/C1cQFT3OnadsGHpUOHhaxXASafqG+Rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6854

On Wed, Dec 09, 2026 at 11:37:02AM +0000, James Sawyer via B4 Relay wrote:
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

Patches cannot be applied without a SoB from the author, so:

pw-bot: cr

Wait at least 24 hours before submitting v3:

"don’t repost your patches within one 24h period"

https://docs.kernel.org/next/process/maintainer-netdev.html

The diff itself looks OK.

> ---
> Notes for reviewers (not for the commit):

[...]

> - Not changed by this patch: the rt6 metric update in tnl_update_pmtu()
>   writes RTAX_MTU on the forwarding route's per-cpu copy, so it does
>   not expire and "ip -6 route flush cache" does not remove it; only a
>   fib6 change does. This already happens today for any tunnel MTU from
>   1280 up (an underlay PMTU of 1330 leaves 1306 on that CPU in both the
>   patched and unpatched kernel). With this patch a value of 1280 can
>   also be stored there.

The PMTU is already written as an exception in the overlay route via
skb_dst_update_pmtu_no_confirm(), so it seems pointless to write it into
the metrics of the route itself. IPv4 packets in the overlay don't do
it. I think this hunk should be removed [1].

I suggest:

1. Wait for v3 to be accepted to net-next.

2. Send [1] as a follow-up.

Thanks

[1]
diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
index e247bcd15254..620ea9365cec 100644
--- a/net/ipv4/ip_tunnel.c
+++ b/net/ipv4/ip_tunnel.c
@@ -527,7 +527,7 @@ EXPORT_SYMBOL_GPL(ip_tunnel_encap_setup);
 static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
 			    struct rtable *rt, __be16 *df,
 			    const struct iphdr *inner_iph,
-			    int tunnel_hlen, __be32 dst, bool md)
+			    int tunnel_hlen, bool md)
 {
 	struct ip_tunnel *tunnel = netdev_priv(dev);
 	int pkt_size;
@@ -562,22 +562,6 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
 	}
 #if IS_ENABLED(CONFIG_IPV6)
 	else if (skb->protocol == htons(ETH_P_IPV6)) {
-		struct rt6_info *rt6;
-		__be32 daddr;
-
-		rt6 = skb_valid_dst(skb) ? dst_rt6_info(skb_dst(skb)) :
-					   NULL;
-		daddr = md ? dst : tunnel->parms.iph.daddr;
-
-		if (rt6 && mtu < dst_mtu(skb_dst(skb)) &&
-			   mtu >= IPV6_MIN_MTU) {
-			if ((daddr && !ipv4_is_multicast(daddr)) ||
-			    rt6->rt6i_dst.plen == 128) {
-				rt6->rt6i_flags |= RTF_MODIFIED;
-				dst_metric_set(skb_dst(skb), RTAX_MTU, mtu);
-			}
-		}
-
 		if (!skb_is_gso(skb) && mtu >= IPV6_MIN_MTU &&
 					mtu < pkt_size) {
 			icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);
@@ -655,8 +639,7 @@ void ip_md_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 
 	if (test_bit(IP_TUNNEL_DONT_FRAGMENT_BIT, key->tun_flags))
 		df = htons(IP_DF);
-	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, tunnel_hlen,
-			    key->u.ipv4.dst, true)) {
+	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, tunnel_hlen, true)) {
 		ip_rt_put(rt);
 		reason = SKB_DROP_REASON_PKT_TOO_BIG;
 		goto tx_error;
@@ -843,7 +826,7 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 	if (payload_protocol == htons(ETH_P_IP) && !tunnel->ignore_df)
 		df |= (inner_iph->frag_off & htons(IP_DF));
 
-	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, 0, 0, false)) {
+	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, 0, false)) {
 		ip_rt_put(rt);
 		reason = SKB_DROP_REASON_PKT_TOO_BIG;
 		goto tx_error;
