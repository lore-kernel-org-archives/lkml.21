Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579640;
	b=Kwfssn/IMlBQHdHGITQZ7RDrHdrehnVxx7StOhoyVhSd4T3ynD4agnvmo0Rv/KA8nVeq
	 XerAurgoM1L9yLjjDKdRbcqRKUTIiVQ7nWGupfSvG2aFzjNB73XgHB2t6X5Fmj8kjeW44
	 iH05/CKOmy14iqJIk0iaDqJm1yJuhZAvi7DT0Oxoo7aODK1nRJlJlqCN8yxS2Bco5lYpM
	 zwRfoqvifZcAP/kGknfHChL8pdriWoheWimK0XpXdJNCJIEn4D4Oozb4AEbCD2mGRPNl4
	 e0VRsg99GEAQ4kvM/8ghmS/Ha/FJK6RKZYF71P1CEnVH7UVGa09YDCck/uyOkyCqLAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=kSt5J2gf0bLBwPKfMK1hWV6SaiKYiP69ZnJJxsB5xQk=;
	b=X58msJJ5CB97VjpYWlxH3nSj/HahBTfWhEOzjkL8eWI7Fs/+3YzUSbeN02NGa6g4kior
	 K/va7JDIKgQHSgstSOJMCnBxIR0/8XxhTxTB1JGN7G4TAa9vOBui0G/LFC/kaEhPAjhDg
	 FZzvCAtw2YSEifmsotqQMpnwzxYVnhKSWfen/eNdFA+Ox2HZvLOQDTzBPflzx6E8jbt/M
	 NRqoenZzB7th7WEtCeR7hsZziW4AnW2oZk1LMdiyzXgURMbzo5ylcSrps8Q3Pm3Z3p0vL
	 38hfL/8LQLl9FiNtCkwrU6YcynyPFIm5i7EAsqp6x1wNv2Nv1DbElUuk5XLhr0PAdJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFxrCIBZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13780606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13780606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFxrCIBZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797579639; x=1829115639;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=kSt5J2gf0bLBwPKfMK1hWV6SaiKYiP69ZnJJxsB5xQk=;
  b=SFxrCIBZbogd9e10gqxJ1JhpCU3bEEuaP9u8G2nSKdbPC+rge1LGm3TI
   kyzAvD8RO7Yt1nW9DAfR+PYR5eYyM11fxA2YWA+Pz/AktbA1pjncW+lyv
   EObdkD55+W4ozbAMdKKI+nNFPSYdvy9DBkp1jhN5W/w+/rGoSXI05YdJM
   o4rhk7clFJlVnwFIq3vMh7W+gSdoW8QX8PHOGkP5P6urGKlQBxGdWcUN3
   6GPuJE5bObs4TmxsmrviPzL7fBokI39aA4tt35doQVIZihqlO091yFL9+
   eHDtjpSOaBuaMqJ4D5hAc1yz1jdLlssyFQ7vews5VIP3rIlOHFGyMkA8i
   g==;
X-CSE-ConnectionGUID: xOgeoCm6TTq1p3iXNUdj4w==
X-CSE-MsgGUID: Cr8QfznJRPy/EpUURJsdUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6624743"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6624743"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:40:39 -0800
X-CSE-ConnectionGUID: VCz/h6bTR/uaZ22e0zu2Fg==
X-CSE-MsgGUID: Fob04ePGTy2mr2qX1egasA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17849420"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:40:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:40:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:40:37 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:40:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qDXbGjqLBUI8cwSZdcEsBRrzNhBQ8uKxpcug/yprauZkIYgQZeYSHXyWYG1zO1Ew86UnDPw3uWHC5PfRaJy2uN3eMwXMJTRMqQWRI7gifUyZ4oLDz8kOjO9Y2QQZpwakMkb9Q8bai9U+HiEKm+3U2YejFBWPFDxnRR7G0AG01o3ytMzwDtDo2rjST+jPDMA0dJdR2zbgrC58CS38Rp/bmEwFJXoZqi74NLHXuJ7V1LzTQWHyLxzAIBx0Vg10FCto08im6jwRi0Hv5ZweCDWqxlh4A9bdll1RxVjxYUl9lTnPRPLxaEsb9uunwkxLxHXkyrAnrVU2+7BvKrgjV5HJ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kSt5J2gf0bLBwPKfMK1hWV6SaiKYiP69ZnJJxsB5xQk=;
 b=EZF5ikkxe23/uOtxSBC+jp8PdshXn4E34TIQ5Azm8x2lfUBRDKgr6Rcndrn++t/U8ZlJjqawrzvtaWamgKuqGMCnmn8Rl4tJ7TDo75BQZnPXQKALjQ/SSFb8kLkgzGpo1hIXNzKkqoql/baUonktbJFxf92NgYoRWRdedpe5IED2mQ8hz+7lDTt7DPak4NGb3OZ/HfypygrNZwYCv9twfAkrqKlWKU7pHjqHGV+OuvVD8mvJLLFgfP9cCmc+TY4qcaeQxR7H9OEoO2MkJPLPgtzu2ReTUBGoLrydYOeZFF0dM6kRRHCoiP5crYs5PxYdi4jGIAEhCSmysue19uVyZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6005.namprd11.prod.outlook.com (2603:10b6:510:1e0::19)
 by BL4PR11MB8798.namprd11.prod.outlook.com (2603:10b6:208:5a6::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:40:32 +0000
Received: from PH7PR11MB6005.namprd11.prod.outlook.com
 ([fe80::4f64:b0b5:4ed2:39ae]) by PH7PR11MB6005.namprd11.prod.outlook.com
 ([fe80::4f64:b0b5:4ed2:39ae%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:40:31 +0000
Date: Fri, 18 Dec 2026 15:29:33 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Qais Yousef <qyousef@layalina.io>
CC: Jirka Hladky <jhladky@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>,
	"Steven Rostedt" <rostedt@goodmis.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, Madadi Vineeth Reddy
	<vineethr@linux.ibm.com>, "Juri Lelli" <juri.lelli@redhat.com>, Dietmar
 Eggemann <dietmar.eggemann@arm.com>, Hillf Danton <hdanton@sina.com>, Joe
 Mario <jmario@redhat.com>, Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen
	<cyy@cyyself.name>, Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao
	<vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, Adam Li
	<adamli@os.amperecomputing.com>, Aaron Lu <ziqianlu@bytedance.com>, Josh Don
	<joshdon@google.com>, Gavin Guo <gavinguo@igalia.com>, Libo Chen
	<libchen@purestorage.com>, <linux-kernel@vger.kernel.org>, Philip Auld
	<pauld@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <ayTg3TEJpdnHFrcg@chenyu-dev>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayHxcSaHvbidlrj8@aerith>
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To PH7PR11MB6005.namprd11.prod.outlook.com
 (2603:10b6:510:1e0::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR11MB6005:EE_|BL4PR11MB8798:EE_
X-MS-Office365-Filtering-Correlation-Id: 16d584f7-db6c-49ea-6419-08df5cda3186
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|5023799004|56012099006|4143699003|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261026140227099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: tfS2Yx/d3yyGnQs91BAeJmwGtufPgx1ApYZ6DDNzNIq7AO9MVAonrX1JqVSTImhjhpN/DfAeHtJzIli9bCXBEQm1Y/sJDl3yU/J5VMA+VqaBafD+p2yDBYnmPEvFD5VfVULi7ysmO2mEtKzpMiuxyqCUIS1Xmubdh8fgSK16O5zPWFkrY4YAZ1ieib9ipn9THXtr0WKXzTSCy/cjDHKXaAaFSWNSP2XHsvYk0/lGt3GB1OEFX1opgRYAGm5BiLLz98fex8lH6SgE44VC6YSukMZ20+mYB/H+tre5nKjD2ujrmG4oA68BMCsU6j69S7iRqQHlOKYqyaa6QfkbbnhsZfWp+D3fcF6R+453odqqz3/5P3DqPkmUZEAWPcJ2MbMBTtW/th1/cPAKKwhR/kElMuHr7xbaFVaAToCTBaDXK5gWQ/DlrT0vD193kawPPki0tc/GFe7ukPTOtFLYoymWJjoR9Y1hP+gE/bVigeVwopTvW5IWbLAZ/HDdgENyS8qI5h3LyDbdqpS+l9O6G26ALHLDZsEQ+OFq1lJqpOaleWTVSAfpY5yr/d26mdE+G8aJj9JVV8JR3Ojb9jhCmd5vKEGA+KKvb0mqqr0R1YFHNGkp3OYdw6P2f3bZcDeQYV6F
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR11MB6005.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(5023799004)(56012099006)(4143699003)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VzhFR283T1huS3ZRK3FlaGF0TnZWbmVEczZPUjhlVFpxdy95Z2NoUmFVWnVQ?=
 =?utf-8?B?RnorSlJmR0JZU2M2dlQ5dDNUUjNORzZvM2FBTUd1NktJcGcrZzlZa1N5ZTRU?=
 =?utf-8?B?Q21qRnQzTWNSVlZwYUlYbTFaMElTSERlcmRDc0x4akRZTEdQSjgzZ2xJdGRj?=
 =?utf-8?B?S21KUzdLMGJ0WjloaGRlK1RNUlpmeFhuNDZZaTNnbjJtSkJGWHRORnMxeUZL?=
 =?utf-8?B?YVMzcWthN1RCZENPcmp1R2t3YU12UnRDcytXcVJ2VDYyVENYRTRaTVNmcUJw?=
 =?utf-8?B?dStXRDg1L0RvSGhaTUZTd3dJT3UxcCtIcFEyVEtQVGZ2VnlUR3grdm9xQUN4?=
 =?utf-8?B?aXVZZ0hqZzFTd1QwYWU0bElnRWtXNWxPNFZTWStRcmtuT1pvZU1JZHp4VW9Y?=
 =?utf-8?B?YmtyOW5Sdk1iZjNpdDg3ZzM2amZXSlh2V2tqS3pOWlA4VEMrdCtPTElxcms5?=
 =?utf-8?B?UTZCOFl4Qmp3bExtOXJJb2tVL1AxdThqWERXU0FuZ2FyNDBhSUNlSS9rSTZ6?=
 =?utf-8?B?QTA1OTNYdzhmMHNvWm5zeWl2Y1p4b1N4akhpSEd0MnE2Z2ZLNzM5UmhJREEy?=
 =?utf-8?B?WU5OV1RjNllDYXk2MlFwWUs4UGN3Z29ldlVaNFJRNkJEYjRQdTU3cUNCejcr?=
 =?utf-8?B?K0VYQis4bjBnczVYWjZ0citRSm9MTlF4bHpYbHlyVGE0Y3BqOEd4ZkdXVUht?=
 =?utf-8?B?RFdUMjdtR3pTSlNPb0hWLzd6Z3NQRDRSendwM1FhanZKbFFpSjlCR2lPOGQ1?=
 =?utf-8?B?NVFjdXBFYW9URFdKNGNDZXIwM0pSVm0wcHhOd1oxbHNKT0lHZ3VwclY2a2Qr?=
 =?utf-8?B?ZUYzUUlUejl1b01OZEFPSndWOHFWQ0Y1WXhLUWk1dHRiODhjVjVBWnpkSDNo?=
 =?utf-8?B?aitzbFVHVUR1TmVjLzJSYmdSdTZFYklTT0VCWlV3MWwzRmdwc3pUcHJRTFk1?=
 =?utf-8?B?eVdBQ2RSSUI0VjlCV0ZQUXZsYWVXWWI2L1dNWUVRbFgrdThrQ3VqUWd0YU1U?=
 =?utf-8?B?YnVYNUJReWNDNEpNelgwRk1rLzFpcjQ5elk2QkpRZlVYWEl3YU5Pa3lpRGsw?=
 =?utf-8?B?MTJMdm5EaGJpYVBidnVkd0RlcUxGYy9rVHY2VDkvczlPQVVaL0gwNmgvT1BI?=
 =?utf-8?B?UkI0ejNzeHR4ZWZTMjRTa1g4eS9CY29NdW83QzVZbW1LTXUvdURvajc5NFIy?=
 =?utf-8?B?cTdGcFdzSUhiK25jdGJUVGtxN3dCRm5GNWVPaFJSVEVQdFJCbnA3Q0ZqNFV6?=
 =?utf-8?B?RUZwRzh0dXNKdmduaWdxUHBWS3pPZFQwZXFBUFBkV29hTzJYNHROK01qSG1z?=
 =?utf-8?B?Q2xnWHJQcHhkRmNEaHZWdUovcjErZGh5OEtkUEdVcFZIR3czT0UyblJYMGFK?=
 =?utf-8?B?MUtIME16N2pKY1Z3QUxkQjd2Tlh1aHNHRjA4UndwZTRUZXZhSEt4Y3I0U0Zz?=
 =?utf-8?B?NlpCdjVoWHBHNnFQNDlIeFYvUGJmV2JZRUg0eDNaNFI1U3JpNHUvKzI3ekp3?=
 =?utf-8?B?aDBDdVBLVnBBT2JxcDc3N1hITXNjRVZyVkZ3V3BJZ3BrYXpLcTFXNEhEbEx3?=
 =?utf-8?B?NTdQQTNNZVpwdHNZTlcwTm5PTXhCNWM4M0tmcElnUEoxYUZGa3l0WDZjcVdV?=
 =?utf-8?B?dE5kUDlpb3FRdi81MUt5SGFwVWZqdHlFVkFQaitvcTlaSWJIOWZpZEtMTG04?=
 =?utf-8?B?VktmZ2J3c1A1c3h2Y08wMFEyd3ZPbTVsRzYwYys4NTBiZjlodXduemdWRi9O?=
 =?utf-8?B?SW5JdGY1TjBBcTZpcS9lbGpwL0VBUFpyVFh1cHRTVXpHNDBrcC9YM3phOVdk?=
 =?utf-8?B?dW5JYmlmaVZEeTRjQjJMVWIzekZkVEdpcnY0Um5LcUFsU1A5c3F5Y0ZsdjNv?=
 =?utf-8?B?NUowQmlrZzZyQXp6MzBiajBnL2QzUTI2aHNyTXQ0MUtFYzVPYURxNVU0SUZ1?=
 =?utf-8?B?TEhRYjhuOFgzaGVmMjE4ZTNDWHFwb2RwY0s3Y1VIMzBScFBvbmVMUkN3bytr?=
 =?utf-8?B?cDQ3OTVsVmZJNnk1Vk5LbFlhc3lId0VIQTFxRXpxa1NpdjNiTktTTHM2a1kv?=
 =?utf-8?B?VXlLY0NjNmxIUkZBd202c2huOGJMa0lva3dUb29VUzZjZzNleFpGczgwQzN1?=
 =?utf-8?B?bmJKdUpmcEFzSTgzNHZ6eWhRZW9TWG5iWjd2S2xnWHE1elY0UkV6YzBIYWIv?=
 =?utf-8?B?U0hQV2tDZmhrRS9RMWczMjd6M3JZcVF1R1NmN1c1WlJ6NTh5Z1RwZmlTVUYz?=
 =?utf-8?B?dUFIREpPMEkrK1hlYVVBRlZIQkdxVG9ZL3RGbW9ZZlAwMStKY0NSdElDamlL?=
 =?utf-8?B?emNXdi8zY2tpTWxrdWhhdzRBZkFNc28zRjk3STZ1cTBmSWpIekViZz09?=
X-Exchange-RoutingPolicyChecked: SBN+C1UXt34olprtBiDrPxmZeFRsJ/Gk4yUCd/6qwyNthJWXeE7Xjch7+pTlonQQY9koLXqTaKpPn80gzfUPJOARgcbEzvMcw7jZj2RfOAS586hZexsYmMbmCO/Ji9Gjrj/chBiNas+XTwWlHSpNTXYdyYUK5VFHDDboitdX50/IWdLI63l8aJavxMOqRtrartIuDBj+TZsoHSswuC7L1XcUjV9SU4+5YItG5ZN1BUvJBLFIktqiOZtzHUe9F4USHryg68UA01nJpX427GuazYKymMExktv6pEpFuiMww8ZfpdKooMkk0vJtPkvLZFPtN5c6v6Wsi19sw5OR3A1UtQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16d584f7-db6c-49ea-6419-08df5cda3186
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6005.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:31.8869
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 55xqp6DLc3RhcgK9MhXwA64LzRTF9kBPK9wOYhv8GwjRsqn0KcAx0yIu/Cx9BrlTo1sNz/2gpH6YNZJxGTi2KA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8798
X-OriginatorOrg: intel.com

Hi Qais,

On Wed, Dec 16, 2026 at 02:31:54AM +0000, Qais Yousef wrote:
> > On Fri, Apr 10, 2026 at 11:30 AM Peter Zijlstra <peterz@infradead.org> wrote:
> > >
> > > On Fri, Apr 10, 2026 at 04:59:19PM +0800, Chen, Yu C wrote:
> > >
> > > > > This is pretty terrible. If you want LLC size, add it to the topology
> > > > > information (and ideally integrate with RDT) and make proportional to
> > > > > cpumask size, such that if someone cuts the domain in pieces, they get
> > > > > proportional size etc.
> > > > >
> > > >
> > > > If I understand correctly, do you mean the following:
> > > >
> > > > 1.Introduce a generic arch_get_llc_size() as a wrapper
> > > >   around the existing get_cpu_cacheinfo_level(), which
> > > >   returns the llc_size. Both the scheduler and RDT can
> > > >   use arch_get_llc_size().
> > >
> > > The tie in with RDT was more to affect the return of
> > > arch_get_llc_size(). Eg. when RDT takes away some ways for specific
> > > tasks, then the total effective size gets reduced for generic use.
> > >
> > >
> > > > 2. The sched domain stores llc_size in
> > > >	sd->res_size = llc_size * sd_span / arch_llc_span,
> > > >	and the cache_aware_scheduler uses sd->res_size for
> > > >	the comparison.
> > >
> > > Just so.
> > >
> > > > We will adjust the code accordingly.
> > >
> > > Thanks.
> > >
> > > > > Also, if we have NUMA_BALANCING on, that can provide a much better
> > > > > estimate for the actual size.
> > > > >
> > > > > Just using RSS seems like a very bad metric here.
> > > > >
> > > >
> > > > Got it. Currently we lack accurate memory footprint metrics in
> > > > the kernel. If we support user-provided hints in the future, we
> > > > can leverage RDT llc_occupancy metrics(Is it legal to use
> > > > RDT's metrics directly in the kernel? It would switch from
> > > > MSR-read to MMIO read thus less overhead). For now, let me have
> > > > a try how to leverage NUMA fault-in stats. If NUMA balancing
> > > > is off, I need to think more on how to avoid over-aggregation for
> > > > memory-intensive workloads.
> > >
> > > There is also things like this:
> > >
> > >   https://lkml.kernel.org/r/20260323095104.238982-1-bharata@amd.com
> > >
> > > But yeah, in an ideal world we could be looking at LLC cache hit/miss
> > > information... streaming workloads would have very low hit rate.
> > >
> > > But yes, possible prctl() controls could help, create tools to disable
> > > things per program etc.
> 
> (focusing on Peter's last reply here)
> 
> So I really don't like the heuristic based approach and think that userspace
> must opt-in if they care; and they can already use perf to figure out what
> tasks they care about can benefit from tagging to let us know we should keep
> them within the same LLC (or whatever cache level).
>

Yes, user-provided hint is useful to make good decisions, and we are working
on that[4]. That version aims to provide a generic helpers to allow different
user space tool(including schedqos) to manipulate the tagging / parameters tuning.  
 
> I got some LLM help to get me through the cookie management in schedqos [1].
> Paired with my proposal on generic schedqos interface [2] it should be possible
> now to do something like below to write a simple config file to describe what
> tasks within a process (or across processes) should be grouped together to stay
> within the same LLC. I just didn't do the kernel part which needs a patch on
> top of [2]; I gave some ideas in LPC talk on possible methods to describe this
> [3].
> 
> Tim, Chen, interested in doing the kernel plumbing to see how we can delegate
> the annotation (hopfully fully) to userspace and relief the kernel from
> heuristics management that will ping-pong and defer to userspace to pick their
> trade-offs with clear mechanisms? Nothing prevents us from writing a daemon on
> top of that to auto create configs; 

Yes, we'd like to provide the choice for user space to decide whether to do aggregation
and when to stop it, based on real-time statistics, either from the kernel (utilization,
footprint) or from user space (perf). Meanwhile, the in-kernel strategy is also needed,
as we gathered feedback during the past half year after cache-aware-scheduling was merged
that end users might want to deploy cache-aware-scheduling without interfering with user
space. It would be ideal if everything were transparent to the tenant.

> I think it should be a simple run perf; run workload during activity of interest,
> and figure out which tasks are working on the same data set and can benefit from
> cache awareness and tag them.
>

Yes, as we discussed previously, I was thinking that running perf c2c would be an option
for finding the tasks that share data. The HITM events indicate writers and readers accessing
the same cache line, and thus the same data set. So we can tag the writers and readers into
the same group.

Besides that, although we can run perf c2c in user space, I also found that there is ongoing
work to leverage perf events directly in kernel space, without user space involved. DAMON's
access-aware monitoring [5][6] seems to develop that now. Maybe Cache-Aware-Scheduling could
also leverage that (I'm trying to study that part).
 
> The top patch in schedqos has a hacky example using my rampup multiplier
> proposal for easy testing the cookie is passed correctly. But a realistic one
> might be something below (note you must define the global cookie iin
> configs/global_cookies/$file.json)
> 
> 	{
> 		"nginx": {
> 			"qos": "QOS_USER_INTERACTIVE",
> 			"local_cookies": [
> 				{
> 					"qos": "SCHED_QOS_DATA_DEP",
> 					"name": "nginx_workers"
> 				}
> 			],
> 			"cookie": {
> 				"scope": "local",
> 				"qos": "SCHED_QOS_DATA_DEP",
> 				"name": "nginx_workers"
> 			},
> 			"thread_qos": {
> 				"nginx-db*": {
> 					"cookie": {
> 						"scope": "global",
> 						"qos": "SCHED_QOS_DATA_DEP",
> 						"name": "nginx_postgres_cache"
> 					}
> 				}
> 			}
> 		},
> 		"postgres": {
> 			"qos": "QOS_USER_INTERACTIVE",
> 			"cookie": {
> 				"scope": "global",
> 				"qos": "SCHED_QOS_DATA_DEP",
> 				"name": "nginx_postgres_cache"
> 			}
> 		}
> 	}
> 
> Note that after `sudo make install` and `sudo schedqos restart --daemon` the
> new settings will apply. So you can iterate and test without having to restart
> any workload. Simply update the configs and restart.
> 
> Also note that the description supports doing something similar to what you do
> now which tag all tasks in a process with a cookie (which is what the example
> above does by setting cookie in the "process" scope); but the smart way is to
> use "thread_qos" to tag specific tasks that really benefit from locality and
> avoid over committing. But the description is flexible so that the policy is
> left to the users reaping the benefit or the broken pieces if they did it
> wrong.
> 
> Would something like this help give the users what they need to solve their
> problems? Once I have vetted this better (hopefully with your help to confirm
> it works well) - I will add group support so that we can mirror cgroup and
> allow custom policy based on groups which you mentioned in the past might be
> important.
> 

I took a look at your current schedqos version at [1] and [2]. Generally, I
agree that we can let schedqos group related tasks together. One question
is about the cookie mechanism. In __setscheduler_sched_qos(), the cookie is
provided by user space and set per task via:
WRITE_ONCE(p->sched_qos.rampup_multiplier,
	    (unsigned int)attr->sched_qos_value);  

This raises a question we have discussed for a while: is it mandatory for
user space to provide a specific cookie value? For a user-provided
cookie value:

1. It might not be universal in the system. Cache-Aware-Scheduling wants to
   make this grouping mechanism generic. For users who are OK with deploying
   "binaries that are executed from the shell and directly managed by the admin,"
   letting the user provide the cookie is good. However, in some production
   environments, it is hard to force the user to deploy "admin-only binaries."

2. Even if the user is OK with deploying "admin-only binaries," the kernel has
   to figure out which group of tasks share the same cookie. This looks like extra
   sort/search/bind logic. So the issue is about how we can group tasks, cookie
   tagging is just one method.

   On the contrary, currently in the kernel we already have a "cookie" for every
   task: struct sched_cache_group. It is globally allocated dynamically at runtime,
   and a task can join/leave a sched_cache_group freely. That is to say, the address
   of a sched_cache_group is naturally a "cookie," just like core scheduling. With
   this in hand, schedqos can group tasks directly, for example, by prctl() or
   sched_setattr() [7]:

   /* task with pid_src joins the group of task with pid_dst */
   prctl(PR_SCHED_CACHE, PR_SCHED_CACHE_SHARE_FROM, pid_dst, pid_src, PIDTYPE_PID);
   so we don't need to deal with cookie in user space.

   Is it donable in scheqos to "tag" two tasks together via their PIDs without "cookie"
   involved?

thanks,
Chenyu

> I am in the process of cleaning things up, updating docs and creating new alpha
> release with the cookie support. Sharing this earlier to get the ball rolling
> hopefully.
> 
> [1] https://github.com/qais-yousef/schedqos/commit/55a2242bafda019d3044eb1d50f5d745ff3f616d
> [2] https://github.com/qais-yousef/linux/commit/078718223735abe7902435d5952f756c89462141
> [3] https://lpc.events/event/20/contributions/2571/


[4] https://github.com/chen-yu-surf/linux/tree/cache_aware_prctl_v2
[5] https://lore.kernel.org/damon/20260910171623.6638-1-ravis.opensrc@gmail.com/
[6] https://lpc.events/event/20/contributions/2453/attachments/2032/4744/damon_extension_beyond_interleaving_merged.pdf
[7] https://github.com/chen-yu-surf/linux/commit/5705f6d73b0992a8eaa213c15e938e070fce5746
