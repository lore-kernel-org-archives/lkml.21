Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293163;
	b=Aa89nxhGw82Zz81gEjgjTFNx0wfh6zcEaNCQtF+m7l/pnpRHBFA6faQPZhftNRPrcL/h
	 SpJLwWmNmM8ITcYrSLE7Rku7WlB2g/Zy60wjqCKO0v67ia7r6BVqh6ZHkTT18TzOR9H42
	 z6fQiWaTNFt8KaDhOupQxuFclFZOyjuBcMMfkglXBEPOHk1rqvUixlK5Xdw9Fv1tY5+cp
	 JZJMMzz4wvk2E3udDkyEACMS92Vq7yumvbVM3uBdNfm5FI2qDBjSqH7OjmUFr6UIF5UaQ
	 DY/iqK2myc+xhf5V0/aQRnL6nDEaX2xRmXHK88+uGdhfGpedr415Z/3/dUXQ9abnmOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293163;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6AUf+VYEjVpMRHTc9fgTwBNOQ6i8hgCJ63vqhByxgPs=;
	b=dDv4aTtK4wvMbtq7K74vUlZ5/XtGtT+SxTyKyqtEPc5CusfSmPelmIk5Ez8RiYG9LMgz
	 LSgJqcH6/WGmKNrfbAEnFNgdpojMH7bHadf/o0dZ+YzaSPzq4s4eD4AempV+CuLJVvSOg
	 kq46+fJkczSN8hpdfs6dom0riNd4RqdWlP15VyorRbY4jgCP8EYHV1jdZH1IwpyuiVlRN
	 IID2/U22uxLBftRqaBAJrkNwIjO2Y42d0fSbEP91ABhNn76tZD6Hf04aenPrMXsSw74Ik
	 imLci5VJcmREdMnFdxPsl92g+Dl/IziszXqam/LtBQEMv08TeiSZLrHDywNuDsmDdiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Ne4tRpBR;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e2Oxuh+a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C54606A330;
	Thu,  3 Dec 2026 10:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C54606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Ne4tRpBR;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e2Oxuh+a
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHVDl1472697;
	Thu, 3 Dec 2026 04:19:05 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6AUf+VYEjVpMRHTc9fgTwBNOQ6i8hgCJ63vqhByxg
	Ps=; b=Ne4tRpBROYFELjl4AlLU5+HwbtDEZ92sBxvyEPuVvdv+2777C4okqlpEU
	WE4kNFcrW4OFY4t4yv7RE1XZ3SfV983XfGy946LlfUz/AktVcNtOHB3WzMSC9vs+
	nhADQLHACNhl4kLRE6yizFu9jdw7yn5kbnkyqylsX7ha/3lOuHVF7/xSzhQ5XKHE
	YlZ4kuLzFc8EIa9zNYDxOFSYvWkWHNpdBvr++ltKeVDEUVFqkA/mDtO+DpmTDjrA
	OeNK2vMCn2wrCgc6iEr5eYhoxbrq6rTp6vLUTdbKgsFO3ZPpTCi9nYc0ipgjvZPf
	CowcolKZHKyTGpZNZ9CVZxzOl01xg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jb1ne9fyq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 04:19:05 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYafVbaAuLctC+A6dF1YjAFTf/h1yP1y+Z8jEiyiPi/hZ4hDx6nO0nJo013imQeJMeKGAamz25ifppxRMb0j7pOMFwPwr6bKNgmhu0EltAUiowLolhZ/w0M3gFjWNwxrSQ0i+eFzdJXqZyYIP7yyXbTn+S9gh1HUyE3B4g0UKJdnJBDoSIwvuT6ipo/xjBsZByorL0lhVx6huQOYJZmBOFLl8XC0nWSutN1uDBu1ssMbiaylDy45DjGxteBFzkJSpB3FA0OgHTIn7WGS2UydQSpwUQrtCf1B9utDpcOpLXmZzcLxes27KesXWizfPYq29xE6HbHvIfwntFu3K/PzwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6AUf+VYEjVpMRHTc9fgTwBNOQ6i8hgCJ63vqhByxgPs=;
 b=ROsnUbjNAE3QDrKzZeZYcEIh4RCPp1Md4XcM+GNg3zZ9kfT3lqiRJ/MOVnDvID3DDiZdFYJg7qDAStiDM+DdmxibPjazplYzfh7zOUe+sRTi8n/PERMn9+W+LV0P357SRbI6+cAT+P/RuObAQdY/BS3hzs9IWfUmc0hqD4mcy/nDyPLNg3DUeBN6z1L5IkmPQiCUh39xZmSibp+u1nXzJpd1/BOTxfB5BfijXYszRZpm2EAo3vE9ANgSnNvqbupnizZgaVouNW4vH/PwoCVZb3hdOcaRdVcfI8sfGOpiZeNSaNpfYo5iA7JSUNb9uPcEv5MSwnGwfoApibvZfBHkJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6AUf+VYEjVpMRHTc9fgTwBNOQ6i8hgCJ63vqhByxgPs=;
 b=e2Oxuh+afBrFe+RRUV54uQieHDOhRAKPFYfdqxca0Cykx8J891bJGZmL34hzSqC4qgXaJktMjptgU0/+w4ErfPDfJtLgsmSQp8ZtoqG+w3vIEb0qaHFgZaKjVSYFLWazCHmo3thz3gf+jbOapUk1pRxP+a8/MDztRU+7W0eXdp0=
Received: from MW5SPRMB0010.namprd10.prod.outlook.com (2603:10b6:303:1a8::7)
 by IA4PR10MB8568.namprd10.prod.outlook.com (2603:10b6:208:565::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:19:01 +0000
Received: from MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12]) by MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 10:19:01 +0000
From: "Raghavendra, Vignesh" <vigneshr@ti.com>
To: John Ma <jma@phytec.com>, "Menon, Nishanth" <nm@ti.com>,
        "kristo@kernel.org" <kristo@kernel.org>,
        "robh@kernel.org" <robh@kernel.org>,
        "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
        "conor+dt@kernel.org"
	<conor+dt@kernel.org>,
        Wadim Egorov <W.Egorov@phytec.de>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "upstream@lists.phytec.de"
	<upstream@lists.phytec.de>
Subject: Re: [PATCH v4 2/2] arm64: dts: ti: Add support for the phyCORE-AM62Px
Thread-Topic: [PATCH v4 2/2] arm64: dts: ti: Add support for the
 phyCORE-AM62Px
Thread-Index: AQHdZkrhvyQh+TwqHUKdHpiiqBKLkbdKuGYAgACab4A=
Date: Thu, 3 Dec 2026 10:19:01 +0000
Message-ID: <2dc26ac3-127e-40e0-a3cb-4cce98984614@ti.com>
References: <20261027193901.3538135-1-jma@phytec.com>
 <20261027193901.3538135-2-jma@phytec.com>
 <25861179c3f03eed325a691912bb357d21abb6b1.camel@phytec.com>
In-Reply-To: <25861179c3f03eed325a691912bb357d21abb6b1.camel@phytec.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW5SPRMB0010:EE_|IA4PR10MB8568:EE_
x-ms-office365-filtering-correlation-id: aef8a1e3-3caa-406a-942a-08df5126d9c8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021135927099003|38070700021;
x-microsoft-antispam-message-info:
 lz3CiAvkcJPVxFsIfnHGtceOqxVSsK9kbC+/YMYaLV1PhjvvH5fNbcDiEHTAt3rfqm5aVCbQwp01xGInBA/IJ88X+oW6EAcbrGNYjwPUkiCDMdwhkicWhfc7fYgJWRwDTlhtn2xUXh+qZgT+mVeHfJU03gvk7Y8JeD1Mx33ospeBjuJezhSO6mmaSp42PG+g3x4PULZZzKnJnK4Hp9VGf7qolv5rX5PI9W3dP6AsD+fDjm9pbak3MCREeq0x/YYpntnuEY5BjW3dDgSsEi/OPh6zQiJyyEyHtOt0ocjI6qfTvABPBQLl5reWXQDuw87kWtcFx/mbl93M2CVvWJ6eYhuNIUAe8s6qw6twMoyww9k/tk6DaszUeOXfFPvPYWeTkgIWOV76IsklLMrLbHhW3CdNZD2oxngoylO5qkbTaPhlDZpjq1Cts7ePmwOyL/EWOwgUzcsgRLcXY4r22WYgoROQ4DTHSJWvexAjdQGsJgsvHHUc4RstCoSMZP8Prkdyn/y8L4h+KHpct2mCe6HU9zfBDmNEP6kwCzxRvI+v4xop/uvEQJGcT+UJ02f516cEP6REOTXypcddbK8L+KZioneFyzKXf7w3bWhx61WjsCj/o+m4ZzSZOb+VlDFIUM9JkwN6Y1+ijRIe4g6i8SILNr6W8JnjygbQIIO7nQT0OKkA8kG9vZByZ+kdrNE07q2ATp2O9XL4AtE5sVCs3uaNyA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5SPRMB0010.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021135927099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SnV6bEEwQTRSUWJaakpFSW5hMlJubHZabTZZZXRxZXlLbEJCTmVmRzEvdE1y?=
 =?utf-8?B?ZHZqUGNLV2szZmF5R0lOMXVpUFJwUFRLVUNGY01MSnovdXZRdStDa0JGZGph?=
 =?utf-8?B?NVVqTmFyVWhETllLdFhBTnd2MjVGRkovMGIrdUFicVNZKytvcDE1T3FnaVdn?=
 =?utf-8?B?VVlnalZUQnpneDB4QWUrbldrS1Z6YVhxWGxNRytPTFQ5YktqaDhFYmd3b0x4?=
 =?utf-8?B?QjZQMElSeEp3STNBZUVkaWdqdW1DTWFrOGRHT25QNFQxaW5xRDBvV09hUXZh?=
 =?utf-8?B?YXc2RVNTalY5TDI4dlBBN2haOFN3UTZHa2F4RWFuNmhpcVZxVVpEOWwvUjdu?=
 =?utf-8?B?V3gxdGE2SXJ0UHlDWFBRN1YrQU43NGM2ZnZYcW9kY25wMUxUVWl2RnZ1YTlF?=
 =?utf-8?B?c1BjZEFveUlmOVBNQXZiR0Q2R2RhNkVicGpmRzlZZmJpOXA0R3EzWkZRSFFW?=
 =?utf-8?B?ZjlFU3RjdEYzNUdkSFdrTDBXT3cvZUpCZHRoZlMwM1RwZUJGVUErYnR5eWN3?=
 =?utf-8?B?MWpabzYrTU5CSEgzNmNITmNWTmNtVS9YeFovMS80Q09KTUxKQWI2R1dyTkFJ?=
 =?utf-8?B?K0NKRjh5T2JBT3orWFR1OE5NZHFmYk03dmVNT25vSWFxdzhmMGxwR0ZTRnM1?=
 =?utf-8?B?anlDblgrWXpvN01tOUhMeExnd0dvQjVyT0tMV011TDBuVXk3cXRYWVE4SThK?=
 =?utf-8?B?UW53UC9DeERMMFA5ODJma3c2elBVYlJtdytKSWpLZkFhUGs4WnN0TDZMb0tO?=
 =?utf-8?B?Vy80MDBwcEZBSmNyK3g5YmM3YzJsQkZHRHYvRUhmREVoT0tsL3FiMnJGUkcw?=
 =?utf-8?B?aElIUW85Yjd5WWI3akJ2SmYyMGE0RVoxdDcxME1WSmY2RTdEa2QrVHNaZWxE?=
 =?utf-8?B?b213UzJ1YnZGZE1Yd2xtZUluaUNTTHNpNjFoeGZLVTVSMTExNnpUR2NyYWcx?=
 =?utf-8?B?aENEaURRRnRjbTM4TXUrTXJTNFczaWZEejQ1d0YzOFlGMFdZVkFqOG12bHAz?=
 =?utf-8?B?SWtwWkduT1BsbXMwMGhBYUtZK3JEWG83YlZrd2J3VW9FTWN2V0QzYUR3WVUy?=
 =?utf-8?B?VktzaDBJZHRDN0M3K05EaDNXY1hSM1VlMlp0Z1prWUltS0JEMklnbUFJMHd4?=
 =?utf-8?B?c1ZwQVBzVktOT2NvZVNkNEgzY1Q3TExMaFFvSXFidDkwaVRkRE1MNFI1a3hZ?=
 =?utf-8?B?NzRUb2g2TGFUM1ZFaGJJdW1FTkZIN1Y0VHBJS2dMdFlCclZUSk9zcTVUYm04?=
 =?utf-8?B?NTdpcWZCVlorQXNjQXhFT2dadXFtZ1hZSEkvTGlDRG5KYkxoZnp0Y2VLVG9k?=
 =?utf-8?B?NG95NjZBTWNXTWFGUXh5Tzl4eWd3WWZiaGVwVm11RGVKa0NCaGFnWHhvcnpr?=
 =?utf-8?B?V1JzdWJkUUdtU0x2ZFJuM2dUTUtMaGdyS1h0TlIvRXpZck1WQ3FzNWhSdWdU?=
 =?utf-8?B?LzA2YnNPVXdvNkNRdHZtTW05SEVOSnd1L2M1Qm9kQXIzUlFlSkliQjJnSEls?=
 =?utf-8?B?T3JValVxL0kzbUFHaVpWTG5QS3B6VXNFOEg5cW9pWkxleVNVOGpZUDR4eERz?=
 =?utf-8?B?aTdORU1pRnlOcjltdW1DeVJ6SWdTMkZuSzArdHdiQWxGZ2lWckdEL3U3QndU?=
 =?utf-8?B?dmx0U3dmYlJsSVJNWHNEWmJIbUdHazJ3MHQwRzlnRERkdERBUzBWRDEvWEVJ?=
 =?utf-8?B?Z2oyRitIdDFBektpajJPRVMwWHFqRm5KeHM1S0dLOFZjT1hmTVdWcGFPNmty?=
 =?utf-8?B?QVhsamtkWkJVWHpDNEFqV3d1YnhOMGNPbGhKc1psTlRkMWptNFpDZldWQlh2?=
 =?utf-8?B?TVFTTzFFRUtxL1VHSlVYMmM4SVRSaFVPT3lmRUpqcWVOUUNURGZSS3FUOXdp?=
 =?utf-8?B?MGhrY21PZFdmVTBVekZpQVU3cWVpbEI0MVh5NC90a1VXNklMRTNkNklyL3Ba?=
 =?utf-8?B?MmRyTVRxU1czcFdidC9NNFpKWWpjYmZhcFVpTXdteUZDK2ZWbjArMHROeGFh?=
 =?utf-8?B?NDNWQ2xyc1ZmOUhxUzdONnZ6MDlCQndyVFNOOEYvRjdPU2J4TlN1UURwNWZZ?=
 =?utf-8?B?Ni9ZREVwR04wa0ZOQUJWdW9BWmFLMzF0c3dpMzVSVWdGV1Fta0FXV3pPSXVV?=
 =?utf-8?B?TTFSck9UeHJjTzRMTkU4aVovT3cyK1pNRTNFK1pqdDZsR1hsS2VWVWlMTytW?=
 =?utf-8?B?bWI4Wk9LRlk1c3Zoa0FBZzFpWCtBTVdkMkZQS08wbStDWm9leFRWSWd6TURj?=
 =?utf-8?B?RUowQkpCd1MwbHdJclhjdDZaMWdPdFJ2ZUFONWkwNy9YTmF2MlQ5c3k0MUQ3?=
 =?utf-8?Q?xTzfyRoVpTye8zmPLp?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8FF248010584F646B28E18063E46477C@namprd10.prod.outlook.com>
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
	F91TDo2NjRJLfB7bjJyXLTklGBIbhxaI2OuijjtDRMeBV0qvM1WRjd+ftiyo2VKD1WERScer7cSmZdfnoGIOHUY0oDpSFMBiB/VFFUY6T+NAFPr26Cq/5QHQ5uKsJ0sXhsWJzYb/VgjrWuyM5/RvWcfE+Yx8JBS3KKBnt+jGZcz2NMsLd8IpOURtxQkugGN7Vc0aCOiKI0Hr8hLnWyGrvn9b26b2mv4UXjIkrd3HTcUO0E9voZycnEBLlo2+e1C66kMEQ5UhAhSiSd1Bw6wgPP93eGRonLLLqqiLYnDqJyjRqnLUr+X+VkohschhWichXoGyZfmooNugeO8XNuFFRg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW5SPRMB0010.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aef8a1e3-3caa-406a-942a-08df5126d9c8
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 10:19:01.4205
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GwcN344CbCoegILc6pFET1eK73TuxyufrIvddlKf3tqWy2ZwW3UOgOPjQTEpnAk7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8568
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfXzqii9YgQN9Z9
 v10G3ykUF0i5mMfxFfpwUxkt0rFVMKyIUdSGgDC7zcglf56gZW+eXSv7VdKrOevlcPI2c3y9Uhn
 mVrScjZ2T29pmiHNTCnZAx5F2LxxNUo2NNBOlYy0w6JQOZptidjVmAbjoXhPkEOXyPt5xvbSa2J
 /VX1YBI9W62df9STmWvmqMKosETinMB9D9MoXpBC6x/RpuLlPG5XvHaQduuZVe76T5bLB5DRHZC
 Gi7FDx6npDz5Kt1d1RLK8HmE1mkq2VuOiIJh9gx2v21TjfoAhxfbs/SSyub1/jW8E9KrWsCCS/E
 X+R6JrSzUnfjRJFj3Olcc/vedqwmstzvLAAZ46x0QwGiL7wo3oNi5Oy/Qy6u7kT6CIjtO69Rucu
 BV8QbNoFTXBJXjQL3PTe+lVffHfdP8OsEQiULU8jekEr9LrYLzCei8tM4kiHJ/yIqQyTppqM2E3
 /expUE11ohD0EgqcZZA==
X-Proofpoint-ORIG-GUID: YQ7k0KeHzalAf6ZOujYl5p6ilXC42tBI
X-Proofpoint-GUID: YQ7k0KeHzalAf6ZOujYl5p6ilXC42tBI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MCBTYWx0ZWRfX+OUVyL+etv5q
 krEnIhdtCo5L7CqhbouFenlXX7OZnv4bkfvyjnNQU0gF2RkGwfmTi0jkhMscmTBR1LmEnXQcm59
 5VmY7n2WYFwn1Jt8R8hbmy6OGaa+R1c=
X-Authority-Analysis: v=2.4 cv=UYXE26SN c=1 sm=1 tr=0 ts=6b114219 cx=c_pps
 a=IF27h1RdCV0SK+IF5nJR9Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=H-FX2RGZdNhm6hlDoX8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030040

SGkgSm9obiwNCg0KT24gMDMvMTIvMjYgMDY6MzYsIEpvaG4gTWEgd3JvdGU6DQo+IA0KPiBIaSBh
bGwsDQo+IA0KPiBJJ2QgbGlrZSB0byBraW5kbHkgZm9sbG93IHVwIG9uIHRoaXMgcGF0Y2ggc2Vy
aWVzLg0KPiBJcyB0aGVyZSBhbnkgYWRkaXRpb25hbCBmZWVkYmFjayBvciBhY3Rpb24gbmVlZGVk
IGZyb20gbXkgc2lkZT8NCj4gDQpJIGFtIHN0aWxsIHZhbGlkIGR0LWNoZWNrLXN0eWxlIGlzc3Vl
cy4NCkdpdmVuIHRoYXQgeW91IGFyZSBhZGRpbmcgbmV3IGR0c2kgZmlsZS4gQ291bGQgeW91IHJ1
biBpdCB0aHJvdWdoDQoNCi4vc2NyaXB0cy9kdGMvZHQtY2hlY2stc3R5bGUgLS1tb2RlPXN0cmlj
dA0KDQphbmQgYWRkcmVzcyBpc3N1ZXMgYXJvdW5kIHByb3BlcnR5LW9yZGVyID8gUmVzdCBsb29r
cyBnb29kIHRvIG1lDQoNCmFyY2gvYXJtNjQvYm9vdC9kdHMvdGkvazMtYW02MnAtcGh5Y29yZS1z
b20uZHRzaToyOTogW3Byb3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAnZGV2aWNlX3R5cGUnIG91dCBv
ZiBjYW5vbmljYWwgb3JkZXIgKHNob3VsZCBzb3J0IGJlZm9yZSAncmVnJykNCmFyY2gvYXJtNjQv
Ym9vdC9kdHMvdGkvazMtYW02MnAtcGh5Y29yZS1zb20uZHRzaTo0NTogW3Byb3BlcnR5LW9yZGVy
XSBwcm9wZXJ0eSAncmFuZ2VzJyBvdXQgb2YgY2Fub25pY2FsIG9yZGVyIChzaG91bGQgc29ydCBi
ZWZvcmUgJyNzaXplLWNlbGxzJykNCmFyY2gvYXJtNjQvYm9vdC9kdHMvdGkvazMtYW02MnAtcGh5
Y29yZS1zb20uZHRzaToxMTQ6IFtwcm9wZXJ0eS1vcmRlcl0gcHJvcGVydHkgJ3BpbmN0cmwtbmFt
ZXMnIG11c3QgYmUgcGxhY2VkIGFmdGVyICdwaW5jdHJsLTAnDQphcmNoL2FybTY0L2Jvb3QvZHRz
L3RpL2szLWFtNjJwLXBoeWNvcmUtc29tLmR0c2k6MTk0OiBbcHJvcGVydHktb3JkZXJdIHByb3Bl
cnR5ICdwaW5jdHJsLW5hbWVzJyBtdXN0IGJlIHBsYWNlZCBhZnRlciAncGluY3RybC0wJw0KYXJj
aC9hcm02NC9ib290L2R0cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjIwMjogW3Byb3Bl
cnR5LW9yZGVyXSBwcm9wZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQgYWZ0ZXIg
J3BpbmN0cmwtMCcNCmFyY2gvYXJtNjQvYm9vdC9kdHMvdGkvazMtYW02MnAtcGh5Y29yZS1zb20u
ZHRzaToyMjk6IFtwcm9wZXJ0eS1vcmRlcl0gcHJvcGVydHkgJ3BpbmN0cmwtbmFtZXMnIG11c3Qg
YmUgcGxhY2VkIGFmdGVyICdwaW5jdHJsLTAnDQphcmNoL2FybTY0L2Jvb3QvZHRzL3RpL2szLWFt
NjJwLXBoeWNvcmUtc29tLmR0c2k6MjU5OiBbcHJvcGVydHktb3JkZXJdIHByb3BlcnR5ICdwaW5j
dHJsLW5hbWVzJyBtdXN0IGJlIHBsYWNlZCBhZnRlciAncGluY3RybC0wJw0KYXJjaC9hcm02NC9i
b290L2R0cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjI3NzogW3Byb3BlcnR5LW9yZGVy
XSBwcm9wZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQgYWZ0ZXIgJ3BpbmN0cmwt
MCcNCg0KDQpSZWdhcmRzDQpWaWduZXNoDQoNCj4gDQo+IFJlZ2FyZHMsDQo+IEpvaG4NCj4gDQpb
Li4uXQ0KDQo=
