Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612003;
	b=ba6Q+6bLh/WwGGIibEUI2u7Ijlr6wA0ImOf83OJHXZ6qdbw6OO2NXp7rWughyjzfGCId
	 XSbWt5L6vHH/DeAzq9Q41FT5bgDhHMbIqj6sXXvBp056aKVKpKCKShlX68KEtAqDthz/l
	 yswPGPNBn+f5V4fi80fQ/D9mejFqSf/Ow/+4FDsq6wO5Bx5aooHJRYNwNlqnsf0+jqTCX
	 W0GsGJjTNCRqcrjTznQlUiK3e4PeExsVkgPRFsr4wmoR4Mc2KbMCmVTru4RsJ66TlrfjA
	 B40Xq5DAvh9l+dBVt1V7ud4g7VHSJoPfZXRn/WIFKRG0ecym6cjAnYkFxrmUqdbdMnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612003;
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
	bh=JPChW7cHUqp50bKpjb89l/VRfYDHSvuZqS3QbLXEex4=;
	b=gZMUesxGceadcpQByYqSUaR65b487CtlzThiGhtCN0QbvemEcRlJV43FZ7y1b+7s+VIq
	 rRSmmTWaxlPbunObJKhXdmHFzIkTCZnK1n7URndtNKXkRCkFwtW+RDZch9guXKvWJ4zAN
	 dmMHBi7bAO97E/iNPRktU0gF9ui8X/zxNX3AyklfHeCjgLU5iG5WT72BV/1YtY/YE4YVU
	 FRjwE5UebJIVrVaOf4cbnBuokGD/GO8SFSdMGRcddvbenxaRk6tf+AioAIAO2khi1T4vb
	 WuQBbLBnnCXjJjG1dZMEPeh3D7m+6AWpVEDtUf4KCSZ+WC2EfFsB3GK3Wv6Xr78RSuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CSeKbPQo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.70
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013070.outbound.protection.outlook.com [40.107.159.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234BB606A6A6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234BB606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CSeKbPQo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a0YtUSYc/OKq1Jrx4HB9BG6PODG1j6VAO6qrPevnOrG1xnyBoETUPdTDKeEW/u4PZhBe1GzKapCZ/rCDypg6oz4tuCvw3TQpF89vbsbbFYvQYmnlq6SUFlPsbkjAPrnj119p3t/Qx3ZYabAIwPZp7ODy1P5JVoL/Mek+BxYn9ezgXF9ds1Iq9lr8ErewDS/E+aOqxITuUsiDXktIjsLn0UR50IhrHWetoFAcZ8HT37fmbfI2uTIX1kTSj5kQ7jXaWv2PIbsHqEPHCkOsFtPhM9BEdE28p7/+J+hX6Lii2gpFbQfGWZqfjRtnevG+RPlTskTj6+CdfaNO75R0Wu7vBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JPChW7cHUqp50bKpjb89l/VRfYDHSvuZqS3QbLXEex4=;
 b=pElnqYG6rzuTwc/crSRh5S+KWPJxbQjtBmJ9KvSW1gBIb8LP/CMAJQC8Cm6VofrCMA3paondq0dedJXZQ3BlLJf4htEHoEZBs6zi75uIb6lP5Qq8xPQrbpPWFSccnrTro86BGcjjrCMmVt2Pf8R5DuYqGUD/4YdEPR/y5xbhP9GjUz16NfGysyusZ056cWnBdRWgtkhX4I6X0Nc6tmvnEoVWciBPfH9jnXzvd4YInGgMzfnOURN8OF30Br4oW//ULERHmarFvbLfdvUccsYVxhXoBbn5CVL9gL2Da/3i03fxJU2a/AF7Nub08RO+KXDGoHfjyLtGeh3a5V6vKNfqew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JPChW7cHUqp50bKpjb89l/VRfYDHSvuZqS3QbLXEex4=;
 b=CSeKbPQoHiaDAKEtPlyeuu36rZY8wBTTSuoD5lDrCdjbibJSX8meOqgDhV+ueXkjQmeC6CpHKFy1/q6oqBbz9fxivXjye8ZHgS1htwJ1upOFbG/XYM4UU5LN+XND18at39xg8WZCLmTgIIF4v9KZbcBfXHd+DqD30vEWsBoL8ElTCpvJ7NFX0p0W9qoLNLy1ickRDaTZJHlg2g5vTjDybLMMam2hpYCJXwKIzIZ8TjV/s6eKd1BUln4lnOJXTFhrcbhqbq8sjJZ6EBU8Y17b3xwmbVVLpHdo07XUAqxGDHsZh3yLzRomvjfzcNHS9SpY4B7qmQTKPg8cA7dybvWIkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB12181.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:39:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:39:59 +0000
Date: Fri, 18 Dec 2026 11:39:51 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 05/11] i3c: master: Allow describing a device another
 controller discovers
Message-ID: <ayVh1-4oKbnyOjvL@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-6-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-6-lakshay.piplani@nxp.com>
X-ClientProxiedBy: PH2PEPF00003847.namprd17.prod.outlook.com
 (2603:10b6:518:1::64) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB12181:EE_
X-MS-PublicTrafficType: Email
client-request-id: a664b059-0b85-49bf-be29-736891fe5d8e
request-id: 13bfab3a-a95f-4f24-6885-08df5d258e89
X-MS-Office365-Filtering-Correlation-Id: 13bfab3a-a95f-4f24-6885-08df5d258e89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|56012099006|11063799006|4143699003|5023799004|261009223027099003|261009223327099003|261009221227099003|3023799007|261009221727099003|261009220027099003|261022105027099003|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PBg6HWUzIJANAIGJWyBWdehydawzRlSVzzxYDNZYlYRgr7ySNG6sxUU5kSpTDdYm4f/+6WrgYw8YeagQwG/4/7QMyq8rfAvAK2dmxZmA1AyjcyRGrCQfkKC4HF61C0qsoyrF/SOJAokuv+AkjNDrkR4hm2Bb+4jBEGkWZ9UWf1Pglsx3Dimylblv2MvuxpAnAZtqRj78jIfk6bY1+p2SfeMoosqIlPIitN4jEEhWByeM5Yu+aGlwgJ59v0Oa0RmMxIYOfloIB9LfD7fcD0jzQPeR064mpu3Q5SvbkKyId9XufdDmOhpDPzsOADojQhr45ocrDx0yLxPtMtrjeSJr053OzmFmwTVtmyJlXp7lATmAH7VJlvQIjRNyyC33q0sOB4ZwgrMgxgZQK6x1F96BNsIIPvTw8DSrhplWhnjUk8g4mk+79zc9i5I2TmjLR3rNjkZmkGl2Xz57D9x3Z9O4Nb0I3vEINZpSdP4PX5uNsWql9Ck0qQZc9KiSBxGCYldzihDiUoymGGWP9pAyJxXUXbXEGOkHc8OV2QuuRlAhtVjijIy1WZztcNI+dsm8qy9CFcu8FXhT1Om7+mFB8s9nVaRVtmgrq4TXHCJYc2/r66k+EetGphiia2ioFi8H2o0ClnIAgdEj7fIsGUvX7codxkCOZqN71yzI8pTEvfufZh0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(5023799004)(261009223027099003)(261009223327099003)(261009221227099003)(3023799007)(261009221727099003)(261009220027099003)(261022105027099003)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qBJ6NbNmEokFfni+2cXMle4LHrd92N+KKypy0kd2sDssKZ6VbPTqD9t8vlJh?=
 =?us-ascii?Q?bDp8LIHPvwarsec/pRNmE0KNrV8T04ZhLzI0y0CSZN9Y0TwoSjrBgfCTn8dQ?=
 =?us-ascii?Q?SL2lMEoYgyfIzRVoYACbSKLB8sihLN7ZMDxeecS/T0O6WZwAAPv73uU6HPRj?=
 =?us-ascii?Q?HpCek3fn9O4MsddiesdsYwFt12XpPpINGW3WecC2D07XYJXzJuH8lcl9fApw?=
 =?us-ascii?Q?NVU6FzlCOf9VCmNQ25x7jWSdZgIUPNM9NV1xo5ovcBMnMSmGlt8m82zy0IWi?=
 =?us-ascii?Q?03bYcE9NCdS7yYRqUKh4laeigHqrTyMuDC/jSjT2ZWvyk5CfRrbjBMhCEhqM?=
 =?us-ascii?Q?TdnSzAP1/SNNwzuFdoxdGUW2qUnaBfDiJfiRZLp7gog//BAQmiY2JXr+6W+J?=
 =?us-ascii?Q?QDtNEx7D2X3hClML9HxCamxK08H7CgLl1KDIjAO5AFSLTb7ucExqX1CW3WXu?=
 =?us-ascii?Q?3oopMUs6zH/320PgwfrDrTKhY6zU1MjkewJWuTZH6AXI6GpegLxHOS0VzeBs?=
 =?us-ascii?Q?cFhUcut9I/FJaf+sI3x5YWaXKggJYC72q7m0DG2JB3EOaCNVm84mDWb6ytO0?=
 =?us-ascii?Q?SI4WqO4nYcL1cOEI/9gBUccZGlvVdg5niP63urHiCWJdzGeVfcSxvwWP6z7p?=
 =?us-ascii?Q?ptFhk4/nKtTe2ubD0/CU6dXCD4DjudizgcdCUMuTyXnFEwvUTq6HlFA0v6ms?=
 =?us-ascii?Q?yWIdPrmsDoivDK8e0AwYHN0lNM0TnqrnmZwrRrqXcGagMB0C/VgbKcWZhmow?=
 =?us-ascii?Q?FacdBfQC7z9yFAQMcivrSZ/vr6Bgkhvz3eF2ZHR8YtVGaTSIuXcbJWKqgWVJ?=
 =?us-ascii?Q?vcu6dXnc4PtgextQYRXdjIzArDo+fGZ9cC/Dg2jKzXasyiG3XX4Zzv2zyi7z?=
 =?us-ascii?Q?bKaP14sHzJraSCRzWPRSChK/DywTLi/oF3rLwLCjE/qbS4n1GmU7gqf5qL7g?=
 =?us-ascii?Q?OiUL2xq4C8pQOIiqIlYUIWThUAcJxPwyBeT8fVeEG0NjuRmJj0lykNuPcndL?=
 =?us-ascii?Q?TV3JLFLo+fXGzGn2jlw9qnZ7dAE8mLdGtDI9yDf3nDFrxYBYzet3zV0yzLde?=
 =?us-ascii?Q?la5gOe4KjX23/iX+7ACy/MWXFYVT5jpfhLetJbLNONyukmKpWRUeSmRZanD9?=
 =?us-ascii?Q?GXoTpInQ5tz/eOsfwgibCEgZH/Fp1BwDGdVkr3Thqpjfek4MlxZEouSz+YsS?=
 =?us-ascii?Q?Mhpsu2KxfrpmUKJ1bHGqbqtDU3/m4X/WPsXH+37ZKxbABI2huRKwZRqTzi3e?=
 =?us-ascii?Q?Som3ZYXjI0nZNzpe9aQvVZiHuqwXdrrv04ixh7YJXTKdDujroxDpoThmcYsf?=
 =?us-ascii?Q?t/KrwLMUuVKpjGPJfnAqXu1hNJC+6WVwiXgv9SnJuCColuEVuRJdcbB2MhnS?=
 =?us-ascii?Q?uUzcX+v4KLaOk7S8FDGXSsg3Yjup6Jqo2ICo/pnDK8dsMNY58gDvjZNfXKIw?=
 =?us-ascii?Q?zRrYm+lVqEHphBBjvH3vUXfOiqXT7UA9prjKWinVmLIj65hkfTeWvgi5WIGV?=
 =?us-ascii?Q?n5GP69alFXnzVRMI+J7x28GIMpeaf/b+/0Gg96taDYk1l691e8fQX0V+XGlR?=
 =?us-ascii?Q?h2uQCWLMnIQHffRg7E05Jw1byhcIvbUSIIiSDk0Dw3hnHnmeDhxW4wHUwl2n?=
 =?us-ascii?Q?0mwi7PbOHOCcJuqpeWEB73UD2Fr/igXswfoFTyWTW2GYtwjnHsvUumpYBn8f?=
 =?us-ascii?Q?CFc6G65Ir66XQ182TJjeFmiaR54wEDg4Pi+98uxMHIVt4/HYCVr3/nlEWcsv?=
 =?us-ascii?Q?NqDkkWC6pgqPKI4kW7n8SJ9t5utawUkG48hfq/Vr3HFlxP7+CH8K?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13bfab3a-a95f-4f24-6885-08df5d258e89
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:39:59.7266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bauw0eGujin7e8XQi2sBY9s+qsA05g8X4AElNeQDL2cPbZNJsFMalo2sgY5pg+iEsvKMbMjlfRDDtETgpXkScOfT7C9HcTK3gpHD/UfKE8gT/OBGSFCOi2e9xaYJBFrt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12181

On Fri, Dec 18, 2026 at 12:19:58PM +0530, Lakshay Piplani wrote:
> A controller matches a device it discovers against its own firmware
> children. An I3C hub cannot use that: it forwards downstream discovery to
> the physical parent controller, so the parent is the one that runs ENTDAA
> and registers the device, but the device's firmware node is a child of the
> hub, not of the parent. The parent therefore cannot match the device's
> PID, honour its "assigned-address", or give the registered device a
> firmware node.
>
> Add i3c_master_add_entdaa_boardinfo_locked(), which lets a driver describe
> such a device to the controller that will discover it.
>
> Only an ENTDAA device may be described this way. A SETDASA or SETAASA
> device is configured by the controller whose firmware node describes it,
> so forwarding one would make the parent assign an address for a device it
> does not own. For the same reason the parent's addr_method is not
> touched.
>
> The preferred address need not be free. The controller is already running
> and the core falls back to the address it assigned if the requested one is
> taken. An address the protocol reserves is still refused.
>
> Entries are matched by firmware node so that rebinding the forwarding
> driver reuses the existing entry rather than adding a duplicate, and a PID
> already described by a different node is refused.
>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---
>  drivers/i3c/master.c       | 127 +++++++++++++++++++++++++++++++++++++
>  include/linux/i3c/master.h |   2 +
>  2 files changed, 129 insertions(+)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 6cd6e73645d4..b1d5b12aa274 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -19,6 +19,7 @@
>  #include <linux/i2c.h>
>  #include <linux/kernel.h>
>  #include <linux/list.h>
> +#include <linux/lockdep.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
>  #include <linux/pm_runtime.h>
> @@ -3401,6 +3402,132 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	return 0;
>  }
>
> +/**
> + * i3c_master_add_entdaa_boardinfo_locked() - Describe a device another
> + *					      controller will discover
> + * @master: Controller that runs the discovery and owns the device.
> + * @fwnode: Firmware node of a device that is found by ENTDAA.
> + *
> + * Add firmware-described information for a device that @master discovers by
> + * ENTDAA but whose firmware node is not one of its own children. An I3C hub
> + * needs this: it forwards downstream discovery to the physical parent, so the
> + * parent registers the device and cannot otherwise match its PID, honour its
> + * "assigned-address" or give it a firmware node.
> + *
> + * Only an ENTDAA device may be forwarded. A SETDASA or SETAASA device is
> + * configured by the controller its firmware node belongs to, so forwarding it
> + * would make @master assign an address for a device it does not own; for the
> + * same reason @master->addr_method is left alone.
> + *
> + * Unlike @master's own firmware description, the preferred address need not be
> + * free, as @master is already running and the core then keeps the address it
> + * assigned (see __i3c_master_add_i3c_dev_locked()). An address no device can
> + * ever use is still rejected.
> + *
> + * Entries live as long as @master and are matched by firmware node, so that
> + * rebinding the forwarding driver reuses an entry. A PID already described by
> + * a different node is rejected rather than matching the wrong device.
> + *
> + * Context: The caller must hold @master's bus maintenance lock.
> + *
> + * Return: 0 on success, including when @fwnode is already described, -EINVAL
> + *	   if firmware does not describe an ENTDAA device, -EEXIST on a
> + *	   conflicting PID, or -ENOMEM.
> + */
> +int i3c_master_add_entdaa_boardinfo_locked(struct i3c_master_controller *master,
> +					   struct fwnode_handle *fwnode)
> +{
> +	struct i3c_dev_boardinfo *boardinfo, *existing;
> +	u32 assigned_addr = U32_MAX;
> +	struct device *dev;
> +	u32 reg[3];
> +	int ret;
> +
> +	if (!master || !fwnode)
> +		return -EINVAL;
> +
> +	dev = &master->dev;
> +
> +	lockdep_assert_held_write(&master->bus.lock);
> +
> +	/*
> +	 * Nothing to do when this node is already described, which is the
> +	 * common case on a rebind. Checked before anything is allocated.
> +	 */
> +	list_for_each_entry(existing, &master->boardinfo.i3c, node) {
> +		if (existing->fwnode == fwnode)
> +			return 0;
> +	}
> +
> +	ret = fwnode_property_read_u32_array(fwnode, "reg", reg, ARRAY_SIZE(reg));
> +	if (ret)
> +		return ret;
> +
> +	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
> +	if (!boardinfo)
> +		return -ENOMEM;
> +
> +	ret = i3c_master_parse_i3c_boardinfo(fwnode, reg, boardinfo,
> +					     &assigned_addr);
> +	if (ret)
> +		goto err_free_boardinfo;
> +
> +	/*
> +	 * Only an address the protocol keeps is an error here. It is examined
> +	 * as firmware wrote it, so an explicit 0 is rejected rather than read
> +	 * as "no address requested".
> +	 */
> +	if (assigned_addr != U32_MAX &&
> +	    i3c_bus_addr_is_reserved(assigned_addr)) {
> +		dev_err(dev, "%pfwP: assigned-address %#x is reserved\n",
> +			fwnode, assigned_addr);
> +		ret = -EINVAL;
> +		goto err_free_boardinfo;
> +	}
> +
> +	if (boardinfo->static_addr &&
> +	    i3c_bus_addr_is_reserved(boardinfo->static_addr)) {
> +		dev_err(dev, "%pfwP: static address %#x is reserved\n",
> +			fwnode, boardinfo->static_addr);
> +		ret = -EINVAL;
> +		goto err_free_boardinfo;
> +	}
> +
> +	/*
> +	 * Mirror the core's own choice of assignment method: a device is only
> +	 * found by ENTDAA when it is not configured with SETAASA, and not
> +	 * configured with SETDASA either, which needs both a static address
> +	 * and an address to move it to (see i3c_master_bus_init()).
> +	 */
> +	if ((boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) ||
> +	    (boardinfo->static_addr && boardinfo->init_dyn_addr)) {
> +		ret = -EINVAL;
> +		goto err_free_boardinfo;
> +	}
> +
> +	list_for_each_entry(existing, &master->boardinfo.i3c, node) {
> +		if (existing->pid == boardinfo->pid) {
> +			dev_err(dev,
> +				"%pfwP: PID %llx is already described by %pfwP\n",
> +				fwnode, boardinfo->pid, existing->fwnode);
> +			ret = -EEXIST;
> +			goto err_free_boardinfo;
> +		}
> +	}
> +
> +	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
> +	if (ret)
> +		goto err_free_boardinfo;
> +
> +	return 0;
> +
> +err_free_boardinfo:
> +	devm_kfree(dev, boardinfo);


suppose call from probe, so need call devm_kfree(), other wise use
clean kzalloc_obj() + no_free_ptr at your case.

Frank

> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(i3c_master_add_entdaa_boardinfo_locked);
> +
>  static int i3c_master_add_of_dev(struct i3c_master_controller *master,
>  				 struct fwnode_handle *fwnode)
>  {
> diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
> index 81ea4be996b0..fc8b0bf8c435 100644
> --- a/include/linux/i3c/master.h
> +++ b/include/linux/i3c/master.h
> @@ -651,6 +651,8 @@ int i3c_master_get_free_addr(struct i3c_master_controller *master,
>  			     u8 start_addr);
>
>  void i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master, u8 addr);
> +int i3c_master_add_entdaa_boardinfo_locked(struct i3c_master_controller *master,
> +					   struct fwnode_handle *fwnode);
>  int i3c_master_do_daa(struct i3c_master_controller *master);
>  int i3c_master_do_daa_ext(struct i3c_master_controller *master, bool rstdaa);
>  struct i3c_dma *i3c_master_dma_map_single(struct device *dev, void *ptr,
> --
> 2.25.1
>
