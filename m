Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796362783;
	b=eKWAPrfZplCxSyexfiBGBe0Lzfnv4NRNpvxLLOErg3qpQ1FlBqjXImpcgjrboXj2MBg3
	 2MwTWwgFZ/fb5TaKAKG2A8SVZI6SBNpwTrUuQwhCh8GLoYqRdgwGk0OEMpCDASH8VkmkW
	 y3VdLvgnG1Y8kqzCgGqidCNzy0cNtM7ul2GQFmihDTW0f+jexnua5mICgRzc/7qDg7rmr
	 Io/NinjvPqUHIsDNAs6XwWzuUNeQCEFB8u/nDynHSu4jGWL6BkPmcS6NhKN4Ly0nl9xgA
	 V0Lj0PZUai3p7zT9MtMcEpb4WF0Xp8xs/YaagbmxXovhfmQPHPTsGtLHeaC5iSmv/uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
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
	bh=sqPYlfkqW6kahjVV07vG8LvW+ziJ+0MNVUxJMwuJn2A=;
	b=mBssgpPztJ4hLY4lx3tA3i+dI0lwYgN6LIz1AHX+qFRYIfXJxltOmbdyTPgvm6Dy9UmR
	 oJ6a1DsTwPpMRAcR55UNCKOS6qZW+JE+6oeznEWPffQOPEuAObA7Lj1mgWeCHYAXgK67S
	 +EbV6/6gKuUE8scPPBUFuegVLf5qbZKaXJ5vglEIWup9fKSARCLEZZPA3xEr2ubcRYWoW
	 kWx7UZEoeGbrhs4X79nxunu7p6UzbsmtnVCkwDCfLTFc0froqRYGIzPCHyop62ld6yCuY
	 7WrkFWkHcfV77sv61lRVaWiRZFvWy4wcWsyQYfEqLJYSvmzEaKw99W6Y8DnZCXDj/hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VklAkbGs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2DD606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VklAkbGs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362783; x=1827898783;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=sqPYlfkqW6kahjVV07vG8LvW+ziJ+0MNVUxJMwuJn2A=;
  b=VklAkbGs+5G/ZkdFYg1gO3a7qcKuNb+j8Rw0sLWwbAq2Mdi9sWFZfUQE
   TvNNlI3MQKUn/AY4ZG+uZY2PN6lyKNdCKcZJR/nqIMf31/aKEUGDNj9YT
   EuIghMBrYK1RgxCbuB/5NfJidBqzLSHjAqEn11Y7EGc5LYks72gTySx4e
   31IHATyWyhmwSSq/Jes5mmjf1K0GSfO3FDmwriMv3+hS5vOMX78Ephw7y
   M3V9bttflEKFapRYrde1E7Bg86Xlvv7MfNlyq5q8qpHhkw/00CN5qfJJ8
   Bitthp740+HeU9CXoHnwVd4ih3T/2ZAB3yfFsouLydXQqE3piKC5Ksq+e
   g==;
X-CSE-ConnectionGUID: mM1OB1PLTzSt7iCrCWujAw==
X-CSE-MsgGUID: +cLaN7pbTiOKBXT+qDjIgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5260660"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5260660"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:39:43 -0800
X-CSE-ConnectionGUID: pDojm/2cSS2e0clo9A66Mw==
X-CSE-MsgGUID: ojwbCzqjRI22xP10y/8XTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14366934"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:39:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:39:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 21:39:42 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.16) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:39:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a49vgvWq8rbgN9VXdzucjOcPHIRiHlqzsA3mvevJe3FbSly4dtJLFWfGOGp3hAf2c5Ooe2ZHocHgqEnOmouQzI9hJLk8pom27/7CUFZZis9umaAv1j1C1fRL93S1Flu8RAv70I5VN+SWbkKxtabjHeK//P3VpX7hLCtIZ9KZvMjaljMSlX+DptKplKVB7b8UrcB/RnytnnCffi7dY2iYSNtwtez/ftlmGoGLiykezT5HqEEuD8cPkpl+yFAZyi+BeAYpIBRIibchjQZjUQDq44bnhWbhM8rlE13bHO8zlqdOyPMbbrIML+JWrLTUj8XGOtE0k2/rK7KYBbSA8Bl0wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqPYlfkqW6kahjVV07vG8LvW+ziJ+0MNVUxJMwuJn2A=;
 b=jtwHePnae6T8YQ/WJTbg8vjY7Rk+9Vd+frRZcdVPxd2wS64djaxDh7k6djv2qPxGcjPvJqA9L9zTUdLmD2txGFSfsOhdjZf2sZlHv0jvh70PtmpY0haZpCzPpRoulxcqS6d6JTDJflIcoeuR5NtkdjcxiO/w4W30xYQq1uq3PFB7exneVxW3p3FQOYP03NPJpRVDzsZ+LqvWOx/5j4Q/9J3p96ErQTxZe+Uy/V+I2h/DwWLk+YafRybahRjdoAj8f/emEN4ix5J9pdXFpf8V02JJYpB4qBn9+iMOmctCp4grJgSPcyHWpJ+hIK7zupWBdzTzBpmjGz4F11nTUz8tqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB6878.namprd11.prod.outlook.com (2603:10b6:510:22a::7)
 by CYYPR11MB8430.namprd11.prod.outlook.com (2603:10b6:930:c6::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 05:39:34 +0000
Received: from PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca]) by PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 05:39:34 +0000
From: "Sun, Ning" <ning.sun@intel.com>
To: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "Hansen, Dave" <dave.hansen@intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>
CC: Frederic Weisbecker <frederic@kernel.org>, "x86@kernel.org"
	<x86@kernel.org>, "tboot-devel@lists.sourceforge.net"
	<tboot-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] x86/boot/tboot: Fix off-by-one AP WFS wait count and timeout
 check
Thread-Topic: [PATCH] x86/boot/tboot: Fix off-by-one AP WFS wait count and
 timeout check
Thread-Index: Ad2C2FzG7ep2lwRcRBmL74SmrnKIag==
Date: Fri, 4 Dec 2026 05:39:34 +0000
Message-ID: <PH8PR11MB6878E3E31D150EF91A22B361874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB6878:EE_|CYYPR11MB8430:EE_
x-ms-office365-filtering-correlation-id: b4bfe8ab-e14c-43bd-38af-08df51c8fa5b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|18002099003|56012099006|10067099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: NbYsQpbuFof4eKOLl85OsPE6y0PSAq66BZW/DndOeNR/k5DRzS0gpAwTesS0FK2rYMNXAoIDbOMGfi3M+b6O7VUX+IZz5ZK6zEwpurnFXOO38H5h7N15tcewe5SJTZ0FUim9HANMHXt/d7Mrpjk8FWUytm5PUoNLFmexNJmQZxBIuCTnl0/9WGVQj3GN6gRGakhFdOK//cdvV/O4o9XZ5h4/Dqlhvb6W30WVJ44/2qPmIdcK3q9bEU8JVsijzweUtnh3ySp1tLIJPne2iJu7+ARlh/np43FiXZmmBUma8CTHjihgVix/kd9ES9ydFHXAaCa0hu90qz0dKRKbJtNdv1cf1Qg2tYfRBLQIL+1p+UOI9+lpvwjBzMHBEoKIEffT1pI7PGrajKzOEJLQ1hj3sSe+L1+dEb8MlAeJ9mSbXfP7H0kri7pMaxqGwfgOyEUgEL8BW43rfcEM8lj8t7Kuc/7muFIMcbVkJwCMk0MjTIPdEeR02W57kdTKl7cSGk2mcq1WLRPB4yPrSbeeJQ/HI2f4yf+MOBgkYgfHTK3+G0VVMCRhuSlu8SXEkzetscG5ZrhYdK7mPdY7JBr1pMYbPcJw74OxBmubNgY9yVCoww1tXYl4E+R54f7GaNYhqrtj6wZ3YeTCL8oYsnvGHucgv8bInusid1s2J9fh7/Dd6gMCNvqg+giCKRIFTIe7MHwsupmPanXYRGehWVTVBXVEZZAChuX69KCvw8+If4VwUMU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB6878.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(18002099003)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CyWvwFo3ojBe7bPUrcjSjcbg6yJLKVem+ehFHTSun9k6dpbBlUIwwhK6SggB?=
 =?us-ascii?Q?2BiKm4idhYMqBINg/z5ANXMGpNjpjWU6M9Obm3Ey/eOMFvUtALtom6EWE3gM?=
 =?us-ascii?Q?r6MTiORtHAxURrYFd6ycrBvWIaSIlmKsjZDNHyUc+VsT8PHMy2A01hrVmZPb?=
 =?us-ascii?Q?XJxYrww48DL4zZWZqgwJH+hoY9m7XcOlYMREHrAgWFljBM0bujoOgavfOBP3?=
 =?us-ascii?Q?Jd+MjmcTVt90NYA3XlyEOjXbgwQHdx90RkqbF84s2/jMA+h4ko3xiwsVRYuZ?=
 =?us-ascii?Q?+5f16Fnd6d/9ssKJIme/Xz6gRi4LJ31b9jl/X0tMU4jVbd5HEzHVTQN/ewwL?=
 =?us-ascii?Q?Y5th0tXGI/15sdSZWg8324B5Oj15b/5WfUbrEn2zuBD+LOlKU1wgSHI66R/2?=
 =?us-ascii?Q?lZSa1cwJPnA5MmSpyQlMLgr71stHH8gLdsPExP8dzjRWveJfDy6HqCKCXJxz?=
 =?us-ascii?Q?APDsvphLR9j4epVomjzUOWfOKDbPDKqAd92Y6CDSXq+0+9jQhHSqgdfh+6tN?=
 =?us-ascii?Q?ACxzMdcYhFd/MjI80SsMfD0aS22Fp43rjUjg3ByZ5oBQdQpDfpN6ge7drGWl?=
 =?us-ascii?Q?FfGpvSarMWN4LkjNZOXY4FNam2Iakev14pLIu14tCug+EJwqSrOEzijCdYbq?=
 =?us-ascii?Q?eBr/5yNlfFPOMPy98+pFxXFwEDku287s65rHTb+q21QN+EP0ekhCb/15xAPF?=
 =?us-ascii?Q?IFKnBn2ZFDipEXrWjwFz1HXG5Dmwyt+nvNsP5nPBz4g5WmDBWFXg5YQm3JjL?=
 =?us-ascii?Q?rumaSqP6Qf8zGREOkg7JpC1UgersgiVIwp7P14EDKW7zZllA+EZ6GEUsS8eL?=
 =?us-ascii?Q?4D9NhgMSVSWzTyaFvxLMGt48eGsvrd2qQMI8tuWpPgdbghgbTOdLTYs9Yk24?=
 =?us-ascii?Q?fpGgZOPIhXyMPezjd0XGF/hd8+q2to0Y74p+J26kJc52vRqUt9QlxkHxTngK?=
 =?us-ascii?Q?IlsTKs8zDYdz8Ff8K7vDyLTQtRn7txVXouuZ0vF6v0gXGDID0pK+8fakVe+q?=
 =?us-ascii?Q?RTedhqmYpxPcQg/27PrdJn0gU+aGTc3lz36Vju7GPFwKHam5SNGxzXhjBjIE?=
 =?us-ascii?Q?YFOYY4+yHrsjz3lRHJNYyKd2HTUb1nC3vAh/5lNbHdK/ks/kPLAwrMg5vsLO?=
 =?us-ascii?Q?beKxbHNmXN8vSVSLG4lJqtjNKhz9pcdNZjwshI7ICDAe6EXwiy3UJufgFvz5?=
 =?us-ascii?Q?sTJ3b69MY1ISkODPZBloi+KWAbmvQprXIqxJ/YoGGDNdt9EcgXlp+EeK7u98?=
 =?us-ascii?Q?+7mvZL/LA/U8PmgYZOQKeFVzZK/S8qbwyjrSvvNXLUeSRgvDTuZ+WORo26i7?=
 =?us-ascii?Q?VapCK/8qHQ+xCiDb0FwS1k+EIWMLjNbGxeGzUUhXG87FVHY5FsIeH2qKRqyh?=
 =?us-ascii?Q?Z9DrQNAnWP5kBinhb6ZsFwxM9+3InOkgJa0y+/GjtxKKYITANl4BhxODtBTI?=
 =?us-ascii?Q?n8qJkb40W0p/QGQbX58kOJv+P0lvZ5jasRMEkgZTvDMRvb7NJYFjuSSYFke5?=
 =?us-ascii?Q?atFPu86OX8hlGMm6nD20+mz9jFXSIaDNYbOlJ0EBBoGzARvrtij1N8FRcHYr?=
 =?us-ascii?Q?0TDBpXrMdJP4aoVyUO5AHKecrxu/p63pHPk/eHADJysBRwvJ0F0lAe3qK8zq?=
 =?us-ascii?Q?+kRwuRT/gX3mUEMaapMb1fnQqdpOscIAEOFSD9knfIrlbGBGXD5thjIH1vJ/?=
 =?us-ascii?Q?rSCbeZQbO4UD0B7S5i8B4gyvAmbMQQCXnP1YGOA9BfgkdZoP?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: MMma3AfxJMSPJE5Q0PbPIHewyPQQFqw05jc9XO0a7WKMCYH1nZapaGjrtzsE/fW/JMLxx3+2XCDaZgAFYvkaYMqX1cGKpBFpRCDraZhz7pYEc0sH4tf7wiVEqNRyYWxptB6xHXoA3bn3Q0YRdUU8aYN1va+H2SeVmp9TWND125WhocABZuLclvCssjNdWgQVgckVGM6vk1oibqq1WQL8De4kUWFDQE54HdQcgc5YbfLZRtQC9yFSBVxW8DgQFKpMjmzEFnFRyKSqX+6evsUSRy4b3yGJPIKK7iz4b7QpTAZQd0bvLvOxFiVSqU/DcptFk+I1GYmsDKolZhaVxOuXxA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6878.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4bfe8ab-e14c-43bd-38af-08df51c8fa5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 05:39:34.4908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GO75SlYhL5S83oTkI6pzD1ILlXEp5E7A2VOxFDsL1UazJm1puWFRZd0C8tI+4nSiF1VCHLbkQVoEnzvwrITqhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8430
X-OriginatorOrg: intel.com

In tboot_dying_cpu(), ap_wfs_count is incremented before checking
whether this is the last secondary CPU going offline and calling
tboot_wait_for_aps(). However, the currently dying CPU is still
executing the hotplug teardown path and has not yet halted into
Wait-For-SIPI (WFS) mode.

Consequently, tboot->num_in_wfs can only equal (ap_wfs_count - 1)
at this point, causing tboot_wait_for_aps() to unconditionally busy-wait
for the full AP_WAIT_TIMEOUT duration (1 second) and fail when
offlining the final secondary CPU.

Furthermore, tboot_wait_for_aps() checks `if (timeout)` instead of
`if (!timeout)` when logging a timeout warning-an inverted condition
that was previously masked because the off-by-one bug always forced
`timeout` down to zero.

Pass `atomic_read(&ap_wfs_count) - 1` to tboot_wait_for_aps() in
tboot_dying_cpu() (while keeping ap_wfs_count incremented for the
subsequent WFS transition), and fix the inverted timeout warning
condition in tboot_wait_for_aps().

Tested on an Intel TXT platform with tboot 1.12.2 by offlining all
secondary CPUs and verifying that no timeout warning occurs.

Fixes: 5527c230f3d7 ("intel_txt: Intel(R) TXT and tboot kernel support")
Signed-off-by: Ning Sun <ning.sun@intel.com>
---
 arch/x86/kernel/tboot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
index f8a556a921b1..d8e3f4a19c02 100644
--- a/arch/x86/kernel/tboot.c
+++ b/arch/x86/kernel/tboot.c
@@ -430,14 +430,14 @@ static int tboot_wait_for_aps(int num_aps)
 		mdelay(1);
 		timeout--;
 	}
-	if (timeout)
+	if (!timeout)
 		pr_warn("tboot wait for APs timeout\n");
=20
 	return !(atomic_read((atomic_t *)&tboot->num_in_wfs) =3D=3D num_aps);
 }
=20
 static int tboot_dying_cpu(unsigned int cpu)
 {
 	atomic_inc(&ap_wfs_count);
 	if (num_online_cpus() =3D=3D 1) {
-		if (tboot_wait_for_aps(atomic_read(&ap_wfs_count)))
+		if (tboot_wait_for_aps(atomic_read(&ap_wfs_count) - 1))
 			return -EBUSY;
 	}
 	return 0;
--=20
2.43.0
