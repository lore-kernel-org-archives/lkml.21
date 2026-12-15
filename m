Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311626;
	b=Ad9LPGhK7gBbNIGhOqoSgBJMqVAZlm6rQ8WaPdiP9PpUQWT0aH1B2z9wIBhGPvw3X+Kd
	 sh3G5QLmNwAZjMDi0153bzcxi0TH7IO3iRcH+IAaQeo1SydVCpLISA5nVstrMfungz4PC
	 igdJGXagf0DYtOY2a4vKnN3baihH7F4BWOvZG0PnAGlLpiAIV37zwk2QviazWgl1rKSMM
	 cYRZ+bvvtqxtNEK1mSWilKkEWG7tPLO5BJ/V6PDn8t6VkCCOdUaLfJJi+zk8Om8hmspHn
	 sQMjcHAT8zd+L4gMAKAnj2tqCxtPJqIGukmhHy8YHikyLX5BhsmWoHELE9qCIymZrWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311626;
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
	bh=Cp6w/Mq0NFMdF/ovtvoCBv+LX+LTS1D93PleEd5tpMg=;
	b=xeIxdtXyXTaTpGEG26Iam6MODh1AK0UwETnWRJghA9UAnXR8rLsW8n6ABVLNRqZm7LeI
	 0gXN1kPLrAzSCFxAeLvj8FhhSu2cnHHpS2063uum+etS1wEAOgoe0FI4Vy8EprKj5D3kq
	 WWLpaCpLUGKywoTjHo7BRZzVbXCc39BZEV1cQD3GMAmuiRDwpzIrKHR9LlToZ0etOmv84
	 apw03Mw5zzx2rxwXm2DCgmW3NKTHjZhpLYc5w+LLlBEPVTe3XC1/lO74lo7p1WOOgsDO5
	 pnX8vnsoL25zcfC6TVnSkaUbpAr95mBcCo52nz6TBg1uzzwyHO4VZO7S1dGT/JBjkkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b="dEaE2/hl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD7606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=dEaE2/hl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i9cymfQ2S36XXAxrBdFn193zeIwBGRVlJrEV4J6SdJYEsWT9qlxiFSXGoe2CLdGSOQ7pQNRN2R256NMSxCY0qc6P6JudxYZvqrs2BloZjjxCwOhXERCRZcsSLAS1Ace9DZeARu+RznDiInF9i5cigh05aQmWb9XA4KoOH0SQ51rJFjfiYUucm0T6lphvMrm4zXHm7VNNhPr6Y1XIGTbv6PaQ7mDCvWxS+Nbe/7YgwNI8jBl81fcGUxw58+omtc0m0DeTz3EYzmBUP07g27LeKAKnBXstbQD0ft15p/rLs8KR24LTutBy2L6fNuGjcfNkt9AiVr8MxE3bT5lR/GZpPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cp6w/Mq0NFMdF/ovtvoCBv+LX+LTS1D93PleEd5tpMg=;
 b=Sm7LwL1kXvRRvZnkK166QtV/4GrjApe7jKL+Ym6mQPPXf5UVC2dkyeDvqnrqmKY7YqUmtCd3Zg0rglkDXcp+UVHjjbc1m0w75+BbcI+s2KMNaDrMoSV0XDWNYtdIymmwFtKdgWmmZrukqj9ixaWw629nHhx9W2oolqyBXKcyELjT/Wr1To6v0PFaCEN1YZU/DUeyYfd7xfHSfbR5CdWKxr8Ls4/Eant8pUzdOhKfTbyJNNJOWuGckVII2ff+bmoqdgXneXuSsn8cu/if124ia3o/Dc5cSOwFlnSMy/LqbBH0SGdhuVvCkrkfkwtEzYY3JxL8nbh6dNF7yT9k2qU7FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cp6w/Mq0NFMdF/ovtvoCBv+LX+LTS1D93PleEd5tpMg=;
 b=dEaE2/hlz+BqmP9UEwgW3vFL5qeDIIrdNluKs7SOd6ndyJECRIyXu7lXHh0U+usx8yw5ndwYXFEz4kkLw4M37Hn+N3bip2an2AWyTDUZazzCT4/Xnuq8c5c9YwPkpExBiydUAd41J1BNv1qpkrj5pLLoS8u+S5Ncky1r/hhZv0iUyHOrZ0nNbiQIH6jlozloAn7DuV29CCeIcLx9SoqwtSZXdUJZBsAL07VpMpsNLRlbwmBaWNqpnmEitWDbiw+PmMbdiJuNOo/RrBwYR+ytorOW4A832SlEFU0RcDAt5yVSxrsDYYD2ySXmsq8RrY4vIz+hY2hFs+6Kj8+91BjdYQ==
Received: from SJ0PR11MB4910.namprd11.prod.outlook.com (2603:10b6:a03:2d7::7)
 by DSWPR11MB9762.namprd11.prod.outlook.com (2603:10b6:8:354::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 05:13:40 +0000
Received: from SJ0PR11MB4910.namprd11.prod.outlook.com
 ([fe80::7af:4219:9135:f1a5]) by SJ0PR11MB4910.namprd11.prod.outlook.com
 ([fe80::7af:4219:9135:f1a5%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 05:13:38 +0000
From: <Balakrishnan.S@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <Balamanikandan.Gunasundar@microchip.com>
Subject: Re: [PATCH 00/15] media: microchip-isc: fix SAMA7G5 image pipeline
 and AWB
Thread-Topic: [PATCH 00/15] media: microchip-isc: fix SAMA7G5 image pipeline
 and AWB
Thread-Index: AQHdgi0XVUDKTp0OYEKLv3ZyR96aP7dVMsWAgAhu9gA=
Date: Tue, 15 Dec 2026 05:13:38 +0000
Message-ID: <6f195f27-c265-4a9b-aa6a-ededeafc389d@microchip.com>
References: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
 <e33505d4-67e9-44e0-b761-da5fb1d5d814@kernel.org>
In-Reply-To: <e33505d4-67e9-44e0-b761-da5fb1d5d814@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB4910:EE_|DSWPR11MB9762:EE_
x-ms-office365-filtering-correlation-id: efa7b3c4-a91c-419b-2a11-08df5a6a2d9a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|11063799006|261021121427099003|3023799007;
x-microsoft-antispam-message-info:
 DREY3Le/yPbGx2gKTk6cs7Mz9LekDAsCzUmuKAsosRJ+z/pkDb4DlYQmsegZV+u3unaEDNTVqa0g6g8q4eL9QicOVJSf4k/88lGw7Mr+h/OnZCpiqLc17+yOSYcNAChV0k1Bai9fDAGH1nQG4CSBLuLiMoo2CYtE7DEEkKgOckI2WXo+dnWNMBSR1mUDSXro+FhiGL1BOzTJCA0MXOvfcJc/TMCfik9QaNRCfeBGuAyPtT7oQ0YO1+RK11usIXNmyrz7S1/yDXCzpZyIyJjFLH1wc9zX4K83CwwLmbv7qDX+c5Smlrg325FDBpjOK4ZnBp+SjwLEuCEV99RDFWWujfoa/YSJwfQ9Te4kjk9qjdItoaRUQu2UvOkjjfh+yIkMbiqKKygFD0xxpPLXwNh9olv1YqAsYi3VkLQXuDL+EPJWteHKKT9iV8PzuzSQIVrh/jJwhDRTv9eqXkbszD5Sc583aF2RtRoewPlKi7G+dW8WSxdDGtILEn7epaTYFIJgAbQWyujeXyzELEpCifCE04+SKfs4lC+vcy8vGfVBUBDtXwjbzftIN3rGGeic21NqnPr/IChE075mhUexzuhS8YM5FGIQiEtHMGH4g83wekboC3J1NSq5f4iFJTsvK0/axl18ItjrqJTPlur5/jCkXG5p5qWk3OhXIz2180iE4xs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB4910.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261021121427099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WStOMENJMHVHTi9yK2JwY0E1UDNGQWNMZm9hdGZzd3RkYjRMdm5JMWhKL3VV?=
 =?utf-8?B?R2ZhQkduSWZOR0tXdS9BMFhRckJrTmpKM2JMNFBIdklaamVsanBEQ0Y5dTZZ?=
 =?utf-8?B?dTRqZHUvcFplM1VBQk5McFBGcFhNQVU5WTk2V0lqQTBJTFl0Nm4zeFpOV3Zr?=
 =?utf-8?B?N29wSXJjSUJ4VElrcFErQloxY05jQnJMQkV1UnZtNERIamdseUZiMFFwbGEx?=
 =?utf-8?B?ZkpuSlVQd25BZEtFR21DbXhnekxMSW1GTjlqbmpnN3JyL010bUZSWGx1aFp3?=
 =?utf-8?B?TTBFY2xkeGJ2aVdvRzNFSDBpTnRwY1p6Rk5pNThEVWg3aWx6MUFEQ3BZVGZB?=
 =?utf-8?B?a2RhMHRCUG15NGhIU1l6bkF2cW9pNzlLbjNXTENIa05DNnQ4VzcwNVlBRG9Y?=
 =?utf-8?B?aVdYMVROZ2s1aWF5eHRMR3VTdG1CdmpUTFFqZXdCbmZ3Y1Q0L0J3VXdyeDRU?=
 =?utf-8?B?cWlJaTJuQ2N6Vk9YYms4SFFvOUh5S0pBY1hNQnE2cHgrQ1U2WG0zVW1GZW0w?=
 =?utf-8?B?TnFoMWhaUml0dHQyZWdac0JxYWtRVlFaMkdqVTNwSHdwTThmcmhpOUNsb1Z5?=
 =?utf-8?B?VE5IQjdRUDJWc1gwMFNIQWhLcVdDazdIOE9qR1RuN3FSTGpGL0gxcXZBSmZN?=
 =?utf-8?B?YkdEK21YeUlGcXdUZm1uUmQ1czRZbFlaeTY5N3pJZXBxa3h4ckJHSlZlQjV3?=
 =?utf-8?B?SFJNUGtoYXk3UnhSUzRxL1RHZ2JraWhWcE9mN0RFWVdPTGN6MklpRjFkdnh5?=
 =?utf-8?B?ei90WGREN1ZWbVd3a1h3NTNBY3VQQmZJOGlMeTBqa0Y0eVNFKzR3d01FMllp?=
 =?utf-8?B?bEloZFJnVytSa1VQSllvUmFZaUV1T1dya0VFMFJveWpLZ1lHZVZONFo4cFBq?=
 =?utf-8?B?WkVsMzlHU01DN21CL0NhS0ZQenArelYzOWsva05BZmdTWXNTZEtHakVhOTdy?=
 =?utf-8?B?OWt1R3Q0RFhqWDVGRTVNN2l5TlZJTEQ1ZzFWQ2hET3VrOVI0MWo1VG4zK1JE?=
 =?utf-8?B?dkppK1BuU2U2bWIvQWJ2OEw3Ui84eFNSK0lnWjZDRElhOFZHckF0SDhYakRz?=
 =?utf-8?B?cUliVnJxRFJpUlh0UDNWM2s2RlFkS3NTU3hkUmg0NWRsZlppYnoxUFNQRzRQ?=
 =?utf-8?B?RjlHWTFpdUlDeTVnS2p6Zjhsc1VraTF3UE9ESTJXUmpZWm0vY2M5YmR2WUkz?=
 =?utf-8?B?aVo5S1BGWWtBR1FqNTYvUFB0SlJsbjRBcXdtTFBIY1paTC9rbjRGanV2a2xh?=
 =?utf-8?B?d3NEVHlDS1ZSM2hMTm80bGNIWkNTNkJNWFU1SERWS0FVUmZQaTN2NjB0dThN?=
 =?utf-8?B?WnhNbmw3c2s3dENFekxGa004aDNJRk5ZT2lmSnNZRkVSNGZLS3o3WDhwdW1W?=
 =?utf-8?B?eGRkVmNwbEpJZ1p3NVlrVGM4dVB5cVBkOFNBY0J0ekV3ZzFIc1RjeG5GYkhr?=
 =?utf-8?B?bXVPUFB1RkNjeVh4TE9YaUlEcmZLeDRqNW41S1p1NHA1U2N3TVRzOGg3bGJW?=
 =?utf-8?B?djAvMnhhTFhXSUppSkZPTS92QUV2dTd6MDFzVVFveksvK1U4Ym5UWUdLdHdJ?=
 =?utf-8?B?TGxBLzRSZWhadU1pakVXSUJoWG1zdXB5Vm1tRWx3bC9sRUZQYjlvalNaTUdG?=
 =?utf-8?B?QmpIWXNHbkI5dXlWSFpES09XQ1djREpLRXN1cWw4Q3VTWEwya3o2WlBoY0hw?=
 =?utf-8?B?NUFPZlRhZWVDN3psNzlSeUpnbkdGOTAyYVpWYWNtcy9RU2ZiMjdvNURRTUsr?=
 =?utf-8?B?eENaZnFiZFhyWnhuemgvM1dMV3Q1TTRNeXYrU3pId1BreXBVaWdHbkJ1Q1cw?=
 =?utf-8?B?Q0orQ3E5cGdTNjBpQ1VlVXNEZGhzVTBGRmMyZ3R0bHdPeUROQlRvOUNnNlN3?=
 =?utf-8?B?SDlNbE5kUzhxcW0wbWFFMGVIOXJiNzNIQ210TGkwSmh0KzBYM0p2WERvSDFz?=
 =?utf-8?B?V2JRdUwwcGdUdkhRaEMyTTdzdHFCdHg1elFxb2JaZTNuT1paSmgrR2k4Mll2?=
 =?utf-8?B?R1pEOFRVdmt5aUVGYTZXcXlzWk5HTm9Yay9uWnFUVXJtRlFuNk5VLzBLbHgx?=
 =?utf-8?B?UE1xOWplQUZXOUFuSTh6bitJTGZBcm9MQ0RJQ3c3SHdwRzJxMmp5VXhaUUVy?=
 =?utf-8?B?Tkg5N25FZ3EzTDErVWxteVRiVis4eURVMEFNWkZ1NmtpbElXdHBnTmdwaWJz?=
 =?utf-8?B?TUY2U1gwRXdWUGMvdU52QzZVdkphaU4wc3gwOUlmZHF6bTJuNmt4enE5OURH?=
 =?utf-8?B?REtjV21hdEd1UDFrVUFLRi9zV3ptUnNmZDAyaDlqZDJ2Uko5OG5YdTh4Y051?=
 =?utf-8?B?SkkzMlhJeVhxZ213azQxMlU3UFhTVkhwWVMzN0dqSDFmdUxRclJrZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <250A667B7D0D22498961BBBC85DBD196@namprd11.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB4910.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efa7b3c4-a91c-419b-2a11-08df5a6a2d9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:13:38.6914
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KjtiEePIbsQwM5/dHt0MsLGWwt4OsgWTMoSmQlx4uipQdZ5lMqlKARE522OjMZuuIeIVYFbwUPPW2E31zf7C0aG+qZU9iZtQDsEYGay6TPM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9762

SGkgRXVnZW4sDQoNClRoYW5rcyBmb3IgdGhlIHJlc3BvbnNlLg0KDQpPbiAxMC8xMi8yNiAxOjU2
IGFtLCBFdWdlbiBIcmlzdGV2IHdyb3RlOg0KPiBFWFRFUk5BTCBFTUFJTDogRG8gbm90IGNsaWNr
IGxpbmtzIG9yIG9wZW4gYXR0YWNobWVudHMgdW5sZXNzIHlvdSBrbm93IHRoZSBjb250ZW50IGlz
IHNhZmUNCj4gDQo+IE9uIDEyLzIvMjYgMDk6MTYsIEJhbGFrcmlzaG5hbiBTYW1iYXRoIHdyb3Rl
Og0KPj4gVGhpcyBzZXJpZXMgZml4ZXMgdGhlIFNBTUE3RzUgSVNDIHBpcGVsaW5lOiBEUEMgYmxh
Y2sgbGV2ZWwgc2NhbGUsDQo+PiBibGFjayBsZXZlbCBjb3JyZWN0aW9uLCBCYXllciBieXBhc3Ms
IGdhbW1hIGN1cnZlcywgQ0JIUyBodWUgYW5kDQo+PiBzYXR1cmF0aW9uLCBhbmQgdGhlIEFXQiBo
aXN0b2dyYW0gYmluIGluZGV4LCBvdXRsaWVyIHRyaW0sIG5lYXItZW1wdHkNCj4+IGNoYW5uZWwg
c2tpcCwgNjQtYml0IGdhaW4gcHJvZHVjdCBhbmQgRU1BIHNtb290aGluZy4gSXQgYWRkcyB0aGUg
U0FNOVg3DQo+PiBjb21wYXRpYmxlIGFuZCBpdHMgbWF4aW11bSByZXNvbHV0aW9uLCBhbmQgY2hh
bmdlcyB0aGUgU0FNQTVEMiBhbmQNCj4+IFNBTUE3RzUgY29udHJhc3QgcmFuZ2UgdG8gdW5zaWdu
ZWQgMC4uNDA5NS4NCj4+DQo+PiBEZXBlbmRzIG9uOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvMjAyNjEyMDItaXNjLWdhbW1hLWZpeC12MS12MS0xLTM4NjJlMWY2MDg0MkBtaWNyb2NoaXAu
Y29tLyAoIm1lZGlhOiBtaWNyb2NoaXAtaXNjOiBmaXggZGVmYXVsdCBnYW1tYSByb3cgZm9yIFNB
TUE3RzUiKQ0KPj4NCj4+IC0tLQ0KPj4gQmFsYWtyaXNobmFuIFNhbWJhdGggKDE1KToNCj4+ICAg
ICAgICBkdC1iaW5kaW5nczogbWVkaWE6IG1pY3JvY2hpcCx4aXNjOiBhZGQgU0FNOVg3IGNvbXBh
dGlibGUNCj4+ICAgICAgICBtZWRpYTogbWljcm9jaGlwLWlzYzogc2V0IFNBTTlYNyBtYXhpbXVt
IHJlc29sdXRpb24gcGVyIFNvQw0KPj4gICAgICAgIG1lZGlhOiBtaWNyb2NoaXAtaXNjOiBmaXgg
RFBDIGJsYWNrIGxldmVsIHNjYWxlDQo+PiAgICAgICAgbWVkaWE6IG1pY3JvY2hpcC1pc2M6IGVu
YWJsZSBibGFjayBsZXZlbCBjb3JyZWN0aW9uIG9uIFNBTUE3RzUNCj4+ICAgICAgICBtZWRpYTog
bWljcm9jaGlwLWlzYzogYnlwYXNzIFNBTUE3RzUgcGlwZWxpbmUgZm9yIEJheWVyIG91dHB1dA0K
Pj4gICAgICAgIG1lZGlhOiBtaWNyb2NoaXAtaXNjOiBhZGQgZ2FtbWEgMS44IGFuZCAyLjQgY3Vy
dmVzIGZvciBTQU1BN0c1DQo+PiAgICAgICAgbWVkaWE6IG1pY3JvY2hpcC1pc2M6IGZpeCBDQkhT
IHJlZ2lzdGVyIG5hbWVzDQo+PiAgICAgICAgbWVkaWE6IG1pY3JvY2hpcC1pc2M6IGFkZCBTQU1B
N0c1IGh1ZSBhbmQgc2F0dXJhdGlvbiBjb250cm9scw0KPj4gICAgICAgIG1lZGlhOiBtaWNyb2No
aXAtaXNjOiBmaXggaGlzdG9ncmFtIGJpbiBpbmRleCBmb3IgQVdCDQo+PiAgICAgICAgbWVkaWE6
IG1pY3JvY2hpcC1pc2M6IHRyaW0gb3V0bGllcnMgaW4gdGhlIEFXQiBhdmVyYWdlDQo+PiAgICAg
ICAgbWVkaWE6IG1pY3JvY2hpcC1pc2M6IHNraXAgQVdCIG9uIG5lYXItZW1wdHkgY2hhbm5lbHMN
Cj4+ICAgICAgICBtZWRpYTogbWljcm9jaGlwLWlzYzogZG8gdGhlIEFXQiBnYWluIHByb2R1Y3Qg
aW4gNjQgYml0cw0KPj4gICAgICAgIG1lZGlhOiBtaWNyb2NoaXAtaXNjOiBzbW9vdGggQVdCIGdh
aW5zIHdpdGggYW4gRU1BIGZpbHRlcg0KPj4gICAgICAgIG1lZGlhOiBtaWNyb2NoaXAtaXNjOiB1
c2UgYW4gdW5zaWduZWQgY29udHJhc3QgcmFuZ2UNCj4+ICAgICAgICBtZWRpYTogbWljcm9jaGlw
LWlzYzogYWRkIGRyaXZlciBkb2N1bWVudGF0aW9uDQo+Pg0KPj4gICAuLi4vZGV2aWNldHJlZS9i
aW5kaW5ncy9tZWRpYS9taWNyb2NoaXAseGlzYy55YW1sICB8ICAgNiArLQ0KPj4gICAuLi4vdXNl
cnNwYWNlLWFwaS9tZWRpYS9kcml2ZXJzL2luZGV4LnJzdCAgICAgICAgICB8ICAgMSArDQo+PiAg
IC4uLi91c2Vyc3BhY2UtYXBpL21lZGlhL2RyaXZlcnMvbWljcm9jaGlwLWlzYy5yc3QgIHwgIDcw
ICsrKysrKysNCj4+ICAgTUFJTlRBSU5FUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgfCAgIDEgKw0KPj4gICAuLi4vbWVkaWEvcGxhdGZvcm0vbWljcm9jaGlwL21pY3Jv
Y2hpcC1pc2MtYmFzZS5jICB8IDIwNiArKysrKysrKysrKysrKysrLS0tLS0NCj4+ICAgLi4uL21l
ZGlhL3BsYXRmb3JtL21pY3JvY2hpcC9taWNyb2NoaXAtaXNjLXJlZ3MuaCAgfCAgMTkgKy0NCj4+
ICAgZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9taWNyb2NoaXAvbWljcm9jaGlwLWlzYy5oICAgfCAg
MTggKy0NCj4+ICAgLi4uL3BsYXRmb3JtL21pY3JvY2hpcC9taWNyb2NoaXAtc2FtYTVkMi1pc2Mu
YyAgICAgfCAgIDQgKy0NCj4+ICAgLi4uL3BsYXRmb3JtL21pY3JvY2hpcC9taWNyb2NoaXAtc2Ft
YTdnNS1pc2MuYyAgICAgfCAgOTcgKysrKysrKystLQ0KPj4gICA5IGZpbGVzIGNoYW5nZWQsIDM1
NiBpbnNlcnRpb25zKCspLCA2NiBkZWxldGlvbnMoLSkNCj4+IC0tLQ0KPj4gYmFzZS1jb21taXQ6
IDg3NTFkY2QwYTVmYmY4ODUwNzkzMjVkYjdjZmUyNzc5MTUxMjViNWMNCj4+IGNoYW5nZS1pZDog
MjAyNjEyMDItaXNjLXNlcmllcy12MS0xZDIyM2EzY2Q5OTcNCj4+DQo+PiBCZXN0IHJlZ2FyZHMs
DQo+IA0KPiANCj4gSGkgQmFsYWtyaXNobmFuLA0KPiANCj4gUGxlYXNlIHJlc2VuZCB0aGlzIGlu
Y2x1ZGluZyBsaW51eC1tZWRpYSBtYWlsaW5nIGxpc3QgYXQgbGVhc3QsIGlmIG5vdA0KPiBtb3Jl
LCBhbmQgQ0MgdGhlIHByb3BlciBtYWludGFpbmVycyBhcyB3ZWxsLCB1c2UgYjQgcHJlcCAtLWF1
dG8tdG8tY2MNCj4gDQo+IEZvciB0aGUgYmluZGluZyBwYXRjaCBhbHNvIHRoZSBkZXZpY2V0cmVl
IG1haWxpbmcgbGlzdCBtdXN0IGJlIGluY2x1ZGVkDQoNCkFoIHNvcnJ5IEkgbWlzc2VkIGl0IHN1
cmUgSSdsbCBkbyB0aGF0IGFuZCByZXNlbmQgaXQuDQoNClRoYW5rcywNCkJhbGFrcmlzaG5hbg0K
PiANCj4gVGhhbmtzLA0KPiBFdWdlbg0KDQo=
