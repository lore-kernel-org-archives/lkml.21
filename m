Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797862783;
	b=R/MP0Lp8hhUL8tjKdLASL3TbT1iwGHCDSa6bVpOuuE+MWdOmjNZwlhRIBhMGeEOf1Tq5
	 vfTHuHFc69AKOshnNsR2ViR7RG5ACz/WP/1vAiMwClJqlK7AF/YtQbAjYpXMCs6BdnQ7i
	 +1tTWioInYeoowq0NY/YXvxop0KclYxMNNGpjoueOL3+geBQXVlv+j9mWL7Y6yLooxqYf
	 gk71O+QMW/6ppuT8qqPXZXqyQ3d+9/rSjubn760xJJ0V9bQCssZ7z4v5uJt2A6UxXWzqi
	 LtGBCFJcYr5cNeim4RvMnF+yUo4432AzonB3TPHi8l/DlQzLotmdaSonbTfCaxfpcjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862783;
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
	bh=GeMbsTCy4BdKZ2PyZA52KPiVGfGz9ooWVYd7q7oiDl4=;
	b=wU6sHiRiu3ieIQv32CZVcawZ8qdahfgHlE58XpMjA3pnQFPsNCJgEqwRlc0rgQ6DLRk+
	 RkDeuf1pfCbN3YNh/24PklPabhhRF4DGTfjDVIq4cLVqgaiPI1PgljlUgWplhdBdwDzoy
	 kqbF1WE93OXRYYd2hwFqu+rcDfpz9Ye4ZYEwE05h+OQYRtf+Hy6HJYeGGFzMQS6FEGUBT
	 KVQp3dmlRJGOKgo/Nh+Uyht74060uxUmJLRHZoh9vw8rEpHxg+K1h0Yqi6MEa0z9ggwuI
	 wtbNWZYHJB5/t7YRpTJWJHVkopIufLyvSEdMyzWosn6oeOfjf7KB6TpQLj22ycfasJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=O4zyV6oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.11
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010011.outbound.protection.outlook.com [52.101.229.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B6606A31A;
	Mon, 21 Dec 2026 14:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=O4zyV6oM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkbaiFpXnklxdfLmuW0cnh9Nn4Pg9stP+kEzGsf+OVP7zwTVZfTwAOyWHUCOqtDR1pK10ROqrvYRAabvMbvDX5IxisHm7Ugn4uGO22Ttq0aRevpE/PEww6WaV8xfjLiIvEAYccvES4HIGQmgmH5GMXuuEbviy4I+hzuYoZE73cEbGsmD0rnUlvF4nKNKrPfhDa9B2hqrXuOSM7lGw2d9FAQh/0lfJTu+g3KbDuOY9qLeQNRA96WPj1iYL3GGNkZ0ukfPZkV1VYrVKYG6CerED9P647iNIS+g8QEdB8DPMr4x9ZmZcL/MTJcZzqRSipdSpJqhGdWNgCGNzp5ElVS2cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GeMbsTCy4BdKZ2PyZA52KPiVGfGz9ooWVYd7q7oiDl4=;
 b=UUjL/TYkrnO78l5i03lFtW29h7JrDqaVAI8v7fiZGOR1IXRgxuGXm9gsSz9pCtu0vt/5riBcvmgFdUs8Ic9q8eOAQ9co+FmC8eAtCi5AiOJATfwNCrt18k7FMgfuiWPuIhexrhUQ2BvQ3hT83wOrg+Tg7NJGSWkS3cllMj4H7p0fCdUSq53U7AoS9OPlrcLKzKvdjq1otKXvUHaDM84yICCms7jDG7opiiZXfuxYMm2h4oKl7SpqyN10jH0Lak8LhVUgMG4bJ17CAv47Eg1R3DCywyk6fYTYzTWWm9sTckjhnE9y7Y8iDSN5CbLJxlf9l6+QQJKgNWuB13sS2yU84Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GeMbsTCy4BdKZ2PyZA52KPiVGfGz9ooWVYd7q7oiDl4=;
 b=O4zyV6oMLxfPI/rqJ9PQ5rjAaYaF8U5f1dcsPkHipbncXnZgYSQu7Pf3jzr4i1NI6KSg+v3pjwHM60nqXcwUWAqsB8wSXSyJx5dZhxRFaOzfcFgQ2vlGIE1HQhIE9w0XtiuNEaIcBVZsGt/qMKQRNwSsjlt1Iuv2MM+zCUdU++w=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10383.jpnprd01.prod.outlook.com (2603:1096:400:226::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:19:40 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:19:39 +0000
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
Subject: RE: [PATCH v11 13/13] arm64: dts: renesas: r9a09g047: Add DU{0,1}
 nodes
Thread-Topic: [PATCH v11 13/13] arm64: dts: renesas: r9a09g047: Add DU{0,1}
 nodes
Thread-Index: AQHdjuOGfHKxIty+KUm4bzYakuFYbLdnjr9w
Date: Mon, 21 Dec 2026 14:19:39 +0000
Message-ID:
 <TYYPR01MB6603CAB5707463BCF5765E1A86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <d1b408a3b30558cca2ea7212e7fe291d8a3aa237.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To:
 <d1b408a3b30558cca2ea7212e7fe291d8a3aa237.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10383:EE_
x-ms-office365-filtering-correlation-id: 7fe4f0b3-6323-4f94-b692-08df5f6d733d
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10067099003|18002099003|22082099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|4143699003|11063799006|56012099006|38070700021;
x-microsoft-antispam-message-info:
 NzZE1fhYvjzlLYF1HKbEcy7cSyShh5vW7AvFqSX6ATddykJYhXu1o3EsEREYG/lKNCyWa68u3S2yFBiMyJVBx/KTja5hDps32s95tleutpLQT+KEHina2WUjkZqMHA+uSRuh6zmV+tuGG6H0/gCN0EBBqgx26qIxroxlDCEWc1JaMDJid4bs0P8/aqySxg25B5nQmH9W1XUc/0PF6guoAY+kgT0+dlpZV5iw5jsP62SzmIZOuZ/sgmOyBqldeSsGHN9M3rNPcPBZhnVgHm4CXw2cTpL2C3BqAG1McLw9GsKGaMqqcYbEzU9UTmUFPSOTeERVehT+4jZP9pVR67lvVmFxueO8hy6oLOZ/DV4DwOTCtf5qmGJUBLWjl36FopJ1xom5WHmZDmapZ1UHnQzv3sHCoi2yWD9gi1JWl1k7M9uvWqf0d86kFdUp2L6U76UJTlgls9e0Y124c+pBxM1TtmskYDOY4e9GHJjF/lqBqmcQJTDDpjfQJmuIREqiX6ZBnqcEkrt6NO1ILcFwnmf9FytTAmtVEAm1vNjs0y837jLGC93iY/Irc9svH54OlFSwCRuOvNgnMZTZy6EhohqIAifS6wDx3BRrwiUoFfbmrkVp8bBH7fb6RneWA6GQrVQgUiLylbfH5q19cRps6LfsA+lDGjuA0Z6IG2+yArVDFxvQ8hQsaOGEOOlaJIcL1VckerHqBChF/plLmeVztMoaGzjPkr/rLni4glS42Y9IN0Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10067099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?evQ+178bYHPc/YjkIPMcfLpf10V5V1RWUqb/QpJJ738ZRffmMKAhLiPdea9Z?=
 =?us-ascii?Q?gY3oXBJ0bs+cZOEbUrVgb6u+1Fm6+N9Bfi0KZHj+kHvCh7l7yop9Wd+KBFky?=
 =?us-ascii?Q?3LO0KM9g+B9aMhUnlUUyoe5zu/b+A7xLkqWyJMj9McNx2nSo1XbxSLmT7/Wx?=
 =?us-ascii?Q?I1nml/oJ8GpahHc6jVSn2ibeFZ/qPDESkusZeCH0BvyiJPjuMU94h5FTsP2M?=
 =?us-ascii?Q?PxTjqi0YADMj5mYjmOrhsHJ7vXHYy5fxVVIItP4xzFbdzFESSce3e5W52Tzu?=
 =?us-ascii?Q?9FAXuunaZAjNLIeTK0WHFN9J7jxYp5s3gJ53d5O+T7A6yoTUdM2TlpvIZ67k?=
 =?us-ascii?Q?4MRVOdO0obRNgF96QsdhVQ7SagW2NGxsTOveoEdWFE5Q/sHJZ0uDpLmkN7wE?=
 =?us-ascii?Q?amA9esQXCrLZrtvOZspnTjM14oi5CpmkPjqGaqdBx5Q5mPSKmiFAY0ObeMk3?=
 =?us-ascii?Q?JRlnBakkkDLAnkqB5kvq1EZ3ADmV8hKk6BhG6f0JqBFhkQds4rBI0/KgFB+5?=
 =?us-ascii?Q?C2jeNOyETSYPTlNxqpToNzV4oadExmNGnsSSzeoqpBlbhVe/z+4jPrawmNCh?=
 =?us-ascii?Q?nRIF79NmLtxpUODlrtLEo46PzkFXw551NtaYF0Sa8Ijpb00uamme84ItVAfp?=
 =?us-ascii?Q?ELj//skOjPW3XW+23R4DwFovaYp/KmMMOY7hmoAa5rzHww49CwG91BEDMFFW?=
 =?us-ascii?Q?ja3oEhPEiAkOtXTh+na/WZWSZGNe1aPQAQWRyQxWSNnNPgXoHnTbc2U3ZNX5?=
 =?us-ascii?Q?VGFpNhTJmwDhFZr7h/jtwcdqn3EfBGyDkTj0ebQhW0JPnU2io+hYis3LbuBZ?=
 =?us-ascii?Q?Gqm+Z83APQiPt6gQ3hUslNJZdjs8Kixdj6xSd6sMJ9SKZxbSjW5NNr0JSnz3?=
 =?us-ascii?Q?xcxggd/TniTwDoeMQ6wbo3AmsHB0nTPUgr+n5NMk+qdpqRLIn2d+iSb92QxX?=
 =?us-ascii?Q?9soBWHd8LFccReVqmrODkERRGSeDjX5fpFUJ6sihKwFPljmDaRYsQuvnlby6?=
 =?us-ascii?Q?gTeBtz9a4ebIIS0ODWydCFyC29zBh+hmi+rmdlY1iUhVYxkMQcWNlMZBMosj?=
 =?us-ascii?Q?zHoiVevhmNk6bKdR5tDf68PzwXPXp7hIDoAUEXrAnKZ9UZAiXb8rQh7eionL?=
 =?us-ascii?Q?oPZPFvbs6uwjomUPGRgzlHIvgm4YtbgWxPOkROxOQfbzn0d2cKSXus0BkBJ7?=
 =?us-ascii?Q?WAESzqMAvf21tk44h3/KJF5yj43ZNhBpMSRJpxskSHRJnSLPqSjLmEZLSNJU?=
 =?us-ascii?Q?wXvS8nhlJ5I0URpamBBRquVaWSm+UZL51hJQ7sZPcusUuDBw+M8sVHzbAt46?=
 =?us-ascii?Q?DrjSDEhZ1gEwlPXUDN/9BB9fLyVzA30hU4vd8jrDj7lSLEJrGRa4/vPBS/w3?=
 =?us-ascii?Q?J7Eur3Rly5A+6td6C2Uj9zK9KebJhF1kGxCJHuk43Z1rDUG8RpABQT5OKOgh?=
 =?us-ascii?Q?VxkUN5hU2J0PURR1KvtVYnJkpKBQNDclRMnvbviNi9eMVgC7QLIVq5xtmFbM?=
 =?us-ascii?Q?OnxOV/cfb9fVi35e4F3PEUklxzgYzBzEr5J47nZ+HBTvxgg+/ksFARj7QMyt?=
 =?us-ascii?Q?66Ygwxmej5Fg78sW+I9H6sLv1t8HE3FMgEU3OglXlmLUhUlNWNM2xtVWtpKL?=
 =?us-ascii?Q?KjlE/WY+IO7Y9zte1m1PNpZoU5/P2pY3tOCcmWXu8U68C5TwfL/S+IN/2J68?=
 =?us-ascii?Q?NK2W9labFq/8ozNEnIADjDKU3wYzAG8MT63r0P+3RaXLBlK5FDPCtmUuc3gY?=
 =?us-ascii?Q?6r3dq02q1Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fe4f0b3-6323-4f94-b692-08df5f6d733d
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:19:39.8850
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3HeGSY8F0KVv9/sDyMEm+57CBZkedA5vIjLUJnHPbCltJoZJuK0Jj4FYpkJ7L8fjqEE/vg9yj9Mz5A9MeIUK2GOzV9s0663d/WjmqG/LYWI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10383



> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 13/13] arm64: dts: renesas: r9a09g047: Add DU{0,1} no=
des
>=20
> Add DU{0,1} nodes to RZ/G3E SoC DTSI.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
