Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200034;
	b=5TKYoMXUCR2Y5vnX20+ekiU9PtMtpfJ02QMYi+tB4Q0WzVI08Grn1fVUu/MJ+budEEPP
	 ddnrNOnEDqyrGbGziiRefvixNnDBNlPT4dK/EyEZL1o5HyrnbA1sLzCz7Ory1wFVsB+lo
	 /cVYQjMbEERDQXFOfCz3PjWpHmzqVPgM8BlNbqQzp+kaqVhKVz4X+h1vUXPRziPjIzJ9C
	 2GYLGgoEQImUqYIwOL8+/zLT276WVRFghmR+DyW9ky+ehmuWPAs8Hz78616lwHMfuyKHg
	 NRV6Q9FCs2+WEQFIQltNVfsYBWo7nLcv5BOf7Di+pSP5Qd+KRTZ0SsvTeTzhT3nCSdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200034;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PV/dzrqGarhue9T0bpj2dzU7LiX3D0MdYwkU6N2bitI=;
	b=LOtAE/zbuTR0n5D6Rd7NBQjzyB64qXQ/rcyXMTIUUKNuJRYajBN8wjgCRIOEWPAzLRva
	 0pM7zWxreCBSq1DqEbiG7zxeb1zVAHTF/3Dsfw5Ry9GyQ1ad3fkllmlLFXORRLRtfFHek
	 HPYVtMay7wH/4p99iJ5h/OkD5AAsLbkdh3xyPKfcxO6X7rfwFmDmieVCI/p6Kpqp2d0DP
	 KCFsVFwuTL3VL2lHqBW3ga/kO3CSEgNZIpryr1eGzdM6U2cdPm+UXanCXO0BGMNXefbzD
	 KnKnwdWmeRXifDZZriVcR6E+5T8P2RanY5isjhqicZD27oYeIAnBwCobHULkuZsSwwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=V9YfhoEH;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="F/Co1/IT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF43606A32C;
	Wed,  2 Dec 2026 08:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=V9YfhoEH;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=F/Co1/IT
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27lVY5432661;
	Wed, 2 Dec 2026 03:26:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=PV/dzrqGarhue9T0bpj2dzU7LiX3D0MdYwkU6N2bitI=; b=V9YfhoE
	Hu/0F/7CNIrBJjaSurqQHjXvxWpg0ZV7P4rmgGS2YgrxyDwn/xm5LD/QYOa08kKw
	EJpShevaUDcEV7/w6ZJwrpOBCElJxCpkYM+wFgZ9o4bY4RKt3Qt2xeveblllEZdv
	0F/CoZcl57I6/Xtrj5kxpBsZ6BBeJN+6KnwCgFcV/kfxvn1kMPR1gm1X2VSsCToB
	bZi6qSsFg9klnSmke0LPS+CQAsHPQWdIjy26ObNVMGB/ITZF2RnwuLD52PBJ9PYE
	c9qXpHGQ48iDDbaMGL08Zh+A+BxTpgMgh2YVBZR2vVI7dNn6UkPdxQfSQokMLkFe
	cC4Q4kSZBsB07YA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=PV/dz
	rqGarhue9T0bpj2dzU7LiX3D0MdYwkU6N2bitI=; b=F/Co1/IT0BYc0e1Ib0LvK
	0rlHkDk0pSNplrV1RgDkLnjkGmeDqqaP/EBY6sHBSb1eCLQF22vCewXsvb5J0xSx
	HcAyydmIJaX1+RAomizIC0gi20KqhasvTR+kg4RW5dYsIrgH+ye9X3oIvbPaRNkg
	gp3T5vfCGCrmJiLnAvCTaepRkkhgsfuB/G75jj4cYOQkw21f+grXbJrKCdw5gcQR
	M1hpV2/etxWVHtCAleBhjewQhCj+jIDPbFRpbZG8HUDgex2G/By6y3Oa3QC51ZEw
	xPzxm7rhPtavSvMUelFdpOK+R3NkkKKMzzF8AhhMvDwb4bt2qKlQBhytfT/5pX7E
	w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012009.outbound.protection.outlook.com [52.101.53.9])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jac7a10w3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 03:26:20 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xoz2gWWcL5lbPW1tt60I3sUaJwdKfn22W1Q//uPVc74lukvmfuYizllYIVnYlBUFWr/W/TZlHpfyN1rO3lOiMiPKiqobLbkq5791jrcP9LjHC8/Q76UebFJKuNbKI12D6IyDRhtnHCuBgieR5juT09m+WWPFuuHMETZjxJRzCSIyAGWMfebWIWWhFZjZBzwS9/aZn9y/epgyDusOckFtfRKVGdc/41MjdMhzBhfQpVXUtNjFTC5kIEOspR+qeEjqsosqR4ENd95QcQLg2gRvPKrp9i4sor4D8xCHXken6/oRaNNCW5Yw1cWrEmgIkdtKEMJhAxf1FRDb+pSs4sJvBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PV/dzrqGarhue9T0bpj2dzU7LiX3D0MdYwkU6N2bitI=;
 b=HG53iIKPBW/33u8j1U11SHgVvAMSWl6aOM3whqIt4P7bhtxVTwG/T/I86xwIHEjhX84kzxXGOujVgS7ybS+v3OwVyiIur5S0PwOp7wskvn3dlsZ6XNuQgyObYhxvZiVLt1+I4fJI+0ZDHU2d+Th6XGLsnFqxG4ENSt1jhV4n3R9uFQGO/I70a/BEg99yI6B0SKY/Igzu+2wB59ny5WniltGJuj1I8Za4LsqJgYa9xWVfk00oBtB5HBBs1ka9lBxzNA7Eb9n1YGEeSwL2KbNT5jKuiT+Zl69MCaACEsv3Idfp3VaPkfG6MYMdRJUEgKaOlhpQ7mexGXF6C8a1psxyiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Received: from EAYPR03MB989324.namprd03.prod.outlook.com
 (2603:10b6:303:2d0::7) by MW4PR03MB6948.namprd03.prod.outlook.com
 (2603:10b6:303:1bf::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:26:15 +0000
Received: from EAYPR03MB989324.namprd03.prod.outlook.com
 ([fe80::4875:18e9:fdce:5c6c]) by EAYPR03MB989324.namprd03.prod.outlook.com
 ([fe80::4875:18e9:fdce:5c6c%4]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 08:26:15 +0000
From: "Regus, Ciprian" <ciprian.regus@analog.com>
To: "Selvamani.Rajagopal@onsemi.com" <Selvamani.Rajagopal@onsemi.com>,
        Andrew
 Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King
	<linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        Parthiban Veerasooran
	<parthiban.veerasooran@microchip.com>,
        Richard Cochran
	<richardcochran@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Simon
 Horman <horms@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Eric
 Dumazet <edumazet@kernel.org>,
        Piergiorgio Beruto
	<piergiorgio.beruto@gmail.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
        Jerry Ray
	<jerry.ray@microchip.com>
Subject: RE: [PATCH net-next v12 06/15] net: ethernet: adi: adin1140: Depends
 on PTP_1588_CLOCK_OPTIONAL
Thread-Topic: [PATCH net-next v12 06/15] net: ethernet: adi: adin1140: Depends
 on PTP_1588_CLOCK_OPTIONAL
Thread-Index: AQHdfGCZUOqXqaPM5kyemQhOy1UH7rdJcx4w
Date: Wed, 2 Dec 2026 08:26:15 +0000
Message-ID:
 <EAYPR03MB9893241F139F668793D8531579894C2@EAYPR03MB989324.namprd03.prod.outlook.com>
References: <20261124-s2500-mac-phy-support-v12-0-3575855d99f9@onsemi.com>
 <20261124-s2500-mac-phy-support-v12-6-3575855d99f9@onsemi.com>
In-Reply-To: <20261124-s2500-mac-phy-support-v12-6-3575855d99f9@onsemi.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EAYPR03MB989324:EE_|MW4PR03MB6948:EE_
x-ms-office365-filtering-correlation-id: 6a8d4940-a16d-4b4f-4296-08df504deea6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|921020|38070700021|56012099006|10067099003|261026140227099003|261022105027099003|261028144727099003|22082099003|18002099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 ZTLfVKK7l54uMPJrU55vPbq+674IjLxP5h1kJ9fHy+uht8BYC+YjuaAgxKaZ+ZDE7KM0lmWg0+AxJXTi4PeecuuUOhdrzbceXlNmCQyUsIFok9JPW8ELGv9BIvvh5dokeZZelh9YWv1dQzX9Jv6GdQtlCUSzrtwypx4d2ch7UxmRa0llFQZdyk+L1aEm/coPhhR8bmf82ubdkJk5y9DQDVHcsVgJQHHqMEeCumOb+yC/rpAAe5+aQAgead5M5W/Hr74qTP6OdlcgiRwUnsnbfixcPb9vE25cyQDOA+HH2qZ4Vi1rulr4UrMiWBARcps1q7JH/M4+pLyofeGgWil0pjl2bnGoOkfqZ3B6BaFCDzUOSNh6Gxtmh1XMz0mBdYalfVqe/QIB7Kp+Fft1BwKYAlS9nqgxvDAEh3sGCqPdX9dUalaXe/KS5084B0CaLuFDUT/hTWHa4mCZrdkaMNCPOJo4HbG5mDCSF/lqIqp7yxLQDgSUTSR4mHF3t/NxX/yTR6+bKzNBMQNjSn1F0OafFdR5vId6rlz2sm+WEkqiCPvj+ZMCCy1SwAqSVuHK7U7+OM92E/2eHwtB4PSuofml00Av6d4EyqkTUiyyv4XuoT/PIh2YCh+FKZUaDHs4DKIYVINRl+FJO6VPFXHjhLKXVX1u9dTb1vgXzsuULTI4qO1vnS4VR8xK3BWaMvlf8orkqRXl0c/w4nmHy5tgLIf3dedWoVZPf4EO2yR4OJzDj0gubS9kUmxeBATpj6gGVweg
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR03MB989324.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(921020)(38070700021)(56012099006)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RVdEbWd5MXhNVG9aM0ljSUNnK05wbWJNQkpyTDg5Ym1XY1VndjBjbEs0bjRX?=
 =?utf-8?B?dzBqL1pLWEtoRWRGTWI4Y2JmcFQreGVZa1V6YnJ2TU1HZ3dNWHcwRWpDVDEy?=
 =?utf-8?B?Mk4yRG1tWmVtaXUwMUpSSGRKQmxvOHFrSlVNYTdtc0o4QndTK2ZuKzF5eFps?=
 =?utf-8?B?RFVqeFZjY3ZpOVZSZ1grcXNlamlINVlFMUVtUkp6bHBVaENyQXRMTzNXL1dX?=
 =?utf-8?B?UW54eDNmcTNEMGNYdlJBaWJrL1VlZ0pacXQ5bS9vMU5kdTAxZUk0Sk9MNk96?=
 =?utf-8?B?NCt6Wk16N0c4Tk1oR1VueTJ2MFVEbHhoNTBNY3pIU2lWQWQvbDc2RUxNRGdI?=
 =?utf-8?B?Y2F3T01IKys4UFcxb2pwZE95SGphT3FiS3RMNkdOaGhYQ2Zoa082RFp0SndW?=
 =?utf-8?B?djRTWUtkdXhBWlRFeVlZYjNpNkRheE1iQ2JhV09UQnlMekdNY20vVTdzTFB4?=
 =?utf-8?B?RlB3cS9rNWE5OGpFejlpUTRnMytxZE9xSEhoTC9ldmw5djA5YVVqbWFhY1h0?=
 =?utf-8?B?WitLekNTdkhza1hmUGFwSWNDVUVGSmlFdWJEZmN4T1JnQ1VCdm55Zk5vRlgw?=
 =?utf-8?B?dy9BM1lBc3NENVhBQ1VrTlExWmxCMmt1cE9VMnpnVkd1dmozV0lwNWtwYTQ4?=
 =?utf-8?B?aGNFMUo3VFl1OUJYelE0eDZaSXpURUI5MXh3OVcwNlI5L0hxeUxSbklYNjJ5?=
 =?utf-8?B?QnpXMHl2N0Vta3pMcnpLUm9kRS9JMnQreEhwM1pmZ2tPVk1GZmplc3VBR3lr?=
 =?utf-8?B?Y0drUkxtTXF1NXR1ZFZkTlJTbVpnT3FQZStyeGNBSENzUXBnWE5Wb3BmaStD?=
 =?utf-8?B?Z1RNSG4xNk1CSXhXc1VrOXlmT1F3RUZPL3lqU1l0SEwySG5Fb3diODFoZXVC?=
 =?utf-8?B?aWI4M3U0cmlackV3NDVBZEVuejRLNWxCYzFza1RUb3V0bTRFTjVHdUlaYU1B?=
 =?utf-8?B?dktrRXVhbDdlMlp3cmtlRUxDa3d0U2VuamM2OU1rRTh1WWd3L25yL3YxWGdX?=
 =?utf-8?B?Y3JSRU84aU5aS0xMbFpKVGdFcWNKeVNGQjUyNlJzTGpvaldndEQ3RG1Ddng0?=
 =?utf-8?B?ZjhWQmFWUmpyaUpsUlpJc3NYbG1nVDh4a2FnbjBoWXpBcGlsczU2amY0WmlY?=
 =?utf-8?B?am5iaEs3T09WRHNieDR3UE5VQnRjK2R1TU9oNStRVGJmS0ZoTHIrazVXcTE2?=
 =?utf-8?B?OEgxQ3NLcDlrd1l2d0RwS3hNN2lOTS9JYkdzcXUrMGlwRzJhYzRON08yc0ZB?=
 =?utf-8?B?cDdmTTFDTjlLVXgyc1Z4amJxSWJGZzlFaENyWUV6MnhJbXlqb2g3ekVPbUpi?=
 =?utf-8?B?THpmNnczaUg4ZVMrQ3JpbFNjejlzc0dOTUJnUFRXeHEwMjI3Wm5GaXRnUmFW?=
 =?utf-8?B?UG1OYzlBbWNyazk3cGlQMXA1ZUhBOEhSWDJUVmpJNmwwYklUWG1zRUlCQWEx?=
 =?utf-8?B?aFBpUUV6RHVvbm1NZG40bEthcTBTSHRkRkJBOWlVRGdjR0I2VXoxbFhISFZB?=
 =?utf-8?B?T24xUUU3dG91NEphNW5qc3o1NHl2TjJ2TFp2aUxudHlYaC83b1p4NEJvekdE?=
 =?utf-8?B?VjJtdlExZHdLYVoxc3FQS2U4dUYxOThJbVB2OTVKeVlGamdET1hwd3VCeGN1?=
 =?utf-8?B?Rk1XQm5UU3VaS2JFN0IzbTZGUGJRWERCdDd1UDBsdXVOZFpCVXAyWTZQamxm?=
 =?utf-8?B?eGRxaDlxZWlydTluaS9CMW1Gdld1N0lOTldoOGhwbllOdXN6VVBKeWtlY1kw?=
 =?utf-8?B?VWJ0cGltNUc5SkRsd3dBdC9QbURzS1pVRTJhS010a0NXRWtMNmJsbDhvc0RG?=
 =?utf-8?B?c2hKbEpHQUtVUUZodHc1ZkRVbjVJVG5mZEk3QjUwZG11NCtiUGJTUERsK0dV?=
 =?utf-8?B?cjBRTVV2d2pZY3piRzFDdStLTTZnOHRnUURydnEwODVZNzZLSmU0aER5ZHBT?=
 =?utf-8?B?VElkaWhvTndld0s5TlZEWDQrZTcxL09WK0tZOU9sN0hWWWtUdFhDRU9VelR3?=
 =?utf-8?B?WE1DMTE1UEt5bUtFd0hRSGNsK3lPUEFGWWsxVU91R2UraG9wQlgyVE5JRDlh?=
 =?utf-8?B?RVBUNnBxZTRYMmRlcFhNY2g5OXR4UGZaSVRLdm5NeWJKWGYrRFhQMk9Na01S?=
 =?utf-8?B?MkJDdDZPNS9aaWRKWUVGWUpMb0IvVkNKRWt4NWxIQkJBdDB0SHovbVdpaDU4?=
 =?utf-8?B?ckxXVCtEM1dLT2w1MUxkQjN4b3NjdnZLcTVHQW9EK25zTVJpRldxR2xvZE5m?=
 =?utf-8?B?MVY0Ky82T1dvcDZENXVaNWFYb1duUnR2czdRaG56ZXhxa1A0ak1hOFFlR2Yz?=
 =?utf-8?B?TXR4blZOUk9uY2tzUFoyL1lsZWk4VGM2VnRaTmpzSlJqU3psVHlFQT09?=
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
X-Exchange-RoutingPolicyChecked:
	fm+RbKENhykZe43pkpZDBz1Qss+TZ7k31BYa4VTOGa7ypZhTg8/3gqAtMUL+JnRoOuBO/UcF3CZqPEOsPCyuFdHW/S9yzsENusUh8CWpaCxh6UaBRBO9lMKwVLkAC49B3yJEe0MQb+f3ojEruc3Y4CH46NnOKqqrwDTX20sZcVfkz2J5mDf3iJj8cndyvDGHPE/E8P6KN+5r9RZGo8O+eO/cDt0rkCMzWrhA1ybd2l9QhdRWa3gRrOQrtFwtN+1/1ZIukMs7gCZQXDiPYk/BHn7l3gO31DyS1UKBFMUC40qv4+bXpCNr4opKJk1DSB7Yf6NFhO+02e7paY8JHLUCUw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EAYPR03MB989324.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a8d4940-a16d-4b4f-4296-08df504deea6
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:26:15.5400
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HwMqqZhF2xzvfz40rQ9V7p9MZuUb0xPHr0hiEYq9p34D427X/T3hbD9XZixCer2BVs7SXaNEkjvbZ/+WnduC+k6dXOftC31tkk2JmLTlz5w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6948
X-Authority-Analysis: v=2.4 cv=EvJHPicA c=1 sm=1 tr=0 ts=6b0fd62c cx=c_pps
 a=XZql7kJaNSG894ZXpSE/kQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=XDnCgxbGAAAA:8 a=gAnH3GRIAAAA:8
 a=qdWXaLUg_oXfgOIqS48A:9 a=QEXdDO2ut3YA:10 a=7ITHk4vX7wndSadR7scI:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX8gcqQJrWvheb
 DtyGIvlxiOx8WbSV8cubnhTGoowdtf/VZsEIJ9M2F9ognTuGPxvbPbEjFS+BEynFBBOJ6nYas5r
 Y6DA85boaP/C5EbsYlPCsgSnDahe3Azmb3gKBkrnZrsyRmxvXdpKfSTPTF3ISFZTMmVeUYI47z/
 t7h0Khvc3Cf2zDL/7pv/O3dvX/YYbeRoR0ZBgp+erculJzONh/nEcIv99ODcJgUWhu4e0+kxkih
 g5QwPrHPo5ciggkPHtAJ4Z/8AxIJSyUer3Fi7hetMcFbdYa9RNJZqEs3dCRlWDU2ZrV0ES6jOMQ
 6hb0yJFm6sBcjZRWIfRTvEb4/AlWzHQxKZ9nBwiaxNLQ+DdfEDcEwe/FQcSdZNYpYNYEDks6cR7
 efGzRW0Jgp38vLR1e9z4xt+X5/JQEoGpHrFcAYhgkCddbqo7CvLbKHnrinZUWj/6KZAQfBhaYyD
 gZTGt8pPuPA+2zmPjIA==
X-Proofpoint-ORIG-GUID: yhnSIKD4T6bc3Rn7RagEq-jobshx3Zfp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfXyvEWT4vtE+xC
 8vmEOJVMn4Db1Mimnx/NCEzaWQkNcXkklkNjcGdEfwJXwBEEtxxN2DAtreTWYoLgvTPBeOJ93Xv
 UvF3718GNaeO57gdXJUVK3pYYy47NJYlfP0zgb9mZWqwqK4eL1Fi
X-Proofpoint-GUID: yhnSIKD4T6bc3Rn7RagEq-jobshx3Zfp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 clxscore=1011
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020033

DQoNCj4gRnJvbTogU2VsdmFtYW5pIFJhamFnb3BhbCA8U2VsdmFtYW5pLlJhamFnb3BhbEBvbnNl
bWkuY29tPg0KPiANCj4gQWRkIHRoZSBQVFBfMTU4OF9DTE9DS19PUFRJT05BTCBkZXBlbmRlbmN5
IHRvIEFESU4xMTQwLiBBIGZvbGxvd2luZw0KPiBwYXRjaCBtYWtlcyBPQV9UQzYgZGVwZW5kIG9u
IGl0LCBidXQgInNlbGVjdCIgaWdub3JlcyB0aGF0LCBzbw0KPiBBRElOMTE0MCBidWlsdCBpbiB3
aXRoIFBUUF8xNTg4X0NMT0NLPW0gd291bGQgbGluay1mYWlsIG9uDQo+IHB0cF9jbG9ja19yZWdp
c3RlcigpLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogU2VsdmFtYW5pIFJhamFnb3BhbCA8U2VsdmFt
YW5pLlJhamFnb3BhbEBvbnNlbWkuY29tPg0KDQpSZXZpZXdlZC1ieTogQ2lwcmlhbiBSZWd1cyA8
Y2lwcmlhbi5yZWd1c0BhbmFsb2cuY29tPg0KDQo=
