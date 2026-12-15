Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329290;
	b=ZpjxjVWAWPBrc8qPmD1jG2fRN8hIfJorlJFRqcHCaTWQrL6AR5qpU6Cpq1vxkYnTMLDe
	 w32nafY3Mvsg9TZagG1wLGwbycWYPCDyF5x30CABYAnFfjsllAlNenEM4CCOZAOse0Apa
	 V0TjwbgB0rZG2ZRpbLXgjxahJXryiRjdPGoS0/XFIJ5gmO/X021wO7UjgW2m/H+gU4SaR
	 74Dg47iXv5Si33RSo55bnyJ9tyUOtFnfPKx387opwHSRKEzASoYHLGCUy9RmK/uNZgQuF
	 n3LgLlSu64OYX4f6bXkEJD497UAPenYwLfhx8Rdba308ktQOomILqXWcnDivtR01EEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329290;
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
	bh=oPxD4TLXcLiB2016efT90Yydu0j0tIErgKva3UjY0aI=;
	b=KBfMlC2EyeIP+3ZNugjoAMSN4A0TbB/f7lT/uL8qrMDdHolWaVCSRwIP9twZO+i4xymp
	 etj2jWfp586mlF703twBCWVXJ8k5e5NvRWhS/ET0JhHj611C/ZlbtRLVlIhb5BXlG18nv
	 WUccDEzU+EO/+6YIXhAUICKBasKYJ9J1Y1uomUH2huDB6dGV2ukXa44AW3HcT1WgwfjAw
	 a+Fr2UMgZB/d/ccRzI9qMby/N28JRCS5kQcg0akOH6Oe9Bo2fpXpn0gNtncYBBFtO+xMM
	 SbDCO5b/N9hgOFRoNwbrkUCG92gxEKcubCxw9LJbKAiJoVtAdLRMGocOYyj+RFyjp5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=K2bZ2sRx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.86
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022086.outbound.protection.outlook.com [52.101.126.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A484606A32C;
	Tue, 15 Dec 2026 10:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A484606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=K2bZ2sRx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vewjCcC8PTP7JEx3ZSFXB8ZQWYjgoxy9IQs2DxMzF5TqphFjbD9V0DwV4ISRjUIQI5iu2coilz7UsEjRml+9w1WH5qhyWuILr+DEX/+WQdnsNacUupRbMwstM6HiTDrWQ8+9j6nY9QLqflZZysdUU2OORYi1qU5FZXB33dX4QIJuXmQhEf92PpbbmfNK1jMsGB2NbQLrKGzy5Urn4JVwMMnnq9qWanNo28VtUC1FWQE08oKQaj2tLdZZggGqFpTJF8bJrybMgMgLbrsSoIWuukZy0DJEvWtvU80TVVU6GfX09ffH3txz0lxKCVX7Ag6mEyln0HBF4Zu1M1cSkVKTJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oPxD4TLXcLiB2016efT90Yydu0j0tIErgKva3UjY0aI=;
 b=ixR11f7MUbSznZo8BPPq/vTPlgqg6mVVysSfm4jbAB3EgfpaLC23XxSIFTf2IdDXYWCFub3RJoLTmI0T8g6g2SNNWONVcZxE0G5t//eEjLvqRjMJ51uCuBbimVbYJ4QGAx+Oa8v1c+NSGTMjuxxPcjE9oV2yWAlNYOZobbCnK5i5rTyLmO4KMGhzRs6wcvo0q6qy0XEr+yb2ErOY6VdA8ae/XpPkdDRA4G5Fn3zr+bMRXzb1jfiZG5QeWTlQcv2TWvzhN9TrngJX7UDK0O7a+oXhoYJk+jIuZzn3wPIjjRFkfFOMPBKT+n3FkB3eGURArXQMQP+UlF+VZSlX+viceA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oPxD4TLXcLiB2016efT90Yydu0j0tIErgKva3UjY0aI=;
 b=K2bZ2sRxfhia9m/lsFRcLwCegpFpbmLRlLs9vLpgtxLRtCXPK8r9IdNtKSLyyUtUZ/NLArO3xc/paxKab3tYCHoj01qq3XdXk/l43cL9y+e5vKj0Z9MinsxFtItDo7+0SObC307UfA1Mxhk+xsdZFqLNlM+1XLQR+WLAnauJzsJ9uwU3ViKIQ1qiYMip/oFhWA5qyyVblhHoEh+wLRNvNjBl4Tb3UW4s/X43oxD/OMmAtKZZAlWMi0jhevJREhL4AfTKAHeUWAkj4KK+IcnEyqkXqQ0AX48/gF3lRgotdTOkS5xNIcLRcTkYUBTGOETPP+HIBjKVbOtdhTl6E1EroQ==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by TY2PPF567CBE20E.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:08:06 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 10:08:06 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: Rob Herring <robh@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Po-Yu Chuang <ratbert@faraday-tech.com>, Eric Dumazet
	<edumazet@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Conor Dooley
	<conor.dooley@microchip.com>
Subject:
 =?big5?B?pl7C0DogW1BBVENIIFJFU0VORCBuZXQtbmV4dCB2NyAxLzddIGR0LWJpbmRpbmdz?=
 =?big5?B?OiBuZXQ6IGZ0Z21hYzEwMDogTWFrZSBBc3BlZWQgY29tcGF0aWJsZXMgc3RhbmRh?=
 =?big5?Q?lone?=
Thread-Topic: [PATCH RESEND net-next v7 1/7] dt-bindings: net: ftgmac100: Make
 Aspeed compatibles standalone
Thread-Index: AQHdhreGSW6zhtFOq0GlfLhAAFWNIrdTKfmAgArAy9A=
Date: Tue, 15 Dec 2026 10:08:05 +0000
Message-ID:
 <SEYPR06MB5134B730DF26A21475ACC93C9D5F2@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
 <20261208135455.GA3751271-robh@kernel.org>
In-Reply-To: <20261208135455.GA3751271-robh@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|TY2PPF567CBE20E:EE_
x-ms-publictraffictype: Email
client-request-id: f26be3a0-23b5-40fd-a3cf-09571474ccd1
request-id: ef4448a6-0502-40f9-33b8-08df5a935017
x-ms-office365-filtering-correlation-id: ef4448a6-0502-40f9-33b8-08df5a935017
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|4143699003|56012099006|261009223027099003|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 MbpQGOXaPPuyUqkE2gOW+USU1hy5BxyRVr8sYrGCHjxU3qgcNas1ZWvAy2zHTaVIbEwLPlH64ZdmQ0G/U7FEOhCmctflbUoK0YvobS5aOTlXg/PFNwm4Pg6uAuDnBSQMZOBYZ6Zfq7Dj51jqCqG0qqU4j/pWIJOZtwajTwa9fliBlzkOuBAsfMPTWfuYSPxLCaj+EUbY17b4tlmzc684V7xTvZRSnTARB898S5oKmbZ+n5f6NJtrwGPsy4Ub4rk2QzAsHiarqE1cfglNZifpsx0KeIM8SGpWVxhI6HxODdWtN1SCU9GyG4jjufZLpF2sZwKEhweUQSo1UyDWeNIZ8ZEgZVlwMDW+tAb+1zid7BzBRZpyypo72sSYvrg76KsbwsIeSNnpwfuSvcVAYBp4t2AgF6M9mTaYzQF1D/8gX66u9g6j0zcYI3j+ZFb9HOCe6G5iNfWkaHX7oDshJJA8/itLWSnlEgGFObbect5M/Ud0r37L4EXtgIBBZhOnr2/gVEWz7Ey5JLMWaRJYonyqLUvP9hSDrylX+byI01f9lrslb1iol5N0kxyZYjrbMK2Be5QUy7tG0jXg6pxMMUmJlqsnE49F+RI5wzFHLjt5wjDFiIU//1+8S+/g0KzjgBnUDfTIFkFqqMdL71tor9sYeSvIuf3qKXLdtos+VtvcXMOklUA9YgT9caWlS7PpRI30Op8LKMQGalAxBQwk06JbWsVjN/wfBjN+naIsdM8exvk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(4143699003)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?R3VOWFJ2NUU3N1JleC8xU2ZaaVJ2R1VzYVMyQy9zeDlXa2pQQ1FRQS9RV3FMd3BF?=
 =?big5?B?ZnJ1WVk4VzRvdnllWCs3SWJVMGZ3OHdIR0llNFplRlBXMktCNDBRbXEzbFlNOFZy?=
 =?big5?B?c001bnFLNHRwUnJ5eS81dVJCSVBzZ3pGOHJvYy95OXNyaEozVG9yWTlHNWNQbW51?=
 =?big5?B?T3NXMWMrQTNqMHIrUU9XMGZqaU1aclVRdlptcG94YnJyUGxveExDdmxPdmorOGQ2?=
 =?big5?B?SGRDZFpmRWh3b2Vwd0tQR0Q3N09ORy9VdEhXTEM2b29FUjNDRUVRbjkwUHBuaSt1?=
 =?big5?B?ZHoxRkZ2ZmhhUTdKR1hNYXcrQU4wbTJBZFkzTGc2d1hZSCszMHJKN0tZeTBMYzFr?=
 =?big5?B?SzBuNmd1NFFQUFlTYmZoMVF3emxjRmdYaVVYT2NTMjVWcGtDS0dMbXpRQnpXaWx0?=
 =?big5?B?OXRTekFacjJqeHJLNXc0K0thTktTY2pENCs5dCt0VVdORzR0eUhoaEg5Y0t5ZlRM?=
 =?big5?B?UHM0WE9nYTZ6VmpMTlJIOXJ3TEYzejNYdjRhZy8yUVdjc0doNmFvc3pSb3I2UGdx?=
 =?big5?B?L01DYVdLUFF5QWtQZEd6d3FFVnNKKzY1SDFaRVp2MDFBWjlDT1F6aGluVzk0WlZn?=
 =?big5?B?OGppZE0wTmtJS1EzeEk5eWZYeWg2N3lzZkZXWWluUEQvejFZZUhNVGd4TWRWL0dx?=
 =?big5?B?WmZUNzUyRjZvck1oQ3pjTmFyTlZNdkpZak5nTUVmeXRobkhHWFRLenlFYjdrd3FW?=
 =?big5?B?KzZNQWo5bXl2L0ptTURTenhuZ011RGppQmFTOHVUeHk5cEx0VFBOTStuMjNBVHd5?=
 =?big5?B?YmgzdUExSVl3ZkR3VWRpUDNvTS81djZqUnYwYVlUUXhDeHBxaHQ0NFV2WEtobzRv?=
 =?big5?B?Y0Nsb2V5Y0g5NnlnMzFxUGk5OHFMWjFYbjc0dzc3cmdwMzA4Tmh2M3NpMkFrdDlk?=
 =?big5?B?ZDVORGtqQ2daaU5QeUJUaUVaUXZ2NjlYM3UrZTRiSzVnZG5FOENGblhLK3p5eUxS?=
 =?big5?B?MmwwL3NGZWtMUk1DTlJnTGx6RmFmdW5RR0ZoVnBHZ3V2SmhGY2FqcmZ3d3dPTlpx?=
 =?big5?B?V3lwRUhGbk9kYnhMV0hncWxUbUZkSXhWNHVJa242a0pPZDJ5eG1zTWp3NjlQUHdm?=
 =?big5?B?TXdvSEl1ZlNQa0ViMVZzZStGODQ0dzgxTW1PMHRjalJGY1UzdlVHcURzN0duVUlm?=
 =?big5?B?WS9pUzZjbTYyRWMvZmtYbVlQM2xFMHBBZHNkeGFtQnhnVm4rdkEvcVVrYWwxY3Bz?=
 =?big5?B?YjN3ci9JK2RIcnFEZEJuUkMxejVtZG9tM3IxL0RyeXQ4YUgxMjFqQWxYZHQ2S1Yz?=
 =?big5?B?ZTEvL1FnZDNLNmFqWEZsNUcwTHZwVUgyeVUrNWJBdkhEbWFZMDJYS2VFamlnUm5w?=
 =?big5?B?S2daVHlyZ0RpMFYvUUt1ZGFaT0Vxc0c4TFNGbHgzSzhETC9CNDlxMVB6clBGYWF0?=
 =?big5?B?RXBEU1h5ck15eHhJZG53T2ZhR2tTZDlCNVkxT0FIZ2U3R2I3aHhpNWdtSjF3UURU?=
 =?big5?B?c2trY0pSZ3AyaisrV0thcXcrekxWbkxCTXlpZU55dkZIRjYyWlpVMWJtUnpQRFk1?=
 =?big5?B?MXpEVU1KRHdLc2FuWnhNNnZzektFYTYvMHIyVXVaWmZVMHd5YktPQVdXcklzSklZ?=
 =?big5?B?a0Qrc3NtOFF2TVJvSCt0dnNwWVVJWi9PWFFNdXoyRmdPM1lqc3BTbWpEVkhxclRK?=
 =?big5?B?ajN0VUlsZ1VxeTArREE0UnV5Q3NEd3REOUR2K21FL2dGcDZVRGlESk1hS3lnWGhM?=
 =?big5?B?L0hoaU55YkxIRG5WVytOemFwZytscTlSWkplL1VaMUVSTDBVRHBicXVtdzFNTWdw?=
 =?big5?B?TkZLbmxrOTV3ZTU5eFNKMU1vbFczQjk1aS9FUjNpOXluQXhuVUdELzRSNGNHSmgx?=
 =?big5?B?Z2U0UG9idUlTdzVhdlVGMXNva3VDdlJKSG56N0J4cjYrYmlrOVNXNVVnaW1RWEpE?=
 =?big5?B?d3E3V1BQYkNTRVR5NFZRSkh2YkRqMTE1eUYxZFpEaUxHOTZiT3NRazk4UWFQTmUr?=
 =?big5?B?MU83TWx2dzQzeGkxV1V1Q1F4dVBMc0svcmtHdU1JMTYzRFBnd2NDdmNCWitBUEdw?=
 =?big5?B?eVdDTGxsQTVsRFFIZ3NmS3Y5akdPTmhtK3BqZmgxblE0cHI4Z1BOMnZuVzNUQ3Vi?=
 =?big5?B?cUVDVlJvdUNRZjJib2c2Q01IWWhSQklIVWxuVDlZcXpxVUpWNFI0cnZQdjdnSXlC?=
 =?big5?B?dlB3QXhLWTcyVk1Jald6Y1lKZVA1cktOdFRVVnIvSFpuY3JBcmhzYmlNKzBjNTRt?=
 =?big5?B?TlBzMCs1NW5wTlluYUg4RlFZWjJOQT09?=
Content-Type: text/plain; charset="big5"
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
	SdimbEucYfCOCbjdo5XcS2u+v1ok9h8Om6kGnAJ6RHbJWBAd1ezh+gT9MjCKMppjA/5bc9AXovtbsJbsOYlEDxlm2IP2TVC4YWIwCqhzBQY/1B5jEoeVHuR6dLh+KTHAAt/l6ajQ2EVIpBEbZmxnGl3htRmvs9ORbTRlXZYUryes0XwCLXUCvzjwyqG5HzTV88e23o1lNnnIJLjxIZjzg5hAM3MdznxqMpeCxHEgulnMkyy0g6Rk2VX//vDbnq9C7XdkoIiCGwFNwAlclhdiuXe2VAyANMM9LliDqoq7G3MYUJol9yJR1/Adl7q3pzVrbU7ATFvISQCa1ZrhS5jxnQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef4448a6-0502-40f9-33b8-08df5a935017
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:08:05.9806
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nocDIiBlhjiHnlzRfsIAoI1WR+z9VV6saQijS8MF+lSn6IbDAS38l/i4qks0JPCAsNkOP5/59PHailMvcEhnPtgMbsv8kJB607rH5fNQfew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF567CBE20E

SGkgUm9iLA0KDQo+ID4gVGhlIGFzcGVlZCxhc3QyNDAwLW1hYywgYXNwZWVkLGFzdDI1MDAtbWFj
LCBhbmQgYXNwZWVkLGFzdDI2MDAtbWFjDQo+ID4gY29tcGF0aWJsZXMgYXJlIGN1cnJlbnRseSBv
bmx5IHZhbGlkIHdoZW4gcGFpcmVkIHdpdGggdGhlIGdlbmVyaWMNCj4gPiAiZmFyYWRheSxmdGdt
YWMxMDAiIGZhbGxiYWNrOiBpZiBhIG5vZGUgZXZlciBib3VuZCB0aHJvdWdoIHRoZSBnZW5lcmlj
DQo+ID4gZW50cnkgYWxvbmUsIGZ0Z21hYzEwMF9wcm9iZSgpIHdvdWxkIHNldA0KPiA+IHJ4ZGVz
MF9lZG9ycl9tYXNrL3R4ZGVzMF9lZG90cl9tYXNrIHRvIEJJVCgxNSkgaW5zdGVhZCBvZiB0aGUg
QXNwZWVkDQo+ID4gQklUKDMwKSwgc2tpcCBBc3BlZWQgY2xvY2sgc2V0dXAsIGFuZCBsZWF2ZSB0
aGUgRE1BIG1hc2sgdG9vIG5hcnJvdy4NCj4gPg0KPiA+IE1ha2UgZWFjaCBvZiB0aGVtIGEgc3Rh
bmRhbG9uZSBjb21wYXRpYmxlIGluc3RlYWQsIHNvIG5vbmUgb2YgdGhlDQo+ID4gQXNwZWVkIGNv
bXBhdGlibGVzIHJlcXVpcmUgdGhlIGdlbmVyaWMgZmFsbGJhY2sgYWxvbmdzaWRlIHRoZW0uDQo+
ID4NCj4gPiBOb3cgdGhhdCB0aGUgQXNwZWVkIGNvbXBhdGlibGVzIG5vIGxvbmdlciBuZWVkIHRo
ZSBnZW5lcmljIGZhbGxiYWNrLA0KPiA+IGFsc28gY29uc3RyYWluIHRoZSBjbG9ja3MgYW5kIGNs
b2NrLW5hbWVzIHByb3BlcnRpZXMgcGVyIGNvbXBhdGlibGUNCj4gPiBpbnN0ZWFkIG9mIGxlYXZp
bmcgdGhlbSBnZW5lcmljYWxseSBvcHRpb25hbDogYXNwZWVkLGFzdDI0MDAtbWFjIHRha2VzDQo+
ID4gZXhhY3RseSBvbmUgY2xvY2ssIGFzcGVlZCxhc3QyNTAwLW1hYyBhbmQgYXNwZWVkLGFzdDI2
MDAtbWFjIHRha2Ugb25lDQo+ID4gb3IgdHdvLCBhbmQgdGhlIHBsYWluIGZhcmFkYXksZnRnbWFj
MTAwIGNvbXBhdGlibGUgdGFrZXMgbm9uZS4gUmVxdWlyZQ0KPiA+IGNsb2NrLW5hbWVzIHdoZW5l
dmVyIHR3byBjbG9ja3MgYXJlIGxpc3RlZC4NCj4gPg0KPiA+IEFja2VkLWJ5OiBDb25vciBEb29s
ZXkgPGNvbm9yLmRvb2xleUBtaWNyb2NoaXAuY29tPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEphY2t5
IENob3UgPGphY2t5X2Nob3VAYXNwZWVkdGVjaC5jb20+DQo+ID4gLS0tDQo+ID4gZnRnbWFjMTAw
X29mX21hdGNoW10gaGFzIGhhZCBkZWRpY2F0ZWQgZW50cmllcyBmb3IgQVNUMjQwMCwgQVNUMjUw
MCwNCj4gPiBhbmQgQVNUMjYwMCBzaW5jZSBjb21taXQgMDNhMmFiYTUwYjJjICgibmV0OiBmdGdt
YWMxMDA6IExpc3QgYWxsDQo+ID4gY29tcGF0aWJsZXMiKSwgc28gdGhlcmUgaXMgbm8ga25vd24g
a2VybmVsICsgZGV2aWNldHJlZSBjb21iaW5hdGlvbg0KPiA+IHdoZXJlIGEgbm9kZSBoYXMgYWN0
dWFsbHkgYm91bmQgdGhyb3VnaCB0aGUgZ2VuZXJpYyBlbnRyeSBhbmQgZ290dGVuDQo+ID4gdGhl
IHdyb25nIEVET1JSIGJpdC4gVGhpcyBwYXJ0IGlzIGEgYmluZGluZyBjb3JyZWN0bmVzcyBmaXgs
IG5vdCBhIGZpeA0KPiA+IGZvciBhbiBvYnNlcnZlZCBmYWlsdXJlLg0KPiA+DQo+ID4gTm90ZSB0
aGF0IGFyY2gvYXJtL2Jvb3QvZHRzL2FzcGVlZC9hc3BlZWQtZzQuZHRzaSwgYXNwZWVkLWc1LmR0
c2ksIGFuZA0KPiA+IGFzcGVlZC1nNi5kdHNpIHN0aWxsIGRlY2xhcmUgdGhlaXIgTUFDIG5vZGVz
IHdpdGggdGhlIHR3by1zdHJpbmcNCj4gPiAiYXNwZWVkLGFzdFhYWFgtbWFjIiwgImZhcmFkYXks
ZnRnbWFjMTAwIiBjb21wYXRpYmxlLCBzbyB0aGlzIHdpbGwNCj4gPiBtYWtlIGR0YnNfY2hlY2sg
d2FybiBhZ2FpbnN0IHRob3NlIGZpbGVzIHVudGlsIHRoZSByZWR1bmRhbnQgZmFsbGJhY2sNCj4g
PiBjb21wYXRpYmxlIGlzIGRyb3BwZWQgdGhlcmUgYXMgd2VsbC4gVGhhdCAuZHRzaSBjaGFuZ2Ug
d2lsbCBiZSBzZW50IGFzDQo+ID4gYSBzZXBhcmF0ZSBzZXJpZXMgdGhyb3VnaCB0aGUgQXNwZWVk
L2FybS1zb2MgdHJlZSwgc2luY2UgZHQtYmluZGluZ3MNCj4gPiBjaGFuZ2VzIGRvbid0IGdvIHRo
cm91Z2ggdGhhdCB0cmVlLg0KPiANCj4gRm9yIHNvbWV0aGluZyBsaWtlIHRoaXMsIHRoaXMgYmlu
ZGluZyBjaGFuZ2UgKnNob3VsZCogZ28gd2l0aCB0aGUgLmR0cyBjaGFuZ2VzLg0KPiBCdXQgc2lu
Y2UgaXQgaXMgYXJtMzIgYW5kIHRoZXJlJ3Mgc3RpbGwgYSBnYXppbGxvbiB3YXJuaW5ncywgaXQg
ZG9lc24ndCBtYXR0ZXIuIEp1c3QNCj4gbWFrZSBzdXJlIGJvdGggbGFuZCB0aGUgc2FtZSBjeWNs
ZS4NCj4gDQoNCldpbGwgZG8goVggSSdsbCBob2xkIG9mZiBwb3N0aW5nIHRoZSBhc3BlZWQtZzQv
ZzUvZzYuZHRzaSBzZXJpZXMgdW50aWwNCnRoaXMgYmluZGluZyBjaGFuZ2UgaGFzIGxhbmRlZCBp
biBuZXQtbmV4dCwgYW5kIHdpbGwgcmVmZXJlbmNlIHRoaXMNCnBhdGNoIGluIHRoYXQgc2VyaWVz
IHNvIHRoZSB0d28gY2FuIGJlIHRyYWNrZWQgdG8gbGFuZCBpbiB0aGUgc2FtZQ0KY3ljbGUuDQoN
ClRoYW5rcyBmb3IgdGhlIHJldmlldy4NCg0KVGhhbmtzLA0KSmFja3kNCg==
