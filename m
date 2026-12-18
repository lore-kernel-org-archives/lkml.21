Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634775;
	b=ICbWOQlI9eSqy5YD4f7nqeDI0gDBp61vh68wLXtBc18jb3k9Gf38rKDTKB58EdUj6Jtd
	 c7fTh6EjJC9P0BkvH2nnEDRv8sUlrxNn2NN5OQ9BF0wBqJDhOY1mlriMpO3L7T1PjOB1O
	 mVICRpM2OW1GEXO+hXnwzFuf/mcVwCXRRuGHH/R+aF56iPqCqkhxFEYUqj/ppewUx3LVg
	 XfRPKs4MrQIIxuMpTtNNqY8It8IDy2xJlpVNnCMy5cQZ2wCSPtJv7iAXwIhxR7j9MtIYj
	 FCmsAHsPBccupDe3yu2BMjAK4XBllGkXbHq7DvBS7SZz27fn7UwM54aw+jOE9kmGlcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634775;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=W/m5i4GMSd3UhW1Uv/FupLHKVNbQXbnrQPAnKAJeERE=;
	b=kZjK6CDNMDLsXrXtaBd5UjnovPHf0kALUp2DufdSv/r2W9stpmpFGbyOLbPJzSCdY8od
	 vOuVEOBi1Cv3/SmWz3Awxq5voYXILB34aEO1OWD8UAhs4Tj9NdqEOy56bEHy1Y8dQEnDZ
	 9liH66hMA7aCcPs11p9sMLd4iXzDMCJ9puPlAlQBJUNDP8a5N9c3zQpWJoAiUeswwN3vz
	 CdtFU+nC65rMSwLdZMQLi52luyHVEdZa+aUlqcvYXXe+PwDDB0pR6m/TtsgCihtpgECir
	 6SjocObnKkLFgFSowohknU0slsnYKOBPCSqJEAMjih5pY2HZbdsZy5jsJvui25R/5PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=XB2bBUKl;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=hpXBuVCE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECFF606A33A;
	Fri, 18 Dec 2026 22:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECFF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=XB2bBUKl;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=hpXBuVCE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=W/m5i4GMSd3UhW1Uv/FupLHKVNbQXbnrQPAnKAJeERE=;
 b=XB2bBUKlMANSkwqwfe53q18ZyHEcysqbtmjtXGPPjDSOAw1AwJVVfMCvbLhvFP5MRMKibCo+TIKZNk7GOKu5WZPvpQhGMmyydl3pSYGXv6LW8JLcI+Fr1Ybf6X9RMUyoEIjPXcz5HvR7x857FF6pUsgQRvDh8NuE0QgjgQXlshho8EBrBrx/7GN32kUMCSrvaaqaHsJ8duA+70gnF/WddOic3lFfqrgxOv/xb1aGBi1Iv0bLZpeg8Ae9WRb4UZsZrRAVEYmYG4kBNAGO3eXgr/clFWAjjiRGpKWCGeZ1FlDT9nM1j5rJdbVooDcpkFfoMGN0+u/C+GNZ0erXvt7Rmw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021113.outbound.protection.outlook.com [40.93.194.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id C035CB0006A;
	Fri, 18 Dec 2026 22:59:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DSGOpZtVmWbMfwjvazVv9kwcljSuBNJvBrcXQCuj+kUll8N1qyADqU6+8Vx1RC6N73b4PC+NMRvn2SvIP5askRDXypdt8iO5IU2JE9YKMw7hgPKH63jAidQ/A/pF4H78pgyN2BOi8SxYINvi8TYIpWTRQE6mbnPsPF4MqNFOlHWlRfsLtPOWt0YnS8tgdamYs4bOp59jTbrqujDphBqRblTtdMxaSAhHd9FsG8Z4EPjXbbrsSp2GGbWUsv/eszycNn37lXCSaDWXfj3vgTAQMbGbtQL9Jo9JUAn1e2gBJotAnlFIxZOMVycEBDd6DyLmDFW8C/v0rQNrESnpPTvntA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W/m5i4GMSd3UhW1Uv/FupLHKVNbQXbnrQPAnKAJeERE=;
 b=gvG6V6fomkTwEz5NfaBAtnMU+zjAGC3av2iWv8yaNEOIGCrqxCoVYASbAmY+OV0PGcvFHPl6GjIM5kL5fnJo2OflrRhc9rriZZRGWnF/T93AU/fla3raNEzg10m4GcC7tnxLojzT9YT5MCea9F2ut9JIVxv1NNm/XjmcO7Yp4SIjIUWnCb/1NxYNBi29Rtp4HqUCpdzg8M1ePzxj9zxFNr9xB/pj/SEO2gfSMaaJ+Mtc0HAzQKfhi8lyCAl9yqv8d+w7Kjf3ZGGlyC/YDjrZetzuHrXNpFS+/PAGbh1/QBc+qHtxenJAP7z336mZ7JzEF10YH+C8bfmhFp1eO7gp8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/m5i4GMSd3UhW1Uv/FupLHKVNbQXbnrQPAnKAJeERE=;
 b=hpXBuVCEeku7GlXJMeNwKtZGjMTNsB47rdFYaMesVtbTpOoPwDbs0lo0HeijVwM8rTjpYVdugGAqiYeES6/b3xp5OOiBFlNokfmQXfT8RO6DbGrO/eVX2exuqaceEdCdHVzbLWF0diJeqcN7S7RlxKH4JCZXGNtgINcMSbmWxvfjtw3dhi4t45/Q37I4/E2DjGZpXsdTXRa1JL+bv6HtIpqH0pxAdGh+rFaQPwmplUqYNIxp5Px9QBTFk0xsvejZh2BQKzMt6k58y4eu9iiCyljBQ0PXKuUsPgpkrWiP95b0Wp0tWMZ9Wx+Rc12DJIDZjN/ADevMGLAZDhuJOwvKDw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:29 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:29 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 05/13] dpll: sit9531x: read DPLL types and pin
 properties from system firmware
Thread-Topic: [PATCH net-next v19 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
Thread-Index: AQHdj0NvQamvmbJLw0KPMYdJ374OzA==
Date: Fri, 18 Dec 2026 22:59:29 +0000
Message-ID: <20261218225925.63198-6-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: 339b2b6e-a0f6-4f47-f172-08df5d5a9244
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261009221227099003|261026121527099003|261021123027099003|261009223327099003|261102123227099003|261022105027099003|261009221727099003|261009223027099003|261009220027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 K2wUtfCLjOUPNUpXGtoYyxA/mbucbsZekslew0Q45qEe8pZdJCxaOtucABOTS0FAzRv3VC8pTO45sTq2O+XeZLnbKlyVdhQXtgr2DAigL8abCYZJTSiYzuZrhtwp+pTP/Sy1Fi9gDBsyENkBx71TPZOmeDeEG4Q03GgAPtTbdwT28/ilTJ5b6MqAgmeh24Yhzj4EMy7J91oY9EZrkxIH2RfUj9Ncx9+TINOwm14hHHoz51rEDYsXTR/GbQL58KN+d+v5SZCKMaHoezPU9QLKw3UYy8s/kVk0ord9RxsHtTORd0Sha3T1bB8t72a5ZjlwcQLmtY3XbrOLgUJTGATXN5Nm/FbHR1sXHFhOSLVW6CWgVzQbvJGuNDMRbCU2eA0UTmzYU5x05SlrbuWN02Fe7kxhCi0QWmw8n2+zts6eRg5cJNy8bQ66kjckvtK1aLKOuVPEAJQy3VPu45S+t8UeRdZgWiOG6lpv5DbBaKwzTzqTgYmaQv7JKZyXLsmq4huLSh2Vb5VYOKTiDsNy6QmTu0mpssHEE0X9PqHVje/4Z0ngkl4KNz8rMuQ5DpGvvB2h4NbQPMtd+llzjEiLpXYiQk6heu6bxtUFnkKMrtXf1GP8o19+ORJX1w2HLw5mHARLvwe9XNz/4L7euticWHsygck344V4EHB7hZGwWff4jrL/MqBHGTEaBBbij93uquWxCKkxsBehnOPMKPxdv/xMAKfeQ0SiEwmu8Zkx/U5XCJI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261009221227099003)(261026121527099003)(261021123027099003)(261009223327099003)(261102123227099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009220027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?PYaxYGKim7OddIehpFl875ciZ7EBUqlOa3vq5F4DjA5OLiG7WtpZSj+S5e?=
 =?iso-8859-1?Q?Z8HYcf8u+efrxaAEzv9gKJt02tRpF5kc11LvO0GRM3qkk8sal1ImlKKDr7?=
 =?iso-8859-1?Q?gqdvsi1rdH9eJju5qigJf3jsqA6tl+lxTfZNkISSjJSWXQgUX4bS0//lZi?=
 =?iso-8859-1?Q?AYVwdIa6T2a8J7DoaSL0xJ9e/4ByFfO94+a6M3zZxSGwIIcFIoCbxaLJcA?=
 =?iso-8859-1?Q?QU0ZaxArfXmiFGl7/UuLcfXcMI0jtrabAOKwHc7j2innYFz5buf7gGf44p?=
 =?iso-8859-1?Q?HXrjHOqKCIT3nAV+Y0EAEkjLyeXeFHPx4BBJwVbaELip0Fjc484FsyLSjq?=
 =?iso-8859-1?Q?iWobuwoTiIsK3keDLA0ca6eXnFjKd88AfvgRV6YrQnC42+4akBFRGTiMp5?=
 =?iso-8859-1?Q?KHNlq6srn+QpN6B+CHtgKjfVbs2A1hXUX9fhpsM7dYSLkEsvkXv7DjiAoL?=
 =?iso-8859-1?Q?ZSK/By/OCM+ZMpUIDVNt8pcKLKzFNNktLv1gEF5AvzRmEIh3e40kUYiJfa?=
 =?iso-8859-1?Q?978hdc+KgNUblb2sgcgXdbX6j3Zo+NkD37ahj6uTagjFt+X5wwtlFcmENQ?=
 =?iso-8859-1?Q?jv54p2zriK1MIzapGnbGOA1+yepQi4GMnXIl9crMhFjiLGEPC1RX5okgWI?=
 =?iso-8859-1?Q?sApso7YTqLB1loL8GZwqHBUvJVHxwKw2C3/bEFZPWhXZF9ogpXBD46vDlK?=
 =?iso-8859-1?Q?HYJVHb07lFuNko4fyvqtZ6ZL4aq0yGnDta0sWm3V75U6aMWu5k7J+9Dmra?=
 =?iso-8859-1?Q?gTt9rN6IOlm9MTpCE9jaUJAbfwq4IkPoj/WmzwK3RG4bEF8gwUJYRctTho?=
 =?iso-8859-1?Q?LkhwZTpatnXnU7UpHrCzL3zWIdPGyq2LHsoX7Nsm1ZRRo7C136XpD2CJgE?=
 =?iso-8859-1?Q?LMCCeGF0pLmuz6mq3PnLn8GcyHcheHoYIb4CJz+isqm/2ymPoMPZIurWrm?=
 =?iso-8859-1?Q?6Z8oB1Z8jQB/P/JNsnSyV5BMKwJ1wfKPU97F300M29zAs4P8XD3wsjiUkw?=
 =?iso-8859-1?Q?jugsHCg+sdD4u2KB4A+GFwPPTDhHT80x0hfM7UYKNFgPFCiyOUUULQfUpu?=
 =?iso-8859-1?Q?g8wbxtbk4QDCRpNn0Tj/5iEM89oxNeAYZ2RSl2DNePYx6FZRbslmNtY1qZ?=
 =?iso-8859-1?Q?CKM97e8IhP9j8le6WnPscv6/Mk5l03bivGp1cTFPvaSmgSz41AO5OjhRfJ?=
 =?iso-8859-1?Q?NpnWcOz03L6DExeIhzBJZ7ufYDDsU8utUxNKUnXaL4aLtNh4XQuy6VMCAi?=
 =?iso-8859-1?Q?ATgYefU5kh1aHoFCisbkr+QGjtjFgGg1EkcmMKZdA7ZcRjhx0B7TogrcTm?=
 =?iso-8859-1?Q?NGGsrAJSv0kWI7sdKwP90W7Z2cNrKJV4ZsZjdWJMWJCdcIe7H4M3b4BMpN?=
 =?iso-8859-1?Q?6XXrRPWH1qoL0kFCSfc9cDTJ8+v3YeM3rthZqMTtAJv8eC/oJbEUw/b0PR?=
 =?iso-8859-1?Q?nnWZZxqobnEvmGQcE3j3suV1P6k/m8iqfc5i2hwWBsJMoqYRj2FCjRDSRw?=
 =?iso-8859-1?Q?bj3zltXc0VtzOqlSC14tjWxk+FYxgSLTMZxvBFzZ0XHsNLzbVdKyMeQ9Bh?=
 =?iso-8859-1?Q?J6iVJ3IfVVh2+p4kgoa4pmysVvbc6vvaQSTtjYVq9wX5fRMmxfv1Uodgl3?=
 =?iso-8859-1?Q?f0rdnlikWq6biabkqT9Tmj5Et4RqLlDtKumWtwlmSajMGaYutZT+jykscR?=
 =?iso-8859-1?Q?UfaVBJd5KXFNCEZm6psZKjp31C3z2okOqGRR/SDDrtvDPeOEu/BkGgV3++?=
 =?iso-8859-1?Q?GcAH4CKw9E9v3EmsO3Wwi+xe+FoVehnKn3r+xXRi27qnSJ?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	XZAVvSHBkWDaoa3xb+iHNbbCGLIikpBbo0vkuwyk7rb2UEW+KDWVRURbNtXpr6hFO2vmMT3qCnq7OvW+w0+BK2Y0zpKXvYVeNX2P9vH61jf9jsBRQmiEUOSSUTACkaW63mYCa036aKp8mhp24zJlEWzA1YZqPtQLad0W3aI/uwDk7GAoRGhr8Gj+zsnuDaZAa6QL67ZRF/R9RfF5BXZoPo/HGIBiwsAv1Jf+gUXJwzV4bamgZJMfy6vgaQILJVZx9DE2dqInQgP2/6aq11ygZKsKYJsJh47eRSmwHVacatWAn5NVQjCHMPthgTwNfoHOQgdawtIF/xS5Aucxs88DkQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 339b2b6e-a0f6-4f47-f172-08df5d5a9244
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:29.1084
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9+6boknpO8t9tzu41YGxZgqZ12pELc9xSH8882kDQ+HxfqAjjbY0uhhDXf/Iz6UrQHCNlOdbm9eXBfQaWNzZRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634772-OrLVNoCREU7K
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634772;OrLVNoCREU7K;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Read the DPLL type from the firmware node and, for each pin, its label,=0A=
connection type and supported frequencies. The caller gives the=0A=
direction, which selects the sub-node; the capabilities are fixed per pin=
=0A=
class. A=0A=
node that gives none of these gets defaults.=0A=
=0A=
Inputs are the P and N lanes of four pairs: a pair run single-ended=0A=
gives two inputs, a differential pair one. Outputs are labeled OUTn by=0A=
the driver's index, while reg stays the die slot the binding defines, so=0A=
one binding serves both variants.=0A=
=0A=
The first listed rate is used as an input's rate. An output with no=0A=
supported-frequencies-hz is advertised with the output rates of the=0A=
datasheet, since the core refuses every frequency request on a pin with=0A=
none: every rate from 1 Hz to 800 MHz, and 61.44 MHz times 15, 20, 24,=0A=
30, 32, 40 and 48 above it.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/Makefile |   2 +-=0A=
 drivers/dpll/sit9531x/core.h   |  53 +++++=0A=
 drivers/dpll/sit9531x/prop.c   | 354 +++++++++++++++++++++++++++++++++=0A=
 drivers/dpll/sit9531x/prop.h   |  37 ++++=0A=
 4 files changed, 445 insertions(+), 1 deletion(-)=0A=
 create mode 100644 drivers/dpll/sit9531x/prop.c=0A=
 create mode 100644 drivers/dpll/sit9531x/prop.h=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/Makefile b/drivers/dpll/sit9531x/Makefil=
e=0A=
index a221fe55386a..819af61123f5 100644=0A=
--- a/drivers/dpll/sit9531x/Makefile=0A=
+++ b/drivers/dpll/sit9531x/Makefile=0A=
@@ -1,4 +1,4 @@=0A=
 # SPDX-License-Identifier: GPL-2.0-only=0A=
 =0A=
 obj-$(CONFIG_SIT9531X_DPLL) +=3D sit9531x.o=0A=
-sit9531x-y :=3D core.o=0A=
+sit9531x-y :=3D core.o prop.o=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index 8ebda010ed08..0b2dd3074122 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -21,6 +21,22 @@=0A=
 =0A=
 #include "regs.h"=0A=
 =0A=
+#define SIT9531X_NUM_PLLS		4=0A=
+#define SIT9531X_MAX_INPUTS		8=0A=
+#define SIT9531X_MAX_OUTPUTS		12=0A=
+/*=0A=
+ * Output rates of the datasheet, Table 6: continuous up to 800 MHz, above=
 it=0A=
+ * 61.44 MHz times 15, 20, 24, 30, 32, 40 or 48.=0A=
+ */=0A=
+#define SIT9531X_OUT_FREQ_CONT_MAX_HZ	800000000ULL=0A=
+#define SIT9531X_OUT_FREQ_STEP_HZ	61440000ULL=0A=
+/*=0A=
+ * INTSYNC, the inter-PLL sync line, is two pins: an input pin on the PLL =
that=0A=
+ * locks to it, numbered after the inputs and the xtal, and an output pin =
on the=0A=
+ * PLL that drives it, numbered after the outputs.=0A=
+ */=0A=
+#define SIT9531X_INTSYNC_PIN_ID		(SIT9531X_MAX_INPUTS + 1)=0A=
+#define SIT9531X_INTSYNC_OUT_PIN_ID	SIT9531X_MAX_OUTPUTS=0A=
 /* TSTART: no I2C access is valid until 10 ms after the supplies are up */=
=0A=
 #define SIT9531X_START_US		10000=0A=
 =0A=
@@ -40,6 +56,26 @@ struct sit9531x_chip_info {=0A=
 	const u8	*clkout_map;=0A=
 };=0A=
 =0A=
+/*=0A=
+ * enum sit9531x_signal_mode - input signal electrical mode=0A=
+ * @SIT9531X_MODE_SE: single-ended=0A=
+ * @SIT9531X_MODE_DE: differential=0A=
+ */=0A=
+enum sit9531x_signal_mode {=0A=
+	SIT9531X_MODE_SE =3D 0,=0A=
+	SIT9531X_MODE_DE,=0A=
+};=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_ref - input reference state=0A=
+ * @freq: configured frequency in Hz=0A=
+ * @sig_mode: signal mode of the input pair=0A=
+ */=0A=
+struct sit9531x_ref {=0A=
+	u64		freq;=0A=
+	enum sit9531x_signal_mode	sig_mode;=0A=
+};=0A=
+=0A=
 /*=0A=
  * struct sit9531x_dev - SiT9531x device instance=0A=
  * @dev: parent device=0A=
@@ -50,6 +86,7 @@ struct sit9531x_chip_info {=0A=
  * @page_lock: held across a page select and its transfer; nests inside=0A=
  *   @multiop_lock=0A=
  * @page: current page, -1 when unknown=0A=
+ * @ref: input reference states=0A=
  * @xtal_freq: crystal frequency in Hz=0A=
  * @reset_gpio: optional reset line, NULL if absent=0A=
  */=0A=
@@ -64,11 +101,27 @@ struct sit9531x_dev {=0A=
 	struct mutex			page_lock;=0A=
 	int				page;=0A=
 =0A=
+	struct sit9531x_ref	ref[SIT9531X_MAX_INPUTS + 1]; /* +1 for xtal */=0A=
 	u32			xtal_freq;=0A=
 =0A=
 	struct gpio_desc	*reset_gpio;=0A=
 };=0A=
 =0A=
+/*=0A=
+ * Input index 2n is the P lane and 2n + 1 the N lane of pair n; index=0A=
+ * SIT9531X_MAX_INPUTS is the XO.=0A=
+ */=0A=
+=0A=
+static inline u8 sit9531x_input_pair(u8 index)=0A=
+{=0A=
+	return index >> 1;=0A=
+}=0A=
+=0A=
+static inline bool sit9531x_input_is_n(u8 index)=0A=
+{=0A=
+	return index & 1;=0A=
+}=0A=
+=0A=
 int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg, u8 *va=
l);=0A=
 =0A=
 #endif /* _SIT9531X_CORE_H */=0A=
diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c=0A=
new file mode 100644=0A=
index 000000000000..95919fce5b66=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/prop.c=0A=
@@ -0,0 +1,354 @@=0A=
+// SPDX-License-Identifier: GPL-2.0=0A=
+/*=0A=
+ * SiTime SiT9531x firmware node property parsing=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * Retrieves pin properties from Device Tree firmware nodes (or=0A=
+ * applies defaults when no firmware node exists).=0A=
+ */=0A=
+=0A=
+#include <linux/dev_printk.h>=0A=
+#include <linux/dpll.h>=0A=
+#include <linux/err.h>=0A=
+#include <linux/fwnode.h>=0A=
+#include <linux/property.h>=0A=
+#include <linux/slab.h>=0A=
+#include <linux/string.h>=0A=
+=0A=
+#include "core.h"=0A=
+#include "prop.h"=0A=
+=0A=
+/* Multiples of SIT9531X_OUT_FREQ_STEP_HZ an output runs above 800 MHz */=
=0A=
+static const u8 sit9531x_out_freq_mult[] =3D { 15, 20, 24, 30, 32, 40, 48 =
};=0A=
+=0A=
+static void sit9531x_input_pin_label(struct sit9531x_dev *sitdev,=0A=
+				     struct sit9531x_pin_props *props, u8 id)=0A=
+{=0A=
+	u8 pair =3D sit9531x_input_pair(id);=0A=
+=0A=
+	if (sitdev->ref[id].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
+		snprintf(props->package_label,=0A=
+			 sizeof(props->package_label), "IN%u", pair);=0A=
+	else=0A=
+		snprintf(props->package_label,=0A=
+			 sizeof(props->package_label), "IN%u%c", pair,=0A=
+			 sit9531x_input_is_n(id) ? 'N' : 'P');=0A=
+}=0A=
+=0A=
+/* A differential input pair is labeled IN<n>; its N lane is not registere=
d. */=0A=
+static void=0A=
+sit9531x_prop_pin_package_label_set(struct sit9531x_dev *sitdev,=0A=
+				    struct sit9531x_pin_props *props,=0A=
+				    enum dpll_pin_direction dir, u8 id)=0A=
+{=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT &&=0A=
+	    id =3D=3D SIT9531X_INTSYNC_PIN_ID) {=0A=
+		strscpy(props->package_label, "INTSYNC",=0A=
+			sizeof(props->package_label));=0A=
+		props->dpll_props.package_label =3D props->package_label;=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT && id =3D=3D SIT9531X_MAX_INPUTS)=
 {=0A=
+		strscpy(props->package_label, "XO",=0A=
+			sizeof(props->package_label));=0A=
+		props->dpll_props.package_label =3D props->package_label;=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT &&=0A=
+	    id =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID) {=0A=
+		strscpy(props->package_label, "SYNCOUT",=0A=
+			sizeof(props->package_label));=0A=
+		props->dpll_props.package_label =3D props->package_label;=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT)=0A=
+		sit9531x_input_pin_label(sitdev, props, id);=0A=
+	else=0A=
+		/*=0A=
+		 * Package numbering; on the SiT95317 it differs from the chip=0A=
+		 * slot that the registers and the binding's reg use.=0A=
+		 */=0A=
+		snprintf(props->package_label, sizeof(props->package_label),=0A=
+			 "OUT%u", id);=0A=
+=0A=
+	props->dpll_props.package_label =3D props->package_label;=0A=
+}=0A=
+=0A=
+/* An output's reg is the chip slot it drives, not the driver's index. */=
=0A=
+static int=0A=
+sit9531x_prop_pin_fwnode_get(struct sit9531x_dev *sitdev,=0A=
+			     struct sit9531x_pin_props *props,=0A=
+			     enum dpll_pin_direction dir, u8 id)=0A=
+{=0A=
+	struct fwnode_handle *pins_node, *pin_node;=0A=
+	const char *node_name;=0A=
+=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT) {=0A=
+		node_name =3D "input-pins";=0A=
+	} else {=0A=
+		node_name =3D "output-pins";=0A=
+		if (id < sitdev->info->num_outputs)=0A=
+			id =3D sitdev->info->clkout_map[id];=0A=
+	}=0A=
+=0A=
+	pins_node =3D device_get_named_child_node(sitdev->dev, node_name);=0A=
+	if (!pins_node) {=0A=
+		dev_dbg(sitdev->dev, "'%s' sub-node is missing\n", node_name);=0A=
+		return -ENOENT;=0A=
+	}=0A=
+=0A=
+	fwnode_for_each_child_node(pins_node, pin_node) {=0A=
+		u32 reg;=0A=
+=0A=
+		if (fwnode_property_read_u32(pin_node, "reg", &reg))=0A=
+			continue;=0A=
+=0A=
+		if (id =3D=3D reg)=0A=
+			break;=0A=
+	}=0A=
+=0A=
+	fwnode_handle_put(pins_node);=0A=
+=0A=
+	props->fwnode =3D pin_node;=0A=
+=0A=
+	dev_dbg(sitdev->dev, "Firmware node for %s %sfound\n",=0A=
+		props->package_label, pin_node ? "" : "NOT ");=0A=
+=0A=
+	return pin_node ? 0 : -ENOENT;=0A=
+}=0A=
+=0A=
+/* Free the result with sit9531x_pin_props_put(). */=0A=
+struct sit9531x_pin_props *=0A=
+sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
+		       enum dpll_pin_direction dir, u8 index)=0A=
+{=0A=
+	bool sync_in =3D dir =3D=3D DPLL_PIN_DIRECTION_INPUT &&=0A=
+		       index =3D=3D SIT9531X_INTSYNC_PIN_ID;=0A=
+	bool sync_out =3D dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT &&=0A=
+			index =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID;=0A=
+	bool xo =3D dir =3D=3D DPLL_PIN_DIRECTION_INPUT &&=0A=
+		  index =3D=3D SIT9531X_MAX_INPUTS;=0A=
+	struct dpll_pin_frequency *ranges;=0A=
+	struct sit9531x_pin_props *props;=0A=
+	int i, j, num_freqs =3D 0, rc;=0A=
+	u32 *freqs =3D NULL;=0A=
+	const char *type;=0A=
+	u64 curr_freq;=0A=
+=0A=
+	props =3D kzalloc_obj(*props, GFP_KERNEL);=0A=
+	if (!props)=0A=
+		return ERR_PTR(-ENOMEM);=0A=
+=0A=
+	if (sync_in) {=0A=
+		/*=0A=
+		 * INTSYNC destination: a reference the PLL can lock to. No pin=0A=
+		 * type names an inter-PLL line; int-oscillator, a clock made=0A=
+		 * inside the device, is the nearest.=0A=
+		 */=0A=
+		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
+		props->dpll_props.capabilities =3D=0A=
+			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+		curr_freq =3D 0;=0A=
+	} else if (sync_out) {=0A=
+		/* INTSYNC source: driving it is not a reference selection */=0A=
+		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
+		props->dpll_props.capabilities =3D=0A=
+			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+		curr_freq =3D 0;=0A=
+	} else if (xo) {=0A=
+		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
+		props->dpll_props.capabilities =3D 0;=0A=
+		curr_freq =3D sitdev->xtal_freq;=0A=
+	} else if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT) {=0A=
+		props->dpll_props.type =3D DPLL_PIN_TYPE_EXT;=0A=
+		props->dpll_props.capabilities =3D=0A=
+			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+		curr_freq =3D sitdev->ref[index].freq;=0A=
+	} else {=0A=
+		props->dpll_props.type =3D DPLL_PIN_TYPE_EXT;=0A=
+		props->dpll_props.capabilities =3D=0A=
+			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+		curr_freq =3D 0;=0A=
+	}=0A=
+=0A=
+	sit9531x_prop_pin_package_label_set(sitdev, props, dir, index);=0A=
+=0A=
+	/* Internal pins take no properties from the firmware node. */=0A=
+	if (sync_in || sync_out || xo)=0A=
+		goto skip_fwnode_props;=0A=
+=0A=
+	rc =3D sit9531x_prop_pin_fwnode_get(sitdev, props, dir, index);=0A=
+	if (rc)=0A=
+		goto skip_fwnode_props;=0A=
+=0A=
+	fwnode_property_read_string(props->fwnode, "label",=0A=
+				    &props->dpll_props.board_label);=0A=
+=0A=
+	if (!fwnode_property_read_string(props->fwnode, "connection-type",=0A=
+					 &type)) {=0A=
+		if (!strcmp(type, "ext"))=0A=
+			props->dpll_props.type =3D DPLL_PIN_TYPE_EXT;=0A=
+		else if (!strcmp(type, "gnss"))=0A=
+			props->dpll_props.type =3D DPLL_PIN_TYPE_GNSS;=0A=
+		else if (!strcmp(type, "int"))=0A=
+			props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
+		else if (!strcmp(type, "synce"))=0A=
+			props->dpll_props.type =3D DPLL_PIN_TYPE_SYNCE_ETH_PORT;=0A=
+		else if (!strcmp(type, "mux"))=0A=
+			props->dpll_props.type =3D DPLL_PIN_TYPE_MUX;=0A=
+		else=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "Unknown pin type '%s'\n", type);=0A=
+	}=0A=
+=0A=
+	if (!fwnode_property_present(props->fwnode,=0A=
+				     "supported-frequencies-hz"))=0A=
+		goto skip_fwnode_props;=0A=
+=0A=
+	/* A -hz property is 32-bit; no rate of this part needs more. */=0A=
+	num_freqs =3D fwnode_property_count_u32(props->fwnode,=0A=
+					      "supported-frequencies-hz");=0A=
+	if (num_freqs <=3D 0) {=0A=
+		rc =3D num_freqs ? num_freqs : -EINVAL;=0A=
+		dev_err(sitdev->dev,=0A=
+			"malformed supported-frequencies-hz for %s: %d\n",=0A=
+			props->package_label, rc);=0A=
+		goto err_alloc_freqs;=0A=
+	}=0A=
+=0A=
+	freqs =3D kcalloc(num_freqs, sizeof(*freqs), GFP_KERNEL);=0A=
+	if (!freqs) {=0A=
+		rc =3D -ENOMEM;=0A=
+		goto err_alloc_freqs;=0A=
+	}=0A=
+=0A=
+	rc =3D fwnode_property_read_u32_array(props->fwnode,=0A=
+					    "supported-frequencies-hz",=0A=
+					    freqs, num_freqs);=0A=
+	if (rc) {=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "failed to parse supported-frequencies-hz for %s: %d\n",=0A=
+			 props->package_label, rc);=0A=
+		goto err_alloc_ranges;=0A=
+	}=0A=
+=0A=
+	/* The binding gives an input one rate; it seeds the input's rate */=0A=
+	if (num_freqs > 0 && dir =3D=3D DPLL_PIN_DIRECTION_INPUT && !xo)=0A=
+		curr_freq =3D freqs[0];=0A=
+=0A=
+skip_fwnode_props:=0A=
+	if (sync_in || sync_out)=0A=
+		return props;=0A=
+=0A=
+	/* A rate written as a 64-bit cell reads as 0, then the rate */=0A=
+	for (i =3D 0; i < num_freqs; i++) {=0A=
+		if (!freqs[i]) {=0A=
+			rc =3D -EINVAL;=0A=
+			dev_err(sitdev->dev,=0A=
+				"malformed supported-frequencies-hz for %s: 0 Hz\n",=0A=
+				props->package_label);=0A=
+			goto err_alloc_ranges;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * An output with no listed rates gets the output rates of the=0A=
+	 * datasheet; the XO gets its one rate.=0A=
+	 */=0A=
+	ranges =3D kcalloc(num_freqs + 1 + ARRAY_SIZE(sit9531x_out_freq_mult),=0A=
+			 sizeof(*ranges), GFP_KERNEL);=0A=
+	if (!ranges) {=0A=
+		rc =3D -ENOMEM;=0A=
+		goto err_alloc_ranges;=0A=
+	}=0A=
+=0A=
+	/* Set after the last allocation that can fail */=0A=
+	if (curr_freq && dir =3D=3D DPLL_PIN_DIRECTION_INPUT)=0A=
+		sitdev->ref[index].freq =3D curr_freq;=0A=
+=0A=
+	j =3D 0;=0A=
+=0A=
+	for (i =3D 0; i < num_freqs; i++) {=0A=
+		struct dpll_pin_frequency freq =3D DPLL_PIN_FREQUENCY(freqs[i]);=0A=
+=0A=
+		ranges[j++] =3D freq;=0A=
+	}=0A=
+=0A=
+	if (!num_freqs && dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT) {=0A=
+		/* Datasheet minimum 0.5 Hz; the core counts whole hertz */=0A=
+		ranges[j].min =3D 1;=0A=
+		ranges[j].max =3D SIT9531X_OUT_FREQ_CONT_MAX_HZ;=0A=
+		j++;=0A=
+		for (i =3D 0; i < ARRAY_SIZE(sit9531x_out_freq_mult); i++) {=0A=
+			u64 hz =3D SIT9531X_OUT_FREQ_STEP_HZ *=0A=
+				 sit9531x_out_freq_mult[i];=0A=
+			struct dpll_pin_frequency f =3D DPLL_PIN_FREQUENCY(hz);=0A=
+=0A=
+			ranges[j++] =3D f;=0A=
+		}=0A=
+	} else if (!num_freqs && curr_freq) {=0A=
+		struct dpll_pin_frequency f =3D DPLL_PIN_FREQUENCY(curr_freq);=0A=
+=0A=
+		ranges[j++] =3D f;=0A=
+	}=0A=
+=0A=
+	if (j > 0) {=0A=
+		props->dpll_props.freq_supported =3D ranges;=0A=
+		props->dpll_props.freq_supported_num =3D j;=0A=
+	} else {=0A=
+		kfree(ranges);=0A=
+		props->dpll_props.freq_supported =3D NULL;=0A=
+		props->dpll_props.freq_supported_num =3D 0;=0A=
+	}=0A=
+=0A=
+	kfree(freqs);=0A=
+=0A=
+	return props;=0A=
+=0A=
+err_alloc_ranges:=0A=
+	kfree(freqs);=0A=
+err_alloc_freqs:=0A=
+	fwnode_handle_put(props->fwnode);=0A=
+	kfree(props);=0A=
+=0A=
+	return ERR_PTR(rc);=0A=
+}=0A=
+=0A=
+void sit9531x_pin_props_put(struct sit9531x_pin_props *props)=0A=
+{=0A=
+	kfree(props->dpll_props.freq_supported);=0A=
+=0A=
+	if (props->fwnode)=0A=
+		fwnode_handle_put(props->fwnode);=0A=
+=0A=
+	kfree(props);=0A=
+}=0A=
+=0A=
+enum dpll_type=0A=
+sit9531x_prop_dpll_type_get(struct sit9531x_dev *sitdev, u8 index)=0A=
+{=0A=
+	const char *types[SIT9531X_NUM_PLLS];=0A=
+	int count;=0A=
+=0A=
+	count =3D device_property_read_string_array(sitdev->dev, "dpll-types",=0A=
+						  types, ARRAY_SIZE(types));=0A=
+=0A=
+	if (index >=3D count || !types[index])=0A=
+		return DPLL_TYPE_PPS;=0A=
+=0A=
+	if (!strcmp(types[index], "pps"))=0A=
+		return DPLL_TYPE_PPS;=0A=
+	else if (!strcmp(types[index], "eec"))=0A=
+		return DPLL_TYPE_EEC;=0A=
+=0A=
+	dev_warn(sitdev->dev, "Unknown DPLL type '%s', using default\n",=0A=
+		 types[index]);=0A=
+=0A=
+	return DPLL_TYPE_PPS;=0A=
+}=0A=
diff --git a/drivers/dpll/sit9531x/prop.h b/drivers/dpll/sit9531x/prop.h=0A=
new file mode 100644=0A=
index 000000000000..b16db0bc51c6=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/prop.h=0A=
@@ -0,0 +1,37 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x firmware node property parsing=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_PROP_H=0A=
+#define _SIT9531X_PROP_H=0A=
+=0A=
+#include <linux/dpll.h>=0A=
+#include <linux/fwnode.h>=0A=
+=0A=
+struct sit9531x_dev;=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_pin_props - pin properties from firmware=0A=
+ * @fwnode: firmware node handle, NULL if no DT node=0A=
+ * @dpll_props: DPLL core pin properties=0A=
+ * @package_label: pin package label (e.g. "IN0", "OUT3")=0A=
+ */=0A=
+struct sit9531x_pin_props {=0A=
+	struct fwnode_handle		*fwnode;=0A=
+	struct dpll_pin_properties	dpll_props;=0A=
+	char				package_label[8];=0A=
+};=0A=
+=0A=
+enum dpll_type sit9531x_prop_dpll_type_get(struct sit9531x_dev *sitdev,=0A=
+					   u8 index);=0A=
+struct sit9531x_pin_props *sit9531x_pin_props_get(struct sit9531x_dev *sit=
dev,=0A=
+						  enum dpll_pin_direction dir,=0A=
+						  u8 index);=0A=
+void sit9531x_pin_props_put(struct sit9531x_pin_props *props);=0A=
+=0A=
+#endif /* _SIT9531X_PROP_H */=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
