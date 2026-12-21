Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875493;
	b=aCdZ0/fwF5eBGHND6Wnk07b6SkUZYqEuKQqHIoER4E3Pydl7HIhpYadtNjnvqxaPZw7u
	 IM6m10NlaH+Fc0whMqusEa9wPXiD18j9VQG2V5OpeTktZsXFVF6Qbq53aiUPOgcTjD11P
	 6LnWeJMm/FsRK13UJmcoJluT+az6mgip7RmgKE/puyaBlVhNOIAbF5y07LAHMrWQ28BE7
	 XPGpFcdUAFjeLhkYCjP1Q7ubAPz7jwALBudUy1AwWA23Q4l5a+5Wau0VMRrbgShH5AXI/
	 FjHz0ZpnP4EU/MlrYk3RdxJM95QVYJ0J1Mgn+OjJf/UaNgGvwCI9Z1yBb4Y2GrFJgcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875493;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=pJdmXWdLUk2YLMnGmp2oacAzNjFLDB7DDFmqClBLhbA=;
	b=c8rEJizttdkDbL6vVAnyJc46eQ4fWLXgEF8XY5Bv8mYQTdvSgQVpFWLywMc5PI3fivRJ
	 mY/vZah9rLCYmTZjM48kT+V9odGhSruVvVkCUWooOt2fRo8RcYraPrXuTS1sf36JrZIMa
	 C2to+yUbpTF07QQcc1tgLvUBFVWAbCr9OprgGgPNb+m0TriCjyG1LdDc4b78xUSgYyZ8X
	 +tVL7Vujs01Fhd0SoDdcdSieAtf4gRwdMlURJNMOTHD9yzCqgEMWgsjbTBfjKecT8Cg+y
	 zwpGf7GLUokZ08aJM8tSkO4g5J9ZPpZApHNlqrM0HsUOxYnEyz7i/QYsO1zgVifwmQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZI2hMsh0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.0
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010000.outbound.protection.outlook.com [52.101.229.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E428608FD3D;
	Mon, 21 Dec 2026 17:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E428608FD3D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZI2hMsh0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iDt3pqaFR5dmPkDpKhyn3f+2vxfXroMhgIaC6yoyoLLvJmLxV+9aQG5VlbtGYMuncki50am8BQo9wZ3T+81PWtihA3l+dLAzhOJW8AYYQQE+lB+LKL8x48jQlhlmj22V30uP3xgqzcAi5A7WoDW+0VbH/TGstVZH2GeWEEIymmwO+ZIxHJtL709LfwkTBsIWlqP8qbxVdWzGRZfCWrJ8UWrlWOxOeOIFquZmJoVAcbOOUnITWd5FrBm4LAk6oVM86FuTpdtX9GGB/+o8Auj968T+cizMhTx75yolGsZrxREshyt27mdMJLVuo6kfAaQkTCyCDNxvtS1/MyZobwAp7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pJdmXWdLUk2YLMnGmp2oacAzNjFLDB7DDFmqClBLhbA=;
 b=MrWb0dsUBshm6YDjVzBayy7NIgzZAqtO8jaEDCNo/5TnIgA1vQo18AXpVZY5XtT65/ot24UO5LwH/ShSGhV2IMzTgl9WUrDEF/rkIMRPM+EvMqWUBJ4+YduBbJ10qNZAlTjKLhrXj014si5LOe4MG10cVd6dxJSvAndcJIUmvBzI377ZdLC8qr1054H+7v2iaGKP65sawfeM8eEI8FmgaRVZMgfEy9WMSa0uZWJGtBHPV70yqwXeZuMsHG/9T2IW+s+zzOLzrpFvgNpErMtpw2B4XMK5GjRivJ9JfshcgOiB16uswAXy/1WSpUnm+TBeCF1NzkMdksdYlQ2H5Inycw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pJdmXWdLUk2YLMnGmp2oacAzNjFLDB7DDFmqClBLhbA=;
 b=ZI2hMsh0OKSj/I3SdkhfhwVryupr1qk6Pdp+8CRWsLEaG2cMMOuXSTp3mXHZLd0WxNbjjoHoIPuNIiC214xAD5piD2e1Oi7CZ3StN5HYIhvS2gvR+dRHcLDT2qXdLhHYvp1hAuclf1iqcuoEC2UJnlYF4Ndee0tPYxf31CVB60w=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYRPR01MB13804.jpnprd01.prod.outlook.com (2603:1096:405:216::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:51:28 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:51:28 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Andrew Lunn <andrew@lunn.ch>, Russell King <linux@armlinux.org.uk>, Igor
 Velkov <iav@iav.lv>
CC: Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Russell King
	<linux@armlinux.org.uk>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, geert renesas
	<geert+renesas@glider.be>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Chris Paterson <Chris.Paterson2@renesas.com>, Ovidiu Panait
	<ovidiu.panait.rb@renesas.com>
Subject: RE: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from
 phy_resume() to __phy_resume()
Thread-Topic: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from
 phy_resume() to __phy_resume()
Thread-Index: AQHcyoTCwk/y+FOuVk2TB1SqOfN5wrXeu0yAgAAsRFCAAP1L0IGJbTQQ
Date: Mon, 21 Dec 2026 17:51:27 +0000
Message-ID:
 <TYYPR01MB6603BBCF789B0EB334311AC586592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20260412140032.122841-1-biju.das.jz@bp.renesas.com>
 <20260412140032.122841-6-biju.das.jz@bp.renesas.com>
 <b3521be0-c5da-45ef-b6bd-64e4a7b97966@lunn.ch>
 <TY3PR01MB113462DBCD0E25184E2B1630186252@TY3PR01MB11346.jpnprd01.prod.outlook.com>
 <TY3PR01MB113463FB20FC50C03F10A6FD186222@TY3PR01MB11346.jpnprd01.prod.outlook.com>
In-Reply-To:
 <TY3PR01MB113463FB20FC50C03F10A6FD186222@TY3PR01MB11346.jpnprd01.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYRPR01MB13804:EE_
x-ms-office365-filtering-correlation-id: c9bb4607-85cc-4326-2c1b-08df5f8b09df
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|261022105027099003|261022075727099003|38070700021|261028144727099003|261102123227099003|261102124527099003|6133799003|56012099006|4143699003|11063799006|5023799004;
x-microsoft-antispam-message-info:
 ZXInJDH0wqGOtTngoQc5Pcg5aL+lpV99jBO4cxfWZPoVThKY7cbzcR6FkgIr0EeltuYd5FTb9mJBUcrlUhYIyqYkANwBlAnM4CGrtU0U5jYT9Rpxcy/DlSnK9gamgkix0GHrkHucsUGHW1JtJJIqgDaJn3yglOxnjt2SUv19Z8jIeVr2P/TaIQsPWJfr5ynY1KaEZV0uNWIKOJsUGEnZeVOzs/bdS3PMrBN4vyUCCZbnKI7rKRRDjC0YXS0WweArgZG5h0p7Py2dQOp5i0eB9ioRspovQ6hii2bJMkXw7OhLOS/h/BH+6LBbKF3OphOdOFx1scRB7S0zYa0kcWlIdAl5r2rS1QLoy7GqVkAoljm/HhVnoLWCUNVbQ4S4Zhr/1GOWPCfk8NLq86XZtS+pT1/UGW52OUJg1k9bxL61mxTXBOc+C/PnZ4Bec+BkMESXLejxQXc6aj3MWS/GK7+NeC07MIhLyYU/aOzglw6sBy2eXIZX+IRgqNoYoDPRlwDDqm8acoYA0rUluBgggT8Y7pMa4ztc11E2hbTwIlDdEW53ZWCchQRS+rk0ZaoO7iq2kdOH0P+DVkhxvMwFn7KPJW1rlzze3qXiEv+ky4TJQt8eGl3xML9d5lJEGqzlqIFVe1BlyLjBw6e/psYA8ITJbfJUM+qfZWUfrcMmGGxTxJLQuQFTm+gKdBDl9GOtGdlY
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022105027099003)(261022075727099003)(38070700021)(261028144727099003)(261102123227099003)(261102124527099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?1Y67KU0I/kIWPqOa57Y3yz2m9B0VwLNS9eHZX7p09LcHuDGEjNTte/bQB4xF?=
 =?us-ascii?Q?1gk85VIziL+bHbuYx4Rm2X1TUSgUFzQjPNpj36Mm4ae/qIYNklsGhbmyoFLu?=
 =?us-ascii?Q?NGRc4oUgYZpHIj3atb5GXqgrzdyW/Uao4xo5X2bZ0jqFMZbgSjCy5bm+5Dph?=
 =?us-ascii?Q?SYEp91Ziy1mqQ5Sm3IYGTX2y8zFPf502fqYxzYqBP8LbQ1dYmtyyK0xjFdGN?=
 =?us-ascii?Q?Vp3lvQOWmbTA8rxPoYsDKJej2O8kqET1nx5qA5ZSLWbBLUKvkJLn32rO5BWo?=
 =?us-ascii?Q?B7uLz49FE60SM/KoMfX/YWiYj7ehQ6+DMcIHf9sqOChYPtAeQkhSKXa07fLJ?=
 =?us-ascii?Q?3OkZesjh7Zz9B9PjQdQWWhwI86d+m3PjWj/XKN2/kjwQtNS0VVoKh1mTrRSs?=
 =?us-ascii?Q?sDlo7v8QyUa0gt3GFV5xpoe5EbHVuq5RF3EsNbTJ7+e8FPLTDgMH8R4OiWZe?=
 =?us-ascii?Q?wwhQsg17hxJ0BNAQx7iezyuCmG9N3PO/OYTNjeROd6SZ3MoM5SdAqCP4s1jR?=
 =?us-ascii?Q?dWckKZuH2VRmot6or95t/skBvdIRkYcS2UjJ6Jp/srXyr4n3poKKr2WEi1eK?=
 =?us-ascii?Q?v0Cjkg4+G2qukMxAQv3lYKvMFQGRTGYLZPGAr3qx46zD8Tw0CQiAx5d+c9ZO?=
 =?us-ascii?Q?//q4/ZqWq+jhcEJxrbcKTOGU9kfm2eWPhT92+VqMMzYSRMB3C1NoTbYbUJTV?=
 =?us-ascii?Q?lrLS9rA0hFXLrKhpntVKOrW1VlXIWAOXkXOgHMu2QaQgFJK5d2qVvIc+G+Bx?=
 =?us-ascii?Q?vtHC82ojwP5abYEiSs0TyCwogkGBFKciR0258uNU3+zr+tm9IZrOvfz8rqja?=
 =?us-ascii?Q?fFiiG3+3QJD6w5L7S5GhvlcxOAExiZY6pEKdcmcDpYBYt542WCzLBSgLNLTh?=
 =?us-ascii?Q?smhHqk27jiDOlXPAKMvp+MmDGCbDUaFBmI+c2+ZTodLBgVw6dCO7CkQmdxua?=
 =?us-ascii?Q?uA5hW2AlVxvx0nxpZDOnxN8zSBvujbrnriTClZ3O8yxkgUZW5FFTOiueedvq?=
 =?us-ascii?Q?GO2O5kS06yuQS36GXDHsV8wIaaxhaT1e7ikzo/7+5dMp19ckX3vsNLZWkiTU?=
 =?us-ascii?Q?adzVqzPWPMOlCnr+ZtyKjY677xM8TwcFlfY091J5oBwniI8xl9/hraBDX19i?=
 =?us-ascii?Q?yUYCsOhd5fRUtBoRnb566S50huoOV5r2NREEqcMePZi4ETDxliHn1aw+qShK?=
 =?us-ascii?Q?QkoxkB9+ZqQ9sYcYuDBiuw4UAHIgK9hjPaPoQEqWP+T20KJ8jIp0faoFhVf0?=
 =?us-ascii?Q?a6dfX4LtcYWgJm40w1n0Ir/w/R8yhINszLsxw1aqNvZ0ZTJeLrSDEmQOuZhI?=
 =?us-ascii?Q?nB4kVoHHYh9MmfLGFe+KI1RrPcMd50dNUqkVOvhUtX9u6r+gxRuAp6GYzsfN?=
 =?us-ascii?Q?IfZ6nCLbEL5vervtgDp6sspGjrh5hyz9GuC8jwu/3ZdhR3rAJ2kyfEWOU/By?=
 =?us-ascii?Q?Zxx2D5CmXyO14nF/rbs7CTwFrm08qgF4RdhXSEKdJgk6FAqE3mgmCiWQr99K?=
 =?us-ascii?Q?mtw6brJWM/3ILjpidVjqZgrQMY+93K+dfWQwoFMIYGXV8CVsLil7M2zq+lpw?=
 =?us-ascii?Q?DmkALV26gM6O4VSpe8Yid4etr2lh7P4NtfMcVtK26LOM1i1yvcwGmyQs7Tfi?=
 =?us-ascii?Q?Jfr4LvAz4W+lzEJ4ynAnsQG6n/fYP4uF+3CfbTm/J2j8SyHlEtPAFXy5JNTJ?=
 =?us-ascii?Q?iHzGPm7I0K1/0FFNUXmhxV6NezSEH78EyDyWm6sjxFxt9hqy8AhmEDSPuZtT?=
 =?us-ascii?Q?Ih5lfXUKMg=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9bb4607-85cc-4326-2c1b-08df5f8b09df
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 17:51:28.0029
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: umnJp95zVDfKQytWIV6y2pOejJpzZ5uV9Eh66GWhZJBwwlDCSuMKgESjMHe82C6PssD0Lf3dN40abve8pLDgmWd8zEmYQRhzxQxZUVyAHV4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13804

Hi,

> -----Original Message-----
> From: Biju Das
> Sent: 15 April 2026 11:00
> Subject: RE: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from ph=
y_resume() to
> __phy_resume()
>=20
> Hi Andrew/Russell,
>=20
> > -----Original Message-----
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> > Sent: 14 April 2026 19:43
> > Subject: RE: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from
> > phy_resume() to __phy_resume()
> >
> > Hi Andrew,
> >
> > > -----Original Message-----
> > > From: Andrew Lunn <andrew@lunn.ch>
> > > Sent: 14 April 2026 17:03
> > > Subject: Re: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw()
> > > from
> > > phy_resume() to __phy_resume()
> > >
> > > On Sun, Apr 12, 2026 at 03:00:27PM +0100, Biju wrote:
> > > > From: Biju Das <biju.das.jz@bp.renesas.com>
> > > >
> > > > Now that redundant locking has been removed from PHY driver
> > > > callbacks,
> > > > phy_init_hw() can be called with phydev->lock held.
> > > >
> > > > Many MAC drivers and the phylink framework resume the PHY via
> > > > phy_start(), which invokes __phy_resume() directly without going
> > > > through phy_resume(). Keeping phy_init_hw() in phy_resume() means
> > > > it is not called in this path.
> > > >
> > > > Move phy_init_hw() into __phy_resume() so that PHY soft reset and
> > > > re-initialisation happen unconditionally on every resume,
> > > > regardless of which code path triggers it.
> > >
> > > I would change the order of these patches. First remove the
> > > redundant locks. You can then put
> > > phy_init_hw() into __phy_resume(), rather than first moving it into
> > > phy_resume() and then __phy_resume().
> >
> > Agreed.
>=20
> One of my colleague pointed out that this patch may break[1], but we don'=
t have the hardware to
> test this IP. According to him
>=20
>  "It does a phy_init_hw(), resetting the PHY, it applies some ethtool set=
tings and then it calls
> phy_start(). Since we are calling phy_init_hw() again during phy_start(),=
we might be undoing the
> ethtool settings"
>=20
> This kind of cleanup/fixing will be in 7.2 cycle, right?
>=20
> [1] https://elixir.bootlin.com/linux/v7.0/source/drivers/net/ethernet/mar=
vell/mv643xx_eth.c#L2327

Gentle ping for mv643xx_eth. Does this series work for you or is it breaks =
because of the above findings?

Cheers,
Biju
