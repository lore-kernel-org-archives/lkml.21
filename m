Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009943;
	b=lhy8yVIfUuAeIpY23EUbDbtoMRqUGqQLPyZcpkERA1mBXC3dM9y8g/8YnHf0iotpHrVh
	 +Gr1a7OqMw9Gr6oFuadU6N5aOa38sQMy/Xb++BVdCdIH9IOCd4kW1/gguh834JzLa6xn5
	 yChOJAKP8GLXLtnrIoya8H5e8FuratmlJ4jhvdCHaL/gmEzUNG7QDIJ5A/w/0naEtW5uX
	 5in8MOWQwlugifqni2xpTpU+pOZkl4/z3MOuKMFdTy891fCOrhMqvYLvMDFf0jLkKLAXJ
	 KgHXkKR/rHMXFSkA1PDoom/FcC5/ALi0LguTWhBU1NFgce9HbBclqRbkvCKZDd4H0fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009943;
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
	bh=Tf5SovujJi4vwFmh1gke1BV7Nxe29I2t+UmWdHOua5w=;
	b=mySYqbRATqWrUCk7emTfQOmiO+e9CLyRLWWXz3rG1lVRogYH68v0ya3+nqHliwH9mTx1
	 yQjku0lFqmE93Ysj48ZTOSXwdyWu2XJ3/2JWxx/bxyyJpoKW3VRS6sth/O3SxlV4u/WqL
	 6yFTOjMFkwK4+If5wRLRCtuTRc11QA+j76vfYa5VET13YJNzdML59LX3+j1myR/TR+UCb
	 uoee0G7Zvz61dqGUCId/zwUVfCYVKca4nZUlmbBeNMIVyn+GEq8S89lx4PLqx3OmXSu/n
	 PBPjCjrfmLO2u6G3WIhqxoAwK1Z6hgk0li3wqyuq9yhoCpPSecaLpjVH+pPrKc3QtIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rf73j8Nj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B2606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rf73j8Nj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009944; x=1828545944;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=Tf5SovujJi4vwFmh1gke1BV7Nxe29I2t+UmWdHOua5w=;
  b=Rf73j8NjPJ/SNMGYgCdD2SAOKHjVbjotB12YzCKH9oS8C0HDC/NWy6Gz
   PANJE6M3tTr6LdkjN9E3SWpQ4ZckiTmouhSeV3xHLoz3f3VQTwmHju7m2
   VDK2srnlqJXcInFdx2dQdQcZtCsgdoh+qFrUPMA+AGZLhROXwhaAODzoI
   3BqkD19AulRoz2ho6kFmzzy6XcWQKZsSoqatr7wiOtBfvTTcb4MO1c4iO
   BorQE7HAZNDA51VzCmA8aX7tQTVsbxZI/ssBJl6VLLX7kxUzHt+6UqZFQ
   W/tfQSdHZaWTKtx53dHkCEa5LqK2luB5PV0DeNzCPnZMo+y4Qic7LximG
   Q==;
X-CSE-ConnectionGUID: QBL3uBDQTsCnmtguVY3jTw==
X-CSE-MsgGUID: zkUhwoUcRVqghqwcbX5olQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5945138"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5945138"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:25:43 -0800
X-CSE-ConnectionGUID: GgGVmE1NSVOND8jCpl8sGQ==
X-CSE-MsgGUID: ZARFZOjTR2+yxi3AgrI38g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16329627"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:25:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:25:41 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 09:25:41 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 09:25:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8pbnnMscTgGX5TiaCvTx0E/BNyoDxKWdBoNaiY6nltqBZu8Rfqldk5X0L2OiMc2N9HL0V1PCi8f/U0qrDTFsiE911/J2r15D9BeyzLgvIfVw6Tr/wfvvy25GJxgcINKpcgN8xLp2lvxP3poVchd8iz6hZ1qXGzA5W2X1BIGn0XntTm2Bu3Iae+LK1Gt4ORLHqGsqYhDl5q3UmIYBPR1EmBGtYpqtjDa8Qi1dZp4hEdyBOy+wqY9MQvOu7vVZ+MdLwzpK0GIgzEaqdnDP5FWGrzD2Mu7xYzkWSVrv7assQsoY5qNkZDH3u9iWW8YmMSEwWWHas04OL3DdMbyihjJng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tf5SovujJi4vwFmh1gke1BV7Nxe29I2t+UmWdHOua5w=;
 b=YWSkVE6FiMeXpRhA44I2bGzfgHitxRSPV4Cl1b3vhIcHsI6mHQvaVZKSEtwHoh7LcYSW8JqlUP7GkNaAGa85smKCC+YZ8HrvHETDjaP7S6rRgn8iru56sFLy6tqYIE/oFb7+Y1YZ9mxNgAPQu9jXs+R7ZnGk9FBL1b5JsWDQPzJXv1p/7d3wg8KgYM10KaTNueRlpOO6vnJIxeKMfAmEpuzYgJATQPa/ZwOi1wBQrj6+U/NKNG26d4fUcKYxE2teCe1JDn3ebxTkc7fkTznaGcrlEqYtC8l/0Qzg2e6Gw30geEePgs+KfH/IA/UspqT2t/LJGJ4rCbT7n1Cx9VqfPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CY5PR11MB6258.namprd11.prod.outlook.com (2603:10b6:930:25::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Fri, 11 Dec 2026 17:25:37 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:25:37 +0000
Date: Sat, 12 Dec 2026 01:14:32 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Jirka Hladky <jhladky@redhat.com>
CC: Tim Chen <tim.c.chen@linux.intel.com>, Chen Yu <chen.yu@linux.dev>, "Peter
 Zijlstra" <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, "K Prateek
 Nayak" <kprateek.nayak@amd.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Juri Lelli <juri.lelli@redhat.com>, Dietmar
 Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>, Madadi Vineeth Reddy
	<vineethr@linux.ibm.com>, "Hillf Danton" <hdanton@sina.com>, Shrikanth Hegde
	<sshegde@linux.ibm.com>, "Jianyong Wu" <jianyong.wu@outlook.com>, Yangyu Chen
	<cyy@cyyself.name>, Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao
	<vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, Len Brown
	<len.brown@intel.com>, Aubrey Li <aubrey.li@intel.com>, Zhao Liu
	<zhao1.liu@intel.com>, Chen Yu <yu.chen.surf@gmail.com>, Aaron Lu
	<ziqianlu@bytedance.com>, Tim Chen <tim.c.chen@intel.com>, Josh Don
	<joshdon@google.com>, Gavin Guo <gavinguo@igalia.com>, Qais Yousef
	<qyousef@layalina.io>, Libo Chen <libchen@purestorage.com>,
	<linux-kernel@vger.kernel.org>, "Luck, Tony" <tony.luck@intel.com>, Reinette
 Chatre <reinette.chatre@intel.com>, "Philip Auld" <pauld@redhat.com>, Joe
 Mario <jmario@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <axwveOsa+q3RKcS4@chenyu-dev>
References: <CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com>
 <879c23213859f24b12a23530d6ae849bbe504b6b.camel@linux.intel.com>
 <avxDmPs4rs39NC9O@three-body>
 <avxGoEVvohbK0nUS@three-body>
 <CAE4VaGD2idBi35zDQWCY2ybB0spz+tKEX5=59O5U5tBbjGuYAw@mail.gmail.com>
 <av2tdXOhCjMgLHsq@chenyu-dev>
 <CAE4VaGBf__ktY48MbL3FkG4TvQaAQDUdhRKphjivPuou_MmhRA@mail.gmail.com>
 <CAE4VaGBTfpHyZcFoL=2SvFf9-9tRxqkKUv4zJT_ae-f_SgxkXQ@mail.gmail.com>
 <7179817428fb6bb18878601ac9c6d51c1bbfc7d4.camel@linux.intel.com>
 <CAE4VaGBScmAPG73wJjC_X_aXpNM9Uub1CDmkxpCov890tN1SUQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE4VaGBScmAPG73wJjC_X_aXpNM9Uub1CDmkxpCov890tN1SUQ@mail.gmail.com>
X-ClientProxiedBy: SGAP274CA0020.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::32)
 To DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CY5PR11MB6258:EE_
X-MS-Office365-Filtering-Correlation-Id: 47aae66b-6b0d-4a75-9dad-08df57abc50e
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|5023799004|11063799006|4143699003|22082099003|18002099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: IlGayf21aZ6Kmsaz4pQlSg1wuQxwcGh2GOeqdTpmEn7wrmgsFbPDQ9RFntQgKxS6ph4MSdL4H1WjTiyZsCNgJs0Jl9TL4+UMAoAzMiKotH1Yr5/VPu73wNQMTNWx+nK2PBk71Q9Eup/xoXB8azFTIUzdHC+pi1UT78Fe5xaxVwfinVA46Luz6Koi9/48yki+vjzzUuRF52c+hnlYPZSxUyFD2ZfA5UYsYLZ5jBoF0dbasHfxCHzUqS8n40JznF8xOWA0aKKD25NvgjV6+P7ByTgHydtQANONzrUrZuaCvg0beTN65KlCL4OXMFQbIGkxbT/2L/zKpLR3fD0zoPJEbqIMjy5jFbL8H4KXye0vLVTn6KZhiVMKiywKFI99t7abpE79/1eNVS/77OMglJhU83HiqK74g5adHllHLJFhpWv1i4lTDsN80Ru8rsfXZdvbf7xQ9+pSwFl1lZzKE9cHmnkCUbGNQhJtCnDUc+tEjviLvvgWr6pweovaJ0qR5/TKeMXFvwJChtMNn0cGstO5EY2jxET+gs7kpaNF58xDBBt/Ey1EjWoRIqHEWOSvzb9AQKsjMYhHlnRh0qvtbZJlaDlVxYwk1nSaC7yO01jFdQmW69ZZ3DK3lajgye61auzt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(5023799004)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVJ1S0V0NTJQdldJSlMxaFZMRzRhRjV1U2RFTHVsakFIdXVubUdPNGtBYTlX?=
 =?utf-8?B?L3ZFTUdYd3JrckhDcjg1bGJaSkRsL0hIbit4cUlvclFHZVNES0FrYzljeW1m?=
 =?utf-8?B?T0V3Z2VzbUlKUE9ITzl4U0dvV1lzUlB1b3U2TzVQcDh4UnZlemlUQ0hSeDQ4?=
 =?utf-8?B?Qk05U05ZOCtMVHlZM09YSUQyUVNKWGhlS0NSR2dkL1FhTzJ4L2F2OEJTSTBk?=
 =?utf-8?B?WFM1VUlBaGhLSmZiSmROSGlPeFRpWDBUa2htcXlkeEZpdm43bWRCTHNuNzM1?=
 =?utf-8?B?VG9mQUhRM0hvSUVCcHF2WXBHMUo2OXNoaVIzZW5hd1NyZDRFcHc1QkxYQmNo?=
 =?utf-8?B?NGxZbDdEN1VUblFPbWQ4ODMyd1RDZDI4elZJYjR0MmNCSDA5Q1dIUkovNENF?=
 =?utf-8?B?QnFBSkdVdlErY3VWNWFjbmxsWi9tOE1ma01UMGFnZXRUdmdlUmJoV3RPUCt3?=
 =?utf-8?B?U1h0RXRaeFNVZjUwbUtxOG5tNUZlS1E5SitYRjA0T2x5dWhHcmI5ZUFZbWpp?=
 =?utf-8?B?cVFWV1dsYzhrTVI2SEUxMi9qV3dpUi81YXJOajcyeUhwK005QXQ1Wmkrd2VJ?=
 =?utf-8?B?VklHTnpRcUNQZHdHVDEwTXlVQTlrZExac0dzN0MxTnBNaThsenBiRVNSTWll?=
 =?utf-8?B?aUN1SExYbmVTL0xGbWc2V0l1U2FJbmhDUCtQVGJQVnVRTzRlcm44NUhtWUY2?=
 =?utf-8?B?RmwxdklFT2FwbUdVM1ArSENUYVNmdFpKbTNKZUliTlhSOVlTMWpyb2JwcUVn?=
 =?utf-8?B?MVlJVnhBMkFUMERWQW90bDN2SVVzKzVoMjk0MkRRdVJDRWZucnhZZk1xa2U1?=
 =?utf-8?B?cVdmV3ZKajI0ZHhFTzNUbDJyZmlJVkxFaXN3TllROXJmY21ZSG5mcis3TllK?=
 =?utf-8?B?RUU3Wmk3K3dzZzBHUWhsbWVRRUhJZXRRTnhlM1g4ZDZjTHIreEVuNWpVRHZ2?=
 =?utf-8?B?eGIzTUZOR253QW1Ra01ZSzZMcjcvV1pSYldTS2k3QkUvRE5PcE40Z3g5WTlz?=
 =?utf-8?B?Rlh0NEZlSVVrSVhVeW43Sm5WL1NJSWJKd0JQS0dvYlBtRkxna3FOYW95QVg4?=
 =?utf-8?B?alA4d2ZhLzc4TVE4UFIyQjdyZ1lKQ21XZEV5OWV3TGtrRGdFQlhuQ2dlQzdL?=
 =?utf-8?B?QXJwbDhobEM1S1EwVUdTQUxONXVSUjYzaE9YeER1TWpvY2JKM0VYN0FkZkg1?=
 =?utf-8?B?ZTUvRWE1N25IMUF3UWUwRkNFRTFiaVgvN2xpN2lzUEx0cWR1c21xb2dvRzF0?=
 =?utf-8?B?dE15b2N2U1k2MWlZTzNmTG9LS2FSQ1o1MytxVTZKYkl6L3BRN3kxc1J6NDRE?=
 =?utf-8?B?Y2VOdlpWRGdjVWpHSVhPZjN3RFlhR0F2WFdWRnJoRHZ6OVlTVlFQRklBcHlM?=
 =?utf-8?B?RGMwUHRQWXYrSWZOS3BQSVBaTnVzYVQ5ZGNnQnZyYmxFcmNtUmV2Y0dSRVVk?=
 =?utf-8?B?bjB1QzN5OTRpaGFLL3Z1amczdEZTMklMbi8rV2dBSi8wMjArS2tWSUVJa1FD?=
 =?utf-8?B?eTIxeWxCYnI1bUxXVmFkWlFuZ0VWaFUwT0gxU0kwQjdnc3RSNmo1RDJJbGln?=
 =?utf-8?B?L2lBVlp1K2tkcWVOMlV4SmlkRlZIbFN5UEdaN0lwYno1S3lBTkpKTlMvMkxJ?=
 =?utf-8?B?ZEdOcndkYnFBenZWL2pVZ2pWYkxzL28veUMwdG5pS0VNTlZYbTNPWkFiQXRJ?=
 =?utf-8?B?bnpmQnQ0WTJDZHJwdTk2TXVLVmNZMTdrczdTbjZpVjJrNkNPVlJ2dWFrajZu?=
 =?utf-8?B?Z2JoQ0xFMFZYTWFlRjg4YXEyaldYMlJGaThkamNNeDNUdFNEcHY3WGpBU2l0?=
 =?utf-8?B?U3F6VHRpUytwUC9ranBjQkJXVjFzbzBKdXV3akgvVkxiRlNSSkRlOW0wVkdy?=
 =?utf-8?B?Q1dxWVZTSG4rYldZb2Nia1hhL05WUlN2Q3ltTGpOcFBrNFN1MndLcU1mQi94?=
 =?utf-8?B?NmRTOFZjZkJ2ejk5RzNjb1VwcnpCb21nNlFmaGlTK3NVYnk4SE5PZkdhUTBS?=
 =?utf-8?B?emE4N0pYTXBUS1ZkaDRPZW1mVklUYVo0YnJJQ0lDWVV4c0IvYSszbHI3RGpp?=
 =?utf-8?B?Q04xTnpMMmF1ekhBUmdQRjVQVjUzMHdwTGFPcjNGM2hjRVJKbEllOUNUUWlh?=
 =?utf-8?B?MzJuZmxxcC9FWUozenhLRFpSci9QMDVNTXB2NU41NlpEVkFCZ0UrRE96cEdS?=
 =?utf-8?B?a1JxUDhUUzhCVVF4aHU2dWF0VE12RkZDU1FyckhDa2V4dCtrUXZiNGF3dEFH?=
 =?utf-8?B?Rk0xYkt1Vkc2RXY2cDZ6UXN6QmRieUtKQkNBVmltR3hlV1F3QjNRQTFKVzhD?=
 =?utf-8?B?M1VnVkhTWGsyeWgvWGl3N1pzNm5remt4ckpsYVJraXVqanZsanU1UT09?=
X-Exchange-RoutingPolicyChecked: a3yaTfmxM0yDV2dRQIhVLpZYgbZO8g1J39fkIja79iextu/sAgAVMSyXUUEsyX0T+X044K2OMeMjKmvYMQuMonK1T58OxwiF+5igv7FkAaOCq66tkQvMGKkWmJSDOleikb6085P4HW7FojIzKHLPGFxDRJ8wuE4QGiiYPYRyITCc9yuxPxZ2V5YW2HR9IGIGWs4CskMnlg5Et3hpKiLTL8suBFrpG72+FQ14+c5CbPzFCl/4CnxAx2Q1j8+ZCMVceIuQvwceTBD7ASg4IuphOlvoybTml9yIRhE4Mivi7UcvwlDNah8ZTt6wrIqNCpJi4thmPmhJHNzYVWhpjtDfgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47aae66b-6b0d-4a75-9dad-08df57abc50e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:25:36.9625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v1uXlW1wgU49Xyu5uC3NzrSmVptklBiKuBbIen4JzavnryB6wcAdampRjC+B2IE+vyYJkxDJ/m1gq0krz7bqOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6258
X-OriginatorOrg: intel.com

Hi Jirka,

On Fri, Dec 11, 2026 at 12:00:50AM +0100, Jirka Hladky wrote:
> Hi Tim,
> 
> Thank you for the update, and for keeping us in the loop on the series,
> much appreciated!
> 
> Good to hear that the RSS bound will be grouped with the other
> footprint-estimation fixes in one series, that lets us test the full
> picture in one run. We will do it promptly once it is posted.
>

It would be much appreciated if you could help check if the following
new version works for you:
https://lore.kernel.org/lkml/cover.1796981894.git.yu.c.chen@intel.com/

thanks,
Chenyu
 
> Thanks again,
> Jirka
> 
> On Thu, Dec 10, 2026 at 7:01 PM Tim Chen <tim.c.chen@linux.intel.com> wrote:
> 
> > We're working on a cleaned up version of the patches.  Will be grouping this
> > fix along with other fixes for footprint estimation in a series.
> >
> > Will cc you when we post the series.
> >
> > Tim
> 
