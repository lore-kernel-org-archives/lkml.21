Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893596;
	b=4HFVijGZrTsjP7xnKM1SiCEhRmLH2deyBiU24QZjjpPzroTkGdKgB1KD91MCL2UpFfIZ
	 c9uNfRANaRLzMQdgdNlwWJoK5WKsK1iGCsFf7d43zzYTkj4LTx4iYDjBoaHESpqKcLFHL
	 jUyjyGojVKZvZGYaTWkjmS6qYwQv1bmw3icU98ZNJ6aEvcOlbLYxMVkAo85ni9cO4RDzG
	 V1RoUZY3VowSS9JRHbjXQsdxx8DNiTeVvFtGu3mM5NemWt1hMu5uRs2O7YUm5HFqWLHxB
	 eUrrT+1PUuxWEK1X8y3EnUFBOzWFFA/ghxdEzSAuCU7fL5yCxEB1TpPsvJDtgcschyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893596;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=seAOraWGNtsjW9WziIWOZ5gP9ThdFcUiYWGdqZyx6Ro=;
	b=04SuL+ax6jUzaPnT1+1b3jz10Xq/rr2hWWOqTDHL74y1GYwCAzxgWtyxh6XZm6ZyYMao
	 ahqXLPT/LLxKZJH3/aUcPSpvlg5aBa1pGZiXvYDtTppicCtPM+trvsW38IPHULk3NBU7D
	 +OuP70xOIniBU1I6wdVttm92+jpcbQbfs7V9t5p8t6NsP81vfTRN15Z0sefMPbPPVr0Jh
	 4yfGimC5XSmkU4YfjsItiC00h6NqgBO+b5wYimIWq/gNA6A972DdeFGQAbG07WJSObv9t
	 CWXyw+O8ZunkELx/zIHyLPqs7fAKjwS6BuPWRDGHarFcZMJklWIAZRQWUD8oTaw2MPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fMXX29LV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.4
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010004.outbound.protection.outlook.com [52.103.2.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A0606A31A;
	Thu, 10 Dec 2026 09:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fMXX29LV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lWZMvwZwjYevXMa0wnYIi1aNr9Fj0Yz1E3a3yMU47wA2R/lYNvZ/HQ2Qxo84jlHQh4Amk1s0T4pvZXBlV2TdAaRf8t+q/vJ82vg4QQ7pjqip6lJKppc46zeYq27969AN1TZalcfm+x15m7A5iVf1feXDVOip2YxYhpl8PD+pQ6oIDiZpyW9hFPib64IE8x8CbQWNO/DVFdi+slhlctdPDInqg6t/kbqnB0NQHgvGzVHZIw5KpTOg8sUHaDigvfoTfo/Y70+jt09wF/e1gNf+4yxe6hALtqDYMx4U1vnnNLRIlSvq/xXs0BWZITnRXb/pTwCCISR56GOSEiPCl/xEDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=seAOraWGNtsjW9WziIWOZ5gP9ThdFcUiYWGdqZyx6Ro=;
 b=da/k9bc6wUNqfHd0Z2Hpaop/fEU3HfrHGin98TAIPjMzf2dxqHEr3buovVbR8QBby4CXOcRf0PVGBv+y8RbJZzLA4J6mggRdgqFL5v2GXwwuGeb3x/1RZoxn2rLhQXBX7KiGn4eAgsfd5+OudDNYzSpsFuVshLlfXXd5YJI3vhCzA/tUWJUU2vkobEOotXAizwMVPzYRZPwBJpb+RpVMYQZ8ANe8V58p7ouABK88FX1Pc3N7t65796Q1FJAen6XoXOeICLcqSyYjSlweqBwMu2FSFiwspg6ACCwUFjs27lvkUFr2oHhlGvj6sZXkg1C4OrKRA1nm+6qMpfDJnIuYWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=seAOraWGNtsjW9WziIWOZ5gP9ThdFcUiYWGdqZyx6Ro=;
 b=fMXX29LVE1mBCetTBLddVkwU/0Yvg8FHfnGes4bft3royT6M5Xu8HzOAk8F3tE7N9x/C1TgXwJUSnz865Uyji08m8QZa7fjZ4HuyzW3qkMTYPET1jYOr1m0hITRJhtHmX4nKz+/tsxK3QyB1DzfQZbxhn2s/eoL1RMUgB+LF27f8iP8m1WYwPF5U1Gcv0TS6ToPNuPu0oa7xRHlv++M1ag3ix92et70zPRhyzjsZhT8d9/MHqOOnHqPFhLH5QQANvX4MkHDVUEQThNaTQcfiYMbGhToTOXjRlg16kWmqhQt0CzJKBTu5fI32kLH9qZjMtP7YiqTrmc6Fc59VAi5SMg==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 LV8PR20MB6958.namprd20.prod.outlook.com (2603:10b6:408:20b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:06:34 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:06:34 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet
	<edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, Heiner
 Kallweit <hkallweit1@gmail.com>, Andrew Lunn <andrew@lunn.ch>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Icenowy
 Zheng <uwu@icenowy.me>, Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
Thread-Topic: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
Thread-Index: AQHdiGpgJk6R64zsp0SHVSse9RX6UrdV+g9J
Date: Thu, 10 Dec 2026 09:06:34 +0000
Message-ID:
 <DM5PR20MB2134D1E44F3B86B1D7F8005CD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References:
 <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
In-Reply-To:
 <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|LV8PR20MB6958:EE_
x-ms-office365-filtering-correlation-id: 63b9a01a-187c-4a73-7d59-08df569ce37d
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|22091999003|19101099003|15030799006|15080799012|24121999003|8060799015|8062599012|31061999003|19110799012|6140399003|261005200801699003|3412199025|4302099013|440099028|102099032|40105399003|10035399007|260806224601699006|26121999007|11120399003|3430499035|1602099012;
x-microsoft-antispam-message-info:
 =?gb2312?B?TkRlYkkzWnNsM1drQ0RFYlBKMkFMdloyeHZaOC91ZHlNNUxRR20xaHRBVndS?=
 =?gb2312?B?a0l1ZmZoSVhGSlZ6bktPNURlOUFuMmFsRjEzWnl2MGxXLzdtc1ZWcHVVbmlp?=
 =?gb2312?B?OGxaVjZFUWgxOEJ4TE1ZWHZkUlpQRHFtbjQ3QWJNZVUxWTZyQUc5UW90bHg5?=
 =?gb2312?B?bWtZYUxMMGQ0amJhMWxzbmNSQXo3cW5qcWt3ZSszd2Q5UVJQZ2R3bHVxeVlD?=
 =?gb2312?B?YmZoZ2o4MjkwaSthNk5LOUJ2Y2xFa3JDb0l5RVkxWjY3VzVYV0hXZm5QQ1JS?=
 =?gb2312?B?Mzd0VFUrRktKS1gzZTFOSU5FSEtmUk5ickx4ME4rb2VDZmxBNG5UbTZ3bVpD?=
 =?gb2312?B?N3kzVVBKK0RubXJhOUFHcmdrM3RVaisrMFZuTWpJRzJmOUNMdTA2OVp4Zzg1?=
 =?gb2312?B?OFJkUCtNb0NXQXZOeEUyeDlwZmRtSVI1QllPQm9mengvc3BaTExUdlkzZWZU?=
 =?gb2312?B?VTBpWTZNM1EwRmdJd3ZrM2lPamVyeGJTaUZXQ2xWTzRzUTJMc3IrY2U1cW5h?=
 =?gb2312?B?QzhNZXArRjI3emtLUlhYOUt3Mm5ET3RYaW5vMXVzc095TGcwOEV3eDFJbVR5?=
 =?gb2312?B?UFhKK1RwYThlUVpTM1ZYYVRsUFhuN04rZS9lWjlFOVpCOUtsOWJQWUlPNDBm?=
 =?gb2312?B?UVNLemw4RS9OMExUYTAyUHNWcTV6UlFGQmpPSTBzd0drcHBvMktmYTBLcmRT?=
 =?gb2312?B?bkhHbzlGSjNYc1hqMDBQd3hja3J2VFZnOFNNcUwvT2s5SG00U253MitObzNz?=
 =?gb2312?B?UzFYcGI5dW5ubGpJMFRTTUVnU1pQSWczSGl4RG1kOHJVNWN4OGtDZU5LZzdO?=
 =?gb2312?B?Rmx5bUFtRXl4YTRRbzVlU0xIY0lERG93cjBESGI2QlZidkNES01IeDRwSW5p?=
 =?gb2312?B?K3FsYWEwL2JYNkQ5SVpWdjVZa1NRRVExdy90V1ViSkVKbVdzcDNFbzVEQmU2?=
 =?gb2312?B?QzZNK09PVmVheU1xdzFQZk1kRHc0VFlaSTJoZnVLWmJnN2g2dllaeU5lRHlv?=
 =?gb2312?B?T3BWaG9ENjR6ZlBjQmRYcVF0Vm5RbHZjR1hCQjEyU2tkVE5GYTVuOFNKbml5?=
 =?gb2312?B?blZ4OGZLZ2lqanlCcmZqT0E4WVdKYm9NT0VyYUJLTkRqMWIwZHpHZmJ0OHNa?=
 =?gb2312?B?TlMrYXo5UFJZcTh1U0xyd1hyamtrSlAvQjhVQ2syR01kMUNDZm1hbWw1YTZn?=
 =?gb2312?B?ZWFFb1hYYmVoNXdhejBSWHdNUit3eTVQY1hpbzAxeWFCTFQ5MEtRWEQ0eXN3?=
 =?gb2312?B?eGhMWll2Ty9MSmQ4KzNKbmF4WFd0ZVZtWThaTjhvWFBiZWpCM2ZhbUJFbDM2?=
 =?gb2312?B?QXRjRTlISFY0ZkF2YkxOK21iQmxuZVNScWFxWTVXT0F1MHY1eitTZWtsT1Vz?=
 =?gb2312?B?dy93UVJFdXMvc3JFM05DczJYWXB5NVpreGhpV2x5UlZuNThucDdGWGtJaG9s?=
 =?gb2312?B?SWpkZGlPYmRjMWNyRTgyakZJTVU5bFhBZTVuaTBLYWEvWXVHZXVxV1g1Rmkz?=
 =?gb2312?B?UzlobmNqQ0dlajUzaXhkc3c4NGgyUGkyQ0hTYm5Bc00xajJGRTNhOHozcEVR?=
 =?gb2312?B?a3BQWjJZSWppQW9obFY4K0dJSEo1amhtQWxURDFiTnpqTGVzaTlPM0pnMzA1?=
 =?gb2312?B?ZFNlK2FRSjdoQUxhVGIvWWJQS2wza3c9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?MFZUVkpkRkNuWnZvREJPN01td3RUdmNoM0lpV0wySXcrcVVMMlpXdGVLeTM5?=
 =?gb2312?B?WDdyTXorUFFTU2paRmlzMEorQk8wQTdIM2tpaDVQUjV0dEVxVkpUOXFZcDVp?=
 =?gb2312?B?TDVwZisxaE5UcmJjVWJaQlhOTVhTVUMxUGJidStlamZVdkNjOFVTclFZVndB?=
 =?gb2312?B?L2xpWDQ2SnI3VWVQdUoyZm9pTnBubjJYRXl6ZEVVUHdlbHR1S24veWMwUjVt?=
 =?gb2312?B?RXphWHJNRlJPVVhTdS9OTmNXMlFBa0Nxdmx1Y1BFMFhiWTRhTEE4bnhlRDJs?=
 =?gb2312?B?N2VMQ0xWRk4xemVTeTROa1laMXQvQ1VzaERLZDZqV3lQbHhnOFg4d1hxcTU0?=
 =?gb2312?B?aE1VUmNPWU43ZGRvN2Vxb0RxUXZxc0xZZXdhUWRhSEVDQ3lHa1d2amkyazJV?=
 =?gb2312?B?WVg3ZEZuUmJNSGZjNS84WTNKUWs3eS9selZaOFNJMFNZOVFRQlJ3ZEpBalpF?=
 =?gb2312?B?RGNGQTRDRy9iM0tSRm96ay95Ti9xcTZmWWJYSVhTU0NHTk9sZGM2S3lteE1W?=
 =?gb2312?B?ZUE0bzNqR3daeEJ2ME9vT2hWZkJ6dGV0NzI0bU1ITUl1NTdqb1lkcHlNb21n?=
 =?gb2312?B?Rjc0VEsxenhpdnNmcGp2TjJqeWp4ZWpxZDhSY0VqY0lmUUxNcUVSNWxZVzFx?=
 =?gb2312?B?VWMvbUxsMHlOZ05RdCtmWEJwOE13bE5TSUF6ZWt6aVVYeXp4RmdZaUFXait4?=
 =?gb2312?B?MU5rQ0M1Z3lIa2lXKzgzUjFRbjdLN0crUUFEaTFETDZGbGQxRkpRWDVlUCt4?=
 =?gb2312?B?ZjVobmdwL3ZNT09mK3BuRm5xVFRGUm84RlRQTEk4VnZWT2JPc3hiby9YZlQ2?=
 =?gb2312?B?T3U1N09HTU1lcnpVOVg4K3lzU1J6R2ZtYjVRNlBFa2RtTlRib3VXR2NCVC9w?=
 =?gb2312?B?OHczMmFHRlBNaG5kSFNncUZhKzBRZjVxblN6NC9ZRi8yK24zaGcrQVorYm4r?=
 =?gb2312?B?NXVXR29XT1pONGl2Nk9SS0VsaFF6b0dMWFFKSkEzK0VSMTQ3M0FiYXZTQ0lW?=
 =?gb2312?B?b1RGOVI5cjhJUWlYaDBtNk4zRFVyV1pFSkY3QmFFcVljdDAxNG1OamlLREF1?=
 =?gb2312?B?OU5VakE3WEdRYTB5dm5WRUFEM1UrNmZXc1QxQllIRTU0WU9lU3E4Zk1OOW83?=
 =?gb2312?B?a3ZaV2N6TGwvTGF4YWlUYnZLei9mTHBwQjhES25wY1RDSVJpVGUzelV0b0ll?=
 =?gb2312?B?dDNpNkN4ZnBTR1E5MG43QXJ4OWFHNVFPL2YrTGdKKzQ4WHR2a1EvYXZ3dSs5?=
 =?gb2312?B?bmdHd24xb3JaUmQ2MWVCRm5yUW5LTVhhZEpnSnlLYnV6UmJRZ2h3R0EyMlpt?=
 =?gb2312?B?aUdRenppQWJ6N0xjNUF1Um5KNGF0SkRZV0xiTUZLMFZvZXl4VksyYTlwRW5j?=
 =?gb2312?B?QURyN2ZGQi9OaU5YY3NQbGRIeE5zdE55eHNySDF2OEd5cW9wSlZHbFBEMzZl?=
 =?gb2312?B?a0hwdUFjaWJXb2tLQXhNcnNiSENqRmNQYld4OEVsYksvRGEwd09DQUVCaFFW?=
 =?gb2312?B?dk5OSlFvaTJGejNScjJTZjVGNmdyNUZlWmlPZzBQaldtVXkzbG54Nm1neGpa?=
 =?gb2312?B?NXFJZXBINjJuK2RrRlZwYVVYU1FkZzduYVNLUjJWUk5Tb0k1bGs5amVFY2ZU?=
 =?gb2312?B?cWVXd05uNTdBTWEybDQvbjVSSzk0MmFrYXFlZFkrTDh4QTNyNjhKR2hJYlhC?=
 =?gb2312?B?SGlha0dXUnB0d1BuRU5SY2swUjlidXIvVE5RMzh6SjdzS0VQM3VjdHFVTDJy?=
 =?gb2312?B?bUxENXd2ZHE2c3NIMXNsR3F5V3pROGdBc3dOVE1qdzA4T0doWXV0UmY2b3F0?=
 =?gb2312?B?SWkzUDA3dFBlSWJaTW9XcVlmNUZyaWVBczRCU09qeE5OMnNSMW5BOENPYmtK?=
 =?gb2312?Q?3gxYspwFAdNh9?=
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
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 63b9a01a-187c-4a73-7d59-08df569ce37d
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:06:34.0911
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR20MB6958

SGkgYWxsLAoKSSBub3RpY2VkIEhhbnMgWmhhbmcgYWxyZWFkeSBwb3N0ZWQgYW4gZWFybGllciB2
MiBhZGRyZXNzaW5nIHRoaXMgcGh5bGliCmFzeW5jIHJlcXVlc3RfbW9kdWxlKCkgaXNzdWUgWzFd
LiBQbGVhc2UgZHJvcCB0aGlzIHBhdGNoIHRvIGF2b2lkCmR1cGxpY2F0aW5nIHRoYXQgd29yay4K
ClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTI1MDgwOTM5LjE3NjA5Ni0xLTE4
MjU1MTE3MTU5QDE2My5jb20KClNvcnJ5IGZvciB0aGUgbm9pc2UuCgpSZWdhcmRzLApsdW5hIGxp
dGUK
