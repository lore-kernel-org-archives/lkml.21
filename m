Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655018;
	b=kEN+ANNY8es7nFGEU+Web1hHQS7uewotjA6uZTpxuHUezNWtGPWMnhSjQdkZIURC/SZl
	 d3v02lBZOmx25aAvDQczImhvksb1zVk5vv7ZPXESya8zi/RdQ8PKfSSrD9bxQF5KZhR8p
	 jIzwrI5SLC5Bfp0Fh6Gnm01XpWs5ZpKrkPkmKBjRFVckFMBEUr+mcGPvYnizzNNTA7Zn4
	 yKB4mpdQp54VhsKafJmU44BWPq2GqeAYWIGvOrNv4wuFqNo2p5QfNgX0P+S1//zS+g4R4
	 R2tZxpbbxd8ohbDeytRZe7Eto5JBZYg68qmfggq8Zvk0tkMCqldLlkxUB5GVKLQanIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655018;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=TPw4RtyFr76IHUzrmLd8tUKzKfiDmtDqGH01Yf5nTVw=;
	b=mzkAkJgRb4Yt+U6BnD+SQOdytouqxOnjorK0GRXEHt6A5NJU5uKQ6j5sarCBGyGiJ9iS
	 1EqUscl8G2/a9ieK8JGa2NCFQkXQs6QPdxM2PfwKEv3NjhbWH+euOCUKiFhnzjOHbN+tg
	 UpaKRiKPb0UrvaL4Eo2IbPqnFhgHbyD1g2mgDuTzuKpeW9INr90uK7Dk/pEsuugNcalFN
	 nH1ThJM/jv+bz699taSc3uz2mL617DyZ6yXlZftatJL/X485s3pIuQpo5NXEtLNvIHEX+
	 garRQ3yMV8zKKlvl7VLv9fOu/5GzvmB2dyLjb2wXKOTljSzqnFzAF+aYph68jTqrSww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lT+WZb2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.36
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011036.outbound.protection.outlook.com [52.101.125.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B05606A33B;
	Mon,  7 Dec 2026 14:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B05606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lT+WZb2Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L1bWLn6uz8Yw8AYHF4VvDDCre9WxZWq/Hb0akglZ67mvVrd34OeUfLZjd9lHKjU266cQq8bFCQG9M7grabeni7pUVYjgLiVUpNTR5jIcgQ2PHD8QFROgqLaTU6sVyKo0DqikoYPYFB7kdKInTh3UL2ISL5A2i4bZG0FFtmXPXO2qKelCg/Evr+No+Yg9w7fRAiSJi9upPPJiJS9EzvlLvkLly6ZCKXpkHC0rBUDsrUn9Lvfq/CIbMuLboDUc3mhe0lbT9atv2mhP6pOWkM+iGwYTi0ZLvK0t9EYrskC6qupqMIgsvlYnRYQr5SuN7nTCVCoeYQ0J/9qzwyAHlUSSVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TPw4RtyFr76IHUzrmLd8tUKzKfiDmtDqGH01Yf5nTVw=;
 b=JAcGubyxAhR67Ok2xLVt5ctCf0LB6m/M3Rf5Xd1nhrDIME7KblM/8VH1/xyOLLU3724XaISpn27Wpy+4OTgHqmEPzXfwItG7jrfxtx00RhfypwV4Cx7UCWjPFxU9ROjxWPJYHh/Wzv10/sQZldmueXiLHgPPzyOtgOR+KBpVU/9n+uOfZbgkb2C1mzqxdLLik9OsXaGY2zTeq0du/rF3cYdO7+5aho5kjH9i442HHlU9pNCc7EF3kXDqG+HzY2qn2dt7hFMEwzkUbjufZSVcFuR3c/GerJiXpCUjqp2RMpOVjCTO90xxZtajOFDhe111LMpWMIknsBoRDZ0CdreBnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TPw4RtyFr76IHUzrmLd8tUKzKfiDmtDqGH01Yf5nTVw=;
 b=lT+WZb2Y29Mc+7fyrdcvYAOlcq1qTrJ2PdTuth6nDcXoz3EV7YlMZ19Nqr1iPvC1wZjt9IjXsV3uOBp/vFPChjCwZJt24Su9uXdZ+NttcLrQp7udHPApWi/vKsCvxk6QxgtlR3FxA11PDVF7joxw1RYpkIdsOpPRO9puu534rBQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYCPR01MB10231.jpnprd01.prod.outlook.com
 (2603:1096:400:1d6::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:50:13 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:50:13 +0000
Date: Mon, 7 Dec 2026 15:49:57 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: PeterRosinpeda@lysator.liu.se
Cc: linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com,
	Peter Rosin <peda@lysator.liu.se>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Subject: Re: [PATCH v2 0/1] Restore RZ/V2H(P) USB2PHY reset and VBENCTL mux
 state on resume
Message-ID: <axbHlabGqtzRdFTr@tom-desktop>
References: <cover.1795078440.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795078440.git.tommaso.merciai.xr@bp.renesas.com>
X-ClientProxiedBy: FR2P281CA0043.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYCPR01MB10231:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e20808e-6afa-4216-59b0-08df54716615
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|52116014|23010399003|366016|18002099003|22082099003|38350700014|10067099003|261102123227099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jg0FivlwRRg3zJGq2zT4Cpyc0W41fw0AeywYXzOpVXGaPLi+RNKBFDF6zMsf1JEEP9m+RWW/hdZ6RoOlbU0TB7ZiY+Cjw1KHT6tqVfrg8ip85/S/x4G42OPXxjL0diUOYZ0BkLdphPioWCK5PWDs4fLCBhMeiFGthtggrOc3gHUvKs+Q4jT6ZJ1HEmwN/IZSmk9RxjVqckHilZld9BCdXlyN5NPDY4JpgXhktew2DTzwBXSfVzqip4SdKW+Prm+2Q+hpK7pYCYmhbwddBoetrbGa/oQAOnC11ILydICWaHsLFx86fjqodGM5p8o14rXSSbgUC1bJtX9VutUZYINsKhzrzGiBMPTlO3UbST+Oyx0VMfXBapjxwgec+HxsDfAX0TOSlnE1mFrEgSuiv4PBK+yLv/J7qI6ldFWY/Uw3FrMJGLUosCQdYj203us+qx3MJO8jga3TyGUYiIGQykIEggCWTBSy9QTiskc5MpVnxrYS3CcXqfSdkJIWYRmihNKezEHTOpNeEMuNYM4PNRRXedbvraDlJ2aVcIuJzVM9YOknVToVP96D7Pw6+aHxi9nR9pO06Oqu2kSddUrEuzxqoVkLQUL0BW2sKLU29YgfSxSD1kyK+LKKVQ25B/50z2L4ykmr9DU5N0GYZlQzEKByYle48apmWd+/V9PfMzyzgP8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(23010399003)(366016)(18002099003)(22082099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BLJDfy0GkWz/mptD1Ccb2OvwBvROJ/y3muknFEYx4EMi4cMLsPlCFQBbun28?=
 =?us-ascii?Q?0TcE0Vch/12SEDsDG+iFCTb198SYgb4aBRjMuc9jtvCzQCA9TDt4CHTNWvy2?=
 =?us-ascii?Q?/1r5Z4iGSP7M+EWHNY/JtV+3YCLO0t8750R2ha1+3cKihagSGwhnjCWUe4eY?=
 =?us-ascii?Q?ArO8uvcjoaiqX40vQoonJeq/CnFwpVWjYAXINJvoq/gIZJcpMZFXB6LP2NOq?=
 =?us-ascii?Q?ga0PnidntwtuLGRVoYq0LANfSvG44J6TCnEbAgPHr3D5MoCzS4I54Um3bQD+?=
 =?us-ascii?Q?cDm9KFpjNEFp+lcfKWt3S7G+ZPtTXE+sjYF9rs2ylL3Hjzzln6JW5fhOEPZt?=
 =?us-ascii?Q?K2+nxBa5M8WYOfdUv1DUvf/geTqOoglde8A1MpF1xxLaIWS15b7ImQD6tF5L?=
 =?us-ascii?Q?9QKoaBxHoh19S9mILe1qAmfMnEzFgqzQQK83L/rcKmVlrun83fbguk9qsUKv?=
 =?us-ascii?Q?b3OvghdY3Cj04ftVjnsItcch6gmP4SErLZdk20RBdNBGGutOmVCgap6jnFeN?=
 =?us-ascii?Q?fMhWAFPzIGpfauJKvsg5AfjB8ibajyBwIaxuf5GYmqzJXX7QjdZRNF1Rrl4w?=
 =?us-ascii?Q?p8q9L7R+03O6TKcAPLUBLrWC7hMheltYe3d9mlYG2vzFT0UT6Pl4cGKfF7Hr?=
 =?us-ascii?Q?Hp6ZnnN55K0kK/Ix3UD3w3RBq4WYRK1yCeqLYYJskXnlU5gO9Zs3GIlvVl+S?=
 =?us-ascii?Q?I/EwW5AkfApqIhNtOx4/kBBaOkoPAIrIJcyI+XOGKqT6wupPL9qqNeldP9m6?=
 =?us-ascii?Q?s8M8CbduzhWNBu5JbbUXrO1FvzUJ8ONAlAec9Ubr26zo9B4O6sNsBaF7JWrn?=
 =?us-ascii?Q?J2TaEoUboGw6TpsGu6GQ3X2la7U/w04E7CTGvHMeXUR9iCo52HqHZfVYar9i?=
 =?us-ascii?Q?2NDWVbFv7T6UGjEH+suzPCWpsCHMRad8odJ6QBfsP05xxlwOjq/v1jKOXoh3?=
 =?us-ascii?Q?62JO1BNnSznN3eSXZYGML96uAnhc+1R/s/Dm/j4Z+CSLsG47Ot1HREqY8wd0?=
 =?us-ascii?Q?S8WzbcWMhZ1Nj4VwepdYV+Y2i3FQar5n/IWVHODWf7LYgSI+tK7pGrcoVp4Y?=
 =?us-ascii?Q?Dy5izj0jZbNGKxgFus9CbP7YDqv0QWFeJVWhZVoYHc0GM5ApaSKndVR0MopD?=
 =?us-ascii?Q?gpWd7lqx0fEd7pFQmFYgUXKitH3XEb6nFqNqh1OupjHE3pH5XKmQM8mTzmCv?=
 =?us-ascii?Q?a8SmQjSiHEwJq6mivQX3COquOn9rlcZYZl0p86sah0vAV7ikEmngbvjlq2vn?=
 =?us-ascii?Q?7NvKgx5u10+Vij+yIMm5tbrp8sS/FvQl/RmYWk6hjApfU+a9aqr/SvylyAdV?=
 =?us-ascii?Q?SwyJP+TrERSh6r3ZZJlqKZW2NjRg/0XR6rlTcofQSxkCQRvQdFuqfS6g+yNJ?=
 =?us-ascii?Q?W7IimETcv7gB4f4PDMflNlllcbZ3tp9e//F5uTNf9WgEGpE6fF4wMW5fcjzh?=
 =?us-ascii?Q?HuzY9ZBp3YVe7N190Xr+20iYclpdv5dxLkoMkpzlXpLoFIS4+KhhSl37hPM/?=
 =?us-ascii?Q?Io+6tf4nezPe6Lc9TWFtkbgUn0ZkfwPrd2caQ8TDIB00YmFol2jeNdQHWlMB?=
 =?us-ascii?Q?cM1YKObmCjoHl3QbXjhL3+1Mv/Aq0IzibBkpA3417xSWyu8U9o0BYg/jUkm0?=
 =?us-ascii?Q?TxhtYil8W8cJvn3Alr/3lhT7pmmV9QDYN/zDdzXvTFjn2MS8EzARV0aig+am?=
 =?us-ascii?Q?LRBnQNS5wDBXZItRPp0+YpGp/mX+Ue/J0RJB0ZiJONOHkrnhuTB2ZkS6CTX2?=
 =?us-ascii?Q?2rARXlXCuSWZd/mmN+F7imv4fiWUndXJtQVnTzYyAwAZAKP6KwoJ?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e20808e-6afa-4216-59b0-08df54716615
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:50:13.1347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XWO2FuZQcwiQ9M45xpL71AG+t90Aqw+OwVXsummucQ5qig9xJTQpyk4isUVqZlFTSbFPgIotafsigji10NI9Afvq/staEKvJOCgTupAHrbdePNQ6QN9LVtoURYa+olFE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10231

Hi Peter,

On Thu, Nov 19, 2026 at 10:08:16AM +0100, Tommaso Merciai wrote:
> Hi,
> 
> This series adds suspend/resume support to the RZ/V2H(P) USB2PHY reset and
> VBENCTL mux drivers.

A polite ping on this series.

Kind regards,
Tommaso

> 
> Thanks,
> Tommaso
> 
> v1->v2:
>  - Patch [1/2] reset: rzv2h-usb2phy: Add suspend/resume support (has been
>    applied to reset/next)
>  - Collected tag
>  - Rebased on top of next-20261118
>  - Link to v1: https://lore.kernel.org/all/cover.1791389435.git.tommaso.merciai.xr@bp.renesas.com/
> 
> Tommaso Merciai (1):
>   mux: rzv2h-vbenctl: Add suspend and resume support
> 
>  drivers/mux/rzv2h-vbenctl.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> -- 
> 2.54.0
> 
