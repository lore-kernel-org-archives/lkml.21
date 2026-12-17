Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527348;
	b=TetTykboReFSsgwle8HDWajwLrIoTXaV7oCMnJrYc9nB3AQgdPdG06pZPfbTE3y+WUJz
	 nleoirCLq6ZIoKTtbMvb1yuBtebVuWGZAztauUSu3s1y0CZfoo2mSp+MGxRUy4sjeoRTB
	 qs66wnJ9KWWJnar4n9J5Ff5GSBzww+sQ624juYGxg7ecXghWsj//SboVq4FqVqtowBBiZ
	 I0r2tmGDa6t0UmAzZMrl/bfgOfaBCjjO4mTDgCe/CTYf5SmRSSc/Qaq0KCeY69wtkqNAl
	 QV0DRRENhvhbHSWYTrBf65qqc/uKlMRv/peFqfGRecQMY+MKutYVoIMqmN1JQySRsfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527348;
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
	bh=a4Sgiju3hShkIl8eNE6wkEYWr/vFFXUU7F/iIvwiIls=;
	b=KRFWVZWIr66IEsDr2wuridTpJn3M7NgfW79CPNAgFIliv1lM90KV8xFmvDVig6MvMUl9
	 hpPdLZIMwvOUEQi/XyxvJubcZ7w7t4+8mSALOlLdNUwYepYmiGeeY2dKzV4tTtejf1NEg
	 BW0o497lciRzeW/WWOFzTujNRCa6AOJlt/wOTwzo1HCKBudpmeMQhMCOWT6dM77tDoJHE
	 suzslpg8OGQu5/vSdE8p3mcexyWBxkO8MYFyJ0nHbZI8hRooPgTPtUC412QQhypjEV1uJ
	 Sbr/fawhe3gCADYvM9VdkbLrg8PE1GML+iteTDLSB+5UlvEP/Ke9JjE7ziRGtgkBjEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kwxcQS6w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013058.outbound.protection.outlook.com [40.107.159.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEC1606A692
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEC1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kwxcQS6w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rLSnFYaoy87ZC6V98zDwAJwCE8UBqXSdJxv0zX0dFKpUmOrY9U62pHc/LY9uP1dlZHoW3gpsft/xeNrcXXifEiUC0VexTtaDgvI1XqstpsR4FH3SKm1QwE/Jd6WEe4xzVZ4U6ZThHDKIhLM1XDwWuYGY1/84LXbr6S5GWZzUzC9GGxH9O1iLBQfpecoBlcj0KWyvHjY9VTUX57Yn3oY7c4VC1K1YeTkHQN5MoJtApzFeuZdnG99k9eFdoUk3hxha1KgG5+3i/K2dknS4ZhPaPvcDxT7Az+Vb0+JLedBx6dqpJj4Nr9JLgLeDIQoXh0oI6z/w0+KlBgMkibMJb+R4gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a4Sgiju3hShkIl8eNE6wkEYWr/vFFXUU7F/iIvwiIls=;
 b=QklO/qwJGa1a2ybOPZEcUgowAtT8nBf/1V3On4yrykgU7igU+bR/E6ePpUKDMPWNmF+dK26Q19HjChbDl3eTizX4UriI7rbtEwqXAO9LzyXmyRMs0lbeOXKlVlrrZAwPtXrX3GtHepWKNrz/PULqcbEwclQ0p0m9X5MfEBaJwGRA/C3COADdmJgbxfiFMEt0fByMBRGcEkxE3bdHp4qPqInbBPRWeYBLAPWK4KV0QWexDXnf2iFzjwSpKmm0nZoTNEdmNhMNWyHpx8TwG/4HajKItt4yh3BqSyakbYWS/or3lEx7pTyACJ9ApbY6mKMq5yAPFYXO0pptXt7bHAINLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a4Sgiju3hShkIl8eNE6wkEYWr/vFFXUU7F/iIvwiIls=;
 b=kwxcQS6wiJ6RJrZMs7KYI+HB4X+zZtElxdPp1P1FdaLWSSEd9YWPK2+/Wk8Gc8DS9dlzji/5zzOTjh1yBbu/0uM6BhlnDvIrcT3vN9bJKrc3vxv/9FVIeRS00YeUjfKV6v80qOBVBL6iDTiwFJIKbfIoY5ijAao4Qkp0kHvIFLFBtyrbmgbg5j3wXlB2IfOqbAeWSBSMo4jMk3GPeGvxelO8EqJUfPtWD8JhtjwaZK/nIhp6xgN1VUSKcwzXEEKQF1LfaNcGkI1V4upOfGxaW1+/1tiOniQN322OONNTv4LrWhTSmYnexSPrBk65n6UvpRaWc23dGo5NEVTnLukkVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB309517.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 17:09:04 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 17:09:04 +0000
Date: Thu, 17 Dec 2026 12:08:58 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com
Subject: Re: [PATCH v6 1/2] i3c: master: amd: Add support for in-band
 interrupts
Message-ID: <ayQXKh1lKDpzc-2n@lizhi-Precision-Tower-5810>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <20261217114818.3323126-2-shubhamsanjay.patil@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217114818.3323126-2-shubhamsanjay.patil@amd.com>
X-ClientProxiedBy: CPH2EPF0000013C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::60c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB309517:EE_
X-MS-PublicTrafficType: Email
client-request-id: 00a21f0d-fad3-477f-adb0-8f38633f6116
request-id: 7d6651f0-95b8-4a9c-c8a7-08df5c6073e3
X-MS-Office365-Filtering-Correlation-Id: 7d6651f0-95b8-4a9c-c8a7-08df5c6073e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|261026140227099003|261009223327099003|10067099003|261009220027099003|261021123027099003|261021121427099003|261009221727099003|261009221227099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261022113327099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	s/C8f/3d3mqygFDK2/TreXACn8CwZFi1u5YLxfRy83gFioJ395mHCcVaZl8Mnl2Jsmy7e/LqN3Zoz1O5m6PJAkCHsr569SeOdXF2/ohcPMFDV33FPBpXnn6pbWIbAo88tn+pmIU7NjcyQ1u91qw8KH00u9ZT/ucDkZXu5hcSB3QlzV542rBvM0Tj1B7kzamY44lH3GjEsngTTUsc2M2KaAOpPoVAXpkjqLGF/JP35J8auJQaN9e/IDseWoL2tYOaowfAQ2uXfy06+l2FxTuN8cYrSi+xhQzKcoWVpfYoKRoIXCoPKBmUHv/lnDjxYowTa7Ub2mYHoatCieNRsFyf67ms8zyLwJV2oFM7v3lT/qN0SjXg86SLLqcixvKTZwIX1GPvLlwY9Q+0vlCsHQzFlF4xFqmJcL8G5asvUFNMRFMgDGUvdqqgjZv/1TlykFxSa9umg/JrtHls4J7HmSZbMZ6yn//IhmKI+GiZW2wF0ZIYp83tm1BeVMyVDaNib/tl0Z8cmYGzhqeoYXW9Y6IBTtwEuTcnmMDw/5PE4Dj0OXlXYX5xBYLfLURzzQimsADecvc8spa9LWUchRRDfr47bSkerjDNYVvmXdsmGoVOMl6FRpAsUVbo802RB+JsJwP5czJrr9OASDgrHOMPbtv6rwkd+UvuFBek5JlIp7CqiA0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(261026140227099003)(261009223327099003)(10067099003)(261009220027099003)(261021123027099003)(261021121427099003)(261009221727099003)(261009221227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022113327099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H8veNIPE9aoIH7p+qwmaDKKDiRQgUzUEnEAJ5HIKh8FX1MplVZhqeFV3Eisi?=
 =?us-ascii?Q?IGWmP//5aA+CpIE6zKJSgWvSjCx/LbK0iUzqwEN5r/i1/BwBZvrxsq6MJiIx?=
 =?us-ascii?Q?fTcVzFm9/0bfiNy/jyAnsTwER/ShXAIJXZqaO0KAk/8d1xa3ZXOcf/NW9txx?=
 =?us-ascii?Q?53FOFf823StA0M3iwZqoAzh1IuqrqfUnD25d1T5l+xUe2R7dUKMsyJ9WJ846?=
 =?us-ascii?Q?aKimpwDEfzv/B9RdLEpkpkXXPBCeCoxKFVfEFfvRY2JLT5torbUQfXGTtt0W?=
 =?us-ascii?Q?0bEQVDx7gmRhoAtP4NqiPn0Esu2tNteDxE6mO+f2wXOBh7Ip0x+g9PxlkGyt?=
 =?us-ascii?Q?hgQ+hHcL1tqcrNQWWIVcYF/P3wAOtcHnCRabTkL+Ods61fRtW7JftjICLP7Z?=
 =?us-ascii?Q?xGZvJaxuKc89nHySPMx1GT0V6tVFyRdtPXZ0ONYBzQIGhU3TFO4fuh82u2Yw?=
 =?us-ascii?Q?Unc7noSLGLWsiZRmULZ8ZR648O+6CSl/K1XhYD0AaahpWMuR89A9MmTlzzVR?=
 =?us-ascii?Q?UIkMCcf4L1u0lWBCovAJ6nC+IQbGPf0aL5zvKBPl5P/B+RgzHdGP0om0N5qI?=
 =?us-ascii?Q?7gVHfvlZiITBhlWQu5FaYF+8ghmkEi8Clw1b3t69vMShoKrdrQDRdfTWJjGy?=
 =?us-ascii?Q?czBcsKnfAuWzYu6NyOqjL8mGTARSXcjoQNKc+z8cjzR/KyhFF3MbzM6CCLu9?=
 =?us-ascii?Q?DtXGd2XiVxT6pCxNMnM/f3nS5yeCnyjC+pRWqsPILWvAwc+o4h8lOBBpQrLd?=
 =?us-ascii?Q?/Rayoc22inEx7BOM2+5MCS4zDWm5zfwP+OR7RbzrKgcXb/18y24tHxyKXjU3?=
 =?us-ascii?Q?rjH57XqIPaSD7CeDGFx5Lfo6xGK2+hSoaGk/uPIVQ8aUSKzWo8esF7iMkzlO?=
 =?us-ascii?Q?KO6bnWgSaPc43LYdSVDhhrc3mNuo0tQg9nsMMAbkajP3O9UA+Q+cshhYR19H?=
 =?us-ascii?Q?bsIl4cF7o8PPXi2UW49FPm9B3GHaY6I6DN5dNmNO9DOekbHlFW8D2/J2Z698?=
 =?us-ascii?Q?iMmJ7Ne1C3Biuh1IPA/fMq5ZfZYG3R6tzjuG6SAL/PiQ/1eqA/nY8OzOZ0JG?=
 =?us-ascii?Q?kGSos8Y4l74TEIj5n0e6fiqWnWc3h/cbqTHL4v25+lcRZ6WUg1S3jL5C8Wx8?=
 =?us-ascii?Q?nf/feuDc0SjXkktyKLUBTk/1FeeiUFzb9dDbBa3N8xiQoXE8bVVijHrfu6DY?=
 =?us-ascii?Q?QqL+RTu/vDZYkmo1aMKJ9XAvxFJ1xOV5XAULZ1zmVcLAQXuz0Lvx+xxAub2L?=
 =?us-ascii?Q?+BMpZ2smuhnm4HpqRRJMzZL9urneXfH9fCE5wTgA1GbRfHddNUrKkonca3Ub?=
 =?us-ascii?Q?HWeoBHkj6Mv+HuxnR7zPaQFTnUbWrVjgM/opAu00AbJgcm4+MOhBxGRL8yKg?=
 =?us-ascii?Q?M10kKIbVeqvLFt9MSZRurSoA/NiwUT2nmWz30U5bj3KyZoGO9+cOcOxSryYw?=
 =?us-ascii?Q?kYgHNSkOrVNh7bcyrpF9phpghDBIXJBgxnEFTnItdKs+wG8aBeXx9Rp8K+kP?=
 =?us-ascii?Q?K9yg4J6bGBHCkolwTEmjsId3Ke8BI2bIzePswI9OX7njIGY/sund/BqwiBGX?=
 =?us-ascii?Q?bPT+NvICO7/1SWWSW4LqCrXKiwIhASiANzxKlO01StjrXPFeo67OMjeseQ5g?=
 =?us-ascii?Q?m7wUduM/IPb84QGMBJFUh5lpkputn94V5l5G7yoDKFUDAj7UsnbFHypnIxPG?=
 =?us-ascii?Q?xMMwEx5ca08STaj+o2n42mviHtguylUrvTuIXq4XlETIGzIEmRqflLzsjPCI?=
 =?us-ascii?Q?XznuStvDGl0WvT57z52OMFUPr48AQHZP0bUYigUjy2xFUFa/Yk41?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d6651f0-95b8-4a9c-c8a7-08df5c6073e3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:09:04.4402
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eDgWEWXDjQLFra5SZNt7QOlqWLRpDp+Tm24u7+xiipuLDtOoY8gdXO1+cRvpboCPTJ4qwVNaQH9SMuNwUvPbITQc2pxCSLxlZLNPP7SWxSJX0kyRv9uDVT1AgwYM+enB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB309517

On Thu, Dec 17, 2026 at 05:18:17PM +0530, Shubham Patil wrote:
> IBIs are reported through the optional controller interrupt. When an
> interrupt is described, request it and check whether the controller
> supports IBI.
>
> The IBI ACK-enable bit is writable only when IBI support is enabled in
> the hardware design; otherwise it reads back as 0. With the core
> disabled, write this bit, read it back, and clear the control register.
> Register IBI callbacks only when the bit reads back as 1. Otherwise,
> leave them unset and keep using polling mode.
>
> The IBI ACK enable is controller-wide, so arm it when the first target
> enables IBIs and disarm it when the last target disables them. When IBI
> is supported, enable the falling-edge IBI completion interrupt to
> recover from NACKed requests.
>
> IBIs share the response and read FIFOs with normal transfers and use
> the reserved TID 0x0F. Hold off IBI ACKs during transfers, wait for an
> active IBI to complete, and recover the controller if the wait times
> out. Demultiplex responses by TID so an IBI queued ahead of a transfer
> is passed to the IBI path.
>
> Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
> ---

Please check sashiko review result also.

>  struct xi3c_master {
>  	struct i3c_master_controller base;
> @@ -170,10 +210,34 @@ struct xi3c_master {
>  	void __iomem *membase;
>  	struct clk *pclk;
>  	struct mutex lock; /* serializes transfers and CCC submission */
> +	spinlock_t reg_lock;

All lock need comments, checkpatch should report it.

>  	struct {
>  		u8 addrs[XI3C_MAX_DEVS];
>  		u8 index;
>  	} daa;
> +	bool xfer_resp_valid;
> +	u32 xfer_resp;
> +	int irq;
> +	struct i3c_master_controller_ops ops;
> +	struct {
> +		spinlock_t lock; /* protects slots[] against the IBI handler */
> +		struct i3c_dev_desc *slots[XI3C_MAX_DEVS];
> +		unsigned int enabled_count;
> +		bool suppressed;
> +	} ibi;
> +};
> +
> +/**
> + * struct xi3c_i3c_dev_data - Per-device controller state.
> + * @ibi_pool: Generic IBI slot pool backing this device's IBIs.
> + * @ibi_slot: Index into &xi3c_master.ibi.slots.
> + * @ibi_enabled: True while this device is counted in
> + *		 &xi3c_master.ibi.enabled_count.
> + */
> +struct xi3c_i3c_dev_data {
> +	struct i3c_generic_ibi_pool *ibi_pool;
> +	s16 ibi_slot;
> +	bool ibi_enabled;
>  };
>
>  static inline struct xi3c_master *
> @@ -206,23 +270,93 @@ static inline bool xi3c_is_resp_available(struct xi3c_master *master)
>  			 ioread32(master->membase + XI3C_SR_OFFSET));
>  }
>
> +static inline u16 xi3c_resp_fifo_level(struct xi3c_master *master)
> +{
> +	return FIELD_GET(XI3C_RESP_FIFO_LEVEL_MASK,
> +			 ioread32(master->membase + XI3C_FIFO_LVL_STATUS_1_OFFSET));
> +}
> +
> +/*
> + * Discard an unconsumed IBI payload from the RX FIFO, keeping the FIFO
> + * aligned for the next transfer.
> + */
> +static void xi3c_master_drain_ibi_fifo(struct xi3c_master *master, u16 len)
> +{
> +	unsigned int words = DIV_ROUND_UP(len, XI3C_WORD_LEN);
> +
> +	while (words--) {
> +		if (!(ioread32(master->membase + XI3C_SR_OFFSET) &
> +		      XI3C_RD_FIFO_NOT_EMPTY_MASK))
> +			break;
> +		ioread32(master->membase + XI3C_RD_FIFO_OFFSET);
> +	}
> +}
> +
> +static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da);


adjust order to avoid forward declear.

> +
> +/*
> + * Claim the response for the transfer in flight into @master->xfer_resp.
> + *
> + * The response and read FIFOs are shared with IBIs. A transfer stops the
> + * controller from ACKing new IBIs, but one ACKed just before that takes effect
> + * still queues its response word and its payload ahead of ours. Deliver such
> + * an IBI here rather than leaving it in the FIFOs, so a transfer cannot
> + * mistake the IBI's response code and byte count for its own, nor the IBI's
> + * payload for read data, and the event still reaches its device.
> + */
> +static bool xi3c_master_claim_xfer_resp(struct xi3c_master *master)
> +{
> +	u32 resp;
> +	u8 da;
> +
> +	if (master->xfer_resp_valid)
> +		return true;
> +
> +	while (xi3c_is_resp_available(master)) {
> +		da = FIELD_GET(XI3C_ADDR_MASK,
> +			       ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET));
> +
> +		resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
> +
> +		if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
> +			master->xfer_resp = resp;
> +			master->xfer_resp_valid = true;
> +			return true;
> +		}
> +
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI from 0x%02x raced with transfer\n", da);
> +
> +		/*
> +		 * Clear this event before processing the IBI so a later IBI
> +		 * completion stays latched for the IRQ handler.
> +		 */
> +		iowrite32(XI3C_INTR_IBI_MASK,
> +			  master->membase + XI3C_INTR_STATUS_OFFSET);
> +
> +		xi3c_master_process_ibi(master, resp, da);
> +	}
> +
> +	return false;
> +}
> +
>  static int xi3c_get_response(struct xi3c_master *master, struct xi3c_cmd *cmd)
>  {
>  	u32 response_data;
> -	u32 resp_reg;
> +	bool available;
>  	u8 code;
>  	int ret;
>
> -	ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET,
> -				 resp_reg,
> -				 resp_reg & XI3C_SR_RESP_NOT_EMPTY_MASK,
> -				 XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US);
> +	ret = read_poll_timeout(xi3c_master_claim_xfer_resp, available, available,
> +				XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US,
> +				false, master);
>  	if (ret) {
>  		dev_err(master->dev, "XI3C response timeout\n");
>  		return ret;
>  	}
>
> -	response_data = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
> +	response_data = master->xfer_resp;
> +	master->xfer_resp_valid = false;
>  	code = FIELD_GET(XI3C_RESP_CODE_MASK, response_data);
>
>  	switch (code) {
> @@ -331,10 +465,28 @@ static inline void xi3c_master_disable(struct xi3c_master *master)
>
>  static inline void xi3c_master_resume(struct xi3c_master *master)
>  {
> +	guard(spinlock_irqsave)(&master->reg_lock);
>  	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) |
>  		  XI3C_CR_RESUME_MASK, master->membase + XI3C_CR_OFFSET);
>  }
>
> +static void xi3c_master_suppress_ibi_for_xfer(struct xi3c_master *master,
> +					      bool suppress)
> +{
> +	u32 cr;
> +
> +	guard(spinlock_irqsave)(&master->reg_lock);
> +
> +	master->ibi.suppressed = suppress;
> +
> +	cr = ioread32(master->membase + XI3C_CR_OFFSET);
> +	if (suppress || !master->ibi.enabled_count)
> +		cr &= ~XI3C_CR_IBI_MASK;
> +	else
> +		cr |= XI3C_CR_IBI_MASK;
> +	iowrite32(cr, master->membase + XI3C_CR_OFFSET);
> +}
> +
>  static void xi3c_master_reset_fifos(struct xi3c_master *master)
>  {
>  	u32 data;
> @@ -356,6 +508,12 @@ static void xi3c_master_reset_fifos(struct xi3c_master *master)
>
>  static inline void xi3c_master_init(struct xi3c_master *master)
>  {
> +	/* Mask all interrupt sources and clear any stale latched events. */
> +	iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
> +	iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
> +	iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
> +		  master->membase + XI3C_INTR_STATUS_OFFSET);
> +
>  	/* Reset fifos */
>  	xi3c_master_reset_fifos(master);
>
> @@ -437,13 +595,10 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
>  		return ret;
>  	}
>
> -	if (!(status_reg & XI3C_RD_FIFO_NOT_EMPTY_MASK))
> -		return 0;
> -
>  	timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
>
>  	/* Read data from rx fifo */
> -	while (cmd->rx_len > 0 && !xi3c_is_resp_available(master)) {
> +	while (cmd->rx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
>  		if (time_after(jiffies, timeout)) {
>  			dev_err(master->dev, "XI3C read timeout\n");
>  			return -EIO;
> @@ -452,7 +607,7 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
>  		usleep_range(XI3C_POLL_INTERVAL_US, 2 * XI3C_POLL_INTERVAL_US);
>  	}
>
> -	/* Read remaining data */
> +	/* Read data queued before the response was claimed. */
>  	xi3c_master_rd_from_rx_fifo(master, cmd);
>
>  	return 0;
> @@ -503,7 +658,7 @@ static int xi3c_master_write(struct xi3c_master *master, struct xi3c_cmd *cmd)
>
>  	timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
>  	/* Fill if any remaining data to tx fifo */
> -	while (cmd->tx_len > 0 && !xi3c_is_resp_available(master)) {
> +	while (cmd->tx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
>  		if (time_after(jiffies, timeout)) {
>  			dev_err(master->dev, "XI3C write timeout\n");
>  			return -EIO;
> @@ -543,6 +698,51 @@ static int xi3c_master_xfer(struct xi3c_master *master, struct xi3c_cmd *cmd)
>  	return ret;
>  }
>
> +static int xi3c_master_quiesce_ibi(struct xi3c_master *master)
> +{
> +	int ret = 0;
> +	u32 sr;
> +
> +	if (!master->ops.request_ibi)
> +		return 0;
> +
> +	/*
> +	 * IBIs share the response and read FIFOs with transfers: stop new
> +	 * IBIs, keep the IRQ handler out, and let an in-progress IBI finish.
> +	 */
> +	xi3c_master_suppress_ibi_for_xfer(master, true);
> +	disable_irq(master->irq);

do you need sync irq? maybe irq handle is running.

> +	ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET, sr,
> +				 !(sr & XI3C_SR_IBI_STS_MASK),
> +				 XI3C_POLL_INTERVAL_US,
> +				 XI3C_RESP_TIMEOUT_US);
> +	if (ret) {
> +		dev_err(master->dev, "XI3C IBI completion timeout\n");
> +		xi3c_master_reinit(master);
> +	}
> +
> +	return ret;
> +}
> +
> +static void xi3c_master_resume_ibi(struct xi3c_master *master)
> +{
> +	if (!master->ops.request_ibi)
> +		return;
> +
> +	enable_irq(master->irq);
> +	xi3c_master_suppress_ibi_for_xfer(master, false);
> +}
> +
> +static void xi3c_master_reinit_quiesced(struct xi3c_master *master)
> +{
> +	guard(mutex)(&master->lock);
> +
> +	/* A failed IBI wait has already reinitialized the controller. */
> +	if (!xi3c_master_quiesce_ibi(master))
> +		xi3c_master_reinit(master);
> +	xi3c_master_resume_ibi(master);
> +}
> +
>  static int xi3c_master_common_xfer(struct xi3c_master *master,
>  				   struct xi3c_xfer *xfer)
>  {
> @@ -551,18 +751,18 @@ static int xi3c_master_common_xfer(struct xi3c_master *master,
>
>  	guard(mutex)(&master->lock);
>
> -	for (i = 0; i < xfer->ncmds; i++) {
> +	ret = xi3c_master_quiesce_ibi(master);

I have some confuse, you check IBI here to check IBI happen at address
arbitration phase?

> +
> +	/* Skip all commands if the IBI wait failed; stop at the first failure. */
> +	for (i = 0; !ret && i < xfer->ncmds; i++)
>  		ret = xi3c_master_xfer(master, &xfer->cmds[i]);
> -		if (ret) {
> -			/* Count commands sent on the bus; the rest never ran */
> -			xfer->nissued = i + 1;
> -			return ret;
> -		}
> -	}
>
> -	xfer->nissued = xfer->ncmds;
> +	xi3c_master_resume_ibi(master);
>
> -	return 0;
> +	/* A failed command counts as issued; the rest never ran. */
> +	xfer->nissued = i;
> +
> +	return ret;
>  }
>
>  static int xi3c_master_do_daa(struct i3c_master_controller *m)
> @@ -603,7 +803,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>  		/* NACK on ENTDAA broadcast means no devices to enumerate */
>  		if (daa_cmd->err == I3C_ERROR_M2)
>  			ret = 0;
> -		goto err_daa;
> +		goto out;
>  	}
>
>  	master->daa.index = 0;
> @@ -617,7 +817,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>  			dev_warn(master->dev,
>  				 "DAA: reached %d devices, stopping enumeration\n",
>  				 XI3C_MAX_DEVS);
> -			xi3c_master_reinit(master);
> +			xi3c_master_reinit_quiesced(master);

use seperate patch do this change.

>  			break;
>  		}
>
> @@ -625,7 +825,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>  		if (addr < 0) {
>  			dev_warn(master->dev,
>  				 "DAA: no free dynamic address, stopping enumeration\n");
> -			xi3c_master_reinit(master);
> +			xi3c_master_reinit_quiesced(master);
>  			break;
>  		}
>
> @@ -652,7 +852,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>  			break;
>  		}
>  		if (ret)
> -			goto err_daa;
> +			goto out;
>
>  		master->daa.addrs[master->daa.index] = addr;
>  		last_addr = addr;
> @@ -671,10 +871,6 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>  	}
>
>  	ret = 0;
> -	goto out;
> -
> -err_daa:
> -	xi3c_master_reinit(master);
>  out:
>  	kfree(pid_bufs);
>  	kfree(xfer);
> @@ -997,6 +1193,8 @@ static int xi3c_clk_cfg(struct xi3c_master *master, unsigned long sclhz, u8 mode
>  	return 0;
>  }
>
> +static void xi3c_master_bus_cleanup(struct i3c_master_controller *m);
> +
>  static int xi3c_master_bus_init(struct i3c_master_controller *m)
>  {
>  	struct xi3c_master *master = to_xi3c_master(m);
> @@ -1028,10 +1226,19 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
>
>  	xi3c_master_init(master);
>
> +	/*
> +	 * Interrupt when an IBI completes (IBI_STS falls), ACKed or NACKed,
> +	 * so a NACK that parks the controller is resumed even when no device
> +	 * has IBIs enabled.
> +	 */
> +	if (master->ops.request_ibi)
> +		iowrite32(XI3C_INTR_IBI_MASK,
> +			  master->membase + XI3C_INTR_FE_OFFSET);
> +
>  	/* Get an address for the master. */
>  	ret = i3c_master_get_free_addr(m, 0);
>  	if (ret < 0)
> -		return ret;
> +		goto err_cleanup;
>
>  	info.dyn_addr = ret;
>
> @@ -1045,16 +1252,367 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
>  	info.bcr = FIELD_GET(XI3C_BCR_MASK, pid1_bcr_dcr);
>  	info.dcr = FIELD_GET(XI3C_DCR_MASK, pid1_bcr_dcr);
>
> -	return i3c_master_set_info(&master->base, &info);
> +	ret = i3c_master_set_info(&master->base, &info);
> +	if (ret)
> +		goto err_cleanup;
> +
> +	return 0;
> +
> +err_cleanup:
> +	xi3c_master_bus_cleanup(m);
> +	return ret;
>  }
>
>  static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
>  {
>  	struct xi3c_master *master = to_xi3c_master(m);
>
> +	/*
> +	 * Disarm all interrupt sources and the IBI ACK so the controller can't
> +	 * assert once disabled; reset the refcount that tracks them.
> +	 */
> +	scoped_guard(spinlock_irqsave, &master->reg_lock) {
> +		iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
> +		iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
> +		iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
> +			  ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
> +		master->ibi.enabled_count = 0;
> +	}

use help function or call _init(), this already appear at many places.

> +
>  	xi3c_master_disable(master);
>  }
>
> +/*
> + * Arm the controller-wide IBI ACK on the first device to enable IBIs.
> + * Per-device SIR control is still done on the bus via ENEC/DISEC.
> + */
> +static void xi3c_master_ibi_arm(struct xi3c_master *master)
> +{
> +	guard(spinlock_irqsave)(&master->reg_lock);
> +
> +	/*
> +	 * Only the first device sets IBI_EN. While a transfer runs, IBI_EN
> +	 * must stay clear; the transfer sets it when it finishes.
> +	 */
> +	if (master->ibi.enabled_count++ || master->ibi.suppressed)
> +		return;
> +
> +	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_IBI_MASK,
> +		  master->membase + XI3C_CR_OFFSET);
> +}
> +
> +/* Disarm the controller-wide IBI ACK once the last device disables IBIs. */
> +static void xi3c_master_ibi_disarm(struct xi3c_master *master)
> +{
> +	guard(spinlock_irqsave)(&master->reg_lock);
> +
> +	if (WARN_ON(!master->ibi.enabled_count))
> +		return;
> +
> +	if (--master->ibi.enabled_count)
> +		return;
> +
> +	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_IBI_MASK,
> +		  master->membase + XI3C_CR_OFFSET);
> +}
> +
> +static int xi3c_master_request_ibi(struct i3c_dev_desc *dev,
> +				   const struct i3c_ibi_setup *req)
> +{
> +	struct i3c_master_controller *m = i3c_dev_get_master(dev);
> +	struct xi3c_master *master = to_xi3c_master(m);
> +	struct xi3c_i3c_dev_data *data;
> +	unsigned long flags;
> +	unsigned int i;
> +
> +	data = kzalloc_obj(*data, GFP_KERNEL);

Needn't GFP_KERNEL, it is default value

kzalloc_obj(*data)

> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->ibi_pool = i3c_generic_ibi_alloc_pool(dev, req);
> +	if (IS_ERR(data->ibi_pool)) {
> +		int ret = PTR_ERR(data->ibi_pool);
> +
> +		kfree(data);
> +		return ret;
> +	}
> +
> +	i3c_dev_set_master_data(dev, data);
> +
> +	/* One slot per possible 7-bit address, so a free one always exists. */
> +	spin_lock_irqsave(&master->ibi.lock, flags);
> +	for (i = 0; i < ARRAY_SIZE(master->ibi.slots); i++) {
> +		if (!master->ibi.slots[i]) {
> +			data->ibi_slot = i;
> +			master->ibi.slots[i] = dev;
> +			break;
> +		}
> +	}
> +	spin_unlock_irqrestore(&master->ibi.lock, flags);
> +
> +	return 0;
> +}
> +
> +static void xi3c_master_free_ibi(struct i3c_dev_desc *dev)
> +{
> +	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
> +	struct i3c_master_controller *m = i3c_dev_get_master(dev);
> +	struct xi3c_master *master = to_xi3c_master(m);
> +	unsigned long flags;
> +	bool was_enabled;
> +
> +	spin_lock_irqsave(&master->ibi.lock, flags);
> +	master->ibi.slots[data->ibi_slot] = NULL;
> +	was_enabled = data->ibi_enabled;
> +	data->ibi_enabled = false;
> +	spin_unlock_irqrestore(&master->ibi.lock, flags);
> +
> +	/*
> +	 * If the core frees this IBI without calling disable_ibi() first,
> +	 * undo its enable_ibi() count here.
> +	 */
> +	if (was_enabled)
> +		xi3c_master_ibi_disarm(master);
> +
> +	/*
> +	 * Clearing the slot above keeps the IBI handler from finding this
> +	 * device, but a handler already running may be copying a payload into
> +	 * the pool. Wait for it to finish before the pool is freed below.
> +	 */
> +	synchronize_irq(master->irq);
> +
> +	i3c_generic_ibi_free_pool(data->ibi_pool);
> +	i3c_dev_set_master_data(dev, NULL);
> +	kfree(data);
> +}
> +
> +static int xi3c_master_enable_ibi(struct i3c_dev_desc *dev)
> +{
> +	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
> +	struct i3c_master_controller *m = i3c_dev_get_master(dev);
> +	struct xi3c_master *master = to_xi3c_master(m);
> +	unsigned long flags;
> +	u32 val;
> +	int ret;
> +
> +	/*
> +	 * Program {DA, BCR} into the IBI SPRAM; the DA field self-selects the
> +	 * row, so a plain write keeps the entry fresh after DAA reassigns the
> +	 * address.
> +	 */
> +	val = FIELD_PREP(XI3C_ADDR_MASK, dev->info.dyn_addr) |
> +	      FIELD_PREP(XI3C_TGT_BCR_MASK, dev->info.bcr);
> +	iowrite32(val, master->membase + XI3C_TARGET_ADDR_BCR_OFFSET);
> +
> +	/* Arm the controller IBI path before allowing this device to SIR. */
> +	xi3c_master_ibi_arm(master);
> +
> +	/* Accept IBIs that arrive as soon as ENEC completes. */
> +	spin_lock_irqsave(&master->ibi.lock, flags);
> +	data->ibi_enabled = true;
> +	spin_unlock_irqrestore(&master->ibi.lock, flags);
> +
> +	ret = i3c_master_enec_locked(m, dev->info.dyn_addr, I3C_CCC_EVENT_SIR);
> +	if (ret) {
> +		dev_err(master->dev, "IBI: ENEC failed addr 0x%02x (%d)\n",
> +			dev->info.dyn_addr, ret);
> +		spin_lock_irqsave(&master->ibi.lock, flags);
> +		data->ibi_enabled = false;
> +		spin_unlock_irqrestore(&master->ibi.lock, flags);
> +		/* Finish any IBI queued before the flag was cleared. */
> +		flush_workqueue(dev->ibi->wq);
> +		xi3c_master_ibi_disarm(master);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int xi3c_master_disable_ibi(struct i3c_dev_desc *dev)
> +{
> +	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
> +	struct i3c_master_controller *m = i3c_dev_get_master(dev);
> +	struct xi3c_master *master = to_xi3c_master(m);
> +	unsigned long flags;
> +	bool was_enabled;
> +	int ret;
> +
> +	/*
> +	 * Keep the controller armed if DISEC failed: the core still counts this
> +	 * device as enabled, and the target may still raise IBIs.
> +	 */
> +	ret = i3c_master_disec_locked(m, dev->info.dyn_addr, I3C_CCC_EVENT_SIR);
> +	if (ret)
> +		return ret;
> +
> +	/* Clear ibi_enabled first so no new IBI is queued for this device. */
> +	spin_lock_irqsave(&master->ibi.lock, flags);
> +	was_enabled = data->ibi_enabled;
> +	data->ibi_enabled = false;
> +	spin_unlock_irqrestore(&master->ibi.lock, flags);
> +
> +	if (was_enabled)
> +		xi3c_master_ibi_disarm(master);
> +
> +	/*
> +	 * The core samples the pending IBI count as soon as this returns, so
> +	 * wait for an in-flight handler to queue its slot; otherwise the count
> +	 * reads zero and the pool is freed while the handler still holds it.
> +	 */
> +	synchronize_irq(master->irq);
> +
> +	return 0;
> +}
> +
> +static void xi3c_master_recycle_ibi_slot(struct i3c_dev_desc *dev,
> +					 struct i3c_ibi_slot *slot)
> +{
> +	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
> +
> +	i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
> +}
> +
> +/* Called only once the response FIFO is known to hold a response. */
> +static void xi3c_master_handle_ibi(struct xi3c_master *master)
> +{
> +	u32 ibi_reg, resp;
> +	u8 da, code;
> +	u16 len;
> +
> +	ibi_reg = ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET);
> +	da = FIELD_GET(XI3C_ADDR_MASK, ibi_reg);
> +
> +	resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
> +	code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
> +	len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
> +
> +	/*
> +	 * TID 0x0F marks an IBI response. A transfer masks this interrupt and
> +	 * demuxes the response FIFO itself, so its response must never reach
> +	 * here; draining one would eat that transfer's read data.
> +	 */
> +	if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
> +		WARN_ONCE(1, "XI3C: transfer response in IBI handler, dropping %u bytes\n",
> +			  len);
> +		xi3c_master_drain_ibi_fifo(master, len);
> +		/* A non-success stray response parks the controller in STOP (PG439). */
> +		if (code != XI3C_RESP_CODE_SUCCESS)
> +			xi3c_master_resume(master);
> +		return;
> +	}
> +
> +	xi3c_master_process_ibi(master, resp, da);
> +}
> +
> +/*
> + * Hand an IBI whose response word has already been taken from the response
> + * FIFO to its device, consuming the payload that goes with it. Runs from the
> + * IRQ handler, and from transfer context for an IBI the controller ACKed just
> + * before the transfer suppressed them.
> + */
> +static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
> +{
> +	struct xi3c_i3c_dev_data *data;
> +	struct i3c_ibi_slot *slot;
> +	struct i3c_dev_desc *dev;
> +	unsigned long flags;
> +	unsigned int id;
> +	u8 code;
> +	u16 len;
> +
> +	code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
> +	len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
> +
> +	/* An early-terminated payload (0x05) is valid; deliver it below. */
> +	if (code != XI3C_RESP_CODE_SUCCESS &&
> +	    code != XI3C_RESP_CODE_READ_EARLY_TERM) {
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI: non-success code %u, dropping %u bytes\n",
> +				    code, len);
> +		xi3c_master_drain_ibi_fifo(master, len);
> +		xi3c_master_resume(master);
> +		return;
> +	}
> +
> +	spin_lock_irqsave(&master->ibi.lock, flags);
> +
> +	for (id = 0; id < ARRAY_SIZE(master->ibi.slots); id++)
> +		if (master->ibi.slots[id] &&
> +		    master->ibi.slots[id]->info.dyn_addr == da)
> +			break;
> +
> +	if (id == ARRAY_SIZE(master->ibi.slots)) {
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI: no registered device for addr 0x%02x\n",
> +				    da);
> +		goto out;
> +	}
> +
> +	dev = master->ibi.slots[id];
> +	data = i3c_dev_get_master_data(dev);
> +
> +	if (!data->ibi_enabled) {
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI: disabled for addr 0x%02x\n", da);
> +		goto out;
> +	}
> +
> +	if (len > dev->ibi->max_payload_len) {
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI: payload %u > max %u for addr 0x%02x\n",
> +				    len, dev->ibi->max_payload_len, da);
> +		goto out;
> +	}
> +
> +	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
> +	if (!slot) {
> +		dev_dbg_ratelimited(master->dev,
> +				    "IBI: no free pool slot for addr 0x%02x\n",
> +				    da);
> +		goto out;
> +	}
> +
> +	slot->len = 0;
> +	if (len) {
> +		xi3c_readl_fifo(master->membase + XI3C_RD_FIFO_OFFSET,
> +				slot->data, len);
> +		slot->len = len;
> +	}
> +
> +	i3c_master_queue_ibi(dev, slot);

suppose it should be last step.

> +	len = 0;	/* payload consumed */
> +out:
> +	spin_unlock_irqrestore(&master->ibi.lock, flags);
> +	xi3c_master_drain_ibi_fifo(master, len);

Does it need in spin lock, if another IBI issue, it may drain fifo when
ibi read fifio.

> +
> +	/* Early termination parks the controller in STOP (PG439). */
> +	if (code == XI3C_RESP_CODE_READ_EARLY_TERM)
> +		xi3c_master_resume(master);
> +}
> +
> +static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
> +{
> +	struct xi3c_master *master = dev_id;
> +	u32 status;
> +
> +	status = ioread32(master->membase + XI3C_INTR_STATUS_OFFSET);
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	/* Write-1-to-clear the latched events before servicing them. */
> +	iowrite32(status, master->membase + XI3C_INTR_STATUS_OFFSET);
> +
> +	/* Event latches once; drain the queued IBI responses (TID checked per entry). */
> +	if (status & XI3C_INTR_IBI_MASK) {
> +		u16 pending = xi3c_resp_fifo_level(master);

Is hardware already finish data transfer when software get irq? Some hardware
raise irq when see SDA is low. Just make sure.

And some IBI have not data. So pending is 0.  So
xi3c_master_handle_ibi() will never run

> +
> +		while (pending-- && xi3c_is_resp_available(master))
> +			xi3c_master_handle_ibi(master);
> +	}
> +
> +	return IRQ_HANDLED;
> +}
> +
>  static const struct i3c_master_controller_ops xi3c_master_ops = {
>  	.bus_init = xi3c_master_bus_init,
>  	.bus_cleanup = xi3c_master_bus_cleanup,
> @@ -1065,9 +1623,21 @@ static const struct i3c_master_controller_ops xi3c_master_ops = {
>  	.i2c_xfers = xi3c_master_i2c_xfers,
>  };
>
> +static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
> +{
> +	if (caps & XI3C_CR_IBI_MASK) {
> +		master->ops.request_ibi = xi3c_master_request_ibi;
> +		master->ops.free_ibi = xi3c_master_free_ibi;
> +		master->ops.enable_ibi = xi3c_master_enable_ibi;
> +		master->ops.disable_ibi = xi3c_master_disable_ibi;
> +		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
> +	}
> +}
> +
>  static int xi3c_master_probe(struct platform_device *pdev)
>  {
>  	struct xi3c_master *master;
> +	u32 caps;
>  	int ret;
>
>  	master = devm_kzalloc(&pdev->dev, sizeof(*master), GFP_KERNEL);
> @@ -1090,10 +1660,49 @@ static int xi3c_master_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>
> +	master->ops = xi3c_master_ops;
> +
> +	spin_lock_init(&master->ibi.lock);
> +	spin_lock_init(&master->reg_lock);
> +
> +	/*
> +	 * Event callbacks require an IRQ and writable ACK-enable bits.
> +	 * Without an IRQ, the controller uses polling for transfers.
> +	 */
> +	master->irq = platform_get_irq_optional(pdev, 0);
> +	if (master->irq == -ENXIO) {
> +		master->irq = 0;
> +	} else if (master->irq < 0) {
> +		return dev_err_probe(master->dev, master->irq,
> +				     "Failed to get IRQ\n");
> +	} else {
> +		/* Mask all interrupt sources before requesting the IRQ. */
> +		iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
> +		iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
> +		iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
> +			  master->membase + XI3C_INTR_STATUS_OFFSET);

xi3c_master_init() already do similar things.

> +
> +		ret = devm_request_irq(master->dev, master->irq,
> +				       xi3c_master_irq_handler, 0,
> +				       dev_name(master->dev), master);

Generally, request irq after i3c_master_register(), otherwise, tear down
freeirq is after i3c_master_unregister(). If suspicious irq happen, interrupt
handle may call i3c function cause use after free.

Recently, there are many patch to cleanup these, suppose sashiko already
report similar issue.

> +		if (ret)
> +			return dev_err_probe(master->dev, ret,
> +					     "Failed to request IRQ\n");
> +
> +		/* With the core disabled, read back which ACK bits exist. */
> +		iowrite32(XI3C_CR_IBI_MASK,
> +			  master->membase + XI3C_CR_OFFSET);
> +		caps = ioread32(master->membase + XI3C_CR_OFFSET);
> +		iowrite32(0, master->membase + XI3C_CR_OFFSET);

is it one kind of error? you declear irq, but hardware don't support. Maybe
emit a warning/error message.

> +
> +		dev_dbg(master->dev, "Event capabilities: CR=%08x\n", caps);
> +		xi3c_master_init_event_ops(master, caps);
> +	}
> +
>  	platform_set_drvdata(pdev, master);
>
> -	return i3c_master_register(&master->base, master->dev,
> -				   &xi3c_master_ops, false);
> +	return i3c_master_register(&master->base, master->dev, &master->ops,
> +				   false);
>  }
>
>  static void xi3c_master_remove(struct platform_device *pdev)
> --
> 2.34.1
>
