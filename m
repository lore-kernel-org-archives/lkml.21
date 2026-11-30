Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030416;
	b=DGNOjQm30n3nAwul/uCl1vztH4XRhu8Mf8b2A4KIqH5m4Vke9/XvTA+frAyMBu7iDJB5
	 tctP+zti5RQw1k+nbM+rtYu/AtRx9FiZA1Ok6JEMYnbAZ43RRl50hy1Sf8y9o7dcmqbcI
	 wZaexI3RCjXOK6UWbHUvfkGjYTUVoBKxY787KlynfP37XLI1y2Tw22LefAdqW7iKqsc4x
	 iNSYwXhe9ifsnXj/2veUc/vrHIGO3HFjlY06hSq4OoF3Af6BdYOLYnbQ+Ju0chwNhGS/m
	 Awn9kcDCZRvmDQkD7atzCcaAseVb80YteZblvx+K0GsNmAVF2eEVepUGZyZZCKKeKDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030416;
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
	bh=SDtNVIVgoc44eqKJtz4aA+MYjI4PfZtA0/57BQKPPvI=;
	b=L/2evkrmwzwLDu7sIGFPQ0UwVICuvATnaimKZoXzx0RqiZoC/nspaLdYkLR7DBKyvmZf
	 I1XoRGInyixZ3n5hw6Gvj1ESMi4k8IUjOdu/oVKDD6uXrFI11mB2giqljs20kQqERaseW
	 vqMulVhdP1WVkXyJQshs5c6WvdZYLeWRLcZa3m+n7S1z8MixakFCxGisGj48gAevDUmaF
	 NmMufxGhwaydpRcZ7P249wRbKqCzfhWQAuf/pxU2ImOrT4hE5PIw3DZHIELlpWqy6PcH7
	 pmwXVlxGYWpLCsFquDAu+49rd5/e8rQ2VBN4fPIGj2GFUj9AuKUOW18v5OAf55LkbuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="YtISu9/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.21
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010021.outbound.protection.outlook.com [52.101.85.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A12606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A12606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YtISu9/q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A7VnzLOR5GmqzP9L3FEUBc3FsIyq0MiBw60QCkK92711ZnVAyh+1P5PtLy2eY/eR/4NPgYo3I3mhynAASUe63+4Og9nyzRj4pJs7qFl1F/WFJLonCWuHlwGdCgdZ8OiuF/D4vkhT1R48XDWURgnZVxUe5H9kFQ9TeQUE9gOXDQxMPDaFp0JXcViaN1IQnZXaiYkl1aDo2aVkAaph2+mHZOrYRPiWFrQqgS1m3hf2oYytA+0q+eAI1lNanu/Ka1j5HCptG1ssPR9GxTnCeC4zksB5CBVgHAr7C4etvIZD8DURfJx55fEyN0fVOGwUbu3Ul2Y0HrA46DHAPETk/jPpew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SDtNVIVgoc44eqKJtz4aA+MYjI4PfZtA0/57BQKPPvI=;
 b=YOOGrwSNzpXk5wRhG7gULsNYO/Pv16x0IdLoM4soGMnVTYI4Z9CV9rPz9brGpbABcLkpw4YM0MU7xPq65+ZO3vCKMTm3q94Yc2RIcgb60E6JusJFctN4F6TYsW1T97xPPVEXoT6fH1hoXuTzUyRJtBwgiO9f8gDAUZ0VHQJ08WkpULnt2kTYstWm2t28lC+ZBMCorgA/VfmwnX7d2X+IhO4GWoRbSKKL+Wjp+EALEGZK0Nk4El9HGSsknSqPGhlxTFFdzBgHWioKaANUbjxB0Qi0KmupUL1JQqszSFgwqL+FliN85yEkDyqIgYpM2TxElA5JzzMlEGnkqHdnJutfDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SDtNVIVgoc44eqKJtz4aA+MYjI4PfZtA0/57BQKPPvI=;
 b=YtISu9/q0cc53HgOkRv9ED5tCAhBRaN7D2Jv52AK8iRJgQNOOOZwqnW7KcZDMQCBOkIruVrpvevcisZZRtnNoaLYiLq20dI3iOJwwWlr7sgQYuPeMwSJIWTL22YEPIZGyQwqW/Gz8AEB2sP9iVJJe1wmwDXq/5Oh451SW5m3PvZFiOpZ4NA5koRYLbik7E2zX6Jue1c/37lJdqg/wd7bQGF3S1LAyJnfCOIWkFU/FX7ou8mmepaz4mS6f0kNVT2pQqiEoS9Jofw4wDCehRTdjO5feXkNfDDwHOOK1UeJ1JLcbgdNNJP2V1akDm5r/sefMb7l2IW+LaY7OrQ1G75e2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS6PR12MB801076.namprd12.prod.outlook.com (2603:10b6:8:417::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:20:12 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:20:12 +0000
Date: Mon, 30 Nov 2026 10:20:04 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Christian Loehle <christian.loehle@arm.com>,
	James Buck <jbuck2005.linux@outlook.com>,
	Usama Arif <usama.arif@linux.dev>, Tim Chen <tim.c.chen@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <aw0_xCiGwDwtuIyw@gpd4>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130081607.3814336-1-yu.c.chen@intel.com>
X-ClientProxiedBy: FR2P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::7) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS6PR12MB801076:EE_
X-MS-Office365-Filtering-Correlation-Id: 090f8ddd-5627-4c35-e3dc-08df4ec322e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Kd10Kb46fvnJ5s0xUAabztae1/0CHy4EAzINhe6D5dxtGC4Q+HnphYBxcDt+KpE7SuXHxOByeJK8RYqm/fzrHLN5LKYEgZRhT/dHo+HkdH2Ii8JM58NhFnsdT+xC8qdYBEB9y0Mdl3VCerjZ+IJS1epDupGXgHfEjaOfiX4dZQUVrZJBqTr5FZbsIBCKKhD4K/SA43LM6RAF9dc6Lm4VR0L4sfVzDNbYdpNiTxCE+yTrYIguwhZmVMj/hU42A4RMzbyDzXp6VNuuFh4Utm/OwCh9doxQGbAAq/fCwdkgwe9JkGCIPVgnbZU63mcJwhBOHddNTpk/Gl8mtVCVv8RKV2WCVcmzWoWeOeSW26wXUrmtWr9R2QE2QllT7vlEcCixtAzO3cnSkM/4V4IVZvRAx2KtpSOM1610QA3ZDAMC2L8c+/vEMiajgc0CFk2jElfCVCI1NPWdlXNJF1IHRXRJIZWcsRYF3J2PgLMSwfCqiySEV2QBiug+YQbIwJSAhzcRsNuCYwN7HdnsZ6ZEYCTsRvmusqFTZzixzSPBZOPIIfa+nEXCWJvOIwoymRrNuQhj4syW9Ltt15bISlphv4v38vLGkz5A+gxsTP7BGkkSVlyp+IKRF28tSZ07TIwqN/mN1W0Yhdujy/WcAmcZpHkQUuco3XYmxk3CKwfJxAo9DtU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pcrxAYsqXNtjp1Cv5fYEybyQSbWaL5dr3HhFBtwB0jos+7Nkg4nbdQiBP30H?=
 =?us-ascii?Q?JaDxzOcdsPDmBQYAbfOeEUrJvS9CwXC4yZY96Skt7n9SF5M9D21LsifA4rF1?=
 =?us-ascii?Q?UErMc2lVqyVUKDGFJPsmvWunxhYmRsXhCcShcuA4dZgCkw3m0pbmYVcps7YY?=
 =?us-ascii?Q?bXKWpY45FYgnp+Z2MWVEhbDmmTBovlrwj5JhsgNcQM2C4/ET2iLNXR7peDfn?=
 =?us-ascii?Q?9HQgWnRKZ77waCfoPnnEEO7Zv2y6nfgZgjBXOCVcHTcFkfjOzW/PmTTDe3x0?=
 =?us-ascii?Q?mEFPJWlZIWuHks6JgV/U3P4tSbr2sOF1J72zByOmih4NXI9drGzb77KULekj?=
 =?us-ascii?Q?bAsbZBQGCY/840kYf0xXN1oSSYhmZklu9psxk84TXJ0mjftePjxbB5xzIaDm?=
 =?us-ascii?Q?U3NOAuWR80h9QjfsKbqdB/2JsDWzuFiNVaC1Ip8jFEIIs72SyzNEQNRf1p4G?=
 =?us-ascii?Q?/5y+6Io6xAnv7sML+H9wYTkw1lNKvbAnr/9+GjflIBvLbAtKKGlBNIyP4BG3?=
 =?us-ascii?Q?xdqBFkiBhjJ/oALoZse5uD3dWE/WZ+TBFaZkIX9xWhhoI545WPbmdz9d+PEg?=
 =?us-ascii?Q?Gz6ZXTgyUb30ihlnKE2KY+ARIrENQ7NpwfDdLG6tuYIJfFBbVzpqbozrM9H5?=
 =?us-ascii?Q?f2nDN3NwtywSMcC+lfDUjQ6QbTM5zDUutuG941VWdy5mWx8nVDeQTYhyVswY?=
 =?us-ascii?Q?/+lLh9z+kerP9CZCecz8Jm3NoAYWKePuEsvGOQpoSpWA2Uz0bD4CdFiCgZdC?=
 =?us-ascii?Q?8IrQ42LMeOx92H6cgpGa6glwIDKSTQWUrWSOXFA/RwekxnKozzAhWzoR36RR?=
 =?us-ascii?Q?sbRq9mx693WwlgKfISJ/oiKGhXYAeEJmQ7O/tYazM1RVRDKl+2Z4u+jEJnxk?=
 =?us-ascii?Q?hbxEbMyGDSoCXXgILsMDX6NOSr/R7CKNwJxZwoxy1D86953q6miQMmz5DubM?=
 =?us-ascii?Q?sCtlQjwzvkbLzf5o270cNsYDL01LTioXUMMHMxSjKW2RqJkpFI0eRFHm3fw5?=
 =?us-ascii?Q?tKqanDGvPmMHd72t8ooMucE4WlV1iF6uKTpsr+DdDclT34qbuTDzLxzMMfbs?=
 =?us-ascii?Q?Q1gmB3l95l5xLKhYnCZD6pD5TatSoOelNq3tFK/0siF2QWQ5IKPKDa9b+BP4?=
 =?us-ascii?Q?BL4zpQY/0WhbBNhD4wqSTUtj6f61WzHHJbCPpZUZ2E8WBI87zbWbw6udTMzY?=
 =?us-ascii?Q?9Y300HP+sg12lQXiSeyGMzcK/GdfGJjkCX+aQIyX/eM/56FVKcL54YTsxyUJ?=
 =?us-ascii?Q?ujVJt5X/jxgbamxBpaezyF2Gh6iwPGtsLUoheYYr6RPUlmo+Bh5+ISNWRERQ?=
 =?us-ascii?Q?+x3xE9t6xL010rKN6vzJTXxTgscwRYb7COD94AlMWtEt8Cz+/sSfN/cd5WYV?=
 =?us-ascii?Q?ncQ6P/h/+oxpJ0UWWMhxWaaifU6PhdyNPkQ2q7NIrPNRKoZhXpAdw8hpL7GU?=
 =?us-ascii?Q?kOjxT/4bbwyXne6bZvSL7ND+ZqZq19TBunMTn8wO9tBZPBkYkWlKZTDZ+LAR?=
 =?us-ascii?Q?sXOsP17A3xdxGlxWNZ7bOsQFem4fwQn7CZRHh75GXMrAX4L4aJipKRKJ1L0H?=
 =?us-ascii?Q?z2RovCFgwv8ffnTbpMrePg1JfWKKAXivPxNTRdrnUbCTWf0kBulXRQjhWqWO?=
 =?us-ascii?Q?2dens/Dn1R/g4jHLj41eTqzqcTg0NzrEsZlybTAly00NU6btBw7PWN7GUH4W?=
 =?us-ascii?Q?mQAci8aIbCh45MqUIAEL3XW38JNNXIZRKgbvQqwn0LDzmZEL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 090f8ddd-5627-4c35-e3dc-08df4ec322e2
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:20:12.3519
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QqoYdSygnBENwu+ZTnLIm47uGEg5qcc9nwTPD+qRVOktEEoVcNXLOkv7ZCmTddFeO2izeg3qrOeD7ZQh8mtIug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB801076

Hello,

On Mon, Nov 30, 2026 at 04:16:07PM +0800, Chen Yu wrote:
> It was reported that scanning more CPUs on a system with a small LLC
> benefits the workload more than limiting the scan depth, because
> scanning more CPUs does not cost much and work conservation is
> preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> to select_idle_capacity()"), James reported that one CPU-bound
> multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> impacted a little bit.
> 
> Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> behave like a 32-CPU system. This way, the scan number can be scaled up
> for such small systems.
> 
> The effect is as below:
> nr_idle_scan before -> after the patch
> (LLC = 8, 12 and 16 CPUs for example)
> Cell format: util_sum : nr_scan before -> after
> Util% = util_sum / (llc_weight * 1024)
> 
>   Util% | LLC=8            | LLC=12           | LLC=16
>   ------+------------------+------------------+------------------
>    10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
>    20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
>    30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
>    40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
>    50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
>    55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
>    60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
>    65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
>    70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
>    75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
>    80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
>    82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
>    84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
>    85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
>    86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0
> 
> With this change, the regression was gone on Orange Pi 6 and Radxa O6.
> However, this change can not deal with the performance regression on
> Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> be carried out for the large asymmetric CPU system [1], considering the
> number of idle CPUs besides the utilization in SIS_UTIL, e.g.
> 
> Since Intel servers usually have >= 32 CPUs per LLC, this change does
> not impact Intel servers much. AMD servers have 16 CPUs per CCX, testing
> on AMD Milan showed no significant difference on redis/mysql, and a slight
> improvement on hackbench/schbench:
> 
>   =========================================
>   hackbench threads+pipe
>     num_runs:      5
>     host:          AMD-Milan
>     kernel:        7.4.0-rc4-sis-patched+
>   =========================================
>   G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
>   ------------------------------------------------------------------
>   1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
>   1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
>   1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
>   1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
>   1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
>   1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
>   2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
>   2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
>   2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
>   2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
>   2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
>   2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
>   4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
>   4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
>   4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
>   4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
>   4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
>   4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
>   8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
>   8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
>   8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
>   8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
>   8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
>   8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
>   16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
>   16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
>   16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
>   16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
>   16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
>   16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED
> 
>   redis (redis-benchmark -t set)
>   =========================================
>   THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESULT
>   -----------------------------------------------------------------------
>   4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
>   8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
>   16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
>   32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise
> 
>   mysql
>   =========================================
>   THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESULT
>   -----------------------------------------------------------------------
>   8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
>   16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
>   32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
>   64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
>   128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
>   256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise
> 
>   schbench
>   =========================================
>   T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
>   -----------------------------------------------------------------------
>   2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
>   2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
>   2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
>   4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
>   4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
>   8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
>   8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
>   16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
>   16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
>   24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
>   24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
>   24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
>   32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVED
>   32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVED
>   32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise
> 
> Link: https://lore.kernel.org/all/20261113153157.2495664-1-usama.arif@linux.dev/ #1
> 
> Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> Reported-by: James Buck <jbuck2005.linux@outlook.com>
> Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD442@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> Tested-by: James Buck <jbuck2005.linux@outlook.com>
> Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>

Looks good to me. I also tested it on NVIDIA Vera, no regressions (as
expected).

Tested-by: Andrea Righi <arighi@nvidia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> ---
>  kernel/sched/fair.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..15ddfce49cb7 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -12936,9 +12936,16 @@ static void update_idle_cpu_scan(struct lb_env *env,
>  	tmp = min_t(long, tmp, SCHED_CAPACITY_SCALE);
>  	y = SCHED_CAPACITY_SCALE - tmp;
>  
> -	/* equation [2] */
> -	y *= llc_weight;
> +	/*
> +	 * equation [2]
> +	 * Scanning a small LLC is cheap, work conservation is
> +	 * preferred over limiting the scan depth. Treat a small
> +	 * LLC as if it had 32 CPUs, then the number of CPUs suggested
> +	 * by SIS_UTIL is scaled up for small LLCs.
> +	 */
> +	y *= max(llc_weight, 32);
>  	do_div(y, SCHED_CAPACITY_SCALE);
> +	y = min_t(u64, y, llc_weight);
>  	if ((int)y != sd_share->nr_idle_scan)
>  		WRITE_ONCE(sd_share->nr_idle_scan, (int)y);
>  }
> -- 
> 2.25.1
> 
