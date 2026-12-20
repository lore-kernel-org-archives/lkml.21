Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=18.197.217.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797800639;
	b=3tpfAYT4FQ306edZh0/yUJ5eR2WG9+AAUVJb1Zb9jfueA2BiYYUlHCjF/OLbo+ebM5cb
	 4xUjyc+sm8WjYU2xJoX/69i+ovRMlAcV8rC6y+/e0MaFLNhYLRl38wyiuIgQuVQVg+yq4
	 OV6dGtE9wrmgduhIyBogOL11X0HCwJzTzBq0aJzdXRsrSteYFqI8tZhromUiooea2FCD5
	 p4zA+zgI3JJxsogIc4ij0g0eDE7bc2kPxpSqUSBz86Uc+zX34o/N2zAit/o7NZAmaQNjO
	 H0UCwOdt5anrLpHYdEAHQ8rEnEKyO0J21oAotMS4kjVjsVpSMcL29Oq+fQ3xAqO2Ywg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Subject:Thread-Topic:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:Received:Received:Received:From:
	 To:CC:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
	b=0hLa3nIrDsUqk5tUNeoiLUYQgC+xM8teuKClkSQbKBtQhju3YN4YCUVul7Ndvxs49PEr
	 GNolSMjC9tAK0sNJ/I7kFPtZJ/YFWFMOz5sx8TTSqC+zNyTWE6mtIOXiep9CfRKO1S/yM
	 IW7IEQgJed8rHNinMRE1TGfCFYib1LoMg5tUuvI5qeKhmEqcNRkPC69qw0PbcgPZ9bmSH
	 npDbjNjuNL8/WDTeMawRYnMHYJR2t9Ts52RGEsIwtOjUCr+l5CpsIQSDtwg4pdQuFQH/j
	 K/vl6FQfh0Nt1mOdNrrEBwOV4+WhR1J16rTTOjjbz0eRbrPSZifYD6Yhpmk+z6ZDSbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=iWSEnXMM;
	arc=fail smtp.remote-ip=18.197.217.180
Received: from fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com [18.197.217.180])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35492606A31A;
	Sun, 20 Dec 2026 21:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35492606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=iWSEnXMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797800638; x=1829336638;
  h=from:to:cc:date:message-id:references:in-reply-to:
   content-id:content-transfer-encoding:mime-version:subject;
  bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
  b=iWSEnXMMW8cTQ2Nd0XReypuFYQuMy/xK68J9s0D0CHQJ1ChKiWSaaj/Z
   phpvtBKKe16ucKna7MSI/0e/v4caVr7te2AZXWk5f5E8YMCBZUgCfWbV/
   6f2Y6WtwTqFfUjmj7wKDEZsf54Sks9XuzQJbgVn2UNtqIiL26TXgpMqdh
   Y46eAi7+kp1ccOuBZjfQpQRynVsfwauqEOR4bqbKqMxjp7ADg3Lz8SBZw
   gTkPbOTkNJUZiEYM9Ctvle7d62u0SMwvN8DY2Xj4gistZSeF3PXz+y7tZ
   bXSJoUhub1EEK8QtwujmkWHY3HTDhcEDafHlQB9h8HER69eimbHxxts3S
   Q==;
X-CSE-ConnectionGUID: mPLF/rCFQBCHYcdrgU7t1A==
X-CSE-MsgGUID: 51caP3v6SkqYjsv0PZKWKQ==
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="25011271"
Subject: Re: [PATCH] nitro_enclaves: don't use PROCESS_PAGES_NON_PREEMPT_BATCH
Thread-Topic: [PATCH] nitro_enclaves: don't use PROCESS_PAGES_NON_PREEMPT_BATCH
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:03:54 +0000
Received: from EX19MTAEUB002.ant.amazon.com [54.240.197.224:24142]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.33.197:2525] with esmtp (Farcaster)
 id 686c2768-23e3-40d4-90f3-e30c07abef78; Sun, 20 Dec 2026 21:03:53 +0000 (UTC)
X-Farcaster-Flow-ID: 686c2768-23e3-40d4-90f3-e30c07abef78
Received: from EX19EXOEUC001.ant.amazon.com (10.252.51.133) by
 EX19MTAEUB002.ant.amazon.com (10.252.51.79) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 21:03:53 +0000
Received: from EX19EXOEUC001.ant.amazon.com (10.252.51.133) by
 EX19EXOEUC001.ant.amazon.com (10.252.51.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 21:03:52 +0000
Received: from BEUP281CU002.outbound.protection.outlook.com (10.252.50.44) by
 EX19EXOEUC001.ant.amazon.com (10.252.51.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Sun, 20 Dec 2026 21:03:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n6HZ4gEdZJvX0l59u0qhFqV89zJlxoo6JdeOWuTOlXYxRsEAli80fpDJJv7TyOCpr4WRkZ2lCG471OKZkeJoNsL3TA6elF0hV0XYtF5mm78T7lFLbPDAtxGF7F/oXGtovlR/2yt7BTk9Gh9m7Q5suhSoVulvUtpd8RbNJ2i2Ey6Z5sZoNpfS1ZEnWEudlkZQwiSoL3JW/NiBSqXWuIEe602Er7HH9EhBAbsucP2QjYE4/3S7DjDBR2cT2Ozdhzz9LUQ3RcGDTdeJ8Wz43aV1e/Yb1UPfsNFbQXHmLPYNMajpeNRcfH7TOItkGqeTvGTzv1vGP3K1nrV9cB4Pw/iYuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
 b=EmaxjG27/uRJm+EIZt/ucrhEGrJpJgOrVyr87nKNg0lop5YKKGI3t/RSSuwP4zFiQfQsAbrV+VldnJz3R8PRQQkhvHcEoxO6iZsfu4oJjBcxK/uyRGL5qLvRcyV+/6j8fqyztyv5bOKWeTJ9HfS9QNd7MXeyzJy5s51sT4VlQGmfKxaQJyJPadRwxunCuZjoazKRAd82uFxiQeI4YrNhlk50tgShOgigisAFdnjbxxDUOyxyOZush0JfsxhPIk/x7ytILGjD+X2bMOAuPZsj8SWapXdJB89PK9VckEW8vRTu/zhniCxjYgmTDp1hVkI9bdozF/Yb7/wThmF+5iUEuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FR6P281MB3869.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:10d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 21:03:49 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 21:03:49 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: Sasha Levin <sashal@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>, "David
 Hildenbrand" <david@kernel.org>, Shivank Garg <shivankg@amd.com>, Mark Brown
	<broonie@kernel.org>, "linux-next@vger.kernel.org"
	<linux-next@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Thread-Index: AQHdkJCdgfZuLxllKEeP6dC6kYaPFrdmahSA
Date: Sun, 20 Dec 2026 21:03:49 +0000
Message-ID: <73a14ffb-5feb-4514-9a47-466dbbf0bba5@amazon.com>
References: <20261220144333.2625612-1-sashal@kernel.org>
In-Reply-To: <20261220144333.2625612-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FR6P281MB3869:EE_
x-ms-office365-filtering-correlation-id: 1ceca6cc-c38c-4ed1-6164-08df5edcbed5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|38070700021|56012099006|11063799006|5023799004|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261102124227099003|261026121527099003;
x-microsoft-antispam-message-info: H4aikVpEMHlACRxaHHF0Zb8/qRczKLrZ2xvBJFt11nQzcqmVQmvqgWN1osGqR3IK2EJf18dhNGfYC+Qenoq0Afl/in519BefrYYi75VyYsKE9okm2cEqgaVAdDve3MJqQyFAien4IZlghlVTAkJZOalh0SKxymtsI8fO46ZgWLhLPPHln7jsElbmonI9LX6D1gwJUWtXdBX9/bfmWxnC4KMkAEb/jeHsnusEpWrYy6h7GNHEYmtxs4UbMAKRyf1AgsPD4VM8R56Uqsl1gBonBmp75mds1EI9xpm1LRhdUHrHQVzI85tYOZ/drR1xhaPI0YLAjTEOCsiIeL2UEQ9/yy9paEay5nu2Eb4alWsAE65ueGehiq6Ffu4EYp6fwLZut2Lx9n676NoMszN98RxM+m1XvKBGfN+q8h/JM7Ad94TWihItRj8hgAOkIwIdLaXRbiJZGcEckBT/smyT4FjfsVMPQrsUYfNV2l+AY8ZLbhMqm5QpOvRTZYChgKXVxQPAmSLLf5C5U+1BKLH2A1Q6OLnGrasHZDOX1O3e7Me/k5cxssoWi8RW9QrCpBu6QCLQQHRnBv5PleFzWH98BdN4pJQHToKBNVrQeQwMv72JgJ99v/+MuQ6xQh60epsI7Pl3G4+GuRyoagLxOfisNMY+TQ9iF6G6X4XuTBZFQlyN7Ly95CzkljOcy6QqCX5T4z+bxP9iEGK2QDFHiiJrkxm/SSTO2qqhi0QDkxO2TdN1/Oc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(38070700021)(56012099006)(11063799006)(5023799004)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261102124227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eDNwejNKYkE1ZVFFYXhKUjgxZHBTeGZQZE42eHBFUzlWT05QVDBzelg5RDJV?=
 =?utf-8?B?eG9wSUNnWWFrS0RwUDZBemQzNlR5Yy9FeWhBK09DVjVHQ1oydDZsODRsY0cx?=
 =?utf-8?B?cFlpcSsyUTB5SUlxYkZ6SzZXMjBwV3RwNks4RXhGUHJVSzYxb1VtZGUzMndW?=
 =?utf-8?B?V2dZZFBwQ2ZGSlFBLzNZNUI1cVduSkJObFRycW9VZkx4Z2Q4ZVBkdGhYMnAy?=
 =?utf-8?B?RU9lUk1YQmdlUjFRdGlJcFg0Zm9JYlpHbldLeUVzL3JnRTFqUlRPVUk2L3Nk?=
 =?utf-8?B?OFFuUUVqb1RVanIzUTlxWS9zbG9NcE80emhFdWFxZG16dXdRSnc1eDZweU1F?=
 =?utf-8?B?OXBISERad0lkNytDYnRhYUNuck1JNU8xcUpFdXdYUXk4QStDQUNkS0RhVzlS?=
 =?utf-8?B?ZGF4RExRbzF3eFJHRG0zVG1yUk1XU2EzdmVFS0FuVlJBMlIvSk40VDFRcVFp?=
 =?utf-8?B?RXA0Mmp1OUdwdm1talJzaDJMWGVwTFVjVklabW14L2UwaHRWT0dHbVc0R0pV?=
 =?utf-8?B?UElaejB0dDcrQnNQbE95ckVWRFliVlZFUS91SE43RE41bEQ3bnFxR3Zzc0Iv?=
 =?utf-8?B?ellQUE1NWW5HcjkwZEVUTEptZW9TQ0swN2xxRkF3SGZXZSsyTUpyT1Q4OTho?=
 =?utf-8?B?WTVpRm9PZlRpbXFWbis1d3FwQVF4cWlrcUJpRzlwNEhtRU1zbDNMQkUycDE0?=
 =?utf-8?B?cEJDT0VadllwNGorUG9ubG9oUVRjRW1wb0c5eTNSY3p6aXVYNGlvSzB4blVY?=
 =?utf-8?B?Wm1BdFYxY0JJcWFOZnFkdy9YUlZSeUVxV1BxRzFGTE9KMmtiS3Y0VWhVQmd5?=
 =?utf-8?B?cXA3bG51MFE1ZU5nTmRmdzBnemRUcyt5Rnc1dnhSREJ6Ry9wR0tGSVdmeGJx?=
 =?utf-8?B?c3ZDcHo1L2NUUmdLLzBLZ1VUUGJmakN5RS9DNzFabEk3TndMaW9zaEpUWEgr?=
 =?utf-8?B?T2Z2dWxGTG5QTzJweHkwaGFPR0FXVklWbkNGZXJ6VEZzYUZhZFNhRGRNSTNH?=
 =?utf-8?B?YlJ6eTdRRlFCZWI3d2pidzNNbmRwR2VSUW9vbHduTWwxbzJwRC9FODdIOEIx?=
 =?utf-8?B?U3RQSGs4d084d2pGOTZjKzdxTlV4RDNsclBaSG1TZWJJcTFUZ1RjV1drMGRw?=
 =?utf-8?B?MksrdS9GMk52aUNZa3hnMEZCbERrTjZYZ2N2Y3lCVzlSQ1BpUDlYd0lrbkE0?=
 =?utf-8?B?eUdjNjlKZjZpU2dpdmQvOUx0TVZ5bUVrQTdrNzIxZklyS2wzWDBGcHNKU1hn?=
 =?utf-8?B?bWhzaHoyWVJDN3BqMkRDVExYcG9zdnFkMlE2Zk93eXpsSGZYZmR2WFdNaEdj?=
 =?utf-8?B?MU1tZHRJNllaSk9naVRFNU11Nk04bm1oSVdla2Q3THBNS2RQREtKU3dBcEhB?=
 =?utf-8?B?ZWFKclZ0MzNOcmVEZmdEbDNsNDhnRkFFUTBTZERnUExBK0VIZ3liMTFaNHhI?=
 =?utf-8?B?RE9scnY3a1YrdnBNLy9KcjMreEpRcXhhS1JnVHA4dG9IUFFtOXBUZ1NNc01P?=
 =?utf-8?B?Q2lUbmNoOFhSMFdCT3MxV0FtQjk5cTkzeG9lSVVaMmtIMkZaR2ZDaXVORFdZ?=
 =?utf-8?B?MkFxakNMa2dNbGxpb2t3cy93aEdWblRaNEY2aXpxWFVQeG1uSGs3UmRqalVa?=
 =?utf-8?B?QzVROEVIRUh2U3oyTlFUdytvVWpReHhkcVJzNG1tTVNIV1FUREk1WHFlN2lL?=
 =?utf-8?B?cTY4Y0QwUmlaM1kxNXkzU1dWTXJzMTA4bmNFWDZONVkvRURkeTNyTHU0OTJZ?=
 =?utf-8?B?Q0JLSFJHekY0Z3duK2Flbms2aGZVcGhpaWZRdk1ONFE1TDFVZDhEalMwMGJq?=
 =?utf-8?B?WEI2S1A0aER0Uk9LQUdiZEQ5VmFmQ0hnWkF1NUM2Ym5La2kvWkoraDlXWG5K?=
 =?utf-8?B?NXJpYlRjOVZSS1NmUit6alBsOVlTRFNiSnlHcHJQdkNpbFJ4STVCMEVLTlNw?=
 =?utf-8?B?K3libi85UWloTStGQ3d1YmNXYWFPcExGQ2pxdEhvbEFYNmlkWWdFYUJKd2ZM?=
 =?utf-8?B?UHVPMW5UbEpwNFpMdElqZld1WEgwL2VDTFNtdDNNdHFBY0hDUncrN21Cclh0?=
 =?utf-8?B?OEFxZTg5bllNeDRvOWV2WklMa0Z0cmVkaGduNUFJZUF6YXlnMGRWM1ZiY1NP?=
 =?utf-8?B?eDNwSEw5WmdvZ01zVGlEdE8xMFJhdHNvYnNlZjY0dFNwZEpkL01xL1Vxa3dj?=
 =?utf-8?B?ZlEydlEvNGtFYVZtK2ZuQXptTmJlMHJEL21QMGkxTkRPb2JPTHN4amFlSFRq?=
 =?utf-8?B?eUk5dUdLb2FZdUdjU0ZMb0x0aVFwcHZkbDduRjljd25uRUQyeGpNS1h4N0Z5?=
 =?utf-8?Q?avfcxzMKS3N/5mCwiM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6E0917BC7FD29442ABF2D1225D639D8F@DEUP281.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: CtLfzzMlRD9OenW6TM83JJVd/bg4NvCfp5zTs7ooEguoW7bR70znk5dg3guGUhZQhONmBqK7KyuKQBdV+0fFsh/23nPDwTCTgUjsZKMHuMSPDaWG9j7xRdKLl2mpG5n+rH8JDq84Uq5+0vP7vchp6FlHCc4+4rmoXapVX0WGFED0+WR7Ig0qxindlQQer+SG57gU+iyCnQXvENSZmGczyiA1aMxsnFM7xytHsCLyS/jPMTcNz23C3R0k8DMXOUbxBiHLzogW3q1PoUd4CQyXByEjaXrWBtBXeSX6BWhR3pWpf3RFGB7YOBjD3RrUcri3/tCvg3ww4nUy0Xw831dXbA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ceca6cc-c38c-4ed1-6164-08df5edcbed5
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 21:03:49.7077
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hFWqxjauyZUKHjJXJW19ldAHzuHUJ3vEywbEKM2asdzErof5FwB1OLY6cYGo/l8b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR6P281MB3869
X-OriginatorOrg: amazon.de

DQpPbiAyMC4xMi4yNiAxNTo0MywgU2FzaGEgTGV2aW4gd3JvdGU6DQo+IG5lX3plcm9fc3Bhbl9w
YWdlcygpIGNhcHMgdGhlIHplcm9pbmcgc3BhbiBhdA0KPiBQUk9DRVNTX1BBR0VTX05PTl9QUkVF
TVBUX0JBVENIIHdoZW4gdGhlIHByZWVtcHRpb24gbW9kZWwgaXMgbm90DQo+IHByZWVtcHRpYmxl
LiBDb21taXQgYmE5ZWMyMTJmNTgzICgibW0vbWVtb3J5OiBkcm9wDQo+IFBST0NFU1NfUEFHRVNf
Tk9OX1BSRUVNUFRfQkFUQ0giKSBpbiB0aGUgbW0gdHJlZSByZW1vdmVzIHRoYXQgY29uc3RhbnQs
DQo+IHNvIHRoZSBkcml2ZXIgbm8gbG9uZ2VyIGJ1aWxkcyBvbmNlIHRoZSB0d28gdHJlZXMgYXJl
IG1lcmdlZDoNCj4NCj4gICAgZHJpdmVycy92aXJ0L25pdHJvX2VuY2xhdmVzL25lX21pc2NfZGV2
LmM6NDUwMDoyMjogZXJyb3I6ICdQUk9DRVNTX1BBR0VTX05PTl9QUkVFTVBUX0JBVENIJyB1bmRl
Y2xhcmVkIChmaXJzdCB1c2UgaW4gdGhpcyBmdW5jdGlvbikNCj4NCj4gQ2xlYXIgYSBzaW5nbGUg
cGFnZSBwZXIgc3BhbiBpbiB0aGF0IGNhc2UsIGFzIHRoZSBtbSBjb21taXQgZG9lcyBpbg0KPiBj
bGVhcl9jb250aWdfaGlnaHBhZ2VzKCkuIFNpbmNlIGNvbW1pdCA3ZGFkZWFhNmU4NTEgKCJzY2hl
ZDogRnVydGhlcg0KPiByZXN0cmljdCB0aGUgcHJlZW1wdGlvbiBtb2RlcyIpLCB4ODYgYW5kIGFy
bTY0LCB0aGUgb25seSBhcmNoaXRlY3R1cmVzDQo+IHRoaXMgZHJpdmVyIGJ1aWxkcyBvbiwgb25s
eSBvZmZlciBwcmVlbXB0aWJsZSBtb2RlbHMsIHNvIHRoaXMgY2hhbmdlcw0KPiBub3RoaW5nIGlu
IHByYWN0aWNlLg0KPg0KPiBGaXhlczogMmRiYTk3MzU5Y2Q3ICgibml0cm9fZW5jbGF2ZXM6IEFk
ZCBORV9BTExPQ19NRU1PUlkgaW9jdGwiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBTYXNoYSBMZXZpbiA8
c2FzaGFsQGtlcm5lbC5vcmc+DQoNCg0KVGhhbmtzIFNhc2hhIQ0KDQpSZXZpZXdlZC1ieTogQWxl
eGFuZGVyIEdyYWYgPGdyYWZAYW1hem9uLmNvbT4NCg0KDQpBbGV4DQoNCg0KPiAtLS0NCj4gQnVp
bGQgdGVzdGVkIG9uIGNoYXItbWlzYy1uZXh0LCB3aXRoIGFuZCB3aXRob3V0IGJhOWVjMjEyZjU4
MyBvbiB0b3ANCj4gKHg4Nl82NCB3aXRoIGdjYywgYXJtNjQgd2l0aCBjbGFuZykuIEkgaGF2ZSBu
byBOaXRybyBoYXJkd2FyZSB0byBydW4gaXQNCj4gb24uIGJhOWVjMjEyZjU4MyBpcyBpbiBEYXZp
ZCdzIDcuNSBNTSBwdWxsIHRvIExpbnVzLCBzbyB0aGUgbWVyZ2UNCj4gd2luZG93IGJ1aWxkIGJy
ZWFrcyB0aGUgc2FtZSB3YXkgaWYgY2hhci1taXNjIGdvZXMgaW4gd2l0aG91dCB0aGlzLg0KPg0K
PiAgIGRyaXZlcnMvdmlydC9uaXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jIHwgOCArKystLS0t
LQ0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pDQo+
DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3ZpcnQvbml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYu
YyBiL2RyaXZlcnMvdmlydC9uaXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+IGluZGV4IGUx
MzE1MDI1NjA2ODMuLmYxOWJkNDZjZWFmZmUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdmlydC9u
aXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+ICsrKyBiL2RyaXZlcnMvdmlydC9uaXRyb19l
bmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+IEBAIC00NDgzLDkgKzQ0ODMsOCBAQCBzdGF0aWMgaW50
IG5lX3plcm9fc3Bhbih2b2lkICphcmcsIHN0cnVjdCBwYWdlICpwYWdlLCB1NjQgb2ZmLCB1NjQg
bGVuKQ0KPg0KPiAgIC8qDQo+ICAgICogSG93IG11Y2ggb2YgYSBydW4gb25lIHNwYW4gb2YgdGhl
IHplcm9pbmcgd2FsayBjb3ZlcnMuIGNsZWFyX3VzZXJfaGlnaHBhZ2VzKCkNCj4gLSAqIGRvZXMg
bm90IHJlc2NoZWR1bGUsIHNvIHVuZGVyIGEgY29vcGVyYXRpdmVseSBzY2hlZHVsZWQgbW9kZWwg
YSBjYWxsZXIgaGFzIHRvDQo+IC0gKiBrZWVwIGEgYmF0Y2ggd2l0aGluIFBST0NFU1NfUEFHRVNf
Tk9OX1BSRUVNUFRfQkFUQ0gsIHdoaWNoIGlzIGEgc2luZ2xlIHBhZ2Ugb24NCj4gLSAqIGV2ZXJ5
IGFyY2hpdGVjdHVyZSB0aGF0IGRvZXMgbm90IHN1cHBseSBpdHMgb3duIGNsZWFyX3BhZ2VzKCku
IFVuZGVyDQo+ICsgKiBkb2VzIG5vdCByZXNjaGVkdWxlLCBzbyB1bmRlciBhIGNvb3BlcmF0aXZl
bHkgc2NoZWR1bGVkIG1vZGVsIGNsZWFyIGEgc2luZ2xlDQo+ICsgKiBwYWdlIHBlciBzcGFuIGFu
ZCBsZXQgdGhlIHdhbGsgcmVzY2hlZHVsZSBiZXR3ZWVuIHNwYW5zLiBVbmRlcg0KPiAgICAqIFBS
RUVNUFRfRFlOQU1JQyB0aGUgbW9kZWwgY29tZXMgZnJvbSB0aGUgY29tbWFuZCBsaW5lLCBzbyB0
aGlzIGFza3MgYXQgcnVuDQo+ICAgICogdGltZSByYXRoZXIgdGhhbiB0ZXN0aW5nIGEgY29uZmln
IHN5bWJvbC4gRWl0aGVyIHdheSBORV9aRVJPX1NQQU5fUEFHRVMgc3RheXMNCj4gICAgKiB0aGUg
dXBwZXIgYm91bmQsIHNvIGEgZmF0YWwgc2lnbmFsIGlzIHN0aWxsIG5vdGljZWQgd2l0aGluIGEg
ZmV3IG1lZ2FieXRlcyBvZg0KPiBAQCAtNDQ5Niw4ICs0NDk1LDcgQEAgc3RhdGljIHVuc2lnbmVk
IGxvbmcgbmVfemVyb19zcGFuX3BhZ2VzKHZvaWQpDQo+ICAgICAgICAgIGlmIChwcmVlbXB0X21v
ZGVsX3ByZWVtcHRpYmxlKCkpDQo+ICAgICAgICAgICAgICAgICAgcmV0dXJuIE5FX1pFUk9fU1BB
Tl9QQUdFUzsNCj4NCj4gLSAgICAgICByZXR1cm4gbWluX3QodW5zaWduZWQgbG9uZywgTkVfWkVS
T19TUEFOX1BBR0VTLA0KPiAtICAgICAgICAgICAgICAgICAgICBQUk9DRVNTX1BBR0VTX05PTl9Q
UkVFTVBUX0JBVENIKTsNCj4gKyAgICAgICByZXR1cm4gMTsNCj4gICB9DQo+DQo+ICAgLyoqDQo+
DQo+IGJhc2UtY29tbWl0OiA1NmViMGVlYzZmY2ZhZTMwOTA5NmYxNDQ5MDNiODVhNzkyMzM1MmJk
DQo+IC0tDQo+IDIuNTMuMA==
