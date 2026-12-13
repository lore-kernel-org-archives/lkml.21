Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171415;
	b=tKs6rfziW1Q8/tnJxEIJx5BG00iCzNT/xGiZEM54YGDMZgTC0rP+ucTQDX6IAtVs975F
	 vjCUv3TedxIdBqCNxh+L5lbTmsT5Q4/+KHqA6WjFUKSFXu5pWvs8gFUPcEy3aVjykz0CF
	 Nrs6b3xwQLTcq7tagxMxkn06Wq/xCbzPYA7XtPWTU6mj9PsCnBdtHDxuUalvm3lZjfdMc
	 jwCopxi0etz2j936IYFvHEQl1kRN4a85/imwzMCivggD/BHfR/mlwo62ww+Y3bZFZYgUa
	 QfhY0GpXNbZlVjd1/wKN2KACuc+jROl1KAu04Te5nGCS/lllq/t3RcDjQ2HSCViyrIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171415;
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
	bh=G1U3Kv+fIERzb67WEddTDwSyD9NMDHret87CImyMpXo=;
	b=CvcEvGaq47s0nnw+/Y3wllFyE8zPjnlQ1RnZapXJaA37h6IAUSMJlkIEWKfpS2/MXede
	 7fpSGW0hevQiOU3loeBfx26OuRoUwjTFmBffRNnqDLzmJfFlb2Z47fEI8IScfpJ4N9W0s
	 dvnM983j2kbwYnwmof1GcTEYyHIZtD68CasI054pItOCP+/w9xvIngDGlTsoXoM2DDDP8
	 RmUOAWPJuKEyYajEuFaXt3MjTXTncT8rlIE4NoRsKF5vXJogB+HeHDnJn6TB/Nmvzfm5i
	 wS2IFOcODng0HZlXnB0c9e+ezdW9Dmxs3wu8JlALZJhL07hbOVty8EeLLyUd8IAXJNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=efCJwRB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610EE606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=efCJwRB7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171415; x=1828707415;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Rv8KhX6kGf94Sxl2EBwckCCSiw9msoTq+AhVPNGecj0=;
  b=efCJwRB7ZLSe6Nv4S3qPv+VHxnHcXkBxD56La0Cho0YDyj11WQ2GCJxC
   qp+lzvcyqiELlwMQXm/ZLimxuMlRkPCFXmc5CJD2oCeaCN8Sfc7qM65mB
   gX1Jt2BVB4ftu678plYsN+Mz58lRDxhdB9LxaEAhdG7OrF9qZeU34Usq0
   v0TIHyCAfgO45vhucfKl+kw/02qb5BFHKZ/+TO22A+9S6xqTsHCpZywXp
   eK0LsMJMpXoglA78EkiGbG4jFmTaNwF1YRbkQKWEp+XJhmuERorbsMc47
   8z7JQPo6VW5b34AJ0RXTrilMEtXp1rfOjpQIXX44hro0bekPuGbjtGI1r
   A==;
X-CSE-ConnectionGUID: HpaH+J2bRKOzdIkQpyF5Uw==
X-CSE-MsgGUID: zb/khiz4QWez5w7l5X551A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="119085"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="119085"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:16:54 -0800
X-CSE-ConnectionGUID: 9eOb4L4dTUmOzV4JIxh4Dw==
X-CSE-MsgGUID: 3/RuNm9+RjmQcFRAG5LmPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="18028475"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:16:55 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 06:16:53 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 06:16:53 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 06:16:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QZNANaxxPW3rGRKRfViweUC/HOaXRatyByb+u5uO2RR4xkVJe9bSPWVjz8cxNfhDpuB8RgDxbLA39BIRRUVcuhfgPrq6OC9Ok96WFFbrwbES9XqfCKdBrP51gc7ao3haqX7ok1ZQe0/i+KWTrBRNgo24E8cu7y1/ayY/EYT0d4nj+33IYBEVuMbZQU1jjzTXrV1y97aFc9yR93QusmNCJXhhWev/4ovjr3vCVrZ/zJU1Gayh47cEqPS/irCqcOLOM18mNXcmdIMS86uhwodyVamiRwkHvnDZBd82uDQAVQ3+IDsdHVQOIfAJI/P7TmMpDoBlRb1NsKLCG3zYnkQwHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G1U3Kv+fIERzb67WEddTDwSyD9NMDHret87CImyMpXo=;
 b=bc6cj2kIcItEVkwIGO8NQyLazYWIrvk/j7KeumLCkK5OTZC7Vu77x+cWZKhuFlh42+EIA6frJA9Wf4Ii60Kvw0D8A1hKyQE+Gjih8FoTHZ5Aofz6XWEY8taVWYLv7dMzq73KfldNEji59nQ9PGM+opyhSda94haAVroibJPaKtIj3fkwS+4dfOXaEVP599v+pOQ6ao3z2/G6GReYLcs1UgAR8rzda5UWo0h5ZXcuHEc4bmryZLR4/N9AV26cZAz5PUdVB7SzJSEWH9ybHkEXhIrwqcfzjcKKjX3gTDf0Uk8LF/Qml3bcpVfhcsIY+QXPQq2az64fcyJVKiWOe8jppQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 PH3PPF8C0509479.namprd11.prod.outlook.com (2603:10b6:518:1::d37) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 14:16:45 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 14:16:44 +0000
Date: Sun, 13 Dec 2026 22:05:46 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov
	<bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <ax6mOplf4BRS9w4C@chenyu-dev>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
 <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
X-ClientProxiedBy: SG2PR04CA0216.apcprd04.prod.outlook.com
 (2603:1096:4:187::18) To PH7PR11MB6005.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|PH3PPF8C0509479:EE_
X-MS-Office365-Filtering-Correlation-Id: ca364af7-1b7a-4c76-70e4-08df5923b65b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Zw0gjkgD7wnEXAbGoacFKf+vRu0fLlr2uLXTe0AopUphrfx0DKMiyn9axkj+SI2GvgrxY1Nzm40HybyKkv+0pE2WOleN/3X2Gcmg38R5Ennf9NAHx8hkOCMs46KhIQGZRq1miV5fLRjA0gqbll/N9dAIfb2YK+ThLZHP048q1EOe/EopYjq1iXLWWerFDFcdaiY5ClUchw0wnnGUcXgpro3W/xAECdq+B4WI9cGagQYJe+PRDnbeY7ziEMEqR5tOLq0nYKMy80SS5eFVrTLLUToBU+qf6Ksk2FVv/8E+F/Hwg+Rvn9LEzJKFiWE7tS8y/Y5U7ITc/gLMKBGalyAJtQCnzEsB8PzUWbKjOOWa/MLA7xNdrymSB5PfDkJUSd6Wnlb23p9HA7wYklLSR8BNugzjzocmw/D+WnCjhLWEUn2r6yUb7kTnCNC/3Z4af2EqlMHlbIOz2eI+5Zt/LpxmCUqW+g0NrcQOdmXpOBk+1B4B5H7vGTo82U3It8XWE/syd0RCO70XlZepcpyZ4e4CBHmXoxQrKE5YhzYkDiBJn1Pfj4vmQH0ZmB1dcJKU+BFnVrZu5OGCMfgX3mot2B9u91Sbjbrh83Hqt0qXkrnbE7+cU1DPAsB3HSYIW+naeifm
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?P62qtyKcCfbpCdpNu6nfhDNOM5cV+KYWeaF8RTWqSAp3FMProN6hMq0WHuHo?=
 =?us-ascii?Q?thvSVh6fDIvUC2nm8naJ5hRxyz/jkzFL07jMNsrYlS1tw/q2/+pSXtOUTd9D?=
 =?us-ascii?Q?XMtPRm2UOiYEzmev5xUjQ1/1Wm+ceX6mY3cQNvh3Hx5XcD/dyYPf/OEVNIi/?=
 =?us-ascii?Q?E2FkUPdFj7RjPtnmZ/OB//97UDDdmJDmfU3UvRSVGmJpRT4+i8JuSW0L8I3W?=
 =?us-ascii?Q?vFJDdlSohT8ElcD6Awmn3H5hSQFXqyA7JIBtOhiogWaEGBaQNWCJ89gXl1eq?=
 =?us-ascii?Q?G9WT7pMCff3BRNz5TPrcWGA4z+9bi/Y46BXNmITpD6N5tChCxSAV9AZNWgvm?=
 =?us-ascii?Q?IMxYDx8nBUEeJ4U/HkZgBB/XGkxCYrJicLjVE7Bzl4wmOPke8S0CfX2ScwCa?=
 =?us-ascii?Q?ky84KC9uEPjWPxBkN/mJp8mKl0c/zudZc1zkMzQj454+ySimO6LNXbfe4hyh?=
 =?us-ascii?Q?JM/kp5F+3Flz3sWVks6VKXK+7fyZYkDlHjPBxPE9cag1ZFlw2eOOjkJnM2aZ?=
 =?us-ascii?Q?xfVEQfQpTy+6ArB2jIQz2djSfEcLYGd2jbi2AFiuX5yrrf7GMWFTrpplUw1M?=
 =?us-ascii?Q?TmJWy8CkN2yi1LF+fxzIo7kNcyH7Qs0j8VHB2Tjm0cmyq/CslznASwi2Spej?=
 =?us-ascii?Q?ABFdvQkZaA04bHcJvYMQ/buIdaXTeU2ciGuVfRVJACnQ2HhIC87BpjDvTxNb?=
 =?us-ascii?Q?vnMwRxopsGHl8EJy5d59An7eXKQVLSwBQPJZF5g7cSbXLWBGrugVNs85Wyje?=
 =?us-ascii?Q?Q4oc3wHkb1uea8ObaKCnRisZUgxFCfbNLFbWZ4BnCUtQ/qi3NVpgeqVeEa4+?=
 =?us-ascii?Q?DRn5g18jzLSUUeBOOBYC+X1rxbaHO1gfjAV1Q+Rkzvp+Xik7MakUQyBldD3U?=
 =?us-ascii?Q?YMQTN7TDdOFf+K4vIMF/bgMKimh6y9DrIn12HobjiaJvjDxD4X/Bxeur26IA?=
 =?us-ascii?Q?CFtjf40TmF0BKt3nKD4pVRbgMHAZK3ewueXjcq0H9+7uP8qKjF5YuIfaR0K+?=
 =?us-ascii?Q?Yzksie2aKPDAPzW+JQRoz6RWdWxuDws+s4/Jlk/TRIRZuNHJV5+6dorJgaJU?=
 =?us-ascii?Q?fkBMp6QrwYlE4GeY0eguqEweWyvSnoW2y2tPzak5Ny6BepIaE3q5h2x81Y1P?=
 =?us-ascii?Q?fU+18pbDO1iSB5UJsrlTQxcnQVijctYigGaZlD3llCLihlev2j0AuvmFC7M8?=
 =?us-ascii?Q?XoloVwVz5o7nkrSKTuuSSRR8aEQ5NNna7zW0mpqouB33OrRXqvl6vrl4nkbi?=
 =?us-ascii?Q?4Dpm9tFDj0XRij3pnQL1GgC2B8TWfQGDicUXDj9If5aRIVpyZVfP18f8XzRN?=
 =?us-ascii?Q?lB1jDJ10awHH0HaXLfX/4CzwtPnthQN+nBEYlVj/ZuyYhb2czUkLkyiyVYYH?=
 =?us-ascii?Q?zycEAgL5+4tkPpL+gJJGEhDeCsqINPfg+G+vPLES+6zctI6ynSyaa8MxUrk1?=
 =?us-ascii?Q?LznuoWknd90oZVCdDTmWus6z+TTQgjFVg767L9b9187iyspU03hE34xvKCHR?=
 =?us-ascii?Q?S3zphkAzcAN6O6lvg7ET3smxoPNHe6R4s4L4Alzaw9EZja4i3Buo8ZSdhJIB?=
 =?us-ascii?Q?VGX4Yx02ZmCeUuuQKQ1IWkdsPa/s9CHaRX2NYHxX+JcmWpvXf0zcwSJTQpXr?=
 =?us-ascii?Q?HcB0To7TuL57vwq5305j/HoF3uFcHIYdpo+gzCCRUSrJjHig6kmkRr77dzE8?=
 =?us-ascii?Q?26gByBLmW5oTRgDnGFKSsORXn6OvPOm3nPc+haa95yb+dgy8StKbPkeQtrJA?=
 =?us-ascii?Q?a60soMJ5eg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Qzj3N0DTbUA+94VTdKFoCwZuua9vJ9L2OVC4lJnHNOpNKJ8xg4o4nGuImPcWNLcCZsRUTRCzQgUN8Eb1kBqvTdS1a9GMlqyC1UIE9g3GVC3A6nlrlMf1uDbnrBnqA1Qnv5g24z7UiEUzM6iHEM7OPf1HzSWQha7QtZ7w7y0Y6KedFAIg4fHItlaXerkbNHVKdImsCispg1I04+4blSk6yZQdgYCMANnTGUKj+mS2NP76p86kKe548QR6t1Uo918euLIw6x7aW5OLUwDxN/E2b8o/c+y1C9ZpUz5R3wbRjA8woXzZ5KByg5D7qvqL2FBz3x+KId094RcXIohwcTMVPA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ca364af7-1b7a-4c76-70e4-08df5923b65b
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6005.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 14:16:44.8400
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UVQQFHIdeRUVybbF2bN/hnfwtd01EdVP0tSGHZ42En6KlMGXHfP3el9VFJRPmzIz1ZTmOtygCyTUD75YyJzoSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF8C0509479
X-OriginatorOrg: intel.com

Hi Reinette,

On Mon, Dec 07, 2026 at 07:43:32PM -0800, Reinette Chatre wrote:
> Hi Chenyu,
> 
> > [Open1]:
> > 
> > If I understand correctly, control_mode determines what the schemata file
> > displays. I thought that in "legacy" mode, schemata would show only the legacy
> > controls. In the MPAM case, shouldn't "MB" be the only control displayed in
> > legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Did I miss
> > a discussion about this? I expected to see only:
> 
> resctrl always intended to make new controls available for use via schemata file as
> soon as they are supported. Even so, a new control may have an equivalent
> control that is already supported by resctrl and in this scenario "control_mode" solves
> the problem of which control is exposed via "schemata" file.
> 
> MB_L3_MIN does not have an equivalent control already supported by resctrl
> and can thus always be presented via schemata file.
>
> The history behind this can be found starting in message
> 
> 	https://lore.kernel.org/lkml/aNFliMZTTUiXyZzd@e133380.arm.com/
> 
> where the term "shadow" is used. For example, quoting that message:
> 
> 	"multiple different schemata entries that shadow each other (i.e., control
> 	the same hardware resource)."
> 
> The original proposal was to use a "#" schema prefix _just_ for the controls
> that are used to back other controls. You can follow the discussion
> starting with above message. 
>

Thanks for the explanation. Let me check my understanding of the
two control modes:

"legacy" does not mean that only legacy controls are shown. A new
control that does not shadow an existing control, such as MPAM's
MB_L3_MIN, is shown alongside the legacy MB percentage control in
legacy modes, and MB_L3_MIN is also shown in native mode.

"native" does not always mean "hardware native" either. On a
region-aware system in "legacy" mode, MB is programmed through the
real legacy MSR interface rather than emulated by the MMIO controls.
In that case emulated_by expresses mutual exclusion, not emulation.

As I understand it, the mode switch makes one decision for each
shadow group, that is, a legacy control and the controls that shadow
it (they program the same hardware state, or the hardware can only
use one of them at a time). The schemata file shows either the
compatibility control (e.g. MB) or its finer grained controls
(e.g. MB_L3_MAX, or MB_REGION_{OPT,MIN,MAX}).

If that is correct, would "compat" and "finegrain" be clearer
names than "legacy" and "native"? For example:

# cat /sys/fs/resctrl/info/MB/control_mode
[compat] finegrain

> > 
> > # cat /sys/fs/resctrl/info/MB/control_mode
> > [legacy] native
> > # cat /sys/fs/resctrl/schemata
> > MB:0=100;1=100
> 
> "legacy" and "native" are the names that came out of the discussions but
> if you have better suggestions then they are very welcome.
> 
> > 
> > rather than:
> > 
> > # cat /sys/fs/resctrl/info/MB/control_mode
> > [legacy] native
> > # cat /sys/fs/resctrl/schemata
> > MB:0=100;1=100
> > MB_L3_MIN:0=0;1=0
> > 
> > MB_L3_MIN is at the same level as the MB control because
> > in the code it is added in the same level as MB control:
> > 
> > list_add_tail(&mb->r_ctrl.entry, &r->controls);
> > list_add_tail(&mb_max->r_ctrl.entry, &mb->r_ctrl.emulated_by);
> > list_add_tail(&mb_min->r_ctrl.entry, &r->controls);
> > 
> > As a result, in legacy mode the control iteration helper
> > resctrl_enabled_ctrl_iter_next() iterates over both MB and MB_L3_MIN. That is
> > why schemata displays both of them. I wonder for this case,
> 
> Right. MB_L3_MIN appears in both "legacy" and "native" modes since
> resctrl does not currently have an equivalent.
> 
> > can we add a dummy legacy MIN control, and link the MB_L3_MIN
> > under the legacy MIN control, so we can only display the controls
> > in the first level?
> 
> resctrl does not currently have a "min" control. Adding a dummy
> control that needs to be emulated from the beginning seems unnecessary
> complexity to me. Could you please elaborate why it is required?
>

A dummy control should not be needed if we assume that the definition of
control_mode is not tied to the current user interface (such as a percentage
for MBA), but rather to whether we want to show the emulating controls.

thanks,
Chenyu
