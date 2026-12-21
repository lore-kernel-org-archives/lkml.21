Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.126.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797842327;
	b=M3jYkNs5VRNzOQcNw5Bpb+oaN8r+oC3ur5Gtl/i0VWyBH0+vq/1G0xj/4OCK/L2Kvlbd
	 UikDOOdUrgxAujogmoqhdFD9dt1m6x0rLpO9GveyUrDfoHkXrycNJxU6yjoU8wfBpXCvP
	 LiyKKJXG3QCgtfy+pgPCSdrcd49cXnxNXrmvJEcTCqdvrEEKy4py5DXvMAIZZHKNrOB9q
	 fVUCW/OcFQ11XgjuE8harr61z/vAGouNiMTu0iiHtUZ0NzulG6CFzo1R0wqB0Y10dSEu3
	 2GVXqC6Ruqahr1OpWhYS2a3gBzBiOJB8skP72ys8cSMC5E1iTqW0kR3f6zBrb5qP6Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842327;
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
	bh=ipgWubYHRmMofqCqHinoA5UA98JHP7htlLiukKWi7tU=;
	b=hoObipyp9SckmVjWBzLXJpy7JrTkWSaNCAyIdCj16VqM7LnzoX3mC0TtTVfvma6HYVM8
	 w18LqTQhfLpcS+ggeEIiXy+0kR9kxf/rbokLRWo4FdaZU7KEfdgHJ84i3D+g9V18EamfV
	 8gbXAS4/fU+ZPCSUP5DUDLAWjhKPdeO3whJCF00OFnWpFAnfzpm5ASds1jjyTtwpSTc5O
	 7W4RxD1AknWMitvRyihPg5fBSam2D5afDlBcyv8Ht4FyEUz8sKfuETMy7lS6Xeuf/gG9w
	 9hU7D8xloLyAv+ANa9JL40/Oaw2qDCJnrko9z6qNp8bNhToo+wmikpEc3EJfYrEohqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b="Lu/4ZOD2";
	arc=fail smtp.remote-ip=52.101.126.119
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022119.outbound.protection.outlook.com [52.101.126.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD30606A33F;
	Mon, 21 Dec 2026 08:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD30606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Lu/4ZOD2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O00yRPbGwEPL94Dxj2Ofn3IMWjAG622uD1k0qJmefbnMj/iM3rZ1/qtYSbgwsQkPVcyZnxUsnDRtj6ImiT/zyxWGgn2EqkCG3+2BTouvYI159LEySdOaxOAdqSocsddFreXChOqXNqOhfjYSkBKz1ABtyQpyLptUj1nkQbx6pyUtPNC60S1Q6MbYy9s4HF85LDniqbplCVTu8dJdL+ENrCBJ0SkTEoitQI0Mj/9tQ981AevSXkCPGrvv8qYTQzg9gbU5KKDJvfFSn9SJkh0ewd87p8V9zOZh8NF69Iqymd2FovYm6w3m9fVwTJ5IjN5C9VWSxkYkLmyOvUaliv7DyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ipgWubYHRmMofqCqHinoA5UA98JHP7htlLiukKWi7tU=;
 b=ssGmfTOmnCe/hAqxhs6/vvyuBEVmZfzQisEOgMZ3kEEaI4OLrPXe30S9KaK1LR7yMGCUThJrlejVMdwQqdLheqcGVlC+GkfIIvh9s3rh1e5++8OQuy+QIZDUQRIG3rYFUX5HU3/BgYKhNazJTpx62k3IZRKuS+CuZ0+awpFRtA43TQPjMcFH2ycNTcVBGU1IVpuxu3SnDkHb4srQaMPEhak9HDrQoIUxErjlk5IOZT0sEERHAC4A2zhBFy6FSCZbjjse2hoeJIW49VCwOBVvrxATreDHQGg/iF9xV4/o8AjhEoxXTnyCLjZ0D5omZwYC95DvigwJdGUmUL4b/j2Tgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ipgWubYHRmMofqCqHinoA5UA98JHP7htlLiukKWi7tU=;
 b=Lu/4ZOD2i7HFJldzp9vBcPREFqa/j+790mR55NczHtbE/GBmbjyCjUQWhrAubKYKjmfn9pz3XEaSFLIM2g1E9gi7llQvsYbloHIxhxP3IlYqCE+Rt4SIfPo/+/pxPWTWKd17XQX6A3blivNIpQgG48bSLb1jsBaeD1q73HZbJuB02Uw/IL4HQS3p7FETIfS00ka8jn7xsPzr8Unu53gdq4CsnsbgruGbmbYfwscIkE1sRrPEf+cPrtmHDLni1aaXg4MgLvHW39K6U0nPketeJoLOkojDZ9N3MQktfT08iH3zNIE3jIwbbvLP2KNEglmTtEBM+0+SLfg4uqrTkmdHvw==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by KUXPR06MB8366.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 08:38:42 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:38:42 +0000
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
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDcvN10gbmV0OiBm?=
 =?utf-8?Q?tgmac100:_Allow_building_on_ARM64?=
Thread-Topic: [PATCH RESEND net-next v7 7/7] net: ftgmac100: Allow building on
 ARM64
Thread-Index: AQHdhreL3eumV7mNV0OGdzQU0UCGkrdY1xSAgA5oysA=
Date: Mon, 21 Dec 2026 08:38:42 +0000
Message-ID:
 <SEYPR06MB5134CFB19CEEED82997194D29D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-7-02c08cf464e5@aspeedtech.com>
 <179705014700.3148.2201611683244978103@kernel.org>
In-Reply-To: <179705014700.3148.2201611683244978103@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|KUXPR06MB8366:EE_
x-ms-publictraffictype: Email
client-request-id: 72c4143d-c697-4a54-88df-3a4e787efb48
request-id: c9ac5203-fd95-4ca8-1d08-08df5f3dd162
x-ms-office365-filtering-correlation-id: c9ac5203-fd95-4ca8-1d08-08df5f3dd162
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|4143699003|56012099006|5023799004;
x-microsoft-antispam-message-info:
 Yh6ALEQ4tPwRlQSnM07W1eFv/ULl7ONP3cg8NaZHyNoXNPefEZVZ1zGw65ZmJXgeN5rl2SDKxv0Dfu9ihDEEw0/wOVcHofD7+INbrF/mvHMZ4duzGdacskixMdX/41pkQ9MRINLbR6I+goNafPNcWZSM00JMlS78sr/Ol7NQ09SSOi8fEOhlA42CnkMog8ePayVQpL0RquIUwUB4Dq0eDoK0t+R3w5Tekji3gJayWBngCPgFZ2zhClC6KjKLWOvN1nA3rcJ49pMs5/MzL60PCgZrMvlnVpR3y/ioXWrdRFdhlmaZvwoETP0DA/ja3St4KxBIO4eTZoJitxmXNaCDe5KpOSBQlSRqzRY3kQvCUasdVixCgh8aC3rj0eVa1PFjmf17uuzLa2N40MphacGHVifOof8fN/FHf5Gjv8cPvLCp7bu3N8FiOOT85W64x2LBoFZ0bp99nFwyeiNZFRvxPN6nkT0iMkTbRwU5YUSABdBYdJfoYT25LYSMDo5u0Bv7LcUqpPLk7olSKF2AUGZMSR/6b0rRTQWJbgNKzrLT6VsAM/c7d5fH4zGPif4nqrn2c6tZUGwUlTp4KBLLFDp5CR608+vaoHjEXcsV3hP3onxOerWJ7C8AvipSzpu6ckJhE2LoqcuY7K61ajIn8vKnP5R+d+2GpqAlhfOtFFvnQL18b/K1wsAFJHR4WV28Io1zDrLBqGHsy/p23KeeIG/P6PKXeJafzgBWRWEqUdFFAIQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MjZHTktDOWxxLzhVelE4aVZuT2hXekRQZ3A5UVRjVFk5Q0ttWFBhMkU4Z08w?=
 =?utf-8?B?RnBMV2NIMXZ5YnBNWDFlVmRndjBueThNUnlOa0oyZE5HSWtEWXV0Z3BwdFRl?=
 =?utf-8?B?RWpZNWF5MHZIVE1vN3FUaUdxRkZuR29XSXZ6QU5xUDUwa25rdzkzVlRFZVpV?=
 =?utf-8?B?RzRUdFQ3a0J1cFovNzh6QWpDSlIzSWRiTUx2ckZENUx4bjhKK1NVMWFpbUZZ?=
 =?utf-8?B?Vys2cHhHWXNKRjdHT1BjbWVmN09EaUlJYjl6MGpKZW9GN2JtWjZLeXVwM3ZG?=
 =?utf-8?B?d3NhVmt0U3prN1Fua0ZIUjRQUnFXZ1dwdWhZZkgvSjFkS0t1YThQMTQzR0pq?=
 =?utf-8?B?TFprVTY2YmRVb1RpSStwWnpUdU1DdVh3NU91U25nZmdzSHdibzJGSEdWdGxr?=
 =?utf-8?B?QmFETjBZNnJYYU9KKzd5ZkdQTlNHemxYdGU1dkhtTzFTcUl4a3NtWGxBcy9T?=
 =?utf-8?B?UC8zc3lETG1scTFLdm1CYVlzZFZ0SmxrN2dzZ01DcUpZeVRDY2RURkVjcEw4?=
 =?utf-8?B?VWJXYnA0WmQxQkFCUHJmcXNJR0o2L2crRXFuT2ZKY2czQ3JlZWozMnFpcEdr?=
 =?utf-8?B?T0k0ZzQ2VEx0ZjA3aUM3VHZCOHU2RWt1ODZ4S1YyZ2dRODlhVWhHQm41dEho?=
 =?utf-8?B?WGpvOW4vK2xvdDM4V1VCaWVDZDVJZzA5STdEd3ZsblF3NjdBa2FFanIwdTV2?=
 =?utf-8?B?YWZWRkdFdkdXSWtpcDVTR3p0NTVFV3lrNGd0cmpUMFk5QWhXR3M5WDhTMmsr?=
 =?utf-8?B?UHMyTVA2YWhoRU12dHRMbzRNZGNEME5RSm9ZcTJPbTIxalJvbk1QdWhBc3d0?=
 =?utf-8?B?ajdYdlFGSS9adnpKNHcvSUxZTG9DeEtaRjNqSmh2TG9xbXhSTGR2SlNVZjZ0?=
 =?utf-8?B?YXhnd2E5MVpBU05EL0tBNS8rWHVTQ09nTFlvTmJlTXN1ZG9oZVM0SDFob2pm?=
 =?utf-8?B?MXBXYVRXbkltNjRPanpGckNBbVliNFo0Tm54U2wyTklTdmJoc0VDY3l2NlVK?=
 =?utf-8?B?MjU5bW5nNGtYendwUzF0eUNyREhmblJnTFJwa1RHVW1pMDVmbFBhQW12cUoz?=
 =?utf-8?B?YkFzZlZ3K3F0S3oyN2crODFJbkhKcmdVYW82cUlYTVpJdHkxd3h4TUs3cGwy?=
 =?utf-8?B?aTZhRjVyWlAyU3hXQS9pbEFCWTFWV05TZFhVWnhJLzM5dXVtVUswb1BPZVAv?=
 =?utf-8?B?MzFaYzl3SE85ZWtuUytpVFZyeDJJMW1lakJjUWt0VktYbW1QYnQ2Nnc1dUoy?=
 =?utf-8?B?N2hOQmJ4cjZqdHF3SlYzbnpUQ2FuaXlHOXVjZFJBK3B2c1JwanhFV0FqV2NG?=
 =?utf-8?B?VW5KOXVUTW1pcWZiejVLQ2xxbW03Z1JMMk1WYVpLMm9JWW50RGlpYnZzS29T?=
 =?utf-8?B?TVJNZEN2OWR6bk9sZEpFbC9VRXBiYkFGeE41NGlkNktpSTFNaWFGK0ZBUnZK?=
 =?utf-8?B?SWpWZkwwejhRWTZ1V0hBaUdDb3VsSThTbUoyRjAwL3FRQUdiS0VvRkpCMXEw?=
 =?utf-8?B?S3plREJvRVQyZlNlYW9UNnV1TnRxWk1qSWl2NnlHMEE5MnlCMG5UOEFsZUNF?=
 =?utf-8?B?ZFVGTzJqRis4eU5qUHc0U2FnZWQ0a3dUeTlYMWlUUnBBY1l2emFtbDVNcDlz?=
 =?utf-8?B?WjYySXlLRmFseTYxVHdIbGFrbkwzZU9uelI5WmxYZDBrdjAzQ0RUVjFUMXRO?=
 =?utf-8?B?NXprelRqRDEyVmlIVldOTi9nNXlYUXg4OEcwR1lVcm1IMldlTlJJam9PdmEx?=
 =?utf-8?B?Q3JOYVZFVTZuU3FqOEpUZkdlSnI4d08rNENyU1NqV2tmb0FuNEhKdFc4VE1M?=
 =?utf-8?B?cWExdUE5Y3dIUFg0aFdTS2owamNDaWR5aXNiY3UyWFNscWZEa3pHZldsdTQ0?=
 =?utf-8?B?dmdPMTk2clV1MFViNklxVWtmUWs3ZHVCMnZ6UmFnMTAzN0liS09sWnFBd0F6?=
 =?utf-8?B?bFpOSFZuRFZsMEFraE5xWCtWZ0tQSXI4VDAzWkl4ZnVGUEpYWGZYNjRqYU5P?=
 =?utf-8?B?bXhQcFptME5saUFaV0tkVmRTSGthcmEyeW1uelhFV3hmQnY2dWJCY3RPNXox?=
 =?utf-8?B?Tk1QME5jWFB5Z2NxRzFvcTROaTNjZFVMM20rOE9IUjVFdXpPZWhiNERtYm5h?=
 =?utf-8?B?ZmdaTHNYdTNiZzRKeENHMmZqYXFFcHl1emZjbVgzQ2xNL1kzTFVobzR3WWha?=
 =?utf-8?B?Wk9VT0h5OGtsZldDWjBCV0xyTXBXZHRGM0VSbkQ3VmVzSEJ1OGhYRzNjOE4x?=
 =?utf-8?B?NGhMUEczZFRJYnJzQ1JUTzEvaTQzMko5UEhJVmNHZ1o5YllKRm1hRHhpSFky?=
 =?utf-8?B?VnNlVXFRRDlvSGs0dy9tSVdiS1M0NHFQenIxSXhSc1JjZEJORVVLQT09?=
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
	jLszKgAne3hrZwaGFXCreh7/XveUboRj7ksfpW1bY3jAl0NR5vEwX8ULmE8Sbb3gC5gQmX9D4Fs8OMRlZRLquXkETRWK8ZGq0VBHTQMOaf4sul9BLkBvk8RsLiYwLNKgzFGV7yOlIbprRGlGGWgUg0O+iZEoNyixfshH8Yk0gZfdxtCq3FlEIA6DxOjeFAuEVgXvOrMSDIMVw36U7JZgZcNKj19z+mrtIwPM6I8hAXAQ3HmEvW54roAdLwTfzp+eadwWp2UqJXu3YhckzIzYP6oxGnGy424G5vvMOzlJz1JxdKDaIrrvZ23wnk50qwwWErdnr+cxcWqJgfOdoMI9fQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9ac5203-fd95-4ca8-1d08-08df5f3dd162
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:38:42.0352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +EACkpLSgM76r+7nO4avT/LNof0GgW1Xn9W67K7tsJ9yB7Q7w2ohiZcdvHCAZoDjdlJC6qJAnnJ+/GlAzREBZh599jsZXQ5iZZ2Ih6m7ZRw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8366

PiBbU2V2ZXJpdHk6IExvd10NCj4gVGhpcyBpc24ndCBhIGJ1ZywgYnV0IEkgaGF2ZSBhIGZldyBj
b21tZW50cyBvbiB0aGUgbmV3IGhlbHAgdGV4dC4NCj4gDQo+IFRoZSBzZW50ZW5jZSBhYm91dCBN
QUNIX0FTUEVFRF9HNyBhbmQgRlRHTUFDMTAwICJub3ciIHNlbGVjdGluZyB0aGlzDQo+IGRyaXZl
ciByZWFkcyBsaWtlIGEgY2hhbmdlbG9nIGVudHJ5LiBUaGUgY29tbWl0IG1lc3NhZ2UgYWxyZWFk
eSBleHBsYWlucyBpdC4NCj4gQ291bGQgdGhlIGhlbHAgdGV4dCBkZXNjcmliZSB0aGUgb3B0aW9u
IGFzIGl0IGlzIG5vdywgYW5kIGxlYXZlIHRoZSBoaXN0b3J5IHRvIHRoZQ0KPiBjb21taXQgbWVz
c2FnZT8NCj4gDQo+IEFsc28sIGlzICJ1bmNvbmRpdGlvbmFsbHkiIGFjY3VyYXRlPyBUaGUgc2Vs
ZWN0IGluIEZUR01BQzEwMCBpczoNCj4gDQo+IAlzZWxlY3QgTURJT19BU1BFRUQgaWYgQVJDSF9B
U1BFRUQNCj4gDQo+IFNvIE1ESU9fQVNQRUVEIGlzIG9ubHkgZm9yY2VkIG9uIHdoZW4gRlRHTUFD
MTAwIGlzIHkgb3IgbSBhbmQNCj4gQVJDSF9BU1BFRUQgaXMgc2V0Lg0KPiANCj4gVGhlIG9sZCAi
c2F5IE4gaWYgQVNUMjYwMCBzdXBwb3J0IGlzIG5vdCByZXF1aXJlZCIgYWR2aWNlIHdhcyBkcm9w
cGVkIGFuZA0KPiBub3RoaW5nIHJlcGxhY2VzIGl0LiBXaGVuIEZUR01BQzEwMCBpcyBkaXNhYmxl
ZCwgTURJT19BU1BFRUQgaXMgc3RpbGwgYQ0KPiB2aXNpYmxlIHRyaXN0YXRlIHByb21wdCwgc28g
dGhlIHVzZXIgc3RpbGwgaGFzIHRvIGFuc3dlciBpdC4NCj4gV291bGQgaXQgaGVscCB0byBrZWVw
IHNvbWUgZ3VpZGFuY2UsIGZvciBleGFtcGxlIHNheWluZyBZIGZvciBBU1QyNjAwIGFuZA0KPiBB
U1QyNzAwPw0KDQpXaWxsIGJlIHJld29yZGVkIGluIHRoZSBuZXh0IHJldmlzaW9uOiBkcm9wcGVk
IHRoZSBjaGFuZ2Vsb2ctc3R5bGUNCiJub3ciIHBocmFzaW5nLCBkcm9wcGVkIHRoZSBpbmFjY3Vy
YXRlICJ1bmNvbmRpdGlvbmFsbHkiLCBhbmQgYWRkZWQNCmJhY2sgIlNheSBZIGhlcmUgZm9yIEFT
VDI2MDAgYW5kIEFTVDI3MDAuIg0KDQo=
