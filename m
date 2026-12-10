Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796944130;
	b=GrweYs+Olfk/UzJlvKAM99/udDPXqcmG3X+Xvt6VLnF139fKANVCrfSisUkXy85zJ0n8
	 LZ1n9QeG7aVORAHNWhGc8/jHNkXZ5Rd3EEh+JA+MuRVWR83Y5Qhgp2GdlQy7CP4+8gdz6
	 XoYw0oxhrSHWxQb1J2RR0KrV/khyoowdKCdATXBs4v/1Suc5go+xduz4x6R6QClWK2CjY
	 l3A1UM5gncQV/STKKFHIrZNIjWHQc/WwzLQZUixy4qIhhZjh7Bc/ktfTqm3dX565NZzTN
	 3PRilLra/ouQJpMjjZe69JBp/J7xYRbZSmzyyyPWihfbL6GEmWpjg2G/WEg7hHVBdwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944130;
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
	bh=gm6VOZ8ljL4pNgwp6EKM3qDvKeS4aEZb85ZesQhmXTU=;
	b=qLvYTVNRAs8fHvjUUVL/gtbUGYEOUOsiw2CRUNkiKj4sFAkqCycniZRCcm12/O6tB0tF
	 ZNip+ROQO5Fs6IybLTcTgfeptRi0Py+yM1rfE8bb5mPR/FBnfFLnOXoOYK76B0omkfWDj
	 rtfvCevJAOZ648V+r9+ZIdpcnZ9qMvN6OBYbKVBdzFwMazKwgWZM0qdcZcZh33hG8LRjg
	 NGLpHlfLA4ypjfQJ6+nqGa1ImpSgQKhKgdBgb5MRZ2mj1uaexgM5Ps0hVLkN4v/Ykj+O7
	 SQ+XTeCAW8gtHCPm+awcdv84oQFwgDOqH+K910r0JVAkHpwz4kWX/43xNI2wBlT4u+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L9K8YvBZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5C6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L9K8YvBZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796944130; x=1828480130;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=gm6VOZ8ljL4pNgwp6EKM3qDvKeS4aEZb85ZesQhmXTU=;
  b=L9K8YvBZbdqD9P95ZcpntNOR4D9GsU4Xv07clu2k/WJEo4E3QK1DZTKQ
   STQQqHgex5gLJxabat80ExBVdK1TaiFfiDOy2a0FEKKIDVwj+BaHuQkXl
   5Q/O6f++N4C7ze8qt0ZPQsGH7z9cDl7g9uzhFGx/6nxZfSW2I9rejEMos
   lhWOSutXt1qERuTqQHmgOe/hBsAE/oXqIyg+Ljn8q6wCVTDH2u7L74yOI
   c5mePb3mhcH+EDx4nzkCFiw3njSkXkUu+IDIyouI5at9o9Kqs4c2IDGPu
   pYM4lt1Tbn0EKyOXtYJAnDlUKJcJRB23gdoyiwVy7vq/3DnNgAKnHhV6s
   Q==;
X-CSE-ConnectionGUID: xs9UQZxURfC2QdrFbVzwSg==
X-CSE-MsgGUID: Fe+zMmPUTEG1ueW/v697Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5880942"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5880942"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:08:49 -0800
X-CSE-ConnectionGUID: PonFj2gwQ1m7NyzIc+EtZQ==
X-CSE-MsgGUID: eciEcaMRSiabZ8fZOT0jQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15487415"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:08:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:08:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 15:08:48 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.17) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:08:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=doFp7UpN52tTOsgnkzVhOJhw7n+EF3hal/m03Ncs/Ad59vC79N8qCehMuOFKUH+J66mNIBKL6AJLSs/CmtniXUNXdHq8v8VFKkchwroH2ut+6PsaeNmdkg0ptn0HMyII1WXewEQBJn4wZZDdgY5jsAHNKMyrrNBfXb9lN33b8WQNXWljG6S87MlrvORpwZBCb0sE2XBoZENkigGrfWI8zsVFo+15sQyLrLFYQJUy3jhvD7LASakAudFcM0C0wwfN7oclwsRZSV6GMvmbeWRhui8R6tgeQhR7m957ECnYebQJtrki9exhToTGFwt0KBS8X2ZJWLuMCbwqq6DzFQCUYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gm6VOZ8ljL4pNgwp6EKM3qDvKeS4aEZb85ZesQhmXTU=;
 b=qOKC2IHAUIYg08HN6K284QjWHlpDZJfY5evSZ21s+CDFpvWb+vzJ5jawR8Yc6xa03rhl4eaJouS38h+tpOrcJgFpy72IRbjxszzoRaPpxtuBKFQ6AIBBEgNDynyhcYK9uNiYnJ6BsTRji4TxPW/u7fE5T3L4w7sGVS3PJCciCWE1riprh+xpyCiP40Ggr5SPdgLXEMUGWZMIq9+WXqy/kS88JEobn8k4MHpbaUIDPg3lwTc488d8txr0SpH3uv0GRv9McI2/PWJFCrqjWHY0TUxJFrH8YFZwQw83I4dnNO+2PAZRoEt4zlVSlCRpTqfPU02xPvF5A2xdScKtLVHYbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA3PR11MB490611.namprd11.prod.outlook.com (2603:10b6:208:61f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:08:45 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 23:08:45 +0000
Message-ID: <e087eff2-f74a-41df-8b28-4b5781992555@intel.com>
Date: Thu, 10 Dec 2026 15:08:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>, Tony Luck
	<tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, James Morse
	<james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Drew Fustini
	<fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>, Chen Yu
	<yu.c.chen@intel.com>, Jinjie Ruan <ruanjinjie@huawei.com>
CC: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
	"Dave Hansen" <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
 <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
 <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
 <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
 <1eb6499d-1b9e-4817-b53a-fd45b9d61d71@amd.com>
 <9d2164aa-b7dc-4d78-8057-f86dfd07617b@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <9d2164aa-b7dc-4d78-8057-f86dfd07617b@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0329.namprd03.prod.outlook.com
 (2603:10b6:303:dd::34) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA3PR11MB490611:EE_
X-MS-Office365-Filtering-Correlation-Id: 86f535b5-3cb0-441f-8d1c-08df571289ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|7416014|18002099003|22082099003|921020|261028144727099003|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: AyQyUewwxw8naeiIS4l7pQVxhjmEtT+4ax+4AS2QzW+pDTTVB7DwDfh82/86P4oBzGUvpqfbd/LFPPV5uNfQE4+6Plo4cDWzVuBt8IuUEwxIoagNKB9Lz0d5KiMJ1juzfVTtj3eLhCqKcAaqbSsojtuhBrF/MuxNfeN1fErd95/gsNDYl8UcBf4CNKxVy/0bG9Jvk+BQ5BsZgPfH5rdBD2BpGSalZn4MUJ+TxWTRXIPSm0yXRrWPTciHgN66dVj5Ay34bWJOMACKLL4nYg5vUCqSy2GfNv9VTjfjjI11kJhhFlfuu40zlNyRY5FXEXbpF2ZSoU4Q7lqYZrBorOZO1Wh20feR+0e2PV+vs5ofTD8RaRAuCsolUt2NVNgWiobBMiWWV4m2mWey2pNQKVP3770tNQUKfsDirijGfLQayDzDnC6jziXofM0xIT4N8xUHaemwbsjH7e6yA5jljh8dExVe+rFIhgJmGOVSJrqHGgwAVfPlLQlatx0C3l0uxexWvjMICWh7MMDv4USTwVDsviD1iIlSxYKtLLhK0Dg7Vj163A6eNAUir1pC6D9ae/UMgmQ9PlEGvouNLokcIEsv22qh6moOUaYxAowNaM4kwPtypwBqLYMjyEHOQOknSz0Pt1fk4+tndBFEdxkwfNOTI/PhRfmR+HD+NN9Q7McaeLI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eTVsM1J3bnEyWVpOVlFJSWY5K2NqQktuRG9FL0tXWmZhNTVReDl4K1ZTYjIr?=
 =?utf-8?B?ZnJ2dXQzZ2JPRkZLYzhBYzJrZHRJUGpOVmtWZ3FnNXV0ZmhnYTFNdFhJY0Q0?=
 =?utf-8?B?OXZKWURObDFEWHk5bkhidFBManpTN0d4SkdIVS9tSkNYWXFVcUtBaGgwczFP?=
 =?utf-8?B?TG9pSndVOFRiOVkvakJpNHd1VGVicFRWb3VSa3F5cUtVc1FkVE1zbWZtWERS?=
 =?utf-8?B?dHRVdEJ2SHBob2ZSczhzUTh6Y2FYOG04YWsyMEpEdmFjdUU0TzRFUGtlc1ha?=
 =?utf-8?B?OWdDdm1kczl1NS9IOUpDUUFSRERLR3ZhYUIxWXZQSEtxNjN5TTlVejg2bWFU?=
 =?utf-8?B?Z0VqcmlqMHpreVVVSXVibVlqa29ick9mSzNZdXEwUlBIcUVkanNxeStDczFL?=
 =?utf-8?B?U044YkJ5dnI0ZENQQ09SejMzM1pQMWh6d1lKUm80LzVkSy9zc3pnSTBwYWtp?=
 =?utf-8?B?MW55ZlNBcC8vWGZwNi9laTRkb09MWlY4YjJHS1UrSW9xajlCZVRYa0Q4MHBD?=
 =?utf-8?B?OXhaZ3ZqVDhPOGwrbW9rbzJNdFQxc3MxTFBMZURvL2tnMitCQklVaS9jbTNL?=
 =?utf-8?B?dUZQeE9QWHpPLzZzRCtZcHdMaU1qRkpqMWhKNUJ1U0JMK0JtQzVVWmwwajZo?=
 =?utf-8?B?V0dYUE41V0Rkc1FhRVV0UnBZd1VmQWZML1Q1MlhQN1F4Vk5UeC9yZUhWc05t?=
 =?utf-8?B?NXJ1RHd3MXI3OCt1Tk1JWm9WV05XNG92OWZXTVQrNTNQRzJmRHIyQlg4L1cz?=
 =?utf-8?B?L1NqWWU4MmIyeWNPQTZQMUFPbVovcWdqVENyc2ovYmw4b0VjTVBEbDNNb1Iv?=
 =?utf-8?B?cThVemJrblQ5NjhyNlFXb2lSa3ZuYUwzVUFMMS9tQ3lnNEE1UWpsakNZWDlM?=
 =?utf-8?B?by9jaTRlZVFZUlJvaXVWZHB2amI4MEJwUjRKbyt5Sm9iWU93WThsV3BvbjY0?=
 =?utf-8?B?V2Q5Mm9nQ2FzQUNxSWJvcnlQdUYxcGZKMkltM0IxUnVVUXRxdHRWbk1UN0Ni?=
 =?utf-8?B?VDBEREdSb1lVaUc1dzZDTTMvWlNqaVNtMGJtT0xCNTQwVy81N2dmUWhvb0VI?=
 =?utf-8?B?MVVNdElWcDlQTDA0bzZDNkZTVTFtWnpJSExRblFJMDlta0Q0ZmlZTTV0U2ha?=
 =?utf-8?B?QmlpWEk4UjhGKzYrMUd3VzlBU1hFZThtc0NNRGNsdC9mZ3laeGZKdGQ4Vkll?=
 =?utf-8?B?MC9QN3dPbzJZVXFnN2xONkFFVm9kSng2a0lMdnp5LzVxTXgreVJnRk8rTE12?=
 =?utf-8?B?TU15ejF1SWJmZ3Z3dExBcmM3S2p2ekF0Z2lKTTdTVGFkMFN3L3RnVmFKdkNE?=
 =?utf-8?B?cDNyVFhaOGQrTThmT0RleUtvNW5TaFgvR1Rpbno3eFk5cU8zMFRYM0FDQjNV?=
 =?utf-8?B?Ni8yZEVhNWtnTFdBMGJyTXM4RGNkN0t5SVBqdHhQR3BNYXN1UWxkdjZnQVBG?=
 =?utf-8?B?SFNsTmw2RVhLVndLSVo4ZFJ5czlHOUJJVFBYeElYVXA0NkRub0FVVHZwUERp?=
 =?utf-8?B?d0Juajd1V0xwWlNjemtaQlZJS094WnR1ek9xNm53L092MktaRytQYzBYM2Vw?=
 =?utf-8?B?YnhaT3puNVRvdHNLbUNxa1RGK0c1QzhlbnE2SU4waXc4VmErQk15bFlZRmo3?=
 =?utf-8?B?Wjc0U2dneW0wUmdtc0J6Wi9jWlMxSGV0MlFUeEVYYUx2cjJncnRHM0pkcmZC?=
 =?utf-8?B?VEQ1Z09IZWZOb3ZLV3J5dUtaeU5ncHYvRDIvT3ZRTEpKblJWaWprL1lVdEk2?=
 =?utf-8?B?MVhPaEtXMy9JakM4czB0TjN5U1p2R04rakxzN0p1Sjl5UVZOMDlMckhzM0g0?=
 =?utf-8?B?R083WFFIUFVGTTBtQVJUNUlNWkJkMlRwcXRMWXh2M2RWWFZIRzFiT3JHVlhp?=
 =?utf-8?B?Njg3ZU10UVhGbVcwNUxWK2pVdXNIWUFMRVpWeWEwVjYzL2RIZjR2M2hiK0Rw?=
 =?utf-8?B?T1g0eUlNQWZVdUNlZklUOWNSTC9zbWxFSzQwRG1Ca2RuaVFpN1hlcXVIY2ZH?=
 =?utf-8?B?bURZeDZrYzZtM3pjTEVuaWhKTmtaZDZKL0ZJNlpRZWVLYTZFMWZQbmZyS3lC?=
 =?utf-8?B?QlRORkVFYXJhc1ZNUXlnM2ZmR2NiMlkwTExlN1lnZndBbHN1c2JRekRia2E3?=
 =?utf-8?B?RGN5dGN5UE80NE5LSFBYU2VXNlJDRDdoUlBxYVV5bTVSNjZXWUhCallSZlpz?=
 =?utf-8?B?cVRJNUpQclRFeTVrQXNpNHMvUFhLS1phYi9Mc3dWSklnTTc0THg2d3RTSXhH?=
 =?utf-8?B?aFlmN3BmR20vM1k3SWYrMVE1ZTE5dHJuSkhybGx4WkdERUVpYXRpMFdIYWhH?=
 =?utf-8?B?Z0pBODlmTjExb0JpbGtPUVFZV2J4OWR1Kyt5VlhzUGlZVC80aGtwNUhRc2Jl?=
 =?utf-8?Q?Le5Ur8J2TJ4GgM8g=3D?=
X-Exchange-RoutingPolicyChecked: S9U60CSPsZa40KmithwjF/M5ulyExfEp3DahuKboeewYHerPF3EHINncXFXEsXvwlRzUtDMvzwL5gSpJ8p0wBQuGqpR13YvEC1Vo7ys+57bhKHN/Jak5TkfEz68RROnvQMcNkRE/mfcBrrt5GJXuP52G89iTjsi2lzAPyxqVJUbe5XuJR857GFNwjeLJjIRzQbhxMA4csU4sVxMrpuGScfdfD/KU5/YwKjZvYpbWJxgUkKnteV3L7RJV2wq+QUGcnWhJJs2GamNoNwiQsijA8gq0BZDiNLOjxJd03yHp6vtZjkYcKkiiFuPcg19KJD8/Y/5IpBkWaKXBWGdBr39/DQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 86f535b5-3cb0-441f-8d1c-08df571289ea
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:08:44.9880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZhrhEc6jCMpSLPu/8tlHDlm1jszuumxZha0JT0DOOGSG18H6Fo/UnMzdYSlSMGzJ9kzXYU3wUXkrJSlVwfsDzJwAYvLq/w4mbIC9aSHtLLE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB490611
X-OriginatorOrg: intel.com

Hi Babu,

On 12/10/26 2:23 PM, Moger, Babu wrote:
> On 12/10/2026 12:19 PM, Moger, Babu wrote:
>> On 12/10/2026 11:15 AM, Reinette Chatre wrote:
>>> On 12/10/26 8:29 AM, Moger, Babu wrote:
>>>> On 12/9/2026 5:08 PM, Reinette Chatre wrote:
>>>>> On 12/9/26 10:06 AM, Babu Moger wrote:
>>>>>> On 12/7/26 21:47, Reinette Chatre wrote:
>>>>>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>>>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>>>>>> On 11/19/26 23:04, Reinette Chatre wrote:
>>>
>>>>>>>> One question about the naming:
>>>>>>>>
>>>>>>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>>>>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>>>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>>>>>
>>>>>>>> For GLBE, the naming would be something like:
>>>>>>>>
>>>>>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>>>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>>>>>
>>>>>>>> Is that the expected naming convention?
>>>>>>>>
>>>>>>>
>>>>>>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>>>>>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>>>>>>> ... what does the third "global" scope signify?
>>>>>>
>>>>>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>>>>>
>>>>>> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).
>>>>>
>>>>> This sounds like the AMD marketing name as opposed to reflecting a property of the
>>>>> resource self? What if another architecture comes along with the same feature and calls it
>>>>> "Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
>>>>> terms but instead aims to provide terms that reflects what the control _actually_ does.
>>>>> What does "global" signify? Could you also please consider my question above?
>>>>> Since the control name already contains _two_ scopes (L3 + NODE/ SYSTEM), "global" reads
>>>>> as a third scope that I find unnecessary and confusing.
>>>>
>>>> AMD's MB control has traditionally operated at L3 scope. However,
>>>> customers sometimes run workloads at NODE scope and other times at
>>>> system scope. Managing bandwidth controls at the L3 scope for these
>>>> workloads can be cumbersome. Therefore, users requested controls at a
>>>> higher scope to better align with their workloads. That is why it is
>>>> call it "Global" here (meaning either NODE or system wide scope).
>>>
>>> Right. To use this new feature user space needs to know what a domain ID represents.
>>> The GLBE control can be either NODE or SYSTEM scoped and the existing planned naming
>>> (MB_L3NODE or MB_L3SYSTEM) already reflects that accurately. Adding another term
>>> ("GLOBAL") that can mean "either node or system scope" when there is already a term
>>> that indicates the scope specifically is unnecessary, no?
>>
>> Yeah, that is correct. We don't need another name.
>>
>> I misunderstood it looking at RESCTRL_CTRL_NAME_REGION0_MAX and RESCTRL_CTRL_NAME_REGION0_MIN registration code.
>>
>> Just add the control to the default resource with the new scope.
>>
>> +       hw_ctrl->r_ctrl.scope = RESCTRL_L3_NODE;
>> +       hw_ctrl->r_ctrl.type = RESCTRL_CTRL_SCALAR;
>> +       hw_ctrl->r_ctrl.name = RESCTRL_CTRL_NAME_DEF;
>> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.domains);
>> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.emulated_by);
>>
>> This is fine with me.
>>
>> info/MB
>> info/MB/bandwidth_gran: 1
>> info/MB/control_mode: [legacy]
>> info/MB/delay_linear: 0
>> info/MB/min_bandwidth: 0
>> info/MB/num_closids: 16
>> info/MB/schemata
>> info/MB/schemata/MB
>> info/MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
>> info/MB/schemata/MB/min: 0
>> info/MB/schemata/MB/resolution: 8
>> info/MB/schemata/MB/scale: 1
>> info/MB/schemata/MB/scope: L3
>> info/MB/schemata/MB/tolerance: 0
>> info/MB/schemata/MB/type: scalar
>> info/MB/schemata/MB/unit: GBps
>> info/MB/schemata/MB_L3NODE
>> info/MB/schemata/MB_L3NODE/max: 0=4096;1=4096
>> info/MB/schemata/MB_L3NODE/min: 0
>> info/MB/schemata/MB_L3NODE/resolution: 8
>> info/MB/schemata/MB_L3NODE/scale: 1
>> info/MB/schemata/MB_L3NODE/scope: NODE
>> info/MB/schemata/MB_L3NODE/tolerance: 0
>> info/MB/schemata/MB_L3NODE/type: scalar
>> info/MB/schemata/MB_L3NODE/unit: GBps
>>
>>
>>>
>>>>
>>>> We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on how MB is configured on the system.
>>>
>>> Right. Depending on how system is configured the arch driver needs to enable
>>> the right control. Do not use a generic "global" name that leaves figuring out
>>> the underlying system configuration as an exercise to the user.
>>>
>>>>
>>>> Now, I am wondering what changes I need to make to my code in [1] to have the control appear as MB_L3NODE.
>>>>
>>>> [1] https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed- b4383ee7d1a0@amd.com/
>>>
>>> ok.
>>>
>>>>> I understand "GLBE" to control _exactly_ the same resource as the existing MB control
>>>>> with the only change being that the user sets control values on a collection of
>>>>> L3 QoS domains.
>>>>>
>>>>>>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>>>>>>> highlighted on slide 5 of
>>>>>>> https://lpc.events/event/20/contributions/2368/ attachments/2066/4625/resctrl_2026_combined.pdf
>>>>>>>
>>>>>>> I understood from your message
>>>>>>>
>>>>>>>       https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4- a269-7bdbd0c923b8@amd.com/
>>>>>>>
>>>>>>> that you agreed to this?
>>>>>>
>>>>>>
>>>>>> Yes, that's right. I may have missed something while porting GLBE on top of your series.
>>>>>
>>>>> There indeed seems to be a misunderstanding. From your answer I understood that
>>>>> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?
>>>>
>>>> There is no issue with the naming itself. The only requirement is that the control name and the schemata name must match.
>>>
>>> The schemata name is the control name.
>>>
>>>>
>>>> $cat schemata
>>>>              SMBA:0=8192;1=8192;2=8192;3=8192
>>>>                MB:0=8192;1=8192;2=8192;3=8192
>>>> MB_L3NODE_GLOBAL:0=4096;1=4096
>>>>                L3:0=ffff;1=ffff;2=ffff;3=ffff
>>> The email started with accepting MB_L3NODE but ends back at MB_L3NODE_GLOBAL?
>>
>> What I meant is that as long as the schemata name matches the control name, we are fine. We can simply add the control to the default resource with the new scope.
>>
>> With above changes.
>>
>> $cat schemata
>>       SMBA:0=8192;1=8192;2=8192;3=8192
>>         MB:0=8192;1=8192;2=8192;3=8192
>> MB_L3NODE:0=4096;1=4096
>>         L3:0=ffff;1=ffff;2=ffff;3=ffff
>>
>>
> 
> Coming back to your documentation:
> ====================================================================
> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
> <resource>_<resource_scope><control_scope>_<control name>,
> <control_scope> is dropped when resource_scope == control_scope.
> 
> The resource name is <resource>_<resource_scope> but this is not consistent
> for legacy resources:
> 
> * For backward compatibility all legacy resources have a default control
>   that has no control name, and when the control scope of the default
>   control is the same as the resource then the control schema is just the resource name.
> * MB resource has resource name "MB" with implicit L3 scope, any new
>   control of the MB resource contains the control scope as part of the control schema. For example, a new "MAX" control with L3 scope will have schema MB_L3_MAX, or a new default control at NODE scope will have schema MB_L3NODE. Similar for SMBA.
> =====================================================================
> 
> You have provided the option to specify a "control name" for each control using the following naming convention:
> 
> <resource>_<resource_scope><control_scope>_<control_name>
> 
> On that basis, we could name the GLBE control as "MB_L3NODE_GBL" or "MB_L3NODE_GLOBAL", or use another generic name.
> 
> Do you see any issues with this approach? Isn't this similar to MB_L3_MAX and MB_L3_MIN controls?

Yes, I do see issues with this approach. See my previous three messages in this thread.
Instead of repeating myself a fourth time without receiving a valid justification in return: nack.

> The reason I ask is that we might introduce other controls in the
> future with different semantics but the same resource and control
> scope, such as MB_L3NODE_<NAME>.

When those arrive they can receive a name that matches what they control. I do not see
GLBE as anything but the default control at a different scope.

Reinette
