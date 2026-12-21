Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841244;
	b=reKj9TBekVCZPcRAXXIDsnwZKsq8LhRgGpfFLJU539uZVw8ltKdZKbJDTH1cZLnhpvoK
	 KbPU+PeCEQDGZAiFe/+kZQY47YZ3sTPwz9S9VeIWn1hGSV8PgBsUb3M9ISZHQ7Ds9XS7X
	 p1AhH8TBYo2HUrQFphtJQhSXiRxcktXMOy50CnMfEm5ZVUnioSToUQD/65/ako7wjYAs2
	 ROhZzJa8/auPe+yW/h0gsc4QKYyW9MHcaoOa89MlIkKbCLbUpg/gbkRGx1OmbI0NJ4Vyl
	 coPiq0CpLQmhnegbJ2Gy0wQYfecU9LACgipgnz3+na2ti6oPeAkHO2WkZGSzd6QjYRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GlzvpcaHbQbFwQUd6bQdhSsQYNngVqTB1CxnzMQ4raQ=;
	b=hZFhR6PzFpFNheLoqSCE8sgsUbrYYrwXWzKKiVbbRJXV8jszlHDkB/6j9RXjzzzxhEaV
	 F8Aug8/EpSkCC9KWGnPdGVyTJuK/KCrUi1+82XEvQwW2OgFeS4ITw+ESROTwJpqW+fCw0
	 4c76P7/gAbrd1HJDCUbaLubqPsL9VBm7q1pnTch0ZHR1UieyBOXWk65oOcE9gGvNYNPK8
	 OQsN834f7tj81lDnkO9Q6jxfXq1xhGBD9zUPvKt/HaNfzx9x3NbXwQ6+g0jTnUEgtuKVD
	 b2+1ZaAujrFvT/1xR/Xhm8ncoZcuqYv2zEF1Cko8BHS2iWS2+2kuKk2vnCQT5Xhbs1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=bFZhzC+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.77
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023077.outbound.protection.outlook.com [52.101.127.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F18F60A6F76;
	Mon, 21 Dec 2026 08:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F18F60A6F76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=bFZhzC+C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PUFLZmyxPTNZnN3yiqYwuJPzVmhxuhAdpFVvojB4i/SgwI45bDujLC8nXoSHfJnMeGWZSrbXfB1xIuNSfAj0IYd7M2xczqiWQiSh1QU81g35tClya3JTKstzd4c3i36JZKAoifm744Dp7MtVAahBjcqQzJ/YZV6qMnXxaGyIs0FPdgVYaQptyNyPmoraPoSfzDe6SwBIWkZtgdtlha/f78Peh6/zokkCZgO+KzCdI02/JHSQ660hAZawXIZ1Ui0i79lo7Cpqbl4NXxqvOTCwkrD3EnHml7jy69w83f14M5yLCa/+Kq58/zUKTC/0rtDuil2GYZTfnQI/tJJ2OKlFtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GlzvpcaHbQbFwQUd6bQdhSsQYNngVqTB1CxnzMQ4raQ=;
 b=ZN/hTuYNAukT4Sghk/kwqnMKn2so22ISZXt+jreI2qgEm6W/5YjcdjAjQFFWTTfDiVH3Ej5DoKsLk3o3gWZKrEjXSO5LWIUwbc9BsHYErvYd2nDnRK2exCRaPqZOgOvR+Wi03f/xpYSvRaGtIIQMAPTMcP28hvQrk7vhb09nWjww/6dUJmbUdlJDAZmqrLqGytyORhUjYrbBmFEN4EE4/BNNpQR8e17/uwiwbBjb1nIFhEfpKofzBg8/rVl7o5FvwqKF0eqHRnNahPh0NPUkV4ktBmYsOZsFDRtJyIjnVQTQwcmVko9R8bIeXd317IttvjBL3/1EzL2AOx1Cht5UuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GlzvpcaHbQbFwQUd6bQdhSsQYNngVqTB1CxnzMQ4raQ=;
 b=bFZhzC+CzbShnvij+iSEBqNF8Wr53W9Dt0nVl2VWHWNAbwhmC0j3kV3LdCOeNdvIKj/vcb16TEy5+QEiVBxTjcja1OL3gsKeXC9MJox5Qt8kc8ez1woN6XKoecOeKwgXkaYSrhxV4cUNdaRyfzuvliTSftaR8YNxJrr5pjyph+p6COrqJgG9uX/sCG02iXDiAr425900O/2ZeDj6htQyt+JXvSjloouJcPVQOOvXBVg04KbZjcJl/OpWhH2jEVgboNoQSNt0enZiDTADXZoE8vtlMZK7wF77DxS79REZjh07Oq8iQlAZoUKt4dhQzW00ourWGt/6k/IjuuzUKUkG6Q==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by TYUPR06MB6122.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 08:20:39 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:20:39 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "ratbert@faraday-tech.com" <ratbert@faraday-tech.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>
Subject:
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDQvN10gbmV0OiBm?=
 =?utf-8?Q?tgmac100:_Enable_AST2700_RMII_support?=
Thread-Topic: [PATCH RESEND net-next v7 4/7] net: ftgmac100: Enable AST2700
 RMII support
Thread-Index: AQHdhreJpIlt9oAfNEmUWYQq1aI30LdY1w4AgA5i+4A=
Date: Mon, 21 Dec 2026 08:20:39 +0000
Message-ID:
 <SEYPR06MB51347F410C089E3971BD5E5B9D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-4-02c08cf464e5@aspeedtech.com>
 <179705014233.3148.8597994851229648841@kernel.org>
In-Reply-To: <179705014233.3148.8597994851229648841@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|TYUPR06MB6122:EE_
x-ms-publictraffictype: Email
client-request-id: cb06ed66-abc3-4a81-949e-226838b38c4c
request-id: 0674b370-9e08-476a-f81c-08df5f3b4c30
x-ms-office365-filtering-correlation-id: 0674b370-9e08-476a-f81c-08df5f3b4c30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|38070700021|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 FGsnNkpYASv8MuqKnlpEoun8ti1K1ykbo2UxHfKMKshfzYQPvg10RZ/aGgQ34i7Smy2bYTRPoK8i97sgc9qQv4C6lebmYpKelASj/pa/LXzRi7UnU6CGZxVEbVybAfVjUlG498rhovDhLnK0aTDZnEIe12bf29OQqiwlSORc+vSaY5Lp3DFsvBEi5R4peKrH64YkMDUkHS8iC+s/o1F80xCUCg/qpKq9Kxc+NoXJttbT2yenfHIm3w1vvsWGLPjqBwfllphhhmdaxnJexqYtEnNVyP5d6j5U5SjKwFeLjckTqpbfDCJwhW4Gewl9Ud4og97OzUaST2QzDUq1RERrYj6k933y0a9sDeck1x5KSSJFVdFcdoX1nmQCJ8vCWAhofZYe+B/VMczDJ0IJojF1bxmACaJrtuq1sGRqdqLBqmwvoOBFJne/RzwPOhCDXJu2E7qQR31PMkoEfaqJ81ZroHlPeojmn+lVRoQmsg/gY7pjVOxRCGqcbO38cmwbBUO820mQK3TVhCa5HdSUV5YyoasfPtQeuZ/QHsvED34FxbAREYtvGhyPOeUTvDx/hen829gq0b5mpS99UQOmp/sH9sAZy4TBPAFzqmA676bcZbAoWQaSr8co4ZVndnCcQq1H2znxQvVydXmwsf1AhLLmMyo8tGH3djK4gg9WTXjhv4j6LdaTeWd9qzGQJNm7roJpERqj8Kfy9RwT/vDYnrzLl0OMDZuj3UYTMl/SLCoSg4Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(38070700021)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dm1CQ1dtY0VVMVdBcTR5YnR6WFBZVUM2UW9ZMkdDS2QvbTY4cUhJUExlLzZY?=
 =?utf-8?B?ZFczVzhaeStYRzM5WE5DaVVMQktsSmEzRS9tUWVoOTFzZjFacVVGUERoSWlV?=
 =?utf-8?B?OGRMVEhEYmhmcVpSTnNZdWNWMnIzbkthYTZ6TjliaGVKcFNZYVNkbmdrUVV0?=
 =?utf-8?B?NGNmRVdrU0lNb3pPTGJCM01Rd1BRQzVYeHVvM1Z3N1RqTEFsM3Y1Y0gxMi9m?=
 =?utf-8?B?Vk9zd3QrSkFzdlB1TTFkNXltKzBVN2hodWRBOGw2cEphZDZoeUpQWjdRdFVU?=
 =?utf-8?B?UDBPUkp0bmhUNE5QTEpFKytNa0loYlhuWUQxaHdVQnVkQ2Q2UDFPYVlrTDUw?=
 =?utf-8?B?SGNZZHpYdE5yS0o0UU9GVlcyT1lJczhlSlJVcXU3WUZrZ2NKbW5lOHR3Q3c4?=
 =?utf-8?B?dnBGUkFrZE5DeFZoZTBZSy9MdVQrUXhuU0hLOEVXU3NFOThwOC9XR3g2Qmdu?=
 =?utf-8?B?SEhZS2IwV0NCa243N1NDa0lpbCt4Zm5YUzhRSGxkQ28yT2IwOGxmRVIvNmxo?=
 =?utf-8?B?RWZhaXZENTB2cWdBa1EzYjJXNFpzcjlub0NUb2xhUGFvR3ZIN3JDdGY4NC9P?=
 =?utf-8?B?T293MmtyRmw0cUl2Yy9KZmQyOTdRdU55UzFJNHdCczY4ZkVSUEd2MUJVbm4z?=
 =?utf-8?B?RG16bHIyNWVTNlVUZUZ1dlNURjFSNUwzOHdCa204eTJxRzNkcy9oL0lieFV3?=
 =?utf-8?B?RmVpTFpxa2hqczBRTkFYZ05FVFhqaDl6SFM1YkpSb1lHWWhpVk9oWmtOOC9J?=
 =?utf-8?B?aGwrT2t1V3BqMWV4WnMvQXFNcng0czN2RFhBNktUNWtsTkJudy9WMDlUZjRI?=
 =?utf-8?B?QStpcEdyTUNiUFA4cVc4c1ZNVmJGL2lieWtERHA0RXBFT3Qyc2htZXFVaW9a?=
 =?utf-8?B?QjRHQXlZdzAxeG9ZL0w5bkxTSi94NW1JazlUbWovUzRnRERYWnZYS1RoTHVI?=
 =?utf-8?B?OEE1ZWxVOFFqMktvQnlvZ3d6MWI4L2pXMXpXbXlGNmFjQW53MlRmRGc5elFy?=
 =?utf-8?B?c3h4dFduUTl3NnI3TVV3azh5dVp6L2g1YzE2WU9tK2NGbW9SQ04yT0JMTVFl?=
 =?utf-8?B?NWZ3cDM4V0lYNGp0aHQwVDNCaldhS1J2dnJiZ3lGa29jQlFkQlFQREpDcm9t?=
 =?utf-8?B?QUtVcUZ1VHQ5dUNkRWlWMDBJWUNwU0hSSEJ4akhvRW9UZVVXMEFYRXlHT1JQ?=
 =?utf-8?B?eEIxWU9JSGdPNm5oQmgyWXpUREYrZEhZbHBSYmtBUUlNVG9IeExzRzhxTjdG?=
 =?utf-8?B?d2lYbEdVZGlraFplcVUvZUVPZmd0b3RrejU0dVA2dGszcFZiVy9wS3k1a3RK?=
 =?utf-8?B?Wk1oMkFYY0tBQjRkMVE4Y1lteHZnZTJjUzRBd05TRnE5TzBIZWZCTHRLZlY1?=
 =?utf-8?B?NkVMakZCY0gvTGo1ZU5aYzlCS0JVR0RtaDdTM0FOZjhHd0VJNEtyUGNXRTM0?=
 =?utf-8?B?WGZ4dlZYSFlGV0NvbFB5WDVUVDFmZTJPWGpEYXpUQzIzaUFobnJaOHFwTnF3?=
 =?utf-8?B?N3dNRHdhZTNvV21JS0NOZThBYllML2xYVnFjVjFRVnA2N1hmWGpySzlEa255?=
 =?utf-8?B?NlFDdzFwR2liRjhyUVlidWd1M2dzMCtscW9zM2tvV1dkOC9wOHJ4SnN3djZL?=
 =?utf-8?B?L2NiSlJxV2VjM1FQZlMvRHgrSlNoQlhWbmhmTE9JbnZRMlVhVFdldWI5QVpZ?=
 =?utf-8?B?akxDYkgxTC9QREJSdjl3bENrYWVzYnRRSjVnWENxWGJtQmE1YUh1eXRDaklY?=
 =?utf-8?B?MnFyK0pHRUNydzJ1MTl6SHJDY0Vpb1FZRW0ydjVnalMwUG1MbWd1U1FMZXRZ?=
 =?utf-8?B?SW1PVUtLaG5aVlQ1TkovSTExaTk4d0xaaUwyVjd5YlA4L3ZtY2VqL2xoL280?=
 =?utf-8?B?MzJYcDdwbGpXL0czR1IxMnN2Z04xUzRqb0FKMkRyWk55ZVE3MjFsQ2tROGFE?=
 =?utf-8?B?Wml4SStBUnl6dG13clkxbUpxUWQ0bEd2aGNzY0doZjlzdXZSOTBoRm9kdVNx?=
 =?utf-8?B?QzNLVXloeDN5bVBqK2c1K2JzT3BQVkZmRFhEWnc1TWVUTzVXWlEzaDBwREhH?=
 =?utf-8?B?SGxBNVdyOE5nMHlXcXR1dklHRmZUaUVhQjdtR01lRW11cjh3ZEVVdHdvY1NP?=
 =?utf-8?B?cTI4OTN5TW5HeExNelhCUnBuZTRVSmRNNnpMeUtjQ0FCN3pwY0Z5TS8zc29W?=
 =?utf-8?B?WXBDZWJJWEhXWHR4UlNIYXNpeEFBZ2ZCRXJUZkIyVVk3azkycDVmcDB3ajBW?=
 =?utf-8?B?RUFmTjJuU0M5STRuN09lVjhjb0xZZHkzWnlGM1grbWUwS1RVbjhtTk9UNC84?=
 =?utf-8?B?SFlKOTMvLytGRjRJN3NNdUZTRXBSaWM0TG8zMjdySHZWNm94Tit0dz09?=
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
X-Exchange-RoutingPolicyChecked:
	KNxu1509haMi+PEZVuQYeinoqBx6l5UDNg7Z+ul9+avoVau92pzx2ECuq4JeK5mKEQeIpSfvMmotuwjqnGh0q2lQPvQTwtQ/s3RU4n5ovcYD69DXIP+PwXc/j6YE3+2SKX5gkUCPZOqmcbXfVU+J9NlOmXdGHYqX26ho/LyWHe4BIAe5vLPjsWHDQZQDLx46JZPpHagqSCK/DWShIrhl1F+2L5PKuxP6PQiqL+OzruNY36+0Dq6yXL6MrCmiRgHuYKk/Jd8009q092K9EkUgmjSn/CiyOBY/xtlaOS7icbGsSUR43e0FAFWRRMCEQzU8jMntwlVRaW5f51iPlkXXCA==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0674b370-9e08-476a-f81c-08df5f3b4c30
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:20:39.5293
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gFdoEJ8U2/tdJskllr4LrelA3HKDK8p+/4csEH+atSRIvS5CPoerbPKbvX+ql28wvBvtDZRbsy8u1ID/Z2qg5czyj6P9+29zXq93UpZPdZA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB6122

PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gSXMgdGhlIGludmFyaWFudCBpbiB0aGlzIGNvbW1lbnQg
YW5kIGluIHRoZSBjb21taXQgbWVzc2FnZSBhY2N1cmF0ZT8gVGhlDQo+IGNvbW1pdCBtZXNzYWdl
IHNheXM6DQo+IA0KPiAgIGZ0Z21hYzEwMF9wcm9iZV9kdCgpIGFsd2F5cyBhdHRhY2hlcyBhIHBo
eV9kZXZpY2UgYmVmb3JlDQo+ICAgcmVnaXN0ZXJfbmV0ZGV2KCkgY2FuIHN1Y2NlZWQgLS0gdmlh
IGEgZGlzY3JldGUgUEhZICgicGh5LWhhbmRsZSIpLCBhDQo+ICAgImZpeGVkLWxpbmsiIG5vZGUs
IG9yIE5DLVNJJ3MgaW50ZXJuYWwgZml4ZWQgMTAwTWJpdCBQSFkNCj4gDQo+IGZ0Z21hYzEwMF9w
cm9iZV9kdCgpIGFwcGVhcnMgdG8gcmV0dXJuIHN1Y2Nlc3Mgd2l0aG91dCBjb25uZWN0aW5nIGFu
eSBQSFkNCj4gaW4gb25lIGNhc2UuIFRoYXQgaGFwcGVucyB3aGVuIHRoZSBub2RlIGhhcyBubyAi
dXNlLW5jc2kiLCBubyAiZml4ZWQtbGluayIgYW5kDQo+IG5vICJwaHktaGFuZGxlIiwgYnV0IGRv
ZXMgaGF2ZSBhbiAibWRpbyIgY2hpbGQ6DQo+IA0KPiBmdGdtYWMxMDBfcHJvYmVfZHQoKSB7DQo+
ICAgICAuLi4NCj4gCWlmICghZnRnbWFjMTAwX2hhc19jaGlsZF9ub2RlKG5wLCAibWRpbyIpKSB7
DQo+IAkJLi4uDQo+IAkJZXJyID0gZnRnbWFjMTAwX21paV9wcm9iZShuZXRkZXYpOw0KPiAJCS4u
Lg0KPiAJfQ0KPiANCj4gCXJldHVybiAwOw0KPiB9DQo+IA0KPiBPbiBBU1QyNzAwLCBmdGdtYWMx
MDBfc2V0dXBfbWRpbygpIGlzIG5vdCBjYWxsZWQgZWl0aGVyLg0KPiANCj4gVGhlIGFzcGVlZCxh
c3QyNzAwLW1hYyBydWxlIGluIGZhcmFkYXksZnRnbWFjMTAwLnlhbWwgb25seSByZXF1aXJlcyBv
bmUgb2YNCj4gcGh5LW1vZGUgb3IgdXNlLW5jc2kuIHBoeS1oYW5kbGUgaXMgb3B0aW9uYWwsIGFu
ZCBhbiBtZGlvIGNoaWxkIGlzIGFsbG93ZWQuIFNvDQo+IGEgbm9kZSBsaWtlIHRoaXMgbG9va3Mg
YmluZGluZy12YWxpZDoNCj4gDQo+ICAgY29tcGF0aWJsZSA9ICJhc3BlZWQsYXN0MjcwMC1tYWMi
Ow0KPiAgIHBoeS1tb2RlID0gInJtaWkiOw0KPiAgIG1kaW8geyBldGhlcm5ldC1waHlAMCB7IC4u
LiB9OyB9Ow0KPiANCj4gVGhhdCBub2RlIHdvdWxkIHJlZ2lzdGVyIHdpdGggbmV0ZGV2LT5waHlk
ZXYgPT0gTlVMTC4NCj4gDQo+IEJyaW5naW5nIHN1Y2ggYW4gaW50ZXJmYWNlIHVwIHdvdWxkIG9v
cHMgaW4NCj4gZnRnbWFjMTAwX29wZW4oKS0+ZnRnbWFjMTAwX3Jlc2V0X2FuZF9jb25maWdfbWFj
KCksIG9uIHRoZSBleGlzdGluZw0KPiB1bmd1YXJkZWQgZGVyZWZlcmVuY2U6DQo+IA0KPiAJaWYg
KHByaXYtPmlzX2FzcGVlZCAmJiBwcml2LT5uZXRkZXYtPnBoeWRldi0+aW50ZXJmYWNlID09DQo+
IFBIWV9JTlRFUkZBQ0VfTU9ERV9STUlJKSB7DQo+IA0KPiBUaGF0IGRlcmVmZXJlbmNlIHByZWRh
dGVzIHRoaXMgcGF0Y2guIEhvd2V2ZXIsIHRoZSBwaHlkZXYtPmludGVyZmFjZSByZWFkDQo+IGFk
ZGVkIGJlbG93IGluIGZ0Z21hYzEwMF9zdGFydF9odygpIG1ha2VzIHRoZSBzYW1lIGFzc3VtcHRp
b24gYSBzZWNvbmQNCj4gdGltZSwgYW5kIHRoaXMgY29tbWVudCBkb2N1bWVudHMgaXQgYXMgYW4g
aW52YXJpYW50Lg0KPiANCj4gT3RoZXIgcGFydHMgb2YgdGhlIGRyaXZlciB0cmVhdCBwaHlkZXYg
YXMgb3B0aW9uYWwuIGZ0Z21hYzEwMF9vcGVuKCkgY2hlY2tzDQo+IGZvciBpdDoNCj4gDQo+IAlp
ZiAobmV0ZGV2LT5waHlkZXYpIHsNCj4gCQkvKiBJZiB3ZSBoYXZlIGEgUEhZLCBzdGFydCBwb2xs
aW5nICovDQo+IAkJcGh5X3N0YXJ0KG5ldGRldi0+cGh5ZGV2KTsNCj4gCX0NCj4gDQo+IGZ0Z21h
YzEwMF9waHlfZGlzY29ubmVjdCgpIGFsc28gY2hlY2tzIGZvciAhcGh5ZGV2Lg0KPiANCj4gVGhl
IGxhdGVyICJuZXQ6IGZ0Z21hYzEwMDogUmVxdWlyZSBwaHktbW9kZSBmb3IgQVNUMjcwMCIgcGF0
Y2ggaW4gdGhlIHNlcmllcw0KPiBvbmx5IGFkZHMgYSBjaGVjayBpbnNpZGUgZnRnbWFjMTAwX21p
aV9wcm9iZSgpLiBUaGF0IGZ1bmN0aW9uIGlzIG5vdCByZWFjaGVkDQo+IHdoZW4gYW4gIm1kaW8i
IGNoaWxkIGV4aXN0cy4NCj4gDQo+IFNob3VsZCBmdGdtYWMxMDBfcHJvYmVfZHQoKSByZWplY3Qg
YW4gQVNUMjcwMCBub2RlIHRoYXQgZ2l2ZXMgbm8gd2F5IHRvDQo+IHJlYWNoIGEgUEhZPyBBbHRl
cm5hdGl2ZWx5LCB0aGUgaW50ZXJmYWNlIGNvdWxkIGJlIGNhY2hlZCBmcm9tDQo+IG9mX2dldF9w
aHlfbW9kZSgpIGF0IHByb2JlIGFuZCB1c2VkIGluIGJvdGggZnRnbWFjMTAwX3N0YXJ0X2h3KCkg
YW5kDQo+IGZ0Z21hYzEwMF9yZXNldF9hbmRfY29uZmlnX21hYygpLg0KPiANCg0KV2lsbCBiZSBm
aXhlZCBpbiB0aGUgbmV4dCByZXZpc2lvbidzIHBhdGNoIDMvNzogZnRnbWFjMTAwX3Byb2JlX2R0
KCkNCndpbGwgcmVqZWN0IHRoYXQgY2FzZSAoLUVJTlZBTCkgaW5zdGVhZCBvZiBsZWF2aW5nIHBo
eWRldiB1bnNldC4gVGhlDQppbnZhcmlhbnQgd2lsbCBob2xkIGFmdGVyIHRoYXQgZml4Lg0KDQo+
ID4NCj4gPiAgCS8qIEtlZXAgdGhlIG9yaWdpbmFsIEdNQUMgYW5kIEZBU1QgYml0cyAqLw0KPiA+
ICAJbWFjY3IgJj0gKEZUR01BQzEwMF9NQUNDUl9GQVNUX01PREUgfA0KPiBGVEdNQUMxMDBfTUFD
Q1JfR0lHQV9NT0RFKTsgQEANCj4gPiAtMzgzLDYgKzM5MywxMSBAQCBzdGF0aWMgdm9pZCBmdGdt
YWMxMDBfc3RhcnRfaHcoc3RydWN0IGZ0Z21hYzEwMCAqcHJpdikNCj4gPiAgCWlmIChwcml2LT5u
ZXRkZXYtPmZlYXR1cmVzICYgTkVUSUZfRl9IV19WTEFOX0NUQUdfUlgpDQo+ID4gIAkJbWFjY3Ig
fD0gRlRHTUFDMTAwX01BQ0NSX1JNX1ZMQU47DQo+ID4NCj4gPiArCWlmICgocHJpdi0+cXVpcmtz
ICYgRlRHTUFDMTAwX1FVSVJLX1JNSUlfRU5BQkxFKSAmJg0KPiA+ICsJICAgIHBoeWRldi0+aW50
ZXJmYWNlID09IFBIWV9JTlRFUkZBQ0VfTU9ERV9STUlJKSB7DQo+ID4gKwkJbWFjY3IgfD0gRlRH
TUFDMTAwX01BQ0NSX1JNSUlfRU5BQkxFOw0KPiA+ICsJfQ0KPiA+ICsNCj4gPiAgCS8qIEhpdCB0
aGUgSFcgKi8NCj4gPiAgCWlvd3JpdGUzMihtYWNjciwgcHJpdi0+YmFzZSArIEZUR01BQzEwMF9P
RkZTRVRfTUFDQ1IpOyAgfQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IFRoaXMgaXMgdGhl
IGZpcnN0IHBsYWNlIEZUR01BQzEwMF9NQUNDUl9STUlJX0VOQUJMRSBpcyBzZXQuIEl0IGhhcHBl
bnMgaW4NCj4gdGhlIHNhbWUgd3JpdGUgdGhhdCBlbmFibGVzIFRYRE1BL1JYRE1BL1RYTUFDL1JY
TUFDLg0KPiANCj4gRWFybGllciBpbiB0aGUgb3BlbiBwYXRoLCBmdGdtYWMxMDBfcmVzZXRfYW5k
X2NvbmZpZ19tYWMoKSBidWlsZHMgdGhlDQo+IE1BQ0NSIHZhbHVlIHVzZWQgZm9yIGJvdGggc29m
dCByZXNldHMgZnJvbSB0aGUgc3BlZWQgYml0cyBvbmx5Og0KPiANCj4gCWNhc2UgU1BFRURfMTAw
Og0KPiAJCW1hY2NyIHw9IEZUR01BQzEwMF9NQUNDUl9GQVNUX01PREU7DQo+IAkJYnJlYWs7DQo+
IAkuLi4NCj4gCS8qIFRoZSBkb2Mgc2F5cyByZXNldCB0d2ljZSB3aXRoIDEwdXMgaW50ZXJ2YWwg
Ki8NCj4gCWlmIChmdGdtYWMxMDBfcmVzZXRfbWFjKHByaXYsIG1hY2NyKSkNCj4gCQlyZXR1cm4g
LUVJTzsNCj4gCXVzbGVlcF9yYW5nZSgxMCwgMTAwMCk7DQo+IAlyZXR1cm4gZnRnbWFjMTAwX3Jl
c2V0X21hYyhwcml2LCBtYWNjcik7DQo+IA0KPiBBcyBhIHJlc3VsdCwgZnRnbWFjMTAwX3Jlc2V0
X21hYygpIGFzc2VydHMgRlRHTUFDMTAwX01BQ0NSX1NXX1JTVA0KPiB3aXRoIGJpdCAyMCBjbGVh
ciBvbiBBU1QyNzAwIFJNSUkgcG9ydHMuIFRoYXQgaW5jbHVkZXMgTkMtU0ksIHdoaWNoIGNvbm5l
Y3RzDQo+IHdpdGggUEhZX0lOVEVSRkFDRV9NT0RFX1JNSUkuDQo+IA0KPiBEb2VzIHRoZSBBU1Qy
NzAwIE1BQyBuZWVkIHRoZSBSTUlJIHNlbGVjdCBiaXQgdG8gbWF0Y2ggdGhlIGJvYXJkIHdpcmlu
Zw0KPiBkdXJpbmcgU1dfUlNULCBvciBiZWZvcmUgdGhlIFRYL1JYIGVuZ2luZXMgYXJlIGVuYWJs
ZWQ/IElmIGl0IGRvZXMsIHRoZSByZXNldA0KPiBjb3VsZCBmYWlsIHRvIHNlbGYtY2xlYXIgKCJI
YXJkd2FyZSByZXNldCBmYWlsZWQiKSwgb3IgdGhlIFJNSUkgZGF0YXBhdGggY291bGQNCj4gY29t
ZSB1cCBpbiBhIGJhZCBzdGF0ZS4NCj4gDQo+IFRoaXMgZGVwZW5kcyBvbiBoYXJkd2FyZSBiZWhh
dmlvdXIgdGhhdCB0aGUgY29kZSBhbG9uZSBkb2VzIG5vdCBzaG93Lg0KPiBUaGUgQVNUMjcwMCBk
YXRhc2hlZXQncyByZXF1aXJlZCBvcmRlcmluZyB3b3VsZCBzZXR0bGUgaXQuDQo+IA0KPiBJZiB0
aGUgb3JkZXJpbmcgbWF0dGVycywgdGhlIGJpdCBjb3VsZCBiZSBzZXQgbmV4dCB0byB0aGUgc3Bl
ZWQgYml0cyBpbg0KPiBmdGdtYWMxMDBfcmVzZXRfYW5kX2NvbmZpZ19tYWMoKS4gSXQgY291bGQg
YWxzbyBiZSBrZXB0IGluIHRoZSBrZWVwIG1hc2sgaW4NCj4gZnRnbWFjMTAwX3N0YXJ0X2h3KCku
DQo+IA0KDQpDb25maXJtZWQgd2l0aCB0aGUgaGFyZHdhcmUgdGVhbTogb25seSB0aGUgZmluYWwg
TUFDQ1IgdmFsdWUgdGhhdA0KZW5hYmxlcyBUWC9SWCBtYXR0ZXJzLCBub3QgdGhlIHN0YXRlIGR1
cmluZyBTV19SU1QuIEN1cnJlbnQgb3JkZXJpbmcNCmlzIGZpbmUgYXMtaXMuDQoNCg==
