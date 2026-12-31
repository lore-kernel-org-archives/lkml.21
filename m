Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751294;
	b=me0bahY/J0o4rlZTk8k629rXWaYBlY8Y+rpVtfFK1L1pfn77DNY7u0RdJX6FTKkJYor5
	 shsHe0jycUBuCzYeVw4MacCYxcqsWajHDqEp03X1WAamnwa+uJmLHEYwPRpJTqIo+QgYp
	 1BtZPE1J7UAyv394TvYvlvqEuYH9QBiRFJhRAiNiHGRpwMOcSP4hXWD1fEcN+0WiXvFoK
	 TTx4TugQXs6mU1fJBAoLLhvSqGj1a6FZh1e2vMYa3dCEVqFtArkOle+51qOlIkS+6yT7C
	 R3zucoMiQ3tPNscUPzhFzxSBuiZfwQs8XzSw0tYPj2lyc/nBuww7saofoTYNHl4WOGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751294;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=IubBu4H8M/OQrOpu0qotlkYs4mRryAQvCUokS6c3LqI=;
	b=IUH95Hi4NZ10+8+EKIbeupk87oBgfZIPZBtzY7Z9FqHf57tauyq8wROL383XgO3EzVJJ
	 KxMbeWXONdq5zELnIWYcDRFmyxyHULxHwavNZA8X/c4Z/bk4SGZwOUswJzB9ckfCs4rSD
	 zxFc6D2S68CRxFcgfqPW52qMw9DGnRv/klZJIjMezEcp4IN2J8HqE0ETphg9rVpZR1ySW
	 t0WII1MGu1zWNWjYSN4rLBG0yW2D4rm5qUsuqneCyHe086b3NE4d+RJGxPDEx2ToxErXB
	 tDZRiMQmRD8CurTH5ffwG5vN/r/FdwVXfeaw1inHsJsyATyqp4KO88UKSsL1y9l9blA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=rpgJVy9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.134
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11022134.outbound.protection.outlook.com [52.101.48.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC26606A31F;
	Thu, 31 Dec 2026 21:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=rpgJVy9D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AECzxLKOtsov4WX1nUUsZiUzQIX4Un36K9fF5DOdNM9NJ1iWUWasDcB6WZNmYhVKQsRnLI+KrN1BYsFTxnoBuEcoyM1Q3sV1zBQnmZiwJdPw600SzrIvgSPIKnwgIG/QMuRVKf2AXyutskSHLIT5aCmuToZI3l/e5+b0M8JgqF83LdKN9WI9AKWCt19UKxLh5FNi713uq530DKrNMedPJTu3Q44JIo7KCZ2b5DoAMwUmUSbfH2UtSvOdvRpbAIt6q94Ly83/2EQgx2moR587aQeshAyKlLy1F6yQLDTpCAyP0xKoBw+jWTr2gZXnBche3TUW5KGYDnWCifMww++g8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IubBu4H8M/OQrOpu0qotlkYs4mRryAQvCUokS6c3LqI=;
 b=qU9PkA7UuByjMBySo8qHqqubqxxwtTiQCMVQjJclCfLR3KdrC7PJoph9GkI0HNf10pFZD93zynVb7ZFcH8xrzyouQMCAXlKz25X1Mgp1B1SS43tt5lUOTzHvf4ZOKp168K/2mdbk6QJ7yC476Db+qr4CgHLMUJVti5IzNSx89RJnELQon3lgczJMfFhwT2RhsmBXM/tEmmRG4e9xbYltKOVPrKi3RHTBt8DPHBqUHEvyIRpHLNF16JaNVW1drJqzCgdVNi3QPiotRFq+amF4cER+Vw17L6QgrtJlp176kkWu0wEdVp0XRCyqABwPH9cEX8yR20Bv0nvf6+97xFhRww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IubBu4H8M/OQrOpu0qotlkYs4mRryAQvCUokS6c3LqI=;
 b=rpgJVy9DKNmqaPI1Et+2ZkDXv1e9Z7Ktv6pN0CUQ21842Q79pcK3jZJXWUkF7phxld3UEqMkFKvnIWRu2fRPmNVYR5dB4n62Zcs0seG30cSuEH2AV2uRzlcEvoadF1XyNi3gF4bxbHZY/4regch1MiO6qtT+laotdvTO0jCveW0oHQTn6bNeV0y8OCe5gMPkd26nYUqCfxwRniwCADaKtGEvhRbfrsa+tN0a9QnKAz6MUoill6e+i8kIXjWAnqpZ8H5tErvhO5ngxa/z80KaM+07aC2P2yUfBX8NqVJ+L1auqsatcFWuGsIZc4gX20BtAkyfF+BfS/OKTrIOUc6D1w==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by SA1PR12MB7318.namprd12.prod.outlook.com (2603:10b6:806:2b3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 21:08:08 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 21:08:07 +0000
From: John Morkel <john@morkel.me>
To: John Crispin <john@phrozen.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "donald.hunter@gmail.com" <donald.hunter@gmail.com>,
	Simon Horman <horms@kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, Christian Marangi <ansuelsmth@gmail.com>,
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "rdunlap@infradead.org" <rdunlap@infradead.org>,
	Gaoyang Wei <yhyxwgy@gmail.com>, "xuziyougm@gmail.com" <xuziyougm@gmail.com>,
	Andre Ziviani <andrepziviani@gmail.com>, "benjamin.larsson@genexis.eu"
	<benjamin.larsson@genexis.eu>, Lorenzo Bianconi <lorenzo@kernel.org>, Stephan
 Pruecklmayer <spruecklmayer@maxlinear.com>, "tlanger@maxlinear.com"
	<tlanger@maxlinear.com>, "zdoychev@maxlinear.com" <zdoychev@maxlinear.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: Re: [RFC net-next 00/12] net: add the PON subsystem
Thread-Topic: [RFC net-next 00/12] net: add the PON subsystem
Thread-Index: AQHdmWsIIL2PGZ12mUmksc4nooz8Ag==
Date: Thu, 31 Dec 2026 21:08:07 +0000
Message-ID: <20261231210803.56456-1-john@morkel.me>
References: <20261008143249.3439762-1-john@phrozen.org>
In-Reply-To: <20261008143249.3439762-1-john@phrozen.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|SA1PR12MB7318:EE_
x-ms-office365-filtering-correlation-id: ba112381-578e-44c7-f50f-08df67822b16
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|39510400006|586017|376014|7416014|261223233116899003|34096008|366016|1800799024|23010399003|56012099006|22082099003|18002099003|7055299009|38070700021|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261009221227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 pHR91XHYzqeUMDBB1wXnKGqfrM8eofLdKJxi650GbaWM/GGVaRYTfDfp1GwEsub6KwarCRcz4yoj3QlIpB3fF2tvVs+93MM1+cWeZong1wCi8doYs2nqXkFoSqulrq5bnUXI/d4ozIWUGelvPCILGJGfWIZQ3ysQYJb+6nXeTJ55KKbY6Hrf9yY3/ruy+2cwQFp4jbYpr65nOcTfxFIz6aDM0HmK5msqZZZC4nEEAzT2fNgd2YS6GdTbxJIdTvTKMsTLP9CkFxv3m39n+aqCXmv1vor1Ak6+/kPUzkyE6br0nJRAlZMM+8jKiXM4uJlgaQTRqQ30v5VivZzDn6IhhOgriIuU8AraSA5XEswzw9kelQmKdwthcNUz6GAY68POkb5j5StRoxMJwOicCOapGzOJSn/udvyVQyNSpmaFllglKEl/ktgDWXuONg0rFPZam9RSnH940/qjh8bDa8rZimIf8BWoDuMMXVfiUuIfGX4rynQkfIYKrQtod+njMykyeWYjjHjuW8bwvz7qpJr1xB7DTwVl3SGKFelkECiKyqghWIuHrycZ4klYLWNq9YoDdTWc8hHo9o/o0ppCq8wdWeblZARgcZ34PU0Qy6aLp2s5BuDBpGmzP65xO7G+sZ9P+mhBXtm3cRtpWUvC10kSxwrbcMG0qvvnqxeIaFuVwfD3xsOgPiukk5rlt60tDtOYR2Zrz5oVtVOH85AXDm7GzakJQytD85SOX9Gw+8zOqrhSDtQRs7H5GlmhXOrhcrVV
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(39510400006)(586017)(376014)(7416014)(261223233116899003)(34096008)(366016)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(7055299009)(38070700021)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?KzNpdlRYbXdxUkdjYlpvb0NtY0pYVFdrdTRqMHZUTFNwbnJTTWUyM3JGd3Vx?=
 =?utf-8?B?eXpoRElwRndHbDFSRFM5Um93amloalU4dlZiUzJyTkR2YVJFaXV1WkZjbGNH?=
 =?utf-8?B?dVFCQ3VZNTRhTG96aStQcWpDQ1pqbkxJRXBZMG9MMEtPNnR2UStDY0RCM3Zk?=
 =?utf-8?B?NHAxNkZHc1NGWUxuOVI3M29TUmQra2puQ3lycm1LbU1obVpjc0hNaE0xQUMz?=
 =?utf-8?B?Y09zbHk4TDdKQzJrZ3Y5cU51YkFLeUFSN0I1NW5nVE5ISHhEOXhYS05TNDdH?=
 =?utf-8?B?aUd5SndXL0xkckRTaFJyb0tIbmxndmpFNHZNY2MrZHgzL3FSdGJHQmNYdVMv?=
 =?utf-8?B?V3hIK09JbnFvcEpMQWUxMllUR3hwYnBvUGUwU3hBbjlsYkdmTTRHS2lNY3Zr?=
 =?utf-8?B?WmxJMjNTVTBTaXpxTm1RRFNubjhBTlF1b1IzazZicXNwMk50cXU0di8yUGEr?=
 =?utf-8?B?UkVxRkNzbG9qandaNFJMUmVkVTZ3dlVSK1Nja3VCV2dYVXZyaVdxM1JNL0dx?=
 =?utf-8?B?bFF0VXFIdGRqaVRuYUVjRWoxMk84ZkVMQTNuR1hnY2doL0tBaXJTaHoxUlVr?=
 =?utf-8?B?VUdMRXBwcncyNHVzQk5aS2hOdnlLMXVYRjNXaHBYdUlISE13OFZZL0k4TkZy?=
 =?utf-8?B?dlV2SzZ5RTFITjU4Wmw0bENLdDgxZjJFZENyZ05PUDZ5U3IyK3YwdE16NUlW?=
 =?utf-8?B?b0hDbVA5aUJGTWs2N3NBSDkyWUNCc25nY3R5aDVuK2o0SzRBNk5nSW1ZcHhW?=
 =?utf-8?B?aU5HWC9HZVBSbzR0MGt2OVdZa1RadXA0a3ZIT1VFVGFJYjN1YkRjZGExaUsw?=
 =?utf-8?B?aXZmSVpDL2NmTG5qWHFST3NsbnpHMk9IMi8rN0FNZmd2V0dWaFJXREc4WjVR?=
 =?utf-8?B?SHRBOVJIbWxyRkZ2OUpzb1JCcy9pbHJkaU1UYmZ4L0pSSGtsQ1dranBjck5Q?=
 =?utf-8?B?NElGNmN5Q3pNeEVXYndtY1hwYVIxY29GVHJ2cThHVmZyZlYvZkl0WjBHZEl0?=
 =?utf-8?B?dnVRTmNFSFVMSmluT1puRDlPTUJ4Ylh1WGtZbjhjNVBWVlhUUFY1MWVoMm10?=
 =?utf-8?B?bDI5STk5UXpqMldsSGY1VFlnTVpDYUdLMjFxbURpalZhOG1YZUV1bzQrSWFQ?=
 =?utf-8?B?ZXcxUS9hNXYwV2ZzSklXQldtTWtiSUFWSW9haUpFTTJKaVh5dU5SUXFmWXpN?=
 =?utf-8?B?TGYwUFp2bzM4WWwwRjJtRlRlcWtKOWxkb3JnNENnaVo4R01NODVyc0NYTy9j?=
 =?utf-8?B?aHI5ZzJiUVhMelVNWXB0clJmSU1OeDgyMGYwZWZlVDBiSWpyeGZTWlgyTmp6?=
 =?utf-8?B?T1FVdmJUN3Ewck54QXNaRnFSU0xLLzYwQTBOcXVKR1BxM3hmVG1EdVVuTWw5?=
 =?utf-8?B?eUlaOUU3QmdiNkJ6a1ZpMWV5UkJFQmxsY1drbS8ydWIzSytYalM0NEZHSGVL?=
 =?utf-8?B?TzNUQXIwRnltakdoc28zY21YUlI2aGR2eUhjK0R6NTRxdFRpZ3gxY2E1OWZZ?=
 =?utf-8?B?TE9mbnFDbjlHVVAwaHpBVDZlWEluRHRIR2E1K0orTGNuQkU0c0lNUDZpVmxK?=
 =?utf-8?B?WnAzSGE3aGtkZzdkRysrZW5QWC9EbWNzU0pLaC9LeldCS3lNN1JHdmJHdHp3?=
 =?utf-8?B?OW00TjhpeUxwdkt5TlN2RUtkcnp0NXAwbFQwc0k1UExaZ0twcmVabXZpU1E5?=
 =?utf-8?B?Ri9Hczc0RnJERSswUi9xWVU5M00vNlVzU2RUYUdUcnJ1MW81QzMzWUg3SXc0?=
 =?utf-8?B?SERrNUtaeVlDLzc1bjN3MnVZZUl3S1ZEQ3pxSmM2WEpSVk9GTjBiSlBFazJB?=
 =?utf-8?B?NmQ1YTdVUzllQzlvTGJoTC9kZ0wwOVhsUzVEckR1Z3JYaVNhUktYWFMzTEll?=
 =?utf-8?B?VFdXbm1WNSswRXdWT1o1QXdrQzdML2I4WkdGZlI3c1hqYjhHcFZzWTU0aHc5?=
 =?utf-8?B?SFhrS0Rxa2x5akYrL3RhM3laSDFldVAvT2Q2bVdGSlpDbDU1WW95RktpUHBN?=
 =?utf-8?B?aWJpVU9BaVFJUXdLOU5tZWRMbmpWQ0JKMm9lWGYzOEFTNXdoUmk5bnNNaTRk?=
 =?utf-8?B?WWtVNWprRGQzajdxOW9XU0preTI3a0x6REMyYnMzdzQwRGRHNURqQnZYZEdO?=
 =?utf-8?B?VThXN0VYRThadVZhR25pVUljRExuRmQ2YTgyd3cyU0NNa2pHRWpjUTByR2xr?=
 =?utf-8?B?c1ZDdE9Dem0zSGp0R2RBc2VscEQ2Y2lXZG5iTkFvNXRpTFlDMjFrbnJjbkND?=
 =?utf-8?B?dUxzbTJqcGRXbSszSUFrNzFzbmdTWnpjYmNHOVZ6MXBoeFU5Y0VIMnhzRW5k?=
 =?utf-8?Q?I4BOiHPhxrq6zYnYQq?=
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
X-OriginatorOrg: morkel.me
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB7696.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba112381-578e-44c7-f50f-08df67822b16
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 21:08:07.5104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: k8ZTJcee6FHSdb6gEbhMwK+41G28kybZvQcD5tOZvweAH4rw78TlNcO7DMNZit3F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7318

T24gVGh1LCBPY3QgMDgsIDIwMjYgYXQgMDQ6MzI6MzdQTSArMDIwMCwgSm9obiBDcmlzcGluIHdy
b3RlOgo+IFRoZSBzY29wZSBpcyBYR1MtUE9OLiBUaGUgbW9kZSBlbnVtIGtlZXBzIGdwb24gYW5k
IHhnLXBvbiBzbyB0aGF0IHRoZQo+IHVhcGkgb3JkZXIgc3RheXMgY2xlYW4gZm9yIGxhdGVyIGRy
aXZlcnMuIFRoZSBjb3JlIHJlZnVzZXMgYSBtb2RlIHRoYXQKPiB0aGUgZGV2aWNlIGRvZXMgbm90
IGxpc3QuCgpIaSBKb2huIEMKCkkgZ290IEctUE9OIHJ1bm5pbmcgb24gYSBRdWFudHVtIEZpYmVy
IFExMDAwSyAoQU43NTgxKSB3aXRoIE9wZW5XcnQKb24gNi4xOC55LCBteSBvd24gb3V0LW9mLXRy
ZWUgUE9OIE1BQyBkcml2ZXIgYW5kIGEgdXNlcnNwYWNlIE9NQ0kKZGFlbW9uLiBJdCBjb25uZWN0
cyB0byBteSBJU1AncyBDYWxpeCBFNyBPTFQgYW5kIHBhc3NlcyB0cmFmZmljLgoKSSBoYWQgc29t
ZSBHLVBPTiBwYXRjaGVzIHJlYWR5IG9uIHRvcCBvZiB2MSwgYnV0IEkgc2VlIHlvdSd2ZQphbHJl
YWR5IGNvdmVyZWQgbW9zdCBvZiB0aGVtIGluIHlvdXIgT3BlbldydCB0cmVlIFsxXS4KCllvdSBt
ZW50aW9uZWQgdGhhdCB0aGUgQU43NTgxIGRyaXZlciBkZXBlbmRzIG9uIHRoZSBQQ1Mgc2VyaWVz
LgpBcmUgeW91IHBsYW5uaW5nIHRvIHN1cHBvcnQgRy1QT04gb24gdGhlIEFONzU4MSBhcyB3ZWxs
PyBJcyB0aGVyZQphIGJyYW5jaCBJIGNvdWxkIHRlc3Qgb24gbXkgUTEwMDBLPwoKSSBoYXZlIGEg
d29ya2luZyBpbXBsZW1lbnRhdGlvbiBvZiB0aGUgRy45ODQuMyBhY3RpdmF0aW9uIHN0YXRlCm1h
Y2hpbmUsIFBMT0FNIGhhbmRsaW5nLCByYW5naW5nIGFuZCBHRU0gcG9ydCBhbmQgVC1DT05UIG1h
bmFnZW1lbnQKZm9yIHRoZSBBTjc1ODEuIEkgY2FuIGFkYXB0IHRoYXQgY29kZSB0byBuZXQvcG9u
IGlmIHlvdSBoYXZlbid0CmFscmVhZHkgY292ZXJlZCB0aGUgRy1QT04gc2lkZSBvZiB0aGUgZHJp
dmVyLgoKSSBoYXZlIGEgY2FwdHVyZSBvZiBteSBJU1AncyBPTFQgcHJvdmlzaW9uaW5nIHRoZSBR
MTAwMEsgd2l0aCBteQpleGlzdGluZyBPTUNJIGRhZW1vbi4gV2hlbiByZXBsYXllZCBvbiBteSBs
YXB0b3Agd2l0aCBvbHQtc2ltIGluCkctUE9OIG1vZGUsIGFsbCAzMiBHZXQsIFNldCBhbmQgQ3Jl
YXRlIHJlcXVlc3RzIHdlcmUgYWNjZXB0ZWQgYnkKb21jaWQgWzJdLiBUaGUgT0xUIG1heSBzZW5k
IGRpZmZlcmVudCByZXF1ZXN0cyB3aGVuIGl0IHNlZXMgb21jaWQncwpNSUIuIEkgaGF2ZW4ndCBy
dW4gb21jaWQgb3IgbmV0L3BvbiBvbiB0aGUgYm9hcmQgeWV0LgoKVHdvIHRoaW5ncyBjYW1lIHVw
OgoKMS8gU3Bhbm5pbmcgdHJlZQoKTXkgSVNQJ3MgT0xUIGVuYWJsZXMgc3Bhbm5pbmcgdHJlZSBp
biB0aGUgTUFDIGJyaWRnZSBzZXJ2aWNlCnByb2ZpbGUgYnV0IHNldHMgdGhlIHBvcnQgc3Bhbm5p
bmcgdHJlZSBpbmQgdG8gMCBvbiBib3RoIHBvcnRzLgpvbWNpZCdzIG1vZGVsIGVuYWJsZXMgc3Bh
bm5pbmcgdHJlZSBvbiB0aGUgYnJpZGdlLgoKSSBzZWUgdGhlIHJlYXNvbmluZyBpbiBjYjg3OTAw
YWQzNTkuIEcuOTg4IGNsYXVzZSA5LjMuNCBkZXNjcmliZXMKdGhlIHBvcnQgc3Bhbm5pbmcgdHJl
ZSBpbmQgaW4gdGVybXMgb2YgdG9wb2xvZ3kgY2hhbmdlIGRldGVjdGlvbi4KSG93ZXZlciwgdGhl
IG5vdGUgb24gKFIpU3RwX29mZiBpbiBjbGF1c2UgOS4zLjUgc2F5cyB0aGF0IHNldHRpbmcKaXQg
dG8gZmFsc2UgZGlzYWJsZXMgc3Bhbm5pbmcgdHJlZSBvbiB0aGF0IHBvcnQuCgpXb3VsZCBpdCBt
YWtlIHNlbnNlIHRvIGxlYXZlIHNwYW5uaW5nIHRyZWUgb2ZmIHdoZW4gdGhlIGluZCBpcyAwCm9u
IGV2ZXJ5IHBvcnQ/IEknbSBjb25jZXJuZWQgYWJvdXQgc2VuZGluZyBCUERVcyB0b3dhcmRzIHRo
ZSBPTFQsCmFsdGhvdWdoIEkgaGF2ZW4ndCBjaGVja2VkIHdoZXRoZXIgdGhleSdkIHJlYWNoIGl0
LgoKMi8gRmxvdyBvZmZsb2FkCgpNeSBJU1AncyBPTFQgcHJvdmlzaW9ucyBhIGJyaWRnZSB3aXRo
IGFuIDgwMi4xcCBtYXBwZXIgb24gb25lIHBvcnQKYW5kIHRoZSBFdGhlcm5ldCBVTkkgb24gdGhl
IG90aGVyLiBvbWNpZCBtYXJrcyB0aGUgR0VNIHBvcnQKbm9fb2ZmbG9hZCBldmVuIHdpdGggdGhl
IFZMQU4gZmlsdGVyIHJlbW92ZWQuIEFyZSB5b3UgcGxhbm5pbmcgdG8Kc3VwcG9ydCBmbG93IG9m
ZmxvYWQgZm9yIHRoaXMgY2FzZT8KCkpvaG4gTQoKWzFdIGh0dHBzOi8vZ2l0aHViLmNvbS9ibG9n
aWMvZWNvbmV0LW9wZW53cnQKWzJdIGh0dHBzOi8vZ2l0aHViLmNvbS9ibG9naWMvb21jaWQsIGF0
IGExYjIyMjljOTM5Nwo=
