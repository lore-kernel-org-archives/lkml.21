Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235591;
	b=24zfMMdyDHntMqF7LwGy5zmjCoONjmzE9P6mEk8dZy9JhHA65a6h/YE1bh8iMOu1/2tF
	 qYG1M+vvBtu4AmhEJRK9HCt07uWzXZq1mVVJ+kri4D2HrEWEwdYTs+P65kEgfHF+pqS3t
	 iw5olvx5X/ALTIHNWmTBivHOyzGGuxIwNCLlpZFq08KI8itxIUAXZ62FXRaed/We6/I7/
	 Sn69kPrvEuEsgTZo8fBmbJ4mxXQ1zopAqD2a9qBLLAOjCG6XXUVivH/VNC2gRDgZhuLk/
	 e9LobDlC+LVTYcfcxXy/lBYKR9YkvzoCBuTTActEIaxuJk60yGhVgi7vbols06TafQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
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
	bh=eT+ORsw56VcsvF8IgZ/R5eHhEjhB8P3AJuHWVFPVy3E=;
	b=DN4iW2f7U89O2R+P1JWvoU8lqPdYfdEnQBIyozfrmOVJLUcdVFFJJRHMXEmjQL4U0GOu
	 CuOTeMj7PKWFtRP/oSQTt3+9tCRr7Z7fvYWJlqP90fl5FN8pe24TJ5AwoSNYoXGqno4Qq
	 YBYRzQ8p1FMazsl0sH+b//pZT1qz24BqrvYrtrAvElivuMWPO2vPCSRXXhKGwyUmA3liR
	 iWvaspyEPhJZUtT1vrnprNh6lr2aiXmzS3TWuY0pIXsLhpTbkxa7F7pCuK8KCUgdEpht2
	 M+zT4MOlUZNsn47067nhZTqEr9s/bhkhVVUGhshmtSnOIw4ilA6wyaE8cGNmFFsgI0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mQ8ziBQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E151606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E151606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mQ8ziBQW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797235591; x=1828771591;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=eT+ORsw56VcsvF8IgZ/R5eHhEjhB8P3AJuHWVFPVy3E=;
  b=mQ8ziBQW6UQWyxCuKbwaDwfksjbVboQZh/442j0Xyg1UM3kf9aHlJ4Uq
   D9Ztn/gMeX2xycZyYcBdHa8dwHgH35tqepdrivUIVx0116Zkzm1W6Da8G
   eyeowJLVeP9izTGGlfzx2DVvr4vaSUcYOFnjNt06gOzmxaVn6e8kZfMiJ
   1ZjTePQyo+00oICOOsYaJA+aIn1xLoFVzdjWj8m8Anzzd0551xJ5BR1KJ
   7F5mSIuogD38xvADznTlQshnIg9fOtOTK82libknxGa8eZHCUpz1hbsnr
   dmb5cFsHa8AD2GebqHTBZxYkAvx5qhsqw2vhf/ep3108DoLPnLNS2HmPL
   Q==;
X-CSE-ConnectionGUID: enwXl/f4Q9aAB6KDf+5M3w==
X-CSE-MsgGUID: wTTsPiCoTiqTcr19WaGfag==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6247960"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6247960"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:06:30 -0800
X-CSE-ConnectionGUID: +OpG9+jTSRKepy7gS41ceg==
X-CSE-MsgGUID: YZy9rW9LSl2AShYi4WhVkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16581283"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:06:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 00:06:29 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 00:06:29 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.8) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 14 Dec 2026 00:06:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nMBpMlFZmf2qkpYt9JZY1VRClyWKm0eehYvcEQC51vNEhB729L88EUoveRR2rVmzhXUSbcpgvjitwUkMHDy2Si3Dq+y2ibonykIPYaNyEGFJcxXO9PwUUxR2LIw74iYexnxlsyG9+drU2PfUvaJ58CVJiknm8HON3c1vwS0QRe6mWCQE1Q3cLAKQD1Mgdf/AIkw6imcY7qey+7l8ey4B12Kd4Rm77jLZvNv0NvhssSDY+i3q98ShUAxcz/OT6PWl4Qo4MSAO3Dp+nJoRbEMV5x9KGDKauUF0nWe//yzYEzIYojKBWhKMaru1NfgXiX9czboKJg81f+Legu+W1VvgAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eT+ORsw56VcsvF8IgZ/R5eHhEjhB8P3AJuHWVFPVy3E=;
 b=ysaNYTPJi4O2WHSl1BNUCNEgrrTaqg51b9VdAV74O3l6olZOycI+3/4KqNpnRNZp4TUPc3xuexmoL67km9smfMyAC7tq90NnhA8Uot2X4H6iWkC9U1xuLgEYUyorbRYejuzFgPbGHxYyCDmgGfrDLLmi9Vf9YuD1Pd7+ZQzkUSOPhLjosG7dUq5goOhIoyXIAz7N4XDgFh9peHTaOfGmeBYTg5UghC9qJFmbcqb+G+DdGbn9wZqioG3R+7shOLb6PET3i9bLi0gWW0rPNMrBK68eTsM8SNgVe+9MmU73QajFX2pdjWEiV/NWrcyjhOwDzcw6bD/usfKFkd7csJdk9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by DM3PPF9C026D2C1.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f3e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 08:06:21 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08%8]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:06:21 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Arnd Bergmann <arnd@arndb.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Adin, Menachem" <menachem.adin@intel.com>,
	Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>, Karol Wachowski
	<karol.wachowski@linux.intel.com>, Reuven Abliyev <reuvenab@gmail.com>
Subject: RE: [PATCH char-misc-next v4 0/4] issei: runtime power management,
 dma and in-kernel interface
Thread-Topic: [PATCH char-misc-next v4 0/4] issei: runtime power management,
 dma and in-kernel interface
Thread-Index: AQHdgnuEMmeM3h72X0ujCpqCjn1UIrdbBopAgAAERoCAATQJgA==
Date: Mon, 14 Dec 2026 08:06:21 +0000
Message-ID: <SJ5PPF16CC3A048AD3113731BE2D6ACCC99ED502@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
 <IA3PR11MB906210B4D1EEECAB42E50E34ED512@IA3PR11MB9062.namprd11.prod.outlook.com>
 <2026121359-steadying-hush-0a38@gregkh>
In-Reply-To: <2026121359-steadying-hush-0a38@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|DM3PPF9C026D2C1:EE_
x-ms-office365-filtering-correlation-id: 1aa19ee9-dbd9-49e3-4725-08df59b923e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|38070700021|22082099003|10067099003|261021135927099003|261026121527099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: PSiPnEs7EH+/2KPt41QpWyGmpLXVOeWYyHeXpasu3IdQoNgkcv8Khl3UiMN8X+sH8HYo0Bqq0lEP40ioJQexPTa6XkOQWrqDfX8GLU0fWGZK//WkYrx2HEziEEq+F9OX7M7f3CurOcNlGogNKExjpQzc3cpHQScbOSiXr+HjL4SkdVmASV3jiizDwzbsde24im/9uTAtl1v+QoWwenbnMUB1rZpHkQaTziGMxGckWLF04O6UX54gM1FtIJJnwnPSXEraycQ0Vh9jHftG4vfSWyOpNuLRsj6oKA81TeX8KaqGo9K1uEYp+E+Y/wDmsImGggEJLv0XsUJ4uyXo4SPc+2E7QQl1jGtaeq83v0qTxfGFbRWJn9973Hn0ATS34iRYPxRhyq7stJqNNxjtyCa18xKZETplZO6uXHWAFdVz9WGJCqbBKg+RSM6vdGjPQtWS5FZVb1yg6inV8CoNOpDM82as/Gy295zOyNOkhrD3QK5UKZoyOIzxy+1EC3B8oqqA8rGA4nhN1/Fkz2nQ8eg79YP+Qu1haj5HcLyNK2nHvUdOb3QnSCRM2qlXaupPL0l4BM2Np4kJncdE+4N2Km5D4KEDG31jmfG7INs7pr7eR0POGAXuYJv3uHAgoOOeiqLk3sp38nYgDGLS7DjJrKu0hLuAN5qvg161p1kaPFyV51k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF16CC3A048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261021135927099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bXJnQ3hyWVJkSGdvRlF0YnNaQmtEMDdVUTdBa1dsNjdsWlFtV3lSNkl3c0d0?=
 =?utf-8?B?dG42THNwY0o0YlNMSDF0QTFoWE1TYUVOUXFSdERUK29NMTdFbVQ1M0xaSXd3?=
 =?utf-8?B?Z0dmRVZUQVMzbjRYYkRLdlVKWTlPVHI1cjRUVXpQblFteGMwT1ZHZ2dTSjcw?=
 =?utf-8?B?MytGaklhRE9ES0h5MEliMkdnemJLZmJBNER0amZWM2t1bGpaVllyMHp6V2h2?=
 =?utf-8?B?WStjVHd4QkVnSFNqcHpBaVdxSXlZOGcrcE9pV0xMT2E5ZUh3NkxHOVFVN09I?=
 =?utf-8?B?L2FXNW1sTmlrVWR2YWRtSjd5amdrd3FuNk43ZENmT0hwT0tpUk9wb1BlRXV0?=
 =?utf-8?B?cWtNU0ptbXlTSTZRUFc4R3NYMS94WVppNG1BU21PRWdlaXppeFFQYVZTSjNG?=
 =?utf-8?B?azZJWnJ1YWxJKzZRVlFGejh6M3FORW85azdzbm1QdkwzQ2lzd0F3bFhaSG0x?=
 =?utf-8?B?YWFmZnRXeko0SUptcnVpdUswZkJvdWNENHVGdmFaSWZYWlU3VTN2S25hYkhB?=
 =?utf-8?B?VlBpZGFUbXlyNlI3dkpEY0ZUY2huWFI1Uk9jaTZIdXVuTmcwR05XNVNvTUpt?=
 =?utf-8?B?SnNQcmQ1N3lGdHVvMCtQREdPNFloazB0dlNkblc3U3FJSlpuR2xiWUpaa0lk?=
 =?utf-8?B?ZlFLNlB3ZVJDNGZydmhYbmxwV2Vhdys5bXJIUlh4Z1B3NDIvVFI3T1ZWWnlG?=
 =?utf-8?B?UEU4aTlDdU5QdmxFZmNvME1rSFZvKzhNYVM0K2w5ck5OY29vUENnbElDTjA3?=
 =?utf-8?B?M1A4Z1FYNkVJVFJVbFJ4ckRyWkVjTGkwL2t5YXk5UTEzOEJFT1dyZ0pBNXZK?=
 =?utf-8?B?MXVFUnBGSG1hQWlmaDhBdFVVcDNPcW41NXk5NVMwQ09VYTBDOHNRVTJaeWxj?=
 =?utf-8?B?MWtiTG1qSWhnVHBFaVZFbWN5MERVL1ZpeFRQT2NhWmZZRmljcFJEZ2lFRFN4?=
 =?utf-8?B?WDlseUVhU2Y1cTF0TkpEc1pRZmJ3allTL2l2QVcyWlVYd2poazZ2SWtjbHNJ?=
 =?utf-8?B?dkl6Y1cvTnBNZ2hPMEhIOUk1RHZTU2Q1UUhoOWN0OXNodU1nWTdqWWxoSito?=
 =?utf-8?B?cEw5SGNmT2tFWGwzS2s1S0p4cG41NWF1dXJFRE9rbDJqMG5ZMk9NRTZrUWJ3?=
 =?utf-8?B?UXJBZU5XL3VlVlh3VHRoWXQwS29lRXIxYmYvMEttRGRmS3J5WHhoUWpZU3ky?=
 =?utf-8?B?cnBKekNLa0dSR0NvWFgrKzhxaUFVNnZXdEROaXhieGtTRW9OVDA4eGRCMlNQ?=
 =?utf-8?B?WHNzSER2VzNCM0plQzc1RjJxdGdWNk9FZ3JFQ2JUck1kMXFYcEVKU1htZnln?=
 =?utf-8?B?Z3B1VEw0Q0duNDVXQmh2bzVwYXUzOWJYYWIrUGRQY0o0Y1pGYXM5aTFuZmxh?=
 =?utf-8?B?NklaY3pBS3hDMnYvTHpGeGQvdGRIZlhGb29VTnRuS3V6S3B6azQ3a3FLNWIx?=
 =?utf-8?B?K2NBTEozUVB1c1Z5ZFJlK0lIbThNU0NrVTIzZHAxb1N2OHAxdmVKSXcvdzRR?=
 =?utf-8?B?S2c2cHVsRmhzUWJFdTJWeTAyaVNIMGliYnBiM2h2T1dEa0xwdTVlRm1STG1S?=
 =?utf-8?B?Z2pzaVlyZkhwc1JBWXZ0QTlqT0l5c05yZW8rQ3k3aG9XUzVhOHpsMlppTTY2?=
 =?utf-8?B?aXlKQnhOMVMwdGxPV2kxbmRIdExhOCtoK0EzZUhueUFDc2RkZXdmbkZyVUQ4?=
 =?utf-8?B?bjBiUVB1UjdKNHgwclhrWVhDaTN2cjZTdnRncVpVRHNaaElnb2xoRERsNnRP?=
 =?utf-8?B?KzFnOGtMSVhQaTJTanFYNk5KRzRqbUtBMEdXSWVHRmZRcVQ5MG54MmtTYXdH?=
 =?utf-8?B?QWE4R2ZiQXlQUkZzcUlNaG5tRXAzOG9FKzAxenM1UzBRNVpsMjB5UUpEYU84?=
 =?utf-8?B?NVlqbjRwa3REVkRZaVp4WDhuK1lpK1V5ODQ2bGI0VDZjVUE1TElPTEFRemtQ?=
 =?utf-8?B?T0dBOW1ZNFpORzVXZHVHbTBGbDAvOXhadDBvcEhaNjJhd0h5Q0FwMVBNTUFL?=
 =?utf-8?B?WW9ON3BxYUJLVzl4N1U0eGxHMzRhaWtZS01RMk1IVk1TQTRuRFo5Zmplcng0?=
 =?utf-8?B?RVBTNVFsUWxmN3MwOWd0WTBmeDIxNzJUcCtiYW9iNE90Qk5XVCtJSFFWRDJC?=
 =?utf-8?B?c3hQSVBPMVZNQXpTTkliT0U0SVgxcG53aTNLRkxjODhLejJTWmZ4OUdDMkhP?=
 =?utf-8?B?eXJKOTV5U3dScDNhbHk0ejFjS3E1M3pvWEZVTlJPRmlYdjlGOURsdjJqNlZa?=
 =?utf-8?B?S1JlSHFmM3JLY0ZFNmgwZ3pFQmdFSFBjUkpRVTl6RDJSVDRqbzZqeFEzU0Ex?=
 =?utf-8?B?TDRNRGZNemJQRjI5R3ZBWk1LS0MyL29TNmpLNEN6QnBTajV5bzJsZz09?=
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
X-Exchange-RoutingPolicyChecked: gdQTRYNNysUxQwDGN18N/SH9vc8dfQs7DWT5kxXrKTTCSFs49e6XvhJUwcHAt0yCWFu3Kv0LR0sUy+91N3uiWpV1ZKyDS9EOy0T4MySxA5WHX1YKNX8Bq9/oUpEO8upyf/DtI3uJ384fF3ktD6w00wWklCNLZwHsVhy22JM6Y7IgXWLA83R/+V4gbPZ2mQGGj/OOgsm/a113nI0wI/MiWc1tBWzcDXCmf+2eSKbMgsqdzhkH/6oB2AdFX9AKTkzjIJkja8v8IKEpvx5nd6nq2wtk67XRWTcJO2RKU8esx6Mqq3coPAuGDYV0xila3hSaQEotjSVHo7el7ypY2oX9ig==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aa19ee9-dbd9-49e3-4725-08df59b923e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 08:06:21.5537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Dg9LhRyxi7/2wQ9Y/GfOmLfj5AEw4KCFUGRJXyq5Dr05i3uaqBcn4tdqOn232m9RtzTitDRHaz/IHGzFbYokvoA+voN6nuMImrWvdGiOvIU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF9C026D2C1
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIIGNoYXItbWlzYy1uZXh0IHY0IDAvNF0gaXNzZWk6IHJ1bnRp
bWUgcG93ZXINCj4gbWFuYWdlbWVudCwgZG1hIGFuZCBpbi1rZXJuZWwgaW50ZXJmYWNlDQo+IA0K
PiBPbiBTdW4sIERlYyAxMywgMjAyNiBhdCAwMTozMDoxMlBNICswMDAwLCBVc3lza2luLCBBbGV4
YW5kZXIgd3JvdGU6DQo+ID4gPiBTdWJqZWN0OiBbUEFUQ0ggY2hhci1taXNjLW5leHQgdjQgMC80
XSBpc3NlaTogcnVudGltZSBwb3dlciBtYW5hZ2VtZW50LA0KPiA+ID4gZG1hIGFuZCBpbi1rZXJu
ZWwgaW50ZXJmYWNlDQo+ID4gPg0KPiA+ID4gUGFjayBvZiBhZGRpdGlvbnMgZm9yIGlzc2VpIGRy
aXZlcjoNCj4gPiA+DQo+ID4gPiAxLiBTdXBwb3J0IGZvciBydW50aW1lIHBvd2VyIG1hbmFnZW1l
bnQNCj4gPiA+IDIuIFN1cHBvcnQgZm9yIHBlci1jbGllbnQgRE1BIGJ1ZmZlciBhbGxvY2F0aW9u
DQo+ID4gPiAzLiBJbi1rZXJuZWwgaW50ZXJmYWNlIHRoYXQgYWxsb3dzIGtlcm5lbCBkcml2ZXJz
IHRvIGNvbW11bmljYXRlIGRpcmVjdGx5DQo+ID4gPiAgICB3aXRoIGlzc2VpLg0KPiA+ID4gNC4g
Rml4IGZvciBwb3dlciBkb3duIGZsb3cNCj4gPiA+DQo+ID4NCj4gPiBIaSBHcmVnLA0KPiA+IGlz
IHRoaXMgc2VyaWVzIGluIHRoZSBxdWV1ZSBmb3IgY2hhci1taXNjLW5leHQsIG9yIGl0IG5lZWQg
c29tZSBhZGRpdGlvbiByZXZpZXcNCj4gZnJvbSBBcm5kPw0KPiA+IEkgdGhpbmsgSSd2ZSBmaXhl
ZCBhbGwgQXJuZCdzIGNvbmNlcm5zIGluIFYyLg0KPiANCj4gRGlkIHlvdSBzZWUgdGhlc2UgcmV2
aWV3IGNvbW1lbnRzOg0KPiAJaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAy
LWlzc2VpX3BtX2FuZF9pdGYtdjQtMC0NCj4gNzBjYzBmNDYxM2Y1QGludGVsLmNvbQ0KDQpNaXNz
ZWQgbXkgaW5ib3ggc29tZWhvdywgd2lsbCByZXZpZXcgYW5kIGZpeCwgdGhhbmtzISEhDQo=
