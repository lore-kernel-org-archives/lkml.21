Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416202;
	b=QAeOoUvWiDG8theb7wY0crxmQa9xLV0my1YaXNP80e4/eS2fz7vPbet5E+my0vJ2ZIxk
	 TGCwlLm8T8fGo++N8Nu3jKKrQMmLP5aBqp4UHiBuJKVsTte5k4jB1ncecy3mcFb4D/cjl
	 h1cCUOADMSMmJcrUjn8DYDHTRgeVcAErUAXAR9B7oxjS+6+I85Qdvlm+q9lDoIPCIN5XW
	 i5Pmt5vxKCH9PXOzlQtl/APKI7tVlynP2E3ivCDOCDL8KL2h3SGrInqLz5j8y3g+lUxRX
	 ZyqGuP8fiolTrRTghh44qAvd6AnFdCJV/4P3/CLXMloPGvc21QLCp5v1V59ag7rerzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416202;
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
	bh=s8olghbj/c7nczLqy7V3hB/beq+7kHxGfnYO/YUTlj8=;
	b=KQAHfqUOHneWkrZwYBEZ1ypLW9Nicss+nokb+RYgiX6HSEs9JZjQprbjpUq2PjNWpvWD
	 REi9zqvA8mqvM1Fcd1xuJEQQs3rYcGYqzPqNKUvAtfFCGfWjwKpk21HcTTBZovpMKYf/k
	 6Wxeb+klXK52JV0ckONqxTLr9Cp/eDx9+Cc0CmuvjzdfsMjPG5TSzfNbERA8w2XIxxNu7
	 55+3hNDLbalaL+yTa4g+8KyQefCnC8U4viYs2TJmZTfU+53a33FGmDPJQHa6V6609saP0
	 Kz8pe+/px+pmrFJy0p9rERJf2phkNrq/+pe8XMt6ODPYpyd0yN1KbbUcv+C4tHGG45Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMCr3r3v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.32
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013032.outbound.protection.outlook.com [40.107.162.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DE0606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMCr3r3v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FOmfBjjc2YmyR63YXL90PIe9hu/R5SudLSHvQO3oM88c4EN3utj4IPR2NwtaAfgSVM1eAPEPoUzXd3Flr8qPWLm7JImyb1zmwLF8vVGLoVLfQR4B5qUoiWy1XSsJwiWB98f76Dg+ZFguP2wYVxgy+xPeHNVZFvWswMEnDZwOSevs8kfJxOdViN7NZVB2Q+Zti2/vWy9T+sIUR4KjUF4Asf/ShXJpi6d+6HlEGlHwolriVg3hp29wYwxSej1SzBljTdal45GmS3+8Vg2AwqBjoXq7QLAb99HE7uOCgLkDL9TW2A13KRxm/sYieVIFMHu/Z0V1RwXKdK1pMcaFjHW58w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s8olghbj/c7nczLqy7V3hB/beq+7kHxGfnYO/YUTlj8=;
 b=xLicNWw7eW2ch57wNOGubOf/M8In5dH7eRcoDNl+idu3146UaZvu40XySTy8AXh6R+mmQNZETzLHZLE5Az5sYMztG33k1ZuT5zVzGTF8Y4ncATsQFUN9E3JEbjEQNGdbtB4X30RK95jO9ovOgDHqyBqhVei/mYn92qyrYVzR9xAmpL9bNUki24rRfrl9Tm+WDEp/oFVuwn0JqgKT6FnsJjGkaqXdamGDnBKDfUNgJXgYsCnTAFIZJrL6izqTlw1f/I/oifKINOVxx4TsJ0kqiIVTqxi6+tHawvWa4j5ZDmup6I66WRn8XENvU+z8L7EoYc+wAnOXxA38E+1MTAwhUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s8olghbj/c7nczLqy7V3hB/beq+7kHxGfnYO/YUTlj8=;
 b=lMCr3r3vbARRyqNMOzGsu1KDU55c0xNGjZGVMaesmdFEvnR1OGn42/cEN77QLAJq3wt9HTGVbl9PP54eoCXqRTi8z0YIp7aASQRLimjDMzI/Ozcc+ICbvc3JkvLqnKfH2+2oMoeqnhtbsid1XICMQjNdXV09/+qLM1bOVn4IiHP4vLB7fOr1pmsVOdxzNQe5L/O70nO0U730aPSSWnjxKr3h0X0xAj5/jR4Dwh8QbXZq/xoWSdSt6U1IxJdffCWj/9jrTNL6hTbmIwz/B9nXzMwcBW+699/oIJYyFLgEl0d5dTX1FZRKn8LUx2bTjSnXjIaThHr0IqhJkV2Ro78QIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8698.eurprd04.prod.outlook.com (2603:10a6:20b:43d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:29:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:29:57 +0000
Date: Fri, 4 Dec 2026 15:29:50 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org
Subject: Re: [PATCH 2/3] i3c: mipi-i3c-hci: add Microchip quirk to derive SCL
 timings from gclk
Message-ID: <axMivi1jMQnatowp@lizhi-Precision-Tower-5810>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-3-manikandan.m@microchip.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204083449.933526-3-manikandan.m@microchip.com>
X-ClientProxiedBy: PH8P220CA0029.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: ee73fa7e-4eb6-4c22-e510-08df52455d20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|19092799006|1800799024|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|261022105027099003|261009221727099003|261009221227099003|261009220027099003|261026140227099003|261009223327099003|261028144727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+rv6MZvGFc8Tln4C9mO1hA8faGDzzuo1enmQKs9i9qw5oy5/5FSRgnjWLACsEGSE5UCvQAbIKG2+sUgjXAagDnXFlbrFq8+B4Gkarnp6R55fxTPV5BI35qxrLUR0P3sAhRJc41+ntcOHeVzaFLn1U803U3kQZHXfRxI24eAIMoSHsVnVN20g3TMUTSzKTdlrh+aoKLp6TNouoitVLc0KDkN2KbMNZBp4qoFe5ZC56GJNDUto8oTjBluDtcDlcZwMP43F/Bt6hnBGin86NR58bOW9az2cok92OxSUfK/NOk3IcQREk76P4TMh+f67POcZC1JPATbdbkw3viYQGuDYe35p8sGbwf0p5Y5sO/G2U87Q9Rf1nBXeImA39VvDKnmCsXs45mXFYrt0vPKVoFfA4U8kWV6wD1BH6f0dxL9Xq13jLtkhf/QPCMgWy0a5tMuv+iwkTy3OZWo80x6+C7cUWj6emSXXhzdRn53DKnKAJB/1UGeCuquDgBIqfYTOOxLAUvp0Dc/p9eLV9nSFhqSWZ0KMkF2TI7MYWpTfd5UhFFjOJEOgfRfzmswYIxywOU8Eea2CydeVTMOqnZALhVsAbbabQMRZ8hCqndxW1l1CshfQRluKrfto/JnJNr/oYj69U2iOOEWCry+h3pbnf5mXqFPLSpmM/WEBg8xv5Ww6MT4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(19092799006)(1800799024)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261026140227099003)(261009223327099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wC2tRbQ9gTjiyUoiN1DzDVTzZY6bTaTBJtkl7eOY5DBQ/he+Nj1WGsnuNxbU?=
 =?us-ascii?Q?5XKJptxR2GIAOWOcf90l1Jgn1t6Y7h/1aHk7n/k5d+g+o+iVjar2eUipWcV0?=
 =?us-ascii?Q?BEbtqxYbHQUAguZ4AiX5qJjEEf30Pz+Y3O3bbZKd7+C8VsKU+iNBkmj4kbJe?=
 =?us-ascii?Q?BgE124zff6gtGYnZ4u7s9D76Z1mxghUOxwR5/ArEBoZDws1mfpkOVTSM/s9U?=
 =?us-ascii?Q?rw5ylQ3TkIjHM8lfPP5tmrohIJQ/w27c9LOWlIxCdqDCUdBMlLEcm/AxQgOA?=
 =?us-ascii?Q?h/ohtiZ3spdWILXGRbry8CVTqAXhBdu8TN6UK3K6TkI1QVkBHMT0IVh0XkD2?=
 =?us-ascii?Q?ipYBOS+AeDH0afmwF+T+JOhwtKmqxZW+HbkcUHz5uQxz+AxHtZLxd186ktD9?=
 =?us-ascii?Q?UNK8+J0YYQPoYfX2DAFC5CsQQAHPuGi4/OmD8naapjAo5narXoeACEp8XqcA?=
 =?us-ascii?Q?H5RWpGrY1+nFqMzv/Q9riVB7QPx1nfbd/R0Q6kXKCqgA6rqfnEPDs7b8smLL?=
 =?us-ascii?Q?Woh/cIItdQcAJW1hC1D2G0uvoZFW9TE3SuaR0UIzJ3i0KCwK5pj3pNv5Arbw?=
 =?us-ascii?Q?NN5W7pFX1Nj4ukWk7GWfRB5lXSGmb8cVtqqPnsaiIgikVaHAwbspRIfC7c45?=
 =?us-ascii?Q?9HfhL4k2LztKGV+gJPr1kdvH+asvCjURTChsLRM77UUmgXrpk1CEttIiuvZ1?=
 =?us-ascii?Q?jSwUyvSxlSTNy53DjGJHv3PZDNeA/nYFpa/XqlcB/Z+uqJRbm2NgyAhPcmVb?=
 =?us-ascii?Q?4ZFl4IE2H9tHQMr82vU1TamEkpHMxWZmFd9nprrUcdcGPRV+/YVfiHfwr5wk?=
 =?us-ascii?Q?1O0lxp3O9StGxMUU6B5VCYyTUUBrwyQF5wQzzoGsoHhrdqgdAmYSu3/3tGiC?=
 =?us-ascii?Q?4sBwzATYDQZczb3hGbn3JcJFIs2N4/fIo9hW7aLbkdAd/5TqV2FaIR3M009B?=
 =?us-ascii?Q?6PaF6fBMuYK0LZ6xWwy/V8HgihIcjxlbj6JJHTcGcC0iV/mGvmbp7wcMT83H?=
 =?us-ascii?Q?l73nbt9V0D14KVFYZK8Pp8Hlfm3qgVxkMNWmrYP4qeHkoSW5ljVko9u3yZuL?=
 =?us-ascii?Q?4S7xl5EcbqTTlY4D14EvXqr3zW5xaVeqFsNuYjkNQaXD+oaPMqbE9AvXzfNR?=
 =?us-ascii?Q?2VdfGQxUlMohIvgKq2aavfDv48k3nrhfqW/RyNqiKr/j90U0RsYfid5JC8bG?=
 =?us-ascii?Q?mW7pxV+zvzHhupYZhkm7ISpv9WZMeG1wW02/CooicqBRWRx/RB6s6+8MgX3x?=
 =?us-ascii?Q?tcv9Cxn5fNamfhCJXw2ddA1iJa4Bty62J11kiWJPgsEbT6isdku2UQToD8Gc?=
 =?us-ascii?Q?4ZRI/cFvyN4lEAbRhTdCNEQiHnFWX5ddJp+8CK31+jE3afd8YuNMRXAG5n8n?=
 =?us-ascii?Q?LA1UVpQ7/djLyFDL30it1Pudnd7ioWjr48AtLLC8ureASUqpj1mJ9er1RZ3A?=
 =?us-ascii?Q?AsQVLzs8v6QY+hzlov6kN8RphBz02Z6F/mydFDLGbCdoYd3JXGog0idOize1?=
 =?us-ascii?Q?Dp0VuRrA3J7IGBbSe0LHLcE+joF+UlfIXCVgmPw6lm3plZ5n7W0cpcVnLAR7?=
 =?us-ascii?Q?ECiCOL49KAe+dZ4SF7JyMqG9JHUcvAASy6d7JR8fUTn50SEtY3tvQC/YjoHN?=
 =?us-ascii?Q?0I3yV7J/Ow7aOgGtOarrDuc4IbIVku8cZ6bx2CQbta6u11n3qFjaVH1z63u2?=
 =?us-ascii?Q?qzVUDfu1cePzXRkFHHddDWwR97oW+fic4CQE4ORzRChBh1f2YBTOHAlUXi9p?=
 =?us-ascii?Q?y6DlSGX+zBmF1t0Cwf+qJMoO+8T/KXl9U3xN5R5Pugh8e15YoRtt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee73fa7e-4eb6-4c22-e510-08df52455d20
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:29:57.9520
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9o/gnSn0sH0a/rafOstDvCy/J8/JhqXW5/jztY7EuzITsqi0p5WvTYbhLNX+ks6B7+217DyPRn6DDGFAphOMOQW4syo3+6ojVXD3Lcz9hCseM6Geog9+LhdrK1+j8AKk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8698

On Fri, Dec 04, 2026 at 02:04:48PM +0530, Manikandan Muralidharan wrote:
> The SAMA7D65 I3C controller currently reuses the AMD OD/PP timing quirk,
> which the register values tuned for the AMD core clock.Introduce
> hci_quirks_mchp.c with mchp_cfg_od_pp_timing(), which derives
> the push-pull, open-drain, SDR1..SDR4 extended low count and bus free
> timings from the gclk rate and the bus I3C/I2C SCL rates, and gate it
> with a new HCI_QUIRK_MCHP_OD_PP_TIMING quirk.
>
> The timings are programmed from bus_init(), once the SCL rates are
> known, and from i3c_hci_reset_and_init() so that they are restored
> whenever the controller is reset.
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---
>  drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
>  drivers/i3c/master/mipi-i3c-hci/core.c        |  21 ++-
>  drivers/i3c/master/mipi-i3c-hci/hci.h         |   4 +
>  .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 124 ++++++++++++++++++
>  4 files changed, 147 insertions(+), 4 deletions(-)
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
> index 23853ca134fb..bc71871be2f0 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
> @@ -183,6 +183,13 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
>  	if (hci->quirks & HCI_QUIRK_RESP_BUF_THLD)
>  		amd_set_resp_buf_thld(hci);
>
> +	/* Configure OD and PP timings once the bus SCL rates are known */
> +	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) {
> +		ret = mchp_cfg_od_pp_timing(hci);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	scoped_guard(spinlock_irqsave, &hci->lock)
>  		hci->irq_inactive = false;
>
> @@ -961,6 +968,10 @@ static int i3c_hci_reset_and_init(struct i3c_hci *hci)
>  	if (hci->quirks & HCI_QUIRK_OD_PP_TIMING)
>  		amd_set_od_pp_timing(hci);
>
> +	/* Configure OD and PP timings from the gclk rate for Microchip platforms */
> +	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING)
> +		return mchp_cfg_od_pp_timing(hci);
> +
>  	return 0;
>  }
>
> @@ -1186,7 +1197,6 @@ static int i3c_hci_init(struct i3c_hci *hci)
>  static int i3c_hci_probe(struct platform_device *pdev)
>  {
>  	const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
> -	struct clk_bulk_data *clks;
>  	struct i3c_hci *hci;
>  	int irq, ret;
>
> @@ -1222,10 +1232,15 @@ static int i3c_hci_probe(struct platform_device *pdev)
>  	if (!hci->quirks && platform_get_device_id(pdev))
>  		hci->quirks = platform_get_device_id(pdev)->driver_data;
>
> -	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
> +	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &hci->clks);
>  	if (ret < 0)
>  		return dev_err_probe(&pdev->dev, ret,
>  				     "Failed to get clocks\n");
> +	hci->num_clks = ret;
> +
> +	/* Microchip SCL timings are derived from the second (gclk) clock */
> +	if ((hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) && hci->num_clks < 2)
> +		return dev_err_probe(&pdev->dev, -EINVAL, "Missing gclk\n");
>
>  	ret = i3c_hci_init(hci);
>  	if (ret)
> @@ -1268,7 +1283,7 @@ static void i3c_hci_remove(struct platform_device *pdev)
>  static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>  	{ .compatible = "mipi-i3c-hci", },
>  	{ .compatible = "microchip,sama7d65-i3c-hci",
> -	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
> +	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
>  				  HCI_QUIRK_RESP_BUF_THLD) },
>  	{},
>  };
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
> index 6a5b1f9875e1..0137c91e84cf 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
> @@ -53,6 +53,8 @@ struct i3c_hci {
>  	void __iomem *EXTCAPS_regs;
>  	void __iomem *AUTOCMD_regs;
>  	void __iomem *DEBUG_regs;
> +	struct clk_bulk_data *clks;
> +	int num_clks;
>  	const struct hci_io_ops *io;
>  	void *io_data;
>  	const struct hci_cmd_ops *cmd;
> @@ -178,6 +180,7 @@ struct i3c_hci_dev_data {
>  #define HCI_QUIRK_RPM_PARENT_MANAGED	BIT(7)  /* Runtime PM managed by parent device */
>  #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
>  #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
> +#define HCI_QUIRK_MCHP_OD_PP_TIMING	BIT(10) /* Set OD and PP timings from gclk for Microchip */
>
>  /* Vendor-specific SCL timing registers shared by the quirk files */
>  #define HCI_SCL_I3C_OD_TIMING		0x214
> @@ -191,6 +194,7 @@ void mipi_i3c_hci_pio_reset_all_queues(struct i3c_hci *hci);
>  void mipi_i3c_hci_dct_index_reset(struct i3c_hci *hci);
>  void amd_set_od_pp_timing(struct i3c_hci *hci);
>  void amd_set_resp_buf_thld(struct i3c_hci *hci);
> +int mchp_cfg_od_pp_timing(struct i3c_hci *hci);
>  void i3c_hci_sync_irq_inactive(struct i3c_hci *hci);
>  int i3c_hci_process_xfer(struct i3c_hci *hci, struct hci_xfer *xfer, int n);
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
> new file mode 100644
> index 000000000000..dff319d6287f
> --- /dev/null
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
> @@ -0,0 +1,124 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * I3C HCI Microchip Quirks
> + *
> + * Copyright (C) 2026 Microchip Technology Inc. and its subsidiaries
> + *
> + * Author: Manikandan Muralidharan <manikandan.m@microchip.com>
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk.h>
> +#include <linux/i3c/master.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
> +#include <linux/time64.h>
> +#include "hci.h"
> +
> +/* Clock order fixed by the binding: pclk, gclk */
> +#define MCHP_GCLK_IDX			1
> +
> +#define SCL_I3C_TIMING_HCNT		W0_MASK(23, 16)
> +#define SCL_I3C_TIMING_LCNT		W0_MASK(7, 0)
> +
> +/*
> + * Microchip I3CC extended low-count timing (not part of the HCI standard).
> + * Each SDRx mode reuses the push-pull SCL-high count and stretches only the
> + * SCL-low period through its own field.
> + */
> +#define MCHP_SCL_EXT_LCNT_TIMING	0x228
> +#define MCHP_EXT_LCNT_SDR1		W0_MASK(7, 0)
> +#define MCHP_EXT_LCNT_SDR2		W0_MASK(15, 8)
> +#define MCHP_EXT_LCNT_SDR3		W0_MASK(23, 16)
> +#define MCHP_EXT_LCNT_SDR4		W0_MASK(31, 24)

can you keep bit order consistent. previous define desc order.

> +
> +#define MCHP_BUS_FREE_TIMING		0x234
> +#define MCHP_BUS_I3C_MST_FREE		W0_MASK(15, 0)
> +
> +/* SDR1..SDR4 target SCL rates (Hz) */
> +#define MCHP_I3C_SDR1_SCL_RATE		8000000
> +#define MCHP_I3C_SDR2_SCL_RATE		6000000
> +#define MCHP_I3C_SDR3_SCL_RATE		4000000
> +#define MCHP_I3C_SDR4_SCL_RATE		2000000
> +
> +#define MCHP_SCL_CNT_MIN		1
> +#define MCHP_SCL_CNT_MAX		0xff	/* each count field is 8 bits */
> +
> +/*
> + * Cycles for one half of an SCL period.
> + *
> + * @core_rate: I3C peripheral (generic) clock rate
> + * @scl_rate:  target rate for the phase/mode being programmed
> + * @base:      cycles already used by the opposite half of the period
> + *
> + * Returns round_up(core_rate / scl_rate) - base, clamped to a non-zero
> + * 8-bit count. Shared by the PP low, OD high, and SDR1..4 extended low counts.
> + */
> +static u8 mchp_scl_cnt(unsigned long core_rate, unsigned long scl_rate, u8 base)
> +{
> +	u32 period = DIV_ROUND_UP(core_rate, scl_rate);
> +
> +	if (period <= base)
> +		return MCHP_SCL_CNT_MIN;
> +
> +	return min_t(u32, period - base, MCHP_SCL_CNT_MAX);

now needn't min_t(), min() should work

Frank
> +}
> +
> +int mchp_cfg_od_pp_timing(struct i3c_hci *hci)
> +{
> +	struct i3c_bus *bus = &hci->master.bus;
> +	unsigned long core_rate, i2c_rate;
> +	u32 ext_lcnt;
> +	u8 hcnt, lcnt;
> +
> +	/* SCL rates are only known once the bus mode has been set */
> +	if (!bus->scl_rate.i3c)
> +		return 0;
> +
> +	core_rate = clk_get_rate(hci->clks[MCHP_GCLK_IDX].clk);
> +	if (!core_rate)
> +		return -EINVAL;
> +
> +	/* A pure I3C bus leaves the I2C rate unset, run open-drain at FM+ */
> +	i2c_rate = bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE;
> +
> +	/*
> +	 * Push-pull timing. SCL-high is time-bounded (kept below the 50 ns I2C
> +	 * spike-filter threshold so legacy I2C targets ignore the fast I3C
> +	 * clock); the low half then fills the rest of the I3C SCL period.
> +	 */
> +	hcnt = clamp_t(u32, DIV_ROUND_UP_ULL((u64)I3C_BUS_THIGH_MIXED_MAX_NS * core_rate,
> +					     NSEC_PER_SEC) - 1,
> +		       MCHP_SCL_CNT_MIN, MCHP_SCL_CNT_MAX);
> +	lcnt = mchp_scl_cnt(core_rate, bus->scl_rate.i3c, hcnt);
> +	reg_write(HCI_SCL_I3C_PP_TIMING,
> +		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
> +		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
> +
> +	/*
> +	 * SDR1..SDR4 extended low counts. The SCL-high count is reused
> +	 * unchanged; EXT_LCNT_x is the total SDRx low count, so that
> +	 * period = PP_HCNT + EXT_LCNT_x.
> +	 */
> +	ext_lcnt = FIELD_PREP(MCHP_EXT_LCNT_SDR1,
> +			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR1_SCL_RATE, hcnt)) |
> +		   FIELD_PREP(MCHP_EXT_LCNT_SDR2,
> +			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR2_SCL_RATE, hcnt)) |
> +		   FIELD_PREP(MCHP_EXT_LCNT_SDR3,
> +			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR3_SCL_RATE, hcnt)) |
> +		   FIELD_PREP(MCHP_EXT_LCNT_SDR4,
> +			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR4_SCL_RATE, hcnt));
> +	reg_write(MCHP_SCL_EXT_LCNT_TIMING, ext_lcnt);
> +
> +	/* Open-drain timing, ~50% duty derived from the I2C SCL rate */
> +	lcnt = mchp_scl_cnt(core_rate, 2 * i2c_rate, 0);
> +	hcnt = mchp_scl_cnt(core_rate, i2c_rate, lcnt);
> +	reg_write(HCI_SCL_I3C_OD_TIMING,
> +		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
> +		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
> +
> +	/* Bus-free time matches the open-drain low period */
> +	reg_write(MCHP_BUS_FREE_TIMING, FIELD_PREP(MCHP_BUS_I3C_MST_FREE, lcnt));
> +
> +	return 0;
> +}
> --
> 2.43.0
>
