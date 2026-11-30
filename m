Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068939;
	b=InJwpcAb/qZGFaXsvApjscLXDyEt5CUsylyvUNcQQ+qZyOxQygjOmeMrIqvS1CDB3ycA
	 1QFibvdqxl5Av6mj+vCddHL+jQLxqcA7l79GiHSyzSKTWyccVfPNOkR34B1RY1x6DjrK0
	 J5dPjDkuE5CAL+iohWJ6Ky8K0NOc4d0VYmASAqsgC7IfE6TIhciBtMpEeOCU9YGC2TMPv
	 ztXjqSz34ri+KeAqB+rfYVT+731r99JANfwyyNONeWjMoNkwtQv/0X9HGrdBzmHGcitBn
	 LZV1HZe/l7cL/Bcgwz1o6ewgeb6T+l/Er985I+Xr/Vm0Y3GOYRfFJfIRLICCu4+2vQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068939;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=PhXPe1Kbd406Idngs6hJdUH2XkYN+wa/4poW4wTKrUE=;
	b=AxMxXkxn4/DboSmxp+QKBonHr2PZan05x0LI5Xb0oOWRidSiaH/5PqDlx+m3hGVteQyx
	 JItlTjUJjlY9fVhja+BVvrJxvy7GcY1KxRX+z/plRwBjvUr+xIn5+dO7hBX6cEG5/g9Eu
	 IRfRmXOXMRoWRjr1QPUg3Z6GNYIT85Z9GZUs+v8hphXIr3R1heCUzZJSthGAX3xsMuvCH
	 ZLs5SBD4nH+bYF0B9sspqi7BB7sck76ClTlvwS7DbJ+B1obU3vesloSUfeR7OJBosOMxF
	 YXi1W0bNC/LWz+FyDfPDG2QXdXcmsaETUQT5eFJIIIw3bEpNrBeyGukXJsfThwPm23A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fidiL17i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828F2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fidiL17i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796068939; x=1827604939;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-id:content-transfer-encoding:mime-version;
  bh=PhXPe1Kbd406Idngs6hJdUH2XkYN+wa/4poW4wTKrUE=;
  b=fidiL17iKxGb5mngpAlaPVj+GIzF1IQAjdw30l6J4WLChWIPBi8oxGui
   hdxIdWr523rCk+TaiPqaIXUrbnAzHMGY23Yb3xD3VEQ+wG58p3fP+sdL1
   d+dLafuPn6vImHv0jcFya/SPftYxC0wiRjbXhqPg8PHXBxS3gFIl4TCKH
   7AqHInEK0CTP5VqPEy+ss8RaSaW/KAM6rSR09bmF6SFMJDVtkqZYol4wu
   7EW/TMrcC0o55OKGgqCeEfuzoWNpULnUQ1HWIvj3U9giVCyLkjdQfxlig
   8LrwrE2NCmmp/9Ug2bJsA5CJjpKToln6fZoqAdnP+1NmssjlNWIGDgS75
   g==;
X-CSE-ConnectionGUID: RwGCFiT7QjOVhNXExRcFHA==
X-CSE-MsgGUID: JmCj43XBRjCEaPe95oQ3kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4833047"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4833047"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:02:18 -0800
X-CSE-ConnectionGUID: US9lzFo7RmymBYog3h1FRA==
X-CSE-MsgGUID: P6thP7lNTdK+IMony7DVjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13267966"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:02:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:02:17 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 12:02:17 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.57) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:02:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nrCP1UYBryS9pnTOuhYfw8RFzlouYhPetIbyqU2mVx3Jy5qCqp7Pwm2TDc+hRufQIwqVcvZ3xiwruXUZpLSump+8iG89PuwiELVmANXBHmUVYKUpK8pbk6AL8Q7HUhQVfnL5UhHHYiU8gc9vNlJlS+xfsB7zhSJjxuBAe8j8C5wi1npZpWxLCXabqCnEE+PdD3oDMwQoVNAJtrqIpKBCYU9oQmBY2C9pDwcfs2ZXMvWNfU8NQ7poiqJ0D4AxR+AEmwlnJN5gHJEPpxHRjH56/WekpoLIzZ3rgkuvqp6+gWE0ZWnF6q0mY58ZBnGoStWulBLGunWUaGWeOiETQ0+z2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PhXPe1Kbd406Idngs6hJdUH2XkYN+wa/4poW4wTKrUE=;
 b=vffRpo2jed5HVgFwL1C0D9bWq//lmyPRHgLmbeL8gw9bRrqrBMTMEoec/bK6lUXnaeRhGZpdTF1fjhk9AWiWwwXbNJClstL/THGLadVA9pQFsDQKhL1qVR0tu/k/ZgjelQxdbtJ9BdZ2Ub+pgAii9tMy0/H7breLgS8psXKauCoUbyF7ZOZ6YlT8RJNmIUvuEDRkT2J1HyftFK048jpDh9XTvMIyhVuzIJT4gIrbcog/cKPQtWk/YIC2/bPX+309TLmGhl7yWSHSw4lBgtfbdKkcYnzigVeavCkMq1wxSoA1GLyaWGjiJDE47EOAnrwmJAQ/iCRhE+fnKZi+Q4vfwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by IA1PR11MB9519.namprd11.prod.outlook.com
 (2603:10b6:208:5d6::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 20:02:15 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:02:14 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"mingo@redhat.com" <mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Zhao, Yan Y" <yan.y.zhao@intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdALN2AgAbkAIA=
Date: Mon, 30 Nov 2026 20:02:13 +0000
Message-ID: <fa4eabf6bd5d6c54c4b4f02a6919a290595b0818.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <5e0136bc-43c9-4f7d-8689-b58515a55992@suse.com>
In-Reply-To: <5e0136bc-43c9-4f7d-8689-b58515a55992@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|IA1PR11MB9519:EE_
x-ms-office365-filtering-correlation-id: c883093a-346f-48ba-9bb3-08df4f1cd3b8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|921020|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|22082099003|18002099003|11063799006|4143699003|261009223027099003;
x-microsoft-antispam-message-info: MfOLbXykv+cz1MqilPvQm/QM7cOGCLUpW0cCRJIB8DAMijzw6HsijpVeYI2DrWW+r+AaJECcllBEXo83DnrHkzsGlSuhfZ0uj/9oMvIZunp52Iki2kg+oX7Ry4pmB7NXC7tDKSxN6SrkQX3OxEh83H7uTSMU/bVKyhCAafhaKfKIsLmzZcZdZd4o3FCf8cYDPuUV37BrATfDmCqY1JVJ/wCEv245r76kvQacbKiXRgYdmLaC57ZS5CiW+br2cxmdy46p4hyY/93K4RqnuQAH6zWPvUNUIVqvdRMq0PmKVFyyfhP9JMu7c6vvMarKfXV8Qp5j+VT3MuEwUaMcVPbGktgKjwC8voZtHMVyWjGKZPwG9+qafKC+5STs8oBtfB6bi2QrMJqewojZO6jZNz4zjP4f+N/xsS7L+Hhd2SeGsgiU0pjftJHs1fRb8VpszLX43Ss7ETsw3OUKhXBtzlq8PXr31AW1OKPZAaQvHSH8zGdLRxPkbeTnrjSQX7AT3pZfYRGOzSsHrCS/Q3zWADLZWnuADdYQgF5Hl5IMsAJZJzhRT/rt3m+lh5mQar7rYGQLcv2bb7kHD56e073zc0L/3h/6079FrFI1Sf/hJt/GAgl2/jkEFAdMxORVwGFd8O+IfwX2MOZY/1FZ6+7S+yH7EfxxKlxHdrPDcHFFny5YAYZC1mMmZQcqtH4C8du8s7mU
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(921020)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SFRaQ3E1WVFnSFVHZTBGK3VhNXhUMFpGeURqNTFJdTVJZmtBbUw4Q3FDYldk?=
 =?utf-8?B?a0trNWE5UGsraitwS2RQcGRSa2o3bituaGJ4cVdVMU9MVk81TGFTSVUySENw?=
 =?utf-8?B?dnEzNzhVbmRXTDFCVWkyS2w1a1VBZ2pxQk85bDRJQzZoK1Q4a2FwWEhPNkdI?=
 =?utf-8?B?Q2R1Zzk3dWRhcmFnR2RySzJXeTJ0TWZpelVHYUE2M3V5QTZtU0ErdXBkWGNx?=
 =?utf-8?B?eXlrWXdTNzd3SWlHZ3ZXU2lQTmJ2U0hmV0RGNEFLQXppc2RWM0ZSQW04YWY3?=
 =?utf-8?B?aXcyeU9JZGErTmhkQ1NZOWdzWEVKbWMxUlhmSGYvV3B4ZUxxVTlReXNGd2ps?=
 =?utf-8?B?aWJ6OHlFOFB5QUsrN2FzNTk1QVdSWGtKWDdGNFZCMmNXM1Y3cDNYVHRESFJz?=
 =?utf-8?B?MmZPbnhTWjRXY3JjRm9lSlVlVnhmMU5KQmQ3bTZLZStWVk9uUlF3Q2RGYnhX?=
 =?utf-8?B?ZEJSMlVCd1RjUXVyZTBpd3J0QkxqWTl1SjVnRWo3cVdWMWNCUXRkaGN2TzRF?=
 =?utf-8?B?c1lxSXdkaGpQa0V2MytvYWk5VGhLTEpWcSszWXgzVzl6VEpTM3JEa2tsUEt4?=
 =?utf-8?B?Ui84TFlkSzdOQTJLWFRLbnhzVlhucndUWUhjWDhLa0s0dlhvR1RsTkNycE9i?=
 =?utf-8?B?b0RubGN2djdhZk9GNDZHTEkvUlE2a3RpZktFZlRrdHhNczFqQkZreVgwR2Nx?=
 =?utf-8?B?ZG9NQ3RXdGxQdVVZaEZYczBRanlPUndYY1JnbHFteTZiYnVUS0pmNUZqdjRw?=
 =?utf-8?B?c05xMkxMeVVrUlBKTkxsZ2xQZS9FTjYxbDY5c0pBS3B5QjlGaFdKc2xBQ0lQ?=
 =?utf-8?B?WUJiZmV5cUZzVDlDVmMwcitLbUVHcmJNUER0bG5WOHgrRHYxUUtQVFpsSCtt?=
 =?utf-8?B?UElkTjhpdXpDN3E2Y3hwUGJxY2hxTW41Tk51VzJucEgzL3czN2wyV3FNa2dB?=
 =?utf-8?B?NEFFakd1VnBQYlNnTzlLVi93aWV2dHBsRGJFWVNzdzY5OGc4a3BpTlIrY1Bh?=
 =?utf-8?B?c01SMmtwTFcydXNrNDVtVS85NVVqNEpQVjUxZkNtTnF4WWFsaHVwVUN2ek1m?=
 =?utf-8?B?bXd6UFQyOXR2UW9LQXIwV2liZCtQNXMwSitVanM4a0daMXFtV296ckdZZ0Fw?=
 =?utf-8?B?RDNyam5UQzVWb0ljbWZFNXJXTWxpVkk3aU9DZ1QxVVdvSjBYamUrd1VGekFw?=
 =?utf-8?B?V0tHRlVTeUhuNXA4eitDOGpiVWdsRTVpOGdFOFllNlhjaUwvSmovSnBmMWhZ?=
 =?utf-8?B?TCs5TjVBZVNrUXk0aDdRMUNoM0dLTml4SGtPU1FHblJpUFI4bTZDM2VIR2Mr?=
 =?utf-8?B?TWlZa1BFYjdwZ3ZWSmRPVzkyUmxVMnBxNS9rdzJvSlUyV3N3RHYzUDFZOW9B?=
 =?utf-8?B?emZsZHF3T29JRmtuaEFjbmlsdTcyVkw0dG1uRGVOcnVNanRmemZVbUlQS0Fk?=
 =?utf-8?B?UTE3UGNOeTlTeWpoNE9tRHZkSFV2RTM1NTBRNHRyd1pnVDZtRlVKY0tydmNy?=
 =?utf-8?B?Z0lCaFhWNE9UTlhsYkFDZit1QWE2MWpDYlU4M0Fhd1IwZEJNb1l2bnVvMlJY?=
 =?utf-8?B?NlNYNmduM2hGdDBTZlZ0c1ZBM0l6Yjc4OWk4VXN5QkQ5dG5wN09jNTRXRERV?=
 =?utf-8?B?U2hWVG9BOWpveWpCM0hZbG0xTlF3aVdJWGRlbHNsdHpBdHp4b3A0M3FFbGRR?=
 =?utf-8?B?bmxHWkg2SGxxNTRINTk3SGhOa0g3V2tNNmdkY0xJZ042T2lLSkJFQXk2ZDdi?=
 =?utf-8?B?YzRPWEJjdWQ2aDRqQkRsNExaYjRtMS9SMHJJbzVTb2p2NW50VW1SZnJDY0Rp?=
 =?utf-8?B?WFR6cjJwUTVjdFZLeHkxZi9zYmZ1aE43alRYR25paUpZN2hQNHVqOWVTeFRZ?=
 =?utf-8?B?NDNpMEpNbXNZSE96MGZOTHNFaWF0QjFWdVhUaFJqNlN3S2FxUjNjYnozVHh6?=
 =?utf-8?B?cXc2REYzVStUaHQ3SEdxSnVkejZNZUdoT3JxdFJSTDZKUEljRjNpT0pjYm5D?=
 =?utf-8?B?U2Nmak5SNVRWeEc2TGlYV3ByMnVOUDFoaHpxc0I5TzdRK3N0cW9vZEdBcDBo?=
 =?utf-8?B?K081Nm0xRTdNZ3ByM3p2dGpGVkVoRy8wd3ZFeFhheC83cnZUS1NKYkpQSGRo?=
 =?utf-8?B?VkpHT285WEp1Tml6SDh5R3V0VzZxQm03Q1RoZGwxbmxXL2Y4QjI4dkRKQTJH?=
 =?utf-8?B?dXk1UFFQMXhzaXEzaWZwS1dkTVFQVTFhQTRXMjJzdUE4S1RsQlUrakJlYzRn?=
 =?utf-8?B?M3hNaDBYT0hHOHExdzBkcHlRYTh4UUEwcjlYZ2cyVWgvTHovclQ0RHhGSTd0?=
 =?utf-8?B?OFlqc2VOcWpwZko3VlJzc0ZjczF5UG5qNjBxRUxIMThoL0xabTgrZUk4ZlFx?=
 =?utf-8?Q?KZrH5NPRUTVoKkhM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EA589AD542B37540BFC005FD325CBD33@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: OcSricxlHpY1QZEjjFGBMIecap4XgHPgtxnhSKO0ejmMX1V2fie8V31EL2gNMu4UwVxajicS4fMbUDXcJQ+G006RCZ5TSAF//Qm4os7G7SfkSzmO4hH0Fp4Vbsw/LHzlBIST1iPA4mGesuEC2vFc8ootN4ZIrF9XvbaXehgqPn6ZbQEtEsTzO/6wWgrYBs+4J8s2Tc21QnnFyPItnZHeYpNxsolTeI/8gt+7mUPOAIbSJ+/MW3VLHyDAEmTbpVYqiSAwwgaDwh5U7gAQdtLrf0xV1i9b2ALypxpprceXqmyfYY//O0P6axredZf3DQVGcjb1V1hwBzTmPJV+HcVS1A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c883093a-346f-48ba-9bb3-08df4f1cd3b8
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 20:02:13.9438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xgVmtkhGHcwt2L4G+rvZ70AZFgzQu4GWB3EwUkmUIOUGLA4ZhIHUdlyu+MGKGlxiVjtLdNHkc0ixVL6fFNYBFJOqJJQjoH4ambHZondh6MI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9519
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTExLTI2IGF0IDEyOjQ4ICswMjAwLCBOaWtvbGF5IEJvcmlzb3Ygd3JvdGU6
DQo+IA0KPiBUbyBtZSBhbGwgdGhpcyBzZWVtcyBsaWtlICJEUEFNVCB1cHN0cmVhbSB3YXMgcnVz
aGVkIGJlY2F1c2UgaXQgaXMgDQo+IGhlbHBmdWwgZm9yIHNvbWUgZmV3IGJpZyBwbGF5ZXJzIiwg
YW5kIGJlY2F1c2UgOTklIG9mIHRoZSBvdGhlciBwZW9wbGUgDQo+IGFyZW4ndCBnb2luZyB0byB1
c2UgaXQgbGV0J3MgbWFrZSBpdCBvcHRpb25hbC4NCj4gDQoNClRCSCBJIGRvbid0IGhhdmUgbXVj
aCBmZWVkYmFjayBmcm9tIHRoZSBsb25nIHRhaWwgb2YgVERYIHVzZXJzLiBJdCBpcyB0cnVlIHRo
YXQNCnNvbWUgYmlnIHBsYXllcnMgd2FudGVkIERQQU1UIHRob3VnaC4NCg0KPiAgQW5kIHdlIGVu
ZCB1cCB3aXRoIA0KPiBjb25kaXRpb25hbHMgc3ByaW5rbGVkIGluIHRoZSBjb2RlLCA5OSUgb2Yg
dGhlIHRpbWUgdGhvc2UgY29uZGl0aW9uYWxzIA0KPiBldmFsdWF0aW5nIHRvIGZhbHNlLg0KDQpJ
IGRvbid0IGV4cGVjdCB0byBzZWUgY29uZGl0aW9uYWxzIHNwcmlua2xpbmcgdGhlIGNvZGUuIEkn
ZCBleHBlY3Qgb25lIGJpZyBvZmYNCnN3aXRjaCBkdXJpbmcgc2V0dXAgdGhhdCBza2lwcyBlbmFi
bGluZyBhIGJ1bmNoIG9mIGZlYXR1cmVzIGlmIERQQU1UIGlzIGVuYWJsZWQuDQpUaGVuIGluaXRp
YWwgZmVhdHVyZSBlbmFibGluZyB3aXRob3V0IERQQU1UIGV4dHJhcy4NCg0KPiANCj4gV291bGRu
J3QgaXQgYmUgYmV0dGVyIGlmIEludGVsIGdldHMgaXQgYWN0IHRvZ2V0aGVyLCB1cHN0cmVhbXMg
dGhlIA0KPiBvcHRpbWlzYXRpb24gd29yaywgbWFraW5nIERQQU1UIGEgZmlyc3QtY2xhc3MgY2l0
aXplbiBhbmQganVzdCBnZXQgcmlkIA0KPiBvZiB0aGUgb3B0aW9uYWwgYW5kIGVuc3VyZSB0aGF0
IERQQU1UIGlzIHVzZWQgaW4gOTklIG9mIHRoZSBjYXNlcz8gDQoNClRoZSBvcHRpbWl6YXRpb24g
d29yayB3b24ndCBoZWxwIHRoZSBwcm9ibGVtIG9mIFREWCBzZXJpZXMgY29uc3RhbnRseSBiZWlu
ZyB0b28NCmJpZy4gT3B0aW9uYWwgRFBBTVQgaXMgbm90IGdvaW5nIHRvIHNvbHZlIHRoYXQgcHJv
YmxlbSBjb21wbGV0ZWx5IGVpdGhlciwgYnV0DQpldmVyeSBsaXR0bGUgYml0IGhlbHBzLg0KDQo+
IE90aGVyd2lzZSBpdCBqdXN0IGZlZWxzIHRoYXQgdXBzdHJlYW0gd29yayBzdGFydHMgd2l0aCBv
bmUgc3RhdGVtZW50IGFuZCANCj4gY29tbWl0bWVudHMsIGxhdGVyIHRob3NlIGFyZSByZXZpc2Vk
IGFuZC9vciBuZXZlciBtYXRlcmlhbGl6ZS4NCg0KVEJIIHRoaXMgY2hhcmFjdGVyaXphdGlvbiBz
ZWVtcyBhIGJpdCBzZW5zYXRpb25hbGl6ZWQuDQoNClRoZSBsYXRlciBEUEFNVCBzZXJpZXMgaGFk
IGEgcGF0Y2ggdG8gbWFrZSBpdCBvcHRpb25hbCBhbmQgZGVmYXVsdCBvZmYsIGJ1dCBEYXZlDQpz
dWdnZXN0ZWQgdG8gZG8gaXQgYXMgYSBmb2xsb3cgdXA6DQpodHRwczovL2xvcmUua2VybmVsLm9y
Zy9rdm0vOWFkYjExYzctN2U4Zi00YTZjLWE0ZDYtZmRjYjcxN2M0MWY1QGludGVsLmNvbS8NCkFu
ZCBoZXJlIHdlIGFyZS4gU28gSSBkb24ndCBzZWUgYW55IG1ham9yIGNoYW5nZSBoZXJlIGFjdHVh
bGx5LiBCdXQgcGxhbnMgZG8NCmNoYW5nZSBzb21ldGltZXMuLi4gSWYgeW91IHdlcmUgZWFnZXJs
eSBhd2FpdGluZyB0aGUgbG9jayBvcHRpbWl6YXRpb24gb3INCnNvbWV0aGluZywgcGxlYXNlIGp1
c3Qgc2F5Lg0KDQpCVFcsIHRoZSBvdGhlciBkZWNlbnQgb3B0aW9uIGhlcmUgaXMgdG8gbWFrZSBE
UEFNVCBvcHRpb25hbCBidXQgZGVmYXVsdCBvbi4gSWYNCndlIGhhdmUgYSBmbGFnLCBJJ2QgdGhp
bmsgdG8gbWFrZSBpZiBkZWZhdWx0IG9mZiB1bnRpbCBjb250ZW50aW9uIGlzIGltcHJvdmVkLg0K
QnV0IGlmIHlvdSB3b3VsZCBmZWVsIGJldHRlciB0aGF0IHRoZSBwYWluIHdhcyBpbiBwbGFjZSB1
bnRpbCB0aGUgb3B0aW1pemF0aW9uDQptYXRlcmlhbGl6ZWQuLi4NCg0KT24gaG93IHdlIHNob3Vs
ZCBkbyBmdXJ0aGVyIG9wdGltaXphdGlvbnMgZXZlbnR1YWxseS4uLiBXZSBkbyBoYXZlIGEgcGF0
Y2ggb24NCmhhbmQgdGhhdCBoZWxwcywgYnV0IGl0IGlzIGZhaXJseSBleG90aWMgb25lLiBOb3cg
dGhhdCB3ZSBoYXZlIGJhc2ljIHN1cHBvcnQsDQpmdXJ0aGVyIG9wdGltaXphdGlvbnMgd2lsbCBi
ZSBldmFsdWF0ZWQgaW4gYSBkaWZmZXJlbnQgY29udGV4dC4gSSdkIGV4cGVjdCBhDQptb3JlIHVw
bGV2ZWxlZCB3aG9saXN0aWMgZXZhbHVhdGlvbiBvZiB3aGF0IHRoZSBjb3JlIHByb2JsZW0gaXMu
IEFyZSB0aGVyZSBhbnkNCmNoYW5nZXMgaW4gdGhlIG1vZHVsZSB0aGF0IGNvdWxkIGhlbHAgdXMg
YXZvaWQgbWFpbnRhaW5pbmcgZXhvdGljIGxvY2tpbmcNCmRhbmNlcywgZXRjPw0KDQpXaGF0IHdh
cyB5b3VyIGV4cGVjdGF0aW9uPw0K
