Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886277;
	b=OyyvtIcWUmPx+hBIcGrjXnrVHxGsjL509r3JwNDbOoVH619Fy7KSiPDAy2rsgGrT2C7G
	 JgxXvsORB3mDOUa/r2xt9XgW+5fPckptU3sRImcCP4xea1/oNXMLNlzWthdwuYI8BM1P4
	 G5kLMT9r+flNYu32UcRZLojZUWC2ZT2KoLLSkq8ru0GMDTunq5ntAC6V3aha+y37JDSII
	 l3H2KnWt66R3T8wi8vEsRTsv9zSCqfSqn19DeXmC0TtABPgK69pt55DN4dkhjbp8/VljA
	 a26ZJMMHph9pXc4q+mH74RJxVvB8HS40cVPwFITXxLA7lgeRs1rtFtih+mWQOqHgpKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886277;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jwOGVBnGM7L8BewTFOSwPG7VuJNkHBPd2nkY6o6oYaI=;
	b=CBMwaE4s7fAWGWrmY06Eg+FI5KUktweuTybxmvqmfuluf4L3f7ZNOOcI/n71PGVcuz5r
	 N26jKwX23w3pYRVMUuw7Y6M+WBu/KoUPoUIBZnxOFSKF7x777z466jLMDpSUL5/KfMVFk
	 93q71ne3ysVquxa9nYu/Di2hz52MINQcgQMuxY3bLOwYAJkFPPrncuxq/AtipHXkBakhk
	 swhJIdCeY+VsegJN4DhV6F+q1uwurkv7vJa+xhTkxgLwDH4mxIbSuLvQ32YbCKjL6WKB6
	 w9JWrO/ia3KDNKMp1fS2u3OpK69EImafuq6zhWjAuwAkSyqiF40/h/1uMZZpJyqzpHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jl+Qz1Wv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="dMAg/rFb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DF1606A323;
	Thu, 10 Dec 2026 07:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DF1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jl+Qz1Wv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=dMAg/rFb
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ac053524140;
	Thu, 10 Dec 2026 01:04:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	proofpoint-05-2026; bh=jwOGVBnGM7L8BewTFOSwPG7VuJNkHBPd2nkY6o6oY
	aI=; b=Jl+Qz1WvzxljNKIm65JeWtoDdgi3VmNoKkSiqEArn1QMK4QtXtNGYp8wj
	ZW70WDdA5rPLTvyrlO36dSXxZpEqbjKg1FpXNyXSTj4JQuqnlO2nD3wKrImhzC+E
	nAmCHvAAZnxo1CVSB2SXil88e7ePWUqLET7l28EegNPIBp06e8rZtpJWUHbdUR91
	hoL95bvVjtEe6hSuxI2aIH8OVDglfSLUQ1lKAKoz2yS1Ity8jRtoDZkUt519n0LJ
	6nY1zfSVeBqxHmTLZStNZRxJoGxBmF60R1nq8r+FYMPy5UfKFvxPURYaL4bluISJ
	iVwwsv6dcFxwhgfY7oQYSiIG8cu8w==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010065.outbound.protection.outlook.com [52.101.46.65])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8b37r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 01:04:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ETnX6mdl27OjqW0RwZgnxTkUwRYqmenqw0S8cHIMyeW533g1HwamgE3BG+0v2sc954d9mjbCuTX4ki28doiT8z06wt7PSK7x1VLX05S34XCP+esMIkXEWG1Aw1bN6bgYhJCVg6wZNfZD1/hZyClS8o504JiDz9rkN/nPTgEeLIkQaSj+hOHnqQQEm6BahKJxGzbeh6WFp/RBiJO4hdAMGvpsv/pfl3f1EBL0LSKsOIOPcWILTGY/ixtF8+8nOHMdOwdpFBvd6PwvwlzuyMk5MMsEWZ7WG1dMF9TUOzSTFu/hXqMzjV67k8epKLntnH6pxD6KCHnpLiMlWh8apqOu0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jwOGVBnGM7L8BewTFOSwPG7VuJNkHBPd2nkY6o6oYaI=;
 b=Lim1jooWm+JQ2dcjhgomXTyck1hFfGMNTC2CFx50F1KpiIZIGhkzz1kXhN30bdBwj/KlviMOcDo/7CdUSD72P7AwxNKEUQeCJoD5QgIuQWVNHgsQuQd/bd6y/obO/DTDRoF15ExRh5w0fqqDv/if4vuiqYAPkIHqD1I8v5frFal4Y0qgr4HU1xlWgyM7w9ACPW0ik0zvnoKaHf23VyFsNaOTsrvLYT73qnJU61HbOZ6ub33HF86uKAoJzznFiovpqiLaZlYKvp0oLcYFt7q+U6fDG9bCnx+u55OXpfTCCCloxHJpeYT4aWf8/YtzV1iozXkG3JPK+aQNkxkI0sI9iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jwOGVBnGM7L8BewTFOSwPG7VuJNkHBPd2nkY6o6oYaI=;
 b=dMAg/rFbsLjPloKJvJFvdSKUb+ZnYIS6aD3hHu8/DmdhgmKcG9ZJHKLagKNIFjMiEoN+FQIEYpVpulMMyNisKzwgGFNRtFJgoR1UHYIoyyNiGDxRRMJYvmIiXBvJ+iWwjKOgg8CYyMU6bR0KaYsiqIWJ5YfolXLPEcIng3zoNT0=
Received: from MW5SPRMB0010.namprd10.prod.outlook.com (2603:10b6:303:1a8::7)
 by DS7PR10MB7192.namprd10.prod.outlook.com (2603:10b6:8:ee::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:04:27 +0000
Received: from MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12]) by MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:04:26 +0000
From: "Raghavendra, Vignesh" <vigneshr@ti.com>
To: arm-soc <arm@kernel.org>, SoC <soc@kernel.org>
CC: "Menon, Nishanth" <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "Raghavendra, Vignesh"
	<vigneshr@ti.com>,
        SoC list <soc@lists.linux.dev>
Subject: [GIT PULL 1/2] arm64: dts: ti: k3: DT updates for v7.5
Thread-Topic: [GIT PULL 1/2] arm64: dts: ti: k3: DT updates for v7.5
Thread-Index: AQHdiHSwJszddGARq0ebEBw970t+uQ==
Date: Thu, 10 Dec 2026 07:04:26 +0000
Message-ID: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW5SPRMB0010:EE_|DS7PR10MB7192:EE_
x-ms-office365-filtering-correlation-id: 41d8e97e-796f-42df-e21e-08df568bd40b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|6049299003|376014|18002099003|10067099003|38070700021|56012099006|261028144727099003|261021121427099003|261009223027099003|261022075727099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|4053099003;
x-microsoft-antispam-message-info:
 PQu//emCstVla+vx4Y8dzYiS6KC60VJs7jnQm3nPdsCnkWthynr9hStB6POQBPzrvbJw52+GZdVk7jv5jL41gLS4jO4mZqP0gKOhOXvxbuxg8WVmL99RCU1fKoztsOktbqMZuq+mA0Bqoq0YHeaT7lVg/aHJKd1wp9kG7PrwjHT7nRctTuV+b7m080pCjFI2p7pq0pLTpXrx2KNh1qoOsmjaQWLc4p8oAo4fYeFNzbHrrTWRtqbncdi9PjuLGG3H+qSruzsp2RNZlnOsmWJ4GrOP21ubunZEtt2wWzUpGkT53GW3x8LJqA+44KR/7KtJYW/X+WC9HrMcSg0Ze28YUJLiXfSmbshCv7yMl8zIXkG8cM8jwtJIyC/udGEtrvoE0mYBkQP7jCDcKMfI45bx71kOCZUCHkc4VTBuDFl+++LamvrXXdD0XEkuTxaPeB7htuKwNQp6ChAEw1gRzeVwg8xr84fbY8TctrWZn7nzOfTNWtmplHDT/k0KmltpPjJlHBQlyFU892p2G0wyNkEgVV3lcyAhU3F5vjEe2QkkiuRySD2xp0kJR402OqtzsLihhOi+rKHWxNiltfeTxq0izLTnHuJsHgRoIhavKpMIQ0B/7R69Lg9MI992tBekU+DeBVq/c4a29+45SulVr17+iC3GBrxio8JXFnXD3iqi7ZSUkcGqz2tjxH/0HdiKj1qK
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5SPRMB0010.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(6049299003)(376014)(18002099003)(10067099003)(38070700021)(56012099006)(261028144727099003)(261021121427099003)(261009223027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(4053099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ajB3ZFZ0cS83MFJHem9aaXBGZ2R0K3RUR0RkRHRqa3NxSU9Yc1B3WEZxTEd1?=
 =?utf-8?B?a1JQOStJVGxzMUNhdlR3RDVIdzZMQ2MxZEVvN3VlRldmc2RDRkhVUm9zZ0F6?=
 =?utf-8?B?NEtlWk80SGxtNlRTY0FpYVpUdE4xMCtSVndvMFAxR0pkc2twdTVtYkE1MzU3?=
 =?utf-8?B?QW5hTzZQMjM1MWdWMzBqZ1dIRUNyRnFocTFsMjVMZ1hZeWhYVE12QUREWHY0?=
 =?utf-8?B?aDBRK1NPT3l6WWdCOTdzbGYzUXRra3NZYk0yY3hHVU9GR0tmZWZlRFdsZlg4?=
 =?utf-8?B?ZGhxa2JqYSs4Skg0Ymh6RnpUdzVWblJwaGNTcU5pK1RpMHhQN21EeER0UzdU?=
 =?utf-8?B?TW4rV3dFeTNCM1FadEF0Mzk5eUdXWXRrR295Z0ZlalgzTjJUNDE0TzJTT3dL?=
 =?utf-8?B?dDZvVE5FcjdYd1czcGt4VkptY3pqaFpzMU5BV0VtNkNVS1NjUExPMjZZdUk1?=
 =?utf-8?B?Vlh0TjlEaCtUdVhyL3RocFVxNHhyTDE1L2padzBjZHh1VitKbmZkV3ZrS2h0?=
 =?utf-8?B?cXgxS3dBaEpWSVpsOVVzTm0rd0FlTnRJaWs5Y0xHK3g5UGRtRHVWR0ZUWk1P?=
 =?utf-8?B?VlVXYXRwZnpkUzJlSHFUL0Z0b2EyN0JEOGZqdzU0WTc0ZTRnRnpRajAvazhm?=
 =?utf-8?B?dVFQa1lYWDJIVlFsUWhyUjViRytyeFlCTXlySlhTOXJ5aGRXalhsM0ZYZXd4?=
 =?utf-8?B?dDZaYkZweldXSmMvL0hkb0w5SDg5V1dXRzNja2c5RmwxQUN4SEw2OXpmTkx4?=
 =?utf-8?B?SlRqL3V3UXlnc0xDR2V2aFh2WElxRHdaYS9vanBLOUZzLzJpWjF1UnplWWY0?=
 =?utf-8?B?Wnd4anB1M2lSR0FoRFVxSGtHTjlVQVZXNytMQThLWEhoTUhMbC9YVFFIc3RH?=
 =?utf-8?B?UG80WDZ4YzhFV3Nqek8zcUo1TEYvWDNleG9yNXlheHQvZVZlQWNPWWR4UUNB?=
 =?utf-8?B?ZVdFNmVwU0NQRDl6TmMwM2xudGpialRSeHc1MlhmNlkxeDJwRUNhK2dTS1FT?=
 =?utf-8?B?MGtUWUxQSUcxbVBOaVNXY2RJdWswK2d0dE9mbkZkL0ozdjFUN3lCRjh2S1lW?=
 =?utf-8?B?UnhlT3ZtdWp3dzNQQ1p2WFpyZFErU21rT1pON1VIRmp0dXk4Tm94cXhucTB1?=
 =?utf-8?B?U1lhR3dIV21DZUt3ZVQ4a1NEd2dGWVQxcjRBZU9RSVVraGNQdFVzaksxczZ2?=
 =?utf-8?B?ZVJnSnFlMWsvWGZMd280Z2RMWG1WOU5BUURrTVVqUmg0aVROUWZWUnZyZHh2?=
 =?utf-8?B?QTdhUkNFdS9UbFVLTzNtNitKT29QdUdwMUtGQXJmRGEwMkE5bzFjYmIzUE1x?=
 =?utf-8?B?TmxIL3ZReEd2UVRFNU5EYTk0dUdER2ViUXQ5UmFhUU80YVU4Y3YyamVXNjQ1?=
 =?utf-8?B?WjZkVFhra3o0ZWZvYjUzVlAxSDUrRXBhOFdpRGk0QkxXT3Bvdk1tbFExVFhJ?=
 =?utf-8?B?bldNc1FVc3JxZ1ZRSDUwQ2ZOWE43KzhXNHFiR2pjR25adGRQeVN1ZlloTDQ3?=
 =?utf-8?B?bG1FSURJK0NXUlFQeWxxeUM4dkg4cmtSY0dubXFSczZtYzJ4QTVveG1LUSto?=
 =?utf-8?B?WE5FSnNISlhkazBOZUlXdWJINlVXZWc0dTFuUCtrVE9oUjFXUW40N25pZHky?=
 =?utf-8?B?MmhnVm5vWUlMRXlZVi9uTmtqR2c1U3NoR20vN1h5WmRFK3Vhd01VU05ZTFlE?=
 =?utf-8?B?Z2FEbzRHNG9aOHBDcW4yV2Eva1NQSmU1M01vOVFDbXFFay95SGcyVDVxZW9V?=
 =?utf-8?B?ZmREWmZLdzV6dGZMM1huaUlVN3d0bEdHYVAva2pJWHJFWTF5djBaM3IzRlAy?=
 =?utf-8?B?ZkVlOS81TW9EQTV6MiszUHkramNFZWo2Y0lJOE1uT2grZFVRcTNIMDN6Qzh1?=
 =?utf-8?B?RVhKcTQ5UzBQQ1B3MjFDQ3lJRUxTamJVV0ZrZzF0am00QkJvTklqdmhEYnpu?=
 =?utf-8?B?WUFBbnhZWEN2NWpKZnNka0g2bGNYbzBVcU1KTTdsdHl1NzE0T3ptNkQ4Q2VY?=
 =?utf-8?B?eTNTY2JHV0lGeUNwb09KUzlTTk15UmJFUjA0SnFsTXNDRmFFTWVabndhL0Mw?=
 =?utf-8?B?STJLNDV2a0M5T2g1WDJBKzg4MmRnVjRMenFpaVo3eCszay8zeGVYdWVrWHdF?=
 =?utf-8?B?Ky9YeG9CTTlzdG14NVMvL0Fwa28xVXU1YTQ0clA1T3M0blpvS0tBOGR1OVBL?=
 =?utf-8?B?NUtFWkRnY25DL3NMMDJRc1lkbGw4bmFIMkFBYjVDZnM0Tk84bU1kMHNJdmdL?=
 =?utf-8?B?RnEvZWF6ZUhIZktNc3NUOEgySFk3RnJlOUxKM3FPcTByK1JRRktvdUpBamNq?=
 =?utf-8?Q?LaJny8HcLlRpTl8xp3?=
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="------------hztcv1mQnNj6qfRsaiwbyK4N"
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
	hfpFpvDHluK3uLy1Jldeml3bDeyiW/3SgLM5Jl4MQgmYx+stqAHnVD0fT3ht1fWxFcPNZsTDS4bdLZ79Aj7/pDqbvv1cHL2HeBNnj7kwBuWb0FpPvbYmHoAp24PViq9YWSwi4k2k7DYzC3Jo/lQz3vRuKvN1n0MsssL5SVJhHTItOUiR7+wNmpHdPaix303f8FZwcUC9b/J6s6pWR9B/uWTz42gTXAV+kHWK9QVJP6UdWgXMvseT5PZ/0Nx3n4yIjaelbyaSUPlH+EXihMDiDpicAJviYewYlq4ZjcUZm3AdOMtTmZs1crd1+xhxEBUyGzo2Rlm0dcp6XnVzpENgjw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW5SPRMB0010.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41d8e97e-796f-42df-e21e-08df568bd40b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:04:26.7468
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4d1Y5H8QYcHf52RdG7409XHFjWDi9gpnXcYbvGLE7aN795Fm64UaxvCktysu0RDr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB7192
X-Proofpoint-ORIG-GUID: t8TS7RDRZu7hDgymbQwF1l9COUkeItK3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX14uNX/XHmDTC
 JXivZmaR5JPuoXoXyjoCidgcgMmdQm+RMeW1c+Xnx3cUtWiMauzWypb+gUUSotvQZmtCjqV9DJd
 aP7TGEILKRMRN/d/nQKpXDrs0EFx2yc=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1a4efe cx=c_pps
 a=0FlYyfQadWprtAtRvkXThA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=wwWhjr7460-4CbyE91kA:9
 a=QEXdDO2ut3YA:10 a=CMfO90hSsZcNubvDPVYA:9 a=FfaGCDsud1wA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX4OhhcQMu4U0e
 HnDggujdlszu2I2jZU3aCCWN9Y0ciiAQmdeOHOIVaRqFDu/2IuNaDquvJw7b+63ii7lr6GIEBLN
 FjdCvQsO/dhGH+mekZz25gsIwajMZd0t+RJOM5b1oK9xdtY0fC83c8pqr2iuDgFXjqaFKIxe7Fu
 kNaWBU0UiVPtidvRtD92PwxU+WNUpGfq3kusE3i9L+7F3/A8OC/qERGpJle+KiRlXzAii0KAMu8
 3cceJCMvwcQK86Rl++HNcbdp128Iiu9c/uvRzW9wtktEAw5F8Bz5ljZnFd/XBxFANmnyscAcCOx
 9kGncdlhFiEpWXtaJaNJKC8g4Yp7nvl9InVjxsp5huLfqoWIYhIr+qWecM/FqaLqJuLcM6+KgNS
 XFVkYlafPZXLk8ahlJ1gKe6+9MMfMBtMSwRLSFHU2a3wELhVPQnfUbdUv3ku14DclNSJ9ZkcWV/
 W/RVMJLPk3ujImejWdw==
X-Proofpoint-GUID: t8TS7RDRZu7hDgymbQwF1l9COUkeItK3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027

--------------hztcv1mQnNj6qfRsaiwbyK4N
Content-Type: multipart/mixed; boundary="------------QuNHEaFZLIt9EOP4enmP1VJt";
 protected-headers="v1"; hp="clear"
Message-ID: <69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com>
Date: Thu, 10 Dec 2026 12:34:24 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Vignesh Raghavendra <vigneshr@ti.com>
Subject: [GIT PULL 1/2] arm64: dts: ti: k3: DT updates for v7.5
Content-Language: en-US
To: arm-soc <arm@kernel.org>, SoC <soc@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Vignesh Raghavendra <vigneshr@ti.com>, SoC list <soc@lists.linux.dev>

--------------QuNHEaFZLIt9EOP4enmP1VJt
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi ARM SoC Maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git tags/ti-k3=
-dt-for-v7.5

for you to fetch changes up to 083d4881194fd4d2358040b25d1bee3acb3fc7a1:

  arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 capabi=
lity (2026-12-08 22:26:06 +0530)

----------------------------------------------------------------
TI K3 device tree updates for v7.5

SoC Specific Changes:

AM62P:
- Add k3-am62p-wakeup.dtsi for the AM62PX efuse GP_SW1

AM62L:

- Add DSS and DSI related nodes
- Fix sdhci0 clock parent and HS200 capability

CSI2RX (J721E, J721S2, J784S4/J742S2, J722S, AM62P):
- Add multiple DMA channels for CSI2RX
- Fix indentation in the J721E/J721S2 CSI2RX nodes

Board Specific Changes:

PHYTEC phyCORE-AM62Px:
- New AM62Px based phyCORE SoM, along with its dt-bindings

AM62L3-EVM:
- Add HDMI support

Toradex Verdin AM62 / AM62P / AM69 Aquila:
- Add SPI aliases

Toradex Verdin AM62:
- Add RPi Touch Display 2 5-inch overlay

Camera and Fusion overlays:
- J721E, J721S2, J721E-SK, J722S-EVM: Fusion application daughter board
  overlays
- AM68-SK, J722S-EVM: dual Arducam V3link Fusion overlay
- J784S4-EVM, J722S-EVM: J7EXPA01EVM Fusion2 overlay
- J721E, J721S2: DS90UB954-Q1EVM overlay
- V3Link: IMX219+UB953 serializer overlay
- AM62x-SK, J721E-SK, J722S-EVM, AM67A BeagleY-AI: Add orientation to
  IMX219 sensors

AM642 phyBOARD-Electra:
- Add gpio-poweroff

AM625-BeaglePlay:
- Add EEPROM supply

AM625-SK:
- Add TPIC2810 LED expander support

AM654 base board:
- Add boot phase tag to gpio 38

----------------------------------------------------------------
Devarsh Thakkar (2):
      arm64: dts: ti: k3-am62l-main: Add DSS & DSI related nodes
      arm64: dts: ti: k3-am62l3-evm: Add HDMI support

Francesco Dolcini (4):
      arm64: dts: ti: k3-am62-verdin: Add SPI alias
      arm64: dts: ti: k3-am62p-verdin: Add SPI alias
      arm64: dts: ti: k3-am69-aquila: Add SPI aliases
      arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2 5-inch

Frank Obergfell (1):
      arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 ca=
pability

Freimut Diener (1):
      arm64: dts: ti: k3-am625-beagleplay: Add EEPROM supply

Garrett Giordano (1):
      arm64: dts: ti: k3-am642-phyboard-electra: Add gpio-poweroff

Jianzhong Xu (1):
      arm64: dts: ti: k3-v3link: Add overlay for IMX219+UB953 serializer

John Ma (2):
      dt-bindings: arm: ti: Add bindings for PHYTEC AM62Px based hardware=

      arm64: dts: ti: Add support for the phyCORE-AM62Px

Judith Mendez (1):
      arm64: dts: ti: Add k3-am62p-wakeup.dtsi for AM62PX efuse GP_SW1

Sai Sree Kartheek Adivi (1):
      arm64: dts: ti: k3-am625-sk-common: Add TPIC2810 LED expander suppo=
rt

Siddharth Vadapalli (1):
      arm64: dts: ti: k3-am654-base-board: Add boot phase tag to gpio 38

Thorsten Lannynd (4):
      arm64: dts: ti: k3-am67a-beagley-ai: Add orientation to IMX219 sens=
ors
      arm64: dts: ti: k3-j721e-sk: Add orientation to IMX219 sensors
      arm64: dts: ti: k3-j722s-evm: Add orientation to IMX219 sensors
      arm64: dts: ti: k3-am62x-sk: Add orientation to IMX219 sensor node

Vaishnav Achath (13):
      arm64: dts: ti: k3-{j721e/j721s2}-main: Fix indentation in CSI2RX n=
ode
      arm64: dts: ti: k3-j721e-main: Add multiple channels for CSI2RX DMA=

      arm64: dts: ti: k3-j721s2-main: Add multiple channels for CSI2RX DM=
A
      arm64: dts: ti: k3-j784s4-j742s2-main-common: Add multiple channels=
 for CSI2RX DMA
      arm64: dts: ti: k3-am62p-j722s: Add multiple channels for CSI2RX DM=
A
      arm64: dts: ti: k3-j722s-main: Add multiple channels for CSI2RX DMA=

      arm64: dts: ti: k3-j721e: Add overlay for fusion application daught=
er board
      arm64: dts: ti: k3-j721s2: Add overlay for fusion application daugh=
ter board
      arm64: dts: ti: k3-j721e-sk: Add overlay for fusion application dau=
ghter board
      arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application da=
ughter board
      arm64: dts: ti: k3-am68-sk: Add overlay for dual Arducam V3link fus=
ion
      arm64: dts: ti: k3-j722s-evm: Add overlay for dual Arducam V3link f=
usion
      arm64: dts: ti: k3-j784s4-evm: Add overlay for J7EXPA01EVM Fusion2

Yemike Abhilash Chandra (3):
      arm64: dts: ti: k3-j722s-evm: Add overlay for J7EXPA01EVM Fusion2
      arm64: dts: ti: k3-j721s2: Add overlay for DS90UB954-Q1EVM
      arm64: dts: ti: k3-j721e: Add overlay for DS90UB954-Q1EVM

 Documentation/devicetree/bindings/arm/ti/k3.yaml              |   7 +
 arch/arm64/boot/dts/ti/Makefile                               |  89 ++
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi                    |   1 +
 arch/arm64/boot/dts/ti/k3-am625-beagleplay.dts                |   1 +
 arch/arm64/boot/dts/ti/k3-am625-sk-common.dtsi                |  94 ++
 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2-5in.dtso |  17 +
 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2-7in.dtso |  90 +-
 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2.dtsi     |  97 ++
 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi                     |  65 ++
 arch/arm64/boot/dts/ti/k3-am62l3-evm.dts                      |  98 ++
 arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi        |   6 +-
 arch/arm64/boot/dts/ti/k3-am62p-phycore-som.dtsi              | 378 ++++=
+++
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi                   |   1 +
 arch/arm64/boot/dts/ti/k3-am62p-wakeup.dtsi                   |  25 +
 arch/arm64/boot/dts/ti/k3-am62p.dtsi                          |   1 +
 arch/arm64/boot/dts/ti/k3-am62p5-phyboard-lynx.dts            | 533 ++++=
++++++
 arch/arm64/boot/dts/ti/k3-am62x-sk-csi2-imx219.dtso           |   2 +
 arch/arm64/boot/dts/ti/k3-am642-phyboard-electra-rdk.dts      |  14 +
 arch/arm64/boot/dts/ti/k3-am654-base-board.dts                |   1 +
 arch/arm64/boot/dts/ti/k3-am67a-beagley-ai-csi0-imx219.dtso   |   2 +
 arch/arm64/boot/dts/ti/k3-am67a-beagley-ai-csi1-imx219.dtso   |   2 +
 arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso          | 184 ++++=

 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi                    |   2 +
 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso               | 172 +++
 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso                |  83 ++
 arch/arm64/boot/dts/ti/k3-j721e-main.dtsi                     |  24 +-
 arch/arm64/boot/dts/ti/k3-j721e-sk-csi2-dual-imx219.dtso      |   3 +
 arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso        | 172 +++
 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso              | 172 +++
 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso               |  83 ++
 arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi                    |  22 +-
 .../boot/dts/ti/k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtso    |   5 +
 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso       | 178 ++++=

 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso    | 275 ++++=
+
 arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso        | 197 ++++=

 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi                     |  15 +-
 arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso   | 257 ++++=
+
 arch/arm64/boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi      |  21 +-
 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso              | 128 +++
 39 files changed, 3402 insertions(+), 115 deletions(-)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2-=
5in.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2.=
dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p-phycore-som.dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p-wakeup.dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p5-phyboard-lynx.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dts=
o
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dt=
so
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusion=
=2Edtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dts=
o
 create mode 100644 arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusio=
n.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso

--------------QuNHEaFZLIt9EOP4enmP1VJt--

--------------hztcv1mQnNj6qfRsaiwbyK4N
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQRQBrqaOmQ441h4YbUDQj8NV+8d1wUCaxpO+AUDAAAAAAAKCRADQj8NV+8d163j
AQCKVCiqH1oeTktWXcPEMzy9Ry9ZBpy7g92vAalZVI/XxQD8CwwiX3aDw+xIkLsblLEB75RT/jje
7+aqsPWJmIGdrAc=
=YT6J
-----END PGP SIGNATURE-----

--------------hztcv1mQnNj6qfRsaiwbyK4N--
