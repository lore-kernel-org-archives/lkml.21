Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611695;
	b=Yd7qaeUiKuU17NpbDfrS+JeWnEXXOBcTSpIjGzJLzPhjWMOffmLFPR9cCYl75DZwlN3f
	 cwakuUGhJkQJBjgCut8YfV+GBomHB/8bIgPxF3X6DL4FopyETyoLJJnk/vVuL+wCZ476X
	 ly3sZLYAJ63EzoOf2UgNUuYwevCtxwCnkwLcaiy19mTWAayNUVJE/uePXQyc2vvCRDeub
	 oW4LpYQIb7MAhLCoQPJkrP1dib0HUREe6+nBzgIEEkxdInLLfcWHb0pd+vALrd8thaPMt
	 hBRnUu3nLAGHNntc9lCeee0+veiB1U7rT0WRnCDBc/BOPumGeV3xfvSXMxje6X2ryeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611695;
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
	bh=sFV89rxH//VKxnwmOYdpmms65cYJdLe1sk+JQB0BDSY=;
	b=XhUc/9bbFdDlYFVrlXxwwUPm7pkIV3+f+rkX6zSD5uhuKdqlT0BRyNX7ayqJHl8uHeM3
	 SUectDjsef56hYpyLjSwpEO9D2atlzQ3K1+qttxf38wijxZ74l1lWuGBH+H5JNMcNLYy9
	 gHkSBRjwl4so2nPPpEQlBBVI2IK9ruXhTe6LNKdpdAu75vd06NezEui+Iix5zi109iIhw
	 7b4wANP/2l8lgjAeY8GCg2R0JaIOeFITbh0IzbDtf5T4x++fCwp5wyM6CK066OusC70Cq
	 tQ3cqdgJ+YX9LMaSfSvtefD0SoAUJSj9ws+3KBmXjFeSKrX+e5MA6S1W5nuWc4ouc3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UjdOFGo1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.59
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011059.outbound.protection.outlook.com [40.107.130.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7DE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UjdOFGo1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NR4Fj4SnbJlbJVMcM8MjkyCTr3BuO4/KtbpR8PfDXPgoGrshICFsO3jIxKboRu7VsI/hhrtzkVR8Z8LkAqj9UOAA9Tt7x3DJHo6c/SSX0PN31xALbmMwyCggriT0OmnrWRoUIab5D5s9lucbt0A8UPD8n93iHC5L3UyaRV559pRwsgE/aRAy88i7Te7l5DpbN5BIVqTtdgvYyZ9yCJYuuAvoGM0PtEut0LMN2T+Bc+b/Hp9MCKjCLlI1Wz/YFNmlNsj/IE8DXnA431HZI7kPWWwnnzmb0GPP1ssEUSx6+cZxfS4tWeH5P/Nbk1ePqTQCzzpiuc4WqspZAYgAQGyUnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sFV89rxH//VKxnwmOYdpmms65cYJdLe1sk+JQB0BDSY=;
 b=Y4qRGC/yOQkm9DKuoOQ6sh7ylIUEYCv7eR/BhsHX7Q0wHN/4zR+qkQYCDRKgTARF3YV/iQxH45PqjUCZz0eiulFEQcPQrBQkcPjiv46OO+8iXwMSB9m+pQATsOr1vMdYRIq1ieB9KhppFE2Jj8vAeC90XrkHOrhBpqBrqTp3cA8N4fEaUjykT5LUJAppb9uz0h/9Updo4b0A2mTw19gdu/q7JpGz7o83P9KF3s9oiolPqhuTkyaOL6iyeJ8rq21QvY8+5JNF23PiYPIXL7aWt4pCuvLarrR798N2j266p3E7mIte9s2hkF0U2SvjVvn01BZvKpORbksNa4pSYYuJRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sFV89rxH//VKxnwmOYdpmms65cYJdLe1sk+JQB0BDSY=;
 b=UjdOFGo1KFI75y1QyBZUFk4ry8ospvx1DZfK0FeM1DS+1SYiM+nmwbUzIN2fu1/TjsGeeTiAVqzr7SCvwI3U2k8ujtZqRiVrDq5A7Qo5CuH1BypzXEgFYU5mNu1nur/FtKDHIXhcE4hlEN9o6DYuRaiaJm3JClGrIZcn9rFU9fooZOeSnjIvluP09vK+0VQCpFBu3qgFJZ6+cYJQxW2PL6fhjhuotfq7Fzg7n3XfpMPwtEjZHArK/8XV3O1D9s8AhwNlKfX7NvjSdYOPMwPMJvF0lWflVV2BNEBxdNlLE0CmblvHAnVbyiaO5D3E/Izt0spdVc+KmVmsAQ0lOkhb1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10567.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:34:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:34:51 +0000
Date: Fri, 18 Dec 2026 11:34:43 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 04/11] i3c: master: Separate firmware parsing from
 bus validation
Message-ID: <ayVgo80euAwWXgTA@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-5-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-5-lakshay.piplani@nxp.com>
X-ClientProxiedBy: PH8P222CA0023.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10567:EE_
X-MS-PublicTrafficType: Email
client-request-id: aaa84005-9980-4d85-99b3-bc2159393150
request-id: a5d836ee-9b10-45ca-7179-08df5d24d6d2
X-MS-Office365-Filtering-Correlation-Id: a5d836ee-9b10-45ca-7179-08df5d24d6d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|19092799006|366016|1800799024|5023799004|4143699003|56012099006|11063799006|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|18002099003|22082099003|261028144727099003|261102130727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SM+sWR/DN9cBz4VYyHXCWP0sXpU8rg62rDqVfmGkkAdyWmnz6PhJEruVC7Eq3PaNJBi2IGM6TIYnrVLwZxjtnVevnwTD3XEkVUo4uhVriZY+Q2VkkgHFnm8osAvoagFUaCgUTxCV5sr1rvUUsE+QRVWkPlhWB1ZwxjYhwtQEddXL9BSIB6Fm3zaAu1xw/ARasryEn+SeUoe2/vrtP0aqmZXQ7kXHKxjbx5Z1zQJRvNi8QTXqq0Qu6A1oWh4DN+MUbrur6nj5H6KxeLtPhTKahaoZPu35kXoy8lNHhzbsq4rjVEMlU2PlGZ/uBgTMIEO47awtY4yiToBXOehR4ioC6oo7QSGgnycw3e1rUmu2uTqzD87g0N1NSpACF1KX9i3YzgGUWzgFGARCv7FRRm1CwUGHegqx4m7SJkZZYdFJz174br9MgS7hg2zpVz29K4v5mFyf604KRnTx2UPRHisqGe6vigCPlquDCMSJaGsZDLIs9Jiv4DZg72mYG4V16Mosj1hBftZg474ER00f1E2d1E2aEgv05BoWuVVhA6RQWxWVZkV7DEeKCegZW8i7a+p1ILL1mqsgaxqbYCymqfi5+37RrhMqwbfYR8J4F8PMl6kSdX+ZPmz4IPIoeLaL/rwl2JPkmAmFPIfxLbekb+OEUE5fuVoP9Y+WqSpb5Kvb4Og=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(19092799006)(366016)(1800799024)(5023799004)(4143699003)(56012099006)(11063799006)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(18002099003)(22082099003)(261028144727099003)(261102130727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mKAfdi5yhN6NmR+8Ey9zz2Jy/5mq3Ope9gbP9R1+IEbg5TsvBYcqR+cSF2bv?=
 =?us-ascii?Q?8O+YCyVYlFqcpV7IXp0IKOMRzKyhNh5SBQ0+uljbZJXLeDFC478oou/W5JIe?=
 =?us-ascii?Q?3nMpn9uj2noByMMi/NGUrOxjr0HzG04faWczX68Dg0e7KhTGJcwaYaz01E2t?=
 =?us-ascii?Q?J3YglQwleXMiGQfMXuxwTwVfOJ2ISOmgz+VCTWFG4i2qnMVJWqVGUW5IfcYW?=
 =?us-ascii?Q?mVPnsSJlfTDixd7oiokOnCgCGOr9q6rK/opUh5gmr6gnQ50NyVnb7/OQN+B/?=
 =?us-ascii?Q?rkAKmfkWhDJe4+wFOk853eUM2PsHdOOOVMzkCNLOds98PTTUOxZhuyLGHyZ7?=
 =?us-ascii?Q?Jqm8pq+h6Ge365aZMbL/WunGESZ4Pg7KRFHdU6GQzxPSo3JVaM8B7rBeCx/D?=
 =?us-ascii?Q?I0bwA8kpoETkuojfWVMH9WIkoRTv04/l7CZmJbvCSrU8sHOu10Lf2N9a94Qv?=
 =?us-ascii?Q?d/3tpfBqVfPLei30AeAOJ7pF6izHCZUWqw3XTa+HiPwQyMTeOLmerEP06mSW?=
 =?us-ascii?Q?Vb8mISQNnMG1MCW6V840SjJWsybhsuT7YNx3WNH7gpZnswGqUUZ7zLIoWFWE?=
 =?us-ascii?Q?FbbKQx7tb6z/q4oGAVmVA6uwUu5L8m7I/mC+1u2VRA936SxK8uEpt9c8G2Ol?=
 =?us-ascii?Q?6SYIv6Wirz8yE6PsLLqudUWJCut+9DNnT58+24x7DS0XgF208pNrA1MDI0BH?=
 =?us-ascii?Q?GzwK4/ehkUxgEATygUypy/ip72rdfHIuAo5o0osG6y2dQi2mg4yBLVRs4XZE?=
 =?us-ascii?Q?BIvCUssYpWrF4NF/3uqC7WxwifO2VK+rdfC5zYJnNmnaOtsDVt0vd8PbQ7lp?=
 =?us-ascii?Q?Ng9SgBh4tz52q0di1WB4myAai8EFijyjaeHsuHSlXHgkPjlwWDqGD6sZqP4Y?=
 =?us-ascii?Q?zAcW3mM9uuYGTs80gzPLqvqXYQ1Iqk2qdOjBOBx5WRyprKv2kAYdW31tUvEa?=
 =?us-ascii?Q?Z9wj3aoG8nzHice5kl3HFNP7ppKh9ZZbQNKxO2M6V94dAw7PLqEHRXWSbSF/?=
 =?us-ascii?Q?TOsur6lCIlij3npDtfHPhccoAM4e6T28dpINUYvitYndQ5SnSRd36GwK0Br0?=
 =?us-ascii?Q?GneLVm+0mHw4U3R0N8BqASQ8KCgJTVZ7yFUDUjj6+5/ejkEuY9rKolI4t6It?=
 =?us-ascii?Q?ukwNh7N/h/JGiprX3JES9Ro+aS5pXKDoQlJTUrRjSlPwdV2cmYXgPkAidG0R?=
 =?us-ascii?Q?Wx6Xy7G7WzNb6uAY5Da77UQymT8vgvv5FNsAxQzTZng/CgMUmrQrvmZEqguE?=
 =?us-ascii?Q?5CWdZcHa5yc0rHkCwknqrxl4yj4MlMQwxHZsCnnQASnUJoOmgZ7+0rZGTTX8?=
 =?us-ascii?Q?5eakF7e0jkwoUvYk6Egf7j5HqT/EZ3PAr7Xd8ed0iOVH1KSM4W+45WNEm+sC?=
 =?us-ascii?Q?Plmt1PEQPPyxC6Qxum58nAj/Cz62nPPebBpjzBP9icFbE1lqjFkJuH1FxgTq?=
 =?us-ascii?Q?m0RcFROJPLWJ1DbgSGeH5PtWpiiAirkbmoX46Lyh86su8j61vXmTkRwC99wh?=
 =?us-ascii?Q?evRnNMl7ayP6Iwa4ZPAYxrRUiCNiJJHOXZiDFgJuyWC9xe512AfLdtD5m/Gl?=
 =?us-ascii?Q?8Do7VURZe/+KFSsNESKbuSx1qv6LUnVmS2YWpT7cggwLwmCbl66QWvS+KLD2?=
 =?us-ascii?Q?0vykRLsrFWFL5NeguuV15IaNeAYr/ztjKGtznfzPO1PnG+OEDTpzBXaEQh1s?=
 =?us-ascii?Q?5L3DzKWMdfgRNTeWxH73aa8H04D1wvcN8gC1VHMe5eoyKgXdOzBeMobHeqSJ?=
 =?us-ascii?Q?Of66KDYyD4umRqB2TbYHdd6cD6yr954R/W6S40a1eHnIv1gJ+kOq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5d836ee-9b10-45ca-7179-08df5d24d6d2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:34:51.5488
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QiWiy0FERPLgQCqARXUZhlkXJJSaa/C1G2WPNL0HrAySrU48xEplLsxTKXCfwgVbKBLFm3vBsDMe1JVDdfcbu4avKOQapDTM4ME2abcIZglKkhnz+GJfwFTHrlzlZSKd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10567

On Fri, Dec 18, 2026 at 12:19:57PM +0530, Lakshay Piplani wrote:
> i3c_master_add_i3c_boardinfo() both reads a firmware node and checks the
> result against the bus it is building. The reading half is useful on its
> own: a driver may need to know which addresses a firmware node asks for
> on a bus it does not own, before any slot for them exists. An I3C hub is
> the first such consumer.
>
> Split the firmware reading into i3c_master_parse_i3c_boardinfo(), which
> touches no bus state, and leave the address checks in the caller. The
> caller also keeps updating master->addr_method, which describes how that
> controller discovers its own devices.
>
> Report the "assigned-address" property through a separate parameter
> instead of inferring it from boardinfo->init_dyn_addr. The two differ:
> SETAASA overwrites init_dyn_addr with the static address, and a device
> that requests nothing gets 0, which is indistinguishable from an explicit
> 0. U32_MAX means the property is absent, so a caller can tell a requested
> address from no request.
>
> Also extract i3c_bus_addr_is_reserved(), which answers for an address
> rather than for a slot, so it can be used before a bus exists.
> i3c_bus_init_addrslots() now walks the address space and asks it instead
> of open-coding the same rule.
>
> Preserve the existing address validation rules, including checking the
> static address slot only when a static address is specified. Address 0
> continues to represent the absence of a static address.
>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/internals.h |   6 ++
>  drivers/i3c/master.c    | 175 ++++++++++++++++++++++++++++------------
>  2 files changed, 128 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/i3c/internals.h b/drivers/i3c/internals.h
> index 24f67fef65bd..fc62109af882 100644
> --- a/drivers/i3c/internals.h
> +++ b/drivers/i3c/internals.h
> @@ -20,6 +20,12 @@ void i3c_bus_normaluse_unlock(struct i3c_bus *bus);
>
>  u32 i3c_dev_supported_xfer_modes_locked(struct i3c_dev_desc *dev);
>
> +bool i3c_bus_addr_is_reserved(u16 addr);
> +
> +int i3c_master_parse_i3c_boardinfo(struct fwnode_handle *fwnode, u32 *reg,
> +				   struct i3c_dev_boardinfo *boardinfo,
> +				   u32 *assigned_addr);
> +
>  int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev);
>  int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev,
>  			    struct i3c_xfer *xfers,
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index ec2fb8c1925e..6cd6e73645d4 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -502,23 +502,46 @@ static int i3c_bus_get_free_addr(struct i3c_bus *bus, u8 start_addr)
>  	return -ENOMEM;
>  }
>
> -static void i3c_bus_init_addrslots(struct i3c_bus *bus)
> +/**
> + * i3c_bus_addr_is_reserved() - Tell whether an address is reserved by I3C
> + * @addr: Address to test, which must be within %I3C_MAX_ADDR.
> + *
> + * A property of the address itself, not of any bus, so it also answers for an
> + * address firmware describes before any slot exists.
> + *
> + * Return: true if no device may use @addr.
> + */
> +bool i3c_bus_addr_is_reserved(u16 addr)
>  {
>  	int i;
>
>  	/* Addresses 0 to 7 are reserved. */
> -	for (i = 0; i < 8; i++)
> -		i3c_bus_set_addr_slot_status(bus, i, I3C_ADDR_SLOT_RSVD);
> +	if (addr < 8)
> +		return true;
>
>  	/*
> -	 * Reserve broadcast address and all addresses that might collide
> -	 * with the broadcast address when facing a single bit error.
> +	 * The broadcast address, and all addresses that might collide with
> +	 * the broadcast address when facing a single bit error.
>  	 */
> -	i3c_bus_set_addr_slot_status(bus, I3C_BROADCAST_ADDR,
> -				     I3C_ADDR_SLOT_RSVD);
> +	if (addr == I3C_BROADCAST_ADDR)
> +		return true;
> +
>  	for (i = 0; i < 7; i++)
> -		i3c_bus_set_addr_slot_status(bus, I3C_BROADCAST_ADDR ^ BIT(i),
> -					     I3C_ADDR_SLOT_RSVD);
> +		if (addr == (I3C_BROADCAST_ADDR ^ BIT(i)))
> +			return true;
> +
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(i3c_bus_addr_is_reserved);
> +
> +static void i3c_bus_init_addrslots(struct i3c_bus *bus)
> +{
> +	unsigned int addr;
> +
> +	for (addr = 0; addr <= I3C_MAX_ADDR; addr++)
> +		if (i3c_bus_addr_is_reserved(addr))
> +			i3c_bus_set_addr_slot_status(bus, addr,
> +						     I3C_ADDR_SLOT_RSVD);
>  }
>
>  static void i3c_bus_cleanup(struct i3c_bus *i3cbus)
> @@ -3207,6 +3230,82 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
>  	return 0;
>  }
>
> +/**
> + * i3c_master_parse_i3c_boardinfo() - Validate a firmware node description
> + * @fwnode: Firmware node describing an I3C device.
> + * @reg: The three "reg" cells of @fwnode.
> + * @boardinfo: Returns the addresses, PID and assignment method of the device.
> + * @assigned_addr: Returns the "assigned-address" property as firmware wrote
> + *		   it, left untouched when the property is absent. The caller
> + *		   must initialize it to %U32_MAX. This differs from
> + *		   @boardinfo->init_dyn_addr, the address the device ends up
> + *		   asking for: SETAASA replaces that with the static address,
> + *		   and a device that asks for nothing gets 0.
> + *
> + * Fill @boardinfo in from what firmware says, without consulting or modifying
> + * any bus state. This makes it usable both to create boardinfo and to find out
> + * which addresses a firmware node needs, which an I3C hub has to know about a
> + * device on a bus it does not own.
> + *
> + * Context: Any. No shared state is read or written.
> + *
> + * Return: 0 if @boardinfo was filled in, or -EINVAL if firmware does not
> + *	   describe a usable I3C device.
> + */
> +int i3c_master_parse_i3c_boardinfo(struct fwnode_handle *fwnode, u32 *reg,
> +				   struct i3c_dev_boardinfo *boardinfo,
> +				   u32 *assigned_addr)
> +{
> +	u32 init_dyn_addr = 0, static_addr_method = 0;
> +
> +	if (reg[0] > I3C_MAX_ADDR)
> +		return -EINVAL;
> +
> +	boardinfo->static_addr = reg[0];
> +
> +	if (!fwnode_property_read_u32(fwnode, "mipi-i3c-static-method", &static_addr_method))
> +		boardinfo->static_addr_method = static_addr_method &
> +					(I3C_ADDR_METHOD_SETDASA | I3C_ADDR_METHOD_SETAASA);
> +
> +	if (!fwnode_property_read_u32(fwnode, "assigned-address", &init_dyn_addr)) {
> +		/*
> +		 * When a device advertises both SETDASA and SETAASA, an explicit
> +		 * dynamic address selects SETDASA (MIPI DISCO prefers it); drop
> +		 * SETAASA so it is not used for this device.
> +		 */
> +		if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETDASA)
> +			boardinfo->static_addr_method &= ~I3C_ADDR_METHOD_SETAASA;
> +
> +		if (init_dyn_addr > I3C_MAX_ADDR)
> +			return -EINVAL;
> +
> +		*assigned_addr = init_dyn_addr;
> +	}
> +
> +	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
> +		/* For SETAASA, static address is taken as the dynamic address. */
> +		init_dyn_addr = boardinfo->static_addr;
> +	}
> +
> +	boardinfo->pid = ((u64)reg[1] << 32) | reg[2];
> +
> +	/* For SETAASA devices, validate the static address instead of PID */
> +	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
> +		if (!boardinfo->static_addr)
> +			return -EINVAL;
> +	} else {
> +		if (!I3C_PID_MANUF_ID(boardinfo->pid) ||
> +		    (boardinfo->pid & GENMASK_ULL(63, 48)) ||
> +		    I3C_PID_RND_LOWER_32BITS(boardinfo->pid))
> +			return -EINVAL;
> +	}
> +
> +	boardinfo->init_dyn_addr = init_dyn_addr;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(i3c_master_parse_i3c_boardinfo);
> +
>  static void i3c_master_put_boardinfo_fwnode(void *data)
>  {
>  	struct i3c_dev_boardinfo *boardinfo = data;
> @@ -3259,70 +3358,40 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	struct i3c_dev_boardinfo *boardinfo;
>  	struct device *dev = &master->dev;
>  	enum i3c_addr_slot_status addrstatus;
> -	u32 init_dyn_addr = 0, static_addr_method = 0;
> +	u32 assigned_addr = U32_MAX;
>  	int ret;
>
>  	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
>  	if (!boardinfo)
>  		return -ENOMEM;
>
> -	if (reg[0]) {
> -		if (reg[0] > I3C_MAX_ADDR)
> -			return -EINVAL;
> +	ret = i3c_master_parse_i3c_boardinfo(fwnode, reg, boardinfo,
> +					     &assigned_addr);
> +	if (ret)
> +		return ret;
>
> +	/*
> +	 * The bus is still being brought up, so every address firmware
> +	 * describes has to be free. "assigned-address" is checked as firmware
> +	 * wrote it, so address 0 is not read as "no address requested".
> +	 */
> +	if (boardinfo->static_addr) {
>  		addrstatus = i3c_bus_get_addr_slot_status(&master->bus,
> -							  reg[0]);
> +							  boardinfo->static_addr);
>  		if (addrstatus != I3C_ADDR_SLOT_FREE)
>  			return -EINVAL;
>  	}
>
> -	boardinfo->static_addr = reg[0];
> -
> -	if (!fwnode_property_read_u32(fwnode, "mipi-i3c-static-method", &static_addr_method))
> -		boardinfo->static_addr_method = static_addr_method &
> -					(I3C_ADDR_METHOD_SETDASA | I3C_ADDR_METHOD_SETAASA);
> -
> -	if (!fwnode_property_read_u32(fwnode, "assigned-address", &init_dyn_addr)) {
> -		/*
> -		 * When a device advertises both SETDASA and SETAASA, an explicit
> -		 * dynamic address selects SETDASA (MIPI DISCO prefers it); drop
> -		 * SETAASA so it is not used for this device.
> -		 */
> -		if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETDASA)
> -			boardinfo->static_addr_method &= ~I3C_ADDR_METHOD_SETAASA;
> -
> -		if (init_dyn_addr > I3C_MAX_ADDR)
> -			return -EINVAL;
> -
> +	if (assigned_addr != U32_MAX) {
>  		addrstatus = i3c_bus_get_addr_slot_status(&master->bus,
> -							  init_dyn_addr);
> +							  assigned_addr);
>  		if (addrstatus != I3C_ADDR_SLOT_FREE)
>  			return -EINVAL;
>  	}
>
> -	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
> -		/* For SETAASA, static address is taken as the dynamic address. */
> -		init_dyn_addr = boardinfo->static_addr;
> -	}
> -
>  	/* Update the address methods required for device discovery */
>  	master->addr_method |= boardinfo->static_addr_method;
>
> -	boardinfo->pid = ((u64)reg[1] << 32) | reg[2];
> -
> -	/* For SETAASA devices, validate the static address instead of PID */
> -	if (boardinfo->static_addr_method & I3C_ADDR_METHOD_SETAASA) {
> -		if (!boardinfo->static_addr)
> -			return -EINVAL;
> -	} else {
> -		if (!I3C_PID_MANUF_ID(boardinfo->pid) ||
> -		    (boardinfo->pid & GENMASK_ULL(63, 48)) ||
> -		    I3C_PID_RND_LOWER_32BITS(boardinfo->pid))
> -			return -EINVAL;
> -	}
> -
> -	boardinfo->init_dyn_addr = init_dyn_addr;
> -
>  	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
>  	if (ret) {
>  		devm_kfree(dev, boardinfo);
> --
> 2.25.1
>
