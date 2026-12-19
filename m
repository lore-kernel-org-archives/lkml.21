Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697690;
	b=uhCsvWJccG1+1DHqAB+B0ym5kvz8nbMWakcqc9Y1JWFumRnu1oK77Z/uDEfGj7fhIPSV
	 PlJ9nvUZG+1gyoeJSxTN8fPowtqDxg+j4JlD/xQ8ZNJ9ppEMC/Ee6FFuJ4WJPpl++rYSm
	 vp52zZpfd8bhRZoGnAVu25o4wCeSFzpwaB+ceWH88oRN3zOFobcBorrm3hd0iPT4Qg1lf
	 I2xQsSmVJ1i+qGXIHHRdnn9nqYXCydbY1/9l12+puiYwlSZfui3PcNkasQIkYn5aD4iJl
	 7hOAhWvxFtUrlfjwH+QAy1/hLcrH6sOPKHFWV2lWdwATjZZ4wZAzLSZEjRBWBtdcolg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=LLF3lk5Od84rfwsn5BhUfq5hs5Pd0/t/vyy+hSUb+4g=;
	b=GSJ28knJ90fmFVxPK/ZKZhedpynJZOL+/sWMci2RnkNFKJqe0f6F7YmuHYUb2v2bGpvW
	 m0QxWTUtbEMnNpKfYEfJ2H5jpweLwVR4RKsiLrpcdxiIDGhTc4eUw/M6dQg6KV7R91bKD
	 ZK5yvS9hWjcbOki20GGxOb4XTOY3WwCpgAR+x1R9ha6Jn3taD1tpSvWBWVq7Stll0+c8z
	 Lt/MunQ2BDNFRcwHwv0BB309+OcLA/AC3OHX9k40Dfws3XSOlInKixejWFVkWLDAhj8ZC
	 FQChVatxmRcwl3RFIL7iKjvTsyAwumw4xQPg36BXzcJEmSLQpcxrI08KR7qIXJfT5XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OfWRvxml;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB82606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB82606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OfWRvxml
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797697688; x=1829233688;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=LLF3lk5Od84rfwsn5BhUfq5hs5Pd0/t/vyy+hSUb+4g=;
  b=OfWRvxmlGEkKqovzbvV4STFaRIOXyiIoNB5VX/WI3l/8Ivq1LmBVzgU2
   84bPXgzhHTMVE9AH8ks15GAtCPYqGfHg22ud6ebOHP5i4oZAOC0+pn0mc
   mgQyRwDP1L33/2zCpWwiHwLA/gKVWSHG7Fndvy367ivT8F98XqXUpXyPl
   igKBKIW+jRJKtRELsgrEvK2A8SwbnzisTAU0iAfSLGF52HAvJ9s6R1QQx
   KWOXzw/ypLDC2wcOZiYDkAjPDXRCVxR7aYw+5+Hk9Cjc+uW2VzHKJxnw1
   D5lGBL1juukXtkzGgOyjrb+CYhaoH86SNFebdi7dInbJ4lCYRK24nbZFe
   g==;
X-CSE-ConnectionGUID: hj5Sr5rKSuGr+uC9iMp09Q==
X-CSE-MsgGUID: fTLxwHlbT+CjccpBWPfSQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6757829"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6757829"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 08:28:07 -0800
X-CSE-ConnectionGUID: cKRKZ4xcTBazaY4YpunBfg==
X-CSE-MsgGUID: MxbB7NwnRxiZKwqeoWrtpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18543106"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 08:28:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 08:28:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 08:28:06 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 08:28:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PJfsIibbyzcCVbft2iyjaerevIydEite4re7P4rvu3Jq7bqTKJb0t/0MRUuIRMymsUdtzfyMo6nUWiwbBHAq7GhZSUM2yXYTq0W8T3+FXSjdO4MOdJm8VCiuYZw0KCNzDmcO+g8my6+8x8YUoofsdZTlhRC02+r/xGxcCkOJB/CUMnDDmQ8WNtLG89Xh/tlQpS31Ac3LvO8K9nbrOHfYhHbMQjb9kEsPnwA6RBE1e30TSyBC5iwm24bPpywalNqonqZchLXJIk3XoRRd8FIvNThspycRZkr1nwKP46JORt0dLd+Wni8xOzouCLYcTpaqqCPaW76sqmTUEBHV0oKcYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LLF3lk5Od84rfwsn5BhUfq5hs5Pd0/t/vyy+hSUb+4g=;
 b=nmCY1vNrGLJTLxGdF/mby0BsKCHbAmZL3QQWjCSUcxQgCUULEBo/IkHLudSkBy57Mw4fsW/nqW1q651J4AzbqTU/byjSMOaDh+a+zF+iN//ivnwqHkC6Jr1EO6f9A92lxpq3qcc5OAYGvTH/EQ36jC3H1RbbHZftHkZ/mXs5Al0pKM2QT4mNcnihwj7LxyjCsJl0DFgj4WDWef6Xg7uD0zB+rcDlrNySekhLfnlsOzMxLnsvgbpOMtd5OfljV/JvtMf1a4mO9nqMeefp/uji4XhY2nE7AfCk8TOby0rvi4gHgLcRDO6VfWa4K80TKenbzUUtbXSZrpgeyPuSNtgW0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 SN7PR11MB6602.namprd11.prod.outlook.com (2603:10b6:806:272::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 16:28:03 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 16:28:02 +0000
Date: Sun, 20 Dec 2026 00:17:06 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Usama Arif <usama.arif@linux.dev>
CC: <peterz@infradead.org>, <mingo@redhat.com>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <linux-kernel@vger.kernel.org>,
	<dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<arighi@nvidia.com>, Arnav Aghav <aghav@meta.com>, James Buck
	<jbuck2005.linux@outlook.com>
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
Message-ID: <ayauAp/F067v3cqg@chenyu-dev>
References: <20261216141724.1653121-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216141724.1653121-1-usama.arif@linux.dev>
X-ClientProxiedBy: SG2PR02CA0157.apcprd02.prod.outlook.com
 (2603:1096:4:181::8) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|SN7PR11MB6602:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fbc2c55-d5a9-48f3-9e2b-08df5ded0d47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|22082099003|18002099003|10067099003|261021123027099003|261028144727099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: ILHX3eRhKyAGX8WsqIg3lCqq+jD4EZeAveh3VSVXddMn4syuN8+LSiDnE1gBZRo7DXBJ85GrCCYmmvleyAamYrNEz2yOsvUrba9D5xSBvCItkwgcOlfLZGZNkMcGgvRBvnZckkVyN4VrIdQsFY32pEdlXcfboVN0krgZz2kD80vOKyNlAgkFD+1BiA4kWdMfI5noo5DiHaOFCSgIFOInZdTpIXMIeZ/cIY7kAxDVIud8Rm1guNX3WT0usfNyHqAP4x5MyrdvCrSiNbRgi/7+ytWTIOzeHgbruCsXdoZDbLY/xpt4DX14c1Z1y8zmTDkxAhYEohGWrOKZgUzFkhsoZMDetAiUO9q38//fRAYCWfnoDpMw2ZjGq4NLpUMB2iyC1LI8t01cMAxmJQSYRM65wLdIXPqdNBaeP5IpcXr4Tac8UYV25MeczoNKYIZDjvf486zlYw7u9Fb4SSh4cuzLTlsrq0a9w/Pqa6UwTwp6khbwDF5C82MzwF9TIAVKJta/3xnDkwFuVlLP+kUNw652AEpAv3SJpfFlMHxQIBYyIW9b3KPUOZbZudg21CbIVF43saRBLNgoDjG5KGHbl+QEbmygJfedybNibdvxNZ8zrQI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261028144727099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Amj0QAnBxHs0zd1sHDALx4HypOBqYzD8imfdTxjiPKOL3xxyTXy/y+EEc0np?=
 =?us-ascii?Q?8WKPeCUBkUSJHxZcsXjtFjDbtQixevSsiLFowEdXtm/pKBtX0e7slag21ybe?=
 =?us-ascii?Q?dsSBJOXMaLMgs1L/4OyLSBPs7etFV/m1dCWPKNMX907wKfWpwt+F5nasnDZj?=
 =?us-ascii?Q?5VZHzIDa/dqPbqXl/X3k5iXx+AAlxqzdWzOmQ0xy+x3Q30DUa58+BV6/nkSa?=
 =?us-ascii?Q?alBW6/s3/KrSQrrbTFbgBT+kEwn2IcNW/Lj/M6Eg7SsU7GYT7A6fY2IBFPVv?=
 =?us-ascii?Q?Mdbb9yH8bS6I9a5wrTzNIIrQO7ej4DLaUjyKAsQASy4LM2efBOOcFNoaU6I5?=
 =?us-ascii?Q?iCu+wt0o8OsKRADhkK6laE6Tdl29QRH5rBPLx5gqEy+8Ls8kwcZomNte7hQW?=
 =?us-ascii?Q?50vQIS12lZdLp0dTk0zbUmEOaybwLmNCFJDdECn/ec30AkPjI8Qb4ZZII8Ot?=
 =?us-ascii?Q?iUZMwNXae8LAIIq1HT0wyJLTU/XzTKqW/sMwPngfsmKgGsBuLTI3rVfCV/f7?=
 =?us-ascii?Q?8V2D852z07hHgjOey1s9KwdL3Tn8LDrnsQQJEZeuCT0YhJfwXoXf4KkLIPxL?=
 =?us-ascii?Q?VyV3lbZYYklnnzt2ZsLCHt4c//7W0H2Wfkp3eF54qBuLpYbielHcLUDniBXo?=
 =?us-ascii?Q?pujojxZcGei8oZAirc0WPmR9WUTnF92b4Z26rK11vy08cgJRTNlqextERA7c?=
 =?us-ascii?Q?aVJx3YehdAmNeVisfJGRcplvqGOOi6RnFq0+OO4YODR5CRY0qoZItgAFE8mM?=
 =?us-ascii?Q?8/1FttWs74nIlKtcVKKYbAFPSEoIAPRkKoTMtn0leKwdEMPHAANnPz+L2Z/h?=
 =?us-ascii?Q?hAOtbFZUFmIRxZT1XgMoPZeBVP1pzYwtN+kdpNAbjZBu3AwoSHxQu0J9OOix?=
 =?us-ascii?Q?UzH2wy9UrW4j9jBipJYVg12c3XFRE4XNwlIaaWMGqqZk49nKth3W0LCiWqCo?=
 =?us-ascii?Q?IJUmhggaY8Q9RsTpNyIHNglSl33uX9Hv/vbXk0GO7uro2og0AW8fiXVkxdsp?=
 =?us-ascii?Q?ayhusTEa7uLg0YvkL1liVFtWni9zCYnhPUYbqaQ9ucnXd07SZiuxkFevnC+T?=
 =?us-ascii?Q?RFeQp0YoTflMUQA6G+x8+XPSXMpGmHPrDNuyQTv0sopfHgwn9MCUvUoOLAjS?=
 =?us-ascii?Q?a49GBMXQoUtGWUsfqLU2JIspDHH6ZlsxVc3Q19qoT0+rNwEfnCWwqU8TuFH+?=
 =?us-ascii?Q?8KUJcQXuO3ZM3rWo37ekJL6TBYwaJO06P4B7TdkAVyChCQ1T8eRRezmIASK1?=
 =?us-ascii?Q?a1BY4uPu8Q2XlBywNyK8jYp/KJoVwLqvYTh7sMiFh+85XEqz9IU3U8U4rH7k?=
 =?us-ascii?Q?YX5F6W3HVkyXfbe5+9a5E1rjgQTa6rH9wcnBUKT3dmgOEcuiZ4eyykQRnLLl?=
 =?us-ascii?Q?ZuJ5OPSqO8rAh1oDf29s6HDw/+iCH6YMPq7M+/7PqADfObr3ZXG1sVChhSJn?=
 =?us-ascii?Q?HXc1pN4BJK6G1h2oUHP1txOb6gcCSjHjt3qx6Cp5QbeC8lpnftm0mj4LHGJ/?=
 =?us-ascii?Q?Lde1WgHG6MbbJYRcwjaTgW/BkUZ7ASS0POeTFhRD6uMTrBApnQ0OUiXiJ8v/?=
 =?us-ascii?Q?ip6/QmKFGyLHKQZQYhuioYS1ewAZCNBECbiuz7vEQpeAQzEy75Id2VDjfVO2?=
 =?us-ascii?Q?Rb+Co1BqgSzR0a60xtiAO046GRt5Hv+CyjeVvEedX/WNpio9bif6USp22bsF?=
 =?us-ascii?Q?pkN5i6XHdX5DZohPKK4o0sgi0zE0YcvWLCpApXvHmBpR/Mfn8G1/jfybBsHM?=
 =?us-ascii?Q?b9ufRKgunQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: LNBaWzcVVDq5qBa3F2+iaXi4ef/057/OGZhtOQ4sTfrUtj5Mq10hba/8y73GyHW6SfXTfSIVV+S22NADxILV6XsmW3oVB93AeCtLtoqsjwWd7lo1GP4upUAi5DXONJu9tlV35QrhNQO6fzpkDzpdqjvEkJmJzCgAyUVe1r+H61CEcnEQ3afIAz9aGB6sQk64zkrvXN03Sdv9/2hftqf17qcvBmXhX4kVcmmxIC1hPeCinekeLmzFE5cHfHubWDtQiBBVPllJ+jfCVXPlIGCpUIJugD+R2cf01RRzwWkunVfjW79SVTspfB9AkR6Fiog6nYAKv0ZZlmAs1u4EK5VC0A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fbc2c55-d5a9-48f3-9e2b-08df5ded0d47
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 16:28:02.5560
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5vVBlcazGtCqkHsx+Y7YygcwFPEeayp5J6l5kMQz1b/+kRm5xGkMo0gI/BCUfcHGsS+2qEdpsZ8fQboyk8CC6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6602
X-OriginatorOrg: intel.com

On Wed, Dec 16, 2026 at 06:17:24AM -0800, Usama Arif wrote:
> Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
> select_idle_capacity()"), select_idle_capacity() returns without
> scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
> the average utilization of the domain reaches ~85%, whatever the size
> of the domain.
> 
> NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
> its CPUs do not all report the same capacity, so the MC domain is
> flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
> these machines at a per-CPU utilization of ~870 (~930 with util_est),
> so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
> (69% on 6.16) and p50 request latency nearly doubles. Disabling
> SIS_UTIL at runtime brings most of it back within minutes.
> 
> On a domain this large, average utilization says little about whether
> a CPU is idle right now. The machines are ~92% busy, so several of the
> 72 CPUs are idle at any moment, and they enter idle 33K times a second
> even with the scan cut off.
> 
> On SMT systems, that commit does not cut short a scan that is looking
> for an idle core. That never applies without SMT, because

Is it a typo? On SMT system, it does cut short a scan no matter has_idle_core
is true or false, if nr_idle_scan is 0.

> update_idle_core() only maintains the hint when SMT is active. Without
> SMT a CPU is a core, so maintain the hint on asym-capacity systems too,
> where it reports an idle CPU. While it is set, select_idle_capacity()
> ignores nr_idle_scan, including the early return at 0. A scan that
> finds nothing idle clears it, so a domain that is really overloaded
> keeps the SIS_UTIL limit.
> 
> SMT and symmetric systems are unchanged. On !SMT asym-capacity systems
> the cost is what SMT systems already pay for has_idle_cores: a read of
> the shared hint on idle entry, a write when it is clear, and one full
> scan each time the hint turns out to be stale.
> 
> Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> Reported-by: Arnav Aghav <aghav@meta.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> Tested-by: James Buck <jbuck2005.linux@outlook.com>
> ---

I think this patch needs Andrea's patch applied to mitigate the
scan overhead.



>  kernel/sched/fair.c  | 16 ++++++++++++++--
>  kernel/sched/sched.h | 20 ++++++++++++--------
>  2 files changed, 26 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce14..279774ed046b64 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9096,9 +9096,11 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	/*
>  	 * On !SMT systems, has_idle_core is always false and preferred_core
>  	 * is always true (CPU == core), so the SMT preference logic below
> -	 * collapses to the plain capacity scan.
> +	 * collapses to the plain capacity scan. There, update_idle_core()
> +	 * sets the hint whenever a CPU goes idle, so it reports an idle CPU.
>  	 */
>  	bool has_idle_core = sched_smt_active() && test_idle_cores(target);
> +	bool has_idle_cpu = !sched_smt_active() && test_idle_cores(target);

Maybe use a temp variable to save test_idle_cores(target) to avoid duplicated
logic?

>  	unsigned long task_util, util_min, util_max, best_cap = 0;
>  	int fits, best_fits = ASYM_IDLE_THREAD_MISFIT;
>  	int cpu, best_cpu = -1;
> @@ -9112,7 +9114,13 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	util_min = uclamp_eff_value(p, UCLAMP_MIN);
>  	util_max = uclamp_eff_value(p, UCLAMP_MAX);
>  
> -	if (sched_feat(SIS_UTIL) && sd->shared) {
> +	/*
> +	 * nr_idle_scan comes from average utilization, and on a large domain
> +	 * it can be 0 while CPUs keep going idle. Without SMT, don't limit
> +	 * the scan while the hint says a CPU went idle since the last scan
> +	 * that found nothing.
> +	 */
> +	if (sched_feat(SIS_UTIL) && sd->shared && !has_idle_cpu) {
>  		/*
>  		 * Same nr_idle_scan hint as select_idle_cpu(), nr only limits
>  		 * the scan when not preferring an idle core.
> @@ -9204,6 +9212,10 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	if (has_idle_core && best_fits > ASYM_IDLE_COMPLETE_MISFIT)
>  		set_idle_cores(target, false);
>  
> +	/* Nothing was idle: fall back to nr_idle_scan until a CPU goes idle. */
> +	if (has_idle_cpu && best_cpu < 0)
> +		set_idle_cores(target, false);
> +

I wonder if we can reuse the logic
	if ((has_idle_core || has_idle_cpu) &&
	     best_fits > ASYM_IDLE_COMPLETE_MISFIT)
		set_idle_cores(target, false);

best_fits > ASYM_IDLE_COMPLETE_MISFIT means idle core is not found(SMT)
or idle cpu is not found(!SMT) IIUC.

Also I saw some comments from sashiko
https://sashiko.dev/#/patchset/20261216141724.1653121-1-usama.arif%40linux.dev

thanks,
Chenyu

>  	return best_cpu;
>  }
>  
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d7e..b998ba944b8513 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -1796,14 +1796,6 @@ do {						\
>  	flags = _raw_spin_rq_lock_irqsave(rq);	\
>  } while (0)
>  
> -extern void __update_idle_core(struct rq *rq);
> -
> -static inline void update_idle_core(struct rq *rq)
> -{
> -	if (sched_smt_active())
> -		__update_idle_core(rq);
> -}
> -
>  #ifdef CONFIG_FAIR_GROUP_SCHED
>  static inline struct task_struct *task_of(struct sched_entity *se)
>  {
> @@ -2326,6 +2318,18 @@ static __always_inline bool sched_asym_cpucap_active(void)
>  	return static_branch_unlikely(&sched_asym_cpucapacity);
>  }
>  
> +extern void __update_idle_core(struct rq *rq);
> +
> +/*
> + * Without SMT a CPU is a core, so on asym-capacity systems the idle-core
> + * hint reports an idle CPU; select_idle_capacity() relies on it.
> + */
> +static inline void update_idle_core(struct rq *rq)
> +{
> +	if (sched_smt_active() || sched_asym_cpucap_active())
> +		__update_idle_core(rq);
> +}
> +
>  struct sched_group_capacity {
>  	atomic_t		ref;
>  	/*
> -- 
> 2.53.1-Meta
> 
