Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798610271;
	b=zNKuRGDoqa8orRWMRChK1cePgtth7RX1xOkCFb66ycmFqMjpdX44bycjj3QyKLj6sTZd
	 9OHmOWmxEDcSvJ4QNNR/h58Y+ziFBh4ihsI/F4PsApmEqbzzkGkf2myx4Y4rjvOj5eS31
	 EplcwDL3V8BqXcAX1HpurHQ8f4d17IKlRFMx1Nikxua64qgVGyFjElw6pA0vx59Skrunl
	 V4dMsE714P7UU3yIm7XGWmjcDdV+AWQs7IOsW+GYTYfVtw0vq9oPJCkAAR/XDG4NJdMCq
	 nW8V5XZhP55w+h4i5lomMzm3GMDyBnL3RO6smX0SnzOckC6T0zJ1IWCcQzDR1fHD7jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610271;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	bh=aAh+ZJOuU/bk+qfoPhfVk3I88vhmSe7rUqRRy3QBvDI=;
	b=nXZbJTTF6BVHtkSoVWNxJhw9T6BBhXfuKg4pVW5XHxzxddaVZYcjL0BrBs5/4upc+QEO
	 r841j5x8kHss9AgEklsEEX3kr+s++/LPgZUoMTwKzJVeRN+xY7NgG9E6oiB1L+OsMBJYf
	 9GQu39lNTqcTa5GT+8mwlfH4Bbyqov+B+fIPi46ITCFXVcycAuFTyqzLTg2jFf8hxPXF4
	 1z21Yg+fCIjNMC4qeSS7CHRhQMjL9iNXGNUnWPq1paGQHq1fJA0oWc6qeYXYqdvZDPrU/
	 CQkZfd1+24TvfEr9V8TgQNi9SIpQDk2oZ/5vivToj5yf5FuMVK2gwddAYhf4Bilkftw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2134.outbound.protection.partner.outlook.cn [139.219.146.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE72B606A31F;
	Wed, 30 Dec 2026 05:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE72B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jdu9EW9wJonC0owILaW6yJsxDD/lOVjKI9nbFKI/eFqjpk4bq/yaUM33Q+BLFv70w0ykWWBNLaiyV0GiqPucgeAtF+BkYd6I6AWzAnITQUoU8ARDboZzLJiYqeOpKDADjV6VtUQziCjuRpyuznyBDnzVsEVyvkKzQ5NPsAmHdn0+S8/vvmR2hGLP3ciRQn29ROXZzAMoQaXg6xQHhNdr0d6+IACrZIMHU27GK7cqaz0LqQF9s5ukd4ZUKcdC+oHo8ue4qhp7nlbp5drwtgxjCEEbkPvfG03rcutWxRMKy7GYKa7owkhJ1AMC3rGymuQxUCc1l242/W+SYHkIdt5+8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aAh+ZJOuU/bk+qfoPhfVk3I88vhmSe7rUqRRy3QBvDI=;
 b=U3xedGbHcSoydvJsel1DBBN0c6rDWX641RvNpOcqMK8FoCyqwL1DOpIl1cL8kgmjyOL3zS8hQyFEA+6H5rRGndIFMMxJVOVWHq1jZnkI/5XoSSP/t1/hgpiyMiKhLJvTmXwgiMtAEOgmE1Ven9mmOJsh/9TL8g4tQ8eK50+tV1O4XYRkDyR7sl3ftW6xPJ64xhwxF0NcAnl2mvaALacTfGbcpPeCUfg5EDJwBg3PqY8THKJnbgcrS39n4WmWscUe+IFaMLqDrsK6u4H8dQzEZ6FBBtWxGtvV0AhbT8Xpgn9L7RVOTzjCQeBHsT2nL/dzepkf9GzJP/21ujtf5v4bWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0452.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 30 Dec
 2026 05:57:34 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0755.011; Wed, 30 Dec 2026 05:57:34 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: Drew Fustini <fustini@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, "linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>
Subject:
 =?gb2312?B?u9i4tDogW1BBVENIIHYzIDEvMl0gZHQtYmluZGluZ3M6IGVkYWM6IEFkZCBS?=
 =?gb2312?Q?ISC-V_RERI_error_bank?=
Thread-Topic: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Thread-Index: AQHdkg+AoKmF3bp8Rk2tZceqdpnOa7dvzb0AgAVTWPA=
Date: Wed, 30 Dec 2026 05:57:34 +0000
Message-ID:
 <BJSPR01MB0756DE4788F75997A768356E82202@BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
 <azAljBndl9mbvFTk@thelio>
In-Reply-To: <azAljBndl9mbvFTk@thelio>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0756:EE_|BJSPR01MB0452:EE_
x-ms-office365-filtering-correlation-id: f77de010-2a17-46cd-16d5-08df6639cc93
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|7416014|22082099003|38070700021|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 0osAA7aKtXDzVC5gKUnTOSgouYzPZxye/H7cO1KsrDv+GU+b4ugqc6XRYxEJ0hgWG6U/bs6joG/GoIlHza44DbvnEL9e8GQILYs4HiW+EJgS/4dQDQCQnlbTpL0EYVJUpPOI5sZ+iyMcqDBaXIzXWe7Nb4t82oCBDEMvXkwOhF6OOrDkzeybKZLdPFXAqQfFgHeKwSRSkZvFimSY6AzFM4ZnFwAnGLxcSvJNUe5h3Aw9RPxKWGtYIN8c6VOYqs3o3AvjG/F0u0KvABR8RQ+sZhjzGVhVXfED+EHIlD7vc6r8g39YsLjpgDZAmV5rI2OqeK+Qkver7hqtqpZZzUqEZa9ty62q4N6vx8h0aw3BVtyzMQ/kTEXuyEhr+6DBUYtPuOg6MvDpQg2rufh6wjKFUn+kyQzV63zBT3IKY04ZFb5gK9dCHmAVChBTiQ/sU3Jei3HPqrFS4cFYc88h6IiI5b7m9iqfAjAm5cu/CIK9Y+6lnHScRvhLK+NwWud/hQ9H/Zb5LA+sKrZVJch/FL2LFisnpX5etO37rK34dz/q7DI+4cTob1IhaEqYtACPCh+F
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?b1puRTVpbGhvUnBBVzR1SEZmZ1RDN2JzbFhzOHJsVy8yYVcydkFrbFltbWZ0?=
 =?gb2312?B?N2ZmSmhxOFYyV2ljZ2JwVkw5R2VYai9lcVh1MVppNGRZSGxVT2M3NytNdDNh?=
 =?gb2312?B?WUhIS2E5KzY1dHJyRVc5aDN5N0kyTnREOWU5VjcrNTJrVWZwMGU4bWliZzRM?=
 =?gb2312?B?QXpwMkJIYUNobnVzT2V0YnJVSy95YWtmdS9zeGtETHFOUnZ4bDloSEpCYTRK?=
 =?gb2312?B?WVZlUWFXWkhzd1cxSVRhWkl4L2o3NTEwM2hsVjBOQmlKSHdUclpaaFlPNUR0?=
 =?gb2312?B?bE02VlVDR2ZwQ0xCME4wUjY4UkVSaVkyYmFGYjVGUkZ2OTVCWnAzVXVMMWVD?=
 =?gb2312?B?YW9IWFQvWS9jQmswMmpidUxOZTNqRUw1NE54eGxvR1RKUzBwMStTL2d0Zk1a?=
 =?gb2312?B?OWRMWGFKVmduOFgrTXo3cWJSQ2JaR01UbUljeGZFWTJWOU1SeXNncHpQWWV2?=
 =?gb2312?B?VXRFS21BWW1TcFk2Y3k5eTRZRWhQdnA3cXppUk1RODUvd0FMRlI2UHQybysz?=
 =?gb2312?B?dnZGdEpVVzErOVlqRXRTbWJvaEt6L0w2MFRSdXBNTk9TMjN6UDVTajNyZEhh?=
 =?gb2312?B?Ykd5NHl6TEhudlVYRGtBZG1IZkFDUHd3Njk4bFpUeFd6cU9RM0ltWWg2UnNV?=
 =?gb2312?B?ZTFOUzJnRnQyb0NIOVFKUkRZZHZTU0hDbDdTY1hOc3cvak5DQWFNMGdlblRM?=
 =?gb2312?B?N24xSGVmY0RROExHSzFKNGo4YVZVQUxTUGtHY0trM3BGV0VaVHduN3hIOGgr?=
 =?gb2312?B?UzZPWVkxTmVucjhNNmdpRTJlYTc0dU1JL1hWdXM2YzdrenlDSjIrY0VEeFpU?=
 =?gb2312?B?TGV0cUxaS2ROSllVc1B1YWFmMFNuNlNON1VLbzdJYldJcFlFUkpscnI4Qnp2?=
 =?gb2312?B?dWJUYmRITlJaMlh2YkZSdlY1a3VqU3NxdDA3TkswMG5mZVdoZVdFN2ZQbjNV?=
 =?gb2312?B?bEFHV0NCVEZSejI0YjJFc2lwOEY4Smd2TmxrUzYybnA2UzJsUkR1cFNKYkNY?=
 =?gb2312?B?VDFuazh3emw2RTgvd0VSWEVXeEtwUXFSdlhXS2RpYW5qK2NOaVIxSGlyRmlL?=
 =?gb2312?B?T3o2Z0ZYbVZydWl2dUdLM3puTnU3Z3Y4aE92YWxMYmRYZW5rcXBEeENVaWZt?=
 =?gb2312?B?Wkp6cTAxbkcyNGN5eGFiYm1FOWlSd0F4Lzg5SzYyZ1BVcHZvZEdRaW8weDVz?=
 =?gb2312?B?NG14WEhyM0NPYmRGWnBLQWxFV1hpZFd4YVk3NDk1NmNwMVRLUVZ4QXFFRzlv?=
 =?gb2312?B?TG1naVp0cnBEUGFvdlRIdWJpVkZYdjViam9Kd2owUDRHQ2NSV3c5aVZIQUs1?=
 =?gb2312?B?UWxtQmVrWlQ0RFVXVzhIUWtKMlo1Z2QvME1mR054a3ZwVW1jY0NxY0JPZzZp?=
 =?gb2312?B?cDhYcXVEREVGZnhtdVFGRGNURlNoQWFpQXluKzBXZlIzMC9lSVcwalpzTk9F?=
 =?gb2312?B?UTBaL0dQU2xzeHBsUEx2aWpVeDNxa1FMUm95eG1Sd3VWQ2prM3dZeC9nbG5l?=
 =?gb2312?B?OGdSNmE3VzVQYVBMZDQyMnpqekpkTzVBRFUzNE5FeWNTOGZRWUN0dHk4Yk1B?=
 =?gb2312?B?bDhEQkFHaXliQlN2eGZkYllBVHNsQ3M4eEtYZGtlcTJXeFRaMEZhcG9DWWhO?=
 =?gb2312?B?SHF0ZHp5cHdzMkdheEl2cVZTd3c0aDQ5di9ZdEc4M2EwdjZpNUhqeXVwaGFv?=
 =?gb2312?B?b3I1TlptdUkyTC9nNE5sWHZHV2lVY1dRUmIvVzQzd1k1dm9wZ3lMQVBJbjNa?=
 =?gb2312?B?cVp3SU9yd0V2NTRVUlp6bEkrZzQva0hSNlhGWG1QWTRGekEwNU9KYnVGVWdG?=
 =?gb2312?B?R09UMG1tMys2bFY3U21HQW1oQm1oaU9IN0VjUDNxSFNtcC9FWnZWb1RGZDM5?=
 =?gb2312?B?L3Z1OFFWZVJEUU5FMzBrcEpGclJpT3BXTEQvdnhDRE5mUFpPbTRKbXBDcXdU?=
 =?gb2312?B?aUlpUG1rWVY5ZFBQTVpFaklMNmx5Y1hXNmVvYmZBbTRFQmFzL29tYnJJR3Q1?=
 =?gb2312?B?NHlmaXdPcUNwVFNtNmVDakhpUEl5dUVHd1NpT0Z2SER2akxNNUh5SUNkRFdu?=
 =?gb2312?B?VzNuZ0tGTlM5R0JOeHRPaTRIbC8vYkVtNGgwTkJXQUNPVEVUaDJHRHFKaEd2?=
 =?gb2312?B?YlFqVTI3M0IzYWRpdDBKR2h0NWJLaGhSNS9FVjNzOGxBUnB4MTZwN1hnN2Jt?=
 =?gb2312?B?ZWlxL2hOTC8reTZGdFE5YTB2UWt1QlFnYW5VYnFmU2tmaml4VlFNU25SZ05T?=
 =?gb2312?B?WVBpdkVPWms3S1ozUDFxU21xUWViWUNNeHJxNHVHbXZYblRSQzZubW1UL2dT?=
 =?gb2312?B?M1ZtYko2VjhJZXh5QnhPVUNaT0JjMlBMRThtaks3TmtTVVhPOVdIZlJkdHVp?=
 =?gb2312?Q?+TpWnAr3koPBk35c=3D?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: f77de010-2a17-46cd-16d5-08df6639cc93
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:57:34.0706
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ey9rwQj9pIoKY+1wqk+59xtScoZa7SavwzaPM7l0I2msq9qnybHjixKeuK73pPrh4/zzggAqhaegsputx/+jtD43EdUahyvgE2NM+c9LIJWAVLfQnqcP07WP3ZaP//kD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0452

DQoNCj4gLS0tLS3Tyrz+1K28/i0tLS0tDQo+ILeivP7IyzogRHJldyBGdXN0aW5pIDxmdXN0aW5p
QGtlcm5lbC5vcmc+DQo+ILeiy83KsbzkOiAyMDI2xOoxMtTCMjfI1SA0OjM4DQo+IMrVvP7Iyzog
TGlhbmZlbmcgT3V5YW5nIDxsaWFuZmVuZy5vdXlhbmdAc3RhcmZpdmV0ZWNoLmNvbT4NCj4gs63L
zTogUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47IEtyenlzenRvZiBLb3psb3dza2kNCj4g
PGtyemsrZHRAa2VybmVsLm9yZz47IENvbm9yIERvb2xleSA8Y29ub3IrZHRAa2VybmVsLm9yZz47
IEJvcmlzbGF2IFBldGtvdg0KPiA8YnBAYWxpZW44LmRlPjsgVG9ueSBMdWNrIDx0b255Lmx1Y2tA
aW50ZWwuY29tPjsgUGF1bCBXYWxtc2xleQ0KPiA8cGp3QGtlcm5lbC5vcmc+OyBQYWxtZXIgRGFi
YmVsdCA8cGFsbWVyQGRhYmJlbHQuY29tPjsgQWxiZXJ0IE91DQo+IDxhb3VAZWVjcy5iZXJrZWxl
eS5lZHU+OyBBbGV4YW5kcmUgR2hpdGkgPGFsZXhAZ2hpdGkuZnI+Ow0KPiBsaW51eC1lZGFjQHZn
ZXIua2VybmVsLm9yZzsgZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc7DQo+IGxpbnV4LWtlcm5l
bEB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcNCj4g1vfM
4jogUmU6IFtQQVRDSCB2MyAxLzJdIGR0LWJpbmRpbmdzOiBlZGFjOiBBZGQgUklTQy1WIFJFUkkg
ZXJyb3IgYmFuaw0KPiANCj4gT24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgMDg6MjU6MDZQTSArMDgw
MCwgbGlhbmZlbmcub3V5YW5nIHdyb3RlOg0KPiA+IEZyb206IExpYW5mZW5nIE91eWFuZyA8bGlh
bmZlbmcub3V5YW5nQHN0YXJmaXZldGVjaC5jb20+DQo+ID4NCj4gPiBBZGQgYSBiaW5kaW5nIGZv
ciB0aGUgZXJyb3IgYmFua3MgdGhhdCBpbXBsZW1lbnQgdGhlIFJJU0MtViBSQVMNCj4gPiBFcnJv
ci1yZWNvcmQgUmVnaXN0ZXIgSW50ZXJmYWNlIChSRVJJKS4gQW4gZXJyb3IgYmFuayBsb2dzIHRo
ZSBlcnJvcnMNCj4gPiBkZXRlY3RlZCBieSBhIGhhcmR3YXJlIGNvbXBvbmVudCBpbiBpdHMgZXJy
b3IgcmVjb3JkcywgYW5kIGNhbiBzaWduYWwNCj4gPiB0aGVtIHdpdGggYSBoaWdoLXByaW9yaXR5
IGFuZCBhIGxvdy1wcmlvcml0eSBSQVMgc2lnbmFsLiBFYWNoIGVycm9yDQo+ID4gc291cmNlIG9m
IHRoZSBjb21wb25lbnQgaXMgd2lyZWQgdG8gb25lIGVycm9yIHJlY29yZCBvZiB0aGUgYmFuay4N
Cj4gPg0KPiA+IFRoZSBSRVJJIHJlZ2lzdGVycyBkbyBub3QgdGVsbCB3aGljaCBlcnJvciBzb3Vy
Y2UgYSByZWNvcmQgYmVsb25ncyB0by4NCj4gPiBEZXNjcmliZSB0aGUgY29tcG9uZW50IHdpdGgg
dGhlIHN0YW5kYXJkICJsYWJlbCIgcHJvcGVydHkgYW5kIHRoZSBlcnJvcg0KPiA+IHNvdXJjZXMg
d2l0aCAicmlzY3YscmVjb3JkLW5hbWVzIiwgb25lIG5hbWUgcGVyIHJlY29yZCwgc28gdGhhdCBh
biBlcnJvcg0KPiA+IGNhbiBiZSBhdHRyaWJ1dGVkIHRvIHRoZSBoYXJkd2FyZSB0aGF0IHJlcG9y
dGVkIGl0Lg0KPiA+DQo+ID4gVGhlIGZpcnN0IHVzZXIgaXMgdGhlIFN0YXJGaXZlIEpIQjEwMCBT
b0MsIHdoaWNoIGNvbGxlY3RzIHRoZSBTUkFNIEVDQw0KPiA+IGFuZCBkYXRhcGF0aCBwYXJpdHkg
ZXJyb3JzIG9mIGl0cyBwYXJ0aXRpb25zIGluIFJFUkkgZXJyb3IgYmFua3MuIEl0cw0KPiA+IGVy
cm9yIGJhbmtzIGFyZSBjbG9ja2VkIGFuZCByZXNldCBieSB0aGUgUGVyaXBoZXJhbC0xIGNsb2Nr
IGFuZCByZXNldA0KPiA+IGdlbmVyYXRvci4gVGhleSBkbyBub3QgcmVjb3JkIGVycm9ycyB3aGls
ZSB0aGUgY2xvY2sgaXMgZ2F0ZWQgb3IgdGhlDQo+ID4gcmVzZXQgaXMgYXNzZXJ0ZWQsIGFuZCBh
c3NlcnRpbmcgdGhlIHJlc2V0IGNsZWFycyB0aGUgZXJyb3IgcmVjb3Jkcy4NCj4gPg0KPiA+IFJF
UkkgZG9lcyBub3Qgc3BlY2lmeSBob3cgdGhlIFJBUyBzaWduYWxzIGFyZSB3aXJlZCwgc28gb25s
eSByZXF1aXJlIHRoZQ0KPiA+IGludGVycnVwdHMgZm9yIHRoZSBKSEIxMDAsIHdoaWNoIHdpcmVz
IGJvdGggc2lnbmFscyBvZiBpdHMgZXJyb3IgYmFua3MNCj4gPiB0byBpbnRlcnJ1cHQgY29udHJv
bGxlcnMuDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBMaWFuZmVuZyBPdXlhbmcgPGxpYW5mZW5n
Lm91eWFuZ0BzdGFyZml2ZXRlY2guY29tPg0KPiA+IC0tLQ0KPiA+IENoYW5nZXMgaW4gdjM6DQo+
ID4gLSBPbmx5IHJlcXVpcmUgaW50ZXJydXB0cyBhbmQgaW50ZXJydXB0LW5hbWVzIGZvciB0aGUg
SkhCMTAwLCBSRVJJIGRvZXMNCj4gPiAgIG5vdCBzcGVjaWZ5IGhvdyB0aGUgUkFTIHNpZ25hbHMg
YXJlIHdpcmVkLCBhbmQgdXNlIGVkYWMgYXMgdGhlIG5vZGUNCj4gPiAgIG5hbWUgaW4gdGhlIGV4
YW1wbGUgKERyZXcpDQo+IA0KPiBUaGFua3MgZm9yIG1ha2luZyB0aGVzZSBjaGFuZ2VzLg0KPiAN
Cj4gWy4uXQ0KPiA+ICthbGxPZjoNCj4gPiArICAtIGlmOg0KPiA+ICsgICAgICBwcm9wZXJ0aWVz
Og0KPiA+ICsgICAgICAgIGNvbXBhdGlibGU6DQo+ID4gKyAgICAgICAgICBjb250YWluczoNCj4g
PiArICAgICAgICAgICAgY29uc3Q6IHN0YXJmaXZlLGpoYjEwMC1yZXJpDQo+ID4gKyAgICB0aGVu
Og0KPiA+ICsgICAgICByZXF1aXJlZDoNCj4gPiArICAgICAgICAtIGNsb2Nrcw0KPiA+ICsgICAg
ICAgIC0gcmVzZXRzDQo+ID4gKyAgICAgICAgLSBpbnRlcnJ1cHRzDQo+ID4gKyAgICAgICAgLSBp
bnRlcnJ1cHQtbmFtZXMNCj4gDQo+IHNhc2hpa28gcmVwb3J0ZWQgdGhhdCB0aGlzIHJlamVjdHMg
aW50ZXJydXB0cy1leHRlbmRlZCBidXQgdGhhdCBpcyBub3QgYQ0KPiBwcm9ibGVtLiBkdF9iaW5k
aW5nX2NoZWNrIHBhc3NlcyBmb3IgbWUgd2l0aCBkdHNjaGVtYSAyMDI2LjkuDQo+IA0KPiBSZXZp
ZXdlZC1ieTogRHJldyBGdXN0aW5pIDxmdXN0aW5pQGtlcm5lbC5vcmc+DQoNCg0KSGkgRHJldywN
Cg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3IGFuZCBmb3IgY2hlY2tpbmcgdGhlIGludGVycnVwdHMt
ZXh0ZW5kZWQgcmVwb3J0Lg0KDQpJIHdpbGwgYWRkIHlvdXIgUmV2aWV3ZWQtYnkgaW4gdjQuIFRo
ZSBiaW5kaW5nIHN0YXlzIHVuY2hhbmdlZCwgdjQgb25seQ0KZml4ZXMgaXNzdWVzIGluIHRoZSBk
cml2ZXIgcGF0Y2guDQoNClRoYW5rcywNCkxpYW5mZW5nDQoNCj4gDQo+IERyZXcNCg==
