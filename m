Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082658;
	b=2+k3FuAhMzfC+kiBDCXCCyyEaWB6qo77rj/gXnCi5bSaEGxe7LdAjup90tZO+3/fPaBu
	 VR9oPXtFq502zQgUCMqdKTfdkwuVEhz3580dG4dzfCnbBvldpEBEYEMLPoM/fmgb24vX5
	 1IbZqg2oYU9OwgoCFJlHMo1vTDP5J6GOn1lzUlelS86XKi5pkn6obKcqHvJ7n6P2CRbI9
	 I89J1aNHFOJV1FdZje2QctqgAMHnSx7ouIcIXmlZI3MWvyihO1520amn4npi2abfxXPJf
	 vVrF+cuLrtB06j5032qN9lHN5UtxogE1iEic6FkZ4ASuQUarpsgYxuAffgBXXo5Cftw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082658;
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
	bh=LJWWk0A4GaR4F/JLtUiLLWG2rQYCQG67qvvb0q8Kgmg=;
	b=UPimyHqzOFqds3MKSWjIosTHWgH6SF5cu5NIoYcMNlm5SlSaPevcECJbZMxoAgF60WS6
	 wF8FOzr0ltJ+EVEcHQZc298o97rAjyUoyh3AQu+j8aaglWRRn9AMEbcxKdck7w8S+LvkE
	 i0y0GWSRsIRLVMGutlBrS69ru+dGexFs7FZqDRgrNfSBjbuV69ztyKYkvK6COcQUM/tKa
	 x3t+B8upsiiA0eQh78aOwrd3Ql02i2mgWd6pgmY9eonkG5aQnFz+UVg4RjiU0Z6ZLxKgA
	 i7TpHJXSBXZtk4LuIZQn398Pr6w5iaMVQ1WOkxP/NhO0TdorTXWSP+CKhh+e/Zfw/EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=g6MYHafA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.4
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010004.outbound.protection.outlook.com [52.101.69.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D34606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=g6MYHafA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8AuA7CtGg4p1D6+3p4/xXAeiuR4WFW8jZbsm/T9aEreHXVaymerfaO9OS+6mwfRdEXnBlsHAxEvWhsgegv5+42dATWY+J0vbSSWlxKz86ynL8elMkZQaPdbrjEWUZ8L1/EGzs0dJYEIsB5toy+DPjcomhR8J4j4fcC26jjIzsueOqIEZjWqIA0IF0DdB3Ytb3P4xVy7+woo3Tfdd+AZaod20Zdef8LurRPj/AKh7/gkO9yMfkPweQ50w2HWS1VcjuQbcaQfFzqAFIxj4GucWRys+q8vXbSZy5KxZcbXGM0diVHgTxV7m9hsAJz/H87TBZs/qMX/RYFj81CAHlRHpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJWWk0A4GaR4F/JLtUiLLWG2rQYCQG67qvvb0q8Kgmg=;
 b=cyEFN6WH7yPxtdmqeuawWWPI3ODsa4DgRkinMPIz+/aT+pyuQBUgWoqE09FL8AGkY527O9ijS2CraHkTPKahBPTVssNySZ93hIwEUEZFV30/+/U9MxzwbdG+J3NFQN/S3gFAoXKQc9mJ495BP+xeIlvofHzNBJ2ut6Eu+PRVk3u0P6SSbxE45XCIQrXa0A25676OyrWs2qFP6jJhYxbwxWw/XQ67w+Ucn/fiXAUoXHyZfyEb0NU76iSkYsCrVwtueW6beRYtyr/VvPmA702fiqPPibtT0MeZq3BMhW8irBiTYSXVHOiAOwf4nMyqW8uU8/nyHIltvRcCWI93zgGVBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJWWk0A4GaR4F/JLtUiLLWG2rQYCQG67qvvb0q8Kgmg=;
 b=g6MYHafAxdm98uyPNw1HTR3EEcOmWDk2HPRdPYq39NzdZ4U8AWsaU5x7se0L9VHkr1QnjyLmKKwXHnSHGAd00FH+VQiTq89Af67zz7kJCSId6pSXdk2XK6/TKquh9QzjStRB2VWhqIPluP37OFaKNwLxwASfxLWiZwp2pTChkOus6WLl+/7xbWTAv8bxw1tmYPWQGpo+i4OfnsKWxFblZI3H6IxBSDNmk2QpRkhK7b/FWxgvWkF/M5JwSvFSa2uVRvDwFL5kDBMdr0H46iw7ZpZIibguL1N1CXV7iHf1jxEQgM6NByHn2ilviDml1WGMq0NEDXi4+BArNNZRvf/uGA==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by PAWPR04MB9864.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:24:13 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:24:13 +0000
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
Subject: RE: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Topic: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Index: AQHdjrwSa0qtnYINw0uXdEsv9ibPvrdjAR+AgAiM7xA=
Date: Thu, 24 Dec 2026 03:24:13 +0000
Message-ID:
 <AS4PR04MB9362669AB03537A5DF09A935FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
 <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T03:20:48.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|PAWPR04MB9864:EE_
x-ms-publictraffictype: Email
client-request-id: a6d21d70-07c1-45e6-b695-5ba89c55e475
request-id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
x-ms-office365-filtering-correlation-id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|18002099003|22082099003|38070700021|10067099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 jvGxFJws88/0W1fJPudwr6PJIQ3FPvABGNwkanae2M+SrNYPilHLLZzu2te9JFpzfsCDajzG3uVrh8MJoY487RHn1URpYebQlkPJzTYaO+qbih2y/6Mlf6k0dtz2uMrWes9rQgOreY5sc0SlClT4Ev9+vE/aBekx1iGm569gRD7vB8Isx1rfcU5QTilUtaZX+wGrxcingoseCQn/59rCo9JqxYP+ff8/psE0SDM9dJexldBRLnGkOtFtETjPtNY3wxxktweift10vq0vYLFSyYLqDENSO37OpWRys2opuEuCYPBHfcSAAisIVR2TFoBMSH1AY7pBnjojnBUGCqzJT3TU+hU4pD1Qsz9U1SMNok001reWNirYbv3NgmTPekyx5Ryduzb1ai32gYe4dKPnXWd5EO75h9YZNlywxuoY1hxhXgCCPDdQB3tbx+7dYy1D4SRbm2/CRaHG8/OO3ezhUhmKjNyOp6780YgpiRLZ41ulYcmlBUe1BInG9s/ewsqOC0WSdWWtHl3c9i+4e3qPQB2Q1Tu6t/lQk6uu7ddrXgbzbQT8KYvkbhhm8Y1JmPX8tdSRFImPZotsX5XadCCc4Nw6CXHB/JnpXap59l3FgaD4D/C3uSSdIF4CqNkkuC1ew7DxzH/fKCjADNuPszeStwlPRHaBRGo2qRvgvwH1McG8Jl++xjgP2k05K3F+X3npz+SgKNfifHV02bzV62oBB/wAT+UAillL7SPKkeFzMzA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Gzoyy4DiojzRza9SslTpEAuhLlpV5PGAYC0hiryTCvGThFBq2Zq6o6lYzivY?=
 =?us-ascii?Q?M8kD05AmPRerod4e3LGB6qUARgxLRcs866/cMcpQnEjRYXRjtpOCKswJTF4V?=
 =?us-ascii?Q?BSrO6wGBURIHpFm08cC1uiV+CR7TnokZSW9CT+OLRV4NTmaF4cI629qY9Rr+?=
 =?us-ascii?Q?io6m//ER+MV+YX/XRFzWS2cbX/kC+CPOomZHYA0iIVFG69Smw+S5Yjb2CpSS?=
 =?us-ascii?Q?w3aktYba7mzrEhTtL0xhmtnr4XB47qC8QFIJeRmcne6chfh8gSk6EL5vac+s?=
 =?us-ascii?Q?P73xy9WmurUmv4uIaxahotf9jceXK0H2L65ha/AEJupqs1Jnq5OU7mLUlLUy?=
 =?us-ascii?Q?q/u1Eqi2bRKt9N3wUfILAEoV+CE9b+O8sL4y+xhwmsWPxck0Dcxl9iphvI5/?=
 =?us-ascii?Q?8G1kpINx94Q4q+8m7CqnAHM/lcdLZJx7PaAIsywxXvt4EqZk1LMiOwUxCNUN?=
 =?us-ascii?Q?uygcDg0pPs519TyLoMo0tfyyC9dPXzbGHBzzh9daGZffxnsu55MBp4Vercet?=
 =?us-ascii?Q?ekX/+xd5FlmhJVFfZj/Vs0twv/R/vHJBywsxez2Dewgs9Qub7xHJpWkKxCPn?=
 =?us-ascii?Q?lQxbNWTwPsBh7W/YV278fh/nKI+O1sYGse5GoZP5mNDXceQTZF0It9I/0GzO?=
 =?us-ascii?Q?xP0kjy63gcNt92SyzwzVyfjgOow2WKOq0168nVa5E8njXafSa9F66M029E3p?=
 =?us-ascii?Q?al7c1WLwiB0UeHSCiAaUqs5jRxyC8t6YbT1jcYqgd6XJVVHHEYxOEWC/NCNH?=
 =?us-ascii?Q?MiWt5k07dM01AWfdqZJ80Ae7EzSAjEXLYFnX6LrwhKw/nkhSMFeIuZG92Dje?=
 =?us-ascii?Q?AgwovkzU9Ku445JYOOefLiIRQ2tyKmsIayUTxmFR5RiXYFLWV3Z1ZEqRIvvz?=
 =?us-ascii?Q?hEN1MYjVxvqY4IMjIs/BBU+btxFu++2+RVQiGiUrwsvnnGxlGkKgFI/Bl4uC?=
 =?us-ascii?Q?dklKo6vnJoaBVkixslw4jv9Gu+f0me+WE3xejdOFk85EIgElndlI6gwCCCWm?=
 =?us-ascii?Q?HFNK36iE5G+EKB0r7Ei0PYc/kFEbryBNvOoXJXtj06s9qo5aFKvIDF41InOd?=
 =?us-ascii?Q?hEwh5ymUyNyk9vam/GFoxX51CcnLz/3BU+bsuK+Vt9bbhBiFedAecuHnXLJW?=
 =?us-ascii?Q?Odezbpz0qZxXZALHSj1+LrtcfSwVZa1IzPQ8iuTronZs3x9aCXiRQQnG9EUC?=
 =?us-ascii?Q?dZlLFJTdloLZXeGLobQryOWWw1vIKJpJ5IeNIcMiYQQX6I1cho6+QxlhIp7s?=
 =?us-ascii?Q?VHmQMZ2qfuu7VHopgF06kxFcQbbvjzkGT6rwO6DfFvqpwMd1V5lHfCuPBm8G?=
 =?us-ascii?Q?RNGrk62L7Fm2IvGiDjIQNY/0bRE2TWjiq20rMX/7Ry6slopvYe6+aH/yPW4q?=
 =?us-ascii?Q?yLFBC2L2huPCj+4bJMyYUPh/LCMsQl+OwR/h9FQ9FPutIVbZtE+yDLb8np+3?=
 =?us-ascii?Q?rvDgmch1k7x9JldF1pbdO9PZgltDrvdDD0FtMcix2202St9NTS+DLYOMLluu?=
 =?us-ascii?Q?rhzpdzjpVd52rIpjguKQstOAQ7Lztpaay7EWxcs15EuMNRft/VFgx7eJShE+?=
 =?us-ascii?Q?lNkpsN9gVnluaTRjfNiqcZanjLvq56qLizltdHwK1ZUoLlk9IKvsE/x1psRf?=
 =?us-ascii?Q?4TP7gsB6Dlngqq80qx288Ee8D/p90kmh3DBAvzKiUq4mpTXdRNuApfG5RUUp?=
 =?us-ascii?Q?hvQ/E3rU/tMkk3nyGuHRLh1r+nTOG2vR7IudZuc81OQ/0pe73R9xzcp5fVvQ?=
 =?us-ascii?Q?jcOtnWygAQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:24:13.3367
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jPCDYhPqYwXqGV16E43Wg/5gKMGapCch4nUMSjXGmWwgriF5W9KJajt1vWBovUubFrkD1UgsLAYwEB8gvuVyOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9864

> > +   I3C_DCR_HUB =3D 0xC2,
>
> This one only use p3h2x4x_i3c_ids, so you can direct use 0xc2 at there
> without touch this file.
>
> So Lee can pick this patch independently.

I'll use 0xc2 directly in the device ID table and drop the changes to
include/linux/i3c/device.h to make the MFD patch independent of the
I3C core changes.

Thanks,
Lakshay

NXP Public
