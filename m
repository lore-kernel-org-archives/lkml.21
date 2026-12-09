Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837483;
	b=YFvBFOm6NpIhMLh71h4O4wKxQjHnXi8DFoud7c3usltBkxBnW8NofugXCrLdO7uqeIky
	 vv55u5A4O3EHQjNuKk7zKKyV2ASbruPUXvYthJlJvolEYj4Fet1BUx1apn7X5hqIS1Uya
	 ar/r9sZCD6Sfq/cS8DPXxSqTKZpFfz+kpmFLS0l5uly9+o6Eb3x27dPAOp8pCwHGDG4bd
	 RVOrDEx3ZL+ufom4lruZbE9JwWuCkvtlwE9jDL2k4IlF8cFpe/iTyinaPEtnHCnGwpfft
	 GZ/BZeVWWaP7JRGzx58gJ5iNg7sxlNoRynmgvBfUWdilH70UqKs84zIy+62+kWnIWdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837483;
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
	bh=Nzem/JShp8M2fycJ6kI+aL+NcIBYxqHolw26WDJc1/w=;
	b=gLIBk11bWR59utjAOf8iCxYN93g+lN91mmNhycaXygROuVAc9vv15YbblOdBpiMNp2uc
	 kCAHZnOPHxHVZiRLLYORQs0uz01Hf2T2On+so74M9X12ghO6p3NpsHuX6qL/XqFgGzVjz
	 aPmA2vxOfRN149QoaL206NoVqs1WUo1lN8yLIwaoR2MLYgvJre9m2oU2n99cqw0jE1GUw
	 jrVEqvM9OquayrC9JQnGkCbwCdhorGh+nx2tLIeXv0u9niATE54x5EgGkMa6ViTXunh+w
	 51dUSfkMvcJgLcqvP0uqDewlC+r0G/3at0G/BxqMiFqEeMFR0XU4gj5h0deh6IdQsOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g1meE1Wt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.39
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013039.outbound.protection.outlook.com [40.107.159.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703F0606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703F0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g1meE1Wt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yyGxx/B/J+O6y4mFWpcgOJURHKQeT2SKNvUk97LEZAGC9ZQD4twslUzNvQAQh/4W2jm13gzIM1aHv4mtxSTImOkvxjRN1/fw/pWNnwRaKevI3wd/uNMaGfgg4J1YLfPzjv6UIyN6B8XqiyPWK7jGaB/WzdJEYp1CnJ5xUH3KnBGx/wqA/nKMSeNqwrTu7VgwH4MnVsakVSTeXNkhbtlKZ7RP/CcXBEPTlq8SvUQno7JTejr00mZd2g1dZYpjIfv+oAm7+q2EixaYw+IVIAtGYoHVyHYGpa49tEZak1PS81aTHuSW22TbTxyAILuvuW6fyfyA8R+dFicAirbazgPF8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nzem/JShp8M2fycJ6kI+aL+NcIBYxqHolw26WDJc1/w=;
 b=r3B5pQz2mFOBufjBMQ9AzK1TpA2xgFp/hU+jn+iuIFEcxH/1LcyAVMcfTGOhOgJ6fbUQA7+h3cW8VDpC2KdkXv/rF+439sZffZcPpuncYZLR8TaENjImq3geW8N2feWWyHwqbQo3c2zi+lLkbdXArUsuKmWrDO0ayI+ybEn6hFggH+gauHuX1Qpp9fa4p9oKgFbZkTXiAUFr4Jqn7f24fMcR2FB9yfi58RiBAGMBtrCybo5/2NS76mAFst1TmBU91Y9D5odapddw8nVe9bORCZcXuu8dnXOaUNFSPvPzAM4a034nFh3+4OgJb0hUK15+dxTFsFAO/gTJIkF+N4FLIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nzem/JShp8M2fycJ6kI+aL+NcIBYxqHolw26WDJc1/w=;
 b=g1meE1WtBk/KGuaCFKmKTDlHtug+L2w98hYaZTRCSfTW5DBlGEauHHfsLOKHIRGCQRCWqO/jrvFbaUcpH6p5vIfNRuyUkyTBgKOsm8ke1VPgHC+TwYDCmE06mIwoI4ZJiTPOZYsaXIGctXlVPFohsNv907BkFpKaTSdVrGTupWOS057VGHqmr5Jcp+ezDnxuiEJapL6ju+9wmxYqaAAaWNLVAJRfswaRy/ewSWK+/yLzbFPs3YlURHpIg4RXsdWCRfwS/8Bg+dpLkvBdP9hSjkzdbHLL2AQyXeylNVNnKEgXRPSkjF6Daaf4pzcyCwlqx2C35VWmffqidqzYYPG3Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB12025.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 17:31:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:31:19 +0000
Date: Wed, 9 Dec 2026 12:31:11 -0500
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
Subject: Re: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
Message-ID: <axmQX-x57jlcRsc4@lizhi-Precision-Tower-5810>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-2-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205065552.2594113-2-samagazaryan@google.com>
X-ClientProxiedBy: PH7P220CA0083.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB12025:EE_
X-MS-PublicTrafficType: Email
client-request-id: 336760ef-356b-4b07-af49-54519eb0eb69
request-id: e77194ec-0240-436a-7dff-08df561a3c7c
X-MS-Office365-Filtering-Correlation-Id: e77194ec-0240-436a-7dff-08df561a3c7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|1800799024|376014|19092799006|10067099003|261009223327099003|261026121527099003|56012099006|261022115727099003|261009220027099003|261022105027099003|261102123227099003|261009221227099003|261009221727099003|261009223027099003|261028144727099003|261022113327099003|261021121427099003|261026140227099003|261022075727099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	8FHDUhFJVIdafQU/U5QrQmKDVFTjxP5oBnla31AV0EPNzA9UHEws9lWRu3DO2pTK5MRAI/XSQCpEtbm9z0EYaQ21jg3VTmq4/dXYK0AO0T6xXlQsYXTZgjNjvOCGa7S9yEnMCvniQU2rAQ4fSKRzL/UV6mUff5GIjFNkpP9zuXf1X5bjuzLiM1lo900lIGYSX8xQ1imJw6pmssOpgrbr1NWLUU1ZQtzbFwKuVtD/I0XTm43w75xZidNIj1BOPEaAjAMOUzd6HX9aHiUk/TiGwg8AYqqQ0oBT/C40WlYA6nvxB5N1iFWlZyNS0c2wpHs1ngxJywH8li1b56m3hM549z5y5H5yd7FdYAEE+o72u/fMCOosgej/dnxGZMArWGjyKItyyQv4AaKzGUWM68ys4hubVJqyy3HHbyUMhtLlXFJfmf0Au7+SsGMIz18AEOOUPa77/ImqLA+yRObh5XBpYlNJmvTVxvBzOgrpUCRWwkcBbiOfzp+2vmochXq2uIR2EzQLwBH+Kyz2T2VEGFf0N+2p7Ir+r1TvbQ35iG6uOfh7QmOE7kSCMTo7SAwHhw3VXZqIh8D7Uvc9uY1DUirHUXNba6qjbCxMv+By5vrquiZKDry4PLiQhQdvQ8I/iue4XAK/aeTXjIYAOdbjLfk+72AjAZ6JWnY2ds5y0/BU2uo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(1800799024)(376014)(19092799006)(10067099003)(261009223327099003)(261026121527099003)(56012099006)(261022115727099003)(261009220027099003)(261022105027099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009223027099003)(261028144727099003)(261022113327099003)(261021121427099003)(261026140227099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hdl5VgrgkM6r3vYi0zp2B5vhF/AQGCdFwCe691K7KljuaJ6CSEXLfjrSPBgZ?=
 =?us-ascii?Q?oZTA5Pt/0zJf1s1dynj0zuOuMBXPtQ26oaHj/3oMOVSoA8dGwkQgNg3Ov8O0?=
 =?us-ascii?Q?kjNE87oGFRjT/nX8AsAo7mSiTvp0SvkMltL9pPJvvrEsKt+NZBpxFvNRIU3H?=
 =?us-ascii?Q?bnnY4yLmqfZeU6/PVPnRu/RqMpZaUD0qHyLbF0GmHRGCIC8s5ZZ1p0bKj+k0?=
 =?us-ascii?Q?LVY2nYyZyK+bSv5cG0A8WVjvL06XGdANRMMvURZC3qOUvFbTzUe955fG1/VL?=
 =?us-ascii?Q?sndkEWrlLH3ztNIoYVjE/N0zQwhz5jP8t+WMYow8C/PJDpq8VZOEue4jpNB3?=
 =?us-ascii?Q?Zo2y7ehMW33CyGRKgYjbShGUAPGEWBdL/B+sdp1lsGv56FjiGCKofC6kQEiC?=
 =?us-ascii?Q?q9cKOykM8x8d4pZ6QamFyFRgpAuZbELLwFk7XENn7A3FMmSeWU3xDF9PMe2C?=
 =?us-ascii?Q?cNDQ4gDbGHENWafzNJ8KdZJ5C4D4YlTVN6qme17H0qonjjrA6U3UG08w7Ere?=
 =?us-ascii?Q?tV0ZnPO/bdlR4ffeq2q3RVCYEtKbbcmmPE0VMRD0dZZo+gAyQJ/hByYqg/8N?=
 =?us-ascii?Q?y3YPrDgJ0ce551odzTHJH6YRtX+5YsVY5XkWA6ZGGnFpmUWP5QnTzVyiLZeu?=
 =?us-ascii?Q?BoSxL4T0EEq6nZUz1pB41qtdTWnLaldAl2cwpCFT+b/UuQbDeKcvQB1AYNfa?=
 =?us-ascii?Q?GhmfQWq9oFlk9uRk2De4vl5sxftZI6hkgHVeTzUkrfLalmYex3jjeXh48vkm?=
 =?us-ascii?Q?NZZfEwMeI1rsOZ2VEASaiv9VUx/D2ybn07gnceW9ksxWpdC+UK5txeklaKcT?=
 =?us-ascii?Q?xuOeGS8FLKaTUtqj5MkXY0IDK4MIxAWAqr1IRQFh7N5MPziWQqhmeY9HBaJM?=
 =?us-ascii?Q?V3Z+7bbAJLg5sVCXjl4o5tbJpt7qDHTwcy5L0L+vOg5RqfARpX1X4T4NRX0Y?=
 =?us-ascii?Q?M0iHnQOVz/hFeKDGGtEdX4yMHAwnHenjlyuPdn5UiHl4ATet2jGMMmI2F5Wo?=
 =?us-ascii?Q?aBpU0CxiMqXaFYv0zuSwj5necX9k/HBX7L7Zv9Y1QTHAlXZcg4d9Xx1dUgDD?=
 =?us-ascii?Q?ZcfCkKOPKK9bcp3jXaLJnvnSpTVNpipBkNRcOElr1jHGbGDXrsGhPkZ9Ircj?=
 =?us-ascii?Q?wPXhKlxoCLXs6uPRHoMzKNnHeAEUjrCQxuAZKrXrE8QlDqgKx898kbMX0p4v?=
 =?us-ascii?Q?4qS9YOX7qwAXM+5YlEat4BLOKgBdRa5IV2RDKwXuqpKQ/pIo6kPevOFLHxY+?=
 =?us-ascii?Q?nQ5235WoBH1yJhkyRvn8fyeMUnj6R7DTMW2bfrjud5+wNzKS01jC13gUIexT?=
 =?us-ascii?Q?dYDZN9s3B4zYVYlHl1iaY16Wg/Wb6ueb0Q/5Abq91esR1q0OXJuuyr0EtaZ9?=
 =?us-ascii?Q?aTJps3rbplNG48FUTIisZ4+WCDMJQPBmc66F5jTyX5Z1dbPgVrADwD8R6MFL?=
 =?us-ascii?Q?WkdYfjLOCh+a2h+aoFepT4N7NAnCJVpfomwFOjc6SPeRcnSn/dgGzwXCHIin?=
 =?us-ascii?Q?R6VNPV7QJ9eRarocaInnUZv+TaFzG0DHqTWLwaKFAqJllnOTVluN5OOVLcEr?=
 =?us-ascii?Q?qYiXMi/K0FW4QHGDWtZIP/KedorE8WFuUD/MKZc6vmWY4uNhbKW8I/moQRdl?=
 =?us-ascii?Q?XXQ7fwc2i6W3R79oVyzfrk1vcolzA50m9QKvbpyKY87vBvH9vm69/6+rqyYS?=
 =?us-ascii?Q?dBIdKnXR0EJCnBK1zmGoinOPLqiFehrz8c1lDYpaXpQlEUEXrf8+73G9JJIA?=
 =?us-ascii?Q?GsfzxKV7Yo7Sc9q8q8b1ajFGGHkt5VUTRASPo+GsM9AsvfsBuvzD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e77194ec-0240-436a-7dff-08df561a3c7c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:31:19.5080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: biNAC8fX0d0Z8FCabTAeTju1A6ZuZ5kb4uxtv8Lnxz/F5kiyCcczXEshUgjjJUW08bYWOrvO9Hzqa1hjNgUfC6B2mzivZbQECSCxI5M4jqjn8hVj8sSfK+4AfaKIpW3n
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB12025

On Sat, Dec 05, 2026 at 06:55:49AM +0000, Sam Agazaryan wrote:
> dw_i3c_master_handle_ibi_sir() takes a slot from the generic IBI pool
> before it checks the payload length. When the payload is longer than
> the device driver asked for, it drains the IBI and returns without
> giving the slot back. Each such IBI leaks a slot. Once the pool is
> empty, every later IBI from that device is dropped, and freeing the
> IBI makes i3c_generic_ibi_free_pool() warn about the missing slots.
>
> Return the slot to the pool before draining.
>
> Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
>
> Notes:
>     New in v2. Patch 3 frees a pool only once all its slots are back, so
>     without this fix the leaked slot would keep the pool allocated.
>
>  drivers/i3c/master/dw-i3c-master.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 76875301b5ce..9434d1383033 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -1486,6 +1486,7 @@ static void dw_i3c_master_handle_ibi_sir(struct dw_i3c_master *master,
>  		dev_dbg_ratelimited(&master->base.dev,
>  				    "IBI payload len %d greater than max %d\n",
>  				    len, dev->ibi->max_payload_len);
> +		i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
>  		goto err_drain;

there are goto here, please move cleanup i3c_generic_ibi_recycle_slot()
to new goto label to make cleanup work consistent.

Frank

>  	}
>
> --
> 2.56.1.915.g69d5ec7298-goog
>
