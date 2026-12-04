Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350656;
	b=ZHclVOAwsdlX0/OFCUf0084gesc4paPdgueuIQukZIpBQAeTOmcG9NJVma5GKxhr2xta
	 6dV9ld/hrwfJOHr+9rPHClbo3uCgqDRQJTQm8jVEomP/2J3RxC4+rdLRom0xYqeS5P8nT
	 y2C/Mkd6ixfSekbQzLu+F444WtpgTq1nhi6Ns7jimREc+nR1/+fBTDhruE31g3d+2Y5WB
	 sM4WtAoIL0nkaSKnVqS4lI3lp9eXXd+VF/C7NGlH6MA4881dcH0ckmzIm+zyKE6Z2AsRq
	 r/mipyxb0CvJkkjC3KAucPdlLARxUY0ly1p3udTd5P7zBSBV3+NyR9DAji8RJuctoxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350656;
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
	bh=zjF6QoIR8+UMVDYeEeZSswtO5hBrzvhvIWK/aa9MSYM=;
	b=KdOEIG1xaDs4ybpa3lk5W11gQMmjpTEWe+PozH6n/k1/5MitQeeTXv6zMrQbvOVuZgDj
	 rjyhMLbqoaT0SaHdGAxKSD2SmbUCly14NShZy881tQ2NP8m0ntIirfbhHYQVgUneH/Ngv
	 QIoBpFlgfkgVJG93VvTs2odugV+2OpvmYCx3xGPl8G9K+VlaVZwo+jQW7DpAr5wbpCTK5
	 MMMzOuw99M9z0EgcLdmI6ksgMWh1Twkd9E/FUXUSbVeED6TTyV86lO7rhqHpzkh/XvIYH
	 GLB1kmLRsgurBPc5/rnXeDbCzRogHxx+IVeiSytRo1b5jmFf7I9fsDWQJG6cRGYxEQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b="ZOTN/9+F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.137
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020137.outbound.protection.outlook.com [52.101.61.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F08606A322;
	Fri,  4 Dec 2026 02:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=ZOTN/9+F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mAI/q69ZfSBe8/lyFY9tqn6tc+RzrxZh1fleKLm/onJpIIQiYey1IhJahX0qCOqBVtuX44P8zOEL8mzsmoI2Q7ZR6AfwjwZpkwxvpHeH5jAwi/+Bcedj8FHYtnsf17ai6+RFn8HP+m2DAzhhFiuMB/gtZVnLus3Rd0vw/YQH6CUgoZ2ae1XpJxgpnOYqlBJVwkf1o9bgnP78S0JEcRVUCYfL4JGy8UjWkhLG+rWNH4+35asMO1P13TcCqfPgTi/lEND9IS559C+2qEgND3OM4XUiQA/SiDjU8IwWwLLZ/uLmuikNKiEN67RYDcVr5O0BmH7CFeT8uLJwlXv40wH7NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjF6QoIR8+UMVDYeEeZSswtO5hBrzvhvIWK/aa9MSYM=;
 b=yuFWRM67HSfZcXQ/cjFVK/TmZPbx25vBvL68M4H4b/Pxj9z1qVYHs06yQLukvF/OmWdUmNl8JKbH26CjnD0CIGYzfkcTU46W/JT4g1hI4iO+FjyqmYa5ykLuChyL6elxvDLOU9hdaBWJ6BKVje5Lztf2Ryp1othRiL2Wsr33zjcrMlJQPZ03NkOA7x+JGfScKallikR9l1Nq+94EdAzXym/9Mctp+oFhHwque0vzan46esAo6EeGj54L8Hat98WFFAgWKOVVOLewIvn5xUEQgg/h108MV5XsmP/oTVkfuglvkLg2FpAG4FhzeRIs+7zBTWUZfL2jv57VBD+5PI9vwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zjF6QoIR8+UMVDYeEeZSswtO5hBrzvhvIWK/aa9MSYM=;
 b=ZOTN/9+FmWW1RiIhtsBem+r9HmESEfVfSM3vhgY4//S4gFOyf0vGpAuoyR+rBcRzlYUgN8fxFhsJM0U87Qjiy/LA8qYYZEuKbM8d/Xo+qCJyFNMWOe4GOXAKCsVQ0EMIDCOLuTonszvJDFFEhKijGNCmrQ6+tRcwxth8ycoSD10=
Received: from DS2PR21MB4868.namprd21.prod.outlook.com (2603:10b6:8:2b2::17)
 by DS0PR21MB6675.namprd21.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 02:17:32 +0000
Received: from DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b]) by DS2PR21MB4868.namprd21.prod.outlook.com
 ([fe80::a348:74ac:3a15:9b9b%4]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 02:17:32 +0000
From: Dexuan Cui <DECUI@microsoft.com>
To: Borislav Petkov <bp@alien8.de>
CC: "tony.luck@intel.com" <tony.luck@intel.com>, "tglx@kernel.org"
	<tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Kameron Carr
	<kameroncarr@microsoft.com>, Naman Jain <namjain@linux.microsoft.com>, Yazen
 Ghannam <yazen.ghannam@amd.com>, Naman Jain <namjain@microsoft.com>
Subject: RE: [EXTERNAL] Re: [PATCH v2] x86/mce: Report unavailable MCE support
 at informational level
Thread-Topic: [EXTERNAL] Re: [PATCH v2] x86/mce: Report unavailable MCE
 support at informational level
Thread-Index: AQHde7ojhVs88LyMTkqGwV16uOEdebdMCtuwgAANFYCAABqnwA==
Date: Fri, 4 Dec 2026 02:17:32 +0000
Message-ID:
 <DS2PR21MB4868DC484D3A283B9D18A157BF4A2@DS2PR21MB4868.namprd21.prod.outlook.com>
References: <20261119185811.565606-1-decui@microsoft.com>
 <20261124021820.GDawTz7EeTyDB6SB8G@fat_crate.local>
 <LV5PR21MB4874944AD14F3ACFE673BADABF4A2@LV5PR21MB4874.namprd21.prod.outlook.com>
 <20261204003753.GJaxILYWe-nBosYtkh@fat_crate.local>
In-Reply-To: <20261204003753.GJaxILYWe-nBosYtkh@fat_crate.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=e577308f-05bd-48a0-ac15-d71197193f5f;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-04T02:13:16Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS2PR21MB4868:EE_|DS0PR21MB6675:EE_
x-ms-publictraffictype: Email
client-request-id: fd40a877-418c-47b0-b3eb-a6374b7e0225
request-id: fc309d25-33ef-455f-6931-08df51acc111
x-ms-office365-filtering-correlation-id: fc309d25-33ef-455f-6931-08df51acc111
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|10070799003|376014|7416014|22082099003|18002099003|38070700021|7146999003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 87FbgVKzlSRENbi73b5e6TU9tWKa1QlT3682mW6x4NcFFd75TGwnlJLxWgnGtRwW4b5M2BfxHbHahvTNafeR4WzatZjnA31WVqSkjj+DKOurYUIjV/8MruVPRjFllwyNz4pldb+CDnDRaJKc0N5RnU1ZmM7OiwMN6Plq07Ad8d+E59kmXR3bR4FVJOEohIBHz9evVymeMLa6DzL8jabWT5F0VspvwnQvGpuPpUV8wqCTqQfUsdNwv5aPoyzh+JfrTCqw63Sscz/4lr8EcFowsMYGWmCHFVdHXT/xk2zauJTBGOgrVUxXxEMetfWKa/L1uC7tdaM17jKYN9sLFkIdfUrs23jioMpJW3SizQ5495TzpKrBjQwBbttaQCWDoJNPTZ2k8oDceSCfnBsv28cUC3TPlX6g7YTdtFeaDIRLPFKhxB9Qq6qWqlXySwBVEC4GlOO83cNgbuyNGVSOmi2bBBs0ZbROx9Ioc0HodbWURdXpWgV7tDwcNjE+zPBVklfzMXs38ZVUGdIhgbA1pHpsnpDBterDBft3p16/YyFUgvPcZTau7x4Af8ZJQk6yeg/HNaroiJxMCsvznCjBV7obGXrMJQ6pyvIIFoJxXs8rYQEVw/OYM/0TwjDbi0dhtOR8cVgDyro5ujFx1ajmPv2A8VsJsmGYVsqin5aJyabzqnY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(7146999003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?sZv0yYqUo71a2MBLJ9rsiHkpNdO5msIPckRZWpBetFxBrA4+NCHoLaAHCi3I?=
 =?us-ascii?Q?p+5wHQ4+k/Am3873/Rf0UnBRlHMG19W/YpezFE3X3i9UBnYI7X+rp/AzC6jK?=
 =?us-ascii?Q?8qBxa4TjY41rSfPVp75S9Rv8wDRK4OP1fqWSVh3uByPLKnHUW9aOrv6JL6U7?=
 =?us-ascii?Q?2FOlz6owC0LBIs/c5kHeCXz0QGxR5M/Y0tItm3kL6JIsmBxbQ648qn60Ubnk?=
 =?us-ascii?Q?a7QuPkNgw2oN8x6ANI076ZbtsKNIwF1UhFzaEhCpeo04MwklLh1+rvsRlk2/?=
 =?us-ascii?Q?lFHdIuTOZ3wch3+HaF1vy3WPHOnf+u2p3Q47MqPAzn1sPKX6IcyaI3fHwtpu?=
 =?us-ascii?Q?q2qLx6pMTC/JWJlpNnFfnAJ1gAxBJahIlt8aAr5F/M9RUFuKBezd1Ya+Zt29?=
 =?us-ascii?Q?CHT8lajuGOjY//wg5LnIOKjobvqK5DHmhowk5QYO/49EjU9uiLg96TiYw6vQ?=
 =?us-ascii?Q?fa1x1X8c/+Eh/lUM2GNsmdE952ErQ3zc/mwH7Mr2N+W8qdNSgPKI2drKTd4W?=
 =?us-ascii?Q?ZA/xwWQcpj9uNkBEZzesgST3zY+PHPbBRbCxg2suybV6JUonyZxbQ+QMdL20?=
 =?us-ascii?Q?SQ0LZlU0QjlewwuTOBNuphpxvUfkN8YVyfLVsgAyG+xSPaYaUWHz5uG2ml4v?=
 =?us-ascii?Q?fdj7u9zEGt118gN75cqObbv1KZn1w+F9n91tkeZFXc5NDN+2+l6mBjZPkC5x?=
 =?us-ascii?Q?KnE8B4TcBsksXg4R/imzBi0QAILuSoq4Ie4JiUoyqErtIArtZDX8rBHYHMdz?=
 =?us-ascii?Q?tfADdg42fBAPqMETD84SGAhsci++00bJrzPGuUdDhQbH64g0i0WVfNehXHIg?=
 =?us-ascii?Q?iZAl9rgFzS027FA3Ww0Sp1E3go1ZbHy4JHRXxUUWDtGNJP64yo+KkSYquwmk?=
 =?us-ascii?Q?votnjmuLiUprgasTY5+y5o/9sLosFPfbIN/vvhNxY/Jbeg/wW5TIswo5QLto?=
 =?us-ascii?Q?zQx2u+KdIET+/LEbiNxAa0rK2NAAaNeVxzjfWURf2q6RUymGzBSgQYy+sn+n?=
 =?us-ascii?Q?xiNO9JKfm/EeNgWCmx6Li5mWy+xLRgx/UfKaeIbn1pwYBE/O0PsCt66jESl2?=
 =?us-ascii?Q?M1XWhFfnvRdjlWUfA0pApmuZ4dc2BtpYFZGfa7bGUSLKGajPu167abGBHPQZ?=
 =?us-ascii?Q?cOAg13g9hkzxW02X3LHwpNFClxABSGq7eqYp48FgkdTjoicvVdr1ba6oeaKI?=
 =?us-ascii?Q?vkJiF1xF5I6SbzpwazPm4Ws/xwPIA0lZz8m2uzo6HQrO8dLFQUOl4BwJub6h?=
 =?us-ascii?Q?EMr99Wdj/Iu/5qoAU1cmHqP38wSdAaNExNbgaGcM0FTqBO/gf/BBl7JdAyMo?=
 =?us-ascii?Q?4Ow3eq+YVZIpKko2bIg/kWn11eeetcAHS0fDHwOOpzgNcrn+cj7xuTDdoKu9?=
 =?us-ascii?Q?zyjk5Noe1X3bVLJ1gs7Wr+/778JTd9e5FiIzhZ7vvLAFD/DGsIiGhgRtVXF6?=
 =?us-ascii?Q?PmwiEsgVd8Oxvq/uVYwjycID+iYG2ubQ077IrJAJr8JV8z9IRHhUw8qdFSfx?=
 =?us-ascii?Q?FR/0QSH1NGh7NnSFtqyV+20DwsF2N9fAHNxSFQOlkG4oC4mzEtzTdsel+su6?=
 =?us-ascii?Q?2i95dNci/sypy7pX18iNqevwd3Sy79qymwNVfYvAN0D1qUishqhJLM7zCvEc?=
 =?us-ascii?Q?MKDLwqM4pPqWAlkPK72Sem4POZbndSqscMHam2YsH7A9dtds8usKsvV35v4k?=
 =?us-ascii?Q?DkjSg87B8n4lsyKmT/EactwHpfKn1xi+SbzBqcrNr2dxqrl6OvY7XLEfN2FF?=
 =?us-ascii?Q?CiVIERdiIbP9iB0MFSJJzK2n+5dFvLaHqdOrUEmgPcuGBBYv5Bl/?=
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR21MB4868.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc309d25-33ef-455f-6931-08df51acc111
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:17:32.4497
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B3KcqXAEOEM7GLBuVJObdqBK6navEUI0+VVurAEAnlieIthCvjvtf1KXqSPDg7FHPZ4LzNH47mzOxg+lFIhhcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR21MB6675

> From: Borislav Petkov <bp@alien8.de>
> Sent: Thursday, December 3, 2026 4:38 PM
> ...
> Put that in your commit message. Because I have no clue why your patch
> exists.
>=20
> And drop the
>=20
> 	pr_info("MCE is unavailable\n");
>=20
> print.
>=20
> No need to say anything there - either the user knows she disabled MCE or
> machines without X86_FEATURE_MCA are outdated junk which no one uses.
> Then
> your tool won't have anything to ignore and everyone's happy.

Ok, I just posted v3 here:
https://lore.kernel.org/all/20261204021224.574793-1-decui@microsoft.com/

> But srsly, to go to that effort to patch the kernel instead of teaching y=
our
> internal tool to ignore prints, that does sound like your tool needs to b=
e
> taught to ignore prints faster.
>=20
> Because you've probably found yourself in a whack'a'mole game already and
> will
> soon realize that wagging the dog simply doesn't cut it.

Agreed.

> But ok, we can do it this one time. :)
>=20
> Thx.
>=20
> --
> Regards/Gruss,
>     Boris.

Thanks for making the exception! Please take a look at v3.

Thanks,
Dexuan

