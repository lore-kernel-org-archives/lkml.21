Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003939;
	b=ib7+W6B20x+RF+9Amk0sGY62kzU15yZW2Cp9yJYoLY/aBsDy8Dp9o7qUmyMTNl5qK7VW
	 tUxo9EtQpH0yS8IoqvDVEneGTvUyh8W8y04Yr+7ERNYqkzQXX5Yd+52/SAdlA2WhQhcVZ
	 WX7b2/XenDC0aRBh/N1fWosAFAvrx8VKDZesjHo1Bq/q3uzO6AUiJqDbrlCwuLRgBmX3J
	 9xHBDOuhfE9bwsKwg2XIYFm6INof+L7UMfVDvFz3BjFeM7TUUAwVjLDUSuFgsyKjFy6J4
	 hw3f3qY0VlMoRlP8vUS0V1ouT7BW9TBS/n0ERRcdm1d3oMRXhfy+wnD9gyiYD9Z7JYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003939;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=nHMT8eGrYuVJvRq0TN3HiqPWnSeiCWgXBZHoKesuAvY=;
	b=3OJIv4as8k6eV8f/QUGQfzdioRVnbhFC6eiGRalUEYoR+g664slyC4edGkZhBXUc00R7
	 qzerctFLs7glUonqgu663KPavEVehr9XF+HY9y3zV5SIDpHYES/0r+2Tw6FHKPh5tRHNI
	 iVzlejq/oelKI/AnFhWKClOOD5gNn3GP9NUE+kaIcEvJHQ/nHQUTOYI6CpcNivqrJ3RCU
	 tyZF0Gnb7fu7Pc50jwcatpvTbby97LMCtHBTqIj2rLZYdaqQiHEWNmHdLHmtlPdZw9pUc
	 RCX5KmiJTtjqEQhesD91hQUBclOJ88ApR2kOpPm8jZPLkWOn1O9zHgx2gRyAuKJbPrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n0SlvDLQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.61
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013061.outbound.protection.outlook.com [40.93.196.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8E1606A31A;
	Fri, 11 Dec 2026 15:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n0SlvDLQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGuez3aNewFSAsETvZ0YFPGVkXUhOydj2ML8Ez9UxGhgnsAkFJuQqf7BTySkpevbEriRpL4a4+wsVSQG69u/RXqdXc/xJXVKNoyByFWpl4KSTGAuANwrGjWcwK2PTdsT7EqGTF5NF89mDtifDXh1dfMrtho58EZih10iTUzwVUwWFb+ukS+ZWpYfccftz5Onp+QuZJRceHyaUQYv4FVMYYIrihJfIxcsL/fdZydeRdUi7sCL0ZVLV4vyl6LyamSkC4BDjLs/MKh5yMZJFyVc6EkfOaAF+rWW+LJk5B/p02WywqL+eBxo8juouWil6dMQRjTZVHziYh/O3Zh+2qXdvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nHMT8eGrYuVJvRq0TN3HiqPWnSeiCWgXBZHoKesuAvY=;
 b=b0TUdOEM8Npoc/MjQXukuj2AbrFVQ5t5qLwvmPoVqBEuWmFgeaxorPV9scyxUhzkJHR3rqSljoGk/hCFvQ16DZbwq7xGuz+RFcA/e0xf1BJPJO1FKC2osUD8OKV7UbQbKUiWnYilfKppZs8qEZ3xDuJRWEfevEgEi+CZ3d81+ZeEJ8UcqMJX6jtdozRh887U1TDNSrHRD9hmE0I06UuwW8SDuLEyWDTBj6ZLdFyu8qLECMARZVgCcgsvC9xVgg7/FHpR+8TV2So+lMHT+5Ie1fUUV68/mDriwkh2m90ZdAmxXWqmuQzqOSm/QZ1XrMA9LUoozQvtB/p65pLK0Ic+DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nHMT8eGrYuVJvRq0TN3HiqPWnSeiCWgXBZHoKesuAvY=;
 b=n0SlvDLQnbNeWF6ro1lTIMoSvXKD0GOTgWi6kAN8PPVN5n7d79HF2cfag7h5QPfla2w5gR9OQelDQdAXQXViI0TBRCv5d8b95ag8lAVplNZ2mCzotgv2LnVQQTpAp4sZUiyTt64yWagxNvHJou5lZ6lnGt1iGQCAIHFJ2w6f66LCQz7vrrrfDS8qerByvgF+6zdJmSJ/luwo9XPQglv1EL9RpkuVz8SteMAyMfi3ce87rxEIP9AQdsKQYsah3859FuflP/fBrdF5raKtH8hidyWiIyy1Zuec1HsAHs1QM8BGrRJVnhYeBWmqdA500/kAz6Uh0IcdG5IIk/1bq+HM+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH7PR12MB5594.namprd12.prod.outlook.com (2603:10b6:510:134::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:45:34 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 15:45:34 +0000
From: Zi Yan <ziy@nvidia.com>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, ljs@kernel.org, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Date: Fri, 11 Dec 2026 10:45:31 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <14534DDA-D161-4D51-920A-8C780CA20A80@nvidia.com>
In-Reply-To:
 <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
References:
 <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR10CA0013.namprd10.prod.outlook.com
 (2603:10b6:208:362::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH7PR12MB5594:EE_
X-MS-Office365-Filtering-Correlation-Id: b96ce373-e9c9-4da6-3c3c-08df579dcb22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|10067099003|260925021911599003|260925022911599003|261028144727099003|261026121527099003|260925021311599003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	rxOkx32hP2Rsp7J2RTuGON9eN6ShvPVm/mfYbo5ew/pCSMiA5vCBwcadi819x3p08PIJBdP+J9Z38vfexnc3mpZT/r8yvpAsEGND6dvx9rGv9fblcAkCr7gbjFKxk34MmwysgG3bhLlaZSxPHwIe2SL+QXASVottHUy84zX4pvYuRGsvXGFPRk4sVdOGqKEclgF50BSaPVIWcku/F9oEC0jeYIhuS0hEQ0TelHKXLf79yRazDCvzIyaX4LP+54lQiCMvlEKfSydIFPwfSfLYgSWMGq+qprRnC69RWYVxbBq87nFKOBLE2ANh17/gO8QX6C+p5zPkFtq9e3Z2ecls2/3Y2iWUbJIb8UPQopTl0i3fkoAj44DYtPU/0Tbny8UV0BtAFG/I+b4uTv7Cw3qzF0SeKSpfij/njD+vIoxKxcRoC2Dy1fxUFV3NonXXM23BHeSjflmPTMO1uRoDipQNg+szVyv8UR38DzCjtJGw2tQOxNYOfkBnRrCLbO1hG6F/iBkv5G+ULoDm6hYHxk5fj8lcD1GVzvJA1/4/T+M+jPqYX+tVkmazZitWBaHC2Hd0QVtto65DIHLQ0gNljWYRU31IxC3rcPBQJmo5qPnSazI42Lt4lK8lUGisLWGWZTssNmt3yvVDKh18TvhNDyLarqVTf3K63wgoknxjRoRbSbc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(261028144727099003)(261026121527099003)(260925021311599003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7efhiYpCBHfSiUolmS6QOxLXtouotI9JHbL8/QZMw3/lDz0wPQn3AkHQfYP8?=
 =?us-ascii?Q?QDlBEStXC/XxELGt86Qc4BLkLrct2mX2VKANtEEheWlpf4GUMsJ6W+5T80rd?=
 =?us-ascii?Q?2P88Yxf4+Vn9ixmphWqNkhvoWkdVc6YuKvjfz2fFVXCxqEiWcLzVqTF20cBL?=
 =?us-ascii?Q?M1dAfXUHv6ix6XgKvZfmGkMbLDsx0YYz1hr98PsMmv8Yv/gKejSvOz9lVhg/?=
 =?us-ascii?Q?vkpPqk7o+aNN7PqpRIkM9vaqfMs/4IumdoMCUjZI1Orcr9vox4E6+koBDLl+?=
 =?us-ascii?Q?Dn4V+D0w7lDBdK5DSwWmejrY57pqc40a1RkVJBRMxiqsQcu9TUD0FnLFOIKB?=
 =?us-ascii?Q?FE4Qrnq4Cenz6VT2ff+h+qC1WsRMbi3HzCwjf41lNuL2uvJb/pgllSH4Nedg?=
 =?us-ascii?Q?CZ8779CSFaIKM+HF8wHVCeGCIuCSNiEwMdlGOwTi/89UXIBNOuAL7VRXbrxC?=
 =?us-ascii?Q?8mVdk7xwjWjW4T3gZk/sHBmWWxJtCB9LxXXhYVTuvLSisc7Q9YP76dyYIH/v?=
 =?us-ascii?Q?SjvtKWG8VRbA9lBQRIRtpzkBlGmRwjasAQZtL+lPmCrRmgSJEfU6oFlAQUOx?=
 =?us-ascii?Q?mdqONZNS/Aiav4En5Mb1ibWtMHWJ90V/0X/pMEEe4HLi+m0fBEcrbIxfA8jQ?=
 =?us-ascii?Q?8bOkbPb46uov/mT7XqFna6WbpbDDwM9LhX9umkIawYJO0l+HndCpS+8I36vS?=
 =?us-ascii?Q?z0Whyk/EZG955V1aXseIpyIajY23yO0vYRFPbTpv5+pu0zkWM0Rwh/63xvtt?=
 =?us-ascii?Q?gutNOxmOnSysToPIP5qQthyFX+k5QmcBwITM3WYGmFFWq7AopNUjlsn0MaJ6?=
 =?us-ascii?Q?md69fodH7SL/0f0ZEvvTxqg0Z548IEsTiQUG16BgvmB3oqi9ADnVIq3irz0S?=
 =?us-ascii?Q?4mP+7MCByPbFWlZ1saBrpyRiDKjulhUNqCCfql/+pTtZfSb2j2s6oluee1SJ?=
 =?us-ascii?Q?Av14uL+NfM1f8RpCuRZMl780H0owZZ/fl6hQzmgXGiMS4SUPTBYkWG+c/WvI?=
 =?us-ascii?Q?oQKTFQ/X9Hw4Pp0vDye6XXiPEd2Ccm4SjTKrB8BG0Ith540dQprBQrjpFJ3W?=
 =?us-ascii?Q?8TXqabwmtdjzmPFWDvuAsxgz1oygpfby+nbp2jUj1Xu7hISPINv/Nm1W7loE?=
 =?us-ascii?Q?3M/jWz+IQmkF9JGIu1bpHiWgrrRCt3hq7QKgInMOUP45elmXrR9iIUcJsE7j?=
 =?us-ascii?Q?pPt47/5+qJ19ZYX5/fcl9POLGFyb25rriVh3/lqp8l7A8FWKWeAcRrjwFwvH?=
 =?us-ascii?Q?XCHSXhuYSzJhhBNYO3zHKXsoIaey7i/UhkqWHMEkSiEUPxoggB43Il9fsqAh?=
 =?us-ascii?Q?Jl1gErjEDiCz2L7B1JiFHrxP7bCE2NJwUfSNl5MvC1PefjxZ5P22AzrCjA/n?=
 =?us-ascii?Q?bZztcK9wsJtLDUUAioUesi1nRczNWM/p3UHrID8p8ML/XNdAPyedbXOWiOzH?=
 =?us-ascii?Q?76vfi43PUw9xwsWVuzE43DWccwJKctGi+UuaLDqN9qh/aHLpqBWaG4hN9t3T?=
 =?us-ascii?Q?mv/RFvWmEEqPgSu4GOZNFZBoz+ZlP3r+qcZNOtDn0qLGpcaN8NFGf5KAvLXU?=
 =?us-ascii?Q?2c1l16+Nb43iT9md2kHB6Hp4qdHIE32A97Dw3Y3SWwHc21U4MFuhlBfVMKu/?=
 =?us-ascii?Q?RO/Cju6XHzn+v2bOUXXh7S9WgvzKrhls2qymBZUrTFizlRp4PE4rJyREp0pe?=
 =?us-ascii?Q?8mKZYObRNPJ31lq+fdSVJoDoZhGxZFMYH2bWElAhkJ/pLZVf?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b96ce373-e9c9-4da6-3c3c-08df579dcb22
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:45:34.1686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0vRKqSofOOQpNGujHHhzThxgDE4BeL4QffA4IJv6iLmt6kqf8tCjXo/J+Q/LQuL0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5594

On 11 Dec 2026, at 4:24, Baolin Wang wrote:

> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force=
'
> options are testing-only configurations and shouldn't be exposed via th=
e
> shmem kernel command line.
>
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validat=
ion
> because huge_shmem_orders_inherit had not yet been initialized.
>
> So drop these debug options from the shmem kernel command line and upda=
te
> the documentation accordingly. They remain available through the
> top-level 'shmem_enabled' interface.
>
> On parsing failure, fall back to 'never' rather than the configured
> default, so rejecting 'deny' does not unexpectedly enable huge pages.
> Update the documentation to reflect this fallback behavior.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@li=
nux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---
> Changes from v1:
>  - Fall back to 'never' instead of the default if parsing fails, per Lo=
renzo.
>  - Add reviewed tag from Barry. Thanks.
>
> Note that this patch was split from a previous patchset [1], and rename=
s
> the parameter per Barry's suggestion.
>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.=
alibaba.com/
> ---
>  .../admin-guide/kernel-parameters.txt          |  8 +++++---
>  Documentation/admin-guide/mm/transhuge.rst     |  8 +++++---
>  mm/shmem.c                                     | 18 ++++++++++--------=

>  3 files changed, 20 insertions(+), 14 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
