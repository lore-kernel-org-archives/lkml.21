Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796446340;
	b=kYH7aYmxZp68HSsXZ8OS5Nk5AbGh5F8W25E1yq3XSk5ghxR/OErpjMHvSgmzi8TjjWyX
	 r+2g8eewTajfOBV+6T8hj0ow8rjTbXmF2I9dEjtlA2jONRXXzQAJ4vpTfVnoBXy+eBFOO
	 qiAEMMLbl6DGTx/5KpO99eLikJ69tu8lU4emlNhbAy95ovcgKlbjaAjoas21H6f0N4SYc
	 7xyN7Q6WfLoBwrf5DI5XVssTUDzpy5KNNSk3CkzI/QqTf6HGDmRWfXimx0iSLMFx+NKXP
	 MpHLxArz38WqbQ03s/cju1YOgJAV9vcJpJbV4BTo1xYdGswXopSuBe0t7WGx0WtQm5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446340;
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
	bh=nIQMiiP01+XHAaE+rbRigEv+1D+0SKZwPpAH/b4kiaU=;
	b=nmz7OYxY0DzfduVXrJ5HjarywSO0UClgDHDy7ibf6MF8y6feVAF2Hieay2PgiCpGzdtb
	 iV83SV7y1/bWEwaCvuwoklvgEfU98+FH3baVMtyDbLNFFUH0x/WR5EMmjNyIFQsZlFNWk
	 59C5RRnII4WZ5xUUhifatKAdYwz+G51I3yLfKfUUDOpF+g34PWwxYk5SOXo0P/mRbNX7B
	 eIU9fHk2TRIyqbW6HvpK8z/3ZLejJzB2pJHsV4u3rSyLnBHFkVqEt8OldGnJ0xy0pOj/p
	 HCH1XIEwHzbzWobTmyu3ajFon/SvVXCJ0FqpX28QY9AKwH3EvBmWscQmYmP6oKVkN1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BCWmrzC2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.40
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010040.outbound.protection.outlook.com [52.101.46.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A67F606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A67F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BCWmrzC2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kqzlu+hryp7FFSpbqSle2r3f4L0WI9d9Ihwkg3JE5rWx/yZZL/XOQtojNOnvKW5mprtqZpBpKnt22G5FySWmbetUIinnNXx9t8oQNXs+T3rIyc8oHw8dXvWsQjr9rX8rl663frC0c60An/26NPjc5VpL4Q8sY9Wn53QROGsOxOId6EKE1ZnM0ghYovr3p98Dv6aiH8um6W2eqvOYTitRne8jSlaeDN25IlbD+3FsN/7Alq4U3WkQ5aDkwcm9UiCW9U2anyiN5zn/89D4YTJDKJG70V6B8ym/rXVmxBXGKm++SEug0+4VHA9d9ZPLiXuNy8sEtKqHPuX/YOlHN5QuvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nIQMiiP01+XHAaE+rbRigEv+1D+0SKZwPpAH/b4kiaU=;
 b=JyfYkjXEilOvC56XmnXHBz2lW55sdmZVfGPWq4RJXXNBmLaEy7NFPyjhYCZwS/TNa4apMRpBnhG8QxU0/USY+pnkRBTjGpVWR6n14VSqBd5rVpveB0Q+gDnePcNRssi9VgZ1t/RhRowpHen5sRpN0mnxp7NUBscqPylgeWQiusstVcPd0nxK4wc4UwHju/H/z82FsjTWwsN8+JVNJXg0cXSwjY066JWpoEu69K2KexeMW9JzP00rDYa5Rq3PSYIjYoY5nL7I1nDXxKG4U0Bqhivl+q23nX7Oci9iLHske3qiS09Ai9eXTl13CBAcBjgDW9lKzhZMt1gXDcC7xpWMpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nIQMiiP01+XHAaE+rbRigEv+1D+0SKZwPpAH/b4kiaU=;
 b=BCWmrzC2X9M2lBJBmPPM4Ia+7pm+qpGWxtP2aTkwJ12nfoNEphoAgX1O/ayeHiNYRirlb8cc/YVYG1R2jo+R5DUPS9EBcbMJcTwVnReCuD/lrcJimm/gvmFLitfQywBWfnmN+UdDtx2hgifCw4NzDpHaul8o4ii51aWIgcvcuoCdkDQT4YxPBJxGSPlnciI2ELgR/cbHv/RKf7fshcQY7SAbpCiWkNSfG8dWKwc3ypi8lf6r7eHpYfCRW+Tg3cBCIesHRKD+CHXddMJyuCfwkv5x5TopEuI7kc4zK48mkmxGp5+X02C7I3iC4pNgDjoHVN8dano3raw6zPDy6+RNbQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by CY8PR12MB8265.namprd12.prod.outlook.com (2603:10b6:930:72::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 04:52:15 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 04:52:15 +0000
Date: Fri, 4 Dec 2026 23:52:13 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Jonathan Cameron <jic23@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] bitfield: fix FIELD_FIT() for values that overflow
 the shift
Message-ID: <axOYfelI5jJgCIMX@yury>
References: <20261204163317.924658-1-kapoorarnav43@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204163317.924658-1-kapoorarnav43@gmail.com>
X-ClientProxiedBy: BN0PR04CA0027.namprd04.prod.outlook.com
 (2603:10b6:408:ee::32) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|CY8PR12MB8265:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a6344ff-b433-43fb-d753-08df528b8858
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|366016|376014|23010399003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261022075727099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	p11qO5xkRGN62xt41IFO0aiY3S9qymZ/d6e0MMUk5PgnV5rz8dq8d5ebs10uWaF1m9yuGchCguPVT2cMdob3hJ3zBMKPEdsKo2d2YUn/8NSGlj2AP+U1vsnNminpPlSfPpsdTUETvRUU8mbFUMDi9SKOvyw09qVl/llDAwGcS5b40gP3tNn+UyHS2zBNbaQ9xa+q40zfokvw90cLVjMeDR3aI80xAmBwAkz74+vBDro+yRDXCpu4pk9H27+IsQj5Ep8+TGv72JV+dXblZw39o1+cgHF+ZiUFqkXZgMJCsGpaRl9Auo7aRaZyS7d/QqcMAbn3PiDLvyXtW+itxsZq74/XNCUd9Jz7Q0f6Ndxv1nlBloo5Vtm8moeYPhIbge9fYgWCSY1AbYrSnaXCDLO0kw9zugRRicI8UvCF/iKy3LsVG2LlIvbLm+o381MC5/HvTn/AgIbCDAhJvpae4ZTRza5QOyFs1LvR3yfiVTdDgGLwQbBf+ID3OeiR4xdjj7CXNx2P6oPNtZHLxoINskTXR2iaBpG5qu5QyKzih2pU+z3kntEMrOi7CGDZnl15w17I0+ruQ3Tic0+DJWTKD0WUZ/9ZIB7i3j6jY3+02yq1XgYgCQTUfRKC6ziD/WmnkDoT3A69RH4yPsXSj2WAdRz7vSN6ja1Ac2xqz2/Y+l06GVk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5o9s9bKmm3wqDfg+Lrrdf8ishL4NHABQgg7VqXctZZGASwzkFWOS1qb+CZyJ?=
 =?us-ascii?Q?ADpw52+3u0NT9MNIKzd415QiV7+hMS8nYbpiTGTIGuNa5Jl2uCHHMCobTTvk?=
 =?us-ascii?Q?NiKXfUBXtN3Ol7GtH496yk3+V3tyH1iPIWalsXrv6VO3qsu3X/xcU4wSzJ45?=
 =?us-ascii?Q?RtZzBbdi3YneHSy6vPD4DuX0OmlwhtH/ankChtcp4/OF3yh7jRqWrFPscH8O?=
 =?us-ascii?Q?clmbbMnj3pgRFm6u53C0LkRBLAuKv71dd6FI2MQxvUjeEkCfhYXO1CnS54TA?=
 =?us-ascii?Q?yFutfwrfIozPInhj5ymgM7SFd1Hrz98EQBULPnKLBQbWXcakA5uE//qa6ozs?=
 =?us-ascii?Q?o5oFuLXUHFo5niR/0Qabai+AC5152wdmNOx1S844qCzdqHge2WPV/7hIMxWK?=
 =?us-ascii?Q?Lk14X6ZAJJfl0FAoSX4LL02YaZ5BX1uS00uiYPPC25WyE7yoSOjoDVW97UXL?=
 =?us-ascii?Q?qbfVDeBIYlNuVSxTF7OToNihlBJQymOksHa+kmA1CEhWh61FLlq/dCUNnILc?=
 =?us-ascii?Q?Ez3QpPfJSQIQHGA5WLX/XIn1Ch09qL0coc5447FTQTIHNensPwRZkfgCxhAk?=
 =?us-ascii?Q?Robfzng6UvQm5j2HlQ9/VIzY8tWSNd+qXXva7i5v/QcM+oryU4oKNawOjgr/?=
 =?us-ascii?Q?6ETgP9pmdj1wmzxZZbEZmqUAIabhUd2ga9oE25gvQ+2tTbo38Ufw/OzsqgFj?=
 =?us-ascii?Q?r9NaApApkd/j4ZxsPvnYnwxuOpkjqZOoyjpjlN6cwpmjKDOhLrJJO/DL7YdR?=
 =?us-ascii?Q?q6BdKCDcn/9ZV5WBVeKttiCIz1Syb3SPQCUguL+LWmHlt0iMgHv86X86uIAv?=
 =?us-ascii?Q?8wFbVIwYUaLk6RimOcGr48TGlrvI4+00nGlf8YPnfj4M4gQuN3o0PjMO48qk?=
 =?us-ascii?Q?UDbS2GszuThgGGCGehJo2GJVbVshHsLI9dshtvcoyxuHmwT9hm9PFRMo/fZP?=
 =?us-ascii?Q?L2UNQtH8klZYnhGbQy8hHTsdUOmhiJ0BWxSf3XmeDMA5hb88y6u7v0k0GCxz?=
 =?us-ascii?Q?hUhR5aVGkDs+1kKhnM/mgpJJsaenKjS37DSmdQ7xpXseeSu2+inJ1OFCX/eU?=
 =?us-ascii?Q?vVuyEQwH5Ak5koFiRYVXfJOaOFE5N+e0kYfVBRtx/wpJj/SHI03kzOpNxf3k?=
 =?us-ascii?Q?R2o6i1iQX6Xiq6x5xO95Bt+DpYka6QL3Gpe/DmScSrCBmzQNRapEZbHWfF19?=
 =?us-ascii?Q?qzPy9E53cKAo74SNdo3XDrLc25s1GgckU22GIgQr26MSMoDkFTMYyXhr3gVK?=
 =?us-ascii?Q?rhAOmGU1XRO2NDt3xbaIi5T3R1SJRzxKJn/A/gsBsIHNi2CWazbWTe4cBkuZ?=
 =?us-ascii?Q?VjAlkQefPlmXfH1UL3LOOgK5qoCXv6YzZ3QUmoly58W8DjXH0jU7ciNScSZL?=
 =?us-ascii?Q?yZucvgx8MXFOQy+4IwyC8Xz59lqKFoABXnp1X9v7MBN5bcdxDjIQfX5Tykvu?=
 =?us-ascii?Q?AilnaMMzqZsXWrwxSP+Xcwhyk7cn2CNOOeff9RByvZgq0x4rvo6RVhuXuPZX?=
 =?us-ascii?Q?WgUxSvV9LrIsU/pVeSjkjlTHgmFid+dI00+O6hJe9l8ikLe4+RaXJExdlxmB?=
 =?us-ascii?Q?sxMQ5KsnFCN61z90B22tl3nNA3kEMbAaUtd/Cs6bdgNe5ul0PVVSY10vdI1P?=
 =?us-ascii?Q?g5vsHhx+4nIXUrKlSFYr+64FlgImrkWN2ygao4/Ek2tZ8g8iLtXy/2Xy3DAJ?=
 =?us-ascii?Q?n4akAcwOQzbtEGc6eHKuxqdHzuxUE2jwNm65nasjLssp6ClYgXgdTH5cU9xz?=
 =?us-ascii?Q?B1koxPMD4E0+xdhIM6THV89N6Br/oJeJgfgf4yf9EgaTSKnqBezQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a6344ff-b433-43fb-d753-08df528b8858
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:52:15.4660
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: imtEOhH+XBuqvStDEnsW7jDMSLn90sO4pZx3gxXmqElXqB/318FXMk/deChuCziFyI2QZ0cvTayySVpgc9brvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8265

On Fri, Dec 04, 2026 at 10:03:10PM +0530, Arnav Kapoor wrote:
> FIELD_FIT() shifts the value up into the field before checking it, so
> high bits that fall off the top of the mask's type are lost and a value
> that is too big passes. On 32-bit, FIELD_FIT(GENMASK(9, 8), BIT(24)) and
> FIELD_FIT(GENMASK(9, 8), INT_MIN) are true; on 64-bit the same happens
> with a u32 mask. This came up in the aw96103 v2 review on linux-iio,
> where Jonathan suggested shifting the mask down instead and asked
> whether the compiler still produces good code.
> 
> 1: shift the mask down and compare, as FIELD_MAX() does.
> 2: kunit cases that fail before patch 1 (on um and i386) and pass after.
> 
> Code generation, FIELD_FIT(GENMASK(9, 8), int):
> - gcc -m32 -O2: cmpl $3 + setbe (was a test against 0x00fffffc, which
>   is the bug)
> - clang ARMv7 -O2: cmp #4 + movwlo
> - gcc x86-64 -O2: one instruction shorter than before
> 
> Not changed: the value is still cast to the mask's type first, so with
> a u8 or u16 mask a wider value is still truncated (FIELD_FIT((u8)0xf0,
> 0x100) is true). Casting to u64 instead fixes that as well, but gcc -m32
> then emits 12 instructions instead of 4 for an int value, so I left it
> out; happy to add it if you prefer.
> 
> Tested with kunit (bitfields suite) on um and i386, and W=1 builds of
> every non-arch FIELD_FIT() user (allmodconfig, x86_64) with no new
> warnings.

Added in bitmap-for-next, thanks!
 
> Arnav Kapoor (2):
>   bitfield: make FIELD_FIT() check the value, not the shifted value
>   bitfield: kunit: test FIELD_FIT() with values that overflow the shift
> 
>  include/linux/bitfield.h   |  2 +-
>  lib/tests/bitfield_kunit.c | 25 +++++++++++++++++++++++++
>  2 files changed, 26 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 209e46e8890d3618ed883eaf816625d9f22df52f
> -- 
> 2.53.0
