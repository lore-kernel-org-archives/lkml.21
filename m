Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158221;
	b=G0TDsUqSYWj2cGRyZW35lPPB8QpcooC7TyZy/1WffHut1hOdnkXx+MD3ahgmHx0Nkva7
	 ozOkfDZPmYR8T05fZBVgV6ixRgcRDenmHvcAHn9uBKoMXX83RQR1K6MwzRbI5IBQK5Q4+
	 265NK+X/ZN402m2PTzXz50jf8g28QwebVB4Msx4xAUfa+hvTJmR33N+2tJTNgdLgmPTok
	 /FIEJ54RpU9rGOj9vL1O1ieDUijVFLJiM+tMJqez+dyPUROubyhL19Nmagf2DpZaxuUmj
	 mXlShRCvjQECjREWdZYR6Zy68nLFd4F2hkzkD6mpdONBMDYr6d0BXgUoYD0B55vcmcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158221;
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
	bh=OVYrYSt+owhnCivO+7CKGz8w3gZPEiw0wsdgaeoKI6E=;
	b=GhueHdx0CRUJl8//sQDJ54y38n27r0wFBVmsEX8dgvz2THE4YpVXF69fqo9uTm6Vwau9
	 qqbPjnQkOkAHeuwXrOOD5RU4+ItsgSjtzUxZLF5IGu+j88u8C8xa7e1yH8BvUlHbyJQM+
	 wTcbtIqTCFA3xv9mFL/I5UxvFIu2J2G5JiJs0LwcWHoRgFCrN+qdI3sg6V/nH5sMHllaP
	 EMAls5WpS1i9feLSm5YNNEnU6LinANVF+fM2n3m3tBdZu/RU1Im3uqoW6PtIKvgbmVOWJ
	 qSIp5nHNK9wZ9tbMLCTa2AIJtNnCPVgvzF9kNeOTYfNCY7K1TjznsPf/i/p+8IQ+sng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rCJRwubJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013069.outbound.protection.outlook.com [52.101.72.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744DD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rCJRwubJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mwqmbNNEg0DUKOJB3yElQGNxDlbUNqyt+MycXx6CmqRlxDv1cimEY2jMEi/P/XVUnsT1oC0aBKp6N3I4D9ScxmMFjZ57FQ0ONeYg7wXaMPlY/k4pQT8mdJFKI+yg52ctIgpwq/4gdmQjAB3R0HAOHJFxigMRulm5jEURXv6JSxrRK8OPuzcmLH7FIsY+jHBbXW/xUIsFOcwoFhlMANGV3NAlHZ8rV4FRWZLQWIV1U0l+z3MFzJF3N+jlV88fqXUWdtQQij+rK4k/dFbCSEuDwN2AIrJizBwFU6x1ZaECWBx3qRAb1btKaCCqY87SIOkPtKQR9sO+tcaaNlTf9VrwLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OVYrYSt+owhnCivO+7CKGz8w3gZPEiw0wsdgaeoKI6E=;
 b=azpvlDhM78ZM/AYNKDisRsgSqKLFnJIv6h46LuL5Gr/cAMLejKxe1cShk/D4ULxxNr9DYCm2TEpY1pd80ajpgP4yIaEA0NhvX6xw7pTR7QSjv+IXyj/kbh+0p7ADMqq8CZur7XkrnEDrXf+H8zrHdn/QxDHTZqfaKB/3IrRwvng2iNHo26R3WQMyIpLPv0rT6JMJjXUYuokrULsdeG3TtY2Hn3Ya77lnkff06B5ufLw6d++ReM89A0BjE+KK2ph/cnq4gFffh/tadt4SSmgs8xD1rzTzjtv5ap9iQlKJg5TNyMbQbCJm9MNhokOIYQ2LxLpGPFJu2v/gFjHPPtxA3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OVYrYSt+owhnCivO+7CKGz8w3gZPEiw0wsdgaeoKI6E=;
 b=rCJRwubJmLGHwsetVLOAs+DDzt84d+lubr7Zx6YEuTtd7AWDzGS22JZB4SeMqSEl3yDL2870DDH74kRnYTG+VzS7KJeP2TRZsEq3IDoVyZqoAsQ9hlv//kfXUoJjWgdQ1rBzDvJm7xBvSgG6r+VB04r/8p4k2IfyGoL0i/SVDpQYX4Prr4IjpTKGZgv8RalfzLgHT6eRzBIkRp0/cJfc837mNj6k5nBi2dMd29jLBYPb47RbO9TCKlljtS3WwfZW/Qq7Wbt+gtVK0ner/JI8ZgQchsKI2E7OfnzKUswmggMtfsqBTyG+I6o5t/e97eSvv2ZpE5Kd3m4o7abUCym0ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10442.eurprd04.prod.outlook.com (2603:10a6:102:44a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:50:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:50:17 +0000
Date: Tue, 1 Dec 2026 15:50:12 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	billy_tsai@aspeedtech.com, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL
 is not muxed
Message-ID: <aw8zBMAeq0sQ41Qn@lizhi-Precision-Tower-5810>
References: <20261127072355.26331-1-adrian.hunter@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127072355.26331-1-adrian.hunter@intel.com>
X-ClientProxiedBy: CPCP307CA0004.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::17)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10442:EE_
X-MS-Office365-Filtering-Correlation-Id: 06300658-5fcd-4fd0-7d99-08df4fecb47f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261009223027099003|261009221227099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	MoCEN+/MGxvY4rmu9MGRrasG+hMd9iyOU+qqGn/6pS2yUjtKZgmXoKAVaGDTLnGfQ34yCeso+ozr71ctRvtXlPoE8XOPGdM8KHTJtpA6rGkcRWjcGLzK4pjTc2iPltgK21zY4xKvIe0ArPjGEjODLvM7MFodVB47haTYFnMlN0O+lUAjr2x6pboOFiqVt8BAgrJfxgV3R38wkpfx7UkCFi+lCPE3ybTRmNmnNkpdMhsCcjJxxF+b3IhDsj0npRg6KmwT7oz+c2rqbfNJP8SILuWvk3LhEl+QlDMewO+IsoIdZMtAINM1j/8+WbjPQGN3xhE6E0aGn7fCj3Z9GjW7Vi/1oqmY4TD4pr3GSzYI1bdqQDwBUpO8DkNXBXyd+hqdrN0OJTxYPvWvCu9jkFvxhB8UIBZ68Ff+pmF3pT9pjynXE+cIzLg6/ovaH43Sga+2XEJrpGcQb686M7s0ax8xSncvdTE3X6GAygMkQxDMdHctfnVFUYvVeyp3IPU45lCj3JhMJc2jB68cEVgAZEZIH2VHKk1bA3aBgRW4Uw9gdS4YOJ8ixOaOk3Jhu2q9FttR407tfX+7yHCeHmRjyianSFkAAG25uHHxOI2UaF8PryxNQEE7eCEjqzKnW16gp8KETHUuh2aY39lSOaO4kyS9jy7epPwdAfFYZNslRAV74wE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kf5DaRXKMJfLLRqoQSv/kfrTSi+1IGEGeMPpkmZLc6FYjFTmqAWK45+J0hv+?=
 =?us-ascii?Q?+yi0L2rI25HgX20mF6y1K8hthCmi97YtT3zH/6j6WJz8wh1ddMidfqFFmGP8?=
 =?us-ascii?Q?/OP4wOe1uQL1c0Ow05m59sfPhR2Ma2h+BhmQmtHt1uCMqwfRubIuZJjZVRh8?=
 =?us-ascii?Q?y9i4RBkYATUORfyowcEOor6EVHIfmlcac87LwgMVI7D9JjBQ6E1Qcqq0w5sF?=
 =?us-ascii?Q?0+xd8t8ozO/cTJ+tqBi6BlTl4A7we2gYGd+HIdms9cO910K1oatnKSbkxudS?=
 =?us-ascii?Q?hWPQ4vh/A7gE/PxQiDceC6bS2cpgfkPHqgkyVirKsOB+wkiMM1MO/Y83PXmd?=
 =?us-ascii?Q?yy+ZUnajX40qLx/SDDTzWbQY3LLuKUn+dQNB0NzbkS6Sad8MKFyc5SvSiWpC?=
 =?us-ascii?Q?ev+bT2C2jQuWLPrBY84B27NLanpzRyBnF9fOykvJwkz+aZrc5Yx3h2hq82QC?=
 =?us-ascii?Q?pJUn/b1Ye2+HykH5xd/mh8drcGeC3dr77eUh1y767jsbN3CP3/Tw0oIBkfE9?=
 =?us-ascii?Q?Cx5Wd+oDJxbuDhAWXCBFNCTs9LSois7l31yqsJc1xknXAI1TjerdFeCux0pO?=
 =?us-ascii?Q?reWEvUFdOCrUyTedpvXY4CRourJU0G2WMnG8CBoeAv0eTM184lPQDzWhNyN4?=
 =?us-ascii?Q?gp/oIdaU+PsP8nD3ieIYhgkbyzd9mKVSl815CKzd69Cw2r/QOEcgLaGTdujd?=
 =?us-ascii?Q?0vl5ewqEFI+3C9moVT8x4ADj/5R/9jWsYlwuqUilGNEN6G8OBoJC6k4OmcM2?=
 =?us-ascii?Q?5X7/gd+EmlKT5Sl1te1wUhdJEOuldsDYF754uAwwAWhd+vR+l5a8QRtvJY6i?=
 =?us-ascii?Q?Z2HG6Ds0l1v5ixW9h71BygtGBZBtlA777nhIZIK0KeL44UPgC0FaGBLIdRF4?=
 =?us-ascii?Q?9vhAs0L7gYyOwpXJ9u98z6Yi3H6b27vyMskvC87GgSEmSU0VMar5MG8ofSGm?=
 =?us-ascii?Q?DUU+bGoP9YJpa5sqsiyyvr7SyM4TKCv0LhOyRLLQxSSz0E+QM0mIjdDmQVBm?=
 =?us-ascii?Q?kGY+ovXYCCXOGaWCYqpRKPpn3zuBbA0SNyNE4ydzwRnPQdFm5w8+5fisbrji?=
 =?us-ascii?Q?Y+30Kc+89DxJLnaxBcwvGWdMdqfFxjJ2ZIkdnMuB9G/B3ZfGMnHyD1uaCmKi?=
 =?us-ascii?Q?OKnlR0FIvgB5QMnE6CYQJ60fcOInAQjn2fta4aW38g+zfldPnzWUoCesq23r?=
 =?us-ascii?Q?6yyTl9qvhiKSLKFWh0VC8H1zDAO6VjVQd2Aqk19Iq5aSU46/LjyQ+OOX4dJK?=
 =?us-ascii?Q?CEbo7bsRLQ+qKX0NAyYUcyDMvJrCFR1XDshAhv8VgQZlFoM+MrVFIaEMYbGD?=
 =?us-ascii?Q?pL94bAxaFShHUS85ZUi/c0FPDwTy9/EGkzEg4wGavf5Vq4Iwr3MXPRwXQagw?=
 =?us-ascii?Q?jJeS6QDASiaW2WFEaAhdVRCq4ZKpYXPxqO/Zxja6obb8ZnEPDkpcsu6hsvcJ?=
 =?us-ascii?Q?RGHh+shYJexaOIQEmcWxXjpfpy4oWlYvzGEBsXwXNlvAnwLIOw2JGdQxGgRZ?=
 =?us-ascii?Q?jzK6zTZIyc+4J3aCspBwzBg0OAaZBuSTEHxFIapO6BJ+Nqjux+jsXtj6wifz?=
 =?us-ascii?Q?J2fmJN+q5ct+RLVeE8X5ZF+5QRtsvm3nRh/3T84C1Rfx2gUlQEbbhegGP9Ui?=
 =?us-ascii?Q?S1lRxXfK1g/1oIBkACQnvUa7BFJ+nZOFc93+62z3KQAesC1SM6sbf+q6WpKS?=
 =?us-ascii?Q?cLTxu4w7zX8AlFZLc2aHFAKvVevS7InpK1OH3udFcE7tVdfOxpLo/29J9Oxb?=
 =?us-ascii?Q?sunQZElzLKwoZSnS7wxTET14+cqgn/DiTGLdMM86Q7SJnbmBNhfX?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06300658-5fcd-4fd0-7d99-08df4fecb47f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:50:16.9806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E+R1r4TMSAAs1pHtcblRfLhpqgPiTdUu1sPD/6pZizwchLF2rRunbQ8qF2boPXYxDgDYwg/QcRYgodqtlliyjcjdt7ybtChJvEOjSZhnlj19lguBo1W9nOjJ2gwPdDhF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10442

On Fri, Nov 27, 2026 at 09:23:55AM +0200, Adrian Hunter wrote:
> Intel LPSS I3C PCI functions may expose a second bus instance even when
> it is not pinned out on the platform.  When the instance's SCL pad is not
> muxed to the controller, the mipi-i3c-hci driver still creates a device
> for it and probe eventually fails:
>
>   i3c intel-lpss-i3c.1: i3c_hci_process_xfer: timeout error
>   mipi-i3c-hci intel-lpss-i3c.1: probe with driver mipi-i3c-hci failed with error -110
>
> The controller's SCL input is a clock loopback.  If the SCL pad is not
> muxed to the controller, the loopback input stays low, so the controller
> has no clock to sample the bus with and the first CCC transfer times out.
>
> This condition can be detected from the HCI Debug extended capability.
> After reset, the PRESENT_STATE_DEBUG register reports
> SCL_LINE_SIGNAL_LEVEL before the bus is enabled, and it reads low for an
> instance whose SCL pad is not muxed.
>
> Firmware does not describe which instances are pinned out, and MIPI
> DisCo provides no property for it.  Detect an unconnected second instance
> from the hardware instead by checking SCL_LINE_SIGNAL_LEVEL after reset.
> If the second instance reports SCL low, do not create a device for it.
>
> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  .../master/mipi-i3c-hci/mipi-i3c-hci-pci.c    | 32 +++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c b/drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c
> index 78fa42b2dc94..ea3e14c65313 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c
> @@ -39,6 +39,7 @@ struct mipi_i3c_hci_pci {
>  	void __iomem *base;
>  	const struct mipi_i3c_hci_pci_info *info;
>  	struct mipi_i3c_hci_pci_instance instance[INST_MAX];
> +	int instance_count;
>  	void *private;
>  };
>
> @@ -163,6 +164,29 @@ static void intel_reset(void __iomem *priv)
>  	writel(INTEL_RESETS_RESET, priv + INTEL_RESETS);
>  }
>
> +#define INTEL_PRESENT_STATE_DEBUG	0x24c
> +#define INTEL_SCL_LINE_SIGNAL_LEVEL	BIT(0)
> +
> +/*
> + * BIOS enables the PCI function only if the 1st instance is enabled, but the
> + * 2nd instance may not be pinned out, in which case its probe times out.
> + */
> +static void intel_check_2nd_instance(struct mipi_i3c_hci_pci *hci)
> +{
> +	for (int i = 1; i < hci->instance_count; i++) {
> +		void __iomem *base = hci->base + hci->info->instance_offset[i];
> +		u32 st = readl(base + INTEL_PRESENT_STATE_DEBUG);
> +
> +		/* Reads the SCL clock loopback, which is held low if SCL is not muxed */
> +		if (!(st & INTEL_SCL_LINE_SIGNAL_LEVEL)) {
> +			hci->instance_count = i;
> +			dev_notice(&hci->pci->dev, "%s.%d: SCL not connected, skipping\n",
> +				   hci->info->name, hci->info->id[i]);
> +			break;
> +		}
> +	}
> +}
> +
>  static int intel_i3c_init(struct mipi_i3c_hci_pci *hci)
>  {
>  	struct intel_host *host = devm_kzalloc_obj(&hci->pci->dev, *host);
> @@ -181,6 +205,8 @@ static int intel_i3c_init(struct mipi_i3c_hci_pci *hci)
>
>  	intel_reset(priv);
>
> +	intel_check_2nd_instance(hci);
> +
>  	intel_ltr_expose(&hci->pci->dev);
>  	intel_add_debugfs(hci);
>
> @@ -402,14 +428,14 @@ static void mipi_i3c_hci_pci_setup_cell(struct mipi_i3c_hci_pci *hci, int idx,
>  	cell->resources = &data->res;
>  }
>
> -#define mipi_i3c_hci_pci_alloc(h, x) kzalloc_objs(*(x), (h)->info->instance_count)
> +#define mipi_i3c_hci_pci_alloc(h, x) kzalloc_objs(*(x), (h)->instance_count)
>
>  static int mipi_i3c_hci_pci_add_instances(struct mipi_i3c_hci_pci *hci)
>  {
>  	struct mipi_i3c_hci_pci_cell_data *data __free(kfree) = mipi_i3c_hci_pci_alloc(hci, data);
>  	struct mfd_cell *cells __free(kfree) = mipi_i3c_hci_pci_alloc(hci, cells);
>  	int irq = pci_irq_vector(hci->pci, 0);
> -	int nr = hci->info->instance_count;
> +	int nr = hci->instance_count;
>
>  	if (!cells || !data)
>  		return -ENOMEM;
> @@ -450,6 +476,8 @@ static int mipi_i3c_hci_pci_probe(struct pci_dev *pci,
>
>  	hci->info = (const struct mipi_i3c_hci_pci_info *)id->driver_data;
>
> +	hci->instance_count = hci->info->instance_count;
> +
>  	ret = hci->info->init ? hci->info->init(hci) : 0;
>  	if (ret)
>  		return ret;
> --
> 2.53.0
>
