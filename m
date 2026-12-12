Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797048302;
	b=otn1Bm2n1ZdTAAPDXRUoea74BjNOH6ZxQlm0SIOteiXfoHBOL0EKU1UCIEwe5HveaQb2
	 M+BcDWO/OWwcj3b+jf3y6WHq4jEHfQdeTCfDagUhYZC7Z7EcuYFOZ/+Kn0VnICeLB7g6v
	 uWMtl6MB2IsQh7JSIGLOZQheFO5f48hTn/CPo7KtRUtVn3xBbLDwu6TQueICRGjXy36oA
	 ISdpB7Eluv4ny88eYjj1Fku5LRDkbZorydX4hoQ0JE8poS6T3SFOSV1bCFLCP17n3I3Pq
	 pbb08KrWrMnLEszEOY9zj0M33nKh9RTCk+URPwevBk1qS4Uj3K84mZlr6uT58CBNF4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048302;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=APPr1ruVf5hROpd8WTaYIkjkODp4Vy0IAhXySiQ9yF4=;
	b=4bC3u/zR6gvHe4y5iZIjP9dAHJs+b/JEu5pL58B1bk6pv0LT2ljLvnp4R9Rh+ajtkD0z
	 oLPznHRT2BQbnQJVN1m8YX2p39Vcl1iKD8dqYEHQTk4Gr83TVRAH6Spplvy7x0pAH9KNP
	 pzLgo+Y3BtzfNXU8Zpnhk0FXyf76JDNZVSajAq8+zNeFqFn7YNtZK4JM44HsJFbY3V6E+
	 sy0RSz+CeefNBzsBYB5CGK+IAdIYD60iULn/qS8aPRLnkgtmGdNTj63KHdTLP8h/FP5cU
	 nIe5PJs8pVzxWrIcU3IkY55sKt2md4gFNEtgqyQnZ3NH2C9oxwfHjbOzykzr2UrH5dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PQgEhKjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.92
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010092.outbound.protection.outlook.com [52.103.10.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA2E606A31A;
	Sat, 12 Dec 2026 04:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PQgEhKjC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YGM23MwP3YGNPaLXqtb/qnsQDvQmvOTcqxBLQXdumNDXPtUOvFrobsff68QaFNUfNGM9KAcoXHa02GNwYud0yoZqVdl+Uq/qL36AEuIzXWieejE1V+Wg4EmCMV5+obw2kCz2LN9/tMf5I5DQBnFh6I/ofiv1jhE4GEXo2VA7rOcskAH+h7y+E26xFdT17HWqWIJ7nOtVHtlCWjB6+txBtVOvj4CPeOwlV3B6KiIQEQqf7aFS/SqutqzSIK1STmDMyHGjziJ93pxfTgDX6ohXh31oHmlxx+zX9S5VYfAV7dNaVEA91LT8oWgJGLE8JtRN1jBEGsmGE1aGb4U3ZMyGWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=APPr1ruVf5hROpd8WTaYIkjkODp4Vy0IAhXySiQ9yF4=;
 b=k75eB5D05r+cJyA2LVGsxg3VCDKxfI1kDzWJ+K4U1DFEUimlvobC2z/JlUFBB6sJag6EBAd64euYcF2BzAdUslGlWoytZlE8YOszxN91f+qUpdZgQ8cmqlTC2YW49AaUDadwn1sGQS2N5pEeJxioM50zWJeycSmHyKt11+OAEUT88ivACtSRb/BjE5OU54SNNJqOylFpTjbetEn3RmBFQ07R6+Ox16rJq6sy06urItBPidw39rc/fvu2qrUMSlImwrN+eGjGeixe2hZD+h46aqeIfoklAPSGbSZT3B32yeVwMS4NpfS6++Uxyskhs87UTdhAPKma+g3Zn01vv4YNMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=APPr1ruVf5hROpd8WTaYIkjkODp4Vy0IAhXySiQ9yF4=;
 b=PQgEhKjCU1/bIt77ARJWl8pyF4SbcTcxn5LQOlWKrTbSF9+yvmaVb9V0fhMKZkJm9bcVHeF1Su47FhzcoUU8bt6Ar+GWa5ibiXFfa7dOTap5VvdazlWfYCUxataartGNdUnugsGvkCvrjbcF9xJfQvN0F4Q0j1JEEjYgCF7bNZEqTx0IhEqCNElefM4HTv32If2y6hXkCxbHyaMmumm2e9EUzRvV5z9fTO/BdhU0kgpUEv3NHXHPMZ688EXfucfWmrWFzyScVDa5naQzr1B6YfJHhkmhfWAM13odkjuCZ4CimI2zrR6Vp4uvVf1gCSGhVB5noeu55MATTWprLfZmUA==
Received: from BL0PR20MB2132.namprd20.prod.outlook.com (2603:10b6:207:47::28)
 by DS2PR20MB995380.namprd20.prod.outlook.com (2603:10b6:8:336::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 04:05:00 +0000
Received: from BL0PR20MB2132.namprd20.prod.outlook.com
 ([fe80::255d:d843:3f65:a0d7]) by BL0PR20MB2132.namprd20.prod.outlook.com
 ([fe80::255d:d843:3f65:a0d7%6]) with mapi id 15.21.0709.014; Sat, 12 Dec 2026
 04:05:00 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "theo.lebrun@bootlin.com" <theo.lebrun@bootlin.com>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net v2] net: macb: check pdev->dev for wakeup around PHY PM
Thread-Topic: [PATCH net v2] net: macb: check pdev->dev for wakeup around PHY
 PM
Thread-Index: AQHdie26Y4mcI7/XUku4NRvHRyNEHA==
Date: Sat, 12 Dec 2026 04:05:00 +0000
Message-ID:
 <BL0PR20MB2132AC4B34B5817DB4BD6C97D2522@BL0PR20MB2132.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL0PR20MB2132:EE_|DS2PR20MB995380:EE_
x-ms-office365-filtering-correlation-id: 2e2294dc-f556-4401-6f53-08df58051764
x-ms-exchange-slblob-mailprops:
 zBrA8FKYimgH16ycykJ01TX0wxFqAOtIB6JByQML1vqpTqLZGpRRqWynV0mEck2Dfvxqeefudc+EptLQpWFOkueA2SKJ/WAp7DekR8UDcSdUN6eD3WnvK6wWALp1N0q2wLz/+3a3Gfu10QT6Exlf4NUtICsajZJQjnPc/ezWKcp/30Aw1UZapVpqxzecK1JrXcpKVb8SRt8Vzv7UEy0gfpw4QixFyXoGKwYbKG5hubNVgXO72muRmKuqzShDPher43g8eJt1WQsKSChy5dNluqRu69g3e6VgcKK41/DNMXXbzdMYzjv674cHLtWtAtoj1C7CsMwy8mzZ3OrIpFHLxU3OdWkJlSkFc87Va2tb8KARV+8koogRSAp+YAZ8tLWNsNg+4zWkackhvxf8LNua1Fzizyc9iJWmFxNCLkc/GTddCRyI5pCnW2+YR4nUJKHGkQ4AB/GIbk9SnwAIMSODUzRulwOC80HvCGw+wIc6BFjbdSauV05qvSYjgccmSx3Yps8At9j36whfyZwAbQwS0XxcVM57bzrdiwpCkFVaY4ZHUUcHsSi9BjMS29Omi1reO9G8qMdl7iPkl8fUL72MpPixEOIyu1aUeel3ObH9hQjhJ9cDsl26jWcIvMd8uvAreOLoP0mVuil/vPrhP3K6CscBjYRizNJu7FEi+0gyhL1PCQeOQOjcgruz2OF7OlAT1iqpuQMlra3xhTGUh0tJsftFwUOFveMtAcJIxrb0tF8yn8aczImcw86hYcI3LHfctWM4skZvZUNIutbC3afodnDG5jkYubRpOAZnKfex9EyhXnOU+6c6gQ==
x-microsoft-antispam:
 BCL:0;ARA:14566002|6140399003|24121999003|22091999003|31061999003|5062599005|12121999013|15030799006|19110799012|19101099003|15080799012|8062599012|8060799015|51005399006|440099028|4302099013|3412199025|102099032|1602099012|10035399007|40105399003|3430499035|260806224601699006|26121999007;
x-microsoft-antispam-message-info:
 =?gb2312?B?cHYyclpKOEpTL0dxUTdJRkFPM284aE1rQjBVUTVDODRXbG1RZE9RWGNtdlZ6?=
 =?gb2312?B?amFROEFHWG1jV0p4MjJKZjVBeW1OUUc3cUppeXUvLzBMWmRWTmhXaEtCYjh2?=
 =?gb2312?B?bzkzOG1Dd1VOdGtiNVZpcWpPYjUvQ3Iwa0NqaUQzTnJOMDFJZnVpU3hwdGM4?=
 =?gb2312?B?d3dLbXRUMnVPSUV1OVVoYU5TMVFOV3BuV0pQc3Bua0lydzErM0VxakQ5dkx6?=
 =?gb2312?B?Y1FtV0kxdEU0MHp3U2tlTU5SK2k3MlVNRGtrNHBJN2pKd1RrVnh1VUFQUURU?=
 =?gb2312?B?SkpGTTYzcnBVY3VUbHZKK0FPQmFGRUxvUmIzSm9lRWFxak5halBVZkZNQmR5?=
 =?gb2312?B?N0JwMk9zUXRFY0dQa3NWWTVvU2ZTc3ExNWtiYU40ejk5WTdCSUZPRjhQYlN4?=
 =?gb2312?B?QVlIUkZTWU1XeGswKzNMbjJyQ2tNZHVQbzNCWU50VkVqMEpVZnZxM2lOcWh5?=
 =?gb2312?B?d0JEaGl5WURyY3diaGpyS1FZRjVncS9OUWNhdlZqSUZ0cFFVTkNIV2Q2eU1M?=
 =?gb2312?B?MEtlbVQ4VmhJT3dUUk0ybUlvUTAwM0xpZ0xQeW4xbmhJV3A2NFV0SlBHQ1lG?=
 =?gb2312?B?RXNGTXdmY1FxUU9hSVJrYm5pZXV3R3ZXTWptSE53OGFrQTlwNGJkeERSS3NM?=
 =?gb2312?B?U05oczJySE9CZDVCT0I1cGsxODNkeWt5dXpVd3E1UWNFN2ROUWJOaGZqRnVS?=
 =?gb2312?B?VmdkS0hVSGlML1k5YUNrend1d0lJRUdwNU1UTFpPRWM3VHU4S29vRFNCbUxO?=
 =?gb2312?B?VHFMQjVLNm1QRytob1Nhb25XeGtOQm5tTU9pNzNoL0s1Ymt1bnRQSzZVQ3ZO?=
 =?gb2312?B?aTVmYS9HUjN6N1poMWRWMUU2NXVka3FPNkNxYk9CSjN3M0hCVDFuZzBqNHQ5?=
 =?gb2312?B?cGNVT0hIeEoyeUpEZUtQdUlMU3VVQW9MU2kyQWhUYkw0VFJRQUVubTM5Z3RN?=
 =?gb2312?B?UzlBU2NVOTJ6TUVCZTd4b0gxYjJZMS9EblIvVVU5aHRMRUxjbTNSbXhrVVVX?=
 =?gb2312?B?VmRZUDJMUjNOQkdwdlBubmpGdzl3bWdRQnUxY0pmd3ZkUGdrTHRJNkhJT0VW?=
 =?gb2312?B?VksrL3VuSUZkNVV5VEFnUmNnUmRITDZ5NUNsbVFnamZYVlh5alZ1WStrRjNs?=
 =?gb2312?B?cy9xd0krTWo0RGlCbWZWc0RNT1FaZGs0VDgxeFYxZkRCaXBWYnNFUlBCYmxC?=
 =?gb2312?B?ZURlV1NpUDBRd3VCdTB6ZFlmbHBhYzU4M1daNTlxcVhQdGk2M0JlZ0YrajlX?=
 =?gb2312?B?czBBRVYrRzNLMnlXUXRpVGIrWk1TbEdhOTJGQkpURlBnOURFTTN0MVVqQ1BT?=
 =?gb2312?B?SEZleWlCTTJlRUhkQlBCYzViSVFIa0pmRXlqbTEwN3lmRXI4NGJYTnpyeTFZ?=
 =?gb2312?B?K01lSjNWR3RXNWp5ZGVYejB3RzBHbUlqMU1XWUFBQmRRaVI1SFY4U09HL2dv?=
 =?gb2312?B?dkNVakgzTytINGRKYUc1TXcwRkExOTNMMTZsZmxtcWptOGgxR3FLZ2cvd1My?=
 =?gb2312?B?SnhpbmxJc2ovNU9Td3M3aldFVEs5aHluQjdOeXdNd0FWZlBwRk5hb0h0WVg2?=
 =?gb2312?B?NFZma2NocXdacE9XSW9JVVVkQzdzSGpobXN4NzNScFAvZG5xN2x4YzlxVTFq?=
 =?gb2312?B?N0VJY1BiK1RydDNOelM3cHlyYXhsL2c9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?YWw2b1ZTY0Jac2NoL2ZhVWtvZFFrcUNtdjRONkFUdXk5blFuQlN6UkJxZ1Ey?=
 =?gb2312?B?dVBFb1dDaHFaajJ1MUh2SFo3dVBxT3dCN25xUDBicGlCY2cxWVk2M2I5TGg0?=
 =?gb2312?B?VzRKcUpqVEN0SFVoVlBJUFFmY3FuRnhNV0haemN5bmxiVGE4cHh3Zk1nQXBv?=
 =?gb2312?B?YU5tRUFZZ25QMFZIL0FMN1dtaUR1NTBRRUxSYmJLUFpqbmptblZLUHhQOGRI?=
 =?gb2312?B?eW9idFlGS3pHRzdtSm5LTkJDTXJCWllLVG5ma05RcWR6bDVuWTZQbzlNblA2?=
 =?gb2312?B?QkFkNGZDaEVJOHAreDFLMUFtRWlXZG9PRWtCZWd2R2dGYWM0SHdkMlRMN0hj?=
 =?gb2312?B?QUxRakV0VHdrRXpUd3h5ZlRoUC9xNjJmZW1YelZUS0NjS0ZZb3hqY25oM3J2?=
 =?gb2312?B?TWhhQ2dCMTZZMnVHdU9yZzJ5T1pzSWRFMDFYd3oxaGk5M2FvUCtFV0VCa1Zp?=
 =?gb2312?B?RmlKbXRIQS9PSzFVTTVWbEpocHlCcFVzOFNraXFOYUdIblJ4eWw1aWxmWmt6?=
 =?gb2312?B?SURMSzVEYzE0ZEd5S05Cbk5weWFDVVdSeURaQUJ3WmlQOWFiUTdBcm84U3I2?=
 =?gb2312?B?ZUNYVHJEMVU2bkZIa1F3YVV0dkdBRXpNbHdpbVVJR1Y1TU9hbEg3ZDU0LzBo?=
 =?gb2312?B?c1luQTZOY24xNHgwU29jd3ZzVDM2d055N0VxQVEwZ0ZCOUErYWRUY3VTN1N2?=
 =?gb2312?B?MDV5OHlteitYdXZQdUg4WW8wSVhWdWNrb1lBcG5qOXo2Ni9TTVN2d0pGYjBu?=
 =?gb2312?B?YVJnRXpvUFZGRzBpWjFWN0dBTm5IRHEwdnJFR0VmUHFuVStNTXJpRG5sbCtk?=
 =?gb2312?B?ZlJnTERXNk82SnpudEx6elNhcEs3Mm1BYXRZakE0MFkzZFRBTDhpMUJoc29r?=
 =?gb2312?B?ZDdzcDJMM3BPNzd3NGk5MnFydTgwVTg4eE54OFpVcXV3WmNSZndYcW1MSWg2?=
 =?gb2312?B?WjBtZWRxMlJPb2FiYytsQmdmY0taMjIrZVl5cjFaNThmNk54N0FsTzFuWXVK?=
 =?gb2312?B?dWg1ei9XeCtUU3MzNHV3elptTEVKeEk3OWgvbXVPWDYzWVZadjJ0Nm5mUW1y?=
 =?gb2312?B?NDRoNS9hZHhEUkpuaFJaKzJUL0RnZWNsZ0plSHBHS1o2ckg1U1RtU21KRkRT?=
 =?gb2312?B?V0ZsWGQ1czJRMWZFN3dGQ3l6ZzAvdVNNMjFnVEZtdDlEWlNBVHZVQnhCdVhB?=
 =?gb2312?B?Yi9ncWwya29WOHc5VXMzQ2dXVlpRSGE4NjJPRy81OWlVOGpsajVyekdFWmY5?=
 =?gb2312?B?bG12TkRYR0swT2ExQ0xMczZYUTg4blRSREVQaEw5eit0NUd5TE1TOUFLOHR4?=
 =?gb2312?B?ZXA2aXRpSjN6NnExYXo4SXZKOEdOLzJ0SS9KaTJXZHFEQmlZNFBjbjVXNDd3?=
 =?gb2312?B?L1pmb05pK21FYzZGQmZPTmhURUZISVRHUnJ3dEExQUlBMStjTklVWlJBNEtL?=
 =?gb2312?B?MWdyL0dSMVo2aVdjVVprR3RPcDRIL0xFS0FCWnJmaGFzUVhrcVB1b1FYZGxj?=
 =?gb2312?B?TlE2azFZNTZSRFV5ZEhzL0hEQ3NWVkpNL01JT005SmN1dGprS3lDZThNOXhn?=
 =?gb2312?B?bmlGd0NXVHg4VlpWQ3hXdmFWU3NiMDVCOG9lN1ZBZ01GLzZFOGhNZ2FoNnpH?=
 =?gb2312?B?VDRNaUVmSDI0azJUeE5nc3pqcC8vcmZaeExITFhmOFdBN0FGS0tPYllHUkZs?=
 =?gb2312?B?V3JmVjRsL3lxRDVjUWpUZ1czbTBkSHJWUk9TQkdOYlZsaDhObXluSDlGV2pX?=
 =?gb2312?B?QXNPb29Jb1NLUTcvN3ZLMnhZYjRpM0NYR3l2eWhYcFVDdUFHSnFCR25PazlZ?=
 =?gb2312?B?YktlYk5OTFFQWGs1VlgwNEk2L2R0WWNxUVJSaGo3enhFQW44MG91eE0vZFZv?=
 =?gb2312?Q?bIijFYLAOljPo?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL0PR20MB2132.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e2294dc-f556-4401-6f53-08df58051764
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 04:05:00.0376
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR20MB995380

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKbWFjYl9wcm9i
ZSgpIGFuZCBtYWNiX3NldF93b2woKSBrZWVwIFdha2Utb24tTEFOIHN0YXRlIG9uICZicC0+cGRl
di0+ZGV2LApidXQgdGhlIHBoeV9leGl0KCkgYW5kIHBoeV9pbml0KCkgZ3VhcmRzIGluIG1hY2Jf
c3VzcGVuZCgpIGFuZAptYWNiX3Jlc3VtZSgpIGNoZWNrICFkZXZpY2VfbWF5X3dha2V1cCgmYnAt
Pm5ldGRldi0+ZGV2KS4KCkJlY2F1c2UgJmJwLT5uZXRkZXYtPmRldiBpcyBuZXZlciB3YWtldXAt
Y2FwYWJsZSwKZGV2aWNlX21heV93YWtldXAoJmJwLT5uZXRkZXYtPmRldikgYWx3YXlzIHJldHVy
bnMgZmFsc2UgYW5kIGJvdGggbmVnYXRlZApndWFyZHMgYWx3YXlzIHRyaWdnZXIsIHNvIGEgV29M
IHN1c3BlbmQgY2FsbHMgcGh5X2V4aXQoKSB3aGlsZSB0aGUgTUFDIGlzCmFybWVkIGZvciB3YWtl
dXAuICBPbiBaeW5xTVAgU0dNSUkgdGhpcyBkcm9wcyB0aGUgUFMtR1RSIGxhbmUgcmVmY2xrLCBh
bmQKd2hlbiB0aGUgaW50ZXJmYWNlIGlzIHJ1bm5pbmcsIHBoeV9pbml0KCkgb24gcmVzdW1lIGxv
Z3MKInBoeV9wb3dlcl9vbiB3YXMgY2FsbGVkIGJlZm9yZSBwaHlfaW5pdCIgYW5kIHJlcHJvZ3Jh
bXMgdGhlIGxhbmUgUExMLgoKQ2hlY2sgZGV2aWNlX21heV93YWtldXAoZGV2KSwgbGlrZSB0aGUg
b3RoZXIgUE0gY2hlY2tzIGluIHRoZXNlCmZ1bmN0aW9ucy4KCkNvbXBpbGUtdGVzdGVkIGZvciA2
NC1iaXQgdGFyZ2V0czsgbm90IHRlc3RlZCBvbiBaeW5xTVAgaGFyZHdhcmUuCgpBc3Npc3RlZCBi
eSBBbnRpZ3Jhdml0eSBhbmQgR2VtaW5pIGZvciBjb2RlIGluc3BlY3Rpb24sIHBhdGNoIGRyYWZ0
aW5nLAphbmQgYnVpbGQgdmVyaWZpY2F0aW9uLgoKRml4ZXM6IDZjNDYxZTM5NGQxMSAoIm5ldDog
bWFjYjogSW4gWnlucU1QIHJlc3VtZSBhbHdheXMgY29uZmlndXJlIFBTIEdUUiBmb3Igbm9uLXdh
a2V1cCBzb3VyY2UiKQpGaXhlczogZjIyYmQyOWJhMTlhICgibmV0OiBtYWNiOiBGaXggWnlucU1Q
IFNHTUlJIG5vbi13YWtldXAgc291cmNlIHJlc3VtZSBmYWlsdXJlIikKU2lnbmVkLW9mZi1ieTog
bHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgotLS0KQ2hhbmdlcyBpbiB2
MjoKLSBDbGFyaWZ5IHRoYXQgZGV2aWNlX21heV93YWtldXAoJmJwLT5uZXRkZXYtPmRldikgYWx3
YXlzIHJldHVybnMgZmFsc2UKICBzbyBib3RoIG5lZ2F0ZWQgZ3VhcmRzIGFsd2F5cyB0cmlnZ2Vy
LCBhbmQgbm90ZSB0aGF0IHRoZQogICJwaHlfcG93ZXJfb24gd2FzIGNhbGxlZCBiZWZvcmUgcGh5
X2luaXQiIHdhcm5pbmcgYXBwbGllcyB3aGVuIHRoZQogIGludGVyZmFjZSBpcyBydW5uaW5nLgot
IEFkZCBhbiBleHBsaWNpdCBpbi1ib2R5IEZyb206IG1hdGNoaW5nIFNpZ25lZC1vZmYtYnk6Lgot
IExpbmsgdG8gdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvRE01UFIyME1CMjEzNDFFNjMz
OTA5MkZENzA3QkE3NjZCRDI1NDJARE01UFIyME1CMjEzNC5uYW1wcmQyMC5wcm9kLm91dGxvb2su
Y29tCgpUZXN0aW5nIHJlcXVlc3Q6CkkgZG8gbm90IGhhdmUgWnlucU1QIFNHTUlJIG9yIEV5ZVE1
IGhhcmR3YXJlIHRvIHZlcmlmeSBXb0wgc3VzcGVuZCBhbmQKcmVzdW1lLiAgUmFkaGV5IFNoeWFt
IFBhbmRleSwgQ29ub3IgRG9vbGV5LCBUaKimbyBMZWJydW46IGlmIHlvdSBoYXZlCmFjY2VzcyB0
byBaeW5xTVAgb3IgYW5vdGhlciBtYWNiIHBsYXRmb3JtIHVzaW5nIGJwLT5waHksIGNvdWxkIHlv
dQpwbGVhc2UgdGVzdCBhIFdvTCBzdXNwZW5kL3Jlc3VtZSBjeWNsZSBhbmQgcHJvdmlkZSBhIFRl
c3RlZC1ieTo/CgpOb3RlOiB0aGlzIHBhdGNoIHNoYXJlcyBodW5rIGNvbnRleHQgd2l0aCBOaWNv
bGFpIEJ1Y2h3aXR6J3MgcGVuZGluZwptYWNiIHBhdGNoICJuZXQ6IG1hY2I6IGRvbid0IGRpc2Fi
bGUgYW4gSVJRIHdha2UgdGhhdCB3YXMgbmV2ZXIgZW5hYmxlZCIuCgogZHJpdmVycy9uZXQvZXRo
ZXJuZXQvY2FkZW5jZS9tYWNiX21haW4uYyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhl
cm5ldC9jYWRlbmNlL21hY2JfbWFpbi5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvY2FkZW5jZS9t
YWNiX21haW4uYwppbmRleCA1YWQwZTMyZTIuLjgyZTBjZWY1OCAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvY2FkZW5jZS9tYWNiX21haW4uYworKysgYi9kcml2ZXJzL25ldC9ldGhl
cm5ldC9jYWRlbmNlL21hY2JfbWFpbi5jCkBAIC02NTE4LDcgKzY1MTgsNyBAQCBzdGF0aWMgaW50
IF9fbWF5YmVfdW51c2VkIG1hY2Jfc3VzcGVuZChzdHJ1Y3QgZGV2aWNlICpkZXYpCiAJdTMyIHRt
cCwgaWZhX2xvY2FsOwogCXVuc2lnbmVkIGludCBxOwogCi0JaWYgKCFkZXZpY2VfbWF5X3dha2V1
cCgmYnAtPm5ldGRldi0+ZGV2KSkKKwlpZiAoIWRldmljZV9tYXlfd2FrZXVwKGRldikpCiAJCXBo
eV9leGl0KGJwLT5waHkpOwogCiAJaWYgKCFuZXRpZl9ydW5uaW5nKG5ldGRldikpCkBAIC02NjMx
LDcgKzY2MzEsNyBAQCBzdGF0aWMgaW50IF9fbWF5YmVfdW51c2VkIG1hY2JfcmVzdW1lKHN0cnVj
dCBkZXZpY2UgKmRldikKIAl1bnNpZ25lZCBsb25nIGZsYWdzOwogCXVuc2lnbmVkIGludCBxOwog
Ci0JaWYgKCFkZXZpY2VfbWF5X3dha2V1cCgmYnAtPm5ldGRldi0+ZGV2KSkKKwlpZiAoIWRldmlj
ZV9tYXlfd2FrZXVwKGRldikpCiAJCXBoeV9pbml0KGJwLT5waHkpOwogCiAJaWYgKCFuZXRpZl9y
dW5uaW5nKG5ldGRldikpCgpiYXNlLWNvbW1pdDogZjE5MDgyMDg0ZDYwY2FjNTMyYTFiZTg0YTlh
MWQ5NWZhZGM1NDE2Zgo=
