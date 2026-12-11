Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962245;
	b=tJ+pMj2Ir3lWMMkJiUwjeD1WoNFYvOx2Dku1PR4+XXFF2NF7HM2OXIvFhEiHTHpxrWSB
	 NV7wxkJAQ97eQpql/lydmkT0VdbI1kt9gu/P2QMNAkHNLTYNHFtzEcX7n9sRhVm/bLcEU
	 nu4Beej0af6Hiw1RpnLYZIZPqapyCCg8zqXM+p+LMWfm8GmnrqyDEz/IUqHjCWRiJ8Nfr
	 4Ica/gYJhnM0tS6HTe9iedZAHOepzjUpLGYbCmIjhEoC5lMiZKtGb8m8Ot3a+zrohwzGE
	 g0TIqBiHp2bGhs8XWZVfwO0G6Kpde5UFSjkCYnMTHdEUtSsbrhQiDMA2VTwnAfamlLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962245;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=xxbRG8O1RZUl/3ylqxc5JtOxfXugDCLStlwHCV2X4G4=;
	b=gNnNDw01hIfKgDMz2ARXxAeylC/8QYTUj0VSGKGYSksF5wrzWYXixUHCuvEoqFPO3Q02
	 EtvW+lcwX8q7kmUGUvh6eqn6sg18vnzNgvSX5DrntkSLfCj1b8NZqzmIDn1ucQEWF4lEg
	 jEPMd3zTFCYioDQWqkOnietDL7/sBTMCB5FL+/IUmd2HiTdok3chB/dyVT8QIRxytgCwa
	 vCsv8RTxEnvwDLv0vpmPzYkIEj4Kg9bAZ1it5EZcMzr7/9F6bDGM2hkxbjDgGZ2H0HeLU
	 nPcku73PRjBRRb8AdX2aK4OupThia+DiPtf6kqA7Mb0G6OJC49CuEA/gn9/2KyogxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=eCFIedrq;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C264D606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C264D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=eCFIedrq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796962244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xxbRG8O1RZUl/3ylqxc5JtOxfXugDCLStlwHCV2X4G4=;
	b=eCFIedrqLgXaB1n+NrTbptffv2xqFEn6Akk/5uvigcSZBx5uhpGJ4Z6l7nw94cTDUNwsaM
	KvoEOTjQW2+2f3zk56qqfcMRRMap80+p8E2K18s1HrT1rsMF5qC7bSfEBP0F45I6DrN7m1
	YUab0STcCvUn120lAuK+wA1sUB0Im7VXmSoVEwk3oeoSxek7EQqyGzPpZBaIiFfXOhSYH6
	noZp3fjgR14JLR7qEWGZMcfrJMqSnIhTS6Me0uN+/zHhmrGTtW2oH3AWL3KR+Ktf2RMf7U
	DKyp0xZWJBQ+ujy8egboVb+F5d1zspLDH+CeXoHgoTww0u2yAAaEPDW8NX70KQ==
X-MC-Rep: binary re single
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012032.outbound.protection.outlook.com [52.101.48.32])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-25--JenCIElN4235owOk0p7cQ-2; Fri,
 11 Dec 2026 04:10:38 +0000
X-MC-Unique: -JenCIElN4235owOk0p7cQ-2
X-Mimecast-MFC-AGG-ID: -JenCIElN4235owOk0p7cQ_1796962232
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by IA0PR02MB9918.namprd02.prod.outlook.com (2603:10b6:208:488::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 04:10:30 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 04:10:30 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: Willem de Bruijn <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "parthiban.veerasooran@microchip.com"
	<parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>,
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "rdunlap@infradead.org" <rdunlap@infradead.org>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch"
	<andrew@lunn.ch>, "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "piergiorgio.beruto@gmail.com"
	<piergiorgio.beruto@gmail.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "jerry.ray@microchip.com"
	<jerry.ray@microchip.com>, "ciprian.regus@analog.com"
	<ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Topic: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Index: AQHdgoP75UdlzXV9IkyxPsP7M6ZhOrdLl3KAgAAL+/CAC4SrgIAAGM9Q
Date: Fri, 11 Dec 2026 04:10:30 +0000
Message-ID: <CH0PR02MB7867340B2D16A419CDBA015483532@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261202-s2500-mac-phy-support-v13-15-a2908fad2693@onsemi.com>
 <179631999583.3146.12032673410320909910@kernel.org>
 <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
 <willemb.1aa76eaa374e4@google.com>
In-Reply-To: <willemb.1aa76eaa374e4@google.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|IA0PR02MB9918:EE_
x-ms-office365-filtering-correlation-id: 53e9957b-1ee9-461d-a815-08df573cb1d7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|10067099003|38070700021|56012099006|261026140227099003|261021135927099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|11063799006|4143699003
x-microsoft-antispam-message-info: eNy9bUofnYOODdrcPQ4wdsUXIRavhD5syE9NveVG/KbT+ggKLz/fn1veuhL0hsOE5hj85oTkKOA3bgR2ajagPWXPhgA9ftlaAb8FGUIsRlxuo38v/DSK07uY5ZDyoPpxDrXjWXk9xB6lvVSw0MILIER/i5TAsChDTtIzprIsxORTKKrPROsYFqLARi3PDWw2e3HBscj+9+IglM6Gn43fV+mRjskcDZVg0VpDPUc6x5Sx1+XVmLZZmH6r0fJh1VsXUwMlTINbTKBDDC5xBMX/SSWdwMpHnh6UQrLAyzFcNuzHgXqy1JYvvA0O58HHfMhrUb1Z861OhNIYlrqa5WAxBlNuWHzOw/euSHivodrZTH5v5Je4sav4abBVyXmV+LOShXOQzQmit05nVRfB5NmX71gMbZ1279l1Wv6kplFPfCm19Cl4b2yhafvx6OlM+TVC/QhaqXhbIp+tMNTIm7lEjVM/C+0RA0XsVtDKWN3q6W0MiHX+3RqYZoFPEJWYzPkA2Qvcam7Ve1xamK3FbhYCFgHRP+bNrZd+XasfMctqFE4/rLPhPq4S88k/AiVJR+NQPjqAdBTp9gUf9WvjUZv8Gz6hOQORdOgCQPxHcQNn0oeR9L2OiaIDXD26DeRhK6JR+DRWAuYs1Z3goEbMwgZOUsdDabeOT9vDblcCH4u4w9ZaeN+6hZz/mQ1EIsWanYffaSkrESxuPCeHqIxQac/EzHZASVN7yQX1dO085WmVOgs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261026140227099003)(261021135927099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OUg0VGxYSCtUb2JZaHlmZENTTldaU0NpcHoxRW51Y01INTZ0clNkdjExMkVL?=
 =?utf-8?B?eTlHV1NZR3ZJdWIzblk1d0Z1S29pUkNOU3Evb3RKYXBrd3V5UW9NaEpmSWJ5?=
 =?utf-8?B?ME50SXcxUktMWE9WWFcwZ1kxUlFMV3A3bVhDZVVoWjFSNThQSmRud0gwenNu?=
 =?utf-8?B?NFU5cGNCM2FzeTVpR0dIVUt2eUNCNTVLclpBUDJxaFIvRzlKdUZlc1JoSkx0?=
 =?utf-8?B?OU5XcEhudDJyS25senlWZFhYa3NlQVhVclpUanJ0dmM2SDJMbHV3aHU1Uklo?=
 =?utf-8?B?QzJLeUxBa0w2aTdQU0p5UENFMjhwTjdUdU1nT3kvV1J4OWhBNFBWZmRXVDk0?=
 =?utf-8?B?Rmtzd1FWQ1VaUzl3cXBRNWxEbUdqT3JSVmhJUTdxSDBTY2dWQy9lS2djTm9t?=
 =?utf-8?B?WVFCVWkyaWJrdzdhY1dxOGIzMStuRmxseFlyaWppaFE2V2U0c2VaVHFVUmhv?=
 =?utf-8?B?YnNKdGJ4S1dTTmh5NUlPNE9KVDJsSnVSMUNIV3ZlZ25FYllJL3o2L28zM1lk?=
 =?utf-8?B?c2JCTmlLUUJIUzJuc2UzeU53dUlBVnNUaitCdURMTXpDeHZ6Y3R4U2dYR0Jl?=
 =?utf-8?B?L21raThDS0JJNy9LT1RtWk5QWXRzd3UvY3FtSnBXamEyYlgvenFjbXV2MVMy?=
 =?utf-8?B?M3pJcVRYNmZ6RWc1Ym1sb2p5TE5wZWpMVUdFT2Vjb0sySHE5VmVCK1g2QkxV?=
 =?utf-8?B?b25DMWFzOU1vazJjZzJVUmI1THhMNXgzOThjdUV0b2l2aGVLcnVUUUtldTRB?=
 =?utf-8?B?MUFtNVVrQnJBMkk4R2syc2dKWnoxbytzLyt3ejcwbUdubHpkWHljblRFUTli?=
 =?utf-8?B?VllGbHIrSlByeDZRWUlDN1ZTTzdXNEdGZmxwcjJLWWJuVzhOUjV3N2g1bWhu?=
 =?utf-8?B?akxLdzUySDVwRHpaMHJVUUhlNU5Wb0cxa0tXRWtGVlE3V2ZJbGhucUs0QW4w?=
 =?utf-8?B?Zlk5Z1p5RkNPSGFyLy9VVEpKUk1Vck1JQWN6VVM0K1hmUWFQRFlpZ2FVRi9m?=
 =?utf-8?B?Vy8vZ1RaZmlaU3RqZm5xcUQrV1ZMd2tBTDFpTFMvUEVVNG9zcmNUaDlHc2lS?=
 =?utf-8?B?TlBBVXRNcHVvZXlvdVIxdEtBL0VKL0JWaGp3NGlQRXV5UURzcWNSeVBqZGMr?=
 =?utf-8?B?U1hmLzJRaFVJcGtMZWJLRTlvdndsc0hDYUcvL0hYSmExNVNYUGhzcG5mZ21i?=
 =?utf-8?B?UTRQbHZqYk1uQUhSY1dzMG5IT1U4ekU0YXVKSmVkTDV5Sk9PL0VrVkFaTHF4?=
 =?utf-8?B?UERQS2NtVEhrbG0xTVJvNzRJUW1IRy8xZDZ1dU5qdWpUUVM5c3pndnQ1MFNi?=
 =?utf-8?B?QVhIUmFkdDdrQnhCTFQ4RE1SRzVYaTBSY2UxSXpycmJGQzErVmY4eU1JQmRM?=
 =?utf-8?B?T0hsMUJzUTVYYzMvNFBtU3FvMGR3YVk5LzVOVzJSTmdRbFZFTVRCQjlkV3B5?=
 =?utf-8?B?L2xFa0VkMWVnZ3J1T2pxMEQ4c1pxUHZ3OW02d1o5M3ZXcTB4bmNVUWlaSmhq?=
 =?utf-8?B?Yy9tTmlDN3hUdXZLZkcxVE5DSmdSZFJSOHY0ek1IVDlTMDJvVmNIK0Vwc0RV?=
 =?utf-8?B?ekpOeHJGVkYwTjBEU3FxYWJybHVXdzlXQStUK09Tb3dpSnBpS2VHeGxWWjNY?=
 =?utf-8?B?R3BOc0hoczdaTkF2NE5xdERHT05QV3B5TlFPcDYrbUR5NUxLaTViamFzSjJn?=
 =?utf-8?B?T3loTTFUNGREb1RaSEg3MUplekRXUmpKV3JDS05KZ1d0RDE1VitZRC9qMzhj?=
 =?utf-8?B?Q1lKU1ZOdGJVMi9FRnFRTVpuT2o1OUcyalJndVhTdElKcXgwL0dJclk2eEgr?=
 =?utf-8?B?ckl4ZklVU3BsQjU1M3k0dUNBcjk1bVJlT1VHK1Y3TmhNdDBMbVptVWlGTXY1?=
 =?utf-8?B?cFpRNVEraUlabzBsK0NjUFZUYWJMMHVsMnExLzhPWC9sMlR4RGpQdDJVRFd4?=
 =?utf-8?B?YW1jYnJ0VllNWFFzTHZGVmxUWVZBMWJZS0p4RE50NENRSkluK2dRU2xOVU56?=
 =?utf-8?B?UG9uM0dXSHVQcUVjWSszd3ZUSFhlQ2N0dGcrcHpKcXN1Z1RuR0RBUVg5djlF?=
 =?utf-8?B?Qk1UTzFQem0zbHpZb1RpYzlZRXp4Q0Vvb3Z2VUFYTmVlTjlFaW1pR0Z1MWln?=
 =?utf-8?B?UXg4eDFpMzJJSmJRUW5jMzNsUUpaVTBuTzUvU0ExTVBmZkZNYVh4Sk10eUxu?=
 =?utf-8?B?QTBEZWJQZzl3OC9ySE5BTWlkRHJTTzFIMlNkRkZ2MkpEeGkyVHpwZThoNWN2?=
 =?utf-8?B?UjN2WitSckNvMmxhMGpuZllqUm90V1EvbjJicyt5SndNQld4NkZZSWlvTWN6?=
 =?utf-8?B?c081UzFBRDJsOWNLZ3hEWmJBWjVicWMrNDl4WCtYWW5zWmJ2amJvZTRZb1JK?=
 =?utf-8?Q?8JldU+lEXBoa/lr0=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: czsn0lSXuf3QISYEt/IV2rtAL5dmy+iuUjVn+JIPrUnuWQy3XIZHnQ7Y0eADjQE1Fd5PSSpn6Qp/ZH7uV0qE5MMzQT6kph6ZXUnycVgiuHi5Imct1nj25vwKlb20lOjTq+MNDJAgJym4JkQfomWR/ctTYR3bQj94Q3quxlElgDYRYktgkShKt+ANaG+eIzfez5jhBh4DXk+yQ2uVrpkby8tx61vGTSULIZWywnXSX3ucj3jzWOTwbccjrI6xykGkQnhSl9GfLDnZ68ZzRaUq8gxxwM8gK1W1HbN9VeLJi4T8TavPJG0huo8AYdgZFlYPAyeZFHdYSHIaNxkUj6IVVw==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53e9957b-1ee9-461d-a815-08df573cb1d7
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 04:10:30.2968
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZMZXgZgzGMBI2oeZwvXm3htTku6zx/ZmG3UuHvqeqpvtKoGlAB7W2//Z/sOsjy1u6dopNR9s8H4aOurkKVaBCqompvt9SGNXegYkXNFnWOw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR02MB9918
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: iXp4uK3ay2zG9m-Gn3pItfiAdHs3_fPJ6xg6PrOLQUY_1796962232
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

V2lsbGVtLA0KDQpUaGFuayBmb3IgeW91ciBjb21tZW50cy4gRmlyc3QsIGxldCBtZSBhY2tub3ds
ZWRnZSB0aGF0IFNQSSBpc3N1ZSBuZWVkIG5vdCBiZQ0KbWFqb3Igb3IgcGVybWFuZW50IGZhaWx1
cmUuIFRoZXJlIGNhbiBiZSB0cmFuc2llbnQgZXJyb3JzLiANCg0KQW5kIHRoaXMgaXNzdWUgaGFz
IGJlZW4gcmFpc2VkIHByZXR0eSBtdWNoIGNvbnNpc3RlbnRseSBkdXJpbmcgdGhlIHBhc3QgZmV3
IHN1Ym1pc3Npb25zLiANCkkgdGhpbmsgd2UgaGF2ZSBnaXZlbiB0aGUgc2FtZSBhbnN3ZXIgdG8g
cHVzaCBiYWNrLiBJZiBTUEkgcmVhZC93cml0ZSBmYWlscywgaG93IGRvIHdlIA0KcmVjb3Zlcj8g
SG93IG1hbnkgdGltZSB3ZSB3YW50IHRvIHRyeSB0byByZWNvdmVyPyBTaG91bGQgd2UgcmUtdHJ5
IG9uY2U/IEhvdyBhYm91dCANCmZvciBvdGhlciBTUEkgcmVhZC93cml0ZSBjYWxscyBlbHNld2hl
cmUgaW4gdGhlIGRyaXZlci4gVGhlc2UgYXJlIHRoZSBxdWVzdGlvbnMgd2UgDQpjb250ZW1wbGF0
ZWQgYmVmb3JlIHB1c2hpbmcgYmFjay4gIA0KDQpIb3BlIHRoaXMgaXMgb2suIElmIG5vdCwgY2Vy
dGFpbmx5IHdlIGNhbiByZS1zdWJtaXQgd2l0aCB0aGUgY2hhbmdlcyB5b3Ugc3VnZ2VzdGVkLg0K
DQpTaW5jZXJlbHkNClNlbHZhDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJv
bTogV2lsbGVtIGRlIEJydWlqbiA8d2lsbGVtYkBnb29nbGUuY29tPg0KPiBTZW50OiBUaHVyc2Rh
eSwgRGVjZW1iZXIgMTAsIDIwMjYgNjoyMyBQTQ0KPiBUbzogU2VsdmFtYW5pIFJhamFnb3BhbCA8
U2VsdmFtYW5pLlJhamFnb3BhbEBvbnNlbWkuY29tPjsgbmV0ZGV2LQ0KPiBib3Qrc2FzaGlrb0Br
ZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJFOiBbUEFUQ0ggbmV0LW5leHQgdjEzIDE1LzE1XSBuZXQ6
IGV0aGVybmV0OiBvbnNlbWk6IHMyNTAwOiBBZGQgZHJpdmVyDQo+IHN1cHBvcnQgZm9yIFMyNTAw
DQo+IA0KPiA+DQo+ID4gVGhlIGVycm9yIGlzIHJldHVybmVkIHRvIHRoZSBjYWxsZXIuIFJlY292
ZXJ5IHJlcXVpcmVzIGZ1cnRoZXIgU1BJIHRyYW5zYWN0aW9ucywNCj4gPiB3aGljaCBtYXkgYWxz
byBmYWlsLCBzbyB3ZSB3b3VsZCBwcmVmZXIgdG8ga2VlcCB0aGUgY3VycmVudCBpbXBsZW1lbnRh
dGlvbi4uDQo+IA0KPiBOb3Qgc3VyZSBpZiB0b28gcGFyYW5vaWQsIGJ1dCBzZWVtaW5nbHkgZWFz
eSBtaXRpZ2F0aW9uOg0KPiANCj4gVGhpcyBob2xkcyBvbmx5IGlmIHRoZSBTUEkgYnVzIGhhcyBw
ZXJtYW5lbnRseSBmYWlsZWQsIG5vdCBmb3IgdGhlDQo+IHRyYW5zaWVudCAtRVBST1RPIGVjaG8t
bWlzbWF0Y2ggY2FzZSB0aGF0IG9hX3RjNl9jaGVja19jdHJsX3dyaXRlX3JlcGx5KCkNCj4gaXMg
ZGVzaWduZWQgdG8gZGV0ZWN0LiBCZWNhdXNlIElGRl9MSVZFX0FERFJfQ0hBTkdFIGlzIHNldCBh
bmQNCj4gczI1MDBfc2V0X21hY19maWx0ZXIoKSBkaXNhYmxlcyBzbG90IDAgYmVmb3JlIGlzc3Vp
bmcgZm91ciBzZXBhcmF0ZSB3cml0ZXMNCj4gaW4gczI1MDBfd3JpdGVfZmlsdGVyKCksIGEgdHJh
bnNpZW50IGVycm9yIG9uIHdyaXRlcyAyLTUgbGVhdmVzIHNsb3QgMA0KPiBkaXNhYmxlZCB3aXRo
IEFEUkYgc3RpbGwgZW5hYmxlZCB3aGlsZSBuZGV2LT5kZXZfYWRkciBzdGF5cyBhdCB0aGUgb2xk
IE1BQy4NCj4gTmVpdGhlciBzMjUwMF9zZXRfcnhfbW9kZSgpIG5vciBzMjUwMF9vcGVuKCkgcmVw
cm9ncmFtcyBzbG90IDAsIHNvIHVuaWNhc3QNCj4gUlggc3RheXMgZGVhZCBldmVuIGFjcm9zcyBp
ZmRvd24vaWZ1cC4NCj4gDQo+IEF0dGVtcHRpbmcgYSBiZXN0LWVmZm9ydCByZXN0b3JlIG9mIG5k
ZXYtPmRldl9hZGRyIG9uIGZhaWx1cmUgKGFzIHNpYmxpbmcNCj4gZHJpdmVyIGxhbjg2NXhfc2V0
X2h3X21hY2FkZHIoKSBhbHJlYWR5IGRvZXMpIGFuZC9vciBwcm9ncmFtbWluZyBzbG90IDAgaW4N
Cj4gczI1MDBfb3BlbigpIGlzIGEgZmV3IGxpbmVzIGFuZCBjbGVhbmx5IGhhbmRsZXMgdHJhbnNp
ZW50IFNQSSBlcnJvcnMuIE5vdGUNCj4gYWxzbyB0aGF0IFMyNTAwX1JFR19NQUNfQUREUkZJTFRM
KDApIGFuZCBTMjUwMF9SRUdfTUFDX0FERFJGSUxUSCgwKSBhcmUNCj4gYWRqYWNlbnQgcmVnaXN0
ZXJzICgxNiBhbmQgMTcpIGFuZCBzbG90IDAncyBtYXNrIG5ldmVyIGNoYW5nZXMgYWZ0ZXINCj4g
czI1MDBfaW5pdCgpLCBzbyB0aGUgbGl2ZSB1cGRhdGUgZG9lc24ndCBldmVuIG5lZWQgZm91ciB3
cml0ZXMuDQoNCg==
