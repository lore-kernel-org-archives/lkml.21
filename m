Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230310;
	b=b3LPBzF7r0Uo+mGcK0ALrloAyfondPEm73AZxzXdSpq8DLZOoKFSgom3/zQVh0+TBMDX
	 BnUdFtfMSuBslhv4N33f73lFxivErwEq3nskDvci/XHClQpNF+GXGM735ftvB6hpPEmxb
	 94ilFVhBbFlVecSS9aY+fheZ4AErMsZH7FdcCJcJ4Ly35HfzJp9kos9QXLPP/rr6gH2PR
	 ngNUc3XXWGou49Z4+IY3mpGc2H9l7uEyDT1utY6/3L6Sfg85HJFdGlLCHsANAZwEK+M/t
	 W15x8phPDECVdupD41JNsfZckMJuAiLTKVZX4FP3FYNrOkEgAdYD67QVShYXfqzl64w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230310;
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
	bh=Ge5NsloPANLhy0Trx90sSXjppORB6Dn9SABp7jBktlg=;
	b=3TwmHM3Yn8p0X2QKjmfVlnv+pSw9VVXT6UJWf29p+53qLl9DANlW+dh+S7LcMrrDxNcw
	 P6lM6TG0uc1Nxo2HkI+NWNHyhkcNuYLf2NWOzIa+ubzAgeisBFKxw2Yk91DAKiWn84+X2
	 XJCKQh87RC24fyJ8EpUnxQ/enyTclXaaN9bZ5cyr9nsKANiXbFWicsfAvvmp1AInW42ac
	 dnadRISsq1ZGIv7Q1fd8MgN7pFWJa1HqOKAo5WRvK1orJKB9RfT08SFtBHP4GHM+pSz7T
	 SsUlvqFLgo7ILrnNVvRpTaqH6BuQpVhI0UMLdyEsoBrmJqI0HVZW3fzGrBJtE8Pm6vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JePwFX10;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.26
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010026.outbound.protection.outlook.com [52.101.228.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41856606A31A;
	Wed,  2 Dec 2026 16:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JePwFX10
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RCoFEv2ZqIlOMXbYs3az6LgwuBAfUZppAkDAZTZ3zyJUaNwj9uZY7IpimqCaYerg6+kul8h9+TZfaERNiLdCP4j30Lgn8GkWBamzTqwgK5r8HUJ5Hxg6LaJbJcQrZqfK1XU8NBeMKfcaI1z5RHFTaLhfO4w1tHvD/gNtG1I5nwl+AHupVkUbwf/3IzO4+Fy8cqtLH9BJardbcBAK23ZhA4c3g185nLUjBApDl8+pv3xJ9SYKRGmvlmmy+n1qszmP6HKf03LDebXOIhzBJk//9oqu/cveTtL22tqwvK6+b816IAX+WjrygmXZVPLgaZS8sWO5jG6PWyPShgq5/4zpFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ge5NsloPANLhy0Trx90sSXjppORB6Dn9SABp7jBktlg=;
 b=o6bMcVWF3xxJhViGKNSkKmN0Oxe1tvyFxGJvHAgLpbQ/+qHdmLhj1DfE1NVJfPXGOFqHPC36yBF+ja7foWb00G4uGYdCQV7c1VsoMOIAm3xkJszcNB0XFCKu/FZTy+TFYfyuXRBk5rBgX0XDuQH2LvhN+psaNv29W/XawBPxRZ2x8qrJjtUN97zJ6mVzRfO0lIGXPH6Sh6bfkDDpKpxdb5VOxHcPyUP8s9G2ZDHzf6n83SsRPtwBK049ceGdL0k85a0PazMCYAVi/FjH9F1tUVkgKtpTGWCYblyankmQ4WBAqAMKY+ax0wnn89yapvyvTmqwlnEeDhdIQiVjKS3G5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ge5NsloPANLhy0Trx90sSXjppORB6Dn9SABp7jBktlg=;
 b=JePwFX10ZB4KtNde/z4SXI7nT83VUmTIBvpz5W/KhZU8MlHwOOeYGHrqnzO58MRaXRoB8wovOzwXLNGpaZZK65EWmuA0UNGbpTZEjE7vcD75o0m2fDpGzWyrYCQy92ojOe+KgioF8BHj+LAu6d4XVXDiZGGWQor14E554tu4t5M=
Received: from TY4PR01MB443929.jpnprd01.prod.outlook.com
 (2603:1096:403:707::18) by TY5PR01MB661350.jpnprd01.prod.outlook.com
 (2603:1096:403:52b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:51:45 +0000
Received: from TY4PR01MB443929.jpnprd01.prod.outlook.com
 ([fe80::82b2:2570:827b:3e2a]) by TY4PR01MB443929.jpnprd01.prod.outlook.com
 ([fe80::82b2:2570:827b:3e2a%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:51:35 +0000
From: Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: geert <geert@linux-m68k.org>, Prabhakar <prabhakar.csengg@gmail.com>
CC: "magnus.damm" <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Prabhakar
	<prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>
Subject: RE: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
Thread-Topic: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
Thread-Index: AQHdUBDk/gaOZqFoNkikKU7yeLDvPrdKUuIAgAAExhA=
Date: Wed, 2 Dec 2026 16:51:35 +0000
Message-ID:
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
In-Reply-To:
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY4PR01MB443929:EE_|TY5PR01MB661350:EE_
x-ms-office365-filtering-correlation-id: b2a7f92c-6afd-4181-3f24-08df509486e3
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|38070700021|10067099003|56012099006|261028144727099003|261022115727099003|261022105027099003|261021135927099003|261026121527099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 AIll2xyfBLO7lH1E7nTQRNu5UYbcAP3/HnADj8HgsQL8AFdrSt6emLxwelvYDD6cNCn5pDG3+Ky3PhX7gfdmfmQozjQxbl1eP9sFkbxAc3lEmrP3q3ZD++6Ps0HofNQlpt6TolyYedRtjQodYQfiUwEyywKhVKLacx7fJSRM4Zn28keTYGNRVeeyxEdAdmdAETnOWfO9wagGL/gqq+0eelFg5B/zzGfgiM8ojMMJa0RhwmZuij4KCGuWi5veOk5YnCWsflsPIhSnA/X61Vs4eNlyYVVaxS9AOWT1OEauA7jazrMmkuCLaRfIqXOXnW+PreGGHXnkyBehu1utcNbM1sva/Oj4iI0/CHe5Ml9hKXvnHyzAvyCf1XW3ac8JSrVFOjO9DV7ssNTtb6OqLlesu3FT/AX22Icv3S4YWK8E/PHY2ag2KGrb6THWk88LXoBJaL6UQtcvBAr8JP0mHj3sHf4Qi1Z+3XBUNabqPGK1/Lvj0I/W8Gfcou9GjpC7ht17qQl5lz5Blpw61CtX/O8Fs60NTZwho9RgIKmgwvl09fejc6VdsaM5D8Vywa50cWc4bOwctZ8lbjOHbEUUe/bqngoyAccddTr2tORGBbPkg4xJv+bl9zFD4qzjL8KequXlsabRsAOnicq8UdkEU23wglB0rga5OpIgMVOYPTGqxdHUvxbDYACUR6z2vmumtvhjQPLdk9lnInWzwwPXXFYgblESGrTGNmfPzRVXsMiMXaQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY4PR01MB443929.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022115727099003)(261022105027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?emh3OXVDbGhkS0NrRDd3cjlZUThURmEvQzNJWFNtdUY2ZDNMa0pvYUMrYXpp?=
 =?utf-8?B?ZFY5M2F4U045WGdMRlJ0VUZ3RkdNV2hDY3VlSTRQTmF3ZlJoODg3Z0pNTDFh?=
 =?utf-8?B?TmNPMWQ2U0tZaGNTOGxlbm0zSDRtY2JDOEtsV0VNaHJsRHV3WFRoMGk0VnpG?=
 =?utf-8?B?NmxXUHFHSjZzSXF5MTc2WW9pVTNsTmtTNWsvTEp3VXUrMXBMSlN4Skc3aXBz?=
 =?utf-8?B?dk5tdHNRTjhnTzlGMi9GMHNoTkFHTG5vR2JKa3lOM1ZORlpMc0tkT1ZUSlpZ?=
 =?utf-8?B?L0FOZjJZWHhRVmZHQndxMlhNUHZ0WHAva1JKZ1NpSjJaM0pNNC9vM2Zlbnc1?=
 =?utf-8?B?UEhXSjMyZXhINE4yNG01UHpkTnE3TWUvMmdxSVZkVnRpdWdYWTRuMjhWaUlx?=
 =?utf-8?B?VTFYRWlZcVNETSsycXBwYXg3cnZPVVI5MHQzMnBpYVhOZkNlYmRPYlQvTmhG?=
 =?utf-8?B?NW1OdndxbnJONDEwRjR0c0M3bCtZYTZtUmRnTWFVRkNMQkRqdllVdnQvWWxl?=
 =?utf-8?B?SjVSUW42ZkNRcHV5bjhSeVJOTFZsVG9jM3htOW43MXcyUFdMN3o0Mkh4YzB2?=
 =?utf-8?B?MnVEZFp4K0VzTGZ6UkUvRzZMRlJ2Z2hMbnRiUHkzSGIvSGtoR2FLZmxmci9n?=
 =?utf-8?B?cHhENk5vazBFNjJVbHFKZUNodm5xcDVTODZwaUdPMUliNjVsNFF2alRZV1lL?=
 =?utf-8?B?a1FOMklucWZCZWE1cGdKSm96TkFpdkZKMTIwNFZ1QTFhVFpYUUJGWFpBdFFV?=
 =?utf-8?B?L0V4TnB0dzZiazBJQWp3SVI0MyswMnM0MnVGTFI3RklqV2d2bjVFSnVRTnFH?=
 =?utf-8?B?eWZsbTNnL3BFOWNNTm5MVUlVMWxCWUR1V01HcDJ0MzZsWS9SbjlmQ3pCMlN1?=
 =?utf-8?B?Kys2eGkxaklKbXdzU0JxKzREd0JiR3REWWtmMFg4L3hWblZZb3Vzc2gvdk5Q?=
 =?utf-8?B?YTViOXpqNnJZdGZHazVFZHZBVHBTN1UwN0ZqSmdaWTRLM3VHRlk0eld5VXpk?=
 =?utf-8?B?aW01cUErS3dQM3BaTmVSU1lHYUtuaHRyVzhzNUszWlJUVXN0Wm90ZG5jNFEy?=
 =?utf-8?B?UHhLQnlta2lBdVk1WFFkdkMyN2J3bm1LZGJRcjlRVDJHYlFWNTdFSzg5Wm1z?=
 =?utf-8?B?VjAxU2daVSs4NXg4a3d2NGI0bjZLRGJQWlo0OUlDTGpiN2tyTDlieUp4a0pW?=
 =?utf-8?B?MG4wTDNNU01sNm1YL2I4VlNmVm1zZ2hIUDBzQTZ6eWpTUDZ0ek5pcVVBNnZt?=
 =?utf-8?B?R0hpamwwOGZnUWQ2Zjc4aktjSWZLUCtEM3VDdHZNRENBYjk5M1h0dHgwUndj?=
 =?utf-8?B?SkpORUJISWg2ejBEb0hxR3crNU5OM2REaERuQkx2QlhOYkZZKzFpK2VDSW9y?=
 =?utf-8?B?Ulk1aExwODdCYjFpd2QrbVZtOWlvMlBkc0NzV3VuTzJUTUVrNEtXaGhjSHlK?=
 =?utf-8?B?QlZzSEZHVGY3TXdWekdQZnpUNWdRaWc1WVMycjFaeTYxTURzaG1ZZGxIQWNS?=
 =?utf-8?B?SDB5aDJVNWwzNmpSRlRxdDlETlFGWkVnUkxSbEdqbEt6VXhUR055V1VrSWtM?=
 =?utf-8?B?eExMSU5SVmFYa25TY2JHOEtYOGdramlWWThyVVdRS25OeGJtOFJMSHRhWTJL?=
 =?utf-8?B?ZHRzM0RkdkVObVJMTldVT1kyWEY0bSt3dW5sdm1CV2g5RGg1RFJuSExRd0dn?=
 =?utf-8?B?NzlMQ2lBQmxCNXhGOE9TTG52UVJqUCtuc3k1V0NHbkpab2ZtaHZjblBlcG1z?=
 =?utf-8?B?MTdFelZBSmZkZC9QN3IyZ2djTTJNMkZmWTNUbkc2RUE5MXdmSHhtMzZhU0pl?=
 =?utf-8?B?cEFNekdwcUhlMUtiUjJvNkIyejZldm5JTDBReWVub0FxY24yV2lDOEU2UnB5?=
 =?utf-8?B?cnVLQmlUYitXdktxRkRPRzZaYzZSaGRCbEQ1YXJoWVdtL3QzUDNhMXh3c3Er?=
 =?utf-8?B?VHZ1SzBBMFpKK2tNbEZrNkQvaGJDYjBTamZDd0huOHJZand2bXlHZHBMYVhw?=
 =?utf-8?B?Z3VKSXdaZ3Nqa2VWM0hiSFhxZ05uKzFhR3RJY1ZUSzN6YjFIWERKVVlpd0pM?=
 =?utf-8?B?cDNtSGNHVWw5U3gyOVdTZUN0RmxQeUZVWi9uaStvaXNRSm5DbEJEVHdpcUVL?=
 =?utf-8?B?WHA4QUU4TjduS0h4QmdScjdyR2JPb2p2YTBxRG5FVnZIcWlJMGM2eFMrL1ZM?=
 =?utf-8?B?cFFnK0VHdUd0Z1BlRmVMNGZnVmc4RWpEMEhGeCtKRUZRRmpJMERxSGkwK21L?=
 =?utf-8?B?bXlqV1RBQVFxMGdYVVAyVzNFcitTbFl3TTkxdFo3VmFoMVcxYXpTZnJES1FT?=
 =?utf-8?B?RXVFSGY4WDczc2lLUWcrL1R1d21Ob1AweFgzOGUzd0xhcExzc1hEVjZvS3Rv?=
 =?utf-8?Q?X5bEYuBBE/NwgqYvkORgvwU5V3vz+8fBwYBYG?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB443929.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2a7f92c-6afd-4181-3f24-08df509486e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:51:35.8032
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rx/mGFteFVHB0DZYLORE3QN+qh2/1blHVZzHnE+GJl3MhG7PFG4V166zkVot2v1Ll/fW9VH24dRhCABdpyXOmyp8GhLAxSNCe/8+H/ieystifUI5yXi73zbFQ6UYca7g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB661350

SGkgR2VlcnQsDQoNClRoYW5rIHlvdSBmb3IgdGhlIHJldmlldy4NCg0KPiBGcm9tOiBHZWVydCBV
eXR0ZXJob2V2ZW4gPGdlZXJ0QGxpbnV4LW02OGsub3JnPg0KPiBTZW50OiAwMiBEZWNlbWJlciAy
MDI2IDE2OjI0DQo+IFRvOiBQcmFiaGFrYXIgPHByYWJoYWthci5jc2VuZ2dAZ21haWwuY29tPg0K
PiBDYzogbWFnbnVzLmRhbW0gPG1hZ251cy5kYW1tQGdtYWlsLmNvbT47IFJvYiBIZXJyaW5nIDxy
b2JoQGtlcm5lbC5vcmc+Ow0KPiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprK2R0QGtlcm5lbC5v
cmc+OyBDb25vciBEb29sZXkNCj4gPGNvbm9yK2R0QGtlcm5lbC5vcmc+OyBDb3NtaW4tR2Ficmll
bCBUYW5pc2xhdiA8Y29zbWluLQ0KPiBnYWJyaWVsLnRhbmlzbGF2LnhhQHJlbmVzYXMuY29tPjsg
bGludXgtcmVuZXNhcy1zb2NAdmdlci5rZXJuZWwub3JnOw0KPiBkZXZpY2V0cmVlQHZnZXIua2Vy
bmVsLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZzsgUHJhYmhha2FyDQo+IDxwcmFi
aGFrYXIuY3NlbmdnK3JlbmVzYXNAZ21haWwuY29tPjsgQmlqdSBEYXMNCj4gPGJpanUuZGFzLmp6
QGJwLnJlbmVzYXMuY29tPjsgRmFicml6aW8gQ2FzdHJvDQo+IDxmYWJyaXppby5jYXN0cm8uanpA
cmVuZXNhcy5jb20+OyBQcmFiaGFrYXIgTWFoYWRldiBMYWQNCj4gPHByYWJoYWthci5tYWhhZGV2
LWxhZC5yakBicC5yZW5lc2FzLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCAyLzRdIGFybTY0
OiBkdHM6IHJlbmVzYXM6IHI5YTA5ZzA1NjogQWRkIEFEQyBub2Rlcw0KPiANCj4gSGkgUHJhYmhh
a2FyLA0KPiANCj4gT24gVHVlLCAyOSBTZXB0IDIwMjYgYXQgMTQ6NDgsIFByYWJoYWthciA8cHJh
Ymhha2FyLmNzZW5nZ0BnbWFpbC5jb20+DQo+IHdyb3RlOg0KPiA+IEZyb206IExhZCBQcmFiaGFr
YXIgPHByYWJoYWthci5tYWhhZGV2LWxhZC5yakBicC5yZW5lc2FzLmNvbT4NCj4gPg0KPiA+IEFk
ZCB0aGUgdGhyZWUgQURDIGRldmljZSBub2RlcyB0byB0aGUgUlovVjJOIFNvQyBEVFNJLg0KPiA+
DQo+ID4gU2lnbmVkLW9mZi1ieTogTGFkIFByYWJoYWthciA8cHJhYmhha2FyLm1haGFkZXYtbGFk
LnJqQGJwLnJlbmVzYXMuY29tPg0KPiANCj4gVGhhbmtzIGZvciB5b3VyIHBhdGNoIQ0KPiANCj4g
PiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3JlbmVzYXMvcjlhMDlnMDU2LmR0c2kNCj4gPiAr
KysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3JlbmVzYXMvcjlhMDlnMDU2LmR0c2kNCj4gPiBAQCAt
NjI2LDYgKzYyNiwxNTAgQEAgd2R0MTogd2F0Y2hkb2dAMTQ0MDAwMDAgew0KPiA+ICAgICAgICAg
ICAgICAgICAgICAgICAgIHN0YXR1cyA9ICJkaXNhYmxlZCI7DQo+ID4gICAgICAgICAgICAgICAg
IH07DQo+ID4NCj4gPiArICAgICAgICAgICAgICAgYWRjMDogYWRjQDExYzAwMDAwIHsNCj4gDQo+
IFBsZWFzZSBwcmVzZXJ2ZSBzb3J0IG9yZGVyLg0KPiANCkkgd2lsbCBmaXggdGhhdCBhbmQgc2Vu
ZCBhIHYyIChhbG9uZyB3aXRoIHBhdGNoICM0KQ0KDQo+ID4gKyAgICAgICAgICAgICAgIGFkYzE6
IGFkY0AxMWMwMjgwMCB7DQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgY29tcGF0aWJsZSA9
ICJyZW5lc2FzLHI5YTA5ZzA1Ni1hZGMiLA0KPiA+ICsgInJlbmVzYXMscjlhMDlnMDU3LWFkYyI7
DQo+IA0KPiA+ICsgICAgICAgICAgICAgICAgICAgICAgIGRtYXMgPSA8JmRtYWMwIDB4MjViNT4s
IDwmZG1hYzEgMHgyNWI1PiwgPCZkbWFjMg0KPiAweDI1YjU+LA0KPiA+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICA8JmRtYWMzIDB4MjViNT4sIDwmZG1hYzQgMHgyNWI1PjsNCj4gDQo+
IA0KPiA+ICsgICAgICAgICAgICAgICBhZGMyOiBhZGNAMTFjMDJjMDAgew0KPiANCj4gPiArICAg
ICAgICAgICAgICAgICAgICAgICBkbWFzID0gPCZkbWFjMCAweDI1YmE+LCA8JmRtYWMxIDB4MjVi
YT4sIDwmZG1hYzINCj4gMHgyNWJhPiwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgPCZkbWFjMyAweDI1YmE+LCA8JmRtYWM0IDB4MjViYT47DQo+IA0KPiBJIGNhbid0IGZpbmQg
dGhlIE1JRC9SSUQgdmFsdWVzIGZvciB0aGUgc2Vjb25kIGFuZCB0aGlyZCBpbnN0YW5jZS4NCj4g
TGFyZ2VzdCBEa1JRX1NFTG4gdmFsdWUgZG9jdW1lbnRlZCBpbiBUYWJsZSA0LjctMjIgKCJETUEg
VHJhbnNmZXIgUmVxdWVzdA0KPiBEZXRlY3Rpb24gT3BlcmF0aW9uIFNldHRpbmcgVGFibGUiKSBp
cyAweDFiND8NCj4gDQpUaGlzIGluZm8gaXMgbWlzc2luZyBpbiB0aGUgY3VycmVudCBIVyBtYW51
YWwgdGhlIG5leHQgdXBkYXRlZCBtYW51YWwNCnNob3VsZCBoYXZlIHRoZSB1cGRhdGVkIGluZm8u
IEkgZ290IHRoZSBiZWxvdyBpbmZvIGZyb20gSFcgdGVhbVswXQ0KDQpbMF0gaHR0cHM6Ly9naXRo
dWIuY29tL3ByYWJoYWthcmxhZC9pbWcvYmxvYi9tYWluL2FkYy1kbWFjLnBuZw0KDQpDaGVlcnMs
DQpQcmFiaGFrYXINCg0KPiBUaGUgcmVzdCBMR1RNIHRvIG1lLg0KPiANCj4gR3J7b2V0amUsZWV0
aW5nfXMsDQo+IA0KPiAgICAgICAgICAgICAgICAgICAgICAgICBHZWVydA0KPiANCj4gLS0NCj4g
R2VlcnQgVXl0dGVyaG9ldmVuIC0tIFRoZXJlJ3MgbG90cyBvZiBMaW51eCBiZXlvbmQgaWEzMiAt
LSBnZWVydEBsaW51eC0NCj4gbTY4ay5vcmcNCj4gDQo+IEluIHBlcnNvbmFsIGNvbnZlcnNhdGlv
bnMgd2l0aCB0ZWNobmljYWwgcGVvcGxlLCBJIGNhbGwgbXlzZWxmIGEgaGFja2VyLg0KPiBCdXQg
d2hlbiBJJ20gdGFsa2luZyB0byBqb3VybmFsaXN0cyBJIGp1c3Qgc2F5ICJwcm9ncmFtbWVyIiBv
ciBzb21ldGhpbmcNCj4gbGlrZSB0aGF0Lg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIC0tIExpbnVzIFRvcnZhbGRzDQo=
