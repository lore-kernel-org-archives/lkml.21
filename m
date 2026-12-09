Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836484;
	b=R3in+lLw3H8qJ6ih1ChJ08AjtYkRIv0pplS4jfibZcMQiQzqu9G8SwvMr6ifY/wRAejS
	 m7rc0Q/wo3kDSiQPWMjp+IsdKQ0RIvzGgRTfkZ4CQuVozp1Aoc9sq5/WUXnzqRydXIXmN
	 3wTJGwaGnRtcTODvzb3PffXtv57fmhEXq0xooRGOBIqxwTTcMaYEpbqUsfA3XPPrvP8uS
	 hVNsC8BlhwHV6IRYTdE/KXsNdfyb7vPVscbcs2K1CQnjH75CUDpjdWOj/+liIhAz0ykd+
	 FtctPAFaHrURjiwjDueQwUFMPnFFL7KbVPIh3V1+5UvjsgQktptkcheH6seUCXF4VPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836484;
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
	bh=fYB+ZCQWeq5jjRqJfmqb9V2STE8m0i5t4nsy4IlD088=;
	b=sNb4RiWu9ttDYpiBj2it268ndkc/lagh/2AUBzuzvsE/84UpBTipAIoqwgKFWathh29U
	 6fr1vmZJeUBplBFCUkQRc2uP+pVfdgOvW5PHcrv0sNEU/34mruEt4gDqy8GMDgHVuZ3re
	 wENhbFA6iTYw0jFWxDd3B+5zsTNrjcncdoSaNc5Bk/oQgBuHh2HKPts/LocaCTW82MHnb
	 yvE4STzUl9lUJNnZ8qouI/toKtzkXY1ESEn97bTNJXIoYRh5Q86Qq19PlH9hmhbQYAZHl
	 NuXsdBJZxyD0OVxVNykD87hK2kBIpJs1//b3z1hxwIQHHcv2vrkWQu6UPjbJsIgmIVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tKr772o8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.13
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013013.outbound.protection.outlook.com [40.107.162.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACF6606A31D;
	Wed,  9 Dec 2026 17:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tKr772o8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iq+0t5nMJasFmRp8XChnBiNiQxGt/ZlP8HnxXEAtpOk4av4ewbrHuM/HiDjhiPU2wb7YtXTUjG34NV6F6S/AplQoQ/TDchLU73xQSwv+THhN481fjpLeF9IRv8IuiiJAZksdKU6fe1OTlLWdMrZq4lpFRKZDDZmAOTotpME7O9wY9g43ySE+pn7yIms/E6ozeadxyimfZEOmth2wgIdm4VSxrbNslOJp2wDigH6MGeNAZg0eLM5+IqIXHSZbZVBDqIcd/4X3Yw9fCbANvTT0Cl6uF4ZGKAnYa+ueT/gsw4ZZVx9SdShmUVvcFqw1bCxJJb6QDKbZtFQcowZLEv4mZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fYB+ZCQWeq5jjRqJfmqb9V2STE8m0i5t4nsy4IlD088=;
 b=dHCIzdkbgtyoQ7rIvbJ5RIhP9UJpHsPhscjEuLYlf4ei6YJJcxUTyDO/k+e3HDoRHLz19plIfabs1JhUH4QQJtPiuPvxuhJW5Fwo/Bzp08ZkSdO/UsdWuVTxUQG/p0bEq/o1rsQckCltzQYyVD0pyxlGQJhA5HS94Z008fYq/7z2z1Jl6O0uH2GrNAGkYfUtPmRB4BmfG8kt1fH7vbo6EoGWMPU/sYOB6Pn0VrtVpq9saR1UJX+lrLuDkoMxz3lkhMgAWKNCGJeT7ZnCZZd1Qj5PryNiFnxDWWiPbPJGAowem144ZflUaR386HPMkredLUNH12hZZqpa7RqEIA5vTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fYB+ZCQWeq5jjRqJfmqb9V2STE8m0i5t4nsy4IlD088=;
 b=tKr772o8AOXl/Wd61LzqCZusZry9o96ULb1JGTrDSh2v+zj82/yZwhdwx2pA6i0e+XFH5nF35NgUTfh+LpC+Z8SnT0PH/lbytVXohkfN9VQgg2Gyv5AgEyQrPIFeTP9Nvyq2fEPQXc91Ew8f4ARsqvyxxKNNVaAmN4nbvdS/NzQe5eyE8yIz0fvELGRcdHKIzj6/FvCkbljdjyQbLvj8hKpLV10ciuMcYtkQj8cc85YTdZoFlQ9rTcx6+TCUQYAJuyUePwz9p9IhUaQHGX3UlhRe1F3vr5+HM0jLIVVHpXvJr9YpXC+kB9eXIKGtsefpIZC90aJWR11+st3rPwK9yA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB222903.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 17:14:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:14:39 +0000
Date: Wed, 9 Dec 2026 12:14:30 -0500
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
Subject: Re: [PATCH v6 4/4] tools: i3c: add i3ctransfer utility
Message-ID: <axmMdp6BGCUEvXMy@lizhi-Precision-Tower-5810>
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-5-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208002704.2542659-5-samagazaryan@google.com>
X-ClientProxiedBy: CPH1EPF00000542.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::651) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB222903:EE_
X-MS-PublicTrafficType: Email
client-request-id: d50951cb-708f-4f03-abd5-fead29a14d83
request-id: 33e813e7-1f53-445f-7fd4-08df5617e84c
X-MS-Office365-Filtering-Correlation-Id: 33e813e7-1f53-445f-7fd4-08df5617e84c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|19092799006|23010399003|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261022105027099003|261009221727099003|261009221227099003|261022115727099003|261102123227099003|261102130727099003|261009223027099003|261009220027099003|261009223327099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	2Kd92Keq52wWHv1Vbv9UB9iUEAwDVMqJYD8Hscw6MUadI8DIZpwjUZ/iTbqvtUCJvyn1V8IENNtZqhndo7nzTuX0loM7ycGCtbe4vAq1/lotbxeoqd7YH6XqrZxPA0rg1mtaIU43X4ZyGYH6KLryL4jV3FkT1QuXZjyMapFY7GbG9a4pytt8lU0itzeQGUEwUIFUbHWwblqEHDXHS/KeVhzpM3oj2NoFLy9qHCwmxOF9Gphs2/lZrZh59pTT8sF+q6sCQ2p0SdAmFZdVm2GfpcWHiG21ZWyLYanRyvlVhasoM/e6lCElR5hBTi6XXKvJ1ECk70bcQYYvJPtPxXXELKoVH5Q1U4EEHyCgaqkCsLXJYbof+qub26Fw2A3SOd46faK/Hxh/UJm4GXIP8BxAmblGYz4Gy5qYi/R4zBCfj2wuk5O9ct5u3/pG7v24/kav7WkE/myXdZLnG4+hgPpqlHeRKhyqyHb18kNGIhsWj6L4ns+EYc9Gu52f1eaMUfv7krwbs1pyGesbu1mt21A6SXtJJcIwlkrBHLkCDmS/Rx2ADunXFuKrTdDEVwdLhjhjkvGoVttwTcdUSFmH6GIRQsEFhjgvYKhbaSIsLi1M/de4L9v6Ww9zpxfb2QRHx5ySSosEjsLP4j9/esiPEcDGZtp0hnuOF2nLbkobPsfbFas=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(19092799006)(23010399003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261022105027099003)(261009221727099003)(261009221227099003)(261022115727099003)(261102123227099003)(261102130727099003)(261009223027099003)(261009220027099003)(261009223327099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YYVvObOxRkFT0bHtVvFzkcsDeBfWDVtVbbyoqH1EgOOTXy8aNwILcIqd4ZNY?=
 =?us-ascii?Q?Z2mtowRwRk3cltJ42Rq4JPf9zqjXQOwp8DOIcl4tgAqvzU9KbiGxBpY1aBbO?=
 =?us-ascii?Q?6Nv6ZAg8hv82eoPLB3o4eqlmyTw8vVjIvEl2x+sXlQi+bE6cBFZPl17zIyoH?=
 =?us-ascii?Q?ehKwiW6EXtyRJEPRrqsZauXbE1BMUlOJ7I19JC9DNd7E0GEuKwRT+A/JxlMz?=
 =?us-ascii?Q?2xpRmagMZLyQws5gUY5/t+isumiIvBUSbk2zU42y0kR/g3FSrDHftFmoXEkp?=
 =?us-ascii?Q?b3y1FoMaL+rAKnKyv1CF5D6NCToLshTOmlpyQ9rUvQwc56AIZwUIM0KsQ5xt?=
 =?us-ascii?Q?/7/P9cSeWHjB0RvX8MDeVJbcLCIL4o5BK+jt3P/D1uBQUIR7GoKHsFlo48Ow?=
 =?us-ascii?Q?ljyGBt3W5xTqTXXdEKHtRju+V/kdJReafy6TEkpPPv43Gd3NZJZ9cE3M3h6A?=
 =?us-ascii?Q?Qz9h1Momxv/fq+dPu4TAjjLoc109wagjWWA2702XY1qfr9U/WAesUW9vpC6E?=
 =?us-ascii?Q?AeVW1t51OsMG/Hpi73YMm2IFlDKAjaz926J5ENNHVr3AccGHOGF3gGvKtclP?=
 =?us-ascii?Q?IajUy8tFUDxGg282FsdQ7ejFdBCQk4V6qPVPjB786slJdccibGaX4vxrWNqD?=
 =?us-ascii?Q?eD9bxZHsAISXQ1glEpiYyQKZ59HfTg11SKONy3dIgmiyV9nMErnv0eJIZlqx?=
 =?us-ascii?Q?XnSmw388SSpURmh08hfU9Z+IxD7R89McvnwwEAlvnYoIrCai/TaqLmScGKat?=
 =?us-ascii?Q?eI+AEzzFcZi8jzbFTjAax+OvxWSot8X2O3asrvHEsT5ToqA8HSahYIAJY5Gq?=
 =?us-ascii?Q?Hd6a1QWaqLIQmIQU5n76lSZ1hl3d4VHel/8vgKK7+lwlSf1nNzwHMmpRsNmz?=
 =?us-ascii?Q?Sq7WtbO7JQUPsxj8ff0uxoqJ7ello6ozAdiTUVelfERbAuU+NiLX6/JP7nnY?=
 =?us-ascii?Q?kUyJP/UKf9hlQFKSXo2yr0GebY79FXLlgN19ru1XG95rQ5pMLOw62m9BRlgH?=
 =?us-ascii?Q?TEsKIlWgjgRqYX4LSFNXKjo71cgECU0tO//dELvIAK+NTwJxfoF5vAWE4FLe?=
 =?us-ascii?Q?r8slaErLP7HKSlX8OaJR6+X7U4/U43wvzNNlUXS8rbt7Qxym2rVBhcdYEKtA?=
 =?us-ascii?Q?h9fgiRlLFfTVlswbHSqmAfAH3CbtNrbIpfDGBdlD52+E6WT7/NIaV2QLoEx2?=
 =?us-ascii?Q?X8lClQle6oJ/v8K9p+r/4nmvRLWsevi1JEKGsFLGU6yprwSOonFzHwSHrCOS?=
 =?us-ascii?Q?1iAi+y+ReDdDClOsXRKKbKW34DKniHdr1RMS8EpgiYGtwmTDRLqiFUq+EUpy?=
 =?us-ascii?Q?HxxYsE5QLluHIInK+yt/HXnnW74xqnx2P9YE9NrGzXoIYLTJPqVy1AAuTZor?=
 =?us-ascii?Q?UZYW20XGI8G3Vx+H67S0MiIeVCZPBVarSVEPhtTDZBJaHcXcVYSwqTo4SQyh?=
 =?us-ascii?Q?hQ3bnfbrr9vSSA485FJI362B9/mN1eUMr+CX0v6jRD/z9FJjWRlDEBoHOLcy?=
 =?us-ascii?Q?4ONeRDJTaotFpeMvThkMJxvyku75Ot6KDB8oh0oPBUdqo23y+14qIMIEXLhk?=
 =?us-ascii?Q?ocptrLtCcMrZZzYR7F2P1s2NLjdcbcmCXKyTcSGazGIAPVES4VTU6wDRjaEp?=
 =?us-ascii?Q?pk8DMAmL0xDNhGhnGlv0Ea63PQXOqKTTUpVC4hEZAFISU2Fhz/9YrR8XjTAD?=
 =?us-ascii?Q?RPH/iHJeurzjeGDPUykMA5plks8SQyjFhSsYkKvgiRbVqfFN9IyX4i/3ltpi?=
 =?us-ascii?Q?2zGi1oBuTFHtLv+PfiCTED7sncrPAAky46hfjxnyNaQqVI5Lr59D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33e813e7-1f53-445f-7fd4-08df5617e84c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:14:39.2871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EoZZ1Kh5W4luJsUouePALX5G3b8BX3Pg2gR6iJ+HJ9M+2abuPvIH4IJLdygyEDEd6bKsVrNxYujoee7OaffEJ0PeIrj2e7g5f2DNN367IYkVqLZ9TXm5k1dp0+gaKo+L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB222903

On Tue, Dec 08, 2026 at 12:27:04AM +0000, Sam Agazaryan wrote:
> Add the i3ctransfer userspace utility to tools/i3c/ for testing and
> interacting with I3C target devices via /dev/bus/i3c/* character
> devices.
>
> Based on the i3ctransfer tool from i3c-tools by Vitor Soares, updated
> for the unified I3C_IOC_XFER UAPI (struct i3c_ioc_xfer) and
> I3C_IOC_GET_CAPS:
>   - Supports SDR and HDR (HDR-DDR, HDR-TSP, HDR-TSL) transfer modes
>     via -m/--mode and -c/--command options.
>   - Reports actual_len bytes received on read transfers.
>   - Queries and prints device capabilities via -C/--caps.
>
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  MAINTAINERS             |   1 +
>  tools/Makefile          |  13 +-
>  tools/i3c/.gitignore    |   3 +
>  tools/i3c/Build         |   1 +
>  tools/i3c/Makefile      |  58 ++++++
>  tools/i3c/i3ctransfer.c | 385 ++++++++++++++++++++++++++++++++++++++++
>  6 files changed, 455 insertions(+), 6 deletions(-)
>  create mode 100644 tools/i3c/.gitignore
>  create mode 100644 tools/i3c/Build
>  create mode 100644 tools/i3c/Makefile
>  create mode 100644 tools/i3c/i3ctransfer.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 7eb9d7cd86d5..3305808521f5 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12726,6 +12726,7 @@ F:	drivers/i3c/
>  F:	include/dt-bindings/i3c/
>  F:	include/linux/i3c/
>  F:	include/uapi/linux/i3c/
> +F:	tools/i3c/
>
>  IBM Operation Panel Input Driver
>  M:	Eddie James <eajames@linux.ibm.com>
> diff --git a/tools/Makefile b/tools/Makefile
> index cb40961a740f..7c17e7555fd7 100644
> --- a/tools/Makefile
> +++ b/tools/Makefile
> @@ -20,6 +20,7 @@ help:
>  	@echo '  freefall               - laptop accelerometer program for disk protection'
>  	@echo '  gpio                   - GPIO tools'
>  	@echo '  hv                     - tools used when in Hyper-V clients'
> +	@echo '  i3c                    - I3C tools'
>  	@echo '  iio                    - IIO tools'
>  	@echo '  intel-speed-select     - Intel Speed Select tool'
>  	@echo '  kvm_stat               - top-like utility for displaying kvm statistics'
> @@ -70,7 +71,7 @@ acpi: FORCE
>  cpupower: FORCE
>  	$(call descend,power/$@)
>
> -counter dma firewire hv guest bootconfig spi usb virtio mm bpf iio gpio objtool leds wmi firmware debugging tracing: FORCE
> +counter dma firewire hv guest bootconfig spi usb virtio mm bpf i3c iio gpio objtool leds wmi firmware debugging tracing: FORCE
>  	$(call descend,$@)
>
>  bpf/%: FORCE
> @@ -126,7 +127,7 @@ ynl: FORCE
>  all: acpi counter cpupower dma gpio hv firewire \
>  		perf selftests bootconfig spi turbostat usb \
>  		virtio mm bpf x86_energy_perf_policy \
> -		tmon freefall iio objtool kvm_stat wmi \
> +		tmon freefall i3c iio objtool kvm_stat wmi \
>  		debugging tracing thermal thermometer thermal-engine ynl
>
>  acpi_install:
> @@ -135,7 +136,7 @@ acpi_install:
>  cpupower_install:
>  	$(call descend,power/$(@:_install=),install)
>
> -counter_install dma_install firewire_install gpio_install hv_install iio_install perf_install bootconfig_install spi_install usb_install virtio_install mm_install bpf_install objtool_install wmi_install debugging_install tracing_install:
> +counter_install dma_install firewire_install gpio_install hv_install i3c_install iio_install perf_install bootconfig_install spi_install usb_install virtio_install mm_install bpf_install objtool_install wmi_install debugging_install tracing_install:
>  	$(call descend,$(@:_install=),install)
>
>  selftests_install:
> @@ -166,7 +167,7 @@ ynl_install:
>  	$(call descend,net/$(@:_install=),install)
>
>  install: acpi_install counter_install cpupower_install dma_install gpio_install \
> -		hv_install firewire_install iio_install \
> +		hv_install firewire_install i3c_install iio_install \
>  		perf_install selftests_install turbostat_install usb_install \
>  		virtio_install mm_install bpf_install x86_energy_perf_policy_install \
>  		tmon_install freefall_install objtool_install kvm_stat_install \
> @@ -179,7 +180,7 @@ acpi_clean:
>  cpupower_clean:
>  	$(call descend,power/cpupower,clean)
>
> -counter_clean dma_clean hv_clean firewire_clean bootconfig_clean spi_clean usb_clean virtio_clean mm_clean wmi_clean bpf_clean iio_clean gpio_clean objtool_clean leds_clean firmware_clean debugging_clean tracing_clean:
> +counter_clean dma_clean hv_clean firewire_clean bootconfig_clean spi_clean usb_clean virtio_clean mm_clean wmi_clean bpf_clean i3c_clean iio_clean gpio_clean objtool_clean leds_clean firmware_clean debugging_clean tracing_clean:
>  	$(call descend,$(@:_clean=),clean)
>
>  libapi_clean:
> @@ -227,7 +228,7 @@ ynl_clean:
>
>  clean: acpi_clean counter_clean cpupower_clean dma_clean hv_clean firewire_clean \
>  		perf_clean selftests_clean turbostat_clean bootconfig_clean spi_clean usb_clean virtio_clean \
> -		mm_clean bpf_clean iio_clean x86_energy_perf_policy_clean tmon_clean \
> +		mm_clean bpf_clean i3c_clean iio_clean x86_energy_perf_policy_clean tmon_clean \
>  		freefall_clean build_clean libbpf_clean libsubcmd_clean \
>  		gpio_clean objtool_clean leds_clean wmi_clean firmware_clean debugging_clean \
>  		intel-speed-select_clean tracing_clean thermal_clean thermometer_clean thermal-engine_clean \
> diff --git a/tools/i3c/.gitignore b/tools/i3c/.gitignore
> new file mode 100644
> index 000000000000..c915c062a04b
> --- /dev/null
> +++ b/tools/i3c/.gitignore
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +i3ctransfer
> +include/
> diff --git a/tools/i3c/Build b/tools/i3c/Build
> new file mode 100644
> index 000000000000..6a22328ad983
> --- /dev/null
> +++ b/tools/i3c/Build
> @@ -0,0 +1 @@
> +i3ctransfer-y += i3ctransfer.o
> diff --git a/tools/i3c/Makefile b/tools/i3c/Makefile
> new file mode 100644
> index 000000000000..104119516c64
> --- /dev/null
> +++ b/tools/i3c/Makefile
> @@ -0,0 +1,58 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +include ../scripts/Makefile.include
> +
> +bindir ?= /usr/bin
> +
> +ifeq ($(srctree),)
> +srctree := $(patsubst %/,%,$(dir $(CURDIR)))
> +srctree := $(patsubst %/,%,$(dir $(srctree)))
> +endif
> +
> +# Do not use make's built-in rules
> +# (this improves performance and avoids hard-to-debug behaviour);
> +MAKEFLAGS += -r
> +
> +override CFLAGS += -O2 -Wall -g -D_GNU_SOURCE -I$(OUTPUT)include
> +
> +ALL_TARGETS := i3ctransfer
> +ALL_PROGRAMS := $(patsubst %,$(OUTPUT)%,$(ALL_TARGETS))
> +
> +all: $(ALL_PROGRAMS)
> +
> +export srctree OUTPUT CC LD CFLAGS
> +include $(srctree)/tools/build/Makefile.include
> +
> +#
> +# We need the following to be outside of kernel tree
> +#
> +$(OUTPUT)include/linux/i3c: ../../include/uapi/linux/i3c
> +	mkdir -p $(OUTPUT)include/linux/i3c 2>&1 || true
> +	ln -sf $(CURDIR)/../../include/uapi/linux/i3c/i3cdev.h $@
> +
> +prepare: $(OUTPUT)include/linux/i3c
> +
> +#
> +# i3ctransfer
> +#
> +I3CTRANSFER_IN := $(OUTPUT)i3ctransfer-in.o
> +$(I3CTRANSFER_IN): prepare FORCE
> +	$(Q)$(MAKE) $(build)=i3ctransfer
> +$(OUTPUT)i3ctransfer: $(I3CTRANSFER_IN)
> +	$(QUIET_LINK)$(CC) $(CFLAGS) $(LDFLAGS) $< -o $@
> +
> +clean:
> +	rm -f $(ALL_PROGRAMS)
> +	rm -rf $(OUTPUT)include/
> +	find $(or $(OUTPUT),.) -name '*.o' -delete
> +	find $(or $(OUTPUT),.) -name '\.*.o.d' -delete
> +	find $(or $(OUTPUT),.) -name '\.*.o.cmd' -delete
> +
> +install: $(ALL_PROGRAMS)
> +	install -d -m 755 $(DESTDIR)$(bindir);		\
> +	for program in $(ALL_PROGRAMS); do		\
> +		install $$program $(DESTDIR)$(bindir);	\
> +	done
> +
> +FORCE:
> +
> +.PHONY: all install clean FORCE prepare
> diff --git a/tools/i3c/i3ctransfer.c b/tools/i3c/i3ctransfer.c
> new file mode 100644
> index 000000000000..a98348d0a649
> --- /dev/null
> +++ b/tools/i3c/i3ctransfer.c
> @@ -0,0 +1,385 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2019 Synopsys, Inc. and/or its affiliates.
> + * Copyright (c) 2026 Google LLC
> + *
> + * Author: Vitor Soares <vitor.soares@synopsys.com>
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <getopt.h>
> +#include <stdbool.h>
> +#include <stdint.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <unistd.h>
> +
> +#include <linux/i3c/i3cdev.h>
> +
> +#define VERSION "0.2"
> +
> +static const char *sopts = "d:m:c:r:w:Cvh";
> +static const struct option lopts[] = {
> +	{"device",		required_argument,	NULL,	'd' },
> +	{"mode",		required_argument,	NULL,	'm' },
> +	{"command",		required_argument,	NULL,	'c' },
> +	{"read",		required_argument,	NULL,	'r' },
> +	{"write",		required_argument,	NULL,	'w' },
> +	{"caps",		no_argument,		NULL,	'C' },
> +	{"help",		no_argument,		NULL,	'h' },
> +	{"version",		no_argument,		NULL,	'v' },
> +	{0, 0, 0, 0}
> +};
> +
> +static void print_usage(const char *name)
> +{
> +	fprintf(stderr, "usage: %s options...\n", name);
> +	fprintf(stderr, "  options:\n");
> +	fprintf(stderr, "    -d --device  <dev>    device to use.\n");
> +	fprintf(stderr,
> +		"    -m --mode    <mode>   sdr (default), hdr-ddr, hdr-tsp, hdr-tsl.\n");
> +	fprintf(stderr,
> +		"    -c --command <cmd>    HDR command byte (0x00-0x7f W, 0x80-0xff R).\n");
> +	fprintf(stderr, "    -r --read    <len>    read data length in bytes.\n");
> +	fprintf(stderr,
> +		"    -w --write   <block>  write comma-separated bytes (e.g. 0x01,0x02).\n");
> +	fprintf(stderr,
> +		"    -C --caps             query and print device capabilities.\n");
> +	fprintf(stderr, "    -h --help             output usage message and exit.\n");
> +	fprintf(stderr, "    -v --version          output version number and exit.\n");
> +}
> +
> +static int parse_mode(const char *arg, uint8_t *mode)
> +{
> +	char *endptr;
> +	long val;
> +
> +	if (!strcmp(arg, "sdr")) {
> +		*mode = I3C_SDR;
> +		return 0;
> +	}
> +	if (!strcmp(arg, "hdr-ddr") || !strcmp(arg, "ddr")) {
> +		*mode = I3C_HDR_DDR;
> +		return 0;
> +	}
> +	if (!strcmp(arg, "hdr-tsp") || !strcmp(arg, "tsp")) {
> +		*mode = I3C_HDR_TSP;
> +		return 0;
> +	}
> +	if (!strcmp(arg, "hdr-tsl") || !strcmp(arg, "tsl")) {
> +		*mode = I3C_HDR_TSL;
> +		return 0;
> +	}
> +
> +	val = strtol(arg, &endptr, 0);
> +	if (endptr != arg && *endptr == '\0' &&
> +	    (val == I3C_HDR_DDR ||
> +	     val == I3C_HDR_TSP ||
> +	     val == I3C_HDR_TSL ||
> +	     val == I3C_SDR)) {
> +		*mode = (uint8_t)val;
> +		return 0;
> +	}
> +
> +	fprintf(stderr, "Error: invalid transfer mode '%s'\n", arg);
> +	return -1;
> +}
> +
> +static int rx_args_to_xfer(struct i3c_ioc_xfer *xfer, char *arg,
> +			   uint8_t mode, int cmd)
> +{
> +	char *endptr;
> +	uint8_t *tmp;
> +	long len;
> +
> +	len = strtol(arg, &endptr, 0);
> +	if (endptr == arg || *endptr != '\0' || len <= 0 || len > UINT16_MAX) {
> +		fprintf(stderr, "Error: invalid read length '%s'\n", arg);
> +		return -1;
> +	}
> +
> +	if (mode == I3C_SDR) {
> +		xfer->direction = I3C_DEV_DIR_READ;
> +	} else {
> +		if (cmd < 0 || !(cmd & 0x80)) {
> +			fprintf(stderr,
> +				"Error: HDR read requires command (-c) in range 0x80..0xff\n");
> +			return -1;
> +		}
> +		xfer->cmd = (uint8_t)cmd;
> +	}
> +
> +	tmp = calloc(len, sizeof(uint8_t));
> +	if (!tmp)
> +		return -1;
> +
> +	xfer->mode = mode;
> +	xfer->len = (uint16_t)len;
> +	xfer->data = (uintptr_t)tmp;
> +
> +	return 0;
> +}
> +
> +static int w_args_to_xfer(struct i3c_ioc_xfer *xfer, char *arg,
> +			  uint8_t mode, int cmd)
> +{
> +	char *data_ptrs[256];
> +	int len, i = 0;
> +	char *p, *tok;
> +	uint8_t *tmp;
> +
> +	if (mode == I3C_SDR) {
> +		xfer->direction = I3C_DEV_DIR_WRITE;
> +	} else {
> +		if (cmd < 0 || (cmd & 0x80)) {
> +			fprintf(stderr,
> +				"Error: HDR write requires command (-c) in range 0x00..0x7f\n");
> +			return -1;
> +		}
> +		xfer->cmd = (uint8_t)cmd;
> +	}
> +
> +	if (!*arg) {
> +		fprintf(stderr, "Error: empty write data block\n");
> +		return -1;
> +	}
> +
> +	p = arg;
> +	while ((tok = strsep(&p, ",")) != NULL) {
> +		if (i >= 256) {
> +			fprintf(stderr,
> +				"Error: write data block exceeds 256 bytes\n");
> +			return -1;
> +		}
> +		data_ptrs[i++] = tok;
> +	}
> +
> +	tmp = calloc(i, sizeof(uint8_t));
> +	if (!tmp)
> +		return -1;
> +
> +	for (len = 0; len < i; len++) {
> +		char *endptr;
> +		long val = strtol(data_ptrs[len], &endptr, 0);
> +
> +		if (endptr == data_ptrs[len] || *endptr != '\0' ||
> +		    val < 0 || val > UINT8_MAX) {
> +			fprintf(stderr, "Error: invalid byte value '%s'\n",
> +				data_ptrs[len]);
> +			free(tmp);
> +			return -1;
> +		}
> +		tmp[len] = (uint8_t)val;
> +	}
> +
> +	xfer->mode = mode;
> +	xfer->len = (uint16_t)len;
> +	xfer->data = (uintptr_t)tmp;
> +
> +	return 0;
> +}
> +
> +static int print_caps(int file)
> +{
> +	static const struct {
> +		unsigned int mode;
> +		const char *name;
> +	} modes[] = {
> +		{ I3C_SDR,	"sdr" },
> +		{ I3C_HDR_DDR,	"hdr-ddr" },
> +		{ I3C_HDR_TSP,	"hdr-tsp" },
> +		{ I3C_HDR_TSL,	"hdr-tsl" },
> +		{ 0,		NULL },
> +	};
> +	struct i3c_ioc_caps caps = {
> +		.size = sizeof(caps),
> +	};
> +	bool first = true;
> +	size_t i;
> +
> +	if (ioctl(file, I3C_IOC_GET_CAPS, &caps) < 0) {
> +		fprintf(stderr, "Error: failed to get capabilities: %s\n",
> +			strerror(errno));
> +		return -1;
> +	}
> +
> +	fprintf(stdout, "capabilities:\n");
> +	fprintf(stdout, "  xfer_modes:    0x%08x",
> +		(unsigned int)caps.xfer_modes);
> +	for (i = 0; modes[i].name; i++) {
> +		if (!(caps.xfer_modes & (1U << modes[i].mode)))
> +			continue;
> +		fprintf(stdout, "%s%s", first ? " (" : " ", modes[i].name);
> +		first = false;
> +	}
> +	fprintf(stdout, "%s\n", first ? "" : ")");
> +	fprintf(stdout, "  features:      0x%llx%s\n",
> +		(unsigned long long)caps.features,
> +		(caps.features & I3C_CAP_XFER) ? " (xfer)" : "");
> +	fprintf(stdout, "  max_xfers:     %u\n", (unsigned int)caps.max_xfers);
> +	fprintf(stdout, "  max_total_len: %u\n",
> +		(unsigned int)caps.max_total_len);
> +	fprintf(stdout, "  max_write_len: %u\n",
> +		(unsigned int)caps.max_write_len);
> +	fprintf(stdout, "  max_read_len:  %u\n",
> +		(unsigned int)caps.max_read_len);
> +
> +	return 0;
> +}
> +
> +static void print_rx_data(const struct i3c_ioc_xfer *xfer)
> +{
> +	const uint8_t *tmp = (const uint8_t *)(uintptr_t)xfer->data;
> +	uint16_t len = xfer->actual_len <= xfer->len ?
> +		       xfer->actual_len : xfer->len;
> +	int i;
> +
> +	fprintf(stdout, "  received data (%u bytes):\n", len);
> +	for (i = 0; i < len; i++)
> +		fprintf(stdout, "    0x%02x\n", tmp[i]);
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +	uint8_t mode = I3C_SDR;
> +	struct i3c_ioc_xfer *xfers;
> +	bool show_caps = false;
> +	char *device = NULL;
> +	int file, ret, opt, i;
> +	int nxfers = 0;
> +	int cmd = -1;
> +
> +	while ((opt = getopt_long(argc, argv, sopts, lopts, NULL)) != EOF) {
> +		switch (opt) {
> +		case 'h':
> +			print_usage(argv[0]);
> +			return EXIT_SUCCESS;
> +		case 'v':
> +			fprintf(stderr, "%s - %s\n", argv[0], VERSION);
> +			return EXIT_SUCCESS;
> +		case 'd':
> +			device = optarg;
> +			break;
> +		case 'm':
> +			if (parse_mode(optarg, &mode))
> +				return EXIT_FAILURE;
> +			break;
> +		case 'c': {
> +			char *endptr;
> +			long val = strtol(optarg, &endptr, 0);
> +
> +			if (endptr == optarg || *endptr != '\0' ||
> +			    val < 0 || val > UINT8_MAX) {
> +				fprintf(stderr, "Error: invalid command '%s'\n",
> +					optarg);
> +				return EXIT_FAILURE;
> +			}
> +			cmd = (int)val;
> +			break;
> +		}
> +		case 'C':
> +			show_caps = true;
> +			break;
> +		case 'r':
> +		case 'w':
> +			nxfers++;
> +			break;
> +		default:
> +			print_usage(argv[0]);
> +			return EXIT_FAILURE;
> +		}
> +	}
> +
> +	if (!device || (!nxfers && !show_caps)) {
> +		print_usage(argv[0]);
> +		return EXIT_FAILURE;
> +	}
> +
> +	file = open(device, O_RDWR);
> +	if (file < 0) {
> +		fprintf(stderr, "Error: failed to open %s: %s\n",
> +			device, strerror(errno));
> +		return EXIT_FAILURE;
> +	}
> +
> +	if (show_caps) {
> +		if (print_caps(file)) {
> +			close(file);
> +			return EXIT_FAILURE;
> +		}
> +		if (!nxfers) {
> +			close(file);
> +			return EXIT_SUCCESS;
> +		}
> +	}
> +
> +	xfers = calloc(nxfers, sizeof(*xfers));
> +	if (!xfers) {
> +		close(file);
> +		return EXIT_FAILURE;
> +	}
> +
> +	optind = 1;
> +	nxfers = 0;
> +	mode = I3C_SDR;
> +	cmd = -1;
> +
> +	while ((opt = getopt_long(argc, argv, sopts, lopts, NULL)) != EOF) {
> +		switch (opt) {
> +		case 'h':
> +		case 'v':
> +		case 'd':
> +		case 'C':
> +			break;
> +		case 'm':
> +			parse_mode(optarg, &mode);
> +			break;
> +		case 'c':
> +			cmd = (int)strtol(optarg, NULL, 0);
> +			break;
> +		case 'r':
> +			if (rx_args_to_xfer(&xfers[nxfers], optarg, mode, cmd)) {
> +				ret = EXIT_FAILURE;
> +				goto err_free;
> +			}
> +			nxfers++;
> +			break;
> +		case 'w':
> +			if (w_args_to_xfer(&xfers[nxfers], optarg, mode, cmd)) {
> +				ret = EXIT_FAILURE;
> +				goto err_free;
> +			}
> +			nxfers++;
> +			break;
> +		}
> +	}
> +
> +	if (ioctl(file, I3C_IOC_XFER(nxfers), xfers) < 0) {
> +		fprintf(stderr, "Error: transfer failed: %s\n", strerror(errno));
> +		ret = EXIT_FAILURE;
> +		goto err_free;
> +	}
> +
> +	for (i = 0; i < nxfers; i++) {
> +		bool is_read = (xfers[i].mode == I3C_SDR) ?
> +			       (xfers[i].direction == I3C_DEV_DIR_READ) :
> +			       (xfers[i].cmd & 0x80);
> +
> +		fprintf(stdout, "Success on message %d\n", i);
> +		if (is_read)
> +			print_rx_data(&xfers[i]);
> +	}
> +
> +	ret = EXIT_SUCCESS;
> +
> +err_free:
> +	for (i = 0; i < nxfers; i++)
> +		free((void *)(uintptr_t)xfers[i].data);
> +	free(xfers);
> +	close(file);
> +
> +	return ret;
> +}
> --
> 2.56.1.987.g2ec0ab4260-goog
>
