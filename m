Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861133;
	b=NzmrdnY84V6s2TWXwLsEQEl4rMWBGc+SNyxiJPHTbMlH/+LHvgjPOKPuYXBaKJ8w/3Ic
	 rf2LwQdJHTLxyIPDswnUMrMbx+zFfCq9OSH0RY8hhltpWI29abaZokEE6/m6AMqkL65uf
	 gChRIUtpx1LqO3gdQtd6bSBxeSaFGNhRIgi1vcyjEsfQGaTkV+cJNvsBGrhz5hCOLRmx0
	 EY9DlPMvT07qY5c/oBbqme5lJsK/7B/nDLvRrDEG+o/mhCg4xuqChIhVaOjm6CBlbbJaB
	 A3yOlmNbixsRm9FOEVx2w9lch4hRi4ob3b03ql2S/knI0vxgH7BYmVg3J7Il1W1+grA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861133;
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
	bh=bAfHHflBe4cMya9AN6BTE/g5DXJpFBOeYOu67KPADeI=;
	b=hogrk3YwaYqdF5AUrxtnHMIAm5FD2MEvTNDodQqjHb/gttUrt/cPVvmNNny9erou1stQ
	 iNfdLvB+UVCWmIYNH8yVo/t5rBkm0IBjAWHxpMX6EF8L6PZWCwHOUVapzDF43aOGTmuIj
	 aqGFdPDcH8OdHP0pWq8xkPjnLjtp0MkDhs7RL1siHR/clMZKCeJUqZQtV+a6trxH3evsx
	 WyEQrbevRZKFDpCp0wzZnKKG3xjq1DuhKKHcP7F6jkkrhPEkEX5JaS/2UXMapflFqimpe
	 GMXBev40d8k+JBa/X/MliMwVPaaYg6Zz8JXWRx1WI3hit7XMDU158cR+BKjjuvBPxSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mmAI+K9w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.46
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011046.outbound.protection.outlook.com [40.107.74.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A412E606A31A;
	Mon, 21 Dec 2026 13:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A412E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mmAI+K9w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRim8/rMB+k8i0xcd9VbTqGCNaz7h2lEgfwCd/VYZ4KfpdZPZ9BEGw2VCVlLqB4DM9AmeapNoV4zMUncweh+pNUeqj76ncjkynZnjSqdlFKU9Qjrq/YjG+vcvgClV+pbcUQ5HjnB+6SBfMhOhNT38njDsRadfyzSgMXRPFgK1eWJJIfUOGvey3QPjy+qRsBEsZnLjK+50zfR6kN1Dvlm9ntFG21R7VIliouw1PSdm9OVsekf4br8zh8Vm/Y/YdFuw+bVStaChdyTDbxcP6nLyb46YFlH1v1Vqn/spC9NbVc6ieALTxHfyYr3uHFl//fJp9bdz7wc97OGQ6Zm+2ZgCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bAfHHflBe4cMya9AN6BTE/g5DXJpFBOeYOu67KPADeI=;
 b=fLynubeUY0I5sxKKAliOlrv0eXO6Uf8O+9XeKHRyPhxWklzcOSM8cj4lcHk6BraF5mzm7R6jygPw6eHK1pu1goG+5GQtYGDS7lS78SRgHGYrPB3S2ma0sTWShJ+f+IrrhLc1IhGiCj9gDwUi3bN/bYeTxW5DPu94jep/q2KQTjJNeWOElO6FP1sNoaOEXYuQrmdzFOaaGet9qQO0gbxz5OPDlsyLBvz46H6nb5fwu/Nl2aMgthEWOKX5BeMuRjDYhvrxnQaHYECewMqtwL/4VCCE9NKgF1nu6h0y67vTuvDoNPIn/4RBDP+htrUhbmLMYuWe25vz5duM48odE8qTow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bAfHHflBe4cMya9AN6BTE/g5DXJpFBOeYOu67KPADeI=;
 b=mmAI+K9wnH/XcCCM2TZjD1vU3HlwYbndTG+FGtCl5s0jqUnYy2YitmX0fG4c6eSKiezKjxMRvNWEHfYx1aIzvauxttVKkJw/l+4lngQX8WmkaUva6cXOkpTjQyQcjaSQN5/Or8F1vHFtvwg64Eq5YbYs2Jq1wPk/evs0LxGR5p0=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:52:08 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:52:08 +0000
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
Subject: RE: [PATCH v11 02/13] drm: renesas: rz-du: vsp: Fix error path of
 rzg2l_du_vsp_get_drm_plane()
Thread-Topic: [PATCH v11 02/13] drm: renesas: rz-du: vsp: Fix error path of
 rzg2l_du_vsp_get_drm_plane()
Thread-Index: AQHdjuNbCRTaE12hZUSki9wECyqxX7dnhwkw
Date: Mon, 21 Dec 2026 13:52:08 +0000
Message-ID:
 <TYYPR01MB660348CEFF0BF742801A8BD586592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <adb7711c48f9c768f91b0d106ba37ea1ad4866a0.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To:
 <adb7711c48f9c768f91b0d106ba37ea1ad4866a0.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: 8692c4df-b24c-4137-3e8d-08df5f699b1a
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 Z3P+3Vm1JsHNvA+qGtpnIiqrpuoZ4oITh9KvIMfivKFSQLNVWptFCFEk5581ztPzkAhWKbHn3NeFww66UyWZRCltWpi21U9ei7F0K8K1FiK+Uu1eI3MkWtkiDLWSq1y5Sd6iAgcFxyYGiXd9FxH2KykE9x4B60iY7Sd0OYAf8MOMCc/RcR2NUCjgxDbGcvPSO4Gns+2VIgxEjEFUE1n+KTUpIo4fQ8oO4EQYSQihKJIoRaRCwzIpuH54nwT6MwKrDi83hrmPI95wEYMFOZrGJqLtgFEE9mGhyL1l9cyJzzDwjDhoAER+7H9FmB5qSjuvTwBcB5aRRxpU/hIGaDDxWL8ERDWORLg01E2YbIYkdcekD+qyP00DpRyZbcHUEtlOX9RhBhK/8HKqmNPi9oqIvSpDzmPWVkdxfo5kRiO3lqucQZekeeEbkX+I6fYn2RT2e73+KIOb65c23qz8x7d8HbA8fELP0Dw0gG0W7gNyTmYqlQj5DvT1JjTvfuXhR7OpNLwpumGO4XGPECgj/MPCNge9i66v2AW/4H7UJk4tkJ3TSvbDSHDmM1NktcWOhGKEbzZ1ngiTqBBqLw1jA+sh2DQlEHfLk+V3E9weCFsP3zDjjFs45TOn4l7ajoIvIrOmKVhFC+Qw/bOeUN7Y9EzGy3yVZG5M/H7ZgdMUZypH8+C7ccm2XMj/qMtUmAsShTptVHmvMDLAqeeubSRdhduI+sfVETI9hN741o4+jkvxZFo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?CAQhvt0cWM7qzQ9jRtljAjiSC3dSPWgTXBNYSjwmMfXeiKQS5Qpwj6Bbamro?=
 =?us-ascii?Q?aumjOLQ/kauB6j0XphgCaO0AX3VRD5ODlLzSMU+JsDubB2Wwtba1vmLBKl4b?=
 =?us-ascii?Q?6RCLY5AXW+P9Z0IpTPXrna+333UzqUubpjn+/UxTjCenZ8SFxbgHlREIUl9q?=
 =?us-ascii?Q?gvx8Ef9Q9gPZ5QGKBKMGYsM8/Uwq543nwC0Jq3My3BBRdWWidNNpUQj95jia?=
 =?us-ascii?Q?sNOsJhW9fy8a1MZQ13oVM0fgT/kb//klzcQ73cfKnivqUhGPqRTylZ3JCXAj?=
 =?us-ascii?Q?485K+rlhXeZQ2cDhkZfizCDQkv2yJ6zvhTheTjsZzyE/Az/dbm99gqt7DF1b?=
 =?us-ascii?Q?+N8ekgWBN248ORvHvpLnsDGffcjZZvdj9nBleZxSLrLHj34hhk2XFLZNVcJ1?=
 =?us-ascii?Q?oxEiwdWvI+ybOF0xhy66ZSPLfsx2ICShz1JjbF46Vp5RV07HSYDcT+5N3ILK?=
 =?us-ascii?Q?Js7T2zYQ1smh4avu+J/iYDpGN2J0JYZsMe+m0FilGD6B8dSHlLTnjU5x1fRT?=
 =?us-ascii?Q?ak4UmjtbTg+HfSguqToHUobpLlj/P4l5JLD9eMSxvLFjPSMjkIZ60q561+Cu?=
 =?us-ascii?Q?eM9Dxsdp7Nan6irREpfofQZRas0L4y2HkAhqu+7YixqZ8pXU2sHCQ/Ye65MK?=
 =?us-ascii?Q?ANqf69Dl/DOcJSOC4atn8EYsq2ufKnOcxTKu3edAa54L2TH375LR/jAjaBp5?=
 =?us-ascii?Q?ZZI3P65FZz4Z1oKd+43vDcxmN9p3xk9kzML/CrLq5EuaIu84MMHQQnhEAMLj?=
 =?us-ascii?Q?W0oZTC3tvksTs3h3JeA4VNrVZoyAqM32qfk6n1Gul9LHfFUtfETAbBuPutAH?=
 =?us-ascii?Q?3WbFw570z7FjV3k0h7b9hJZHB5b0GJUAg7ji/ypHIc7zsKimMxQuaoJ1w1QK?=
 =?us-ascii?Q?zSC5dJbVhc7LF59bht3GmLY6C8JOvjiczj1qAJEtg+8yFcQHtA56yUvEeAHz?=
 =?us-ascii?Q?esldAK+8OkYCYstD+0B28qWvqZhGArEa0g8ueIJrm4kdo5MOdAPSKJX98PDm?=
 =?us-ascii?Q?rQ/b2gbPcmSM0UKv5VVnXeKDN2hmdVCDEH9itDexyNQnTS99msK7VqUR35VQ?=
 =?us-ascii?Q?ShQ2cuoEq9QwrIs13gOa8vq/xKqy+FjcxgXf8XZ1poEYIuDjetgw8Nb6L4kb?=
 =?us-ascii?Q?OoKdSGLpVqxRhmjSlCYw4YaNpHaSo5aeqysrp7cD+a1OFaPgYS21TtNUDhzU?=
 =?us-ascii?Q?diEHTAzQVw4p9Vz8wX1a/RHX4N144klO1X73WNFU6qSvLEnGAFpwS+0B3Swu?=
 =?us-ascii?Q?JCmAorcm4pBKPRtwzS3tRovvigT3mV0UNhgC9p56gu1NI+3MT15cuCIULTeo?=
 =?us-ascii?Q?OvNJJ2xjUPsO/YXkSei3LIhPyKKNm8lZ1Gw+C5G95NMH2ebftYIVeI+kG8Rc?=
 =?us-ascii?Q?LsuAZoExi1Fy/fT6il2JbuxtgzD40N+rYb484wJyP/M2y8bFlgQk3faCBCay?=
 =?us-ascii?Q?ugmlND+A0WWtNAdrpIRxcg6sM7jx0dABkpJ+jfQ0XK0Nf0NB0HLTLy5OAQBq?=
 =?us-ascii?Q?Usdkt2EQBnq/W0hxn5iL6yamZwU2vQiKb7BfcWnZQnBIubsBusKu72nLVLPU?=
 =?us-ascii?Q?OSkdfF2M3wFr2Er02yL/ty4HdxHx+FXCXHXF+J3/uqlMv+ZCrShsvKgksZTA?=
 =?us-ascii?Q?oQHBoTkhOm3gt2YP78xSUr1rrJM6bJ8brp3Tm7fenwTTS14YY+mFsYLRrzNY?=
 =?us-ascii?Q?67t6L7xqIfqTtFy1oQI7L8c9sEtAp4JivBi0SiQCuGcCqSI4sy46KXnP1xUB?=
 =?us-ascii?Q?X/oG1cZ7LA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8692c4df-b24c-4137-3e8d-08df5f699b1a
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:52:08.7453
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5ewzDI/xFyPu3+xOimttabg9uSBRCzn+nisukhOM0Z/62BO//0tqcKGLVHpXN8BZK69CjvOMQaRNSva2ZIApVp8r7E2dcgEd/A4csJMDWck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11272


> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 02/13] drm: renesas: rz-du: vsp: Fix error path of
> rzg2l_du_vsp_get_drm_plane()
>=20
> drm_for_each_plane() never leaves the cursor NULL, so when no plane match=
es,
> rzg2l_du_vsp_get_drm_plane() returns a bogus pointer instead of ERR_PTR(-=
EINVAL).
>=20
> Return the matching plane from within the loop and -EINVAL otherwise.
>=20
> Fixes: 768e9e61b3b9 ("drm: renesas: Add RZ/G2L DU Support")
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
