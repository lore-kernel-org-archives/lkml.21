Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619794;
	b=Qhit0pDHzLg/g+EKHBIm7XA166wXiYz5aD6BImsGfqU0FpQzFZOewmdQLyBSXhESxlRa
	 5wg2P/E4ui4SVkl9XXLSqLH3qrWWBh7U+BiaqbErgEfHlIX9sgLdBYjuuCaOt+dD7n4ds
	 nSlEDxHSw1cpUmLBwrbpV8laXRdRB22N85ivq7TGigi06m37Im0kYYvcwNWEJOhrJ/H9q
	 SaI1ecZAlkO+KNiY35Adufqyr4qxEf9JaWp4+OTjU0OXmrM3jy4+CR6HT7IKCNMe5ctbl
	 YDm7lP1OwhL4EjhiTL2qHAB2xIusTMJiLiwzM3KrT2hdZnrepCt7fyp1scIW76GbAzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619794;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OXuQXpvxLznHKPOsSBT/Ao8F5ZxOAcIEvP1V2TGD+fk=;
	b=d7sEr79A9JnQr9/hV25+SjcG5iK3lyJSe75cGN+jO7fA9f6R/2Taf45K+ZQ7/btr8fTa
	 6hfCyEpwsrldfTIjgVBz2y9SPIuiIa83X83BL+BRtGhWZz47zI4PQjCeLcwrM9B4Y/kMJ
	 yb9WqKREqfr+RRA7HysXeKxUxa6htVBrs+PazmVX7xoZxL4dwa8Ir9dW7FTvpvGZfeid0
	 3Y/RIQ9RlRatPnp0VLOebm74McZelNbW5DVFOGqSbTStBEvBHPLXDhd2IqVkvLWZIOH8E
	 ae2ltC+jg9YIP22hWo8Xn4N0KG7ukGHHfY96lbUnpJ5q+JsPe8aV4jrw4TWiJR369bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=opUbFC1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.3
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2428606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2428606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=opUbFC1K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kRk5voCmvhnPWrU7nfh1ok1a4B1pW8GXHdQHLDQWXXTXl0ukUffCM+D0DW/uFJQRCTo8ZDJ2IjBt9VfxZLV99z5Fvzu3oRI6X8rOAMZ68bXoOW3tjnfTgYptDq3zPNVyLJDV7wT/RFSIWvFgqWa7f4gvnWLrc3Y1WxTIQjxxx5WmzPyoYP+eBk6O6Du+58u4Z2TfFoxWGL9G4i3l7akVKi8Ev04ar6x3s2WsXz3bMvEaoXzRRtAVfcdPJkC/8ACbmop2R0RHgOwfVLMingDdZVP3z+gR5I99/wWAmh5h/6/EGcfA7w2IEd/nS24hJMfUsD0/wKCgmIU95HlyQ12Jnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OXuQXpvxLznHKPOsSBT/Ao8F5ZxOAcIEvP1V2TGD+fk=;
 b=RDnokWNEMjqhWMIkn9Os7uRzwfOqCQ1YwP8FL17t4MTrPOheGZl1WabAeiU2gryN6iHeWkqAyD+brGJqRzGXYfBMyMRs4mO7kUVDdzdzwgag4ZFtVdUhIDTK0D5Vs1TvMmnh7BmqITN+SlEp9PDFIbpcWeozlGHZew2b9cSwZn45/nGihGSysFyIJa9APwCHR5UXk3XYU9+SUYh4BlZePxo3xSyIT3t8kAGcEOL1vAbynvniv8t8N/IQNSFWwHvzB7+Axz8WBfL06K287viNy+lR5nfqRMjw+0tdSg9BqNmFUTAWdOsqWVqr1TztdsAHhgLEeU4ivmPwJMymT9Y7/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OXuQXpvxLznHKPOsSBT/Ao8F5ZxOAcIEvP1V2TGD+fk=;
 b=opUbFC1Klrcl45fOm+o3kEq1C+NKRnMeE9g5x+ekb22rnLE34pTvxiiZrTo5WuCpUMjdHr03g8yDDZF1SwqWmrAMe+c09IhHDXQQu6KaszbEMcsYbElwNhD8zPFRpo8E150m1WYzTD7+mBvmpN0JXpw6xXKru+x/F1HxLSAsyHs=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by PH7PR12MB6586.namprd12.prod.outlook.com (2603:10b6:510:212::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:03:02 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:03:02 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "jiangtianfeng@linux.alibaba.com" <jiangtianfeng@linux.alibaba.com>
CC: "david.laight.linux@gmail.com" <david.laight.linux@gmail.com>,
	"ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
	"torvalds@linuxfoundation.org" <torvalds@linuxfoundation.org>,
	"usama.arif@linux.dev" <usama.arif@linux.dev>, "david@kernel.org"
	<david@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"ryan.roberts@arm.com" <ryan.roberts@arm.com>, "rientjes@google.com"
	<rientjes@google.com>, "pfalcato@suse.de" <pfalcato@suse.de>,
	"tglx@kernel.org" <tglx@kernel.org>, "lance.yang@linux.dev"
	<lance.yang@linux.dev>, "peterz@infradead.org" <peterz@infradead.org>,
	"catalin.marinas@arm.com" <catalin.marinas@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"liam@infradead.org" <liam@infradead.org>, "Rao, Bharata Bhasker"
	<bharata@amd.com>, "tianruidong@linux.alibaba.com"
	<tianruidong@linux.alibaba.com>, "x86@kernel.org" <x86@kernel.org>,
	"bp@alien8.de" <bp@alien8.de>, "rppt@kernel.org" <rppt@kernel.org>,
	"baolin.wang@linux.alibaba.com" <baolin.wang@linux.alibaba.com>,
	"dev.jain@arm.com" <dev.jain@arm.com>, "surenb@google.com"
	<surenb@google.com>, "Salunke, Hrushikesh" <Hrushikesh.Salunke@amd.com>,
	"nhuhuan@google.com" <nhuhuan@google.com>, "will@kernel.org"
	<will@kernel.org>, "nico.pache@linux.dev" <nico.pache@linux.dev>,
	"hpa@zytor.com" <hpa@zytor.com>, "mingo@redhat.com" <mingo@redhat.com>,
	"baohua@kernel.org" <baohua@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "tejavojjala@google.com"
	<tejavojjala@google.com>, "ankur.a.arora@oracle.com"
	<ankur.a.arora@oracle.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "kas@kernel.org"
	<kas@kernel.org>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "ljs@kernel.org" <ljs@kernel.org>
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and
 __copy_mc_pages()
Thread-Topic: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and
 __copy_mc_pages()
Thread-Index: AQHdgW5Nnh0dp5rib0qD3HLSIuRHC7dMQOoAgAPd14CAAKxmgIAAQnOA
Date: Mon, 7 Dec 2026 05:03:02 +0000
Message-ID: <111ca47b1a3936c3fd28eece40286c4e5cb3b5ab.camel@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com>
	 <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com>
	 <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
	 <20261207010511.4091411-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261207010511.4091411-1-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|PH7PR12MB6586:EE_
x-ms-office365-filtering-correlation-id: 7b167d65-008c-4a20-4320-08df541f5ed2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|20052099010|38070700021|10067099003|56012099006|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006;
x-microsoft-antispam-message-info:
 ERf8YzmaQH1nqmwrSBtMzUxXo3Uf7QQ7FSh62TnU1ix3OCoy/3hOqyKyemvsgk23kNZ5wgdQj44F9WmnFnkLcZbhVP+gm8YVISLM+1JfWk2ynkDdPL4YP5kO8/OmHsFHk1/2qvkqDb5VDP8VoU5p3vkEcY8RRC29D+c9xv/5CZMQY71OLoj78ahRkLWXz8lKNCtB10joAGxvXPKi8uSq3dgi4nxbee+TR6y1MLzdj5kyr8U4oj8kI1HzuBUdQ0wNlXAinlq8AZozmWdykjXUnzwCU35YCVMzyS4dWakiYBm+Fp9BCLrfVMtY/w7/PBMre3ygb6RNB9ZRzOCDL1+9Q84Uuoh9ZvXMdG2SRimXQvMY/1zYRbjKxqhpmjZqlKBQoElm0ZG7cuOlYfXF/h4qdvH/wYbQmDMZihiYv/bw8HQ9Z2tXba1U4x8FwbjdyXKbZ4NI6/6bokcP4ZLRso5wsfb505qelU+67Hh9o+E8v7ihqj1tGDPJ7TU3OWx8D9m3IGz5w6UuZxQ1a4CR3c+qoSULk1ZpAAvBsjk3C9KUKW4iTL2KWjZGlDbfx1zAle8VrPbJlJpNt0Y2LkEh3cmwOHvKxOsrw1gzwmvN/zDdSrPADG8v3Vpmp2DkpTc5oMwAR5SZwt5TT1FFn5k0jh6ry996fnmr4S+SYyD346JvJjzMpGf34tFyzRZXUt/8lvIz
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(20052099010)(38070700021)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?N0FpY21SU1FxaXAxRkYyV0JzWU8zK3N3dzBNcWptWGtQaVZIeHRMS3d1WUx4?=
 =?utf-8?B?N0g3bXh2czNIVlBYVnpVSVNsWW9RUnF5YU5OR3VSRFdwVkNKWmxrMUtGYllz?=
 =?utf-8?B?Y3BNczBuTnhxcWlmNG5oTWxvaHUySWRad2NlUlg1WWZnY0VvWlJaL2ptZUlY?=
 =?utf-8?B?QlVsakc4ZU5XeXJOMlExUUoxL0dhSmxjdXVpZUp6U3RWY3RvKytIYVBoWUJ1?=
 =?utf-8?B?Yzd6d2Y4cWh4bkYvRXI3S0ZudnhNeHJQcW5EaGRUY3RBTzI2ZVplUGFvNjVF?=
 =?utf-8?B?dnphTnJSWFliOFNmMGxPOExGbjJKZ3ozZm4zRWpYNVUwZHROamU3c0U0TmI3?=
 =?utf-8?B?amRTbjFqamZwMFFqcVpmOG12OUtERCt5RkFwY0UvdnNCeVpoRG1UYWFha1Bl?=
 =?utf-8?B?eTJIQ2J1bHB2ekxXNmc5c0k5ZEpqaStqWmR3ak5yT3Z4WHF5UkE1bkVHemwy?=
 =?utf-8?B?dSs2M3EvNXhYMUlrQ0MrSy96NFNJVnArdWRaSUxFR3ZwU3E3bDA0TnNXSlRl?=
 =?utf-8?B?YU1OVjl0S0Y0WU1kOUdWMHY4c1V3K0MwWm9sMzkvdk1hNzh0cnJ3d0JHeFc4?=
 =?utf-8?B?dll3WUdOZVZSRGNkWWVIWXdMeXg5TUtITDh6dEZrN0s1YmFWeHJVSStMNG9k?=
 =?utf-8?B?Skx2eUJvWUwrdVBjS1NEV1QrQ2ZYTktvNVBZMm1DU3FHWmNJQjQ4V3JBdmp5?=
 =?utf-8?B?NkpMZDBScU5jSUFFUCt6V2NhdDNIUll4cnJLVGZsZUJlbUdERzZLdGZoQkUy?=
 =?utf-8?B?YjFUa0tHNWJZbzFCZ1ZMb2NIQ2k3dFhVcUkzZng3Z0lJN1Rxa1dqME9tRjdI?=
 =?utf-8?B?VzJGRnFBZk0zb1lwMk1rbkwzRnFvTUE0Rm5PYXhUQ2VSVTlLYTdYZGszU3BK?=
 =?utf-8?B?TTB3RW1CUUF3YUl6L0g0MWNzdXRRa2xNWlE5b29SanRMSkRvWFB3eXFEZ3kv?=
 =?utf-8?B?UjhFc2pJcVZYWkdrNi91ZmRaTEUxeldaU2R5VkRvTGs3WHBEUElKaW9waFlC?=
 =?utf-8?B?citGTklqMmU2V2tWbTNnSEl3bU14US83L2h0Ynoxb2NSMUk1NDEwYWpHT0Jj?=
 =?utf-8?B?ZDRMc2oyNUhyaHZwVDROSkhhRHhRT3QvREF5SU8xamY5MU5hdlZmZEZMMkE0?=
 =?utf-8?B?Y3NyYXFJNTBlNXlYNnFFRlQyMi9OZDQxYWdFVUVlOE4zSzFKenppaVpNSFVo?=
 =?utf-8?B?Q2s5MWQrUHlFK3F2UTdDZjJZQzB5NUw0aEJjNThaVUh5VEhEUzRZWUcrTjEr?=
 =?utf-8?B?Y29wWmJreEs2T0V5RXNuMFBkWm54eFQ4cjBKNU1hSG5Ici9YUXRXbUp0aXB5?=
 =?utf-8?B?TlZFWXd6TVpkdElXQi9JUzNzZ0FlQndMRGIwbG9ZNFFvOE96eksyWnVTK1hn?=
 =?utf-8?B?MVBqZWNTbWl2UWhPM2tqZWZsV2xURkEwQm5aNWxxYWg4VERpWUlQbEdpY2RM?=
 =?utf-8?B?QzN3bXN3OUV1Y3dPbXVhYjVCemhYZnRhWTN1RzdRdUt3RkQ2UWlacmdHWmxY?=
 =?utf-8?B?ZjA3UXkxMWVLWDdsWEcwSjhicHplMHkxa1BqWEovNlpRVWxldW4xQWJtU2hX?=
 =?utf-8?B?UDBadnRUMm52SGJPNUgxYjNKUUhPMlR6YVNxRkRZWXNFUldVMm5wc3Q3NFNz?=
 =?utf-8?B?djJ3K3NncW9XNVVDUG9QUm11V0htaXhzdVlPUzlWMVBqMzhnRlRYR1NiRU1Y?=
 =?utf-8?B?RGo4ZU5pYkE3K1VXeHBwMVNKUkRxQjZlbG4wTlloZFJKeDBVK2p6WjQwY09v?=
 =?utf-8?B?VmVIZjN3K2hLQ0dlN3ZTNGtBc2RYUDhteWRUM2tydW14dXljdEVUODdDZ0Yx?=
 =?utf-8?B?RDNzOVo3VG05ZHlpSTVzc0JQSllkR21ycU1HQVBDbnFPeCtkU3NsL2treVdC?=
 =?utf-8?B?cDRvbVlNc0ROUE01cU5GWlBhekdWZ2JDZGl1c2VxVjJvT1ZJYjNDelR1dXNQ?=
 =?utf-8?B?Ly9TWGFTcFpOZDQ1Y0MyVk5remVBemhXa0N6bk1URXlWVXRsRkY4L0NjZ1Ir?=
 =?utf-8?B?VStSNXBnYW1xMmovSnFsc0Q1RldsZVJ3MVVuZUhncTkvZ3VIK0FlVFdBRUh4?=
 =?utf-8?B?SURZUGFIb0VaMUdOM1c1eDNFcStOWWlWR09peGhndXVVMmFEUXQ2K3JCOS80?=
 =?utf-8?B?R25zem5nTzBraWNvSnZaTU5panVRR3ZZKzlGd2lkQXo0R2Z6bjdpOVh2T3Qx?=
 =?utf-8?B?VVR6RVEwajdxVVludk5mU2lJK0FDV1lybENmWVVKdXZ6UFNVcUt2OWMvR1FS?=
 =?utf-8?B?dGI3cFZ2cHkzUytLQi85bGplSVZPMDRvMHdIR09ITVY1T2FoVTFtN2RLT1Mz?=
 =?utf-8?B?bHhNbzkzRzdJUlN6VTkzdVVKVWx0NW1xL3Nvak5HYUFqeXpUck1OUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D69A08EC82E2A647961EF47C539A26A8@namprd12.prod.outlook.com>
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b167d65-008c-4a20-4320-08df541f5ed2
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:03:02.1422
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6ZxTkhGuo4U76spaxl7aqGI5ZLj+UXtSdypxmLumVitc6E9FJvTC58VCh0tsbY13bT/3IG//H/lztda65xtIAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6586

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDA5OjA1ICswODAwLCBKaWFuZ3RpYW4gRmVuZyB3cm90ZToN
Cj4gW1NvbWUgcGVvcGxlIHdobyByZWNlaXZlZCB0aGlzIG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0
IGVtYWlsIGZyb20gamlhbmd0aWFuZmVuZ0BsaW51eC5hbGliYWJhLmNvbS4gTGVhcm4gd2h5IHRo
aXMgaXMgaW1wb3J0YW50IGF0IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlm
aWNhdGlvbiBdDQo+IA0KPiBIaSBTaGl2YW5rLA0KPiANCj4gVGhhbmtzLiBSZXVzaW5nIF9fSEFW
RV9BUkNIX0NPUFlfTUN7X1VTRVJ9X0hJR0hQQUdFIGlzIGNsZWFuZXIgdGhhbiBhDQo+IG5ldyBL
Y29uZmlnIHN5bWJvbCwgYW5kIEkgYW0gaGFwcHkgdG8gZ28gd2l0aCB5b3VyIHZlcnNpb24uDQo+
IA0KDQpUaGFuayB5b3UgOikNCg0KPiBDaGVja2VkIGFnYWluc3QgdGhlIGFybTY0IHNlcmllczoN
Cj4gDQo+ICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMjA1MDEyNDM1LjE0MDYy
NTUtMS1qaWFuZ3RpYW5mZW5nQGxpbnV4LmFsaWJhYmEuY29tLw0KPiANCj4gICAtIDYvOSAiYXJt
NjQ6IHN1cHBvcnQgY29weV9tY19bdXNlcl1faGlnaHBhZ2UoKSIgZGVmaW5lcyBib3RoDQo+ICAg
ICBtYWNyb3MgaW4gYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9wYWdlLmgsIHVuZGVyDQo+ICAgICAj
aWZkZWYgQ09ORklHX0FSQ0hfSEFTX0NPUFlfTUMuIE5vdGhpbmcgZWxzZSBpbiB0aGUgdHJlZSBk
ZWZpbmVzDQo+ICAgICB0aGVtLCBzbyB4ODYtNjQgYW5kIHBwYzY0IGtlZXAgdGhlIGZhc3QgcGF0
aCB3aXRoIG5vIGNoYW5nZSwgYXMNCj4gICAgIHlvdSBzYWlkLg0KPiANCj4gICAtIFRoZSBzYW1l
IDYvOSBhbHNvIGFkZHMgdGhlICNpZm5kZWYgX19IQVZFX0FSQ0hfQ09QWV9NQ19ISUdIUEFHRQ0K
PiAgICAgYW5kICNpZm5kZWYgX19IQVZFX0FSQ0hfQ09QWV9NQ19VU0VSX0hJR0hQQUdFIGd1YXJk
cyBhcm91bmQgdGhlDQo+ICAgICBnZW5lcmljIGNvcHlfbWNfaGlnaHBhZ2UoKSBhbmQgY29weV9t
Y191c2VyX2hpZ2hwYWdlKCkgaW4NCj4gICAgIGluY2x1ZGUvbGludXgvaGlnaG1lbS5oLCBhbmQg
aXQgaXMgdGhlIHBhdGNoIHRoYXQgc2VsZWN0cw0KPiAgICAgQVJDSF9IQVNfQ09QWV9NQyBvbiBh
cm02NC4gU28gdGhlIG1hY3JvLCB0aGUgZ3VhcmRzIGFuZCB0aGUNCj4gICAgIEtjb25maWcgc2Vs
ZWN0IGFycml2ZSB0b2dldGhlcjsgdGhlcmUgaXMgbm8gd2luZG93IHdoZXJlIGFybTY0DQo+ICAg
ICBoYXMgQVJDSF9IQVNfQ09QWV9NQyBidXQgbm90IHRoZSBtYWNyb3MuDQo+IA0KPiAgIC0gV2l0
aCB0aG9zZSBndWFyZHMgaW4gcGxhY2UgdGhlcmUgaXMgbm8gcmV2ZXJzZSBnYXAgZWl0aGVyOiBh
bg0KPiAgICAgYXJjaGl0ZWN0dXJlIHRoYXQgcHJvdmlkZXMgaXRzIG93biBjb3B5X21jX2hpZ2hw
YWdlKCkgaGFzIHRvDQo+ICAgICBkZWZpbmUgX19IQVZFX0FSQ0hfQ09QWV9NQ19ISUdIUEFHRSwg
b3RoZXJ3aXNlIHRoZSBnZW5lcmljIHN0YXRpYw0KPiAgICAgaW5saW5lIGFuZCB0aGUgYXJjaCB2
ZXJzaW9uIGFyZSBib3RoIGRlZmluZWQgYW5kIHRoZSBidWlsZA0KPiAgICAgZmFpbHMuDQo+IA0K
PiAgIC0gaW5jbHVkZS9saW51eC9oaWdobWVtLmggcmVhY2hlcyBhcmNoL2FybTY0L2luY2x1ZGUv
YXNtL3BhZ2UuaA0KPiAgICAgdGhyb3VnaCBsaW51eC9tbS5oLCBzbyB0aGUgbWFjcm9zIGFyZSB2
aXNpYmxlIGF0IHRoZSBwb2ludCB3aGVyZQ0KPiAgICAgY29weV9tY19jYW5fYmF0Y2goKSB3b3Vs
ZCBsaXZlIGluIHRoZSBzYW1lIGhlYWRlci4NCj4gDQo+IE9uZSB0aGluZyB0byBiZSBhd2FyZSBv
ZjogdGhlIHRlc3QgYXNrcyB3aGV0aGVyIGFuIGFyY2ggaGVscGVyDQo+IGV4aXN0cywgbm90IHdo
ZXRoZXIgaXQgY2FycmllcyBleHRyYSBzZW1hbnRpY3MsIHNvIGFuIGFyY2hpdGVjdHVyZQ0KPiB3
aG9zZSBjb3B5X21jX2hpZ2hwYWdlKCkgaXMgYSBwbGFpbiByYXctY29weSB3cmFwcGVyIHdvdWxk
IGxvc2UgdGhlDQo+IGZhc3QgcGF0aCB1bm5lY2Vzc2FyaWx5LiBDb25zZXJ2YXRpdmUsIGFuZCBm
aW5lIGJ5IG1lLg0KDQpUaGlzIGlzIG9rYXkuDQoNClRoYW5rcywNClNoaXZhbmsNCg==
