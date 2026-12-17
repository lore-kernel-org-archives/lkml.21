Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523851;
	b=kxLl96MVZyFr8ajEB6VYnLoFJRe/e36Y7KXrcNRp4nasIQV9WMLXG6AsgvG01uQKKP66
	 W7PUkvq28dBp0QVaGCNsCge3qTGEuo7jp0bcAachbVSw4pL99sN7/UWv72+W9flCJQhux
	 D744RQZ77s9m5MKML6w1oTXhnfW8Hdi8vYgHIGCknXrEq9wMVXgHDprUxNgarG2lcujDd
	 5MnaIA5xKFfYqFL7tXQl3Uwo6jXaQqtE3QYnMM3s2uKW8zHoRlTZLFxDzCj6763r5YOfL
	 gSNFFLpOz2ghr0/7Db4xv1YKkAIlFVd5UPgpJH1MPvQSn/TCejyxSCq+y8Ewj3jzu9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523851;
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
	bh=j+Ngknkw4B1o9ADm9hDp6h9/wE33CnVZP5gMkcLlcIo=;
	b=dT2DB3fRdT+ASgIWZPC8Sg6GbPIAINvc3IgzsbP9tZPJvpfwrEG/AbsDonUArddRfOa0
	 imaod+ap9MwpqieDCeTyROKOjCNSzos9di++SchYDnScQfPQRmY+Vwz8CtdjuoEzMAds8
	 gHT9/F9hIUVjHRr0BWAV84LPpsfI5MtdtmQDRD8ismiuMXVrKBqG6k288LJhg8Dh/D163
	 6Tq8Ak3RG/vU7txw3YdPWPiiRebl5FXYxXJzkt1VwM3JiQ7MWh0Jm+68TNPxIKOqai+1I
	 RyM4VEfoaipjT1nY8f2uXubr6oi8nLgf3rl1MoPfX+anYh6P91jX1sjkUTCzrdI3QaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JaBg+l2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.6
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013006.outbound.protection.outlook.com [52.101.83.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA519606C27E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA519606C27E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JaBg+l2I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wPeTuBNiuqEeCGLMS4PaaP+T3k0fNT+Ys34zem1kP3vO4WoDZXOXd0ZkvHCx2rYXwuJzv0C9vATMiAaZr4cRPDiNfKfBmOgublBKrkQ0tB0fFG0FHOhdWzb5/ssqMDm3zDcz/NsKE8glq8sSB9qlhiLbLJH1Y5JUxpXYqmvEOkhUt3FVKYCcDKnKXsqn5KW+6blLBRLcUs6SWOHXm3cHvXVhl37lI5hMm5Juxscm5FuYaDRlc3qDoHG4gFEnKg3xWyB06N8WURMW4+6XGKF7J6wOb0Kk6f819zVSJCKLK0zK5CuFTO5vJXIlGWMJUuSwTWryvbKwPd92fXtlvil0WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j+Ngknkw4B1o9ADm9hDp6h9/wE33CnVZP5gMkcLlcIo=;
 b=gHUPS1vH5qwZNK49AHpWA6hTYwhCYtmxo2Suo7QR7IOuKU1rWEE9JQP4euL49VnMZM5tVebhSjVVmgm5ePZPWEUfTvUFAmIYX9zU1OCGOrncya70HcDr+LZqpQxCbHqCRaJdQcfDPCdBeqkMDWZsCI0OpsnOY3syxZeSpsVES1h+Wh+Gf68nA59MefRkGucLDZXOEdmM2z22APClVTp86xB/EkJ6naO0VZSjahUxqf3yakl7iz/Qra2MbrNqWdN+p87JpH/+ptRnmPi27dKf3Tthvu3rVcsLO2NwTvUBehSnMvYkxEmrVVRRGGJK2CdQ8oGJmA0qVDS9eQspEpl89A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j+Ngknkw4B1o9ADm9hDp6h9/wE33CnVZP5gMkcLlcIo=;
 b=JaBg+l2IuNakeryLNZEmN1mLXy/X6LeE8X9Dr9FwkS+fLvaL2+Aj559DaN0edhs4oLiYQlh5fCK/1IoPmzzPNp8kZNEhUrGjB7sIq3T/xva4WACDojrkLkrTsiVaghHkT+fv7toGaA79JdQAgvCxsWdZ7/SOcAkHNyRSDOEXw349Gql/T7ENwloBQZ70/OwY4cWhPW3pe0jUjM7Zb+Mx5OX8UrwIODqEzLTgUUT2gFhfGNTej3j8kcHQwNHwejkHGAPmW3dimE5RMfjWQPwvRNcRo7AVf0K7Nf+DnFoKYfz9sIo4DwoZud+lKY6vfIuM0q/wo1psciO7rO5+v86J8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8252.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 16:10:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 16:10:47 +0000
Date: Thu, 17 Dec 2026 11:10:39 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com
Subject: Re: [PATCH v6 2/2] i3c: master: amd: Add hot-join support
Message-ID: <ayQJf4PrgqAfysQT@lizhi-Precision-Tower-5810>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <20261217114818.3323126-3-shubhamsanjay.patil@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217114818.3323126-3-shubhamsanjay.patil@amd.com>
X-ClientProxiedBy: PH7P223CA0023.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8252:EE_
X-MS-PublicTrafficType: Email
client-request-id: bdd0b4f0-eeb6-4b0e-824e-26c2a6de482a
request-id: df4db036-bcec-4a48-6c3d-08df5c584f81
X-MS-Office365-Filtering-Correlation-Id: df4db036-bcec-4a48-6c3d-08df5c584f81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|5023799004|11063799006|4143699003|56012099006|261009223027099003|6133799003|3023799007|261009221227099003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tzNWNyftr57Pm69o/bHvlSB5LL4IBikCK4WQy1CT35Tyd2d4GRrmrieoO2vMp4i1QTY20vdeAXNIcND1z27IrAW+eIzx8SYLA3fKdpQQBMgtuOcKjMSUgP51JqcxngXjp/1x2MQTzm4GUHozJZsHkytj1Edz4nOEwcLv376EgKlK7MS/R1T5/b7Lhx+UxJTLA0/pxS8I5p8Lyi1SHQgLafl614iIUR13XhXXqeDeQcO9/YPv5+m3DO+JNW6NSzhf6lXlPiOWSe9ONX7id0FayHHDbJu3SDKeQe4vaurFCwT4qxLte8UM0WEG6tT39Jt9DwXl+fm3RErodbRyfoJsXi9yXIEHlx5q4cAuIbvKg+/bf7GJ6P82OEChRBSWHYp6Qf7m/W/m7teVk8SkLhPoerbwQaZ55KNbxX5SC/G9zZkxz5JY/XibyBHr3gTx6O4M5z16+tO+V9Q5OKnrMyfai1awGE26HFvgTdg7AWEjQ0vEcBdHUGovHKzj29KjAmbH9WNimPQwXywcNOYNuWwQlwJ60LsIp0kqkkmW+9dWHKqmEcO+se4GRWtaFaqGZHt63VwO92g+/0b9I1aUdjgXr/cPSQZU9kHExGHvNA2MpjD2hlgt8PNIXJNtTVPPlwqA2jQsjnnsVJvtKa6yN1yT41FnJWImh7AwqEIKtNyJY6o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(3023799007)(261009221227099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mpFlTOnmypI+M7tNIleriYpyZn3h1aojwnsx5pjTpce8dSRRH+BOgNLrpamg?=
 =?us-ascii?Q?CHkJL2GZ9NRfpPHr3UMdp6MMrs7fRDARZGSzjP0KQ+3kREVM7bO7ilWCVZSt?=
 =?us-ascii?Q?8Gd5YijD/u2+Ot/RVG5N1pF9QfRwu6PGKvXboQzfqWhglqDbBU5trfJwG/X3?=
 =?us-ascii?Q?S3OR3flKtmP4SO/kUDy+dIGGtAZ7MnD7rTyYXdzMYsoO58kqfyCubcuxqbYw?=
 =?us-ascii?Q?OmZpHkyyR3EQourOvXBn+s5jFGmBG0eNaoopRnP2srAaOh8Lzag745UTXYJ3?=
 =?us-ascii?Q?KtcQSthO/sgOXtcoCOmkxBwChI4sWjQrO2IKZ8Ab8jn0fuEfgxCixK2SiGBC?=
 =?us-ascii?Q?dqy5F++FA0fvStKl2j92ncBNfR4yYRPPmGtaTZLDmOGgjdSdIyl6Jo4hVFk7?=
 =?us-ascii?Q?OXGxx9jOx/lN2rY2XM0Vz21DbreJPCnsOPFHmOZpHxEOKJp6LHo+jircrID4?=
 =?us-ascii?Q?tuAfyvFUAVyNc/Msg6dcjLfQghHECbqBvrJmtruS9KgPtT+DHgcZHWKMpKKj?=
 =?us-ascii?Q?yStPiEwzSuShO2fnCuSC30V9jAUydj/aq1kGuWIg5rWeIktDe8Bir36H8osn?=
 =?us-ascii?Q?LGs0QiCKnyCsD7E4cR+NGCY5aqM/31s/+v7DEFtqF/+2vfj+KWuZrKnTtP3M?=
 =?us-ascii?Q?JgRQAxcEHgPoWKDbSaTI4J61wvE24ktYbJqkD/WIeLO5ALaPXKsNspHGX7jq?=
 =?us-ascii?Q?foHN6JXhQjXkXijlX7UZjAl9Wvi/ocCA9GIW9D2PN8pDKbSHesbJ7imNr2El?=
 =?us-ascii?Q?PtjByNDP++wDRBdUJwh8bSCHfiDToZXeJDNltws5eonFvajA7Hl2OhCY4nWA?=
 =?us-ascii?Q?q1RXh5IeipKUGVxAhte/+kR+CW5H1yvs3aBbBLBlePY+Mhk+VRP0fHURx850?=
 =?us-ascii?Q?VF4TCBmoVrL2GQ8iDgq2cc0Zz2JeDUVufyNBPoXbGnEibq7EotbfV39WdAn5?=
 =?us-ascii?Q?KyEvk3B8EBputnxelN+YOaxWV9Wya6eooazKm86IAXlpADUQduNDsC+N8DpS?=
 =?us-ascii?Q?o0W2jMV9OpqHw1hox5F5LKrWxITs703ylHSI2dpP4pHrwjX+RVYcEgg6jizR?=
 =?us-ascii?Q?yMDxFI8TM153/ypvoTerDFwUEXt7WMhWvo3Z+EOLt5c2Cj5tv+FnpgV+6Pul?=
 =?us-ascii?Q?gpvpbF1ThhdNh1evYnuY488YWO2JbPB6gVqvpeFAdPvsZ25WftZyyMGhGX4z?=
 =?us-ascii?Q?pviAtrHQmAgVn4NKa2oIX7NoXD/bDClDeQbZzMJmwRq99ldBqAvRhFnvWgXo?=
 =?us-ascii?Q?u6kQ87qquEOkw42WCipbKj4pcqQRJmIZ7ClUtOLGvDUm7vodU+0HmvnJdd7Q?=
 =?us-ascii?Q?/5P9apMHKKg0Nw50QCl4Vc2Ob+48Ghrub3VCVHWI4HgWeqYDA9KGMeyjo+GI?=
 =?us-ascii?Q?KfOqjEOxnlxSOuDDhIRBv3X5d3kGCem1V1rLQIY1FU0dNyRKcgBCUnKcJFS7?=
 =?us-ascii?Q?28jxi1muCAebGjC3OhthhZA2fGHyHGoiZ7q01AgvbWyuMLSodiad2UIn2YX4?=
 =?us-ascii?Q?32B0EN97uYZzAeQhY41slA6EmngSCeNl5UYckEtUqM0Nu9/dv0FACbJL0i2B?=
 =?us-ascii?Q?9kkFwsOOY1dBFZauGYSEtQXG8ndZ6tO5L9Y5yoE74oyaXWH63q7zp1CVhDzf?=
 =?us-ascii?Q?RGaTMpBQ7JLtk33rpdEuxIqf4bZYr3/N6x+nwgUkjLKdhrKxyOEhB3TNtgi+?=
 =?us-ascii?Q?plZ4bnsWt7e4YGRMRvVqnUrD2RJwO89s2W/wWXhmMdlXfqF2zFZKZmsUl3ZU?=
 =?us-ascii?Q?qgBhW4m0afMerf+joNz9mi46ofIqmy9cHh0YQELNk2MiEvB5kazo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df4db036-bcec-4a48-6c3d-08df5c584f81
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:10:47.1608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o1mV47fBB0Dh5j2pLQ09wdKfmkxh315ExrRGOyZhpqveM7CO3vCuXTm6W0mK3VIcqwFYxbdAy3IKXj9hZdVb9U13TlN3SZQt49E4MckHzsx/SWCNB97JqNDcthIJgkdy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8252

On Thu, Dec 17, 2026 at 05:18:18PM +0530, Shubham Patil wrote:
> Add hot-join support for the AMD AXI I3C master controller.
> By default, the hot-join acknowledgment is disabled. Users can use the
> sysfs entry to enable it. A hot-join event is handed to the i3c core
> with i3c_master_queue_hotjoin(), which runs DAA from the core workqueue
> so the new device is enumerated.
>
> Register Hot-Join callbacks only when a controller interrupt is
> available and the Hot-Join ACK-enable bit reads back as set.
> Runtime enable/disable stays on the controller ops / sysfs.
>
> Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
> ---
> Changes in V6:
> - Unmask the Hot-Join interrupt before enabling Hot-Join ACK. Disable
>   ACK before masking the interrupt, so the controller only accepts
>   requests while the interrupt is unmasked.
>
> Changes in V5:
> - Detect Hot-Join support by writing the Hot-Join ACK-enable bit and
>   reading it back. Register Hot-Join callbacks only when an IRQ is
>   available and the bit reads back as 1.
> - Update the commit desciption accordingly.
>
> Changes in V4:
> - Probe "xlnx,hot-join-capable" again, matching the restored v2 binding.
> - Update the commit desciption accordingly.
>
> Changes in V3:
> - Probe "hot-join-capable" instead of the xlnx, property.
> - Update the commit description accordingly.
>
> Changes in V2:
> - Use the core's i3c_master_queue_hotjoin() instead of a private work
>   item, and only queue when hj_capable is set; the core owns the work
>   and cancels it on unregister.
> - Update the commit description accordingly.
> ---
>  drivers/i3c/master/amd-i3c-master.c | 51 +++++++++++++++++++++++++----
>  1 file changed, 44 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
> index 6ae28f9740e7..3c769a67dc8a 100644
> --- a/drivers/i3c/master/amd-i3c-master.c
> +++ b/drivers/i3c/master/amd-i3c-master.c
> @@ -56,10 +56,12 @@
>  #define XI3C_CR_EN_MASK				BIT(0)	/* Core Enable */
>  #define XI3C_CR_RESUME_MASK			BIT(2)	/* Core Resume */
>  #define XI3C_CR_IBI_MASK			BIT(3)	/* IBI ACK enable */
> +#define XI3C_CR_HJ_MASK				BIT(4)	/* Hot-Join ACK enable */
>  #define XI3C_SR_RESP_NOT_EMPTY_MASK		BIT(4)	/* Resp Fifo not empty status mask */
>  #define XI3C_SR_IBI_STS_MASK			BIT(7)	/* IBI in progress */
>  #define XI3C_RD_FIFO_NOT_EMPTY_MASK		BIT(15)	/* Read Fifo not empty status mask */
>  #define XI3C_INTR_IBI_MASK			BIT(7)	/* IBI event (INTR status/enable) */
> +#define XI3C_INTR_HJ_MASK			BIT(8)	/* Hot-Join event */
>
>  #define XI3C_BCR_MASK				GENMASK(23, 16)
>  #define XI3C_DCR_MASK				GENMASK(31, 24)
> @@ -190,10 +192,11 @@ struct xi3c_xfer {
>   *		     been taken from the shared response FIFO. Guarded by @lock.
>   * @xfer_resp: Response word claimed for the transfer in flight; valid while
>   *	       @xfer_resp_valid is set. Guarded by @lock.
> - * @irq: Controller interrupt line, used for IBI events; 0 when the controller
> - *	 has none and runs in polling mode only.
> + * @irq: Controller interrupt line, used for IBI/Hot-Join events; 0 when the
> + *	 controller has none and runs in polling mode only.
>   * @ops: Controller ops handed to the framework, assembled at probe time from
> - *	 the base ops plus, when @irq is available, the IBI callbacks.
> + *	 the base ops plus the supported IBI and Hot-Join callbacks when
> + *	 @irq is available.
>   * @ibi: In-Band Interrupt slot tracking.
>   * @ibi.lock: Protects @ibi.slots against the IBI handler.
>   * @ibi.slots: Per-device IBI registration, indexed by slot.
> @@ -1268,14 +1271,15 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
>  	struct xi3c_master *master = to_xi3c_master(m);
>
>  	/*
> -	 * Disarm all interrupt sources and the IBI ACK so the controller can't
> -	 * assert once disabled; reset the refcount that tracks them.
> +	 * Disarm the interrupts and the IBI/Hot-Join ACKs so nothing is left
> +	 * armed for a later bus_init(); reset the refcount that tracks them.
>  	 */
>  	scoped_guard(spinlock_irqsave, &master->reg_lock) {
>  		iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
>  		iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
>  		iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
> -			  ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
> +			  ~(XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
> +			  master->membase + XI3C_CR_OFFSET);
>  		master->ibi.enabled_count = 0;
>  	}
>
> @@ -1590,6 +1594,32 @@ static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
>  		xi3c_master_resume(master);
>  }
>
> +static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
> +{
> +	struct xi3c_master *master = to_xi3c_master(m);
> +
> +	guard(spinlock_irqsave)(&master->reg_lock);
> +	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
> +		  XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
> +	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
> +		  master->membase + XI3C_CR_OFFSET);
> +
> +	return 0;
> +}
> +
> +static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
> +{
> +	struct xi3c_master *master = to_xi3c_master(m);
> +
> +	guard(spinlock_irqsave)(&master->reg_lock);
> +	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
> +		  master->membase + XI3C_CR_OFFSET);
> +	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
> +		  ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
> +
> +	return 0;
> +}
> +
>  static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
>  {
>  	struct xi3c_master *master = dev_id;
> @@ -1610,6 +1640,9 @@ static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
>  			xi3c_master_handle_ibi(master);
>  	}
>
> +	if (status & XI3C_INTR_HJ_MASK)
> +		i3c_master_queue_hotjoin(&master->base);
> +
>  	return IRQ_HANDLED;
>  }
>
> @@ -1632,6 +1665,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
>  		master->ops.disable_ibi = xi3c_master_disable_ibi;
>  		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
>  	}
> +	if (caps & XI3C_CR_HJ_MASK) {
> +		master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
> +		master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
> +	}
>  }
>
>  static int xi3c_master_probe(struct platform_device *pdev)
> @@ -1690,7 +1727,7 @@ static int xi3c_master_probe(struct platform_device *pdev)
>  					     "Failed to request IRQ\n");
>
>  		/* With the core disabled, read back which ACK bits exist. */
> -		iowrite32(XI3C_CR_IBI_MASK,
> +		iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
>  			  master->membase + XI3C_CR_OFFSET);

Did you set i3c_master_controller::hotjoin to true? if not, framework
think your controller don't support hj.

Frank

>  		caps = ioread32(master->membase + XI3C_CR_OFFSET);
>  		iowrite32(0, master->membase + XI3C_CR_OFFSET);
> --
> 2.34.1
>
