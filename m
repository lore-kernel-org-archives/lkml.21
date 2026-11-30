Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052731;
	b=Aima6HCrB7c26sOjtA5gPJmq72JEtHFf/MeoKrTlRokjfgibnj074MhiJYjcknB2oGas
	 r/gOcFYoa6nfGZ4w+e7hx2SM/tjlAyiMsOu8WSeIRLE217imEW4Qjpt4t6Gf+TUwsu0FP
	 K1FjOaX0tuoLlB+EtbyxgpCajpd6cSSSINnLizjGTVEpGqSHT41ZYq3adJYY2tBmtU5FK
	 OQh7iO0UOMH2AaYZEXaOyCpDIqVC4pqUxUmrCyfI7EE8l+Y9ZoFE26mx4ybXZqpEo+SUD
	 WvCPccG3sMPUByDQ98rk8CRVw9yDyz1hVakwFhAL+EqA53YVfugpXGxacu1c9QOiC/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052731;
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
	bh=QyELzNH9lleGrBvRvLy8f6bJFIVwCePCNlR8SbcCi5o=;
	b=GY0E/YQJ45zAel06WQZomMSXPStWscHs3j+Dmrq7uQeoui7YB+59ZEKt8iDpOcZNuDvV
	 U8twOFZdMOM51jJXITwLFGpCHpfKWkvdmjqu6UFKOezNn1OsHIPjufGSy3aVySbIsgUOQ
	 OtBqbZmAiIpJWKeP8FY266mwXuXPcL855/wJXnanjfS/ZiVRB4a4z5CYVGjT1jNUPdH4H
	 j4J9Ss9P3+9LzIblSS2YR7IITr04QHiigP1pRmISGF2WUdwRpgBeLSbWWOJyhJhR12Yo6
	 Ps0n5LYTf66DbALDsAls5QbBN+t6DynYhlpb1Y8RnvNrjNjeUhDAUtSyIQ+1olF81nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BITokXKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.5
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013005.outbound.protection.outlook.com [40.107.159.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AF7606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BITokXKK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sUgt0lfWBpmq6g7mUq0kEKZ2tIJMjU5CEm1AV3jl9OzanTmThjomkmyI1mJrDDApRmaJzQdxJFU7/ij+LK7HUEabO77CULmG886fHhujtBGMz0wG9UML2xLbU+QqUpMrqJpYjEtTuqiYNcMaPiaRtlt5RJg5Kjm5GYJB13QfDwJCoP1GxpYa6pWiiJqLLjWl9j5fJstoXFO2lydWb/0XxG5xcbqXMLG77roh17MNgKGmjsRiJs4Mj1h9CKnVn4VNeENoXeQA/1p9kyGTeFXI7xhORTf6Q92rKj0h7/hyZTVVE0K7Lt9CelxamzKnWWMVZiyv6IrjN7aUm88bFztE6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QyELzNH9lleGrBvRvLy8f6bJFIVwCePCNlR8SbcCi5o=;
 b=nF/bVqsgMw99yFHHuvN36ynHefx4LJGKX4lfzDpBVd0uB/Sa/lwOJqYkL4HxYDuxwxAwM9cQMy0Grp1yRtsjzbPYhUGGAFFVwYajZNA277TGB83XGWsmfG9CgfuxyRLIoZqGfxelTkvOzLfeSTP5UqCiAgz7TO7V9snseewT8cCWgK80AxJVchXdrUjbnbxZQhTTQBCyrTh2VV9m3tP64fKYf4VRswrgeYs8a8UPcE/cm2Jjl+iMsc0Oitm+UqdGj9dhCcDRxqrVH8nJubPoLPKdNOV5LqB55xyeX0VmPuVXuoBAfyFdT1a7IsYRNKRglBL0VEHvR5g49sJrtuI/8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QyELzNH9lleGrBvRvLy8f6bJFIVwCePCNlR8SbcCi5o=;
 b=BITokXKK1zciSmrJ3hIC7YPLwoV0rpFWOnVCwmKrvWc5TA5wcOEv0da1H/djOpIxcqF2+Psdj6j47G+x1z6wDeSbChK7GP9GIVtdsOAdSZQUfnSm0IcXi8scQbY/XH9SoavfqkP2bIA1R9FcTuvHxwx9H0FaZFfkB10vMedGtI1dtRCQFBBLdCxBmSyU0j54c0oiS+tf65/Xo2qtxYPWCMAMdgl0Ywx5Au0TH560GrzSZSIMHfNOfWZiwgpDetQJm0EN9M6WFGd7UsDYK+Hp7g0B/uyMZNI4svX8D5/odJNWq2DCmSuXPWEIaCxpovjhjY8JrZRjq1T0PuLphatX8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 (2603:10a6:20b:75e::21) by DB9PR04MB9353.eurprd04.prod.outlook.com
 (2603:10a6:10:36d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:32:06 +0000
Received: from AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06]) by AMBPR04MB12445.eurprd04.prod.outlook.com
 ([fe80::ba23:1fa4:ce58:ff06%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:32:06 +0000
Date: Mon, 30 Nov 2026 09:32:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de,
	festevam@gmail.com, linux-phy@lists.infradead.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Message-ID: <aw2W8MfDKOQOVO--@SMW015318>
References: <20261130131057.80313-1-hppiscas@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130131057.80313-1-hppiscas@163.com>
X-ClientProxiedBy: CPCP307CA0007.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::7)
 To AMBPR04MB12445.eurprd04.prod.outlook.com (2603:10a6:20b:75e::21)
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
X-MS-TrafficTypeDiagnostic: AMBPR04MB12445:EE_|DB9PR04MB9353:EE_
X-MS-Office365-Filtering-Correlation-Id: 6909e87f-1339-4770-ea4c-08df4ef7174a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	+4s2Z93Ho7jQRPx0yOFZKuwpbL7C7PewofzNR65EAj2j0lMCV4MCRp1rtga0flUJj3wvNL4NUqgZSqVrUB3Snjah96oxZsmKvgbUJIwGTK/+oNNNW7/wnICyXj0NHrrBDBF6XquNmnyRrdrzz4yUczICUg3a1si/NcJsI9loZgOgR8hepZRmAV9zf8eKMRyjRFSyqZ+oFo4cwOywv1swiR36iFJnVTXKtcxG6VbETRGYOoC6aTvHZpv0kZlXAj4eOxfVQokBtTVsPmyGfxMe/K4o+4UROLGuU+4dBPbV5+a/byphmAqTiFwLtNTj3W7ZA1MlLVWX11QUadDyK/82Vu1tNly5tUk67xu63f0i+lbRzZYcS7IIlgKBx2qMchOHjDfLADyS/pXLdfiSW9QDMELrJmaJQ64+VAvA/xU9u6epY4Q88xpbESwwmMxistQhU9eOuF6/k2skMAqhNuRLFt5jxfdazWO0ZN44NQ6y7X00FEo7MbYNsiwsdix8mowTlY4+sYbZwJyx2FaroYJkd/DR++gEFKP+tHI0K01Pz56bg3mb5s4Qm4dXtHbm3+HADc+9Pj8zNv31YvGhKRhsofsmZsHJpogwMnVl7DqNFzpMMxH5Br5ye/FS0THK3DDmGIk1uE0Oip2cWQUutOdPXLdMFuhAc0xyu828vN3OSco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR04MB12445.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N7P+V1kzzS6vQdYGuTe+vq/F2YkjOHZAxW6afKLSPj7yR0SUMNbX3BpwklC7?=
 =?us-ascii?Q?ME6G6RxE0GU+6x1Z7FoohI3f6d+1pUUuC8/6YLLJ5elC7l+HR0/duZ0QF9Gp?=
 =?us-ascii?Q?4wUu/Gw9yriDaccbJWH6hE6F0TfsDryHbccCPoCd+kjAB/aVCm0ZtwIv3Bxl?=
 =?us-ascii?Q?reXqMXc1v24rJdFTR2Mlvam0eVBVdpICcopmDx/FWGrQtEB3ApbXTLSKUYTg?=
 =?us-ascii?Q?ttlPPivfhbQAhw6l4HQNuwbOa2VbpRsb1aXo/ydpN6QK9ZIG5TYafgN1W/3i?=
 =?us-ascii?Q?F1o7fyrgd6uKk/8kDbKNty/T1M12WYbtRzfogq7tap7ULuyFIVJDSyM8IPV9?=
 =?us-ascii?Q?YWp71+9KCIo7sZMABl4GmBNiteoHBwpxwPm9ti7cdhlqtToGl7Ve5O5UZUJM?=
 =?us-ascii?Q?OZdrvph52ba3fT5fsre9v5NxJfSXBMeT6bNgqzFymRe8Pp9g0uwVv6wlfrjz?=
 =?us-ascii?Q?Si1YjV47JPJ/j1JkecdITCbL3My9AulKRJdVdMTZKGAI5v81M94xXDZjYk5d?=
 =?us-ascii?Q?iDKaXzrsgRs77mOVgXhVmDaWKTBVB0IH9LHC5KrFZM9WEQyupSA124u29m6g?=
 =?us-ascii?Q?QMQU9DyHgpnwElLaRN/zbusVO6fitdo1oVEKi+UA79JcoY85FOQ0gy6JuG3L?=
 =?us-ascii?Q?YUSXH+8hEGWWDtof+2IlEeK0tgzTiX/sTauAGrTQnH8yeLZFYwxEGfhiQukt?=
 =?us-ascii?Q?Iu4DwchZGaQS04uINLNtBpItXKMRVmht9eouoppkXgyZwyy9HGsI592f8LaJ?=
 =?us-ascii?Q?OPlXbtbLHQBrFpj2vNHuj2Yr3i1HwuOt1Rxr6QUPbUYit2Wj/4xt8OuIo8l3?=
 =?us-ascii?Q?kbUx13FH3rPGBUqYK6UJrUtX1z3C0YBrhahxX2VW1J83qD700QARCug9ZiZi?=
 =?us-ascii?Q?WQ6jEwbdJfDkx6J947ek/Fjlsz7Tjih6NC3VR/3FWxgplo38q7BezcvAFMT4?=
 =?us-ascii?Q?asjcMw0u/2+G3oSMZLM9TJIxOPcHF+zMthrTRwYOZknq7xtbU3offGBUDuCe?=
 =?us-ascii?Q?mUgvQMVmtuxgW5c4A7tycdYh86se3gNpOqGVnsZzJ0OuaZdVtu99hcIsZG3e?=
 =?us-ascii?Q?s/nQLsp7TtlPA9sKrpopXhn1RwuAbHxnYL/MUSJqTAZ2hAGdLU1tFBgbVUz9?=
 =?us-ascii?Q?MPjLbLE4/UZeXftkpUdLeydBOwGsfVGgg5PCVe0EnokYwwEAMSudomPVqBQ8?=
 =?us-ascii?Q?XLy2ZFS9ywUc1Eyrn4nZTLp44qu8nXerM0xDQvtUJyuiPcbWR3LRPpLLN4IT?=
 =?us-ascii?Q?KfeQV1qInvwXRxXbJ9pn8beCe7KTVpwhCAlczZvHY+lonx+9yH8cBEZZegvZ?=
 =?us-ascii?Q?5VCPed+5nFK7bs6792EKAARAOY4gqGHg+IPidpP/TgukIw5oimGqLEt6MoAG?=
 =?us-ascii?Q?2SptCxyKs771pFGz6xmzoGWhOMGQFMt9LFf6cWxw9MOi63fFb3rTCIJdpnHY?=
 =?us-ascii?Q?FroO4+K0jU4DmGGMDEiMv18b3iviFCxpoZ2MF3WCDsYIA2kue6xbJPyX8q3X?=
 =?us-ascii?Q?ALYitAvDadY005mQCNL5Nfi7EEt2dv8XJCV0R6XLHPFV5mmXXHLk9EKpR9+T?=
 =?us-ascii?Q?gcQv6kq1q3ywsyVR1h/QqaGqwO7IXYYc4duoEkmkoDNCoC1yz2fT2gT4uUaa?=
 =?us-ascii?Q?x0cuaLJW0SLY7l5FAcdtLZ4N2WUFhkWhVdGV/2YCoXW1TwYgKV9eegl2acNG?=
 =?us-ascii?Q?zyc3xZQC3NLp0mbtuaqzlCqX9HdRt6cfvGJhwf1EMZuAiyXV9Gy3LydgqYfD?=
 =?us-ascii?Q?fnwuIt2H7WIJiRXbzN37TbvHp0QUR1kwU0Iqd8mZu+U3KcE0t3fK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6909e87f-1339-4770-ea4c-08df4ef7174a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB12445.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:32:06.6809
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lbjyt/73pWwgcqVhGmY0VFGVLAA+8y3db2xkESDCOyXdcHcYuw5R9Ke1O+DIBakxcjh+8zw1VB3gb+FiKuJbtOLuj0wEdJyJ+WXTDSVSVubPmEiq8AZGNM0QwsCyBUGM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9353

On Mon, Nov 30, 2026 at 09:10:57PM +0800, Pengpeng Hou wrote:
> [You don't often get email from hppiscas@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> phy-fsl-imx8qm-hsio.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_FSL_IMX8QM_HSIO does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 82c56b6dd24f ("phy: freescale: imx8qm-hsio: Add i.MX8QM HSIO PHY driver support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/phy/freescale/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/freescale/Kconfig b/drivers/phy/freescale/Kconfig
> index 7557b62..11a5188 100644
> --- a/drivers/phy/freescale/Kconfig
> +++ b/drivers/phy/freescale/Kconfig
> @@ -41,6 +41,7 @@ config PHY_FSL_IMX8QM_HSIO
>         tristate "Freescale i.MX8QM HSIO PHY"
>         depends on OF && HAS_IOMEM
>         select GENERIC_PHY
> +       select REGMAP_MMIO
>         help
>           Enable this to add support for the HSIO PHY as found on
>           i.MX8QM family of SOCs.
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>
>
