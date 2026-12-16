Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435148;
	b=DK8KHeghHSgRi3iE43jQ2trJ8J69ceIR77sqyOJ5dp/lxJq20ll+PDL+SRz6Pmda7p26
	 h4/0hq3jrtdGzy4vLbLBX8JRoHn20CK/9vN78ZVHx4Lw4Vm9H02+doGaZZh+J4bqCI8hA
	 QQotRHPit4KNCkC+a/4KXkpIchAwq3zoOyDm/I7SCRaMpPZ91s8u24n1kc/jpFODIAaqr
	 ztAXfkK8nZ2zrmC9GrJ1a4dgFQ8GXAx0hLUoJDTNT7tPVwYu+PvM6MW0V+Dkyk9tJ4GQ1
	 4UYBgZrgW1OHxe4zK4Y38O/9VVuO8kx6oJP671yjJbuRYqbyMYMlGNS9TrJEH2XXVRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435148;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HhiT8EUC/cw8bqCJckc5laTcDzP3Fo5x/EJrquhkcpY=;
	b=ZBN2iQEU59WfMfgnBqeYtL5HfqI8eDvn6uJAYPhnAO77iLS6EeHEYUA03/Xy9nSGaxpU
	 6rxrrmq4TvLgnaMBxJhKp5KQYre+Q1RpPDgmago2CISFHrMHFN6tPmK1AlCxNscB8SmpQ
	 jJu4WjIs7G1IOYlNxGZaubVKK4CIBQ+UDd1HHoOyi0t/Y4Opn2c5zmL5b/avHx1B0URfq
	 ++x3kbih4oTlweO6QJfQkhXKGg2QwvpMnLv/DMEaESbbjb4k0OsJKKSjboNjQGv3RYOmK
	 L1Ht7obvcaR4VBfNN0T2wH7QEzAs8NJNZUuCxBMmRB8PlSRBVmNCZNoCmJkf6StTvmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=haeimalan.com;
	spf=pass smtp.mailfrom=haeimalan.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.73
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022073.outbound.protection.outlook.com [40.107.75.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC34606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC34606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=haeimalan.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=haeimalan.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MivtvgkV69CzBo+1CC3E6T1laQ3dC8GPd+Qcd1owJCRGYeUhFBQ90JCYTIBe7aMIoxornm04iexUXUxMLOkDpSDNgbt1AE7XyAg2EKLPWIOyfHuhklpiiS4iBbJ06XoxtIgLHchfMLrB/l9BpTueAx3PQTrhRMTJ0LvemJFvVSkMl9AeCqehjbeLijVl4V1BseD45IRVb9zeWcPh6k/W0ntHpxF3QOOxUXX7vzycaRb0U82h977dIBKGY2y88WMgwwfTBPEdKIJoZZ5JkTJqhOPyZhTk3QE/foGHyOWTSqGL9c4bB+iolnDawv/q1y0+1gJAwChFru1ODek2L+kz1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HhiT8EUC/cw8bqCJckc5laTcDzP3Fo5x/EJrquhkcpY=;
 b=JWdUPrpcV9TWcGfVAwQg1PI2z9GO0SUAzduVO5Eb528PIsIRw0lQF63bo+txACwC3uX7AgEJEyyNf9wz8dBY/MjypRCMSE0ANHefKfwDfkoU404ZTFrKoJ2rqar2ApE2NnV8N3gHPXNytY/2OrHHLxGoSE4zNfN84SjfNzSRNEZw0t3y6yjuCTdwaojLMvhWOepkqRVMoAY/oZBIdtvvpVgdCDHfMmMA0xsSzLuMqCahWWu1DtVIRGfTV0y5NleFyDNtziuUGA/70lDL393WZPnIZb3FHbHXf10CcKpCAbJrB0SuNpB5EqYVF9fvdDTCJn9QlOWiiY5dAGNOCL9O4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=haeimalan.com; dmarc=pass action=none
 header.from=haeimalan.com; dkim=pass header.d=haeimalan.com; arc=none
Received: from TY0PR03MB6426.apcprd03.prod.outlook.com (2603:1096:400:1ae::13)
 by SI6PR03MB8595.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 15:32:24 +0000
Received: from TY0PR03MB6426.apcprd03.prod.outlook.com
 ([fe80::d6d5:fc23:4fcc:78c8]) by TY0PR03MB6426.apcprd03.prod.outlook.com
 ([fe80::d6d5:fc23:4fcc:78c8%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 15:32:23 +0000
From: HaeImAlan <me@haeimalan.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
CC: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra
	<vigneshr@ti.com>, "linux-mtd@lists.infradead.org"
	<linux-mtd@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mtd: spinand: foresee: add support for F35UQA512M
Thread-Topic: [PATCH] mtd: spinand: foresee: add support for F35UQA512M
Thread-Index: AQHdjGrhAbEJDuV2X0m950DpskOfnLdfwrRdgAAJvwA=
Date: Wed, 16 Dec 2026 15:32:23 +0000
Message-ID: <849460d8-1ace-4753-80e9-010d00bd8b67@haeimalan.com>
References: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com>
 <875wwt9stx.fsf@bootlin.com>
In-Reply-To: <875wwt9stx.fsf@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TY0PR03MB6426:EE_|SI6PR03MB8595:EE_
x-ms-publictraffictype: Email
client-request-id: 35e1b12f-a331-4b4d-ace3-6a6dfb5a8051
request-id: e9e7bd24-3813-4a6a-405b-08df5b89c834
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|42112799006|41320700013|366016|1800799024|376014|10070799003|4143699003|18002099003|22082099003|56012099006|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 n9kX5ugLQ07P2HqGBLZ0X6IgQVecDz7AGsnrjaXlrzM6nFo9u+DNKXP4dN+6c1cLtvqvr2xtRiuvKktbFnaKjn+moZZSKygReknqbcN5mKaYx/DvZXbYPuuhxjF0EIA+r8bR7FC8jl3vxNwAVbGlYJKNHEsmUc/SCQcgh3vKdzprOWOJt429+1xME0vYmccMEOn+FtSePXCf5INAazyJllzmk1H3ct2apzSGHg+dsP4ExA6rFqFt2nJO4weH8DnvKGeL2i1VRDPpTz6Q5gHwUzKQjpgYauWgHjF/klU+i5755LSMeFk/m+hLcN4ludXl1txm47HA6GtOAZPH8EkWniC1AcMcAza4RZ+jC7nOrZnUVL+INKvKheNyEqnaAjv6+CV0HzkUVJ+NnRyJEg8aPR3xamNS663cqnwoxgvtnOO3q/f4Bt8GY4rNL8dNAeyAJZ+4APHJoa6zgYy77atF4WxDvwpm2yUpGb632ijX8vVa1+cRQ/BKehoNYO0mIliPG75aWpYAQX1N0PIqc0pTXVgHYpuCPELN6xBA8MY8RTjEzxUmRs8UlK/72tgHdsiO+JFw+OUymjIo3yJ24QKGSGa1TD6qQG1GAK4mJo3AdqA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(786006)(42112799006)(41320700013)(366016)(1800799024)(376014)(10070799003)(4143699003)(18002099003)(22082099003)(56012099006)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NHhlYlBuY0k0aWROdzVuWUZJdEY5V2hPbm16eGo0WnVkVFhSMWt1QjZncW1y?=
 =?utf-8?B?S0w2MGM0RkJGN01yZlZQS2dkWm1mbWdnNjJtdHhjUGxVUTZEWUNEY2VoUGNv?=
 =?utf-8?B?UEszbWJkbjhYTVJzcEN6M0xKM2dTdjVodldKZHNvTEVXWWZBZ2ZaR0NDcWFB?=
 =?utf-8?B?YnIxRmRtT0oyTzFDNWg1aXRKT3JPaERhNm1RdTFKT3grclNyY0orWVBTMEJJ?=
 =?utf-8?B?bHZSTjhvcWFiODU4N0h4NVMyc2Y3WXV5VzZFandWOFNaQVM1WW5Uam5PSUFI?=
 =?utf-8?B?VVp2NmNJTFM2TllTVVk4d3BqUWpSbGtmay9QRGw2aGdLREJ5MlByU04xRE5V?=
 =?utf-8?B?dTFDQW1xZmtNN254OTlBVVh4akJ5R01qQmowUk1NdVZSeFR4anNmYTBpZ0Vi?=
 =?utf-8?B?QWVFRDlUSEw4bmp2cHdXRkRZVktjaHlpdTNVTmNGLzhCVklZVzZLcm9ZY24z?=
 =?utf-8?B?empZaHJ0UTZlNDhsR2p3cTZMNS91ZEozN0k1WnRwYlV4dkR4LzlPVW84ZWZV?=
 =?utf-8?B?THBzdWUvZWhnNmtuZkticTNHakl5TUNhMm8rTm1jRXc1RVFRc3Y3TktEMCt2?=
 =?utf-8?B?K2ZUQ2lwbmcyRTFUejFmL0duQlFhSnpLZnpoMG1sNTJOblAyWE0yQlM1clo5?=
 =?utf-8?B?Sm91WTJOSEtoS29tRDBkdXVETUdENTU3dUxHRXU5bFkvMUt1VFVodlpJZmEy?=
 =?utf-8?B?NllFQUJ1eXVLQnAyaVc5RDBNZzFzbWIyME1xUzBYcGJIRWhYcHVKS3E2Z0hF?=
 =?utf-8?B?SmJ3UFJkdEs4dTRPcGF2dzlQVjI4QTdyd2l6WUl3dGlicGdHV1p3RVJSb3g0?=
 =?utf-8?B?Rk9VQldwN0QvTkhLWTFlSE1ua09CZGZXTDIxNHFRYVFtUzY0aW1SSjFML2JT?=
 =?utf-8?B?eTJKYVVJZmRoQXhDYjViaGtFTXgrblQ1Ni9KRG5oVVZLMitqM3k5NFI2WnF3?=
 =?utf-8?B?YXBoK1k5VGxuU0lUdXVxMWFvS3Qzcm8wd2R6ZjR3czNSbFpKZVZwSUtENytM?=
 =?utf-8?B?anJSMGtGdVNHOVpBTmlZU2p0bzNCSUVESi9RL1FORDVKT1pObXorWkd1VWgz?=
 =?utf-8?B?MmNyVXpXNE5CTktwcW83ZVNKSlpFTm01UUU3dEVmU1h6UU53MjN1dDRhU2xX?=
 =?utf-8?B?L2U0LzdNbWV4R3gvelc5NUhiSjdyNTdLUDByTFJBWGxpQWt5OGZBMFhka0NX?=
 =?utf-8?B?VnU3UWsvYmJxTE9Rcm8vZmFheHhSUlpXaThHL21yWER1UHNQc0dqMjNYVitp?=
 =?utf-8?B?VGF3elJFaVlJMUcveUlqUnhyWmRMMGFzejJIUG1lTVNkR1lKS1ZmdWZub1M1?=
 =?utf-8?B?N09UUUN4QWNMZXBIOUxSanJjNW5ML1BBKzkwTG8vbWlFVmFUbWZwYUlCMTFH?=
 =?utf-8?B?OEtvalVCaVBuejgwVHdLSUN6NlpuRk1BaHFiOEhTcmpwcVJ6eGorTG1ELzVj?=
 =?utf-8?B?UDVrdnZjRTBqZEltLzJCTFA1S2E5K3g3QTd1b2pzNlBiREltd1hBcFhWd1hH?=
 =?utf-8?B?T084UWpLaHp5QWFPWnZlbjRlbnZKQ0F6TUpoM2pJVmxITXFMeFYyVXBHb3cr?=
 =?utf-8?B?d083MmphdU00dk9jQVhHbmY3QWFDNk5GWUMxSEhYMForaVJOdFVkeG1nMDV2?=
 =?utf-8?B?c2UrREFJSkpITjI1SFkrR0pFL2tXT2EvOXNiQ0QvWXVxTlZPOEtIT1FOb0hF?=
 =?utf-8?B?ZXh4VW1tclVIclppRU5teDBpQ2oyTldPNmlaT3hkaUN6TGszZTBUMFBIUWJ1?=
 =?utf-8?B?ZFpjbVM1V1oxS3FkeTF3KzhxaGY4ZXk1c2YxeXJDdmkxMTdqUTc2SWhrRnBy?=
 =?utf-8?B?QlU4RnNkUEdVNHdDeVA2UjV5WVF6MDJtSDd3RWpEWWNXYzdIV1pJcmo1YU9s?=
 =?utf-8?B?R2RxcFIrdHd0d1ZJQnhGSnBKRXhrTWwwa3hRSk5acE9lanVHbms1Q1N0MVU4?=
 =?utf-8?B?Zkt1SDQ1OWI5eWM3RGdBV1g4ZGJpWmljZFRUYkM5VG5oQUVxZ0RXQ2pNNUNn?=
 =?utf-8?B?TmlEUG5DSERlTkI3TElBRDZBS3kyRW04UTFTZ2pnR3ZhMmtDb0tzOExVdytx?=
 =?utf-8?B?NXozV2lGL0l5Qkk5NGx3MWxhY3hHMFFyb0RwOHJMd2wrZ3ZsSzMrRVRLTVp2?=
 =?utf-8?B?Z3FjUGZVajdMNjZGVWM2Ni9oRE04OHJ5Zis4c1RTb0hZWVcwOWdaQjAyOEsz?=
 =?utf-8?B?THI0YVhCMnkwT0VoVmxCbEZiOHdjL2FZanFLaE4zSnk4SGVoVEtXNUxwdnZW?=
 =?utf-8?B?RzJqTVhEb3BHYzVRMFRqN0x5ZG8zdmxFZFZyYTVsNDF3eEdaeTl2MWI3RVY4?=
 =?utf-8?B?d2tvZ1F6djdOSkRhRGlkRGRFVUlaeVFIUjVVSUUvdFhKNkl4ZmI3TVM3V2Fr?=
 =?utf-8?Q?OZzYcKA5VwfQfJtog+VTeqeIldGe/YQJ102SOVn8ceB6f?=
x-ms-exchange-antispam-messagedata-1: CZDUoZmAo7TQ9w==
Content-Type: text/plain; charset="utf-8"
Content-ID: <F2F2D181E0460F4AAFABF42F593CCB31@apcprd03.prod.outlook.com>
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
X-OriginatorOrg: haeimalan.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY0PR03MB6426.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9e7bd24-3813-4a6a-405b-08df5b89c834
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 15:32:23.7121
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 15bda00b-bb17-4de3-b883-ef61b844112e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i7mHMwpUjxaZAKlMT63AH0yPNhzKpD85jH6kSK8uavLEBzirQMncee3AUp5eskYOXxB6ehpwug/vGpUzaBwBsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI6PR03MB8595

T24gMTIvMTYvMjYgMjI6NTcsIE1pcXVlbCBSYXluYWwgd3JvdGU6DQo+IENvdWxkIHlvdSBwbGVh
c2UgdXNlIHlvdXIgcmVhbCBpZGVudGl0eT8gVGhlcmUgYXJlIHJpZ2h0cyBhc3NvY2lhdGVkIHRv
DQo+IHRob3NlIGNvbnRyaWJ1dGlvbnMsIHdlIG5lZWQgdG8gYmUgYWJsZSB0byBpZGVudGlmeSBj
b250cmlidXRvcnMuDQpTb3JyeSBhYm91dCB0aGF0LiBJJ3ZlIHJlc2VudCBpdCBhcyB2MiB1bmRl
ciBteSByZWFsIG5hbWUsIEFsYW4gWWVoLA0Kd2l0aCBubyBjb2RlIGNoYW5nZXM6DQoNCmh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTYtZjM1dXFhNTEybS12Mi0xLTY2ZWI0ZjQ0ZDM1
YUBoYWVpbWFsYW4uY29tDQoNClRoYW5rcywNCkFsYW4NCg==
