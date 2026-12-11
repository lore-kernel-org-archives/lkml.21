Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026903;
	b=vQMdv9GcGwA6QLw9McrHcHJkCPLghquK0dZEJ7S+VfCdbznYV3tGdRzN7YXAyH3+Ca50
	 qtXWNLSsdMtMvt1Y/8SQwrxwaHP+nAF6FtPeSZlnp10TghSlXkOm+Uu04i2ZOAJpOSTT1
	 vPk0Qu5q3R+a526wdHhrFPcpP0EJqozqVJL8n+5TtPp8hpzjPclQj+LLtzmcj8aWDpJGC
	 +LqdpnxLBtMf2pd65nOI+E1Gon/WpDtr3sf/YXP7BnpRycDgMuibMNvpGSM66DSTT1dFI
	 cky9ZZbSUveimE8IJ+Mk9kKqbfUPk/d5BKfZ3IxJi188TdsVPgQPKpqsqVbVfi4A/hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026903;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=R795Ba9k4kR7kc21W0Zw4AFeMD0ocyt2GpqNuHSX3n8=;
	b=T2JGJwH1DaB7C9651t9+pROqN2AxrGZLEw54yQZqYWvGRZ5IgcicDV4bc2ahs+3dnvOo
	 nJx5UvnHYvWEWG3yJSImRyfBUYNxiqmkiAI23uPduHuNHLf5jZZITzqv4CwY5oJPywqKV
	 ClFHWW1mFkU9ByyZd3S8YXbDZ2ye5OFS4TIvpz+pa11uNHRQeTlTo2wi/g/EWtbvDp2Ox
	 eh/HDGc8nvRlp6LxhmsKhO0M3mutCvPOzhBtz2WU+W1nF+h+FNI3R/jdMT6vD/LkQ5QOZ
	 TdT7RmegR5fWMTyVCTvlLR6VwQyDsZFz3azdOWd1Dhy1l7lxAprEEaEAFKnLWo9G+2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U1ze9FMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10D6606A31A;
	Fri, 11 Dec 2026 22:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U1ze9FMq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797026903; x=1828562903;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=R795Ba9k4kR7kc21W0Zw4AFeMD0ocyt2GpqNuHSX3n8=;
  b=U1ze9FMq432mAN98f427K/yaaaKTonJdKQQfYNac2Fy6DLm6SDmsiOJU
   e/60gF9x1N1sym9Yj+bnFew+b4BDmXVJhNl55WHSbZR2ts2k/fgAVxTV5
   zYl5TI4+zQrZntdwxRChZatNdl0/vAvsXPZJ5fzQZfLG72nw3atTC2JNp
   1TewXuBQ1TIyVzkSsCNrZiD//tzR3psvieIJKh+dOSMiz2p3drg+doTMw
   PofAxy4iyKDtmlzJeHyMYHpTZ5Gv4HV1pCLAr0dEfUYCCYOf9/DrJqzxy
   vosebL2v8wuxvlE9KU9p/1/u/lbBwGBS6EaAWBOPw2P/uucLUdwnemCc6
   Q==;
X-CSE-ConnectionGUID: 5XVo7RZmQX+EhNoZahaoDw==
X-CSE-MsgGUID: 307+MscNSxSiE4QDnAsflw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6062816"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6062816"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:08:23 -0800
X-CSE-ConnectionGUID: ay8ZV4sySBK765SqBDG+nw==
X-CSE-MsgGUID: 56oG6sP5SiyMrf8rv/DUMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17692468"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:08:22 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:08:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:08:21 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:08:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QkSE2M5/JgcJWw8IrrTNeYZAZLCA9CIqK28lN4QEwNZpFHcHZqNK8SA6tgG9LaF+Y0jBE0DhaAIv1791Wms3ZWJldIwMTpKg5oPylANBx+II8yLagmfQdNoa45OYd61nrmQqeHjCKWI8+Pf4AUMm/vcszGfI21UslYrQfoiVyEEBnrXy/C2JweKHgWWTgyFnr9NqWWmkGRZS7SXJ+eHee+fOMulRSD4qDnlidkKDfAZZ/1XQbBIbqvW1hJ2s/4l6mF+3XKHIBC+AghzJ6UEHD/zosWkDoc0GQifebtvCEkl4eByy1LkUWLiG3usi8MeXXjD2kmfPvuuELuvHPzX1UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R795Ba9k4kR7kc21W0Zw4AFeMD0ocyt2GpqNuHSX3n8=;
 b=gUz7z0M9sVBbREPcWn2EFcgkQnQLByTmm/vciWq0/LiW/npiQNP34RJKWbAMWmONCuMi+qfUyQEkiD9/mzO5T/dvmZ/O7Xg1iucQvo2vhpyoQPl4L+um8F1w6Lqq018zOHcpXvmVdVyby+T8hrlgqjPqng56EmSR4VLENzjrBWQX0bCXoehF2a1PvdQIC2U52UGTIU4Pt9XfchaJ1S1/RzE0WqVJVrQLdpatxbpV3z6xCzgyE4ofwmzpHl8SzSdUWvVVFvtdmG86nmxRwRAncmJMVbJ2PEe3poXN6f6oJkBbs8S1zDyjrQvTGfyPD+kALu3oN6gA+ZsZZBQIGuK+tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by DS0PR11MB6495.namprd11.prod.outlook.com (2603:10b6:8:c1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:08:14 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:08:06 +0000
Message-ID: <eb7f115d-41f6-475f-9d97-5778c0b2f1a2@intel.com>
Date: Fri, 11 Dec 2026 14:08:02 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: "Tantilov, Emil S" <emil.s.tantilov@intel.com>, Brian Vazquez
	<brianvv@google.com>, Brian Vazquez <brianvv.kernel@gmail.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, Pavan Kumar Linga
	<pavan.kumar.linga@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>
CC: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay
	<joshua.a.hay@intel.com>, <linux-kernel@vger.kernel.org>, David Decotigny
	<decot@google.com>, Li Li <boolli@google.com>
References: <20261209164955.540174-1-brianvv@google.com>
 <5c0524d1-63fa-4273-86aa-2b7aeebeca7d@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <5c0524d1-63fa-4273-86aa-2b7aeebeca7d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0111.namprd04.prod.outlook.com
 (2603:10b6:303:83::26) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|DS0PR11MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: ba22fac1-eb2b-4ba0-d254-08df57d33bae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|921020|10067099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 1CYGzhBUwkvPU0zgQrrHeWOKjy052t4B24OCerzDy5zhuBusEO9Qd9j8wrbBUteqoZHX08iLSY4rnE4WGmHsU/GoNq+61MCbuCoTtd3QbIzuEka7gEegnMyKGA+g9w/MIFz/OHVwYFab3SYPboDvZkS9lnEwxeurwQYYm2Df0m8Mw/fd8AbIjhYPtkwUX47FB9cF/jSHFiWV6mypDrN96KW2SfuVqUySZt8ZuzIC2DqovAbXg/ZMb7HlJXICCQwhOX4C++LT3DTzVteOPIizucnUWFpL53iFAiOP+Q+7c7bvVOhqjce9803liMwFIhgCH4XHdqPv5fe7Bf4lwYc4gOcPMiX0dvq8OKY1iMh8yYDH+0xwZGv2LGQ/uvb2UVPwtGUGuJpxRO2D0qUpBtOleDjtqfMjdRBr91kZ4COmSs0G6rnNQjumAsPQU5mgGlkzRsRMN20e3IXagwf7YeESsqDtFzroUKyTS88kivS2IZjo7ZiJOK4yq/NDTh1LTNRpHALLkR0GK+nFztlRCeZtQcWf7xNzn8mF1gOoloiOpjJUk7ru+M4xrLzVBflhbttQCowWCRczECbW/t6kd5V7nx9uLI4E2Ug07RRJWKCQDqh0FhH2lcY31aGBfIumZbb4upoefVfO6EmZMmqMCtZp4hb/yldctscuC081Nsi2mh1382Vw6OG3OdZZcB/NjZMos8ByYgolZM/DlSpKjyMP2g==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y00yMjNIcnFaWW84aGFYL3lTbmFwbkdNODIzYTRTU3NTdmx0RGxIZHJBUWFZ?=
 =?utf-8?B?ZFJyOXUwYkRXUk1vK1MzWWQ0a2gzOHNYeWN1NXd4OVpyZFJVYmttY2lWM3pZ?=
 =?utf-8?B?eExSTmQ4MmxXYXh0LzhxRUlvaGNtV1UyQVN6QjQ4VTBZT2pjckNIcU5qd240?=
 =?utf-8?B?VW43L2R6bHpiWXBheERQL1JOL3FEdWV4djVWcEJrM2xSdGk4RTJ6MUdvaUgr?=
 =?utf-8?B?U1pUSzJDeDBCeW11Y29tZzM4WFUzSHA2d1FleVhrUjBKaGIzaHNndk9pYjd3?=
 =?utf-8?B?dTl0Z2VEblFWQitkNEZmRC90d2VqTVoyaStUUUhoc1VrZ08zcEtPTGpSNUUr?=
 =?utf-8?B?S0ZZZE1ReGY0bGlML1R1UTFreWY2L29adTFOdmRwUzZncUtUamFhZWlLN2RN?=
 =?utf-8?B?MHoxQWNFbFN4c1YrbXJxUXhxdG5zVFdMVHYrUGYxT0dGeTFJM3VRVk9hRkRQ?=
 =?utf-8?B?Z1AxUEl0OXhhcjZIdGo5S1lWWmpLcExYRUlkZ01laHM3cmRtUEg0a296em5j?=
 =?utf-8?B?enFrNUtlZE92ckx2eHhDNkZ6NUlOMnoxWGtVWmt4S0FCSHF6QVNCWTZ0SnZK?=
 =?utf-8?B?elUzL3VnQ20vRG1UeGs5MDYyQkk4RE0xcDVwQVVDRWFWZVVzazN0cnk4TFRU?=
 =?utf-8?B?YWJPNEJ0VDRUQmhQbXUrVVlvYjR4UkpWRnZyYnhUYWJLb0ZXekFJTVVkUzRm?=
 =?utf-8?B?N3lCYmRrMzM5ZGJrN3B1SWJZQytIR3VoNlg4aDJnZjUzWnpGSWdLSUtLdG9Q?=
 =?utf-8?B?RGpRWDhCMDBpclM5bmFwdStNVW9xOUwwQVVsWmZrZE83VDJpd0dMQlJXOTdp?=
 =?utf-8?B?UHh1NXJoQ3JJc0pNOHVjUEdQeDBrelpCd2ZnTlo5bTNRcHAvR0xBVmViSEpw?=
 =?utf-8?B?ci9wUVN0ZVVzVWV6N3Q0eXZPbW1taUVJdXVrK0NqWXFUcHlNeFIzQnVia25J?=
 =?utf-8?B?cHptRHlEelZVaTFOeTJHZjhBam1Cc3U5WlJ4dEJ4MkdqRUN6dENoYjVvOGdi?=
 =?utf-8?B?QjR1R1pTQ3o1UUF5Zk1rRlBNT01MS3V0KzVjYzdXM2xMZ09yTytmdm50RitL?=
 =?utf-8?B?blNGM1c3cERMSm5vdjFMZWxpclFLK2hCU0pYUmJYN1J5QnFBNUNTVGl2cm0w?=
 =?utf-8?B?ZHZDdWFyU1UwcTVBVjRoWnZ1M1BCVEg1T3A5Zk1ReklXTWZvdmxheFd2b3lK?=
 =?utf-8?B?SjV5RmR6emVtNys2YUVYWlBDdmZXNXBOd3MvVFpFdTVlYWZ3c0Vjczg1R3po?=
 =?utf-8?B?MkY2UDdEY2dvSi8zTXhIRUxEWjdtblRCTHBwOGhXTjQ5WmFtcC8wM0Z1dDNy?=
 =?utf-8?B?ZndOVHZ5Y3lnQVgyRWxVcFAwMkVDL1ZnTDBDeUhVak9meEg5NVVqdjFuUWF0?=
 =?utf-8?B?UTNab2w2VURoOVpOcytMQ3djUXI0Vmt2QkhxZzRZeTJwWVZVeDRINzRTb0Vu?=
 =?utf-8?B?V3BrM2xKckFRSytBaTAyWGt6NXBGMHlWRHRnZ1RKM0toNlN6MVlVU3Z4cS9u?=
 =?utf-8?B?dUxWVGplSnZadUZqQWVrQ0JEUHNDUkdVd0dlR2VQc1YycDRrOVpSeElWWFpP?=
 =?utf-8?B?cXVmd1BtZW1OT3JuVlNYeG1uWHZoQytxUmpVQmhxVWJRYXg1V1UzL0hlTWYr?=
 =?utf-8?B?K0ZOK3FRQThSYitEaVh0VkNvbGtVVDd6NytnQTlKVXJTRlRTNUVvUGtVRC9y?=
 =?utf-8?B?dktXbWQ5U2ltZ0NCNnQwSys5WFZpMFNUMXh1Q29Oc3FjTElwQWxrRVcrZ3di?=
 =?utf-8?B?d2FIeTV5S0tLY1dwZ1NsS0ZFVC9ycmpxZ2ZqbGFKckdQdmNuL2RxYnlZTWcv?=
 =?utf-8?B?L0RDcnplK3RNLzcrWjBqejZnRzhXcy9adHdWZ0JMZVdwRE9DWHg3NS8xSllR?=
 =?utf-8?B?c1Y4UmNhcHNjMHZTeGpGZjdXZ2VqLzF4UzZ6aFV2d2Q3VFhOZWUvYTRrOUpJ?=
 =?utf-8?B?SGdEM1FPUVc3Q1hqZlJwalFUVEFxTWRYQnU2c1N5WFlZb25Hd21LQlVUcUpQ?=
 =?utf-8?B?cUxFVWlVSVRkT0wwdmZTWVhCdE1qeTgrWm1CZHFDV1BwK09Ka1QxRnI1Vjc3?=
 =?utf-8?B?QzFVQnNKWDA5cy9BVW1MaVhraGhoZ0Z6U2NyZmJXU2k5TEdiRG00cnNMS0Zt?=
 =?utf-8?B?c1ArK3Jodk5LRlJnano0cDBnSUh0NDYzaTEyaDEwaTlQRldSNVRRQk5ZdmZE?=
 =?utf-8?B?S0JoQS9xaTFEQjdTVE9Fa3NsUUlqYUVVTDNycGlzN3M4ZU1hd3BRTFBmL2lP?=
 =?utf-8?B?dEl5ODFpSThKdVRkWDNWMFViQU4xNHRBbmJ6Z04vcWlURGg3U1cxaXhwRkVG?=
 =?utf-8?B?ekVVZi9YQUFtZkdQRytSQjYyaE1KdVpkWHphUmNIcTVxRjRCYkJDZz09?=
X-Exchange-RoutingPolicyChecked: TvoIcrZWWO5/iXs0/cKU4HYqnnzbdJ1+7s5yXWmirAFqNkFy/G0fV/B2P91hoeSvAe1nPG9U+Q/Ym7dmiKvVxD01qEGdlvMn9qT5ONOdDKqIrh8kWdEwogFVfJVQZHRs/lFWitwa4Ri7p9KwiSo7WyLU2Gtaz+JtLMt7uw+s9GH49NmPDBSCsDIcT9lekg96WIdnsuC2GpUW8hiRxtxBccaPAhwZgmQ564+yhFmBH5LjDKd+VS8jysIkLhWgiBQoWP81nozOXGC4B+GGm5QgxK23YB/2Jua3r92WVa+WnNqjLpviZcunSVSmK2VGPKBpRJdTY8xsAnVhGezbHmsr/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: ba22fac1-eb2b-4ba0-d254-08df57d33bae
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:08:06.4879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RMhGCQo3+4VQ0srwV596s2ibjJf3CmyFwesuwQUd9+VHSnjQQfjtBTSgtm6Yydp/r0d6JMvSAeBYcTfO4v5C9kSu7hzPmh1/1HUIh59saao=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6495
X-OriginatorOrg: intel.com



On 12/11/2026 11:37 AM, Tantilov, Emil S wrote:
> 
> 
> On 12/9/2026 8:49 AM, Brian Vazquez wrote:
>> In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
>> qid_comptype_gen to determine whether hardware has written back the Tx
>> completion descriptor, and then reads the remaining fields (qid,
>> compl_type, and q_head_compl_tag).
>>
>> Without a read memory barrier between the GEN bit check and the
>> subsequent descriptor reads, weakly-ordered architectures can reorder
>> loads such as q_head or compl_tag ahead of the GEN bit check and observe
>> stale values from a previous ring wrap.
>>
>> Add dma_rmb() after the GEN bit check, matching the Rx completion paths.
>>
>> Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
>> Signed-off-by: Brian Vazquez <brianvv@google.com>
>> ---
>>   drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/ 
>> net/ethernet/intel/idpf/idpf_txrx.c
>> index e3a68b4e97d5..113d18f182a2 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct 
>> idpf_compl_queue *complq, int budget,
>>           if (idpf_queue_has(GEN_CHK, complq) != gen)
>>               break;
>> +        /* Ensure no other fields are read until GEN bit is checked */
>> +        dma_rmb();
>> +
>>           /* Find necessary info of TX queue to clean buffers */
>>           rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
>>                          IDPF_TXD_COMPLQ_QID_M);
> 
> Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>

In case Emil's reviewer status is still pending.

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

