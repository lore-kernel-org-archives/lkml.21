Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614909;
	b=uJwapo0PzEDsoc8X5wbZQ4oLo/Jx9RTY6/pI3H716g4Qi5CjwfcYhbZt9od1/T9tPzfU
	 unDqGfa3io8KJfpoSbLZ9K93uQtQz69YdVWXEgSW9Vg/v0ACSi9z6Xfi+tfuk1UcTL1Nr
	 gk5ObSLPeCVXZz4NP4zvSQRObMtWS20oRfQF+ebn2ZVceFxYUhlwcwpbX0hv5vYIqGePG
	 nvmfCE76Gf6ETVvJhmCDeXbR3pRaMQj3fGfH+Fd/oWHDcb1/l+I+xaslBQjJLSPycaiXu
	 pypyQf0Y8VzrOlWmojJmionUuuV++efd7BCnwYrUyapO8WhAkAIhT3wrW8x3CrUSF0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614909;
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
	bh=9BfcaF8r2tuxg9Jwck9KZK9G7yZ+STTAbEmcKzPOR+o=;
	b=MtrGrpymoNsMn24O/O4i9AJa4mjtG2VF/XJrCw64Id4a7Gtu8kaxuRfXirgi/2wcuPv/
	 l6H655iJsTlvZ/Ucjd6+RD3+VC2ew8DylVu8XMQqgriY9wLKdRZoTt3IgFiJyRsyYbCyT
	 C9YLbWEog/GRfhd4k9/WLQjFC50yK+Pi4G205ZpnF4f3loHiu3PZho46+Gyanr3Pqj4wN
	 gCKWiphbdHrptz4W4S3V83AoLLdV59qafzeEx1fBR7xBskvCrEJLV20Mcqe4FHMhK0N2M
	 C3oyTHjmItWgintoyi4Ku7lgEmDimXsVcxyvluNW4XIntASaZxi4MncXsSWNI59y9gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=G5MotmRJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013029.outbound.protection.outlook.com [52.101.72.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC37606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=G5MotmRJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gEzpYHj7WzikkCleZxgF9MNmRhDpIZ8minRgv+3bgWpIJ5ad0Mh4AHaho6u1dA1K+8sU1aIU76naQP2wD7MptqcSub8EFg+9q3s9L5kcqsgE2BmZq5S67PKqoK7M3tKnkUBti+KTtAxmilFYMqnrLVKul/Z1Um/oaOmLWA2N0sBxb/f22Lvu6bzIapMkpSxd0a56S/Oh8dRWi02T58hETVujlElTAubjkN4TJ8tmlHeAkZgOG1V5cNClrBfE2RovHEliNizzDlTYoqZE8RnDAcF09Jj6ONNyXbp7W7GYqt7lSB/OQcbgtZ2AKztwjEk+CKO4Jh4L5tJ8hpDwPlJJ3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BfcaF8r2tuxg9Jwck9KZK9G7yZ+STTAbEmcKzPOR+o=;
 b=wT14ZYBUVkg4DWAI4vnRJ2ycJH2SqyTaNRzrV5jftl686+wKjJI3Oj23W7kYu5DdKt4p/DnJN8WSRag0Qldgen0S3Mb9ZG131IH4sAX/LY2ztr0loMLqSg6HUWsrn01x3V+szWvpnNKbgqdl0vUtOFS8gWovTiCF6a87fxnnBHaZ/ianvObPZ1DdoacM5y01SOHyy6uxGNPfjUZTp2qMs2U9g3A/Vq3bNPzn1ODteB9RW2wEHcIFWAp+s4/xraUCv7d5p3yQU9hhEJ/rclpPapTW1w0lGNCvPpUx72lGmt3zjKfHCVIFTXYy7ZBd4IdjNzrOhGPMvhAUbct0/Yt7WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BfcaF8r2tuxg9Jwck9KZK9G7yZ+STTAbEmcKzPOR+o=;
 b=G5MotmRJF1aLz5VtCN+jyZ4oQTwVqCMjJk/VYmrEu37kMZa7DKwhpYjJ66HP3/L7/Cm6Jq62Of7F4tSGPWWOX9ptVMR9efPaCuEoEemypbVQGSQj1WkerXbuNrmYhtwd6mYgkRX/xfjHDX3vKYsxnIYsrUP+/CIZq/Nb7AFSlzZAqwGq8MvBD6dp6q1c+7/oJb+AtqqqN5R698ttYcJSBm1ZdhAdaDEzGJ+BKWZ8heZ+mJheqcm7WVKPKVJK2ZtJ1+rBHrbOhvHCmZ7WyTJJ1q4mIEaWyDU4Y9QSnx8sZWQ46sZy/pFrA+VO4tCyMzVCPKlqIHl9kVxs7CPgqdQ8Bg==
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com (2603:10a6:102:2b7::10)
 by GV4PR04MB069501.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 07:15:04 +0000
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52]) by PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:15:04 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "linux-i3c@lists.infradead.org"
	<linux-i3c@lists.infradead.org>
CC: Frank Li <frank.li@nxp.com>, Bart Van Assche <bvanassche@acm.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [EXT] [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in bus_init
Thread-Topic: [EXT] [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in
 bus_init
Thread-Index: AQHdkYwHuq+EBzeMiEiRkHu8li7loLd1NzXQ
Date: Wed, 30 Dec 2026 07:15:04 +0000
Message-ID:
 <PAXPR04MB9350FB94A78DFCA4D5340105FB20A@PAXPR04MB9350.eurprd04.prod.outlook.com>
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-2-samagazaryan@google.com>
In-Reply-To: <20261221204400.3701054-2-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-30T07:14:21.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PAXPR04MB9350:EE_|GV4PR04MB069501:EE_
x-ms-publictraffictype: Email
client-request-id: eb7af7d8-ee76-4227-b430-c3b8575b8d90
request-id: 35577b12-d03a-4837-194c-08df6644a04e
x-ms-office365-filtering-correlation-id: 35577b12-d03a-4837-194c-08df6644a04e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|19092799006|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261009223027099003|261026121527099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 DR68Jb51lSKBaJeUYHeFfe6ckrZOW8qULThyRojKVFlveZyyH9VTAawryyVgkroMc/3g/DtNOhTbRB2HnbcOt4pwRmTurb9WAqGpt09K41fm2efaED0RTs1+DLCSSow+oh5NUOlgTfzgsbvzeZgFok7OigR0nL8y+GB1uvsqGxxXGUeDdQLgP8bn6e8DYo69aH2Gxj67oQXYnr1aqfGFfZ5gnjgcix6RdHAF8AqSOKg0VbIlN5485BDEPcrqy3r9jA5KAlb+3ydGRak7EhjKk8esUY0Jvn6acsoubjaCSjYpqta5jXQah9IIgCf1CKB3IVzKwc+JZnkkbnP1VB0UgPMrHzExyjRbBIKhH6ndTvbjuYZFow9J3Ze3hpXarP0/mQTzdO3xZrrctSe3XMh8bb1zQUjYC+ma9PPmz/yQ2GBSINTVB/x1hY506Ad4ES6jDt/OicmTNNcD65Th+Z3ZYA7d6CxLg3Hn19B8v5/bP91shhWGd79SPZkJH4D4bd8z7HUZXteAzobXddgl82psQ8t2HcqRCrLjn7eiSPb4wmF6UVKcvGMZ6CrEyG4xj260jH3eNdM0fq5WjS9DCdsFiqhhfOXUzsRgH256axS/XXRxJKkkV0DaFhcItv0CBm+mx+yIiz1m4UlUNcex6vFSRM2dTiXJokbZnY6uRWFIzlqGzULfJVWLB+kBnnkSYFx4lXIcZumFb8108M23O6Fmu4ZO0BXkf4Dt+jIMuoW63Kk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(19092799006)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?5r9ddfJRMRbvUFbGatLaJCvYS9sspA8QXFVp2xzN9QE7FgUDlFjBtltQZRWX?=
 =?us-ascii?Q?SX6L7xJOQwcAEVbS+InEX1lkjq4A+FaXeHZny3lnCwiuMDiMr9w7a4/uIe74?=
 =?us-ascii?Q?a6D0TVIpVFRQJ8huSnt9RRjx3Cm4b8H+lo3XLkjdx3bkolEox1OgnyyPljD5?=
 =?us-ascii?Q?iYWCEO2RQhsrA7MlVszl64POWpGSp0Fkb4T1GLAPGpZtIZUorZuNymgiE5gP?=
 =?us-ascii?Q?KvP8DgjB9fY+OnGGWFsBrhTbcHO61S/ck7WYO0zdOTZB8eTMzqWYG0R6OCCs?=
 =?us-ascii?Q?ksgF5rd+H0nNh8y5ViL0Zwv+cCPZcnUQGdx+jagIw24dzl15lZN5i+1bclx3?=
 =?us-ascii?Q?GBMGmBjMGeB7ml176W0pUwSoaCN1wHRnToPFjoZSucc1u5HQAOrM9B9XxKs3?=
 =?us-ascii?Q?kcZ9Qt7M50KQybfY9RQgXmqstPmJm9SFyCjhHsM2nW6ibR4XE7ItU9gXas5B?=
 =?us-ascii?Q?Qzt5mIXrLnIKeyhSU8h8IFGtKeJtpN3O7XB/iUnOyD6Nzx/PCpakU88gyc9X?=
 =?us-ascii?Q?lhWZAu/88tJh86hHzOuWh+u/NmEALv/XdSIruOOAwnPL34PueyLr0RqAIo7h?=
 =?us-ascii?Q?9vc2g8+sAKH2YhKvZEan4qqFzcpFXgZa1oeFRth02nmzTeHc7BCQULx68+v6?=
 =?us-ascii?Q?tApOFyHC969xT+HWHNiOJe+Ji3UHDD4bGEaoZKatavqXLZz+Ru+lSG7aJFn8?=
 =?us-ascii?Q?j8bcctseqz7nYjHWFSeHlo31A7sFUpPb192gEj3R2J2czjh+JTDRS8JBi6Fn?=
 =?us-ascii?Q?jVyyOUxgLboMqThHKwwydlkVrDbvey/bXwjQZnlIJxxSTas9M7ircrSboTTS?=
 =?us-ascii?Q?bmXitLJxkAg8IXi2wwedbXiuo697ye9bhWtxgUGuPHLfHl2OayoPz2Guebl1?=
 =?us-ascii?Q?LY2/3F8eFExbbS8norMzRa+JcJILfPA1EZ0blRkAremjEre/IB7VI6Oa3Kxk?=
 =?us-ascii?Q?egZmUVAerJdeM1fufZU+l8+3txVj4Fy8QlXha6u9xtkIiovG4yPzdXkMt1vl?=
 =?us-ascii?Q?pnPEet52o3Irlv6FqszxDTKng19buPYxrR7ZpxOnxLVyW096VK3caGmUAxGW?=
 =?us-ascii?Q?QBxpGft04AcO3YcE71G4zPYmkrVz+Q0yifCQxb/vaXMJlKtr3i5elYvjpCG+?=
 =?us-ascii?Q?hAsY6+YfpOZjFtZKaEWikkgsQm1RsV3d5O+dYcN9HAlw7JPFExTjoA20E8i9?=
 =?us-ascii?Q?m/pi8DLaFP2wZtyN59beyL6ZjRLdXfEpcqTX4HjP4Lwd0tIVT0eopdu2yNio?=
 =?us-ascii?Q?LrN4BTifUKErIUX7nu9H0di8TH+QzKjna/SDe8LDS79sh/LgkQcoRpM1Jksm?=
 =?us-ascii?Q?Ny2kzv0TuXebCgVbkdkAbeqXlIFkYs9fB14leP1Kr6xbohU+Z9L+izVrptdh?=
 =?us-ascii?Q?SeUuqex3v5Hh0jUT/pJ8lx5BvgFp8tZu+JpcF7N8UNPunzqY7leh8ddQezRC?=
 =?us-ascii?Q?6pWSl4LQKlOYZwdhxgw7/QGP7cbA+SO0uuFHvSoHDaUwGDt/SE8mWuZVd4GY?=
 =?us-ascii?Q?gdJVL3JCokSLwAxdaKNxt/3RbcAFAOaG5ejeOjDpsQe8QCx9vmRB1hWzQ5Wf?=
 =?us-ascii?Q?Dr3dvzOldT7nCO85e0ic7eoYwEAZmsU2fySV3Pu9zTMIfdObwot/4cgFAfbX?=
 =?us-ascii?Q?EgS5NmKDmp3oCCzJsyQy1OWOq+lBXbzR1f+34BSFRzHrK8pSARlk43FU20da?=
 =?us-ascii?Q?aVtqsyLCa+gKVH4U9rOqbFX6os3JIidCSNzCKaFdWhKVU293JLRxdYPLYh0K?=
 =?us-ascii?Q?fgfRmwQ0VA=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35577b12-d03a-4837-194c-08df6644a04e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:15:04.3116
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uxS+Pq0yp8wGY/ChZzraY0QHvhfDABrpjsyGtlpivH6CsjrmilnUSBQULcVayQ7iRp2H55gUx/OSaCwSw0nWVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB069501

> Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this befo=
re
> i3c_master_detach_free_devs() would make the master->this !=3D dev checks
> succeed for the virtual controller's own descriptor, calling
> i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
> master->this before i3c_masterdev_release().
>
> Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the =
I3C
> hub")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>

Hi Sam,

I tested this on an FRDM-i.MX93 with a P3H2x4x I3C hub and a
downstream P3T1755 sensor, after adapting it to my v24 series.

The current_master and hotjoin sysfs attributes now work as expected.
Normal parent-bus DAA and 20 consecutive hub unbind/rebind cycles
also passed without kernel warnings.

Tested-by: Lakshay Piplani <lakshay.piplani@nxp.com>

Thanks,
Lakshay

NXP Public
