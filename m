Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797743641;
	b=Ic6m8/51g55smIvyR7d/8MvszRW1UjizfgmptNuBc899XJrLJrQ38VikukH0OB0EAxeI
	 BdgcBIPuQ4bd7jxdeZ3zEy6ohepEnCQU30Y8sZqFjwWpZQehGn36oR5Kk6rRb+wfPr5sy
	 LkppraqakT2V6YLFLNkB5GkfY+IVcIdAzHHFEUpdMrnlX7aEmBPg9xspMjC7OUeCy2U07
	 AB08LZv8tU0f8pFN7bMR+y90kEb9mus00oE91EmEdJfCOuYrmhd4M678uKol+WUJpi0kL
	 VoANX8zSBaKtn0s5KDZlg8B0hvklsMvLa+lg9UvgiHcGeY/OEhUg6npIU4q11PAFIcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743641;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zdUmW7dsVmbhsDDH/J6BC+97UMQ5HiNEe3L89wtNWus=;
	b=g3uvvZIMK8QytCx/nHOkBbqh5hLEiGeBZaQHOhcAiR0wvs21CIjxadJt42yYoYhYlWKJ
	 dU7Do6/amza7D6+exR2ppGcCnbgFvhXyMZwYfvaGsDea35OuLsjZlYSVzxXA1oTq8915K
	 FI5yB1REDeDq0lQzJfPq01Vl2lgbgXgL6EI07XuW+SoFl4ivWTU/Es7Vt1qRU99tLdHWy
	 xyqOXhAJdOMyMYXcK0q/BlljT1GUkzz6xWMn/zeHOxoDKJpOg0drlK7tp3q2kZKEWUDzr
	 a1hRA/RLMMAfzIZoUUFhiwhg07LPO3NalB9kfcu4YZ8I5fSHCH3FW/kS8ifiGDzMVOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Lxed9Gi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.33
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012033.outbound.protection.outlook.com [52.101.66.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9124A606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9124A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Lxed9Gi6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TsG8fSMr+tB7d1ytfzYZcc1TuddoeimXgm0DeMtkMUMv+57s5fWrG05EOBSyIDktOy9Ikx/8x4jonV9fp84aN6aHzrWV3SLcMnMriaABQzBfbBdhWeNQsOoIy7Jpezx3j6Reo/CVzcC1w3x7MUWcoX10o/bQPIdiJT7hnJxVIi3Tl1BtMHiPeoXkPPpq3ozg/7OIorZBC2I4GtscJUSPeIO7+7CuucTSA39XO+RoS49SV/8RRU57kbxOvucFw8TNuQmrS81C9Alg/FzFmy2OkbNDnbMDepXRq3Rxs6u5Dp5kY/HZcUIs4MJvBxz1wbTfOt+gustnF5G9EM6HQIH7vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zdUmW7dsVmbhsDDH/J6BC+97UMQ5HiNEe3L89wtNWus=;
 b=NdzKP3alwHxgRyfpKA+a5QArSny+pxV+KZ0xhX96WN6h4PZKrfWLiv293SkPL2AmBwUN3YQny8U4mX6YO1p7DAEA4OTluxXFW+KMUxgKw8fV0029XCKPptCs7T/hTIgrazapS57tlhia5Fr0lMUDzAiiWahUSDkx24/b9aJ+iuFUlq/DyYGjU9w6Gso+51JXssQc92rICGNUgZHOrySLPfzRL+r/7hp1kHaqlgTjoMaSUmGccQB/nlSIWd/8osGnehAA7gvtKugA2kcSYjgWIFT25VGBofDxsKsfoQGv3gnwq0ArW+9uDZ5G09j46vWYBSiY9ySDtkHVAvW48Wiq1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zdUmW7dsVmbhsDDH/J6BC+97UMQ5HiNEe3L89wtNWus=;
 b=Lxed9Gi6SyHoZJOculx9K53HQRYnyZFxfL/z27VkQuUWItuisepYN9hz/JgsRzK8p1uHvn7ePghh7zUorgmH9Gg4Ix8acdi7P6WD9XswghBuQoVvb90WVa/INUyEv7yB/mrcgr1/Fj+CWi43cR06Rnu4Pdw8W8jDnzyMbSyPsX5KRgQJtb8Z52q7MZxsXV9rdWpLNOnzTV6VTjufdQUvrXWrPuEBMNwgb4/PcnEVp6lQTjiCV0crb/DOwkWU1epJsPoo/kXspzR8pZ6NDnmg4+CMtZhLd4TdXwF02mCgHMQN9W/50mb9C2FH50z+pUl0JzlEiHiPmAd/Z8XAhRnsWw==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by AMBPR04MB226274.eurprd04.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 05:13:57 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 05:13:57 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
	"broonie@kernel.org" <broonie@kernel.org>, "mfd@lists.linux.dev"
	<mfd@lists.linux.dev>, "lee@kernel.org" <lee@kernel.org>, Frank Li
	<frank.li@nxp.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>, Vikash
 Bansal <vikash.bansal@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>, Aman
 Kumar Pandey <aman.kumarpandey@nxp.com>
Subject: RE: [PATCH v24 02/11] i3c: master: Fix firmware node reference
 ownership
Thread-Topic: [PATCH v24 02/11] i3c: master: Fix firmware node reference
 ownership
Thread-Index: AQHdjrwJJcWzvDWU3EyTd4GVBKj6dLdi95cAgAJryoA=
Date: Sun, 20 Dec 2026 05:13:57 +0000
Message-ID:
 <AS4PR04MB93628277D5C942763886DE22FB5A2@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-3-lakshay.piplani@nxp.com>
 <ayVbWKZfhy1A3unP@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVbWKZfhy1A3unP@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-20T05:13:33.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|AMBPR04MB226274:EE_
x-ms-publictraffictype: Email
client-request-id: 0b789b3a-961f-4454-abbe-71143546fed0
request-id: 04950a1a-d3df-40f0-83f1-08df5e580cf1
x-ms-office365-filtering-correlation-id: 04950a1a-d3df-40f0-83f1-08df5e580cf1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|22082099003|18002099003|38070700021|10067099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 +CVeWmqR5X0PeN3TO/0wSjngYPy5tTzNfL7CAH2vE2AgmHgQSfkFN+DLPls81sLs/ud4AB9FfcxLtBNmS1ItuoovI1nyFmylwitTYBJRkRpliXpLaceSc00VLE76MUYhbPAGPWzHwpTzTsAwqnySPXVEPwFLskSUhruQMVPcYJ92/wyAhu6yFBti1gqoQj4S/gUy4CBFpc9nm5Bu6BMLJrpEgXeb9guDkfjk9FJN/YpvkVxh3ou2/Hg+ZikSK7L2RnBt775+ojDXLE/oJD2+lO9IxVNPy4JPt29G6xLJMK+nvmDPF184m+IVODUebZTnRMgTR7TN2BlvYJb1CCaHFPeuCZ3eFx5+sQwWclqN2PyeKY7qYK1plnkh4TSFm6zEivewRETVwMlom4+THdkZ+CWnHWrAiuohaejXvlfHkLB08SJsiRWhflsAvoRqAfa4cwXnrWBau9ox1Jz1KwqieZRQ7BR6CRov13MQEdb5TKY2MWss9AZmoekIjgnoQ2gN6oB/XB/wQ1p+BFVEmV00NSD6y5YbGE/NKdTluBLQaJlie9ieU6xd7KVAy9vVmGN3GnT0SN3e2AASIvr1poi47zS1c3XRL2LFiVVkfgDR0P9o+lOKo0OZ+9FDaIWOdC8VePaxxNNBgiT2qNlyZ4rFXfztBg+oqWiD9Dx8yz7UBQoR9BjduQlLHlPIlurIDxrr
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?znuiIXnA5oT/fjvmJ8u60gZAmJbaw7JnYQz5ugIPswRjaZmb7ZRP2J4Lo3Hz?=
 =?us-ascii?Q?zss609genUY47Rk7wWIzxwlmZEK7crRg8fkyOR4jYF9sdC+CQm6xLEja+dcv?=
 =?us-ascii?Q?qu8qYMYyAclrS1y+o4a7ff9mOZfeCyS+QAQkbK1LCa3RmdRfG/KYuMAfVw+2?=
 =?us-ascii?Q?uqXDGd187XruXgSUBmxnuvbU+P149s+nzaxR6g3ZhhnTXOp9xU28FVbCWDJE?=
 =?us-ascii?Q?mY34yWZYwD7KT7sL2eNu0sT8eTPn3wH4wtvb/+y9tbzJUoXWn6sCyFHUOCQq?=
 =?us-ascii?Q?KAD7tALmolrtWjXcpT1EuGwCDUOem2E4MttKS6SAFtCiz1IwIv807dYKLLg2?=
 =?us-ascii?Q?i8NqbI4u7AFD5Sbcy7yZmkMOXNrBvTGDntI3j9MF4yIW5YjA18gae2voejvf?=
 =?us-ascii?Q?AUVMUiMy/ipzdaXeYREs1oRG2a+UgazECZg2un2bAOXuLwrWrtNifOB0/VL+?=
 =?us-ascii?Q?j1ZizuVkkHTc86LU4ZPSw6WZhD9t9l8sYthzt0Gh+XcTY7rF0syi1qtYNV+o?=
 =?us-ascii?Q?DGkGpXJlCrehBrkFTBTvJA0E1W+pAOtw1DpDjavIVds3fYdvee0Laf7mubnh?=
 =?us-ascii?Q?k/XWw5syRj4jNug9uptc5Td+jObBKEow5P/QryTzc0WvHvei6pQJPxmvTRPw?=
 =?us-ascii?Q?pcl8tVAiMisJjCyel9Uja58FM2QTplv/jGEFlqB8whP3rYW7LxHsz4cNBApB?=
 =?us-ascii?Q?mOYa8aYcubisTrF5Gj9jxpq4sD2DZAVXaHHCgKjpvP14oHGjvk4oFMn3nYhh?=
 =?us-ascii?Q?7lZhANbaKmIuEUPcbDVCgevClEc5pkhjuIUhe7uvXFcla3eH4y9/br80BlMw?=
 =?us-ascii?Q?zsGSUCqzUF8ZM++ICnbIOgqf9lgYcyVdSYKEWwbYYUK7JWTpuVV9r5G8yche?=
 =?us-ascii?Q?fsjAgubmSiG7tUEfhHmdTeGAJlPiCffNtCKohzYAvan0rdEupBIL1xZaeBuW?=
 =?us-ascii?Q?HoD43kKUTGAppT4POcci0kFdkT20c65Egy0o4Z3p86DeomOPbbm0HN9h/cUf?=
 =?us-ascii?Q?6dQpLbme7q7yMq2ZOnRoOEwj5Y4/WqQ/E2m9LnwvJDLJFJvGtiWXTZeht74B?=
 =?us-ascii?Q?2lHgLHpH/GteXk9H3dLSGPTWCs9nk82PMk39gFN1n2jjxu2LIfuUl0vlVIiw?=
 =?us-ascii?Q?XXvuulFZNYX+jgro2z8T4T2z6gJAwrGg3kNr9I1BUpy5fVyO+6BU4ZnoHsl+?=
 =?us-ascii?Q?gGjmxJozWZo9DO6WFFIf8Tssx63hpL4jcBA/ANV+wWchsqxk6WoM5U+PEtQ1?=
 =?us-ascii?Q?ctZvs/DUHiOAYGBeMLqaoPSCGIzN5wmAEDXYu4mfBKWJmHwKG5gIPBGmkYcq?=
 =?us-ascii?Q?GWNl2qhOERxJH1jbQ1FKlMDEBT8aTMAVvRttHdDoyOB6jVgPyeveK/7dAzI0?=
 =?us-ascii?Q?xFvZj4ei3WHdIiG+w8o1QnmP98RFdPvevFnf6gsp5fZrpYHIpdQeb+gGi2g5?=
 =?us-ascii?Q?ZXbPSqPn+EHhLdnBrb5DQBXOo/1E8u559Ksn/54DmXkF/0s8hI2HPDh9ywWo?=
 =?us-ascii?Q?ZAeTc3+lNbhMnu8i6PMQptJEATXDYzLqgFcOdjhsdOTOihQ6Hm+14lgbLUql?=
 =?us-ascii?Q?WO0i4nB22sidkgV5QQf+U9ihGsqno6b8xopFvRNBeCOOHRnU2jAIHm+XVONc?=
 =?us-ascii?Q?+IaW5urGIVJv9euy927j5HvG5dK+sUGeJQdqBG5qifByVh56HIExens1l9bO?=
 =?us-ascii?Q?r6Ladk1SJuFMGBHQWzCJNVUXHDShIVRZqRah2lMeN3XMUYwap6frzPphIdhI?=
 =?us-ascii?Q?R1zsYMcUtg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04950a1a-d3df-40f0-83f1-08df5e580cf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 05:13:57.7090
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bP1Ozn2JkHfXFWgtuz/6MaCkdxBnee8TEVWulCLq5HrTufZIm5ZHqP5o1S5/s2obYCu7pVJiVYLtooSXDoMZVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB226274

> > +   ret =3D i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode)=
;
> > +   if (ret) {
> > +           devm_kfree(dev, boardinfo);
>
> This this function only call from probe, needn't devm_free(). If call fro=
m other
> place, should not use devm_ version.
>

I just came across Alexandre's patch from December 2, which addresses the s=
ame
firmware node reference counting issues:

https://lore.kernel.org/all/20261202223014.696672-2-alexandre.belloni@bootl=
in.com/

I'll rework this patch on top of his fix to extract the shared boardinfo pu=
blication
helper needed by patch 5.

Thanks,
Lakshay

NXP Public
