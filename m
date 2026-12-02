Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189786;
	b=D0kd1cHxVVHbT2wi4Nvu45nN1sRpgQkJhJPdptxLG2TLFzvp2x5x4WqnEJ8vD4DUgnOb
	 tJQeVYDl5GBdBsUvejviGYG8qtca8en0J/5jfWMqErQs84V3RvBGaG8jKvC8NvhcM4ViB
	 EPKSCl5z6n0xL0WUTHZeXvhyfDhGPwEFuKxiUR5Jo9k/bCP+3qohtTHOmDNhSjhsrrd5o
	 J4BOy16TbP6lP6tO75pI+ZYKC8ptbxkT0h2nUq+qJDie7kp+1EtSjWqAqTHcTJBGfEi9P
	 GAgRpwzUP8jA+6i5xtH1+8bGfjfUJ4RYFDM0QlRFreLaEPYxG0/Q98PPLCUqxUqL78g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:user-agent:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EjShx5ew2D2ORMxL5DaZmjMl2K6B3SCKBp1ylebWkVw=;
	b=Y2Ux7qahgruHaH24rbezwjc9/Lq/3gwYSXcda9ksC0yO6fCUbRjtG4b4cMJG1SkY4Sdg
	 QMqjmNxC/Fl0CRNhj3RKbzP6+PYUWdeYz+X/jzLzqHoxPySDReGqq3wPEdqUSFOH1Bfg1
	 od24KvY5u41y+WkekQQzi6L+yvC3ETiBhrEw7dTnPEss5A0v3AIsPVtLmFfZqACERLHvi
	 sSIi3Xun3ugNGh9mOXDZOXPppJed4dfyM+yLKOWhgXFqHtUvNBPHJeysL/3EqLXA4AWwN
	 DEPE3rGZb3Yi2vvq6VKBs1cae/Ow2BBVvT5U9mBVvgSJTL7d/0iU9Vaa8CPa0rBvW7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pVGaSzlM;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QC7DDa3o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F0C606A325;
	Wed,  2 Dec 2026 05:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F0C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pVGaSzlM;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QC7DDa3o
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B22uK0U1936398;
	Tue, 1 Dec 2026 23:36:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	proofpoint-05-2026; bh=EjShx5ew2D2ORMxL5DaZmjMl2K6B3SCKBp1ylebWk
	Vw=; b=pVGaSzlMfmgmUWRBzDEKz3v35MD7iIBHmCPRvshPLQXDlSDgV8cU5TcqK
	+ATi8qUFs78JBnvBDo1stz5fNiyNKfqa8YqMKS/vGb51zUUGa21I+tHURAnQaLuc
	hE7cv/3JHyo/JET1fS02zbviujInJBeUE3c//M2KLsudQYrHOqozrU8t6z1UppxA
	gHEEWJSFGoMY4Y/Ndc6B2p84BzAiK71rxjKNLfxjbXgmZ7DYf3GQKfvdruVI5iN5
	X2uRq7b98cLAFkKL4oosaxqkV/V/fAfHaElORtzJE06PzEi7Mwf1hYzEul9EzkWE
	VIzjstBiz24t+0AVN+1F95NS79auw==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011016.outbound.protection.outlook.com [52.101.52.16])
	by m0380145.ppops.net (PPS) with ESMTPS id 4ja9ads3xp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 23:36:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DLpqbDgTqW2kLokOJn7bVVD+7XyiBIIRw86Zes4E4CKoToQykVyr+UY/0a2bX09/QgQ+AMPdQ0wOu3v8FwXLpEOnLChBN1CavQTgNk4X3KMhO281O5tRMODveMd9OnJ8cy6kT/CcX991LyJobtd1SQNF7dJwUT+y4Uy+wF8bqBvfwU9AyU14/2s8jEz/0awPqUe8XM4Wsjul849lLAdmDCUGv8FkRR8Htq/XzcGIDIDWux17YQeGm3r+pL1EZLjxonPkIbvNJFR3R5hqcLxR0uzV3Za4sMUB8ZrSEqwbCqYx+HJ6/t7wBZGDmkpTjedHDp2gmAFl/SluOJcGGUsm4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EjShx5ew2D2ORMxL5DaZmjMl2K6B3SCKBp1ylebWkVw=;
 b=g6PNolHrgEcKjlLHbzO7ClXQEJtFBc6Um8YjBJ7w+aw+u44PPWh5TTUZ6BPqRLwN8vbBRjBdPB8UFGiMMgnGE9L7vVUVXKny1ateHexyYQtt5HCv3dBrDpLsB7uQp+MBp1a66oyO/VbQRL+MDQCa3ehiUvS/bwEdhb+KURL9ncYrdh4Y/lHhVmWpAmVLczR6pzNOtc8M7iY0EbFOQ423Dwm0v8GhT4qQdiZQKlqzySMt+vZciMC970RQ0O+I7VKrI6pw9s4q0N/GxEDpWcyv0XCpIfmWE4fQMOt0svfSbda6TTan5A0iYyjkcMvanSpCCahSvFD8Ol4E75XDCOsAHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EjShx5ew2D2ORMxL5DaZmjMl2K6B3SCKBp1ylebWkVw=;
 b=QC7DDa3ofjYGZ/yNPWkuGsT+3OGtqeoR6FYEdv9G8ARzuNeCwLV7FxE/72AnlPmSoX0egs5sb+zTNgq1ks4mqO57YwRd6sE+6s4RGgTZorZebbnCMj2WvFsbxxjlUaqqVb4keUuIInMIqNjsfe9RqoAqie3zXV1dLJlYGuWUtTM=
Received: from MW5SPRMB0010.namprd10.prod.outlook.com (2603:10b6:303:1a8::7)
 by CH3PR10MB6836.namprd10.prod.outlook.com (2603:10b6:610:14f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:36:15 +0000
Received: from MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12]) by MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 05:36:15 +0000
From: "Raghavendra, Vignesh" <vigneshr@ti.com>
To: SoC <soc@kernel.org>, "arm@kernel.org" <arm@kernel.org>
CC: "Raghavendra, Vignesh" <vigneshr@ti.com>, "Menon, Nishanth" <nm@ti.com>,
        Tero Kristo <kristo@kernel.org>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        SoC list <soc@lists.linux.dev>
Subject: [GIT PULL] arm64: dts: ti: K3 fixes for v7.4
Thread-Topic: [GIT PULL] arm64: dts: ti: K3 fixes for v7.4
Thread-Index: AQHdgh8LQNqUsPWrGEWNniEZiir2WA==
Date: Wed, 2 Dec 2026 05:36:15 +0000
Message-ID: <54c6b224-640c-41b5-9be1-d082948c13ac@ti.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW5SPRMB0010:EE_|CH3PR10MB6836:EE_
x-ms-office365-filtering-correlation-id: 7a3572e9-2425-4063-911d-08df50362f09
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|6049299003|23010399003|366016|1800799024|376014|261009223027099003|18002099003|4053099003|10067099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 mlsvfq0cpfygZqMKtN7wOItaWzaZXgFE3mfr8oNTrq4MPA+vwz5enzl1GNeQSj5Mg5O4CBJRz7SJVO854FBF96t9UROJv7NTvJ9xnW4YF01F7ibKUoEkS6OfbysDkSxXmhy/5Ty4CgWrieXi/BPwbcny91za0Rajap/NflOwgdokAiUI35FTiQeBZoPqwl6cwh2oB8YpYaK+YLeA/CE2V2rfSurk7BM7PwIQiZT+qBPyQ2bTNSuy7sPsMBXiqIx0mIx+x2oCs5YXE7EMuq09tZI9/esK2aSRoI/yM1IeMh/848MZQWCgbCxlnFeJUY4dt3RosaC4qeEgD3XKRiu53vRBVuwPGQgfvlDxYD+E26ZlVbFrCDZWuNlcQiPxhjK7KgAsWL4Q4d31ZIG0/c3kDNrFyA03y//pB4iJ78d7nkqGVIEOCzjNLvuBG+TWpFsN9zKIuYa6H3l+T4F46mAhxjhJnIXVwIjAebQD47aoLnDcbNiK5wMky5v68PedfzyiT26/YGicmku/4YocpmpM87UBcai6NxtdsSQNffqYOzmb/xPDwbTiwHLN7ND0urBH/nY1EDBd1bJiu6iiAocJiihGRhoo8oHXnSnCkuTFvXduLfaR324Ll9h2arGZtyGpHZH/b3MHRcxVOqH1YMq5XHzuym3HW7zb8E2QlTq76BC4/1Ootlw5/W0y6qdHq2Is
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5SPRMB0010.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(6049299003)(23010399003)(366016)(1800799024)(376014)(261009223027099003)(18002099003)(4053099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b3dFdmRtamo3NkVZbGZLVytzRVBjN3lLTnUxNWl5VWt3RlRBc2V0ZnpVNmNK?=
 =?utf-8?B?eUd0RkQzNzEyaXRhQlJLMloydEM2VmhPUS9MNkE4ZEJOQkdkTkVjK2J5RE5a?=
 =?utf-8?B?SDFBTGFXQkR4K3RYelpheUpJakg1UW9NZmRINEt5KzZMWTlYSlBUV0VnQVNj?=
 =?utf-8?B?NHZJS1dNaUxwbXJ1T3Q0V3g1Y25KcG9yMHZFUHNvbk5lRXNGR0E0SnZnVzFu?=
 =?utf-8?B?YnBOem9WSE0wRW1UU1pySTBKT01Ca0VJZ1d4UnY2ZjhObCtldUs4YThkVDRt?=
 =?utf-8?B?OHcwcExRNW1RVFhuVTB0eHpKYVg1U1pud0Noc25Sd0R6RldYN2lvYzFMNVlX?=
 =?utf-8?B?cDBCQ0pMY1UzU1JySGFvZ1g3UzdGemNIeFZDWVlTN0JTUHBvdFZLVFZuckpY?=
 =?utf-8?B?UXlTbnVSWVRHRDIxY0lEc1BtdEwwRXRYdVhiejYyZFBTSTlaa1Bwb3NXNWYz?=
 =?utf-8?B?ekhqYmdPRlB4S0ZuUW9qT3Z3K09kQ2NSVzRGa0w1aktuOHFDKzBxYmhZYlZV?=
 =?utf-8?B?WW1QQ0VMTXNYeHhlQ2RYVEZQV1pnSjNRdERRVlhOZ21OQ1dmVmVKNi9nNUV5?=
 =?utf-8?B?MmNEcnJ3S25ka3d1dXBZSVdQZjUyWFNwQ2hKS0FQb0hWTi85RTVwMEc5S2xK?=
 =?utf-8?B?VXYyUHhCMGVTYUxuN2VuYlBFOWJhTVU4Wmw4Rm5SekpyT2ozTUdPQmIxMjlX?=
 =?utf-8?B?bTFZa1BBaGtnQjZuRTVlSnUyeEdVWTFPa3hFZWE3Z0JqMkNvMUdOK01HOTho?=
 =?utf-8?B?TmtvY3l4WVV0amd0RnUrdW1NV00rYkJFd1hzZWh6U01rZysxMThEYURoOVIz?=
 =?utf-8?B?cGJCU2ZZWnJJaU1rTFVBNWpWeURKbmE0S3l3TGVVOXB5d0pIT2V3UkVVeTlk?=
 =?utf-8?B?Y3ZTckJZcHFNVTN0K2tWSHkzMENhREgwVkRXMStSeDFyV3V4eVJqeHowL2px?=
 =?utf-8?B?SjhYUU5SQVBVUGpMZEFGZHZEYU0zZTRidUo5bEh6MnhZaGc0SWNLZDQrS2Zy?=
 =?utf-8?B?YzNWYThDRFkyUjdIckowT0w0NUVPZ3Q4WlkwZGw5ZTRTM3JrQmp6S1B6SUtv?=
 =?utf-8?B?NkF5c0daaEo0dUw5NThRb0p2SjN0KzBzSTc3V1FnTkR1YXcxeng3QStFdlVP?=
 =?utf-8?B?Nk9UNHh0OFlwVW1FN0l6L0pKRi9OemNlVWYrMnlxNS9tSFVGdEhtTkgyMklH?=
 =?utf-8?B?VDFGaW5JMUhXWmlvczFONGFQVTlPTnB6WUxDOVVnRVdsS3AwMk1LeXRkSWNZ?=
 =?utf-8?B?bU1TVSt2TnNacy84NnN3ZFEramZPRjREcnp1cExmODVCb0ExM1pRUWZwSHFy?=
 =?utf-8?B?MTd4RHBFRTdHRUdLTVJGOUpwOHA0NzlEOU1SaDFwVzJnOFZOektod2o4Sjls?=
 =?utf-8?B?MWhkbVN3WUdRSEhuMkdVelhxR3g3cUtwSGxUanR5Ymh4NUdueUZ2QVFmY1g3?=
 =?utf-8?B?anlzZVhzdklmcG9OSHN0Qmw2UmQxbnpid213WktBSnJtOTBHQ3RtRmRRS2ov?=
 =?utf-8?B?MGJocXVoMFhGeFVFOThHUTYzdTZWU1QzdWNUd3ZKK04wL3JCdVY1eUdKL3Q5?=
 =?utf-8?B?V2F6ejk4cG1TSy9lNnhRQ1Z5UUViYm13djdRemRwemlDUHRvbjVOOElnd2N6?=
 =?utf-8?B?eWcrdkVhaDhwMG9QQk1PenJqMXRKSlhCM1p4bjVpeDBqek5KRVVadEFhZUlm?=
 =?utf-8?B?SEovZ01SOUFJMWhUc2NndG8zRjZyTjkyRWlqa0pOYmhiVzRGcnh1aVNEcEVP?=
 =?utf-8?B?OXVNZ0NZYlI3ZXpLRFJNczFuUnNiUkM0TU1YS3EvbnhoNDRHUWZEOVpoQlcy?=
 =?utf-8?B?a3FtTm8wOW1aUHNpSkg1VHlCc3FibytaZDRBRHV1dFFZdTJLY3JxRTRMaStn?=
 =?utf-8?B?TWUzcVFxS2w1T3I1SmVzRlFUUHhxc3R0Z28zaW16RGlkVGNQTjUxSzlvUlgy?=
 =?utf-8?B?eThYZ1VuWkZpcGJ2S1htR2w5MnFqMlJVT3o3MDFwN0FUVUYyb01ZSnZQZUF4?=
 =?utf-8?B?Q082bktHTTBhZUd6ZnNIRS9GNXdLaHJ0UGxHYnJYbk11WStocENXZCt5b2pW?=
 =?utf-8?B?cFMxSWJZL0RWVHVLUWNCL2w4cVkxanNsdUFQMVhZUnRFM0VHZll4cDV3OXZR?=
 =?utf-8?B?ZGRYYXdMUHc1ZXBQYlRneTJPSllidklUS283bjVxcE1vQkJLVkc0bTc5SlN3?=
 =?utf-8?B?OWhTWWx2UkN1VytVWnZCLzlEaG15L056VWhxUDlFNzZtUFMrZzBKQ0p1dWtt?=
 =?utf-8?B?aDhVK2hhenh0dU00MGpaRlVVWlhOcDcrUVh1Ty92S3RuT2dwWFlMQWpMYUh0?=
 =?utf-8?Q?e3AQR6bNoSsJ0tFv7F?=
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="------------CUHFFrou6ihIUtnIWu3Zc1xG"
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
	Ms1F0K0XIFod1I3KABrcxYRg+qXZBNQsO8WS+Y+ugVgVuKg4/jelkS5zvnuyshtWOb3Dp+FvscUhlrwmo6qkBJeJJS5JQpiWHav7QKgTTMI34/NUWkgdMzOMe/88VgMXDfW/FhkKMGLE9HEyBDH4afKJBDzofAepeHkPHn2GyvdfHTyu4SYXecEIQcyFDGVM9aAYibPWRsG4vALRkfiELRujGj91sw5x3V4B1CCbR456AsfoYoZOTXizSpTBOGpFHltZBCgLVmIbFYiP5CteqmWKRsNPUsjDyS8+Wpc+/0ELyrhH3P3RLTLEQwmuDwd94HFYp/SzRCzvguWeDaejeA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW5SPRMB0010.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a3572e9-2425-4063-911d-08df50362f09
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 05:36:15.7267
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iSFvlFFWcdZg+3pm6HX2I656znKzxNe6wIWDDdkaNcs3q6/4VNPXOjFqzYq1Ef0x
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6836
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfXxuZ1hp9U8ZBq
 xpDzKQfAj5LbvbEH8kBzUX7X8IjDwBsJ+1e0iRsbCqifUrc/TsubHYdlzZnY1/qTOnm4hq9mSYh
 Q6nfe5W+kTbR58rAgDwjU/KANxM0UxlwUZ4k5mtYdoQ8ea3gi3gMIvFFhsGof7zOv0tk3IEANyW
 amKexX+ClhCA1zCiD1oeUR4ySQnBUeiUmu5iawJB97t+5gA+guGCbRXnS+6vWnmjIJEmnM9W1Fa
 y8tMufDwW40dGkxp8vaqmHNhi3n0sWpo52omT7FN3MJA46+oQCl1hEvvOnh/+kL59SlIWGvXx1m
 0ViQvRJa+4XVh5M60Z0AxGLFWLXEclxni6RL4NVoRjwjdFgcy+3p+bAQUljDapycSsTf8r5LrCY
 YAMfVKfgCVQ5oGUdjPKa3hdt9k0Hk2DmGzJvWUkEUN0ic7YRdAc4T9lO4/8ncIL6EymqiPzRpCn
 5vljSHCiELhOSCxJXmQ==
X-Authority-Analysis: v=2.4 cv=XdgcX455 c=1 sm=1 tr=0 ts=6b0fae53 cx=c_pps
 a=Nwoz+Mp4en+GxkTyGjE1QQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9
 a=QEXdDO2ut3YA:10 a=IvO8kU1FgdNzcuTcA90A:9 a=FfaGCDsud1wA:10
X-Proofpoint-ORIG-GUID: 5P6oPThPZQuHpF79muenNYyKJc99R_2u
X-Proofpoint-GUID: 5P6oPThPZQuHpF79muenNYyKJc99R_2u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX+jQCZGhLPNJp
 Wvnovl9iy7OaXQaKRPbRup6cPNtHoCrr+MiIIVKTSBF8O32x5etj7Y+44z2E4n+PR11QvDDqHV9
 sooa6sSvptXDmCOYBvk4uexnQGSGaTk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020021

--------------CUHFFrou6ihIUtnIWu3Zc1xG
Content-Type: multipart/mixed; boundary="------------jT8rjn8Kl0JTqP2itRLOyxm3";
 protected-headers="v1"; hp="clear"
Message-ID: <54c6b224-640c-41b5-9be1-d082948c13ac@ti.com>
Date: Wed, 2 Dec 2026 11:06:13 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: SoC <soc@kernel.org>, arm@kernel.org
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Nishanth Menon <nm@ti.com>,
 Tero Kristo <kristo@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, SoC list <soc@lists.linux.dev>
From: Vignesh Raghavendra <vigneshr@ti.com>
Subject: [GIT PULL] arm64: dts: ti: K3 fixes for v7.4

--------------jT8rjn8Kl0JTqP2itRLOyxm3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi ARM SoC Maintainers

Below is small set of non urgent fixes for v7.4

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git tags/ti-k3=
-dt-fixes-for-v7.4

for you to fetch changes up to 566085204d669ed4bd0d8d230b10f94f963e2481:

  arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-=
C (2026-11-24 16:33:17 +0530)

----------------------------------------------------------------
TI K3 DT fixes for v7.4

Board specific fixes:

J722S EVM:
- Fix USB2.0_MUX_SEL hog polarity for Type-C

AM69 Aquila (Toradex):
- Keep DP_PWR always enabled on Aquila Dev and Clover carrier boards

AM625 VAR-SOM:
- Correct a missing space (cosmetic)

----------------------------------------------------------------
Francesco Dolcini (2):
      arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
      arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled

Krzysztof Kozlowski (1):
      arm64: dts: ti: k3-am625-var-som: Correct missing space

MD Danish Anwar (1):
      arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for T=
ype-C

 arch/arm64/boot/dts/ti/k3-am625-var-som.dtsi     | 2 +-
 arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts | 2 ++
 arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts    | 2 ++
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts          | 2 +-
 4 files changed, 6 insertions(+), 2 deletions(-)

--------------jT8rjn8Kl0JTqP2itRLOyxm3--

--------------CUHFFrou6ihIUtnIWu3Zc1xG
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQRQBrqaOmQ441h4YbUDQj8NV+8d1wUCaw+uTQUDAAAAAAAKCRADQj8NV+8d1zLj
AP983VWPd/alkQtn8c3l69MfLEA7WYKvjxhy4Sa31SYjIgD/R7o+R6WaHQ/MT849wSvIKNHA1d0I
gSeZuDB70yCVxwc=
=gUy0
-----END PGP SIGNATURE-----

--------------CUHFFrou6ihIUtnIWu3Zc1xG--
