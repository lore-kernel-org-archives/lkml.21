Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837523;
	b=f1QEseUpZxB9nUK9WY1OP3r82jWHURjKMPu1ptDkxozoSuaVN4lGSCPw17Vf7BU1D6rq
	 JWkfx47DHcATATkP4vTOHuF8k3wh1JmoAq/vG2sj5Ka6brhH7H3YNTgWtHJOA4OpjX89w
	 JDPZhuTc8OvujFBk4TgQUeG/CRXHRhwLGs9rv5bwYe7wgUvmxNvR5AmTGFL0x2Bfwsv9V
	 TSywUg5rqw8KDxQbUBfdv7Q7jDyg1645M/yfBHUc2wJu0G0se7NDCp9A3mderl/GfshZ1
	 XiaW0pUZkL8vgCHO7bVKz7pUtWfuCunV+T58rfw8cS/geND0JlQUopNlUW6V6220UrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=ooQUgTWoM3RBtzrZfO01YfjGPfYKOnDZQ5rDj8qr2Us=;
	b=2/AGHXiR3XPyv5RXovWlb4W4cCiSMKyKMARaCUDic6lIrLt+af/oaxncQvTeJbpCCoHZ
	 Oo2Ny2RG+IaG4NGd+gID0SSLNIA7f12Uzj9yenOtmR1aCb06C9eEPV3NA0O00m1XUKGko
	 L7DK8+y4lMkH3wp/JzcEZjRrIGjkxxGAsBL8L5wcB2MYmpkMS2KV99/i67Kun1GcW7W4K
	 bSxEb5vrIwf5lRgdF8pZ99qaUHx++SPvn0n16g/DiwKZKC8A+N8zJt3CgVKwQDZeGQPvU
	 gwOIkypjW1JwctYZ39qGmwz4W2nBIQ76a++F2xapUUNe4M+Lmb/r2x5AzCHVoDsPLaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="I4IYNY/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.2
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010002.outbound.protection.outlook.com [52.101.84.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1EA606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1EA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=I4IYNY/S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v1wJ3/HVnFgbgws4PXIrzyDb6mLehPU7PFcAx2MgWm9GRRiJ+/Nsiux0XQGnMM2g/WpJ7cQGCAxJc2AiLNkGm60twMdAcOZAPSd7+NpSsrJLgY2zU3oYGDgfCHguYNxK1remF9lEuGWXl7+BLVAhRhx6A/h/rH0nia2AfV/Vx+frZj27HK7tLNA9h0+g1/MSei6T7rXkIzsXpQ1EC6VKel5ibWEKjr2rV/zqQYhYYrj0ddldPpY74eOLEEQ5Xaj4BiHRKLe8bmNlIR6Vx4LofKebSgRdJVsFjgPkal96Qw5vddUyrsKhgQxEAAUdMCwFu8Pw3gRcC8JnFVwO058ynQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ooQUgTWoM3RBtzrZfO01YfjGPfYKOnDZQ5rDj8qr2Us=;
 b=wY5GfuekIN3Gv8rI9OGCCfYUKej4uhfMENZauicYxWi6xewLcMRCIm1Z6EzDzIJmZoUtmasRFQclZ2xXib9e30PMrhhgw2T4TvB5l9tZ7i/92+jTi4tTlcCDv3+v6uqNii6aP4nSNi7+K4eD0zbVIztsMiBlsn7bd2TngS+H5+8GvbgpTUXJgUt3h3Ge7rEmencTztFNgAYLaAZj5VsENq7rlgCiJCRErWG1a/S743o04Cb2pb/Nd8Z6qCFbHZaKgxP5tUzIT1iEScbhwaEBPY9Z2QC73CzDO+jI/bW5GSU/0SRki//UHoBmBjA0sV8UD/cQWS0X3yFchojCACxUaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ooQUgTWoM3RBtzrZfO01YfjGPfYKOnDZQ5rDj8qr2Us=;
 b=I4IYNY/SY2cgBb27Q8lJrp1bWM/9SSleEaSdXd/HEUAxqehL8jVhL/Q7iY2MCKGSg3fA/dTIN4J6f/6TYMDsXoKq7IkIWAHhQtgyf2yve6S0HzP1XUKOMYQm01spweWTYz6FIxembDojU3vNKKvkSFGmwMxQMB1X8g78wd9nExxN53qK0EXmS29XCBmJSulSNei/d6puzOY36arQRBaBbwRSHGfy6RrHdz5v9t9JynPv4PIYO0yJNgEjgRbHmYko5rNaeIfHP/jVZxViVQrWeMJd3H4AgH1qOpiQNupjXExxUbpEwfXN8DTtOqbOsMHphAuH4wk9S1/ZNOZhGIGizw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM7PR04MB6822.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:31:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:31:58 +0000
Date: Wed, 9 Dec 2026 12:31:50 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, Frank Li <Frank.Li@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>,
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>,
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] i3c: master: Move generic IBI pool definitions
Message-ID: <axmQhmkSBbp0mQfG@lizhi-Precision-Tower-5810>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-3-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205065552.2594113-3-samagazaryan@google.com>
X-ClientProxiedBy: PH7P220CA0168.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM7PR04MB6822:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4615c806-9efc-475d-abf9-895b001b6b82
request-id: d1088e97-29a3-46eb-3c6e-08df561a53e1
X-MS-Office365-Filtering-Correlation-Id: d1088e97-29a3-46eb-3c6e-08df561a53e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|19092799006|23010399003|22082099003|18002099003|56012099006|261022115727099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	AMDt9SVU9prs7WbuAVEQLv+Pup1/b8bYBYuFQc8+LNFsnYA4Cf2jjBN8VhlQPMyFoVeVQqBoMPREkl857y5E2YuAkond2O5DGculOEltJxVyiDVRH9pVVMvQNSe3L8sx25rNOT//CkouqDx91etoVfpRmSQ+Lz3/tpPdgwG9hYOITvw1wWDZEzIx/ieihSnIxflXbBd63Di9dVI/aNy0oU9AfCSUrne0TxoLP7K9NiOK+Er//zhYeSb6ODNxSDQ67tDE+CpGQTFTkna5E9fJi0+dgIJSCzbkd3EQlR26zwTrgRao+a4CPOujkaVZeAnPCNX4JE1J11wn5OEoK3bSeMHVB3D/wN4QOKJNURf5rg75ptbTfhIuKwOSwu4U+DQchCOiLN1NBiub9k/DdG0Najuxf47uOeKgzBsApnkdx5XK+KWet8uxhJRRvYBbJTIlGiOwTXrG5hNxJCQuP6RyBiIxviAEmMYvx5OS695mPPCHpznKI41vwVAyadzpVVDh+K36AoezQ4G4pIRctsIOIv9JauQLNLPUaRwH1Qs9Pa1HMtdUik6o6VJWoWDe9oxwJtqgsNcrfCMZBtHM8mVKyMRyTaJ9sfdrNIOkvhh4myoUI/ASFJShHnj45zOl985h39Hk790zbsDdBUOa3u/s5Un+GBcqXJtWy2hOM+qANYA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(19092799006)(23010399003)(22082099003)(18002099003)(56012099006)(261022115727099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K+WGk8i+gs2bBWF3O8iQirm055z0qn171MrHeAVrsu+uxhb8Tfckfi+PNUcH?=
 =?us-ascii?Q?NxxOLf7ermGqGVfV2RoB7TLQtYJFMjFaZg+n9v+DRFdvlRWLA397lP9X6BFq?=
 =?us-ascii?Q?lbikZLksyLkh6W5mhxzj0a2mr9WGmYViy3Kf0u/kG16IgEMZFKoZgqg1cllr?=
 =?us-ascii?Q?/4AO4si8zK0Xj4PlBbR71UBFD/yQi972k0NhIQ5r5N/u9YLKkziV9w7OJhJM?=
 =?us-ascii?Q?zhZLp/8Ya9JTPJw+ZDpoe863+Bg7ca3kIh1jm79uSqnCdJ1EM+CIIQ8HHQNw?=
 =?us-ascii?Q?f5FvSHBG6DqPtl/nBZ60Hq7/lSy3ndiG5r7cboCmRp2fsqHEkPuQlIrGWtVB?=
 =?us-ascii?Q?VBzmme2ualXLYKH1eeh752id/KXsyYiGJadXH9j7hflXom7LLLMDG89Dt/T1?=
 =?us-ascii?Q?KeeTDa+TqlM6Z867j8aw6YwDUcjhgZLv0k3lRwoMPXzsSerUnAgWpyfUbR0P?=
 =?us-ascii?Q?NuLDMA6IoWihqFd0sJ1+NK186jempI6KT3Tqepozjexmrm6AV1a55osw3Ois?=
 =?us-ascii?Q?Q/s/LymQbyHlPToPGjS19n5YfvqDcG94V0fXyM4Hp//nmhRcaPQbhtHbRHg/?=
 =?us-ascii?Q?XJYSzm4OPPchbaISJUm0ddTajI2OvZTAL9rPEgndY01Bn4AUXzGPdczuW2xZ?=
 =?us-ascii?Q?FiuMyAG51LTcap3T+Gx1PhAs83cKZjCtRunXtPp7MBSPFp31fytP/n54RjnE?=
 =?us-ascii?Q?nbOHJ8/KT0iu5q3ot/R8hLxK/OfY74SubSdHd8m+sdB/xvl9y3DlPUptZSff?=
 =?us-ascii?Q?Ds7cIyzynhvIKU9kqmJLkxM3LGK1/BAXQ9NfiS+Q4t4jrQRo42hgR/fqNJ4Q?=
 =?us-ascii?Q?mw6t3iFXBqMCcgU7V5mYtsdx+bnSYT8mMOHXtKzrj4HN/ttXMrkhIIB3ywYn?=
 =?us-ascii?Q?Kk2MF1Qy4hOBnQNOWRm0/BCPSQhlO7JKdx+HpMqkwjKTBkzJoZ3sjhc//xnu?=
 =?us-ascii?Q?x5fWpaUPsQX61DtU4xVHKM8sQz52Z3xwPooIhojzsLaLGJ8JAk7TQT4x3b5F?=
 =?us-ascii?Q?HShX5HrZgUOAbF8ZsgmEzud3NtFDpU+OqFk9wlBjKkRAbtIm1KrsONI8TNf5?=
 =?us-ascii?Q?mLiQiDTlqkY4Gw7rBld+7a8ozovfVOEHsZAZGDRjcdSa+DxomxVbEllD/+HP?=
 =?us-ascii?Q?ICHAeZxTFV444rYr9uOcE5CrLWqmB99djwX8Zgfx6hS81Ki9fDVwNh+ML6Uj?=
 =?us-ascii?Q?kpUGASSn9sVZCylXjzXJovsMpynfrT734dX0OIbo4ZvvmUI9RKvnYWjOJcRh?=
 =?us-ascii?Q?ne/KxNSZBJglqCn7Sb/07TbakM6AW6gje8yOSBqEJa8m7kK9zNebsVdagTB/?=
 =?us-ascii?Q?mJZs798P861TeY84oenxDWmiwLoXvi/tE//06VD/8SJNtop9vxJBj5WUfSPI?=
 =?us-ascii?Q?T0Hpg5kMzUufKbl70r0+wzaR9CxFpnjV9klyzUs7HAHlD1V9Jc/IH6jT/8u5?=
 =?us-ascii?Q?oEExsAtIIi7iECXr9NJ2wcBfMTyv/wOuP6q82/p76F3RsaUisUatwMaU3X5E?=
 =?us-ascii?Q?D3BiaAgzdqQLFIBhHpfPCdsiQap4EeZMPvzvtkKoytEU1wdDiIVse9TWLuXP?=
 =?us-ascii?Q?HMp05SdAZuGslOvydCtKMTPiHG+JBQJ+9yt+BFYrpepZhDA3OCcrbRpqQMRj?=
 =?us-ascii?Q?I2qXujRSPNI9FO1NfnnXv3uxJXzVXBAms+FNvX+lN5GvgTRgYhDQkCr3UH+9?=
 =?us-ascii?Q?vW/w7twHZoYkdXNvIKy3IBxJX5O3wUDSSLaG0SqM71asLxkcMHH809O0Q5ey?=
 =?us-ascii?Q?TFKqqEGYOesqpGioR4TtkObHPwj++LSl9CtObmETqJHOlmLhmHmY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1088e97-29a3-46eb-3c6e-08df561a53e1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:31:58.7481
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wDVCjYNjcoauy5A/zNb4V/aPMbPInzhSe09TK3eC4vkTIAxd4J2gcE3lODEa2eib8/YHFQFrrON6hQ5P1TC90gzSJTgOLWLt4oM7FKdXD9YJJgKq1lzup9yqntewHLIc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6822

On Sat, Dec 05, 2026 at 06:55:50AM +0000, Sam Agazaryan wrote:
> The next patch uses struct i3c_generic_ibi_slot and struct
> i3c_generic_ibi_pool in i3c_master_queue_ibi() and
> i3c_master_handle_ibi(). Move both definitions above those functions.
>
> No functional change.
>
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Notes:
>     New in v2, split out of the next patch (Frank).
>
>  drivers/i3c/master.c | 28 ++++++++++++++--------------
>  1 file changed, 14 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 2bd1bd25c674..17f9e8025e49 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -3660,6 +3660,20 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
>  /* Approximate time for IBI handler to run */
>  #define I3C_WAKEUP_PROCESSING_TIME_MS 100
>
> +struct i3c_generic_ibi_slot {
> +	struct list_head node;
> +	struct i3c_ibi_slot base;
> +};
> +
> +struct i3c_generic_ibi_pool {
> +	spinlock_t lock;
> +	unsigned int num_slots;
> +	void *payload_buf;
> +	struct list_head free_slots;
> +	struct list_head pending;
> +	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
> +};
> +
>  /**
>   * i3c_master_queue_ibi() - Queue an IBI
>   * @dev: the device this IBI is coming from
> @@ -3706,20 +3720,6 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
>  	INIT_WORK(&slot->work, i3c_master_handle_ibi);
>  }
>
> -struct i3c_generic_ibi_slot {
> -	struct list_head node;
> -	struct i3c_ibi_slot base;
> -};
> -
> -struct i3c_generic_ibi_pool {
> -	spinlock_t lock;
> -	unsigned int num_slots;
> -	void *payload_buf;
> -	struct list_head free_slots;
> -	struct list_head pending;
> -	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
> -};
> -
>  /**
>   * i3c_generic_ibi_free_pool() - Free a generic IBI pool
>   * @pool: the IBI pool to free
> --
> 2.56.1.915.g69d5ec7298-goog
>
