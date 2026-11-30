Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056217;
	b=3BqyDk+3ClOCx4WRZiHQfD8RXvSqgGLojxdULv4J670Z0KxJ73wV/35G3xZ7g9DJT4Wp
	 SBRBlSeNhOLj58apUynBz6sokY+7QdY1PHJhrkJZcqfSsG+SKkBua9K0AocG3UMr9cTMX
	 GJkPK9GEtaVa/4NvWV9f7X+nhvWdMp09lF0TAi2ogT2cWV5Omp3bXxDz/mrPyLcfpfEl/
	 xRHHciXQSKF/QAY9f3t1byvEGSXx+bzbdOD4KImP1/p8rBwt4zwY7xzGMubxxC9hp0kdJ
	 7N9EVskdM8y7M0QyZ4S1U4ccEjIwKgW5CbkmdzqDfzNkTKonDetLoxxKvVZ7Snjmdhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AHTQLpq6SxJhE4xn2sCOe2I1xpYbw5cTKGnnZasfcpo=;
	b=CtK6T6B2jUYGCdNm01ivxcWGr/tUO+SDikxRNOJFs1IivabaEd6M8PpkH3WnjKZaM4iE
	 WbRJTbeeWcA3BxadOpFcNtP5qX+FgBoMNFOTL4SVRZu3GF7ggaj/GC44yMV1yt+Gtrsf+
	 dAeHZw6hLB4AbcIw8RNQXsVJiLzHUN5NresLlXQrxuQYUWdPUddw39xefkc6GDM4YHDA/
	 SsOgaZQblqIHF/2jU9ltoo7S40UrH2FxjXaLzBaDZvLBu6xKDqSdsIUeaBdrXo0uP1PUF
	 LUxwYKN2CkgD0bXakHr9yo1Qcl2Evpsw5q62jFqdN9MIYJ/m/Ey8AzduuwKzQnjk2/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=MiD9e5GF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37652606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37652606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=MiD9e5GF
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFlghr345333;
	Mon, 30 Nov 2026 16:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=AH
	TQLpq6SxJhE4xn2sCOe2I1xpYbw5cTKGnnZasfcpo=; b=MiD9e5GFnmFHqoavxq
	c9FqJZu49MZugu0W8XIwA51gOQtF4HCJjLbYyHJWjmXt81s4a5UytU6xwqI8rP9K
	8wET/EIKyQvUAoWYsac9nr5W08hyj5KONaT6dTQS7QetBT2OIR6jb5PECFOlsC7E
	GPw381lRWb//bcxeitBkLYT+bYOyNWUE39LmJAkS9edkUEPVFS6GPCQlpciL/tEM
	KeqAtsUrJQYieOqBdxVev7HcCkJMuySkAXcBtwMN8D+/i5D+JMUAwd0wr62VMTlv
	hNORSneeiiTwioojoXIEDpywMyPgl+WDF+H/ePfVHLSq4lvr7v2ALAcf5EFEn6AC
	MrWA==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4j97kpmgn6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 16:29:59 +0000 (GMT)
Received: from p1wg14926.americas.hpqcorp.net (unknown [10.119.18.115])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id E82F413194;
	Mon, 30 Nov 2026 16:29:58 +0000 (UTC)
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14926.americas.hpqcorp.net (10.119.18.115) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:29:58 -1200
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:29:58 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Mon, 30 Nov 2026 04:29:58 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Mon, 30 Nov
 2026 04:29:58 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BK7BukbEVJ85mV8IekpF/c+AZY2g/b3zunFXiHiIdH9XVazJlEufKXb+j7tUQM8j4YWUv2T7T1fKYwt6EylJA8DNMxc5b2E+ml2pD7hbEkb0B7QCHz2qu5UOmSQqKUBPnfltIo/d28/ZA86XyeuRcB14aiuiWAcPeqearWz1jgluV83QCaRcMdSDVOdBwIorvoVCZ2Flhqmo308ylTpqG0XtAbU7/Fuu9ecpUPFRGYpM/EhUk3a47IuCKaE/IMhLJuWvyEDnl+u60QxO/agqlXB6HhGok5D8JWaG8wuV2rEhwA0Jkqqpko2sVDls3moCgB1Sk56cEtUSrJJvUSsnYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AHTQLpq6SxJhE4xn2sCOe2I1xpYbw5cTKGnnZasfcpo=;
 b=uosxLFVmB17nwXJQvTj+4ZQFf/8be/oq4BaCYLMcgZ8gAgE630s2CO+LLXsgzpatQghMEcAKoe1Dou49aQQnP667SAS2BCOq0wxSZCx+2DhhU2GwZu9Ts4SWuPEkVQR+seDn7iK6YMtP190D6KN+Ist4H0GVdhtZWO3UpHT2kP7jwds+UetFoGfW01XbmuNq3XBGcc2TYEeWftZMJJxgXKSUwhRD/YYeh1v7YFVP0BWLftsSDHzJHeJuddOdPzX6/Lh3NYgigOgVI7D1zmbVkuOQtgcGZBZ8fJ+MaJ7GzFF2CHtna1M2jp+3ZDB1EnMiMge5mZqYOQdFoIhewQHg9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by LV8PR84MB3769.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:1bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:29:56 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:29:56 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Srinivas Kandagatla <srini@kernel.org>
CC: Orson Zhai <orsonzhai@gmail.com>,
        Baolin Wang
	<baolin.wang@linux.alibaba.com>,
        Chunyan Zhang <zhang.lyra@gmail.com>,
        "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
        Freeman Liu
	<freeman.liu@unisoc.com>,
        Maxime Ripard <mripard@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Sanman Pradhan
	<psanman@juniper.net>
Subject: Re: [PATCH v2 0/2] nvmem: validate access ranges and fix SPRD reads
Thread-Topic: [PATCH v2 0/2] nvmem: validate access ranges and fix SPRD reads
Thread-Index: AQHdSelvk1abuTcjnk2DniOLty6YArdCNX4AgAUGuoA=
Date: Mon, 30 Nov 2026 16:29:56 +0000
Message-ID: <20261130162951.343894-1-sanman.pradhan@hpe.com>
References: <1c9d9335-14d0-4870-b83d-a5b69ba8d633@kernel.org>
In-Reply-To: <1c9d9335-14d0-4870-b83d-a5b69ba8d633@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|LV8PR84MB3769:EE_
x-ms-office365-filtering-correlation-id: 5d3a1e07-a0e8-4d12-912a-08df4eff2b77
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info: Yc0yQe9O8JHkGhPX14PtpI/gFr4oiPrgLordjJEBm8m22nKsRvvP/kdHszDUHnEF0fTMQ4++4b8xMhfCYsskkSeVXwzaR91HjNnbO1bf+VZraBwvsICGteYFEckp5sMEpt5/461aSjuRrv7XJukIwCJ7BMYh0fD246GlQqUXY+MIvNvxmwdd5WNk0AOgRoa1lThyl9pWjQ9Y+mWm3o+aoEMCYG+iWSrtea3p650DJMlnfLVcdwMi/BneZfTrFZOR2gqxtSz+aHjtKdOcHk6ofl51nt+NEyDNkYU23JPP9f1WqZHGGf/28J0DRX1Jy1Uk/xiCwWgNlfYWEgjFptPLvS9NuJLDpUY8bAfG7LCNRXogBeJ8pRl0ZFaZ2FyDsY0oiEbePmEwyQKVqTJVPBCPF3BxhWjujiHs8CUyf7ulonF+WDt6GFk/k15FlxqoP4EFbQqx+A9Mxxyk7YpQZZAUQD1arrHVT3mdU2HIRfyFkOJ7473cRRyyED6lnEnD2s4mIeUr3qzPU13Izkqv9vgd1wHSfkXsT1RObYnpWvQzn5MehUQ2lgEg9CFYm4SM32XEfTu6M3EXd7nGPfJrVjacfu+XjEesjhrIqMhQZfULKrCPdHFzXyEqAiwEfmfI/Cw2cgXVrkaMWYCA22/3uvxbv4Ml583jJ6H6iVi6KKpc1Io=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a2dsclRhQ3JzUEIxUDM0VlcralMyck5XWDJHQ1daZk56ZGhCWW16OVB2TURS?=
 =?utf-8?B?TjV4ZGZOV21WQlpTQm95c29MTlI0MEQrUkg3OVJUVnVTemthUDZ2a2FsQ1Bv?=
 =?utf-8?B?WnBLWkNvOVRMbCtYenhGaXZBMEFiYUp0eFp5UmdNNkt5ckRuaERubTdVeTZB?=
 =?utf-8?B?c0E0MjhMakRKaUYyanBHK2EvM0hFcjh1eXJCdmJKQ1BRbXZYZ2JqSlg3WStv?=
 =?utf-8?B?cXdKaXhSOGpBcU8raC8yVmtVQUVnY2VhY3FzMHVPeEVzWUtyK0FoT2dNS3Na?=
 =?utf-8?B?OVg2alB2TExvQ2kxT21IcGd1bS9ueXdtaFpvdEJZMVhSRG9zbDkyekY4dXFN?=
 =?utf-8?B?VXZZMXhZK29lKzJJL3VFNFJmV1JmdUR2dmhlNGxaS0FxbGRTbHZaRDlqdUdR?=
 =?utf-8?B?L083cmFrcis3TS9tVjFRNGdKa0JNRjd0MHo4MHZQY3ZnbnRtVDdXRnE4ZnZv?=
 =?utf-8?B?WUYwOXBXeHMrajhLTS8zMm9kQk8xcEkzV2xCdXVEREFSbUg5VVFJU1lNbVFu?=
 =?utf-8?B?Q1NhVUpzQVpnWUdPeXo0aExiNzZrTSsvSjdkWS83ZlZjRGYxZ21JenQ3SnRR?=
 =?utf-8?B?bEFXV2RYdWJ3R1RwUWhHdHU2VUtodmFHdU9aYi9CRjdIZVlpUmxoRThEV05X?=
 =?utf-8?B?VGZ1SC9tVFE4bzhVazl1bWg4NEtmbVA1VWk1RzRuK2xVNjVMVHQrN1JmK2hP?=
 =?utf-8?B?QlhUZmxXc3ZkMnYyU3N3Q0NxcDBQNEhQaitlRWdFaXBIWDlKa3dEdmJYa0Ux?=
 =?utf-8?B?cTE3anVtdCtVL2phNlV5Q0s5T09HMENXb1F6bmpZS2gxMmtrbWlzVWJEWlA2?=
 =?utf-8?B?bHB6VUxCM0tCSGNlZFJubEc4eEl3VytRdkozSUFrNld0NVhrcjVHQTRIWE5a?=
 =?utf-8?B?Nm94K05zUXNKdDhXaGNOWEhLUi9CNWl4ZmVmU1AvMktOVVdxQVIvekgwdER2?=
 =?utf-8?B?bGRmNDRRWHgyeHgzYTJKSEhGSU55Sm44L2lWMno5TjExZFlFdXhqMEVwbERL?=
 =?utf-8?B?cVVuTjZhUEhKUCtVYnNOaEp5Vk03OXlkVk5WSTdyV0JITFlPV2xFYnVEY08y?=
 =?utf-8?B?c09vdjNFUXlZZHljSkNVcU1mM0NUbHF1SFpBQlpRL3VqU1ZwWXFiOXNycjRQ?=
 =?utf-8?B?NGxUMm0veGxUSkptbENDaE9WSVh6L0NjWkF1R2FXZHlPR1N3K1JxY2RmZ1FP?=
 =?utf-8?B?N21MYjQwZXUwUW43dDh0c09ud20reUIrR1hwSVdOKy9zL1VQTVZSZ3RPQUt3?=
 =?utf-8?B?cS9aWVBrYnN3WUI5L3I3V0hnMmxycU9uQ3crM1hBOHBlT0prQzhnbE82S00w?=
 =?utf-8?B?WXhEVTlIN3ZMWE1jY1dhRWdxN29sTWs0dFpqRnloMmFPRUZaaDRKWTNUMHdW?=
 =?utf-8?B?M2I1dmhuUHp3NHNTR3JpcWd3a282d2R1T2ltbzVnTG5pTWF4NmlmUm1JV0Ro?=
 =?utf-8?B?K0xUV2REamRMYVJaNnZDVWZtTFZwOXlhcnVlMWRPUWl4K3o5TWI5dUNXY1JY?=
 =?utf-8?B?Sk1TY2lZK3RVbWxOaitSTmR4Ykt3Ty8zVVpHd2JmTXZvaXJNcy9lWklqVzZp?=
 =?utf-8?B?WmFkeG1jN0dFUTI1MmlGSXNlR1lUTjdhQU5pTUNQdWVkWnE1dDVLTCtMc2Y0?=
 =?utf-8?B?WTJVckhnV0NNaGpkY0RiWmZkOFBRRmxYNGJJRHFkVFFSc2NHM2Mzb01QWHlI?=
 =?utf-8?B?bnNrZDhmRjJEMDFVTUhPaDJiQWQ4QUxGb2Jta1h5VFVldkV6bWhydHNRakZv?=
 =?utf-8?B?L2NhOUlaQ0o5TWdVTzdqWm5zM2kyd1ZuV0ZRQXMvNUg3TVpOUnRKRXh4cXIw?=
 =?utf-8?B?VXFxOGRhT3NDT0pOWHVpRVVPMWdNT0VkMDRNcGFSTDUrcGp0dDhuY2taUWpw?=
 =?utf-8?B?cFloSDdNaWxzQ01FS1UxemgxNXNoSC9HaXJySDRuNW1aN1hZckpQT2YzSmhN?=
 =?utf-8?B?NDJnQ1VLRHYvdjlsb2pJaWI4akZZZ013cytPSWZtK1RQMVQvZlh0M0kyNmpP?=
 =?utf-8?B?bytMM2t5bVBwQ1kwU0JxS05jRS9QZThhSnZBcHBJcFNLTnRxaUNiUEVKSnk0?=
 =?utf-8?B?bmYvZVAwQXRNK20zTFFoWGViSGVsRjJNT0FUdlFuc0tXUExOdnczV2FZZEw4?=
 =?utf-8?B?NngzcWNSVTJCeG1DWjZuci96Vlh1VU5lcHFmbyt5WG02R1pna0QwOWI0ay80?=
 =?utf-8?B?VXZ2Qi9aNnUxbkVQbmdxS3lDWkJieFJPVTZKQ2VGa1JpYVIvbm16TE5KUHp2?=
 =?utf-8?B?QmVZQzNWdUZ2YkhENjBLRWRaRmFnY2g4azhPWkNZQS8wWEdmaUNhYldkY1I2?=
 =?utf-8?B?N0JidzVGcmR2aTNhR3ZrdWVBQVBLT0VjaXd5V2FZdWViTWsyTmphQT09?=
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
X-Exchange-RoutingPolicyChecked: ZZPj/GbPDobI5NtE5I/GVlgmr93SZ+kju9ZUp/+svBcBEw6HC5Uc0h0nkVHLVDQ5peP3G2P9wEUxyU0rp5jTiIRTatqaZPx6SGYpRSjafme73aj+O8PEGLI6ZkySZING4vf6eXMnv+4VioFH0XMebaX2tZUvUnVi9GK0LnHjMhAQDe4ZIByB1HuUmc4zsuVvkfCeeuXHBznhCdZ0G6wjUynVxwf4pYKMuXjtnCpgDMKAPhK82yyASn+Qb892kMgTKbwnAXyrEDNuu/nUh16otk63tQEeuUaj/6ZBn4q4N5Z2VqWFNW9YTqxpeIjpzLtCfOYuY/eesDB0B1sK8QE5EQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d3a1e07-a0e8-4d12-912a-08df4eff2b77
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:29:56.1842
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /wRx+peu7LA3Dq0ayqkILWPs2n0FTyxOohnOowqSiTd90xWx8JqtkEQKvfPrur1orV3ethECOT4eIZrzWu26iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3769
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=MZD5KJ/f c=1 sm=1 tr=0 ts=6b0da487 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=6_mrDcixewTG61oOsKN3:22
 a=VwQbUJbxAAAA:8 a=MvuuwTCpAAAA:8 a=G0GUTDb5q_HQxNDs9gYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX+bjWbnOQVu1w
 qFyMAIyuIucsEKMfPt/lkLfjBIS6zMzdpQhVQalRuUP4aPAgXWFQ8c1oMuyLWfaaES5o1RELt8p
 t/KvGn7k0uIIFQ4PD86MoJelbafdkVx9Fs0V31rhqrvUxRao7s7onV0Xn7Xvj+2maWTsMcSoAZR
 UoBPfDdYs+RZfFOltwzA/u8W6rN6qxAlq53GAGcsgBRxrHsOJDTxMGoIxm6TRe9esGQb3raF7kG
 bpx5EUYBpyTUdqgRrOlF73OgYzuN2MuKzYerntwIKF23n+6O+VEZuanpLMyny53hqCh53uAOeH7
 f5SPJCbcZvlyTcTFOWztIMWDG39uZd6G7v+Bi3fJZtf7JSmVW6KML3RgjW9C+2gVBq1XoEeF1Oo
 MFTFmMfW/rNr+QAUsF6TP3MK2FHBSuffBAr3itH9HuUSxo1u91vemYY+TJxXOaEw7Ec621hx2Me
 Dh6ZFXpGst8fb2tRAhw==
X-Proofpoint-GUID: aGagnCHWbqZjxr3cwwplfNJy11MjqOk5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX/ldZPcWSKVLH
 7y/mrDSnbKCrGfwBNKuglJiLY93tbXClIa2GfqY60klsrtFJE9RUlwk8Zrl4/JaXTWPDxcyO/GT
 V+OChV023TrRpZzLf4jhqyG0qpbJB7k=
X-Proofpoint-ORIG-GUID: vCrZY-xVfHwPru30KfSiANkCaeTq0f7Q
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 suspectscore=0 impostorscore=0 priorityscore=1501
 lowpriorityscore=0 clxscore=1011 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300065

T24gMTEvMjcvMjYgMTE6NDQgQU0sIFNyaW5pdmFzIEthbmRhZ2F0bGEgd3JvdGU6Cj4gT24gOS8y
MS8yNiA1OjUxIFBNLCBQcmFkaGFuLCBTYW5tYW4gd3JvdGU6Cj4+IFNhbm1hbiBQcmFkaGFuICgy
KToKPj4gICBudm1lbTogY29yZTogcmVqZWN0IHJlYWRzIGFuZCB3cml0ZXMgYmV5b25kIHRoZSBk
ZXZpY2Ugc2l6ZQo+PiAgIG52bWVtOiBzcHJkOiBmaXggb3V0LW9mLWJvdW5kcyByZWFkIGluIHNw
cmRfZWZ1c2VfcmVhZCgpCj4KPiBkb2VzIG5vdCBhcHBseSBjbGVhbmx5LCBjYW4geW91IHJlc2Vu
ZCBiYXNlIG9uIG52bWVtLW5leHQKCkRvbmUuIEkgaGF2ZSBzZW50IHYzLCByZWJhc2VkIG9udG8g
bnZtZW0tbmV4dDoKCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTEzMDE2MjQ1MS4z
NDE0NTMtMS1zYW5tYW4ucHJhZGhhbkBocGUuY29tLwoKVGhhbmsgeW91LgoKUmVnYXJkcywKU2Fu
bWFuIFByYWRoYW4K
