Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842100;
	b=yGNWGa0HkF5+eQSJfaVFYdkzyUMlyxfjSpxIkSv9HfdTJLcLzeG4R4UtrI4EpnoDUW84
	 XrOWJHxdpMqqNaj4RJO2UqUXoualh96RbIQs88N7lJNu46NvJ3+kUqlHi6+8ab+5xN6Yh
	 I/61qnQ0RLOf4oDP4YEBCTDChHdD6VM44bGPG5nMSHcmdNuTQFVjUnQHHAKP3CQdmGdBq
	 c90qnT6xVMwQUeGm+bFxraaw/gUvRklmLWOptgIeAU4shPHtn5pSrBeHgNnBnCRIYFaoq
	 2vJC3xXWaH85n3CNAli8sgDVw7Y95gzuHQ0WBx2LJZEOPKE/eF41qGmHEK0Qz3Xw6ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842100;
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
	bh=deYiRTxKdlU74jgumw1k+iVzPTZKXU72ZwlQlyv5zk8=;
	b=YBmOVd17WpsfIRksQwgZwpoxEvHryb4Fm+z6aGNWEp0MTCGPLFqEf4oAnLdw43QLU7/6
	 kqeKVQRaT314ULXkhiIZ2HResLES8O2sbIuc+CKIohqCTZ9CzU+9UOZdwULb5139ocu3u
	 G6HqIlEgOwFdIHpJ42MB9hla9dMsos0UXxnjL1h2nIaFx3iE8IDxX3yuubq2wt2/5AKIs
	 cjzfz3p/zaUmoqBm8MSUpUsiBGUEzEX5WGXzgku+l2MMjpL3v0FYpUHqEbuxSrqR4oj6W
	 lnesZqGCjNvAz2KmxoTxcW10ICwmIBodmle7G8Iu86Bs+0JwyydH1SfpWvZyAaIUT5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=fPHan95j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.78
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023078.outbound.protection.outlook.com [40.107.44.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CFE606A31A;
	Mon, 21 Dec 2026 08:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=fPHan95j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f6Pp5yln0OVazqhgYOkuZH5RL7Tt7c3nAidhbIu7b/6JMDYdS4P2XgX1oIr7SELcD3w+DZggzky4NBTFfvM/OkDSKXWRF4VZAAlKfA3ZtjyjdWR8LTKhSI20gRPEq7aoir9EPbUl1wx7U8aS4/u2vG0xynJNj6y30dLZKEKOJfXT7cPnS7SQW9Ytxcrtsgr1oFERlumbRTodi6c6LAv09uFekvoWwXI79Kh0whWgB0NnjTfnGUmPmgTMijRF9E1oy6VJMUzE4VKIe9Jp2HqE+vumKB1wcGtrC3/YjtF8A7fU0tFk4gi+Eq8BrSmRa24A7tJ/rIQEq31e5sxWDvI7cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=deYiRTxKdlU74jgumw1k+iVzPTZKXU72ZwlQlyv5zk8=;
 b=UyymBFuTJExJXsOKEXNUKvEQTpwJHN6aX3s1XoNXKqHafbaRlxqLr1GvY8hFkKG42/Npkt+MvAmwUlA/dkujYvQ/2JBhn/Zxdog5rxbEriACsoJH84J68l6RXriwqS3jOIxfW1yE9dScnrjrKKhrOys3fodOwcrgnnzcmbkpmwVnvZlCMMUz5GXoSNcoFb7/3lYSSSTtbrp2Ew6ujJjvDpMQUa3/MJKcxyEuFCC2Q0udoQkrfe4QWzhVyWEw4/ugR4xB8z3EDnpyfKXTZdPakVj903glYWIw9VyBKqJCMRItEOvLuunuTp/AiHpH+J5rbG07F+3LBTARghf7zu/frg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=deYiRTxKdlU74jgumw1k+iVzPTZKXU72ZwlQlyv5zk8=;
 b=fPHan95jXJJMRyvj0SiyVX8wQHJaEMQfah1imiCZqqnI9BTa+fIrP54mn7XFAprz7f19CCdJhn9EWE3Zfy6aO+o4vRiXHwR79LmuF4C4lDUqX21fe8rBjuBrQfLRhUacajI3719UK5ktTYnGthqZlYfusTNumKm2sTAt/RkIPLa6eFPI8Jcnba76GV71I3jGkIvP/HqQQ6Kli75/2qpKSN7KvLLLsBlwcQYAbtGUw0/mjO5kZhkSMVdmVNKfvGSgCz6nX0bZQhhUxYJKo56C/VspsttilqfObeDHiNEaiEVy3gl6lyaaBZJzVdEAevolmwztcDoOssNQQpKM5niF1w==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by KUXPR06MB9036.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 08:34:54 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:34:54 +0000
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
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDYvN10gbmV0OiBm?=
 =?utf-8?Q?tgmac100:_Add_AST2700_upper_DMA_address_support?=
Thread-Topic: [PATCH RESEND net-next v7 6/7] net: ftgmac100: Add AST2700 upper
 DMA address support
Thread-Index: AQHdhreLYJ5NKPvKPEqvOoIKSAniJrdY1xKAgA5ns6A=
Date: Mon, 21 Dec 2026 08:34:54 +0000
Message-ID:
 <SEYPR06MB5134F04DFAE047F661944ECC9D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-6-02c08cf464e5@aspeedtech.com>
 <179705014547.3148.7774098424866845341@kernel.org>
In-Reply-To: <179705014547.3148.7774098424866845341@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|KUXPR06MB9036:EE_
x-ms-publictraffictype: Email
client-request-id: 42d1a7b1-cb1d-4414-81ad-b04c61777ad4
request-id: c2069f97-c6ff-4e6e-b83a-08df5f3d49a0
x-ms-office365-filtering-correlation-id: c2069f97-c6ff-4e6e-b83a-08df5f3d49a0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|4143699003|5023799004;
x-microsoft-antispam-message-info:
 /e/lAXjZYV+o6QVfet0kVW349hwD7NU9sEZhNnmvhpeyYDs2rVsYQmhQq+p7rI2K2f2iVyPaSVIf/YTGXQQ4TzuakR3FSnd6Giz/g78uqCuWBovDUXnHWdurdUo2XhQ2EIvYSpksKOO+7d91XrEdInG62iowbmvn+U3fsYM0/5oeNSobKB1dPg+3p+1exUEZKDFb/4mIIp8L2j1iiHWbySC3aG9SO+5yT2pEZxdzWGdpppGnmVEUEbZqOiJu0MU/HEBCCc6BmpGLUC41BjGKlVN0oecdtDrakjRtjffQpc7SP17bncS2B7XmUDqlZZeKkkfq/mawoJoqUL5osj2/+NEuWaYCE+EOA+sivLOUCZjGJNEZowVoMavA5H2te4PgRoHrGROIFTWE8bPXPqPl63oSQFApxZYLp9wCS/WZP6SntyduPxagJLllj5El2fEp20IStqXXpJ1tUd4qiBTijFn0qKnJ+bw3lbBoYPRRVRQXWwfLe8wiKYM1fj3EQz86cHdBPFTZFUWkprsUAtpRVZyx7rveTk5nVzT13LFqv52Nly+FKEg5PnD+TWsmFrcE7LyOqsd/qUCDQPjYEitP0Pco0Qkd1vtN+vSFkkKetzO6v+MPhxF9XMsMNUteLS9067+i5juv8ho6EdUoluaZKP95xSKeDznR4HFtiZYKat0PeEEtdkQocQ75zkLGiCPasMr24aAJt6di3l8y56QbrQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QUdkRU1SZ2ZydjRTL0hXN2JXOWl4a1FENEIwNHJzbG8xSlZaU2dRd1BGSFFk?=
 =?utf-8?B?Y2p4ZmVHalhOaHVxaldsL0RwdE95QXkxd1NmU21hTHdoWndUb0dzUWdtUVRX?=
 =?utf-8?B?clVUc0pWNmdORlc0bmVmb3I0czVDWTBwVzBKeXJtMzJZSFVCYVlGMVh4UXdk?=
 =?utf-8?B?WlQ1UmdnandyNWw4djJVN3JGYzh4dDRRcEZaaGl3aHVHcXZtTWhHanE2cEt3?=
 =?utf-8?B?OWk1NWxjZjVSak9NbVVJYUFoeU1lanNxU3JNK3RnS1BNV2NFVWNoK0FPazFS?=
 =?utf-8?B?Q0N1TVJWNG9Sd09TUDdiaUdFaUNUejVML1RYVVVmaUJlOEhvbWR2b1kvRXpL?=
 =?utf-8?B?SGpyZWlkK01tTGFlb2VPZlByY3hZVEQzZ0Q3N3Q1RGx5eVVoZXRxNTBJNmx1?=
 =?utf-8?B?dFlPOXJnMmM0ZDBYRHJMYlByNlhMbzFieTc0REY0UlBOSW5URkVaVjBIN3Jx?=
 =?utf-8?B?RWpXa05mbUkzazdyM0t5Sm1kbUZrZUdGVVE4ZzEzbHlRcVhwNHpjMWRTQWsv?=
 =?utf-8?B?TFZDRUJaYjh3VzZ2a09NbEsxLzVXQ2pLSDVtV3B4cHZZUG9GZzZ2c0tzM3B4?=
 =?utf-8?B?Smd3MHg5eVZ5TzlDU0RrZS9zQWZWcWprSVc1K1lJTnpPZFFxUEkxMUxpSzJI?=
 =?utf-8?B?V3pIMUJtWE9yS1RONlNNbWJKSGtwSndBanlmSVRBaFZGMHkvNjhGZG9abHlZ?=
 =?utf-8?B?dDBDRUhGS2xlenlCd0dFVnIwUnBQbE1QSHZ3NldadDZQMzU1QVRscmJmQ3dX?=
 =?utf-8?B?eTNLbFNBdFlraXcxZHNQTXU2SjAxMVEvNThFNmhNVkFLb0lqSUpQZmc3blkz?=
 =?utf-8?B?Wk8rYUNnN2l3U09neFlsT0RSN29EOHJsWVZDZENSNDNLa3kvWVR4b3JlYVFh?=
 =?utf-8?B?SDZWdTF2TFVYbkYvYkhObU1RcTNJU29TSEdteklZZkUxdkwvbnZHMUpPcDBE?=
 =?utf-8?B?aCtzU29kbVcyeGVyZlV3VWFLczl3WWhzUmxQaS9mSmxmUWpHVTlwMVR5RVla?=
 =?utf-8?B?NW1UR0w5UXk0V1hOQ3NNRFExVFQwUm5ycnZydTZtNlB0U2RtMEt5SnQwTUJj?=
 =?utf-8?B?WG5TNGNoa1doVUx1UzA1dTZFUWNqVmtNUGV4N0J0Vld5S3NXSlJCU2JuTUEw?=
 =?utf-8?B?d3RuclZITG9tYzk0WG94SUNHSTllbHRmQWl6Z09aN2sxRDFmWUFpaEpCeEhL?=
 =?utf-8?B?ekJCWXQxUjJWc0JDS20veWdZay9SQkhaOHVWQVg1N0FJTHRoaGxMVEJpT1Jk?=
 =?utf-8?B?UUNaQXNHNEVKSjNKaFVLelNXaXVNZnZyT1Bva0krQm5GbWFwb1V5OWRvaHBM?=
 =?utf-8?B?UlJsNWZ0WFcwT3FzaFNzVGdpNjlxT2NFN1dzZnM5VHV5NnVKTlBTRDJrY2Ir?=
 =?utf-8?B?WDZlUXNjeWVSZjdwR2pKUUxBQkNTNWxiYVdmSW9uT0JNaFZYNzBQZ29zT0hE?=
 =?utf-8?B?dEI1eGQ5MzRnSU5WYmN6ZE4rdExtTit4ZGpuUFFNcjdUL3dZY3RnWkh3dkVs?=
 =?utf-8?B?YmJvTE9QMVNrVkpXT0E5YmhjUmhHRVZ3R3ArODRuQ2JBd28rUGtBWnRwRHho?=
 =?utf-8?B?V0FBaFBSMFdjdUwvcm5jUEUwOGlOcDRVc2g1SVBEMjlCYktZV0JXY0N2enZP?=
 =?utf-8?B?L2paUHRXSGRYZ1pnZWRjQVBNeGlmd1ZKcXl6Rzhia0V1dEtoRTBhcHc2d3Fx?=
 =?utf-8?B?WVc3M0VaK3BSdWhKQ0d2eDVoRXI4ZzB5bXg3R2FBKzh1cFVmK0lzMC94OHk2?=
 =?utf-8?B?TFR5OW9GUjYwSVF2dncvTFVId0s2VUZieTRDZ2owRk90T1B5U0ZIdWl4VERI?=
 =?utf-8?B?M3ZqQ2pyZGJWaGZsOTFVNFNkaGxDeitMTGszRmR6TE1pdXM4VFF5OHQ3bWhG?=
 =?utf-8?B?cXkwZHMxaHZBcTlrREc1bnFWQVpCeitiSW9EaUptSmtOWHNOTVdDNFF3VGpL?=
 =?utf-8?B?cTltcENMZGFoMEdlNWZJN05xV2haMTF2dTRzVFVDV1pSZ0pieVhzbkZ6OFlP?=
 =?utf-8?B?MHU5aTQ3bjNiTWtaN1ZDaHpWT2xUNGgwODNSMURTenoySkprei9kOFZFZ1lP?=
 =?utf-8?B?L1l6R0ZvSVVxdUZDc2pvTDVIajV1aDdqYmVDb3pFay82S1IyKzZpSndvZnlz?=
 =?utf-8?B?N0hwUEI5aTh1YTkvWm80cksybWdma29nNUdWR0FFbDNHRlpiYnZ4cmxveHp2?=
 =?utf-8?B?WXAzb1kxY3o5aXNTaVZmdzJsMU1RVkxobTNGZlAvU0JnenR4bkFycUhpY0VO?=
 =?utf-8?B?UVU5Z1FNMFpVRnhhZWFxWUJHT3ZsWERSZ2RmendmaFZLT0xadHZFMUd5Y2Rq?=
 =?utf-8?B?WHMvcjRrc21KWWdZWmtoMXFjNTg5NG9wdnZLUURrMHlQRlNKRktRQT09?=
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
	Rmw3lst9XdAPw4oWuUa6PAwE0YTW5wBYcMdm8epL0oAiXqfpyHFYIKh+SQG5+4sQzkt3uOJIlKfcP2/JBeoCeSi1EzHwQH2W0Jt2XTZwE963ip2AboibYbzZXbZ6CM85J7tHvrGngWQe2p/fuPnXW+8fIj8bKHhakH5G33YALSxNIT+vnaUnOlVrqtUjQY4k9Ybu0uXjpyGhiQFaNN0NfJv5CO/SXjVmbqqjSwzkcfXkHwGcwIfq+neR62gansub1UlQPZ2Buy4UtNT7BOhMMsbYtAWHhVdVy0RYr64Z8fRi4Sc9bDlaHkNQ6/Jl4GgeaRyqn77c3lydYCLi60u2vg==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2069f97-c6ff-4e6e-b83a-08df5f3d49a0
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:34:54.2196
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IlaNIOyDg1AMureJEAx4s5RjU0KfwfsMGHZ3Tdh0rX7wG7GaZ22bz5DmoccUkIS2/YB1da4iZ1NDzQf56nnxY8oEilQOkaNQwC+CBGH8cp4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB9036

PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gSXMgaXQgc2FmZSB0byByZWJ1aWxkIHRoZSB1bm1hcCBh
ZGRyZXNzIGZyb20gcnhkZXMyIGFmdGVyIHRoZSBoYXJkd2FyZSBoYXMNCj4gY29tcGxldGVkIHRo
ZSBkZXNjcmlwdG9yPw0KPiANCj4gVGhpcyByZWFkIGNvbWVzIGFmdGVyIHRoZSBGVEdNQUMxMDBf
UlhERVMwX1JYUEtUX1JEWSBjaGVjayBhbmQNCj4gZG1hX3JtYigpLCBzbyBpdCBzZWVzIHdoYXRl
dmVyIHRoZSBSWCBlbmdpbmUgd3JvdGUgYmFjay4gVGhlIGhlYWRlcg0KPiBkZXNjcmliZXMgcnhk
ZXMyIGFzIGEgd29yZCB0aGUgaGFyZHdhcmUgd3JpdGVzOg0KPiANCj4gCV9fbGUzMglyeGRlczI7
IC8qIGxlbmd0aC90eXBlIG9uIEFTVDI1MDAgKi8NCj4gDQo+IEJlZm9yZSB0aGlzIHBhdGNoIHRo
ZSB1bm1hcCBhZGRyZXNzIGNhbWUgb25seSBmcm9tIHJ4ZGVzMy4NCj4gDQo+IERvZXMgdGhlIEFT
VDI3MDAgUlggZW5naW5lIGxlYXZlIGJpdHMgMTg6MTYgb2YgcnhkZXMyIGFsb25lIHdoZW4gaXQg
d3JpdGVzDQo+IHRoZSBkZXNjcmlwdG9yIGJhY2s/IElmIGl0IHJld3JpdGVzIHRoZW0gd2l0aCBz
dGF0dXMsIHRoZW4NCj4gZG1hX3VubWFwX3NpbmdsZSgpIGhlcmUgYW5kIGluIGZ0Z21hYzEwMF9m
cmVlX2J1ZmZlcnMoKSB3b3VsZCBnZXQgYW4NCj4gYWRkcmVzcyB0aGF0IHdhcyBuZXZlciBtYXBw
ZWQuIFRoZSByZWFsIG1hcHBpbmcgd291bGQgbmV2ZXIgYmUgcmVsZWFzZWQsDQo+IGFuZCBjYWNo
ZSBtYWludGVuYW5jZSB3b3VsZCBydW4gb24gdGhlIHdyb25nIHJhbmdlLg0KPiANCj4gVGhlIGRy
b3AgcGF0aCBpbiBmdGdtYWMxMDBfcnhfcGFja2V0KCkgaXMgcmVhY2hlZCBieSBlcnJvcmVkLCBy
dW50IG9yDQo+IGZyYWdtZW50ZWQgZnJhbWVzLCBhbmQgaXQgb25seSByZXdyaXRlcyByeGRlczA6
DQo+IA0KPiBkcm9wOg0KPiAJLyogQ2xlYW4gcnhkZXMwICh3aGljaCByZXNldHMgb3duIGJpdCkg
Ki8NCj4gCXJ4ZGVzLT5yeGRlczAgPSBjcHVfdG9fbGUzMihzdGF0dXMgJiBwcml2LT5yeGRlczBf
ZWRvcnJfbWFzayk7DQo+IA0KPiBBIG1vZGlmaWVkIHJ4ZGVzMiB3b3VsZCB0aGVuIGdvIGJhY2sg
dG8gdGhlIGhhcmR3YXJlLiBUaGUgbmV4dCBmcmFtZSBpbiB0aGF0DQo+IHNsb3QgY291bGQgYmUg
RE1BJ2QgdG8gYW4gYWRkcmVzcyB3aXRoIGRpZmZlcmVudCBiaXRzIDM0OjMyLg0KPiANCj4gQVNU
MjcwMCBEUkFNIHN0YXJ0cyBhdCAweDRfMDAwMF8wMDAwIChtZW1vcnlANDAwMDAwMDAwIGluDQo+
IGFzdDI3MDAtZXZiLmR0cyksIHNvIGJpdCAzNCBpcyBzZXQgZm9yIGV2ZXJ5IGJ1ZmZlci4gSWYg
dGhlc2UgYml0cyB3ZXJlIGJlaW5nDQo+IGNsb2JiZXJlZCwgUlggd291bGQgcHJvYmFibHkgaGF2
ZSBicm9rZW4gcmlnaHQgYXdheS4gVGhhdCBzdWdnZXN0cyB0aGUNCj4gaGFyZHdhcmUga2VlcHMg
dGhlbSwgYnV0IG5vdGhpbmcgaW4gdGhlIGNvZGUgb3IgY29tbWVudHMgY29uZmlybXMgaXQuDQo+
IA0KPiBJZiB0aGUgYml0cyBhcmUga2VwdCwgY291bGQgdGhlIHJ4ZGVzMiBjb21tZW50IGluIHN0
cnVjdCBmdGdtYWMxMDBfcnhkZXMgYmUNCj4gdXBkYXRlZCB0byBkb2N1bWVudCB0aGUgQVNUMjcw
MCB1cHBlciBhZGRyZXNzIGZpZWxkPw0KPiANCj4gQW5vdGhlciBvcHRpb24gd291bGQgYmUgdG8g
a2VlcCBhIHNvZnR3YXJlIGNvcHkgb2YgZWFjaCBzbG90J3MgZnVsbA0KPiBkbWFfYWRkcl90LiBX
b3VsZCB0aGF0IHJlbW92ZSB0aGUgZGVwZW5kZW5jZSBvbiBkZXNjcmlwdG9yIG1lbW9yeSB0aGUN
Cj4gZGV2aWNlIGNhbiB3cml0ZT8gZnRnbWFjMTAwX2ZyZWVfdHhfcGFja2V0KCkgcmVhZHMgdHhk
ZXMyIGluIHRoZSBzYW1lIHdheS4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ZhcmFkYXkvZnRnbWFjMTAwLmgNCj4gPiBiL2RyaXZlcnMv
bmV0L2V0aGVybmV0L2ZhcmFkYXkvZnRnbWFjMTAwLmgNCj4gPiBpbmRleCA4YzM1Yzg5NWIxNDY1
Li4wYzI0NGIxYzBhMzUxIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2Zh
cmFkYXkvZnRnbWFjMTAwLmgNCj4gPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9mYXJhZGF5
L2Z0Z21hYzEwMC5oDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0yMjYsNiArMjI5LDcgQEAg
c3RydWN0IGZ0Z21hYzEwMF90eGRlcyB7DQo+ID4gICNkZWZpbmUgRlRHTUFDMTAwX1RYREVTMV9U
WDJGSUMJCSgxIDw8IDMwKQ0KPiA+ICAjZGVmaW5lIEZUR01BQzEwMF9UWERFUzFfVFhJQwkJKDEg
PDwgMzEpDQo+ID4NCj4gPiArI2RlZmluZSBGVEdNQUMxMDBfVFhERVMyX1RYQlVGX0JBRFJfSEkJ
R0VOTUFTSygxOCwgMTYpDQo+IA0KDQpDb25maXJtZWQgd2l0aCB0aGUgaGFyZHdhcmUgdGVhbTog
dGhlIFJYL1RYIGVuZ2luZXMgbmV2ZXIgdG91Y2ggYml0cw0KMTg6MTYgb2YgcnhkZXMyL3R4ZGVz
MiB3aGVuIHdyaXRpbmcgYmFjayBhIGNvbXBsZXRlZCBkZXNjcmlwdG9yLCBzbw0KcmVidWlsZGlu
ZyB0aGUgdW5tYXAgYWRkcmVzcyBmcm9tIHRoZW0gaXMgc2FmZS4NCg0K
