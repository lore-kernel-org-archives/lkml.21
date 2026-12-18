Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.153.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631163;
	b=eZvb+H6+E9SWyWvBBA7MQHwCYZVX6a+qQh2jx5SvYnHPKOgBu2wT5q2KPMiPBCzTUYLg
	 LD0Ke+orpwUtmZDOFE1OiQUXhBYSN5t6TrNB+g2kj0l6uiY527Jy9XNV/sPKEPMDOI/36
	 /Ve0/THvMwXgPninStLaF48EGBj0KUXMGfj5EOjYWttrgYAsL2AWpzujQOqSUjCRZJbW6
	 w/nDhwrtYHrd9GbGPG163jWvodayViJU7mqc+Tv8kXKzyo0DZMIY1+fykCR45XmaRDXAb
	 Hu33VhAzscbV5e6zwiRn4D76Ariyhpg2ToLyiPnemkH0xBpdordOdjD6ZvfmTNUNCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631163;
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
	bh=/q4g4QFYwL9dSt+3H1vqT1Guvr2nQi7wz4/E2n+KiT0=;
	b=ypYd1Xh/ekpwSGfk858/+72sllg8n6r/XMJj6t/x3y0du6kIpUIjttp0YPOy4vH6oX4Z
	 XKCkzgLlGA3puh91Ltqh2/2mPOvo2o1zq3m0ssY1pQokuSnf0F3UqEDOBKr0fA41j2cP8
	 SZ2QlNScjPMCiQ5h1z0iMoWoGD6/OCkrvs4VDTY6/04jE1STj7lVp2FWRsE4VeXYvuk9d
	 qf9geAqRfz0zT4xv7lBb2W+K9GXMOT673WY+k8Eg2emqu/IBNxzIksvzsImAeKDYq4GPb
	 GfkBVqPkOj2hoG0ZBkf4XxFDASOT0g7mkgSHHMNOMDjHAw5zcaSxxAgz4Rw8EFFhWcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onsemi.com;
	spf=pass smtp.mailfrom=onsemi.com;
	arc=none smtp.remote-ip=170.10.153.120
Received: from usb-smtp-delivery-120.mimecast.com (usb-smtp-delivery-120.mimecast.com [170.10.153.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DB3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=onsemi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onsemi.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onsemi.com;
	s=mimecast20250127; t=1797631155;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/q4g4QFYwL9dSt+3H1vqT1Guvr2nQi7wz4/E2n+KiT0=;
	b=ZV9XFJDCzg7DOQKgXuDuiHIstDsXKcwHthXWfvYVOA+VZjvA/PSc3u67EJ4EekgMpGpxQP
	az6hK7l80D4d9EUC7xFlINL8QibyQguKKoz6SRj93Dzx3OtuviF1BULxydIk71zFkZ3byP
	WbbVZRRgw5RxTSO9fcfAA2bCbyiTTx/A3ajSIZq74+h0QoKjdsSCPeMUXwT3FjAp06Z0tD
	pd3iP/Kmnefj07L++AL/aZ2KxGbitignFv2GiAHy0uo+8OX1wJ6OG22/S3FPPo1lQtJN1T
	mWThc4MLZo50Awr4eqQS0KyYVUTFMaFSLJ6anBL8hWx3+VAmOYkzU+6K3PTKgw==
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id usb-mta-10-elT_MufNO8OKJCt2auc8qw-1; Fri,
 18 Dec 2026 21:59:11 +0000
X-MC-Unique: elT_MufNO8OKJCt2auc8qw-1
X-Mimecast-MFC-AGG-ID: elT_MufNO8OKJCt2auc8qw_1797631148
Received: from CH0PR02MB7867.namprd02.prod.outlook.com (2603:10b6:610:110::22)
 by CH2PR02MB6840.namprd02.prod.outlook.com (2603:10b6:610:a4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 21:59:02 +0000
Received: from CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e]) by CH0PR02MB7867.namprd02.prod.outlook.com
 ([fe80::d722:d686:a9cb:6c2e%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 21:59:02 +0000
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
Subject: RE: [PATCH net-next v14 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Topic: [PATCH net-next v14 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
Thread-Index: AQHdjCRJHfXselNpOkyTt1JJ3L+CjLdisHWAgACgR1A=
Date: Fri, 18 Dec 2026 21:59:02 +0000
Message-ID: <CH0PR02MB7867501B1F7262D061A660A8835C2@CH0PR02MB7867.namprd02.prod.outlook.com>
References: <20261214-s2500-mac-phy-support-v14-15-75475944266b@onsemi.com>
 <179759393976.3147.13896439946271426165@kernel.org>
In-Reply-To: <179759393976.3147.13896439946271426165@kernel.org>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR02MB7867:EE_|CH2PR02MB6840:EE_
x-ms-office365-filtering-correlation-id: f1f9b508-867c-4dc6-1a11-08df5d522077
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|5023799004|56012099006|11063799006|4143699003|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|10067099003
x-microsoft-antispam-message-info: kqfSYPdETejFo4nkXrDlKLOC52jBo+JhQvlqdWndfea9QKXNzF5wOmzyuzESpj+sJsw1VkKsSJvBlZQmiyVWQ54VKdb9CITCK61GteqlmsOGqn0gudHjtz3Fhnw4dHqaqtOf4JHGFt29VAep88i06RqkqgZ8QSUSxfxg2RXvO6eEOqNf2DbrdO42RnIdTGDNNWo1EYjoRJzPyKqsKR+91IjYPvzDYaYpY0GPpzK7H/nCRG+qUnLZ8CUzZDTTYXKW5rWiC9LkBozg55qm2IHBGkn9c8vDO+VQEhzmfBoSG/oh6RaZcZWijoPi8JVMu3bE6mv4Bal0OAp+doDzasKjaVXPdiw7fN0BcU2I6ctqg11n7+XgMphyz82pgKSnnpmksfnhPx4g7irmVpkH98LL7IHtB4EoTyBjruh8JWbBJwLvQLvPgnUMuECESRocMhxuyK6UwO5M5ZlYoOj3Oh8ScEI+3SwUAoAai/tnR0s1xH9K3rm75xe6/M1A401im7wwTlbY548cvAax6GMNeHxgs/zg0oGVSab1kHxm7k0PXd61gWgw6hT1Ev5hsh3L2cFxjxuF+Rpj/W1SJpY3bLVgP1PM7DJfEIjkjAGQI0qtgTMk2Di0ewaYpLD1I2yVJffv3z2O8sh9aZCt+RquHYgoYtdTiA1awnSWYFo39+YmDO4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR02MB7867.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ajJONjZLNUMxQ0tYSG9HdXpRSHZsTG50WDFxUjhaUkVVZjYvMXFvK200OTgw?=
 =?utf-8?B?MjlFZDVseXVEUVk1VU84eWRYNkFHdzVsalp0bW4rWWRSaVVyaGJESjE0ZnRM?=
 =?utf-8?B?cGxXL3pzUURSK3hTNDB6c1F6QXBtZkJ0L1k5WUlZSTRpOENHdTZGVDVucEE1?=
 =?utf-8?B?MDJjRVlNVjd0VCtjMkNqYWNhaTl5TU9xR2s5dlVBbXhqU0NQc0R6MUlJQXNx?=
 =?utf-8?B?OXdkTG9OYnpVSmpmbTdITkpabU5BdXJoaW9tdUdYRkdHcmc4VEZBaWszSFhV?=
 =?utf-8?B?ZFR2RHpLZTAwd2xtM1dBK3JiUU9maktXUFdUbHJJaG1LMHpkZFZ0c1orL3Jk?=
 =?utf-8?B?L3RQRldLK3lzbVBZb2Qwc09KUlpXdHdFT0JjemJLMDFWbld1Yzd5VUhqcXJm?=
 =?utf-8?B?ci85R2IzN0p1R2xCbHRSQWZZM1hEVERvNERva05JNTFtTytoWUt2djVzYjZM?=
 =?utf-8?B?MTJIYkI1M1Qxb0tqanM5VmlrRjJBSlg2dklUSlhGS2JLd0FJZVdHSUw3RXNY?=
 =?utf-8?B?c3h6VUdYMFZMNGtzTGpiSkhzKzdmMnREcVlhRzgrKzFNcUpGNXFXaDlzQ2R3?=
 =?utf-8?B?SDltK0xyYlhzVVU4elJpQkZmRWIyOWxmUktGZWh3Z1d6YlRadmhhanE1c0h3?=
 =?utf-8?B?SVBsaHJBeHRSbStxMkdOZTdnNU9YZkFIcy9rMEVLRkFMSzJaenRwVUFEdUU0?=
 =?utf-8?B?NDF2Y1pwQnozQmhQQk5SZUduNW1pMWVIWWZhT1VoczZLcFU5ZWdTcHdPMnha?=
 =?utf-8?B?UTdiUGxReWNkYjUvdktrT3htRlp6M1o0cGw4MVdMM3krZjRKTFJ0U2hZM2E3?=
 =?utf-8?B?NVRqOVNhdjNPaEh0MGtudFJGV25FWXlQK2FzN1BYbHRreEMwVkJ0eUF0c0JE?=
 =?utf-8?B?azlEWmg0S21MQzh3NlJtYU9OTkd5WHZVWklVcHF2ZXNWL3A1VXhMTzRlMkow?=
 =?utf-8?B?ZjMzbEFleXR6ckRBQTFlNytCb3QxVEcwR2t3MzJWclA5eUhWamJZd1hYR1pT?=
 =?utf-8?B?T1pkRUl3MHIwMUpuRFdGKzJGVXBrQldld2xCVExyaWpLam5RTkdPOEY1WDJV?=
 =?utf-8?B?d3laYVJiT3g0dXpRejJ3Mmtnd1BIK0VDNFhWa2xoUHVjU0UyV3BJVldqcGtn?=
 =?utf-8?B?eTBPQW5HTlVPS1F0NEEvcWtMRThaZEhQQm01YjBlbzJvQlBxWms0VXB1bEhY?=
 =?utf-8?B?UHdlRFZsQU05V3c1clB6U1V1Z3RsSFVYMDd5MktvclA3WmdVWmkxemE1ZlN6?=
 =?utf-8?B?Q0lWcDF5a01IL016a1FCMDh0VytBTDlqUXJ2a1ZzRVM1eGU1Nk04V3AyUjhw?=
 =?utf-8?B?V0ZodFllcHdWQVpBSXkyOXZVR1B2Qzk5a1dVaUNBcjJXYlBEZzY0UlRqbXE5?=
 =?utf-8?B?TzQ0UWc1M01kWW9semlHUVFFTmdYYkxVczBCc0ErZ3YxVmRPMDJ2T0ppSDlE?=
 =?utf-8?B?WlBtblRJNUVlV1FteWxUR3V5RUR6enZ2WEZ5OFdEUHl4VVhMdG4xU1ZhaXBE?=
 =?utf-8?B?WFJPUmVsUHkyWm5UNk1WV05QT3dFcDY0SEw2RDN5U09mWW1TdTBxWjVETWJF?=
 =?utf-8?B?bW9IRDdSeEFIQzUrRVB3cSsxZlBEM21wTXRPMjY1Q2tsU2N6YUF1NGxWZ3Qr?=
 =?utf-8?B?anVUVGpzV2J3VnlJVm1yb1ZBb3dwWjFtQ3JWUmp0WWlPS3J6UzFDeklJQWhW?=
 =?utf-8?B?MWo3VEN5eG9lUVpWcWxZMHg3N0hkLzVWbUxsKzN4OWlESzUvZVJ2SEM0L2s2?=
 =?utf-8?B?Zkh4QytOb0RCK0svcXRQQ01ZVzk2bGZYQ2R3aGduZlBoL0RpTU1qYWN2V1VL?=
 =?utf-8?B?aTREYUpqQWtmTHFNSlpqNVFkd0k2R29ZUHlXZTViR216TDFvK3czUHNhTTBh?=
 =?utf-8?B?a2h0T1JYZUZaMGdjWnRveXh0V2wyajN1bngrOHQvZWJ2d3hxQUlaT2R4OXdK?=
 =?utf-8?B?T1pOS2VQWTRDRjN1Rlp5aEpPSDVZc3orV3ZuNzJFSVdScGp5SWU0WWFuT1lE?=
 =?utf-8?B?UEZacW9nSE5HSWc5WTExSzBZTnlDdUNyY3Mwb1B5RkpBTlBrWFJycTRIM2Nu?=
 =?utf-8?B?VmIzd2srbmw0TTgyRVRoejQ3TGtjSC80Sk1vUWR1K3N5MjhGelVreDBaUjRD?=
 =?utf-8?B?TkJIZFdkU205dTAxYlh1YzdwaDBCY0FDTUJVU3dvQjNROHIrdlpINytpMHk0?=
 =?utf-8?B?T0lCK2JZRG1sZklSOFR3Tkxjd3pPSm5DakpZUSs0bGo5dVBuazA3My81cVU4?=
 =?utf-8?B?cktoY2R0SWs0UTFaM25KRmRsNWpLUkZLb05iZzlqYUxUcFg2S3dyRTJyRzBS?=
 =?utf-8?B?M2tJSmZYK052eTRrVkF0K0RLSytwVUVPem9WOEV1UjlPY3VYb21YQT09?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jRjkRjb2MjkLmmpOTWZu2JXnuy1H7rIhC11epoWseSBydpd24jaYH/wFv0Soeydn/KiOlOOPCSp11vJDIQiAngon0wf6RvzcktXy6SJaRKnpc5+nPHWA7OEDEi+MWsFiTpdOWry9SzIvh+HsqhH0n9zaqMkpIx3u+My+BsowTs87AKvbG9lvm2ZZuLAJ4BjNy5p/UllV8OZO2/iyOxIHoxKEB/6zPGUNyGV/Z+x1LpRZ1awG66+wHr/G+k2XMUVotN26a94tMdYUG0fh50hWXxK8IhNwhvtS2IK4RnZPDtz3ayOqYy5bQ8xIYcSIUBNwXQ3RBdoee9S72SQ/QKbryA==
X-OriginatorOrg: onsemi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR02MB7867.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1f9b508-867c-4dc6-1a11-08df5d522077
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 21:59:02.3126
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 04e1674b-7af5-4d13-a082-64fc6e42384c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NnhX+U7rzAK2tO7bCJXw1SLHeBuOGd2RYNfPNe8m7TowKAT727osk6ddpkbWugWkbGeea/XbuOPs9tqJVWxLWFmXWyXRnf06poTNNy6d6lQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR02MB6840
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BIusE04s265ehi6NVk0hXdgqQmY9bPGEfF3FXjrrUxY_1797631148
X-Mimecast-Originator: onsemi.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBuZXRkZXYtYm90K3Nhc2hpa29A
a2VybmVsLm9yZyA8bmV0ZGV2LWJvdCtzYXNoaWtvQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IEZyaWRh
eSwgRGVjZW1iZXIgMTgsIDIwMjYgMzozOSBBTQ0KPiBUbzogU2VsdmFtYW5pIFJhamFnb3BhbCA8
U2VsdmFtYW5pLlJhamFnb3BhbEBvbnNlbWkuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIG5l
dC1uZXh0IHYxNCAxNS8xNV0gbmV0OiBldGhlcm5ldDogb25zZW1pOiBzMjUwMDogQWRkIGRyaXZl
cg0KPiBzdXBwb3J0IGZvciBTMjUwMA0KPiANCj4gDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0N
Cj4gT25seSByeF9vdGhlcmhvc3RfZHJvcHBlZCBpcyB0YWtlbiBmcm9tIHRoZSBoYXJkd2FyZSBj
b3VudGVycyBoZXJlLg0KPiBzMjUwMF9zdGF0c193b3JrKCkgYWxyZWFkeSBhY2N1bXVsYXRlcyB0
aGVzZSBjb3VudGVycyBpbnRvDQo+IHByaXYtPnN0YXRzX2RhdGE6DQo+IA0KPiAtIEZDUyBlcnJv
cnMNCj4gLSBhbGlnbm1lbnQgZXJyb3JzDQo+IC0gUlggb3ZlcmZsb3cNCj4gLSBUWCB1bmRlcmZs
b3cNCj4gLSBzaW5nbGUsIG11bHRpcGxlIGFuZCBleGNlc3NpdmUgY29sbGlzaW9ucw0KPiAtIHJ1
bnRzDQo+IC0gdG9vLWxvbmcgZnJhbWVzDQo+IA0KPiBOb25lIG9mIHRoZW0gcmVhY2ggcnRubF9s
aW5rX3N0YXRzNjQuDQoNCg0KVGhhbmtzIGZvciBwb2ludGluZyB0aGlzIG91dC4gV2lsbCBhZGQg
dGhlIG1pc3NpbmcgbWFwcGluZ3MgYW5kIGluY2x1ZGUgdGhlIA0KZXJyb3JzIGluIHRoZSBhZ2dy
ZWdhdGUgdG90YWxzLCB3aGlsZSBhdm9pZGluZyBjb3VudGluZyByZWNlaXZlIGZyYW1lLWRyb3Ag
DQppbmRpY2F0aW9ucyB0d2ljZS4NCg0KDQo+IA0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
IERvZXMgdGhlIFMyNTAwIE1BQyBwYWQgZnJhbWVzIHNob3J0ZXIgdGhhbiBFVEhfWkxFTiBvbiBp
dHMgb3duPw0KPiANCj4gTm90aGluZyBvbiB0aGlzIHRyYW5zbWl0IHBhdGggcGFkczoNCg0KDQpU
aGFua3MgZm9yIHJhaXNpbmcgdGhpcy4gVGhlIFMyNTAwIE1BQyBhdXRvbWF0aWNhbGx5IHBhZHMg
c2hvcnQgZnJhbWVzIHRvIHRoZSBFdGhlcm5ldCBtaW5pbXVtLg0KTm8gcGFkZGluZyBpcyBuZWVk
ZWQgaW4gdGhlIGRyaXZlciwgc28gbm8gZml4IGlzIHJlcXVpcmVkDQoNCg0KPiANCj4gLS0NCj4g
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9uZXRkZXYtYWkuYm90cy5saW51eC5kZXYvc2Fz
aGlrby8jL3BhdGNoc2V0LzIwMjYxMjE0LXMyNTAwLQ0KPiBtYWMtcGh5LXN1cHBvcnQtdjE0LTAt
NzU0NzU5NDQyNjZiJTQwb25zZW1pLmNvbQ0KDQpwdy1ib3Q6IGNyDQoNCg==
