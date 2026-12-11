Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017488;
	b=UmQHitkIBQTLgVh0nYUpDqNwaHfEc1GiN0v4LkGPxZXUuPk/GWEWo5LpQT1C6kk7q32K
	 +pUvKMMgPtqoYy+TpkOA0vVgJkE197hpT0Ch4uKHdkHM0eNKlk8RSIzrED5sPxmaPAKA5
	 CmlcnBgKbugeCdULn8cCYsqBtw1QXIMvN/NH6qV95t2CJ3+vuKEnnJnyDaocC9qwsT2wW
	 tFpxymYP06OomJQxHz5eEI5shq8nXSFC7xdbwyg3b/XYHFf57PypuIXkz/INNA4N5VtH0
	 FmwHNogB6JFQQlNecDb0mUp/9EAvE4+011PaUEJCFdd4hR8b33WXfRBlMAO9PCMl/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017488;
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
	bh=XiLqPsJeWdDO2vKsd7QUwmAlIg4LHzE9csuDRRp0iCI=;
	b=V4/Sx07J+jsdBjzUh9h51fQ/p4h9YEuGH6OJv5V/K0Iee3WbrWecPigrWqS7NSJTPzkR
	 iq3k+GmFQ/61M7I99rqMFqdXBwllNi7Lywv6eRjSeXitfeGembpBhgWR3T7ASlEzDoGWW
	 TPKOhu8KQMHRwyBHGmlN7XOM93OrOZRlmUilKyJgYYXt3Ee5HX+RwR1Y2gJpWJf311ftd
	 m5QXY8tacW08x0luWFehraQz0QUWJnmF4gdmx65VcJRwfi9sg0u88eaVkKnMWSUV6RBkU
	 n3mDQkBI64qjZepMhJisIU9RPzAJ+9Ktt9tVN9o0O0IjkVyMTx3xl9AV5pzHjS/uXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=FpEwStCe;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5EA606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5EA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=FpEwStCe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1797017487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XiLqPsJeWdDO2vKsd7QUwmAlIg4LHzE9csuDRRp0iCI=;
	b=FpEwStCeiSE/Fm8MdvT0r85PcVujpmMwCCWbc7SjRWe8slZ5313xvY7mB18kLhIKeIglDV
	RFLayrteBG8q4P2d/iY/hnZC5xPbhIR/4DHC+VUSEmnRXoGTGuJD5L5fFFc/v4WBhROK6L
	AbsFgmJX2vcr/NnnL5ImIClTo5A3aiDRCncAfzXcWyHzTIHDsshdvmoG6OKyidxyzldqYU
	auLRQwmK/NCIVras7Ntm03XsX6KlOTFbbrNOE3bc2GpXWQ7/t6mFC9rmeS6tX7m1t0jO7O
	2DGYGbfGGyB8Oc6Jc2/ov4D7RYzAfejqGm/w0/SUGgwEiEtqrglXAU986rQnDw==
X-MC-Rep: binary re single
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010063.outbound.protection.outlook.com [52.101.201.63])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-43-WoYZLFpeOp-HWamy66CGxw-1; Fri,
 11 Dec 2026 19:31:22 +0000
X-MC-Unique: WoYZLFpeOp-HWamy66CGxw-1
X-Mimecast-MFC-AGG-ID: WoYZLFpeOp-HWamy66CGxw_1797017474
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by DS0PR02MB11087.namprd02.prod.outlook.com (2603:10b6:8:296::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:31:09 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 19:31:09 +0000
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
Thread-Index: AQHdgoP75UdlzXV9IkyxPsP7M6ZhOrdLl3KAgAAL+/CAC4SrgIAAGM9QgADjoICAAB3FYA==
Date: Fri, 11 Dec 2026 19:31:09 +0000
Message-ID: <CH0PR02MB7867A80A17CCD032F059494083532@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261202-s2500-mac-phy-support-v13-15-a2908fad2693@onsemi.com>
 <179631999583.3146.12032673410320909910@kernel.org>
 <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
 <willemb.1aa76eaa374e4@google.com>
 <CH0PR02MB7867340B2D16A419CDBA015483532@CH0PR02MB7867.namprd02.prod.outlook.com>
 <willemb.25acf6a5fafd@google.com>
In-Reply-To: <willemb.25acf6a5fafd@google.com>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|DS0PR02MB11087:EE_
x-ms-office365-filtering-correlation-id: 9fcff966-aae1-4f39-f72d-08df57bd4ec6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006
x-microsoft-antispam-message-info: mI9g77wr4K9jBfNoFuWGWYUdZBSLvXoS/KdSzy/n4/+hjFklPbfBMqh6q1Q3RTWa/Muelc+QDyPMRn1TyRzh5A6mpX6ZgYo0ydq5rixjFIPzxv4o/tb5Bh6FzXTDdmdeAPux4SOUzTemSRhI7hM1Q34oEfhdQaw7Pu4sUP3bfWAep20vgxEPSDHCDzbkEehyENI7wQfPpyPXlpAX79T3VATOdrX7HH7OTX+dt+xNnQkBtnV7/ghBizg7SIO+HUVCZAvaFdK7EnWLu/enn+mlFEZVUJUv9O5wfDJYCLig/XdVg+gEGWS+/dyNOWc3hdPLl5QJY/ZvFTzj7vTq6F77kkpIHpM5LTc6+AGU8WB2vX+aRVNWRPHxdSzDH1Q0fe0VBPtnMTUY+AvyToQZz9bvtmeRd/nkenmZ0S2JQSsnJaLJU1m5e8nbdQIBtu1ay57ScWmWMQiTDu9Axl1pQOTk31VPiBWJcs1+YTdZ5l25AuMBPFPQLz2cHYo0A8G9en2ll67m9zyWQ+DumzNQIT2td0t896Ht32L3FGN0/8SfznE6a0tb3hQFvP7edi7YibgsTdiu1RN+kAwO59lrlTmohGJXhLXWZi7Mp8voSqDq1yW5U8mD5UiEOBTD9hBu4eD9OJtcAQIbkMHDFXc3YEMBNRma6frJ+k09oSpWNgqrtOSjhK+2h9ORwH7IZW76UHgrdF/zC0Ak0BYx0KQGMu6rgGir05lLrt/hYxEEEAtoe0k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dG9pZXQxUzAvUVpvcThQVHR6STNjWTJ5NW1JMTk4Z2NkRVVyekl3ckpnM0tN?=
 =?utf-8?B?WjBjQ3lBRjN2MWowckYwMVBqQmVmQ09nRjNhR2FXV3FBUSs0NHJvSU5USXZZ?=
 =?utf-8?B?TVV5c3dOdHJUNU55RldZS1lvaUZsZWtDU015bUlmcE1KcHc0YTlESVpYNHA0?=
 =?utf-8?B?WlBhYTdkdTZ5cXQ0YnFscjAyNEFpV3JBeHlpcDd6MlRLM2RRamxpek5uSmVr?=
 =?utf-8?B?bnhETURxd2tSSnFMRHBMME9RNE41NFgwRDRZbGNpWXZmRjJRZ05TN2ZReVB3?=
 =?utf-8?B?bU1YR0JWTjAwcFliOUFCZG5YTUUxenZrQWZzb0VYK2NFZjhKNi9UZ0o0dDdV?=
 =?utf-8?B?a0VOejIyY0NkenZBaHY1QWJldEFBMjhwcFhLOWdheFJNOGpYK09IZTJJRVIx?=
 =?utf-8?B?U2hmTUdoeTUzQkhadkxhd3NiY2YrSnkzcDNiTmQ0MEZVcGZxS3hjQU04c2Rx?=
 =?utf-8?B?aHVoOHg1NDJsQ0VsU1RreThVMnFURTlSOXZOTWpFRHZoN3R6S0NnbHJOUnZ1?=
 =?utf-8?B?c1YrY0VEQUJ4dmxEVEtjSkVFMWNXcm1UR3NMQ0orWnNYNjIrN2JtTlB1OGNj?=
 =?utf-8?B?MGxqRmxaZzBuVHhpNnVIMS9QcnVrMDVPR0w4SzRxQUh3ZUxreXlDREx6amp6?=
 =?utf-8?B?N2hzT2JyMnZwR2FXbTNiYlNtMmN4OWM2cEZFQWNkQTlZcUtSc2p1ZW1McE95?=
 =?utf-8?B?VTRwRlM4aDZyc3B5MUpCdFAyR3JVMTNaWXg1cWV2bW5NVVV0Q0ZOeFY4QnBG?=
 =?utf-8?B?d21MS0ZtU3g1OTkrck9INC9rWW1PeUJudWswNSsvWEFuR01PSmdDWnhjcktS?=
 =?utf-8?B?amNRVUxQVnBKdUJQWlZCcWFZODduenJpYTBtSThQeW02TFJUejc5M2RNbFl2?=
 =?utf-8?B?cnFWS1JEQ0FpMzNMc0c3SWtoWW5HbWVnT3VwSFhONkZLZi90NU5Ea2hPL0Fk?=
 =?utf-8?B?VitrdExvREZEZERadUNmZzNpZnBvbER6RjRRVXZoRjB3dDA5dTFxWitwdVhh?=
 =?utf-8?B?VHJaYUlSQ3dZRUloNndEUzlVYXVRVDd3ZXJhdGNScHVnNzg1SDdVekNqYVlV?=
 =?utf-8?B?clpzcnJKelo2QmgzMVZlb0tQOWRPdHdQNExXUW90RjZIVjd4S2RrRFBRQkNB?=
 =?utf-8?B?OGdmeWZHY2JaQjZxZzI1dFAvN21PTmw3dnY1Y0dTVWVoTXUvWlVJeE5ldWtz?=
 =?utf-8?B?Tk80QmRueE5IRytSTU5OblJmaEtqM0NwRytudGVQUHgrSENLNDBCRDNoUldI?=
 =?utf-8?B?R0FXSXFYZWkzOVVMejVjVlJ5Q2dxWUowU0dIN0xRaVZnSUNKd21pTE45cjRO?=
 =?utf-8?B?QmdFeStudFB0YWxpdWhpdEhiMVJmZzYxcGFQK2hpeVBLNnZucFcrTmxIWFd0?=
 =?utf-8?B?NEZFWWxTemxBcXdoS0JDY1VHV1BoZm04S0ZqeFZhMUlJaEFxUnNpbjJhRnpQ?=
 =?utf-8?B?aTBDMldqOWlZVEZFTStHUXlySjBpRFFxQ2gzTXk5b3llTnJOcTBVUkZHVldR?=
 =?utf-8?B?dFBIdTZ4NWVSSFA3blp3MGJMUVIvaHF2SHBCOHlLOEJHTFU3aS92bWY5bDZk?=
 =?utf-8?B?ZjdZTFk3NjJ5ajhxNjNOSnA1Tzg5cFN4WHZVUEdGaW1mMDgxYW1jdXhEbUJw?=
 =?utf-8?B?VXlqQzRVd1ZTcG9SRVdlbHFnL0R6QUNWNTBsYzlRRXZSTWtHWklqMWVSNFFm?=
 =?utf-8?B?eGNTYm9Tdzcwb05tNE5MU2drMkFkbFBOWGs4MmExcVJxTXRQTlA3cFZuN3pn?=
 =?utf-8?B?U0xjL0dkR1NzU1k4N3RFMGduRUZFNDNVSTZEU1V6WjY5NjFrWFdUdVpwTnh4?=
 =?utf-8?B?aTZpRlptYk5wQjRLSU5JS2ZMT01LUWZIc3Z2SG1sMnAvdGJ2aWhNdWhkL1FR?=
 =?utf-8?B?aHdtYVlEazlEVHpVa3RYZ202K0VraDRVU0p6TjR3MUNBcVpLaHZZTXVCcS9K?=
 =?utf-8?B?SjZtOEt1Q3drWEFPZ3pxL2wrR3FqY1lWaGRVb1I1K21RWjR5T2xMNEIyZUEy?=
 =?utf-8?B?c1lCVXlSTTlTTWFFWWllV3pwOTZYd1lXdmg1Y1g3eUhGUEdGWG90WGlra24z?=
 =?utf-8?B?c2I3bWdXcy9raVN6bCs4bkUvaEdwejREbU90QVZJYWQ5V1JYeUpJY0xGcFpI?=
 =?utf-8?B?WnFsRjNJM1F1TmVaS2wwWUUzdXl5eUVlWHBJV1o0bkd6VWZua2dvSzJxVG9p?=
 =?utf-8?B?ZGt4M2YrL3lYVXFvTjdBcFZMWWh6djJYMmV0cUVyaTI0SlRnMHBaTCs3azJn?=
 =?utf-8?B?Y2syQUo0Znh6NTFBQ2xnTFRPVXk5dnBnRUpRbmt6eGg1elczUEsrUkZyOWMv?=
 =?utf-8?B?LzZjbzcrZ3FJS3dwY0oxSm55QzhRQTJJaDA3K2krTGlkTTBpMHBnQT09?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Toz5jZx1LN8Dxedl/jgbmw9OOnSnoo2V+9A3pIAie3wEaX57uQ/5FmX0J7/X6o5kloHUNvcIlGRSB5sjPStBzcQHrT0TlqnDEqQ087jaWNzETA1+pNOcOYQix/4Uw3jOyHJ8pQ5qjWXRwwHL6K7WnOY5lEISAoplxJppGmt1WZEr2oLxt9+Vc72EtHIAXdeXFdsxBqX7rfJhZBWaQ7eYtvZSFCmFyvePa3tDCj7Vm4wdI1KU8diavKq7Q9rtNyXEtByYEOuI3sVSIBXDe9qt2D5ZUKW5S9NTcLmTChRHAsEaAOp4yOXXNJ1EczE5D2dhpaGDpbXlWH4qPHD7UQ93sA==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fcff966-aae1-4f39-f72d-08df57bd4ec6
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 19:31:09.1821
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WFZ/EW+oFa4YBlYVx6ruTlubUqYBGbHj3rX/wQQ12rUrKUfM/RA983/5k2zjWHui/fg1F65tt++Fdz78yTu4349NFp7AMYv5DgOP+zTx53E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB11087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rpX2SMMMr5qDVKaaw-HBfvcjTGTCz68lh_8bMaZaon0_1797017474
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IFdpbGxlbSBkZSBCcnVpam4g
PHdpbGxlbWJAZ29vZ2xlLmNvbT4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciAxMSwgMjAyNiA5
OjI3IEFNDQo+IFRvOiBTZWx2YW1hbmkgUmFqYWdvcGFsIDxTZWx2YW1hbmkuUmFqYWdvcGFsQG9u
c2VtaS5jb20+OyBXaWxsZW0gZGUgQnJ1aWpuDQo+IFN1YmplY3Q6IFJFOiBbUEFUQ0ggbmV0LW5l
eHQgdjEzIDE1LzE1XSBuZXQ6IGV0aGVybmV0OiBvbnNlbWk6IHMyNTAwOiBBZGQgZHJpdmVyDQo+
IHN1cHBvcnQgZm9yIFMyNTAwDQo+IA0KPiA+IEhvcGUgdGhpcyBpcyBvay4gSWYgbm90LCBjZXJ0
YWlubHkgd2UgY2FuIHJlLXN1Ym1pdCB3aXRoIHRoZSBjaGFuZ2VzIHlvdSBzdWdnZXN0ZWQuDQo+
IA0KPiBDYW4geW91IHJldmlldyB0aGlzIHBhcnQgaW4gcGFydGljdWxhcjoNCj4gDQo+IEF0dGVt
cHRpbmcgYSBiZXN0LWVmZm9ydCByZXN0b3JlIG9mIG5kZXYtPmRldl9hZGRyIG9uIGZhaWx1cmUg
KGFzIHNpYmxpbmcNCj4gZHJpdmVyIGxhbjg2NXhfc2V0X2h3X21hY2FkZHIoKSBhbHJlYWR5IGRv
ZXMpDQoNCg0KDQpMb29rcyBsaWtlIHRoaXMgaXMgdGhlIHByZWZlcnJlZCBhcHByb2FjaC4gU3Vy
ZS4gV2Ugd2lsbCBhZGQgdGhhdCByZXRyeS4NCg0KTGV0IHVzIGNoYW5nZSB0aGUgc2VyaWVzJyBz
dGF0ZSB0byAiQ2hhbmdlcyBSZXF1ZXN0ZWQiLiBXaWxsIHJlc3VibWl0IHdoZW4gcmVhZHkuDQoN
Cg0KPiANCj4gSWYgdGhhdCBzaG93cyBhbiBlYXN5IHBhdGggdG8gcmVzb2x2aW5nIHRoaXMsIGl0
IGlzIHByZWZlcmFibGUgYXMgbW9yZQ0KPiByb2J1c3QuDQo+IA0KPiBJZiBub3QsIGZpbmUgdG8g
bGVhdmUgaW1oby4NCj4gDQo+ID4gU2luY2VyZWx5DQo+ID4gU2VsdmENCj4gPg0KDQo=
