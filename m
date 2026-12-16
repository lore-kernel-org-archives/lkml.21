Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451762;
	b=IOmqJ4vFGKbsTX0ivmi0c+CXliWI8tonFU074nr3as2zwfQw6yXdQ6DXJ8DncHMKaADu
	 rUCCO1WKr8pgMGtEdfxPs/4tcj3K1pp25NAprBWXZWnPQO2HG6Lwuf8NuKKuaLqR6klo7
	 6MI5cAM2O45gVi69PGDjqlrjzdkEkbzff6//F4UPTcsQAsxrLgMjlbXjIhrapDINCDkd6
	 cIQAw28Tj7/cMy9j1R4jMMrMQSRu0UGfjqrxPRLV7qQg4KgDRavXuijPgi1BvhVztD6zN
	 oCVfq+YWTFX8izW4GzoAWK0pJJY/VDbAAkyWMqo2//A4/ZPYjnjLkocs1koSbR/aIYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451762;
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
	bh=X4mbiTKr5ifc4WF6ySauDHVO3bnwC5rUB0x8Dr0ours=;
	b=U6CUw86Tyfsk8Ku6lAUqoBMXtNrxUx0a3agsiYsXtrlLvts/S9Nh8KN/yNKmx9aluiAA
	 DZTqddp8MsnL9x6+bvzp/7sTJ4qv0JtL7NhOMcpEPTN71A0adKV7sPqKO7KLLwcvAna/f
	 VWcLdXq7+sGXUHy22X2z30OPoa9IW55Jr7TFxH/VojRrk3VRg4wCl8RyPImWGZzIRpRYg
	 rQ8MqpYl4Po29njqk1oHfUbD4oW3LSe08vDa5frriQ+PHD7tj+/zaEO+Z2QzjXwhRD1MC
	 IZq0q60wThfz5YxMHTOwC1EN7zB3CU3W2p36r6vFvfvCGP3MwwCCGcZ2URkQ1x5ro9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CcFqgOtL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.51
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011051.outbound.protection.outlook.com [40.107.130.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839C5606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839C5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CcFqgOtL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eCxbYJ09Y8P5DAS13DqO2393R45zweh385eGbOoV1gOokFF2HX/DVMWd3tfimwZQmRwznftja7MXOvhC67Vm/kF5G6ZgxUpe7OxBlC1Kqgh4vZHHYM2WerDUYtHXKWwydfz+B4hcSdBqiQ3pQceDglPi2hWU6aCdqiqKMtbEEfLVaI0p7xDtYwNZ+WUQSDEEeyNexS8W/nlOoo+njQ4O8DnXPPMAOvfTyFCjyDG3tcMbRrP5HavfHBaxfmqKyvFQo9wyrGVt5UF/RDFtI8t2Rj+9tnxDiHUIYw/gcFwLGa9PC3JHPiYn5A8KOgOUvF8ECE3EKxrUs0WcB5gV7ie2og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X4mbiTKr5ifc4WF6ySauDHVO3bnwC5rUB0x8Dr0ours=;
 b=KOJH8BZA1vVIOfnG6Ch9aL7YWqitgnMIWiQcZ6IzEVm5wwKqQe/SvDhRIGvYeGAgtEiHOo4vsWq59cTD0pTvudv+YsIuJSfudAgPdVRoXfH+E38DOyerUQDHlhhym2Z0tmYloSFDqC32QJnBSMsfTsqmKx8CGo+Wn7nimEBZRvz+ShiyU0rtxxDcI++pUR1rUpUJnuerUv8XqAsu/oftiZc86JXHG+/tgM58fT5QsXQqAJgN0Tdxy8bNI4DwQ4Bl/jUOaN0nTJpTkfXS9D+OkCJ2mwKN3x/9GtPmzwvrgl5t4MMwUiBPBUMz4AcLG1CZfdwvunf0Rp56gqBNsmB0Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X4mbiTKr5ifc4WF6ySauDHVO3bnwC5rUB0x8Dr0ours=;
 b=CcFqgOtL3hnaPQk/Ws3jIok5f6u+loijhBMIfK75ax+v2CO29OXZd52XgCfJiB7gKM2IGBv+p4LrYNLieZ2/+rJyk6aonME/y+FJQGLtkYVx4D6qrNgPyrrkfr7FR/zLouJBENH1CnW5cAyQHylHFs5jM2AVjXP/7d0sHEIpzdqBCHKzcM8QMFfA+uHezSkqyDHhuRPh7G4tiliPnIOEX2bvGd9yzLFW76iYZbbRd4R3M6AORxoVLhpiWita9gzRA8mD4imIFhF/tU9s/bpdtXctpT6TEEZulb70Fz344xonPXvhtV4qQHDmAXzeL/CMJHrg3cAi01SEi1BmUQT/Hw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7363.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 20:09:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 20:09:15 +0000
Date: Wed, 16 Dec 2026 15:09:07 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org, Guruvendra.Punugupati@amd.com,
	krishnamoorthi.m@amd.com, Shyam-sundar.S-k@amd.com
Subject: Re: [PATCH v2 4/4] i3c: mipi-i3c-hci: set the response buffer
 threshold from match data
Message-ID: <ayLv4771Nenzn0Fw@lizhi-Precision-Tower-5810>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
 <20261216092455.954446-5-manikandan.m@microchip.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216092455.954446-5-manikandan.m@microchip.com>
X-ClientProxiedBy: PH7P220CA0084.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7363:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1310ab18-9f6a-4d2e-8662-a94316d1c945
request-id: 7b9c6c8f-8180-48f3-aceb-08df5bb0758c
X-MS-Office365-Filtering-Correlation-Id: 7b9c6c8f-8180-48f3-aceb-08df5bb0758c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|19092799006|261009223027099003|261009223327099003|261009221727099003|261021121427099003|11063799006|261009221227099003|261009220027099003|56012099006|261102123227099003|261021123027099003|4143699003|10067099003|18002099003|18092099006|22082099003;
X-Microsoft-Antispam-Message-Info:
	MUT6RXjWGxN1XXchXBIkrUX6bnBnGUo2rxodvE4aleZw0YZvcqkIuRqMqDsUi/PhxGJIctZ5yaC3qSePS9/c8GC95thtWdzmNXGk4VqCt8yMqAOJzI35pDVxhQA/to43eTpoNRbZDoK1X9IrewTGruKkA0wlqzks9elyK1d5Ofh8O497DAmErSqNcj7C6QB4efW7UmIfi2e6ukRDVG7N6HJPItgy6lvdkZIhpsVoHsmNloJRwW7RWgl3v9gu68ta1kV6OJMpEojqBlCxQtUVqgOqAxx4c9un6RNSuw4Sy4XUWyGrzdMA1M087eLEy60mpfWL0P3egpimuJpgd6lOe1N/vlEKu1QWR3Jb81nPq8fFRjjiVt0qdU9L5aL+WA4GLCX78bvn2sHzlbFhxUP9++n1rWE7L8Z8LNLOtvu+5Xii7ilpFKWEgFf6BDT/3AP7braDOSrUldragsrg+I1POBlQ2CbmzLBcDzEWpOKsrKwg1ojfCta2GP0Jt54rBbSZq2AVPwrp//X6ANf2FRXcou0atJF2jzq25Q736ugXBfMhtoPT89YeGkP8mcTLbic7cA+gZyGqzDmmWl4I7wxiGnHRXh6ILksRBOtRVYmNV7kfQh1RmTWN68BdzIeU4zsbg/HvjRU4lKPDnRHBY8G/GljBhgLJDL32UhUh10+oWdE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(19092799006)(261009223027099003)(261009223327099003)(261009221727099003)(261021121427099003)(11063799006)(261009221227099003)(261009220027099003)(56012099006)(261102123227099003)(261021123027099003)(4143699003)(10067099003)(18002099003)(18092099006)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/qFf3ZONWnnnAUN9RoZmPdW8YYBiIDAD3/iPkoXGNLKZfVYd1Fts+Lq/3ikV?=
 =?us-ascii?Q?aL53IbNa/kCy4I5CRdyHLPuaaYqpikIFPsn8hILrzcKDDQtBdwydoO9J8MLV?=
 =?us-ascii?Q?5ob2eTf+ApdDObSm3ZPQTvsJGVFDyKx/fQRd+2hxpqzz99lZC+XHQC5GVMRT?=
 =?us-ascii?Q?Eoqxnc/SzySnb0WKmFuTIQD8YfUitmjrpZh2WBjVVOBvdAV0gcJ/n0QyNgqt?=
 =?us-ascii?Q?y9Ol8pZZweFdZRHhwdiHPiZq6HRgxs9dQfz+atNKKntI8KK18bpBBH2cgt9b?=
 =?us-ascii?Q?jZ4zjZGh/yEanMxDJKGMy4cyhKZcoJKhmgvQ/17ZCd1WLDy32JfNk7UO2U1M?=
 =?us-ascii?Q?enhZLuraB2AK8EhDc8APSHEVASF1rcFNkcvaLQpzK/1/9LdK0hehqcWc83Qi?=
 =?us-ascii?Q?UYWpp9W2EOZ4TcWKcOFX6v9AA2XmUHbCP8XzN9IksWTpUTgu2yfHHeSufWqC?=
 =?us-ascii?Q?wciREu/1+mX2TdHqiENSrcy7vWZH6pct5rz8FeYBA5fzIem3k0GYoiGOkivr?=
 =?us-ascii?Q?OgqKoZYOcIYqOBEQwdxTv5S2erQdjuzXzNVPQMcJbcH+Vev/eBXgCgG6A9TT?=
 =?us-ascii?Q?IcuPqpqAVvFmTSkYe+Xn3Bl5EhU8opkkolZFNsuTlw6WR1eE0TSGdvzGwvPO?=
 =?us-ascii?Q?JjgfnQ2Nu1P4VNwTtmvm5yBgsh/NAdwLWfAb4udaYu7BlxsdtArNnT7K+l6X?=
 =?us-ascii?Q?wpWc1OKtagr6my1ddFTAbB1bnPP9TbeZATXIWAzh/I14/DjVXmWgm3dyKve2?=
 =?us-ascii?Q?IZQNJ0cM9QRn2kfr7jD/+G391pTndO5+DuGuPmelJp6u4gHcZIe0HoTProzl?=
 =?us-ascii?Q?DvRehQRaQNrTc1PFpBUH5wXxHYsFQY6QzReyJsW7ObeMTzV3W+YcS8ODSMt4?=
 =?us-ascii?Q?nXUmwABUd5zdyJU4TNipSJUYXbM+bwTDN9wDXTsy8TvWOmJWaYgt0XMzHKz5?=
 =?us-ascii?Q?yC77yaiw+CxpM+4/q43LtmUlW8pMLi06viXwrBXp4231Mec7YrI4TfFvrOwC?=
 =?us-ascii?Q?r/45ZX039Ka7XFBFYdQgnqklUUTHIiE7zTD16EvEZ5Fw9gmHDlKwAoOWVVfP?=
 =?us-ascii?Q?SdpgTBGBYiABs0LHfErZnNSs+n42HP+yxO3LMqbyeNcL60oqY9RjEYr/QRit?=
 =?us-ascii?Q?FrWsIB6l3mOSAr6DilBrx3NSbNxeuE45ZucdjSmnsgtbPg7l/mFNUaCvVe7U?=
 =?us-ascii?Q?DPPYlp2Z+/LkOdfmVUJSFMqzdnKTNYd/p39XfzXjdawpv8+qOZN4apIv08PH?=
 =?us-ascii?Q?EcZLnQVljkh2xXDQQ8uDxbnOUqKbq7tLww4ZIBtZTRwkUXgKoHavksfKNjKc?=
 =?us-ascii?Q?p3o2BuOz8I/eRzfKhp+q+FJcJN2iv9pSQGvI0XJhrZSoKiC6NVx8bzfgnEdO?=
 =?us-ascii?Q?RInIfVL25Mza+8l8IpnOq7kMtac61X8NA/7Vi5F1zWHzh2ojQkLFEaoADqp6?=
 =?us-ascii?Q?Ig7O2ylO8/XBNEtUpTxZ8SOFOXF7PcdkSViZ4H8al4S7mvacgAEQ365iO9xN?=
 =?us-ascii?Q?q9aDMbj/N5K/Mj5+yHRp1WenePjiffhXQG2uGSf2zg840YeGr0HHxo7jFzTW?=
 =?us-ascii?Q?VDF6a/MAWh0sxd4ry5db7ZFkaO59TFZcn6XNFmp7enI8joCIz5MBoWZTsXdx?=
 =?us-ascii?Q?1oewKkWwuLRJUFNkKoH/OMp9Mf4N+xMlBM7UuiqY6QfGqLu35tLA/zNWqSAd?=
 =?us-ascii?Q?Mgn2TcpkeyaX8PXb+4JpeNGjvZH1n68V8lMjMGrqtcp2P0bhBl5bjaG0qeRJ?=
 =?us-ascii?Q?JvNlCorLE1WeFTYwLM61ciOWBGyl107sE8vrnr+HXLBOUP+LM7Kr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b9c6c8f-8180-48f3-aceb-08df5bb0758c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:09:15.5179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xmNbvLvqXOj5Tli0QnI+3QbPW+boJSyD8lNKaPmXf73HfL5mNiJopNpyAsTacaA8K+bk2P8mvg5C0GcOgLBDLgp174YbZiTX+U6kO9Nv32EJWAf9zXvLu/j3m8tvNycV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7363

On Wed, Dec 16, 2026 at 02:54:55PM +0530, Manikandan Muralidharan wrote:
> Set the QUEUE_THLD_CTRL response buffer threshold to 0 in the match data
> of the AMD AMDI5017 and Microchip SAMA7D65 controllers and program it
> from __hci_pio_init(), instead of clearing it after the PIO init with
> amd_set_resp_buf_thld() under HCI_QUIRK_RESP_BUF_THLD.
>
> Both controllers count RESP_BUF_THLD as N+1 entries, so a threshold of 1
> delays the response interrupt until two responses are queued.
>
> amd_set_resp_buf_thld() clears the field only in the register and not in
> the cached copy pio->reg_queue_thresh, which hci_pio_set_ibi_thresh()
> writes back for an IBI segment of 8 or more payload bytes and sets the
> threshold back to 1. It also uses the absolute offset 0xD0, which is
> valid only when the PIO section starts at 0xC0.
>
> Remove HCI_QUIRK_RESP_BUF_THLD and amd_set_resp_buf_thld().
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master/mipi-i3c-hci/core.c       | 14 ++++----------
>  drivers/i3c/master/mipi-i3c-hci/hci.h        |  2 --
>  drivers/i3c/master/mipi-i3c-hci/hci_quirks.c | 11 -----------
>  3 files changed, 4 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
> index 9c8e45d220e2..0c8455a2751d 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
> @@ -186,10 +186,6 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
>  	if (ret)
>  		return ret;
>
> -	/* Set RESP_BUF_THLD to 0(n) to get 1(n+1) response */
> -	if (hci->quirks & HCI_QUIRK_RESP_BUF_THLD)
> -		amd_set_resp_buf_thld(hci);
> -
>  	scoped_guard(spinlock_irqsave, &hci->lock)
>  		hci->irq_inactive = false;
>
> @@ -1199,15 +1195,13 @@ static const struct i3c_hci_drvdata i3c_hci_default_drvdata = {
>  };
>
>  static const struct i3c_hci_drvdata mchp_sama7d65_drvdata = {
> -	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
> -		  HCI_QUIRK_RESP_BUF_THLD,
> -	.resp_buf_thld = 1,
> +	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING,
> +	.resp_buf_thld = 0,
>  };
>
>  static const struct i3c_hci_drvdata amd_i3c_drvdata = {
> -	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
> -		  HCI_QUIRK_RESP_BUF_THLD,
> -	.resp_buf_thld = 1,
> +	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING,
> +	.resp_buf_thld = 0,
>  };
>
>  static const struct i3c_hci_drvdata intel_lpss_drvdata = {
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
> index 7583fa0473dd..950a7b30d471 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
> @@ -181,7 +181,6 @@ struct i3c_hci_drvdata {
>  #define HCI_QUIRK_RAW_CCC	BIT(1)	/* CCC framing must be explicit */
>  #define HCI_QUIRK_PIO_MODE	BIT(2)  /* Set PIO mode for AMD platforms */
>  #define HCI_QUIRK_OD_PP_TIMING		BIT(3)  /* Set OD and PP timings for AMD platforms */
> -#define HCI_QUIRK_RESP_BUF_THLD		BIT(4)  /* Set resp buf thld to 0 for AMD platforms */
>  #define HCI_QUIRK_RPM_ALLOWED		BIT(5)  /* Runtime PM allowed */
>  #define HCI_QUIRK_RPM_IBI_ALLOWED	BIT(6)  /* IBI and Hot-Join allowed while runtime suspended */
>  #define HCI_QUIRK_RPM_PARENT_MANAGED	BIT(7)  /* Runtime PM managed by parent device */
> @@ -200,7 +199,6 @@ void mipi_i3c_hci_pio_reset(struct i3c_hci *hci);
>  void mipi_i3c_hci_pio_reset_all_queues(struct i3c_hci *hci);
>  void mipi_i3c_hci_dct_index_reset(struct i3c_hci *hci);
>  void amd_set_od_pp_timing(struct i3c_hci *hci);
> -void amd_set_resp_buf_thld(struct i3c_hci *hci);
>  int mchp_cfg_od_pp_timing(struct i3c_hci *hci);
>  void i3c_hci_sync_irq_inactive(struct i3c_hci *hci);
>  int i3c_hci_process_xfer(struct i3c_hci *hci, struct hci_xfer *xfer, int n);
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> index 646de0d9f5c5..6f981250ff94 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> @@ -17,8 +17,6 @@
>  #define AMD_SCL_I3C_OD_TIMING          0x00cf00cf
>  #define AMD_SCL_I3C_PP_TIMING          0x00160016
>
> -#define QUEUE_THLD_CTRL                0xD0
> -
>  void amd_set_od_pp_timing(struct i3c_hci *hci)
>  {
>  	u32 data;
> @@ -30,12 +28,3 @@ void amd_set_od_pp_timing(struct i3c_hci *hci)
>  	data |= W0_MASK(18, 16);
>  	reg_write(HCI_SDA_HOLD_SWITCH_DLY_TIMING, data);
>  }
> -
> -void amd_set_resp_buf_thld(struct i3c_hci *hci)
> -{
> -	u32 data;
> -
> -	data = reg_read(QUEUE_THLD_CTRL);
> -	data = data & ~W0_MASK(15, 8);
> -	reg_write(QUEUE_THLD_CTRL, data);
> -}
> --
> 2.43.0
>
