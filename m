Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612385;
	b=f39Rw8LoquTvwPjZqTz+Osx9YFkSDzu/qosh7djXgRffrb5a74zDIMGL9eck29ZVIbcI
	 lqOuL7l6G2nSpXuDFISSW0iGR8dpewDvDF2MTXzyqagi1SSCvZrx5WVfgCgSa4c3rdGOG
	 hMQ7Vjd4ZPpxwcp1y4v8orpdn0jNW9GRM0lWgsyfsZztunucm9mY0GCbqnuQbF9B1vN4j
	 NBzD+036aqOjVVjD78t3boyi7FhHc5v3UTMyD5pzxNCeFbbr4/Hh+2q+ka7XEWzMWb4bZ
	 cxsdm7GzHXrgNRKqdnkxMBRg9G5bQ6umYfKbZTvalq2S+XikNry/dJBs8L5J9spy3Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612385;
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
	bh=Ka4SZ2XoKTTsgTolFKKI2mjVmVH4lSOsO3Jvhy6BbCw=;
	b=T/N3B2hrKP6mUZYUVs2j2pmrC3oD6nkSF1WMO1//gQbCdxSewplX2AwRY0vLPdqU46gO
	 ExyzsV31wetaZMSRWlvU0oXOe2IQTBRim8E8zHXQQ+5tVD9vJZbwd9l9sf39nzR1vHXps
	 VQ0XPaL2CUH10fLMoVbZ8YoSh9fRLt32n0PKlb6GeHELwLpyPTB6XoXzoqdnbLNUMaVyX
	 mGC6szSQrJc3cBCVMy+X0/Zjdf4imS+06XDFaui66YO6U00t5ktfRxsAHYoiUj+6PfFwT
	 XixIFIO01c9wb4z8R9Fz327XtSCYw3EROA80EnPkM6bu6ncP2oq9ouEt6uoKqPFsoeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LP1JxMxw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011011.outbound.protection.outlook.com [52.101.65.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F13A606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F13A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LP1JxMxw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ClZD6mpte65odRTKzwTvFI0W8ROWvMXzv9Bq7tpmudkQKUIl9aMRHZAC2RFljBFf8u3l3SM1ba6L70WCewCB3nt46zpbOgd17Q2Y4gNoOav133vCZwalFrJb9XJlfIe7/C6FmtoVjU78+MjeDEO12RLWoXA8I0mg9fVlj2rcEMw26Iq2c1FIqblYVqyLrVbRYZ8gQ70A5YheDQJGKo/deDntK71/EHZEm8jHz7XE6o7mwiJWfMGvmFVu5Q1RRSUV2PUGxANBZXN3ez2SzGV3Rz+arHzY6fCmRKvP9ns8G/oGzAVamaToGZzorCtYCp8GDtbqOl5TxUFDOSupRTx6EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ka4SZ2XoKTTsgTolFKKI2mjVmVH4lSOsO3Jvhy6BbCw=;
 b=r2O0ngNut9QlhtuYYcnYc18i5oNraK6i1ssU10RZv0bDLDAR+V3B8zU6zSX25YN1VeR8aqA+8754y6Qtb4zP7mAsjjQKwFMiX6cz43Wgk98oIpV4EsaaFsUekEAAXZUn3m2iysYTeRx0MryUvdWmnNeFzNITYqJuKhm3y2ZZyzYIVJzkG2bnh+jbSHUy5lv35xISa5PetTDTZsNFAbtnQyIJYVCL4BxwpQp9c976T2bzz5OAKcWhsvSZHW+Nf1h/s+GuI9V+XYe8XkzepnDGAKPIySV6FIm70vNL7Yy3hMhJOKWFPATiJVEjhNiNIBmXhWhvocFEx0eO6BHsOoEN+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ka4SZ2XoKTTsgTolFKKI2mjVmVH4lSOsO3Jvhy6BbCw=;
 b=LP1JxMxwef2DJnl/nFzVi0w5dOcJHwCr6UYi/TCgSYfwBD9efqjwv0CrExRpgJrVS3y1XQ51wOemRngpkwoAUdphsJO/DnabAeWfhh9DNDQiRWYr8TgzIzaXqZpy1JfAvvOLvTvqMd+05sX7pFmXHf3bzPOcnq0eKKz+JN++aBfb86RQMadgZhC1qh3I4+DpnBdbzRvfc0aKAB1TaWCCGSje4K1SfOmVvPrsiKtIqZVzFIJB1XGdtPs2QZ3lRwrFfUSzAcIRIDizk6KiIgfeGlYTydWe5m/uvpvjdtSrxq3NuhQCUkLF7XVmMlZuyI3MojQyP3OoE/SELks6yiHNMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11249.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:46:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:46:21 +0000
Date: Fri, 18 Dec 2026 11:46:15 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Message-ID: <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-9-lakshay.piplani@nxp.com>
X-ClientProxiedBy: CPCP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::13)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PR04MB11249:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d5a665f-7db8-44fa-b657-998cffa05c0a
request-id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Office365-Filtering-Correlation-Id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|10067099003|6133799003|4143699003|11063799006|22082099003|18002099003|56012099006|261009223027099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	HS7V+YZaVHimT9+svxTMjdTiHfXxf1XzEoAGBMKAE3OLjSezMO7ru5XUeI+rroB1KNSRXDjr1cXvV6iJ1nvC+wM08xr2l/VkXYBeMT/bJRsUT7p5VctF5rHfECp1UtPjDrYnKMkuYPgUn1LltFJ30fjwohUK+6QFz1c8SuMS3fA5ILvh7YT8Fh7XlhnQNT5u1u65kUxH77n7xWY6aI/BHUf+UoFRowJmeXCN+KxSEwJE93/+lMsHGRjq+4V+LGlRGBjWUQnLSMzt+9ASOxIxHJcd7Z71Yrf0X2uPYgKxK4ww/iwpVekEf77YuDQ6LJBgjokjlMuR2o9UW8r4QzRolsG1a5L7VGW/4gPmLFzsqtUoxrTJb6YX1PMscdriTlgc+aqpaWT+prvyvru0Dsod57K/wHFRdMBx/vb4ZP0ETKMrXhHGT1iJugHIJgA2Q1Maib62PQef7GVnbqbMo+HPyFZcdbzHLNJNSvNFVeCC9sQYA5ydSlgqg9ncIlTW3yp5qRRQrbkYWNVKBDQTqdP7jKjeBktwYLdVV8AhX99bCuoBW2qavJUhcrrzPA+Umnt59fHn87taIvlVK+gnnbhLZoOwWuHQ7l/8i0tR4DD6pWzDy9/cgSJxBIsbvpYiHO7mXyy0Lp6UT5pDmTaxXYfkw56BZDbUb5wr9Xq+6J1vXjw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(10067099003)(6133799003)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261009223027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BXCdDxHFoaSXdvtNC9lVLC/Xz5FMuV3O5SUS3V69wfzYPThMSRZFteZaEatu?=
 =?us-ascii?Q?IzBovAuFdJl8Bi4epDyUlP9yhXMHHwYRAXjb5bZTlyzINYGEtgrEPx3S5re+?=
 =?us-ascii?Q?b2tfIQgyadEY4NxOI7NpywtgYvJYtdv9nrnt0KHJ8y2cTz+iig+DLbrrSufk?=
 =?us-ascii?Q?Y1Yvaz8rzwsgUTcum0teOIPVbq5sP1fuuoSX2OlnDeC4Ku+dMMliXo+tU+SS?=
 =?us-ascii?Q?cC3VkZdh2zKOnNfthOk1WgsKCKc+o1jaisYW9LrMb6HaaH891stwDuZFeZp0?=
 =?us-ascii?Q?hZtkZ07vT0LvQxZ1s/ymDkP7Uxc5WVgf7SRBlTIdzF8DVO24rvBCx0ltB0pd?=
 =?us-ascii?Q?Fcu49pxOZu3Qgo8WCdKZu7SkCCGNVJv4UBTuy/clpXBeMzAKZG4Tzi2MZG9s?=
 =?us-ascii?Q?KbpALyDZ/GsPdAd1TZiFiP3GRR9lSXeXa/dD8xt3nHctMPMchgql2kV33sam?=
 =?us-ascii?Q?0Giadw9fH25gxCXDhGQ+sB3OMrlOiOZavKzy5ntMlgn8wctaCbc25WPIwAeW?=
 =?us-ascii?Q?Tw1lFM+qniJ0fw2mt71og0/2GcQL3eH6NtAUc8TKgwGjRF+xzUzwXjztYanv?=
 =?us-ascii?Q?QbhSlugltFg+bYIMYYKH4go2jwq1mDrPgzTs15Lc/LvBmx8rzst2i7LO/gb/?=
 =?us-ascii?Q?up9qmP6s1i5vwQjf75xWklhRFvzYYhLqDlwiceO+Z6vV01MQ11HDotF1nuhq?=
 =?us-ascii?Q?xsZj8HIbEnGupBcjknVyCfAeBJu3DIkbDgbHeptxFb7k7QuH1xZQssOeQsCv?=
 =?us-ascii?Q?Ad7zqWLn+cyHJ0EMktFx8+jKBc71akB+vFDBxw19EdO/tdUC2en0/Eu4wi4C?=
 =?us-ascii?Q?yAt82drL6B7wKXlzQ++kgKlCUZzm1KY+eZ4MclmmoldGT6wGqA7D3aH1anYc?=
 =?us-ascii?Q?qlbGGam5xER14Ow0LyNSgNENUM58ermaHs3K1JYDeJva7Fcz5qt5XUxmSGi6?=
 =?us-ascii?Q?SGBB416k5fdBrmygI7syFxGdO5gj/c1hk1VRJMGmb2k0P5LxUO2kkYL6Ibmi?=
 =?us-ascii?Q?BSCpxBMQNBH+13Ej+d+RjywWjVw93aqHHttm+uTYBHNcKQfZGKV+b1iC1oV4?=
 =?us-ascii?Q?HBpGXy7dhe0vk1wbjzl+aoh/VGGS16bvmIa3vr0cwKoOAL5jKFA3ozI3F+4H?=
 =?us-ascii?Q?BssqoLysSRX3UyxdS+uBTuor2k+hbW6P59v1ujr+jCxWCnxpZov1ThHFzgEB?=
 =?us-ascii?Q?OeYGFiW94u5+Whf10P0wqFew9o+adt205EkERgA02BgLY38MVw0EaL3VdHCN?=
 =?us-ascii?Q?M8gt7l3H5VbfRfNbN216kaLaEvLoHXoN72HKOUwKfkxBkjGQGBMh5kZWnlyD?=
 =?us-ascii?Q?dAfOqUr5ImYk8Fi3AnobfKFvphsi+MQs25ykpTvI5yKDy4aVpAbDhE76kQcb?=
 =?us-ascii?Q?i2Lxx+ymnOEIuhRpyY/2VcNpLiBReCS/CBLENoYXte9yaAX8CqkKM3py/AT6?=
 =?us-ascii?Q?HiPjmUx7phb5YjBwv5GiSn4bTYvwfG5HYY8N7zhI/1mMCN10jRwIlMj9tYXV?=
 =?us-ascii?Q?vcOwN8WCig5rw5O+T8C2sLVv/44IF0MOln0KgvuEQgxpNkelPtpiu2jpcij+?=
 =?us-ascii?Q?2FduwuI4Zf1SYoR4+iy28NIl3uJKFCVrSullzGwhFqOi4BpNrsn+bJcyROX8?=
 =?us-ascii?Q?p8ICEgZPFdnj4taeKHFK5BknrCm1dMOL+CR7Ae/qkYpBiE8G8phK1hyBFg8h?=
 =?us-ascii?Q?Ji/+cCCHOlX6QhtwX/4d7YalCxqNCKz6XIMHZp0srUOlYvpBQ6DHUNKDThlh?=
 =?us-ascii?Q?0Nb6YKqXo+jcm4vIwmdJHSfiR2S684AIOMCbcu/spHglXCXmEah/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:46:21.6626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: epqLYaRa08UR3GdcqaFFCCKS9L7IJ1CnMokM64esuJTA2ZQggjXo6kZoqWjwBUyNPb570qzRGNktUj8iCHu91nZY97EuqMxyajQkAEZtUEMlhKFAOW1agO58pphJ4GO8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11249

On Fri, Dec 18, 2026 at 12:20:01PM +0530, Lakshay Piplani wrote:
> From: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
>
> Add core MFD support for the NXP P3H2x4x (P3H2440/P3H2441/P3H2840/P3H2841)
> family of multiport I3C hub devices. These devices connect to a host via
> I3C/I2C/SMBus and expose multiple downstream target ports.
>
> All variants share the same register interface. Read the implemented
> target-port count from DEV_CAPAB, so no per-compatible driver data is
> required.
>
> Signed-off-by: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> Signed-off-by: Vikash Bansal <vikash.bansal@nxp.com>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>
> ---
...

> diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
> index e30ea2cb13cb..24b8819db6ef 100644
> --- a/include/linux/i3c/device.h
> +++ b/include/linux/i3c/device.h
> @@ -86,9 +86,11 @@ struct i3c_xfer {
>  /**
>   * enum i3c_dcr - I3C DCR values
>   * @I3C_DCR_GENERIC_DEVICE: generic I3C device
> + * @I3C_DCR_HUB: I3C hub device
>   */
>  enum i3c_dcr {
>  	I3C_DCR_GENERIC_DEVICE = 0,
> +	I3C_DCR_HUB = 0xC2,

This one only use p3h2x4x_i3c_ids, so you can direct use 0xc2 at there
without touch this file.

So Lee can pick this patch independently.

Lee:
	If there are chance for 7.5, I suggest pick this one through
mfd tree firstly. Other I3C change's do't affect mfd part.

Frank

>  };
>
>  #define I3C_PID_MANUF_ID(pid)		(((pid) & GENMASK_ULL(47, 33)) >> 33)
> diff --git a/include/linux/mfd/p3h2840.h b/include/linux/mfd/p3h2840.h
> new file mode 100644
> index 000000000000..eb4792de5440
> --- /dev/null
> +++ b/include/linux/mfd/p3h2840.h
> @@ -0,0 +1,41 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright 2025-2026 NXP
> + */
> +
> +#ifndef _LINUX_MFD_P3H2840_H
> +#define _LINUX_MFD_P3H2840_H
> +
> +#include <linux/bits.h>
> +#include <linux/mutex.h>
> +#include <linux/types.h>
> +
> +/* Device Information Registers */
> +#define P3H2X4X_DEV_CAPAB					0x0a
> +#define P3H2X4X_TARGET_PORT_COUNT				BIT(3)
> +
> +/* Downstream target port counts per variant. */
> +#define P3H2X4X_TARGET_PORTS_4					4
> +#define P3H2X4X_TARGET_PORTS_8					8
> +
> +/* Device Configuration Registers */
> +#define P3H2X4X_DEV_REG_PROTECTION_CODE				0x10
> +#define P3H2X4X_REGISTERS_LOCK_CODE				0x00
> +#define P3H2X4X_REGISTERS_UNLOCK_CODE				0x69
> +#define P3H2X4X_CP1_REGISTERS_UNLOCK_CODE			0x6a
> +
> +#define I3C_MANUF_ID_NXP					0x011b
> +
> +struct p3h2x4x_i3c_hub_dev;
> +
> +struct p3h2x4x {
> +	struct i3c_device *i3cdev;
> +	struct regmap *regmap;
> +	/* Number of downstream target ports (4 or 8). */
> +	u8 num_target_ports;
> +	/* Serializes protected register unlock/lock sequences across MFD children. */
> +	struct mutex protected_reg_lock;
> +	/* Hub context for the IBI handler to reach hub state via the parent i3cdev. */
> +	struct p3h2x4x_i3c_hub_dev *i3c_hub_priv;
> +};
> +#endif /* _LINUX_MFD_P3H2840_H */
> --
> 2.25.1
>
