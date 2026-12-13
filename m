Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168620;
	b=4a9OSnjO/CuZ0FjW6sf++E/8cmUav5CDoOSfcIZ898uoDBR+eAHYXkmUAX1MPfKu+fci
	 12psbU5R3PdtVVpyHuSySNe04fCHbx8EK6avxj0DTkO+ghwOUchLJOK4wZvoGGchFH73c
	 PNz5w9PtLqZpAO81UYgX0TsP/oK689rjPw1/dc5VcSd6TMl8rV6PENz5Bfv2q2F8kIYSt
	 HHDunbupFQecjMWzvP2D/rJARlzD2LWRfjgHsqozpIMIH1jmALJYJlGv0VCPlUcEJ+GZR
	 R7Bc1XUesy9GBY9O2wYcsf0qVzMnk3vrI/vRrP12qt03Xbtl6lP8QRijfa1MftjkjYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168620;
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
	bh=TopGRktnFMfZIj6pUL/d57+p4/GoQBiSXaiMxeXVIJc=;
	b=YWlASD/NpCxiIw6qiSosdbueBzzmbuo0pOzlkEnCXv5l+vI26I8vmnkld3CScGPzQ39d
	 7z3C3qpiO/8ituAmobaxEkxYWrjwBXORUwtKocFyjwtJI+IisTF1jBu0J9ifHIIm5n+bc
	 TML0slHkqu9A11/ZnUpWzLBFARVtFf60Ku2WLGYU0ZpfzlMAhdJekUMY7G+cqCay0cj5A
	 6RWubUbnaVuC6H6iNYT2WCRirVMaZZ61RGvkum9A8BXeC60zRxyAZJOTTxnrBSY+KkMFi
	 qDFLEaxKyhmSqKqunBzQeV5gAEWBa2hODv0UQZctAhkIIPidGQjv9W00VYB2eGYyKqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hRjuCb6W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6343E606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6343E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hRjuCb6W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797168620; x=1828704620;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=TopGRktnFMfZIj6pUL/d57+p4/GoQBiSXaiMxeXVIJc=;
  b=hRjuCb6WFvIGDemWD6lsyvmqY038K3/I1GP4uQxA6Z9lksXZSbtgbpd+
   5BgVMsLU3ELbM+yiKdnFzGWuzi71knpga4lY2jBD7Mpv288FFxjYOqekW
   wZBeE0gIh4ecsmTKzO+0ytaOut5cIjvy9AY7F5YAxB1QvMwVvCuX7rKD9
   xkmQ93qunfDRPm3ZU7hIxUYZmYe2k0ScO87BbHoa832PiEOBss+TjS1mS
   p2FJEfrqyWamQZYgJd8vH/9WU74XVGMHdPe17sHY7l+0SUcoZFH/gDrgX
   XIgapNF4Glw9wwNxJYcLMxrSAqMYabz/toHI54DjlGAslO+hvWbinPylF
   A==;
X-CSE-ConnectionGUID: Gl5NhCy4T0anKTxhE3t1RQ==
X-CSE-MsgGUID: QYmPrHI2RDKD/Uj0JBLucw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117919"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6117919"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:30:19 -0800
X-CSE-ConnectionGUID: tU7gwbQ2R2+4y66CGdTOlg==
X-CSE-MsgGUID: EmrIwzGkS465Jnbgt9HxEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16962212"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:30:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 05:30:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 05:30:18 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.46)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 05:30:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mYg096Sarsjm1kNTF03nd+bl8VlL08wA56XRPH7Oo62DcD7n42W+UXFHsts4a11XZlA0O7oPMID7S/K73gcvHjDBiprSfyl9tpR5DdvdSx1uTvUDRPHtpWA71gnkwCuQnYh/JjVu2oRC8//EVcblpQxOYQ8fNElbmYQ7laKoM4/z9V1XrmfF+M0MZcRCgrvlIg7izyDAyguGKPRU405QDL81FOHhUSdNJAZK3X+LN713G23h7Xat4VhoaZb/WhLjjSxxh2q7u3SrvSx3CvO+dfFWOQExNQEMZckwd8ufmeAyMZBc7JYgisN4SirVuXhfP/1Lb6Mf7ZXq4fJ0JIj7+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TopGRktnFMfZIj6pUL/d57+p4/GoQBiSXaiMxeXVIJc=;
 b=kqG6Jy+6q8qXh2iC/TcrL5K7All2tMbsPQ1JhR9IP2YlGTOqv/D9bjmO66w2szuNezGMQKREEzbyN9nV3q64bglSP9fanK63pYoTyjgtgjPAoS8yScsytpRvDG41qQHV0WPCXeJ2CTiinGxuwp/YYCNYp7zx91XTVOFEtcX//v5pcmoSEnruGMmlSagWbMuNvsgIOiPAQoye7CNIvSUw3+6OB6JrD0/+doGrePKB9JlvdfGsuDq6as/sdOyyVTYgQyUbzaOge+S5147CwaL385rMCUr6aUDrvhl3ulkM40s/26yhGXsQHzAkkXtaN4KPfdu+faN+tGBXyV3ikeKdBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB9062.namprd11.prod.outlook.com (2603:10b6:208:577::22)
 by CH3PR11MB7764.namprd11.prod.outlook.com (2603:10b6:610:145::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:30:12 +0000
Received: from IA3PR11MB9062.namprd11.prod.outlook.com
 ([fe80::d790:16a:9438:21e4]) by IA3PR11MB9062.namprd11.prod.outlook.com
 ([fe80::d790:16a:9438:21e4%4]) with mapi id 15.21.0688.009; Sun, 13 Dec 2026
 13:30:12 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Adin,
 Menachem" <menachem.adin@intel.com>, Andrzej Kacprowski
	<andrzej.kacprowski@linux.intel.com>, Karol Wachowski
	<karol.wachowski@linux.intel.com>, Reuven Abliyev <reuvenab@gmail.com>
Subject: RE: [PATCH char-misc-next v4 0/4] issei: runtime power management,
 dma and in-kernel interface
Thread-Topic: [PATCH char-misc-next v4 0/4] issei: runtime power management,
 dma and in-kernel interface
Thread-Index: AQHdgnuEMmeM3h72X0ujCpqCjn1UIrdbBopA
Date: Sun, 13 Dec 2026 13:30:12 +0000
Message-ID: <IA3PR11MB906210B4D1EEECAB42E50E34ED512@IA3PR11MB9062.namprd11.prod.outlook.com>
References: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
In-Reply-To: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB9062:EE_|CH3PR11MB7764:EE_
x-ms-office365-filtering-correlation-id: b7b6675c-6a64-482e-57c8-08df591d373d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: y3v0/CBINdw6/7iTzlKBz/dmhjFFc2PT7wVHTzRu7d11NmBhI9eBIF5SR06jtufhDWgAROWRqoaQTK+Qe+hk0cL0TofYCK0VZ5/MJJBW1YRBJ31d8CGqr5790iLpravZ76J5XJlwjS/BtXbJtYNyj7t0W+JG86U7S6j7CQ1hUAh8hLfcqoh51cdT6k6NnEGxMZcHMQkjxbqAM8K7ZP2vPyUUyqQNhoKj2ta+yYNXpHDZWETLWLRD9BsF8bDAIGTe3xH+3YdyN6cJr5HB8psQgMjVoRn9QI3E0qXY3vtbtt5Ut5hH/o2oMNeug16DCMJrv6Z0Br1nPhfT1fLfbaRpIbfv9Xl8rj5xu+njPDHJR+MR57wJUmx164vcaeKwI2fhCBqy5p2yBZOF9yFPF244VYoOMpXHBudVxV0V30L1inokMc58k3IItIKkr5WVHpqELLCrpzsZPrTor0hBo7k/FaElM5GFAIdzkXXQIHktupVRkkFBLeNR0nivdiGTmPdWUIrCJEXZ8c2INb4UoSZkRaNg0VWGsQb4SH/6W14UiK6b2Ok8VZx/cwS1RFhQWcALjfWWHoWHukqb1faEHRZrCjysoX0Kctsarzs2e3n84nLtIeCXi/G+xFFawbyjiH+bt2JQdWtOZTrJeU4WoHrkwNdt7hggvGPyXlltSJ7fUo4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9062.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z2VFUnpoTHdzN2EybzloZ3V3QTFVZjVjbnlMT2c2U2REWU1Db2x3UVpoM0lj?=
 =?utf-8?B?bThqWG5saW5oSHlER3dOK0xFRWowUVY0WWI4ZGJmYkllcnRTdC8rb2ZPT0Nm?=
 =?utf-8?B?U1pPZGZXNnl1Mm4rd1daTUMzRmwyczZ3d0xIU3JONTd6Umk0ME1weWIvZ3lP?=
 =?utf-8?B?cU11VTZYSXNFdG5tQkNxTTJ6ZXRHb3VGci9LMGVncS9jZTJTamRjc2c3a1lG?=
 =?utf-8?B?NUpRdVNkclRGSDl6NUt5clZPMVpPVTdxZGJyR1pVNkt3aGNyRENJVTVvQVlD?=
 =?utf-8?B?Q1FaUlVMY2QwemV6OEI2UmJ5OW1iUG5oQzhNaEtsajYyN2xCTDhKRWUyTVdX?=
 =?utf-8?B?TlMyaENybXB0UnMwMnpSUjdoMkJ5em9MTVRGQ3NjTVlTY3pBemNISU1lamRD?=
 =?utf-8?B?NVQ5S1VseFZOV20xTlk3aTIzWmJqb3gvN2hJMG1yc0lnbTEwTGxZQmNrdmpn?=
 =?utf-8?B?SnU0TTRNS0hWU0l4T1hHSEpSZk1ROWh4UC9BMXBTbVJxVWR5bmdiRFlwbFNn?=
 =?utf-8?B?VTR5Y09JSHJUWllmNDNxMzFTRWpURk5DQVJEZnhpeXJncmhZZU9wWG9id2Y1?=
 =?utf-8?B?VEs1T2d1NDVrM2RXeWpmcEE2U3pVdkRRa29OZ2lmTlgzVGNRdGptdG1kbW1a?=
 =?utf-8?B?dzR1dDFVaFEwUHlmcE4vWGZBaGN0SDNpYVRMY05VUHFCcjV0YWFLMit4RUNC?=
 =?utf-8?B?NjRMMFBKVGo2T0pvZ21xNWV5M3hyTjQzckpYQVhVUUxlWG9PS1lXSkhGaFNJ?=
 =?utf-8?B?K05pWGtLVkdtNEprdW1nZW1nTnp4Zll0c01yaHJINkN3ZUZUNnF6aGZXbGdo?=
 =?utf-8?B?aHI1ZVZ5QU4xZWVnQ0RqVmo4MDJOL3JNZGhZZlFGT0o4a2Y2WHBVUHcyWWlz?=
 =?utf-8?B?WGwrY0F2WWtucDJXK1dEenhuc3Z1djBYWkdRVC9McDNtbVVWN3EvTytHcnVC?=
 =?utf-8?B?aDZ4ampyc2t5c01Bc25BcEhOZCtxNjVsaUxRRXY2cDhvZG43UTJpano1L01M?=
 =?utf-8?B?UUpxZyszbTFxWGZHV3U0Z2h0VmVXN1A2TDVxeXBtWDA5UUNlOEgrTG5rR2dS?=
 =?utf-8?B?MmpPU0drSERhRDlYcFpHUWJrQkFEQTdkQi9PL0JHNmwyYWxOZktVMVgrL0pu?=
 =?utf-8?B?aXVxOU80N1NwS2NEeFhXditrNG1qbU1YNHp4RU5wYkVGR1lkbHJXWndWM1F1?=
 =?utf-8?B?L0pmbGg1TjRxVEtWOWx4RExxT01XU2ZJMjN0MnpRL1FSYlN2eUFSRkMzdzNY?=
 =?utf-8?B?bUVCTXo5cW5kYWZJa2l3R0RpQ3plTm9mSjB1VW1ES1phaFdoRHVqeWhvVkp2?=
 =?utf-8?B?RE1FeDNQSzVzNjBuUEhXSDlZTzBxWkpLTjJmM1Q4ZCtVTkhDWXgzb0ZoTUln?=
 =?utf-8?B?b2ozbTljY3NGaW8xY2Vab3lTZjhJOUwwOFZMdjU4ckRtWFBBdEFRMUxCYkR3?=
 =?utf-8?B?bUs1TEhqam5vSEw4czhvMVlMNzhINjUzd0xpcXFNZEFmTStibmtEVkIrSWNw?=
 =?utf-8?B?OEpudVN5MHRCZk1OZnMzVFcxcDVDTjlZWm5reVZUZk9MU2tYM0QvSEJFNUFU?=
 =?utf-8?B?T1pJZE41dmUrZDJ6RDM2SThBQ1NPUHRBWGF6M1k4WjVtZE5EditFN2tUOFZV?=
 =?utf-8?B?eXg3L25OSVZGbFpJOFFtWkJNZHg2ZXBWR1BUM1lXaDBDRHUwRFRXMlhZSUJJ?=
 =?utf-8?B?MVR4WTBYakUxK2RudEEvTWhUVk1WUFlnaG01UkZsRVZoMXpZOVFxNmMrWlVq?=
 =?utf-8?B?Tk1BV2UxelJpcTNzTWlkdVlROWRDcFEvTUpUNDl1d2hWeWtJV1ZzSmlkcWtZ?=
 =?utf-8?B?elNkcDhsTWhqSTU2SURVU2pMaGdYYkVvZWltU1JOSnhGWUJ5OUtFdlhaL0xJ?=
 =?utf-8?B?WkhVcThpK2lsdFhhNXlEWnFNc1lVYit2UHp1Q1JmRTUybWVkQkwwT0lScnhU?=
 =?utf-8?B?RWkwT01Ld3ZubjlvZlljMVd0RkZNVHRrTDFKL2psMTJjNUtwcUZuVXkrdmw2?=
 =?utf-8?B?alhnRVR0Q0tNYWh2WGdabmZ6MHVHcUZ1ck01TVNtQTcxRERzNjgwUWlzdExi?=
 =?utf-8?B?emxqMytYd243UlFkWGk1dVV4Y1RTRGs4Y3NZTW9IbDBPaVZqM1RiRTUwZ1da?=
 =?utf-8?B?VTlxK3VIZTA5V3YwMHdxdE9IMXhiOEZ6OVJYeE45QVZERkhjaU9wR043VC82?=
 =?utf-8?B?aXlWd2ZvbUh5QlpTckJ3SG5nQ2tYeUVLSEtNeW9IZmRqS0N2Ri9iUlFTTjJl?=
 =?utf-8?B?VGRtc0pubS9CNnZKekVzTm81K1lvUFhjeGhKTGlkUEs4bEp5dzNkMzNJcXFx?=
 =?utf-8?B?ZGRQQlVyaWJpMkpucDlCdWRsc2pHNEs4UXRUdTV0aWlWK3dOclVxUT09?=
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
X-Exchange-RoutingPolicyChecked: oyI6p7JwwRTjp9JpuixaCYHTuQFnwt6Rwsi4S9saHPvzMCBPS1lQyvJqWX2D5A66KdKnzSGw2m8obNF3QkIuxdj5R1JpRewVOLok0nKckS/4duDgLKI4WGwOMUPswrw4Ngphi/wgO6IZ0qd53RrlOJUQNGp/5DqX3qB4LvxBYK3cwK0B0GOiEDXQrgR5TvhALT998pFftguXrasobzHeHJS3eqMaBCdelKkHr3YzgaPK9m6rQ1u/EOXLddAQdwbIkBQOTbH3gA5fUyAwu4rD8bXRB5Dbj5bsrfgx68wKxjsmbgHRx76sO6+dHdEnrlxVLpfwqdufwRm1A+WtTd5SvA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9062.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7b6675c-6a64-482e-57c8-08df591d373d
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 13:30:12.5540
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UJLlG7SU27fbXnx9cpPpxvYPB1E8XQvQFcI/OekR1AAZQQR7L3GCruJxm+TQPzAZ1gCZP9ZDUp6dGd8DaalWA57WR1T9f0W8eXmu7MDX5j8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7764
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBbUEFUQ0ggY2hhci1taXNjLW5leHQgdjQgMC80XSBpc3NlaTogcnVudGltZSBw
b3dlciBtYW5hZ2VtZW50LA0KPiBkbWEgYW5kIGluLWtlcm5lbCBpbnRlcmZhY2UNCj4gDQo+IFBh
Y2sgb2YgYWRkaXRpb25zIGZvciBpc3NlaSBkcml2ZXI6DQo+IA0KPiAxLiBTdXBwb3J0IGZvciBy
dW50aW1lIHBvd2VyIG1hbmFnZW1lbnQNCj4gMi4gU3VwcG9ydCBmb3IgcGVyLWNsaWVudCBETUEg
YnVmZmVyIGFsbG9jYXRpb24NCj4gMy4gSW4ta2VybmVsIGludGVyZmFjZSB0aGF0IGFsbG93cyBr
ZXJuZWwgZHJpdmVycyB0byBjb21tdW5pY2F0ZSBkaXJlY3RseQ0KPiAgICB3aXRoIGlzc2VpLg0K
PiA0LiBGaXggZm9yIHBvd2VyIGRvd24gZmxvdw0KPiANCg0KSGkgR3JlZywNCmlzIHRoaXMgc2Vy
aWVzIGluIHRoZSBxdWV1ZSBmb3IgY2hhci1taXNjLW5leHQsIG9yIGl0IG5lZWQgc29tZSBhZGRp
dGlvbiByZXZpZXcgZnJvbSBBcm5kPw0KSSB0aGluayBJJ3ZlIGZpeGVkIGFsbCBBcm5kJ3MgY29u
Y2VybnMgaW4gVjIuDQoNCi0gLSANClRoYW5rcywNClNhc2hhDQoNCg0KPiBTaWduZWQtb2ZmLWJ5
OiBBbGV4YW5kZXIgVXN5c2tpbiA8YWxleGFuZGVyLnVzeXNraW5AaW50ZWwuY29tPg0KPiAtLS0N
Cj4gQ2hhbmdlcyBpbiB2NDoNCj4gLSBhZGQgbWlzc3NlZCBjb252ZXJ0IHRvIGppZmZpZXMgZm9y
IHRpbWVvdXQgKEFuZHJ6ZWopDQo+IC0gcmV3cml0ZSBjb21taXQgbWVzc2FnZXMgdG8gYmV0dGVy
IGV4cGxhaW4gY2hhbmdlcyBpbmNlbnRpdmUNCj4gLSBMaW5rIHRvIHYzOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9yLzIwMjYxMTExLWlzc2VpX3BtX2FuZF9pdGYtdjMtMC0NCj4gNGY0ZjZkNjI2
ZmYzQGludGVsLmNvbQ0KPiANCj4gQ2hhbmdlcyBpbiB2MzoNCj4gLSBmaXggcHJpbnQgc3BlY2lm
aWVyDQo+IC0gTGluayB0byB2MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTAxOC1p
c3NlaV9wbV9hbmRfaXRmLXYyLTAtDQo+IDdhMDc0NTJlMzYwNkBpbnRlbC5jb20NCj4gDQo+IENo
YW5nZXMgaW4gdjI6DQo+IC0gcmVtb3ZlIHRoZSBzdHViIGhlbHBlcnMgaW4gaW5jbHVkZSBmaWxl
IChBcm5kKQ0KPiAtIGZpeCB3YWl0X2V2ZW50X2ludGVycnVwdGlibGVfdGltZW91dCByZXR1cm4g
dmFsdWUgaGFuZGxpbmcgKEFybmQpDQo+IC0gTGluayB0byB2MTogaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvci8yMDI2MTAxNS1pc3NlaV9wbV9hbmRfaXRmLXYxLTAtDQo+IDgyMTIyMzhhNTdhNEBp
bnRlbC5jb20NCj4gDQo+IC0tLQ0KPiBBbGV4YW5kZXIgVXN5c2tpbiAoNCk6DQo+ICAgICAgIGlz
c2VpOiBzdGFiaWxpemUgcG93ZXItZG93biBzdGF0ZSBkdXJpbmcgZXZlbnQgcHJvY2Vzc2luZw0K
PiAgICAgICBpc3NlaTogYWRkIHJ1bnRpbWUgUE0gc3VwcG9ydA0KPiAgICAgICBpc3NlaTogYWRk
IHBlci1jbGllbnQgRE1BIGJ1ZmZlciBhbGxvY2F0aW9uDQo+ICAgICAgIGlzc2VpOiBhZGQgYW4g
aW4ta2VybmVsIGNsaWVudCBpbnRlcmZhY2UNCj4gDQo+ICBNQUlOVEFJTkVSUyAgICAgICAgICAg
ICAgICAgICAgICAgfCAgIDEgKw0KPiAgZHJpdmVycy9taXNjL2lzc2VpL01ha2VmaWxlICAgICAg
IHwgICAxICsNCj4gIGRyaXZlcnMvbWlzYy9pc3NlaS9jZGV2LmMgICAgICAgICB8ICAxMiArLQ0K
PiAgZHJpdmVycy9taXNjL2lzc2VpL2hvc3RfY2xpZW50LmMgIHwgIDcwICsrKysrKysrKysNCj4g
IGRyaXZlcnMvbWlzYy9pc3NlaS9ob3N0X2NsaWVudC5oICB8ICAxMiArKw0KPiAgZHJpdmVycy9t
aXNjL2lzc2VpL2h3X2hlY2kuYyAgICAgIHwgIDIxICsrLQ0KPiAgZHJpdmVycy9taXNjL2lzc2Vp
L2lzc2VpX2Rldi5oICAgIHwgICAzICsNCj4gIGRyaXZlcnMvbWlzYy9pc3NlaS9pc3NlaV9kZXZp
Y2UuYyB8IDI2OQ0KPiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KPiAg
ZHJpdmVycy9taXNjL2lzc2VpL21haW4uYyAgICAgICAgIHwgMjMzICsrKysrKysrKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0tLQ0KPiAgZHJpdmVycy9taXNjL2lzc2VpL3BjaV9oZWNpLmMgICAgIHwg
IDIxICsrKw0KPiAgaW5jbHVkZS9saW51eC9pc3NlaV9kZXZpY2UuaCAgICAgIHwgIDMxICsrKysr
DQo+ICAxMSBmaWxlcyBjaGFuZ2VkLCA1NjAgaW5zZXJ0aW9ucygrKSwgMTE0IGRlbGV0aW9ucygt
KQ0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IDg2MjY2ZjEzN2I1YzE4ZDQ3N2EyZGY4MTY4MTQ5MjAz
ODUyYjAzN2QNCj4gY2hhbmdlLWlkOiAyMDI2MTAxNS1pc3NlaV9wbV9hbmRfaXRmLWQxOTExY2Q3
M2VjMA0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiAtLQ0KPiBBbGV4YW5kZXIgVXN5c2tpbiA8YWxl
eGFuZGVyLnVzeXNraW5AaW50ZWwuY29tPg0KDQo=
