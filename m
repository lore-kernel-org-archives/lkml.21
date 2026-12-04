Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400342;
	b=CT0Yycyt9ux8NEeQipHPoUMBl3jBcIuXxdd6ytrpiD59rJJ7mdZT8wftvDFuy20lsStx
	 utHnmxnqachny/mg1j8z5ITjch2Ha5C25sRp+bAeITx5pmwbQMVNg90Aor4EJFxjZZ0n0
	 zvtbTk3MNVTDNMeQaWgNAGmNmca9YfATuG0UfbtrONc9s9z2B3Xv1Tw1pP/tjRffxWu5r
	 NpipBOO5fkhpooLsJYfWHUBU+hoUJaqWvy1U+fgc4pWA/B+PUy370B4Rwoe4ub6pSRqNX
	 rgBexCGru4nFqQwANzIdbW5zyALxaW3ckxFZdDeTAgsCG9yRoCP6eBtmVsn+c7qcZIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
	b=QrZevhBq61jcuThhlRdrpExgS//h4A+T8aSaJHwmEHH4PzmCynM69C7pNjcXyXjGuHMb
	 231+SwH7gLhNrl2oO+tA4I/p0EJpMG3rSESRn8fJ+/1g2RhCTIRXxq8dY3VQyhwsNP6KE
	 mOMgwdmxjPwS4I7VvtMl7eUFloTjo5WX2UfiGVq8tyD3F575htbVtT4MxKxTwln8yjcyK
	 /3OqiO8tU+b9j+HV/KPsfNzOjz7tyCvdzohdikopFtbEVz5xseYwMHkvzlU0vL8Ou7V7l
	 VKPyp4TnZRsG2RWZJ7YK3CqOxmSqz1L5Rndm9HV5Z1Tj7q5jeXRDtLclIoXr0Dz2kZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iCAGVi55;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EE3606A332;
	Fri,  4 Dec 2026 16:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EE3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iCAGVi55
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796400342; x=1827936342;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
  b=iCAGVi55eLc1gV5hjnXcpn4kA7UFJHIGeqgWm+QVAl31tVrqmHb8fL8e
   xpd2rz0j3M9A391UCda1g5JWpUPmX8Cc21uddXjctWOh7WPTY0nq3NtrV
   0z0i3zIxldEFmJpRDrg/kMapvjchOWYnuHUHbkXLZeGv1bliLwUym6i9f
   RJYsNmI0jHOmkoZUIw67fnE8BMlzc9+zoiw0nWeRTzdgJy8YfeAUCfacn
   bvDnFduVW/jUwtyI26/8/ApUZi5OUfyi7cUhnksOYADwL4IWFlJUSQkat
   lwh2RoStvyygORb4b0PV/NR+Va7KZWdu90qjkpLvwQUPdfneE1k1WU5Kn
   w==;
X-CSE-ConnectionGUID: IbVRJWrPT7SENbfQptJZGA==
X-CSE-MsgGUID: T4KLr5bKSqaAaxSToLtNUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292326"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292326"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:41 -0800
X-CSE-ConnectionGUID: 60pOa2I0SEmko+QcpBji+Q==
X-CSE-MsgGUID: 3k2FsFI8SDmrs3jIZtYq1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14016691"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:05:40 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PO9MoJHssCcF5KO5Zl1llUlAvTmlvsvVCOlK/GtQuETmJqExSD4kLzGhXjoHr5Q9ZYxqTPIWzAv2R79RqB84UzBUpscV/t0wMgZC9gHkXSsBZtuCk6jMA8QVUsJOZ1msXpMvOslUyX/7+bwhsd955D9mSCksNL40tZGOmVc+vmgsp85jF6o45rOk1l1fDgZCraXXntAlT7UuBM5sxUug/vQ306im/Psv1LOoSXeVtp6OIhpMa1eO9RBYAu194cT2+hbwhu2KJDGam1qX6nsZxmq2zxwFvTUnvF0YuPm0M9c7MxbRA14HDQ/1Za8ZJVBaQv+OjtvtpBvmD6jOpZVk9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
 b=DeeXG5ik6SYloanzxrsM500VIO5kPxWeYIEN607ycy4SYTz99+gBRa4pYpcID8+Lh6r6y3Kd1tgDhzST14zFNUM9A/J+cW9NPLGtHGD1bHCR4OJjFwWluqRemqoVdAqApKDsIYefxqzvdIBpCVYNJagBSIGZM5jVWSSijgMA66IvvQpgoRZdIJEPrJDfSTBgJ6omBJt+/wlIUeo4qhxcMATL0Z9jR52AKVNe0uXZrv1mOfxx502FdqBzNFnroXmxSIXllAVznxj2Orwbz3AuddH5BTrZuHEnLKEMdDukJbUZvQ2vxW44hJ0i5k0qwWtZ5KfQbcFNvWPs6KIBoojtaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by DM4PR11MB5279.namprd11.prod.outlook.com
 (2603:10b6:5:38a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:05:36 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:05:36 +0000
From: "Luck, Tony" <tony.luck@intel.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Stefan Schaeckeler
	<sschaeck@cisco.com>, Borislav Petkov <bp@alien8.de>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, "Chen, Ryan" <ryan_chen@aspeedtech.com>, Billy
 Tsai <billy_tsai@aspeedtech.com>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdg4p3ZZQhA9iKYEaRiq+fLgyRy7dNCn5w
Date: Fri, 4 Dec 2026 16:05:36 +0000
Message-ID: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR11MB403433:EE_|DM4PR11MB5279:EE_
x-ms-office365-filtering-correlation-id: e15869b8-db75-45a1-08d4-08df52206f1e
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|11063799006|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: ZI8TEsw0pTidc2mAtRSTA4rCrbPqfDcAkPuOGtNHEab7M66/P0So0wv0GZ+GT7/Gc3YrNKpvTTbdHPg30beQMvOlZoZWpu/2rofupNFtc3XsZkym6OQc2Rgzh2b2Ytk1CC4dr9oI/oV5aS4H8cdgEFPd22PJh7vHdUmtbUCoBVo/x026I/XElySdE6jneoK8/vBXXEUy5r7CxpKUA+TiyzDfSslkRxolDHhV1kVsSxYdL+XGmmjHl+8sTEXr6TaNIB+aXcAGa9Myv7ljYkoJF437Ssve3ApOFuSrHT1SI8H7a9hDJU5D/HfWsWd8jExnOflUcu0bra20nFSRudhGmXFUy04usxtS9OikQN4hUYVV/1icolXmjIC/stml4BkzDpR9ggjCAkAzd/a/m/SPIo/7fWxO9n66qkXyF9FA8bgcrbx3kYW4u07B4R4Z0K+sGHRkT/w9sscEb4lQ0pUDglUv0i1v4FfXsMv4xtCmwBh966CSOeb+YRlX4NhyVKE5IgeoWEOcVPnrnXpgpvLp+CtnPcQDe8YkGrj4iaUoohpdF/loq2qYIKATYjyB1R6jj5Ug+XicAbrRM7BTkSP53XvRSd1zBN1FJY3dIeI975qCCdo8csVZuiOGLlozl45kaLTHIfVqgWQcmcTy6FcRD4KMCYBpuO9FRCIt8JZvmIDCmUbS+xCf0cnkRCUl4FDlPOUQhAOZUWxvAvrIt64oTRZac6wH+inuS8cmazhrg1M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(11063799006)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?i7h/W9Qw2moN+dFwFhFd9ezTSyB3k9GOJqSHMYrTff26lzbaqfLkbL9v257W?=
 =?us-ascii?Q?I0990Kk8xk2BWmGMFHnIw5Is8TyC8sK9+HwqHvR3K5DffUB1AFgt/qfExkA4?=
 =?us-ascii?Q?qrmG80SkwRegNf2fwePOdtTUTgk+2bw4inTWUBf9AP0Yb7gK/xsV+JZTZwH6?=
 =?us-ascii?Q?0JsZHMFdl5zomt2vsPITvIg/GFOIpzqPHK5tw4yCAxlSZImheONKR2Rn58Dx?=
 =?us-ascii?Q?U9jof1f3QoP+Z11b7TnMGDmFVdDUcjXRVmiXC6qNcAOsajXy/h8fF3WEXu0m?=
 =?us-ascii?Q?qJZf6UYGwaz/74IlVtHSdWhFOE63ATqWJQsDLvSP9lPaKC0Fx/GkrB5V9Mjl?=
 =?us-ascii?Q?YEV8yUwZUxkBDZ4O0BW2z7wryaF1cjBcy2mIeWHJpOykeN6tTJ213f9Y3bbi?=
 =?us-ascii?Q?pq1RbCVdz4I6uO1lj7Zwbuy6lvPpz36XZpEr01v1r9UvY7EjU0IbvRzNdQ6o?=
 =?us-ascii?Q?01smUdTGlw1Dz9JudDBNd7C1yiPYEJIveypChyKzjck7zmsimh+GmZNKRHzE?=
 =?us-ascii?Q?EUtNdAm4b1pgQSoMqgsXCiOc5OFl9zVUt3JXqGKTBx7u0agTO2iV6zwh2h2K?=
 =?us-ascii?Q?z2X+j3u/FRI6M0HndbOmZMgvuNUJYMG3y3z/rVsC4Yc8XJOhRMTDCfzJCSBn?=
 =?us-ascii?Q?QxaWVpTXuuPOm8CUVMgwMo04pvO9I03lC896Pji8BIu0nE3HvrgpRwWD7Z/J?=
 =?us-ascii?Q?hHwf8NbzBi8/7JswSrs1zqoCVLlNghfcMCYnDa03WcNPuWcNLHIg9iXk+bgu?=
 =?us-ascii?Q?8Bt1UjUueO5dJS9yeyw0pfqJnk8g7FHFguEbou+PM2lcbrp4lFh4nNSelOEF?=
 =?us-ascii?Q?MMTZBesP5zSxmeAici9BBzW6sQvnwh1ZqvOnddkc5Pmum4DWipnwQBo2+hOJ?=
 =?us-ascii?Q?vk77ii663YnpYKeHclRLOPxMCzjHSEbMheIc9EQWQxZBBwBkqlEsvWQaK2i4?=
 =?us-ascii?Q?PYIh0CujuPQlsce04hK8+4Dwiex0kFFjxFO2Ohc65tFDa14r/NMy2AfzxZhK?=
 =?us-ascii?Q?/NM/6EKvEXyzmIj9zM/fR6Pmpyapn6uYZ0f40VAdU17lmgk2YDWwHeuE+XXZ?=
 =?us-ascii?Q?kulRvQWhd7ugKMQcaOc3kKIU+ixJ+v3WGyTGJjQNIiecxa+Sn2wibPGrRV/k?=
 =?us-ascii?Q?GIrEdAOqWQO4Paa2ewzKXjru90GurjRfiUPRpeZcWUy8PDRlUlPY9briCObH?=
 =?us-ascii?Q?kya2FFQsBm4qvUcTkrRLpHBDKx8dlx7ZMWjO9E+xmiXMNdp05Rc7RPXhpNhp?=
 =?us-ascii?Q?1wRzNRuvN6jmCs+kZCzdxnPALjVxhKKbINGjoCffUPNpiY9EBa1/3pPPDwYe?=
 =?us-ascii?Q?a/nf4o5HjvuxflX8IRL22+JBWskSBzO4jnKX+NRRDwKxKQlwRWK7iLtQgdFo?=
 =?us-ascii?Q?QMaN7PdYWlo7yZpCNb6kbyqw+GK9uP2LfF/oZU0sMDdS4lq8ySbQ4ouBv0oy?=
 =?us-ascii?Q?CwAxROm1wRwqgBOkYhGjVWqn3k/WrQdfdXxVKPOQNMxxzKhD0BcVL3YtK5cB?=
 =?us-ascii?Q?9CCjR50PkueXDr/B1giX8NfJMl5ZKu4J9CXi+LS6T9pkOs+SmM0PNN25UeRY?=
 =?us-ascii?Q?v2Z6ywqSqKReA5kElFwLBbKJNkJZIKIOGumRxQ/EAbPFjkNBvaQ8L4MjIjsC?=
 =?us-ascii?Q?BRLodBLR5RJN0dLA5gxHKpFDuBFQhG/80jICFXodMz+Tl/8Li7nmjRSjPCyx?=
 =?us-ascii?Q?kj+8FzwcSbZFiRpoJUp3yzYBylEHKxInt/FgMMY8fLevUb/x?=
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
X-Exchange-RoutingPolicyChecked: jZ23q2vV318N1oSA5EKd40qwz7xibckV0CCFhgl137Z6U3WfnMCeM9toa8unA9vhrLzhrZQ0DXEQIctDR3Uj27M9Z9QvzQQKLg8BPYWLJZviVBieb4HxQgP2WtjxmAYayoaGcJDBtUvoA61xKzh0VrQ0VXtXee3bNePAIBqnPCYhoRUxqQlTW2EWw9Bke+HUVlJddFgXZT8FB+zzeb0G6cmCPceU2OtML5XsshviZmzDq3PovsogPHl9qPa5ELa7x8CkT6kQCX1tY5Jvb8g6Idyc/kbLNTI1ClpvBohn9Z8e2y0KCSNeOgGUR0yA6CUMR8PlIgwbNLL8iTbTzZIwJA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e15869b8-db75-45a1-08d4-08df52206f1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 16:05:36.5999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uPVNQmSMxLaheX6nTA9ZOXvXdji52mmUA3xl2ITc+edpo30g46iPDS0RBeWb4ANo1+qd9nPQTfPiWkFluXo+kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5279
X-OriginatorOrg: intel.com

> Running an AST2600 without DRAM ECC is a normal setup, but
> aspeed_probe() returns -EPERM in that case, so every such board logs
> "probe with driver aspeed-edac failed with error -1" at boot.

What's the use of an EDAC driver on a system that doesn't have ECC enabled?

Checking that ECC was enabled was an original goal of the "Bluesmoke" commu=
nity
project that spawned EDAC drivers.

-Tony
