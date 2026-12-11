Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985929;
	b=hpfMC3VK2uJY4PfTBgk2R4D5D9VUI2kqzPfV/nCHX0HuvD/HYIKJVt9XKiQKrYe3OTLY
	 LuVSkSXpvO+VaH0a5Q8b/ekplLATZsOYXEt7l8XWbJLMA8MIO12uGkes8sOirvTxZk/PU
	 HWgyiBuyITWRcJ1pAljV3qOlXELoTcrhiW9t0+dAl82TxYo8eVA9ZUH59Stfxx1ryXiQ6
	 E0chPKvJ01+vmdoNvh+YkVHnwIhFifcqXRft6/5xW+IjzVicTJskuoee9/iuzh6dtASvy
	 JLvPmSb2HRJSBYybpBBRBUEzv6FusFnbgmgSq5BTvpmF2ZSGQt+dCnzPsFfjO5OuD/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985929;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=U1vA+KRlLf5NdPGo+62/+9gqzvsFANTs2gkuJkxZQAs=;
	b=H683LQPJCpjfG2aAx7+M0Kj5pSrBwihxHjm91kBuxmUoYXYw+GqTsRevwiWOc5sg+A45
	 CPMX8zw2B/AAyKH/3Jf8GhQKiBYMD0ySZ2FLjJv6caMbok28u6xZIpy2gwG+ymdwKnSzv
	 ZtnHYQ5igvlh3PxAs4Q1RF1epBflkhD7MKXyaPNi8OIoBgtLtjjareTO7PEnPSGGl5kXz
	 v6MVKZ/ADumn+8+Ab3FzvEYmFCTaDSdq37z5hy8LqRBNeSM3Ro3SESsF/jTXkg+il2PUG
	 t9QEJohlkwdMqhUpNoWfEgszo5ETsn9k1nD5/FdeHwLuN8EZ3qHtkiwQHkYyo1Seijg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=JY5MP6ab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.95
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022095.outbound.protection.outlook.com [40.107.75.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2798606A329;
	Fri, 11 Dec 2026 10:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2798606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=JY5MP6ab
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlF2U3iaxf1DKbfxibuzGADsabJmOek6LSBKj5FUJgySF/wEGk2ajU7a1999NkKdDjVyAMdDC4PZiifOpRNSMrFGu5f0GbAxBIyCMq5hRZ90R5Q2rGmotKeEKMaNfAcD0OAwlBaDBAJDFuh5WlcO8P0ub371MUpFW2eAmY9Ple03AzTtG3QiaGelVf+YbeJMDpACjmcF1/7YfeYHXLmroR9u2CszV8tkNB1xVtYtkkJZ9nQ3TG4AHKfZlHuSjkgfoY6zK2DVz8GkEDIf1Oq+xUW33ggXp91Nywpb1nkDLO/eyz7tZOgZE8LPyEhMuwyPkY7EMcPpXRTHkUJsKPFIvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U1vA+KRlLf5NdPGo+62/+9gqzvsFANTs2gkuJkxZQAs=;
 b=j72sH8cwVi7Dj+eGvwUAqbp/jmA0WyCb6FgFHV9KljdUOmY0vDqRHMkyhnWihgUGu9Os4epwc3F4Gh1bryeqJwS8Kk39adjbWLYIHKyJb1r73iBqrEuprqF169qEYtDgglhv/ozEM97dBf3I/+nf9/7kvMIgVUoGQ5cZ8TthbYOm47vPzv9J7wVoIM1SXKrQEGF677lFOccBaZyDoQ7/L9xZImT9krnJo/5aiigJ2fpB/dvWmVLBjhv4YTvfhzec/WLHXOr7gCbcN4Pg4KLwAGYPUXU8BN822SBA7+n+5Ps2aNAzjXWRj1vPnJRsTz7XfjVARZsRXX/N2KiA3874+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U1vA+KRlLf5NdPGo+62/+9gqzvsFANTs2gkuJkxZQAs=;
 b=JY5MP6abQobsxnNKpdyAwlbmaFmRbtCNR+wHw+d3qZONLuN2lIZXspXRaD7bwmAPynIivWZREYNJ/qf+EicerI3ABo0BpyJBz5iKRP+9OxhZfO1PFnbGr0EPPZuqTucy2GZLJwQTqMV8FAbIj1xTJnivG5lbmt4yKARyQ8Kl/fgsKCSyaXfew2TXcpY/0oVbcqrIFOypJwAtKGQkvYYXXkgqxzl6sQzlEY9//ncZM8BUp2J9TkF7Tr7SUw09t6I4oNJ752dLxwtbwBVkSfVZGV8rUVaAOZbv1hIs4u924RQRWNCY7eR/gGAkajSJKJqFss9lkeWgQTCHxYsPNn48qw==
Received: from OSQPR06MB7252.apcprd06.prod.outlook.com (2603:1096:604:29c::6)
 by TY0PR06MB5729.apcprd06.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 10:45:25 +0000
Received: from OSQPR06MB7252.apcprd06.prod.outlook.com
 ([fe80::92af:c9d9:8779:d19]) by OSQPR06MB7252.apcprd06.prod.outlook.com
 ([fe80::92af:c9d9:8779:d19%5]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 10:45:25 +0000
From: Billy Tsai <billy_tsai@aspeedtech.com>
To: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>, Alexandre
 Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Philipp Zabel <p.zabel@pengutronix.de>, Miquel
 Raynal <miquel.raynal@bootlin.com>, Ryan Chen <ryan_chen@aspeedtech.com>
CC: "tbevis@amazon.com" <tbevis@amazon.com>, "linux-i3c@lists.infradead.org"
	<linux-i3c@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject:
 =?big5?B?pl7C0DogW1BBVENIIHYzIDAxLzEwXSBkdC1iaW5kaW5nczogaTNjOiBEb2N1bWVu?=
 =?big5?Q?t_generic_bus_timing_properties?=
Thread-Topic: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
Thread-Index: AQHdgtOT2XCb/RYwB02x6jhK0/FNJbdXomOAgAART84=
Date: Fri, 11 Dec 2026 10:45:24 +0000
Message-ID:
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
In-Reply-To: <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: OSQPR06MB7252:EE_|TY0PR06MB5729:EE_
x-ms-publictraffictype: Email
client-request-id: 5bacc47a-0285-4699-a594-897a7a406938
request-id: f2e1ad77-275c-4cad-b588-08df5773dcf3
x-ms-office365-filtering-correlation-id: f2e1ad77-275c-4cad-b588-08df5773dcf3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|921020|38070700021|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003;
x-microsoft-antispam-message-info:
 LLQODzI2ZDuXllptcw2bdAVCT9I7LHv7FBvcvV++Dey7SBDJldeSjQ/Wik8WIE6euphLbD5/RsxNJfqlYD7yEf48xvav5P7ijxFwJYfnjg8VmvfsMG/kkS0+ZXK33GrJIn1Q9jGyhCxT1lT544SNHChzaIisJf5HHRHQCxEap3rpldzw4SS/UEGjndU5xdLVVEc/yPtMmTkWM4HEzdPHZ+xk/jZe1I+VwcHeWSNIbGxHpCIaxuCJ2OXcVvFSpXIxlCYvttmhzEmpcjCkc93Zm08zCyAj+o3eWXhPsvRwBa/ZLMkeRYUKm7HdkdzVFHR8BZwS9AAKU4o/hTj3ZnapcAijmjd8L4DJA508CJqrS7gBZhDEXC+xDyXekNJbhriMe5L0TxjsIJyt73LCSXGQRstF3bpsOOnch6DocynTwt/hJxzFG8XMojFOOLbEksD3vz2oLwju/Px9Tv2iU9Y7GdL/XbXp3GdZwcL4waT9UleGYOZGGga7pHIuX0lyVNdg9FzSw8VsEn7yfaP7BZC7mxanzRCTvNjDremmGFMcgu0wZruMm3R+wkNuYS/gw7BdcTLnn6bup8UEQgBZmn4IunDIIFuMwrTdXN/6gzkFbLWmP9TZPvNYwynFKnxWMzBqE6adaxLWc53VnR1sATcI+HaNdO8OJ2RPRScEvl4zFM3yTD2SiGFRKkqGkKmY6rxyFWaX36YlqwqFZ0NX8CB1ZCh8PNjE4zyTLZkXaANCPe9TSz3MOOJPQ+ggC7kuPj6H
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(921020)(38070700021)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?RENTMGFIYjA5OVBib01VSjI0cVRuaUx6Z1pLTjI5RzhXWXg3dTg2VWtETHBDcmdS?=
 =?big5?B?cjVvWXo3amlkZjhLRmI2VFVoNFk0NFNuM2UzZ3VMUTRyb0dlamZ4QW5pc3ZsTXZX?=
 =?big5?B?czVJVnlxNzdNN0JScmtnUlN0OHlYNmdFRG5FTFBhS0h2Y0Nsd1EvZUhVWFRvTmlr?=
 =?big5?B?M2JQeDVsRkw1TUFwa2NZdXloNFNkTUk2UkgvdVVFZlFrcTN2Y1ZBMFpuK09EVVpE?=
 =?big5?B?cGJUd1VVeFFyRThOa20vSklIMXIzRS83aWJvdWhpMG14UU1XNE55R2hwZkdoWjl4?=
 =?big5?B?cFpQR1RmY3NqNmJWbzN3bDRPTC83d2JGNVZTNlNIUk91Ky8yRWxHL1lEL0J0cW9q?=
 =?big5?B?WUpGU2JkSjdXT3MwcXhHSjNaM291Vmd4L3hFZzVPYWxpNHRmMGZ5ekpMZ3dDdWQr?=
 =?big5?B?c0dQQVZIekhLRkVvOGhkME9hSjd2cVdSSEFQVjd0Q0VFSFJiNUVUYXo0MmJIUFFS?=
 =?big5?B?LzJSRE1UdHltZTVieEN1TmZvZHpPQUY2MWR2aGlGdWxRd1diS0xSbkN6RnlzMUFD?=
 =?big5?B?SGVkaEUrUkQ5RDNQYURtbjMvT1pEZS80SmRSekI2K1FnSUJBZUptTU9RbzZoT0ZC?=
 =?big5?B?YTBEL1dLYzdIWUZaWFc0eFV5V3VUWTBkRFJyNDVxLzR6dEFHUEZRdk9uKzZxcHRR?=
 =?big5?B?cjViSFpNcjh0UUJsRUVpMlU4YWtpVTV3WmJCTmtEZnpEcDZqMHMrQ1dCM2RQOHQv?=
 =?big5?B?SXc5a1IwNS9OaWNVQVYwaTBIS3lhQVFacFc4WnRGYVBIMzhseDVwU0pKZVFBS3Bh?=
 =?big5?B?azVvNTFvOCs1ZEFYSmxuamJiWnFKMis4bHFvTkNhdGptZWF0dkliaElMbWlyeVpN?=
 =?big5?B?TWNQRmk3cVluZjFWdGQ0RGl3WFQzU0lwL1EzdVZ5TzNsSllLMjJWSnExeTFONHZJ?=
 =?big5?B?SmlrZU9WRnV4bXdCVmVEWE5oQ2VsOGw2Z2hDTEZrQzlRbUFCdFByMHhoVDgzaE9H?=
 =?big5?B?aDVEcEY2VXcyaVhNcGJoaEo1Q3BNb0g1TE5MWmQrd05obFpnUkFkcHJpaDRJOFN0?=
 =?big5?B?RjA3MGFPaWx6L0ZwQUFLeVBkQzhpZFdLanNpUTBLWUdXR05qNFRaY3VlcmY4d0lY?=
 =?big5?B?dnhwcjVsUU8xUExlZXpDVjBIbmRiRkJZQlNlSUF4REZIT2xpa3ZVZG05T3F3Y0xi?=
 =?big5?B?eVBtbVNHQ0RqRmFaOE9qbjl0MkdLbGF5T2owVGY0azQ2cTBEZU01UHpyZ0liaXZj?=
 =?big5?B?VmVaUXV1V0cwZTIvNTQ3OWNPRXdaYTZvNzVCS09RMzUxSGNXenZHMDlQV1hVVnR2?=
 =?big5?B?VXhXZ09Ncm9YNGFzR212dFZLSVFwT2FPemFMTGFRWG5HUms4TWNXczMwRGxXLzZp?=
 =?big5?B?aG5kU1pNUEdKT3VrRjIzM1pYSkZCMUtCbnYvMHBTS29nMXltQmFwOUd2d3A4dVBu?=
 =?big5?B?MzJPWDJkVE9wb0NrOVoxbGcwYjBiaW93ZkV2aTFhL28vT0xYSVV6MVg5VEhmVE5C?=
 =?big5?B?cmdPMVdxai9YL0MzNG53ZHR0YnpseTl4MVVYZ3JDY2FjRi9KT1BMc2FQREtENmMr?=
 =?big5?B?d1J6Z1ZlaXJhcEZTdFRCc0l6UGFlZlg3eGptR0kwU0MxL01TcTlWYmRaTW83bnNV?=
 =?big5?B?OHl5SldSZXJkM0JDam5qZ09qSm5LOUFlNXJZWE5IUjhPVWZpN1R1bFJHdTFkR1Mr?=
 =?big5?B?V3ZyVTJ4bTRJUEtVclVGdktqTWN1TmI5N1FEakxuSnlxbzZEYkpWSTNLMjlkZDVN?=
 =?big5?B?bWR4clNsU1JJSlpPKzNFT2hNR3BoTFgyZTZ1eGw1cWFYcjVYaExNNmwzRTZETnpC?=
 =?big5?B?UHdiS0RndWExOGhPc3M1Z21IWEhGTWFoYXNVVmZETXdhc1NHK3ZVZllSZXcxNGxD?=
 =?big5?B?RW9HUmJIYmx2MmZLSVk2WXozaWNBVmVuVjhJNmxXZVFsL1MrM1MveWdKT2hWM2pp?=
 =?big5?B?OFBOWDRDYVlOd1FUY01qQ0Z2bk8rL3NiNWx3VGxkem02aVp2TWUyeFJZZXozNzhq?=
 =?big5?B?R0J5M0QwY29FRnRSQzNMWXI4WGVxbXNNNWVDUzdtVWtTWDM5ZkZxNFM3TFZaNVgz?=
 =?big5?B?STJ2WVFSdmRwK2FVc3laMTlzY0tYcUdiWkRaWE1jdlp2aU55YnBablNYckZ5REpB?=
 =?big5?B?Ymdzd2JPaVlJdjh6WXhMK3g0VDJDWjJxKzUzRmsrQmpTbmRZVzVSM2JuOUlIOWQy?=
 =?big5?B?Z1UveXhBbHBiMkFDWm83dGdCOEFPaVc0d1kzL3VybGpUaDhYNHJveTlxVTl3QlJy?=
 =?big5?B?azJwSUxzMzU0aFFhQ0ZRY2RyM254UT09?=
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSQPR06MB7252.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2e1ad77-275c-4cad-b588-08df5773dcf3
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 10:45:24.9641
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NL9RQQiecxxrrEz+EFfMOcozbB4ljRYFdC2IAUICjn/4F9o+T0VXTbdDPq6DG5wkmPIoNATClMsAsLK0YyT1pKJHgJzOX6oysbPShvjQn+E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR06MB5729

T24gMTIvMTEvMjAyNiwgU2h1bHpoZW5rbywgT2xla3NhbmRyIHdyb3RlOgo+IEhpLCB3b3VsZCB5
b3UgbWluZCBzdWJtaXR0aW5nIHRoaXMgYmluZGluZyBzZXBhcmF0ZWx5PwoKU3VyZS4gSSdsbCBw
b3N0IGl0IG9uIGl0cyBvd24sIHdpdGggRnJhbmsncyBSZXZpZXdlZC1ieSBhbmQgdGhlCmRlc2Ny
aXB0aW9uIHN0eWxlIGZpeCBoZSBhc2tlZCBmb3IsIGFuZCBDYyB5b3UuIFRoZSBBU1QyNzAwIHNl
cmllcyB3aWxsCnRoZW4gZGVwZW5kIG9uIGl0LgoKVGhhbmtzCkJpbGx5IFRzYWk=
