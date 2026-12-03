Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.151.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323117;
	b=37VLhtNrWlySdKHRHhcMG9RSkls10NWNRS4tQu+Zgj8rfIUxeItcHWqvrlC1W7lKiEWl
	 J8cjI13hCktRYVnC7xUQzj07zzFxfdYkv14py3kASqHpmMB44B6j2Mbdr1K7Ny0E4P3LO
	 ZH5zcE1lbO8raIf2D/A50/Z2tTzwR/Chc7ZBVn9W6iBrQtSCZ7RxfSCZBra6NS6e5j68S
	 Fpi73RTpINifLpmZhzw07kz+2v7eoG/wf5ojFQ1nP6JHc8eAt91Pgrkmt9DZl9zlVReLG
	 G8pzj6TCigJoms0kLxHzqnqBjOHHlC8LhZ3GP4cC/8MQp0HTA0R24DHtNxLAOLRuPYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323117;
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
	bh=R1qma1hF6LoR0zdYQ8S0UYWvOZn1spyGjrNna/HzxKA=;
	b=fyWh4ZhiQn7YYDX3S+2sS1ucUh5zqcf/FMd+4iwaj8yLgxs//SIm8H103ETRlomBn8Zn
	 l6VN8xQQylmfmZXa3bBiZjwAFAk8DNjmLfcoMr3FVTpYrDscTUcsim1r7v7fnjSZOTkpK
	 Sq8Ee2Qbv4L2kbnn590M61IrKo4zSfcg6AGEDzTqY9H5jnxKytClOVXivmq/Bu/GuQTMP
	 rzwM7gSX6gvGayDteD4hzjJh/Jcyogwy1hVf7mZaFBmwH8em8F31JDR/On/ElT29KDUa+
	 PhI6nmBRE8kmWhtzt9tNM+5VD38PBYQwu0pEm84pbuVs/IrUxfO9DFoppl9bitIteWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	dkim=pass header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=ZRpULSKA;
	arc=none smtp.remote-ip=170.10.151.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.151.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FFA606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FFA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=onsemi.com header.i=@onsemi.com header.a=rsa-sha256 header.s=mimecast20250127 header.b=ZRpULSKA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1796323111;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R1qma1hF6LoR0zdYQ8S0UYWvOZn1spyGjrNna/HzxKA=;
	b=ZRpULSKAfgjCXGOfnqg93S1Ls/wcgZUkf5YwzmUbZi7rVQ585SKRNC2SvaLMw0758OsjNq
	iokUXSnNym6ZNE9l2QmYxFjRw8CmPzX7+Bcj+JIYp4Fhi4Remy+Gw4eTLb1MJPVVmTCt8P
	2S/yyJndd1mq6EU05UclxOxZZKwddycfj9P3B/F57igKDyA3TC25JGzLDwVOboLdqon5UD
	mHAWL7BZtVt1rYsyhzfsxSkDWLjw79Pu+OMgV9JZlLFfLJoeAr7yn9QyYnM4Y93sGdZkfW
	hUqTIRNToZAsXpA3Ls9kwxqhKS5b1MXKK/B5w/19BlBdhIdkFWJtrcyY0BTSBQ==
X-MC-Rep: binary re single
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010040.outbound.protection.outlook.com
 [52.101.193.40]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 usb-mta-83-QrhCqRe_MVWvPHLNo6-Fsw-1; Thu, 3 Dec 2026 18:38:20 +0000
X-MC-Unique: QrhCqRe_MVWvPHLNo6-Fsw-1
X-Mimecast-MFC-AGG-ID: QrhCqRe_MVWvPHLNo6-Fsw_1796323097
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by CO6PR02MB8770.namprd02.prod.outlook.com (2603:10b6:303:141::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 18:38:14 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:38:14 +0000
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
Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Topic: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Index: AQHdgoP75UdlzXV9IkyxPsP7M6ZhOrdLl3KAgAAL+/A=
Date: Thu, 3 Dec 2026 18:38:14 +0000
Message-ID: <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261202-s2500-mac-phy-support-v13-15-a2908fad2693@onsemi.com>
 <179631999583.3146.12032673410320909910@kernel.org>
In-Reply-To: <179631999583.3146.12032673410320909910@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|CO6PR02MB8770:EE_
x-ms-office365-filtering-correlation-id: f632c406-4fb5-4454-5253-08df516c9755
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|11063799006|4143699003|18002099003|5023799004|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261021135927099003|261022105027099003|261021121427099003|261026121527099003|38070700021
x-microsoft-antispam-message-info: mUgfAAP76RfrCw7ZxJgGqWSvR/vq3r7fX2jc+5tOs/C1CXACOvamgJ24nObj4KFRbVTMygyveZ2SoHTQk1PqUkjd5SomTMzEeaBlylmeaX22qnMD3g7MpHQTHnU3gn2zjwC/cTTAzpkhTZkIZ4/4oiKUJLTJykJ5ejVBMiJlVb/Os0cD84VIDS4CvxTGyfVslVLJE0QyMjnU0UpwIkV6cEsuLwQLOPFJ1RjtIkBzlI+UBtjHHqv1AOjAKOwjLjGUmWZrDJj5wtnHNiolGBncyRHJQPMynzE4GIQDs1+koOI3uO9QsA+Q2NknU3k4EaT2cBj97JLciNu6JwcILBe9gpAv3KjyTULbTeRH/AyaSsQoabL7Mm1yRLfWUhQ+2AyiFrEK+ssV1pp+uO6fpVeHf8xPc5eI5pBdAG77S7DTWvvHZ1XSOtohnjZaDr/sE93vzRXjM+f+KGl7tYTnJ5X2P+1XAUygb8rakOk5WdQDaxPKVUn+TeskUQSBifspxOTVWOaou94Boahzq37ceYg8E6VvqdooHxRrNo3N9CvJxeU+ki4mtoie6sahn0risLUCS+uGmAI8UqQyRwtrIKVXF4C/zScRz6hfW71329+ubY2jYcHbpdhr9qy7KCJ69dSaFtqX6VMeXb2b3SNYFK7izA5wYIrlVkRUfTmYntIf668=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(4143699003)(18002099003)(5023799004)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y0FYbGRRTzJieC8rQ3d6WW8rNmY4K3JuWmZtMGZtby9qUHg4cFFBZmhEcHFX?=
 =?utf-8?B?UFBzRDZwUDl4b1NhZmdkbWtwUzl2ZnE4UFJteFMvQU0wSHNBWUErOHlkak54?=
 =?utf-8?B?VmpkUVpBU3pOM0NZcE9LRk9kMlRpMU9LTlBLb3NnSzg3VWwyOEwrY3Ziejl1?=
 =?utf-8?B?OU1pM1gvRzNKcjQ5UHZCR2RjazRWUjFTUUs2VVV6OTZjZ2dUU0YwbnlxS0Fj?=
 =?utf-8?B?YTVHSWZiQkw5d0VqcURXV3NiRHdrYVdJamxBbCtkSVVPdFhuOEl6MThOSlVs?=
 =?utf-8?B?VnpBNGovUlFXVUtjSlFFKzJSdER1a3BWdDFRM3FQZzdudTlGdFprcWQ5ZkdE?=
 =?utf-8?B?ZDBPOGZJcTU3ZVBOdWR1TWRtbVlWYWpyZUxXNDFJWVowSHFoczZZUXZVelk3?=
 =?utf-8?B?aUo2NlNzSnhSUyt0WFg5SlB6WHZSTVBtdUNIRDNpamlvWk5Gb3NNaTlOYzhn?=
 =?utf-8?B?emlTQmFHTXRpK3RXYk9iWm5xS2pETXl1LzZ1NWdub1d4cVdlTzZLMEl3K2Ew?=
 =?utf-8?B?dDRNWk5kM2YrNytYOXkzeVJlb0w0dzE3b0h6emVscXpNd25HWElRcm92WjRs?=
 =?utf-8?B?OXVGQlpLY0kxZU1ubE9vcHpteG9TSlREajI3YVJkK1M4NFY5YlgxNWdNQi9Z?=
 =?utf-8?B?UEVsQWpCMU9CM0lyK053b2VvNXY1YnZ0ZjRrdTUxQUtKQXA2czdoNzJUMll1?=
 =?utf-8?B?a0dNUzJKcFFzSnZlYnFUK3N3RnBCeVdkbFE1TWNHczNzbUllUUN0MW1SSW5t?=
 =?utf-8?B?aVBZdEQ2bDRTbnJWMWZjdTFkMi9YQ0QzWXVNbHQzVDFGWUlIUmpjdm5Cb1Jt?=
 =?utf-8?B?RTdLOU5UUWF0dmpBY2pSOWxTenNxQUNwV25zcXhuRGx1YXQzUHFzVEJhSkJM?=
 =?utf-8?B?YjlyYmpZVzVqTWgxSzVucVM2N3NiWGxtRVp5TTRNRXoxc1VYTDgwZk94c1U1?=
 =?utf-8?B?bVZPakZuc2FOcVFaTlBZclNOU2w1SzV2NzY2REx5T1U5d0lBRmg4bVJoK3N5?=
 =?utf-8?B?bE9lYjdIN00ySWw2WkZJcnNJc1ZGUU1KT0hsdWs2SjFTc3k1UkhaeHNVWmpK?=
 =?utf-8?B?QzY5ZTREZ3l0bjFhUTZveGxZUjB2QVFzV2tLanhtcDBEOEZaQXcxYWxJUThR?=
 =?utf-8?B?MTRwUUF5eE10UlhCVk9EVFlVblI1ZkFFRWNZUkFadU90Wjc3bExXS2VmZEJN?=
 =?utf-8?B?UWEvSjRuSEZ6ZEtjNVZTdWtoQVk4eVVzTElGbDdnYWYxSUtNakpiZ1dCSUMy?=
 =?utf-8?B?N1RTYlpESi9DWXNjS2NIbGJTK3A4aDdkaTRYL2Y1Uzg0cGJGUVgvV3U0b1Bp?=
 =?utf-8?B?ZDJXdVJYUEUyY2dXb2xxdXhrYTVUeWR6cHJtUnZSdlpEVlM0aGxmV3BSYW5H?=
 =?utf-8?B?S1craUFrUnhDSTVybm9YN3JBZ2U2bzY3cTZsemNIN05IUkd4dDZuRHRMSk5u?=
 =?utf-8?B?KzQwN0RTUnNoSWVwd2Ixb1AvaWV2akFKSWpMejJob1lKcjdWbmVvRndpd0dv?=
 =?utf-8?B?TjVUbU9wMjNoLy9xK1dWNG1TOXlFSGNlWEM2ci8xQzdaeVl0a0N6TnJRK3J5?=
 =?utf-8?B?SDBiTDNGbnFwRk9lQThKNE9lcmpmQnZuSUN1TVBLUk00VHlVMmhOcnlEdW9u?=
 =?utf-8?B?N05pQ2N2NGZOUUFORTR1TGpFa0U3aTBKSW5YN2lldDRYOWhXSW5MbzArRWZk?=
 =?utf-8?B?Wksva1ErVzlzK0FuRzBpUXB6UXBZUnR4ZjNPUHduZWFyejRTK0M1TERaMDVm?=
 =?utf-8?B?dU1ZMDhWRXZucUM1VTBQWWlydW1DTHAxZjkwZVBzelo1dWsvb2N2R3VhTjdG?=
 =?utf-8?B?MFBUQVBlbldpNjlENEhyNE1qWDRIN0JKOGt2OU1HMi9MOW5zSGdjUGJETmpn?=
 =?utf-8?B?bFhDNmE4eWhmRWJkamRoZ2FHZFdaRTFuZlUveEhVeHVLVXM1WEtUZGNuQWww?=
 =?utf-8?B?SWpzWFEzM3Y1TGtRVUl0STk5Z2ZYbXJ3N3hvSzJyREJMY2RVZ0dlMEdyTWVS?=
 =?utf-8?B?Y3ZScmdOenQvZFNoL3prNWxudXFhQkY3bGpqcVR1eXF6bXNIRUJtcy9lZGZL?=
 =?utf-8?B?Ui9iOEF3OHVFekRtay9SRFpVWWZ5azNkQ3Q2T3ZUVkFOZnMrRXhYbmhnODFQ?=
 =?utf-8?B?R3dERWlmT1NMSEVnWGlmb0Jyem56VHYrWWE2MHQzZkE0a0dhajNrUUFFZmxS?=
 =?utf-8?B?YnREQmVTTkpOYjBpMU1Kc2pZc2RJMnJmU3hrYzF3VTNHNCszK2RrMEttRHAw?=
 =?utf-8?B?VW5CbjhXZXkrVUNkd2dBN2N4clc0d2tpVXNyOGpGdFAzeWx0K2poaExmQ1dF?=
 =?utf-8?B?QTMvc20vTG1tZThpUmJUa3YvY3ZjVEpUczBCTDRqY2c3cHh4UmVMbUp5M1Q4?=
 =?utf-8?Q?4qi2oIi0qjIsLx6A=3D?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PxQ04gSTqnxv2/0Uk1Ri3CQHCe/s0/2yqzaV9zeXM7GhAhXjaP5Tpj+EeyC51ArzMbwIhCXvm1MPG5aiLeT84do+Bsa4yKAbGQG+wxoW5jgWEC/bLSgn8/cdXuufIGz5VjXy8iHjNmmS7K4JrOFYwc3nixEo9Fb7ktLlBGB+nIcQ5BsXlNAJgeEQsG2zlvBHIzQVA4mC1HwK4trEHpeUdKYnx6822MIJsZEEX4gN9fsgf87WRgYAiLuyDUddsTn/WjLvtLhn9ZV4wKr4WZqzoqGGRoYw8RsSEJvJCd/8ZnqMfk5gJ0AOopE/f4CqsPbQ4cfsWkm0tn2qBUOfpqKclQ==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f632c406-4fb5-4454-5253-08df516c9755
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 18:38:14.7061
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: K4rD54ma7ynsfk54O+E9nHV94Pj3rDsfsyYweuRyLvI9T2kBYLLRo1IRXjH9uz9Kgpb2AtVnwWsz7S23EGEC4zo7sDO1s/HbhXmzmqsqIdQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR02MB8770
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LUvEFZb-1e4iIiCJmlY0boOO7wjwmc29-RYFkFyFLq4_1796323097
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBuZXRkZXYtYm90K3Nhc2hpa29A
a2VybmVsLm9yZyA8bmV0ZGV2LWJvdCtzYXNoaWtvQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFRodXJz
ZGF5LCBEZWNlbWJlciAzLCAyMDI2IDk6NDcgQU0NCj4gU3ViamVjdDogUmU6IFtQQVRDSCBuZXQt
bmV4dCB2MTMgMTUvMTVdIG5ldDogZXRoZXJuZXQ6IG9uc2VtaTogczI1MDA6IEFkZCBkcml2ZXIN
Cj4gc3VwcG9ydCBmb3IgUzI1MDANCj4gDQo+ID4gKw0KPiA+ICsgcmV0ID0gczI1MDBfc2V0X21h
Y19maWx0ZXIobmRldiwgYWRkci0+c2FfZGF0YSk7DQo+ID4gKyBpZiAocmV0KQ0KPiA+ICsgcmV0
dXJuIHJldDsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBXaGF0IGhhcHBlbnMgdG8gdW5p
Y2FzdCByZWNlaXZlIGlmIG9uZSBvZiB0aGUgd3JpdGVzIGluDQo+IHMyNTAwX3dyaXRlX2ZpbHRl
cigpIGZhaWxzIGhlcmU/DQoNCg0KVGhlIGVycm9yIGlzIHJldHVybmVkIHRvIHRoZSBjYWxsZXIu
IFJlY292ZXJ5IHJlcXVpcmVzIGZ1cnRoZXIgU1BJIHRyYW5zYWN0aW9ucywgDQp3aGljaCBtYXkg
YWxzbyBmYWlsLCBzbyB3ZSB3b3VsZCBwcmVmZXIgdG8ga2VlcCB0aGUgY3VycmVudCBpbXBsZW1l
bnRhdGlvbi4uDQoNCj4gDQo+IElGRl9MSVZFX0FERFJfQ0hBTkdFIGlzIHNldCwgc28gdGhpcyBj
YW4gcnVuIHdoaWxlIHRoZSBpbnRlcmZhY2UgaXMgdXANCj4gd2l0aCBSWEVOIGFuZCBBRFJGIHNl
dC4gczI1MDBfc2V0X21hY19maWx0ZXIoKSBmaXJzdCB3cml0ZXMNCj4gQUREUkZJTFRIKDApID0g
MC4gczI1MDBfd3JpdGVfZmlsdGVyKCkgdGhlbiBtYWtlcyBmb3VyIHNlcGFyYXRlIGNvbnRyb2wN
Cj4gd3JpdGVzIGFuZCBzZXRzIFMyNTAwX01BQ19BRERSRklMVF9FTkFCTEUgb25seSBpbiB0aGUg
bGFzdCBvbmUuDQo+IA0KPiBBbnkgb2YgdGhvc2Ugd3JpdGVzIGNhbiBmYWlsLiBFeGFtcGxlcyBh
cmUgLUVQUk9UTyBmcm9tDQo+IG9hX3RjNl9jaGVja19jdHJsX3dyaXRlX3JlcGx5KCkgd2hlbiB0
aGUgZWNobyBkb2VzIG5vdCBtYXRjaCwgb3IgYW4gU1BJDQo+IHRyYW5zZmVyIGVycm9yLg0KPiAN
Cj4gT24gdGhhdCBwYXRoIHMyNTAwX3NldF9tYWNfYWRkcmVzcygpIHJldHVybnMgdGhlIGVycm9y
IHdpdGhvdXQNCj4gcmVwcm9ncmFtbWluZyBzbG90IDAgd2l0aCB0aGUgb2xkIG5kZXYtPmRldl9h
ZGRyLiBTbG90IDAgc3RheXMgZGlzYWJsZWQNCj4gd2hpbGUgQURSRiBpcyBzdGlsbCBzZXQuIFdv
dWxkbid0IHRoZSBNQUMtUEhZIHRoZW4gZHJvcCBldmVyeSB1bmljYXN0DQo+IGZyYW1lIGZvciB0
aGlzIG5vZGUsIHdoaWxlIGRldl9hZGRyIHN0aWxsIGhvbGRzIHRoZSBvbGQgYWRkcmVzcz8NCj4g
DQo+IE5vdGhpbmcgZWxzZSBzZWVtcyB0byByZXByb2dyYW0gc2xvdCAwIGFmdGVyd2FyZHMuDQo+
IHMyNTAwX3NldF9yeF9tb2RlKCkgb25seSB0b3VjaGVzIHByb21pc2N1b3VzIG1vZGUgYW5kIG11
bHRpY2FzdCBzbG90cw0KPiAxLTMsIGFuZCBzMjUwMF9vcGVuKCkgZG9lcyBub3QgY2FsbCBzMjUw
MF9pbml0KCkuIFRoZSBwcm9ibGVtIHdvdWxkDQo+IHRoZXJlZm9yZSBzdXJ2aXZlIGEgZG93bi91
cCBjeWNsZSB1bnRpbCBhIGxhdGVyIE1BQyBjaGFuZ2Ugc3VjY2VlZHMgb3INCj4gdGhlIGRyaXZl
ciBpcyByZS1wcm9iZWQuDQo+IA0KPiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRvIHdyaXRlIG5kZXYt
PmRldl9hZGRyIGJhY2sgaW50byBzbG90IDAgd2hlbiB0aGlzDQo+IGZhaWxzPw0KPiANCj4gPiAr
IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL25ldGRldi1haS5ib3RzLmxp
bnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjEyMDItczI1MDAtDQo+IG1hYy1waHktc3Vw
cG9ydC12MTMtMC1hMjkwOGZhZDI2OTMlNDBvbnNlbWkuY29tDQo+IDxodHRwczovL25ldGRldi1h
aS5ib3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjEyMDItczI1MDAtbWFjLXBo
eS1zdXBwb3J0LXYxMy0wLWEyOTA4ZmFkMjY5MyU0MG9uc2VtaS5jb20NCj4gZXRkZXYtYWkuYm90
cy5saW51eC5kZXY+DQoNCg==
