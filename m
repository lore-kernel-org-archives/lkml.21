Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748720;
	b=sc+kFGjUTc0YxCJx1l8gU8QyMf+JkqsB1Tt6iWNpZ1CDQl7HRBeYTsmyXAqH25peeGVg
	 LPs97x86VunolMTZPee/QgmSK+atT4a8LSPOwoCKngs+6WPHJCbV7yrheICruRJHdIo1d
	 D66qkHJ1wI96zeEC4AFn3kZg2lbLbQ7QG7WvvkirK2wg468zZWl+Mf0bLHlLwqKhMaCWl
	 XVBbiqmff/K+apVFTZpNuAyOgxirXig2rDV8dTZHb8zYRUFcOfZTBdFruF5to+HM/rMPp
	 zATzjDxo1R2d5BVGXOuAJHU9bO0hQQ/0MQUZa8tl5JtCqg/JvcJQAJLBWYQCBhFZW7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748720;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6fD8gVs49bacVo6x/8BtoTdwGxm/qDrgNJLd8Vc5dT8=;
	b=yLe6rLHoaxlCrgmDFIHKvSL3FnfYGwhTQfjbA0cdKGc0t7bBjUweOsW2X6V3dDhNHozc
	 1ggEP/dSsBlM51Gd/aUFuQHQdkXEXVKBaBpUIJciSjsQcZUjHUFTIiyRc2AhmCrOoe42D
	 UqGY13D9JQymt27OAEfhNkoC6VOi4ZBFCp8HUcNjiY0MUST9LqT7mpkvv0tDPaLdRRpZK
	 4g3OvEQzngaHJMSZX9YD1k6tcLatYGCfIKHZ55ZqMBChUoGmsauF4FQLIHs6C/QnUv9Jl
	 qqAn3gTRkB4Q2S1EAxDhHmFySAVQPjEOwlcnVzPXvcjXo+1ncC8YSrlj/qk01wEDyEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=a4FPf2zr;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=pxXfUNot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D03606A31D;
	Tue,  8 Dec 2026 16:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=a4FPf2zr;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=pxXfUNot
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8FjpOi2759493;
	Tue, 8 Dec 2026 10:51:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6fD8gVs49bacVo6x/8BtoTdwGxm/qDrgNJLd8Vc5d
	T8=; b=a4FPf2zrifBC87TiiHR9Q4t1hYls81C15RfGSFskqRif8Z+cSavyNiRmT
	He1lXHU1kQ6AenSzWlpbb16SrFtp4DYIuSu/wG4P83pgkcoKsaF+awLmTrRUlNtL
	KWmreBtGnLw4hUzwpHJvs7fZx3FGnIYxeOc2wl19G5XyMM3tve9mOTItjlYz7lg5
	cFo3gPahImVm26MXDbky8fLH6Psjtm2z98ICuNjARtKtdjeswYvK6M+pV2h3FA4E
	kbiVYh61G89FyzRbVE0a7pwuP5VOQ0B/Y+h5Tg9NUmytbfsbLIuVCH/g6mJKAzBp
	JntOB8kTgWOENlHFo0hqsfL19MC/A==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gpc4ew-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:51:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DEhV77sthhf5/2QhJV0LmU/o/kc8nlE/MG408zxv4sLT+XwwedebyDop4GXSN01zIftXK7VgNcitTNInUr2OnTrE2J1OAxHV1qJrrCFgZlzvm0paGstzhxOL252WrN/tSj8RPyYTa/L1An6t2RtMFqWh7GTIEC1ukfIoQbN39z94A2+OWbrHIm4TRaiHESKjK09+nd94fdcYDl9erHf0/0RPaNPAomcoSzZ+NG1swkZc+0jGzvDaz8FHP07/01H7jByGDIC+p57hiy09y1Zpg0ytRKsdmDJRddX+YiWIwYIhgTW3cQbrN7PUh7nfOt/wPc46v5VSZxroZsd4LdkfFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6fD8gVs49bacVo6x/8BtoTdwGxm/qDrgNJLd8Vc5dT8=;
 b=tES1rIi2Td1lGBlr4+3J9uyKr7jiKEjlFs4rirPs9mqXnjuIiB/fwK9I+fBLAXRl2gN8c/CVtnYp+KMCO0S4JvWyzcMd7hZeLb6DUaESRj8ysiDZ9BBpzhMX0Pbp+ptDCeeh9KuRIB6InXf9xAubzutE6vz8PeIovufkTO5uLHreRwmxOJAgSTPwJfzuM/IO246Bs/OqxpRsm44uvUgJQgDUgauCAlLyE5lcopgM95ztNA/0Nt365Lufz734gk7BpalLVJOouSH15Dw/vb8YAN4qe0TA9MCZ4kTjgQjsWX2V3xr9zofmvXj+jWGl1e26k02AJ2AtK5Pl/dFPtctJ0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6fD8gVs49bacVo6x/8BtoTdwGxm/qDrgNJLd8Vc5dT8=;
 b=pxXfUNotw0ZdbvVPYekRFSMr78OkYsb5Aaya19XTDyChXI7P3sJMI2hqYCOSWoa8IVLZVDrGn/eovTGTTi+5Plf5PT7e9fsWGpK7hfQv9sUKQ1qsoIc43r1QWRiRfpaf0znP0UxdTPH2+trbmP1N1ryu0o8BWHV4BJTo1/2hPZw=
Received: from MW5SPRMB0010.namprd10.prod.outlook.com (2603:10b6:303:1a8::7)
 by CO1PR10MB4419.namprd10.prod.outlook.com (2603:10b6:303:95::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:51:26 +0000
Received: from MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12]) by MW5SPRMB0010.namprd10.prod.outlook.com
 ([fe80::123d:806e:17f0:7f12%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:51:26 +0000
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
Thread-Index: AQHdZkrhvyQh+TwqHUKdHpiiqBKLkbdKuGYAgACab4CACElMAA==
Date: Tue, 8 Dec 2026 16:51:26 +0000
Message-ID: <3443600d-3c4b-4aa7-a913-8a9241a5c222@ti.com>
References: <20261027193901.3538135-1-jma@phytec.com>
 <20261027193901.3538135-2-jma@phytec.com>
 <25861179c3f03eed325a691912bb357d21abb6b1.camel@phytec.com>
 <2dc26ac3-127e-40e0-a3cb-4cce98984614@ti.com>
In-Reply-To: <2dc26ac3-127e-40e0-a3cb-4cce98984614@ti.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW5SPRMB0010:EE_|CO1PR10MB4419:EE_
x-ms-office365-filtering-correlation-id: f836153b-dee3-48ab-7409-08df554b7fe2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|4143699003|22082099003|18002099003|56012099006|261021135927099003|261009223027099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 GiDyNamVQQ9hfjpEa4/5OPMEB9CW6q1JjcVBayJLj8odLJktb/H86+FxsnGI8NNXmDQxrl1kIuSSxh7UGoM39shwfxi898a4x7Alstwkyk86hcfdHIvQWcIdW/9Qo+HLdR0GR/NAa8fvNWOkLKI+gEJGQ8TXTaIYqit6jm7yctwUGqpMWMkyy4SJ32oOc/fAs/Htc3wxS6Hwc/pMonDxawvkQsMsmE39fIWQZdTEbuH8EIvsdGjacrPmWosXI60KcZMLgbWpK7ckh2k809Fi3nY1+Gn2p/+S7OD1EQHQPYdJXzV6J+DhduVa+3J8T8VyCGD2W7V9gJP6KxendtO7a6ZnNv42Why6ez9qH8EZbC+KccNVhJsemedj9BGX9priFOwtKPuPHsskwHv+7nm2npFHSbQodapjT4rHaL9RgxIHbQ3RFgNws9mNPTMfwbt+l8FP0EC4wlstpZz4BSm1E2siuZqO667gYmwi1HGX36SGyib3dJaSRDJ2RQBUnDo7ZwprKU8LdWC05jydG3qreCLeMl8u/E0ruKPiYfMW6ip18+axY19iCLOy/rmW63qMwKpc1sFyAepuVOuh+KfvMAndKkdsGuFGC24Y+nDtPk0hwPxmzs2gnjMlRyaGrdtGbIdhoqKN74EDgATgLEUr3f6FNDUbyW+sxHDwr9Dcoc9WdQwl3g66aYLBK49HHasp5b+5MZwQ21ROk4ZrK3Vnjg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW5SPRMB0010.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(4143699003)(22082099003)(18002099003)(56012099006)(261021135927099003)(261009223027099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NCt4K1pnOVhFQkNRYlZoWjc0WDdtLzMyZzRFRDhjV2E0ejl0dlI2NGRlSytI?=
 =?utf-8?B?RkxsTnRScUtMWmdEd1lOM1pmeFdHLzZyRFFTTWZrcTJLMUs4SkJlNFBucUR0?=
 =?utf-8?B?VWVMc3FLTlRlbXJlajBCaFJ2ZSt0TnRpU0o2c2FGaVg3SnMrd2RQam4wS2lL?=
 =?utf-8?B?alhVS2x0cjZpamw4UndxcnNNdlE0dWQrc1ZwMGx6c0lGVy9nQjRDaGJOVlFD?=
 =?utf-8?B?R0RRS1FQemFGblgrSjB0UnpkRVVIVzBTMk94cVNEbVU5UG43cnMwbmNEc1My?=
 =?utf-8?B?UGtYRGZ4SkMyVXhlU2RzT3pIWWprOVpScVJ6RE9XWThuelVRZHVzNkJsMEVQ?=
 =?utf-8?B?V1cwUVNiU2RsVC9VSUR4L0luNWlhUU1VV1FuVHlyTUFDekRFeUlwZW92YW1F?=
 =?utf-8?B?YTJESlJCdTArc2RDNGVnMVZwcmRGY3B3M2dwK2tNL1doUGI4UG80dXBiL2FV?=
 =?utf-8?B?alNHQlpzU2tIL2xGNjB1d3drRm9iYlZFRXd3WkF0Z2hZVVoyb0xRdnVtbjdQ?=
 =?utf-8?B?cy9lNEtYSFdYc3BVQmczei84YWtUVVp2dFZ4QkVCSVJYT2IvdDg5MnU1UFJN?=
 =?utf-8?B?UmdteWt2MFhlSWZ3eVlqRW1aU0JXTzJsOWZwMnhXVDd5ZFZFTWNwbnE5Ry9w?=
 =?utf-8?B?NnM5UCtMRzNZV0NPRzlHM3ZCRjBHaVBxSkRGa1FwZHAyaTBOZmU1Y1ZXMUQ5?=
 =?utf-8?B?eFdCUFZnSjBoRXExRDdXVFdJSVJ2WDl6SkdQY3JWOGdlQzJGbFM0R1FQVEdv?=
 =?utf-8?B?cUsyN1pZc3F5K1JVQmV4Z2s5WnJ6SDFwbWlGMThyQXNBTGxYaEZvRWphcXJs?=
 =?utf-8?B?SllGdWlENlMxMXFwOS9kakFQQS9EeVF2djQ5aTdUT3BIbE55cUhEYVgwa2sy?=
 =?utf-8?B?UFlMak9hbUtqVzlnWXQyYzJPZU94WGVNWEtJdXNPOHk2RmMrUXZIS3NvZmRE?=
 =?utf-8?B?RTYyWEwwd2RaRnZuNHRSb3JqWnlhME9JQlZPamk3UFcwc3cramovNXh4NjFL?=
 =?utf-8?B?Z2orOWN2VHN3bTBZeW9OU3Z5Y0h1OHZhYnJ1L25EOGhPY1krOTRiYklaZ2RK?=
 =?utf-8?B?KzJOZlpGcGM1TkpNZUZzbjFQNTZ0ZzczVmRzZDkram1mditOZThUelJXMDAy?=
 =?utf-8?B?TUMzRTJGUktZZVhxdUhqUFl1QXR1dCtseTY4L0d5YzB6Z3ExZDFoZUl5c3VS?=
 =?utf-8?B?bGlSMVdGVzdOdytyMG5kN3FJOXhsNmNPUDdoVEdhNWJSc2VjUDBXYWtDbXB5?=
 =?utf-8?B?QVg4Rkx0ZDU5bGwyNi9uc1JKY0pLT0hJdHBadkN3Qi9SRk9UZlhmSzdxRlkx?=
 =?utf-8?B?dExmNExKN0xVcDNJbzgyZGVRZHRjRWNpRnFrWFZHeldOVkFQSkR3Rm1xNEpM?=
 =?utf-8?B?cytWSTZDb3l5d25qN1R6SUpsS01JeFRkUW9sdUZ0Snk3b1lWYWZFZGQwRXBj?=
 =?utf-8?B?QXB1UXdKOC9qS0NWQjBkSmhqYVJSVndPa1VWMFpkbFUxZmRSUE4zY2wya0Rk?=
 =?utf-8?B?SWJabHZTTlpwcnZMWTl4Zk5qOFBITEdkQ0dJd3hvWEVIektkZmlPNndUYUp3?=
 =?utf-8?B?ZzNxRm5xZXY0eVJoU2M4S1d3OENLdnFrM0tzVU1LR0JmS0JiVWMybzYyY2FY?=
 =?utf-8?B?Z2JPWFowdExOWmtHcHd3T09BZTlrN09DRm13bDJJRjFHZVMybVcvOXZwV1l1?=
 =?utf-8?B?OUdUdytSOEc0QWU0R2dLNlcrZlVLa1JMSTBPaFlDU3k1RkFDL0dzY3I3c1Rj?=
 =?utf-8?B?cHNVU2xrd1h1QjIveW9pWWkxemEwTDE4SzRuMzBqVEgwM1krV1ZBRXlaTlRp?=
 =?utf-8?B?aURwSS9IVmVaTXc1S0R6RjIyYVVWQmhPaVliQnB1bWhUbk5LQ3NUcTFtbXAr?=
 =?utf-8?B?VE9JN0ZEcDhoWktmUTFvUXFLZVBrV1dSL3lGcmpTNEcwY1d2RXNrMUdVWmY1?=
 =?utf-8?B?dldZaFUveDRKUFRUQU8vU3g3ZnJRVjNHbkxGMmR2SEtHMFZGMEVnUEcxTWZZ?=
 =?utf-8?B?aXgxWXk4eVkvaXkrTU10cGtlSzd2akFOdDR3MVZMQStpQWYwN2pmb2RnTTd0?=
 =?utf-8?B?VWkxUjhpQjk0K2V5YzQwYXNXejR0bDl1K2ExbU5SVTBXbS9rUGtZOC9YYmZr?=
 =?utf-8?B?WnVJaU03ZUxjMk16akllREU2TjUwZXM2TkdmOFZQbHFOKzlaV2NVZU1MVHoy?=
 =?utf-8?B?bXc3OTROY1pDSk1FVExVbXRSNUJnTDdTL1FUeXR3d2VzdFlQYWtlamtvSWRk?=
 =?utf-8?B?SHFHcjdpNmVISjVDTDJ0SGZEOWlzSGpuNGxVcFM3T21Xdkh6UXJLM1JVN3RW?=
 =?utf-8?Q?qXymAnvzuusqkpyuO8?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1A91E47999151F44AAFFD205B5A59BEB@namprd10.prod.outlook.com>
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
	bhpGuFMcVsVSNJmeHcXzNi81kGfhz7HYP1EOcl8NFtMnsqBOPfmrU54udm3KLhTr5P6aNff/BahrY8jnfWXamaOYgPWObIvEMAfc/xnZKQJqoxdN+m+VXmwF3CIrES6MyvhYbk14+RrUemua9HmRuq8Tt7snwq5rTu6u8cdkcuGVJ+mfWVoPuV+wHUKfEqcdtF7tSSgguxh2nUuy1sJyjTOVwLV4/Agn1LFVE1FiwnB1v07zWu6kkHYIHlAtQ0AEyRsisX7/4J3HpT/sWKjbvBJ39pyw/c4vYAb80ZztEb4CSR/LMzY8SlR7+mAXy7woeJ/E1P2BnG8KIDjy76T1rQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW5SPRMB0010.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f836153b-dee3-48ab-7409-08df554b7fe2
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 16:51:26.6080
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9S5zMkqe2LXSvtGCSW7VUIqDP47EsOtC3eFMrD4euuzS8spNHMdqfVbFf4283x/x
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4419
X-Proofpoint-ORIG-GUID: AUvhx9gXgSDaU9o-6XcjtzwX61FqXcXj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX14qNT5npLiJl
 Gy6XRfDWfyAETkGvITh12Kn01RD+Ks8r0TC/jlGBY/BpS26TldUeymruplOz1hVZHxi8NExh9rD
 xF0/OAhk6uPWpYva/dpWzC6yu09blO3ZthST0KRBw2zVfOuE+jPV5BlKnz2nqr2EMyOYWHq8Q7N
 ZthjuXfGmr+ENkjTGFl//ZhIck0ZQXJiN4L0ql77bf++94Z/LlPgfKsIO6Ec2GKEtnT2oTKAJ59
 WEu6t7L0uFVJqRkorqO0n5eGN7QYNkJS3wMjrcazPO7sMRPCU1XJd2lWEIb3/+L6q6O8KvJTWmF
 di7dDd10kN3/NohWu1KVN02ODnb3pTs21hBlmnqnhy/4npoct78bCAx0rtXJjRxREuJAs34zeSq
 VUNU6yQa8RXfCNckMZYp5owB1ogEsuygdmJtmYwFX1GUi79FjcIIKOHBrFyLv/Vf3R4f6NfQFPq
 cnV1iHdnnshFzUJOhbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX2Mb+RlTKrtkB
 135naNTODDsBHBH0y0c80ys3JNG8a4A77ZqJCqjxcNAswHsWQXlRc67R7rxd/FaH+9mvM8BXGKu
 O09w2/l87uIf/NFnflpEHDG0iuo0YoE=
X-Proofpoint-GUID: AUvhx9gXgSDaU9o-6XcjtzwX61FqXcXj
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b183591 cx=c_pps
 a=aTmL5QNlyH7IpnOKEqsBOA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=M722BFtDwJ3iVeyIQt8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080060

T24gMDMvMTIvMjYgMTU6NDksIFJhZ2hhdmVuZHJhLCBWaWduZXNoIHdyb3RlOg0KPiBIaSBKb2hu
LA0KPiANCj4gT24gMDMvMTIvMjYgMDY6MzYsIEpvaG4gTWEgd3JvdGU6DQo+Pg0KPj4gSGkgYWxs
LA0KPj4NCj4+IEknZCBsaWtlIHRvIGtpbmRseSBmb2xsb3cgdXAgb24gdGhpcyBwYXRjaCBzZXJp
ZXMuDQo+PiBJcyB0aGVyZSBhbnkgYWRkaXRpb25hbCBmZWVkYmFjayBvciBhY3Rpb24gbmVlZGVk
IGZyb20gbXkgc2lkZT8NCj4+DQo+IEkgYW0gc3RpbGwgdmFsaWQgZHQtY2hlY2stc3R5bGUgaXNz
dWVzLg0KPiBHaXZlbiB0aGF0IHlvdSBhcmUgYWRkaW5nIG5ldyBkdHNpIGZpbGUuIENvdWxkIHlv
dSBydW4gaXQgdGhyb3VnaA0KPiANCj4gLi9zY3JpcHRzL2R0Yy9kdC1jaGVjay1zdHlsZSAtLW1v
ZGU9c3RyaWN0DQo+IA0KPiBhbmQgYWRkcmVzcyBpc3N1ZXMgYXJvdW5kIHByb3BlcnR5LW9yZGVy
ID8gUmVzdCBsb29rcyBnb29kIHRvIG1lDQo+IA0KPiBhcmNoL2FybTY0L2Jvb3QvZHRzL3RpL2sz
LWFtNjJwLXBoeWNvcmUtc29tLmR0c2k6Mjk6IFtwcm9wZXJ0eS1vcmRlcl0gcHJvcGVydHkgJ2Rl
dmljZV90eXBlJyBvdXQgb2YgY2Fub25pY2FsIG9yZGVyIChzaG91bGQgc29ydCBiZWZvcmUgJ3Jl
ZycpDQo+IGFyY2gvYXJtNjQvYm9vdC9kdHMvdGkvazMtYW02MnAtcGh5Y29yZS1zb20uZHRzaTo0
NTogW3Byb3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAncmFuZ2VzJyBvdXQgb2YgY2Fub25pY2FsIG9y
ZGVyIChzaG91bGQgc29ydCBiZWZvcmUgJyNzaXplLWNlbGxzJykNCj4gYXJjaC9hcm02NC9ib290
L2R0cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjExNDogW3Byb3BlcnR5LW9yZGVyXSBw
cm9wZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQgYWZ0ZXIgJ3BpbmN0cmwtMCcN
Cj4gYXJjaC9hcm02NC9ib290L2R0cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjE5NDog
W3Byb3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQg
YWZ0ZXIgJ3BpbmN0cmwtMCcNCj4gYXJjaC9hcm02NC9ib290L2R0cy90aS9rMy1hbTYycC1waHlj
b3JlLXNvbS5kdHNpOjIwMjogW3Byb3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAncGluY3RybC1uYW1l
cycgbXVzdCBiZSBwbGFjZWQgYWZ0ZXIgJ3BpbmN0cmwtMCcNCj4gYXJjaC9hcm02NC9ib290L2R0
cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjIyOTogW3Byb3BlcnR5LW9yZGVyXSBwcm9w
ZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQgYWZ0ZXIgJ3BpbmN0cmwtMCcNCj4g
YXJjaC9hcm02NC9ib290L2R0cy90aS9rMy1hbTYycC1waHljb3JlLXNvbS5kdHNpOjI1OTogW3By
b3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAncGluY3RybC1uYW1lcycgbXVzdCBiZSBwbGFjZWQgYWZ0
ZXIgJ3BpbmN0cmwtMCcNCj4gYXJjaC9hcm02NC9ib290L2R0cy90aS9rMy1hbTYycC1waHljb3Jl
LXNvbS5kdHNpOjI3NzogW3Byb3BlcnR5LW9yZGVyXSBwcm9wZXJ0eSAncGluY3RybC1uYW1lcycg
bXVzdCBiZSBwbGFjZWQgYWZ0ZXIgJ3BpbmN0cmwtMCcNCj4gDQo+IA0KDQpTaW5jZSwgdGhlc2Ug
d2VyZSB0cml2aWFsIGVub3VnaCwgSSBmaXhlZCB0aGVtIHVwIGxvY2FsbHkgYmVmb3JlIG1lcmdp
bmcuIFBsZWFzZSB0YWtlIGNhcmUgb2YgdGhlIHNhbWUgbmV4dCB0aW1lIGFyb3VuZC4NCg0KDQo+
IFJlZ2FyZHMNCj4gVmlnbmVzaA0KPiANCj4+DQo+PiBSZWdhcmRzLA0KPj4gSm9obg0KPj4NCj4g
Wy4uLl0NCg0K
