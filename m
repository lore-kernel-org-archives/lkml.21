Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266186;
	b=T4sUiOxVLx+V5VfffJJFe9ZGjuitE6IafbAMkYjRa316983MBxN+g+IN4W8SfgM46DTz
	 D8011Txmd1+a20Yn74HqjHjqymiOrJ6sR9NNqwM2T5aZZuH8wndL6tJg0n/N5UQbARwtw
	 YaAhWRJyRduFZ62V7UpZVorZ1kXsgzQfZZG2GkGQ7RcXtCQpy2tM7DWmmIj9gQVeW/Q6f
	 GE/aB0+vnUqJtf+kN5Oo8vo4q9J/Xmbayvpar+5IwCU+0G5ZAQQgz80bPSc3KzxMXEQuR
	 xkHnSrY5XPsvYRAGv0GMR7zqg9H+Onp/4RNty9eaBg8DELPZ6pEsKlOBOoCvQSw+cig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=xZ5IASRULVgZuhQ9j/lPjNBv5nSp/IY1Y9ZeZ6WDC7M=;
	b=gRIaYUoLHTMQ0vyHPWShXrgD+go9CnPbYMBgiZd0M8auQisHdTsAKbuPe3aYiSjDgJ2m
	 P2Cleh7yF+Cg0Cpa5djyXjcJc1pNk5KeZj59Nvwr+04Mb/oMTMtVVjIByZyws4YegWKmu
	 WJMEtaRDgugTwN0iqDJ8eeIGYXK1jqq1R5gIusMBtr7ktJe+tazj8Ht73r0vYMJWWeM7c
	 j2QBAUdEoN7ofLU2nPKmJp0fJGes7ui+FMh/gry0bUYt275P4E0pl1jYDf9s3SjCqeSvj
	 vC0zqJM918E4Rk9yEaikkxw/85LnE9rYDWXaxIvOSV8ys5LCx8poUoguFfyj4JVb2XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWVdyOyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12A6606A69B;
	Mon, 14 Dec 2026 16:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12A6606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWVdyOyB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797266186; x=1828802186;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xZ5IASRULVgZuhQ9j/lPjNBv5nSp/IY1Y9ZeZ6WDC7M=;
  b=iWVdyOyBhMZVNG3QyGhH6FAKnq90frBKT0uV7ajKpXjapTyultq7xnof
   iOPeRnR+V0vF7soLNdwXzHrVNxHSpLxJrke7aNyztxQ7l2T6qA0mhE8MA
   Zr80Bo5+ZZb3XWh+p8mhbRep2Iyydv/P66mAQ+QG1hyQKExUaa0Racsti
   TGirggLLS4/v/5aislWYCHpS8pdMFCtfhegC6WgWq/2CAyjQ4IH67usDR
   Nw4wpbbA8IpprBCvMvl8BUoamv4KgLKk5K09ibwh7QfcJ9INpr5t76iam
   9zNTH8MbxKAh0U/nICmRCiGqktGC4DjUpjR3H6aSaMBuzuyE7mTBqisrW
   g==;
X-CSE-ConnectionGUID: ctJ0E5BMQDSSIhD2p1xJag==
X-CSE-MsgGUID: RsFP1b/6R/2KkiDMD4RmXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6212629"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6212629"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:36:25 -0800
X-CSE-ConnectionGUID: XhOfijSaS4atgTpAeyUMBg==
X-CSE-MsgGUID: jrAEY4ahQhqvzzY1SFdE3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18426035"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:36:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:36:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 08:36:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.42)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:36:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C7ZKWV0NN4Gs849qMJo9DxYsmWGNutiyWdn08AeqosDmvWt53fsXLDaanyHe7guK/8kvHI/z1oD7E9p4TSv8NF9LtGFCNw1fqmbIlDETLrHJGxThP/32rWS47d65d3krw61zKAGgSH0lBfa1ej5X0D7H5t4RQJeiwX/d+jOhmCVs5gijFH2spAoRkzvQQC/6KyDC+90hRjxxuyc51T3h6LhJSKecyqmqxtqHQXkHHWaIhJYlIU+mWmAzMGR3GtiW2Z11MoyTWDKX608a1OvkN3AxdTj8DApwHSrKMrDHoE8UZ2JC32X4vp4Pz4tijdqhmrvN1K60kJsPQz7ADzxMTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZ5IASRULVgZuhQ9j/lPjNBv5nSp/IY1Y9ZeZ6WDC7M=;
 b=CxBxlfsPAVSz4KgM0mxlLU0n1Xfc6GF6SaPoJD++DHHb61ayLKiEJvrBeAT4oYPiuDMJ3WqPoGQAdneWvHFubxzhzN5pd9pVjYVun8PYAiDVv1vgVcMJYHJgpKEujiSEzeaK+f3ZJ29V2mJgwrjNIjnBmEcJohyUvmYfXYIJlthsyMhlS5lefwGe4smZzpHjuuTcW1+h/MCWbvWzanmifEBHj+u6PSaXzQt+O7iXqad520pJWU8DLLe8MtrUjinuhLiBd/mnXp6BCPx02on2JFBx2x+zr5yF/boX236hIK+bNlJclRHSoJLvfHj2f7EMkNWJGew8pvBlirWD6aTzsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV8PR11MB8772.namprd11.prod.outlook.com (2603:10b6:408:200::7)
 by PH0PR11MB4872.namprd11.prod.outlook.com (2603:10b6:510:32::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 16:36:21 +0000
Received: from LV8PR11MB8772.namprd11.prod.outlook.com
 ([fe80::740b:7346:a425:9487]) by LV8PR11MB8772.namprd11.prod.outlook.com
 ([fe80::740b:7346:a425:9487%4]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 16:36:20 +0000
From: "Looi, Hong Aun" <hong.aun.looi@intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>, "Thomas
 Gleixner" <tglx@kernel.org>, "Zage, David" <david.zage@intel.com>, "Hall,
 Christopher S" <christopher.s.hall@intel.com>, "Tan, Khai Wen"
	<khai.wen.tan@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "Voon, Weifeng" <weifeng.voon@intel.com>,
	KhaiWenTan <khai.wen.tan@linux.intel.com>
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Thread-Topic: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Thread-Index: AQHdgjzCDLK5SLE+6ESz1/IbVnkk0rdLKloAgAYe24CAABo1gIALV1Ye
Date: Mon, 14 Dec 2026 16:36:20 +0000
Message-ID: <LV8PR11MB87721B25FCD4A75600ACF12CBE502@LV8PR11MB8772.namprd11.prod.outlook.com>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <axFPAHmejQCRPzcu@ashevche-desk.local>
 <LVWPR11MB988355BF56204AA2B432DBFB88572@LVWPR11MB9883.namprd11.prod.outlook.com>
 <axaHWzcilGqAK-V-@ashevche-desk.local>
In-Reply-To: <axaHWzcilGqAK-V-@ashevche-desk.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV8PR11MB8772:EE_|PH0PR11MB4872:EE_
x-ms-office365-filtering-correlation-id: 1c7763d4-6865-40b1-bd0f-08df5a006205
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261021121427099003|261009223027099003|261022105027099003|3023799007|38070700021|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: tTcSbOpCsUCzQvvFX4bHER41PnMQSuwHM+RlkSTAVYA7xDZ0fBLhjO/AHLOM+ldMdUosvQ6GNxGkFo3cR9qsuRATU9cl2OEZWJju1h8IptUu6g4+JGhQBdfzma3wKC4ib66nSrI0VvrhxnBo2u3YC8BkQmDSmzsrTQjDrEwJyJB1wGDP6IEr5jXV7HbodjEQIXDlF+gMsfs3a/y+Jzszhx111IF0ny3oBAy9hmX8djIHc9vIGdS5e+cc1saDEkWIPO/WjHAGk+cgei2hyBdHtWoHfMdqZqvYYpxkwHgs776TgQfoCEv2VmT5qhlSoM2eBwq9waMPPEtbdeajnW+g4WmE8lJnfXk8jVO2vdNC5GtvSF2cBP/Sj0xFxLvwR3T6bZCRi8HuNPhI7madhrf7UhoAEFeq8qpvhcvO42DK0rVG5iuxpR+vjPVH5vHahlzVX7f90CShM1tPwXAwOqb9BAbw1IAxB54zqOTWIjM7Z9QcK1vfw7O4oLfJ1WT7ZbPIAPt1IpW66zZkInTTnvEL3k1DNiJV574QAyvFF/X5PuLlZ14SNng/czh4ARxZye8jdFjaIhrNsaH9L2uy3pzHb3RhNEUtHMjzJVirQSrlhUDHTg75/fyNnmdxdr0LkTeQkP+x3e0gGSApkosgsZ1ab40EJI32W9IqsD55EM8koUTzFTzyr8qTaPfPCTOVPvAcOIblmpEVzq6DAFhMHl4kHCRI0mue18bHEs/ISSkEhfc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR11MB8772.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(3023799007)(38070700021)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?v48tSyjJIJd+SU0ltJ+hPjGe+qiZD9G6yB5pqL5U0OPizsbly6pwNDdnU7?=
 =?iso-8859-1?Q?lbqXBMaUrjX7jE3VPjC/5z/KTeraEsx3soY4g+JcvL5Ft3uhVtKW3wVB9U?=
 =?iso-8859-1?Q?BH1G4alKfXOR6MQMZVXnizERr5eURpn9jUhCXz6berFyT7BQv8hh1JAUoD?=
 =?iso-8859-1?Q?kJgLsh4WahFtzGIHB1mrH5kzA9YsE+o7GXYm6hsFX062GpcTMrc6Fd/mDo?=
 =?iso-8859-1?Q?LG+bb+hTkqipzHYKhm2r4XJ0ao7rRHsuxmYKl7TG9/OCDc4kxBjv1s78CL?=
 =?iso-8859-1?Q?w8PXve+rviWFPR5r8YY1Emk726pTnbYx6BDdsSyh7HNEF7mES46BGQqJay?=
 =?iso-8859-1?Q?4QSvXpELYpkuv+dELQseFEcYxDZt98zb326VhJxr6xngLOh8Ub/wDnfM43?=
 =?iso-8859-1?Q?NirbuP1lfM8z7oBfGh2vrFcNi3bB52mtqz0XB6SzYLit6b+4izajkB/RYC?=
 =?iso-8859-1?Q?jtpi81f9S/4M+BVbaxwYxrByLu1VqEn7yFZKtv8imcEg9x6GJFAqJWOtdx?=
 =?iso-8859-1?Q?eCedV63/sXalosaApjXNV6ZzegbBJlrEnfiGf915q4CuPt1rGqB6UOiEyB?=
 =?iso-8859-1?Q?Af65qgAyOYIz3Iza2aJOT+Eh9/Dl/unEHElK1TKFoMXneDQxOJIquNgL9Y?=
 =?iso-8859-1?Q?8p6tbC+Ayn2r14rhafmBAY6NcUjDHXUqs0V3vmO1XB7sLcKnrdbXK9Sj8y?=
 =?iso-8859-1?Q?QdnKaXXL7l8mLUKs3W2sC6kxob9R3yFwhdrjztAmCCsz5Z7iv0WW1uK89B?=
 =?iso-8859-1?Q?E3xel79th8apJe5jiUGt4MNA86SxKqHQpqRyzroTbOVNyD/BS7hs5tT4id?=
 =?iso-8859-1?Q?uAYHrgokxtvXyuAH3HKjIwNHVByvMhiG/6hvb24XGgNaZzjabMO/X+smzX?=
 =?iso-8859-1?Q?7S07guYwTB4eECJpvpw4eYiR8WyGE4RyVH7HJxdFXBc98xYRKvGc1+A77Q?=
 =?iso-8859-1?Q?gx1UqF0DhF7icnc9nU++KF2UBM4j6hY/LomFPBUGiGT9G7WHJSUPr9m7vH?=
 =?iso-8859-1?Q?zcBUcn2FusVCCS2cySm2e3fh7vQAkEsUc7ybtPyJS1pIkQ3x8OOrsfb7+j?=
 =?iso-8859-1?Q?5bX/lsF1sP/XaXMKwzlW+/OZOnOHiJ7Jb3z4hlFHqnho4ssRDqDUPZpmuT?=
 =?iso-8859-1?Q?fIeeuGGfwQPs9KduDVIErN+97s7uTJJirGSIPcUR8GWNPOyDu75z2eh6v+?=
 =?iso-8859-1?Q?HklPcU5uVXH/Q9LCie1txmituAAcnqSzutLAv2mY+5pn2oal92b+eh6/OW?=
 =?iso-8859-1?Q?66AhI7vPHM+eUIoipI17CvEuD3MMt/tjqdh3BQh4njOLhghQaSX93p/4vm?=
 =?iso-8859-1?Q?V1sMi4eQHZXDMFlXizuulJpgeX4j6gYVHzEj6j0RS1qYrRQLJ4q5cHGydZ?=
 =?iso-8859-1?Q?AqGFjysBl1+XChi8UcdOdTL00saB/HM2moQ/LEA3XVg0dljZVRMsBYUoxz?=
 =?iso-8859-1?Q?zuYO1OO+QFB+Q6GJtKWVsf0ADOVgafClBwEYYj6kEHsvUmjwcJQwuAWCYO?=
 =?iso-8859-1?Q?JL+U3KnkzKoAAfO2ac8iS0aB0p6PC6TQsfESwm83+jIdZ55TyBe0hYLXja?=
 =?iso-8859-1?Q?99ZwMrWwXecNXysg5ub2jqUB6xRjtHOZNRS5nHWnGxcx0icEiM6/asu889?=
 =?iso-8859-1?Q?7lX7LykdLnEPP/bxP7P6muFsn+JZ62d3Y5eykzzZQNOLvwzIp1Lg1weQLy?=
 =?iso-8859-1?Q?juPrlBjbF2/L22QWV0ufn1y4dZwnCMloRFp35SWBerL2/KywsXwHVcqlVi?=
 =?iso-8859-1?Q?i5HWaBi+fiatM5q7LljLM8XH/moccCggk/a/82bhNgh/JXqpKqslA25CoG?=
 =?iso-8859-1?Q?LGE+fCIoIgkO+MA7mcieXlLTRsardOs=3D?=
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
X-Exchange-RoutingPolicyChecked: eva3uiUldym9cq9ueEnXKaC+Y0IZLrqYVmBiXcvFKXKIQDSGA5UAWICxVR5z2L/ic8qgzeMpVI8BOiip0g42uk3s0vBaJ2khcJZgebQJOonvXFvC2toy1nQwyU8z7R/wVk5D8+dnzxNFCcHK2Tvonik9UjpFVtSfMNu69uyQDLJQo1eGvNF7e8rqlHQKjvqIPTP1bn2LtLUpWQqPGnrmcWwDFyhltOe2xPIf9MBRq5RqsC/JKYympRRw3ChjxO5bH1ykLpRl9pP9pbergvPBdD/heUWtHgoHliJlwgwoEIyhPbSdcZish42zs4Hlghr5MVphnwJAmLEDNwXUKGOmgw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8772.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c7763d4-6865-40b1-bd0f-08df5a006205
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:36:20.0882
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oYhFx5+o4hfF5M6o4m6R81ZheSpC51i8rfdjuqap1ccp6rlRXhOhDCmtSBRRUaMPwNRom3VuBNE8oUI1he/nJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4872
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 06:16:00PM +0800, Andy Shevchenko wrote:=0A=
> On Mon, Dec 07, 2026 at 08:42:07AM +0000, Voon, Weifeng wrote:=0A=
> > On Thu, Dec 03, 2026 at 01:21:54AM +0800, KhaiWenTan wrote:=0A=
> > > Intel Timed I/O (TIO) pins can either generate output edges at a=0A=
> > > programmed time or capture input edges, both timestamped in the ART=
=0A=
> > > clock domain. The existing pps_gen_tio driver supports generation onl=
y.=0A=
> > > This series adds capture support as a PPS client, so an external PPS=
=0A=
> > > signal on a TIO pin can be used as a regular /dev/ppsN source.=0A=
> > >=0A=
> > > Patches 1-2 prepare the existing generator code:=0A=
> > >=0A=
> > >  - Patch 1 serializes the PPS generator sysfs callbacks with source=
=0A=
> > >    removal using the existing info lock, rejects opens and reports a=
=0A=
> > >    hangup after removal, and cleans up when cdev_device_add() fails.=
=0A=
> > >=0A=
> > >  - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocke=
d=0A=
> > >    section, since the timer callback takes the same lock, and seriali=
zes=0A=
> > >    enable, disable and removal with a mutex.=0A=
> > >=0A=
> > > Patch 3 moves ACPI enumeration and register ownership into a new=0A=
> > > shared pps_tio platform driver. It creates "generator" and "client"=
=0A=
> > > auxiliary devices, and pps_gen_tio becomes an auxiliary driver. The=
=0A=
> > > platform driver name and the generator's user-visible behavior are=0A=
> > > unchanged. A new driver_manages_enabled flag in struct=0A=
> > > pps_gen_source_info lets the driver own the enabled state so the=0A=
> > > generator core cannot overwrite an asynchronous missed-pulse failure.=
=0A=
> > >=0A=
> > > Patch 4 adds the pps_tio_client driver. It registers a PPS source per=
=0A=
> > > TIO device, polls the latched timestamp and event counter, converts=
=0A=
> > > the ART timestamp to system time with get_device_system_crosststamp()=
=0A=
> > > and reports the edge as a PPS assert or clear event. Capture is=0A=
> > > disabled by default and is controlled per device through two new sysf=
s=0A=
> > > attributes, capture_enable and capture_edge, documented in=0A=
> > > Documentation/ABI/testing/sysfs-platform-intel-tio and in=0A=
> > > Documentation/driver-api/pps.rst.=0A=
> > >=0A=
> > > Generation and capture are mutually exclusive on a pin. Enabling one=
=0A=
> > > while the other is active fails with -EBUSY. The hardware retains onl=
y=0A=
> > > the most recent captured edge, so edges arriving between polls are=0A=
> > > lost; the driver warns when the event counter shows this has happened=
.=0A=
> >=0A=
> > We need some synchronisation between teems internally, please hold on o=
n this=0A=
> > series.=0A=
>=0A=
> We have synced internally and are now aligned.=0A=
> The conflict arose because there was an internal review of patches target=
ing=0A=
> the same TIO IP. Those internal patches cover the TIO generator, while th=
is=0A=
> series adds support for TIO input. The two series address different aspec=
ts=0A=
> of the TIO IP. Going forward, I will be the primary point of contact for=
=0A=
> driving TIO support upstream.  Hence, we can continue this series.=0A=
>=0A=
> Confirmed from my side.=0A=
> Thanks for clarification!=0A=
>=0A=
> --=0A=
> With Best Regards,=0A=
> Andy Shevchenko=0A=
=0A=
Hi Rodolfo,=0A=
=0A=
I'm following up for Weifeng on this four-patch series. Could you=0A=
review the series and let us know if you'd like any changes?=0A=
=0A=
In particular, does the approach in patch 3 look right to you:=0A=
having a shared parent driver own the TIO registers used by both=0A=
the generator and capture drivers?=0A=
=0A=
Thanks,=0A=
Hong Aun=
