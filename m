Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028237;
	b=Ks1lP0wM7aZcJBmwwj5UV+SliUJ06tANv43avVjAzm+YYrBzFsXp6spJiyqkF7EfS637
	 i4mqMZPs4dNQWQzWEPSIxi3CUqEEYUf7xmW2dZcWs1HZGgTIKQpY3WUOq0DG8B+Pl0hWp
	 xwdxuurtYqACAIoGvkHWBZus3xtTbZx17YCw5LN55xx+LETeJCV1Dk6VWHjI2l+4oR59C
	 YayECxhgHxUdJVpbqAqx63sIwUbk7LFTp9EDnN/gBKMCqRtCKMLEaYSYaYyuxRU7zRJZT
	 TFYiOgy0iyP8oZzo6bP9nZ7WAWt/1AkkQ0X3iaK1HDyUzp4mmuEcobacJOpYMjVSk7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=DpteU+0TLisgzdK4FwxZuZc+FeEB83Tz/kP9KTWcxmo=;
	b=mxZWm0VlZRO0f49pMc3wWjaGFG2aFbReoWtmrKgjtV0ELNDBEhhujo4yQudtdlxJ2jWf
	 OY4rWP0NmPKysWsSjVQ2cTDLGamlsayYDr8rfazVUPlFH2Z+90V+zPCctfJMy0oQYzW2D
	 icWJcSZvACBr3rDUENAkX6A9ys+RJExdoTwQ5QiNrrdgq0slYNGXLaREZ5wh/DQS0GJvT
	 m06MWLN5qjJgNqeiDjJK7pCrq4ucDqdzNCmcfW5FJRZlpT/CH+bNZqKsIdbF8V810JBvJ
	 7fMbXVerbliw2BvPc/4UBtBn95/w1PSiDiP2rY5vhshgmsMm9aYtVKVWaLewsQk0Kcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eu5HkkMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230B1606A31A;
	Fri, 11 Dec 2026 22:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eu5HkkMj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797028237; x=1828564237;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=DpteU+0TLisgzdK4FwxZuZc+FeEB83Tz/kP9KTWcxmo=;
  b=eu5HkkMjG2rOLDkgFg+bfGZn4j6kXE1Ink8C+C3UHSqJuVei6QdCO3sU
   lR6kaGykXXN6+IsZX53ANTU2UaGVRZYT0alKTTjCyJmwGw36cczZyCQb6
   dgse2JsEjvk/1KF8Yp4Znh9Z4Kq4GRcxxAWfm+fyA/uYoe+NdO3aCBSLI
   D/rUHBx8mFxumnh7JMmKhRGQd/kz2Truk3AARB9/eMK86iAGfvSyF6zUz
   216SKTsq1Ub4Jynf4+58w7mgFA99MoqQCBLIbZxLeEheWsyV0n+Vr1AeA
   72MoB3uoTh/l3mOndQoItIkJMWNC6O0Ct1Iru3VDKABVsvlL6EW2lsoHU
   Q==;
X-CSE-ConnectionGUID: 7oD6Z4IDTYGoSyaH5XWaOw==
X-CSE-MsgGUID: 9ldVW7VkQ5mBrLt5SbRIIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6038415"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6038415"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:30:36 -0800
X-CSE-ConnectionGUID: /bzia17QTnCNCSMBB7OyUQ==
X-CSE-MsgGUID: K8y9CCfTQ8unSEcQgWyRbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15765656"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:30:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:30:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:30:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:30:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hLFEYoFv61kVbUY4P90YtAhVj2WyqkJzaGOSCmbX89qRzj9vE+eRNq536UogWgZSYARfK1Ld0l5PCD2Bt3cfJxY5erWGw++DTVIylT0vUVwNzoo3oaj/YSSokibOiM7AV66fsMuIIhZBLgKIA6aVFLpkICF/ma5csD7ul3uIHOzetGZEQQVcZ7kmAfJy3tfFBSPUydQfMFx06Y7o5WpnbOxreJGIF3lf3kw32d7vuAuH3/z8ubzmkwE2bhenbZEUVTmq8epV0a9mFYTJ0YXNDliDbxdnf4gBYqmD5z/Qz4N2unVicF4KX4Jj+NYfYONBxQfL9Iq3N8F1mSSRU42P1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DpteU+0TLisgzdK4FwxZuZc+FeEB83Tz/kP9KTWcxmo=;
 b=JPP5mDJBcBrgFyxKT9P33RDhuzAAff5RD2wPT70omKbnYtt/kczRyFD+i2UWgtBQ1/xCCM3Zr34QWUo1PJnrpKfsyEO7rJqJw7pBfUsPaR6LwB+S6DzQbRrkVK8aU3gLcJQAxRaiZU/paUlDnDB5sk6NG5RlHpBy7Q/YCje/U1uYuCB+I2xHvhOfHeSMthS72P+ZxSUpK0GeOcMLT7X7NY0cad6/omIMaAQoJlBwvVWPKZP75MW1CkNqG2G1GDHTS4C+7mXPVebNadFFoE00KzCqTTjEUc1MuUVgckhxRP+N3OJaT1B30seLIsCIiA0zWW47dwCFI1CIczDYZ8zxrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 22:30:31 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:30:31 +0000
Message-ID: <ce00e87d-26cb-4ad0-b745-29d8b3542637@intel.com>
Date: Fri, 11 Dec 2026 14:30:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 15/19] fs/resctrl: Extend info/kernel_mode to configure
 the kernel mode
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <f2ad1989facce953f3ffe1b8687ae4fcf8629a26.1794437052.git.babu.moger@amd.com>
 <9bf5ee61-b2f4-4557-883d-dfff7fa534e2@intel.com>
 <5ec8e2cd-874c-4af8-bd13-d9a6514c515b@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <5ec8e2cd-874c-4af8-bd13-d9a6514c515b@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0247.namprd03.prod.outlook.com
 (2603:10b6:303:b4::12) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: e343c1af-b68a-4306-b1bc-08df57d65d22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|4143699003|18002099003|6133799003|22082099003|3023799007|56012099006|261009223027099003|261026121527099003|261026140227099003|260925021911599003|11063799006|261022075727099003|261021123027099003|260925022911599003|261028144727099003|261021121427099003|10067099003|5023799004|261102123227099003|260925021311599003|261022105027099003;
X-Microsoft-Antispam-Message-Info: N5dC++6AwgliI9YAKjMItb04JyQuwj+8lADZPeuwmXPxeqaoBe5XyLfRRbuWte5cEveyIKYA5hsGHzp6g8ji/oYTYhuVlQ8vOUJWszBtzD5tTgCIRfsOQuin/Zy093G7fbqs9G7nx0RSmKRlyZrNLpbS7ieo2ltjHJ+AOlQ62ehvsEgt3vKcawo0EcBa9ZNpgYC5sG9u/rn4UymTqcsbKVSO8ehHY+GiJ5gTrk+bi3Dqvda9h3j1p0abpOOHOXMPhTxP82TBe2lp9jKlotZBXDmubjpoJwpbC9KP0Us9E3sWZ0NkbUD/LwD8cWVUYYziHkoGNo8mCiXgY7i1g2NEq5Vn4U9REL9LCyQ/2W3+PxBCNRIMWsQtDEGRTg2IMlM3LZruAKW+0qnmG94P8Pfk09JlVZeLX0yfQzHIjuCaS8YcuduCiPn5xq77fSTq8Z/HRa7P5EVufxu6ut0GyQb/MjhDVNpgizxHEkOsOC/DPee1xN1DpEm2yymmGdSLWmFGGxyP7L/B4i4W+S+HX50p7h0Q0xAXO2y/0MH6rSITzO1HNmKl2CyYS83lrthd6n4JLXZZvKUkk+HpCczDaA63Qh8XbD3eavuMGgaUgDHxK/oPRoM2vdFc1NJ1PkGYKLWjRpWqo3GGdpHbopiloeNTtaYoQO4xvnMZW8U8P0vqmg8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(4143699003)(18002099003)(6133799003)(22082099003)(3023799007)(56012099006)(261009223027099003)(261026121527099003)(261026140227099003)(260925021911599003)(11063799006)(261022075727099003)(261021123027099003)(260925022911599003)(261028144727099003)(261021121427099003)(10067099003)(5023799004)(261102123227099003)(260925021311599003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WTFuZXN1VlkrbTZYWWJzaFBZTjhpcjBHdFd2VVJTMVdueUswdFd4bDBscXF0?=
 =?utf-8?B?VmZLWW5ZcDFVRDJMN1RSQ2NwQ0RieUZHMi9pTGJRWGRhQUxkYnJidkZXUi9K?=
 =?utf-8?B?RmFRRTc0U0NmZDM5ak55RDdVM1hSaVc1elRTMXlOQWJkWUpleEFZODVVOUlv?=
 =?utf-8?B?cFVrMmQweFBLTEpVQ2xIU3JoZzYrWVlqK0o4YktlOHhKUzNHekNxRFJLYXJ1?=
 =?utf-8?B?anBsYzJ3eFlyNnAxZFYrTEtic1o2UElDRklIQjJmK2RtajJQRUZWck50dllN?=
 =?utf-8?B?TGNYWjVBa1N5QkVCTGh4MlduUkVCMzduY3pMWTJVN1pkazQ4Z3RxL3VTamNZ?=
 =?utf-8?B?NmQ1bGJJRUxLaUZkajN3RU91aGc4ZU41UTFkRmpFcDBjZytiK1lSWjlBTGMw?=
 =?utf-8?B?aWxZc09JQndaZnYvWXpBMTVGdk1La0Y4MGdXejFOSE1qMXQwMjlKMm9PaFg2?=
 =?utf-8?B?a0RPU3FPSFVvZUE2NjBtNU1Wd0RndEcyb0FieG0wTkUrajgyRGdwc3A3QlRH?=
 =?utf-8?B?NDZhRWxmU3RSc1QxQ3dpRFYxUGhiTGxqSmZESmFiUGltY0Z5cUNWQ2pMOXVp?=
 =?utf-8?B?bmtMbzZLcERMMHlmS01uYURXaUE1anBqajFrMWFJdm5oVFROc2xhMzV6V0k2?=
 =?utf-8?B?VDNHUVByNGpLYko1Q2MrYVhjRHVWYW54WUpWekp0bVhDY2dUMythSXdmTlpF?=
 =?utf-8?B?eE9sVktlOS90aDlBT1Z3Umw5emdwUHY0TWZtd0lQVEE5dndZN3RyckFTekR2?=
 =?utf-8?B?OXM2UjhGdVhEM1A0N2o3R0JMenF2UDlDVDBNYkZkM1VtY24rbkZXQ0lQL2JC?=
 =?utf-8?B?Wm1PQVZOazg5UmsrRkN3QUJtL0NJTFU3cE1sSm9MR2JFTGREU0QyYzlHQitp?=
 =?utf-8?B?VXF1enNzSmk3MzJlNDdieWJsNnRsbXAvYlloSmk3N3RPakdMV0xXd3NFbWth?=
 =?utf-8?B?em9pd1N3TU9CdmZURG5NK2YrNzN1TGhqa0pBeTdlaGRGMmh5SWswaGZRZFcv?=
 =?utf-8?B?SlZRczEzWVRRR1BVd1NyZC9PRWltb2REWVBvRDhGRHFrcVFzcXU3blJvRmFB?=
 =?utf-8?B?WGdBUUZHa2kyeGZhR1U2Q0FBR2JYSnpkZUI2UndrUEZ3TzJuUjNVQk9XTWtO?=
 =?utf-8?B?UGp0RHEwd2NZWWR6b3h1a2FRb2pJRXdQNyttY2ZBZjlhd0E1Smw5L1g4cTJM?=
 =?utf-8?B?R2xoUjN3Q3RuUzRZVEJRb3ZtY1paVEU2Vzl6MUFMeTM2OTdMV0FvRjMvb3dX?=
 =?utf-8?B?MlBjSDlVT0tNcXlkTm8rTGNNTWVwQ3ZSU1ZTdUxVRExLRlU1TFVYVGY2NlZK?=
 =?utf-8?B?RTNPT0RGNGlwVjY5THB2eWJNNk42U1I0dU16UXh3UWdOb0NhWkd3cWpjSytE?=
 =?utf-8?B?UU80YjFieFpORFB1bUFLT0pTQlVONDFtWmp2dnFGMXlyOFZ0ak5XcjljTndW?=
 =?utf-8?B?YUltalppdVlxODJiN0ZBSW5GS1IyWWFJQnUwMmtza1VDbXpVaGhwTmJGSjl6?=
 =?utf-8?B?TSs2MlRTbmxMWnF1cnR5VDUyZlFGMENsSWdISngvNlN5YzBNK3RYWStIZCtq?=
 =?utf-8?B?b1Q1SzdBdWsxOTJOM0Vrdlh0RTRMREh3N1FmRGlEMjRoOTU2aS85czZ5cU9p?=
 =?utf-8?B?MW5zTHd5K3NUcnBZbVdsRzJDTjZxR24rcE1TelhyOXBoS0NLT0lmcmp0RUdJ?=
 =?utf-8?B?enNBSHFmSU5RSFBReGdHcW5zY080TDVVb28ydGNRMC94Sk82V3RPdWxZeDV4?=
 =?utf-8?B?QXFEcXRnYk5MVWxWY1RQUVlRSTBadEsyNXlYNnROTlBNdHIrbGxtZW9OaFBW?=
 =?utf-8?B?RzkwU1R6Vkh0cSt2OUphM0dPVUtrQ0FRdjJQZG9GY0hFajRuaWNOYnNHNnhW?=
 =?utf-8?B?YXc2TWJiVm5GL0ZpcjI2WXJ5YVRHdE5UT0g3NnpNRXN2Q3J6UHoyU0hWSWNC?=
 =?utf-8?B?UlVlamgzOTRhbGQwYWJYSFZQUlpZZXQxZkI5YUp0Vy9YUnZLM2V5US9kWDBK?=
 =?utf-8?B?ZW11TXdpcDY4dWZIbTVYUTFkS05MaXZXbHVLM0hEMlNUaVNhZ0tFTGpLck0z?=
 =?utf-8?B?MkRoN09IRGoxaDYwS0prMnB6TklsWkhXUXQ3L3hpVWVHTHRCZnVhVHVjMExP?=
 =?utf-8?B?UXdiSUtMOFIwa3l3R3UrbVFRS3FINFBjVHFrZmptamw3SHZyaTBpVFM0K0lG?=
 =?utf-8?B?Vnh0YzNDMGpnaElaS2dLTUlxYUNFY1RtVlNuRzRmVHU5aTdCdlA5S25INHB3?=
 =?utf-8?B?MFFqK0pPaTAxTGcyU2UzY1NqVGRhTlFvUDU4K1lGVkNNbWZBOGEvRWVwUlNQ?=
 =?utf-8?B?MGtyc1lIcmMrOHhIa2dhY3N4MHplT05NbVVJcUpDRU5ENExYazBzRi9aamZ5?=
 =?utf-8?Q?h/TXy0GmOcYJjSWk=3D?=
X-Exchange-RoutingPolicyChecked: Tz3PjGeam332iO/72Opu5FlstcoKDUx68f9Rxp3213jBo+PXxJ9M/M++ozhr1G934pCiqIZycJ79PrB/EwlhZGrUqk1yU2TDgy6E1CbbQW7rrPxkpVrOxDy95QWlCK9t5ywun75mNdnEKecqsYVF4Gox/sdlOOirYpfiSKkz2OtAYke09hSSC3bhhI/j28fYDF/nmRdrd9B4ZRPHLBeMT+m4FMn/yVpTn3OwUAycRpYGpDQxSkPZy5KOGW/Dtl0CsJpe1eNuruv1CRdbYD+UKoxAVbNAifDd3a+NOB+W9p9oI/xNnZeD1UAUXncTzxSfwPfkhoxnriK5CjSNBk8GKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e343c1af-b68a-4306-b1bc-08df57d65d22
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:30:30.8880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6kCi42rItjHES5sr/I+gWuNiwrlTMLQYaUEfR7AGXgvcqdRHPEhvrZVUUd10+dHeRYYWo8M72rxKZzFTcpwzrziZX02uO9HA1GgP0rimch4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
X-OriginatorOrg: intel.com

Hi Babu,

On 12/8/26 5:59 PM, Moger, Babu wrote:
> On 12/1/2026 11:06 PM, Reinette Chatre wrote:
>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>> Kernel mode support allows the CPU's CLOSID and/or RMID associations to
>>> change during the transition from user mode to kernel mode. The resctrl
>>
>> The first sentence is a repetative copy&paste.
> 
> will change it.
> 
>>
>>> file info/kernel_mode lists the current kernel mode configuration.
>>>
>>> Extend info/kernel_mode with write support so user space can configure the
>>> active kernel mode. Validate kernel mode configuration before activation.
>>> Restrict backing groups to shareable mode so the kernel can use the group's
>>> CLOSID and/or RMID, which are shared with the group's tasks.
>>
>> The "mode" of a resource group is only applicable to control groups. Is the
>> restriction still required if user provides "ctrl=inherit"?
> 
> I would say. Yes. It makes code code simple.

How so? The reason why the mode is taken into account is to ensure that the kernel
can use the group's CLOSID. This should not apply if the CLOSID is not being used
by the kernel, no?
The cost is to consider whether ctrl is inherit vs assign when checking the mode
instead of a single blind check. This does not sound like a big complication to me.
There may be some special checks to handle pseudo-locksetup/pseudo-locked
groups, but I find these to clarify instead of complicate.

What am I missing?


> 
>>
>>>
>>> Document the interface in Documentation/filesystems/resctrl.rst.
>>>
>>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>>> ---
>>
>>> ---
>>>   Documentation/filesystems/resctrl.rst |  40 ++++
>>>   fs/resctrl/rdtgroup.c                 | 274 +++++++++++++++++++++++++-
>>>   2 files changed, 313 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
>>> index e57361dd342e..1a1877222624 100644
>>> --- a/Documentation/filesystems/resctrl.rst
>>> +++ b/Documentation/filesystems/resctrl.rst
>>> @@ -608,6 +608,46 @@ The top level of the "info" directory contains the following file(s):
>>>           [inherit_user]
>>>           global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>>>   +    Writes use the same line format as reads, without square brackets and
>>> +    with a trailing newline. Errors are reported in "info/last_cmd_status".
>>> +
>>> +    "inherit_user":
>>> +        Written without parameters.
>>> +
>>> +    "global_enable_per_cpu":
>>> +        "ctrl=", "mon=", and "group=" are optional.
>>> +
>>> +        An omitted "ctrl=", "mon=" and "group=" keeps the default values.
>>
>> If "global_enable_per_cpu" is active with something that is not a typical default, for
>> example, "ctrl=inherit" and user writes "global_enable_per_cpu" without any parameters,
>> what is the new configuration?
> 
> Currently, any unspecified parameter is reset to its default value (ctrl=assign, mon=assign, group=//).
> 
> Alternatively, if kernel mode is already active, the existing configuration could be used as the baseline. Only parameters explicitly provided and different from the current settings would trigger a configuration update.
> 
> On the first activation of global_enable_per_cpu, the default configuration would still be used (ctrl=assign, mon=assign, group=//).
> 
> What do you think?

If global_enable_per_cpu is already active and user "re-actives" it with only some of the
parameter values changed then I find it more intuitive to keep the parameter values of 
currently active global_enable_per_cpu that were not specified rather than to switch them
to the defaults.

Doing so helps to support the rule "a parameter that isn't given keeps the value shown in
info/kernel_mode". This ends up always using values that are visible to the user.
This is how users currently interact with, for example, the schemata file - domains that
are not specified are left unchanged. 
Switching to defaults will end up using values that user cannot predict. This does not
sound like a good interface. 

This should simplify the implementation, especially now that rdtgrp is never NULL, since
the write path uses the stored configuration.

Documentation may need some updates to support this. For example, to highlight that
success of a write depends on current state.


 
>>> +        goto out_unlock;
>>> +    }
>>> +
>>> +    if (mode == RESCTRL_INHERIT_USER) {
>>> +        /* "inherit_user" does not support parameters */
>>> +        if (params && strim(params)[0] != '\0') {
>>> +            rdt_last_cmd_puts("Unsupported parameter\n");
>>> +            ret = -EINVAL;
>>> +            goto out_unlock;
>>> +        }
>>> +        if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
>>> +            rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
>>> +        goto out_unlock;
>>> +    }
>>> +
>>> +    /* Initialize the default values */
>>> +    ctrl = resctrl_arch_alloc_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
>>> +    mon = resctrl_arch_mon_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
>>
>> This does not look right. Why should ctrl and mon have a default when it is
>> not relevant at all? This looks to be done to appease some parser quirks. Could
>> this be simplified by, for example, ctrl be set to NULL if system is not
>> capable of allocation, mon be set to NULL if system is not capable of monitoring?
>>
> 
> Yes, it can be done.
> 
> I was thinking it might be cleaner to add another state to enum kmode_state:
> 
> enum kmode_state {
>         KMODE_NONE,
>         KMODE_INHERIT,
>         KMODE_ASSIGN
>  };
> 
> We can initialize ctrl and mon to KMODE_NONE when allocation or monitoring is not supported. This makes the unsupported state explicit and avoids additional checks elsewhere.


I think doing something like this will end up costing more than it saves since
state can no longer be initialized statically and every state assignment now needs
to take system capability into account. This ends up having to consistently use
two mechanisms - this "NONE" state and the system capability to track the same thing.

As an enum value it also looks to track something other than the original intent. 
Original intent is "where does kernel work get this ID from?" ... but "NONE" means
"does this exist?"

Just use the capability check where it matters: show() continues to check capability
as it does in this version, write() passes NULL for unsupported parameter, and
the resctrl_arch_configure_kmode_global() wrapper shown below gates the flags 
based on capability. This sounds significantly simpler to me.

> 
>> In this flow resctrl_kmode_global_validate() needs to repeat system capability
>> checks since this fakes a user provided value. This can be avoided by just setting
>> the pointer to NULL for the features not supported by the system, no?
>>
>> Something would still need to tell the arch not to apply a configuration for
>> an unsupported feature so perhaps resctrl_configure_kmode_global() should instead call:
>>
>> resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
>>                     resctrl_arch_alloc_capable() &&
>>                     resctrl_kmode.ctrl == KMODE_ASSIGN,
>>                     rdtgrp->mon.rmid,
>>                     resctrl_arch_mon_capable() &&
>>                     resctrl_kmode.mon == KMODE_ASSIGN,
>>                     enable);
>>
>>
> 
> It may simplify this as well.  I have not coded yet. I can try it.
Thank you for considering.

Reinette

