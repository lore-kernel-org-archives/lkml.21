Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.153.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904448;
	b=LymlsGrUDj0no6n/Htfl++FeutOPOhknKDH5vXMITYTzF4KLtPG22CzWIzddFp8E4arr
	 bobcGLvo9E6fTIlQmD5xQmJCDhPVsKU0NEl+JD+u+HHvS5Tc2QffwYCO23CsSSOg2JzJZ
	 QLIWZU2CxS7FmAO95V4wftKGQMxthaXHhH4HyJiH+QOaDr8m1uHD/KkPNoVj9hOhwtTib
	 fYzjOw+32kGrpF4PuhwtWheTJI/8HMt2P9vDX7rQJOo4GAN+8BEJGMYWtHlBIU5FFkFpH
	 Xbi6766CfYxjnWLoa1HZzPyuq8NUfVGK7Vsp2Wddk2CfDTzrnwKP/pVcWxKwSpS0sjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904448;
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
	bh=1PT4MP/ys9hXqYU2xgNfBgh2WZBDH0obAMpOUJutoR0=;
	b=VL1l4xNEbkI6KG6+IWCmY2GMr6pujoq/+ItXcnBNtPAqhphIMzDhVrfVCTJEX1a6O2eS
	 +bPuGr0HT4dB0T4xV7KBCHeuwwhSBmjWfN2iW4Zw7Pux5aqtMrkTFHvbS+H3D1uMW3f2D
	 dg0DeRtHuhNL5jM2tJ0DlKZl5zqok4BO4UNLTChUR+LiQGK02DvkAa+FML87zKe1ETsHC
	 6JMAhiuTSefBcugiQCmMmgg+uHg/+XG0G16s9EG2xxbaCNbwVB/aUqXVHjyhq1Si+G4GN
	 en1+9ERtVK/DwVdPl5Eb2ds03j9G47D6LVIxXUFABkXh2Zh12X0Bdm7eYRT4mCnTyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=FZNmvUmp;
	arc=none smtp.remote-ip=170.10.153.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.153.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28E0606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28E0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=FZNmvUmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1797904441;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1PT4MP/ys9hXqYU2xgNfBgh2WZBDH0obAMpOUJutoR0=;
	b=FZNmvUmpZesdf/ixgfGcuxbdazQxiGrSRNhRULyzuClkvT03WZYfcFaFQvhETktFkTbRAA
	F0tuHvIMfsmTHoJjn+IofOPuybDd++WS/57CTpj04xM4Dx0RtecZftY5LuBTy/CmeN9HCw
	y2r6NF1sXFKPV9Wgo/G+D0zkLHPJzK5Dk895fbgp+XEzyZn3RN6tOoTPZ5cLrEse0zviNC
	UHhYmO8MPaC0mrjege1AoiIDaooq27xb9loz4o215CkEepEQ9zybc/e7af21hHYC3ycBSy
	CPQPLAzedESinBlFsjBBpld93f5oeYeTZZieLnhEP0qQ1HzfNsRGcoZNXmqpZw==
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-64-qBjgU1JfNJ6gmzuKPX76mQ-1; Tue,
 22 Dec 2026 01:53:56 +0000
X-MC-Unique: qBjgU1JfNJ6gmzuKPX76mQ-1
X-Mimecast-MFC-AGG-ID: qBjgU1JfNJ6gmzuKPX76mQ_1797904433
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by CH4PR02MB745452.namprd02.prod.outlook.com (2603:10b6:610:505::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 01:53:51 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 01:53:51 +0000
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
Subject: RE: [PATCH net-next v14 08/15] net: ethernet: oa_tc6: Drop frames if
 footer has FD bit set
Thread-Topic: [PATCH net-next v14 08/15] net: ethernet: oa_tc6: Drop frames if
 footer has FD bit set
Thread-Index: AQHdjCRGuAIHfm9TRku/W7OJ/dwIo7disG8AgAWk8PA=
Date: Tue, 22 Dec 2026 01:53:51 +0000
Message-ID: <CH0PR02MB7867F737259E73BD0D5502428358A@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261214-s2500-mac-phy-support-v14-8-75475944266b@onsemi.com>
 <179759393409.3147.11746380940386364201@kernel.org>
In-Reply-To: <179759393409.3147.11746380940386364201@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|CH4PR02MB745452:EE_
x-ms-office365-filtering-correlation-id: d906c815-fd22-4409-1223-08df5fce6d5c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|38070700021|22082099003|18002099003|261009223027099003|10067099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|11063799006|5023799004|4143699003|56012099006
x-microsoft-antispam-message-info: pndqQRJnVN9DirRGpp7z4u4mFMG5i5OKzM65DADqaZCnzmG76QPwHO7iw4d6OMpSEi5aEn03e3S86e+Xl8BmB8FzLPViaKg0uBkw7Q5AdhD29zB2Fr6R01Wjh9N8fzhR0W+19S9z5leK9xQ7zSKjvxfvrZjfaTg8oaeqJets6pwrFvjMAM8O2ZPAvOROSqA/0vBLgv6H3Tb8aQTFgQ4vjf1Y3LLUcdkUFY2yxnfksVWbb/ACSymKPEib9kyKkcwUP40vX8cesXeK/JkkPM/WZhFod2dzsoj5Xobs927T5HlEVhcqaPl7AJIexozP4U8QACqhHcwDeivOhD3i4C4RvxYinkgOes4DSIeOinWEXRW5zFw0P8bdDB8iKgfL+dnbPUqd9sw1LUeydd0BSfHGgpqFYIg6bfWLfarb6pLE5Tyg6j67ibqqVhh+gs2qgYSk8aN33KoXO4LX5KOix3PLYICo9mZsOAWM2Wm2n/9JRTvlZs0XtdZ7jfifnkIn0Kr5KxKXvmbzX1F01rsTvGgvLDmRPO1wuvMujhcy1vu4FnirjLfolsyR5a1bn1htswKhKpTbTqjDZhq975nWt5vL91j2VTzJ1GYvfOF7fcCHWtYxhvyPAGWAfd5X/0mNRbYSqPuJaAmX3o6PkY94JGqRqIZJllNqJ9SdyA6S/90ILE8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(38070700021)(22082099003)(18002099003)(261009223027099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(11063799006)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YlFWenV2MDhKVDJTTk9xc1VPTWpaRW9NZFFIOXdNNzZZLzBCWExtYlVxamlQ?=
 =?utf-8?B?cmZSakVZN29mRVVkSEFja2NtblNpdEtkblQrd0VsRW4zMlN1V1A3TGJLZUg5?=
 =?utf-8?B?dDB5dkxUM1hPOEFndysyRW5BOW1KeWFOaTNESVIvbWlYc3hwNWUwc3NSNGh4?=
 =?utf-8?B?OU01TUZpeHBVa1V3YWdLYWsySmpOcVZIZGxUQW1Ya01NUXNlMTVRcmw2TW85?=
 =?utf-8?B?cGkvb1hUZ0Z1MWtSYXBuUjJNei9YL0NIRzkwNUZxU1ZJWE5WSmxwbkZXRThY?=
 =?utf-8?B?WDdxZW03VDBVKzdZSW5nSjBFZFJFNnpBcXdVUnJWTU9xcThxSHVFakRrcE96?=
 =?utf-8?B?Vld1c3U2K2NlK3NpTm9DQmVQOTBDdEFaOVJuWDJIOWZuZ25pRGlJbXYxRWFS?=
 =?utf-8?B?UVp2bmhIWFNtTndOMHdOUzQ2QUdEMStRZGxyS3AwSENqS2VKVmlZTE1yTzEy?=
 =?utf-8?B?VGd3SlNwc2MrL0lRRmFBald3N0w2OW95QXJIdzJwTjZRcUY3L0xDZElqUjJN?=
 =?utf-8?B?cTJrc1BOYUJPcEZVdW5hbHZIR2x1eW81NU9mN0hoNlJDSWJDYmZqY2U5THpK?=
 =?utf-8?B?bmsrWk5ELzJ6a3pmaVJLNkNJYWtUY1V6NGwxdWp6SVJhTFNhcEVqT0Z2NDRu?=
 =?utf-8?B?bXZOdDJBc1dKSnFWN29FeS8xMUhEa1Z6WnpJWnVyWUw5T1ZHRkR1QlJiT002?=
 =?utf-8?B?aC96RGdzNUQvaDl3VVJ1bS83MlMrT3VyYVo4TEhTdW5JdjJDOVRKSTZ6c2tz?=
 =?utf-8?B?eFFnVDZZajVuOE1WUkR4NHlidE1TajJPWEM5aEIrZTlRZ0psajJOd0xHZjR6?=
 =?utf-8?B?U1dqVXF4eTd3YVpES2xRYnZLVjFLQmZVTkhFdjZFWHliWGxYYm5BT2JGTWFy?=
 =?utf-8?B?amltd2tyeXEzRzJkbDNhWmFUOTVUVExtOHh0Umx0Y1RySVdzRGFQYnBUdDJH?=
 =?utf-8?B?R0pEc05SeForV0VQZEZPbVI2dFplbjdSUitubHlpdUUvcU5LOVgxZVRlMnI3?=
 =?utf-8?B?YnQ1NTZQejBVaCtFK2RQZlN4SDZVcDJzL2pUcUtab09zOGIvcFNBdTNMUVN4?=
 =?utf-8?B?SFd1K2pHb3AyQ1UzaVN4cXIxODI4dk16bVFrL1NqdjJmaWsxeGMvYWlmSzFz?=
 =?utf-8?B?NERoRzdFMlU2K1d1MzRaZkx4TXhMYnJGbS9vS3JFOEVPQkEyaTFVazg5VGxP?=
 =?utf-8?B?VDAwS1BXbEJCUVF2WUdWL1E1OGZEOXNkQ3J2djJYRTEyTDVGU25hRk4zS3Ji?=
 =?utf-8?B?VFBYcU50eHdZVEV5NUduYStqbWZ0V3VDV1hVMVNIclNyWlQ2eTZYMUxaa0F1?=
 =?utf-8?B?Y0t2OXcxcEV4UjNtM1FVamF4RlpiRGM5d3VvVlgwcGQxUHE1d1BiWmpjZVBm?=
 =?utf-8?B?VzFCRkV2Mnp3MFN2MkZobVIzUDduZFlabTcvTEMyYlZuRXJ6MjFGNEdqRlMy?=
 =?utf-8?B?S1FCc1U4WFBBVXNRVUVwbzVaaTRGZ2JzVG9wczFnQ05UWURIV0FLMXduRFlm?=
 =?utf-8?B?UmF3MjVYMzRmWlZlaldhZ0dUN1lmQUpLQm1mdEdMSWZwVy9zeFVPdFc5KzFX?=
 =?utf-8?B?SFI0UW12cXJzNTdwSGI2UjZWMWlCSmt1SERtTFJwaWRaSkhaamVYVnVMT2xL?=
 =?utf-8?B?bTlJbnhCN3RucUFnMHBkOXlWYitJWCtoMDNSWnd3eG5aRVNpN0pMU2ZjUlRx?=
 =?utf-8?B?eDl6ZVlSeU9Ta0RiR3BQMFhsY2NnYnQxYldNbXRRNzBnT3V1VU9lV0FLTHlF?=
 =?utf-8?B?NXplS1ZlWWgzaXpNOVV4V1NFeklLVmlOTnhrRFY1RmRndDZWOU5QNitoaHN5?=
 =?utf-8?B?VmdTT0ZKa2VCSHNKbnFvQm9rcUtpOVZ2OSsyekhEWTFudnNabTdCUEdaOFB1?=
 =?utf-8?B?QVpWc294Mm1VM3hGdzg4T3d6UnV3dTRSdHF1Z2tYSFN6UGxWa04rbVVNT1Na?=
 =?utf-8?B?MXhkMjg5cHFlTUpLN1lQTkN3ZjRLc2l5Umd0Q09ualQzU3FhSnNNd2cvUWRh?=
 =?utf-8?B?TER1ZnljNHplYUVidGdjZ3ZJWnhFY0Nscy9sSGF3YUtPb2dPNnBYdGNPSVdU?=
 =?utf-8?B?UVdDSG9uSnV4Ymx3MEVnQ2FQblJpQ2NROU11eGNaT0liQWJTbS9ac1MxS1dx?=
 =?utf-8?B?bFJCY2xEL0tOODZIc25JNkUxNlBCeTJBMU5GNnVHRHIxRG5WSFE4bG5tS1du?=
 =?utf-8?B?WkRaVTBLcnl1elNBOTR1Z1lEeXJ4dXdXQUlCSnBTdDF0enM3a2Y3ZXFISjdD?=
 =?utf-8?B?NzkvUGMraFpzbmt1YklRKzlGRGdzZ25RSVh0S3ptNklnZGVqSTF0L0JWV1lx?=
 =?utf-8?B?MTBlN3YycTNGaTB4aFBTejQ1bUU2U0pMZEJwYjlQQlRUV3EyamJhbFF4M1B1?=
 =?utf-8?Q?r5gHH9N/M2/x96Ms=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: d48GPNtEy6LtCq7e3SbysxDa25je0EzCpiesNRZJcjKOOi5+JYTmrV5nMWTGW5oMncph8f0HTh0fluVZajVrVD1zTq2ym1SCdnWq5B2Ts5qXdvEwL3knUHO+rQS7Y/DAKJkFYW+UW15IKygOItvA3kOCvL1wanZS9wK45hlSDpEHwF+8Xo8AguUiwaCkO9LkHhKgQfTb0OGfiZZv6N0SS+FIIDPlNb2k2mHuLD/iwKk38IbtA0xKOO3g5UZtGm6sl7iT0ERTTL0A53zoBEXHSjdLy7gZ+czwKRyvqek3trm5FmnU/DMdJtZuBP92kQ92n04qvRnxjikmDzKH6OdGiA==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d906c815-fd22-4409-1223-08df5fce6d5c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:53:51.2516
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eREF/ACF6PqHPEst9NSpr28FOwcxMqb/upuiyvQoys6+0MdkwnESjyzEw7OkYMItb1N9isN1auD0FFCdWw8sUoqg3iCv/fIAHR7b/cCbR6A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB745452
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uNMWiUQVt3LOdlgZcu0SEmyK4WmM0acngJ7Z4k1GUdY_1797904433
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBuZXRkZXYtYm90K3Nhc2hpa29A
a2VybmVsLm9yZyA8bmV0ZGV2LWJvdCtzYXNoaWtvQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IEZyaWRh
eSwgRGVjZW1iZXIgMTgsIDIwMjYgMzozOSBBTQ0KPiBTdWJqZWN0OiBSZTogW1BBVENIIG5ldC1u
ZXh0IHYxNCAwOC8xNV0gbmV0OiBldGhlcm5ldDogb2FfdGM2OiBEcm9wIGZyYW1lcyBpZiBmb290
ZXIgaGFzDQo+IEZEIGJpdCBzZXQNCg0KDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiANCj4gU2hv
dWxkIHRoaXMgYmUgc3RhcnRfYnl0ZV9vZmZzZXQgPD0gZW5kX2J5dGVfb2Zmc2V0PyBUaGUgZXhp
c3RpbmcNCj4gY29tcGxldGUgZnJhbWUgY2hlY2sgZnVydGhlciBkb3duIHVzZXMgdGhlIHNhbWUg
c3RyaWN0IGNvbXBhcmlzb24sIHNvDQo+IGl0IG1heSBuZWVkIHRoZSBzYW1lIGNoYW5nZS4gT3Ig
aXMgdGhlcmUgc29tZXRoaW5nIGluIHRoZSBzcGVjIHRoYXQNCj4gcnVsZXMgb3V0IFNXTyAqIDQg
PT0gRUJPIHdpdGggU1YsIEVWIGFuZCBGRCBhbGwgc2V0Pw0KDQoNClRoYW5rcywgYWdyZWVkLiBX
aWxsIGNoYW5nZSB0aGUgY29kZS4gVGhlIGNvbXBsZXRlLWZyYW1lIGNoZWNrIGRvZXNuJ3QgbmVl
ZCBpdC4gQmVjYXVzZSBhIGZyYW1lIA0KZW5kaW5nIHdpdGhvdXQgRkQgaGFzIHBhc3NlZCB0aGUg
TUFDJ3MgY2hlY2tzLCBzbyBpdCBjYW4ndCBiZSBhIDEtYnl0ZSBmcmFtZSwgZXZlbiBpbiBjdXQt
dGhyb3VnaCBtb2RlLg0KDQoNCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vbmV0ZGV2LWFpLmJvdHMubGludXguZGV2L3Nhc2hpa28vIy9wYXRjaHNldC8yMDI2MTIxNC1z
MjUwMC0NCj4gbWFjLXBoeS1zdXBwb3J0LXYxNC0wLTc1NDc1OTQ0MjY2YiU0MG9uc2VtaS5jb20N
Cj4gPGh0dHBzOi8vbmV0ZGV2LWFpLmJvdHMubGludXguZGV2L3Nhc2hpa28vIy9wYXRjaHNldC8y
MDI2MTIxNC1zMjUwMC1tYWMtcGh5LXN1cHBvcnQtdjE0LTAtNzU0NzU5NDQyNjZiJTQwb25zZW1p
LmNvbQ0KPiBuPW5ldGRldi1haS5ib3RzLmxpbnV4LmRldj4NCg0K
