Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395148;
	b=jiMlixHzlJ0DqXRgoBx8rK0aEzQ7aJj40VnX+BMagFAmSmSxcjH8Iy4ZHFb6MCkIvZOM
	 /yR5PWODmC7MS5yop43srgnyeU2ZS1PacuuApiq8/+drYfdBoZR5h53k61yxysfSsztRd
	 opfP3oDgRgcGMkiI1PgZPHuPPYkMHW/GWJSDSn9G04Ww/QXZvNfSEj1Izfc38k4DUP/f2
	 LPMFnhJYlTfPNQqioeOmU7eYJGF8DZniJiVBi8NJBuFZpe7c6Hn+JwxIx7uNLtZTKR6pW
	 wR5d2RvEVRJodTCjohpSt8jT1KWN6sNzo7nveRLNIhFanyOHWvLzE/V+aiyXL2KJqIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395148;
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
	bh=moV4R//2G0++hbkJofK4ofwmxSoEKZWjXsZqLY41Sxc=;
	b=xHmC1qmThZFmRRaY7Mnw1k2+bWjE5BJJ2h81op3H29Nnrt8NYY6R3AaWdnxF0RfCWlzG
	 uTxqHteVHoHVWu9KRErz+5zRoVgHCQedSppH77UX36cMSRELjtl1SnxzXvC653uMrqxau
	 skZoxSrpjCaVggAo0tNFsYR79FI4AY1jD1SV3u7JWSvFOM6X5Kwje+bcFKZM0rib/I79+
	 7TTFktiKONF7HtrbE/zkocXSll7ZCi58P/GWKgc8KKVXUsg9OsLOmu8iew8q+UzfGPlNT
	 ho2EIHZ8L4YulX7a58+Xnh2P1a3V3sPx6pu1Zk1m4U4QdBfcQFulYVyyIFDCNvdSkCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IS02Ad69;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013027.outbound.protection.outlook.com [40.93.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02C9606A31A;
	Sun, 27 Dec 2026 18:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IS02Ad69
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lsfPEq7p1fEdmVUHpgeVpV+ww5lvgWIP3Wh9NTsYlHc5Yj9mGNfWWzFmKypWWM3fkYF2KJ6TrP4sODPRx+O9ALJTndFT0gIkCqqXgz/GnzyNhNW+BPXCfYJwkNbcv+giOBpiYR2ZJZ6k2JMiGO1osr1dIiZTDxImfqALxvqCT5eEgGABUlEYqH7FNUAN1sgnLvAjabGYgJG2VUN1utzJeK7aiVN1Qyq7swHVZ3/QGb8iOrJASMz3/AjYU9oynPi4SQXiDIEalM6SLjCR4ZHyONlxzQIpY0oh3xSm4as+3xjm71s3pjG7U0mh44b25lLvJsL0OH+BzCK11SLjy9/vIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=moV4R//2G0++hbkJofK4ofwmxSoEKZWjXsZqLY41Sxc=;
 b=ld/JiTmiGYqoAx3yBKtG4jUyZ/L8WXQ/rPOxeRdY7UNevGPrAAVf6FvW+drTa0vl0BFN9rxzUkAj3R+Yzcx8yX9Pa03dmuQCL5SZKEVmDX0IdOIx/z/ZRJnFIpMS8BwHbyRGhWxm63ljFc+v1q5+JWhaixAHTHs8GX0SRF+Bfizd3p2r8VEFXtW2CqmD3e5D4BZ/B119KewQS2uxUDsctxF2N3u8+H2JRlaeDarY5bCt0aF/ledlyhD2VnHKDxGs7FIVDIM2DmWP6wqWVfNP04afEvaG0I1497m2Jjoa6SphPWgLVIZ1fqMwcQsz2dagibGN7DSN52/x1nMI9M9C7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=moV4R//2G0++hbkJofK4ofwmxSoEKZWjXsZqLY41Sxc=;
 b=IS02Ad69Bn807qoKAdQJsJNmEubZEBsZl3dJxknFW+Lhl5PSndGuKKlHe0EK5Qp4b6c53ZJEcDTDJkoZwbbCP/Uxz84gLEquGCAUD4HCoZAnjIm1ksh68pFqb+GNru/x5p3hJjdAHH7tAxk8AisXPHvdSycM8PMUz26k+kDr42L08SfzffIv2s2b7nizHt3E3h2Kgu7mI8hNwrLMgT10Kb1AjqX1ZBGAEGScqMy1n11cA/2MAdSN5jA6mvxLogr4AvR5lyv5cVQnEbCFWjfLgszedwcbek/yKwO+MlI6BNXjZgOnJTsrKy7vZ4SnNz2L0D/oq4HHep7LTITjxJRgAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW4PR12MB7030.namprd12.prod.outlook.com (2603:10b6:303:20a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 27 Dec
 2026 18:12:24 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 18:12:24 +0000
Date: Sun, 27 Dec 2026 20:12:16 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next 3/4] ipv6: update the comments in
 __fib6_drop_pcpu_from
Message-ID: <20261227181216.GA51254@shredder>
References: <cover.1797513940.git.ralf@mandelbit.com>
 <6d8adcc7957baf4f91614cf731ecacfcd9e19cb5.1797513940.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6d8adcc7957baf4f91614cf731ecacfcd9e19cb5.1797513940.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW4PR12MB7030:EE_
X-MS-Office365-Filtering-Correlation-Id: b1440301-cb8b-41f6-981a-08df6444f4e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|366016|376014|23010399003|261223233116899003|10067099003|22082099003|18002099003|261021123027099003|261026121527099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	3EhOiM9AQF+lPVogMBRpHVTKYYcMOUZ2GPoMWLI1V9kNuCssMI4feenKWaAajoSnuYjYEhpL/4gw3zPw7Q1CCqezZzJFfd9Jx5mE7GDxSUWn5S0lzXjxXkENjcyNB1S5iPpsnZkHZHinV+s1AK60l2sjEFjbqPAGk8ShTVoDfouJWOHIcallphRWZ1+d9FcYOps8C93XO0OXitLsQLqyiHue6e5LHSfP/C2hdTRwavJfpv+Ll7HEfIrZQn1F4m83gkEa80qAwfy5US8RbCCWzeeDmjCGpGysekn4/YWoJFQ6n4slIQ0tbp3gGqShZ072assbHdI3wI5Ui8DT8cRdJ/yagML857BhA56ugfCwpHW2WM1tfeMVF+VLMMhSW7ZKMUlv9W9AvaoD9JShphWZqKQtBfitcVS2PgFSIE2LeZrTnVqQ3eFOlBK4/ujM4bH+mUE76/Obj4h74IJ7ORLY352YWMOzxvSFnom1TgkphEdWu3M6s0ZzdgcasDwHx6ds1wJHvG3NvmlMzjGtDNfKDkz7mRBc9ZS7GlZxa0mGLud/rQytdgqgJsVra49AmyxWsGiPDDGcOnJe6p3SyzELCuOtWAGvb9yqh7+zZLz3yNC/JRd8nlIXQs/Ws2CPJDZCImRCkGp94BwTDkTJTf1MZlyz1H2a1Dw6H8oPc3CH3kY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(261223233116899003)(10067099003)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3RlSzfBKClmuIaSDksMv3lx5evyL3+upmRXW2eHsekkMOzBQgvNTeujpWE/F?=
 =?us-ascii?Q?wKZ+OUPvmqcIJHmF1uVnE1crAJu361FZ/3706dvv9Ym7njrNNww1fHiDj2Kp?=
 =?us-ascii?Q?pBqdDkaWCOub46VBPNNZ/z+igi71Yfp6d8wgStqhoZ2SojhwxOu40EzT6hj+?=
 =?us-ascii?Q?ab7u+FJNS1FWaJV5FMKD74j6Vx8325dqh8Fr3YGQTIc69YjtT8fN9CSPN45y?=
 =?us-ascii?Q?gkKULYs1qwoE0FNRUzxi9/hpBtR++7zHDf7G8TXmJqetOCZsTWPJc/5OG1SW?=
 =?us-ascii?Q?5MKM1G6I0v3/ZWsLSHA3UPvUZiFa09dTR/u7gCKEddntSRksFnxdwIdcumbE?=
 =?us-ascii?Q?xyBoy9wcweO7aLh/aLmuxk4HwHrlP5eEgcvvasI0o7Dg4S4LiqGcyCRdyKHb?=
 =?us-ascii?Q?QLUXEpDWCkHmVxJFws47+oHBFbRtUzTQydZ5qv7bvTZG/fBpj0GbUZvlBmv5?=
 =?us-ascii?Q?KzdXDJ3hNBBoXPZM6D6In8N9WIW1nxxfronnL/UkldQi4ikySBXMkx7ARPaJ?=
 =?us-ascii?Q?nc1kMYbn6CdaGMejuc1fwLMqPYzIBc6PqkGFqeIEBQBWgs18oG7W55cckJh0?=
 =?us-ascii?Q?KumtozvmPXUWGSyFTHPHkvFrGNm7V/XcPRSkz6l+7BxWCf9xC1VvoRsM3wxg?=
 =?us-ascii?Q?hNV+Bqllmwe6FnSI3vMhOoEqu5p581aaeoxGpYq3oluRxIqg+wipaIwpmo3a?=
 =?us-ascii?Q?XCpowHHPKpqHIgHrN7iA5Co81YXuc0a+oyNxq72Bahmujgh883OUzAMk5i7y?=
 =?us-ascii?Q?8NP+kTZnp8YMb96sQdyIY2X6tokRLB5DW7an2VdrIKASDaiugpIjiqsWzPns?=
 =?us-ascii?Q?zf4Tqs2K12DykC7yr+KdxN38wURKqLTRgMm6U7tygNpPlj2ZRcuGwCO9RuDI?=
 =?us-ascii?Q?beBwnLsTNLDCbcHzRu7d35NgmnvJlz3I7iHSOrrH39pdXNAypWRU8grgbJ/q?=
 =?us-ascii?Q?gi7CME1RxrZY+BHbjjQwmo071zfee05w2KzW9FcLq4cSOJf7JGbyMxu4piPi?=
 =?us-ascii?Q?lNJuvQnq63pchUVTZJjIjBIpUabLGdqrJVf/j5uMLb70REkFKHavHZ9/TWZH?=
 =?us-ascii?Q?TjitRNnu53pSpE7iCcpWO5A1mFkYvqJyUqRC+gbdz8Hx0a0P0GEwp/4sPltN?=
 =?us-ascii?Q?cvwbYqZm9qP11W4YgBg7OyTGivylZ62JDAGDr0BPPSQHyrQOJGm7BnjUZ6Sl?=
 =?us-ascii?Q?UcG+rBeHXxzFd7kKWMl3mlagvAQq7Z20yfs+dIpBEezeixlj/DHG2+2FCN2G?=
 =?us-ascii?Q?VaczSV+dtqGLqGV0DY77C4rMX/gZdaMI5IjbbdI691NlNlxY4bmrwYKZRN4Z?=
 =?us-ascii?Q?ClMIgg+S4svxLqxqSK8I0HHYmvwRUNRQ5OhxII8jzJ4ESw2XTdQluU7VdTa3?=
 =?us-ascii?Q?LWXqmQfTHaoOs5ZUbItWQCiL+g9FDSXgXH5rn3E79psParqrUCOmL1/wKfa4?=
 =?us-ascii?Q?9bDKYjbvi25aE7c7FzjW7TipEbKnwPsRpaRDBp/Z7osQ1Q/wOemvHa53j8MF?=
 =?us-ascii?Q?Zy9dDxSqxYgP6xO/E97nQxfCMbmWwn27CLuAzmFx9GYjSfxU8F3gIifgQhY5?=
 =?us-ascii?Q?fG1VaD+oL1a66Yh111SgKpQT2PkJ9QJsLse7akcQYWqJuAhjohdL3lWWWv6/?=
 =?us-ascii?Q?6lvReDJCuyTWADGv5mYeIn9POuHhhrlKp7Jebr6cWSjhBJ93eDk+k620QtnC?=
 =?us-ascii?Q?bjPoUxJLRGYt9QzeCABQLCroespOW+oX5ljcAy40ilohqvXpoLR2ZqnPI9SG?=
 =?us-ascii?Q?Xa3b85HU4A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1440301-cb8b-41f6-981a-08df6444f4e9
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 18:12:24.0132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mIn+wHtxq06ftBtxvZ/YhZ0p3InM6N8IajUaqzyPbRAYXXGcquVdpjHyVv37DY/Ti0DvI3cZKJJ6HWoxnMDwhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7030

On Thu, Dec 17, 2026 at 02:47:25PM +0100, Ralf Lici wrote:
> Since commit cb691acd0e13 ("ipv6: keep a superseded pcpu dst working
> until its holders notice"), rt6_get_pcpu_route clears the per-CPU slot
> with try_cmpxchg instead of xchg, and also clears rt->from of the dst
> it retires. The comments in __fib6_drop_pcpu_from still name xchg, and
> list ip6_dst_destroy as the only place that clears rt->from, which was
> already incomplete before that commit.
> 
> Name try_cmpxchg in the first comment. In the second, drop the list and
> keep what the code relies on: rt->from is only ever cleared.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
