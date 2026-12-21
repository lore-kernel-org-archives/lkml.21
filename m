Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861257;
	b=TJQWTNbpCfZYr7E5lm9e2k1qu4AqqXqiZm/9EwNBYKJguCz1LQgKD+s4qbb4WNRyfICN
	 YfwqeARrAJv4YtXnsmCkapNwVIr/hYVSOkUseot5srhRAyrDm2Gdjv/HDUhc3vn0EVMMD
	 l3eHLFgLVVPsziEotExyUXbZOYP8P9re2PjcknBp9G804vXiBwnVb0sLnl3CLlgrb85vE
	 EPo8yylyGAf87YvTvWyZLtMlG9tzI73pxJ2+AmUaYHE/54EwRH46J3jmj2k0FLoF/UEDk
	 5WoHXdD21sYmu3WKQYmrisP6Inq0rQGEmn/S4YxmaQBbnP+qbCw+2vEbHed7TTeII7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861257;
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
	bh=L18MgWZTblhHARQFudIdeKOj7FHWCCEAdQ2Z5KzqU8o=;
	b=o+uAEOt3YZwc60ig1zL4gSYYhu/+lfGc4XTbk0v7R+8pc2WpxMzje+m/Y1muDKlLFoD/
	 W01lytY6KZFWIXb6zGeds+p1MMUBJYS4L+iR+KDVQcbLMmAp6fvNiEIjgFV4JU6YHblrv
	 TPyXUzWcntwm+1MRUsJQVKmCQQHYeOZu3PIYmzUDiXw7W8RyZ7jcu4Dpsa1VYqRxnfU91
	 H9no+VvE4a1FUkOf/jB1yxKGjg6mUEhNIRtCxDjfIwG4O1PpQaatgfr6UADHUNoKwyd9F
	 Eu++4/CMcKyvEKteA24SwrIhQp9poQvsKtH158mzv6KDMx9c7DWEWeOoj84KPEH6FQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=D55vEqBl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.26
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010026.outbound.protection.outlook.com [52.101.229.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA0606A31A;
	Mon, 21 Dec 2026 13:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=D55vEqBl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aL2X7Ied0RhIQztE5+wzSzN9Mn1j1uI07dk4HHSjIYCzptMSI/nYR33JYlADpSa1I9s8y4NLc+YcldrF0M4ftLj9MYdudWy758Mkr+Fhvb5kyctLgEWWZAN3Eux9vQg49q+in+cdwNqKxX1cUKUEigR054QmNTis0W2lsk/lhDWwQzs0Bqip0KLXlmcqIuYvO8DtYjJxqAQ4tzgsNpfcOXpwlC+RO0prlXMuU2i+SSEyRfwoo1UZl5DU55ZyXmzXdB0YaAASMOMh0zw+fPC2yEZ4I/hHlddaEMP9BxeLm1TaeUQveAHUr7vzPMmZFo9B+TF74oPaE/Sk7fA/d3TlrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L18MgWZTblhHARQFudIdeKOj7FHWCCEAdQ2Z5KzqU8o=;
 b=g0oHDKqLjVfc7pyethtOzJjf3cLgIC0PJk0uLwsNcZcyOeWGxYvPRYnT6vkzZb1upq4lwrSg9ZyPFExtpYscA34kYtnfref6BsdtQCVRyuNoDEgOecKrl2gUgnmUIsewgStRcnsFizUBp3TtUyOJZpqaeBjYoR1FntqDSkVHIXcVRYcjWGdN2BWgzdSySY6OSKEQ0Fo+X6x4tqYyFMUj1LGPqTaSAuAPJwlt8WQP1L2ZIavwLQl/r36ZLonlKf+PGPGBMjHn41Zcpa4WEydHnv4ovI4c2dRyQX8DZxnv+J6XGDW/7aLqur9MLjJtF1HjtfV/4T0z3hN5y3fMu+/mWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L18MgWZTblhHARQFudIdeKOj7FHWCCEAdQ2Z5KzqU8o=;
 b=D55vEqBlxvGt1NIlL+weJsjvrKXq0gUDcMeHNceIE2KQ+Hkh3tq4yNHBmi2oMfFZHdNGaZauW58qChqRiT3Wdr7oKM3W3N/wpwb9V/xAGO9YIMOgzwFqanWG8vf9SbKvxgUeS2FlTN0O1PkXnaf8ClrcPi0M4Z0K8Al777uBaZk=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:54:15 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:54:15 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, Tommaso Merciai
	<tomm.merciai@gmail.com>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, geert renesas <geert+renesas@glider.be>, "magnus.damm"
	<magnus.damm@gmail.com>, Laurent Pinchart
	<laurent.pinchart+renesas@ideasonboard.com>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 06/13] drm: renesas: rz-du: Split the mode setting
 initialization
Thread-Topic: [PATCH v11 06/13] drm: renesas: rz-du: Split the mode setting
 initialization
Thread-Index: AQHdjuNrvyFxJj0K006vpB4oGSskfLdnh6jQ
Date: Mon, 21 Dec 2026 13:54:14 +0000
Message-ID:
 <TYYPR01MB66032753575A7857E5A6C66D86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <08740d8ae23c81880dba726fde478dcc16253a8f.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To:
 <08740d8ae23c81880dba726fde478dcc16253a8f.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: cf93135c-b44c-4900-ced7-08df5f69e65b
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|261102123227099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 h6D5xNhahpdylu5N5DZh+F/7d2tGESjjNYUBUGQGijyfcH2lPc3TfkeEqecQAHZJr/daHSCWwo492KRupvFph4ds0gpoL/DkiqzX1K+LnqM+IfbwLFJjh83k8wwqsP9oxleiBGr9w18NsOKUqN5Fd2NVDR1dUmCYgc6uGgnbF+I9pt7DRF+bpFesmWhIq/1KAL74Pfz6POzOeFSX1Gp0qBta57BvwOOo7yULqk+ILY3537ICgYd1QEEJTuBShuim6aOOCM/uMTSq9ILxtK6o2LvbjElzx1HLt0e0VLFYMd5fs12N+2Q4fLb1CzHah7RzzHxlYlG5/xj38uyPTkkTgOQkqm0VdK7gCCvKq7DeCTqOYdossF97CajvrY89VT9aGV2C4CVG/rw0570fZIt1fbOcaAO65JFA5jRZaxfxxOZyt8P2reRqvV4jG/UOz5odOo/ADLfRgnq+OnG2wPawckIT3HW5I5/d81L7fqT8ej6gC33MEWnYuD/gFW/kpyYBDDfkaVjxVt/6Y7rvGGgtWRqzsf4ELBnG36pmgkg2Abvp+YvZqXHB65VMY7Ywkoc672vPRGXsUFW7sRw3OQR/oFM0Ukopeap6R4H8qIjbzVGBDaKjhSPxiSB5Xj95ndURk6LSpJo0xQHuDcjzfs4R7mRBBqX+WHiKaZpVuoto/Zb8baGBuxsRwbcyjmdtQgsfzkJxMs8SYB1hyb5ORS6da0SIjgk98bayqeDvDGcCLU4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vDUD0vxONileuBqoueiX0H/gITrGwXAMAP86dxPKMQ1B6f0H/MVZtfFlymPs?=
 =?us-ascii?Q?9sbA/7Wqo5BZcavUlrQueRj9r7aor1zK/QP1HmTcewDt/jM4j7NmyEgwzYVA?=
 =?us-ascii?Q?xQYCadvCh4ubC2JAUEzXAGLMo/eW+VAsuSqmTfY6PyR1tvDN1LSSNMI2AHxo?=
 =?us-ascii?Q?+XTqLLEwhH5KJC7JUOk7zURDVSOCODf7mgxz95X9X7GhxFxsZfKtUVa7NhA5?=
 =?us-ascii?Q?mn5AX82cp9sEQ1hslZygtbjfdKWP0cT1vDyocP3JLbNUbkk48C/KBNZaXlAY?=
 =?us-ascii?Q?ZGqA1MOb/2Osy/Q7NdbyQaPFdWJ5AC/WLNIeQZlkNMWh2b0W5Vv4pjL8icgU?=
 =?us-ascii?Q?NlFLG2nscdJ06+hxDwZLQg7pprQtIyHei/tbRmZX9aQOdQwGi6st3dfldd1G?=
 =?us-ascii?Q?WVfKJO+dY37EwCnJsJJzTUCwg9PhJn1dqvPI4FPwe9I52A46TFFJQYLqo7g9?=
 =?us-ascii?Q?cS9zX3UxFbMKU9MEe+aI0zKTP3bCl9lKxKsdUjVBKglM96eiO+hqiHk2LhDx?=
 =?us-ascii?Q?aSaf3FUbmpi+NPp2AqhXOawBvoW5u4zNklR34LfTd++2fsZw6l9nZ9yUJfet?=
 =?us-ascii?Q?o5VHXrJJv6iUjB7xXhO2GDp3OmaSvih7Iux4PcFwXZ/Gk3oOan0YEF33qoqp?=
 =?us-ascii?Q?PHrifp7SvgLlFTe0XfqU/BxwDRKmEjOIUgx1hjzVhKNOGMnUHLrl3ntzrb+x?=
 =?us-ascii?Q?1eE4lBVgM1BiFnUzoe/NZVL8Pkfs7nk3Guztoa9yTXaz24uGvx8O7Cbj8dac?=
 =?us-ascii?Q?ZUQxzCoN3rGf3rI+UiiQ721SdGj4AdIu8XW5gSfnaXD17qOToYEPasojuCgx?=
 =?us-ascii?Q?bruTCknzDW4wjxSijluxho6qboi392ojqcnKdtyT7f/+nbI7E9oiOrvCvpci?=
 =?us-ascii?Q?VITipqriHAgH08Q6dkJpxSVQPRkaKF3gQMZJecqe4EI61YmRAnPN0p0havhk?=
 =?us-ascii?Q?qtbM0ZRu/ToI01pp///jmXUZcYiyuIjaepBT11w5rpzYsCiTnpBMWhqKl72X?=
 =?us-ascii?Q?no1LGax3NBSDsMihThA2DCZPCKWDR5C/M+FEQJemO+Tw8kbX5gf0zGjS6Kj3?=
 =?us-ascii?Q?mT7Ek3+3l9ncfhKWZQZELISX1RxNSvjrB045gAxZo2fqtLy092QKdtujXZvz?=
 =?us-ascii?Q?wNHpFaWsaW+QcO57xmEXzSpUhYrtEYg/64gjMOVTSCe08V+qIz/rn+Cs+Oos?=
 =?us-ascii?Q?qpcKQwU9oOVLqzE/Tszf+pidzvUKOYaCjmKCX/SHRrIf4XEXkv/nwX9yLCy6?=
 =?us-ascii?Q?D77SLB35GofU7yi9+5KqaCk5hljiydAP5CLgOLHM1jxdvr+ynYIaUj3wQHcz?=
 =?us-ascii?Q?6MoEZzk32T/J5Zc16Zq4eWiWgdMnepOofF5ozXSaq6nQy38mahoxEz8RiqCF?=
 =?us-ascii?Q?mVK4Fla3G/RBDlPdjA0zlWpRvo/HW6+KyR+2DmwCJa8aYcp/XkUdhy5bcGdZ?=
 =?us-ascii?Q?hrMenHmG17vhbC/x0a4i3MOelebGXFC17U3tfVMXV9ukOJ+3YX1PAQ2qud8b?=
 =?us-ascii?Q?tyT4laxKSVllqc2jjpwuIbI0l7SKUVLLnNniJo+KTtlL0NOdd46VxAPVJUIC?=
 =?us-ascii?Q?2eVVEHWsJYE9mKNHMU5FDI9ZSuahmreH2Xv++XXDdvfvjnxie1QnO78kGCTU?=
 =?us-ascii?Q?kGt7eUOL3Uu0HH6RZZZLsXEUcf/uAeljEors3iy63z4/KGE9SyPdy04wRjkH?=
 =?us-ascii?Q?k6UUpQs92LYDAWgTyuT0Qw0v5OGvBmzGjVs0eqaBx8YmXaydKeuL7K01cgfT?=
 =?us-ascii?Q?4m/1tf8MpQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cf93135c-b44c-4900-ced7-08df5f69e65b
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:54:15.0049
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W11Rm8oeH2lB9WXvVxDVwpS4rznQBhpDm+6ZVAJ7xgz3Q2Az7tm9bOybA0GhZ8T3BFTODRVbbYzARSUu1CB5Hi8PmwgMDlnjWhf2q0DM0P8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11272



> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 06/13] drm: renesas: rz-du: Split the mode setting in=
itialization
>=20
> rzg2l_du_modeset_init() initializes the mode configuration of the DRM dev=
ice and creates the KMS
> objects of the DU instance. On RZ/G3E two instances share a DRM device, s=
o the mode configuration
> is initialized once while each instance creates its own KMS objects.
>=20
> In preparation for supporting RZ/G3E SoC, split them into rzg2l_du_modese=
t_init_drm(),
> rzg2l_du_modeset_init_du() and rzg2l_du_modeset_init_finish(), the latter=
 completing the DRM
> device once all instances have created their KMS objects, and call them f=
rom the probe function.
> As it is no longer tied to an instance, take from the DRM device and the =
encoders what used to be
> taken from the instance.
>=20
> drm_vblank_init() is sized from the number of CRTCs of the DRM device, wh=
ich is only known once
> all instances have created their KMS objects.
> Move it to rzg2l_du_modeset_init_finish(), so it is now called after the =
CRTCs have been created
> rather than before. This is safe, as the CRTC initialization does not tou=
ch vblank, which is only
> used once the DRM device is registered.
>=20
> No other functional change intended.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
