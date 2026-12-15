Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324631;
	b=jvfw/y/S9L4bU3Yd148emQEaHDp3GPeRqOXj/+QpFFDSP0uQH8KHxTHOuXcVgE8nu7nX
	 4OJVpwl/9UUdpAP5zidKYWfH20W4oKBi3z/BRJKzH2qV/U178p5bPiV4Yp0NdLf5sh8Lg
	 muCBnoVXf8BTcJbBWJUcyQHFNPR0b5AY/4w9TtCNx5NZCWcsbUsWht4ZVyvV2AWJwLHaD
	 Yq4MZlR/Ilu8ece+qB4OHaXAL4tI4E7QUCOzMpbpvQgRUyqBkPxaA26SWVzVsDBdLBAhh
	 bMw/5yFLDxiMLnkdnmblvB4ibdndCEmOGPdnAibhSOsY82MVaPnJNqZ5sODGNKtUSWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324631;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=f1wAkk+Z8AQnjh77301iiFsjA2PhgHN2L9YBdgIGQ5U=;
	b=RT3GbLGNT1njmE3GSf+ekl9VWQKzF1ovM1Yxtn4Y057Yo4TXZ1kPCJO/ViqmeSISe9tS
	 vfmtdA43l5czcqRrN8HVjwCqg8rIFo2qAEeW9hnhvrh4jHazhTXr1L3f83jH1K5/Ce7u0
	 n/n4vJHxuHmxb1NckQP8CUhtxZLP/yFAEQSHc0AX/4JwXZACN8WYzSymuUUoJfIKzagxt
	 i7M9yFbOYP4vGTLI2p6O9Vqbe71VmVpGIXTuhXQDdmQRlMgsIYWgfSdn7DqqdbLpW8NmV
	 OkK7B5tP2X8qE/OTLugKVQ1VVLB6dIdp+Fh4yDnmo7kSJ98c2CCcVBQK0BNqAWQiwtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=gctRlavO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.11
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013011.outbound.protection.outlook.com [40.93.196.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1589606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1589606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=gctRlavO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JMyaumGhPEHc4N5D8KxSs/jWXtSymgd9AdCM7kYB7ERynrkgxhrObRq5yty0pMeb2d9zMFgJ2kCxucQ07Qo9GFyBZ5GmruoBBzbLgl373whCD3kZ7rVQ6BQ4FzOMInES6IKpgzB7EjDFpWoU+tc4eIk4yQ52pyO5UoLCqQpergquSDRPJH9azaoUXkqk3K0J5/Vw3r9PZB+iHkgLla+4yLtKYgmhZl02uMSmz8RfbWWJOp6aeJGsf9dwtw49KS0MM7hkYjUCqCpDz5ecp0CJfLcKx+6+oh6NSmWkV3V+3lSwL6J5aqSYa2k+Nf4UOUhXM3+6RUsc4cpFifdiYimEBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f1wAkk+Z8AQnjh77301iiFsjA2PhgHN2L9YBdgIGQ5U=;
 b=T1SWVeMnoWFrxSkFAeTHFsZza7rjzCvB4ktjdjFdJY3d7cuXTPNHNEqD7V2A/kOuMygQy+Y2yagPncxsRebLngoi/3kkfFAad/va9IGuCQHPQS/O2Lll79TIsNMz/5XV+qtmiuIj8MncInck8QcvycipvIaD+wAtXQ9e/id2LWsLHN9479w25mDy+O1LM+n7E/CKyuqR+8BIxHpRKbnOaWNbsU4+fOLgZRrob9873KziySJiMabnW+dL2qO1TKxQEH26AyklC7HO8feSMjNV9rnriv5MwxcjBbdz/nd/MWWa5UNfJ19SB4a/pP3nn3acJzKGcguCvCdrs7099iaTjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f1wAkk+Z8AQnjh77301iiFsjA2PhgHN2L9YBdgIGQ5U=;
 b=gctRlavO9vL8i5pn+Z3PanrbJ2RKf1m/6h2PcfeDBteIReUQo8++OD53baqDqZnuZUNSmQ1gHhay/vWBMSRwReC7CefKH7fOKZKs0cHk34OvaGxR6OKi90ZoWYR9Nzmnwjas5HjoZ1a/hrV1LS5u847U1bsMgG4Ga9k84njUJ1PaTHB6f/g/AAUGcOrJhZCBXmgNlF0w3OuuhTVzVGBYy7HKhNpJM4eWTsF1rs/pclN/dQv9IdNvCU+V628FmkFKfNJgpy+bF63BxqV6l+pZxEbUdFMYdaOnWK+tWQar5Uyk8LehWKOTtkffh7KKhWxalXOT46DkgudFh7KQqSeX+g==
Received: from DS6PR11MB523643.namprd11.prod.outlook.com (2603:10b6:8:468::12)
 by PH7PR11MB6330.namprd11.prod.outlook.com (2603:10b6:510:1fe::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:50:23 +0000
Received: from DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954]) by DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 08:50:23 +0000
From: <Manikandan.M@microchip.com>
To: <krishnamoorthi.m@amd.com>, <Frank.li@oss.nxp.com>,
	<Guruvendra.Punugupati@amd.com>, <Shyam-sundar.S-k@amd.com>
CC: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Topic: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Index: AQHdg8puTOBHv2o7TkC/KqZfGdvztbdNVgEAgAh56YCAB+KIgIAAKJ2A
Date: Tue, 15 Dec 2026 08:50:23 +0000
Message-ID: <d0ec22f7-8df4-4950-a3bc-521631804313@microchip.com>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
 <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
 <fa3db99f-9605-42b4-86fc-6d3e762d12c1@microchip.com>
 <9d800a20-b2f6-4998-a8d0-7cf41a79806b@amd.com>
In-Reply-To: <9d800a20-b2f6-4998-a8d0-7cf41a79806b@amd.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB523643:EE_|PH7PR11MB6330:EE_
x-ms-office365-filtering-correlation-id: 1feda0a7-a45b-476e-64ee-08df5a887506
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|261009223027099003|261009220027099003|10067099003|261009221727099003|56012099006|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006|261021123027099003;
x-microsoft-antispam-message-info:
 eJewTzrJ9jubKfLFXhskNRbrUa1Q8PSExQs/pTdLSAKy+w6L8n8385qE+ADaGIpd09TxEWUfXGFokxekmx149E7uJp3t9vYO1TG0KPpyFODB6LcuZAuCSBV63ETW80czSZL+mRVYVNjbtToN27BLuD/V6MVfowROYCfsK/4BN3IniQOJbJ1YgTahzuWQL9MLo9SgPC8nI0rvQeHw29CilBfpn8jrb4W6U2BgXVPDjui1BZowbJ64reTaE0uxS8NiQScFPupmipIZ2viWPGQHh7x14qPVsvG5UKZkCUXmbQtpztl/c6qN0t4wtDww9IcCjY+ENsfoLF5mY0jCCuyLcW1NOUEsfLrVUB6MqTId8DVwToREYgFIBNYqciMggesse9KlGG4+bNH4j+hNaIG0mJ7h4gGdLB17BjLrtj9gqRXt9+xdcBxw6Gc3GhTfTRQZlMCjnTI4988mDE3k6w4Xmkr8YTcSPcCmJcBTai6DybmyDDYldSvlIG+b3OHrszBn5WHqJ0gVR7tjJG3XPZcBC+9tx6L/cbJX/Gq6mRbkULWyLsiTRX0MDbT/gZ5uHWMNY05NBHGwkOmIJ4F0/UrOnVlw9W4NlAy9GRL8Y2uh92Pu2vpG0gf9BKD9ikJ4QLjgpeVwFoqFXRKWrY34/5u9jABJ4aWcRtpjFcO9ONXuzmnHJ980JD1Dei8I/qf5Y6HEpDfVV1e71I3rCR18lnXpnpEx+WBodJl2sODiyJlPyd4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB523643.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261009223027099003)(261009220027099003)(10067099003)(261009221727099003)(56012099006)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dG83dXZiWVhWT3BOZG5ENEJZVnNlVjNUNEtCQU1pOU85d1p1RjJXRUtpWEFY?=
 =?utf-8?B?S2g3SnJKVGRBSHBnOXk0aEVER09uOFBZNElFZG43cTdIMWFueHdSRHhUa1pF?=
 =?utf-8?B?RFpYNmFQWmppQml4c1BFNzg5WTJwejlFNWd1QUtqWTY4WXlXaEkrczFrQVlz?=
 =?utf-8?B?RkFIcUhhTjlKOUdrMEdUUkwrbUhTOXR5bmk5bEJjcGhOOHF6emppS1R4ekMw?=
 =?utf-8?B?cUpSMUtEYitMeTRoTDl6cFcyeHpEWEpCMnJVZDl0UEgyUjV3d2QxY1pKOWVR?=
 =?utf-8?B?SFdvMEhyYXVVNUFKNlF1TnIveGJaVDFnYXM4UUlJSklvZHVEd2dtMzVUT0Jq?=
 =?utf-8?B?SERqV3VmS0ZQOGJwZTMrdUNmcTlhRUVYRldGMjdqdDRRMlZ2UXgwL24zYVh3?=
 =?utf-8?B?dHpnUkRKTTRTVnFReFFKZ1ZRYVcvb2RzRWRRWElUTjk5UjBOejB2YTBnSzRT?=
 =?utf-8?B?c0owUDl1dmdhZzM4cW1BMmJhN2hFbVJvVEpYRStxQVJUMUd0dTJIRXBMV2cw?=
 =?utf-8?B?MHhLR2tZbTcxQ3pXamp5TU0wTDRxeDUrSVRSR2Vhbzg4bDlmT3pqWEFSOWdR?=
 =?utf-8?B?eVZROTNDbWdtck5QeVo5S2VMWjNjRDVRTW1VbjRnME9kbi9wZzdIL1dDSEJR?=
 =?utf-8?B?SmNONWw4QzE5aWVPdndkOXhJQjM1Y0VMQ3ZhZFFTTHpiTy92Z0lzaFlwTmlI?=
 =?utf-8?B?cUJUdHRUNWtMdjZGTityV3grSlZkQ3N0NXRwVzhEcWptbWNkM3hEWmlEVDZy?=
 =?utf-8?B?dStpaG1hc1RXUE92N3hQT0xjSnhmYS82ZmNSQVFFb0ZOTGsvR2NPRHdQbXpK?=
 =?utf-8?B?ZFJXbHp4eXVJZjQrVm10T1VQRmttamppUHZnOW8zand2K1pNMHNZRkJoTEpm?=
 =?utf-8?B?dDZvaXpWb0MwNnVvMGlIOUlhWnE3aTNoNm10ektqTmZsUGxWN0ZSbXNxSDl6?=
 =?utf-8?B?MDREQWhMbUtSMG15YjAxY1czWFdyWnFFQStNa0RKVFMxVkRIbEhhTmZmdG94?=
 =?utf-8?B?NXBmOEQ2Z01ad1Q3SUFVRGtLeUpZWUVDbFhSallOYnE0WHNiVmpITzVWenNP?=
 =?utf-8?B?VHFTV3A0ZUtJTlFkUmNyWEw4M3BCcFlhcE9ScmFneVZ3LytsLzJRRk4wdlhs?=
 =?utf-8?B?eFp4bVk3cTRCd2JPZEJlWGJzclRnTW5jdmZjMWRKNjMyN1R6RW85Y2svczZ2?=
 =?utf-8?B?cytNTVZ3Qi9RSDh5K1pQZWF6UXJ4RldkWnFrUmJMbUoyWTlXc1BRWUQ0YjNE?=
 =?utf-8?B?TGtTZTFhUEoxNlZvcTF6cVRFZXgrK01KN0V0M0Q2Q1lIUGFvZ3JkZGpMMTlw?=
 =?utf-8?B?U0tmQlBDS3VUcjhHNlVDeTFwbkhtMk9CQW9BVnEwemROWVlyWFRRczdyNFln?=
 =?utf-8?B?UjFqb2lqbGNUWllpNGJ3UE1jWkJOWXJyOFJ0MDAyeVk1NzB5ZjlIdU95bTNw?=
 =?utf-8?B?QURYcGYvRGlkTUlmYzZVYzdvZ0V1ME1xdFpRTDhtdmt4Qll1SjZQK0dUQzdE?=
 =?utf-8?B?MVRJbVhjT1Jya08vNlM5S08reWQvQ1Yzby8vMG54YlYvL2tLV0MyWHJ6VUJs?=
 =?utf-8?B?Zk5KT3FGQ3JtR1hzc1ZyQ04zR2ZmYUw4Uzc1OENzdGhqRVNOK0lHWEN1YklG?=
 =?utf-8?B?QUE2d0RUdFM2b0F1cFFGa1JudTZOa0lrV2owcE1POHh3OFJJclVjdnk4WGFC?=
 =?utf-8?B?am5sTkRrd20zZ0VER2l2cGhOazB1OEZFMExhSjN3N21qZEdTQ25ER1V2OXhT?=
 =?utf-8?B?emdDT0FXMlhRV255b29uNWcrazRYY0pHdm9GbFdhM0FYNDUvM1M2bGYwRWVJ?=
 =?utf-8?B?YmQ0RjNuNjhtb01mQjBRUXRoZXd1eDZJQ25yNHJTM3ByV0R5QzhWWlJnck10?=
 =?utf-8?B?Q1UzWW9oeTdqOWRKUGNMbVJnS2JlMVBNeWd3bFVnQVUxWG5TUUZ6ZWhWTEIr?=
 =?utf-8?B?dmpPVHpPUGJBSmd5YUhlaVNLVmZhdXZJSlR0ZE1rM2NFR3NPeElWUzhJOGNk?=
 =?utf-8?B?V0pjZjFreG00QkE1bVBja2JId05uQmNGZFhsMy9WV1ZEQVFzS3hjb3liUHFo?=
 =?utf-8?B?akoyckROeDBnT0tpNlRPSjU1WldtUHJ2dG9wSExsdnVyTDZyVUI3UDlnMDNZ?=
 =?utf-8?B?Vm5ndDBrb2h5Vm9Ka3lkTUUvUEVkb2VMWG1QR1ZXV2lrQzdCWDBnNmJ4cGdx?=
 =?utf-8?B?cTN5QUpSTGtrM3NqTkFOemg5Q01nclhyaGsxdmMxU0o4VnVGMlVDM1NRZDY1?=
 =?utf-8?B?cnU0Vi9OWlJuNzBPaEVpVzgvQVNPbWxnYW9xZThmOEtZYzZ5VE1GRlhHdU94?=
 =?utf-8?B?dUN2bzdOcHpwT1ZTSitjRVpINENiYmczcGpDeWZVcFlDMVorNkkvdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9F9323778729A44C930AF7098A105EE5@namprd11.prod.outlook.com>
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB523643.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1feda0a7-a45b-476e-64ee-08df5a887506
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:50:23.4863
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iYKtTqK22FwaF4NW3polwyWOKEjh6B5aynWUS3pIz2TerYmeSBxxy0A1Z6lYmBOBuQGGqPNM+YXwx3nypQAb40s+hNlozFBrI4ElxGp/g28=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6330

SGkgS3Jpc2huYSwNCg0KT24gMTIvMTUvMjYgMTE6NTUgQU0sIE0sIEtyaXNobmFtb29ydGhpIHdy
b3RlOg0KPiBFWFRFUk5BTCBFTUFJTDogRG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4gYXR0YWNo
bWVudHMgdW5sZXNzIHlvdSBrbm93IA0KPiB0aGUgY29udGVudCBpcyBzYWZlDQo+IA0KPiBIaSwN
Cj4gDQo+IA0KPiBPbiAxMi8xMC8yMDI2IDExOjMwIEFNLCBNYW5pa2FuZGFuLk1AbWljcm9jaGlw
LmNvbSB3cm90ZToNCj4+IFtTb21lIHBlb3BsZSB3aG8gcmVjZWl2ZWQgdGhpcyBtZXNzYWdlIGRv
bid0IG9mdGVuIGdldCBlbWFpbCBmcm9tIA0KPj4gbWFuaWthbmRhbi5tQG1pY3JvY2hpcC5jb20u
IExlYXJuIHdoeSB0aGlzIGlzIGltcG9ydGFudCBhdCBodHRwczovLyANCj4+IGFrYS5tcy9MZWFy
bkFib3V0U2VuZGVySWRlbnRpZmljYXRpb24gXQ0KPj4NCj4+IEhpIEZyYW5rLA0KPj4NCj4+IE9u
IDEyLzUvMjYgMjowNCBBTSwgRnJhbmsgTGkgd3JvdGU6DQo+Pj4gRVhURVJOQUwgRU1BSUw6IERv
IG5vdCBjbGljayBsaW5rcyBvciBvcGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3UgDQo+Pj4ga25v
dyB0aGUgY29udGVudCBpcyBzYWZlDQo+Pj4NCj4+PiBPbiBGcmksIERlYyAwNCwgMjAyNiBhdCAw
MjowNDo0OVBNICswNTMwLCBNYW5pa2FuZGFuIE11cmFsaWRoYXJhbiB3cm90ZToNCj4+Pj4gVGhl
IFNBTUE3RDY1IEkzQyBjb250cm9sbGVyIGludGVycHJldHMgUkVTUF9CVUZfVEhMRCBpbiBRVUVV
RV9USExEX0NUUkwNCj4+Pj4gYXMgTisxIGVudHJpZXMsIHNvIHRoZSBkZWZhdWx0IHRocmVzaG9s
ZCBvZiAxIGRlbGF5cyB0aGUgcmVzcG9uc2UNCj4+Pj4gaW50ZXJydXB0IHVudGlsIHR3byByZXNw
b25zZXMgYXJlIHF1ZXVlZC4gSXQgbXVzdCBiZSBzZXQgdG8gMCB0byBnZXQgYW4NCj4+Pj4gaW50
ZXJydXB0IGFmdGVyIGV2ZXJ5IHRyYW5zZmVyIGNvbXBsZXRpb24uDQo+Pj4+DQo+Pj4+IEFkZCBI
Q0lfUVVJUktfTUNIUF9SRVNQX0JVRl9USExEIGFuZCBzZWxlY3QgdGhlIHJlc3BvbnNlIHRocmVz
aG9sZA0KPj4+PiBkaXJlY3RseSBpbiBfX2hjaV9waW9faW5pdCgpLCBzbyB0aGF0IHRoZSByZWdp
c3RlciBhbmQgaXRzIGNhY2hlZCBjb3B5DQo+Pj4+IHN0YXkgY29uc2lzdGVudCBhY3Jvc3MgSUJJ
IHRocmVzaG9sZCB1cGRhdGVzLCBydW50aW1lIHJlc3VtZSBhbmQNCj4+Pj4gY29udHJvbGxlciBy
ZXNldCBhbmQgcmVzdG9yZS4NCj4+Pj4NCj4+Pj4gU2lnbmVkLW9mZi1ieTogTWFuaWthbmRhbiBN
dXJhbGlkaGFyYW4gPG1hbmlrYW5kYW4ubUBtaWNyb2NoaXAuY29tPg0KPj4+PiAtLS0NCj4+Pj4g
wqDCoCBkcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL2NvcmUuYyB8IDIgKy0NCj4+Pj4g
wqDCoCBkcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL2hjaS5owqAgfCAxICsNCj4+Pj4g
wqDCoCBkcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL3Bpby5jwqAgfCA4ICsrKysrKy0t
DQo+Pj4+IMKgwqAgMyBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pDQo+Pj4+DQo+Pj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2Mt
aGNpL2NvcmUuYyBiL2RyaXZlcnMvaTNjLyANCj4+Pj4gbWFzdGVyL21pcGktaTNjLWhjaS9jb3Jl
LmMNCj4+Pj4gaW5kZXggYmM3MTg3MWJlMmYwLi4xNTk2NDViMjEzNjIgMTAwNjQ0DQo+Pj4+IC0t
LSBhL2RyaXZlcnMvaTNjL21hc3Rlci9taXBpLWkzYy1oY2kvY29yZS5jDQo+Pj4+ICsrKyBiL2Ry
aXZlcnMvaTNjL21hc3Rlci9taXBpLWkzYy1oY2kvY29yZS5jDQo+Pj4+IEBAIC0xMjg0LDcgKzEy
ODQsNyBAQCBzdGF0aWMgY29uc3QgX19tYXliZV91bnVzZWQgc3RydWN0IA0KPj4+PiBvZl9kZXZp
Y2VfaWQgaTNjX2hjaV9vZl9tYXRjaFtdID0gew0KPj4+PiDCoMKgwqDCoMKgwqDCoCB7IC5jb21w
YXRpYmxlID0gIm1pcGktaTNjLWhjaSIsIH0sDQo+Pj4+IMKgwqDCoMKgwqDCoMKgIHsgLmNvbXBh
dGlibGUgPSAibWljcm9jaGlwLHNhbWE3ZDY1LWkzYy1oY2kiLA0KPj4+PiDCoMKgwqDCoMKgwqDC
oMKgwqAgLmRhdGEgPSAodm9pZCAqKSh1bG9uZykoSENJX1FVSVJLX1BJT19NT0RFIHwgDQo+Pj4+
IEhDSV9RVUlSS19NQ0hQX09EX1BQX1RJTUlORyB8DQo+Pj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgSENJX1FVSVJLX1JFU1Bf
QlVGX1RITEQpIH0sDQo+Pj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgSENJX1FVSVJLX01DSFBfUkVTUF9CVUZfVEhMRCkgfSwN
Cj4+Pg0KPj4+IEl0IHdvcnRoIHRvIGNoYW5nZSB0byBkcnZkYXRhIGxpa2UNCj4+Pg0KPj4+IHN0
cnVjdA0KPj4+IHsNCj4+PiDCoMKgwqDCoMKgwqDCoMKgwqAgdTMyIGZsYWdzOw0KPj4+IMKgwqDC
oMKgwqDCoMKgwqDCoCBpbnQgYnVmX3RobGQ7DQo+Pj4gfQ0KPj4+DQo+Pg0KPj4gU3VyZSwgSSB3
aWxsIGFkZCBhIHN0cnVjdHVyZSB0aGF0IGNhcnJpZXMgdGhlIHF1aXJrIGZsYWdzIGFuZCB0aGUN
Cj4+IHJlc3BvbnNlIGJ1ZmZlciB0aHJlc2hvbGQgZm9yIGFsbCBwbGF0Zm9ybXMuDQo+Pg0KPj4g
VGhpcyBhbHNvIGFkZHJlc3NlcyB0aGUgcG9pbnQgdGhhdCB0aGUgbmV3IHF1aXJrIGR1cGxpY2F0
ZXMNCj4+IEhDSV9RVUlSS19SRVNQX0JVRl9USExELiBJIHByb3Bvc2UgdG8gc2V0IHRoZSB0aHJl
c2hvbGQgdG8gMCBmb3IgYm90aA0KPj4gQU1ESTUwMTcgYW5kIG1pY3JvY2hpcCxzYW1hN2Q2NS1p
M2MtaGNpLCBhbmQgdG8gcmVtb3ZlDQo+PiBIQ0lfUVVJUktfUkVTUF9CVUZfVEhMRCBhbmQgYW1k
X3NldF9yZXNwX2J1Zl90aGxkKCkuIFdyaXRpbmcgdGhlIHZhbHVlDQo+PiBpbiBfX2hjaV9waW9f
aW5pdCgpIGtlZXBzIFFVRVVFX1RITERfQ1RSTCBhbmQgaXRzIGNhY2hlZCBjb3B5IGluIHN5bmMu
DQo+Pg0KPj4gU2h5YW0sIEtyaXNobmFtb29ydGhpLCBHdXJ1dmVuZHJhLA0KPj4NCj4+IEFyZSB5
b3UgZmluZSB3aXRoIHJlbW92aW5nIEhDSV9RVUlSS19SRVNQX0JVRl9USExEID8NCj4+IGFtZF9z
ZXRfcmVzcF9idWZfdGhsZCgpIHdyaXRlcyBRVUVVRV9USExEX0NUUkwgYXQgdGhlIGFic29sdXRl
IG9mZnNldA0KPj4gMHhEMCwgd2hpY2ggaXMgb25seSBjb3JyZWN0IHdoZW4gdGhlIFBJTyBzZWN0
aW9uIHN0YXJ0cyBhdCAweEMwLg0KPj4gX19oY2lfcGlvX2luaXQoKSB3cml0ZXMgaXQgdGhyb3Vn
aCBoY2ktPlBJT19yZWdzLCBhdCB0aGUgb2Zmc2V0IHRoZQ0KPj4gY29udHJvbGxlciByZXBvcnRz
IGluIFBJT19TRUNUSU9OLg0KPj4NCj4gDQo+IFllcywgSSBhZ3JlZSB3aXRoIHJlbW92aW5nIEhD
SV9RVUlSS19SRVNQX0JVRl9USExEIGFuZA0KPiBhbWRfc2V0X3Jlc3BfYnVmX3RobGQoKSBpbiBm
YXZvciBvZiBwbGF0Zm9ybS1zcGVjaWZpYyBkcml2ZXIgZGF0YS4NCj4gDQo+IFNldHRpbmcgdGhl
IHJlc3BvbnNlIHRocmVzaG9sZCBpbiBfX2hjaV9waW9faW5pdCgpIHVzZXMgdGhlIGNvcnJlY3QN
Cj4gUElPLXJlbGF0aXZlIGFkZHJlc3MgYW5kIGtlZXBzIHBpby0+cmVnX3F1ZXVlX3RocmVzaCBj
b25zaXN0ZW50IHdpdGggdGhlDQo+IGhhcmR3YXJlLCBwcmV2ZW50aW5nIHN1YnNlcXVlbnQgSUJJ
IHRocmVzaG9sZCB1cGRhdGVzIGZyb20gb3ZlcndyaXRpbmcNCj4gdGhlIHJlc3BvbnNlIHRocmVz
aG9sZC4NCj4gDQo+IFdlIGFscmVhZHkgaGF2ZSB0aGlzIGNoYW5nZSBwbGFubmVkIGFzIHBhcnQg
b2Ygb3VyIHVwY29taW5nIHNlcmllcywgc28NCj4geW91ciBwcm9wb3NhbCBhbGlnbnMgd2l0aCB0
aGF0IHdvcmsuDQoNClRoYW5rIHlvdSBmb3IgdGhlIGFwcHJvdmFsLg0KPiANCj4gVGhhbmtzLA0K
PiBLcmlzaG5hDQo+IA0KPiANCg0KDQotLSANClRoYW5rcyBhbmQgUmVnYXJkcywNCk1hbmlrYW5k
YW4gTS4NCg==
