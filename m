Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323396;
	b=YzSZTLgiQnsOZAr/eRkxEBzAuMLebSHEmQz387ekU+5hSElWZ+OFOJTmr4bAP26ostc5
	 k9tIqJ61VNbW9Kuy9bzK5l/uXhfPvYkkG6XZ68aE6rtvKv9ln+JZMzPrAT7Knxo65qnBw
	 C+n3I+n6Zh6GBSih5bd0+9On8uqk3dqWfY8ZwYcjU//pa3MTWF/W9VpLKGUMtuW2Q6Jzw
	 ksHsZFo8ml7K9zL+UFW3v6t+Lr0K+GjwWlSksX+HjE3vLOeGBJ+aG95ZOiIkjQpAfebLx
	 n+eSzToEvNyds0/aXaBw8g/o/IP/1GHwBQg9soBH/d3j41lYWlr1+BN+A+TSMrbg5mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323396;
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
	bh=rscGArpK2GXs6I5toZ/4LdNNT8YxeEsGxPu/wHY+FkY=;
	b=RkcIit0FAYDItuiOj9eGhKdQMYmNtsQlmfVxQUwBbJf2tbH1tcF4KiZvwXsj15HnGT32
	 ss15ff489CT3nyXj/NJmbWZDAw/q1lXkNLYnGHjjUFAkJ0g+udeJNR8r3Cv0/KRKu0QoX
	 k5jBRHFpXXZ0ipmq0E3dgegKwlU1fby12KlgGtYJO8YrYt1qfu/Za8MOWNEMD6XliIiy/
	 nrZqfnCsRFkPWhn5fS9ep0SY+77pcqUSd6jrwXTYQ5eZmVfOPdETiME/sSUKLkQH6FOQR
	 upmwlQqjm7hiwr/Bod+BBxbxkuCPYzArCuJ5nbym7RzmfRzRhtuRmmLtItAc9O4pTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=i3lTCQO1;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B900606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B900606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=i3lTCQO1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796323394;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rscGArpK2GXs6I5toZ/4LdNNT8YxeEsGxPu/wHY+FkY=;
	b=i3lTCQO1gu2RI2fJnInmryDpTTaEdlwwarG04lF9KNzpB8nMp2QWjRs/kdyulIS41JwX0E
	cgvx72nLlPyL53xkD/1Lu4qa4/yfZ3mACE9jK10bGm0xt3KY+dP6CLLmS+GjbimIZsm5o8
	jik52R2BRvfE0A3oUsgk57BE8+J1QEeVQWCV8Bv1Rs/dPB9YFPDqyO/cy+CcrPFwFl8YL+
	3+t80KIPvv0ySaYhMH2diHXaemDGclsKbIpojBaJyMgFqgSvbKpIUoupi1gDgvz0Zf0P2i
	FgYLChlUH+pktRpPN4XjfGr287ekukBATulkB4pJn9s8mq24Fyzedpl8kV0fOQ==
X-MC-Rep: binary re single
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013042.outbound.protection.outlook.com
 [40.93.201.42]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 usb-mta-51-mCGA7sa1PO2plH83DcvXrQ-2; Thu, 3 Dec 2026 18:42:10 +0000
X-MC-Unique: mCGA7sa1PO2plH83DcvXrQ-2
X-Mimecast-MFC-AGG-ID: mCGA7sa1PO2plH83DcvXrQ_1796323328
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by CH3PR02MB10413.namprd02.prod.outlook.com (2603:10b6:610:208::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:42:05 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:42:05 +0000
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
Subject: RE: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Topic: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Index: AQHdgoQaQcLkysLe2kauY9RP+IGCgbdLl22AgAAOg2A=
Date: Thu, 3 Dec 2026 18:42:05 +0000
Message-ID: <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261202-s2500-mac-phy-support-v13-7-a2908fad2693@onsemi.com>
 <179631999173.3146.3476539071105534145@kernel.org>
In-Reply-To: <179631999173.3146.3476539071105534145@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|CH3PR02MB10413:EE_
x-ms-office365-filtering-correlation-id: c10c77cc-2dba-460c-40b6-08df516d20aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|38070700021|10067099003|56012099006|261022075727099003|261021135927099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003|5023799004|11063799006|6133799003
x-microsoft-antispam-message-info: aAschWAdAoKbKxDbCeBLBoYDEUOlX0pWf/Q4kCMH4l/1VqA6J23SY6BnCNZ15lPW0CgH0AA3Ba16UIJq5cMew1YiVRWmAF/K9Zr2APsnnFtlGrFVvvLFaLTFbMkV5knE8zrqgDW6xWJ67D/I4YqjHf/KndlYEkCuHdYF9Kq5K2ZBcBSxRq0JC58VM02IRjrEcFWpF2ldmRdKW91mkygZoGid5OA64K3jRQ37uUglaDNinKDUrJ5uv/i3Uqr/3keOpoqdQv1you2oqoZ0AstWCKvpt8ajheoqaryN9v8iaxSsIKv9ln0gXh27yRWkWOYcb/yHLyzLMRFKXg3d1pQd/5rB/KaSrwY1n2D8EF2BHQ0Msp6Eqy07jzeEBScDDTLZuMhBx0j+xFKQSAd7gbOiLZaBBF0H+uy057NjQola9T3slhsj/mt5Hibd2UJff573f/1HN2YRyglufFgndTBPkWaIHDDFhSLUR4Ic/uDmLxYI1adEjYTuGGkpkrZUUAHLaCcuOTyOvgXG1EJr+tXdcywPLnB/60xCzsyQvfDGCeFZoP+WYKWuwI7vG8sc+p742ApN2ufWlunjO7h9Rsrh9R6OhWH1c2wDW6t4DOadiIBsGAhI5I+oH8DhvdUVlxHWdH0aX7VCZ8aT1a69P5RUC75XpZ7Y4XC11dSthZUkv6M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021135927099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NHc1UHNNYkI1bVFxYzB5WkdUT3h2YUpXVWZXYXRoSUp4RmpsVnJDeFhHdkl3?=
 =?utf-8?B?RFVUSnc5Z1FSMGIxTjRaaVNyM3lhRnhIR3JJdTBUbnVSWDBPY0tYVWNicllx?=
 =?utf-8?B?NlU1eXJmeDdzTXVIUGszcXhLVjBWRExiMTExYkUyNzV5SjFTcmUyOCt0bm10?=
 =?utf-8?B?d2s4dkZsVktCODk4MjU1c2diajlFNm5RNlRlNHVsOFVyeHpPOGdIeHRqeEFq?=
 =?utf-8?B?TlpNR3p5SzVSUThTV1hjVWY4U091RFhBc3RaeXp4VG9KTmZYem04OCtTWTd6?=
 =?utf-8?B?MWY0aFNJR2tITEY5STNOQmJIUkJDK0s5Y1RKSTRtT2RXaGRHMmNjZnJPUnNv?=
 =?utf-8?B?VURpMWQrdHpDTUhsbmVvTUZKVHROUWtCOTJSejk3S2RaZHhtV3lUMVpJTkNm?=
 =?utf-8?B?WnRFVXpZelNtRlMwSkRuYVdnTHFIekNmaFZQU0VsZGpPTGNoVTB3dWt4V294?=
 =?utf-8?B?aHA1dS9OME8xc2ZraTBrU3JCSGxWYlNKcmRCVGE1RXZJSEJmUnhYME8rYjJX?=
 =?utf-8?B?ZDJVMXJ5bFdLN1J2ZXBrbDhRN3JtMkNlSnhhMUd5VnhsNmpoQmNFcFVRRDhy?=
 =?utf-8?B?em9pVENvNGxTWnlxazI5eW8wWHFnUEdGM1FnZXhNR3lMQkRjVjlzSENudTNN?=
 =?utf-8?B?NFFaWVQrVGZqQ1BZZmthVGl1MTQya3RpbEZ5cGxtN3JPd20wTFE3TmxTbFE1?=
 =?utf-8?B?VmJZWlhtWkVOcnRBLzNteFd1eGpXM2kvRmVsbHpQbUV4djVxV2lkTFp0TlRu?=
 =?utf-8?B?TkJMRit0QVB0eWpoUzZEY0dsTkp2Rmd0MXJ6dmMwOEZzWHkzdlZSMGdTOEgw?=
 =?utf-8?B?OW5ETFgyQnFoVUgrUGlQZ0hxVWZ5SjkxeGEyL3I3VHRMa0lLRE0wM0VBZWZi?=
 =?utf-8?B?andWS25LZ25hYlduR213WHhLS0VPQld3aXI4eUdVbHh0OWJBNDZjNHQ0WXRC?=
 =?utf-8?B?WkJaUGVTWWluWU16c0RpZ01rQ00xMllGVS92L3lHcWI3cHJjUzhhdXc4M1N3?=
 =?utf-8?B?Y2thRStqWFp6NHp5OXNqL1VUdXdTbWhYdUxFamtzTmI0aVZMbEdGRVpGL2lM?=
 =?utf-8?B?b3BXT01hMFFleG5GUVpqRnRqNndvWGlLZGhvaTdEU1F2UzRaNFVmODMvMldB?=
 =?utf-8?B?UXdmSWRCcEc3RU5IZUQ1WFZPd2FHY1M4ODYyZ04vd05FUlBzSis4djAybWxi?=
 =?utf-8?B?cWhlWUkxVE50Zitla3poL1dMVTIzUXoybHRGRmNDRmgzUmtMOG0yUmhFUUxl?=
 =?utf-8?B?ZnhpbnhSZm5EaHhLZ3ZERG0wUklkSTNQQ3BoUGY4M3k3bU5SNnZjZEpLdG9k?=
 =?utf-8?B?TzAzZnpBVmxDOWlMOEp4ckZ2WXhHWkFvLzkreTEyMVJQcW1hNVBGT3RwRjNV?=
 =?utf-8?B?RzNSYm5EOUowdFlIRURXcjFUS1pST1dIdDl4U20wWWNTM0hWK2Zxd3NuNk5l?=
 =?utf-8?B?cGdTR2t4NGIxb3VYZVlSSmJNbEhiTjVhalVlanZGOU1RTTRGcHRveXpTcGlj?=
 =?utf-8?B?a05BcVUrWWs4bUNXaVFEVlhBRzJyL281R3RFSWlheEdKR2FDbDE4SEhmZ2w5?=
 =?utf-8?B?b1RVd1JETXhXK05xanFicVJGeXB3dVlpZ3hGU3ZFekZ4ZHpyWElIV2hqWk4z?=
 =?utf-8?B?dGtTU1hHZlU4MUtVYllSMUpOYXZZVUpxUDJ0WTY3czN2SEt3TnFES0ZmODhm?=
 =?utf-8?B?bDJMMW9wTWtaUGVpSnZ0SFFEL2ZDcWNaVGJ1aE9ULy9aUlk0Q3h3WlhVUm5Q?=
 =?utf-8?B?aEFFUVppTFRydVcreVVCRWJBdngxaWVVSVBKQkdycDNNbU8vRkFQNForaTVm?=
 =?utf-8?B?a092dXVzVzk4SmZ3eDA0QTM1eGRNVGlvaFR5QXJycDBNR2txQWpSL0JQWU0w?=
 =?utf-8?B?b3J6RjgrYnBrenBKMWkwNFBwZ0RhRTUrY2FCVnJWUkJ4Nmw1MGN0TE1FVWcx?=
 =?utf-8?B?UFcxbXhjTk05SnJFQnErSWNoei9hc1FNNGJBMU5aZ2Z1S0E0Qm9tWlBBcWNi?=
 =?utf-8?B?U2xVb3pWR2M5NjJPREVIS0ZieGF4NE04U1E3LzNMQjZteEplYmpGZWFCR3Vs?=
 =?utf-8?B?dzA3M0NKcTZoN1pPN1c5U3VON3FMSllPQlBqZzE0Y2FzMSs5MkFEcHlEeHJk?=
 =?utf-8?B?UWJKei9ENzVYUlVVY1VoWDVXc3FBbC82MU1WbEdsRmhGRVkvYWVBTFZjVWpa?=
 =?utf-8?B?VHJZemxhS010UXhTT2E3NDJTZk5xSDBKZzJmc3cyaWhyYVZrRmVJbFJpeDdC?=
 =?utf-8?B?Tis2N29vNnI5REFQd04wWkhuTjVxS2xPVWIvY3hoRXdvbW9WOFNvNzlGVFhC?=
 =?utf-8?B?a1hJbktHa0l4S1JRcURYYytocGVGY0dZcWdDMkVmQStVY0JCYjJEbTEyRm1N?=
 =?utf-8?Q?hXgA20CGwVChoTM8=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pWOUIsxenZS6PbJJUlUKAX7axlEaQNcxK9uNwVpaJwWza7VHBTFoZ6JglXnJWgsun2vX4CRTranfAmHfkSIpShRoeGcxCf0J2rE2qqRfo2ebAkDRrh8rUlcUPQux1P8v4mJlOP4yfuN9oRegOOY1+u/U6sJnW4EcqQ+SwrqE7jOjywGu8CIvEfbyYCnO1zXCCFd5Q60W0Eye6v27QNLA2IIhmQf8Hv/mCQGvpkuL3QpoiM4u7NqNTXsCJCO53DcKS5k/qQo4V1U9PBy3iSBpSKLivpzcLTSI+/EXTO697cl0eIXO24lVxNvYgdvEc+Wi+PQmbTRB+XKpzElwhXZJrg==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c10c77cc-2dba-460c-40b6-08df516d20aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 18:42:05.0972
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pYKpApsdwFVEhKwqFBlUiUhubP8hvlNiniDjs6n7PJhfQKbMnMLhKn17Q2ge68glyeMo9zsyDDbk/F6wWxnylJbd7VghWCk0mgZhr2sskdI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR02MB10413
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LWZ_EOvWd7jVpwyJwbCkGal7JZybZvQjeKs8O3rhK8k_1796323328
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IG5ldGRldi1ib3Qrc2FzaGlr
b0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9yZz4NCj4gU2VudDogVGh1
cnNkYXksIERlY2VtYmVyIDMsIDIwMjYgOTo0NyBBTQ0KPiBUbzogU2VsdmFtYW5pIFJhamFnb3Bh
bCA8U2VsdmFtYW5pLlJhamFnb3BhbEBvbnNlbWkuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENI
IG5ldC1uZXh0IHYxMyAwNy8xNV0gbmV0OiBldGhlcm5ldDogb2FfdGM2OiBTdXBwb3J0IGZvciBo
YXJkd2FyZQ0KPiB0aW1lc3RhbXANCj4gDQo+IA0KPiANCj4gPiArIHRzYyA9IHRjNi0+dHRzY19j
dXJyZW50X2lkOw0KPiA+ICsgaWYgKCh0YzYtPnR0c2NfcGVuZGluZyB8IHRjNi0+dHRzY19oZWxk
KSAmDQo+ID4gKyBCSVQodHNjIC0gT0FfVEM2X1RUU0NBX1JFR19JRCkpIHsNCj4gPiArIHRjNi0+
dHhfaHd0c3RhbXBfZXJyKys7DQo+ID4gKyByZXR1cm47DQo+ID4gKyB9DQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gV2hhdCBmcmVlcyBhIGNhcHR1cmUgcmVnaXN0ZXIgaWYgdGhlIE1BQy1Q
SFkgbmV2ZXIgcmVwb3J0cyB0aGUgVFRTQ0F4DQo+IGV2ZW50IGZvciBpdD8NCj4gDQo+IE9ubHkg
b2FfdGM2X2V2ZW50c19oYW5kbGUoKSBjbGVhcnMgdHRzY19oZWxkLCBhbmQgb25seSB3aGVuIGEg
UFRQIGNsb2NrDQo+IGlzIHJlZ2lzdGVyZWQgYW5kIFNUQVRVUzAgaGFzIHRoZSBtYXRjaGluZyBi
aXQgc2V0LiBPbiBpZmRvd24sDQo+IG9hX3RjNl9uZXRkZXZfZXZlbnQoKS0+b2FfdGM2X2NsZWFu
dXBfdHhfdHN0YW1wX3NrYnModGM2LCB0cnVlKSBkb2VzOg0KPiANCg0KDQpIZWxkIGJpdHMgcHJl
dmVudCBhIGxhdGUgY2FwdHVyZSBldmVudCBmcm9tIGJlaW5nIGF0dHJpYnV0ZWQgdG8gdGhlIHdy
b25nIHNrYi4NCldlIGNvbmZpcm1lZCB0aGF0IHRoaXMgaGFwcGVuZWQuIFRoYXQncyB3aHkgaGVs
ZCBiaXQgbWVjaGFuaXNtIHdhcyBpbnRyb2R1Y2VkLg0KDQpBcGFydCBmcm9tIFNQSSBmYWlsdXJl
cywgd2hpY2ggd291bGQgaGF2ZSBicm9hZGVyIGNvbnNlcXVlbmNlcywgd2UgaGF2ZSBub3Qgc2Vl
biANCmFueSBkcml2ZXIgaXNzdWUgdGhhdCB3b3VsZCBjYXVzZSBhIG1pc3NpbmcgZXZlbnQuIFRl
Y2huaWNhbGx5IGhhcmR3YXJlIGlzc3VlIGNvdWxkIA0KY2F1c2UgdGhpcywgYnV0IHdlIGhhdmUg
bm8gZXZpZGVuY2Ugb2Ygb25lLiBXZSB3b3VsZCBwcmVmZXIgdG8gcHJvY2VlZCB3aXRoIHRoZSBj
dXJyZW50DQppbXBsZW1lbnRhdGlvbi4NCg0KDQo+IGlmIChob2xkKQ0KPiB0YzYtPnR0c2NfaGVs
ZCB8PSB0YzYtPnR0c2NfcGVuZGluZzsNCj4gdGM2LT50dHNjX3BlbmRpbmcgPSAwOw0KPiANCj4g
QSBkb3duL3VwIGN5Y2xlIHRoZXJlZm9yZSB0dXJucyB0aGUgcGVuZGluZyBiaXQgaW50byBhIGhl
bGQgYml0IGluc3RlYWQNCj4gb2YgZnJlZWluZyB0aGUgcmVnaXN0ZXIuIFVudGlsIHRoZW4sIG9h
X3RjNl9xdWV1ZV90eF90c3RhbXBfc2tiKCkga2VlcHMNCj4gdGhlIHNrYiBvbiB0dHNjX3NrYl9s
aXN0IHdpdGggbm8gZXhwaXJ5LCBhbmQgdGhlIHNrYiBrZWVwcyBpdHMgc29ja2V0J3MNCj4gd21l
bSBjaGFyZ2UuDQo+IA0KPiBXaGVuIHRoZSByZWdpc3RlciBhdCB0dHNjX2N1cnJlbnRfaWQgaXMg
YnVzeSwgdGhlIGNoZWNrIGFib3ZlIHJldHVybnMNCj4gd2l0aG91dCBhZHZhbmNpbmcgdHRzY19j
dXJyZW50X2lkLiBEb2VzIG9uZSBzdHVjayByZWdpc3RlciB0aGVuIG1ha2UNCj4gZXZlcnkgbGF0
ZXIgVFggdGltZXN0YW1wIHJlcXVlc3QgZmFpbCwgZXZlbiB3aXRoIHRoZSBvdGhlciB0d28gcmVn
aXN0ZXJzDQo+IGZyZWU/DQo+IA0KPiBUWF9PRkYgYWxzbyBzZWVtcyBhZmZlY3RlZC4gb2FfdGM2
X2h3dHN0YW1wX3JlcV9wcm9jZXNzKCkgb25seSBjbGFpbXMgYQ0KPiBUWF9PRkYgcmVxdWVzdCB3
aGVuIG5vdGhpbmcgaXMgcGVuZGluZyBvciBoZWxkOg0KPiANCj4gaWYgKHRjNi0+dHNfY2ZnX25l
dy50eF90eXBlID09IEhXVFNUQU1QX1RYX09OIHx8DQo+ICEodGM2LT50dHNjX3BlbmRpbmcgfCB0
YzYtPnR0c2NfaGVsZCkpIHsNCj4gDQo+IFdpdGggYSBzdHVjayBiaXQsIHdvdWxkbid0IGV2ZXJ5
IGF0dGVtcHQgdG8gdHVybiBUWCB0aW1lc3RhbXBpbmcgb2ZmIGdldA0KPiAtRVRJTUVET1VUIGZy
b20gb2FfdGM2X2h3dHN0YW1wX3Bvc3QoKT8gRlRTRSB3b3VsZCBzdGF5IHNldCBhbmQgdGhlIFRU
U0MNCj4gaW50ZXJydXB0cyB1bm1hc2tlZCB1bnRpbCB1bmJpbmQuDQo+IA0KPiBPbmUgcG9zc2li
bGUgdHJpZ2dlciBpbiB0aGlzIHNlcmllczogczI1MDBfc3RvcCgpLT5zMjUwMF9zaHV0ZG93bigp
DQo+IGNsZWFycyBUWEVOIGJlZm9yZSBORVRERVZfRE9XTiwgd2hpbGUgYSBUU0MtdGFnZ2VkIGZy
YW1lIG1heSBzdGlsbCBiZQ0KPiBidWZmZXJlZCBpbiB0aGUgTUFDLVBIWS4gQSBmcmFtZSB0aGUg
TUFDLVBIWSBkcm9wcywgZm9yIGV4YW1wbGUgYWZ0ZXINCj4gY29sbGlzaW9ucywgY291bGQgbGVh
dmUgaXRzIHJlZ2lzdGVyIHN0dWNrIGluIHRoZSBzYW1lIHdheS4NCj4gDQo+IFRoZSBjb21taXQg
bWVzc2FnZSBhbmQgdGhlIG9hX3RjNl9od3RzdGFtcF9zZXQoKSBrZXJuZWwtZG9jIG1lbnRpb24g
dGhlDQo+IDEwMCBtcyAtRVRJTUVET1VUIGFuZCAibWF5IHdhaXQgZm9yIG91dHN0YW5kaW5nIFRY
IHRpbWVzdGFtcHMiLiBUaGV5IGRvDQo+IG5vdCBzYXkgVFggdGltZXN0YW1waW5nIGNhbiBzdGF5
IHVudXNhYmxlIGluIHRoaXMgY2FzZS4gRG8gdGhlc2UNCj4gcmVnaXN0ZXJzIG5lZWQgYSB0aW1l
b3V0IG9yIHNvbWUgb3RoZXIgd2F5IHRvIGJlIHJlbGVhc2VkPw0KPiANCj4gWyAuLi4gXQ0KPiAN
Cj4gPiArc3RhdGljIGludCBvYV90YzZfdXBkYXRlX3RzX2luX3J4X3NrYihzdHJ1Y3Qgb2FfdGM2
ICp0YzYpDQo+ID4gK3sNCj4gPiArIHVuc2lnbmVkIGludCBleHBlY3RlZF9sZW4gPSBFVEhfSExF
TjsNCj4gPiArIHN0cnVjdCBza19idWZmICpza2IgPSB0YzYtPnJ4X3NrYjsNCj4gPiArIHN0cnVj
dCBvYV90YzZfdHNfaW5mb19yeCAqc2tpOw0KPiA+ICsgX19iZTMyIHRzX3ZhbFsyXTsNCj4gPiAr
IHUzMiB0c1syXTsNCj4gPiArDQo+ID4gKyBza2kgPSBvYV90YzZfdHNpbmZvX3J4KHNrYik7DQo+
ID4gKyBpZiAoc2tpLT5ydHNhKQ0KPiA+ICsgZXhwZWN0ZWRfbGVuICs9IE9BX1RDNl9UU1RBTVBf
U1o7DQo+ID4gKw0KPiA+ICsgaWYgKHNrYi0+bGVuIDwgZXhwZWN0ZWRfbGVuKSB7DQo+ID4gKyB0
YzYtPm5ldGRldi0+c3RhdHMucnhfbGVuZ3RoX2Vycm9ycysrOw0KPiA+ICsgdGM2LT5uZXRkZXYt
PnN0YXRzLnJ4X2Vycm9ycysrOw0KPiA+ICsgcmV0dXJuIC1FSU5WQUw7DQo+ID4gKyB9DQo+IA0K
PiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5s
aW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMjAyLXMyNTAwLQ0KPiBtYWMtcGh5LXN1
cHBvcnQtdjEzLTAtYTI5MDhmYWQyNjkzJTQwb25zZW1pLmNvbQ0KPiA8aHR0cHM6Ly91cmwudXNi
Lm0ubWltZWNhc3Rwcm90ZWN0LmNvbS9zL25MVGZDN0Rxb2poQWdPQmcxaVdoM3d1by0NCj4gSElV
P2RvbWFpbj1uZXRkZXYtYWkuYm90cy5saW51eC5kZXY+DQoNCg==
