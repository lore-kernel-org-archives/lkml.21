Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835127;
	b=1VW0f3XhXCAMj+Y/OhuF5kFCryiRXZT4o8UpMPBvmZc63Gc0DNbLJ6aLs9fOulvhCor6
	 PQp//hcyyS8N/vz/HHAnr0K7wg8I8FOu6ajYNr+k2zSJBkJwq0P4rRSkDF4Yf8a8VwJZd
	 Rgrsyo8aamcwJ5GZqvtHw9MLVZpHhO30Kr8wfssRXLXbFjBdbN92e29G1ImD7YGUnmaBj
	 8LzITUBV/UBWSTv25pRE6rzxvFMwujd03XEzG1XQezHXQG5SgL5KAf+EL/t6KVREZY13a
	 tB7+6ITXydrWP6AYsBsceZeCp/2KVY0aVGzMmZwVIzVafpNo0dEjBr9CxjB0567txiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835127;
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
	bh=OGtgDFQavXwwe8fSiAfX5VFWfgtrdN+s/Fcmsu3eOq8=;
	b=PqaGu6Cs3oQBuLDICc7p4UOExq98vLnZBZGgpdlfx7t/0B2GfIlqepim75tEtDCQevzy
	 itKbA+x+YQU73PNWJN7IP+i9t0nF8rMxPJ4KpQd9laVbUOIn1iDnzbXcF4tzD51/uA70/
	 TsvDcw6zmB96tgtDsvSG2A4hejZWvPoE0JjcRIYvwgu0MIr3UokgipFhmvqp+7dmhPQSh
	 fbBpgu13/ZcpxrMWVLc/YCp+jMAItczsgr5s+lmMjhNv7LCkz9EaUCGkfBwOZrsY6sADD
	 BGLsHviXvRZmLnbcJz190PBljidqPVvPAuZPpbNqQFdQTG/80MYeLCr9m+ji2VQ8MaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZYZJTO6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012053.outbound.protection.outlook.com [52.101.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25822606A31D;
	Wed,  9 Dec 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25822606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZYZJTO6C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUEL3KFGGfEEfx5XHUkaxVxX7nvTWtqd9I5NmkMnfwv37LAmjrNfgz5WjK7MVGmCR2IbEV6WqQMCzQNqEKaN09ifJVDm81NXZuAugq2lgga0JqRGa/UdR5xKA6INsa4F9GtUNeuaxXmw0rwborNlmQAbbDeox3DSd21vBevCxlXj4ed2s3ZKur9OLArAl8lDrjLdtwZQ/e0Jc3iCgfndInDRy1X3s1BNLcaJc6YiaZERwXhSh4PbHeoiUkcczDp9AOf/1G+WqYIsNXltUBoH+phmBdeDSaGVUyW0qN5uggnl0gxpmqgbh32cSTNnt/MA2CTvjIFkgG9Z2cw8dCosuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OGtgDFQavXwwe8fSiAfX5VFWfgtrdN+s/Fcmsu3eOq8=;
 b=Rr4EliyPXZg6SczKtWb4Op+FiX1XiITi95pkRNCXWve3kiDpNcvM3ZWPvOEtfB7k5cblYDNVOVwG+c5ZfqgJLx08yHmSmt1i9vFxRmkFgE8m1T8gC+xaXzYrMD8XT5JA7Xevte/nkSaXjhZ20m7f1fyMEeO0csvCRF/484y1Jb2ab107FKTJTCTExA/oI4F1KYKSD+wm1cqZWDVX6pYuZiqMKB2HLuURDwm9WU+UBmC0h6cx5xkug5pQDYYDCUVpcGzNEFfumTEhyHvSx/W2pCvgJFXMc6YLNAuOzRJc3WZATkyvbFv8pZdeWv05K2De5HCVZn6y1T2yweKkQtHSTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OGtgDFQavXwwe8fSiAfX5VFWfgtrdN+s/Fcmsu3eOq8=;
 b=ZYZJTO6CzTHUpILZQqABgM2Sem+xJ9NIiwGHGQoI64PFILUGMBCNq3M2dcH0DwhkpCQ8vFWdZH5x7SQPuw+3fla65DvBpA52jrJk63McXA4A2dkqpeGQ8WPGn7Zi21ilu+TNOFmKOuoopO3u0iMH6kb3HhwQU/C8DzdxNiDoUAMbBN9hJOv25pC+8ISkbykL8fNNLScx6gyrFyZ3+yA9ZRCzsGF5oybDqtJemghBAorCvVX05PHJwDKeMhm7VtuiLqEKMfBjPsOXcumvygamoY+k+NbbCRwfpFKyYFsIuLN1X7s0kfpxv2752OEY/KLy8XIza8ZRbi/TK+Ek04LL+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB12033.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 16:52:04 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:52:04 +0000
Date: Wed, 9 Dec 2026 11:51:50 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Asutosh Pathak <asutosh.pathak@linux.intel.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jorge Marques <jorge.marques@analog.com>,
	=?utf-8?Q?Przemys=C5=82aw?= Gaj <pgaj@cadence.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v6 1/4] i3c: use actual_len for read transfers
Message-ID: <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-2-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208002704.2542659-2-samagazaryan@google.com>
X-ClientProxiedBy: PH7PR17CA0027.namprd17.prod.outlook.com
 (2603:10b6:510:323::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB12033:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4cf5d7d0-98ae-4f95-9df2-116025a182b0
request-id: 34349bc5-e4ed-4570-d5ba-08df5614c05a
X-MS-Office365-Filtering-Correlation-Id: 34349bc5-e4ed-4570-d5ba-08df5614c05a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|19092799006|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261022105027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261022115727099003|261026140227099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	HCsH9WyrKnBMeeWJNASdQJk2bjFkpRV0jXSS7HsFQsKFBvN2RAgNFoRLMlXx64XI5WMQDZNYS381iejt9n5nV9RxjkZ0XMpg/uWaVAaRpU7G9FbQarc/fkjsLyX89fTHY33MA+//pQFMFGB/Sd0Rmv1TVSNSypZivviHiUMIjF9OUgBfuBkt58ZxVcPRMXkezh7Wjs0nxnWcngdM4ieH3hhL7Q3VeV3CqUc8D8Bx8Jpb/yB5bU3MHtScocZBiuDHLjc/WQQMZvVLDWvrQU33JLrN/s+/3lIBdQSUicFD0+EH5+Wwjl7AF9gqFyn3DycBB74DzVw9z+usjgnsAPLqPp84eVrpLlqzMDvboisy/L8ZXrpeJv2tLWGmNGoqv7I4bYNIhxR6aXn/a/QPtq1EcuZhKOhmGOMyR/ANLvaMYIYHlWVHELjHBwAwzX237pQT7hBOCvyVQbPpmpNph7n+e3iFhjEZnnu2qXmYDscyRuEk3lb825vFRaFbmoTR9uC/zYGExAEh/yBezg+7vBG7T/jqsLDTigYFQiK299AD/NuGmlGfopP4uoadVlISR3cq5QUVOkrKbtoLmo9YmuyrP5Susy8RoBP3cOONpNrXE+2F33cM9FoUcJAS9vg3uGKh8Tal6I7HNVRSlomhTsf/1iZjlM74a7au1KTYAomKQCM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(19092799006)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022115727099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IKrKPHP3dCvsCqi0B3hUg/o9F1rnmpBt1W+lKUV+Feh+ATa0EXBx4+6VCUgc?=
 =?us-ascii?Q?e18JK+tQq2led+UkNSPM8tZqiBdsiqzFqE88ja2QiUpcZR73S3CQKrwMH4Dt?=
 =?us-ascii?Q?z3RV6kCVrvUhUD/PMBR5MCWjQcO5CKGJGII9jFDKz8aRxXhWCGT0NkbCNIlt?=
 =?us-ascii?Q?vxik5C2CBsj94uGFVjWkoMUGQ2Wepmwi6bUskyoxgbGcC5C9Ysuu+O0a4EhD?=
 =?us-ascii?Q?YOVZnaaycSV0w2mpX7iG3zwE2WD52zlLt7SCzGuwawIrwK2J7oU2+XgsWO2T?=
 =?us-ascii?Q?nuPzVGZMWHVDwWaD++OUiU85npMRxTkiYtyoQR8cfjbinDSHS/G7t4P8ZAlV?=
 =?us-ascii?Q?6m9HrWBOk2kpNOvp4trb/8jKcFTLutDH3ze3eERv4yqQeTwKuD54veTIhuE9?=
 =?us-ascii?Q?uP9yArqOfcoangRVPxpZpVcgU4gRk6qE2SLBINttjkp3UqMw+9viIDPhxpcE?=
 =?us-ascii?Q?RHMk5Aity9Ft4Or9+UtQjSgB/p3eD+HhYi8UbfEyyOxtEGwEfrKuHPuO3FiF?=
 =?us-ascii?Q?d+zWMnC4h8p5KzUPuBjPt8YsGEAt71gcoQzP5TuPEcikfMIRoAoy/mwgZbxw?=
 =?us-ascii?Q?NEXC8DZDL+Nl3f7v+t/2CkhF0vgxMaZ+6kgTgqIYjq2Bmiga5b4tZB0hd+M8?=
 =?us-ascii?Q?XxTaAkgxWp0h3ON3TC5Mhe+YmuNIXJFfmZVR7pDuEJMSTmOaQvCybyOkmQZD?=
 =?us-ascii?Q?qskT6ZEssFRFb5GCV/0vvWYo4SrVE0QKTXsHMxoDoW97j4a0+BmImPfBP6xt?=
 =?us-ascii?Q?PaP+S9EhRvxvbMzOxG0zBEPdHj42Vca9augY5gawdRXCPn8RKhKDUcizWweU?=
 =?us-ascii?Q?VlSeY7tGrTK/6qnsGoh9LiziXKMsmQ0o8oLliZWus9J38HgT74hhoVscf0As?=
 =?us-ascii?Q?qntREOBxIUuEKi+Oct2v9I0mdqa0/6iqFv+sAQZloWMmX+u0J2KW1RU8t7in?=
 =?us-ascii?Q?QX8444rSo8OiZ61Cc7FUY1hu3EpNLQ8NoAkPjakNVSXuuL3O0lxgGnPUdGsQ?=
 =?us-ascii?Q?dSwaeyXi+wbN2h8aW67s/3RYCTlzrBo6uM6Bnd1pvgMtLg+MYgUdzo0JJPmG?=
 =?us-ascii?Q?GvueNZk2Fey19dmmDcMUCoyRbgd0CUgh+gK86Qo5jxJoiKfsoFsXCGmXzpg9?=
 =?us-ascii?Q?eAukv+oUYTD7mojNxUOQrxlYATQ+f/TFa+z148CwNo/YNQFOXiNjZ5isrnd5?=
 =?us-ascii?Q?ZlPB27N++20xO3/BzmCuNNtDnssmNitnRJDe9740KSgvT+MSUGmBoVpM2WmQ?=
 =?us-ascii?Q?KKGqahKAYbbDi12amhWApI7w36aGdPtBd3wl+78aIsZGuRcYdSBqNuhAD5cc?=
 =?us-ascii?Q?IZOCgzdAY2669eotOT3vUxBxF1BYczOdczfWsyUjohJbrEUTxizA7tWy8zuL?=
 =?us-ascii?Q?Iivplom0elp0caLhV21qzJltzrb9PjsclpOQAJmezqz9lrgfj1zkbe5L6aVA?=
 =?us-ascii?Q?smqE3H0LJCOGN3TOiBAMtiWEFgrQ3k7fHuq6cV+MP9X/spLbaOYH7xkqMCNL?=
 =?us-ascii?Q?3nAvS96EGgMtPeVs0oYdmzvQAYBHjzGuUFjswAnq2QuK+UwetryHGBhMK0Iv?=
 =?us-ascii?Q?Ym9/XL3F9zdnPHXw8lW49JneJ0r5X9dZ4nJW9ugGKWf48zkHac38uqyOV68E?=
 =?us-ascii?Q?VRjTjwLcSNi+3QWsNOZXdCpyeuQ3KFYQ4prqpIbZkDLsaeactgvJxc+NAvkG?=
 =?us-ascii?Q?Q3UJymxu86L5b8azLn81CBbszNYMBZSMWlCpp6FX6+WcVYI+s/ZR93HJ3WHy?=
 =?us-ascii?Q?zlP2icYcPdZJg+zBiwCU2smQKHFzaES/8SLvmEbhHHiAzvIiXa6C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34349bc5-e4ed-4570-d5ba-08df5614c05a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:52:03.7633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 41617fqwMNH3cyhUzvKvV6kQVesbGf0VnNinXEj4a741SL3YvfaPsAptoh3DjrlzOqeNnAFryaOirIAU6p0eAt0bWogj1PnyK8Tw6uMstK/eXXZu2Ss97fuJWn6edDqo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB12033

On Tue, Dec 08, 2026 at 12:27:01AM +0000, Sam Agazaryan wrote:
> I3C controller drivers report the length of a read in two different
> ways. The amd and svc drivers set i3c_xfer.actual_len to the number of
> bytes received, while the dw and mipi-i3c-hci drivers overwrite
> i3c_xfer.len with it and leave actual_len at 0. The adi, cdns and
> renesas drivers report neither. A target can end a read early, so a
> device driver cannot tell how many bytes it returned without knowing
> which controller it sits behind.
>
> mctp-i3c relies on the dw and mipi-i3c-hci behavior: it reads len after
> the transfer. On the other controllers it treats every read as
> MRL-sized and fails the PEC check on shorter packets.
>
> Make actual_len the one way to report the received length:
> - Clarify in <linux/i3c/device.h> that actual_len is the number of
>   bytes received on a read, valid only if the transfer succeeded.
> - Make the adi, cdns, dw, mipi-i3c-hci and renesas drivers set
>   actual_len on reads and leave len unchanged. The renesas driver
>   returns 0 even when a transfer fails, so it sets actual_len only
>   for reads that completed without an error.
> - In i3c_dev_do_xfers_locked(), zero actual_len before the transfer
>   and clamp it to len afterwards. It is then 0 for writes and when
>   the controller driver returns an error, and a misbehaving
>   controller driver cannot make callers read past their buffers.
> - Make mctp-i3c use actual_len.
>
> The mctp-i3c change has to be in the same patch as the dw and
> mipi-i3c-hci changes: with only one side applied, mctp-i3c would read
> the wrong length on those controllers.
>
> The i3cdev driver added later in this series relies on this to report
> how many bytes a target returned, both from read() and in the
> actual_len field of I3C_IOC_XFER.
>
> Fixes: e5e3df06ac98 ("i3c: add actual_len in i3c_priv_xfer")
> Co-developed-by: Meagan Lloyd <meaganlloyd@linux.microsoft.com>
> Signed-off-by: Meagan Lloyd <meaganlloyd@linux.microsoft.com>
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
...
> diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
> index cb3374e4f9fa..22f51df69cb6 100644
> --- a/include/linux/i3c/device.h
> +++ b/include/linux/i3c/device.h
> @@ -59,7 +59,9 @@ enum i3c_xfer_mode {
>   * @rnw: encodes the transfer direction. true for a read, false for a write
>   * @cmd: Read/Write command in HDR mode, read: 0x80 - 0xff, write: 0x00 - 0x7f
>   * @len: transfer length in bytes of the transfer
> - * @actual_len: actual length in bytes are transferred by the controller
> + * @actual_len: number of bytes received on a read, valid only if the
> + *		transfer succeeded. Set by the controller driver and clamped
> + *		to @len by the core; 0 for a write

0 for write is not what expected, suppose it should be the same as len for
SDR. after support HDR, some target may reject some data, which may less
than len.

Frank

>   * @data: input/output buffer
>   * @data.in: input buffer. Must point to a DMA-able buffer
>   * @data.out: output buffer. Must point to a DMA-able buffer
> --
> 2.56.1.987.g2ec0ab4260-goog
>
