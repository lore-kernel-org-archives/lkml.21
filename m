Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743866;
	b=18jGRz3KIANScBG5ZyeSrM3xuo+jDiM596d9uixB6mzShRWwag68l79nJpHOO1I5W3jz
	 axHnLY1vEKah5lg1PLNKfxLGcenBRsJ5PG9fcFQAndOlmLneGk3bViSSd2JPxVhwFCxQ6
	 fVr3AVBfcLHO7gNRjl/+U2ePvECBijLXIqduXUDIQbj5RsHd8hyFbkQxMJMUFa3RDUpmq
	 5pAIPjMAiyYOAK223qjM2gmvXsU59Kbbs8NQegILM0W09rcd7KQbA1/M7N7/ZPGMeSiKk
	 AYXDBjhgbsXbYLxxMmHCZrNPqweA0vtnWl+TOZrmLUwSb+QPJPLmHr9USID96COfJGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743866;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=Ux35vWmjGpsihGqdRJUXJf90xPcETrJhDl05o8fM2n8=;
	b=MpeOx9SO/At+QU3shdzg/JVwfauMpJxRzjRTvh2sXy/d5FEbNJMPCzXZIJLeS6HKTCVZ
	 2LCW0FpM5/fgQiifh3WwStrMt+t6Il17679+eou7mvjh4sWseA6V0QaxyU+f1+hiDS/WP
	 9DIaYViQ9uiswMpfnT1RiL5S9d0m7uerbEKQk+4gqjovz7mZWXbFC6NF1cw7zNAZ37K+r
	 ObqYfc+K46wX4e/9ksQRpfhOXZeXXbcElY0dOeZ9Vk7P17ACFhw9yFieWp3eg10LxVklv
	 x/jkN7RkTBQls0LZY4CpaOm/D3xUZ6xiUQ/8Qoc5lt0NWUKqIABaqteDii/9H+cQNKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NUp7hlZ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9648606A680;
	Tue,  8 Dec 2026 15:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9648606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NUp7hlZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796743865; x=1828279865;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=Ux35vWmjGpsihGqdRJUXJf90xPcETrJhDl05o8fM2n8=;
  b=NUp7hlZ+8qfxNqUoKz4iHp8B9ZuGg0DxAxeKIRLhqGd6DbNzdGzrEdnN
   WLa+H5k1PlZlgkWgtYA52wmIjiY16Z9we27Uahl2frS9BedDJWyxpWZHa
   Mg1Awu5/tYG+jldFNUOX2JPHm+7GikRkoxEVc1hlnjMAH8l/bSQBtkKsR
   haHTBzyFnuOcgsxSuBbxRQzY6a87Hw1QyBEDtblFg2FND7wSCa0BpimGu
   Sh95R5F8QuXtzU+xhwuk/ftsB2kUSl1GDA8Y5POQzBt7uQfew6sTss4vW
   xNgcU0D/+JXEO0TrI/zMLoS0ua2HXeM6HufNvLCCoaAfMmhRtccIiAPSb
   Q==;
X-CSE-ConnectionGUID: wAQLMnrcRC+yvdJXFR7weQ==
X-CSE-MsgGUID: G6P8xMTTTHeGwpX6ycd4gQ==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36236995"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:31:05 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:11159]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 4843b1f5-4622-4d82-84fe-e4bb7136f82b; Tue, 8 Dec 2026 15:31:05 +0000 (UTC)
X-Farcaster-Flow-ID: 4843b1f5-4622-4d82-84fe-e4bb7136f82b
Received: from EX19EXOUWA002.ant.amazon.com (10.250.64.216) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:31:04 +0000
Received: from EX19EXOUWB002.ant.amazon.com (10.250.64.247) by
 EX19EXOUWA002.ant.amazon.com (10.250.64.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:30:59 +0000
Received: from CY3PR08CU001.outbound.protection.outlook.com (10.250.64.168) by
 EX19EXOUWB002.ant.amazon.com (10.250.64.247) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 8 Dec 2026 15:30:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ew7wouTFvQSj/G8QQUt9S9ewlBkCr7+LVwJ8zQK1Y95r/9GPNFCXQDKpBzp/1jHuTPorgvABV0pfTrF3UQumiDDcaTbWioWJdJ9S9rXh9xIWMT60qHaLP2AXHqg4Y1y9pDZtsNaHQwU1rVJduNU9HRsc5rMl7IWBLUHEe2RlgvB8utUEovh8tr9UclCQ5fimrDNyFraf30yZAIZWgKfU+95DOGZezTzL41Q7YcKICpucC0QiquvLEHrO/T8FbrObKvnTJM1DmMEB154a6uFvZ3icD4grnaovzP8AS9qKQ2JZk/4zyG3ACziV3F6I47ruVJSr8VaEKyWaOjBlxco2xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ux35vWmjGpsihGqdRJUXJf90xPcETrJhDl05o8fM2n8=;
 b=OcoqYf655R7vaTW01HQfiuEWw4xUqXQgZJz21pWT3tDyT/PXslD5g9he8C25zy/I3kY6bI11AmuAkN/8IKOe57GNUYZDGJdJsiGohKpmefRm+8LQkRH4X9qUX37GJ4KRDIVvQX0PTJXsnnEy1yG98XaNeVemAtsXXoESPga+knkONkI8TJ5du2WeHjp5h93lA7BnQZeK+chkMxjsXuMDONdqzg9D2vhWOTMWN8TbcyVVr4UL4soS+YQqMAws//h/PsLwmVedu544SimD5o2wMYTzI3hY4ce5F2zqIJkfvGuL/hvkPVwg+x22MKeZ/Da//Io2uLn5lu0Uz64myGnjSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by CH3PR18MB6119.namprd18.prod.outlook.com (2603:10b6:610:1e1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:30:54 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:30:54 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra
	<manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>,
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching,
 and napi_consume_skb
Thread-Topic: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching,
 and napi_consume_skb
Thread-Index: AQHdhykdXylSIQlff02bRce9QdsjgQ==
Date: Tue, 8 Dec 2026 15:30:54 +0000
Message-ID: <DS4PR18MB988372BB549530CB652F507D50B7562@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <CAMnMt5a2GwYme9Qi7bd33WhupG5c_+Evjzd8+_q4Ta5Tm+6e2w@mail.gmail.com>
In-Reply-To: <CAMnMt5a2GwYme9Qi7bd33WhupG5c_+Evjzd8+_q4Ta5Tm+6e2w@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|CH3PR18MB6119:EE_
x-ms-office365-filtering-correlation-id: 9624bf17-6a43-4c24-ff3b-08df55403fd9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|921020|38070700021|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261021135927099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: PVO4QdTJA8SCBv9PTUgsOUwviuiT/DFMTpGBEGphfnqhtOzk8B0JvBpAUNTziFIhvraelblA+WXoJhTgf+Vles8l4AZAgydg0m1R84av+mnOle+gTqibBP/MaVUx7RtXP1xagAxfo4q0aq4sDSE75b8bYLe5SkqiaWfRbgIccjTIr90tcZmPDu4w03HcZIvObl2jotc0bUbV5WEBm7/OlDdArtiVM4XzccOHY2rVddd1Z1BKzs3HRN3DaE0xugz37JU7mrcDNlLhejYqB6vdY5B5CR2MsjSJXE31w0gaRP0s8dM4D3etusp7feTs0EgZWHraXRqjP6AOsHdJScYla8rWg66F6ZN84f6PcuYJSI8Uw05sx4vusO+5xDh2e0PIuI6Y9k2Yw4y+qYhWZuioKl34D5JHb3Cupsvo5UDO7i41HAQw6FmTPfeT6lmajXAN1dcBzy4phcx/vrRg6+ZJa58OvZRVLOzU+XovzOMAQcHQCTfMWvA88whu8fTmhuRalYayDojkxdNZKoGFoD0ayjmQQK4oHlACQfUI5Yube/9gJt1btwPF10P1yyHBLVzSAXHQP+dCs32N9eOqcgUeHHZunHloEvRZPomA5hjgmMWOBmwvWeJcqPxigQnleCG2w5uQdrAI2Yloo0IzsAkrjxENbDO7xkkiNsA9sXh3Dna7KNvQXuR4JOOOrj0Wxun6xBZvs+snjjz7pn1FFfAHKH8U9edapK4w/Ulmb1Ggx/vaY71bzN2D0PMseweFneuz
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RFhVcDRtQVdKcUlzOHJPaXBZaFhJcTZJVEpySnZXejhncmxpNWpoZW9oaE9X?=
 =?utf-8?B?WmRBMmxyc3NXdyswbVhVVExaRHNNWHJ2blNzZHZrdHVqVDVRQVVRTU03UkhJ?=
 =?utf-8?B?dDBUM0pPZDZNVm4zSGtSQ0s4VlFFQ2ZMcmZ6Und1ZzErMDJSb2Z1dmo2MHBD?=
 =?utf-8?B?bEhjamE3dmV6ZEYwWWVpRjN4UjB2cTJLeGh0b0ZrVXdqQTk4OUlzWEVlVnQz?=
 =?utf-8?B?TXRVWUxzbFQrUWg5ajNRcWh1S1o4L1BoT09Mb1AvZ1ZHYVduQ2dWZ2hKR2Mv?=
 =?utf-8?B?V0VFcGNtb0taY2F5VUY5ZXRSU2ZVenR0NlhiTGZsdytDT2MzWStpbXM1S3pI?=
 =?utf-8?B?YzlIMFRtWHhxWXJ2b2xWdFdjRDNDK2RXa2FLOG1ZcWFnR0ZLVTMrLzlvb0lU?=
 =?utf-8?B?SFFnTktvWUg2RTJiWk9WL1h2dUpPVVlDdUFoRTl4dnU4TjJ1SDB5NFF2c1Q3?=
 =?utf-8?B?dUhRUjU2M05XdlpBczdZaUl3ZHh5YjcraTFGcmhtT05nNmhzUVV6Qk15SFdR?=
 =?utf-8?B?QmRISVdSVkdoQUFOWGd3cVpqVE9YcDVScXdvWUNWVlVNU3BaOUxrVndUTDRQ?=
 =?utf-8?B?TEx6bVlsVzcybGUyWXNhQ0NDTjZtSEhJZUFhZ2RnNTFtY2J6aHVsYS96WGJX?=
 =?utf-8?B?cG8zWVVrc0NpbFpBKzgzZnlvdk0xRVZkSkxQQW5sRGU4UDhkQUhDWmFJd3Qy?=
 =?utf-8?B?d3VUcVBhWFNGYVp0R2d1d2RtcThkQVpJT0srWDh2U2wxM0xFMEFNcmFiRVli?=
 =?utf-8?B?M2lHVkRXWVI3MENwc21EOU5EWm1NR0ZqejkrYkcvRUxPU0o2YnVhYXRxWnRv?=
 =?utf-8?B?Y3ZSMHl0ZGxvVHQ2VVRGRHRINWM3c01zZXUwS3dVazhYSytxcnpTRmxjckJT?=
 =?utf-8?B?Q1RNa2M1RWpwSWU2c1RtWHpZUnhGRnBZR21TK1BsQ0h6S3dCc3NBR2lnbFZW?=
 =?utf-8?B?M21jRWZ6QUxRaDc4QlVzaktjTCtZQUZKL0Vrb0c1V0RVUTJIT1lJc05ZR3p4?=
 =?utf-8?B?R1dNZjhGWVFLWkRCOUNDNUJZQS93RWE5L29XSVVTalQ2eUd6NHo0QnR3ZCts?=
 =?utf-8?B?SXdaQWhFMU9tdFJzNlViTjU1cElHZWJMOUlQZ3UxaGUrY1YrZG5MckRicHQw?=
 =?utf-8?B?QXBpbExrdENpdGZhQWtCVHBnSDV0dEk1ekJydU9RNjEwL3laYUpOc3drWUJq?=
 =?utf-8?B?bHVLamRtbmRWajlhcThKNjl6eXp6dkVMeSttelZwdG5SSE5MVEFpQ0pZcS96?=
 =?utf-8?B?RzUrT0x3eE1PQ0FXbEpJRncwQnBwWFRKMVRVbk5BdmlMc0xjd0pYekdzNjd2?=
 =?utf-8?B?TzBBLzhtQkNscTI0U1o0ZjI2Q3lML1N4b3lJdnRjWnRXTXloNlU3MGtEYnVP?=
 =?utf-8?B?Q0N0YmFaRTk5RjNKelBKKzF1aitWMllIWGtDak9LRDBicnEwc0FDazdINjEw?=
 =?utf-8?B?ekRQS2tpd1V3YzAwRmplazNDNGYxRlJPVnJrTUdPYXF2YllHTEpUcmdGQnl3?=
 =?utf-8?B?QUVLMHVMYkxuQzZtN2dab1FvOHJSYWFiOVY1RUFxVWNlbmV1MDV3cVhDcitD?=
 =?utf-8?B?eXVhMFpucFBIdGIvaEZRWnByWUFIT3o0blhMeS9DdnpEVFcxYWR0Y2hxdDdy?=
 =?utf-8?B?NDBwRC9lZ1hmNlBKbFV6T0NMcHVkeWNFRjR5SCsxM1hQS0lCdjNBNlYydUFJ?=
 =?utf-8?B?VW5pMUVKK0piSnUzc0VTWkFDVmgvVXczVVAzcHRmTzZrdkVxWjFVQzU3U1F3?=
 =?utf-8?B?S0hCZjMyQ2dnajdFekNlNFlHVUw1VEFMSzZvckpIbnRMaS9KSkYwcUtRYlZj?=
 =?utf-8?B?K1JUbGxNZ01pbWlUWEJSU1RpbUYvRGtSdzJma0ZsaXZjdFdVek9FUXF1MXBX?=
 =?utf-8?B?Z3ZnMnRpdzlBcGR2VWZCcC9QMGZQVHR0d3B2cVAzdFVzZzUwNnN2QWV4R05W?=
 =?utf-8?B?Q0V0b0M3WmgvTkdkRmVGWDhZVXNUUGxOMTJaSFV6Vy9QYTVRWXZhd1lRMjdY?=
 =?utf-8?B?Ynd3RmJLRXVJb0F4dWM2bDdDODhpZzhIN2Y5VUJGUCsyQ2NBUUNBQ2ZZYTBo?=
 =?utf-8?B?ZEdzRmVnSlFEUG14Ty9DMnNjbW1CRU0vQ1VjVmNFQm9teXE4U29xRGRCK1N2?=
 =?utf-8?B?NDdHUEZselVaaGZib2NmbmIyQTM1RjJEQjBlN01wd0RDUGVjNTZFWDhIbkV6?=
 =?utf-8?B?b3grM3pVUDVKc2xTVG9rTDVDNkp5RkRZUWtwaERiaExjbXp3UGsvWHp0Qnor?=
 =?utf-8?B?U3pNZURTcEtiL3lXZGxmZlF4QTAzNjJDdHlWaWFXbEZFenNYQXd1cDZoK3lL?=
 =?utf-8?Q?oEydeHGe77tWZFI/0+?=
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
X-Exchange-RoutingPolicyChecked: P328VFmTW2JrfxHDPHBxEOSHAzBh2+lJG3wzDbI9n9GH74A6LMsnJIsatbS9eMpMEIFDaFGxdKnENe7rMWO0UV2zw7ey5hE3gaTYCxE4dWQg5ONn84X9EjWTYjL0GEDHdl2EEKGzdHVgXvQaUn7yCCUlquvWP/JgOjAWNU1Vf30lRk5ERLtyDHNwyRkt0Yi3Te7W/GPe/wGul/P4RUuHVyxBh7OiyBytF0fgKpKzP7QvPLOsPry7x4gK3S8tiw46eOpEz7YwvYSH/zL+5jSnEU0dQm7jsAuE9tF4JwXsRzDnoepnO2a+DXTbw2vqAVKymYpctW1cAsBpSctmCJ22WA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9624bf17-6a43-4c24-ff3b-08df55403fd9
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:30:54.7399
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j/odjHGg4Qm1PuMLCa8vOW5lmSZGIXKnk0z1T2cyZZ++SApBrGKziJ6YVpIlXr5/D6qi/fPAmXlqCfJXw39biQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR18MB6119
X-OriginatorOrg: amazon.com

IA0KPiANCj4gRnJvbSA0NTE0Y2M3ZjJiZmZkM2I3YjkzNjQ2Yzk1MDYzZDEwNzNjZWNlMzE5IE1v
biBTZXAgMTcgMDA6MDA6MDANCj4gMjAwMQ0KPiBGcm9tOiBIZXJtYW4gU2VtZW5vZmYgPEdlcm1h
bkFpemVrQHlhbmRleC5ydT4NCj4gRGF0ZTogU3VuLCA2IERlYyAyMDI2IDIyOjM3OjUxICswMzAw
DQo+IFN1YmplY3Q6IFtQQVRDSCB2MiAxLzZdIG5ldHhlbl9uaWM6IGFkZCBCUUwsIHhtaXRfbW9y
ZSBkb29yYmVsbCBiYXRjaGluZywNCj4gYW5kICBuYXBpX2NvbnN1bWVfc2tiDQo+IA0KPiBBZGQg
Qnl0ZSBRdWV1ZSBMaW1pdHMgKEJRTCkgYWNjb3VudGluZyBhbmQgbmV0ZGV2X3htaXRfbW9yZSgp
IGRvb3JiZWxsDQo+IGJhdGNoaW5nIG9uIHRoZSBUWCBwYXRoLCBjYWxsIHNrYl90eF90aW1lc3Rh
bXAoKSwgYW5kIHN3aXRjaCBUWCBjb21wbGV0aW9uDQo+IGZyZWVpbmcgZnJvbSBkZXZfa2ZyZWVf
c2tiX2FueSgpIHRvIG5hcGlfY29uc3VtZV9za2IoKSB3aXRoIHRoZSBOQVBJIHBvbGwNCj4gYnVk
Z2V0Lg0KPiANCj4gQWxzbyByZXNldCB0aGUgVFggcXVldWUgQlFMIHN0YXRlIGluIG5ldHhlbl9y
ZWxlYXNlX3R4X2J1ZmZlcnMoKSBhbmQgZW5zdXJlDQo+IHRoZSBkb29yYmVsbCBpcyBydW5nIHdo
ZW5ldmVyIGF2YWlsYWJsZSBUWCBkZXNjcmlwdG9ycyBkcm9wIHRvDQo+IFRYX1NUT1BfVEhSRVNI
IHNvIGEgc3RvcHBlZCBxdWV1ZSBkb2VzIG5vdCBsZWF2ZSBkZXNjcmlwdG9ycyBpbnZpc2libGUg
dG8NCj4gdGhlIGZpcm13YXJlLg0KPiANCj4gVGVzdGVkIG9uIEhQIE5DMzc1VCAoTmV0WGVuIE5Y
MzAzMSwgUENJZSA4MTowMC4wLCBldGgyLCAxMDAwTWIvcyBGdWxsKQ0KPiBhZ2FpbnN0IGFuIE9w
ZW5XcnQgMjQuMTAuNCAoYXJtdjV0ZWwsIExpbnV4IDYuNi4xMTApIHBlZXIgYXQgMTkyLjE2OC4x
MC4xOg0KPiANCj4gICBUZXN0IChldGgyIC0+IDE5Mi4xNjguMTAuMSkgICAgQmVmb3JlICAgICAg
ICAgICAgICAgQWZ0ZXINCj4gICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gLS0tLS0t
LS0tLS0tLS0tLS0tLS0gLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gICBwaW5nIC1jIDIwIC1pIDAu
MiBtaW4vYXZnL21heCAgMC4xNDgvMC4xNzUvMC4yMzMgbXMgMC4xNDAvMC4xNjEvMC4yNDINCj4g
bXMNCj4gICBwaW5nIG1kZXYgICAgICAgICAgICAgICAgICAgICAgMC4wMjMgbXMgICAgICAgICAg
ICAgMC4wMjAgbXMNCj4gICBpcGVyZjMgVFggMSBzdHJlYW0gKDEwcykgICAgICAgMzI5IE1icHMg
KDM4OSByZXRyKSAgMzIxIE1icHMgKDQwNSByZXRyKQ0KPiAgIGlwZXJmMyBSWCAxIHN0cmVhbSAt
UiAoMTBzKSAgICA0NzcgTWJwcyAoMCByZXRyKSAgICA0NzggTWJwcyAoMCByZXRyKQ0KPiAgIGlw
ZXJmMyBUWCA0IHN0cmVhbXMgLVAgNCAoMTBzKSAzNjMgTWJwcyAoNTEwIHJldHIpICAzNzIgTWJw
cyAoNDc1IHJldHIpDQo+IA0KPiBUaHJvdWdocHV0IGlzIENQVS1ib3VuZCBvbiB0aGUgYXJtdjV0
ZWwgT3BlbldydCBwZWVyOyBhdmVyYWdlIHBpbmcgUlRUDQo+IGltcHJvdmVkIGJ5IDguMCUgKDAu
MTc1IC0+IDAuMTYxIG1zKSBhbmQgNC1zdHJlYW0gVFggdGhyb3VnaHB1dCBpbXByb3ZlZA0KPiBi
eSAyLjUlICgzNjMgLT4gMzcyIE1icHMpIHdpdGggNi45JSBmZXdlciByZXRyYW5zbWl0cyAoNTEw
IC0+IDQ3NSkuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBIZXJtYW4gU2VtZW5vZmYgPEdlcm1hbkFp
emVrQHlhbmRleC5ydT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0
eGVuL25ldHhlbl9uaWMuaCAgICAgfCAgMiArLQ0KPiAgLi4uL25ldC9ldGhlcm5ldC9xbG9naWMv
bmV0eGVuL25ldHhlbl9uaWNfaW5pdC5jICAgIHwgMTMgKysrKysrKysrKystLQ0KPiAgLi4uL25l
dC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfbWFpbi5jICAgIHwgMTIgKysrKysr
KysrKy0tDQo+ICAzIGZpbGVzIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25z
KC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvcWxvZ2ljL25ldHhl
bi9uZXR4ZW5fbmljLmgNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25l
dHhlbl9uaWMuaA0KPiBpbmRleCAzZDM2ZDIzZGYwYzYuLmE4MTAwYmYxOTEwOCAxMDA2NDQNCj4g
LS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvcWxvZ2ljL25ldHhlbi9uZXR4ZW5fbmljLmgNCj4g
KysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvcWxvZ2ljL25ldHhlbi9uZXR4ZW5fbmljLmgNCj4g
QEAgLTE3NjIsNyArMTc2Miw3IEBAIHZvaWQgbmV0eGVuX25pY19jbGVhcl9zdGF0cyhzdHJ1Y3Qg
bmV0eGVuX2FkYXB0ZXINCj4gKmFkYXB0ZXIpOyAgdm9pZCBuZXR4ZW5fd2F0Y2hkb2dfdGFzayhz
dHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspOyAgdm9pZA0KPiBuZXR4ZW5fcG9zdF9yeF9idWZmZXJz
KHN0cnVjdCBuZXR4ZW5fYWRhcHRlciAqYWRhcHRlciwgdTMyIHJpbmdpZCwNCj4gICBzdHJ1Y3Qg
bnhfaG9zdF9yZHNfcmluZyAqcmRzX3JpbmcpOw0KPiAtaW50IG5ldHhlbl9wcm9jZXNzX2NtZF9y
aW5nKHN0cnVjdCBuZXR4ZW5fYWRhcHRlciAqYWRhcHRlcik7DQo+ICtpbnQgbmV0eGVuX3Byb2Nl
c3NfY21kX3Jpbmcoc3RydWN0IG5ldHhlbl9hZGFwdGVyICphZGFwdGVyLCBpbnQNCj4gK2J1ZGdl
dCk7DQo+ICBpbnQgbmV0eGVuX3Byb2Nlc3NfcmN2X3Jpbmcoc3RydWN0IG54X2hvc3Rfc2RzX3Jp
bmcgKnNkc19yaW5nLCBpbnQgbWF4KTsNCj4gDQo+ICB2b2lkIG5ldHhlbl9wM19mcmVlX21hY19s
aXN0KHN0cnVjdCBuZXR4ZW5fYWRhcHRlciAqYWRhcHRlcik7IGRpZmYgLS1naXQNCj4gYS9kcml2
ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfaW5pdC5jDQo+IGIvZHJp
dmVycy9uZXQvZXRoZXJuZXQvcWxvZ2ljL25ldHhlbi9uZXR4ZW5fbmljX2luaXQuYw0KPiBpbmRl
eCA4YmM0ZTJiNjk1NjkuLjFmNDkwYTJkNzVhNiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQv
ZXRoZXJuZXQvcWxvZ2ljL25ldHhlbi9uZXR4ZW5fbmljX2luaXQuYw0KPiArKysgYi9kcml2ZXJz
L25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfaW5pdC5jDQo+IEBAIC0xNDIs
NiArMTQyLDkgQEAgdm9pZCBuZXR4ZW5fcmVsZWFzZV90eF9idWZmZXJzKHN0cnVjdA0KPiBuZXR4
ZW5fYWRhcHRlciAqYWRhcHRlcikNCj4gICBjbWRfYnVmKys7DQo+ICAgfQ0KPiAgIHNwaW5fdW5s
b2NrX2JoKCZhZGFwdGVyLT50eF9jbGVhbl9sb2NrKTsNCj4gKw0KPiArIGlmICh0eF9yaW5nLT50
eHEpDQo+ICsgbmV0ZGV2X3R4X3Jlc2V0X3F1ZXVlKHR4X3JpbmctPnR4cSk7DQo+ICB9DQo+IA0K
PiAgdm9pZCBuZXR4ZW5fZnJlZV9zd19yZXNvdXJjZXMoc3RydWN0IG5ldHhlbl9hZGFwdGVyICph
ZGFwdGVyKSBAQCAtDQo+IDE3MzAsMTAgKzE3MzMsMTEgQEAgbmV0eGVuX3Byb2Nlc3NfcmN2X3Jp
bmcoc3RydWN0IG54X2hvc3Rfc2RzX3JpbmcNCj4gKnNkc19yaW5nLCBpbnQgbWF4KSAgfQ0KPiAN
Cj4gIC8qIFByb2Nlc3MgQ29tbWFuZCBzdGF0dXMgcmluZyAqLw0KPiAtaW50IG5ldHhlbl9wcm9j
ZXNzX2NtZF9yaW5nKHN0cnVjdCBuZXR4ZW5fYWRhcHRlciAqYWRhcHRlcikNCj4gK2ludCBuZXR4
ZW5fcHJvY2Vzc19jbWRfcmluZyhzdHJ1Y3QgbmV0eGVuX2FkYXB0ZXIgKmFkYXB0ZXIsIGludCBi
dWRnZXQpDQo+ICB7DQo+ICAgdTMyIHN3X2NvbnN1bWVyLCBod19jb25zdW1lcjsNCj4gICBpbnQg
Y291bnQgPSAwLCBpOw0KPiArIHVuc2lnbmVkIGludCBkb25lX3BrdHMgPSAwLCBkb25lX2J5dGVz
ID0gMDsNCj4gICBzdHJ1Y3QgbmV0eGVuX2NtZF9idWZmZXIgKmJ1ZmZlcjsNCj4gICBzdHJ1Y3Qg
cGNpX2RldiAqcGRldiA9IGFkYXB0ZXItPnBkZXY7DQo+ICAgc3RydWN0IG5ldF9kZXZpY2UgKm5l
dGRldiA9IGFkYXB0ZXItPm5ldGRldjsgQEAgLTE3NjIsNyArMTc2Niw5IEBAIGludA0KPiBuZXR4
ZW5fcHJvY2Vzc19jbWRfcmluZyhzdHJ1Y3QgbmV0eGVuX2FkYXB0ZXIgKmFkYXB0ZXIpDQo+ICAg
fQ0KPiANCj4gICBhZGFwdGVyLT5zdGF0cy54bWl0ZmluaXNoZWQrKzsNCj4gLSBkZXZfa2ZyZWVf
c2tiX2FueShidWZmZXItPnNrYik7DQo+ICsgZG9uZV9wa3RzKys7DQo+ICsgZG9uZV9ieXRlcyAr
PSBidWZmZXItPnNrYi0+bGVuOw0KPiArIG5hcGlfY29uc3VtZV9za2IoYnVmZmVyLT5za2IsIGJ1
ZGdldCk7DQo+ICAgYnVmZmVyLT5za2IgPSBOVUxMOw0KPiAgIH0NCj4gDQo+IEBAIC0xNzcxLDYg
KzE3NzcsOSBAQCBpbnQgbmV0eGVuX3Byb2Nlc3NfY21kX3Jpbmcoc3RydWN0DQo+IG5ldHhlbl9h
ZGFwdGVyICphZGFwdGVyKQ0KPiAgIGJyZWFrOw0KPiAgIH0NCj4gDQo+ICsgaWYgKGRvbmVfcGt0
cykNCj4gKyBuZXRkZXZfdHhfY29tcGxldGVkX3F1ZXVlKHR4X3JpbmctPnR4cSwgZG9uZV9wa3Rz
LCBkb25lX2J5dGVzKTsNCj4gKw0KPiAgIHR4X3JpbmctPnN3X2NvbnN1bWVyID0gc3dfY29uc3Vt
ZXI7DQo+IA0KPiAgIGlmIChjb3VudCAmJiBuZXRpZl9ydW5uaW5nKG5ldGRldikpIHsNCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Fsb2dpYy9uZXR4ZW4vbmV0eGVuX25pY19t
YWluLmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNf
bWFpbi5jDQo+IGluZGV4IDY3ZDliZjY5ZjhmMi4uMDNlMjBiMGRlZmQ0IDEwMDY0NA0KPiAtLS0g
YS9kcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfbWFpbi5jDQo+
ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Fsb2dpYy9uZXR4ZW4vbmV0eGVuX25pY19tYWlu
LmMNCj4gQEAgLTIxMTUsNyArMjExNSwxNSBAQCBuZXR4ZW5fbmljX3htaXRfZnJhbWUoc3RydWN0
IHNrX2J1ZmYgKnNrYiwNCj4gc3RydWN0IG5ldF9kZXZpY2UgKm5ldGRldikNCj4gICBhZGFwdGVy
LT5zdGF0cy50eGJ5dGVzICs9IHNrYi0+bGVuOw0KPiAgIGFkYXB0ZXItPnN0YXRzLnhtaXRjYWxs
ZWQrKzsNCj4gDQo+IC0gbmV0eGVuX25pY191cGRhdGVfY21kX3Byb2R1Y2VyKGFkYXB0ZXIsIHR4
X3JpbmcpOw0KPiArIHNrYl90eF90aW1lc3RhbXAoc2tiKTsNCj4gKyAvKg0KPiArICogQlFMIHBs
dXMgbmV0ZGV2X3htaXRfbW9yZSgpIGtlZXAgYSBidXJzdCBvZiBza2JzIHRvIGEgc2luZ2xlDQo+
ICsgKiBkb29yYmVsbC4gQWx3YXlzIGtpY2sgd2hlbiB0aGUgcmluZyBpcyBjbG9zZSB0byBmdWxs
IHNvIGENCj4gKyAqIHN0b3BwZWQgcXVldWUgY2Fubm90IHNpdCBvbiBkZXNjcmlwdG9ycyB0aGUg
ZmlybXdhcmUgaGFzIG5vdCBzZWVuLg0KPiArICovDQo+ICsgaWYgKF9fbmV0ZGV2X3R4X3NlbnRf
cXVldWUodHhfcmluZy0+dHhxLCBza2ItPmxlbiwgbmV0ZGV2X3htaXRfbW9yZSgpKSB8fA0KPiAr
ICAgIG5ldHhlbl90eF9hdmFpbCh0eF9yaW5nKSA8PSBUWF9TVE9QX1RIUkVTSCkNCj4gKyBuZXR4
ZW5fbmljX3VwZGF0ZV9jbWRfcHJvZHVjZXIoYWRhcHRlciwgdHhfcmluZyk7DQo+IA0KPiAgIHJl
dHVybiBORVRERVZfVFhfT0s7DQo+IA0KPiBAQCAtMjM0Myw3ICsyMzUxLDcgQEAgc3RhdGljIGlu
dCBuZXR4ZW5fbmljX3BvbGwoc3RydWN0IG5hcGlfc3RydWN0ICpuYXBpLA0KPiBpbnQgYnVkZ2V0
KQ0KPiAgIGludCB0eF9jb21wbGV0ZTsNCj4gICBpbnQgd29ya19kb25lOw0KPiANCj4gLSB0eF9j
b21wbGV0ZSA9IG5ldHhlbl9wcm9jZXNzX2NtZF9yaW5nKGFkYXB0ZXIpOw0KPiArIHR4X2NvbXBs
ZXRlID0gbmV0eGVuX3Byb2Nlc3NfY21kX3JpbmcoYWRhcHRlciwgYnVkZ2V0KTsNCj4gDQo+ICAg
d29ya19kb25lID0gbmV0eGVuX3Byb2Nlc3NfcmN2X3Jpbmcoc2RzX3JpbmcsIGJ1ZGdldCk7DQo+
IA0KUmV2aWV3ZWQtYnkgU2FlZWQgQnNoYXJhIDxzYWVlZGJAYW1hem9uLmNvbT4NCg0K
