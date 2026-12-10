Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886521;
	b=K4ItqGn+4rpHEktdqlR+qTMATtOvcciKAUrO6bbIk0BucFEJ6MdC/3F8QgOVlY5gq8KN
	 besqyotxkVMn8MYL8eFF0/4JwrtScCcVXCZ05v6guqAFZJXdnvpyY7mgyLwNhGviYbaLz
	 0M1RezdLanKq/jm8PA2000WkHZTQSIM/BY2JMkvCe61xPOtsHzx6NCe0hPpvU8EWENt2b
	 kUmooc1BnVVmsteGfYaHzKJ7VKbQ3sDVrNraxQ+YUPiWhFrfBBy0PyFOPxhwgMlsw8YCn
	 J+rNYLQazcegebnNKNW2/qT07YztnGZ+eP+lrgxwLMOWWHkJqHB/jzuNs7IkvuK7lYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nLNlKxOurZRu4OqNl8BCle6FkNRRNDsXxUsM9/Y5FVI=;
	b=rpbw5y6XzJw2dBrzd8fNvy/1Jik12KPgrJbWHmIV1dYIQzb0dkFtW5poMhboyQAxik74
	 RILIUG9ZmpgGIpJ61D7CuqbOBRnu26aWgtXCgiEjNwtMVb2h8zNrDeQmM314FifJIzz5W
	 7gR0yvzzfD4poks12ehjvyA3NeYr3tXlwJkpNo/96UVF1lFNidECeeHs1oKmD56GAb/mn
	 bmglWIdhuQNlPoGNIaRqTaaqEE+hmDGNDorlDLoAgF9ot1B/mZTJ78il+ArOywdn/Q2l0
	 qBKuzCl2gn0uXH/egj/avBLQSxHDSyVx4BsGvmBgWF34HB/RydL3ZGHVLor2nHC8b4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bA9hhO1j;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="TlJEH4/j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34C6606A31A;
	Thu, 10 Dec 2026 07:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bA9hhO1j;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TlJEH4/j
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6aaoM3142456;
	Thu, 10 Dec 2026 01:08:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nLNlKxOurZRu4OqNl8BCle6FkNRRNDsXxUsM9/Y5F
	VI=; b=bA9hhO1jpRXUwuSkOXfBPyOoXt6JOoMg0GpqazhZsfxVtqbFCR/5WxrSp
	9v4adnihdFGiDVDi8bY6Te86aVGzcyL+EbfNUuMlVZTO0t/9gz6Bw1Eb9gINzm8O
	8bEbdpHo9idVYm5RCU0xAzpk7tR5ab4bEPadZxWOyC0NA1i0q04Yp2hnUm1MAVfk
	KKZupJZxIqVUqOkdVe8kpZSGyHeE+itf++v34VOpfVp1jxwdAOn3XQ7pBm/45OGw
	+wdw3wDUEBpcY3lCi+TptHwfGcyXi6cH278+qNZRSOBIqCtm0COvItsmhS0sbCY8
	B2kVb1+DpEEN7Ia83D0u01ILeNDUQ==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011004.outbound.protection.outlook.com [40.107.208.4])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfkrds3sn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 01:08:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zRqFUzbo8nL+Atj2ZN27aCtFxN/O2isKCjEPtTu5BrN4E2T6hn4oLDKXYQUQ7aNO8pRDyeaEvBZSxB7NRryCWYsEvsxtasdbNTWurSoerJnz+4mA1EZLX9lL9EhVdek+vhEG6L98F/Foq2yG/Vx8Whdy3GKJiaVpFMgnmQsTCf73G0jZPxnIzRWk74k7B25D+diHVmgLmA7FllOUF4mkjj/KlsoNuZisZDmBbVxCI+QbNmcX1aOaxUrov7Vw8plFg2skEuDPmOAHGFtBwpVtanmZfbmtQj3I5+21034XneweHUi++cMqZ14dWmyFuNfTKzn2q3K+E+BxVF7RzTlNLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nLNlKxOurZRu4OqNl8BCle6FkNRRNDsXxUsM9/Y5FVI=;
 b=KmjWAsJ2keVISilpvKOgGER3y2rZIWSrsem+JJTlL2y0VJZOVJjoCvw8LR/fIb88xDWLZOIDxUKJ1K5d31CK9vuV7d/v4hTLxx76Ffu+Zlrbqp5uoUlHr34tmSZblzzj78fnj+rQWI+jHau3LQR2ajZe3Oz891IAl1Y+6LWpQLCO/+vVUivtFt0KaZDkt9fALkZDA5Dm5u3cn+SWJs5KyGGXo33ECJUqeXzhwUU4KOQVunSzNEbrtxwSvyUL55iLtIBU/MMK+6KiQPEV8qkVOqym5dT5RVu3ltu5tm5MFEPWIetX5bwJEytwL5tVcGKTzmLM+tz2qEdbs9C5xktdKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nLNlKxOurZRu4OqNl8BCle6FkNRRNDsXxUsM9/Y5FVI=;
 b=TlJEH4/j++KtpVvwQkUCZy6Ul38pHFVJkZos3sBKUCoD7G/D3PK92xrGM3lblNBGJzE5TBhdeLuANiu2PTp8gVo5yylLHOj7atXdF9Y7pwMAsZuRRdgyuru2WKPcW3TCOm4WU1tmPdH3K7IL2Zq3L2HCa5mUyLajgi78m3kMWaY=
Received: from MW5SPRMB0010.namprd10.prod.outlook.com (2603:10b6:303:1a8::7)
 by DS7PR10MB7192.namprd10.prod.outlook.com (2603:10b6:8:ee::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:08:32 +0000
Received: from MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12]) by MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:08:32 +0000
From: "Raghavendra, Vignesh" <vigneshr@ti.com>
To: arm-soc <arm@kernel.org>, SoC <soc@kernel.org>
CC: "Menon, Nishanth" <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        SoC list <soc@lists.linux.dev>
Subject: [GIT PULL 2/2] arm64: defconfig: TI K3 defconfig updates for v7.4
Thread-Topic: [GIT PULL 2/2] arm64: defconfig: TI K3 defconfig updates for
 v7.4
Thread-Index: AQHdiHVDc+H18qb5aEq5olHcQe4PSA==
Date: Thu, 10 Dec 2026 07:08:32 +0000
Message-ID: <ef1e2bd8-9b01-49f4-8071-b6411dcbdd01@ti.com>
References: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
In-Reply-To: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW5SPRMB0010:EE_|DS7PR10MB7192:EE_
x-ms-office365-filtering-correlation-id: 0b332059-5d67-404e-f6a2-08df568c6688
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|38070700021|56012099006|261028144727099003|261021121427099003|261009223027099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|3023799007;
x-microsoft-antispam-message-info:
 292S89YbXpsCxGupYKJp11HNH3qsWRcDHMCrERLfrZJbcWYR+DkXhtkB3STb0wTvDguX1zCWhZK2s7yPkFVfleMC9pznjoH7HSoqQAkPLjb0pQeoysx+wW1HQjJHO4ygSJOuNiRWGk34PDYQXIKweKbFSdSFdmRR1VpBhazQUjIQu1UF8nylDAy2mlIP51YwU6d9JSTHBnr4fGK+Bb3bMNjeehRHbY98P5ejXhrljBJ4zVVWpsJTCN++OrvBINIkou4MiwG5rztZrJoshyr+b5xoY9Tw2QdAVbCfuGqgz07DzvfevRdbuPh4tmoPLT+AmF9V1gu/WLMFQyR1LWDxpI30UXwj7PCMAEWJnoY+uXqP6DKmxKEsLTxl41HFckrH/tZG3B6V0JAVnay/sHE2FB/V34BcW7Rk7ITcFgqu+FX5UAElK19OXV6oex7jUssy3p+PE0Gt8PJoXGhuEFtDsNLhujSJCKjeE1FI2Y89XMxmT8LvVcJc7HDnvSjfmNyVq3UmRtBk82qeij4uJXzH40S7cYj7GoS6NSmnlw2SkBTTC/SaXRlUPz4LklvjWL0g1SLauGgLN1+Hm+jyqWto0B2QwknzZLXc9RAoqx+rF2ButfE29UGwILLH9YNxsKhkFVLSm5r5xzjYJwXIWWOFqMCXZC/GA1lfRbeFyslNvaA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5SPRMB0010.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(38070700021)(56012099006)(261028144727099003)(261021121427099003)(261009223027099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z24rZjJBZm03R2dXQ2g2VzlvcFJTWm9Ield2S2J3TEFjZnkraVRwMTBBdWZ2?=
 =?utf-8?B?WXZvU2NDcjQ0RndXMEpvQm9tQStibklQWTJIN1V2QUhNUUxEVDdzVkVHbnVa?=
 =?utf-8?B?ZnNDdFZrdERpUFA3ZmVhb1I1VWwvRXZnNHZYSzZ1M09yS3FlYjBlUmhRRyta?=
 =?utf-8?B?ME5Sek90QXRzZ243YzBIUTUxYVZsa1duS3A0ZlFXSUpudGRHWGJSSVg4eVFB?=
 =?utf-8?B?WWt2WGlXZ1pEbkFQelRVVmdZTUU0MWFmdVhNV3ZOWjVrS2NNQ1hBcmJpcHJZ?=
 =?utf-8?B?OEJwNDBzRm5wRVVNSU1zVDdsNUJMM1d0MXhFcldCMEliTVloV2VBZ0hUWEV5?=
 =?utf-8?B?ZksxQ2p5M2xkNHlmUTZpejdnaXVRUXhHYWltK1ZkK3FqemlKSFFJTDAwQ0JK?=
 =?utf-8?B?YjZrWkp0RVNaYjhQNTliRnFCUjdQcy9TK2pPUGZhd3FxRmM5enozTFZMSkNQ?=
 =?utf-8?B?NlJud3dNZlo5TytzaW5aNkFTSVk4Ri81OWhhS1FFOHRETXpuRkpQNGZTNlpC?=
 =?utf-8?B?YXl2cHJ5QldUT2EyTWd0enZMZlA3Qm9pT1ViQnFtU2ZVb21XSWtuUm5iWlpX?=
 =?utf-8?B?T0t5NWU5Q2NWV0RoMFRsQjM5dzZHZE5YK2RYSkQ4d2hjOXBhQkxzaTRHSTNq?=
 =?utf-8?B?RVRtVG9qZHNyKytyVVl4UWZvTmpiQTlybW5KSnhKdzZRQ1ZhMTg3U0JpY2xp?=
 =?utf-8?B?azNITWUvaytZMVNXQkJ3QXc2SnZmOXYzUTFtdVE0RlZ5bVF3eUVmN0ZNUkhT?=
 =?utf-8?B?YkJuQnVJK3RFbEhrQWs0RGRvaVhUUDcrVElMaDJlWFhTdFZpTHY5a3hqUWU0?=
 =?utf-8?B?R2N2VHNVVFpPLzgxZ3ZzZ3hnSWxXUjNOamZpdkRDbDNPclZFNFZIbWdrL2Fu?=
 =?utf-8?B?MWdBd0hpdW9taUl2OUVoUmhvTVU5RkZQNk4yaDc0SDdjQ1lEb1k0cXRRTVVY?=
 =?utf-8?B?azhjUXFYaXlMNTdhUG1PcVYwOUxIMmlMMFIxY05tWG85dURCZ3BtVmpXZERl?=
 =?utf-8?B?cWRlazMrZWdveFI3V1VWQngxZWswRU9DSUdlVlk3OVF0WHdGR1E0RHpXUFhB?=
 =?utf-8?B?YUV6YzBjMWd4KzRwNHF3c3dTeS9JbXRRZlRtK1pmNDIrUTJnb0YvR0U3aE0y?=
 =?utf-8?B?bHJFTHdFeW1HNHd0R2ZlVjRpdDRNQTV3cXd3V2RnK0MzTm9VYmF4dmdxc3VK?=
 =?utf-8?B?V3hHT09wSzUwK1Q5cTVTSmE3WGtsKy9sM3dTKzFmK0tFUlkrZXZCbFpVN05P?=
 =?utf-8?B?ODFpSXlFSGN1ODhybENqNFNlZXYxYi8wY3dqVFkvT3BtWVRiVWd2N2ZqTWtL?=
 =?utf-8?B?MEUwREN5NHZYTkVDSFh4Rkg2RnVwMU5qbjJOc2trRCtyZW1ldjZETVVSUkwz?=
 =?utf-8?B?bG1rU2RQYXRlbmxqSkV4Q1hYNEpwNGg1MlZzUFdXSHBXM2xxdlp4RXNMcWRx?=
 =?utf-8?B?dFlUUS9uMzZyQUhwUDlpaTV6ditCNHJ2TGU3V1FtdENLVmg1TDVPZ2lpQ1pn?=
 =?utf-8?B?VzlrVm83allTT1p6TVhrVVRSWjIyKytTaXRwREdrcDlhSFZsME5rbXNiMFdm?=
 =?utf-8?B?VUdGOUdCRllRaWNiNXFZdkJYM0FnbVJmc0dHeGtGVzBVU3Y4OEVRRHhWNHdI?=
 =?utf-8?B?YUdhYUJIS1IxeHhUb1FkTTJzdVRJdk9abTdSTnFISXNoNitvQ3llUGs3bjJl?=
 =?utf-8?B?L0o4V3EwbEpCNCszM3RqK0xEbkV4VGh1eTRmdmgra215T1ZMWEd0V0ZOSWJP?=
 =?utf-8?B?NVdXMEhLdVNoN2JDUWx3bEJDL2dqbU9SMFViYksxWXBKbXAzVzhZZTRvTXZy?=
 =?utf-8?B?b2RTVWVBSzBLdC80YzhNZmpWempKOUJuREJxSy9FRmxzZEtjVnU0WWhjakY3?=
 =?utf-8?B?cU1WaVY1aFBISGRUTGpJczZCbVFtMUJWSUoxckVENTlrNUtWK0oxSTFZZ2Mv?=
 =?utf-8?B?U1hyWmJDVjQ1dVFUQkFxM0g5b3ZSdlFTU1NBWDRaRnJmeEFoNFpEaFE2TFU3?=
 =?utf-8?B?TXpaSkNvVWVzeGJRSy8ydHZ2VDJEb3ZzaGFrTEQ2cjVLRE9uRTRpMVRXdkpB?=
 =?utf-8?B?SUl3WlU2UmpvKzVWTCtpUTZRZG81NnN3d2x6UmIzRTgvd1VJaVB4L1ByQTNh?=
 =?utf-8?B?UWFYUTNMZHlKM01aU21Ic3BMbU96STE0bGFSYnN1MUZTSi9mc2tOOUNFaG9W?=
 =?utf-8?B?ZzF3b2hKTXZzN2NXcXVIN1h0bG52WmRBekIycHluTU1ybm9KcFlEamgwK0xT?=
 =?utf-8?B?eDJSYlE1K1pRV1Bma1Y4bXV0VTlpa2lKZGExRmJLUFF5M1VBeWd3aXYvUUlx?=
 =?utf-8?Q?BR3RuVECmfZ50G8C6h?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C02299B97ACE7A418F8A4CE4A1CCC16A@namprd10.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked:
	f5PF8O0wLag7i3xh8h80UIxNDCt3DJRTxmYtbPjgzE5h0qr8gpz7BcLSnR4heNmNPvYbuVjR9PoxUPFFkFjvbuIMi2QOo8nWMnyRHboL/hPrmA7cZwpzr8pxkKUOrfQSpcsprlbetbuywMOEta1w6XclUCrbpB/N/wpUQ+HlNkBp0dOXMPLNM2eNhJsw0aShMjU4hPdEVeohEtjcDvOSEO3DrxnMEJrJxSnIcxc2MXa/fcCJjPbIXC72zyhYho9R7h+F26ZACtcGdCKMI8cWACj9e6rpT8jcHU7K13fn/EHXMb4Q22KkBwqv73cbEV0xODMHIbtwkxS3iWQXXcsRhA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW5SPRMB0010.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b332059-5d67-404e-f6a2-08df568c6688
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:08:32.5469
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: o0bLCrjHJltNx28L9TRdHtoftEPL9Ud2lajy5jEwLbflMaIvZiOnxrxB9gyWcmM5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7192
X-Proofpoint-ORIG-GUID: r1w3kaz8s4BJt3hYpdV63fL8U9Fp-AKF
X-Authority-Analysis: v=2.4 cv=acz0Dhot c=1 sm=1 tr=0 ts=6b1a4ff2 cx=c_pps
 a=4d7Nl6fXTlayLABBLko2Iw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: r1w3kaz8s4BJt3hYpdV63fL8U9Fp-AKF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfXy4P59yKSe9tT
 u1VzNw1Pivphgxz//g6Q5i19X3dM9nZCmOMCy2EvyLJglaCbBQ/eEY7Xxr69LHWjYdXOG0E8MOz
 jYa+8g2+8CsZgyns4zaLJilRvhU06vhKV4VjuItx0azoaiB5aMFgNu3yeAgiVILqhNc3lKd4Mv+
 MBx0DHAVp7lK3yFFxVZW71q7mmjjUJ2KvPO6xi9SJEXhUyjqQm+xKhRfnRbHP//tyo8b2ijK3tn
 uRBa3emt86zkZbSHhFF4VLnBmlqvwdSYijbR+Ai4/smf2XRDH9Ne7lYMqLJK5BZYSLQhpSWbPqh
 oSudFRlqbhPjKPciPU+GarLQ7j3LjnEGdToZz4o1toN+UpVyBvhJsZ9SdDajimF5p+f28H3nITE
 8KNHIMvgPMctAI7G0fXx0OjVNL6pioCWnlWTMwCMHEJGsqYXjTwpfFwL0GUoQkYydE8HX3CdUUh
 mNiZXBP3rCMUBOxVwIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX2Nu5ygISbPnA
 TnSqyoEiAszndY6nRrCc6slxb+utn2rpBgt7CfJA6Jm7KzAbO2SqPO01HxTKT0cdnEwkH3nUo4N
 H/61EJEePKRX1kfiSxFPtx/HYp7sC6Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCA2NjI4ZTdkNGM2YjI1YzhkMThmMTM0
NWUzYTIwZDIxODI5YWFlN2U0Og0KDQogIExpbnV4IDcuNC1yYzEgKDIwMjYtMTEtMDEgMTM6MjY6
MzEgLTA4MDApDQoNCmFyZSBhdmFpbGFibGUgaW4gdGhlIEdpdCByZXBvc2l0b3J5IGF0Og0KDQog
IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3RpL2xpbnV4
LmdpdCB0YWdzL3RpLWszLWNvbmZpZy1mb3ItdjcuNQ0KDQpmb3IgeW91IHRvIGZldGNoIGNoYW5n
ZXMgdXAgdG8gYjMyNWZhYzlhYjA5MDJkZTliMGMwNjE1YmE4MWEyMTQ3NWQ3NTk4MjoNCg0KICBh
cm02NDogZGVmY29uZmlnOiBFbmFibGUgRFM5MFVCOTYwIGRlc2VyaWFsaXplciBhbmQgRFM5MFVC
OTUzIHNlcmlhbGl6ZXIgKDIwMjYtMTItMDQgMjE6MTI6MjIgKzA1MzApDQoNCi0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NClRJ
IEszIGRlZmNvbmZpZyB1cGRhdGVzIGZvciB2Ny41DQoNCi0gRW5hYmxlIHRoZSBUZXhhcyBJbnN0
cnVtZW50cyBEUzkwVUI5NjAgZGVzZXJpYWxpemVyIGFuZCBEUzkwVUI5NTMNCiAgc2VyaWFsaXpl
ciBkcml2ZXJzIGFzIG1vZHVsZXMgaW4gdGhlIGFybTY0IGRlZmNvbmZpZy4gVGhlc2UgZW5hYmxl
DQogIG11bHRpLWNhbWVyYSBjYXB0dXJlIG9uIEszIHBsYXRmb3JtcyBzdWNoIGFzIEo3ODRTNC1F
Vk0gYW5kIEo3MjJTLUVWTS4NCg0KLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KWWVtaWtlIEFiaGlsYXNoIENoYW5kcmEgKDEp
Og0KICAgICAgYXJtNjQ6IGRlZmNvbmZpZzogRW5hYmxlIERTOTBVQjk2MCBkZXNlcmlhbGl6ZXIg
YW5kIERTOTBVQjk1MyBzZXJpYWxpemVyDQoNCiBhcmNoL2FybTY0L2NvbmZpZ3MvZGVmY29uZmln
IHwgMiArKw0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykNCg==
