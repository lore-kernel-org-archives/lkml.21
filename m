Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797800129;
	b=RHGtSqijptqVD+JX32ZXuwQ8/xc/9H9yK7HV6eQnQbVVjNtlwMfQBYxRfO5v8BH7cTJR
	 ODTvKRMLCUTHLpceExmzLl8TCGagzjKlh2bDU5BzxQ1w8PBj+iIH1qfJrYu9DPTzZENrY
	 Du0NufFvBhNnrzXsP1hIqeEOcHN/o9rlyGET7ImI0dXoPPDuYZZeMAkOEAITjd5oO1ejQ
	 Rfjib1xEOSfeZcwScKAsS58Kps3L3IUH4KhCjMGqNdKsfyL0rvqXWjuMQf5g6SnXtI60w
	 RW2nYz44svWfCEbI+VDPn3AofVtN9qrEjBGwZxE6331GXptV9JIe8H7RUh9o7JN6dqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800129;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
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
	bh=xi0S5hHSSRzMX1l3AS+b1tToj5ygvqHb+QLINtkgNlM=;
	b=ASEpwYYjze08XxK5o164CMllBY54M36NFBTnQvyY4QEvvlip0R1liowaSH6KcIsxd+Vo
	 k6IF5wv9trZJQpxVm0n5l7yfOtnXif2ESdrEEvfTJ6GDLP996LnwuI2TcZhdATlwCETGN
	 gzgIzBt4kSRe3erlJf/5WQFRCQpid9GkqTUNBldBDB8nT74WdtFZ7Ghq0vtE6CLA+seBj
	 D4juKVUIcA+uo5J/nhmkLsJVsQu75UsPxc2+BSDxz7jSttaNOrQtA7ODpLHRqiGfWm4oC
	 eG76IxCwZXCYQhHF4RYZfcej4/k2NiYV/6Kym1DFrk77Cogg/7eikrA7jCU2652Eurg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=HvOqjrEr;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58A8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=HvOqjrEr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1797800122;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xi0S5hHSSRzMX1l3AS+b1tToj5ygvqHb+QLINtkgNlM=;
	b=HvOqjrEroI4n6JZQur8oh217sJ7xUbyStNN0qIBTB64p+EFL8aWH7E4XazPqAKIYSnKBwD
	RvJ0BdIq7dplKwfn8rB/gFEMi2LuZ5hia8IKalik7gpc3Plom14hpEG2rUBmgmzi+Rtd0X
	ZPaI+1pk0KqZZChiOPVoOylNVIiVodMj8Qnr9zcyDMu/qPTxKdBYpvS+GIpF4JQbtpRCMM
	nBtacsR55+m/Lmo66bphbFWcRP5bdcwZ4Hftd67R6OWOKmW1l1nSmsFeuxHnm+XF5oiNCN
	SzqHBnajsjmXCF9pDCn+EDiezI6XjjHJ/Pl+YdMpY55R5E7vwlENC0wBO68FsQ==
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010003.outbound.protection.outlook.com [52.101.85.3]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-29-XkF53hdLP2KyrNjxlGhrvQ-1; Sun,
 20 Dec 2026 20:55:11 +0000
X-MC-Unique: XkF53hdLP2KyrNjxlGhrvQ-1
X-Mimecast-MFC-AGG-ID: XkF53hdLP2KyrNjxlGhrvQ_1797800105
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by MW6PR02MB9791.namprd02.prod.outlook.com (2603:10b6:303:243::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 20:55:01 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 20:55:00 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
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
	<piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>,
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v14 09/15] net: ethernet: oa_tc6: Support for
 vendor specific MMS
Thread-Topic: [PATCH net-next v14 09/15] net: ethernet: oa_tc6: Support for
 vendor specific MMS
Thread-Index: AQHdjCRIohk9HgWMlEqvZWURtztNy7disHCAgADEw+A=
Date: Sun, 20 Dec 2026 20:55:00 +0000
Message-ID: <CH0PR02MB786767701C5E6BC40F28D443835A2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
 <179759393594.3147.598818995818681089@kernel.org>
In-Reply-To: <179759393594.3147.598818995818681089@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|MW6PR02MB9791:EE_
x-ms-office365-filtering-correlation-id: 4d15cd60-73c2-461c-ebae-08df5edb8391
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|38070700021|18002099003|22082099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|11063799006|56012099006|4143699003
x-microsoft-antispam-message-info: RbOjWNG9HcZVXtpMagMXUd2husGNnpM+CuWn3dJp406ZOdB58o1QphUmr6R8QICSIvaC80MuAMraE+H0UsWeIR+/vgeN61YX5hONBVQo84vnOrOhQ1y9q6t4dZDQ54apGoZvJsrr5+gEX7uOsKmBOe9uMHoodwK2+wYwOclkD4xWkezFTaAHPLNv6uCaE9CAdJB9mI34l9Hrtr+0gfnjqGMhhsXmqEh2KWzjzZ0jl49uj1mrK53av94biEuhGkLVPus2U+BVC+vxiB7Py6MxlPE8IpHqGBRNNYBRKY/5Cka0GQrJSQjE8Gu136IGvOZBH/CDpuYO48mMKtrsBbCIXE1x0tChQdP6BW8Wx30S9gyMix1j/TwWJAQd42Lk3+AiLQlpwjjmz9TiO5LcMl0pENvhujerQ7XMP2JNsvWdftOg7glJdcpiwrw6aDy2B/fLWOXl4vx2gmT3FScuc+0ybn/43ykZX+hfYlwyHH3rC9UKxVQNYxv7dBC85wiC/nzvvDRIAo3YXf7NH19nly05a8Dpz+xqpT1BrFNQsGxcIth4jtBfAAAzsWppOQ/7GJWPYldmZ0OfGOuSjmx0Vn+WkAgdyWnZJ6gnW528cNNMSbDvjn8/ujmiNIJmfakDjPhCBeRXpLCtiUWY3xUHauaRv03kvlP0LrsVSpWpA5I8kmM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(38070700021)(18002099003)(22082099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NkpjSGx5djBmN0IvQW5sOElrR0hvYlJPeVlWL0R3aXk2QW80aUZjODNWYm9a?=
 =?utf-8?B?T0hhSzQ2V2xvNkhwVlJLbXYwSTFibFpHUjB5QXh0bjlTb1M5bVY4UWNyOXJi?=
 =?utf-8?B?MStranpiTnB0Wk1EUzljbElXS1VzbkxtN0dSdHhKeGJEYVY1L1FEeXUxK3VS?=
 =?utf-8?B?WllwaTQ2QUE2VnVhL3VIMyt3UHV0WC9Zb1ZVSGJYY0xoRTh1WGNjellJMWdI?=
 =?utf-8?B?K3BhbHFwUEZOUlBlVTB5QUVydVpSZnM3TVNZR1IzNUN3MHIwbkxhWEpINU9T?=
 =?utf-8?B?QXFLQldkM1NleVpabFhxZ3UyT05MY3h3L2VLR3JhSXljZmF5akg4TUk2UThl?=
 =?utf-8?B?U0lnU2pGYTJLOUlWN3plbzdVMDhPTURmQ2djZEM0QWtLaVVYUXFIeWRQQkNF?=
 =?utf-8?B?T3VKeWI2aURnV28zQlpvTERLcXYreWkranNJSy9Kdko4THQ5cy94Ly9XTm9H?=
 =?utf-8?B?OHFoT1IyUUpEVERBU3FRU3A4b0hESDRBcVlIOGM4MDJhVTB1RHBzS1BxREVs?=
 =?utf-8?B?dlV2QWVteDdmdlE0bCtnZ0F6eTNzMFdPVndYWmg3OXg1d1hQWHNsVWpOYUll?=
 =?utf-8?B?TkFTekpRYzZlaDVETzRBSko0U1NsV1JueEJjaS94OXN2K25rcEtPNnpMS0hi?=
 =?utf-8?B?dFlaNzlZckd6cXZTMEJrb2tpRU4yanJ5R0pFTmx2Y25VQzBkTE83bHZZeFFE?=
 =?utf-8?B?K3hNWUxabDdXNkNyQkpKd2Z0RkQ1OGdONWZkbmVTR0VnclJjMXg3aVAvTENi?=
 =?utf-8?B?aFNxb3R6V2x6STA4R3B3dXRUWVBGNHhiTFZsaW5sWC9Ocnp6em1UK0pTQ2pJ?=
 =?utf-8?B?NXZjV2Z1bE5ZSndid2RYUnBVOEVUdTdVOVd5c3lWUEJDSmJhbXRxWlZYaDVo?=
 =?utf-8?B?VXBlS002Q3JiNFErMklmVnpmNTV3aHZ0VjIrQXdyNW9JcVlRTFNPWTRQaFhI?=
 =?utf-8?B?OFNacDNGOXJxTmdZZys5RDYwejVpSkNUVlRwU1d2V1F1MjIrUHBxdCt1OHFW?=
 =?utf-8?B?ZThjc2VWSzBVQXNhb21KWGtDcXJrZzRLUEowZVB6MG1Tb0hMdm5YWlEzb3pE?=
 =?utf-8?B?cmlBN3pQb0NyeDdOVGc3NWpPdzdQN1ZqeEhrUTZZWEFYTDRXejhuZER2ZjdP?=
 =?utf-8?B?aWZKRmFFWVp6SE1iMUFaZUF5NTR2RnJIWXVnTXlaSXgreWxZK1FMM0ZpQjZi?=
 =?utf-8?B?NXN1V1VCVjE4ZzFQZDM3d293MGRJeWdjK1pycFY1QzJCaS90TkRITTJNNkh2?=
 =?utf-8?B?THlrdVlQa1VqajNzUHNKMW9kaXMxUG4vMjdIeU1abGsvbnlqUTRGaUozRHRD?=
 =?utf-8?B?SGRHNk9iUzNnT0Y2MCtTTXh3UmFaUWphYU81SWZnT3BDWVJROFFnQ0UvMWFF?=
 =?utf-8?B?czBCeGVEV3dPSEs1MWtUOC9FQlpacnlHRWUxM0Fmc3RoTUdwQmFXWnhUNUo0?=
 =?utf-8?B?N2tpc1lPQzloOExvYUp1Y2JEeFR3MmFMUHJydnUwQW1DcVkvQmZPbmdOVzI4?=
 =?utf-8?B?TFpncVVMVlliSHdoWnduNmlMc0Z0TzdxRXY1blJHUVJJdGNMRGlCclNES0xZ?=
 =?utf-8?B?M3NtS3ZKMWIzdWVXZHZUOGZQV2piQzBjbGRSTGtycUVtakZDVXpCK0NrbUlr?=
 =?utf-8?B?YkdZcmFJSzNZSTBIanVkNE1SQTFrcm1OS0hNT3FBNFhiNCtNeGNEWFhLTDJO?=
 =?utf-8?B?OVdaZVdSV0xRVVloZnNvZDFlc2hQaElwYXljejFjMGZOZU1abHlvM3ZRVDNU?=
 =?utf-8?B?OVU0R2hYVVFMWU9mbGhxWlVDYkdtNitTMXlTeGQ1OTVpTEtOUnNnQzQyc2V2?=
 =?utf-8?B?NThRZUc5SVZBOWc0aVRoT09UK2xmYzRwT1QzR3huMGlOVDZjbkJYbUdMZ2Z3?=
 =?utf-8?B?NW5UbHpVREhNK1UvcXozM1I1Q3VmMTd3M1lwVWlySW5neWZGYm0xR1BpdTNz?=
 =?utf-8?B?MXUyWWxBeXM0cTJFOVQxc3cxTkVBSCs2ZUd2RitCZFlSWUZsRzU1N2pzOXpH?=
 =?utf-8?B?Q1Y2QlN1Mk16a2xDOXJRRTc3U3Q4MUNpcHp0YWZ2M081S01HeUNrdzlmNzZQ?=
 =?utf-8?B?d2h0TWZ2ejQxRGwwVW1QYjlxNklYWVNPa3BVOVY0UHZ0Sy9UaXE5ZGg2ZUdj?=
 =?utf-8?B?cFlyNGtYenZEaWg5MHRjbzVtTzB3UEdaa3FBZCszR3FMTXdMajFrb1hoa3JY?=
 =?utf-8?B?ZjJ0eGhjL1hoQVpaM1hsOS9VNkhRNVFYUUpac2Nvei9ZNzVCU1ZiQUkxUUVi?=
 =?utf-8?B?My96WUJPYTdCZ3oxSiswVjlmSHFGdUFUVVRXcm14UmRKNVJTcEFTR3Fzd2Rw?=
 =?utf-8?B?N2RpN0M0ZEN2UmRXZS9TU29adzZYMUFLVlV1a2IvcW4xbGxmY09vaXRIcGFq?=
 =?utf-8?Q?9fndxRzaZWgDeU9w=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ac0JWEzATFMN0WMfVVh0aRKjJGF5DbNvjYBFi934dONXQgmMlSzqrJ5DCdTJHiSd4UuJHlTaCdtFRacaQAhaI4sKdVvi5bUDnP2FmueJhCSoUTyt+G+rzd0ILrCplB5hyfg5HexAuqS61iHBzRHZv1BJivUC2lYeTgbt/Uu5ajLUfwj9gV6pOs/4KM6Nnayquf9tlOidRebLj3kBUJX/5lzRcnh4uk/1X17IXhJTqFKqfaNxF2Pgan/XLfinZilAINNPs7PpICbM3noR3/+vGeQxGN+sHFQ2IZwz5sqdZ2Yl/zQ05tCQ8BAkRTjl9FFSAHWwEWJ1kVgrvkCsOVl9Dg==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d15cd60-73c2-461c-ebae-08df5edb8391
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 20:55:00.8070
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n6qEhR+DN6QvcQRg3N2txeXgzi66/qeF/yF8kM/OzWCRP1F0fIm2GHkBRVFvQi41s/GanCc0h/Z8MUlWAbkCYQiOl/Qog2O6N96Eie9qhXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR02MB9791
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mlLvlFMh9VSuNX4RZ1vPc4XjeRdZQqpqm5zPfgxK5iY_1797800105
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IG5ldGRldi1ib3Qrc2FzaGlr
b0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9yZz4NCj4gU2VudDogRnJp
ZGF5LCBEZWNlbWJlciAxOCwgMjAyNiAzOjM5IEFNDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0
LW5leHQgdjE0IDA5LzE1XSBuZXQ6IGV0aGVybmV0OiBvYV90YzY6IFN1cHBvcnQgZm9yIHZlbmRv
cg0KPiBzcGVjaWZpYyBNTVMNCj4gDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gV2l0aCBN
RElPX01NRF9WRU5EMSBub3cgbWFwcGVkIHRvIGEgdmVuZG9yIE1NUywgQzQ1IHJlYWRzIG9mIHRo
YXQNCj4gTU1EIGdvIHRocm91Z2ggb2FfdGM2X21kaW9idXNfcmVhZF9jNDUoKS4gVGhhdCBmdW5j
dGlvbiByZXR1cm5zIHRoZQ0KPiByYXcgMzItYml0IHJlZ2lzdGVyIHZhbHVlIGFzIGl0cyBpbnQg
cmVzdWx0Og0KPiANCg0KVGhhbmtzIGZvciByYWlzaW5nIHRoaXMuIEFncmVlIHRoYXQgdGhlIG1h
cHBpbmcgY3VycmVudGx5IGhhcyBubyByZXN0cmljdGlvbiBwcmV2ZW50aW5nDQphY2Nlc3MgdG8g
MzItYml0IHJlZ2lzdGVycy4gVXNhZ2Ugb2YgTURJT19NTURfVkVORDEgaXMgbm8gZGlmZmVyZW50
IHRoYW4gYW55IG90aGVyIA0KZXhpc3RpbmcgTURJT19NTURfWFhYIGRldmljZSBJRC4NCg0KV2Ug
Y2FuIEFORCB3aXRoIEdFTk1BU0soMTUsIDApIHRvIGVuc3VyZSBvbmx5IDE2LWJpdCB2YWx1ZXMg
YXJlIHJldHVybmVkLiBCdXQgSSBiZWxpZXZlIHRoYXQgDQoxKSBJdCBpcyBhbiBleGlzdGluZyBj
b2RlJ3MgYmVoYXZpb3IuDQoyKSBGaXggc2hvdWxkIGJlIGFkZGVkIHRvIHRoZSBzdGFibGUgcmVw
byBhcyBhIHNlcGFyYXRlIGVmZm9ydCwgbm90IHdpdGggdGhpcyBjaGFuZ2UuDQoNCg0KPiANCj4g
LS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5k
ZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjE0LXMyNTAwLQ0KPiBtYWMtcGh5LXN1cHBvcnQt
djE0LTAtNzU0NzU5NDQyNjZiJTQwb25zZW1pLmNvbQ0KPiA8aHR0cHM6Ly9uZXRkZXYtYWkuYm90
cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjE0LXMyNTAwLW1hYy1waHktc3Vw
cG9ydC12MTQtMC03NTQ3NTk0NDI2NmIlNDBvbnNlbWkuY29tDQo+IG49bmV0ZGV2LWFpLmJvdHMu
bGludXguZGV2Pg0KDQo=
