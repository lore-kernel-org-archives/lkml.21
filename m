Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.204
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564206;
	b=kupxMCZDrEfjWxj1bl/lyhagDjPm8MEG+aWgRUq+AYnW+/Xli0hBrM8zcg5WYHKw0rPR
	 Byr0fPWAL5clFuVrtm8x5rE8b4JxpxuF6YMeKU9O9C2NE8n78TuskhcywoXlBxw8lx9b7
	 57ChidoKovXtO2dIFrDnzuD8Xo14FMAVfrDVEkF+EGxloyx0ZbBc33A0JKwVsaAAqZSre
	 HAY3YPTIu46WZg8sNKcpqW3/oB1pbads1eirib0fO+WTXTLGUiHcCjXPy69MxU0o5vMC4
	 a5J3JNVxa16zHViAq1z2NyoThOoIORHTIye8M+Ay34ft0p+E83tjyWuFJuCGAatkXEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564206;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
	b=Q/XnveXRn7nlBGhEk7djyW1tVfY+KFgXFUuNM5sgYxE3wa0UILENqwP4vcboQWSgXAK7
	 /XTvFPTGKDVXr/i+LvCj8ddm24BdEC6qOTOu5z1LJEaes2NVnP/9n0Rimo2HmG+3u++xW
	 ZhTROlaElST2LSZMfBcTcCSRevns8HWI5maSxJLcatGWz46+FDZIn0b1weOB90jKadQHa
	 5EsaFZkyUdJqcqKpyXmALRRhbn7v9wEyjgTtho68KuVX08MRyyilbVS53fmm12IhdvkJl
	 J1byYKQH2F3/kaGogd0IQ8JLiUx0nC3MRZFtPsO7lhxPCWkorMq0eme+8r/rnnCa94A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=OK4bigzh;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=cf0a0tkx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993E2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=OK4bigzh;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=cf0a0tkx
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797564206; x=1829100206;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
  b=OK4bigzh4EkmRirXcfg4ONlUWxxAaMgR51ytyK1a/zYX+s26mRVOoHVc
   T4T5JwF3cyDFPKg7qKbxa/4LnMOo9C3aypsXBIEFX9+v+zrBanjEJwxDb
   X6rWYf5gk3nv+bi4oT8oK4oc3/GBEeIvthGzIQ+XiZPp9Eo7MVXM/ZhU6
   Q=;
X-CSE-ConnectionGUID: s0Pzcq0XTC2YE9UABMxtew==
X-CSE-MsgGUID: KBvMXhSdQRCNrot5IfW2vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="122924197"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="122924197"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:23:24 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 04:23:23 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 04:23:23 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.87) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:23:23 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQw4r4OR20nAJ8uM4fuwsOa9of6omJCv+qhs9BONYJ5LdpYO6QU3neS9wFYtDjGULltLJE/f0GlzdMvhEdLrJtgkLcGtB9CEx7DtWCQueKkDD+ymX88VEvasWn5tlcI18ydSHT9WklvtL0xj7tZvaCXa/klgH7bcHDnku18cKvgF9/v6qNXCr+NXKdmQuGnAnVGcExUFCZ18nBzuSWlzMmqN7/tGKC5ueDgA38s0o35C1ZVWcwwlSh6p2/xh+SLMm6pBHvZVpOnkyhBlGiPrYMzhGKA5XA0dQ0rhSR1YOp1KbNcMQxc9bl2DPR0vju+t3xFtGq7Fm7tF8p9Ykm3pEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
 b=utLxzfM1QhJIhd8/UN3gx2nAvDXtlUjtk8JsSbwWUcDsL3/ehjamoB6i/7FvUkD3H/a0xb81TW3Hen+3/KhcnIbs2IwBO0Z4ycu8uxFop2rjoCFfFuLimUmtsOwooFAUSWhjII165oY3lB4PqLFCcMg9RJpNrdhI1IIEvq0oe6KvufWMxrW+8LzGdbZ8YN6U88HTttOPiawsKLcWR25taty/sIaGUPRIgygUUt0g0YWSrka7PnaVCd74Lx2DyxTuUn86c3NeLRbJr2F9nqe8cKGVedjYexoBd1pMI1mLi6ci1kVKx5dnmAIY/sXQxQu82341aztwKp4Rpninzg3UQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YXs3qQLahX8rWboOEeCV016rnHEF7YV9TWax98iPDRE=;
 b=cf0a0tkxhBZS2xiIl+cPLPcqJEEfMq5VFGyirjyRM8RAZQ0RTdY1nkZUWrPmFZGc9wD+FOJpo6NW8XvtJj6G1mr+xyiFcMkdhzgYNWRZZME6fA9C4cC7faa6a4Qx/fTSmuNAef5kGmqPjNcRWoMEDV6YZcM1SfDNSktmaS70Y54=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AM7PR03MB6151.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 03:23:21 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:23:21 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <tudor.ambarus@linaro.org>,
	<linux-kernel@vger.kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 3/3] mtd: spi-nor: erase by die only when the dice
 split the flash evenly
Thread-Topic: [PATCH v2 3/3] mtd: spi-nor: erase by die only when the dice
 split the flash evenly
Thread-Index: AQHdjhNE8FwQE4GO7EGPZOBHrVueOLdiHDQA
Date: Fri, 18 Dec 2026 03:23:21 +0000
Message-ID: <MA9PR03MB672438AF03A8EEB1D2FBA0C7E1935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-3-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-3-c3c9f1ade589@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AM7PR03MB6151:EE_
x-ms-publictraffictype: Email
client-request-id: 95a80d99-ece1-436d-bd17-e8aabee512ea
request-id: 702f01af-0ca6-4f14-99b7-08df5cb64470
x-ms-office365-filtering-correlation-id: 702f01af-0ca6-4f14-99b7-08df5cb64470
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|260925021911599003|260925022911599003|261102123227099003|260925021311599003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: TEZC0DyNmTM7wJNmAp3x3aIcnlB4KMTrJF8i+VihZKnFNC4oZ2TBkys4T61wfTxb73JXlV8blQi0nkfd/0XQM002yoQBsuuUuTEwVPbVISCqFEZYSJwi+HJTIlI8qfc8BTZmf7vRX0vNiKJo2HgaOW+cwPlzD8T09Id36IMj2JwBNVsaF6TCfv/MBPaCIkO+lqTLCCsClPKW7CvILdFtGojaAn6FOvRRWkc6RFK2t/1r+891NqiB04xVE5DrtBqtQx8qPKTvZ+iJ+Hj/gdGPJLm1ifqKIqcTiTI6bCdwhLXHthN4fFhtIEpE75r0FjmlvfZIs83nLz9mj9El1SF6ae/bYxGNvuXyCg35GGrlv/jNASFjpcbRqzPzZ0bLvv3ToTf1cMTgJIdVnJBEuYKE4jfRRCpxLRpHZFjQ4Sinb3JYZ2Rgxk3XlaedHS+ohJuB9j+CuG8417ojxGygbPTgujwNnhemiFI1BEMScDN/Eysprna+8ZpGnzfG0MoogZwVl+L1mi2oGmz4QSOOjtry5hfgLNaKYYGRy7wwm8YItCgN8M0W4934JnDSDlfULIJnUdC4+L5lISqr28Ylmc0NKVjcHHv3L8UM7hD9BhSaGQ5S4rO8oHCQ9Hyx8+QGFeeKfG/sJ+RczO+kGWo18Mj95pFRyBQTKEDUNfsfyGK4jFY25vcrUCG6ZzvMtc375rBUbf2oG3OZnbmkUJG2Dj4/tsraCzzj+14Jf4v5MR5wbL8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(261102123227099003)(260925021311599003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d0gxT0FKYkNLOGtYUnV3bXNzTXNGeDE1S1JKVFgwanBLWlBrb3BFOTcyYXE1?=
 =?utf-8?B?YVMrSU1zTWY1TThxTW16Uy9IUUNNdm9Pb3V4SCt5Y0ozWDNXZDg5UlUxTzhN?=
 =?utf-8?B?TVB4WWtVbzVSTW9CZmR1OHB1TXhORE11djdNV0xWaTdhVXowUGd1eDJpdVMx?=
 =?utf-8?B?ZmcydFlDN3NNQkNLb0xBZVpYTUJmUlR3MnZrRTRzNXZSSklHczNhR0NPTWdt?=
 =?utf-8?B?eGJTSWYrYVc5d1V6b0lHNGNFdHNKalhYdDBYdzRPUXIxaTlJQkUxU2JBR2sy?=
 =?utf-8?B?S0FSWUJFRmFHQnNXbXRLVlJuWUJUOE9Mb2hVaXJiUHU4ZzkrL1hlSEg4byts?=
 =?utf-8?B?Q2RIZ0lnTDRENkxyNWswdzVPWmV3RUNoWVI0alJBbzcwa1R5M3hpblBldkds?=
 =?utf-8?B?c0dKSTJNcGdjby83cnZsam5Yem1iSldvczhwcnF3VzRiMnlsZ0h1TUlwRkd4?=
 =?utf-8?B?TkxEWEFEWWFOejVtRjdwQzZqcFhLQ2YxUUMydlVmV3hxbTlwMW1yaXpyU2ZM?=
 =?utf-8?B?MXQxbnp6MEthbXRKRm00Y1FsUTBBY1F2S3MxMHV4Y3BsdW9PYW5OZFNBNmZq?=
 =?utf-8?B?WGYrNzJ1M1Fwb25LMC9HQVNJSU4vQnFXS1hscWFlZ0RUU1JQSUYrd054ZjQ0?=
 =?utf-8?B?K1hYY0duK2kwRlUrZmdFMDQxc3hJT3g4eUwwOVE5QW5wckNaTlJFK2pBSzI4?=
 =?utf-8?B?T251QzhXNGFQS1hwMzlBeHVhUm9TWU1LMXhTU3o0Zk1yWjdEdVQ1ZlZlMmJ1?=
 =?utf-8?B?SGI2YzZuRjA3dVJ3UitMOEJPTGtiZWxaNkl3ckExT0FxemI5SW83UnI1NzNq?=
 =?utf-8?B?NHpQT0tNTXhMRHpNNTMvejdaSmtrNGhSbzVoeWRRODRpY0FPbEhmVFV2ZE45?=
 =?utf-8?B?SkpkUGJ5NFlHRzJrb3J4M2d4aDE4dDRRd04yMnRnWm44UkM2VHlWQVdLaFk0?=
 =?utf-8?B?dzZhbnBlQW5iOEVOSnJIWG1hb0N2TERoczM4US8xOEpFaVROUVBNRU5vdDlq?=
 =?utf-8?B?NGtUVWhHcVI2RnJ6OTBpNUJDOStOc0JsUEZtQkhhdzZZYk1sVHU2VXJmaHRo?=
 =?utf-8?B?RkQxY0NrK0NBN0ptMzFCNlJYdXFOb1hGWThNY3FmOTVPNjcrRVg0cEhsL1BU?=
 =?utf-8?B?QXRzSExwaUxGeVRpRm1JazFocUxoRXNPelFWaUxFd0hRdHZYTzd1VlpKS3g5?=
 =?utf-8?B?RHAyeW9ZRkUvaElKRm5yMEtaWWhyVFpqZTZsaHdxTUZ1S1hGWHlldHYyNTRT?=
 =?utf-8?B?U2pXd2drYy9LOWVrVFJxc01EWEZQY3V4TmJRQytyL3hRcm56bHVsNDdPMDk3?=
 =?utf-8?B?M2xuMkpSeUlQdDFDZjM5aVdnY3czTnIrN0s1aGhkV3FEc2JZdXRiejc0eG5L?=
 =?utf-8?B?dkUzMm4zSnY5ZDhLTzdGZ0dKTkdTUzJHV0FwcUYzQTJYVW9iZEFGM3FqeUZI?=
 =?utf-8?B?TGlFK3JGZWhxVUhBRFVoZENUTzN3SGQxS2s4T2lNQkV3NStDdmUyNDBwR3B1?=
 =?utf-8?B?OUlnYUQwVUEvb0JVVEV3MmFialpNSExRV3Y3N2lkK21QQ0JZM0w5V0FGdDcr?=
 =?utf-8?B?Q1VwREFQdG84a01FTkhkUS83VkFNeHZqUkZJZ09QT1k2ZnNuM1BWM0xjcHow?=
 =?utf-8?B?NmllZDBNVmkyNGQ3dEFubXhuTmlTTnhjN1c3Q0VCdlE3U1Y2b2Z0c2tmcFRR?=
 =?utf-8?B?ZHp5VlJRNG4xMzlzV3lIWDFldEFhTTFPSUhIWnVwSkN2Ni9ZZWhzUUNoQ1dt?=
 =?utf-8?B?S0V2R1BNZnpJeE9nMStwYmpjMjJPRHdhVTZvdXloZmh2SnpGM3dCSmJ2VVQx?=
 =?utf-8?B?RWQ4MlJUNnBuSkpxU1ZiTHg2YXhyUHN4U005SkluWUlCRCtuV2IyWWdTQWdp?=
 =?utf-8?B?am5xVnV1K2NuU1RyenVId1U3L1FDWHFsaThFL2pEdm1QblZzbnZESTBwcWJQ?=
 =?utf-8?B?ZW9iaDI4WVFyb2RCTG5LcHBEMG1ZcDJNTXpVbzNOY0Z3MDk0dDd6bVI0ckwx?=
 =?utf-8?B?VVZ1NWVjMzZlcEp6SE8yc3FuY0ZHVXQrL1E0ekF6cDBqQzd1VGhzVm5LdVBp?=
 =?utf-8?B?bGFNcHFDcDRMV3l1Y2dvWnRkS1JnVll1Nm9IWVVOTlpHWHhHR2NEa3AyN3Ar?=
 =?utf-8?B?K3lVUTdiUUVIT242K2RDWEdiam9VTzR0Ly9IY3YvNXVTSWVaMkwvYXpEUi9l?=
 =?utf-8?B?OXd0cmdCVysrOVhJVVhJdlFqTzJoS0Z6NnJDNGQ1c0xMd0kxbjV4cjZyZmdW?=
 =?utf-8?B?UkJDTzkwRGVHVU11cGN2cVBUMTFjenlPdnFHclh6bElXMUlFa2M1SlFpbFFm?=
 =?utf-8?B?ZFpDR256anlYSjgzcUJHcUNPdXA5alB0VEY5NjYrejV4Qm04T1krenorWlpn?=
 =?utf-8?Q?GRvzZX8aWXcNWdIk=3D?=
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
X-Exchange-RoutingPolicyChecked: IUdLIwPi6Hkqkym9aYGqe3PqRmj8ZwYc6HTp3BKtncEXn07667nE0pkARinH5zkyz9OIS7YBii+TvnW3ANjq93rfhjLvriHa/op+ECgufopOF8HLGuzYz1IxY4HnEXreMLXI+tal7fBgopAWCmykd2rG3dwQhsvNpJZjluIRWS2TIRGxPHjc2ABNKcdyXiKibBYDq3XVOtNWAaqKNgsxju9qU4hnC45Fqx5Hf2x5kTnY84NzvMoERNLyTQrmsbjPGQhm2GUl8n2XzHQiTRVjRAR8XK7n9KHrl+wudXjOyZC7IEycfzsE3m8/0iFVDGfhKXzUzVwPqgTcHhVfPr6Wug==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 702f01af-0ca6-4f14-99b7-08df5cb64470
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:23:21.1852
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rR5LwC1XRidqGadlc0IMBEMW32H7zIz4er2vOT3LBRqFNTTeJ7JDyvCYo1ljl1+WfwNkMQ5pi18/Hf1cJ0wS6vCmXaMhvg+p/cHDjsxiniI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR03MB6151
X-OriginatorOrg: infineon.com

PiBGcm9tOiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNvbT4N
Cj4gDQo+IHNwaV9ub3JfZXJhc2UoKSB1c2VzIGRpZSBlcmFzZSB3aGVuIHRoZSByZXF1ZXN0IGNv
dmVycyB0aGUgd2hvbGUgZmxhc2gsDQo+IG9yIHdoZW4gYWRkciBhbmQgbGVuIGFyZSBtdWx0aXBs
ZXMgb2YgZGllX3NpemUsIHRlc3RlZCB3aXRoIHRoZSBtYXNrDQo+IGRpZV9zaXplIC0gMS4gZGll
X3NpemUgaXMgbXRkLT5zaXplIC8gbl9kaWNlLiBUaGUgc2l6ZSBjb21lcyBmcm9tIHRoZQ0KPiBC
RlBUIGRlbnNpdHkgYW5kIHRoZSBkaWUgY291bnQgZnJvbSB0aGUgU0NDUiBtdWx0aS1jaGlwIG1h
cCBvciBhIHZlbmRvcg0KPiBmaXh1cCwgYW5kIG5vdGhpbmcgY2hlY2tzIHRoYXQgdGhleSBnaXZl
IGVxdWFsLCBwb3dlci1vZi10d28gZGljZS4gV2hlbg0KPiB0aGV5IGRvIG5vdDoNCj4gDQo+IC0g
dGhlIG1hc2sgdGVzdCBhY2NlcHRzIHJlcXVlc3RzIHRoYXQgYXJlIG5vdCBkaWUgYWxpZ25lZC4g
V2l0aCB0aHJlZQ0KPiAgIGRpY2Ugb24gYSAxMjggTWlCIGZsYXNoIChkaWVfc2l6ZSAweDJhYWFh
YWEpLCBhIDY0IEtpQiBlcmFzZSBhdCAwDQo+ICAgcGFzc2VzIGFuZCBiZWNvbWVzIGFuIGVyYXNl
IG9mIHRoZSB3aG9sZSBmaXJzdCBkaWU7DQo+IC0gc3BpX25vcl9lcmFzZV9kaWNlKCkgc3VidHJh
Y3RzIGRpZV9zaXplIHVudGlsIGxlbiBpcyB6ZXJvLCB3aGljaCBkb2VzDQo+ICAgbm90IGhhcHBl
biB3aGVuIGxlbiBpcyBub3QgYSBtdWx0aXBsZSBvZiBpdCwgc28gaXQga2VlcHMgaXNzdWluZyBk
aWUNCj4gICBlcmFzZXMgcGFzdCB0aGUgZW5kIG9mIHRoZSBmbGFzaCAoaW4gdGhlIHRlc3QgaXQg
c3RvcHBlZCBvbmx5IGJlY2F1c2UNCj4gICB0aGUgZmFrZSBjb250cm9sbGVyIHJlZnVzZWQgZnVy
dGhlciBjb21tYW5kcykuIHNwaV9ub3JfZXJhc2VfZGljZSgpDQo+ICAgdGFrZXMgbGVuIGFzIHNp
emVfdDsgb24gMzItYml0IGJ1aWxkcyB0aGUgc3VidHJhY3Rpb24gd3JhcHMgYW5kIGNhbg0KPiAg
IHJlYWNoIHplcm86IHdpdGggb25lIGRpZSBhbmQgYSA5NiBNaUIgZGVuc2l0eSwgYSAzMiBNaUIg
ZXJhc2UgYXQgMA0KPiAgIGlzc3VlZCA0MyB3aG9sZS1jaGlwIGVyYXNlcyBhbmQgcmV0dXJuZWQg
c3VjY2VzcyBvbiBBUk0zMiwgd2hpbGUgb24NCj4gICB4ODZfNjQgaXQgcmFuIHVudGlsIHRoZSBj
b250cm9sbGVyIHJlZnVzZWQuDQo+IA0KPiBUYWtlIHRoZSBkaWUgcGF0aCBvbmx5IHdoZW4gbl9k
aWNlIGRpdmlkZXMgdGhlIHNpemUgYW5kLCBmb3IgYSBwYXJ0aWFsDQo+IHJlcXVlc3QsIGRpZV9z
aXplIGlzIGEgcG93ZXIgb2YgdHdvLiBPdGhlcndpc2UgZmFsbCBiYWNrIHRvIHNlY3Rvcg0KPiBl
cmFzZS4gV2l0aG91dCBkaWUgaW5mb3JtYXRpb24gKG5fZGljZSBpcyAwKSBub3RoaW5nIGNoYW5n
ZXM6IG9ubHkgYQ0KPiB3aG9sZS1jaGlwIHJlcXVlc3QgdGFrZXMgdGhlIGRpZSBwYXRoLCBhcyBi
ZWZvcmUuIEEgd2hvbGUtY2hpcCByZXF1ZXN0DQo+IHdoZW4gbl9kaWNlIGRvZXMgbm90IGRpdmlk
ZSB0aGUgc2l6ZSB0aGVuIHVzZXMgc2VjdG9yIGVyYXNlIHRvbywgd2hpY2gNCj4gaXMgc2xvdywg
YnV0IGl0IG9ubHkgaGFwcGVucyB3aXRoIHRoZXNlIHRhYmxlcy4gU28gZG9lcyBhIGRpZS1hbGln
bmVkDQo+IHBhcnRpYWwgcmVxdWVzdCB3aGVuIGRpZV9zaXplIGlzIG5vdCBhIHBvd2VyIG9mIHR3
bzogc2xvd2VyLCBzYW1lDQo+IHJlc3VsdC4gQWxsIGluLXRyZWUgZmxhc2hfaW5mbyBzaXplcyBh
cmUgcG93ZXJzIG9mIHR3byBhbmQgdGhlIGluLXRyZWUNCj4gdmVuZG9yIGRpZSBjb3VudHMgZGl2
aWRlIHRoZW0sIHNvIG5vIHN1cHBvcnRlZCBwYXJ0IGNoYW5nZXMgYmVoYXZpb3VyLg0KDQpZZXMs
IGFuZCBJIGRvbid0IGV4cGVjdCBtdWx0aS1kaWUgZGV2aWNlcyB3aXRoIGRpZmZlcmVudCBkaWUg
c2l6ZXMgaW4NCnRoZSBmdXR1cmUuDQoNCj4gDQo+IEZvdW5kLCBmaXhlZCBhbmQgdGVzdGVkIHdp
dGggYW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlKTsgcmV2aWV3ZWQNCj4gYW5kIHN1Ym1p
dHRlZCBieSB0aGUgYXV0aG9yLg0KPiANCj4gRml4ZXM6IDk2NDE0MjMxNzRkMCAoIm10ZDogc3Bp
LW5vcjogYWRkIGVyYXNlIGRpZSAoY2hpcCkgY2FwYWJpbGl0eSIpDQo+IFNpZ25lZC1vZmYtYnk6
IEVyaWMgWXVuIExpbiBDaGlhbmcgPGVyaWN5dW5saW5jaGlhbmdAZ21haWwuY29tPg0KPiAtLS0N
Cj4gdjEgLT4gdjI6DQo+IC0gVGhlIGRpZSBhbGlnbm1lbnQgY2hlY2sgc3RheXMgaW5zaWRlIGlm
IChuX2RpY2UpLCBhcyBiZWZvcmUgdGhlDQo+ICAgc2VyaWVzLiB2MSBtb3ZlZCBpdCBvdXQsIHNv
IHdpdGggbm8gZGllIG1hcHMgYSA0IEdpQiBlcmFzZSB3aG9zZSB1MzINCj4gICBsZW5ndGggdHJ1
bmNhdGVzIHRvIDAgdG9vayB0aGUgZGllIHBhdGggKHNhc2hpa28tYm90KS4gVGhlIG9sZGVyIHUz
Mg0KPiAgIHRydW5jYXRpb24gaXRzZWxmIGlzIGxlZnQgZm9yIGEgc2VwYXJhdGUgcGF0Y2guDQo+
IC0tLQ0KPiAgZHJpdmVycy9tdGQvc3BpLW5vci9jb3JlLmMgfCAxOSArKysrKysrKysrKysrLS0t
LS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkN
Cj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMv
bXRkL3NwaS1ub3IvY29yZS5jDQo+IGluZGV4IGJjOWM0MTNkZi4uYzkzMmY2NzRhIDEwMDY0NA0K
PiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYw0KPiArKysgYi9kcml2ZXJzL210ZC9z
cGktbm9yL2NvcmUuYw0KPiBAQCAtMTIsNiArMTIsNyBAQA0KPiAgI2luY2x1ZGUgPGxpbnV4L2Rl
dmljZS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2Vyci5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2Vy
cm5vLmg+DQo+ICsjaW5jbHVkZSA8bGludXgvbG9nMi5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L21h
dGg2NC5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L21vZHVsZS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4
L210ZC9tdGQuaD4NCj4gQEAgLTE3MTMsNyArMTcxNCw3IEBAIHN0YXRpYyBpbnQgc3BpX25vcl9l
cmFzZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgc3RydWN0IGVyYXNlX2luZm8gKmluc3RyKQ0KPiAg
ICAgICAgIHN0cnVjdCBzcGlfbm9yICpub3IgPSBtdGRfdG9fc3BpX25vcihtdGQpOw0KPiAgICAg
ICAgIHU4IG5fZGljZSA9IG5vci0+cGFyYW1zLT5uX2RpY2U7DQo+ICAgICAgICAgYm9vbCBtdWx0
aV9kaWVfZXJhc2UgPSBmYWxzZTsNCj4gLSAgICAgICB1MzIgYWRkciwgbGVuLCByZW07DQo+ICsg
ICAgICAgdTMyIGFkZHIsIGxlbiwgcmVtLCBkaWNlX3JlbTsNCj4gICAgICAgICBzaXplX3QgZGll
X3NpemU7DQo+ICAgICAgICAgaW50IHJldDsNCj4gDQo+IEBAIC0xNzI5LDEyICsxNzMwLDE4IEBA
IHN0YXRpYyBpbnQgc3BpX25vcl9lcmFzZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgc3RydWN0IGVy
YXNlX2luZm8gKmluc3RyKQ0KPiAgICAgICAgIGFkZHIgPSBpbnN0ci0+YWRkcjsNCj4gICAgICAg
ICBsZW4gPSBpbnN0ci0+bGVuOw0KPiANCj4gKyAgICAgICAvKg0KPiArICAgICAgICAqIEVyYXNp
bmcgYnkgZGllIG5lZWRzIHRoZSBmbGFzaCB0byBzcGxpdCBpbnRvIG5fZGljZSBlcXVhbCBwYXJ0
cywgYW5kDQo+ICsgICAgICAgICogdGhlIGFsaWdubWVudCB0ZXN0IG5lZWRzIGEgcG93ZXItb2Yt
dHdvIGRpZSBzaXplLiBOZWl0aGVyIGlzDQo+ICsgICAgICAgICogZ3VhcmFudGVlZDogdGhlIGRl
bnNpdHkgYW5kIHRoZSBkaWUgY291bnQgbWF5IGNvbWUgZnJvbSBTRkRQLg0KPiArICAgICAgICAq
Lw0KDQpTbywgd2h5IGRvbid0IHlvdSBjaGVjayB0aGlzIGFmdGVyIHBhcnNpbmcgU0ZEUD8NCg0K
PiArICAgICAgIGRpZV9zaXplID0gbXRkLT5zaXplOw0KPiArICAgICAgIGRpY2VfcmVtID0gMDsN
Cj4gICAgICAgICBpZiAobl9kaWNlKSB7DQo+IC0gICAgICAgICAgICAgICBkaWVfc2l6ZSA9IGRp
dl91NjQobXRkLT5zaXplLCBuX2RpY2UpOw0KPiAtICAgICAgICAgICAgICAgaWYgKCEobGVuICYg
KGRpZV9zaXplIC0gMSkpICYmICEoYWRkciAmIChkaWVfc2l6ZSAtIDEpKSkNCj4gKyAgICAgICAg
ICAgICAgIGRpZV9zaXplID0gZGl2X3U2NF9yZW0obXRkLT5zaXplLCBuX2RpY2UsICZkaWNlX3Jl
bSk7DQo+ICsgICAgICAgICAgICAgICBpZiAoIWRpY2VfcmVtICYmIGlzX3Bvd2VyX29mXzIoZGll
X3NpemUpICYmDQo+ICsgICAgICAgICAgICAgICAgICAgIShsZW4gJiAoZGllX3NpemUgLSAxKSkg
JiYgIShhZGRyICYgKGRpZV9zaXplIC0gMSkpKQ0KPiAgICAgICAgICAgICAgICAgICAgICAgICBt
dWx0aV9kaWVfZXJhc2UgPSB0cnVlOw0KPiAtICAgICAgIH0gZWxzZSB7DQo+IC0gICAgICAgICAg
ICAgICBkaWVfc2l6ZSA9IG10ZC0+c2l6ZTsNCj4gICAgICAgICB9DQo+IA0KPiAgICAgICAgIHJl
dCA9IHNwaV9ub3JfcHJlcF9hbmRfbG9ja19wZShub3IsIGluc3RyLT5hZGRyLCBpbnN0ci0+bGVu
KTsNCj4gQEAgLTE3NDIsNyArMTc0OSw3IEBAIHN0YXRpYyBpbnQgc3BpX25vcl9lcmFzZShzdHJ1
Y3QgbXRkX2luZm8gKm10ZCwgc3RydWN0IGVyYXNlX2luZm8gKmluc3RyKQ0KPiAgICAgICAgICAg
ICAgICAgcmV0dXJuIHJldDsNCj4gDQo+ICAgICAgICAgLyogY2hpcCAoZGllKSBlcmFzZT8gKi8N
Cj4gLSAgICAgICBpZiAobGVuID09IG10ZC0+c2l6ZSB8fCBtdWx0aV9kaWVfZXJhc2UpIHsNCj4g
KyAgICAgICBpZiAoKGxlbiA9PSBtdGQtPnNpemUgJiYgIWRpY2VfcmVtKSB8fCBtdWx0aV9kaWVf
ZXJhc2UpIHsNCj4gICAgICAgICAgICAgICAgIHJldCA9IHNwaV9ub3JfZXJhc2VfZGljZShub3Is
IGFkZHIsIGxlbiwgZGllX3NpemUpOw0KPiAgICAgICAgICAgICAgICAgaWYgKHJldCkNCj4gICAg
ICAgICAgICAgICAgICAgICAgICAgZ290byBlcmFzZV9lcnI7DQo+IA0KPiAtLQ0KPiAyLjUzLjAN
Cj4gDQoNClRoYW5rcywNClRha2FoaXJvDQoNCg==
