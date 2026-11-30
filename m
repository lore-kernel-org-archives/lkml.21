Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.153.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022504;
	b=3YcoxxTLopJB0dJGccN9FjBHMbqvK3a0ugeOHQG5JntxcHO/T4AHSSjneS58QXG8yPNR
	 QmYuQqgICJ7oqBllFO7lOz0VSNNYNuG6a+Y63Dkg1A84RK6RNMgn9MWgnUVeCNYPWCkQA
	 qC2qgDMNwe28DlzggSEfgArpR8YuQtM38clal8frnUi4KqoN/IlfyPpzQ2iW0YZdSFQGt
	 4dznpW2q5dADxG+oE15lQK3B/K5zv/Q6IvTaBXYnSUfeR3rT5eorY032a8MuIDfseCEhS
	 8UIFzpfRVtfoQ+YwGWdR5RO8zdIgUE+xZ7ULcZB9rGk/UvxauGVfdChQeb5Rw5lEIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022504;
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
	bh=CBDvT1NH9UsX7DJBUVlJJbszWYpwk9qfJKgL2VYsz1Y=;
	b=Z2bpYqSuNGjuv8zEPMvRsaP5BvvREqpRByqAqfGWORBq5KMucJsWefY5gDk2DHDp+HH6
	 7EgX9mwL6atEivocTpgy83mOKIaXzpgEe/POz+x33Kwau71ECaF0LCkCUn7bY+dfTaRhX
	 iePQVnHUAWLIWpW4J8tZix/LAfSC/caBVE5/OWHzHye4f8U/skw5tHGQA9HNFiOPJ2Jkv
	 r/dDJVCpV8fni7RWwmIhG6NONL+9nD0OemJrL2pfvqoK41SgaIdLmQGrwK4QrFVXEUkoo
	 q9id55b6aO7Pv+TWLdwGS7bWbJc2idBVfMq+2zhvV5PQh9q846qqODj3TmjKgH9k0XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=HPs1Aa7x;
	arc=none smtp.remote-ip=170.10.153.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.153.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C18606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C18606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=HPs1Aa7x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796022497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CBDvT1NH9UsX7DJBUVlJJbszWYpwk9qfJKgL2VYsz1Y=;
	b=HPs1Aa7xUKy8iA7mkpanY4BZuEXSU7fwyKNXP9eSFOe5kQYuwV6jauW7CuVUoUxcBcTSwh
	DzArl/nzjhe+YgOBtuhpPSb6qTTflwF02+tMPqQ1rbTvCF6giaf66zRSXDdhkQTLlJJvqU
	8UCH9DfeTn2rHSHaycyh5eIr8s+un2LqDLRdWuNzDdFPGBVmpwAgnCdOdDteJWiXqlkeAU
	UBvlsARTjC9uEapx4SGPf4HVyUJDNCdewf+Jl4yZD9APFw0Q+8R0pNzOMR5lGh/opJ96wM
	GI4v4I3IMpYJikcR4ZhGJnJuygJxVA7vrGfg/laEfmmPX4/MI/NCkZwM5irjHA==
X-MC-Rep: binary re single
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010001.outbound.protection.outlook.com [52.101.46.1]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-16-T8RZidNgMCal8RxakdkcmA-1; Mon,
 30 Nov 2026 07:08:04 +0000
X-MC-Unique: T8RZidNgMCal8RxakdkcmA-1
X-Mimecast-MFC-AGG-ID: T8RZidNgMCal8RxakdkcmA_1796022478
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by DS0PR02MB9125.namprd02.prod.outlook.com (2603:10b6:8:131::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 07:07:55 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:07:55 +0000
From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "robh@kernel.org"
	<robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "horms@kernel.org"
	<horms@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "piergiorgio.beruto@gmail.com"
	<piergiorgio.beruto@gmail.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "jerry.ray@microchip.com"
	<jerry.ray@microchip.com>, "ciprian.regus@analog.com"
	<ciprian.regus@analog.com>
Subject: RE: [PATCH net-next v12 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Topic: [PATCH net-next v12 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Thread-Index: AQHdfGCb6/SNgqYSwU28EGVLDdLHDLdEOrAAgAH9H8A=
Date: Mon, 30 Nov 2026 07:07:55 +0000
Message-ID: <CH0PR02MB7867BFA779198336C329DEE8834E2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261124-s2500-mac-phy-support-v12-7-3575855d99f9@onsemi.com>
 <179591261088.3135.11468838555901711637@kernel.org>
In-Reply-To: <179591261088.3135.11468838555901711637@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|DS0PR02MB9125:EE_
x-ms-office365-filtering-correlation-id: cf8ec716-c37f-46da-7846-08df4eb0a83d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|5023799004|11063799006
x-microsoft-antispam-message-info: UjuHAoURqN8Ub9MrZAqfOFD440Ds85ovbPFGVWq9kSMOHZBn6T9iCiVThlo2TJ3KFSAU3HKWqnRMqV5J81+4D1yo+Vi6kASm5rAoJq0Wf9Mko1nh/eCW6rSjy2N37xctE1jA/Rqbv4MBXW5sAxni6zIC/KnSMHn/kTa0OG/3dwhW8ELzZSTswutZBghH4anuFna1yAvYvphAf4un+CijVF3UVciiwWUCZr4XjU7TPUBfxVnmTLiJQ4qFOwgZshB7ZS7ERSp0+kVHp4IGJcPp9SNaomNgAqGxs25IIlwpp46BqmnpTpisEn4hRU915s+6zYnsAGHs0JWOasb5xfKiXj3CcmiofKjS1AlqcOyXFk5pS+LjTP2TBrKVo8nkCXO35BEfLa+IL91TAyofy7CKXWCGh7/Mm8EXfpHYeKxLiCknwMO5itZNWFj2R3hGEf4cRnIHthH+LuuFc1tIyioeVw35giYaFMTMKo4exqSSqJ/F8LkLdSyJlHdepT9IJlXrhP41vM1YqAH6/2JtA3vTxKW6Y8yRrCTbLb8WJVs/wJzRjSLSaq6pfYM3tuQAOEL9EMyT+/B/wbdqbCk7cz24x967UFlzdihAdGguGVCuJ6M9IsbMLSX42660MNryHs/XddwM+7PAk3p9WTcXFMn7G4Za1eAIfQCpvJqunoYOdB4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTR3ZFJtdlF4dURxL0diYmRyM2daRGl6cnB1YlJMekE3MkJBTCtJNkcwazJm?=
 =?utf-8?B?RUhnWUwzQVYrbm1IZVcyNDlSV2xJRFVzU21aUXZXeHJkUXY0cGJlR3dBMlRm?=
 =?utf-8?B?RVBTYzhGYXRQQVFWSnY0NkJwT0cxY0RETXQzbFNabnBtdC9RVElRaTdKVGxa?=
 =?utf-8?B?aE9FeTg4SWZmMXcyQjFEVk9KTHhZdnIzbDQ0b1FrVUpNOGl1SHZIOGQ1Sm5O?=
 =?utf-8?B?QW5CQlFzMFFBMVRxbVlWN3cxd0NSdVVpaDlFc3EzTlpwd3B4R2ZLKzU2VVlu?=
 =?utf-8?B?bUV0MFVpZWowdmJTeDh5TjFuekhEOE41eTNUYkxoSmRadTFWdUMreUdLVU5Y?=
 =?utf-8?B?aEtNVHFYc2Q0VGZ2VXJYcWpMUXJTdWVmWVlxZWFZdHMrRWZLTWxsQkE0ZFor?=
 =?utf-8?B?MDZUakdYSFlGZE9IbllROStCTE9za05aZ2Y3WTlGbURubFdMNUZvd0NUSlBo?=
 =?utf-8?B?cTFOMzVPalluaWFXQnNHeGJhaEtCRjRuWEFiNXYycmhZRi82dXBCYUJxcjV4?=
 =?utf-8?B?OW1iRFJyRzN0dFNjWEZTK2ZMcGlnUFpNd0hFZCtWR0R0ZCt0ajB0elZuT3Ur?=
 =?utf-8?B?Wm4zSWpxNi8yUldJN3A3ci9GSC9keXFZRWpGbGVUajFVN2FWU05rSkUzRXIz?=
 =?utf-8?B?cDRQNXU0WUF1d09uaVNvajI4emx1cWVJaFg2VzJLZWZSK1B3OXVQTld0TmNK?=
 =?utf-8?B?L08ydWZkT2lNeWpVZWtzcDVSZWNaNm5rbndJVEFxZHdnejFoWnBXZ0toKzNW?=
 =?utf-8?B?cDFuUzJOc2R1MHFUZDdsNDhBRjF3aDExOFZQdjNiZHhPKzlSemFISFZISWRp?=
 =?utf-8?B?TFp3VHEvMVJTdElaL0lFVVBHYUk1TE4vUS80a1VrTENrYnVyTkdlZmhIbmtK?=
 =?utf-8?B?MkxVMTVmalBEay9PWGllWEFsWCtPbFU4M2FEdW12OStlSXlsUkthK3hLL1RQ?=
 =?utf-8?B?K3hqdjF4b1dXWjZwRjZrQVVYdjNLQ3BXbmptc3VEZ2g4MkxnMU5SY3crM2Jn?=
 =?utf-8?B?ZWljd3o4azdnbURXQVBJYUJvQ3ZjZmI4aWd4akFFbDl5alhyRGVTNnlJSmkv?=
 =?utf-8?B?UkUwbUZZTm9sYU0zcGduZk9VODlnN3k0a1dVUTFUSnRPaVFFY3dFTHQva09N?=
 =?utf-8?B?V2JIMCtlNHpVODZBUVRoZ2JGUDdQWlREazhia01Bajc5am1CRGh4VkQwMDZE?=
 =?utf-8?B?dHRJMDB1V0QwTVZmbncvczlwUytnaDVYUkx4U2IrblE1RlV6eXphWTRFL1lj?=
 =?utf-8?B?bHFYdGZucFA4cGtiNWp4WGlmVXh6Y0lldk5ITTNWc0dBUm54MUo1My9LRys1?=
 =?utf-8?B?RTJxNTFEY3hzdVg0a0dCTUFhODE1TEcxamZ4bmlXZmhjcURZSDY3R0QxVlRO?=
 =?utf-8?B?SGtHMkNNSkJncGZMekpkNnVDclFNSnJDVDZzWFFhUFlMTlZuQjlvQnRiQzdX?=
 =?utf-8?B?bURpL25Qa01CdXF4S3l3aU1HUEM4c3cyWnYrQlEvZXo1YVNXQVlsam1FR1Ba?=
 =?utf-8?B?RjIzakZ3eEZPYnFXbldLSitjU0Vkb3E1QU5lTHl6RktyTCtIQXp3U3hROVJF?=
 =?utf-8?B?STUyZlo1eFZ6L2FkQkNvb2hUYVY1OTd4Ym9uNHNHS2Y4ZVpHay9qSmt5S2dI?=
 =?utf-8?B?TFlkNVlXM1dZNkJVVjFnNml4NHBUeVpRdHJCMEtSWWQrdVQxK0czZGtpR0xs?=
 =?utf-8?B?Z1ZtNjdJcnNCaVdoK0Z3aG5KL0FhU2xJMTZ1a0gzMjZyOVJmT0tQZ25sZlkw?=
 =?utf-8?B?QmZ6UXRUK0crak13QzZOSmNNTDN0YTllV29vUGw2YVR1KytzSkllMGZOSlJU?=
 =?utf-8?B?WCtRdkdTRlJEMVhkWUhaL29ES3gxclJiZ3p3N3Y2WGRySFJ2TWVKVkhxam1h?=
 =?utf-8?B?RU45eHQweWt2TjRYSkMvWHFQRCtSUlhTNHo1OXlRUVc5ckwxdGFSS3p2clhN?=
 =?utf-8?B?OGJwNEdKQXB0R1l5ODM1dmh0VlVFYlE3N2ppd2pKZ2toQmwyelkybkJpbXZj?=
 =?utf-8?B?SDIwUGxOY2JwQzdFMXU0Ym9WczViM3FVTkx2a2VCYzYzck0zc0lKRUxGR2Iy?=
 =?utf-8?B?TFE1cHU0ck43cFFRSDIwNXlHQWk5R2VROURKdXlYWnJ6UkxDdVlxa2E3WTFH?=
 =?utf-8?B?Q2J2QlVEa1NubTI2eVdrQ0F6YWl4SUpyb0F5R3BGSEsxSnpobkppem9Vc2w0?=
 =?utf-8?B?SHV6YmxpR3JBNkszYUl0azVDeWJFMXV0WFZIOXd2TkFzRVo4MVlzMjNwNUVi?=
 =?utf-8?B?OVUwQlIzYWNNNDlwZVNPOHdtUldoOHNOL1VEOWFQY1RYcjQ2TkY1a0pJTTR1?=
 =?utf-8?B?cEQxZkx1MTVxV0s5emY0OWpGd1dQZ1NQV1grY2lLL25ZQ2c3emVBc1pRQWhj?=
 =?utf-8?Q?mqpN2e2Yzqnlioro=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: njGuhDCgsNhoBbw3SRbz8VT8FDOg3+Z/sjd4F6anj36Qum440SCdKxMQ2ddZiQxZvNUvROg5RUGi2oe73C1ZLsKXSQtHgk1gr9t9dzQvQKs/HBVYByqWd96RskVEnvdbyQZXXSOcvmD4sk4D2xpxvAEdr5dtVzZo2NSimr1n1UHtbf4yinAcCExppJQTXwHvBfWGuHKuSHMhPRbeRImWC3igwJ6o+rIy2ad+rVyixEGhk7nQY69Koeh9kI8lgqSx0MiF8zbfJ+687jCpFQK5YC1HBdWX33P4aoQrf3XMVjxiUJK5d9lGOAabw4hG4egc74DSWdP/3asnjfhpX++Nqw==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf8ec716-c37f-46da-7846-08df4eb0a83d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 07:07:55.3247
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VThwkqU2c0U3m8Whu4EM40uHmhA+yM6gG6EfegwWSkBnfrXe6eLeLbGYsFtd18jpffHZzWbQyCSGyZNC0rm9dRZSZKSxcQJU6ZKaKfvglyA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB9125
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RCFB5qy0bPriCQR_UHLmWAfmNYHu8zCfFaARZKYfx-M_1796022478
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IG5ldGRldi1ib3Qrc2FzaGlr
b0BrZXJuZWwub3JnIDxuZXRkZXYtYm90K3Nhc2hpa29Aa2VybmVsLm9yZz4NCj4gU2VudDogU2F0
dXJkYXksIE5vdmVtYmVyIDI4LCAyMDI2IDQ6MzcgUE0NCj4gVG86IFNlbHZhbWFuaSBSYWphZ29w
YWwgPFNlbHZhbWFuaS5SYWphZ29wYWxAb25zZW1pLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRD
SCBuZXQtbmV4dCB2MTIgMDcvMTVdIG5ldDogZXRoZXJuZXQ6IG9hX3RjNjogU3VwcG9ydCBmb3Ig
aGFyZHdhcmUNCj4gdGltZXN0YW1wDQo+IA0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENh
biBhIGZyYW1lIHRoYXQgd2FzIHNpdHRpbmcgaW4gd2FpdGluZ190eF9za2Igd2hlbiB0aGUgaW50
ZXJmYWNlDQo+IHdlbnQgZG93biBzdGlsbCBjbGFpbSBhIGNhcHR1cmUgcmVnaXN0ZXIgaGVyZT8N
Cg0KDQpZZXMuIERyb3BwaW5nIGFueSBxdWV1ZWQgZnJhbWUgb24gaW50ZXJmYWNlIGRvd24gd2ls
bCBwcmV2ZW50IG5ldw0KdGltZXN0YW1wIHJlcXVlc3RzIGFmdGVyIHRoZSBjbGVhbnVwLiBXaWxs
IGZpeCBpdC4NCg0KPiANCj4gT24gZGV2X2Nsb3NlLCBuZG9fc3RvcCgpIHJ1bnMgYmVmb3JlIE5F
VERFVl9ET1dOLiBUaGUgdmVuZG9yIHN0b3ANCj4gY2FsbGJhY2tzIHN0b3AgdGhlIFRYIHF1ZXVl
LCBzdG9wIHRoZSBQSFkgYW5kIGNsZWFyIHRoZSBNQUMgVFhFTi4NCj4gTm90aGluZyBkcm9wcyB0
YzYtPndhaXRpbmdfdHhfc2tiLg0KPiANCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBXaGF0
IGhhcHBlbnMgaWYgdGhlIGNhcHR1cmUgZXZlbnQgZm9yIGEgY2xhaW1lZCByZWdpc3RlciBuZXZl
ciBhcnJpdmVzPw0KDQoNClNvIGZhciwgdGhlcmUgaXMgbm8gZXZpZGVuY2UuIElmIGNhcHR1cmUg
ZXZlbnQgZGlkbid0IGNvbWUsIHdlIHNob3VsZCBzdXNwZWN0DQpFdmVyeXRoaW5nLCBldmVuIHRo
ZSBoYXJkd2FyZS4gV2UgcHJlZmVyIG5vdCB0byBhZGQgcmVjb3ZlcnkgdW50aWwgd2Ugc2VlIHNv
bWUNCmV2aWRlbmNlLg0KDQo+IA0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IFdoYXQgc3Rh
dGUgaXMgbGVmdCBiZWhpbmQgaWYgdGhpcyBDT05GSUcwIHdyaXRlIGZhaWxzPyBCeSB0aGVuDQo+
IElOVF9NQVNLMCBoYXMgYWxyZWFkeSBiZWVuIHdyaXR0ZW4sIGJ1dCB0YzYtPnRzX2NmZyBzdGls
bCBob2xkcyB0aGUNCj4gb2xkIGNvbmZpZy4NCg0KDQpJZiBTUEkgcmVhZC93cml0ZSBmYWlscywg
Y29udHJvbCBwbGFuZSBjb2RlIGlzIGxlYXN0IG9mIG91ciB3b3JyaWVzLiBJdCB3b3VsZA0KYWZm
ZWN0IHRyYWZmaWMgaGVhdmlseS4gV2UgY2FuJ3QgY29tZSB1cCB3aXRoIHJvYnVzdCByZWNvdmVy
eSB3aGVuIHVuZGVybHlpbmcNCnJlYWQvd3JpdGUgZmFpbHMgZWl0aGVyIGNvbnNpc3RlbnRseSBv
ciByYW5kb21seS4gU28sIGJldHRlciBub3QgdG8gYWRkcmVzcyB0aGlzLg0KDQo+IA0KPiANCj4g
LS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5k
ZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMTI0LXMyNTAwLQ0KPiBtYWMtcGh5LXN1cHBvcnQt
djEyLTAtMzU3NTg1NWQ5OWY5JTQwb25zZW1pLmNvbQ0KPiA8aHR0cHM6Ly9uZXRkZXYtYWkuYm90
cy5saW51eC5kZXYvc2FzaGlrby8jL3BhdGNoc2V0LzIwMjYxMTI0LXMyNTAwLW1hYy1waHktc3Vw
cG9ydC12MTItMC0zNTc1ODU1ZDk5ZjklNDBvbnNlbWkuY29tDQo+ID1uZXRkZXYtYWkuYm90cy5s
aW51eC5kZXY+DQoNCg0KcHctYm90OiBjcg0KDQo=
