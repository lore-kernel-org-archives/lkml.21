Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254694;
	b=Ivo/oawSuZe/3bJ5esjPdO/hE5K79XpOhRkdeZDUdTg6y152Sa1pId+3XIytiJ9AQS1s
	 lyvwa/4nyA7CL4OagAd/yyn4QdvoSYkmpux9A2Ey9HBy4BgFKxNbTnMJ8Szjz2v2GHc0w
	 LrjkFJkmvZZFF6wcZmWpFBDsaZ3zIAxLgDhoF5fK2QT7JUMMqVa11fPUoTY7dEtCZ6ztw
	 1yUt8Px+gw4JQdR4RZf0ThN52N/a9XOqHVKEmNupyoiHGvkGxTsH7gZVcdVukSXqtdWbx
	 iXlj0SpsWF8vy6S8AgqUcP0FkvFb40NtZChWEVQh2R5QfLvBJOu9XCPOjq5zSJhC0ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=2SjaoO/6lSRWAY3zfQJXMxSWkOPbkD9BM5kHJCO96BI=;
	b=F4vHygDC3z/3xvCYjr2cBj1xX0yj7AXtnEmTHD82gvvok/kCe05xAoOBY7cSaDDQFoeh
	 AJqC1iemex6KD8ro3G/10ZkuM47RZaT2xH+ig7eFdizsnxfGgiyv5xedX29a8sKVlKFx2
	 OsnTdXYH32GA8lMJHoPl/BxwPV0DOh7w7OBJ3AshzYutuW2MD4RmT1DQPxzh8fNvUPZSV
	 UMqCNRwNxV8kt9peqMJPgs6MFJ+2/h4L0Q9qlf0+IZuWjWuEavBwuTRpXY8a//Wtng86j
	 pxU79WFIGQcQRr/AIfGhMq3wJ1deQw3rqg/J2lLvoVgVaoF4DxR6PYUFCDj1Nli2cbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Sv/2lQOV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA96606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sv/2lQOV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797254694; x=1828790694;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=2SjaoO/6lSRWAY3zfQJXMxSWkOPbkD9BM5kHJCO96BI=;
  b=Sv/2lQOV6V3P2CVYAOcizU1CWUDUWVZrONZE3/KsCS9dZ5LVzrmxyNet
   6qIvkf3t+F6XXrGz6VK/reVM3Xhcy2x2wzDYaHjOuIWlXOhjxZQ8XuzmP
   +IHxmK3HY/hRCy5S0lq/IHM6O0ykvEn/naOEsN2g5F1Rr8i6bsikXztZ4
   80w0Ko4lNmtdtmo7Qy0ZzAJkekyGkbjNZ5AeeU6tDtpHc3UcBo/b2YvAh
   +dnr477D7DBR4IaF9rHu/oxQpeS4ogo1baJGzfwlb2aEiAmjQsAgfMKFP
   okrQVDNjUmVe7WaQpbSmvARBB1rXvK+tlRpf1Q6JxysOb2JWyDf30g9z2
   Q==;
X-CSE-ConnectionGUID: AZMygXsJT/6p2ZXu9omAug==
X-CSE-MsgGUID: mykDMWfPSRWk7cywgAq9LQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6155513"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6155513"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:24:53 -0800
X-CSE-ConnectionGUID: 6p9aOWAZSMW90qcuscW6zw==
X-CSE-MsgGUID: iWC+kjgtSP+6ZCBs76XbxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16577028"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:24:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:24:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 05:24:52 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.55) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 05:24:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmB9SIJJkoE9U2IPhFwIf4/R5Oxdlvr3CtVpy858MEsaiSwL/zqOyeE/pGhRlDzfvSAadD/FKslZOMKofRHMjPHCwKtJ3+UO/eTl3rVZmowcf8LztbRym78E2q/fufMX3kNG1Ehqmn6xrKo0rE0sCXYieEd/4vehPuZGLrGLiVfYdhADI4zhUVSXwttyXdBRL/9359shQK5MfDdHc+zD8sSA94RFFhpNX+S53BGVpIerB/bW3+R/la/tD3DLn841XFtaKQ5RKBB0bBNVAsP08ODjLDp3ii3kZd7v5ZYm9llH71Uu6MEdvEfPN43WQQHFR0FqzvdYcp7jSEbc4mb8+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2SjaoO/6lSRWAY3zfQJXMxSWkOPbkD9BM5kHJCO96BI=;
 b=Tt4YJkrW0DQmWLVXK7SkKqi8eXkxWkvDxt3+MZOMz9DfZ9H0ZMttXOfAUf1C1m/0ATOKp96v0kMxUTpA2Du/aQLxW43ypBGJgplWpgF8XN6k3JhlPaJ3x+N0tehRjZMyUjAHP9Ufg8YoM9eyfOnI+nxtCkm3n2Jj/aEjqgF+iJ0Gx8NkDLx3nzwjBp2ECoftlLW2quObxXFsOkW+BMwkuVsmf5DdblBJqlrhGQD7dHmXRERKQy0TOQ3tcRWM9KbPlt9dbXSSxsmxeonIyUM3E8yiS8CPwlXwKcqPbo+pHHRNH64DLOpfBazcrqMUOSK2JrbBZM0GQe4Yp2+azWVRRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8380.namprd11.prod.outlook.com (2603:10b6:208:485::21)
 by DM3PPFCA3BFC2BF.namprd11.prod.outlook.com (2603:10b6:f:fc00::f4c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:24:48 +0000
Received: from IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d]) by IA0PR11MB8380.namprd11.prod.outlook.com
 ([fe80::ea8e:eec4:f8d3:f95d%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 13:24:48 +0000
Date: Mon, 14 Dec 2026 21:24:37 +0800
From: Chao Gao <chao.gao@intel.com>
To: Rick Edgecombe <rick.p.edgecombe@intel.com>
CC: <yan.y.zhao@intel.com>, <ackerleytng@google.com>, <bp@alien8.de>,
	<dave.hansen@intel.com>, <hpa@zytor.com>, <kas@kernel.org>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nik.borisov@suse.com>,
	<seanjc@google.com>, <tglx@kernel.org>, <vannapurve@google.com>,
	<x86@kernel.org>, <yilun.xu@intel.com>
Subject: Re: [PATCH v2] x86/virt/tdx: Add command line param for DPAMT
Message-ID: <ax_uFXUs2AHXMcTT@intel.com>
References: <20261212005836.1212582-1-rick.p.edgecombe@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212005836.1212582-1-rick.p.edgecombe@intel.com>
X-ClientProxiedBy: SI2PR06CA0018.apcprd06.prod.outlook.com
 (2603:1096:4:186::8) To IA0PR11MB8380.namprd11.prod.outlook.com
 (2603:10b6:208:485::21)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8380:EE_|DM3PPFCA3BFC2BF:EE_
X-MS-Office365-Filtering-Correlation-Id: aa1e0c13-035a-4d7b-93ba-08df59e5a04c
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: T3iWZSeitEitu6ljwfz/TqHSmdjFYKy4UTjkn7PSUIcTrE1M8/H8kZO6NYpjyUlAUE8xYnJRKo5Y9hD4l1CCFIMyZEBGmkTAlXIsR4F6VDmQqB/pF98YHjQBoolbyW/UcAbotwNkOEKSpBe2JRuqWi9HG2V0oyxqPoVqBl1CHZbJ32uB56sneEjg1KZeMsvUfnsw5U3aj2LUWRV6PpdYwCEr8gNWtscN2rl0xT3gz4B1HPTLQv3gpqrkTd3KK5UdoW8TrexpGrVnFKnPDIGgTYk5gm2Rw8Ar76FM5ijYTAzgP1zqCZlEYIsoopC9g3KgUkOONl70tUh8RAKJvSvs6z+Lv2tavJVo/20HHszRcbOtCllYy2PUdpZl5tqSmCk5sydzqAsEwa4KU7NDYezj8eA9lWdgGx/T6qz9E9GqyhAb7hJyaIMi6IrFBWUGE4TbinvWIFhGlu+8touP00yqY//KrL/fRszUgxA1CgpA6OzPvu4EjNIAWXQOyK8QYZrNEbRrYGNtitpbrZYxf3cCnxsqit+wGHKQ7tqYJupAdUEUw0jmCs+Sf4Arbqh4i0UfqIhpWx6n2j5sHdtPsWl12mWx3UhliXUaRg6vdAu4kbhho37s0QzqWNaeM8fH+nSv8lUvqnYtYk2Xd8qc2UJpcTSklRWwdl5tPAa1SHpbAiI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8380.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HfRFuAVJmU0gtIn/uVPr7TV6WGT/irDRHu6yTBa/HJSA9tQ3dwyj7iNKXowq?=
 =?us-ascii?Q?d4QErWhPfFNQd+L9pLM+/Y4bKotKDgimrD8+G0eR69eIhUJvA7i5QYmCXQK7?=
 =?us-ascii?Q?LGbFHp4vFb9U9HTGTzhc98k0kt6SqF7bUxlf3J65Slr5/dzpjvhJhbPqpUgV?=
 =?us-ascii?Q?d6dFwhwsgHS9XzoonfAxy2FUKBs7vBsIoik6wb2e4uczvQo4gbACIn5YaBxq?=
 =?us-ascii?Q?bFJpjYsdoYOmSEQ0xokWIiGnlUUklKjyspV+rRvuloGyKcp+GfSf1HpDliQa?=
 =?us-ascii?Q?FZtPjWNo8iPXECge73OhnBDKAuWS/vjRqwnwJunaW/r48ShKmrrRvgcMVpDC?=
 =?us-ascii?Q?hK+toKuIyeMQu/rJIVxO5V2igTBrmBiJIHIRGTrduyJH1WThFtkWz3J3+sJ0?=
 =?us-ascii?Q?i8AdOaKs3dqMw/ZOpUedv7l2/ARVlbMm8roKI5UWaMby6sYSKc9hZKL0XNAM?=
 =?us-ascii?Q?qvtEPMbklxHkFZ00j1a6fb923Yw/jx5c14oQxnww3+llVxBvnsCd+k0XKi2e?=
 =?us-ascii?Q?o1f5flMszJiv9A0XMczyB79r+OnzOfK6AS/+KqIkh6GmBK5f3dQiqUMUjPNK?=
 =?us-ascii?Q?VJf4dCpLZiQ2wpdb4Fwj9yHs0MT6OGy5XZrk8BucbOom76pQ21vxtqEfLUTM?=
 =?us-ascii?Q?JUCBTEmyyyGc4xQI0BM97kvtO8yRcvhzbUNET+JFF3Y8Mh4QaaqY5rREgZUm?=
 =?us-ascii?Q?ibBGKSGkB2HbQ7jW3EBFg6orox9yvlCMeFfIgWWWCAV0jkTirAKgZrN6llFI?=
 =?us-ascii?Q?gG84eAXTUY7mULe3U8dtsOYi2jtNgDlcCokEO4KR7E0U+v24hipPAOQJul4x?=
 =?us-ascii?Q?zK2OgQx1Fbzb6VoM79zOaL48hFzL/vzRXLXT4DsnNDGLgZug5c1rM1WXF37E?=
 =?us-ascii?Q?FsNX9NCvtUTaNuIGnHMLnyM7exPk0ibNU1xl32CGWGdudAutZKVw6o/2dnXN?=
 =?us-ascii?Q?jrIlwPRUSGMNWzvYbjzUPgvsp0mV5HVdQRhmbQweb+75rY/5URSPkrU7eVYT?=
 =?us-ascii?Q?YgE7kphT34QUEpk1Fr2gFHxyZS63PFFmhYOBboBm1wc3OEVXKb3aYpJKn+Lj?=
 =?us-ascii?Q?e1NdBW6mqzQhR1uRFIvQIWmfMTlhJj7UXCIv0U3wd7p8yBT6qalGPP+pPFeR?=
 =?us-ascii?Q?RGPOSH9twG0a8qUq42XnXsdu7T7qdgNHVLKuapi33xOcqufCvyM/1oRSXy2O?=
 =?us-ascii?Q?dSQk7fsCJMmqy/33x8/Z5wkCORiJkzUcq8WNFskBP2E0DaLFKyJ1jhXc8CfY?=
 =?us-ascii?Q?pR2MxA+MJ/m07N0n5SBdyY7nMVQT0NQTud2Iks1bKyIjS5rnPS7ZGF8INUhD?=
 =?us-ascii?Q?Q29PeL6Q7pYWnceaL8RBp+XhR1OoLem14sQdPPm6Ww3MWiUEZYTx+Ovhz6Kq?=
 =?us-ascii?Q?iaa6jFwDoDAV4mmGMNA7sagHjTmyvEHmeiwT/Khrr+6FJjk0xLrrU4WN4ug6?=
 =?us-ascii?Q?pdmh6T1Xwj5AnRseHuEl8TIbeRHSs8saQUmq1YlvDXqM1kU09C3RgHmTKVh8?=
 =?us-ascii?Q?IxPyvgqiaEOUM/dZvpFDXJV1RbHQHtIYkxuof9wX/bW6tX0fTMWZ9+7ASDJG?=
 =?us-ascii?Q?Dq1Vt/eXViFsGGA89rBuq7lbxhgCeHoTSHgGIeyldkcRJyiEr/YVnlKohYMe?=
 =?us-ascii?Q?zdQVKTFIO1cRiGb9gax9ARYoeOtCUYkAsBH6X9ll7IGiH+6d49mPXW/tf27p?=
 =?us-ascii?Q?xWvaeLzOz3k0jHC12clKVJR+V3GocHeAe7wDPAfNZn93pLAXFZDJFyIx16iv?=
 =?us-ascii?Q?MOO31dQ5ww=3D=3D?=
X-Exchange-RoutingPolicyChecked: WuuZT0vwSEWYuSDmDfVRA0DADxXNMy7NS260+q2nOwJYZdT/qBE99YC/ngMkjkL+qHDvUz0M7ybP4qQcxxaEpRaDdM4reBOvPsT1DZCRPNW86/H7GhXjjSqamUdLfHPEy+Dn66JjhKBtZVKikM6C5odElq77Pq0o77Ht1nE2dYko6Fh86Dw/Y96fWIR/mo3lzMrJAsb+UbIgFsBuZZ/KarQkMsJummB7M0hW8v4vM04TbSvzzoPSLdPdReo+h3v3vbUINa9lUOaFWR7YOWOrLRc38FrCdGRoC4q1+dz1bbUDspm84Um42EQqh2wOQIJPJa13s9mm0o7bI2TI+6enmw==
X-MS-Exchange-CrossTenant-Network-Message-Id: aa1e0c13-035a-4d7b-93ba-08df59e5a04c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8380.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:24:48.3021
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ewPFTepYPNJwMy2WSHWX0YsKpry1pYgMEKjtX7eoZIm6pL29tzVI8A6CuWvrU/Lm/63Da/vOZSBnwPU5ma7LiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFCA3BFC2BF
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 04:58:36PM -0800, Rick Edgecombe wrote:
>@@ -7567,6 +7567,13 @@ Kernel parameters
> 
> 	tdfx=		[HW,DRM]
> 
>+	tdx_dpamt=
>+			[KNL,X86-64] Controls whether TDX will use Dynamic PAMT
>+			to save memory, when supported.
>+
>+			Valid parameters: "on", "off"
>+			Default: "off"
>+

I wondered about a single tdx= parameter with a list of options, like
sev=debug,nosnp. Then this would be tdx=dpamt, and later TDX options
could go into the same list. But no other TDX option seems to be coming,
and an option list would need its own parser instead of core_param(). So
I think tdx_dpamt= is fine.

>diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
>index 96ced0494b687..648fd1dc095d0 100644
>--- a/arch/x86/virt/vmx/tdx/tdx.c
>+++ b/arch/x86/virt/vmx/tdx/tdx.c
>@@ -50,6 +50,8 @@
> /* Number of DPAMT pages to be provided to TDX module per 2MB region of PA */
> #define TDX_DPAMT_ENTRY_PAGE_CNT 2
> 
>+static bool tdx_enable_dpamt __ro_after_init;
>+

Why not put the core_param() right below the variable definition?

Otherwise, the patch looks good to me.

Reviewed-by: Chao Gao <chao.gao@intel.com>
