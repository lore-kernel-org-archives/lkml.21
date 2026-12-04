Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407131;
	b=H8V6be87OyNP/6o0MSVMBZaoXqodqDtDjwjiU2Ye3LuQLlsK/Odt207prF39lQlylpH5
	 qMGIZGTfPvKTduCPfD5KABU1U6G0E/E9mlckZYjmDPBcAZYxFi2YPmpv6GtYO+1WCpsrS
	 eh0juqFmEcmxDkRWJbIwT1ZXmOVbUnmK3m3I7yAxabKetfvx+yaQHiB8mOMwmluDNpQht
	 qjAr/MknxzuHXs9LrMVw6mg/0nxPTQdJNSXdjWr8s0ES+Emv74XnCl2cQh5bZ47wOadtF
	 eS2oyHJ9RuukUrPeiFx5W6feaml7d9Ii2+PgFx5YsSDgz+HH5lmm7jp+Vn2ogXGC5cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407131;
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
	bh=LS0122erWXkeWyXGzLnNxEAdVVLBEqaqPV/Wr45gdEw=;
	b=WOp677cJ5o1mhW388JlF/1aLqqXM4SRDJcBAaa2bdW+nyzET3cLRK8mDowBpVSkhcQ7G
	 n061EGbfgbxyHIMyCJsHqrFypuik+nsnXUUq55o4MEzm545GZrZGqOnfgVzEbQ+6MV9Ly
	 J2QdZnVCi+I5JhuQag3J3Q2Ww4cThibl0kSNcdU9cM2aAYHv09lIWFrkKp5+uPU1UQQ+z
	 K2Ue5lT6Fvlzuscyy37GIdZ2WnDEHkpJfHy0oy2dEPMZ8DuL+zOQN/Dqp0ew/+qVshDoX
	 mLsKw8zG37CVI5sqSPT2li8rEvoFv13UqTPcU4j4zIeSisY0GDIoh14WnzLuGU1nmQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+v3+DxU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B2606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+v3+DxU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796407132; x=1827943132;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=LS0122erWXkeWyXGzLnNxEAdVVLBEqaqPV/Wr45gdEw=;
  b=a+v3+DxUwC/w12mga9eMkUfl7MM5pO4o/RU0NoVNWp/7kJ3qmBXKHJTF
   +edKcdn4HGJPMETKQhB6Lr06Q7EQmuurKzsPCrka8p3zEV8SI/52gen3G
   w7pV2SrrYuO4sIJRPEErLu0dOx60533fFgK+LVhDB7xFfcwyNInlEzT1S
   iX4c43kNe04Q0AaCMnuZaIp700yg6tXDmRwmqrFB8Q2116u84PwT09Hbv
   dX2SetKvPPTGrS+0hRouZuhyccBW82mKYaEwE+KkAHgY4EczAA4e7GKK8
   WcR1aI8MFHNAf4ZpjAtuV40c85yDgsUyl6ZwQLvaBjadfjSKLLh681g1n
   w==;
X-CSE-ConnectionGUID: CVSYQjLQREeEvA+rMurvcg==
X-CSE-MsgGUID: /I8Gs04pQt+PtmcQViCZ6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5314140"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5314140"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:58:51 -0800
X-CSE-ConnectionGUID: JPQRkcW4R2SgkpSCf2h/ZQ==
X-CSE-MsgGUID: /vvbe7IFTAagyyefDs7FSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14189486"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:58:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:58:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 09:58:48 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:58:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yyCLxKEgS8VneXUSJwdLJJSKg3i96Wr5Nn8blb0sMlKGVflNEJBrNX/SKh2oNHRNUgImmI/LvzjsmU9opgzVjmIEiCesB/5KTIBuBCcMrpvvzja8f6TRqI92S0KFQzs6gIf9Gn6B3BexYELW8nSSpXAa7eHax8nsRKa4bB2R07M/TQC85qgFpLRUNU7AoBUo0mhU/4djH29uIoL9hAgMTPnBcx+i+q7gqAFPqcYWXRYmuFAxVvb6UDBymsA1u1MKpsnMgQ0Zry/HjLkqypGaFZrgvWEJtRNxMvZB8ME3KxuwQaGDav/s+oRNuxZww0foLb7xFuZDyGfa+f2aEVHACw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LS0122erWXkeWyXGzLnNxEAdVVLBEqaqPV/Wr45gdEw=;
 b=ZvgIoOkb/h29WouLQZ+wI4A0ZKud0gJmc5dgpP9q0+Pb1bE9oilwuqU3ZV//syuV0q9x1tYfQ9HUo50TQvo1QHVcUoh4toE2nenlrBF/ekeWjeFZIhHQCNNVf7Sj5KGh+7ejL4RbYVbfAwNzIvNCJRnf+02nmsGQchD6+XplvjE83BGmKch6jgpsCNJZqNpIzY/UnlwPttyBSIX/0xUbd24Y2KaQukCfRnYX+voloYWsmRZJHhrtOS/KOfCPC/6VmzUPmNx+8uoj9K+a7LiVCR0adL/hF2nM6Vs9pAyEAmFbQ2mBH6hPYrwv+8wTrNdEjH8liTn2zpEuD31nwS3dVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB6878.namprd11.prod.outlook.com (2603:10b6:510:22a::7)
 by SJ0PR11MB4847.namprd11.prod.outlook.com (2603:10b6:a03:2d9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:58:27 +0000
Received: from PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca]) by PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:58:27 +0000
From: "Sun, Ning" <ning.sun@intel.com>
To: "Hansen, Dave" <dave.hansen@intel.com>, Thomas Gleixner
	<tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, "H. Peter Anvin" <hpa@zytor.com>
CC: Frederic Weisbecker <frederic@kernel.org>, "x86@kernel.org"
	<x86@kernel.org>, "tboot-devel@lists.sourceforge.net"
	<tboot-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] x86/boot/tboot: Fix off-by-one AP WFS wait count and
 timeout check
Thread-Topic: [PATCH] x86/boot/tboot: Fix off-by-one AP WFS wait count and
 timeout check
Thread-Index: Ad2C2FzG7ep2lwRcRBmL74SmrnKIagBK/noAAATsOIA=
Date: Fri, 4 Dec 2026 17:58:26 +0000
Message-ID: <PH8PR11MB6878B3FD8E438DDB71C11444874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
References: <PH8PR11MB6878E3E31D150EF91A22B361874A2@PH8PR11MB6878.namprd11.prod.outlook.com>
 <b7a73c94-07cc-47a8-9666-7bd028effde6@intel.com>
In-Reply-To: <b7a73c94-07cc-47a8-9666-7bd028effde6@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB6878:EE_|SJ0PR11MB4847:EE_
x-ms-office365-filtering-correlation-id: 49eaae8a-07ef-4054-c11e-08df5230329e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|18002099003|4143699003|261009223027099003|22082099003|261026140227099003|261022075727099003|10067099003|56012099006|261028144727099003|261021123027099003|261026121527099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: xfLmBwmvaHf9Xif2J+VNXDFISwAjYf+Er2csRCnwf2d1N08hO63MubmE+VBACYYtbJAokwIvJtdLKiHoWGXEsEq/D6iALJYwMh6yfSJEt5EiRmekNxl9S2BjI7TejjtnEpwO8nlkcfjYZspulPJzmCtWTYMXvssni1TPV98nArfEX9qseGIVnkqoQ9RNwxMnrICj6fulfKMknSoF+YTs2chkpuOT9JMMCVbxM6LsVVxwrwNRdqfneue7Una6y6hat1orPcxBUXOpljnPPNOrq7r4DUBlblrx3Ub0YhgvGq+wDcL65walr1R4oMwtIjsRJU11b005ebiEGOw2O3IfsqCQWFRwx/qeEt5z9WLhDNCo5uCFOmQnQvgCx0p2to12IN279GvxRor1HG7r/z4eKtQyoN4tz+ng18xcqeZ+/mGph12bkT6bqvCl3f7OZFyz/Hmho89S//YtB5H3TS2cTyeGBHrjK65jS5uf8jl5YCDYp+CADDZuDv6qFJL1ZWmJwrzyAygIzBG72NuBp7PzSdA3agWuoKkpV6Z1vFFMcm3+psu9xudnGYJJpodEZ4AelVSAiWoJbPBlRsUW4XJRn1xTzbGZvV9mkVDdyAFQnICxJ085E+vZrH7jYaT/q+EW9TJmYVP0zRcaGXmOC/DBGbxU1NOKr7pD1dlzXLmyGReCR1OoqAIF0ghwl0RPn7Ij2Z20wkzMBZKupEgKemUpyow7PFNxBN1MFHny4Urbqzk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB6878.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(18002099003)(4143699003)(261009223027099003)(22082099003)(261026140227099003)(261022075727099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K3V1QmJ0Um90RG1hd0pQT2R2bWFOaGJyMW5lQzlXTXVuZDZSampDYVo5OGYr?=
 =?utf-8?B?VDdXWVcrOW8raXlJdXFzd0NMUUtQUE1Dd2wxWkF5dVdyWDFpWFQ3RUtEWVpH?=
 =?utf-8?B?Lzh4UGdTWnZGOU5WbXJOWEdQRjJuTUNwUXBJMTZoU2t6WEVoM2FJL1hiaVJD?=
 =?utf-8?B?a1c1dE9kZlZEMHBQaWpQcUQxazFJNXpRV1JhcXNpQ1BCVmp0TmJmRjM3NjBv?=
 =?utf-8?B?NmZ3emZ6UHRvUGV3R1ZpUzdlYjU2MHl6WU1xR0twUHJ1b1hQY3FQeG5xL0Jl?=
 =?utf-8?B?WEVjK2pYWVdrdjdmRXd0Vys4TXg2QTZnM0ozdVRieGkvV3lHbEhiM1h2SmJa?=
 =?utf-8?B?VFRURS9MNXp2VDlKMkRDM29SQkp5VzhSdEd4ci9XMVpGL2wvQWswQUowUFVQ?=
 =?utf-8?B?dUVyWVRGcVZjTkFMNE5qM2t0YWJaK3c1S0JTQU5QVTdHRnYrTDQ3SXhYQU9U?=
 =?utf-8?B?cDJaNGVRdnpNTitsMnRFWU1xQXBiQUdoWHdYR0RVYW9XMmNoSlMzdjM4eU85?=
 =?utf-8?B?c0Y5SGlSL3BIN0ptQjhJT25aQkhEbVBJS0grSW1Wa1lVYTZpWStQSEtGK1FM?=
 =?utf-8?B?OXZjNFMzak9MU2Q5UlZTS3lTV0doY2tYeVJ4bmN5elZvVStqejRUamlXOHZZ?=
 =?utf-8?B?a20xK1BxOUNiczBDQWhuRmp6KzNaRFZ5blNyVE0zSkZXNHFBRWVuY2txQmVE?=
 =?utf-8?B?d2tEc3B0TCtWOVVMK2NNRVBMSUF0MVdvZ1FzSEJ3elhpMWZMQS9UT25LbzZK?=
 =?utf-8?B?ajBXZ2pjWjJMK0kxWUYxMWNNMWFwU1dWalJ3YlVDS1FydWpTYnNXbkE2RWhi?=
 =?utf-8?B?NnpUWDRXUXpMYmp5VFRjM3Zna1lMdHBlVkI3NFVjREt3SkdnTlYyTmdVMUlr?=
 =?utf-8?B?TG83OTZ4VklwcHJDa2MvaGZOY21LL0xvTFBBR0Y3dVdSQnZjcDNEWEp4T0RE?=
 =?utf-8?B?U0JpNTZCNjlEUjYxOW9xQ2ZMR3pzNVI4WFE4TUd3TWw2QSszWktCRklBbWxl?=
 =?utf-8?B?a2dFV25aTVpjSjAvTWlEdVFLMlZJMTl0LytCeXdWSXN5WStuTzVyUGNGK2ZQ?=
 =?utf-8?B?eFI4RFduTVR6V0EwWGZYdHJrbzNLYm82bERaVmUyMGdjZ1lGcUVXS0lFZGxZ?=
 =?utf-8?B?M2d0YlkxOXAzSjQvTEpRdXdLT2VDYis5ZWExZllWdVVmOVc1REg5aEFsbFlP?=
 =?utf-8?B?enJkL3ZSdnllK0VZTmZxcHNhQ28wNU04QU04SkswbU9ybnM5WkMwTlJzOWtz?=
 =?utf-8?B?a3pnNGpYZ05hNjdGamw0VVdxZy9QOXVlcmk4TU9DMTVoZWZHbzRJVVVBaHI1?=
 =?utf-8?B?L0dTRkgzdEZQZzFPSFBSeVVuSjZxSWd4Yjg4YzAwRHlSanJSLzFDMnMxUGxu?=
 =?utf-8?B?cDFVWDlZYStENXo2K0tGNStJTWxmZEhvdVFsZVJLRGlBNnhhRWhmdEJBdXkx?=
 =?utf-8?B?azBQZmV5WjlHeW9TS0pmSFR6VFVHa0Q5UG9ySlFqTUxPZDFpVC9TZE5oU0Nu?=
 =?utf-8?B?WVFFc0pIa21aRzNCQzl3THNkbGpPUWZLdnZVSHRPZDJNU2tseDhNN1h3b2di?=
 =?utf-8?B?NVpHNlFiMVNJc0NCNnFyM3NBY3h5dElmZ1RVRDFsNnByUE8zdU1RaFdoUm8r?=
 =?utf-8?B?SFpFeEtxMDNOSUcwc3ZKYU93VGs4ZUxLTU5vOWordW1HZDR3N05NZ3VxcmlF?=
 =?utf-8?B?N0Q5ZWlxVEE2dTZIbzFkcG9xZ2NhT1BScmxwaHFvd1VHWFVlSWhPdi9CcmVC?=
 =?utf-8?B?TlkxZklseUVFL2tzZndnR3Rla04xQzY2QW8vRi9tYXB3S3JLb2dNKzZ4ZnN6?=
 =?utf-8?B?UnlWdENFMUczTE83MGsyWnI2alI5Z21qTEY3ckRBM3REOXpBN0N2c2ZzckxL?=
 =?utf-8?B?dmpwdHozbnh1UzgydFVBNlNWdW9yTkw1SVdVN1VBRlR5NHF4QTAzc1dGWlVn?=
 =?utf-8?B?ekpLdjBGYVh5T0dtTEc1SFlybE9HVlRGY1BlZVFkUTV2QjQ0NFU3UTh6WnB1?=
 =?utf-8?B?S1pNYVQ4Y2lVeVczNnpGRnVpV1Z4bWFoaGtPdktVSjhQaEVKVW9TYjFDU0dz?=
 =?utf-8?B?dDI5T1NZYXNzbGJTTkdmTGNIYnVCckNaV3ZJVzVUZkxhUVovelRhWnZVQWxs?=
 =?utf-8?B?MStuZTJkbFoyVlhCTUpSTHZIWis5VVdaMzhZY2Nnc21uaWVDZUJWV2xUeTFt?=
 =?utf-8?B?c2E0U3h6RytDMEF5UXpnZm1WaDhtYTlxODBwZHJ0dDA2SFZCdkRYTzZpMFNM?=
 =?utf-8?B?S0drak9WZm5NZWxuZXpUSm5JNUJvVTlRYWkxVjJMU2NtSmpLVXVCejhWRDAv?=
 =?utf-8?Q?mjCRsA8uMrJj6JX1pg?=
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
X-Exchange-RoutingPolicyChecked: ins8ZCCAq3NrHm2AjEE3V4drkkUh45Ez50AegdOrvcYCn9uM+eBpPIQADIjWmdvOoOBG1xSCJWPFXh26aU69/SHEw31fjN0b86USYELP9eGXx6znQnf5eajGEmq7t+6hRoAQVDZO4MYYV9blRi4V+Pb+rZD/7q0qfRvZyLxS/Mi5ghxXGFlKqEFyh0QeP/IBUnEEu+TxrxBlNVEzmNYzSp5fVasBPJsT2YP3VaaVQE/pRspzf0ZTyy5cgW4Tc5p1o49uLq0Rze3FM3FnNgx/u2HwgjvaO8rgOgCApRNqt6/hoEqRJ9CvNuDA/DaVwEdocVA4tjJjZXGB67xCTvu2VA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6878.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49eaae8a-07ef-4054-c11e-08df5230329e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:58:27.0683
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: df9N/GnmxdOlY4YuC3lsQgjx1qyFouRD4fHqkH4Pzvgkw+meeDYHQUQgHs4u7ZTInI4eilUBnNgaNfhRUsQPmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4847
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIYW5zZW4sIERhdmUgPGRhdmUu
aGFuc2VuQGludGVsLmNvbT4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IDc6MzAg
QU0NCj4gVG86IFN1biwgTmluZyA8bmluZy5zdW5AaW50ZWwuY29tPjsgVGhvbWFzIEdsZWl4bmVy
IDx0Z2x4QGxpbnV0cm9uaXguZGU+OyBJbmdvIE1vbG5hciA8bWluZ29AcmVkaGF0LmNvbT47IEJv
cmlzbGF2IFBldGtvdg0KPiA8YnBAYWxpZW44LmRlPjsgSC4gUGV0ZXIgQW52aW4gPGhwYUB6eXRv
ci5jb20+DQo+IENjOiBGcmVkZXJpYyBXZWlzYmVja2VyIDxmcmVkZXJpY0BrZXJuZWwub3JnPjsg
eDg2QGtlcm5lbC5vcmc7IHRib290LWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldDsgbGludXgt
a2VybmVsQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSB4ODYvYm9vdC90
Ym9vdDogRml4IG9mZi1ieS1vbmUgQVAgV0ZTIHdhaXQgY291bnQgYW5kIHRpbWVvdXQgY2hlY2sN
Cj4gDQo+IE9uIDEyLzMvMjYgMjE6MzksIFN1biwgTmluZyB3cm90ZToNCj4gPiBJbiB0Ym9vdF9k
eWluZ19jcHUoKSwgYXBfd2ZzX2NvdW50IGlzIGluY3JlbWVudGVkIGJlZm9yZSBjaGVja2luZw0K
PiA+IHdoZXRoZXIgdGhpcyBpcyB0aGUgbGFzdCBzZWNvbmRhcnkgQ1BVIGdvaW5nIG9mZmxpbmUg
YW5kIGNhbGxpbmcNCj4gPiB0Ym9vdF93YWl0X2Zvcl9hcHMoKS4gSG93ZXZlciwgdGhlIGN1cnJl
bnRseSBkeWluZyBDUFUgaXMgc3RpbGwNCj4gPiBleGVjdXRpbmcgdGhlIGhvdHBsdWcgdGVhcmRv
d24gcGF0aCBhbmQgaGFzIG5vdCB5ZXQgaGFsdGVkIGludG8NCj4gPiBXYWl0LUZvci1TSVBJIChX
RlMpIG1vZGUuDQo+ID4NCj4gPiBDb25zZXF1ZW50bHksIHRib290LT5udW1faW5fd2ZzIGNhbiBv
bmx5IGVxdWFsIChhcF93ZnNfY291bnQgLSAxKQ0KPiA+IGF0IHRoaXMgcG9pbnQsIGNhdXNpbmcg
dGJvb3Rfd2FpdF9mb3JfYXBzKCkgdG8gdW5jb25kaXRpb25hbGx5IGJ1c3ktd2FpdA0KPiA+IGZv
ciB0aGUgZnVsbCBBUF9XQUlUX1RJTUVPVVQgZHVyYXRpb24gKDEgc2Vjb25kKSBhbmQgZmFpbCB3
aGVuDQo+ID4gb2ZmbGluaW5nIHRoZSBmaW5hbCBzZWNvbmRhcnkgQ1BVLg0KPiA+DQo+ID4gRnVy
dGhlcm1vcmUsIHRib290X3dhaXRfZm9yX2FwcygpIGNoZWNrcyBgaWYgKHRpbWVvdXQpYCBpbnN0
ZWFkIG9mDQo+ID4gYGlmICghdGltZW91dClgIHdoZW4gbG9nZ2luZyBhIHRpbWVvdXQgd2Fybmlu
Zy1hbiBpbnZlcnRlZCBjb25kaXRpb24NCj4gPiB0aGF0IHdhcyBwcmV2aW91c2x5IG1hc2tlZCBi
ZWNhdXNlIHRoZSBvZmYtYnktb25lIGJ1ZyBhbHdheXMgZm9yY2VkDQo+ID4gYHRpbWVvdXRgIGRv
d24gdG8gemVyby4NCj4gPg0KPiA+IFBhc3MgYGF0b21pY19yZWFkKCZhcF93ZnNfY291bnQpIC0g
MWAgdG8gdGJvb3Rfd2FpdF9mb3JfYXBzKCkgaW4NCj4gPiB0Ym9vdF9keWluZ19jcHUoKSAod2hp
bGUga2VlcGluZyBhcF93ZnNfY291bnQgaW5jcmVtZW50ZWQgZm9yIHRoZQ0KPiA+IHN1YnNlcXVl
bnQgV0ZTIHRyYW5zaXRpb24pLCBhbmQgZml4IHRoZSBpbnZlcnRlZCB0aW1lb3V0IHdhcm5pbmcN
Cj4gPiBjb25kaXRpb24gaW4gdGJvb3Rfd2FpdF9mb3JfYXBzKCkuDQo+ID4NCj4gPiBUZXN0ZWQg
b24gYW4gSW50ZWwgVFhUIHBsYXRmb3JtIHdpdGggdGJvb3QgMS4xMi4yIGJ5IG9mZmxpbmluZyBh
bGwNCj4gPiBzZWNvbmRhcnkgQ1BVcyBhbmQgdmVyaWZ5aW5nIHRoYXQgbm8gdGltZW91dCB3YXJu
aW5nIG9jY3Vycy4NCj4gDQo+IFRoZSBjaGFuZ2Vsb2cgYXBwZWFycyB0byBoYXZlIGJlY29tZSBy
YXRoZXIgY29udGFtaW5hdGVkIHdpdGggQUkNCj4gZGV0cml0dXMuIENvdWxkIHlvdSBjbGVhbiBp
dCB1cCBhIGJpdCBwbGVhc2U/DQoNCkhlbGxvIERhdmUsIGFwb2xvZ2llcyBmb3IgdGhlIG5vaXNl
OyBJIHdpbGwgY2xlYW4gdXAgYW5kIHVwZGF0ZSB0aGUgY2hhbmdlbG9nIGluIHYzLg0KDQo+IA0K
PiBXaGF0IGlzIHRoZSBlbmQgdXNlciB2aXNpYmxlIGVmZmVjdCBvZiB0aGlzIGJ1ZyBhbmQgb2Yg
dGhlIGZpeD8NCg0KVGhlIGJ1ZyBjYXVzZXMgYSAxLXNlY29uZCBkZWxheSBhbmQgYC1FQlVTWWAg
aW4gYGRtZXNnYCB3aGVuIG9mZmxpbmluZyB0aGUgbGFzdCBzZWNvbmRhcnkgQ1BVIG9uIEludGVs
IFRYVC90Ym9vdCBzeXN0ZW1zLCBhbG9uZ3NpZGUgaW52ZXJ0ZWQgdGltZW91dCB3YXJuaW5nIGxv
Z2ljLiBUaGUgZml4IHJlc29sdmVzIGJvdGggaXNzdWVzLg0KDQo+IA0KPiBXaGF0J3MgdXAgd2l0
aCB0aGlzIGZpeGVzIHRhZz8NCj4gDQo+IEhvdyBsb25nIGhhcyB0aGlzIGJ1ZyBiZWVuIHRoZXJl
LCBob3cgZGlkIHlvdSBmaW5kIGl0LCBhbmQgd2h5IGRvIHlvdQ0KPiB0aGluayBpdCBwZXJzaXN0
ZWQgc28gbG9uZz8NCj4gDQo+IEZpeGVzOiA1NTI3YzIzMGYzZDcgKCJpbnRlbF90eHQ6IEludGVs
KFIpIFRYVCBhbmQgdGJvb3Qga2VybmVsIHN1cHBvcnQiKQ0KPiANCj4gbGludXguZ2l0JCBnaXQg
c2hvdyA1NTI3YzIzMGYzZDcNCj4gZmF0YWw6IGFtYmlndW91cyBhcmd1bWVudCAnNTUyN2MyMzBm
M2Q3JzogdW5rbm93biByZXZpc2lvbiBvciBwYXRoIC4uLg0KPiANCj4gTXkgdHJlZSBoYXM6DQo+
IA0KPiBjb21taXQgMzE2MjUzNDA2OTU5N2UzNGRkMGFjOWViNzExYmU4ZGMyMzgzNWFlNw0KPiBB
dXRob3I6IEpvc2VwaCBDaWh1bGEgPGpvc2VwaC5jaWh1bGFAaW50ZWwuY29tPg0KPiBEYXRlOiAg
IFR1ZSBKdW4gMzAgMTk6MzA6NTkgMjAwOSAtMDcwMA0KPiANCj4gICAgIHg4NiwgaW50ZWxfdHh0
OiBJbnRlbCBUWFQgYm9vdCBzdXBwb3J0DQo+IA0KPiBidXQgdGhhdCBkb2Vzbid0IG1hdGNoIHRo
ZSBTSEExICpvciogdGhlIGNvbW1pdCBzdW1tYXJ5IGV4YWN0bHkuDQo+IA0KPiBXaGF0J3MgdXA/
DQoNClRoYXQgYEZpeGVzYCB0YWcgd2FzIGluY29ycmVjdDsgdGhlIGNvZGUgZGF0ZXMgYmFjayB0
byAyMDA5IChjb21taXQgMzE2MjUzNDA2OTU5KS4gSSB3aWxsIHVwZGF0ZSBpdCBhbmQgc2VuZCBh
IHYzIHNob3J0bHkuDQo=
