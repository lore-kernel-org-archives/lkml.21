Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451582;
	b=F0xmKo9SQ3i6OuMLKE2ZoUB9jUlz4LllHomBOSb+i9kHX/VEiu0geEC3wSwjQ/ZoYeHB
	 Wc9JN1qElrMnFAVAebFc/Bs/3wjuWK2LIDq68shhj25sVwyg6jaKmM+S6kcd9rOI9AOzt
	 wuO2lJZ62V5keCydzd/zJZn/GHf5aE1xBkbBhcMglDh5YiPqvWol+bpUbu5uJBgEBiX/W
	 F27tRkq06CGxa7oxXcqShjiQseO81iqXaFpjL13DwmR3demLq1UsEzSHU/5cJQa3C3g8j
	 DmGsrMJ9kf5NV4KKKTj7xEQKxu4zDz2cVGFWRIkfB7VFev9gGN08aztpROcDfHnM6hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451582;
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
	bh=WPkGaJ7pW579Dgv0HMfBAHVPmt48Hj8oiMeOzo2B75s=;
	b=jUIVIv47YxS0DD7/vT+iFO7ynUM16WJdiZT2Z+LvGq2nfSHWVE1tAjzxsml6jrqF5WwH
	 1gUJsulHvey1R9mjfLBY6l3rawKo73yGcJXbdk8j9ao3TJI8J2KZaqKIW9FwbLxQJtdvc
	 TKJpZjiEwdYuC3kb7L7tVhDjDVCNkCZiLYp8t8Sz4lD160RIBiah8GTgj4wlabHwZsFdB
	 sNEraA3UWkWeTTAWFwYuDZB0E/cfHvzjUfWzCS7b99wbXGJ/C21j1qRnZPuS//qhgKO1u
	 DyiMz2e3kO4R1QOOIGnEZB5lat590DO26bNqIfejjr+NNUqOR3mxp0ZiRAgTfi0G7Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UHXA7Shv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013042.outbound.protection.outlook.com [40.107.159.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA45606AC5A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA45606AC5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UHXA7Shv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HHkhztAzSN5P2AJFOhos+G1k9RabTbXP8Ecw/Tys5Un3p6Q75vmt/bzFMuGhRnpxfoQ5mD9LHEUlJUf6c/r4rNLTcBd8pnR4oQHyqAwg+iOHPitXH8vHTH5Sv4PXdU+B3gzoHqUA0t/DGVpmt9kN6wKJVRDB0h5MPLbQLUxgtofBVdLt/4rDElOWPIOZ9aSt2kSHJOhlETerKHJYLOVcYIiQqxSq5qkqsm2h/Jm65qLN5cWH6EzGKvH4ddpSNIx4oZBCfq0Hp4wIfK/hrU9JN4/7q438OhRmfOIFnpnz7CJ6bUTgwprinj6bL6MLaKsGfcK2DeCvnjZan8/KbDYh1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPkGaJ7pW579Dgv0HMfBAHVPmt48Hj8oiMeOzo2B75s=;
 b=SMOh/Se9FhPJYsXN1i+Gz+KpHFv2MeGGIGHDveKMnExJY/WxYco5QvAAdnHt7JA/AruW1i+rmlACY0xRutrV1UTq2Ura+NVXfMEMGZCq5U4f4EZe7UW5U+CaDPudXFhwl+GMw5boUMSkt+i/Eez2LUfDULi0xXLROAP/BIZYjYzTcE8P6vndR3mK07IKjqrDndFcURJsL7g2FTRCf+VcIgLZs8V/M7nPlGUYA9/+1ftljywOteGqNhHdmwMnGVMnYZj62jBI60s63KYJ4RwrlsMxVW3YztllRvaxN6kad7UdPrj2Q8iGZSFSdPsq2vtlID1j5UG0IwkgQgMShhDaYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPkGaJ7pW579Dgv0HMfBAHVPmt48Hj8oiMeOzo2B75s=;
 b=UHXA7Shv9aJZgzOyWbH5pXtQ/nmKqchP8rn/9H+G6R2K99Xz7skVLCAKnK3NbTot6g8YyNOw5EsCMVLlR2tE6QZ5uYqB4wDvH1U9jWGb9fHlP0P/YB3ioLD35cF03ww87/nN7lqH7857tQIHj5Rp+5ncGD8skyUrnKn2XZj++zo80i83yst1b0vIJa1Pv5e8sqaSrgAxt5M2p6yBCbJw37yUbpbO/cyECbjiFs6drfyNXdunA85WiWwJPqzXmJWowiyG5PajQrVCjZq/y2vXvd79NWE+hELaNb3u1fMkCFOZOBYhfInP70nEVfRAIxmf7bMgeokjIe6EBcauy2x35w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9556.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 20:06:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 20:06:13 +0000
Date: Wed, 16 Dec 2026 15:06:06 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org, Guruvendra.Punugupati@amd.com,
	krishnamoorthi.m@amd.com, Shyam-sundar.S-k@amd.com
Subject: Re: [PATCH v2 3/4] i3c: mipi-i3c-hci: add Microchip quirk to derive
 SCL timings from gclk
Message-ID: <ayLvLl9noGL3m9oU@lizhi-Precision-Tower-5810>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
 <20261216092455.954446-4-manikandan.m@microchip.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216092455.954446-4-manikandan.m@microchip.com>
X-ClientProxiedBy: PH8P223CA0026.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9556:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2319b249-b802-461a-b90e-83673d8f914b
request-id: 494bedf9-e114-4874-ee92-08df5bb00943
X-MS-Office365-Filtering-Correlation-Id: 494bedf9-e114-4874-ee92-08df5bb00943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|19092799006|376014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|261009220027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DqYIMfU/l4sqe822UoaaF4fX1ynd4D4FBYOU4dw5tCQf7/lEzt7TbcLQcNINYyY4gOQb3F7jnOUOMkKkoUPFmHNTigcOedfh6zvPHa6wN58fEVbSj2wu8IC/kOi/k/XBIwD6GERuvjCoUCiIbov4cIg3vZGvKjNJ93X9lGQ2myy039n6kHB3A4aH0dj7SqYsBQxB/eJOvSJMgAOAqgVmkVwXdqwAmYG8hTYVRnOpjkL6VCX5NiG/QPF4rT+nnXvhRosOW7R7iK1drNm5mhdYklEYUBTWtfLfuG2RIkb0yLr6ny9QxAMROXdcLeRJUNh8KfSPJWWA9ERlVIyQ9EGHlcsdhOhwH0npmsLynlxcgs4R/Q8tYdtKFcdf5BCuyGQxkIRZzHLIEcpnN6e55vFvgDybUok2Un9IXEssGARNKJ8WrNEg7PbdLgbfbE6LKGgd7kh7v7eQfi/ltvSMYr10xNBL8yH+hbtF5eTF/65eba+nMm7VeIap7wcuqDbq69GhfQUqwS/rvCbL2CgPlLq7lLuklIyJtKvoBkFx0J5393M/U3wmeH9NryDiFfCy3QWeOSri9lWN1ONCDuiX7QDePElqho9AAMXAEKJChX3ZpOUssJkcF6lBCOGTurqNgrfsyWTeuDKuJxJS4nqjU54IlJ4toVq9VomV9BFsldZLq2A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009220027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vEnCLyrmLRRltm0JShwqaLnWxDI6JstSJ6oN3/hK7JWzEanK5pQK4k6PtSE0?=
 =?us-ascii?Q?mS0sZPphblGSDzQbR6Z+oaIFjo9ZJL57kGG8wH4A3pltdr9zSEi50W3Lnxdi?=
 =?us-ascii?Q?E6un4lJ0oZqiX5TFB/O8XlY8UvbnRDzzRPjVr0FZyP5/A+7x6ZTvcc9OU88h?=
 =?us-ascii?Q?9fecytbOcWD5/VqbH09+R9cDUARWvXd7wILSsQPm1N0u/YiwoRg+yB6RaKjX?=
 =?us-ascii?Q?uHOl5Zk8pxV4NDSqtMQLRz6VFzs2sE1GTIwzCdgzbsdkFEUx74+RFHUIyhFa?=
 =?us-ascii?Q?CIhUOvp5Wt0EGOCyM7aYRWK41Mjqxm3bmNGXaMutbti3G1ynEWIa2lGT+RuV?=
 =?us-ascii?Q?S8a6OvnC4IIGYgmPovD9gLVGfvWoAqpCD/RWxHZmnqfZyyLIWDnBjaee0Iu9?=
 =?us-ascii?Q?h4i+Sd49Emvr+6cVyXx3Eob2JYSLxQEfza8OWMv2qaZBDjLrh9Y2+Go5aewZ?=
 =?us-ascii?Q?GyRY1MFa4JMY6Ll0fDI79Jajvv9erXb4oaDB2uWcXpnz1mIVT+a0gLUHrooQ?=
 =?us-ascii?Q?ksnTysd1s+FcvWttBcMZ1v8cHEipqW2sX0fThnraqoujLzVlHj6s/S97IUDW?=
 =?us-ascii?Q?yuMY98unDhTHeYMIlUcZ97kgVm0GCbpYdkco5Euvzetb42xUQUk3f/Dz+bYJ?=
 =?us-ascii?Q?P9HUUfP+5aT65SFd+az5gppYDybY3IQW0qsjBGOeGnuu0UbTHUEPVhaUBBBN?=
 =?us-ascii?Q?Ww2x2BpKxDV7S7KbeAFASMpt6zpu5MZUuW0OIaTHUrBahgFrBAozOWtdOB5/?=
 =?us-ascii?Q?ZKiYAZPygujRV5nSQWFUfc0T1FESnZXP+6RjHH/CQyLDzio0a+ERPC5nJpmX?=
 =?us-ascii?Q?4tpnE3GohqWKdZPtog7fcK0i0jFZFs6kdII/Enyvdfx925FFbsht3J/F9dCY?=
 =?us-ascii?Q?xDejvrCskNY4V6sxb8ncCWuH81weEiAtOPwFsEuWEDf4rqDYtBxKNBJrYLaH?=
 =?us-ascii?Q?CenA05384Abg6LRNd8d7gulNTYIaPx/9tR0k+FXKtJto/TPBLoaodrjOcbts?=
 =?us-ascii?Q?YaA8JYQCewL+nADUIDOncGethTUs/AKZiBVgh2H/MnHw1hLa4ZIC/JTJPJA2?=
 =?us-ascii?Q?gByk0QzSTSU3kDV4D1HJJvhgZqM0Jub7vAjDsO7E4qZn3ec3N1q2h09n0fUF?=
 =?us-ascii?Q?oJzmRkWVSJxZs2KfB0T1sZSuXhm4MMNbYV/JMfholqZstbM5xSwpsDijr2dD?=
 =?us-ascii?Q?+LOB3f0UN2tKZPhTs0jg7CnGKh/nGZZ6OMYia5nkL+FntY0erE1TNfvMxpWg?=
 =?us-ascii?Q?XeVTeCbGulFxZs3QUbV+Uc6qDGN39KYez2wj7EQYl6AKAZVCkENi1qPaoBmI?=
 =?us-ascii?Q?JfcMJxXjsZR72feC0gDICaaqn2EujbtmHorE8r9X2M5tkNBWF+GKaX8FxvMm?=
 =?us-ascii?Q?Hpgp4Ocq8ZFDUa1at5knZ72sjtFDsMMggrkKaly6OeYJGZQ9dGGA/21hbjua?=
 =?us-ascii?Q?H7uTKXgu9rnveLO/5FleoY4f5jFHSlOpEH6xedoOPCYZfIaw0vUdExuWzg4i?=
 =?us-ascii?Q?NieCUtuS4NDi0E+7R/MMMXMsEMuoRi0tqWz9AjKXAQ3ddy3BUE/h77gYe3KT?=
 =?us-ascii?Q?NfJMuRQQTXvC7ydL19YY2LD/Bqfa4swimCzBaUsiW7J1qIzWlVpmtFiB8QyQ?=
 =?us-ascii?Q?qVdpJYH2LpGzEzHmDCk/la7ZxRc4G21KugApvwuae5xNv1D13YdmE14g8iGX?=
 =?us-ascii?Q?J80X+UoZwSPGB8W0VA3QKqyw+5IhXU/7SwpP9wuH0bkT+fbw2LbVilyagscy?=
 =?us-ascii?Q?NiOqLAW9mRbk2Ul0x8hXEUg61TOn51JQWS+NYdd1R9MuqyL5ZRo3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 494bedf9-e114-4874-ee92-08df5bb00943
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:06:13.8908
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ySpAK3DAggZzMoWvWYK0bZHjHpF95t3TmC1nxsfimarQFFU8z9s4BPFIM5uqZvKV9GBi4363QXSI4LQfkiZzeMmkvck0Jjbkpi5VZOKooIjM2eMZCk+yErtq3e1oGQTT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9556

On Wed, Dec 16, 2026 at 02:54:54PM +0530, Manikandan Muralidharan wrote:
> The SAMA7D65 I3C controller currently reuses the AMD OD/PP timing quirk,
> which programs fixed register values tuned for the AMD core clock.
>
> Introduce hci_quirks_mchp.c with mchp_cfg_od_pp_timing(), which derives
> the push-pull, open-drain, SDR1..SDR4 extended low count and bus free
> timings from the gclk rate and the bus I3C/I2C SCL rates, and gate it
> with a new HCI_QUIRK_MCHP_OD_PP_TIMING quirk.
>
> The bus free time is the open-drain low period on a pure bus, and the
> I2C bus free time (tBUF) of the configured I2C mode on a mixed bus. The
> timing of transfers to legacy I2C devices is not configured yet, so the
> SCL timings target a pure I3C bus.
>
> The timings are programmed from bus_init(), once the SCL rates are
> known and before the PIO init, and from i3c_hci_reset_and_init() so
> that they are restored whenever the controller is reset.
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---
>  drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
>  drivers/i3c/master/mipi-i3c-hci/core.c        |  21 ++-
>  drivers/i3c/master/mipi-i3c-hci/hci.h         |   4 +
>  .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 153 ++++++++++++++++++
>  4 files changed, 176 insertions(+), 4 deletions(-)
>  create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/Makefile b/drivers/i3c/master/mipi-i3c-hci/Makefile
> index e3d3ef757035..8139d3a049c0 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/Makefile
> +++ b/drivers/i3c/master/mipi-i3c-hci/Makefile
> @@ -4,5 +4,5 @@ obj-$(CONFIG_MIPI_I3C_HCI)		+= mipi-i3c-hci.o
>  mipi-i3c-hci-y				:= core.o ext_caps.o pio.o dma.o \
>  					   cmd_v1.o cmd_v2.o \
>  					   dat_v1.o dct_v1.o \
> -					   hci_quirks.o
> +					   hci_quirks.o hci_quirks_mchp.o
>  obj-$(CONFIG_MIPI_I3C_HCI_PCI)		+= mipi-i3c-hci-pci.o
> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
> index a6da3e283f6d..9c8e45d220e2 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
> @@ -175,6 +175,13 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
>  	if (!hci->ibi_devs)
>  		return -ENOMEM;
>
> +	/* Configure OD and PP timings from the gclk rate for Microchip platforms */
> +	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) {
> +		ret = mchp_cfg_od_pp_timing(hci);

Direct add callback cfg_od_pp_timing() in drvdata.

	ret = hci->drvdata->cfg_od_pp_timing ? hci->drvdata->cfg_od_pp_timing(hci): 0);
	if (ret)
		return ret;

> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = hci->io->init(hci);
>  	if (ret)
>  		return ret;
...
> @@ -1257,10 +1267,15 @@ static int i3c_hci_probe(struct platform_device *pdev)
>  	hci->quirks = drvdata->quirks;
>  	hci->resp_buf_thld = drvdata->resp_buf_thld;
>
> -	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
> +	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &hci->clks);
>  	if (ret < 0)
>  		return dev_err_probe(&pdev->dev, ret,
>  				     "Failed to get clocks\n");
> +	hci->num_clks = ret;

Use prepare patch to do this move clks -> hci->clks

Frank
