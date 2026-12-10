Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898625;
	b=MaL/jCexAhackbF1eO/2XCGgXVuNbtIacmsop9OFsBSYYNe1ys1UIuL09PEL7A1rl2LN
	 sOXOuBDZe6N2ibYmCXDg3Ka263eDGMMlIBPTvLZbSobtYYI7WwpQWZoYhyKgh5x+R/oUR
	 Chnnhbn+30c8rtqtiBuryYCHtr4ohXMhTHfhlICu7WRV6D44H0iEidhsK+Th552HcC6Y4
	 jm17S0HNkoKwqnzqlJhyXa9hkMkDFCRR0KxJxEaN7SZKw8u/9fsvp/C5ts7eGMvzZuKOH
	 ofoKT6x2lfV7o5OXrI4VpBskyc/vREBijC94TH+DyvNcuHo7SBCaoaY2CEXD9YIN5fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898625;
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
	bh=7I25/qiTPx2RShqT4WTabq5ogdQ/0GNQ6pST6I9Esc4=;
	b=BvTYbCuq1s+Ot18AcdMwrrVhE1U2svYdMhi3Fy8hSuQ/Xr+6rR2w16Wd3hJE5ENB8XpP
	 Bmo6/ZMl1khzTGgGr/AgQyAWhRk6LziVq+fHj+KbbcTyfojn3bNoSpCaSf8Kqxe88DXP2
	 yGY68FZ390ZT4iEp8D7edRDtx3KZes2nRPzJud1ujfnnQcfVJduUm6OsBhugfQu6gQRfi
	 DPd1FE8jI8tLhpgaKkGbN/uhrI9svVBaEyN/i208NRMqs7QjUhVG453E3/58K0Sy/XvJZ
	 +8OQ8DreWXAqzJgVWuH7q8WacJrUordHMQ4p4yvmVcJ6eR5MbuCwTCYxg6EYYFq0a3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gq6lCobk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA0606A31A;
	Thu, 10 Dec 2026 10:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gq6lCobk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898625; x=1828434625;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7I25/qiTPx2RShqT4WTabq5ogdQ/0GNQ6pST6I9Esc4=;
  b=gq6lCobkGr/BxLn4fkR8kl+C3wp/8tc/YZhNPfpGsjX8R4qquC3pu7SV
   4ZVT2um56kcdvxxd6vqKXbCwmFwhSsKbM/2DVB0wwaC/JOdgqpm2Bl5FQ
   jxmNtnmVZLmIzGLNgnWd5LVTfIljDy9vhyLCulnTgm3nRr9DnsLQ9wNOn
   TMBGRan46GNa04RCWDNjMYsm5mMS2na/wsJfTpPMSwef415HOP3cfEPSo
   lCmTt2k8+LOxJL0PBVevNqYfqHDRTAX9QzTm+bd4O1yWmjo2H+wmps5+s
   CvMqIY9aVsNBOcEtBlM3BxFKQV7qakJz478ANENopnAx0q4Rdgp2lnicH
   w==;
X-CSE-ConnectionGUID: 0UHKrgVkQmCz5EjA5F80Ww==
X-CSE-MsgGUID: XmTOc6jHT+aW7ALKv4BnrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5760496"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5760496"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:30:24 -0800
X-CSE-ConnectionGUID: Ddkp/hSjRwayKHPeJIdgAA==
X-CSE-MsgGUID: lvBVjkg2T7uQvO4zu9EGUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15581056"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:30:24 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:30:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 02:30:23 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.40) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 02:30:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yF1GquDBXv2unyO5tn5IrNcCzAQDGfmHRlCv1+PlUDaumfW0k24C1iThR4g6z5ylVmgJJnk+d5Yudu8etKM5uvlgKfqIcozV4TlZn2N3JjPlOmGqSzavAQNsuUZtG3ciP/CKLe8KEK6b7/rhnKSTODhYnEGekpJD80JZdcMxNvIZgTAk7CT1eLn+K3bUnAx3RD32Vk/0JoaKKfIexVcYCypLS2esrkfY8zNSQ8D1i4Mo7auxSMtiEvWpqggxIDZ7Zr0S/3ZXIDM5aUkvOR1sNHw39doOIM29pJsJC3g6i1wK60CTVDQEHnyQmnZ8LKTAOnane5FfSzi2S9Rk9VIJEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7I25/qiTPx2RShqT4WTabq5ogdQ/0GNQ6pST6I9Esc4=;
 b=xLub0L0g0eiVq1/DibmWLRX2nl/+Wwij9H7GY0v1kysAgwXVmVjxentNXpbh2h6dT6Q0vw2sZpkBoTJNotX36NPrCrp7Q+oaRzlPAsEyMe9KNHH3PmmDOvWSgX1uO8sxMgFje1uyuPKBTiB6yr4COpRFvsLxMpRuZ+i0Hf+B0y59Lrax/hdToVv9uwzCmU2bRNgJDNIEXCLuXNQPhbQ2OrEefto/maa15jG4a1uzj41XhjvQGd8rTaNiqkSC8N9SzrbYbiSUCYxw2cs3GV8/HhSq0sTbMmRitOgSQFHJrzqYxvtxzjRMY1iVlfnDsYS2Wwddkq7RJLCZ/ngv63BmSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SN7PR11MB6851.namprd11.prod.outlook.com
 (2603:10b6:806:2a3::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 10:30:20 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 10:30:20 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Alex Guo <alexguo1023@gmail.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Thread-Topic: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Thread-Index: AQHdhsqFPzXvNbCdjU6SkCS3DBMzYrdWFTuw
Date: Thu, 10 Dec 2026 10:30:20 +0000
Message-ID: <CH3PR11MB5668954ECC58515278AEDF6AC6E5542@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <179670319189.1332326.8872307673988752534@gmail.com>
In-Reply-To: <179670319189.1332326.8872307673988752534@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SN7PR11MB6851:EE_
x-ms-office365-filtering-correlation-id: 8dc2214c-7b7c-46ba-602f-08df56a8973e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|921020|18002099003|38070700021|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003;
x-microsoft-antispam-message-info: 5zNmcleoCTTerC0HzgXYfF+UrIfcBzl1TLs6LWy/WV4wzLsebvlf51W+wre2j9cYbNjN4e0cDI1/B6I7qLptUBkMdSCVXjXcCfnueqse6/3gppy6efdn2y9TXyWdlze+f65xNhM75lSR7sk7PHTo9Nl6OFdGoIFb2e/qoOv3LzuFQdBKfwe++u2QevkbnB4BE0aP0W5X9UK/sNXWDzA98oDuyf1v/ul0aZYZC/dHTrhpXGn9k84swdE8hRduqC47ll3xgRkkhVwkh3TmXqgP6mq+3vJytIlZ1UF1MTGrxFv4iV65u7NygYXYwVaVT6r6JhDcQWbLRmCnpMo6TWae9MgOvlYr0oaX8SdRCvJKGrSXlaxGKokMBjBIR7O1p3L4sj1mlCYttheBi+//fPPSbKjOQPKOS1apqPC9Y9zq74Grgvjd+dCmBQUxhsniQJGn0U3TJz0hgwdRMwX6j5ttBPPFQAYXkSUJ+t0NLlAwtJkdWKvC9F7zMnXgDHweFFfIANIVXmS5TgzFXtSrXkYE5wdVVJaLYWHqfNTMLHc4xdONp7Wwq9zHT+n2mCEBHhx2TzRE5uQBP4eB0GNsLb226TwnaGg9SCi0CLt+npVXGHaCYqXL4YnJaHVYdnkEmQPClP7ONQ0eEP6tMTaUoMfG/aDPe/tqTpyrJ8Bd6NJcMDA8PrOMsbdUxwOS8PV7IBn3
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(38070700021)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?y0nJIv93PNtBmSi8sfvseCojHbdriSjX4s8dS5QwP7BsilYG5QS8YTKML928?=
 =?us-ascii?Q?DUgf3A2eiTc8ZyLfN8ZuHnC8RMUXdRXviqTP5gmdNHWkqOPa9k7fZPcUr2mp?=
 =?us-ascii?Q?ORHdwVnSeDgD4HYdrEzyrxr9O5Y3vOTHYpDGlLLTiHXHdnoWgn1gxmcuPN8K?=
 =?us-ascii?Q?sYioB0peA1Jh9Nda1+6iuEwyU5kjxUh1yHnzpOinOG5c+i63JoaIXaITrdN4?=
 =?us-ascii?Q?Wgl2xq+CW9q6scdSrukiq/iaPtMr2FVPzhon5nd050XZGj6I8+q6caLTMlTU?=
 =?us-ascii?Q?k1UNv73AKVo9XBzc7P7bk5pYQSHwlO4E1DAXjvccZYJc6hk83yMI8Fa9sfL8?=
 =?us-ascii?Q?BMm7auVBVznciBiMrYJtMyNZyb5KBOMp1MNdsYXCyHfFPW1Ko8RGmb/7wfRB?=
 =?us-ascii?Q?/TA5VAFP2FXQesLAgWmYYVvUe8nSJ8IQKel19YVXOuBkdz9h3rT7mvIzMgkb?=
 =?us-ascii?Q?bvaYxlXmRnuja5sLypWoFY8psiAk7kTFDLyKyhzHg0eRWTE5rTCElVd6Szc5?=
 =?us-ascii?Q?pu6jBgGNPzAk+6Lx6P1PMa7xYPY5MUgckxa02kPAEPT8qIlQphLmKiuLRCvb?=
 =?us-ascii?Q?judXRwMQOrhgQWglcFEKomK6wnVQE3tEEq7iBcv3uZ/K2YEDi/yRbIjz4LCx?=
 =?us-ascii?Q?NagGq3a1K9TCIePby8BMZmgNrnvgU4CSbErB+c0+AhYDZN32ltg7omgVmD9g?=
 =?us-ascii?Q?AmkNRnTw8bq5yeKkvCTI/sROWkfigY3XhHtzpby99DwbaRF32H3yEhAdULrB?=
 =?us-ascii?Q?urb25jS6vyT9fEYNvWqSkhaqdprKHbE/GeYXwrRlqS9nkw7PP6+qcIOclEvQ?=
 =?us-ascii?Q?C2X+5OKQRcPFZaILQWarWHjp+araSf/g17oPiNkZHvzeZ9XL5catF+0BBP1K?=
 =?us-ascii?Q?0sQNpj+euQLsVL70kk7lP3VC6Nm/bC94qJKdzNY77fmlVUIDmjG7j4MJbIOG?=
 =?us-ascii?Q?JoBCqD5k506fym5QFh15yi0WREnDJ2ZxBs/eevhHmmLtyjrZXztjB8uxCQVJ?=
 =?us-ascii?Q?pGxU1Ii7GRBf+XcIq8/JgcAkKufbgHbkjeWEC7QOlbt18DN8j6Jv5r8HEqmt?=
 =?us-ascii?Q?CBEkvutQ46Z80hxTKNZ3gsmccp3aXgmtKFSjyAVQt96zuQwDQOXHgasEbtck?=
 =?us-ascii?Q?0Aiy6w39TnYrqivg9QRed9ZPwTuSQGiBtMuf/5MxzyxkGosQXIVlvwDDd3gd?=
 =?us-ascii?Q?rAkh1lVmanqZYPkwqloiIjqk62/tMTIFOkVGdS4kd4qvOJ11ujSj/owspCtp?=
 =?us-ascii?Q?6XMbOwRDpx9zLpvgqY5fIKVNWQRamN14t9Kb2h7aW5jc+1ZGH7AnmhvOVm97?=
 =?us-ascii?Q?ap/fPy+baaqQqZINxxTrn0Nn313J8SjJ8dJZlGzrkG/netlB1y7p1P+GtvQ3?=
 =?us-ascii?Q?/GxmlKx7hrl3Fd8v9j+NIcPnZFfpI0PanXi9VCCohcR3rB162zeBtkFT69fT?=
 =?us-ascii?Q?W7VkjUcGtZ8Y7B/xfe5iZzkV83D4PnQRpuJKZORZuHG8dEjxdjpFKAWPEvFy?=
 =?us-ascii?Q?gh70Nprkc+0nM7xJxbFK4kBu6uYbgP6WR5fetrAz2qqHDu+4hGo/mHLQqrrY?=
 =?us-ascii?Q?Dvb3HAHx6qWrEpx9XqpIjkM6uKi4iLDe7QkMBX/5Qm9sq/q1oG3L90LAYLBz?=
 =?us-ascii?Q?MEjz7eCLPEXqapWM1GCQWvWYfdqZlXQZN++sbdS8+vsEHZA3cb6/HvE5h70e?=
 =?us-ascii?Q?KqWeXXWhP8DObwtQ5Xg0C5HiTOmz9qlLfNax7xu8H8s1Aoym+Zg0ULd/+WHD?=
 =?us-ascii?Q?7RCgUOYAy7D6rCodtdlN66yWDMI/lr8=3D?=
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
X-Exchange-RoutingPolicyChecked: Fs6VLduwkXY2HkXw3zguaDz1uZ+hLzbdZbSr3wgpqtEhgYWO92ZxEASk2E/uoanTBpQdkcEMeocEjvjNFk/Vj6iFd7kQm5zXndG3Pr1Sdu0cpQLaIZKJUyz/SvyFdwjeTF8GjLuzutbvsuCtsTYi1iAHcoQp2YH0KmUtddxUuYxtAsKLsi0TYs1YMsWIxkRHnViv8qy/ZSwBrQ/XFfPO+wbKu7FbiIcTT7eReOpfDJhmDtNS7t6sm1da5xbiJgP64UVeKjTPGd2aNkqYMzpb2r43AFZpbXlVppkoP7bjyJGhO5+jLsgSyLpUEh5N9wvrCJ3DHswjFEWP07anmr4fFw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dc2214c-7b7c-46ba-602f-08df56a8973e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:30:20.1467
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GiN/W2lzkfXddWL1ZartiiRtuMNh5g5sqhlS0s0qA0LmGsGS7M6p+93cO8Hx3aJxhTS7monh4VtQF8KM0kJmnzcuIoe5usHKS/oR/2c28M0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6851
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Alex Guo <alexguo1023@gmail.com>
> Sent: Tuesday, December 8, 2026 5:13 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S. Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>
> Cc: intel-wired-lan@lists.osuosl.org; netdev@vger.kernel.org; linux-
> kernel@vger.kernel.org
> Subject: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
> PHY type dump
>=20
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
>=20
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
>=20
> Map the 200G PHY types the same way as their 100G counterparts: CR4 as
> DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
> AUI4 as DA or backplane depending on whether a cage is present. This is
> the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
> link speed mapping") fixed for the link speed translation.
>=20
> The same commit also did not extend ice_link_mode_str_high[], which
> still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
> phy_type_high and indexes that array with every set bit, so with
> ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
> Add the names of the 200G PHY types (bits 5 to 12).
>=20
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
>=20
>     Changes in v2:
>     - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony
> Nguyen).
>     - Drop Alice Michael from Cc; the address bounces.
>     - v1:
> https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail
> .com
>=20
>     How it was found: by an LLM-based static analysis tool that starts
> from
>     existing bug fixes and looks for other code with a similar bug
> pattern,
>     then confirmed by reading the code. It has not been reproduced at
>     runtime. Compile-tested only (x86_64 allmodconfig); not tested on
> E830
>     hardware.
>=20
>  drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_common.c
> b/drivers/net/ethernet/intel/ice/ice_common.c
> index 90e01eb49ea2..f49197a3b7ba 100644
> --- a/drivers/net/ethernet/intel/ice/ice_common.c
> +++ b/drivers/net/ethernet/intel/ice/ice_common.c
> @@ -84,6 +84,14 @@ static const char * const ice_link_mode_str_high[] =3D
> {
>  	[2] =3D "100G_CAUI2",
>  	[3] =3D "100G_AUI2_AOC_ACC",
>  	[4] =3D "100G_AUI2",
> +	[5] =3D "200GBASE_CR4_PAM4",
> +	[6] =3D "200GBASE_SR4",
> +	[7] =3D "200GBASE_FR4",
> +	[8] =3D "200GBASE_LR4",
> +	[9] =3D "200GBASE_DR4",
> +	[10] =3D "200GBASE_KR4_PAM4",
> +	[11] =3D "200G_AUI4_AOC_ACC",
> +	[12] =3D "200G_AUI4",
>  };
>=20
>  /**
> @@ -605,14 +613,23 @@ static enum ice_media_type
> ice_get_media_type(struct ice_port_info *pi)
>  		switch (hw_link_info->phy_type_high) {
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2:
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4:
>  			if (ice_is_media_cage_present(pi))
>  				return ICE_MEDIA_DA;
>  			fallthrough;
>  		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
> +		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
>  			return ICE_MEDIA_BACKPLANE;
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
> +		case ICE_PHY_TYPE_HIGH_200G_SR4:
> +		case ICE_PHY_TYPE_HIGH_200G_FR4:
> +		case ICE_PHY_TYPE_HIGH_200G_LR4:
> +		case ICE_PHY_TYPE_HIGH_200G_DR4:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
>  			return ICE_MEDIA_FIBER;
> +		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
> +			return ICE_MEDIA_DA;
>  		}
>  	}
>  	return ICE_MEDIA_UNKNOWN;
> --
> 2.43.0

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
