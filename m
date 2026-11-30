Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024656;
	b=tcuai53e/BCUHsLBsRjbe71xSxE+acj5xzjrNFh8JQs9jWXT9+E7Bb0zKrU71M4kw3nV
	 RdpK3LJAT/UkgKtdwmDGu/WFqI4OaiQ1BAXRozYUQJ3NNrdzyIWZ6N9IHVs/Tx83GmRH5
	 nzgRB3SD8fyUvbmHFZdd0Y0ohP6dhZC3V4+0wPzHKHp7ktw4jqp1fJZ7QZ2jZsS8kna2/
	 sYkwpPQfU62/9e6/bVmAlAU/VHPOZLQOknPrNfVzXDcQmeqcdUvrCiw8Re/BWwt5gbQJk
	 8KdFhMIZhNaFtiw2OL/YP4M7bxuwu5XUhKC8e5RqzmQ9GXBKS5V6jLTkdPcPiGPUeGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024656;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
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
	bh=S3ox5ulR55iKgBH0kNwNHGIxt7xbZ8ypIzBafX1FVXc=;
	b=fMVvkUMbolneSBKI/93qs/iIPfrCyMRzcMgc5ghktK0XlQ3CmtpKLMnQnDZuUPf3wmMf
	 S0EmmZXI4tMOZEeTjtm+kryT1YHdtWFdPBmUiSfLjdvZWPoHiC+m1kmik8iJqzxP+aUCs
	 5yo/eGtzYY4obqs8FxEEEuoXGT9BfOO53xU9MUf5n8vxLRcrQxk/yfi2gajiFxIgIOKCW
	 3OxwAKYeEpfeS8ZfJGVvQrlb/dYcOX9WzJyab7eQ6Twu12XZUsVKVrE8AbaHVguNWZwVj
	 CN4kim+bBtqVcijWHLLxME/xC9sLEz4MnKJezhI771FjNPOURJ4IwbztPqiLnX8kBoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nuvoton.com;
	spf=pass smtp.mailfrom=nuvoton.com;
	dkim=pass header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=naHCZKD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.65
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013065.outbound.protection.outlook.com [40.107.44.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A195C606A31C;
	Mon, 30 Nov 2026 07:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A195C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nuvoton.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=naHCZKD5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHBrYs651BRUefYibC5RP9yaTHzCcWR7bGhPXXD9aQZf7AuPh4duxR7/05w9g2yW4BtEN5jBOmOuWx7adh0T/0qUehKajJ1a6RxFJbyy8UEtGJ04GsoSc6t11f4oyqdejLPtoEDT8y7RZlZ3N0QbQj+Q3xKKzoklhPeLYmjCRcyhi9YT0jgcWPV5B9yeo4u0HhPwrm+2lmjQqV9gjPnJ34JsLCSjnc01yV4IkG2ZYiWbDd4kzPoI4x0jpBBOJ77K7zDv3R0j/9P9joaSdvRkqyr28ebuPub/n3+cFOuG3cvf8QMKm8kFmK7+gII0FeUOuGM/zU9LcWzPbMzJlpJYNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3ox5ulR55iKgBH0kNwNHGIxt7xbZ8ypIzBafX1FVXc=;
 b=E5VRkZxBw70WE8fCRQSfWgCtyNu6UuS01iYqDBUpSgT4RZ3lc8YgRUQ3IbPiQ+pV0ZC8/FYto1R/BqtcGYlcBhnjj0NqWNjnyYlWF6i9cGEcor6nfg1+HSU56m8vj5XW7wNpvv6td/yFsFEtQQBwVvfTsVXcp4TIO7Jv5BE33BIADrZO3RMtRIprRZEhhbHGhhm/lW4xvRIxf/rfQqZcTrPl8hJnlGpzGAwJVTSWhKKAnfT4vQS474ZH57fl+AuTr35nxPabnVexCiKDwcC2QKq01/KBNLRjqxwLSHAQLZhTmbZap8h/nJJWJHvynERD5ovb+kQ/UfqCtC7b/vq0lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nuvoton.com; dmarc=pass action=none header.from=nuvoton.com;
 dkim=pass header.d=nuvoton.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3ox5ulR55iKgBH0kNwNHGIxt7xbZ8ypIzBafX1FVXc=;
 b=naHCZKD5sOzoObZog1zZbWyKOt7TZCeteEMfxYfZZRHVHnnQaR6sZykPUU3kruXyW9GHomD3XdcuuyGTxw/LnkST66conS5XYECwMT1Y/I1ZrBQLNNl4PP+SzQxBC7Bo4PBO6bTfP9dSWStgUH7Uvldz2Op+c7t+DjIZtn9B2gEQ/GPa4rRXZ4nGt3W87gJcobbPk2LizVhBJQrmU9Ed99sYvfbGx+gxbWEvUw8fuCc659VP++oFML0o/1b+Xw66GZAURE1jbhOStCSMVct8ny7vGJytl6GzcnNwUMnMckwZjGSJhEQYoewSi6fjPLpOZcJr1pR5VgT0rFxfYPbW9g==
Received: from SE1PPF994939445.apcprd03.prod.outlook.com
 (2603:1096:108:1::85c) by KU2PPFA9A310A67.apcprd03.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 07:44:11 +0000
Received: from SE1PPF994939445.apcprd03.prod.outlook.com
 ([fe80::a0d3:2634:1956:5a04]) by SE1PPF994939445.apcprd03.prod.outlook.com
 ([fe80::a0d3:2634:1956:5a04%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:44:11 +0000
From: "YCLU4@nuvoton.com" <YCLU4@nuvoton.com>
To: Joey Lu <a0987203069@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>
CC: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Catalin
 Marinas <catalin.marinas@arm.com>, "YCHuang3@nuvoton.com"
	<YCHuang3@nuvoton.com>, "SCHung@nuvoton.com" <SCHung@nuvoton.com>, Hui-Ping
 Chen <hpchen0nvt@gmail.com>, "linux-phy@lists.infradead.org"
	<linux-phy@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port
 with OTG support
Thread-Topic: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Thread-Index: AQHdca7Cqbwp/CJyf0Sqw2ggCt0LvbdB74EAgAQKrgCAAF7oYA==
Date: Mon, 30 Nov 2026 07:44:11 +0000
Message-ID:
 <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
 <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
In-Reply-To: <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SE1PPF994939445:EE_|KU2PPFA9A310A67:EE_
x-ms-publictraffictype: Email
client-request-id: 42b065e3-0626-4a67-ab01-101dbbfd834d
request-id: dff211f2-1e60-4b45-7f25-08df4eb5b950
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021135927099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003;
x-microsoft-antispam-message-info:
 tjF+xlqpVAP6+aAHVh3999teovkhmOHwV7IXJPsjqXoE5dPWrYnFzss+CLajDSTMHUnajy3QyNIWAnURLehN35dN3i7A0Jipll9emMa3IKnsMHh0+h0EjF3riJ1HWVc0tMzRKP5nLZfcw3YlxuTcZmJvVUFdAJgoPuifDC/WSuaoXevOtxW6tT0eRKpfdvsl0vPO8gHdr9MyKxeqcRH3SNIzJjR+laHXnfRhk+5LZ/Lpuu9v8C3iOuWo2tHC3LJvVidSZ5pAERar+xVjMBBglsK/FcaDR4+GI30QdBeBG+pijDvzDkD0yN5uMr4qQOt725vCOtNj7XCXzBN92GArM1N1viO5Cl1oAow9VMeQsC0SeLUHDInlF9evHCj2Y/mgNvvui8Cn3+S6X6kFzGm4JloQKEfA8zCeM1uFNZouS4MzrJGsYxcHWBEUV3oPyeqdSFhlOJQYb2SmelP4JcFU84JvfiWlY9Sz1Oxzirp3YG+xmmQNSjs198EC2GMCz8Je3sFRSS+vkJ+K8bKxtCpuG2rc+2phOGUOPUzjr+r0FlECO5e93e2hzZ+TtVEn+NXnZGEjYVFS+QScSMw2sEpmLeYQqODyB77dU98HMgPvfaaBr4jxtpyIe5pSNmTtd0vY6HgpmH9F3ftTAb3yU+C/j/8ou4zOh6moqpTjNg3LnAs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021135927099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QWRkYzRFMkdqckhOSkY3a0U1cDB3VU9iRWFCNmtoU2RwdnVDajQvNnZSWE82?=
 =?utf-8?B?NENZWFlvcW5seEFKUnhDeDlaVzFla2dGNWJTNzFZUjluNk55MmVLaFNYeVlS?=
 =?utf-8?B?Zis4NTVtVFNFZ3drVjdUTVZvZTRoOFFZVEpTS210Z043cklvcUZiL1VMTk5H?=
 =?utf-8?B?WERJUnlkcW1FQ2dMNFZWekhmSUh5RXZSaVIvNHM0TFRDN0JlZVd4QUJ3Nncy?=
 =?utf-8?B?QklkRHQ3T0RWZEIvOEE4eDN2V1dDNDFNbHd4OGczZnlYYVNZcEpJVXdRVk5s?=
 =?utf-8?B?WDNuWlhuU0RVaHB1OE1TZkpDYVpNTTZ2MjJwUDFtd0N0ek1abi9UeGg5SGti?=
 =?utf-8?B?ZGduc2dhWFJnbWQxdFgwUWFkKzJTUVQyWnFDdDN1VXBXbG1OQ1lPdDRwK1Na?=
 =?utf-8?B?eUxzMjdMYUFIUTVCMHhvdnRiWlR1WTRoOVkvNEEycmNtQkl4eDlPYlF6WXBx?=
 =?utf-8?B?MURSSHJyeU5tVWdZVXZvK2VhQ25xZWZKejlDUnhKMGgyaDI5YytZZm43MG1D?=
 =?utf-8?B?ODFwQW9SOUQ3citKTjZ0N01lOFdQeDJXclhMNlB0blhzQllCZnpGUXJoZW85?=
 =?utf-8?B?c0liMTVwREVPck0wOTNCZVJ0Y1lKbXV6dmlVenJmTDNzZnpDdUdCN01JTHZ4?=
 =?utf-8?B?U1lvc1AzT0g0aGVRaVVHdW4yb2JoZ2VEaWFUdGxLVkJpYnZGRjFLYjd4bWkz?=
 =?utf-8?B?S2pPWW1zVXpneXNJTGxKUjJhNGViSW1sMVl0NjBvTkFWNFJia0ZNUlBody9s?=
 =?utf-8?B?THV4RzVFK0sxQmlCTjhEbVJVSnhPNVNVSkZGU1piM1Q3bFl2OWxLRW1EejMr?=
 =?utf-8?B?QVVwK1VIeENVK1FFWHZNUlIwS29oaTQvRlhnN29RaDNGcE9CWGJVejNJdlJh?=
 =?utf-8?B?bFhad1ZBT2NNWis3NnB3SXJaQ0l5QkJ4TWJhdTRnaTVMYmgyQkJiV21paldM?=
 =?utf-8?B?L29KZndzSXpsdVpGN1Z3K2dRV2V5U3NWbUJsM1BJakdlanYwNkRzRTN2R0s0?=
 =?utf-8?B?RFBJd0NyNytxSS9ReFQ0MSszeWoybWIvQTNsN3FBTWp4bktxZXFBMkdFcUgr?=
 =?utf-8?B?UjMybUxJOVg3QnZpZjU2aXBvZ3hrMkVZOVVUcjYwalZSWStyUGJhRzZ2bXIv?=
 =?utf-8?B?Ti8rd0tPSnptaUExampZa0pOeXd6a2dVVWdDVVp4S1M2cEc4c1NxQTdNWWVK?=
 =?utf-8?B?WFpVcndOZjBDL0lKcWtmWEpDOFNvVjg0QWE0c05hYnF2TGZJL1dqWTJOOTRp?=
 =?utf-8?B?M1pya2tpM3pQOGVRNnZwMGp4eVRTc0UyTk5JQ0VJeDFmUk12VWpEODd0VkxG?=
 =?utf-8?B?cFV6V1R3bVI5UVYvbFdlOXdMakpLZ3FXL0RnOEQvaU90clJKNEhzVEc4b0dN?=
 =?utf-8?B?eXpicDgwdWovTER6d0thSUUyckdFZTFhMm45WVNWSFh5eE1kd2ZQOGVhWXZJ?=
 =?utf-8?B?M1FlMEVMeGROV3p1YzVLOTZpMFMvOVprM3Npa1k4RkpubFRYM2MvbXRRdm4x?=
 =?utf-8?B?UWcvd2k5VUxiK2lpdGcrZk5sbkd3Tms3Y1pjaWV1emNLeC9IUTBQUEFQaXZp?=
 =?utf-8?B?UnhKUGdFMEdmd3NqeERDeWsrTDIxQ3gvN1owdGhvODYvYktGQVRTRUxvUVVp?=
 =?utf-8?B?Q3owL1h2QVlDVnJFTSttUFZkbDJjWHBIdzE4ak02aTU3TDNPbXpZNWtxYVBr?=
 =?utf-8?B?bUR4UjU5SkFLZ0VRdVlyMjk5b0FSNzhMK0Zpb2FpcDVPbW9lRk15Nlc3b0ht?=
 =?utf-8?B?RmFNcE5NajY2RGRvNmx5ZEt3L0NzcmlRUyt3Uko2d3IvZ21xWTJTSHZSVzIz?=
 =?utf-8?B?VmZ4QzhqL2dXazJ4U0htcXBXcnE5b21GWHhjYjE2WjhvMUJ4bzJleDhXSUt3?=
 =?utf-8?B?WjNhVGJxTGtrZ0thWkN4Zm5ramlXVTdieUtVUGZmZ01ZUjNBMzliREVrL0ZS?=
 =?utf-8?B?MW5iVGcxZ3JPSThvVXJ6Qk1RcmJpMjlRbXdFZEdPUHJqZzNIZTZXZ3MyQ2p6?=
 =?utf-8?B?U01EVzhaSkhzRzdZdmF4UFhLbVBLSjR0SlpDMUJLc0ZkTlVPaUIvNlY4VCtU?=
 =?utf-8?B?RUFWdk95ZzJPUytZdlpXR1U5MWEvTXNYcVMxOGNYaXJBdDJ0WlRKU0JDUnVJ?=
 =?utf-8?B?VEp4ZHJzbUlrUlpBNmt0VHF6MHBYLzB3eUJJYm1rSlJNTkZiKzUzSzUwMHBs?=
 =?utf-8?B?ZTVJekVxYitqTkxuc2J3cG8zYVFzWHVhYkhmc2dBTXJvNXZYNUVjSWZ1NHVH?=
 =?utf-8?B?RmxIQjdsSVhlbFVzdm9hbGRsS0hLQkFDcjJXREx1YW1TOHRNR3ZuYnlkWi85?=
 =?utf-8?Q?GpJ6UjyhtZ209fUUC1?=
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
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE1PPF994939445.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff211f2-1e60-4b45-7f25-08df4eb5b950
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 07:44:11.4905
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WnTkhpFQ1fz+DOeu4DNOYoQi4+Wz1RmZwqrBkPzLUyRW6g/X6oHIb7nNTABqMDpbkKisw1sW2I2NqsDVx2t93A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPFA9A310A67

DQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogSm9leSBMdSA8YTA5ODcyMDMwNjlA
Z21haWwuY29tPg0KU2VudDogTW9uZGF5LCBOb3ZlbWJlciAzMCwgMjAyNiAxMDowMiBBTQ0KVG86
IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaUBrZXJuZWwub3JnPg0KQ2M6IFZpbm9kIEtvdWwg
PHZrb3VsQGtlcm5lbC5vcmc+OyBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJv
Lm9yZz47IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+OyBLcnp5c3p0b2YgS296bG93c2tp
IDxrcnprK2R0QGtlcm5lbC5vcmc+OyBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+
OyBBcm5kIEJlcmdtYW5uIDxhcm5kQGFybmRiLmRlPjsgQ2F0YWxpbiBNYXJpbmFzIDxjYXRhbGlu
Lm1hcmluYXNAYXJtLmNvbT47IE1TMTAgWUNIdWFuZzMgPFlDSHVhbmczQG51dm90b24uY29tPjsg
TVMxMCBTQ0h1bmcgPFNDSHVuZ0BudXZvdG9uLmNvbT47IEh1aS1QaW5nIENoZW4gPGhwY2hlbjBu
dnRAZ21haWwuY29tPjsgTVMxMCBZQ0x1NCA8WUNMVTRAbnV2b3Rvbi5jb20+OyBsaW51eC1waHlA
bGlzdHMuaW5mcmFkZWFkLm9yZzsgZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LWFy
bS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9y
Zw0KU3ViamVjdDogUmU6IFtQQVRDSCB2OSA0LzRdIHBoeTogbnV2b3RvbjogcGh5LW1hMzVkMS11
c2IyOiBleHRlbmQgdG8gZHVhbC1wb3J0IHdpdGggT1RHIHN1cHBvcnQNCg0KQ0FVVElPTiAtIEV4
dGVybmFsIEVtYWlsOiBEbyBub3QgY2xpY2sgbGlua3Mgb3Igb3BlbiBhdHRhY2htZW50cyB1bmxl
c3MgeW91IGFja25vd2xlZGdlIHRoZSBzZW5kZXIgYW5kIGNvbnRlbnQuDQoNCg0KT24gMTEvMjcv
MjAyNiA4OjE4IFBNLCBNYW5pdmFubmFuIFNhZGhhc2l2YW0gd3JvdGU6DQo+IE9uIDIwMjYtMTEt
MTEgMTU6MzEgKzA4MDAsIEpvZXkgTHUgd3JvdGU6DQo+PiBQSFkwIGFuZCBQSFkxIHVzZSB0aGUg
c2FtZSBwb3dlci1vbi9yZXNldCBzZXF1ZW5jZSBpbiBVU0JQTUlTQ1IsIHdpdGgNCj4+IFBIWTEg
Y29udHJvbCBiaXRzIHNoaWZ0ZWQgMTYgcG9zaXRpb25zIHJlbGF0aXZlIHRvIFBIWTAuICBBIHNl
cGFyYXRlDQo+PiBkcml2ZXIgZm9yIFBIWTEgd291bGQgZHVwbGljYXRlIHRoaXMgbG9naWMsIHNv
IHRoZSBleGlzdGluZyBkcml2ZXIgaXMNCj4+IGV4dGVuZGVkIHRvIG1hbmFnZSBib3RoIHBvcnRz
Lg0KPj4NCg0KLS0tLS0tLS0tLS0tLS04PC0tLS0tLS0tLS0tLS0tLS0tDQoNCj4+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL3BoeS9udXZvdG9uL3BoeS1tYTM1ZDEtdXNiMi5jDQo+PiBiL2RyaXZlcnMv
cGh5L251dm90b24vcGh5LW1hMzVkMS11c2IyLmMNCj4+IGluZGV4IDBiOTk3NmZiMTVjMS4uYmM3
MDYzNTZjNDM0IDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVycy9waHkvbnV2b3Rvbi9waHktbWEzNWQx
LXVzYjIuYw0KPj4gKysrIGIvZHJpdmVycy9waHkvbnV2b3Rvbi9waHktbWEzNWQxLXVzYjIuYw0K
Pj4gQEAgLTEsNiArMSwxMiBAQA0KPj4gICAvLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BM
LTIuMA0KPj4gICAvKg0KPj4gLSAqIENvcHlyaWdodCAoQykgMjAyNCBOdXZvdG9uIFRlY2hub2xv
Z3kgQ29ycC4NCj4+ICsgKiBOdXZvdG9uIE1BMzVEMSBVU0IgMi4wIFBIWSBkcml2ZXINCj4+ICsg
Kg0KPj4gKyAqIFN1cHBvcnRzIFBIWTAgKFVTQjAgT1RHIHBvcnQsIHNoYXJlZCBiZXR3ZWVuIERX
QzIgZ2FkZ2V0IGFuZA0KPj4gKyBFSENJMC9PSENJMCkNCj4+ICsgKiBhbmQgUEhZMSAoVVNCMSBo
b3N0LW9ubHkgcG9ydCwgdXNlZCBieSBFSENJMS9PSENJMSkuIFRoZSBoYXJkd2FyZQ0KPj4gKyBt
dXggb24NCj4+ICsgKiBQSFkwIHN3aXRjaGVzIGF1dG9tYXRpY2FsbHkgdmlhIHRoZSBVU0IgSUQg
cGluLg0KPj4gKyAqDQo+PiArICogQ29weXJpZ2h0IChDKSAyMDI0LTIwMjYgTnV2b3RvbiBUZWNo
bm9sb2d5IENvcnAuDQo+IEFyZSB5b3UgYWZmaWxpYXRlZCB3aXRoIE51dm90b24/IFlvdXIgZW1h
aWwgZG9lc24ndCBzYXkgc28uIFNvIHlvdSBkbw0KPiBub3QgaGF2ZSB0aGUgYXV0aG9yaXR5IHRv
IGNoYW5nZSB0aGUgY29weXJpZ2h0IChub3QgZXZlbiBleHRlbmQgaXQpLg0KU29ycnkgYWJvdXQg
dGhhdC4gSSdsbCByZXN0b3JlIHRoZSBvcmlnaW5hbCBsaW5lIGFuZCBrZWVwIGl0IHVuY2hhbmdl
ZC4NCg0KSGkgTWFuaSwNClllcywgSSdtIGEgTnV2b3RvbiBlbXBsb3llZSwgYW5kIHRoaXMgcmVw
bHkgaXMgc2VudCBmcm9tIG15IGNvbXBhbnkgYWRkcmVzcyB0byBzaG93IHRoYXQuIEkgc3VibWl0
dGVkIHRoZSBlYXJsaWVyIHZlcnNpb25zIGZyb20gbXkgcGVyc29uYWwgbWFpbCBvbmx5IGJlY2F1
c2UgdGhlIGNvbXBhbnkgbWFpbCBzZXR1cCBnb2VzIHRocm91Z2ggYSBwcm94eSwgd2hpY2ggaXMg
dW5yZWxpYWJsZSBmb3Igc2VuZGluZyBwYXRjaGVzLg0KSSdsbCByZXN0b3JlIHRoZSBvcmlnaW5h
bCAiQ29weXJpZ2h0IChDKSAyMDI0IE51dm90b24gVGVjaG5vbG9neSBDb3JwLiIgbGluZSBpbiB2
MTAgYW5kIGxlYXZlIHRoZSBjb3B5cmlnaHQgdW50b3VjaGVkLg0KVGhhbmtzLA0KSm9leSBMdQ0K
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fDQogVGhlIHByaXZpbGVnZWQgY29uZmlkZW50aWFsIGluZm9ybWF0aW9uIGNvbnRh
aW5lZCBpbiB0aGlzIGVtYWlsIGlzIGludGVuZGVkIGZvciB1c2Ugb25seSBieSB0aGUgYWRkcmVz
c2VlcyBhcyBpbmRpY2F0ZWQgYnkgdGhlIG9yaWdpbmFsIHNlbmRlciBvZiB0aGlzIGVtYWlsLiBJ
ZiB5b3UgYXJlIG5vdCB0aGUgYWRkcmVzc2VlIGluZGljYXRlZCBpbiB0aGlzIGVtYWlsIG9yIGFy
ZSBub3QgcmVzcG9uc2libGUgZm9yIGRlbGl2ZXJ5IG9mIHRoZSBlbWFpbCB0byBzdWNoIGEgcGVy
c29uLCBwbGVhc2Uga2luZGx5IHJlcGx5IHRvIHRoZSBzZW5kZXIgaW5kaWNhdGluZyB0aGlzIGZh
Y3QgYW5kIGRlbGV0ZSBhbGwgY29waWVzIG9mIGl0IGZyb20geW91ciBjb21wdXRlciBhbmQgbmV0
d29yayBzZXJ2ZXIgaW1tZWRpYXRlbHkuIFlvdXIgY29vcGVyYXRpb24gaXMgaGlnaGx5IGFwcHJl
Y2lhdGVkLiBJdCBpcyBhZHZpc2VkIHRoYXQgYW55IHVuYXV0aG9yaXplZCB1c2Ugb2YgY29uZmlk
ZW50aWFsIGluZm9ybWF0aW9uIG9mIE51dm90b24gaXMgc3RyaWN0bHkgcHJvaGliaXRlZDsgYW5k
IGFueSBpbmZvcm1hdGlvbiBpbiB0aGlzIGVtYWlsIGlycmVsZXZhbnQgdG8gdGhlIG9mZmljaWFs
IGJ1c2luZXNzIG9mIE51dm90b24gc2hhbGwgYmUgZGVlbWVkIGFzIG5laXRoZXIgZ2l2ZW4gbm9y
IGVuZG9yc2VkIGJ5IE51dm90b24uDQo=
