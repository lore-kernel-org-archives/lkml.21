Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760510;
	b=r/J+1kp1mnW3ohgPqWSQPh9tvAJXeO9en2A82j01zH/OXbP3BmpPgHygDQCeQSu09xg2
	 fkVEsUkWiduWi/mJOTUOk8O+sDkzBil7GYFHNidfyMgeZdTKHKyxiaXw+Njmb8oRvTADo
	 HDNsfGiJLpR7ZjNwAtZnp6QlBehG13SF8ur6KzdfYCmfI0sIfI8O1NxMKYaQ4VdfTUnq1
	 4JIPw7eNTXyoDmBPOG8EAOO2B/SXWPU7BlicmmHX8z4OJsp2JeDy7KkAiGztqgk3lFcN/
	 v94f+856quVOI19qEiFWmVu6s0pDdYT5uZkmT14xLq1tn4WWaGF/FhDMNQGbGOJQNOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760510;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rdz86B6jljF5cCeRcupz2WUq+phZ2oK5Y2CBeyZUjo4=;
	b=XRR1N3G1p6prTTLTH0AOibBRhyG/SvMvi6NDYf85JxU5Errp0YMAvRrlBjRS4/J9CUC6
	 I1EoH4JSgLdObe9PrH+YVRCf9rkgQ8I2GMhxWSPnZg0//w6lvmrS8iARZnrbrb43SoL+h
	 VBl198aDEQ2c7M2E7okjUq2nTgu6ld/beqVezaAoBs49v63V7AUx1r8Inj8UYhDR6oVxU
	 Uh2hNxVxrJf8RjJgAeKHxt8gFu1ZqPOH5Q6zBmwp7THTPKXHvARR0BsOWDYKiI/hgesU3
	 m+X4BAk+SJT3kU5ulKOpiupS1mrNJN1IHMUgs/37eA2HpTFmKwJ/6Zfb55FPF4LSSew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=seql0Mse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.81
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013081.outbound.protection.outlook.com [52.103.51.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310D0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 310D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=seql0Mse
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDCDbwKFt1u/gFyDLGhoEybhQ4IiRTfNkNorXhNUCRN16nZs72WrejFJkDQaXXuK+qqhZR1LXv0tCOsSMaZ/N+mfgQHZomCLco3Wytaq/bygWJaVTNsK+/T/PhyGSrhdiGLoe0OGiuxJJ7SHaoAnc0L3rYAxDHtVSes/kBO+qr7oJXK7HrhrVeqiTL9/A1U+0EhZsFYQra1swXnPhoXOCU8tLJkD+fR/ZfudS1y8rMx4OkTDh4G3fd4/z6W+aCZ5L0gpBclMW36goeY8wy9inJazPvHCL5rsGfYyvuuL1BOQBCBzLJGoESg4xeN0gb1+6tZiVoE3CRrBu4L0dUy0jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rdz86B6jljF5cCeRcupz2WUq+phZ2oK5Y2CBeyZUjo4=;
 b=eis6nHBXHZGZWfFUyyb0IJ8NZwei/bzgE1UrlZ+YRdesKz/y5PYjf580L0bjuSpPXZNUq7RH8HrVvbDRH7Q4b3yjgrlblUL79rOQtnFMZyk7aV8aOhsjH2IXrGIAGEjz4eBa+FB5tXCsG3mXWsmrc4U4i8T5biXJXvqesQkiXkNxVgcQ4lRAFoLLk6G44gvQnsBDCFU8MKYlgDKyA+VTTtNAoHa4c81pqkMSCyQVHnAS4JdOkzHYIedp0PtnT6VjedO+xD3cY7+ozCzkNSgiKxZU60HfvCoWdQh9D6ct7ROjNcOv8S6CFgyi/6M2c+ji8tewhY25oXBxw+ZD4+8BmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rdz86B6jljF5cCeRcupz2WUq+phZ2oK5Y2CBeyZUjo4=;
 b=seql0Mseq80ku83FWICuAsgzoA/8sO9FWjX4xwMlxS/HKxs19be2JTEeDC9rOPYfZUP1mtO0/teGOXolu4HdzmPKD9P6Dw3IBa2aJgT5vTGgulckKYgJKzzaugmPz+7yYWPOLa/YlMkEFcARMXVGIsXJjGWdl1DzR9hz8GVzfybBNEYkRgFchgQAN416Scbk587B8ATrWYz8rv/KjhG37rSiz1ZSU+/fTK2oR3psxUtKE72FeYlDZlp8m6ApgGeBy/6JRjacE6ycH0Kpm/R+hPDBGkGPIAC/L6TpAIxgsOv8siI2x2M1imyCWwBp+os88zefnVzmqZLjMfSgBR8YHA==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by GV1P191MB2195.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 23:41:44 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 23:41:44 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Kees Cook <kees@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Christophe Leroy <chleroy@kernel.org>
Subject: [PATCH] lkdtm: report XFAIL for EXEC_RODATA on powerpc
Thread-Topic: [PATCH] lkdtm: report XFAIL for EXEC_RODATA on powerpc
Thread-Index: AQHdmYB+cp+6Z9Wu8Uy5ZC5euE0GXg==
Date: Thu, 31 Dec 2026 23:41:44 +0000
Message-ID:
 <BESP191MB2872DFBAFC96F15EBFFDB767D82FA@BESP191MB2872.EURP191.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|GV1P191MB2195:EE_
x-ms-publictraffictype: Email
client-request-id: f9e3d6b8-7c68-4fee-afd2-298ce85239ba
request-id: ce470b5a-e129-48d4-2386-08df6797a0f4
x-ms-office365-filtering-correlation-id: ce470b5a-e129-48d4-2386-08df6797a0f4
x-ms-exchange-slblob-mailprops:
 30ekHghIwFoGqEgxaY/OAvK55SjXyV7lpTZDpUNIE3BwF9meYmqJEqYUjeyYNcBiJSpAdOJtw827vKc0oCQiM/E06Ze3jI3ofN52QJM3aS8wYXfQkTQD/qjVyNPo7fzXhWdthcPBuLwWPlH97VfI101C7RKb/yhOHWwvBa4AAYanEovrsOkKoMf0VAZbFpo6pAuDF9jYYrU9sukEwQUyI15Cl52tVACJ5zo1xdAwqbkTpE6OZx7YuSmmGX+Ijv0b/YtQ5ot3ZDkfGvxh4wGmjpjFDhdYECW9QulTEdbu02B2ZNjCKF6uXnLYgiVOjH6jxG0lH7d2Jxl7V0AoNtO+rG6WhFmIrqKzSledjbLEHP0N1GlD9tVxXya810xqbUtvHemv6xlBJC2sd8/u4ilH9wEc4LApT/YCx8qRa9bLHCEGDubC2QanY/NgY9bvJ2RD1L3co9A22qZzngKiB2JNGtpZLbiQ0bTXKuI0Q5fUUgN3bksEDO3VDX9kCJErf6nmFMwvvmTsYUyStu2Mhk9ulT5dA53vFJAaTDn8f8R/V3DJWeiOUP/j07DznAZib6sg529S3Xef4bGzZ0ec9tnY9TyAhGSnXqWsJqLVmC3JyhEGQbutE+QBT5lhJUGsj+r7Ln+fganm3ufE3L4YsslWMKLds8kPivs0Rc+nLRSYAFZmP4fADJ/LYf+PnQxyiiBkuWzTvLhc729ifYDvT5rOyRQ4FNM9lqvdXw0PxvPrdNt1Mnl1p8kLxD8qq9DAsGXq
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|22091999003|15080799012|24021099003|24121999003|38102599003|4140399003|4040399003|22141099003|31061999003|41001999006|8060799015|8062599012|19110799012|39105399006|261223233016899003|40105399003|26121999007|1602099012|3430499035|102099032|440099028|4302099013|3412199025|26104999009|10035399007;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?EMOYu+pTQRJbGkUVFipMnGDITMI4M+oKfiL3Io2g7R30tDSjIHA3Gty9fFqx?=
 =?us-ascii?Q?HKU2IBWNWxme+8uxEwk64tP4cV5azg0hbAk+7Cv32hONxRVDCnRRteZDEhAy?=
 =?us-ascii?Q?ooDCFGetAHYEr+wS0iD/7G797BrcndDcEfbTtIqfrbL3s2HMHpwZEWlpTsqr?=
 =?us-ascii?Q?9YxMiKWshcqzgUmacpNiLoW1YPMvYPNS59USNhEetH/hhiKU34XNJN4tVHFE?=
 =?us-ascii?Q?NJJrkS/+j39SfrYl7Iu+pB9NIfzp3/KO6zmNyoh1OvptfguRtjhBbhIOLav+?=
 =?us-ascii?Q?NhYcB1UUG6mrnRj1V/YqZJB3maMP0LTddb78BwpBhph5vng33Mh8YZ+MXoa3?=
 =?us-ascii?Q?gO7ddH8CJWO1o3jtXJpjmrznX73acFvav/kYsuHS745neQ32lzaC9C7TUSmc?=
 =?us-ascii?Q?CtctdleyxfN3SHnFWYV/9JbjH+0puebTDij5CFnKjkjjIaNfnE4qiHi45I1n?=
 =?us-ascii?Q?1BFUv04zEJUn1ert1/aL5kOsSdwjbQWjPx/IfAHTpw9rPhQG6cmf/7Gso6TJ?=
 =?us-ascii?Q?AGju+pC4ivefLjun9gNJKuf/p/ZD6NOb0MmjeJyFnqRJ41Ob5OnDziIAZnKD?=
 =?us-ascii?Q?OnVrGIitb0JcO4H+x36qUmqsTZBudAm/FB7A+lfn5D7p8MGUbJt6jq52flcT?=
 =?us-ascii?Q?iAvt7ynwIqhFV4BA1J51+8g99yhs2zzVsiOaPig4xPcKeuCBofE8VtiVasdy?=
 =?us-ascii?Q?pTKUfAM+mQx9+mrsomQ7PeST4KZkO12BpyTkS6efVwhGozrXhEoGvH6EZ+U0?=
 =?us-ascii?Q?6zS1E5Z1+yJTBVodVwD7z9Q5ZeTUOALD82Z7Pgg14FrwAJR/esEVMkw8KuEF?=
 =?us-ascii?Q?9WMyO7cmtYwOcnZx3fZhWDyGM9BH9GC2hJRrktnSpBl2hV0x2HbiC624VmZX?=
 =?us-ascii?Q?xu78zYo3LnijN9pJrpvvsehhskrhDtuxvf8416NsxN1XXg79TGTZXnQdCDq0?=
 =?us-ascii?Q?5pXEdYvzodev5q0KO6KDGbqNHgYoXDXnLAuxQ/kIehjAjcnlctSmCSOK9KBP?=
 =?us-ascii?Q?Fy3FzLt7TsGVcQi1LwrPbAguQZoZx+8S5ntTPOlFnKYfklXqty47qUdwjnBf?=
 =?us-ascii?Q?EiC/7SJld5GUjOkz8n7H1vm31zRzBIn3TVONKLEUhLusrSovLoKOZks8scKJ?=
 =?us-ascii?Q?ikXipX+Nd+tTsWgtn3I9f2I0busam0bdPWUMfg3RmV6W6+SvpEfr1UWEZmzd?=
 =?us-ascii?Q?p2kRtAU0RBgQ0m1CUQFEzXWYH7lApBvuC+Mbew=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?N7rMSXwmccmR7VEmXXKpHz9pc5GtshMM80x+6wn2Qe0IE1VjHw8ulK4yFPbw?=
 =?us-ascii?Q?fafsmIAIvRvvrsSU6ZfVtu2KehUmW8TudGbCJhSMg7KNqc3Hu/V9YUQknbCu?=
 =?us-ascii?Q?Gm+xwBzmedNUloFpoIzg+s01hfPz/MG7yA41lrurS0tCs0TrAmToHdAJVeYc?=
 =?us-ascii?Q?KllwziFWmR4vezdgZ24QOPOdPECPvzkOZvSHyohKRk3AOwpNnikfD3VDGBS+?=
 =?us-ascii?Q?CXiNCCSDUtMmQCWTqe0lbri6wTXnuueAkdQaNmpF5cz3v82GhZTRubZJElKB?=
 =?us-ascii?Q?I0e2bHt1K23OePtFFu8a0FPiF6JtHbxPyXp1vCmXLcrDG229S/dWz4gTN4dH?=
 =?us-ascii?Q?lh6FHIpW2MEtpF0iFEZv28p+7kT6SckcRuOaum0awnP0WbKy9Fiwnus/5iki?=
 =?us-ascii?Q?2XudhjjSqk3HqUfx4l/rkA3U2OnLYwF2atSAHL9xOxZm2zu1ZRMaxENo9C8n?=
 =?us-ascii?Q?MCS5M34iLSCEbvIimOELWC5XOSC8+0FUaVj4JMG3j/Nmi7dL/eOe4VNnB+JH?=
 =?us-ascii?Q?b5CHwNvGFj749DIPGKv/lQid0nssrq0AHi7CwYEn//ewET7YT63yML9JJdd3?=
 =?us-ascii?Q?m6S2H3IV5vKePldR3//iyRU7uCcXsJAapUO1JdkiRHmJHGtH1U6uSkhtrHAq?=
 =?us-ascii?Q?LoLRCZtJd43AKwktAR+aoi+BfvyabWHodNg6ejKgOehQBaDy4acLt0pU3Ic0?=
 =?us-ascii?Q?vM7iSa3EecB0XMVNi0mAKfMqcTqig84wKlPeOcAi3SbAgKXxab2uOQfiZzSz?=
 =?us-ascii?Q?q+Oq5V7xBnR35a8lVp/ozBF07LCI5bYXz+6Rk/F4j1+AO1jXKgeTcR3+wP0a?=
 =?us-ascii?Q?kaXktJpzWObKJCoKwir2Tdzhni5XaPOCLiE4OzBsShXaxPiqXWD0MOTIDLYT?=
 =?us-ascii?Q?vJb+PWw8maEyiSZPZaXTBLDpFoZqwRy3tl5OkxLwbSdg+QsE1tMCHx5Po7Yb?=
 =?us-ascii?Q?cHm5BeTpS4DdNRtesOOyawRAjnYHFabsNYJcQCnaPSBdl1JkEaxOIvloAWMo?=
 =?us-ascii?Q?reImJ6n5mgRJzInoVVsfHPy19O0IWe90hHaBnIG1q2FHsCFYPY2uKMObQaJX?=
 =?us-ascii?Q?Xqw+ech5L9E0lYzrrwqLcxLLhRpvzGnPwRLMK579ZDIaD1rEiEosEPhWjkxT?=
 =?us-ascii?Q?A1JMcwINsM7gdWeo9eTvVWO+5BicCQ3n8V7njgkIFCznGmXLjS5hY22hU5dL?=
 =?us-ascii?Q?Zy2jtToptEVpTHwE3IKDGAGAvgpR/+T5daTzRX9OSETfLaIoS9RYZulKwZ8N?=
 =?us-ascii?Q?JLZgzy2hSha8ZNp5fGaO022aL8Y1XP6TPnrfsAe+6kTz1KNyUqg2DzPG+tDG?=
 =?us-ascii?Q?3wNEorbQIel0WSW/yM4j5pQFOUwsi61oTSSm1BU3vLx2wkxU7r9ibabU9k/Z?=
 =?us-ascii?Q?Wd2uq7g=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <097D6038050C774992D1D71E97D36F14@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: ce470b5a-e129-48d4-2386-08df6797a0f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 23:41:44.7916
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P191MB2195

Hi Kees,=0A=
=0A=
EXEC_RODATA reports FAIL on powerpc because powerpc keeps rodata executable=
=0A=
on purpose. hash__mark_rodata_ro() maps it PAGE_KERNEL_ROX,=0A=
radix__mark_rodata_ro() only clears _PAGE_WRITE, and mmu_mark_rodata_ro() o=
n=0A=
8xx uses PAGE_KERNEL_ROX as well, so executing rodata succeeds there by=0A=
design.=0A=
=0A=
The patch reports XFAIL on CONFIG_PPC instead, which run.sh already turns=
=0A=
into a SKIP, as you suggested in KSPP#167.=0A=
=0A=
The powerpc path is not compile-tested: I have no powerpc toolchain. It=0A=
builds clean with LKDTM enabled on another architecture and checkpatch is=
=0A=
happy.=0A=
=0A=
Thanks,=0A=
Mahmoud=0A=
=0A=
From 3677c61ec8ec2106a6dc92ae5ebea1ee4b18513e Mon Sep 17 00:00:00 2001=0A=
From: Mahmoud Ahmed <petv11@hotmail.com>=0A=
Date: Fri, 1 Jan 2027 01:40:27 +0200=0A=
Subject: [PATCH] lkdtm: report XFAIL for EXEC_RODATA on powerpc=0A=
=0A=
EXEC_RODATA expects executing read-only data to fault. powerpc deliberately=
=0A=
leaves rodata executable: hash__mark_rodata_ro() maps it PAGE_KERNEL_ROX,=
=0A=
radix__mark_rodata_ro() only clears _PAGE_WRITE, and mmu_mark_rodata_ro()=
=0A=
on 8xx also uses PAGE_KERNEL_ROX. The alternative is splitting the direct=
=0A=
map into 4K pages, which costs memory and performance.=0A=
=0A=
The test therefore prints "FAIL: func returned" on powerpc while the kernel=
=0A=
is behaving as designed, and the lkdtm selftest fails there.=0A=
=0A=
Report XFAIL instead, which tools/testing/selftests/lkdtm/run.sh already=0A=
turns into a SKIP. Kees is fine with arch-specific XFAILs here, though he=
=0A=
still counts the underlying situation as a failure.=0A=
=0A=
Link: https://github.com/KSPP/linux/issues/167=0A=
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>=0A=
---=0A=
 drivers/misc/lkdtm/perms.c | 11 +++++++++++=0A=
 1 file changed, 11 insertions(+)=0A=
=0A=
diff --git a/drivers/misc/lkdtm/perms.c b/drivers/misc/lkdtm/perms.c=0A=
index e1f5e9abb..96c605604 100644=0A=
--- a/drivers/misc/lkdtm/perms.c=0A=
+++ b/drivers/misc/lkdtm/perms.c=0A=
@@ -204,6 +204,17 @@ static void lkdtm_EXEC_VMALLOC(void)=0A=
 =0A=
 static void lkdtm_EXEC_RODATA(void)=0A=
 {=0A=
+	/*=0A=
+	 * powerpc makes rodata read-only but leaves it executable: hash and=0A=
+	 * radix both map it PAGE_KERNEL_ROX, and so does 8xx, to avoid=0A=
+	 * splitting the direct map into 4K pages. Executing it is expected=0A=
+	 * to succeed there.=0A=
+	 */=0A=
+	if (IS_ENABLED(CONFIG_PPC)) {=0A=
+		pr_info("XFAIL: powerpc keeps rodata executable\n");=0A=
+		return;=0A=
+	}=0A=
+=0A=
 	execute_location(dereference_function_descriptor(lkdtm_rodata_do_nothing)=
,=0A=
 			 CODE_AS_IS);=0A=
 }=0A=
-- =0A=
2.34.1=0A=
