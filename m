Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796484751;
	b=SHf+CstU+v3mSeMa7SMItflQoyT7SQO7LEgZZHIcAEClGGJ39Oi4COih7quE7kE4torV
	 OL7+l+pCPMGE4Dfs6u8g6tieOhXXs6BWDCvm8+wpKXSm0XQ9BM2d0t1k32L748mk5DggD
	 QqPzEUELuJ4aPLxr0pxwmTDdUFFahyWGNVA/uQzKeSQ7LlIews7KXpPC/Bp6enL4LCt7u
	 Fp3CbysLgEG6Lh/ru+fJWna2vvcpUqYkutK14umRlnJxULRwihwVoz4DSab/bIWPJ9bKn
	 kZhVqCyPpgcMv+90hoZZz1/F6jJlACLCPnJnwoBucGizgACsJ1Z0h8xk8FHDh8tFUpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484751;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=tA3MTILKYapj3+A7Dg9qE0UKkOQhx8FBCgR8EWsZ3cc=;
	b=izaCPsqpbkjtHrvxc8fB9E5Sp5VkoJCCRVMbv7eVSwy5qJjBXQb+TmR8l3fq2FlTc6Gf
	 EiEsUulIV0Yxi8mM7/3zHTxRrodWHeqph601eZaZL3QAz+x8Ni/MnKGBEpFk3oy+tyFI7
	 9JmsWtFGrLWsA6fzt5uaqUd6pMV4aO/9slFoOvonjdWenTpWLIt2Y67O8FW7A58kLuMkR
	 fl/WnqTNmPDKmKIZ4GWI87dztRxpXU1wVCXHGzGH7oa4y9MN4q5/EyWSrCs0Z9fFujvlR
	 yEaa2LyPuC2kOLN8L62CFhr0dUlp80a0k81wH2N+E+19QojwK9wrhtg7HyLGT692MNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fazCD5Ik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.45
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010045.outbound.protection.outlook.com [40.93.198.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA69606A322;
	Sat,  5 Dec 2026 15:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fazCD5Ik
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rzvdxn8Xw+Ko0OnZ0ybduwG2ark3KZSjErpb+vEivyLrpKPvECd9HxS2pTg1ZqpkDDntdbvEbOa3TIUOxOiffJhchXZJ9axU9JQLBVK0sCw3i6ltZMnG5rUgdSpEXFs8fFeauSKW3zJ7unTOG7CgmSr7abHofuPYPjZL6BLc7h44wysIHGla7CnVjqxgzrF2mdAA+odMPdNMcTbTE2vY2cDvuBZ8v+tdFiAnXMUTZmteBKmwO8F5c1ZaUAJCXRMjPE7zHLcK9ZCEXbq1tXEYyCVGS2Z5429mPiGOwChh0RgfiiloEpsGdQ+7+VqvcZ8Tyxo2t8Wrp0o9NW2Pb5ETXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tA3MTILKYapj3+A7Dg9qE0UKkOQhx8FBCgR8EWsZ3cc=;
 b=kvwVoJFPpXlsTugOXerEjYVsexFT4cGuzNbi2zX0yBodJ3EEkHBfk6i8xeoK4TeSed7Yc+G1NQQsv35YQj4pXJXRg5R8r9bS5m+4KAN2gPxJcw6adCNJEz/TaRLd5E16zS5UiaOMrurt7vpx321sG6/iFPIIi35ktclslEV8Lj8BtKQGg1tbI1JWOLmfeHs3feSnoUjsyWSGlhi8JOrRiUmA02qC7EoSjYbZ4jw/MtZZCqO0p5eb7ow9c8E1JNZs2cdiOGGaWFqODNfmiMNt1U0/AGSJYBZA3/38/3IsR3AUW7BFXBS8QN2Oqt8XNniyUV7JTcdcxgLCnMmi/hRG3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tA3MTILKYapj3+A7Dg9qE0UKkOQhx8FBCgR8EWsZ3cc=;
 b=fazCD5Ik+PT5tk66oD5Z14eQbjRb37jrwZvAFt2tOtsFjVz2REYTO8Ia85TMsWx3QRCXUkj4c3Xy4xDHWFXN47Rb97wHUoCKhC78w5rIFZ5MmMH3LqpSNJdK66iSc7R4HYVmTDdpw1iMLcnvxIs+2gqdClDMUvAV0bt0OSHV8zTqODMZRUlF5hF/oXnrp+oaZwPUrjg+xE/qdSwJH13ImA/PIQzE20+IgQw7MBPHGiDxbEiLpDVrPz4WdeuMnN+2yVJXWykxBcw6MizJhYVCe4Mky12s2xnNyzeGjsrLuN8rSJjuOWTOZZfG17ZO5zH2GY1GTWoS2aqiEfUzm/tVwQ==
Received: from CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 by IA0PR12MB8226.namprd12.prod.outlook.com (2603:10b6:208:403::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 15:32:24 +0000
Received: from CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc]) by CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc%4]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 15:32:24 +0000
From: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"tony.luck@intel.com" <tony.luck@intel.com>, "x86@kernel.org"
	<x86@kernel.org>
Subject: RE: [PATCH 0/4] EDAC/amd64: Add support for Family 1Ah Models 58h-5Fh
 and C8h-CFh
Thread-Topic: [PATCH 0/4] EDAC/amd64: Add support for Family 1Ah Models
 58h-5Fh and C8h-CFh
Thread-Index: AQHdhAzVQmIqRXG0BUmhR8xZhBdFNLdOky7Q
Date: Sat, 5 Dec 2026 15:32:24 +0000
Message-ID:
 <CY8PR12MB7290E8DACE007734576D2A8BD1492@CY8PR12MB7290.namprd12.prod.outlook.com>
References: <20261204162933.372518-1-yazen.ghannam@amd.com>
In-Reply-To: <20261204162933.372518-1-yazen.ghannam@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7290:EE_|IA0PR12MB8226:EE_
x-ms-office365-filtering-correlation-id: a5c399f8-4922-4ec8-a1cd-08df52e4f629
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|38070700021|261102123227099003|56012099006|10067099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 uBPJm7dYXepyqwcLMJR6medWTybCCSo6dOV+AG1Pp3i2dGpnzHNCwAgXhcZaht4UvyHA6Zmdweb7EAwsD6d22NqhyDUie6ZJCs7kFWoGSvvSttR4D+CjS4tBaArtQhH/VH1EKK142T3UZlr9K2bCEHRmTF/TIj+j+8wqMMRg4iKbd7IaFWdRXJJJ/o37SUH6yPgb7p2BVkA48pfwpe/vqd4YCbySII43xW4Pn90IjsKYvLdoHoFxDruKR4gSvwXoVA5kHzVtlyPVjf5N7cqT6q4U6xNKX+aTErwcMK88i256PU0XKN2561Z7CMkA4RyG5g+tnksoas5u4fmvB4S2xLZLDBbVd8/aJSxh/uuWp6CCvfKWCroUE/dTHQfZzO+eB2iC2cJNEBe3Yoo0vmgL7uicQhO9d1VrGCY4Vv46j8jlvOq/JMR84+ZRp1/c87Zdqgrd5bC0ZmYHXzmwBVUSmUjnZarbc9ulQNr1J3KYW8M+21ISFex4o09S0Ljz9c5biDA/1FZmsuGtFCxe6gKQB3dVkCIBrL7JCDD5PSj3h7oncdKBQkeEFyhEdFFMpc5zTCGZKHl2q6VGbGlFAJIQ8X56fiN0jJDDGSRPoH13V8vpCgaU4zzGZuObQ3dJUArKffGe6wFQQZRpq8gPm3v2EJBvYL6qRSxO0RQBtTSFX0mn9U6xilqmBi9qIppLz0pyZ06Sw6eM1LogD9+R+WtfuXuSyrVDTKnJncOnuDv03G8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7290.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(38070700021)(261102123227099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?+27+oDVaOLEgZQWA/7TsudTE1f2dOY68YO7AjSjSGI4VWvfhYaFw1WwWpI4K?=
 =?us-ascii?Q?VzMa2V7D4rDlv38bo0Vb0rOmdREJzJC0QiMprwp7hWQnvilD8kTA5jc7GRZJ?=
 =?us-ascii?Q?VStwxHPrCH8fTrNbOkiC+YkfFh6+d9Uu3456ZRAtIiHSWAMeMyF6jbFAsf/G?=
 =?us-ascii?Q?11xF+5A4pMi4IXuQJH1p380QIkIc9ofhzu6O/Yp8iiyvRkL+PnRqLAzp2VrK?=
 =?us-ascii?Q?LSdJGkmDbY3brwIHPR3J0D7skiSY77lMcQ5SxNbft4H4d39wy2JZAqL0Qi+l?=
 =?us-ascii?Q?r5XwWy8pfPGEnuc9lN6UYMm85TnXmAKFAPNScZeG+3hDdXGCxy28c37ll4Fr?=
 =?us-ascii?Q?kjpd62wtZPq5DdjNkN0ULiTYj7BEAlZ3h42tlnwKuoEj7d9+PlbneDE+dqSB?=
 =?us-ascii?Q?SfGCw1uhWc7ce/SvynA215mQqGtoDaDxNSn1ysENbuHZ0qU8qfYS5HLlyMfR?=
 =?us-ascii?Q?DZaszYR9IqkR6igYW9rIY/SwPlsiX9WOGxnTLUjpW2YgE8nhOl1NiFdcqFef?=
 =?us-ascii?Q?8BrjkaKNquM+CgnUNT2ZFQYxOzHJOnT478xtl1B99mol9gfrZGKyuftBNJn6?=
 =?us-ascii?Q?YAhO6+gNOyvcMHHOXcPGneiLxBvp0GrMYX07R7jwdH3JXV+KcgEWoAFe3snr?=
 =?us-ascii?Q?m448KDBkqJYRH1w6tnbRRbRgDtxMsG0QnRe1Kcha1nefA86e/tYqfRbUJojh?=
 =?us-ascii?Q?5uy2cgTbsjrmrA79zJtRuLS9jTTyCrxQbDIKCT4SG9xOjkX8i9yPUKwqKEyf?=
 =?us-ascii?Q?KsjlBhGjNK8sGkfm3j0npO3dCTZxcT+pSAQA+0eAsguwb1V09CCH/58zm6qN?=
 =?us-ascii?Q?D4doGtkbkha0kWPY3GIpcUu7+1lkCrYPBfWElwhsYKFDFAWOYsqaSAFY4rZl?=
 =?us-ascii?Q?s4iEBBfMiURxjks1hzaEF8vfMl4Ssq73NiEDiVxWw0d7dc4P2WZ8rbgoSykr?=
 =?us-ascii?Q?aD0BBYa9HRRWyCwcsPry/lP6pKuc1QYLWhlYLD7lQWPXayAme0uuOZ8MgpqL?=
 =?us-ascii?Q?lHftUjJVddHrBnUpvo0aSCUDfu2EbS/vTJpIXnzSNewLyhbuUDPKRZ2RiXMP?=
 =?us-ascii?Q?ii+Tl3nBx494TLNFm8eFiXfNcLrKC1Rom16XcnC3RupMyzfdSKbxtFo0fp6x?=
 =?us-ascii?Q?IhquRbBz92zbjfswALgRmSrDBFY8jnyj3/8EodFCOf3/zM9lNDmfp8qJAORP?=
 =?us-ascii?Q?onasJBD8zswLvx/ZcWxrwYO8fwVqLcWpu43DjQ5aoANdGEF0JVKlPP/ERtOs?=
 =?us-ascii?Q?I9Wjz8hssvto5746Ti6z8G3J2B3xXARLOzIwQhOLI413znaJOmmlp10ixQMU?=
 =?us-ascii?Q?arrX2kEDFODUhpjCsCdH254RsfeMdLMIZe9cOGZ5WABmcjStkrRvCKv8Q/Mx?=
 =?us-ascii?Q?A/+H/kNVSIQbXuGxg52gGu8HJqRYWecsI/t2FD7/v0Q5jd6tQKD0gj5U7Li4?=
 =?us-ascii?Q?IBY3RCfE9zE2I/pZzieBehIyVoavpekRtowPQ7N0X4oz/VcgUQvdSyGzKeYE?=
 =?us-ascii?Q?8kLDDInVhHnXu1nx64PpoGQi9gpYuAzsEiza5XBV4E0G49ehUaTa2Vsgh7Kp?=
 =?us-ascii?Q?K6CKY9tdCGfAL3fab4GxCgnVs4O3xkEAWZ8pF0kB3dKRoUhoTw8xyGrPLr/9?=
 =?us-ascii?Q?dIQ4qpOg78p1UbScZIZ2QbeQjuFMKusuXpqxDHvU+oEIQhmboWDoqbw5JZuo?=
 =?us-ascii?Q?4IiFiXlHWBhSjrC53L8dQW7LiI6oVDetlR/Cv/8YAyi1seER?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7290.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5c399f8-4922-4ec8-a1cd-08df52e4f629
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 15:32:24.5216
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8mT3LXhaCwU3a+KyNi/GLOEus6iXaloXPHkG6+08OerUA8+1SUy1QZlZUsJoT6+sfcVBqfU72xt3dk5q+Jm8ow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8226

> From: Yazen Ghannam <yazen.ghannam@amd.com>
> Sent: Saturday, December 5, 2026 12:29 AM
> To: linux-edac@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org; tony.luck@intel.com; x86@kernel.org
> Subject: [PATCH 0/4] EDAC/amd64: Add support for Family 1Ah Models 58h-5F=
h
> and C8h-CFh
>=20
>=20
> Hi all,
>=20
> This set includes a couple of fixes and updates. Also, it adds support fo=
r another
> AMD model group to the AMD64 EDAC module. This group is the first with a =
major
> layout difference for SMN addresses that future systems will also use.
>=20
> Thanks,
> Yazen
>=20
> Patch 1 adds the missing LPDDR5 string to edac_mem_types[].
>=20
> Patch 2 adds LPDDR5 memory type detection. This also applies to existing =
systems
> with the newer register offsets.
>=20
> Patch 3 adds the models and reworks how the UMC SMN address and channel
> number are derived.
>=20
> Patch 4 recognizes a new SSBDCI McaType found on these systems.
>=20
> Tested on a Family 1Ah Model 58h system. The driver loads on both nodes a=
nd
> reports LPDDR5 on all UMCs. Software (mce-inject) and hardware-injected D=
RAM
> ECC errors decode to the expected memory controller and channel on every =
UMC.
>=20
> An LLM coding assistant was used during development. It drafted parts of =
the UMC
> address and channel decode changes, wrote test scripts, reviewed the code=
 against
> the hardware documentation, and edited the commit messages. All changes w=
ere
> reviewed and tested by the author.
>=20
> Yazen Ghannam (4):
>   EDAC/mc: Add missing LPDDR5 entry to edac_mem_types[]
>   EDAC/amd64: Detect LPDDR5 memory
>   EDAC/amd64: Add support for Family 1Ah Models 58h-5Fh and C8h-CFh
>   x86/MCE/AMD: Add new SSBDCI McaType
>=20
>  arch/x86/kernel/cpu/mce/amd.c |  1 +
>  drivers/edac/amd64_edac.c     | 59 ++++++++++++++++++++++++-----------
>  drivers/edac/amd64_edac.h     | 21 +++++++++++--
>  drivers/edac/edac_mc.c        |  1 +
>  4 files changed, 62 insertions(+), 20 deletions(-)
>=20

LGTM. Thanks.

   Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>
