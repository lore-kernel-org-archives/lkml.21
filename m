Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797798033;
	b=UXsyRXwf2/7q60n3zQmGIwL9dgQl7HCIc5YCNJHpZFmE1NqTuBehQHVs1Uo0YZDof3qi
	 nENalm10dFKXz9vNqK3upKt1nN2GzeJjNzcqaXy0hGH7cBy8v8zhkn7P/FRjVO3HUlYhw
	 QPvh6BHjFeFxN/lblv/cviz/dCSgQnHCXmULwNyGsR2Gkb0m/UvO9KSvHzVJ463hkoKGJ
	 WSMQ2EksyR3jiagRsa3sCVRlHXHPyM03y6mEl0lH45TgIAX/xAiFa3a3hW4yxkf9zJw/Q
	 QGoz9qbjRvc0YqFKRkjM+8XvoHfYgK9oLojgUb2Anl8NB76Al8+kkHD1sGqSiPy5wyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798033;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=3gnFycwBQ/Fse3Vq7f6zMi/EjVK7bNisJMFxZs5/LxY=;
	b=edzCPYlcZP/PqcW+tc+hUsIlNhLkPplY+wCJ4ppwUCqKZ/e719wfnetlaCj0Q1/wU46g
	 5JfZgtY210wrPmQYymNhlEJb0orMWe+dE+2dTaD5SSVIiTYRCzH5cm1aASTXXnmLrfZL2
	 f/SxCIZS7FRmw3OzmD3tu1seB9ZcDSB8LmQaUQXwjKePUSRIettC7Fo4dzh5rNnFJWBu8
	 OZ5Grx6twMcIHCAfh/cdKYbFTJ5rZuZjObg2gd4VKaGyvLxj2JjEg1Fs7C6o9x7esUCYx
	 bQYh2CoHbpyGNGiimVFhEngLy0npBZLLxpLAKDjWK6SmCkFTim2q/7BYUxCNtn+spJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Aw7Ydr0R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.2
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010002.outbound.protection.outlook.com [52.103.73.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC8C606A31A;
	Sun, 20 Dec 2026 20:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Aw7Ydr0R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlO4DA9cCy0NGkp4nJ/n8j+zTRFkfzqG9VdZ5SWaogmVL05iss14dHPEXRlXsZKrkb9AMJVy2eFuSttpthhf+CkpTGjzyBP+j4WbUC6XCbLXhsh40wda9Eu000qNCkj1Xdnff7mDTNUpO5RsCInZQ/oPZcP2vP/7rIqRDbgwGz8vHCJFT+DarLoGLuSrqTBLTzhZhIRboy/iqc253VG+XrmXUZ9w0iOhAFQDtxbW3s8/XzavxIYQqUrPbvD8aAltIp4TLx8P/C1fQrRtUM/XOMxuIQa/lwx3TjxpIGZm4ro95NpXloSnHcacJTxY7IFykz5pthvLtOf70zLfyTaJog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3gnFycwBQ/Fse3Vq7f6zMi/EjVK7bNisJMFxZs5/LxY=;
 b=pXOZuHpYTwEpPY5IfpANSrXodBgt+rLTBnF5yg7UFb2AcvcrfFpVgT7OWVzPOJ+4EgACi7t/ZslL1Dt4qDzcBMCEht0BfxV9h2Ye0qHV40xAQa5CY6MnUSgBNCbuB0NSDeWbYVjP+yAAPrNsMEAvkpft9d7XDAvVw6krmTh7g+y+8Dy2g6cdzKKqwD28af49K7S/SQYaHk1FXgrPAUkH5ZtfxTyzW5ErK2l7q2N+8/Vb8CY00JILutao78M6KjO+PRtLDY8R6uT9CQI9QOrHQoLYIGE7rgIMlI2sIs3J5JXDdD7PWSls5MEeaCshn69qt1afpfy7kOJ3NBL3hbFifQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3gnFycwBQ/Fse3Vq7f6zMi/EjVK7bNisJMFxZs5/LxY=;
 b=Aw7Ydr0RANW11wprz1hdCgp2FZ7zsYidZ30jnYJv+1h9Fgg32ByraVVoGgH8zEkxXzpm6ZX6H8CzH2iHitmGaYPDNYLGGRQdwC5oSNXqZl6rOoLj4KEfuyBtjYkfQYxt6mZ0cjNN4bb5tvGHKzn6KoiKsCPvUPk1M/hQuYtXdG0CfkrGcgKK/Q4jMYRRt16kft6PLSjI67Rgew6Febccbc77WviXt/r6anMWIGIIA3NPQcWn9JCEWoc9v6rH3NEwE7f9JXnZNlbolzpe5Hrua6X0RjtNyGRckr+mAxa5HblisOB7PgAJEo+af8g0hTIutFDhBzKVaWQdzjIalMXgtA==
Received: from SY5PR01MB10600.ausprd01.prod.outlook.com (2603:10c6:10:32c::14)
 by SY7PR01MB11162.ausprd01.prod.outlook.com (2603:10c6:10:333::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 20:20:26 +0000
Received: from SY5PR01MB10600.ausprd01.prod.outlook.com
 ([fe80::db5f:2818:b791:cc19]) by SY5PR01MB10600.ausprd01.prod.outlook.com
 ([fe80::db5f:2818:b791:cc19%3]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 20:20:26 +0000
From: Zhang Jiaxi <Z1529105815@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>
CC: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH v4 RESEND 0/2] arm64: dts: qcom: introduce minimal REDMI K90
 Ultra support
Thread-Topic: [PATCH v4 RESEND 0/2] arm64: dts: qcom: introduce minimal REDMI
 K90 Ultra support
Thread-Index: AQHdkL+MqyhUOsvZgUmBmF/Y1Uqb2w==
Date: Sun, 20 Dec 2026 20:20:26 +0000
Message-ID: <20261220-b4-warsaw-minimal-usb2-v4-0-85beb82cf1b6@outlook.com>
Reply-To: Zhang Jiaxi <Z1529105815@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY5PR01MB10600:EE_|SY7PR01MB11162:EE_
x-ms-office365-filtering-correlation-id: bb30917d-efcc-420c-31d2-08df5ed6af61
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|25031999004|24121999003|5062599005|12121999013|15080799012|24021099003|25010399006|31061999003|38102599003|8062599012|8022599003|19110799012|8060799015|26104999009|3412199025|440099028|4302099013|10035399007|102099032|1602099012|3071699003;
x-microsoft-antispam-message-info:
 =?utf-8?B?NXhVOFFmcW5tdTFqbmYraE9xY05zb0ZQQUltdnVDN0J2MVN2a0RXdkxOc1hy?=
 =?utf-8?B?T0NjUUNyY0RyTTdLNFlyZExXNDdSRE9ZQjVpU0FSTjFyN3lVZ2U1Rm5XbUJW?=
 =?utf-8?B?b0c5akpNVVJNT1Z4RFhlSktUMkZtOE1wYkZWeFFsTkRtVWJ4TnVrRTB3ZWtU?=
 =?utf-8?B?QlllZ1NvMENsVmVnN3NXdEdFUXpKYlhXMENJMnI4N0dBSEZzZHVhWmQxRXFP?=
 =?utf-8?B?dXpzSW1nNkJqOVdCRklYc1BObU1CNGQxb29xUEM4QzUyUVU0WW5PbTUrVS8r?=
 =?utf-8?B?WHQ0MU1UNWhrSDJuSU9HUWNCemUvZzRaVDlwRWxZUDR4NHZIb3grSndNaVU5?=
 =?utf-8?B?OXZ4MEd0aEZkeXQ3Q3pUSTFzUjFLMzg0Q1IrclhneXdtSElaeThaUjAwSjZu?=
 =?utf-8?B?TzRsRkIwdTl2U3BLWUxON28zNmtVM2hnWHNqeXl2cFNTcE1vWFhLcFNUZXRJ?=
 =?utf-8?B?Nk54OXh1ZnlnTkNFZ2FPbnltRnZZNm82djRveUI3Um5iNXFKbG9GN1BZZnRL?=
 =?utf-8?B?YTV4LzNOb044dnhJV3pxR3NqVHY3SE1pd3p3Mkk3TlBsdVQyL0U1aGRUdTlE?=
 =?utf-8?B?TUh2L1BBY09LVWJHWitvZWlFcmR2N01zQUhNY0FGT0tyem9qZWw5eWt2WGph?=
 =?utf-8?B?OEd0U3Q5Tld5Q1RhVW4vc1NIbVJYY1lFR2pzQ29RTFRxdW1pWmgvNEUvSFhE?=
 =?utf-8?B?SHd0Sng2R2xYd3NVRG1KaEdNVWpkSjRlR2tWWkFZQkI0NUNMNUhLZlEyYnlq?=
 =?utf-8?B?d1dXMXJGU2pmeGtjMC9UY1J5em1yenZCUTZIQjh3eG1aejFQdlB2d3B3TG54?=
 =?utf-8?B?Vkt4TXRlOG41Uys3dXM1TXlxSXBtWmdDNlh1KzBpU1N5S05yemxQQkt2R0la?=
 =?utf-8?B?RzY5bEdFSE5XL2RnczRsZWprL0RHNm1pZ0RiNThNVEVRdnVZMGNnRTk4WmRX?=
 =?utf-8?B?UFdLaWVtRVVWbFFwdVRjOFFoZ2xoR0psU2ViaVh2UnBGb01QdWdvWjFMai9y?=
 =?utf-8?B?ekRkZVY2Qi85RUN4cDhPMTdMRy9nbEV4S3ViMEswR1FkdmFMdU9rbjdmWWlt?=
 =?utf-8?B?bWpiR0tZT1N3NjdSUHRHazAxRHRkYWdXb0RDMXVKdVVyQ0dXakpzTHp6WWo2?=
 =?utf-8?B?MG80NFJmU3NSWEFiMDdrVlVCKzNNNXhqSGlQcUZubUNOWkFDQThvb1c0ZU45?=
 =?utf-8?B?bTNqN3JNMEEwLzR2QnBsNUU4YmZ6bXF4cmY5Q1BueExwMkU3ZWYyMmhIT2hL?=
 =?utf-8?B?ekhnMUcwWFMvUTZsS0JFck9Rd0Ewc3h1S1NGY3lUQ254TlVieERyOVlsMjhO?=
 =?utf-8?B?Y0lQWG92MTYxcGRtNTdDZlpOSVVLUW4yWlFNMlhjMTlJbTc2RGY3cFFJQW03?=
 =?utf-8?B?TEZDUGpMbCtlcjF6bHZzb0FkSnpHc3NuQTNFVm9raEovaWYrZVNFNUR0UjV1?=
 =?utf-8?B?RUF0alAzUlBTTDJDQ2U1NHVLcS84U3d0cDNSVEorSDFSdFRvdTlUTEpHSmpW?=
 =?utf-8?B?VHhGMXhSTGtBQ05Ed0dLTUNKT1hJK0NPTUU5Uk5nVnBQUkd2Rjh0bE5vc3FI?=
 =?utf-8?Q?CDwepxSFOajb+P7epmlUcALwk=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cTJ1enY0T0U1MDZha3E5S1lZbHBSTGlYN0poQ2lqS1pHZjZLTlpzcUhEYTRo?=
 =?utf-8?B?RkFlb2lEWmJoMDlnNTFPVlZSMi8vaEdlK3VRWGxVZGlDeW1EM0RyUE5ySlNy?=
 =?utf-8?B?MDJKb3dsb3BubU9VdlRWU3AzUENJZi9HQXUzR2kwSTNLUDRiSWtoQVR2WCtJ?=
 =?utf-8?B?eWF5eHJ6WEZIVW5SSWtuYWRQem53YTc4QVNMOU5XcmZOTEltWEdXTkgvNHli?=
 =?utf-8?B?NjJldnNxOWhJQWVIanpxV2FtUXhjWDZRYTR0WERCQk1kUW1yVktja2lHbk1s?=
 =?utf-8?B?bk9KdFJEY0VnSjYrZXUzVGFZdGlFMkVQUVg4WXdlS0xMdHdtanZCYzhCT1JE?=
 =?utf-8?B?WUxVUkd5ZTI5Q1JueHZmZVFOM1JzdHBuMU1TL3RmbloraHJuZ2tWaEhtTFR5?=
 =?utf-8?B?YVcrMTZlUnMweUdlNkYwQ1NFM0RRMjVVOW1SM0syaHFKWXFWdTd2TWlDRDRm?=
 =?utf-8?B?Vnp1TC9jaGpIQVByLzcwbU5zRzJoRTR1ODNkMWxNMFdGNWZ5TTNOSGpmSjdQ?=
 =?utf-8?B?MndYeGV3TmxQUFJuNjFBb1BmYTJPVmN0WCtubmErU2t0RGpVQ2JXUnI1L2xW?=
 =?utf-8?B?WHc2b3BkU2o1dzdnYk93R09teVY3OC84cW42TGY4NTJTZW04VXh6VElsdGND?=
 =?utf-8?B?Z3hDSnV4WlJBN2FJZHUzVVlMb3k4TW5UZW4ybXE5MjBxcDRwOTllcDFXUXJo?=
 =?utf-8?B?aUg3NTZkSjQreG92TFNyQ0ZTUFFvZDdiVzFSQlB1ZzJkbWlQOVhWQ043TFFo?=
 =?utf-8?B?NWtFVURpc1RqVlMySktpUEFaaVQxcHlNMmNSUVErSjkvZDJrWUNHdjF3cUlE?=
 =?utf-8?B?bDdvNURPdkhPdXNXS2pQSWttTkY3OXNFNWV6aVhyaExFZk1xa1l0MHRZUEsz?=
 =?utf-8?B?SGxBVFoxZnFjMUNoV1NId0oxVWFOdmhidVd6K0V1VHg2N2FoUlUxK3lHTjVR?=
 =?utf-8?B?TkQxcnNoTlREVnZPODM3UlpaaGlUVzR5Uzd0SE1Fb3RhbkFJWWR5ZTJQbG93?=
 =?utf-8?B?MXlDTk5TZXp3K21kbXhlSCtIcHNUV0JXTG5MU3YrbnFYZlc4aFkvRjFTSUFR?=
 =?utf-8?B?SlJ0L0hmSkJEMzV3SnY2L3FCNEx1bjhVWTdVUzBoamhEWUlBTEJ2aXRnSEtr?=
 =?utf-8?B?Qk1lay9KVEJyOXZWeTU1NGJlYjdBVnlLaHJRaU5WV0dYbFdZcnppcFNHSmpt?=
 =?utf-8?B?V1ZVMXpNa2x1UUZPZ3Vkc1M1MzhKT0NNNkpZTS9sZkpKb3JHNW9PVENZcE5l?=
 =?utf-8?B?dGI2WldyOEwyN05BRmZkMVhDWkhhR2FETVg2eEYxNHo2RnV5ZXhtSDcxdzFN?=
 =?utf-8?B?NEhFVnhrU0ErQWV1cVJKSkxGK0RaVGF6c25oT2NKdkE0TVg0bERzOW1mSFVh?=
 =?utf-8?B?QjI1L2RoT051R3FtSDZuR210bm1sbFZxT3VXQ2xLckNYR1Z0YUhKOHNhUzFj?=
 =?utf-8?B?b2RNdEg2b042VkJESVlhS0pEUmtWblBHdkFRVThpWEJWaXkyWWlmOFNxTldW?=
 =?utf-8?B?ZHN4eDl1YWZZSGZuTTlzL2MyTW91REYrOTc3VURqVDBZMjlSNWFJaGZvYlBm?=
 =?utf-8?B?Q3hKNzk0M1BoRkNIVUVqUE9SeXJzLytwdVFjNnI5ZjNJRFBteGV5TGxPSy8z?=
 =?utf-8?B?djliMjJxbEVBY3FyM3B1TUFxdndKK0NXM3RiVng2Q0V2VkM0eU5ucUpjMUlh?=
 =?utf-8?B?UVIvMURKTGlHdWdqU1p3dWRsOC9QNXdlcHYxdGhqV1dibnZHUjNXcjFPdTBC?=
 =?utf-8?B?cDM3N1pwL3BNYVRiZVJaTzNJdEFTQVZ3ZzdwdWlEQ1JiVUVNb2ZlM2UrNXpK?=
 =?utf-8?Q?NB4QqGt1lV7g+ERgMbWD1sKfuLB3CT2cS/A+8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AB5A437515910C4ABA6D174A28F12A7C@ausprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: SY5PR01MB10600.ausprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: bb30917d-efcc-420c-31d2-08df5ed6af61
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 20:20:26.7856
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7PR01MB11162

QWRkIHRoZSBjb21wYXRpYmxlLCBEVEIgdGFyZ2V0IGFuZCBpbml0aWFsIGJvYXJkIGRlc2NyaXB0
aW9uIGZvciB0aGUNClNNODc1MC1iYXNlZCBSRURNSSBLOTAgVWx0cmEgKFhpYW9taSBpbnRlcm5h
bCBjb2RlbmFtZSBXYXJzYXcpLiBUaGUgRFRTDQpkZXNjcmliZXMgYm9hcmQgaWRlbnRpdHksIHJl
ZmVyZW5jZSBjbG9ja3MsIGNvbW1vbiBQTUlDcywga2V5cywgZGVidWcNClVBUlQgYW5kIGEgaGln
aC1zcGVlZCBVU0IyIGdhZGdldCBjb25uZWN0aW9uLg0KDQpVU0IyIGhpZ2gtc3BlZWQgcGVyaXBo
ZXJhbCBtb2RlIGlzIHRoZSByZXZpZXdlZCBpbml0aWFsIHNjb3BlLiBLb25yYWQNCmFncmVlZCB0
aGF0IHRoaXMgY29uZmlndXJhdGlvbiBjYW4gYmUgdXNlZCB3aGlsZSBib2FyZCBpbnRlZ3JhdGlv
biBvZg0KdGhlIFR5cGUtQyBjb25uZWN0b3IsIE9URy9VQ1NJIHJvbGUgc3dpdGNoaW5nIGFuZCBW
QlVTIGlzIHBlbmRpbmc6DQpodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzJjMjBmZTlmLWMxMTct
NDdkZS1hZWNhLTI2NDFhYmNiNGI2NkBvc3MucXVhbGNvbW0uY29tDQpUaGUgT0VNIGNvbmZpZ3Vy
YXRpb24gc3VwcG9ydHMgcm9sZSBzd2l0Y2hpbmcuIFRoZSBwaHlzaWNhbCBUeXBlLUMgRFANCnJv
dXRpbmcgcmVtYWlucyB1bnZlcmlmaWVkLg0KDQpBcHBseSB0aGlzIHNlcmllcyB0byBRdWFsY29t
bSdzIGFybTY0LWZvci03LjUgYnJhbmNoIGF0DQpkZGUwMzA4YTJmODg2NzgwNmE0NDRkZjFmZGQ3
ZTY4NWIxYzU2ZDViLg0KVGhlIHRhcmdldCBEVEIgYnVpbGRzIGFuZCBxY29tLnlhbWwgcGFzc2Vz
IGl0cyBiaW5kaW5nIG1ldGFzY2hlbWEgY2hlY2suDQpUaGUgRFRCIHNjaGVtYSBjaGVjayByZXBv
cnRzIHRoZSBzYW1lIFNNODc1MCBBUFNTIHdhdGNoZG9nIGNvbXBhdGlibGUNCmZpbmRpbmdzIGFz
IHRoZSBzdG9jayBNVFAgRFRCIG9uIHRoYXQgYnJhbmNoLiBUaGUgQVBTUyB3YXRjaGRvZyBhbHNv
IGhhcw0KYSBzZXBhcmF0ZWx5IHJlcG9ydGVkIE1UUC9HdW55YWggYm9vdCBpc3N1ZToNCmh0dHBz
Oi8vbGttbC5pbmRpYW5hLmVkdS9oeXBlcm1haWwvbGludXgva2VybmVsLzI2MTEuMy8wODg1OS5o
dG1sDQoNClRoZSBleGlzdGluZyB2MyBoYXJkd2FyZSByZXN1bHQgdXNlZCB0aGUgc2FtZSBib2Fy
ZCBEVFMgc291cmNlIG9uIHRoZQ0KdW5tb2RpZmllZCBMaW51eCA2YzM3N2QxOWQ0YTUga2VybmVs
IGluIGEgUkFNLW9ubHkgYm9vdC4gSXQgcmVhY2hlZA0KQnVzeUJveCBQSUQgMSB3aXRoIGVpZ2h0
IENQVXMgb25saW5lIGFuZCBhIGNvbmZpZ3VyZWQgVVNCMiBFdGhlcm5ldA0KZ2FkZ2V0LiBUaGUg
UE1JSDAxMDgsIEdQSU8sIHRlbXBlcmF0dXJlIGFsYXJtIGFuZCByZXBlYXRlciBkcml2ZXJzDQpi
b3VuZC4gQSBzZXBhcmF0ZSBBUk02NCBhZGFwdGVyIHN1cHBsaWVkIHRoZSBleHRlcm5hbCBGRFQg
YW5kIGluaXRyZCwNCmhhbmRsZWQgdGhlIGluaGVyaXRlZCB3YXRjaGRvZywgYW5kIHByb3ZpZGVk
IG1lbW9yeSwgcmVzZXJ2ZWQtbWVtb3J5DQphbmQgY2hvc2VuIGZpeHVwcy4gVGhhdCBydW4gdXNl
ZCBjcHVpZGxlLm9mZj0xLiBJdHMgc2NvcGUgd2FzIG1pbmltYWwNCmNvcmUgYW5kIFVTQiBnYWRn
ZXQgYnJpbmctdXAgcGx1cyBQTUlDIGRyaXZlciBiaW5kaW5nLg0KDQpJIHVzZWQgQ29kZXgvTExN
IGFzc2lzdGFuY2UgdG8gY29tcGFyZSB0aGUgdXBzdHJlYW0gYW5kIE9FTSBzb3VyY2VzLA0KZHJh
ZnQgYW5kIHJldmlzZSB0aGUgc3VibWlzc2lvbiwgYW5kIHByZXBhcmUgdGhlIHZhbGlkYXRpb24g
c3RlcHMuDQpJIHJlbWFpbiByZXNwb25zaWJsZSBmb3IgdGhlIHN1Ym1pc3Npb24gYW5kIGl0cyBE
Q08gZGVjbGFyYXRpb25zLg0KDQotLS0NCkNoYW5nZXMgaW4gdjQ6DQotIFJlbW92ZSB0aGUgUkZD
IHByZWZpeCBhbmQgcmV0YWluIHRoZSByZXZpZXdlZCBVU0IyIHBlcmlwaGVyYWwgc2NvcGUuDQot
IE5vIGNvZGUgY2hhbmdlcyBzaW5jZSBSRkMgdjMuDQotIFJlYmFzZSBvbnRvIHRoZSBRdWFsY29t
bSBBUk02NCBEVFMgdHJlZSB3aXRob3V0IGNoYW5naW5nIHRoZSBib2FyZA0KICBzb3VyY2Ugb3Ig
dGhlIGJpbmRpbmcgYW5kIERUQiByZWdpc3RyYXRpb25zLg0KLSBDYXJyeSBLb25yYWQgRHliY2lv
J3MgUmV2aWV3ZWQtYnkgb24gcGF0Y2ggMi8yLg0KLSBMaW5rIHRvIHYzOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9yLzIwMjYxMDIxLWI0LXdhcnNhdy1taW5pbWFsLXVzYjItdjMtMC05ZjQyMTNh
YjgzZWZAb3V0bG9vay5jb20NCg0KVG86IEJqb3JuIEFuZGVyc3NvbiA8YW5kZXJzc29uQGtlcm5l
bC5vcmc+DQpUbzogS29ucmFkIER5YmNpbyA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29t
Pg0KQ2M6IEFiZWwgVmVzYSA8YWJlbHZlc2FAa2VybmVsLm9yZz4NCkNjOiBSb2IgSGVycmluZyA8
cm9iaEBrZXJuZWwub3JnPg0KQ2M6IEtyenlzenRvZiBLb3psb3dza2kgPGtyemsrZHRAa2VybmVs
Lm9yZz4NCkNjOiBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+DQpDYzogbGludXgt
YXJtLW1zbUB2Z2VyLmtlcm5lbC5vcmcNCkNjOiBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZw0K
Q2M6IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCg0KLS0tDQpKaWF4aSBaaGFuZyAoMik6
DQogICAgICBkdC1iaW5kaW5nczogYXJtOiBxY29tOiBBZGQgWGlhb21pIFdhcnNhdw0KICAgICAg
YXJtNjQ6IGR0czogcWNvbTogQWRkIGEgbWluaW1hbCBSRURNSSBLOTAgVWx0cmEgZGVzY3JpcHRp
b24NCg0KIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9hcm0vcWNvbS55YW1sICAg
fCAgIDEgKw0KIGFyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9NYWtlZmlsZSAgICAgICAgICAgICAg
ICAgfCAgIDEgKw0KIGFyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9zbTg3NTAteGlhb21pLXdhcnNh
dy5kdHMgfCAyNDYgKysrKysrKysrKysrKysrKysrKysrKw0KIDMgZmlsZXMgY2hhbmdlZCwgMjQ4
IGluc2VydGlvbnMoKykNCi0tLQ0KYmFzZS1jb21taXQ6IGRkZTAzMDhhMmY4ODY3ODA2YTQ0NGRm
MWZkZDdlNjg1YjFjNTZkNWINCmNoYW5nZS1pZDogMjAyNjEwMTUtYjQtd2Fyc2F3LW1pbmltYWwt
dXNiMi00NDgwOGRmOWYyZjMNCg0KQmVzdCByZWdhcmRzLA0KLS0gIA0KSmlheGkgWmhhbmcgPHox
NTI5MTA1ODE1QG91dGxvb2suY29tPg0KDQo=
