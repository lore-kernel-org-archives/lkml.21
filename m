Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987113;
	b=oiH6hhH+k5TOHhbk3h4r6PqJ4CTY/wOQzLhXvdL7zQCvaABelvht0DrG0T2CjPCR6WFi
	 QNuaZnH7UhwCXXayjrOHBJPMiY4lz6GbKTHnZKXPRurrxdktxy6SFszLGwrtsL2687b4t
	 XgDnjPa8a9c1U6vIFq/70BjxAZM5BUtADUsdb4HSsLl4J7kb+D8ddNYTiD7C+ymTQUNOX
	 YsbNCLSW1GodsdOY+CD8/pvNWAa0ZvsrBQ/jEre0+F0sQZkRpBJp3Ll4G6An0M4E6B12x
	 5bn375ufFW11tHfSu+zZ02z9JesrS8z+G9qSMTIpuGROenzMCJrvWJ6zcnpqMiwcD1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987113;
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
	bh=iY6MeW/lLXsEyNx1z7iUnZAu5i+oSwrQw7+gGGu08Ko=;
	b=lbmij6XOThHHPIUyXKNWpJPdg2UT9FIiamQE0I27oItlWpibuavbSs3lAsVZpSrb9aoX
	 yuPdAHzzqx7LCDOupJR1VCJofyg0GtMars/PwrIxHLLPPw/wM6NhyQJTwRED5wCtZLLvz
	 Oi9sDSZPN6lFU9MbtW84y6F0IM160Kr4diTyIaHhPBead0Nd0/gFp7KKn/3Ning4CF5cI
	 UdKpSqBAQtkKV3p+nMyFq4ESQ8EboqJAi8VkMrwaNN1AdNZZAvcxECVm3pJyREnhTX5MU
	 aBJY27fIz3JHFs3BsJzuBVKsVtMabUB3HTf45UZXjBEv75P9pVGwQgAXkb8l1uPF3VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=lkOqhJkW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.37
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013037.outbound.protection.outlook.com [40.93.201.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB54606A31A;
	Wed, 23 Dec 2026 00:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=lkOqhJkW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XEGqlY7gwuAoJX8waXxWIC0qFxwXnard37PtmwqXW2ccceWTJ+w5HW4Y+t81PFH/mxe+vKvq+GsVvKiWlOFbaeFphR1OgHNNkd81mxiTzUsUfsoZ3zgVJ1eqA/0uis5LFbexD4HVpji5aED2N/tHqFNJeT4ki0Pfe2yAAKdRla1ie7wIX2pehbpBc0saPj5SqTh5Cy/rsVvzzykKEwELVmNLOlxcliDkC70M8JfreEO6sRCTgSHZueuvE95I4YI+JYXV0lcn4TjJv7zeV3tC5LpBvuNSP+za4lhfGN1uFDhgX/g18FHmMsfFBJr/byLzT9aw9MXLqF053ZDnrlNMew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iY6MeW/lLXsEyNx1z7iUnZAu5i+oSwrQw7+gGGu08Ko=;
 b=QCmGRXPbSNn9+wZgz8UERYeWJRnuDEPmkWiC60YDfH+8yOZsOrIg1/rtu9mzQao1u9maVvG8L7wPdtNHQ/EFN4NDz71s3kZm9IHCeybY70Ij/Z7qA2BybXq1aFNav7pNxYCkay7yrqYodu/c3gnHNxynrUyB/j3FpUYfg3ZST69QR0dOmWLIiAHsuPoxp8HyCBAQWvgr/G7YKUOm1NhuZgnRqOugz9mthgtp99aejhVMH/MKEPzWN1FcjV5cxaAL6156RqgJtoNqrZp5pNqyKa63kH4KGtnPUSd+yrfJ1NUpq9wgaqShkSfmDyz/oGOvZQHoHPBa0tGCC2DNuAYflQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iY6MeW/lLXsEyNx1z7iUnZAu5i+oSwrQw7+gGGu08Ko=;
 b=lkOqhJkWX+xLaSCJxq+n9K9K+6ROPtPK7eKuNlWBFCEhpOKxFlRhEewJrn1sxwC2433RIoNQBe0T+4YMBUgK8G4ihvtFiOGtnLm2F3tJ1kuGPDsQlsVkCNPHexEQ8/bh1qYLYF96xdcxg9eGX9n5us4sRandMpKjgieLm9j0O9M7S+Nsfe8nev0UH4P9mdlcJ6NRd6dr77pd+1AqlgJR0TV3cq6vxD1cClDyFbVsJLApXpgacDBmaUK0CCbh0FAiNc/i8Ds3unSAT4nS+w9oGeXlvLr+ryTUuVeJAgLhKPNxhS97FjBiKUY66CBR8YAkCMkwfzX7+6S8ruGwAsQNpA==
Received: from DM3PR11MB8736.namprd11.prod.outlook.com (2603:10b6:0:47::9) by
 IA0PR11MB7912.namprd11.prod.outlook.com (2603:10b6:208:3dd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 00:51:47 +0000
Received: from DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9]) by DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 00:51:46 +0000
From: <Tristram.Ha@microchip.com>
To: <maxime.chevallier@bootlin.com>, <andrew@lunn.ch>, <nb@tipi-net.de>
CC: <theo.lebrun@bootlin.com>, <Conor.Dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Thread-Topic: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Thread-Index: AQHdiRo+INLA8p3KJUaCR/pn1i5qgrdYmcmAgAB0DACAEMyVMA==
Date: Wed, 23 Dec 2026 00:51:46 +0000
Message-ID:
 <DM3PR11MB87361ACF63C141B48495C461EC27A@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
 <27ec1d88-276f-4659-a180-093e1098b5de@bootlin.com>
In-Reply-To: <27ec1d88-276f-4659-a180-093e1098b5de@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PR11MB8736:EE_|IA0PR11MB7912:EE_
x-ms-office365-filtering-correlation-id: 6beb8cf5-8276-4061-41e7-08df608eebd1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|56012099006|11063799006|6133799003|38070700021|22082099003|18002099003|261021135927099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 z6441pFnleTbBUXnldc0PI0Sb26xFiekTvucpqOqw+TxqSVPMDzY+0ybRRJTq7UYf11rp5ZtCITMdjsVO08ddTP128gAxNdcNKeURIRyR04uq0RZUbepts+r/6Go+k23DsW6JnyNyLQTWeLMdB2B4+JTCcB25z183GezpZ5BXAVgWMzaT1QVkHc+sDf7AAVFeOdYOov+ojGxnMoR7+eWkXBgeiZBXd8nT0GVRN2h90WxRZu+EI9t0nrUiO0xhqEXe+qEt2eckdNHG7rx0xgzz7GHkmzSyRyiCUBtW8q4/V95ws4nnFZQBRuRsq3cxqIar4Aip0pYDHZ9RkuC+gGkxJSq6Ee1zWmosrqsSbjf0h9vivMWxOTwthBL/WuHlhKJ/ofR/9j/pRLO2t4rlQo5rD3Mq0ehmZH7qWhdjJjqMYPidpujl1mJmbzDk8+zA4CC2wQqJUBiuJ1iuwzW9tHnsFASZNyYAYZgiIjqQu8jNjT7ooAQUevcF4hC0LKE8JXOgE+JT9zZu/qW3hWJDEsCdUQIDAXjAHGIrCmhhUYfpWKocorpEnEe/yQZaXG8e+eec5ttKvgDtBo34Mrixf69eUDlt8kyUwu6KybWDbvirZg7zDD6PbwiJdK5oBf0dYkSsiHJRlZdCwDachhGvmK2T8WCJOQdJvnITCUJhRUy5oU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PR11MB8736.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(56012099006)(11063799006)(6133799003)(38070700021)(22082099003)(18002099003)(261021135927099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VFdML3hBQ0JOTWJrWXdNL3dtaDhpcXQ3aUZaYy9paFJIbGNSb2luTzhHTlU4?=
 =?utf-8?B?ZmxuYlFRVUprUTIwbUlDa2l0OGhyTHU4N2Y4d0c1TTI0eU5FdHFXTCtNVDFY?=
 =?utf-8?B?R09GUzBndVZFODVlc2ZsbWJ1RERPVTVpUWVGbTRxVkdsSlNpSlRjVjBMMUo5?=
 =?utf-8?B?VnZVSFFVeFZpRXRldVk5T3h0a3FsSmpremVMZGU3RzRmeC9PMFVzVHN5dEo5?=
 =?utf-8?B?dUVIZjFBeEtnOXg0dFBaZjE3R05nR3RjWjBJc01mdVUwM2ZPVDBQME85YkRP?=
 =?utf-8?B?aWp6Yi9vRVZiRytDMFlBY1BnNHdOOVRvZHRVRVpEVVZZY3RQdHpzazJBdXdp?=
 =?utf-8?B?TXY3ZTlHR1hDNENXbSt4MEtvam1ZZ2w4Q2JWSkdDSDdpV0t1UmRiRmFQLzRl?=
 =?utf-8?B?TTdraUhTU0VUajEwZnZyQ3FkYU1OdldsTFI1UG0zZFI2TnR5eVowL2o3N3ZY?=
 =?utf-8?B?WnlsZEczT3hMQnRZT1hva0ZlcUhzYkorUzhvME5hMmxrdXlEQkw4dG50Zllu?=
 =?utf-8?B?dUk2dGRCNFN1M0lZY0VtVHRPNzJjYzVRUHJHVkN2TEwwdGxEbStMQmlXN0VJ?=
 =?utf-8?B?K3VpcDVzTVlrR3VJTDc5RXpjQTBvWUVtMEhpRVNFbnBUeGRMdnBkdUh3VHND?=
 =?utf-8?B?cHdNNVpTSkY2cjVTeFNzeE51bndQSDFoMXlHQVQ5L3FyT2dHanl2VzlhQy9C?=
 =?utf-8?B?a3NLdDFPUUxoQUQ3V1AvMWQ3ZnlycGYvcTV4bFBKN1FGcElzQnBlUDRFV1M1?=
 =?utf-8?B?UWRGMktSaS9kdUVBK1JXZlcrbUNHV2xuNWxNS1BUN1Vyd1QvMS82TXIrK3lr?=
 =?utf-8?B?SVJaQnlYdmVtMm1PN0FMMDh6bytXUWZqSFUvYnE2Vi9IVk5mMUczakFQUEo5?=
 =?utf-8?B?dEorbHdNZUZGNjlFZ2xjUzFwdVpQSWdnc21GeDBpOXllVmdoWEF6Nit6T291?=
 =?utf-8?B?eTREQWNZZXNhR0EwbGo3YWF4Uk9FVVJDY0ovMEhNam9xcUttZ1hBV25PMXky?=
 =?utf-8?B?MXhxS0JoaDRnN2NWQW1OQld2b3VudnVtRUpISnp0ZjBuelNYSWNic1kwZjln?=
 =?utf-8?B?ODlUdlZIalY2eEowTVVRblFZazh5aVJ4TlV1T0ZrNnV5RGEwazcyTmxjQW1R?=
 =?utf-8?B?bStWbkpkM043M0lsTFNRS2JwOHVEejZzck04ak1SUkxIQlJ1a3V1MWdLMTM5?=
 =?utf-8?B?TXdQNTNhZERRNmIrNG9ZeUN2KzB2bmdFV2pYZFE3Uy9RYzdKRmtMb0s2Tlll?=
 =?utf-8?B?QmMvUU5lRVhwekFvUWpxOUNNbURuc2NJN0dnSVd5UXo0WFlKblFPM2RVRU9P?=
 =?utf-8?B?d3c4N3ZCZGt6eXdlT3drRFpJS2hiVEwyRmtPeEtZL1VtQ1lTZ2VVMjRhTGcw?=
 =?utf-8?B?VVIwaU4rWUZYOEtsOWtxR3JTQ096elVRdjJFSjZ1V09kVnd2R2EzSG5tQkhF?=
 =?utf-8?B?ZzJzNU5ETURsTzkzaG8wTi9KQWVTdjNONHNZZ09jUENrcHMyME9mOHkvaHBW?=
 =?utf-8?B?ZldXN2tsSjgzcmlPai9ISk5TRW1nTVNaY2NwbEU2MmV5K2hkK1dzamFZT2Rz?=
 =?utf-8?B?Y0pJNkZTeEgwZHIxNVFuU3Zxamp2UW1KdlJlUWNpN2lQaThPUTA5Tm1lcEEz?=
 =?utf-8?B?aTJqdjdhL0xmUWhFaUdNSUhualJYNWdTNFdjQWE2b0NwbVdHMTJjakdkS1lH?=
 =?utf-8?B?TFdwVnpJMDBhRmFqNU5tL3FRRVVJcUMwWWN3WDdtTjVhRzJ1M1dwa1N5dVM0?=
 =?utf-8?B?TllVczIxdkdzSHdHblBMTG9EVnpGVndSMVowbkZFZVFBS092RFE2bUEycmN4?=
 =?utf-8?B?WW9saVB0TndCN2FQWHVGeEpSRmoza2F3QWxZSUlLTmdwQmRaUWJJZlNJdGxp?=
 =?utf-8?B?RHBHUVhiQkhnZzNLNHdPVlNpWVVGVXZCRy9WZjRPZXFBMVdjaFQxWFd4aVpv?=
 =?utf-8?B?S2xTMWFpc0FqVTFRcHBYbnh0SWlEMGRpNnhuRnMyTnlidGRzS0taeExnUzlw?=
 =?utf-8?B?TUErbFJSd3FscFlYVkxwRmQ3NENoeHJ0cFp4cFN1N1o1Q1ArMW1UcDkxNzhH?=
 =?utf-8?B?OEg5Y3AwUWpmdi8vVk53T1dLTU15WmZjVEhjNTlUaXNVZHkwTEoxMXl3N1dM?=
 =?utf-8?B?cnVna3VCNkU4SUpQMGV5T29kWWxjai9jTi93dW0xcE1qS1ZjZktoYXZoaTRl?=
 =?utf-8?B?V2dZcGU5cm1uVjJ6QStadFEyaUF6b3VPVTl2UnJSOHpwUitZandQeVFzZWZv?=
 =?utf-8?B?WjBaRER6SGd3c0p5aWtjaFNRdFhIM1RCbkM5U2FhUXJXcDJXdTl3dFRyaUdE?=
 =?utf-8?B?SlNTazRnODlsVzFtTkNxTmRSdkFZT29MM0NDSHRYcnBFZEh0NG8rdz09?=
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PR11MB8736.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6beb8cf5-8276-4061-41e7-08df608eebd1
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 00:51:46.7600
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /i8PzO0sPfT2raILOG+69O4L6mJV02hoUssrQz04Ib1DvzqUe5H7Vhwm48H5CbgiXSFlWvNL9esZTB1Ups6HnDxG5TF/Ruo4jmGGOAwTKPE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7912

PiBTdWJqZWN0OiBSZTogW1BBVENIIG5ldF0gbmV0OiBtYWNiOiBGaXggTUFDIHBoeWxpbmsgY2Fw
YWJpbGl0aWVzIHNvIHRoYXQgaXQgY2FuDQo+IGFjdGl2YXRlIHJ4IGZsb3cgY29udHJvbA0KPiAN
Cj4gRVhURVJOQUwgRU1BSUw6IERvIG5vdCBjbGljayBsaW5rcyBvciBvcGVuIGF0dGFjaG1lbnRz
IHVubGVzcyB5b3Uga25vdyB0aGUNCj4gY29udGVudCBpcyBzYWZlDQo+IA0KPiBPbiAxMi8xMi8y
NiAwMjoxMywgQW5kcmV3IEx1bm4gd3JvdGU6DQo+ID4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQg
MDY6NTA6NDdQTSAtMDgwMCwgVHJpc3RyYW0uSGFAbWljcm9jaGlwLmNvbQ0KPiB3cm90ZToNCj4g
Pj4gRnJvbTogVHJpc3RyYW0gSGEgPHRyaXN0cmFtLmhhQG1pY3JvY2hpcC5jb20+DQo+ID4+DQo+
ID4+IE1BQyBjYW5ub3Qgc2VuZCBQQVVTRSBmcmFtZXMgYnV0IGNhbiBoYW5kbGUgcmVjZWl2aW5n
IFBBVVNFIGZyYW1lcyB3aGVuDQo+ID4+IFBBRSBmdW5jdGlvbiBiaXQgaXMgZW5hYmxlZC4NCj4g
Pg0KPiA+IE1heGltZSBoYXMgZHVnIGludG8gcGF1c2UgcmVjZW50bHksIHNvIGkgd2lsbCBsZXQg
TWF4aW1lIGNvcnJlY3QgbWUgaWYNCj4gPiBpJ20gd3JvbmcuDQo+ID4NCj4gPiBhc3ltbWV0cmlj
IHBhdXNlIGFsbG93cyB0aGUgUnggYW5kIHRoZSBUeCBwYXRoIHRvIHRoZSBjb25maWd1cmVkDQo+
ID4gaW5kZXBlbmRlbnRseS4gU3ltbWV0cmljIHBhdXNlIGhhcyB0aGUgUnggYW5kIHRoZSBUeCBw
YXRoIGNvbmZpZ3VyZWQNCj4gPiB0aGUgc2FtZS4NCj4gPg0KPiA+PiBJIHRoaW5rIHRoZSBjYXBh
YmlsaXRpZXMgd29yayBsaWtlIFBIWSBhZHZlcnRpc2VtZW50LiAgSnVzdCBhc3ltbWV0cmljDQo+
ID4+IHBhdXNlIG1lYW5zIHRoZSBNQUMgb25seSBzZW5kcyBQQVVTRS4gIEhhdmluZyBib3RoIHN5
bW1ldHJpYyBwYXVzZSBhbmQNCj4gPj4gYXN5bW1ldHJpYyBwYXVzZSBtZWFucyB0aGUgTUFDIG9u
bHkgcmVjZWl2ZXMgUEFVU0UuICBJdCBjYW4gc2VuZCBQQVVTRQ0KPiA+PiBidXQgaXQgd29uJ3Qu
DQo+ID4NCj4gPiBJIHdvdWxkIHNheSB5b3UgYXJlIHdyb25nIGhlcmUuIFdoYXQgeW91IG5lZWQg
aXMgaW5kZXBlbmRlbnQNCj4gPiBjb25maWd1cmF0aW9uIG9mIFJ4IGFuZCBUeC4gVGhhdCBtZWFu
cyBhc3ltbWV0cmljIHBhdXNlLg0KPiA+DQo+ID4gUGx1cyB5b3UgbmVlZCB0byByZXR1cm4gLUVP
UE5PVFNVUFAgd2hlbiB0aGUgdXNlciB0cmllcyB0byBlbmFibGUNCj4gPiBwYXVzZSBvbiBUeCwg
c2luY2UgeW91ciBoYXJkd2FyZSBkb2VzIG5vdCBzdXBwb3J0IHRoYXQuIEFzIGZhciBhcyBpDQo+
ID4gdW5kZXJzdGFuZCBwaHlsaW5rLCB5b3UgY2Fubm90IGV4cHJlc3MgdGhpcyB1c2luZyBjYXBh
YmlsaXRpZXMuIFlvdQ0KPiA+IG5lZWQgdGhlIG1hY2Igc2V0X3BhdXNlcGFyYW0gZnVuY3Rpb24g
dG8gZW5mb3JjZSB0aGlzLg0KPiANCj4gWWVzIGluZGVlZCwgdGhlcmUncyBubyBjdXJyZW50IHdh
eSB3aXRoIHBoeWxpbmsgdG8gZXhwcmVzcyB0aGluZ3MgbGlrZQ0KPiAiSSBjYW4gZG8gUlggcGF1
c2UgYnV0IG5vdCBUWCIuIEZ1cnRoZXIgdGhhbiB0aGF0LCBwaHlsaW5rIHNheXMgOg0KPiANCj4g
ICogSWYgeW91IHNldCBNQUNfQVNZTV9QQVVTRSwgdGhlIHVzZXIgbWF5IHJlcXVlc3QgYW55IGNv
bWJpbmF0aW9uIG9mDQo+ICAqIHR4X3BhdXNlIGFuZCByeF9wYXVzZS4gWW91IGRvIG5vdCBoYXZl
IHRvIHN1cHBvcnQgdGhlc2UNCj4gICogY29tYmluYXRpb25zLg0KPiAgKg0KPiAgKiBIb3dldmVy
LCB5b3Ugc2hvdWxkIHN1cHBvcnQgY29tYmluYXRpb25zIG9mIHR4X3BhdXNlIGFuZCByeF9wYXVz
ZQ0KPiAgKiB3aGljaCBtaWdodCBiZSB0aGUgcmVzdWx0IG9mIGF1dG9uZWdvdGF0aW9uLiBGb3Ig
ZXhhbXBsZSwgZG9uJ3Qgc2V0DQo+ICAqIE1BQ19TWU1fUEFVU0UgdW5sZXNzIHlvdXIgZGV2aWNl
IGNhbiBzdXBwb3J0IHR4X3BhdXNlIGFuZCByeF9wYXVzZQ0KPiAgKiBhdCB0aGUgc2FtZSB0aW1l
Lg0KPiANCj4gKFRoaXMgaXMgaGVyZTogWzFdKSBUaGlzIGdvZXMgZnVydGhlciBpbiBBbmRyZXcn
cyBkaXJlY3Rpb24uDQo+IA0KPiBbMV06IGh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4
L3Y3LjMvc291cmNlL2luY2x1ZGUvbGludXgvcGh5bGluay5oI0w2OQ0KPiANCj4gVG8gbWUgdGhl
IGJlc3QgY291cnNlIG9mIGFjdGlvbiBpcyB0dSBhY3R1YWxseSBpbXBsZW1lbnQgVFggcGF1c2Ug
b24gbWFjYiwNCj4gTmljb2xhaSBzdWdnZXN0IHRoaXMgaXMgY291bGQgYmUgZG9hYmxlLg0KDQpJ
IHRob3VnaHQgdGhlIGxvZ2ljIG9mIHN5bW1ldHJpYyBwYXVzZSBhbmQgYXN5bW1ldHJpYyBwYXVz
ZSBoYW5kbGluZyBpbg0KUEhZIGFkdmVydGlzZW1lbnQgd2FzIHdlbGwgdW5kZXJzdG9vZCwgc28g
bXkgY29tbWl0IGNvbW1lbnQganVzdCBtZW50aW9uZWQNCnRoYXQuICBUaGUgaXNzdWUgaXMgYWN0
dWFsbHkgcXVpdGUgc2ltcGxlLCBzbyBJIHJhbiB0aGUgdGVzdCBhZ2FpbiB0bw0KdmVyaWZ5IHRo
ZSBleGVjdXRpb24uICBJIGNyZWF0ZWQgYSBmaXhlZCBsaW5rIHdpdGggZGlmZmVyZW50DQphZHZl
cnRpc2VtZW50cyBpbiB0aGUgZGV2aWNlIHRyZWUgYW5kIHRoZW4gY2hhbmdlZCB0aGUgbWFjX2Nh
cGFiaWxpdGllcyBpbg0KdGhlIGRyaXZlciB0byB2aWV3IHRoZSByZXN1bHRzLg0KDQpkcml2ZXIg
ICAgICAgICAgICAgICAgICBmaXhlZC1saW5rICAgICAgICAgICAgIGxpbmsgdXAgbWVzc2FnZQ0K
TUFDX1NZTV9QQVVTRSAgICAgICAgICAgcGF1c2UgICAgICAgICAgICAgICAgICBmbG93IGNvbnRy
b2wgcngvdHgNCiAgICAgICAgICAgICAgICAgICAgICAgIHBhdXNlLCBhc3ltLXBhdXNlICAgICAg
ZmxvdyBjb250cm9sIHJ4L3R4DQogICAgICAgICAgICAgICAgICAgICAgICBhc3ltLXBhdXNlICAg
ICAgICAgICAgIGZsb3cgY29udHJvbCBvZmYNCg0KTUFDX0FTWU1fUEFVU0UgICAgICAgICAgcGF1
c2UgICAgICAgICAgICAgICAgICBmbG93IGNvbnRyb2wgb2ZmDQogICAgICAgICAgICAgICAgICAg
ICAgICBwYXVzZSwgYXN5bS1wYXVzZSAgICAgIGZsb3cgY29udHJvbCB0eA0KICAgICAgICAgICAg
ICAgICAgICAgICAgYXN5bS1wYXVzZSAgICAgICAgICAgICBmbG93IGNvbnRyb2wgb2ZmDQoNCk1B
Q19BU1lNX1BBVVNFIHwgICAgICAgIHBhdXNlICAgICAgICAgICAgICAgICAgZmxvdyBjb250cm9s
IHJ4L3R4DQpNQUNfU1lNX1BBVVNFICAgICAgICAgICBwYXVzZSwgYXN5bS1wYXVzZSAgICAgIGZs
b3cgY29udHJvbCByeC90eA0KICAgICAgICAgICAgICAgICAgICAgICAgYXN5bS1wYXVzZSAgICAg
ICAgICAgICBmbG93IGNvbnRyb2wgcngNCg0KQXMgdGhlIGRyaXZlciBkb2VzIG5vdCBoYW5kbGUg
dHhfcGF1c2UsIHNvIHRoZSBjb3JyZWN0IG1hY19jYXBhYmlsaXRpZXMgaXMNCk1BQ19BU1lNX1BB
VVNFIHwgTUFDX1NZTV9QQVVTRS4gIEp1c3QgdXNpbmcgTUFDX0FTWU1fUEFVU0Ugd2lsbCBjYXVz
ZSB0aGUNCmZsb3cgY29udHJvbCB0byBiZSBvZmYgaW4gbW9zdCBzaXR1YXRpb25zLCBhbmQgd2hl
biB0eF9wYXVzZSBpcyB0dXJuZWQgb24NCnRoZSBkcml2ZXIgZG9lcyBub3QgZG8gYW55dGhpbmcu
DQoNCkFzIHdoZXRoZXIgdGhlIGhhcmR3YXJlIGNhbiBoYW5kbGUgdHhfcGF1c2UgSSBsb29rZWQg
YXQgdGhlIGRhdGFzaGVldCBmb3INClNBTUE1RDMgd2hpY2ggaXMgdGhlIENhZGVuY2UgdmVyc2lv
biBJIHVzZS4gIEl0IGhhcyAyIE1BQ3MuICBJdCBzZWVtcyB0aGUNCkVNQUMgb25lIGNhbiBvbmx5
IGhhbmRsZSBSWCB3aGlsZSB0aGUgR01BQyBvbmUgY2FuIGhhbmRsZSBib3RoLiAgQnV0IHRoZQ0K
ZHJpdmVyIG5ldmVyIGltcGxlbWVudGVkIFRYIGZsb3cgY29udHJvbCBhZnRlciBhbGwgdGhlc2Ug
eWVhcnMgd2hlcmUgb3RoZXINCnZlcnNpb25zIHNob3VsZCBoYXZlIHRoYXQgZnVuY3Rpb24uDQoN
CkFnYWluIHRoaXMgZml4IGlzIG9ubHkgZm9yIGVuYWJsaW5nIHJ4X3BhdXNlIHNvIHRoYXQgdGhl
IGZsb3cgY29udHJvbA0KaGFyZHdhcmUgZnVuY3Rpb24gY2FuIGJlIHR1cm5lZCBvbi4NCg0K
