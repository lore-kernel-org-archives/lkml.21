Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796363734;
	b=WAM/f8TxaN+XdA9onr/uM1JdRg6eM51/YzFYBkvmMAAaUSLH6R0Z4Qawj9y0Stnuou+Q
	 osFRoCJIgIt5S/ES05xX6baCMThrLKFgVoXHyrpkkMkCQUJlQyDbN7YhFKoygaBmlVKjQ
	 zSHuttW2uOmquPOtcssdgaooC9O+bLY0grZxtu0yXuCzd+v1RJoR10YR8nicZNFLCbrpP
	 l1lUOnevAfLSPZk/of+ElBpDiyANEM+zrDs6X+sJQOybqP8euLtZdXNxlxyZKiea3z/+z
	 KPnRAjNkSTDqc0Bra2mFBIM73KtxriLxnuTWgOiKtffUEJTeq8hAB+hkxtuKZbH0Bqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363734;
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
	bh=rPWTLJ4XJxMlMgfJw+RTwLDo2KocR7bfDZS/+9oW13U=;
	b=105rS6xZq+sIa4cHrtyYVudb97GbaezLLqhtmoD4/JGjrK0p9heBEH3yfd47JPrD7xE2
	 jDs2lOW6v9yKrvc3Iq3/vHAatDYI9EHCFUTarUFAOv+K4RGbfGsyqeQwgBZR8lQp8eFlb
	 /jqhH38BPjgtVQQwrIyuQk8bKtOSSxYUytZh79yJQ8fLTlg+MI6QEUb/oJOdX109BG2gI
	 DQRnmGIuu72owMLKM+isKP0d+avPwCpt5c++yl8XiqlHONZTcNGkyyNJjM1ocju45YTSb
	 FYeE/y4K0Nfyb6ngR4O18fLkgbmpdOuA4ieqrIQWEi80Yfer0DgorrE0DGYIpIqKsTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8BRS5vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013C3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8BRS5vc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796363735; x=1827899735;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=rPWTLJ4XJxMlMgfJw+RTwLDo2KocR7bfDZS/+9oW13U=;
  b=c8BRS5vcr3z7XtGlvlB5vJHPjq5D6x1r2bM6wB8mNO1mWqraJb6+f2VD
   ixReRXofF37IiMD4L6GZdHy7Tq+qW3GUYV50OCV6sjf8H1UAnOAKMx5P3
   JeiTDHH1XhREuaXSgkyE/tIe4xusLqQb4D2UIjdfZQobPx/RshLnuMmpq
   5onOcfwElHetAwXJJP5LmnISrJyb5C1a7ITvU/0PqRXsZjPCN04KTeQ4P
   eVByJW2p0Ya/076XwD8VD7Keqo4a6WwoInapf1UJrmb3HeftPG9vNR8JT
   l39B6Ou2oBOrTYIMJLzQNnqiRMwyzeFbw/w69Ci5GsGem6tnJLQW+KWNP
   A==;
X-CSE-ConnectionGUID: by47mqrcSV6g1P4tg9vX8Q==
X-CSE-MsgGUID: nhbsCLf8Q166PFpphIYrAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5253675"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5253675"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:55:34 -0800
X-CSE-ConnectionGUID: iCB5ECmHSWejrSlOKuAFNQ==
X-CSE-MsgGUID: it9kLFg+QCaY371giDzSBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13858270"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:55:34 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:55:32 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 21:55:32 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 21:55:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IwbvCPWFZPJltOTaG/EiZzpPU4eDJTUa1kFknVAghtX4oFcBvttlkVzLVvVzr38XFmib6Ssrn/JhESuGuUlBQd8kFAg+eDEts7ajhW32aPYsueIrPpRTzYcXSBV2DeWTrjAQSXredL5L/J6Wl9ogYeyEF1Ej3ZcdwmhXbFMytd3gKsQ7C5MpIGuzZJV7GnkOfx1vWtMFZVE04fUeL19dnbSXFIdBoGJSNixNjA0wmMtfjrAmiIwBTufX5tp9AxRIWxXPnTm58Mxbm8I7DT1kAFowuN5WTAv8XvWznteI9GIuGCk0VqmLagbNE+l+6z9rSrQ2GkA76WhY8wXSfzGkrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPWTLJ4XJxMlMgfJw+RTwLDo2KocR7bfDZS/+9oW13U=;
 b=TzlzzKY6y/EJ6WP+pwg2+TaNqIlqNopQYjCj5A9ObUO2wNeEXK2C2mBzhLLkbkoLzqiOsaXnudUffZCsU4vPyPMoHbA/CKzCmLOMkeGn7E3rSFxuWb3oB/4LIuEil2mGHm9fEaK1x5pNlPvQ9wOtFnpK/M1J8bO4eDzAhWEsk6wG3iucEgqr/fcbTXY/VYSJR6QD7O+Kk1ManZn0lpPqd+gZub28j1Pz0CqfAesi/IbLANmFeWhINnvHgMr8AHH6glABzf1RcnKLXbqFDNhDqi5sWHq+DOewbpPZXj6idkvroVCowg02EyPQUiKFalt7wfQzXqrvVPnM7hnSngnx4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB6878.namprd11.prod.outlook.com (2603:10b6:510:22a::7)
 by IA1PR11MB9472.namprd11.prod.outlook.com (2603:10b6:208:5ae::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 05:55:25 +0000
Received: from PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca]) by PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 05:55:25 +0000
From: "Sun, Ning" <ning.sun@intel.com>
To: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "Hansen, Dave" <dave.hansen@intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>
CC: Frederic Weisbecker <frederic@kernel.org>, "x86@kernel.org"
	<x86@kernel.org>, "tboot-devel@lists.sourceforge.net"
	<tboot-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2] x86/tboot: Fix off-by-one AP count and timeout check when
 offlining last CPU
Thread-Topic: [PATCH v2] x86/tboot: Fix off-by-one AP count and timeout check
 when offlining last CPU
Thread-Index: Ad2Ds9RuoW2ZiP01STCcVPMd2pz3SQ==
Date: Fri, 4 Dec 2026 05:55:25 +0000
Message-ID: <PH8PR11MB687866155C75835120FEFB5E874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB6878:EE_|IA1PR11MB9472:EE_
x-ms-office365-filtering-correlation-id: 09d01f0f-e698-4b17-1252-08df51cb30fc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|10067099003|11063799006|56012099006|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|38070700021|261026121527099003;
x-microsoft-antispam-message-info: y/9wcTdVEhg1bmukuQxJv3WiMEVW6axK5EocCu0Z0Hc6xY3nbD4yBkLe93GMfbI3K3a3VaLr8RJBaGxNxVts9GlXpAoBJpjQo/51TN+0mkOiQtrkusG05iImzSDt10AlMd9LDqN8sX4JKH2izb6L+0Auoe29EK8WS6i3v++j5JgR+aj6F2aMLq7h/zNQ45SkYj80w8S7itF0LLjHbXeIKY6tz48vQ6UnxauUsBuShUIUzluxJkG2wCvuqjH6cpJTe5XJL2bYt5wirIWuEJJD2xQ6K4s2XU5H/QIpzCmKxtGDpgXnqXLb5RMY3b7afmmOBS3YyI3dZ9KcPSTQAIbOgv9kZN8IC7gsDnZVuc13RAfCKWRVnh5o3T1cUu4U9/2I7AaqMOSvrUkpIGKO/bjmNCYbcAOImoaR8j7P8TEpEoj021lQnl1v1UsZ8ulbEnU8USZqZ8SPpbWIuT97N7ejv9ig03GlH63WDVBdK1b91WpqMRkFVZCYcpwamjDuxdYNoKwvsBLnpGaaGYpSCzhSzgkhClmDYoWQ4FOsIWWSgJLCZQVut7vM0/HVV9Mt6E1LbQlTg6wLZV/pJRhp9NCEsOFfsrzqrqbYFlclErUaJxsjtpE2SKywcE9mQBk7BRRfwMokNpY1JLP30PnBjYHxEsmKRqik9UNnmZ4DLVv5uOBfCezEqI9gAeWoCyjkM1zZPLAP5K0sBzjukClKHjKonAOpYDFUPE3M2vSoZfU5N0k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB6878.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(10067099003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(38070700021)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?/q2N+/mNGB6PuJztac+EVh+yAf5yO1G3vQxYlQv9sxhDUZdIeaputBCp1IMa?=
 =?us-ascii?Q?ZGoqbwoNGtwsULrejnVygYZ3C+8L8a4m3GmDaXbhpkW09y1RUph00mOYKBU5?=
 =?us-ascii?Q?GeY5eazmYRElaNVVdMafm4np07gzKgE5di2wXuhZ2pzblUSbLiijCIekT/Nn?=
 =?us-ascii?Q?GCJI6ggEsN7Ega4Rlw6VbMjTsp5o8HuPage9o6I23MToxfhNpGYyG/smEV2S?=
 =?us-ascii?Q?dpD1O16NYtZkBHGcAqlAn5uDoSrDLKfi2DO8D/9zSFAyRKRux6i8vp8hQVOA?=
 =?us-ascii?Q?yETeId+4OQiTXt3jRm3UmR7pYtRpTPyPibFMTEgNtcoygxs25GpMlKs7aSS0?=
 =?us-ascii?Q?KVQ7SHl2k2Sv3nwve+kYUqkGLFWBbhLya1WB+LhuUx+PQ3movROSZ0BV2Br0?=
 =?us-ascii?Q?z/UHzZdD2r8Ea9Y7ODFQHOvwSWrg09bRJ2Ac92Q4WDKGp7zr4JG/gd2/IGep?=
 =?us-ascii?Q?IHh43MUKebWzAV5OJJO38/WPT+cGWG5Dhnuwc5qLtfDRQdkyQ5iqFaAyjLHy?=
 =?us-ascii?Q?KSRz9l1LfI5ip2yqXGfe7ROaDJJU3xpH7t0BrcIg9zKZ47zcARfyg+lFFgW7?=
 =?us-ascii?Q?lXuKvOiem6ym+evQvCnqvGrN+Wl/Joz1ZFh8MXZ2W0anREY+4J2O7cPHj+7o?=
 =?us-ascii?Q?Map6WrdywJjfY2DjmHx45wCZr07QK0EiGJtZM2u5+4JdKz0CQQkb+FyxZPw8?=
 =?us-ascii?Q?BTaWTf4HZpNXgIYcvmw3It21Ki9LPk3dYDuCeVbR8nrkAAK/5KZ7MTNmeSZO?=
 =?us-ascii?Q?xv66EnJvqh+B+h81un7rcpKCggjHmquWQeUSyiFSi/i2cR9qdbsqoZANgpWj?=
 =?us-ascii?Q?xtHUAeOAhrJD1wpM/IoIlWvPJZOyO68AUqcyiANId1h2F7CTyMtT/7SI06Qz?=
 =?us-ascii?Q?5tm4zIO6mzeBk9uBGVWg4ntgiCA/40hPpp08xxUDaPCu3o1K1JoAWKbQwrR/?=
 =?us-ascii?Q?L9RUa4JNMGWQ9dy09cKgkhHefNQCoLrJ0czPEflV9WOfVwFKGSI5aZV5TEcm?=
 =?us-ascii?Q?Xt4tkQP/kqwpAzNBhJai5KRzpSpDk19bWa7305BFZdfwZCC9P4n3iQtc8eZS?=
 =?us-ascii?Q?3aVsmIZtZi3OMOMcH6gqn1DxHn8eK7wI0BfprS3mHxMf1/0sQWZjlqkxaFqw?=
 =?us-ascii?Q?MheCLPwZG9mOncjQCmjSPgQ6M7Vcu/TKlyKr+gpemWY5dUMoEVThA1gRqmww?=
 =?us-ascii?Q?yJDAZC0btORXUIOY6kUpzXgIolJ+oe20BthyCmOIhZGsAlXDeNs7FrxcU0+P?=
 =?us-ascii?Q?+9xEO9PReyc5PSvD8Zu9ACWx63i17qN11oMA+DvkDha68Q9E3FmDiOmvEYKx?=
 =?us-ascii?Q?/ctYqTCqMimoZ0XlZMxDQId1H5e8YBNjcdjoZgDIAndu3QXxJEvJY6u8XL4O?=
 =?us-ascii?Q?75zlRvaqfeILUTu2NC902y6z/TWoSaA2yRx1A3/n/884zx0ywgBBaGN/LXM+?=
 =?us-ascii?Q?1iRL1uUe6WCvry2ZWqKukM8alqLMBaBBuptt0p9gbSJIQkAJ5vKl5wcH/Zvm?=
 =?us-ascii?Q?QDQkKX4/WPgsgKU6aNq5OsYmhrQt0jBkfVLzULTOhjNinZxR/Z/VY51OElaU?=
 =?us-ascii?Q?pn51WKxfiW2LlWovpyE3hrQedvJcZ4tbfWrKhmD0cLqwyQBRmbwlJNt/tVoN?=
 =?us-ascii?Q?j27Ps7eOHSaRV4Rq8q4TWZDH4/PIKorhUAPmw5aLv2aeKATQEZmFC7nAXZbH?=
 =?us-ascii?Q?IyjsW4VVEYaPjUlHbzOjkEZnlQsqh461xd8qEPWaEnAqbgWN?=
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
X-Exchange-RoutingPolicyChecked: gMBQ+lQ9x0r1kz9Pfvq/2tIdEwfkrFXo8DzlzwR9g8SVEZjhfltejv3UimxK11s/vJKiptu9+Ian65MfYdtGKaQc1bCuuzecehael+X8GGfBEbAu85OaMlRWGS03KKGjSp87F2H9sZP7mgno/ssxPZThEv0UaoR3yh3E5i7K4etMtVSui3F3RAYYLI73ck3loXdDnOyP81KBTlyb05LdMfkeCmd33Zw0ks0bmOUculMTN6SGT5bVKkL/G1VwyI/M63+YdtJqyPKI5RkPAXfmermknoeAWSLG5GXCyPEHNo2G2QT4bDovGDzDfJ7Uorn46y3xf4T7uJgjiicWebbxHw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6878.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09d01f0f-e698-4b17-1252-08df51cb30fc
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 05:55:25.1336
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sfA0lF4kaxT03YA98B6BJR/ZA96OEUMGYXPdhHHhqsLNstUYU1DjUC8Yn1VrSn4sit48LFMSuQM6JTnz+/lZ6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9472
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
v2: Resend without Outlook line-break mangling.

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

 	return !(atomic_read((atomic_t *)&tboot->num_in_wfs) =3D=3D num_aps);
 }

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
