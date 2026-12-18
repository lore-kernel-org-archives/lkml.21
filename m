Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634781;
	b=oym+f16bSWsGfyC94CLx/SQwA8u4Cng5eUc/w+3l53lxF7wkGlzN6YeBbA1Zk8b+lkbq
	 RfGuYTWwqzqCWFbhDnbsU8bnIVJyK7JiCtY/Z2u2v4/2a2Szk+qJlAxO9L4YzSQ0f3zsC
	 M2L3WEqnyNGyfgWB3ZC+D+NAGXS09wCwj8A1wbQo2bodm3Y3eOXC6EMkCu5qi2N+My4pz
	 NH18O2OrlvId9Z7QmUGw42avk6+08XlP7PeXRwPhRD4ZpoN6MRcgx0zLcakfTM+lPuTrT
	 Y8ENsyRvnOwqnccQkvRcdOeLyBDPg0L1BnMdDPgx5qSPaB7KEsQCnziisjYGo6pPlfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634781;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=18oWQEYiBiImGBkQMTUQ604LECvymYpJtEYQPTS0PFQ=;
	b=xAS0xHuFHp6QlR8ZvX362I3LRCA4gkt7tJ1sk4nFFmYSyRIKvFvIVThwlJHusc97iTxW
	 +zr8JPKoYPNqR/He5yI4cif0jG55Ey8L4AUVDdRxSVMeKqI5lVQ4W+pyXEULGswxZqUb7
	 cSa1YD0b2ej11CKWdMyiBPn3vTBuXkVnLY3tWqM6VWBBpEVNhx3QZgsuYNUTdDwyFOJaJ
	 R+H60Z+WtlU50tBZNTOzyBQTeGXzFRPFwNJqwO/acAWhZRLrzdqXKnpPnpJOK1ZrkicrX
	 Mjuf2FisM3rdRw/peVDoaR+xm6X6oCnv9GsV4IRvbLahLfqxvCBPaWT0lXT+KeCre4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=R42aBfDs;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=OptwFwpv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8652606A6BC;
	Fri, 18 Dec 2026 22:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8652606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=R42aBfDs;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=OptwFwpv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=18oWQEYiBiImGBkQMTUQ604LECvymYpJtEYQPTS0PFQ=;
 b=R42aBfDsriR4Y/r30aPcA63ls2fUM+l/p9Oeyv1x5O555H1KuM6TpzJNnB42aYqKcVKcNgAPE+vke5WmESghMfvhTxCCLUEmBGTRbPVWTYhOqSZr1Lg8JZMoZH0oGaxAQ5tTrGz8yGocOwUZgZu0N3ZjmQ40vpI2YwBY55IOlucIl4wjK9Q3fdY9OkrDMppb87VMI6c5VLblS7sWL8VImf61yEQWlQojDci2ZmrfKgwuBVlleCopaaqJP8zReMcMvewdSj4DWlY09SYgZERTraxKcNyrUcXlvWIWpGAWPtw+m1Wg17fa/Q1Ft9jzHA9GNQ2ooduM0DTEW6v6SGlCKA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021113.outbound.protection.outlook.com [40.93.194.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 49E21B0006A;
	Fri, 18 Dec 2026 22:59:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6vIsVcsiNpL/Srf+UH9RBgIfRj7lF/wtGPA8bDpgAkFu7vEC7wA5vDYxKh3KX8nLQlswT/Bfn3xBmWvdZYSQDTiU40Xw2RXJgauBDs5sBwcTfNrTDjEjxrqKOOHusv1K6LfriMY1l4HKCz4ZZc7yy9gFfPIA3zr7EAYcGLQCTcUdygMNVLbyp+qxFOjbjqyL+d+Q8I6iXcTC/eP3iWM/GGWAUulBYosPaUXGTfEVpqXMj4OaC1x4u65lJrMHmPTUAOdsZ6GPPAOknsvKRRl6MBOTWV4pl41qDMskrzFmSmMZBRs3NVDt3GskfutTb5UUV4DBHmUfKBW3ahvYImSQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=18oWQEYiBiImGBkQMTUQ604LECvymYpJtEYQPTS0PFQ=;
 b=qGpIb7dJTZO+OeIsk6Z1ohu98XqvHfEX6DJX/76/SKJxN2jhKN3LplMd4UIOGw0uNANO4ggltLnWeXCjuOcWTi+4BJObDo2BxUPHqDrrTA/uiSSJ0vMXoVEPX/OkFVckeM+DRJgEftP3uiiFB2Yr+NDp4Z/t1N9xxFFwHD2qGpSUveeohMGjsTIgd9RxhYdyjV0X/jGn18yaoniQCezBEAghPlbQlLuawn4ZQk6y7S84ZqfwCYSVDbA0XSdvK/TaPw7UDoZhqAzzY9NI8qKk5/kBuB64bdzfh2DTm1XE4T59zhPUl4ViTyhgx+Os3K/gsm3iRAj2syjXY0TOAZtNRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=18oWQEYiBiImGBkQMTUQ604LECvymYpJtEYQPTS0PFQ=;
 b=OptwFwpvPFm2Tp0mQBhbFMGC9MMvyug4pCllOKjqvMgal8GbyHnnH8rgud8uis+pNFD+3mmt43TPkq6U7ziheWSyIP099meT4y+qxkfjiYfIAaxFLR4rR6b6GIbdhghBrE0rtxMRrWD6x2MzATDIkxZuilNuvle+AoUMIWUIRVRc/H5c5nXrz97lL7ZdOd/lveyJ+eGw/KWaDNEWSpOSw8Ksk0hs1HCEh6zUrUZPs+pjVY4igGeLE3qD3IIjHZhXXwxW+EpdOVAXzjUmrrCwCm1tgCdYwkqMmHc6YrqTAxNbHaq2d87HluN1pTc77aTyso9E4qw37qRBUSENKeV8hg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:29 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:29 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 06/13] dpll: sit9531x: register DPLL devices and
 pins
Thread-Topic: [PATCH net-next v19 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdj0Nw5zb+IW2DLk6pSLEqh3H2/w==
Date: Fri, 18 Dec 2026 22:59:29 +0000
Message-ID: <20261218225925.63198-7-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: 8f92fbf3-2f0b-41a6-df01-08df5d5a929a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|10070799003|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261021133027099003|261021123027099003|261022075727099003|261021135927099003|261022115727099003|261102123227099003|261022105027099003|261026135527099003|261021130227099003|261022113327099003|261009223027099003|261026130827099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 nEs6pm0LcDcHxZTz4DiYuR7TDjKGIJytOc4xwiZ5TES/hwoCKMpZKHewdYq8gsXdfY5bN6EonCx1bLcDLxwUdmjrVDYTLkwjtLsyT3e8tfEbOIp1oV9pOk2+sTZayiIJbSnYSZiZ5O4ZXfL6VRh/7/cl3W8M5BziJGdCmXrM/b9NCZeJtkRVupOS9t1OwYLo17LYQJ3XPPe08Y5Fh2a2QlIalEvIAQX7ZrPriUIm7UfnJHgYx3vyhkP1JQISRtfNysX7oYScciZGMJLfSZbEL/IX/usLic/M3D7Bma4/sv08Xj6mrxtado/E86nmUg6/Q5Cb2rg4FCSar5NmWOnkzl4XcFGAPhnzeqOdooFlAiKKrHACeJnmLFdHIoDSbyNWND7KhWGdDofBOK/U0oGi/J1dnvACkAQ+un/J2LvqFX5gw14lwybU4tgLTARDBPVyP751AIRNC2j5VZeQMQcQ2/BxHL69GTsdcvP7t/lvXlGe3KLp+jg9R1niKRyrKaurK6Hyak9mUSK+e4DhTTbvTXTtRgTVn5e+SdPN07QLhvWYkPlpIfFXOh+s/7JVwzrcDi+RmGKdW4f5Pb9BnYwy4q9X8LNuJJ9GOl1AMBaDkZgt7TTlcjPRTvpCoyUtf6MEOKF2tNVcIhf1RDTqKxkizzxXDi1Ez9Uq3X6gbqG4Eyv2K/XKDcOunQGHX4TYqrqLsFjb2N7jIH9hppQEQICDp8A93c31Swh5dNDGcNC4TWU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021130227099003)(261022113327099003)(261009223027099003)(261026130827099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?/mugeIgsGfy8EnQyGB4pj9mFsDcSCeSubU5jr37R3aQD4zLh/CO/ZiIPyr?=
 =?iso-8859-1?Q?gKx9AwRS+kMBD4ACIgg3EBGBaxCdxX9JyxfEnVpFAkeIprU6s4kDFqkF6m?=
 =?iso-8859-1?Q?V4iIZEV/HfhfDUOZ+JGJ/18oPYHaHzuv9lZZfGI2vMt6vxA5qH3hdxmtIm?=
 =?iso-8859-1?Q?lFauZ9fNTgLmw4Tdq+g67/ExNVjv/JSaL/XSDgP8kzIpsL0wg5biAg8jqd?=
 =?iso-8859-1?Q?F6rTqXOW/KySdaPR8Y8t+x8UdBG3s2QFd2c72V4j1A79jqiVTTIWZLO8UD?=
 =?iso-8859-1?Q?Dw+a1/5kRlXdPFBikCiZHLRWp0kYrzb9h/8ve5y57+bz/PcdR+IVpFyMxY?=
 =?iso-8859-1?Q?RhmHcx6QUgqVDIMy1VdatkTmHjEpMdlIlc0aEtBqwt0Qov4cu1L04/oh0C?=
 =?iso-8859-1?Q?o8Fme28oSie6hmgwZQ5XfePex2INnSrxPg5d0X4157ys93KHPPuAGuIHkK?=
 =?iso-8859-1?Q?VdpUcvO8h3mE3xngGatrSApU1OwR9sz3iccknLqMjYg2Ea+mG9AjVa7mmq?=
 =?iso-8859-1?Q?flq6YepYJURzUAFRv6T4SrnSym+2niWmnwXC9drT/gU6aECh/lsW9NYDGE?=
 =?iso-8859-1?Q?21oq4gPR+Zfq8qRJgjz4yqnQwzTytq1BltzDGIQKGmr5HeFHHI0Ml5pPm9?=
 =?iso-8859-1?Q?+lz5/kAOhEAOIk9TP8R93ZtmccId41JO6ETG0Z80J1gl926U3F9ul8zwhJ?=
 =?iso-8859-1?Q?3dXw8oRrFO/OoIpnaxsH7iNWs6OYl3kktFnCR+7ycaO4iwUksJ92MRx+O6?=
 =?iso-8859-1?Q?mWSk84ytKYJCqjd01jroLilRuxq4isdOQ/Ju8bQcj6y0BDLQcSMAJ4ox3c?=
 =?iso-8859-1?Q?E6X+iw/nT/7Y61Dx1Ip50rGwDfEFUBIFkEUv2tcUnqV3mmAEoZKR8jcXL0?=
 =?iso-8859-1?Q?EfhFr6gW1CEBJKXqCCznVYJAH8E0Z5txw7EKyAt/wxqjTNtj1Ttc2ihH2X?=
 =?iso-8859-1?Q?wWhwuJB4pxXeZjxzsn1AeRkiikQZI0j9tpYjnBi9SURhe8jym1s9Q7SK6/?=
 =?iso-8859-1?Q?4jJmbOYyJ14qL/oebsqedjgO8jeijw1jVGCtcURAHa67ZM9bz+ggzUqpNe?=
 =?iso-8859-1?Q?xV2CO499lEzAkh+4/g5b5yq9j15hogoJmgE1OR7a+HYADmk3rSbyIkjsc9?=
 =?iso-8859-1?Q?V4fzSEZe75afIas4zPRIolNLjgxKwkRUsGIj5of/JakuiSizZNanpImvKG?=
 =?iso-8859-1?Q?4TmwjqXf3oxdSdh5mvQ711XS2NS6jeR2RXFRXPkn0SX16P1qEMHvNe6vS9?=
 =?iso-8859-1?Q?Tpzh4haJijqx21qPFFS7jTQPpj7un+3bHCCBEXnpVbDyakJQkR8Q3MQRUH?=
 =?iso-8859-1?Q?WiDf0387Iqisoeco2nW/NapKACOdiCOO+pPDOQMDLhdH6Zu57LAI00HrTu?=
 =?iso-8859-1?Q?0WlQWlzGCOu9hDaJJd8qz7mPHKlDKoxyN2Na6s5A1OVTCactBK7gs+zuDA?=
 =?iso-8859-1?Q?zHilsGiOHELFJNo4VSl1xmSX6Q6BBGMmCaoAFl49eNFXbdasRSarqMsJLC?=
 =?iso-8859-1?Q?69+2YQTIMRVLT6uXDCvOE4Tgt23I9atz/OIWFu/ufcwzAVZCTQ+HOeubpK?=
 =?iso-8859-1?Q?ktJ24jLxCe/4KmmxDgkHqRvEQlynTDUg5DLQlGpn8ZAInVydXtMT1+9Kv7?=
 =?iso-8859-1?Q?X8dfrMsCynoFJ9JtKkgUbNJ7HLaRHJ93F1YsvYXVg6RDVm6acdl5L6CLRk?=
 =?iso-8859-1?Q?rBX8WEYuTnwDZRjAo1QDMW3CtO3p3sNpBs1ZVYkYkUmVshRSknTnC9siIZ?=
 =?iso-8859-1?Q?0wfB4bSkVZTvOYYncx6/55cJI6ckPspGlWBGGCHzlHZEEeWj/3PpcCGTjw?=
 =?iso-8859-1?Q?iro2ZP8ouQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	oqPqPoBc+8QwJ3+CvhCz3IoOFQVlBFz6C/xvvC+TG69fnE47zuztMyM/aGc2iWKJv57Bj1CQj/T6cjKqv+AaVLk6hO6+TkGgAKg8lnYDu34TgNXFPQxIiBW/BrRQ3anW1mwfCs4IneNOscMLjokPDFWqI9fQwwWoSCYFl+RDeViNU4dmmjdwRAj8/dianbbvQaesx3fJSn9Tb745SCmFBhE7VEq9VNCsQ/F1As0BkG1l7P8V/S/V6jv/+5Qwl2O3MuOWUXcEdJYuEzP9fVU/UnN523cdWJgo7YmZmpRADCidKj664tPVEjpXuW/QaDyYW94SHtKtlDLWE45YfcmZLg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f92fbf3-2f0b-41a6-df01-08df5d5a929a
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:29.6952
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Wnkv8l+G1O7mKCp6/DQzdnvDztdr4cMPYw7sFB9xiwgWRGza2RxU+mWxmNixXMYISVDkTidWPRhnqw6SnhoAoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634772-CHgfnRplxaQz
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634772;CHgfnRplxaQz;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Register each PLL as a DPLL device with lock status and mode callbacks,=0A=
and the XO as a pin on each, or a pin named PLLA or PLLD where OCXO_SEL=0A=
feeds source 5 from that PLL. Probe reports the EEPROM profile.=0A=
=0A=
A kthread worker polls the status registers twice a second into a cache=0A=
the callbacks answer from, so a netlink call makes no I2C transfers and=0A=
waits for at most one tick. A tick acknowledges the latches before it=0A=
reads the status and notifies the core of what changed; a transition=0A=
inside one period is not reported. INTRB, where wired, schedules a tick=0A=
early; the poll re-enables an IRQ that failed acknowledgements disabled.=0A=
=0A=
The sleep PM operations stop and restart the poll. As the part may lose=0A=
power over suspend, resume waits the start-up time, reads the input pair=0A=
modes, select modes and output routing again, and notifies a changed=0A=
select mode.=0A=
=0A=
A PLL on manual input select (MAN_IN_SEL) is reported MANUAL, any other=0A=
AUTOMATIC. The clock_id is the nine-byte die ID folded to 64 bits; a=0A=
blank ID, or one a part bound earlier holds, gives one from the SiTime=0A=
OUI, the bus number and the 7-bit address.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/Kconfig  |    4 +=0A=
 drivers/dpll/sit9531x/Makefile |    2 +-=0A=
 drivers/dpll/sit9531x/core.c   | 1745 +++++++++++++++++++++++++++++++-=0A=
 drivers/dpll/sit9531x/core.h   |  151 ++-=0A=
 drivers/dpll/sit9531x/dpll.c   |  291 ++++++=0A=
 drivers/dpll/sit9531x/dpll.h   |   59 ++=0A=
 drivers/dpll/sit9531x/regs.h   |  187 ++++=0A=
 7 files changed, 2381 insertions(+), 58 deletions(-)=0A=
 create mode 100644 drivers/dpll/sit9531x/dpll.c=0A=
 create mode 100644 drivers/dpll/sit9531x/dpll.h=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/Kconfig b/drivers/dpll/sit9531x/Kconfig=
=0A=
index ac5b7f31a034..47aea8674327 100644=0A=
--- a/drivers/dpll/sit9531x/Kconfig=0A=
+++ b/drivers/dpll/sit9531x/Kconfig=0A=
@@ -9,5 +9,9 @@ config SIT9531X_DPLL=0A=
 	  Driver for SiTime SiT9531x family clock generators=0A=
 	  (SiT95317, SiT95316).=0A=
 =0A=
+	  This driver registers each on-chip PLL as a DPLL device=0A=
+	  and exposes input/output clocks as DPLL pins, providing=0A=
+	  runtime configuration via Generic Netlink.=0A=
+=0A=
 	  To compile this driver as a module, choose M here: the=0A=
 	  module will be called sit9531x.=0A=
diff --git a/drivers/dpll/sit9531x/Makefile b/drivers/dpll/sit9531x/Makefil=
e=0A=
index 819af61123f5..b97d2656a460 100644=0A=
--- a/drivers/dpll/sit9531x/Makefile=0A=
+++ b/drivers/dpll/sit9531x/Makefile=0A=
@@ -1,4 +1,4 @@=0A=
 # SPDX-License-Identifier: GPL-2.0-only=0A=
 =0A=
 obj-$(CONFIG_SIT9531X_DPLL) +=3D sit9531x.o=0A=
-sit9531x-y :=3D core.o prop.o=0A=
+sit9531x-y :=3D core.o dpll.o prop.o=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index 5d19d9746ac4..2ff5a927788a 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -6,9 +6,11 @@=0A=
  * Author: Ali Rouhi <arouhi@sitime.com>=0A=
  * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
  *=0A=
- * I2C probe, paged regmap configuration and register access helpers.=0A=
+ * Core I2C probe, regmap configuration, hardware state management, DPLL=
=0A=
+ * device and pin registration, and periodic work thread.=0A=
  */=0A=
 =0A=
+#include <linux/bitfield.h>=0A=
 #include <linux/bits.h>=0A=
 #include <linux/clk.h>=0A=
 #include <linux/delay.h>=0A=
@@ -16,15 +18,31 @@=0A=
 #include <linux/device.h>=0A=
 #include <linux/gpio/consumer.h>=0A=
 #include <linux/i2c.h>=0A=
+#include <linux/interrupt.h>=0A=
 #include <linux/kernel.h>=0A=
+#include <linux/kthread.h>=0A=
 #include <linux/module.h>=0A=
+#include <linux/pm.h>=0A=
 #include <linux/property.h>=0A=
 #include <linux/regmap.h>=0A=
 #include <linux/regulator/consumer.h>=0A=
+#include <linux/slab.h>=0A=
+#include <linux/string.h>=0A=
 =0A=
 #include "core.h"=0A=
+#include "dpll.h"=0A=
+#include "prop.h"=0A=
 #include "regs.h"=0A=
 =0A=
+/*=0A=
+ * Extra pin positions: the crystal and the INTSYNC destination as inputs,=
 the=0A=
+ * INTSYNC source as an output.=0A=
+ */=0A=
+#define SIT9531X_NUM_INPUT_PINS		(SIT9531X_MAX_INPUTS + 2)=0A=
+#define SIT9531X_NUM_OUTPUT_PINS	(SIT9531X_MAX_OUTPUTS + 1)=0A=
+#define SIT9531X_NUM_PINS_TOTAL		(SIT9531X_NUM_INPUT_PINS + \=0A=
+					 SIT9531X_NUM_OUTPUT_PINS)=0A=
+=0A=
 #define SIT9531X_CHIP(_id, _nin, _nout, _name, _map) \=0A=
 	{ .id =3D (_id), .num_inputs =3D (_nin), .num_outputs =3D (_nout), \=0A=
 	  .name =3D (_name), .clkout_map =3D (_map) }=0A=
@@ -40,89 +58,1431 @@ static const struct sit9531x_chip_info sit9531x_chip_=
ids[] =3D {=0A=
 		      clkout_map_95316),=0A=
 };=0A=
 =0A=
-/*=0A=
- * One 256-register page is visible at a time, selected by offset 0xFF on =
every=0A=
- * page. The map covers that window, uncached; the accessors select the pa=
ge.=0A=
- */=0A=
-static const struct regmap_config sit9531x_regmap_config =3D {=0A=
-	.reg_bits	=3D 8,=0A=
-	.val_bits	=3D 8,=0A=
-	.max_register	=3D SIT9531X_PAGE_SEL,=0A=
-	.cache_type	=3D REGCACHE_NONE,=0A=
-};=0A=
+static const struct regmap_config sit9531x_regmap_config =3D {=0A=
+	.reg_bits	=3D 8,=0A=
+	.val_bits	=3D 8,=0A=
+	.max_register	=3D SIT9531X_PAGE_SEL,=0A=
+	.cache_type	=3D REGCACHE_NONE,=0A=
+};=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_page_select(struct sit9531x_dev *sitdev, int page)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	if (sitdev->page =3D=3D page)=0A=
+		return 0;=0A=
+=0A=
+	sitdev->page =3D -1;=0A=
+	rc =3D regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, page);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	sitdev->page =3D page;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Leave page 0 selected when the driver lets go of the part, the page it =
comes=0A=
+ * out of reset with, so whatever reads it next (I2C tools, the next probe=
)=0A=
+ * finds it there. Written without the cache: user space may have moved it=
.=0A=
+ */=0A=
+static void sit9531x_page_reset(void *ptr)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D ptr;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	if (regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, 0))=0A=
+		sitdev->page =3D -1;=0A=
+	else=0A=
+		sitdev->page =3D 0;=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+}=0A=
+=0A=
+static void sit9531x_page_cache_drop(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	sitdev->page =3D -1;=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+}=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_read_locked(struct sit9531x_dev *sitdev, unsigned int =
reg,=0A=
+				unsigned int *val)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_page_select(sitdev, SIT9531X_REG_PAGE(reg));=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D regmap_read(sitdev->regmap, SIT9531X_REG_OFFSET(reg), val);=0A=
+	if (rc)=0A=
+		sitdev->page =3D -1;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_write_locked(struct sit9531x_dev *sitdev,=0A=
+				 unsigned int reg, u8 val)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_page_select(sitdev, SIT9531X_REG_PAGE(reg));=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D regmap_write(sitdev->regmap, SIT9531X_REG_OFFSET(reg), val);=0A=
+	if (rc)=0A=
+		sitdev->page =3D -1;=0A=
+	else if (SIT9531X_REG_OFFSET(reg) =3D=3D SIT9531X_PAGE_SEL)=0A=
+		sitdev->page =3D val;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* @reg is a SIT9531X_REG(page, offset) value. */=0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		     u8 *val)=0A=
+{=0A=
+	unsigned int tmp;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_read_locked(sitdev, reg, &tmp);=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+	if (rc) {=0A=
+		dev_err_ratelimited(sitdev->dev,=0A=
+				    "Failed to read page 0x%02x reg 0x%02x: %d\n",=0A=
+				    SIT9531X_REG_PAGE(reg),=0A=
+				    SIT9531X_REG_OFFSET(reg), rc);=0A=
+		return rc;=0A=
+	}=0A=
+	*val =3D (u8)tmp;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* @reg is a SIT9531X_REG(page, offset) value. */=0A=
+int sit9531x_write_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		      u8 val)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_write_locked(sitdev, reg, val);=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+	if (rc)=0A=
+		dev_err_ratelimited(sitdev->dev,=0A=
+				    "Failed to write page 0x%02x reg 0x%02x: %d\n",=0A=
+				    SIT9531X_REG_PAGE(reg),=0A=
+				    SIT9531X_REG_OFFSET(reg), rc);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+int sit9531x_read_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			 u8 offset, u8 *val)=0A=
+{=0A=
+	u8 page =3D sit9531x_pll_page(pll_idx);=0A=
+=0A=
+	return sit9531x_read_u8(sitdev, SIT9531X_REG(page, offset), val);=0A=
+}=0A=
+=0A=
+static void sit9531x_input_get_regs(const struct sit9531x_dev *sitdev,=0A=
+				    u8 index,=0A=
+				    unsigned int *force_reg,=0A=
+				    unsigned int *state_reg)=0A=
+{=0A=
+	if (sitdev->ref[index].sig_mode =3D=3D SIT9531X_MODE_DE) {=0A=
+		*force_reg =3D SIT9531X_REG_IN_DE_FORCE;=0A=
+		*state_reg =3D SIT9531X_REG_IN_DE_STATE;=0A=
+	} else if (sit9531x_input_is_n(index)) {=0A=
+		*force_reg =3D SIT9531X_REG_IN_SEN_FORCE;=0A=
+		*state_reg =3D SIT9531X_REG_IN_SEN_STATE;=0A=
+	} else {=0A=
+		*force_reg =3D SIT9531X_REG_IN_SEP_FORCE;=0A=
+		*state_reg =3D SIT9531X_REG_IN_SEP_STATE;=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Output Hi-Z control: each slot has three force/state pairs on Page 0x03=
,=0A=
+ * for the differential path and the CMOS OutP and OutN pads. The tri-stat=
e=0A=
+ * buffers sit after the output driver, independent of the pad selection.=
=0A=
+ * ODRn_MISC0 bits 3:2 distinguish a CMOS output from a differential one.=
=0A=
+ *=0A=
+ *   slot 0-7 :=0A=
+ *     DIFF 0xF2/0xF3   CMOS OutP 0xF8/0xF9   CMOS OutN 0xF6/0xF7=0A=
+ *   slot 8-11:=0A=
+ *     DIFF 0xF4/0xF5 bits 3:0   CMOS OutP 0xFA/0xFB=0A=
+ *     CMOS OutN 0xF4/0xF5 bits 7:4=0A=
+ *=0A=
+ * MASK =3D 1 takes control of the Hi-Z state; STATE =3D 0 forces Hi-Z, 1 =
drives.=0A=
+ */=0A=
+=0A=
+enum {=0A=
+	SIT9531X_HIZ_DIFF,=0A=
+	SIT9531X_HIZ_CMOS_P,=0A=
+	SIT9531X_HIZ_CMOS_N,=0A=
+	SIT9531X_HIZ_PAIRS,=0A=
+};=0A=
+=0A=
+struct sit9531x_hiz_pair {=0A=
+	unsigned int mask;=0A=
+	unsigned int state;=0A=
+	u8 bit;=0A=
+};=0A=
+=0A=
+static void sit9531x_output_get_hiz_regs(u8 slot,=0A=
+					 struct sit9531x_hiz_pair *p)=0A=
+{=0A=
+	struct sit9531x_hiz_pair *cmos_p =3D &p[SIT9531X_HIZ_CMOS_P];=0A=
+	struct sit9531x_hiz_pair *cmos_n =3D &p[SIT9531X_HIZ_CMOS_N];=0A=
+	struct sit9531x_hiz_pair *diff =3D &p[SIT9531X_HIZ_DIFF];=0A=
+=0A=
+	if (slot <=3D 7) {=0A=
+		diff->mask =3D SIT9531X_REG_HIZ_DIFF_07_MASK;=0A=
+		diff->state =3D SIT9531X_REG_HIZ_DIFF_07_STATE;=0A=
+		diff->bit =3D slot;=0A=
+		cmos_p->mask =3D SIT9531X_REG_HIZ_SE_07_MASK;=0A=
+		cmos_p->state =3D SIT9531X_REG_HIZ_SE_07_STATE;=0A=
+		cmos_p->bit =3D slot;=0A=
+		cmos_n->mask =3D SIT9531X_REG_HIZ_SEN_07_MASK;=0A=
+		cmos_n->state =3D SIT9531X_REG_HIZ_SEN_07_STATE;=0A=
+		cmos_n->bit =3D slot;=0A=
+	} else {=0A=
+		diff->mask =3D SIT9531X_REG_HIZ_DIFF_811_MASK;=0A=
+		diff->state =3D SIT9531X_REG_HIZ_DIFF_811_STATE;=0A=
+		diff->bit =3D slot - 8;=0A=
+		cmos_p->mask =3D SIT9531X_REG_HIZ_SE_811_MASK;=0A=
+		cmos_p->state =3D SIT9531X_REG_HIZ_SE_811_STATE;=0A=
+		cmos_p->bit =3D slot - 8;=0A=
+		cmos_n->mask =3D SIT9531X_REG_HIZ_DIFF_811_MASK;=0A=
+		cmos_n->state =3D SIT9531X_REG_HIZ_DIFF_811_STATE;=0A=
+		cmos_n->bit =3D slot - 8 + SIT9531X_HIZ_SEN_811_SHIFT;=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read whether an output is wired CMOS. Only the Hi-Z pairs for its wirin=
g=0A=
+ * control the pad; the other pairs hold what the profile left. Caller mus=
t hold=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_output_mode_fetch(struct sit9531x_dev *sitdev, u8 out_=
idx)=0A=
+{=0A=
+	const struct sit9531x_chip_info *info =3D sitdev->info;=0A=
+	u8 slot, page, reg, val;=0A=
+	int rc;=0A=
+=0A=
+	slot =3D info->clkout_map[out_idx];=0A=
+	page =3D (slot > SIT9531X_PAGE_OUTSYS0_SLOT_MAX) ?=0A=
+		SIT9531X_PAGE_OUTSYS1 : SIT9531X_PAGE_OUTSYS0;=0A=
+	reg =3D SIT9531X_OUT_MISC0_BASE +=0A=
+	      SIT9531X_OUT_MISC0_STRIDE * (slot % 6);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG(page, reg), &val);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sitdev->out[out_idx].cmos =3D val & (SIT9531X_OUT_CMOS_ENP |=0A=
+					   SIT9531X_OUT_CMOS_ENN);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_hiz_pair_forced(struct sit9531x_dev *sitdev,=0A=
+				    const struct sit9531x_hiz_pair *p,=0A=
+				    bool *forced)=0A=
+{=0A=
+	u8 mask, state;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, p->mask, &mask);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D sit9531x_read_u8(sitdev, p->state, &state);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	*forced =3D (mask & BIT(p->bit)) && !(state & BIT(p->bit));=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_output_forced_hiz(struct sit9531x_dev *sitdev,=0A=
+				      u8 out_idx, bool *muted, bool *part)=0A=
+{=0A=
+	struct sit9531x_hiz_pair p[SIT9531X_HIZ_PAIRS];=0A=
+	bool pad_p, pad_n;=0A=
+	int rc;=0A=
+=0A=
+	sit9531x_output_get_hiz_regs(sitdev->info->clkout_map[out_idx], p);=0A=
+=0A=
+	*part =3D false;=0A=
+	if (!sitdev->out[out_idx].cmos)=0A=
+		return sit9531x_hiz_pair_forced(sitdev,=0A=
+						&p[SIT9531X_HIZ_DIFF], muted);=0A=
+=0A=
+	rc =3D sit9531x_hiz_pair_forced(sitdev, &p[SIT9531X_HIZ_CMOS_P], &pad_p);=
=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_hiz_pair_forced(sitdev, &p[SIT9531X_HIZ_CMOS_N],=0A=
+					      &pad_n);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* CMOS on one pad: the other is not driven, its Hi-Z does not count */=
=0A=
+	if (!(sitdev->out[out_idx].cmos & SIT9531X_OUT_CMOS_ENN)) {=0A=
+		*muted =3D pad_p;=0A=
+		return 0;=0A=
+	}=0A=
+	if (!(sitdev->out[out_idx].cmos & SIT9531X_OUT_CMOS_ENP)) {=0A=
+		*muted =3D pad_n;=0A=
+		return 0;=0A=
+	}=0A=
+=0A=
+	*muted =3D pad_p && pad_n;=0A=
+	*part =3D pad_p !=3D pad_n;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static u16 sit9531x_prio_reg(u8 pll_idx, u8 slot)=0A=
+{=0A=
+	return SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,=0A=
+			    SIT9531X_PRIO_BASE_REG +=0A=
+			    SIT9531X_PRIO_REGS_PER_PLL * pll_idx +=0A=
+			    slot / SIT9531X_PRIO_SLOTS_PER_REG);=0A=
+}=0A=
+=0A=
+/* Slot 2n is the high nibble of its register, 2n + 1 the low one. */=0A=
+static u8 sit9531x_prio_slot_get(u8 val, u8 slot)=0A=
+{=0A=
+	if (slot & 1)=0A=
+		return val & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+=0A=
+	return val >> SIT9531X_PRIO_HI_SHIFT;=0A=
+}=0A=
+=0A=
+static void sit9531x_prio_mask_build(struct sit9531x_dev *sitdev, u8 pll_i=
dx,=0A=
+				     const u8 *srcs)=0A=
+{=0A=
+	u16 mask =3D 0;=0A=
+	u8 slot;=0A=
+=0A=
+	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
+		u8 src =3D srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+=0A=
+		if (sit9531x_prio_src_usable(src))=0A=
+			mask |=3D BIT(src);=0A=
+	}=0A=
+=0A=
+	sitdev->chan[pll_idx].prio_mask =3D mask;=0A=
+}=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_id=
x,=0A=
+				    u8 *srcs)=0A=
+{=0A=
+	u8 val =3D 0, slot;=0A=
+	int rc;=0A=
+=0A=
+	/* Two slots share a register; read each register once */=0A=
+	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
+		if (!(slot % SIT9531X_PRIO_SLOTS_PER_REG)) {=0A=
+			rc =3D sit9531x_read_u8(sitdev,=0A=
+					      sit9531x_prio_reg(pll_idx, slot),=0A=
+					      &val);=0A=
+			if (rc)=0A=
+				return rc;=0A=
+		}=0A=
+=0A=
+		srcs[slot] =3D sit9531x_prio_slot_get(val, slot);=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The latches INTRB reports: every source of INTR_MASK_1..9, each with it=
s=0A=
+ * defined bits; the other bits are reserved. If INTRB stays asserted with=
=0A=
+ * none of them set, the handler returns IRQ_NONE and the core disables a=
=0A=
+ * level line; with either trigger type the poll keeps monitoring the part=
.=0A=
+ */=0A=
+static const struct {=0A=
+	unsigned int reg;=0A=
+	u8 bits;=0A=
+} sit9531x_notifs[] =3D {=0A=
+	{ SIT9531X_REG_OUTER_LOL_NOTIF, GENMASK(3, 0) },=0A=
+	{ SIT9531X_REG_HO_FREEZE_NOTIF, GENMASK(7, 6) | GENMASK(3, 0) },=0A=
+	{ SIT9531X_REG_PLL_INNER_LOL_NOTIF, GENMASK(7, 6) | GENMASK(3, 0) },=0A=
+	{ SIT9531X_REG_CMON_NOTIF, GENMASK(5, 4) | GENMASK(1, 0) },=0A=
+	{ SIT9531X_REG_EEPROM_NOTIF, GENMASK(7, 0) },=0A=
+	{ SIT9531X_REG_EEPROM_BUS_NOTIF, GENMASK(4, 0) },=0A=
+	{ SIT9531X_CLKMON_P_NOTIF_01, GENMASK(7, 0) },=0A=
+	{ SIT9531X_CLKMON_P_NOTIF_23, GENMASK(7, 0) },=0A=
+	{ SIT9531X_CLKMON_N_NOTIF_01, GENMASK(7, 0) },=0A=
+	{ SIT9531X_CLKMON_N_NOTIF_23, GENMASK(7, 0) },=0A=
+};=0A=
+=0A=
+/*=0A=
+ * Write back the set bits of each write-1-to-clear latch; @latched is tru=
e if=0A=
+ * any was set. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_clear_notifications(struct sit9531x_dev *sitdev,=0A=
+					bool *latched)=0A=
+{=0A=
+	unsigned int i;=0A=
+	u8 val;=0A=
+	int rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	*latched =3D false;=0A=
+	for (i =3D 0; i < ARRAY_SIZE(sit9531x_notifs); i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, sit9531x_notifs[i].reg, &val);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		val &=3D sit9531x_notifs[i].bits;=0A=
+		if (!val)=0A=
+			continue;=0A=
+		*latched =3D true;=0A=
+		rc =3D sit9531x_write_u8(sitdev, sit9531x_notifs[i].reg, val);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* Read the lane's receiver state from the Page 0x02 force and state bits =
*/=0A=
+static int sit9531x_ref_state_fetch(struct sit9531x_dev *sitdev, u8 index)=
=0A=
+{=0A=
+	unsigned int force_reg, state_reg;=0A=
+	struct sit9531x_ref *ref;=0A=
+	u8 pair, force, state;=0A=
+	int rc;=0A=
+=0A=
+	/* The XO (index SIT9531X_MAX_INPUTS) has no receiver to read. */=0A=
+	if (index >=3D SIT9531X_MAX_INPUTS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	ref =3D &sitdev->ref[index];=0A=
+	pair =3D sit9531x_input_pair(index);=0A=
+=0A=
+	/*=0A=
+	 * A lane is disabled only while its force bit overrides it off; with=0A=
+	 * the force bit clear the loaded configuration sets it.=0A=
+	 */=0A=
+	sit9531x_input_get_regs(sitdev, index, &force_reg, &state_reg);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, force_reg, &force);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D sit9531x_read_u8(sitdev, state_reg, &state);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	ref->enabled =3D !((force & BIT(pair)) && !(state & BIT(pair)));=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read CLKINx_INPUT_MODE into both lanes of the pair; a pair with neither=
 SE=0A=
+ * lane enabled is differential.=0A=
+ */=0A=
+static int sit9531x_input_mode_fetch(struct sit9531x_dev *sitdev, u8 pair)=
=0A=
+{=0A=
+	enum sit9531x_signal_mode sig_mode;=0A=
+	u8 mode;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_IN_MODE(pair), &mode);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	if (mode & (SIT9531X_IN_MODE_SE_P_EN | SIT9531X_IN_MODE_SE_N_EN))=0A=
+		sig_mode =3D SIT9531X_MODE_SE;=0A=
+	else=0A=
+		sig_mode =3D SIT9531X_MODE_DE;=0A=
+=0A=
+	sitdev->ref[pair * 2].sig_mode =3D sig_mode;=0A=
+	sitdev->ref[pair * 2 + 1].sig_mode =3D sig_mode;=0A=
+=0A=
+	dev_dbg(sitdev->dev, "CLKIN%u mode reg 0x%02x -> %s\n", pair, mode,=0A=
+		sig_mode =3D=3D SIT9531X_MODE_DE ? "differential" : "single-ended");=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* Read the PLL active-state bit (PLL page reg 0x02 bit 0). */=0A=
+static int sit9531x_pll_is_active(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
+				  bool *active)=0A=
+{=0A=
+	int rc;=0A=
+	u8 v;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_ACTIVE, &v)=
;=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	*active =3D !!(v & SIT9531X_PLL_ACTIVE_BIT);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Manual active select (PLL_CONFIG1F_PLL bit 6) uses the table writes and=
 is=0A=
+ * reported AUTOMATIC. Manual input select (MISCINNER_PLL bit 5) uses the=
=0A=
+ * input-select pins, or GPIO_INPUT_FUNC_CTRL5..8 when bit 4 is set, and i=
s=0A=
+ * reported MANUAL. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_chan_select_fetch(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	bool manual_input =3D false;=0A=
+	u8 cfg, misc, sel;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_CONFIG1F,=
=0A=
+				  &cfg);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	if (!(cfg & SIT9531X_PLL_CONFIG1F_MANUAL_SEL))=0A=
+		goto record;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_MISCINNER,=
=0A=
+				  &misc);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	if (!(misc & SIT9531X_PLL_MISCINNER_MAN_IN_SEL)) {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: manual active select, the selection uses the priorities\n",=0A=
+			'A' + pll_idx);=0A=
+		goto record;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_MAN_IN_SEL(pll_idx), &sel);=
=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	manual_input =3D true;=0A=
+	if (sel & SIT9531X_MAN_IN_SEL_FROM_REG) {=0A=
+		sel =3D FIELD_GET(SIT9531X_MAN_IN_SEL_MASK, sel);=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: the profile selects its reference from the register, input code=
 %u; reported as manual\n",=0A=
+			'A' + pll_idx, sel);=0A=
+	} else {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: the profile selects its reference from the input-select pins; r=
eported as manual\n",=0A=
+			'A' + pll_idx);=0A=
+	}=0A=
+=0A=
+record:=0A=
+	chan->manual_input =3D manual_input;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read the PLL's run, lock and holdover state, mode, selection and priori=
ty=0A=
+ * table.=0A=
+ */=0A=
+static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx)=0A=
+{=0A=
+	u8 status, outer_lol, input_sel, inner_lol, ho_freeze, activesel_reg;=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8 pll_status_1;=0A=
+	bool active;=0A=
+	int rc;=0A=
+=0A=
+	/*=0A=
+	 * On an inactive PLL the loss-of-lock bit stays clear and reads as=0A=
+	 * locked.=0A=
+	 */=0A=
+	rc =3D sit9531x_pll_is_active(sitdev, pll_idx, &active);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_STATUS, &status);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_OUTER_LOL_STATUS,=0A=
+			      &outer_lol);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/*=0A=
+	 * The active selection is CLK_ACTIVESEL_PLL, the low nibble of the last=
=0A=
+	 * register of the PLL's Page 1 priority block. PLL-page 0x29 is a=0A=
+	 * config register.=0A=
+	 */=0A=
+	activesel_reg =3D SIT9531X_PRIO_BASE_REG +=0A=
+			SIT9531X_PRIO_REGS_PER_PLL * pll_idx +=0A=
+			SIT9531X_PRIO_ACTIVESEL_OFF;=0A=
+	rc =3D sit9531x_read_u8(sitdev,=0A=
+			      SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,=0A=
+					   activesel_reg),=0A=
+			      &input_sel);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_PLL_INNER_LOL_STATUS,=0A=
+			      &inner_lol);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_HO_FREEZE_STATUS,=0A=
+			      &ho_freeze);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_STATUS_1,=
=0A=
+				  &pll_status_1);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_prio_table_read(sitdev, pll_idx, srcs);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sit9531x_prio_mask_build(sitdev, pll_idx, srcs);=0A=
+=0A=
+	/* STATUS_1_GENERIC reports loss of lock, so invert it. */=0A=
+	chan->active =3D active;=0A=
+	chan->locked =3D active && !(outer_lol & BIT(pll_idx));=0A=
+	chan->mode =3D !!(status & SIT9531X_PLL_STATUS_OUTER_DIS);=0A=
+	chan->selected_ref =3D=0A=
+		sit9531x_hw_src_input(input_sel & SIT9531X_PRIO_NIBBLE_MASK);=0A=
+	chan->inner_lol =3D !!(inner_lol & BIT(pll_idx));=0A=
+	chan->ho_freeze =3D !!(ho_freeze & BIT(pll_idx));=0A=
+	chan->ho_valid =3D !!(pll_status_1 & SIT9531X_PLL_STATUS_1_HO_VALID);=0A=
+	chan->stale =3D false;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read routing from the PLL output map registers and drive state from the=
 Hi-Z=0A=
+ * force bits.=0A=
+ */=0A=
+static int sit9531x_out_state_fetch(struct sit9531x_dev *sitdev, u8 index)=
=0A=
+{=0A=
+	struct sit9531x_out *out =3D &sitdev->out[index];=0A=
+	u8 map_lo, map_hi, slot, bit, claimed;=0A=
+	bool muted, part;=0A=
+	int pll_idx;=0A=
+	u16 mask;=0A=
+	int rc;=0A=
+=0A=
+	slot =3D sitdev->info->clkout_map[index];=0A=
+=0A=
+	rc =3D sit9531x_output_mode_fetch(sitdev, index);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_output_forced_hiz(sitdev, index, &muted, &part);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sitdev->out[index].part_muted =3D part;=0A=
+=0A=
+	/*=0A=
+	 * Each PLL page holds a 12-bit output-enable mask: OUT_MAP_LO bits 0-7=
=0A=
+	 * and OUT_MAP_HI[3:0] bits 8-11. PLLA and PLLB map slot n to bit n,=0A=
+	 * PLLC and PLLD to bit 11 - n, as in the documented procedures.=0A=
+	 */=0A=
+	claimed =3D 0;=0A=
+	for (pll_idx =3D 0; pll_idx < SIT9531X_NUM_PLLS; pll_idx++) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_OUT_MAP_LO, &map_lo);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_OUT_MAP_HI, &map_hi);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+=0A=
+		mask =3D map_lo | (map_hi & GENMASK(3, 0)) << 8;=0A=
+		bit =3D pll_idx < 2 ? slot : SIT9531X_MAX_OUTPUTS - 1 - slot;=0A=
+		if (mask & BIT(bit))=0A=
+			claimed |=3D BIT(pll_idx);=0A=
+	}=0A=
+=0A=
+	if (!claimed) {=0A=
+		out->pll_idx =3D 0;=0A=
+		out->routed =3D false;=0A=
+		out->enabled =3D false;=0A=
+		return 0;=0A=
+	}=0A=
+=0A=
+	out->pll_idx =3D __ffs(claimed);=0A=
+	out->routed =3D true;=0A=
+	out->enabled =3D !muted;=0A=
+=0A=
+	if (claimed & (claimed - 1))=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "OUT%u is in the output-enable mask of more than one PLL (0x%x); takin=
g PLL%c\n",=0A=
+			 index, claimed, 'A' + out->pll_idx);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Build ref->pll_mask from the priority tables of the PLLs that select by=
=0A=
+ * priority; it decides when a receiver may be powered down. Needs the sel=
ect=0A=
+ * modes. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_ref_pll_mask_fetch(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8 pll_idx, slot, index;=0A=
+	int rc;=0A=
+=0A=
+	for (pll_idx =3D 0; pll_idx < SIT9531X_NUM_PLLS; pll_idx++) {=0A=
+		/* A PLL on manual input select does not use its table */=0A=
+		if (sitdev->chan[pll_idx].manual_input)=0A=
+			continue;=0A=
+=0A=
+		rc =3D sit9531x_prio_table_read(sitdev, pll_idx, srcs);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+=0A=
+		for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
+			index =3D sit9531x_hw_src_input(srcs[slot]);=0A=
+			if (index >=3D sitdev->info->num_inputs)=0A=
+				continue;=0A=
+=0A=
+			/*=0A=
+			 * A differential pair exposes only its P lane; count an=0A=
+			 * N-lane entry as the P lane.=0A=
+			 */=0A=
+			if (sit9531x_input_is_n(index) &&=0A=
+			    sitdev->ref[index].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
+				index--;=0A=
+=0A=
+			sitdev->ref[index].pll_mask |=3D BIT(pll_idx);=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* An OCXO_SEL field: 0 is the XO, 1 PLLA's output, 2 PLLD's */=0A=
+static u8 sit9531x_ocxo_feed_decode(struct sit9531x_dev *sitdev, u8 pll,=
=0A=
+				    u8 sel)=0A=
+{=0A=
+	switch (sel) {=0A=
+	case 0:=0A=
+		return SIT9531X_OCXO_XO;=0A=
+	case 1:=0A=
+		return 0;=0A=
+	case 2:=0A=
+		return 3;=0A=
+	default:=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "PLL%c: OCXO_SEL %u is reserved; source 5 has no pin\n",=0A=
+			 'A' + pll, sel);=0A=
+		return SIT9531X_OCXO_NONE;=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read what OCXO_SEL makes source 5 of each PLL's table: the XO, or PLLA'=
s=0A=
+ * or PLLD's output. The choice is the profile's; the driver does not writ=
e=0A=
+ * it.=0A=
+ */=0A=
+static int sit9531x_ocxo_feed_fetch(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 bd, ac, sel[SIT9531X_NUM_PLLS], i;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_OCXO_SEL_BD, &bd);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_OCXO_SEL_AC, &ac);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* In the coding of PLLB's and PLLC's fields: 1 PLLA, 2 PLLD */=0A=
+	sel[0] =3D (ac & BIT(SIT9531X_OCXO_SEL_PLLA_BIT)) ? 2 : 0;=0A=
+	sel[1] =3D FIELD_GET(SIT9531X_OCXO_SEL_PLLB_MASK, bd);=0A=
+	sel[2] =3D FIELD_GET(SIT9531X_OCXO_SEL_PLLC_MASK, ac);=0A=
+	sel[3] =3D (bd & BIT(SIT9531X_OCXO_SEL_PLLD_BIT)) ? 1 : 0;=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++)=0A=
+		sitdev->ocxo_feed[i] =3D=0A=
+			sit9531x_ocxo_feed_decode(sitdev, i, sel[i]);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc;=0A=
+	u8 i;=0A=
+=0A=
+	rc =3D sit9531x_ocxo_feed_fetch(sitdev);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev, "Failed to read OCXO_SEL: %d\n", rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	/* Detect SE/DE configuration before any per-lane access */=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs / 2; i++) {=0A=
+		rc =3D sit9531x_input_mode_fetch(sitdev, i);=0A=
+		if (rc) {=0A=
+			dev_err(sitdev->dev,=0A=
+				"Failed to fetch CLKIN%u mode: %d\n", i, rc);=0A=
+			return rc;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs; i++) {=0A=
+		rc =3D sit9531x_ref_state_fetch(sitdev, i);=0A=
+		if (rc) {=0A=
+			dev_err(sitdev->dev,=0A=
+				"Failed to fetch input %u state: %d\n", i, rc);=0A=
+			return rc;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
+		mutex_lock(&sitdev->multiop_lock);=0A=
+		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		if (rc) {=0A=
+			dev_err(sitdev->dev,=0A=
+				"Failed to fetch output %u state: %d\n", i, rc);=0A=
+			return rc;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		rc =3D sit9531x_chan_select_fetch(sitdev, i);=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_chan_state_fetch(sitdev, i);=0A=
+		if (rc)=0A=
+			break;=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev, "Failed to fetch PLL%c state: %d\n",=0A=
+			'A' + i, rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	rc =3D sit9531x_ref_pll_mask_fetch(sitdev);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev,=0A=
+			"Failed to fetch input priority tables: %d\n", rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static void sit9531x_dev_ref_states_update(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int i, rc;=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs; i++) {=0A=
+		rc =3D sit9531x_ref_state_fetch(sitdev, i);=0A=
+		if (rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "Failed to get REF%u status: %d\n", i, rc);=0A=
+	}=0A=
+}=0A=
+=0A=
+static void sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)=
=0A=
+{=0A=
+	int i, rc;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		rc =3D sit9531x_chan_state_fetch(sitdev, i);=0A=
+		if (rc) {=0A=
+			sitdev->chan[i].stale =3D true;=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "Failed to get PLL%c state: %d\n",=0A=
+				 'A' + i, rc);=0A=
+		}=0A=
+	}=0A=
+}=0A=
+=0A=
+static void sit9531x_dev_periodic_work(struct kthread_work *work)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D container_of(work, struct sit9531x_dev,=
=0A=
+						   work.work);=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	bool latched;=0A=
+	int rc;=0A=
+=0A=
+	/*=0A=
+	 * Release multiop_lock before the change checks: their notifications=0A=
+	 * take DPLL-subsystem locks, which nest outside it.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	/*=0A=
+	 * The latches are W1C; left set, they keep INTRB asserted. Clear them=0A=
+	 * before the state reads: a latch set after the clear is either seen=0A=
+	 * by the reads or asserts INTRB again, and the IRQ queues a tick.=0A=
+	 */=0A=
+	rc =3D sit9531x_clear_notifications(sitdev, &latched);=0A=
+	if (rc)=0A=
+		dev_warn_ratelimited(sitdev->dev,=0A=
+				     "Failed to clear notifications: %d\n",=0A=
+				     rc);=0A=
+	/* The latches clear again: the interrupt takes over once more */=0A=
+	if (!rc && sitdev->irq_off && sitdev->irq) {=0A=
+		sitdev->irq_off =3D false;=0A=
+		sitdev->irq_ack_fails =3D 0;=0A=
+		enable_irq(sitdev->irq);=0A=
+		dev_info(sitdev->dev, "IRQ %d enabled again\n", sitdev->irq);=0A=
+	}=0A=
+	sit9531x_dev_ref_states_update(sitdev);=0A=
+	sit9531x_dev_chan_states_update(sitdev);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list)=0A=
+		sit9531x_dpll_changes_check(sitdpll);=0A=
+=0A=
+	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work,=0A=
+				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS));=0A=
+}=0A=
+=0A=
+/* At unbind the poll stops enabling the line it disabled */=0A=
+static void sit9531x_irq_keep_off(void *data)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D data;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sitdev->irq_off =3D false;=0A=
+	sitdev->irq =3D 0;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+}=0A=
+=0A=
+/* Queue an immediate poll tick; polling continues as a fallback. */=0A=
+static irqreturn_t sit9531x_irq_thread_fn(int irq, void *data)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D data;=0A=
+	bool latched, again;=0A=
+	int rc;=0A=
+	u8 pass;=0A=
+=0A=
+	/*=0A=
+	 * Acknowledge here: IRQF_ONESHOT unmasks the line on return, and a=0A=
+	 * still-asserted INTRB would fire again at once. A latch set during a=0A=
+	 * pass keeps INTRB low, which an edge-triggered line does not report.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	rc =3D sit9531x_clear_notifications(sitdev, &latched);=0A=
+	again =3D latched;=0A=
+	for (pass =3D 1; !rc && again && pass < SIT9531X_IRQ_CLEAR_PASSES; pass++=
)=0A=
+		if (sit9531x_clear_notifications(sitdev, &again))=0A=
+			break;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	if (rc) {=0A=
+		dev_warn_ratelimited(sitdev->dev,=0A=
+				     "IRQ: failed to clear notifications: %d\n",=0A=
+				     rc);=0A=
+		if (++sitdev->irq_ack_fails < SIT9531X_IRQ_ACK_TRIES)=0A=
+			return IRQ_NONE;=0A=
+=0A=
+		dev_err(sitdev->dev,=0A=
+			"IRQ %d disabled: notifications cannot be cleared, polling until they c=
an\n",=0A=
+			irq);=0A=
+		mutex_lock(&sitdev->multiop_lock);=0A=
+		sitdev->irq_off =3D true;=0A=
+		disable_irq_nosync(irq);=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return IRQ_NONE;=0A=
+	}=0A=
+=0A=
+	sitdev->irq_ack_fails =3D 0;=0A=
+	/* No latch set: the core counts the interrupt as unhandled */=0A=
+	if (!latched)=0A=
+		return IRQ_NONE;=0A=
+=0A=
+	kthread_mod_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
+	return IRQ_HANDLED;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Report the loaded EEPROM profile and warn on a bad load. Caller must ho=
ld=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+static void sit9531x_eeprom_state_report(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u32 rec_crc =3D 0, cal_crc =3D 0, prof_id =3D 0;=0A=
+	u8 notif, v;=0A=
+	int rc, i;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	/* Profile id: three bytes, least significant first. */=0A=
+	for (i =3D 2; i >=3D 0; i--) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_PROFILE_ID + i, &v);=0A=
+		if (rc)=0A=
+			return;=0A=
+		prof_id =3D prof_id << 8 | v;=0A=
+	}=0A=
+=0A=
+	dev_dbg(sitdev->dev, "profile id %u\n", prof_id);=0A=
+=0A=
+	/* Both CRCs: four bytes, most significant first. */=0A=
+	for (i =3D 0; i < 4; i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_REC_CRC + i, &v);=0A=
+		if (rc)=0A=
+			return;=0A=
+		rec_crc =3D rec_crc << 8 | v;=0A=
+=0A=
+		rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_CAL_CRC + i, &v);=0A=
+		if (rc)=0A=
+			return;=0A=
+		cal_crc =3D cal_crc << 8 | v;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_EEPROM_NOTIF, &notif);=0A=
+	if (rc)=0A=
+		return;=0A=
+=0A=
+	/*=0A=
+	 * A clean load sets only the read-done bit, and the poll acknowledges=0A=
+	 * it with the other latches, so a later probe reads it clear. Both=0A=
+	 * CRCs zero means no EEPROM read happened: the configuration was=0A=
+	 * pushed over I2C.=0A=
+	 */=0A=
+	if (!rec_crc && !cal_crc)=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"no EEPROM profile (configuration pushed over I2C)\n");=0A=
+	else if (rec_crc !=3D cal_crc)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "EEPROM CRC mismatch: stored %08x, computed %08x\n",=0A=
+			 rec_crc, cal_crc);=0A=
+	else if (notif & ~SIT9531X_EEPROM_READ_DONE)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "EEPROM read reported defects (notify %02x)\n",=0A=
+			 notif);=0A=
+	else=0A=
+		dev_dbg(sitdev->dev, "EEPROM profile loaded, CRC %08x\n",=0A=
+			cal_crc);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Report which PLLs are active; an unused PLL never goes active. Caller m=
ust=0A=
+ * hold sitdev->multiop_lock.=0A=
+ */=0A=
+static void sit9531x_pll_states_report(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	unsigned int idx, i;=0A=
+	bool routed;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		if (sitdev->chan[i].active) {=0A=
+			dev_dbg(sitdev->dev, "PLL%c active\n", 'A' + i);=0A=
+			continue;=0A=
+		}=0A=
+=0A=
+		routed =3D false;=0A=
+		for (idx =3D 0; idx < sitdev->info->num_outputs; idx++) {=0A=
+			const struct sit9531x_out *out;=0A=
+=0A=
+			out =3D sit9531x_out_state_get(sitdev, idx);=0A=
+			if (out->routed && out->pll_idx =3D=3D i) {=0A=
+				routed =3D true;=0A=
+				break;=0A=
+			}=0A=
+		}=0A=
+=0A=
+		if (routed)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c drives outputs but is not in its active state\n",=0A=
+				 'A' + i);=0A=
+		else=0A=
+			dev_dbg(sitdev->dev, "PLL%c unused by the loaded configuration\n",=0A=
+				'A' + i);=0A=
+	}=0A=
+}=0A=
+=0A=
+static int sit9531x_dev_start(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_dev_state_fetch(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_eeprom_state_report(sitdev);=0A=
+	sit9531x_pll_states_report(sitdev);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
+		rc =3D sit9531x_dpll_register(sitdpll);=0A=
+		if (rc) {=0A=
+			rc =3D dev_err_probe(sitdev->dev, rc,=0A=
+					   "Failed to register DPLL%u\n",=0A=
+					   sitdpll->id);=0A=
+			goto err_unregister;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
+=0A=
+	return 0;=0A=
+=0A=
+err_unregister:=0A=
+	list_for_each_entry_continue_reverse(sitdpll, &sitdev->dplls, list)=0A=
+		sit9531x_dpll_unregister(sitdpll);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static void sit9531x_dev_stop(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+=0A=
+	kthread_cancel_delayed_work_sync(&sitdev->work);=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
+		if (sitdpll->dpll_dev)=0A=
+			sit9531x_dpll_unregister(sitdpll);=0A=
+	}=0A=
+}=0A=
+=0A=
+static struct sit9531x_dpll_pin *=0A=
+sit9531x_dpll_pin_alloc(struct sit9531x_dpll *sitdpll,=0A=
+			enum dpll_pin_direction dir, u8 id)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *pin;=0A=
 =0A=
-/* Caller holds page_lock. */=0A=
-static int sit9531x_page_select(struct sit9531x_dev *sitdev, int page)=0A=
+	pin =3D kzalloc_obj(*pin, GFP_KERNEL);=0A=
+	if (!pin)=0A=
+		return ERR_PTR(-ENOMEM);=0A=
+=0A=
+	pin->dpll =3D sitdpll;=0A=
+	pin->dir =3D dir;=0A=
+	pin->id =3D id;=0A=
+=0A=
+	return pin;=0A=
+}=0A=
+=0A=
+/* @index is the pin's absolute index in the clock_id namespace. */=0A=
+static int sit9531x_dpll_pin_register(struct sit9531x_dpll_pin *pin,=0A=
+				      u32 index)=0A=
 {=0A=
+	struct sit9531x_dpll *sitdpll =3D pin->dpll;=0A=
+	struct sit9531x_pin_props *props;=0A=
+	u8 feed;=0A=
 	int rc;=0A=
 =0A=
-	if (sitdev->page =3D=3D page)=0A=
-		return 0;=0A=
+	props =3D sit9531x_pin_props_get(sitdpll->dev, pin->dir, pin->id);=0A=
+	if (IS_ERR(props))=0A=
+		return PTR_ERR(props);=0A=
 =0A=
-	sitdev->page =3D -1;=0A=
-	rc =3D regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, page);=0A=
+	/*=0A=
+	 * Another PLL's output as source 5 is a separate pin, named after=0A=
+	 * that PLL.=0A=
+	 */=0A=
+	feed =3D sitdpll->dev->ocxo_feed[sitdpll->id];=0A=
+	if (pin->dir =3D=3D DPLL_PIN_DIRECTION_INPUT &&=0A=
+	    pin->id =3D=3D SIT9531X_MAX_INPUTS && feed !=3D SIT9531X_OCXO_XO) {=
=0A=
+		snprintf(props->package_label, sizeof(props->package_label),=0A=
+			 "PLL%c", 'A' + feed);=0A=
+		kfree(props->dpll_props.freq_supported);=0A=
+		props->dpll_props.freq_supported =3D NULL;=0A=
+		props->dpll_props.freq_supported_num =3D 0;=0A=
+		index =3D SIT9531X_NUM_PINS_TOTAL + feed;=0A=
+	}=0A=
+=0A=
+	strscpy(pin->label, props->package_label, sizeof(pin->label));=0A=
+	pin->fwnode =3D fwnode_handle_get(props->fwnode);=0A=
+=0A=
+	pin->dpll_pin =3D dpll_pin_get(sitdpll->dev->clock_id, index,=0A=
+				     THIS_MODULE, &props->dpll_props,=0A=
+				     &pin->tracker);=0A=
+	if (IS_ERR(pin->dpll_pin)) {=0A=
+		rc =3D PTR_ERR(pin->dpll_pin);=0A=
+		goto err_pin_get;=0A=
+	}=0A=
+	dpll_pin_fwnode_set(pin->dpll_pin, props->fwnode);=0A=
+=0A=
+	rc =3D dpll_pin_register(sitdpll->dpll_dev, pin->dpll_pin,=0A=
+			       sit9531x_dpll_pin_ops_get(pin), pin);=0A=
 	if (rc)=0A=
-		return rc;=0A=
-	sitdev->page =3D page;=0A=
+		goto err_register;=0A=
+=0A=
+	sit9531x_pin_props_put(props);=0A=
 =0A=
 	return 0;=0A=
+=0A=
+err_register:=0A=
+	dpll_pin_put(pin->dpll_pin, &pin->tracker);=0A=
+err_pin_get:=0A=
+	pin->dpll_pin =3D NULL;=0A=
+	fwnode_handle_put(pin->fwnode);=0A=
+	pin->fwnode =3D NULL;=0A=
+	sit9531x_pin_props_put(props);=0A=
+=0A=
+	return rc;=0A=
 }=0A=
 =0A=
-/*=0A=
- * Leave page 0 selected when the driver lets go of the part, the page it =
comes=0A=
- * out of reset with, so whatever reads it next (I2C tools, the next probe=
)=0A=
- * finds it there. Written without the cache: user space may have moved it=
.=0A=
- */=0A=
-static void sit9531x_page_reset(void *ptr)=0A=
+static void sit9531x_dpll_pin_unregister(struct sit9531x_dpll_pin *pin)=0A=
 {=0A=
-	struct sit9531x_dev *sitdev =3D ptr;=0A=
+	struct sit9531x_dpll *sitdpll =3D pin->dpll;=0A=
+	struct dpll_pin *dpll_pin =3D pin->dpll_pin;=0A=
 =0A=
-	mutex_lock(&sitdev->page_lock);=0A=
-	if (regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, 0))=0A=
-		sitdev->page =3D -1;=0A=
-	else=0A=
-		sitdev->page =3D 0;=0A=
-	mutex_unlock(&sitdev->page_lock);=0A=
+	/*=0A=
+	 * Clear before unregistering: callbacks test it under the DPLL device=0A=
+	 * lock, which dpll_pin_unregister() also takes.=0A=
+	 */=0A=
+	pin->dpll_pin =3D NULL;=0A=
+=0A=
+	dpll_pin_unregister(sitdpll->dpll_dev, dpll_pin,=0A=
+			    sit9531x_dpll_pin_ops_get(pin), pin);=0A=
+	dpll_pin_put(dpll_pin, &pin->tracker);=0A=
+=0A=
+	fwnode_handle_put(pin->fwnode);=0A=
+	pin->fwnode =3D NULL;=0A=
 }=0A=
 =0A=
-/* Caller holds page_lock. */=0A=
-static int sit9531x_read_locked(struct sit9531x_dev *sitdev, unsigned int =
reg,=0A=
-				unsigned int *val)=0A=
+static void sit9531x_dpll_pins_unregister(struct sit9531x_dpll *sitdpll)=
=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	struct sit9531x_dpll_pin *pin, *next;=0A=
+	LIST_HEAD(dead);=0A=
+=0A=
+	/*=0A=
+	 * Not under multiop_lock: the unregister takes the DPLL device lock,=0A=
+	 * which nests outside it.=0A=
+	 */=0A=
+	list_for_each_entry(pin, &sitdpll->pins, list)=0A=
+		sit9531x_dpll_pin_unregister(pin);=0A=
+=0A=
+	/*=0A=
+	 * Detached under multiop_lock, as every list change is; the poll is=0A=
+	 * already canceled or not yet queued.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	list_splice_init(&sitdpll->pins, &dead);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	list_for_each_entry_safe(pin, next, &dead, list) {=0A=
+		list_del(&pin->list);=0A=
+		kfree(pin);=0A=
+	}=0A=
+}=0A=
+=0A=
+/* Check if the pin class has a state callback, which the DPLL core requir=
es */=0A=
+static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdpll=
,=0A=
+					     enum dpll_pin_direction dir,=0A=
+					     u8 index)=0A=
 {=0A=
+	if (dir !=3D DPLL_PIN_DIRECTION_INPUT)=0A=
+		return false;=0A=
+=0A=
+	return index =3D=3D SIT9531X_MAX_INPUTS &&=0A=
+	       sitdpll->dev->ocxo_feed[sitdpll->id] !=3D SIT9531X_OCXO_NONE;=0A=
+}=0A=
+=0A=
+static int sit9531x_dpll_pins_register(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *pin;=0A=
+	enum dpll_pin_direction dir;=0A=
+	u8 id, index;=0A=
 	int rc;=0A=
 =0A=
-	rc =3D sit9531x_page_select(sitdev, SIT9531X_REG_PAGE(reg));=0A=
-	if (rc)=0A=
+	for (index =3D 0; index < SIT9531X_NUM_PINS_TOTAL; index++) {=0A=
+		if (index < SIT9531X_NUM_INPUT_PINS) {=0A=
+			id =3D index;=0A=
+			dir =3D DPLL_PIN_DIRECTION_INPUT;=0A=
+		} else {=0A=
+			id =3D index - SIT9531X_NUM_INPUT_PINS;=0A=
+			dir =3D DPLL_PIN_DIRECTION_OUTPUT;=0A=
+		}=0A=
+=0A=
+		if (!sit9531x_dpll_pin_is_registrable(sitdpll, dir, id))=0A=
+			continue;=0A=
+=0A=
+		pin =3D sit9531x_dpll_pin_alloc(sitdpll, dir, id);=0A=
+		if (IS_ERR(pin)) {=0A=
+			rc =3D PTR_ERR(pin);=0A=
+			goto error;=0A=
+		}=0A=
+=0A=
+		rc =3D sit9531x_dpll_pin_register(pin, index);=0A=
+		if (rc) {=0A=
+			kfree(pin);=0A=
+			goto error;=0A=
+		}=0A=
+=0A=
+		/* List changes are made under multiop_lock */=0A=
+		mutex_lock(&sitdpll->dev->multiop_lock);=0A=
+		list_add(&pin->list, &sitdpll->pins);=0A=
+		mutex_unlock(&sitdpll->dev->multiop_lock);=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+=0A=
+error:=0A=
+	sit9531x_dpll_pins_unregister(sitdpll);=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static int sit9531x_dpll_device_register(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	int rc;=0A=
+=0A=
+	sitdpll->dpll_dev =3D dpll_device_get(sitdev->clock_id, sitdpll->id,=0A=
+					    THIS_MODULE, &sitdpll->tracker);=0A=
+	if (IS_ERR(sitdpll->dpll_dev)) {=0A=
+		rc =3D PTR_ERR(sitdpll->dpll_dev);=0A=
+		sitdpll->dpll_dev =3D NULL;=0A=
 		return rc;=0A=
-	rc =3D regmap_read(sitdev->regmap, SIT9531X_REG_OFFSET(reg), val);=0A=
-	if (rc)=0A=
-		sitdev->page =3D -1;=0A=
+	}=0A=
+=0A=
+	rc =3D dpll_device_register(sitdpll->dpll_dev,=0A=
+				  sit9531x_prop_dpll_type_get(sitdev,=0A=
+							      sitdpll->id),=0A=
+				  &sit9531x_dpll_device_ops, sitdpll);=0A=
+	if (rc) {=0A=
+		dpll_device_put(sitdpll->dpll_dev, &sitdpll->tracker);=0A=
+		sitdpll->dpll_dev =3D NULL;=0A=
+	}=0A=
 =0A=
 	return rc;=0A=
 }=0A=
 =0A=
-/* @reg is a SIT9531X_REG(page, offset) value. */=0A=
-int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
-		     u8 *val)=0A=
+static void sit9531x_dpll_device_unregister(struct sit9531x_dpll *sitdpll)=
=0A=
+{=0A=
+	dpll_device_unregister(sitdpll->dpll_dev, &sit9531x_dpll_device_ops,=0A=
+			       sitdpll);=0A=
+	dpll_device_put(sitdpll->dpll_dev, &sitdpll->tracker);=0A=
+	sitdpll->dpll_dev =3D NULL;=0A=
+}=0A=
+=0A=
+struct sit9531x_dpll *sit9531x_dpll_alloc(struct sit9531x_dev *sitdev, u8 =
ch)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+=0A=
+	sitdpll =3D kzalloc_obj(*sitdpll, GFP_KERNEL);=0A=
+	if (!sitdpll)=0A=
+		return ERR_PTR(-ENOMEM);=0A=
+=0A=
+	sitdpll->dev =3D sitdev;=0A=
+	sitdpll->id =3D ch;=0A=
+	sitdpll->lock_status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
+	sitdpll->lock_status_error =3D DPLL_LOCK_STATUS_ERROR_NONE;=0A=
+	INIT_LIST_HEAD(&sitdpll->pins);=0A=
+=0A=
+	return sitdpll;=0A=
+}=0A=
+=0A=
+void sit9531x_dpll_free(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	kfree(sitdpll);=0A=
+}=0A=
+=0A=
+int sit9531x_dpll_register(struct sit9531x_dpll *sitdpll)=0A=
 {=0A=
-	unsigned int tmp;=0A=
 	int rc;=0A=
 =0A=
-	mutex_lock(&sitdev->page_lock);=0A=
-	rc =3D sit9531x_read_locked(sitdev, reg, &tmp);=0A=
-	mutex_unlock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_dpll_device_register(sitdpll);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sit9531x_dpll_lock_status_baseline(sitdpll);=0A=
+=0A=
+	rc =3D sit9531x_dpll_pins_register(sitdpll);=0A=
 	if (rc) {=0A=
-		dev_err_ratelimited(sitdev->dev,=0A=
-				    "Failed to read page 0x%02x reg 0x%02x: %d\n",=0A=
-				    SIT9531X_REG_PAGE(reg),=0A=
-				    SIT9531X_REG_OFFSET(reg), rc);=0A=
+		sit9531x_dpll_device_unregister(sitdpll);=0A=
 		return rc;=0A=
 	}=0A=
-	*val =3D (u8)tmp;=0A=
 =0A=
 	return 0;=0A=
 }=0A=
 =0A=
+void sit9531x_dpll_unregister(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	sit9531x_dpll_pins_unregister(sitdpll);=0A=
+	sit9531x_dpll_device_unregister(sitdpll);=0A=
+}=0A=
+=0A=
+static void sit9531x_dpll_list_free(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll, *next;=0A=
+=0A=
+	list_for_each_entry_safe(sitdpll, next, &sitdev->dplls, list) {=0A=
+		list_del(&sitdpll->list);=0A=
+		sit9531x_dpll_free(sitdpll);=0A=
+	}=0A=
+}=0A=
+=0A=
+/* Runs only once the device is fully started, see the caller. */=0A=
+static void sit9531x_dev_dpll_fini(void *ptr)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D ptr;=0A=
+=0A=
+	sit9531x_dev_stop(sitdev);=0A=
+	kthread_destroy_worker(sitdev->kworker);=0A=
+	sit9531x_dpll_list_free(sitdev);=0A=
+}=0A=
+=0A=
+static int sit9531x_devm_dpll_init(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct kthread_worker *kworker;=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	unsigned int i;=0A=
+	int rc;=0A=
+=0A=
+	INIT_LIST_HEAD(&sitdev->dplls);=0A=
+	kthread_init_delayed_work(&sitdev->work, sit9531x_dev_periodic_work);=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sitdpll =3D sit9531x_dpll_alloc(sitdev, i);=0A=
+		if (IS_ERR(sitdpll)) {=0A=
+			rc =3D dev_err_probe(sitdev->dev, PTR_ERR(sitdpll),=0A=
+					   "Failed to alloc DPLL%u\n", i);=0A=
+			goto err_free_dplls;=0A=
+		}=0A=
+=0A=
+		list_add_tail(&sitdpll->list, &sitdev->dplls);=0A=
+	}=0A=
+=0A=
+	kworker =3D kthread_run_worker(0, "sit9531x-%s", dev_name(sitdev->dev));=
=0A=
+	if (IS_ERR(kworker)) {=0A=
+		rc =3D PTR_ERR(kworker);=0A=
+		goto err_free_dplls;=0A=
+	}=0A=
+	sitdev->kworker =3D kworker;=0A=
+=0A=
+	rc =3D sit9531x_dev_start(sitdev);=0A=
+	if (rc) {=0A=
+		rc =3D dev_err_probe(sitdev->dev, rc, "Failed to start device\n");=0A=
+		goto err_destroy_worker;=0A=
+	}=0A=
+=0A=
+	/* Added last: only now is every field the cleanup touches valid. */=0A=
+	return devm_add_action_or_reset(sitdev->dev, sit9531x_dev_dpll_fini,=0A=
+					sitdev);=0A=
+=0A=
+err_destroy_worker:=0A=
+	kthread_destroy_worker(sitdev->kworker);=0A=
+err_free_dplls:=0A=
+	sit9531x_dpll_list_free(sitdev);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* See SIT9531X_REG_VARIANT_ID: one byte, reg 0x03 is not part of it. */=
=0A=
 static int sit9531x_read_variant_id(struct sit9531x_dev *sitdev, u8 *id)=
=0A=
 {=0A=
 	return sit9531x_read_u8(sitdev, SIT9531X_REG_VARIANT_ID, id);=0A=
@@ -140,6 +1500,133 @@ static const struct sit9531x_chip_info *sit9531x_mat=
ch_variant(u8 id)=0A=
 	return NULL;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Build the clock id from the SiTime OUI, the I2C bus number and the I2C=
=0A=
+ * address.=0A=
+ */=0A=
+static int sit9531x_bus_clock_id(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int adap =3D i2c_adapter_id(sitdev->client->adapter);=0A=
+=0A=
+	/*=0A=
+	 * The part answers on 7-bit addresses; a 10-bit one would overlap the=0A=
+	 * bus field of the clock id.=0A=
+	 */=0A=
+	if (sitdev->client->flags & I2C_CLIENT_TEN)=0A=
+		return dev_err_probe(sitdev->dev, -EINVAL,=0A=
+				     "10-bit I2C address 0x%03x is not supported\n",=0A=
+				     sitdev->client->addr);=0A=
+=0A=
+	/*=0A=
+	 * The OUI with its EUI-64 filler takes the top 40 bits; the bus gets 16=
=0A=
+	 * bits.=0A=
+	 */=0A=
+	if (adap > U16_MAX)=0A=
+		return dev_err_probe(sitdev->dev, -EINVAL,=0A=
+				     "I2C adapter number %d does not fit the clock id\n",=0A=
+				     adap);=0A=
+=0A=
+	sitdev->clock_id =3D SIT9531X_OUI << 24 | (u64)adap << 8 |=0A=
+			   sitdev->client->addr;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* Clock ids of the bound parts; parts on one id would share DPLL devices =
*/=0A=
+static LIST_HEAD(sit9531x_clock_ids);=0A=
+static DEFINE_MUTEX(sit9531x_clock_ids_lock);=0A=
+=0A=
+static bool sit9531x_clock_id_used(u64 id)=0A=
+{=0A=
+	const struct sit9531x_dev *other;=0A=
+=0A=
+	lockdep_assert_held(&sit9531x_clock_ids_lock);=0A=
+=0A=
+	list_for_each_entry(other, &sit9531x_clock_ids, clock_id_node)=0A=
+		if (other->clock_id =3D=3D id)=0A=
+			return true;=0A=
+=0A=
+	return false;=0A=
+}=0A=
+=0A=
+static void sit9531x_clock_id_put(void *data)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D data;=0A=
+=0A=
+	mutex_lock(&sit9531x_clock_ids_lock);=0A=
+	list_del(&sitdev->clock_id_node);=0A=
+	mutex_unlock(&sit9531x_clock_ids_lock);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Take the clock id for this part until unbind; an id another bound part=
=0A=
+ * holds gives the id from the I2C bus and address instead, so the part bo=
und=0A=
+ * later takes the bus id.=0A=
+ */=0A=
+static int sit9531x_clock_id_take(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc =3D 0;=0A=
+=0A=
+	mutex_lock(&sit9531x_clock_ids_lock);=0A=
+	if (sit9531x_clock_id_used(sitdev->clock_id)) {=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "clock id 0x%016llx is in use by another part, clock id from the I2C b=
us and address\n",=0A=
+			 sitdev->clock_id);=0A=
+		rc =3D sit9531x_bus_clock_id(sitdev);=0A=
+		if (!rc && sit9531x_clock_id_used(sitdev->clock_id))=0A=
+			rc =3D dev_err_probe(sitdev->dev, -EBUSY,=0A=
+					   "clock id 0x%016llx is in use by another part\n",=0A=
+					   sitdev->clock_id);=0A=
+	}=0A=
+	if (!rc)=0A=
+		list_add(&sitdev->clock_id_node, &sit9531x_clock_ids);=0A=
+	mutex_unlock(&sit9531x_clock_ids_lock);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	return devm_add_action_or_reset(sitdev->dev, sit9531x_clock_id_put,=0A=
+					sitdev);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Build the clock id from the die ID: its last 8 bytes, with the first by=
te=0A=
+ * XORed into the most significant one.=0A=
+ */=0A=
+static int sit9531x_derive_clock_id(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 die[SIT9531X_DIE_ID_LEN];=0A=
+	u64 id =3D 0;=0A=
+	int rc;=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_DIE_ID_LEN; i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_DIE_ID + i, &die[i]);=0A=
+		if (rc)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to read the die ID\n");=0A=
+		if (i)=0A=
+			id =3D id << 8 | die[i];=0A=
+	}=0A=
+	id ^=3D (u64)die[0] << 56;=0A=
+=0A=
+	/* Blank id bytes, or an id of zero or all ones */=0A=
+	if (!id || id =3D=3D U64_MAX || !memchr_inv(&die[1], 0, sizeof(die) - 1) =
||=0A=
+	    !memchr_inv(&die[1], 0xff, sizeof(die) - 1)) {=0A=
+		dev_info(sitdev->dev,=0A=
+			 "die ID %*phN not usable, clock id from the I2C bus and address\n",=0A=
+			 (int)sizeof(die), die);=0A=
+		rc =3D sit9531x_bus_clock_id(sitdev);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	} else {=0A=
+		dev_dbg(sitdev->dev, "die ID %*phN, clock id 0x%016llx\n",=0A=
+			(int)sizeof(die), die, id);=0A=
+		sitdev->clock_id =3D id;=0A=
+	}=0A=
+=0A=
+	return sit9531x_clock_id_take(sitdev);=0A=
+}=0A=
+=0A=
 static const char * const sit9531x_core_supplies[] =3D { "vdd", "vddin" };=
=0A=
 =0A=
 static const char * const sit95316_out_supplies[] =3D {=0A=
@@ -307,8 +1794,8 @@ static int sit9531x_dev_probe(struct sit9531x_dev *sit=
dev)=0A=
 		return rc;=0A=
 =0A=
 	/*=0A=
-	 * After the first access that worked; runs before the XO and the=0A=
-	 * supplies go off.=0A=
+	 * After the first access that worked; runs after the poll has stopped=0A=
+	 * and before the XO and the supplies go off.=0A=
 	 */=0A=
 	rc =3D devm_add_action_or_reset(sitdev->dev, sit9531x_page_reset, sitdev)=
;=0A=
 	if (rc)=0A=
@@ -327,6 +1814,10 @@ static int sit9531x_dev_probe(struct sit9531x_dev *si=
tdev)=0A=
 				     "Variant ID 0x%02x does not match the part named %s\n",=0A=
 				     variant_id, sitdev->client->name);=0A=
 =0A=
+	rc =3D sit9531x_derive_clock_id(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
 	rc =3D devm_mutex_init(sitdev->dev, &sitdev->multiop_lock);=0A=
 	if (rc)=0A=
 		return dev_err_probe(sitdev->dev, rc,=0A=
@@ -336,6 +1827,32 @@ static int sit9531x_dev_probe(struct sit9531x_dev *si=
tdev)=0A=
 		sitdev->info->name, sitdev->info->num_inputs,=0A=
 		sitdev->info->num_outputs);=0A=
 =0A=
+	/* Before the IRQ: the handler queues work on sitdev->kworker. */=0A=
+	rc =3D sit9531x_devm_dpll_init(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/*=0A=
+	 * Without an "interrupts" property client->irq is 0 and only the poll=0A=
+	 * runs.=0A=
+	 */=0A=
+	sitdev->irq =3D sitdev->client->irq;=0A=
+	if (sitdev->irq > 0) {=0A=
+		rc =3D devm_request_threaded_irq(sitdev->dev, sitdev->irq,=0A=
+					       NULL, sit9531x_irq_thread_fn,=0A=
+					       IRQF_ONESHOT,=0A=
+					       dev_name(sitdev->dev), sitdev);=0A=
+		if (rc)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to request IRQ %d\n",=0A=
+					     sitdev->irq);=0A=
+		/* Runs before the IRQ is freed, while the poll can still run */=0A=
+		rc =3D devm_add_action_or_reset(sitdev->dev,=0A=
+					      sit9531x_irq_keep_off, sitdev);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
 	return 0;=0A=
 }=0A=
 =0A=
@@ -381,10 +1898,130 @@ static const struct i2c_device_id sit9531x_i2c_id[]=
 =3D {=0A=
 };=0A=
 MODULE_DEVICE_TABLE(i2c, sit9531x_i2c_id);=0A=
 =0A=
+/*=0A=
+ * Stop the poll and the IRQ across suspend so no paged I2C sequence reach=
es a=0A=
+ * suspended adapter; the poll worker is not freezable.=0A=
+ */=0A=
+static int sit9531x_suspend(struct device *dev)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D dev_get_drvdata(dev);=0A=
+=0A=
+	if (sitdev->irq > 0)=0A=
+		disable_irq(sitdev->irq);=0A=
+	kthread_cancel_delayed_work_sync(&sitdev->work);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* A changed OCXO_SEL leaves source 5 under the pin it was registered as *=
/=0A=
+static void sit9531x_ocxo_feed_check(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 feed[SIT9531X_NUM_PLLS], i;=0A=
+	int rc;=0A=
+=0A=
+	memcpy(feed, sitdev->ocxo_feed, sizeof(feed));=0A=
+	rc =3D sit9531x_ocxo_feed_fetch(sitdev);=0A=
+	for (i =3D 0; !rc && i < SIT9531X_NUM_PLLS; i++)=0A=
+		if (sitdev->ocxo_feed[i] !=3D feed[i])=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: OCXO_SEL changed over suspend; source 5 keeps its pin\n",=0A=
+				 'A' + i);=0A=
+	if (rc)=0A=
+		dev_warn(sitdev->dev, "OCXO_SEL not read on resume: %d\n", rc);=0A=
+	memcpy(sitdev->ocxo_feed, feed, sizeof(feed));=0A=
+}=0A=
+=0A=
+static int sit9531x_resume(struct device *dev)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D dev_get_drvdata(dev);=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	u8 modes_moved =3D 0;=0A=
+	int rc;=0A=
+	u8 i;=0A=
+=0A=
+	/*=0A=
+	 * The part may have lost power and reloaded its profile: wait for it as=
=0A=
+	 * probe does. It then starts on page 0, not the cached page.=0A=
+	 */=0A=
+	fsleep(SIT9531X_START_US);=0A=
+	sit9531x_page_cache_drop(sitdev);=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	/* A reloaded profile is reported before the poll clears its latches */=
=0A=
+	sit9531x_eeprom_state_report(sitdev);=0A=
+	sit9531x_ocxo_feed_check(sitdev);=0A=
+=0A=
+	/* Read again the configuration probe read */=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs / 2; i++) {=0A=
+		enum sit9531x_signal_mode mode =3D sitdev->ref[i * 2].sig_mode;=0A=
+=0A=
+		rc =3D sit9531x_input_mode_fetch(sitdev, i);=0A=
+		if (rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "CLKIN%u: mode not read on resume: %d\n",=0A=
+				 i, rc);=0A=
+		else if (sitdev->ref[i * 2].sig_mode !=3D mode)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "CLKIN%u: signal mode changed over suspend\n",=0A=
+				 i);=0A=
+	}=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		struct sit9531x_chan *chan =3D &sitdev->chan[i];=0A=
+		bool manual =3D chan->manual_input;=0A=
+=0A=
+		rc =3D sit9531x_chan_select_fetch(sitdev, i);=0A=
+		if (!rc && chan->manual_input !=3D manual) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: select mode changed over suspend\n",=0A=
+				 'A' + i);=0A=
+			modes_moved |=3D BIT(i);=0A=
+		}=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_chan_state_fetch(sitdev, i);=0A=
+		if (rc) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: state not read on resume: %d\n",=0A=
+				 'A' + i, rc);=0A=
+			chan->stale =3D true;=0A=
+		}=0A=
+	}=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
+		struct sit9531x_out *out =3D &sitdev->out[i];=0A=
+		bool routed =3D out->routed;=0A=
+		u8 pll_idx =3D out->pll_idx;=0A=
+=0A=
+		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
+		if (rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "out%u: state not read on resume: %d\n",=0A=
+				 i, rc);=0A=
+		if (out->routed !=3D routed || out->pll_idx !=3D pll_idx)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "out%u: routing changed over suspend\n",=0A=
+				 i);=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	/* The poll notifies a device whose mode changed */=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list)=0A=
+		if (modes_moved & BIT(sitdpll->id))=0A=
+			sitdpll->ntf_pending =3D true;=0A=
+=0A=
+	if (sitdev->irq > 0)=0A=
+		enable_irq(sitdev->irq);=0A=
+	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static DEFINE_SIMPLE_DEV_PM_OPS(sit9531x_pm_ops,=0A=
+				sit9531x_suspend, sit9531x_resume);=0A=
+=0A=
 static struct i2c_driver sit9531x_i2c_driver =3D {=0A=
 	.driver			=3D {=0A=
 		.name		=3D "sit9531x",=0A=
 		.of_match_table	=3D sit9531x_of_match,=0A=
+		.pm		=3D pm_sleep_ptr(&sit9531x_pm_ops),=0A=
 	},=0A=
 	.probe		=3D sit9531x_i2c_probe,=0A=
 	.id_table	=3D sit9531x_i2c_id,=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index 0b2dd3074122..6fc524657044 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -15,6 +15,8 @@=0A=
 =0A=
 #include <linux/gpio/consumer.h>=0A=
 #include <linux/i2c.h>=0A=
+#include <linux/kthread.h>=0A=
+#include <linux/list.h>=0A=
 #include <linux/mutex.h>=0A=
 #include <linux/regmap.h>=0A=
 #include <linux/types.h>=0A=
@@ -23,6 +25,7 @@=0A=
 =0A=
 #define SIT9531X_NUM_PLLS		4=0A=
 #define SIT9531X_MAX_INPUTS		8=0A=
+#define SIT9531X_NUM_INPUT_PAIRS	(SIT9531X_MAX_INPUTS / 2)=0A=
 #define SIT9531X_MAX_OUTPUTS		12=0A=
 /*=0A=
  * Output rates of the datasheet, Table 6: continuous up to 800 MHz, above=
 it=0A=
@@ -37,9 +40,22 @@=0A=
  */=0A=
 #define SIT9531X_INTSYNC_PIN_ID		(SIT9531X_MAX_INPUTS + 1)=0A=
 #define SIT9531X_INTSYNC_OUT_PIN_ID	SIT9531X_MAX_OUTPUTS=0A=
+#define SIT9531X_STATUS_POLL_MS		500=0A=
 /* TSTART: no I2C access is valid until 10 ms after the supplies are up */=
=0A=
 #define SIT9531X_START_US		10000=0A=
 =0A=
+/* ocxo_feed: source 5 is the XO, or no source the register map defines */=
=0A=
+#define SIT9531X_OCXO_XO		0xFF=0A=
+#define SIT9531X_OCXO_NONE		0xFE=0A=
+=0A=
+/* selected_ref value when the active source is not a registered input */=
=0A=
+#define SIT9531X_REF_INVALID		0xFF=0A=
+=0A=
+/* SiTime IEEE OUI for EUI-64 generation */=0A=
+#define SIT9531X_OUI			0x0090C2FFFEULL=0A=
+=0A=
+struct sit9531x_dpll;=0A=
+=0A=
 /*=0A=
  * struct sit9531x_chip_info - chip variant identification=0A=
  * @id: variant ID byte read from the device=0A=
@@ -69,26 +85,100 @@ enum sit9531x_signal_mode {=0A=
 /*=0A=
  * struct sit9531x_ref - input reference state=0A=
  * @freq: configured frequency in Hz=0A=
- * @sig_mode: signal mode of the input pair=0A=
+ * @enabled: input receiver not forced off: Page 0x02 FORCE set with STATE=
=0A=
+ *   clear turns it off; with FORCE clear the loaded configuration sets it=
=0A=
+ * @pll_mask: PLLs this input feeds (bit 0 =3D PLLA)=0A=
+ * @sig_mode: signal mode of the input pair, read from CLKINx_INPUT_MODE a=
t=0A=
+ *   probe and on resume=0A=
  */=0A=
 struct sit9531x_ref {=0A=
 	u64		freq;=0A=
+	bool		enabled;=0A=
+	u8		pll_mask;=0A=
 	enum sit9531x_signal_mode	sig_mode;=0A=
 };=0A=
 =0A=
+/*=0A=
+ * struct sit9531x_out - output state=0A=
+ * @freq: output frequency in Hz=0A=
+ * @enabled: output is driving, not forced into Hi-Z=0A=
+ * @cmos: CMOS pad enables of ODRn_MISC0 (SIT9531X_OUT_CMOS_ENP/ENN); non-=
zero=0A=
+ *   means single-ended: the CMOS pad Hi-Z pairs apply, not the differenti=
al=0A=
+ *   one, and a pad not enabled is not driven=0A=
+ * @part_muted: single-ended with one pad forced and the other not; report=
ed=0A=
+ *   as driven=0A=
+ * @routed: mapped to @pll_idx by the loaded configuration; an output=0A=
+ *   unrouted at probe has no pin=0A=
+ * @pll_idx: PLL driving this output (0-3)=0A=
+ */=0A=
+struct sit9531x_out {=0A=
+	u64		freq;=0A=
+	bool		enabled;=0A=
+	u8		cmos;=0A=
+	bool		part_muted;=0A=
+	bool		routed;=0A=
+	u8		pll_idx;=0A=
+};=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_chan - per-PLL channel state=0A=
+ * @active: PLL reached its active state; an unused PLL never does and its=
=0A=
+ *   loss-of-lock bit stays clear=0A=
+ * @locked: PLL is active and its outer loop reports lock=0A=
+ * @stale: last state read failed; the fields hold the previous sample and=
=0A=
+ *   are not reported=0A=
+ * @mode: 0 =3D sync (outer loop enabled), 1 =3D free-run=0A=
+ * @selected_ref: logical index of the selected reference (INTSYNC:=0A=
+ *   SIT9531X_INTSYNC_PIN_ID), or SIT9531X_REF_INVALID for a reserved code=
=0A=
+ * @inner_lol: inner loop loss of lock=0A=
+ * @ho_freeze: holdover freeze active=0A=
+ * @ho_valid: holdover memory holds a valid estimate=0A=
+ * @manual_input: PLL uses its manual input select (pins or=0A=
+ *   GPIO_INPUT_FUNC_CTRL5..8), which table writes do not change; reported=
=0A=
+ *   as MANUAL=0A=
+ * @prio_mask: bit per canonical source in the priority table read back=0A=
+ *   from hardware=0A=
+ */=0A=
+struct sit9531x_chan {=0A=
+	bool		active;=0A=
+	bool		locked;=0A=
+	bool		stale;=0A=
+	u8		mode;=0A=
+	u8		selected_ref;=0A=
+	bool		inner_lol;=0A=
+	bool		ho_freeze;=0A=
+	bool		ho_valid;=0A=
+	bool		manual_input;=0A=
+	u16		prio_mask;=0A=
+};=0A=
+=0A=
 /*=0A=
  * struct sit9531x_dev - SiT9531x device instance=0A=
+ * @info: chip variant info=0A=
  * @dev: parent device=0A=
  * @client: I2C client backing @regmap=0A=
  * @regmap: the 256-byte register window=0A=
- * @info: chip variant info=0A=
+ * @dplls: registered DPLL devices=0A=
  * @multiop_lock: serializes multi-register operations=0A=
  * @page_lock: held across a page select and its transfer; nests inside=0A=
  *   @multiop_lock=0A=
  * @page: current page, -1 when unknown=0A=
  * @ref: input reference states=0A=
+ * @out: output states=0A=
+ * @chan: per-PLL channel states=0A=
  * @xtal_freq: crystal frequency in Hz=0A=
+ * @ocxo_feed: per PLL, read at probe: SIT9531X_OCXO_XO, the PLL whose out=
put=0A=
+ *   OCXO_SEL makes source 5 of its table, or SIT9531X_OCXO_NONE for a=0A=
+ *   reserved code, which registers no source 5 pin=0A=
+ * @kworker: poll worker=0A=
+ * @work: poll work=0A=
+ * @clock_id: clock identifier, from the die ID or the I2C bus and address=
=0A=
+ * @clock_id_node: entry in the list of the clock ids of the bound parts=
=0A=
  * @reset_gpio: optional reset line, NULL if absent=0A=
+ * @irq: optional INTRB IRQ, 0 if not wired=0A=
+ * @irq_ack_fails: consecutive failed INTRB acknowledgements=0A=
+ * @irq_off: the IRQ thread disabled @irq after failed acknowledgements; t=
he=0A=
+ *   poll enables it again once the latches clear=0A=
  */=0A=
 struct sit9531x_dev {=0A=
 	struct device			*dev;=0A=
@@ -101,12 +191,38 @@ struct sit9531x_dev {=0A=
 	struct mutex			page_lock;=0A=
 	int				page;=0A=
 =0A=
+	u8			irq_ack_fails;=0A=
+	bool			irq_off;=0A=
 	struct sit9531x_ref	ref[SIT9531X_MAX_INPUTS + 1]; /* +1 for xtal */=0A=
+	struct sit9531x_out	out[SIT9531X_MAX_OUTPUTS];=0A=
+	struct sit9531x_chan	chan[SIT9531X_NUM_PLLS];=0A=
 	u32			xtal_freq;=0A=
+	u8			ocxo_feed[SIT9531X_NUM_PLLS];=0A=
+=0A=
+	struct list_head	dplls;=0A=
+=0A=
+	struct kthread_worker		*kworker;=0A=
+	struct kthread_delayed_work	work;=0A=
+=0A=
+	u64			clock_id;=0A=
+	struct list_head	clock_id_node;=0A=
 =0A=
 	struct gpio_desc	*reset_gpio;=0A=
+	int			irq;=0A=
 };=0A=
 =0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		     u8 *val);=0A=
+int sit9531x_write_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		      u8 val);=0A=
+int sit9531x_read_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			 u8 offset, u8 *val);=0A=
+=0A=
+static inline u8 sit9531x_pll_page(u8 pll_idx)=0A=
+{=0A=
+	return SIT9531X_PAGE_PLLA + pll_idx;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Input index 2n is the P lane and 2n + 1 the N lane of pair n; index=0A=
  * SIT9531X_MAX_INPUTS is the XO.=0A=
@@ -122,6 +238,35 @@ static inline bool sit9531x_input_is_n(u8 index)=0A=
 	return index & 1;=0A=
 }=0A=
 =0A=
-int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg, u8 *va=
l);=0A=
+static inline u8 sit9531x_hw_src_input(u8 src)=0A=
+{=0A=
+	if (src < SIT9531X_NUM_INPUT_PAIRS)=0A=
+		return src * 2;=0A=
+	if (src =3D=3D SIT9531X_PRIO_SRC_OCXO)=0A=
+		return SIT9531X_MAX_INPUTS;=0A=
+	if (src =3D=3D SIT9531X_PRIO_SRC_INTSYNC)=0A=
+		return SIT9531X_INTSYNC_PIN_ID;=0A=
+	if (src >=3D SIT9531X_PRIO_SRC_N_BASE &&=0A=
+	    src < SIT9531X_PRIO_SRC_N_BASE + SIT9531X_NUM_INPUT_PAIRS)=0A=
+		return (src - SIT9531X_PRIO_SRC_N_BASE) * 2 + 1;=0A=
+	return SIT9531X_REF_INVALID;=0A=
+}=0A=
+=0A=
+static inline bool sit9531x_prio_src_usable(u8 src)=0A=
+{=0A=
+	return sit9531x_hw_src_input(src) !=3D SIT9531X_REF_INVALID;=0A=
+}=0A=
+=0A=
+static inline const struct sit9531x_out *=0A=
+sit9531x_out_state_get(const struct sit9531x_dev *sitdev, u8 index)=0A=
+{=0A=
+	return &sitdev->out[index];=0A=
+}=0A=
+=0A=
+static inline const struct sit9531x_chan *=0A=
+sit9531x_chan_state_get(const struct sit9531x_dev *sitdev, u8 pll_idx)=0A=
+{=0A=
+	return &sitdev->chan[pll_idx];=0A=
+}=0A=
 =0A=
 #endif /* _SIT9531X_CORE_H */=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
new file mode 100644=0A=
index 000000000000..0e1d226776fa=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -0,0 +1,291 @@=0A=
+// SPDX-License-Identifier: GPL-2.0=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL subsystem callbacks and registration=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * DPLL device ops, pin ops (separate input/output) and periodic change=0A=
+ * detection.=0A=
+ */=0A=
+=0A=
+#include <linux/dpll.h>=0A=
+#include <linux/err.h>=0A=
+#include <linux/kthread.h>=0A=
+#include <linux/list.h>=0A=
+#include <linux/netlink.h>=0A=
+#include <linux/slab.h>=0A=
+=0A=
+#include "core.h"=0A=
+#include "dpll.h"=0A=
+#include "prop.h"=0A=
+#include "regs.h"=0A=
+=0A=
+static bool sit9531x_dpll_is_input_pin(const struct sit9531x_dpll_pin *pin=
)=0A=
+{=0A=
+	return pin->dir =3D=3D DPLL_PIN_DIRECTION_INPUT;=0A=
+}=0A=
+=0A=
+static bool=0A=
+sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	return sit9531x_dpll_is_input_pin(pin) &&=0A=
+	       pin->id =3D=3D SIT9531X_MAX_INPUTS;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Report the lock status from the last poll: outer LOL (page 0 reg 0x06),=
 PLL=0A=
+ * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (reg 0x=
0A)=0A=
+ * and holdover-valid (PLL page reg 0x06).=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_lock_status_get(const struct dpll_device *dpll, void *dpll_p=
riv,=0A=
+			      enum dpll_lock_status *status,=0A=
+			      enum dpll_lock_status_error *status_error,=0A=
+			      struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	const struct sit9531x_chan *chan;=0A=
+=0A=
+	if (status_error)=0A=
+		*status_error =3D DPLL_LOCK_STATUS_ERROR_NONE;=0A=
+=0A=
+	chan =3D sit9531x_chan_state_get(sitdev, sitdpll->id);=0A=
+=0A=
+	/*=0A=
+	 * The fields are one sample, which the poll writes under multiop_lock;=
=0A=
+	 * a call waits for at most the I2C reads of one tick. A sample a failed=
=0A=
+	 * read left part old and part new gives no status.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (chan->stale) {=0A=
+		*status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
+		if (status_error)=0A=
+			*status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED;=0A=
+	} else if (!chan->active) {=0A=
+		/*=0A=
+		 * An unused PLL never goes active and its loss-of-lock bit is=0A=
+		 * not driven.=0A=
+		 */=0A=
+		*status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
+	} else if (chan->mode) {=0A=
+		/*=0A=
+		 * In free-run the outer loop is disabled and its loss-of-lock=0A=
+		 * bit is meaningless.=0A=
+		 */=0A=
+		*status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
+	} else if (chan->inner_lol) {=0A=
+		/*=0A=
+		 * The core reports the error detail only with an unlocked or=0A=
+		 * holdover status.=0A=
+		 */=0A=
+		*status =3D chan->ho_freeze ? DPLL_LOCK_STATUS_HOLDOVER :=0A=
+					    DPLL_LOCK_STATUS_UNLOCKED;=0A=
+	} else if (chan->ho_freeze) {=0A=
+		/*=0A=
+		 * Test freeze before lock: a frozen PLL tracks no reference=0A=
+		 * whatever its outer loss-of-lock bit reads.=0A=
+		 */=0A=
+		*status =3D DPLL_LOCK_STATUS_HOLDOVER;=0A=
+	} else if (chan->locked) {=0A=
+		if (chan->ho_valid)=0A=
+			*status =3D DPLL_LOCK_STATUS_LOCKED_HO_ACQ;=0A=
+		else=0A=
+			*status =3D DPLL_LOCK_STATUS_LOCKED;=0A=
+	} else {=0A=
+		*status =3D DPLL_LOCK_STATUS_UNLOCKED;=0A=
+	}=0A=
+=0A=
+	/* An unused PLL does not drive its inner loss-of-lock bit either. */=0A=
+	if (status_error && chan->active && chan->inner_lol)=0A=
+		*status_error =3D DPLL_LOCK_STATUS_ERROR_UNDEFINED;=0A=
+=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Record the lock status the create notification carried as the poll base=
line.=0A=
+ * Call once the device is registered.=0A=
+ */=0A=
+void sit9531x_dpll_lock_status_baseline(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	sit9531x_dpll_lock_status_get(sitdpll->dpll_dev, sitdpll,=0A=
+				      &sitdpll->lock_status,=0A=
+				      &sitdpll->lock_status_error, NULL);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Report AUTOMATIC for a PLL on its priority table, also on manual active=
=0A=
+ * select, which uses the same nibble, and MANUAL on manual input select=
=0A=
+ * (MISCINNER_PLL bit 5), where the select pins or GPIO_INPUT_FUNC_CTRL5..=
8=0A=
+ * choose the input. Free-run (PLL page reg 0x31[5]) shows in the lock sta=
tus.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_mode_get(const struct dpll_device *dpll, void *dpll_priv,=0A=
+		       enum dpll_mode *mode, struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	bool manual;=0A=
+=0A=
+	/* Resume writes it under the lock */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	manual =3D sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	*mode =3D manual ? DPLL_MODE_MANUAL : DPLL_MODE_AUTOMATIC;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_supported_modes_get(const struct dpll_device *dpll,=0A=
+				  void *dpll_priv, unsigned long *modes,=0A=
+				  struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	bool manual;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	manual =3D sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	__set_bit(manual ? DPLL_MODE_MANUAL : DPLL_MODE_AUTOMATIC, modes);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+const struct dpll_device_ops sit9531x_dpll_device_ops =3D {=0A=
+	.lock_status_get	=3D sit9531x_dpll_lock_status_get,=0A=
+	.mode_get		=3D sit9531x_dpll_mode_get,=0A=
+	.supported_modes_get	=3D sit9531x_dpll_supported_modes_get,=0A=
+};=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_input_pin_direction_get(const struct dpll_pin *pin,=0A=
+				      void *pin_priv,=0A=
+				      const struct dpll_device *dpll,=0A=
+				      void *dpll_priv,=0A=
+				      enum dpll_pin_direction *direction,=0A=
+				      struct netlink_ext_ack *extack)=0A=
+{=0A=
+	*direction =3D DPLL_PIN_DIRECTION_INPUT;=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+};=0A=
+=0A=
+/*=0A=
+ * The XO feeds every PLL. With no reference selection until the next patc=
h,=0A=
+ * it is the PLL's one pin and reads CONNECTED.=0A=
+ */=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
+				       void *pin_priv,=0A=
+				       const struct dpll_device *dpll,=0A=
+				       void *dpll_priv,=0A=
+				       enum dpll_pin_state *state,=0A=
+				       struct netlink_ext_ack *extack)=0A=
+{=0A=
+	*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_xo_pin_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
+};=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_output_pin_direction_get(const struct dpll_pin *pin,=0A=
+				       void *pin_priv,=0A=
+				       const struct dpll_device *dpll,=0A=
+				       void *dpll_priv,=0A=
+				       enum dpll_pin_direction *direction,=0A=
+				       struct netlink_ext_ack *extack)=0A=
+{=0A=
+	*direction =3D DPLL_PIN_DIRECTION_OUTPUT;=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_output_pin_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_output_pin_direction_get,=0A=
+};=0A=
+=0A=
+const struct dpll_pin_ops *=0A=
+sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	if (!sit9531x_dpll_is_input_pin(pin))=0A=
+		return &sit9531x_dpll_output_pin_ops;=0A=
+	if (sit9531x_dpll_is_xo_pin(pin))=0A=
+		return &sit9531x_dpll_xo_pin_ops;=0A=
+	return &sit9531x_dpll_input_pin_ops;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Send notifications for changed lock status and pin state; called from=
=0A=
+ * sit9531x_dev_periodic_work().=0A=
+ */=0A=
+void sit9531x_dpll_changes_check(struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	enum dpll_lock_status_error status_error =3D DPLL_LOCK_STATUS_ERROR_NONE;=
=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	enum dpll_lock_status lock_status;=0A=
+	struct sit9531x_dpll_pin *pin;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_dpll_lock_status_get(sitdpll->dpll_dev, sitdpll,=0A=
+					   &lock_status, &status_error, NULL);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev, "Failed to get DPLL%u lock status: %d\n",=0A=
+			sitdpll->id, rc);=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * The core publishes the error detail with the status, so a change in=0A=
+	 * either is notified.=0A=
+	 */=0A=
+	if (sitdpll->lock_status !=3D lock_status ||=0A=
+	    sitdpll->lock_status_error !=3D status_error) {=0A=
+		sitdpll->lock_status =3D lock_status;=0A=
+		sitdpll->lock_status_error =3D status_error;=0A=
+		sitdpll->ntf_pending =3D true;=0A=
+	}=0A=
+=0A=
+	if (sitdpll->ntf_pending && !dpll_device_change_ntf(sitdpll->dpll_dev))=
=0A=
+		sitdpll->ntf_pending =3D false;=0A=
+=0A=
+	list_for_each_entry(pin, &sitdpll->pins, list) {=0A=
+		const struct dpll_pin_ops *ops;=0A=
+		enum dpll_pin_state state;=0A=
+		bool changed;=0A=
+=0A=
+		/* Only references change state without a request */=0A=
+		if (!sit9531x_dpll_is_input_pin(pin) ||=0A=
+		    sit9531x_dpll_is_xo_pin(pin))=0A=
+			continue;=0A=
+=0A=
+		ops =3D sit9531x_dpll_pin_ops_get(pin);=0A=
+		rc =3D ops->state_on_dpll_get(pin->dpll_pin, pin,=0A=
+					    sitdpll->dpll_dev, sitdpll,=0A=
+					    &state, NULL);=0A=
+		if (rc)=0A=
+			continue;=0A=
+=0A=
+		changed =3D pin->seen && state !=3D pin->pin_state;=0A=
+		pin->pin_state =3D state;=0A=
+		pin->seen =3D true;=0A=
+		if (changed) {=0A=
+			dev_dbg(sitdev->dev, "%s state changed\n", pin->label);=0A=
+			dpll_pin_change_ntf(pin->dpll_pin);=0A=
+		}=0A=
+	}=0A=
+}=0A=
diff --git a/drivers/dpll/sit9531x/dpll.h b/drivers/dpll/sit9531x/dpll.h=0A=
new file mode 100644=0A=
index 000000000000..773e70235bdb=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/dpll.h=0A=
@@ -0,0 +1,59 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL subsystem interface=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * DPLL device and pin structures, and function declarations for=0A=
+ * the DPLL registration and callback layer.=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_DPLL_H=0A=
+#define _SIT9531X_DPLL_H=0A=
+=0A=
+#include <linux/dpll.h>=0A=
+#include <linux/list.h>=0A=
+#include <linux/types.h>=0A=
+=0A=
+struct sit9531x_dev;=0A=
+=0A=
+struct sit9531x_dpll_pin {=0A=
+	struct list_head		list;=0A=
+	struct sit9531x_dpll		*dpll;=0A=
+	struct dpll_pin			*dpll_pin;=0A=
+	dpll_tracker			tracker;=0A=
+	struct fwnode_handle		*fwnode;=0A=
+	char				label[8];	/* "IN0", "OUT3" */=0A=
+	enum dpll_pin_direction		dir;=0A=
+	u8				id;		/* hardware index */=0A=
+	enum dpll_pin_state		pin_state;=0A=
+	bool				seen;	/* baseline taken by the poll */=0A=
+};=0A=
+=0A=
+struct sit9531x_dpll {=0A=
+	struct list_head		list;=0A=
+	struct sit9531x_dev		*dev;=0A=
+	struct dpll_device		*dpll_dev;=0A=
+	dpll_tracker			tracker;=0A=
+	struct list_head		pins;=0A=
+	u8				id;	/* 0 =3D PLLA .. 3 =3D PLLD */=0A=
+	enum dpll_lock_status		lock_status;=0A=
+	enum dpll_lock_status_error	lock_status_error;=0A=
+	bool				ntf_pending;=0A=
+};=0A=
+=0A=
+extern const struct dpll_device_ops sit9531x_dpll_device_ops;=0A=
+const struct dpll_pin_ops *=0A=
+sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_pin *pin);=0A=
+=0A=
+struct sit9531x_dpll *sit9531x_dpll_alloc(struct sit9531x_dev *sitdev, u8 =
ch);=0A=
+void sit9531x_dpll_free(struct sit9531x_dpll *sitdpll);=0A=
+int  sit9531x_dpll_register(struct sit9531x_dpll *sitdpll);=0A=
+void sit9531x_dpll_unregister(struct sit9531x_dpll *sitdpll);=0A=
+=0A=
+void sit9531x_dpll_lock_status_baseline(struct sit9531x_dpll *sitdpll);=0A=
+void sit9531x_dpll_changes_check(struct sit9531x_dpll *sitdpll);=0A=
+=0A=
+#endif /* _SIT9531X_DPLL_H */=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
index ff2ba0aeda82..8a86dbdb86ee 100644=0A=
--- a/drivers/dpll/sit9531x/regs.h=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -20,9 +20,196 @@=0A=
 #define SIT9531X_REG_PAGE(_reg)		((_reg) >> 8)=0A=
 #define SIT9531X_REG_OFFSET(_reg)		((_reg) & 0xFF)=0A=
 =0A=
+#define SIT9531X_PAGE_OUTSYS0		0x03=0A=
+#define SIT9531X_PAGE_OUTSYS1		0x04=0A=
+#define SIT9531X_PAGE_PLLA			0x0A=0A=
+=0A=
 /* Reg 0x03 holds an unrelated revision byte, not part of the variant ID *=
/=0A=
 #define SIT9531X_REG_VARIANT_ID		SIT9531X_REG(0x00, 0x02)=0A=
 =0A=
+/* Die ID: 9 bytes, most significant first, read one byte at a time */=0A=
+#define SIT9531X_REG_DIE_ID		SIT9531X_REG(0x00, 0x41)=0A=
+#define SIT9531X_DIE_ID_LEN		9=0A=
+=0A=
+/* PLL inner loop loss-of-lock */=0A=
+#define SIT9531X_REG_PLL_INNER_LOL_STATUS	SIT9531X_REG(0x00, 0x92)=0A=
+#define SIT9531X_REG_PLL_INNER_LOL_NOTIF	SIT9531X_REG(0x00, 0x93)=0A=
+=0A=
+/* Clock monitor PLL / XO status */=0A=
+#define SIT9531X_REG_CMON_NOTIF		SIT9531X_REG(0x00, 0x9E)=0A=
+=0A=
+/* PLL outer-loop loss-of-lock */=0A=
+#define SIT9531X_REG_OUTER_LOL_STATUS	SIT9531X_REG(0x00, 0x06)=0A=
+#define SIT9531X_REG_OUTER_LOL_NOTIF		SIT9531X_REG(0x00, 0x07)=0A=
+=0A=
+/* PLL holdover freeze status */=0A=
+#define SIT9531X_REG_HO_FREEZE_STATUS	SIT9531X_REG(0x00, 0x0A)=0A=
+#define SIT9531X_REG_HO_FREEZE_NOTIF	SIT9531X_REG(0x00, 0x0B)=0A=
+=0A=
+/*=0A=
+ * Priority table: six registers per PLL from 0x16 + 6 * PLL, holding slot=
s=0A=
+ * 0-10 and the active-reference nibble; slot 2n in [7:4], 2n+1 in [3:0].=
=0A=
+ *=0A=
+ * Source encoding (4-bit):=0A=
+ *   0-3 =3D IN0P-IN3P, 5 =3D OCXO, 6 =3D INTSYNC, 7-10 =3D IN0N-IN3N=0A=
+ *=0A=
+ * Codes 4 and 11 take the place of a fifth input pair; they read back as =
no=0A=
+ * valid reference.=0A=
+ */=0A=
+#define SIT9531X_PAGE_PRIOSYS		0x01=0A=
+#define SIT9531X_PRIO_BASE_REG		0x16=0A=
+#define SIT9531X_PRIO_REGS_PER_PLL		6=0A=
+#define SIT9531X_PRIO_SLOTS_PER_REG		2=0A=
+/*=0A=
+ * CLK_SPARE0SEL_PLL..CLK_SPARE10SEL_PLL; the twelfth nibble is=0A=
+ * CLK_ACTIVESEL_PLL.=0A=
+ */=0A=
+#define SIT9531X_PRIO_MAX_SLOTS		11=0A=
+#define SIT9531X_PRIO_NIBBLE_MASK		0x0F=0A=
+#define SIT9531X_PRIO_HI_SHIFT		4=0A=
+#define SIT9531X_PRIO_SRC_OCXO		5=0A=
+#define SIT9531X_PRIO_SRC_INTSYNC		6=0A=
+#define SIT9531X_PRIO_SRC_N_BASE		7=0A=
+/*=0A=
+ * Low nibble of the last priority register: CLK_ACTIVESEL_PLL, the PLL's =
active=0A=
+ * reference, in the same encoding.=0A=
+ */=0A=
+#define SIT9531X_PRIO_ACTIVESEL_OFF		5=0A=
+=0A=
+/* One bit per input PAIR (bit 0 =3D CLKIN0, ..., bit 3 =3D CLKIN3) */=0A=
+#define SIT9531X_REG_IN_DE_FORCE		SIT9531X_REG(0x02, 0xE8)=0A=
+#define SIT9531X_REG_IN_DE_STATE		SIT9531X_REG(0x02, 0xE9)=0A=
+#define SIT9531X_REG_IN_SEP_FORCE		SIT9531X_REG(0x02, 0xEA)=0A=
+#define SIT9531X_REG_IN_SEP_STATE		SIT9531X_REG(0x02, 0xEB)=0A=
+#define SIT9531X_REG_IN_SEN_FORCE		SIT9531X_REG(0x02, 0xF2)=0A=
+#define SIT9531X_REG_IN_SEN_STATE		SIT9531X_REG(0x02, 0xF3)=0A=
+=0A=
+/*=0A=
+ * SE_P_EN/SE_N_EN set: that lane is single-ended; both clear: the pair is=
=0A=
+ * differential.=0A=
+ */=0A=
+#define SIT9531X_REG_IN_MODE(_pair)		\=0A=
+	SIT9531X_REG(0x02, 0x1B + 0x10 * (_pair))=0A=
+#define SIT9531X_IN_MODE_SE_P_EN		BIT(0)=0A=
+#define SIT9531X_IN_MODE_SE_N_EN		BIT(1)=0A=
+=0A=
+#define SIT9531X_REG_HIZ_DIFF_07_MASK	SIT9531X_REG(0x03, 0xF2)=0A=
+#define SIT9531X_REG_HIZ_DIFF_07_STATE	SIT9531X_REG(0x03, 0xF3)=0A=
+#define SIT9531X_REG_HIZ_DIFF_811_MASK	SIT9531X_REG(0x03, 0xF4)=0A=
+#define SIT9531X_REG_HIZ_DIFF_811_STATE	SIT9531X_REG(0x03, 0xF5)=0A=
+#define SIT9531X_REG_HIZ_SE_07_MASK		SIT9531X_REG(0x03, 0xF8)=0A=
+#define SIT9531X_REG_HIZ_SE_07_STATE		SIT9531X_REG(0x03, 0xF9)=0A=
+#define SIT9531X_REG_HIZ_SE_811_MASK		SIT9531X_REG(0x03, 0xFA)=0A=
+#define SIT9531X_REG_HIZ_SE_811_STATE	SIT9531X_REG(0x03, 0xFB)=0A=
+/*=0A=
+ * The SE pairs force the OutP pad of a CMOS output; the OutN pad uses 0xF=
6/0xF7=0A=
+ * for slots 0-7 and 0xF4/0xF5 bits 7:4 for slots 8-11.=0A=
+ */=0A=
+#define SIT9531X_REG_HIZ_SEN_07_MASK	SIT9531X_REG(0x03, 0xF6)=0A=
+#define SIT9531X_REG_HIZ_SEN_07_STATE	SIT9531X_REG(0x03, 0xF7)=0A=
+#define SIT9531X_HIZ_SEN_811_SHIFT		4=0A=
+=0A=
+/*=0A=
+ * ODRn_MISC0: bit 2 enables CMOS on the OutP pad, bit 3 on the OutN pad.=
=0A=
+ * Either set: single-ended (one pad, or both as CMOS); neither: different=
ial.=0A=
+ */=0A=
+#define SIT9531X_OUT_MISC0_BASE		0x1E=0A=
+#define SIT9531X_OUT_MISC0_STRIDE		0x10=0A=
+#define SIT9531X_OUT_CMOS_ENP		BIT(2)=0A=
+#define SIT9531X_OUT_CMOS_ENN		BIT(3)=0A=
+=0A=
+/*=0A=
+ * Output divider: 34 bits in 5 bytes, LSB at the slot base, MSB in base-4=
=0A=
+ * [1:0]. Slots 0-5 on page 3, 6-11 on page 4; clkout_map[] gives the slot=
.=0A=
+ */=0A=
+#define SIT9531X_PAGE_OUTSYS0_SLOT_MAX	5   /* slots 0-5 on Page 0x03 */=0A=
+=0A=
+/*=0A=
+ * PLL page regs 0x10-0x15 hold the loop-filter coefficients (3 normal, 3=
=0A=
+ * fast-lock); they are GUI generated and must not be changed at runtime.=
=0A=
+ */=0A=
+=0A=
+/*=0A=
+ * Output-enable mask, twelve bits: bits 0-7 in LO, bits 8-11 in HI[3:0].=
=0A=
+ * OUTn is bit n on PLLA and PLLB and bit 11 - n on PLLC and PLLD.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_OUT_MAP_HI		0x27=0A=
+#define SIT9531X_PLL_REG_OUT_MAP_LO		0x28=0A=
+#define SIT9531X_PLL_REG_STATUS		0x31=0A=
+=0A=
+#define SIT9531X_PLL_REG_ACTIVE		0x02=0A=
+#define SIT9531X_PLL_ACTIVE_BIT		BIT(0)  /* PLL reached active state */=0A=
+=0A=
+#define SIT9531X_PLL_STATUS_OUTER_DIS	BIT(5)=0A=
+=0A=
+/*=0A=
+ * PLL_CONFIG1F_PLL bit 6: manual active select, no priority arbitration. =
The=0A=
+ * register is GUI generated; the driver only reads it.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_CONFIG1F		0x1F=0A=
+#define SIT9531X_PLL_CONFIG1F_MANUAL_SEL	BIT(6)=0A=
+=0A=
+/*=0A=
+ * MISCINNER_PLL bit 5: in manual active select, use the manual input sele=
ct.=0A=
+ * The register is GUI generated; the driver only reads it.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_MISCINNER		0x18=0A=
+#define SIT9531X_PLL_MISCINNER_MAN_IN_SEL	BIT(5)=0A=
+=0A=
+/*=0A=
+ * GPIO_INPUT_FUNC_CTRL5..8, one per PLL: with bit 4 set the manual input =
is the=0A=
+ * low nibble, otherwise the input-select pins. Bit 6 enables the indirect=
=0A=
+ * choice and bit 5 picks active or spare; the driver does not decode them=
.=0A=
+ */=0A=
+#define SIT9531X_REG_MAN_IN_SEL(_pll)	SIT9531X_REG(0x00, 0xE8 + (_pll))=0A=
+#define SIT9531X_MAN_IN_SEL_FROM_REG		BIT(4)=0A=
+#define SIT9531X_MAN_IN_SEL_MASK		GENMASK(3, 0)=0A=
+=0A=
+/*=0A=
+ * HO_VALID: holdover memory has been acquired. HO_FREEZE (page 0, reg 0x0=
A)=0A=
+ * means the PLL is in holdover.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_STATUS_1		0x06=0A=
+#define SIT9531X_PLL_STATUS_1_HO_VALID	BIT(2)=0A=
+=0A=
+#define SIT9531X_CLKMON_P_NOTIF_01		SIT9531X_REG(0x06, 0x03)=0A=
+#define SIT9531X_CLKMON_P_NOTIF_23		SIT9531X_REG(0x06, 0x07)=0A=
+=0A=
+#define SIT9531X_CLKMON_N_NOTIF_01		SIT9531X_REG(0x06, 0x93)=0A=
+#define SIT9531X_CLKMON_N_NOTIF_23		SIT9531X_REG(0x06, 0x97)=0A=
+=0A=
+/*=0A=
+ * The device compares the CRC stored in the EEPROM with the one it comput=
es.=0A=
+ * NOTIFY_4 bits are sticky; a good load leaves only the read-done bit set=
.=0A=
+ */=0A=
+/* 4 bytes each, MSB first */=0A=
+#define SIT9531X_REG_REC_CRC		SIT9531X_REG(0x00, 0x8A)=0A=
+#define SIT9531X_REG_CAL_CRC		SIT9531X_REG(0x00, 0x8E)=0A=
+#define SIT9531X_REG_EEPROM_NOTIF		SIT9531X_REG(0x00, 0x97)=0A=
+#define SIT9531X_EEPROM_READ_DONE		BIT(0)=0A=
+/* NOTIFY_5: EEPROM start, stop, data and timeout defects, sticky */=0A=
+#define SIT9531X_REG_EEPROM_BUS_NOTIF		SIT9531X_REG(0x00, 0x9B)=0A=
+=0A=
+/* Profile identifier of the loaded configuration, page 1: 3 bytes, LSB fi=
rst */=0A=
+#define SIT9531X_REG_PROFILE_ID		SIT9531X_REG(0x01, 0x44)=0A=
+=0A=
+/*=0A=
+ * OCXO_SEL: source 5 of a PLL's table is the XO or another PLL's output.=
=0A=
+ * Page 0 0x28: bit 2 PLLD (1: PLLA), bits 1:0 PLLB (1: PLLA, 2: PLLD);=0A=
+ * 0x40: bit 7 PLLA (1: PLLD), bits 5:4 PLLC (1: PLLA, 2: PLLD).=0A=
+ */=0A=
+#define SIT9531X_REG_OCXO_SEL_BD		SIT9531X_REG(0x00, 0x28)=0A=
+#define SIT9531X_REG_OCXO_SEL_AC		SIT9531X_REG(0x00, 0x40)=0A=
+#define SIT9531X_OCXO_SEL_PLLD_BIT		2=0A=
+#define SIT9531X_OCXO_SEL_PLLB_MASK		GENMASK(1, 0)=0A=
+#define SIT9531X_OCXO_SEL_PLLA_BIT		7=0A=
+#define SIT9531X_OCXO_SEL_PLLC_MASK		GENMASK(5, 4)=0A=
+=0A=
+/* Consecutive failed INTRB acknowledgements before the IRQ is disabled */=
=0A=
+#define SIT9531X_IRQ_ACK_TRIES			8=0A=
+/* Acknowledge passes per interrupt while a pass still finds a latch */=0A=
+#define SIT9531X_IRQ_CLEAR_PASSES		4=0A=
+=0A=
 #define SIT9531X_VARIANT_ID_95317	0x17=0A=
 #define SIT9531X_VARIANT_ID_95316	0x31=0A=
 =0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
