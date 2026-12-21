Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831679;
	b=mQzQvFAvAHnhUXl2azZqupImddi9OGRBpq0cCbEFtRwiwtsywpqED7u3yD3oQGVXYBK3
	 XnsJ9pEz/fUk2tEiHwKN+bt0LSRAuIVGlBTdu6cIPQ8xqvyjMGI9+Kov0Sd0hZPoPgb/5
	 4EeMGI2UYryRnMAx+7ZB1oFMetm4kXAYW8ONUZriUiSGY+ABp3h2ijP4AO1NkbWjsGWUG
	 oCAa4qq61z7ooYoOEF7cT4WgGaCMeTMZtjeJn9gKB1Vsg5ycNJj2Kk6jsfVz4j14/no37
	 vCOtT1w+khKKewPc5Kk2CfL1GqSgM/khhSfFHo4+LKAzJ6ZBaoPTRzNdS6jxg0h5tyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831679;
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
	bh=sOZypopeODlZ2KGyHrbWmfGuoLxHZheod7Rwfh3h2Bg=;
	b=snu97qUupffnWr9b1mq/SjckYhKmREOEpjI0DzymyJQ6cNN7hKx9AxMIleblK0u/VObT
	 UZtz7ZW9GELONNSaNbhs+VkWXzwY5fZS2Fb4/qhenu9lO57fKMFKhkENGvoBFWcF5dtdQ
	 lqtCtccIjaWna7jgVeAQ61g4lqJn1n88YAaTttBZU+EW6Y+for5X+b4KBsK0WZ36kLmqN
	 78CnZPwLRF7vtXJALIzJNVRCJ9Q3qiqSNyeFOz4yXG3h6AZ1sZdm9aoiry9H+8VT5tUlT
	 bvRPmmKwvkAyWp0AO+ilEg9Id7zIxkLtg+BeBP3XIBmY4pC2HKu/aNQ88WiUNpy/smg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=jyLH4rWS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.82
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023082.outbound.protection.outlook.com [40.107.44.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CF5606A31A;
	Mon, 21 Dec 2026 05:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=jyLH4rWS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oT/CQMOhAGdvVX4MdaexpD8goOfW1cOS4OPztjgm/hL9axAeq3agI4ESpHuU1eUBx4EWSnkYWJU1Z7zsvoUDOOBdwibiYzJgTA000aqbAyPfFFrizvQryr+KCBS+uCGybC6Y8tyOUyYFlQMRgcCWs404Q1W2SowYdRwNSqz0yUitGIGgkmNsgN/IbwruKs5nF/Xi/QymeFL9lnfC+LJtWwKdJ1JbOC758YTZ9FJAOgQ3skSiRFdfLnVvfbRdO7Y8WjuiwAZdkpXS4fqbjpCvU48p3922x7yA0RLIKDLCpMj7cJsufqF1D3VYFC03FThCqwcTw4YRTh1mKrB4EjsMmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sOZypopeODlZ2KGyHrbWmfGuoLxHZheod7Rwfh3h2Bg=;
 b=PVQdjRmtQr6kY5MwY+kPrf66rBIQ3ghnTPAFr/pHnVlnw9ookHci3veXi54I8BMTsWRN0SbpryOcLK7DJIKpASvQrHFIwizpB6H2A0GBgwu7ZgOWH6ZN8cNpJSzlgTNPRJSAYaoZ5XxD+oKeUPlNAxnfEI/lX9mW3AEwx6PUvd5nBUgt3HcHdkwABhG8+fA7/3DFw6W3DJxNZhvqeaPpLQLi1FITkKbt7JtnrLOZLV+Tz1piy4cheFs+DGnpwJ0SGtFf3r1OI5ktW7B4r+7zjNzGQw/BF6qPvPK1+HkIYqytNxJl4xRM5t2LL4kzplLOxb/5+O2iu7gKPza63NEqWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sOZypopeODlZ2KGyHrbWmfGuoLxHZheod7Rwfh3h2Bg=;
 b=jyLH4rWSFIlTJVkFRNUiJ3RvNtswOSGmLkJwX09JtL/gX7+UHOmu9yEzHmpMwkwbNPoLBGRa899SwkbVUL0Fd1RBmn7V4ZmNGeFzPtnrmzrm13j7Dq+ey/sZwQF8coEFG4zMYp+Z5AuAXYjHxAXy8NWDDfnSwQkWqlNOsiWudo/bLAXup3YbbhK8PlRH209ZeETaTppQWGy+AoFLKWjxLVP0qC6e5d7Z91PTtQsHLhzlLh+9vQAkPC/pobOtxAFb4tnpCGLA1x92tiznL0mpSDzNub2ap3kRCy51F+jZlX3hXvuLnBDhfUMmchX6fdPo5UGzDs/BhA7BPXws9jjm8Q==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by PUZPR06MB5933.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 05:41:15 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 05:41:15 +0000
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
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDIvN10gZHQtYmlu?=
 =?utf-8?Q?dings:_net:_ftgmac100:_Add_AST2700_compatible?=
Thread-Topic: [PATCH RESEND net-next v7 2/7] dt-bindings: net: ftgmac100: Add
 AST2700 compatible
Thread-Index: AQHdhreI06zH2/jGk0u9ihUBp3NrvLdY1wqAgA419pA=
Date: Mon, 21 Dec 2026 05:41:14 +0000
Message-ID:
 <SEYPR06MB5134A3380578320536A8F1EF9D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
 <179705013918.3148.3048959113520201609@kernel.org>
In-Reply-To: <179705013918.3148.3048959113520201609@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|PUZPR06MB5933:EE_
x-ms-publictraffictype: Email
client-request-id: 80ec572c-b6d5-471b-b60d-a07a73303734
request-id: 48b865f6-3133-4218-0185-08df5f250746
x-ms-office365-filtering-correlation-id: 48b865f6-3133-4218-0185-08df5f250746
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|5023799004|3023799007|18002099003|22082099003|261022105027099003|261028144727099003|261022113327099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 WFdWC+Wc3V1p7f81WhHMAuj3TkTefivzzQAmWKGP5EIpiLv8DspkVd+jF5ye7W1xfVq/K/wd8qNbHwylOUyby7wr+b1CXEipMRAR6teU4YqZMHFFtd2Gh9keZqdXxuuhCLdJ76F9uNrxpfZZqabruHghbjT4ZJBSyKSYm9+B3XqV4gvDo+Y47aWxKrkwY/H5El9+eXdgmRZsQC+TlzpqkZH3OhBuQiWuXSP2igNaMU4mXoRADaQg8EKP9EdbHXXI3cZ64SOgepYzmXJZOcsQiRuSoAACM1q3hhtrL8haeC+PQS0am2KkcwH330sNubZh4OPr9jTRYcn6xmPM/bBhWAg0rlzYEvhZCSQtQ3ZfobJF4No8r6g/eB01/kzmc1JeMk6nCzuFhuvYjexkh8iu3/BUolGeNjIq3qDFu6RpLvjybDyX+50Fdo7KeUHGe1WrkYw9kVs59Zpn0kDrsZwDOY06NoTJ6zzkzyv9UK8lwiCrQcpB0Mmudb8kANe1dEO2x77oM3OGtrQ0JfXwtJgCYRVPVWgcKfRpMw4w8gr8GBdVSt+SQn+xyQFy+xbnI4SFcBFbba7Y8WE4v8EFNw4/B4MQ6M8NXk/vQ51CH9d+1UBA/nAb88/m8IwR/COtJRNGtk0ZzPkDo4nqNZgWgN7y667PVxHT0jaSE8hF+Pcn15U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(5023799004)(3023799007)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261022113327099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RmNIZkNHaEhzWWZvMHQxUkJ1Z3A5d2J1N1I0UUNrejBaL3hXS210N3ZoYUZ4?=
 =?utf-8?B?U2s4a1VUSzBHLzZxeHgzQTY0cEF0aEpRRjU4WVpyaWx3bld3bytRQ1Q0UGUv?=
 =?utf-8?B?RExuRGhIbm9RSW1RQWgyMWc4YjdrdGlsbnIydjQ0TFpXY1NZeUExQU02aWtF?=
 =?utf-8?B?YVVuMVNxNklEa0ZicEh2aGFyRHg4bE9OUmlGc3BNSDMySHBxcEh0dm1nZnp0?=
 =?utf-8?B?Zm1majZsYXNVWGwwanI0d0dhYjhBeGlhMm1tNkdNQVUzbHYzZnVWbkhyU0Zm?=
 =?utf-8?B?SEFiZituK0lFNlJCQUI1Mk1pVFl6em1LWGNBanMxcTZ6VHhSdzJuMDFPbnRx?=
 =?utf-8?B?OUpwYis1QzhuYm9FL043VVBPQW9XeGJYRDZHaCtoeHBaOHJKeTVEV3lXb3o5?=
 =?utf-8?B?bW9rV1hNamUvdUpIUnhCZTRWVlhQRlplZzcraHlQaVVEYUVxa01KRzdjT0ZB?=
 =?utf-8?B?Z1N5eDZ4RjBoK0piRjBTZTVENG0vMXJ5T3J6V3B0NWMxQjhBc3hNUlNMOGpG?=
 =?utf-8?B?RGFaYnlpY3BobjVxei9EYWdISHVSc2ZUTkZnY1E1TGN6eG9rb0xZb3ZRNXND?=
 =?utf-8?B?a0x6Sk5rZ2psbzhJRXU3VTFGTUdPTjY1QUFVTTVaTm4rMW1SUXEwYTlnUUdJ?=
 =?utf-8?B?UEVSN1BlbmdDc3hzZW9pMzFVdGh1Q2lESUJDWDhpMC9qUFhqaEdGL0xkT1Vz?=
 =?utf-8?B?bFphbFBFZXlBY2NaWjNWNGh6OG9uZE10NXdKbnZIQnh6YklrYnFHcmV2NXJT?=
 =?utf-8?B?dFg2VlNkMkZXY1FqdWlhQmRVbTQxSlk2T0h0YTF2ME15UUF3V0ZFbEhNc092?=
 =?utf-8?B?UGRYN1pxK1dHekZwRkVHRVd5aWlURy84K2xBRlF5QnB6TjR4SGxjR3J1RVVm?=
 =?utf-8?B?eUliNFYrdkRZbGs0V2pvTWpWWEpNb0NMMk1mSFdacnFBaFl6ZHdzTUppUkJ6?=
 =?utf-8?B?S3J3MGZHN3VTTFA3a1EwMXl5bGZWS0k3YUcrU2NTdWJHY21YbHVEcUkrb29M?=
 =?utf-8?B?MlNlaTMzc1Q4cjBGUjJvcDJiRU1qaTNIYTlqdjdES0ZHMlZiM3Q0TzJLaFVG?=
 =?utf-8?B?ZVVqWVVqOUplZ3l2VnVkUC9NMEdNdDZ2dEZxQmZIWmJrVWplckpvVnJQSnJt?=
 =?utf-8?B?UnNpQmJ0Vy9ra3NlNjJRK2xUQzIvSnNKMDQ4Y2lMN3ZNUU5kSUhBckJBcW04?=
 =?utf-8?B?akRQRmVBK0cvdTh6SVpwSlFWaWdGRG1IOGRkVy9TdXh6UEtZWm1zbWxnL2V3?=
 =?utf-8?B?VjRSMUFvaFJxb1BoRTZ0dmxwUncvK2xqUUZHRjlYNUZwZTBvWjQwUXNGZ0JJ?=
 =?utf-8?B?QlB5cGxXYk42aXg4dGpkNmhyUlBPWklWejM1blZDdWFNN3UvSk9zaENtQmxH?=
 =?utf-8?B?eEVReXVDS1NYVE50ajVSdlhhMkhRM3F0WXJrcmJyem1TYVlLSjB0KzFIa0Uy?=
 =?utf-8?B?ampqWmtKWDh5bGlrcnVzUFppVHp1NTRwVUdxSE9LOHZxdDcxUkQwNzA2UHZG?=
 =?utf-8?B?a0k5dWxkd1dBc05VVUIxSmN0SUFoT0pLTS9kMnBRZElkaVc3RTZOMFdOSXR4?=
 =?utf-8?B?Y25lT1VTdlQ4alh1YlZQK2JKbkdVdEsxL3RjNjRpNXh2WEVSeGxzSmJpTWM5?=
 =?utf-8?B?c1FUQ2dQYWZJMDh1WjhNOEdlSkJBT0tzOGFZSlBGMnRpOWRLa3lxbVN1ZlpJ?=
 =?utf-8?B?NlErMW1VYmpON3ZETDRtWThXSkVPdWQrTGhVN2IrWmJxc3J1YXFEK3FJdDJF?=
 =?utf-8?B?ZzQwWkk4Y0xYMnB1bithRUNpNjJFcDhIbTM2RzZ4cmRWU1NuMThpUTN1blQw?=
 =?utf-8?B?ckc2T1FMVlF3UjIycnUzZEorQnp3RW1INml0ZFhZa3FySHVkR2xNMjdGem1B?=
 =?utf-8?B?azBYS2t0WVgrVkRMU3JaVnREaGtXZXVROVRmdUJ0b29rWnphdURvRmlDQ2s5?=
 =?utf-8?B?Wm5SdFRtNklVK2dkZUUwUmVOSTNnU1dqQzZUdFdvWStia3RSRTFtOHNUM1lV?=
 =?utf-8?B?VkN4WGwwaHZxQUhjSUl4WEZYekM2azRFYmxYT1BLcjR4TUpuUjdtekVqelZJ?=
 =?utf-8?B?NjVhNmswL2hvUmZkWFN3aWhJK092L2NBU0lTRGlXam1DK0F5cFhpa2F0aXRC?=
 =?utf-8?B?V09DWDh2Vy8rZG01TVRmR1FUcTVIT0tUS3FublozUXJ5TUN0dXYwdHAvV001?=
 =?utf-8?B?MloydU5ibjdUMEhuSncvai9scVVSODZoOU90Ym9DbWl2NUpYaEYxeXVmSWQ1?=
 =?utf-8?B?bVg1SWZOcTNxdUdzdGs4TG43Y29ZTytqYlgzYWlSY1I1OGpuVXlYcVpYUVNt?=
 =?utf-8?B?anVHK0l5V1V5WnlFaTJJSThkemZBQnlPbTMvaXlLS3llOXZjR3cvdz09?=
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
	AJHc9d28pWTvGqauti/q8TDsE3D29I2/zHGDS8/mFIYvIeNP6vXdvXdfPmghhAF9gW5l0EZd4uieSnZiwEbLv/5wYscf1ciaiLe3/XT+A88tGllIQJDliZ4zMecuwcFwrlwwWnrTZtomwwVjJ9PbXTuylIwQKjTE0J3x7HnjAHEbebGbuWt2bxEo/XHhsMlkJUkslBeeXoZvtcjHnNV7n5mDRpUisf3ueY0Uy4iHRjeaKnu0tDT5OrV94aXRKH+ixLe4Zi+102GO34G8JGC3Jpj7ztyaADIcd3PdQURjdlcNh5h8iJBe4RXfPbkYDCjGXAq8goTymiUJZXBX8l9a9Q==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48b865f6-3133-4218-0185-08df5f250746
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 05:41:14.9959
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LIBbTmMYfuHUlm7yaVp2rAL2sr7Ul3Uv7qfBWutoZz5dULgCr+Gt0jAy2tbEM1OQmMQYCwZ5NjtEVLrpDsLiY8IJYHUw55U0ex4kq9PdkYM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR06MB5933

PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gRG9lcyB0aGlzIGZsYXQgZW51bSBzdGlsbCBhY2NlcHQg
dGhlIGV4aXN0aW5nIGluLXRyZWUgQXNwZWVkIE1BQyBub2Rlcz8NCj4gDQo+IGR0LXNjaGVtYSB0
cmVhdHMgYSBiYXJlIGVudW0gdW5kZXIgY29tcGF0aWJsZSBhcyBhIHNpbmdsZS1pdGVtIGFycmF5
LCBzbyBpdA0KPiBhbGxvd3Mgb25seSBvbmUgc3RyaW5nLiBFdmVyeSBpbi10cmVlIEFzcGVlZCBN
QUMgbm9kZSB1c2VzIHRoZSB0d28tc3RyaW5nDQo+IGZhbGxiYWNrIGZvcm06DQo+IA0KPiBhcmNo
L2FybS9ib290L2R0cy9hc3BlZWQvYXNwZWVkLWc2LmR0c2k6DQo+IAljb21wYXRpYmxlID0gImFz
cGVlZCxhc3QyNjAwLW1hYyIsICJmYXJhZGF5LGZ0Z21hYzEwMCI7DQo+IA0KPiBhc3BlZWQtZzQu
ZHRzaSAobWFjMC9tYWMxKSwgYXNwZWVkLWc1LmR0c2kgKG1hYzAvbWFjMSkgYW5kIGFzcGVlZC1n
Ni5kdHNpDQo+IChtYWMwLW1hYzMpIGFsbCB1c2UgdGhpcyBmb3JtLiBFdmVyeSBBU1QyNDAwLzI1
MDAvMjYwMCBib2FyZCBpbmNsdWRlcyBvbmUNCj4gb2YgdGhlc2UgZmlsZXMuDQo+IA0KPiBXb24n
dCBkdGJzX2NoZWNrIG5vdyByZXBvcnQgYWxsIG9mIHRoZXNlIG5vZGVzIGFzIHRvbyBsb25nPw0K
PiANCj4gVGhlIGZsYXQgZW51bSBjYW1lIGZyb20gdGhlIHByZWNlZGluZyBwYXRjaCwgImR0LWJp
bmRpbmdzOiBuZXQ6DQo+IGZ0Z21hYzEwMDogTWFrZSBBc3BlZWQgY29tcGF0aWJsZXMgc3RhbmRh
bG9uZSIuIFRoaXMgcGF0Y2ggZXh0ZW5kcyBpdCBhbmQNCj4gZGVzY3JpYmVzIHRoZSByZXN1bHQg
YXMgImNvbnNpc3RlbnQgd2l0aCB0aGUgb3RoZXIgQXNwZWVkIGNvbXBhdGlibGVzIi4NCj4gVGhl
IHNlcmllcyBkb2Vzbid0IHRvdWNoIGFyY2gvLCBzbyBub3RoaW5nIHVwZGF0ZXMgdGhlc2Ugbm9k
ZXMuDQo+IA0KPiBDb3VsZCB0aGUgZHRzaSBmaWxlcyBiZSB1cGRhdGVkPyBBbm90aGVyIG9wdGlv
biBpcyB0byBrZWVwIHRoZSB0d28tc3RyaW5nIGZvcm0NCj4gKHRoZSBTb0Mtc3BlY2lmaWMgc3Ry
aW5nIGZvbGxvd2VkIGJ5IGZhcmFkYXksZnRnbWFjMTAwKSB2YWxpZCBuZXh0IHRvIHRoZQ0KPiBz
dGFuZGFsb25lIGZvcm0uDQo+IA0KDQpTYW1lIEFCSS1icmVhayBjb25jZXJuIHJhaXNlZCBvbiBw
YXRjaCAxLzcuIFRoaXMgaXNuJ3QgYWRkcmVzc2VkIGJ5IGENCmNvZGUgY2hhbmdlIGluIHRoaXMg
YmluZGluZzogdGhlIGZsYXQgZW51bSBzdGF5cyBhcy1pcyBoZXJlLCBwZXIgdGhlDQplYXJsaWVy
IGRpc2N1c3Npb24gd2l0aCBSb2IgSGVycmluZyBpbiB0aGF0IHRocmVhZC4gSW5zdGVhZCwgYQ0K
Y29tcGFuaW9uIHNlcmllcyBkcm9wcGluZyB0aGUgcmVkdW5kYW50IGZhcmFkYXksZnRnbWFjMTAw
IGZhbGxiYWNrDQpmcm9tIGFzcGVlZC1nNC9nNS9nNi5kdHNpIGhhcyBub3cgYmVlbiBzZW50IHRo
cm91Z2ggdGhlIEFzcGVlZC9hcm0tc29jDQp0cmVlIFsxXSwgdmVyaWZpZWQgd2l0aCBkdC12YWxp
ZGF0ZSBhZ2FpbnN0IHRoaXMgdXBkYXRlZCBiaW5kaW5nIHRoYXQNCmFsbCA4IGFmZmVjdGVkIE1B
QyBub2RlcyBwYXNzIG9uY2UgdGhhdCBzZXJpZXMgYXBwbGllcy4NCg0KWzFdIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL3IvMjAyNjEyMjEtYjQtZml4LWZ0Z21hYzEwMC1jb21wYXQtdjEtMC1hMjky
ODdmOWY3NjRAYXNwZWVkdGVjaC5jb20vDQoNCj4gDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0N
Cj4gQ2FuIGEgcGxhaW4gZmFyYWRheSxmdGdtYWMxMDAgbm9kZSBzdGlsbCBwYXNzIHZhbGlkYXRp
b24gd2l0aCB0aGUgY2xvY2sgcnVsZXMgYXMNCj4gdGhleSBzdGFuZCBhZnRlciB0aGlzIHNlcmll
cz8NCj4gDQo+IFRoaXMgYmxvY2sgc2V0cyBjbG9ja3M6IGZhbHNlIGFuZCBjbG9jay1uYW1lczog
ZmFsc2UgZm9yIGFueSBjb21wYXRpYmxlIHRoYXQNCj4gaXNuJ3Qgb25lIG9mIHRoZSBBc3BlZWQg
c3RyaW5ncywgc28gYSBmYXJhZGF5LGZ0Z21hYzEwMCBub2RlIGhhcyB0byBvbWl0IGJvdGgNCj4g
cHJvcGVydGllcy4gVGhlIGFsbE9mIGVudHJ5IHJpZ2h0IGFmdGVyIGl0LCBhZGRlZCBpbg0KPiAi
ZHQtYmluZGluZ3M6IG5ldDogZnRnbWFjMTAwOiBNYWtlIEFzcGVlZCBjb21wYXRpYmxlcyBzdGFu
ZGFsb25lIiwgbG9va3MgbGlrZQ0KPiB0aGlzOg0KPiANCj4gCS0gaWY6DQo+IAkgICAgcHJvcGVy
dGllczoNCj4gCSAgICAgIGNsb2NrczoNCj4gCSAgICAgICAgbWluSXRlbXM6IDINCj4gCSAgdGhl
bjoNCj4gCSAgICByZXF1aXJlZDoNCj4gCSAgICAgIC0gY2xvY2stbmFtZXMNCj4gDQo+IFRoZSBp
ZiBjbGF1c2UgaGFzIG5vIHJlcXVpcmVkOiBbY2xvY2tzXS4gSW4gSlNPTiBTY2hlbWEsIHByb3Bl
cnRpZXMgb25seSBjaGVja3MNCj4ga2V5cyB0aGF0IGFyZSBwcmVzZW50LiBXaGVuIGNsb2NrcyBp
cyBhYnNlbnQsIHRoZSBpZiB0aGVyZWZvcmUgbWF0Y2hlcw0KPiB2YWN1b3VzbHkgYW5kIHRoZSB0
aGVuIGJyYW5jaCByZXF1aXJlcyBjbG9jay1uYW1lcy4NCj4gVGhhdCBjb250cmFkaWN0cyBjbG9j
ay1uYW1lczogZmFsc2UgYWJvdmUuIEFzIGEgcmVzdWx0IGV2ZXJ5DQo+IGZhcmFkYXksZnRnbWFj
MTAwIG5vZGUgZmFpbHMgZHRic19jaGVjaywgd2hhdGV2ZXIgaXQgY29udGFpbnMuDQo+IA0KPiBU
aGVyZSdzIGEgc2Vjb25kIGdhcCBpbiB0aGUgc2FtZSBydWxlLiBXaGVuIGNsb2NrcyBkb2VzIGhh
dmUgdHdvIGVudHJpZXMgb24NCj4gQVNUMjUwMC8yNjAwLzI3MDAsIHRoZSB0aGVuIGJyYW5jaCBv
bmx5IHJlcXVpcmVzIGNsb2NrLW5hbWVzIHRvIGV4aXN0LiBCb3RoDQo+IHRoZSB0b3AtbGV2ZWwg
Y2xvY2stbmFtZXMgYW5kIHRoZSBBU1QyNTAwLzI2MDAvMjcwMCBicmFuY2ggYWxsb3cgbWluSXRl
bXM6DQo+IDEsIHNvIGEgbm9kZSB3aXRoIHR3byBjbG9ja3MgYW5kIG9ubHkgb25lIGNsb2NrLW5h
bWVzIGVudHJ5IHBhc3Nlcy4NCj4gZnRnbWFjMTAwX3NldHVwX2NsaygpIGxvb2tzIHVwIHRoZSBS
TUlJIGdhdGUgYnkgdGhlIG5hbWUgIlJDTEsiLiBPbiBzdWNoIGENCj4gbm9kZSB0aGUgc2Vjb25k
IGNsb2NrIHdvdWxkIHNpbGVudGx5IG5ldmVyIGJlIGZvdW5kIGFuZCBlbmFibGVkLg0KPiANCj4g
VGhpcyBwYXRjaCBleHRlbmRzIHRoZSBleGNsdXNpb24gbGlzdCByaWdodCBhYm92ZSB0aGF0IHJ1
bGUsIHNvDQo+IEFTVDI3MDAgbm9kZXMgYXJlIGFmZmVjdGVkIGJ5IGl0IHRvby4NCj4gDQo+IENv
dWxkIHRoZSBpZiBjbGF1c2UgZ2FpbiByZXF1aXJlZDogW2Nsb2Nrc10sIGFuZCBjb3VsZCB0aGUg
dGhlbiBicmFuY2ggcmVxdWlyZQ0KPiB0d28gY2xvY2stbmFtZXMgZW50cmllcz8gQWx0ZXJuYXRp
dmVseSwgc2hvdWxkIHRoZSBjaGVjayBtb3ZlIGluc2lkZSB0aGUNCj4gQVNUMjUwMC8yNjAwLzI3
MDAgdGhlbiBicmFuY2g/DQo+IA0KDQpTYW1lIGJ1ZyBhcyBmbGFnZ2VkIG9uIHBhdGNoIDEvNy4g
V2lsbCBiZSBmaXhlZCB0aGVyZSBpbiB0aGUgbmV4dA0KcmV2aXNpb24gKGFkZGluZyByZXF1aXJl
ZDogW2Nsb2Nrc10gdG8gdGhhdCBpZiBibG9jayksIHdoaWNoIHRoaXMNCnBhdGNoIGluaGVyaXRz
Lg0K
