Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480609;
	b=MeoWxzbpfuRRkgF5WCmD6ZIjZh/6FOxV5ogjUY/zA33IMDEB6g/MAeTCxZnyQDWWeY3M
	 Qd0mEtTHpZrieDp10Bnj4o7U4qfL+J3czeDSEqAVAXl74aH7KDPZhoRvKgCPqBxhUXzAR
	 NgKtd9GIlgYPY8NYbEICiFHhwRJlKDZkviipmJvOQ865eKSDA51bv9QzTQznncIrjOyUK
	 hyEtELUXWORAwsL4QAeTmagTgOjWK2Gc26RQPeXn9r4c9wvQ/eChl0HRzPjFLcQlGnDA2
	 g9kdJDz09xuTi2IkLFq5nWvruGQvzLGvmhBHyXYWj04TSUEKDELK4UjDg4EofnnNBJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480609;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=trsHCEolJEdohT7VnkLIpZpgit8I9gksCu2IZcrl26A=;
	b=BZ8DZHcf5yiF/HWXpd1Bh1q8jmXUtHc6yMKdHN8UhjSniUB3dX90dH7oUk+mzzagAFrP
	 Q45BfK19ZUMmUyMQZ/pZh81vCUwNsAqSvJeBBBpMpLNku92CCoFEL7ut2eWyQGof5/fPs
	 9WNRIKFsSVU4wSQuCUYjvagXpuVMB0bBJoHtN4bw8RmdUtYH6m7A6+UjtR9egTTASR6bA
	 IZEyaRR9/xYQ0ETfvDs5xGj1Ke0PwxPW8spdnVk63ag/o2LMuSeIaWrLLCgNjBfpO2hFZ
	 uSE7/g+7wqb/ns0sN8Mfd6U2Ntgps7CySGjHzYxlilyPIzKBWDp5TLP8TGb4Q5MzHpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ggfkg27r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486C3606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ggfkg27r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798480608; x=1830016608;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=trsHCEolJEdohT7VnkLIpZpgit8I9gksCu2IZcrl26A=;
  b=Ggfkg27rv43pBB+3Pf0RrNTEDd/f5+4SokROxuYqgRd7QuEDyXmM99cp
   JVTDMDHR9NrJ5JbyWwG0pXFaQcoYWHIKZmcfGai1OICAsH/GRmSQSyNOT
   RigCZ7swM2jQGk9VSla6Lv2ldt6pLJVJpfavRF+RMZw9oD37GAD72TaPZ
   kSDlSJYC0Ea9U1NQq7i7QJtiWvwhZpc50MPBzajGewab7Muh8/ja8Xlll
   VI8+brY4Uq8cW1GS6mPp/gv9V2o00z6gKzC8EBAhWx1k5EN2kJg5UMHCP
   Qx3Ym5NYJPXgjwiyq4RCsixcPd/bNzUfIuc5MWyC/gOHB2LnOrzeaVt0C
   Q==;
X-CSE-ConnectionGUID: 3/FKDjLVSACrCQKB/bgP+A==
X-CSE-MsgGUID: hbX17XQcTXWVfDteWEv5Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7276469"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7276469"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 09:56:47 -0800
X-CSE-ConnectionGUID: rpBEFHCGT72CEPTKVais6g==
X-CSE-MsgGUID: 5d0GIPSKR4akt23vlLIJaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20977667"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 09:56:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:56:46 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 09:56:46 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 09:56:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ViyMOfuSEQA9yyhLoKTv1PhoPRqFV/uKUWmHD5t2vOk8to+r0zT4Q+Nb/UX4vx2fMMDAbur69pkEIvYjfZqRT4q19dpYiVjPrlHE5YBDpiKChK8iaM4eqvAAv7fmA0k/YFN/pEWtPaKmxJojk1lLljeJT722pruUNqVjU+v0NkzoPEzAK4m9TISmV46t8lDyf/lV/BIYDEj090Xlhi14KYUeW33gQevOS4gFF4nyVqeN8RrMd7p/5c0RdTiLKTYaTkECMld8hMv7VkSEbjxx/puqHHoXYpVs69woxASoYgGu14wGXhtbSn8l1CgcO944qVnt1M5M+lqhcx6O0F52vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=trsHCEolJEdohT7VnkLIpZpgit8I9gksCu2IZcrl26A=;
 b=CLYMEAalszNjOi2kO3J79lgQaf17efPmYt1i6AeO/QDWzGhyLt0HITkq9dYpu3QMa2uyfLEllPT4NQb0IUmqsTTjrU2hv6ZCbh+zEZFtV6vYzDIK8EvlsWRhJDIVzBuxaTJiK3gl1xFiMXlkGICb8Wl7x9+hOjM0E+piLBuRz2zco5Sd9ynTQQTgta8Zak/dPXA+IiC62N/pDAfSrZGe2qG4zadu+KZr5b+6Kgyc4rrduL+bMP0Yx78necxzZAYdyhS9dRmyo7V8iJYqJ5wW+pWMbcnr/bq9WAwneGplFC3BjkPfHmyDl9HCV6rH6+Vi6C09semtdWjOOb2lnJKMYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MN0PR11MB5961.namprd11.prod.outlook.com (2603:10b6:208:381::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:56:44 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:56:43 +0000
Message-ID: <d7025dad-33d1-4fc1-ad1c-70c2c1156f3a@intel.com>
Date: Mon, 28 Dec 2026 19:56:38 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] i3c: master: Fix IBI teardown when DAA re-adds a
 device
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, <linux-i3c@lists.infradead.org>
CC: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>, Joel Stanley <joel@jms.id.au>,
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, "Ravindra Yashvant
 Shinde" <ravindra.yashvant.shinde@nxp.com>, Felix Marti
	<felixmarti@microsoft.com>, Bart Van Assche <bvanassche@acm.org>,
	<linux-kernel@vger.kernel.org>
References: <20261221211120.3778774-1-samagazaryan@google.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0312.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4ba::8) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MN0PR11MB5961:EE_
X-MS-Office365-Filtering-Correlation-Id: c7b36d96-6b29-49b1-5583-08df650beeba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: zjmllymAmmBjXP8ImmpQIpm9vdTiN6E3GmUtYrbVdvq2F23f9RBrxOBu14LRVORjTBuvHwr4eNhXug/stSxnCL0JjJZy98iLZUnlqX0an1bTmXa1TFEps68SkrwOLm6I0Wqf+y0kLcHOAqEtWo/6dxqOCYRf50kHN78R2Kdy68xNd3nDagNp59Jv5IQ6w0nl1lG/4B4Tuziz31oPcKWtN567rZXhA05HFOJpzuMZqS/UiKtZpRa+74bZwQs9QAZOvNA2m3b2yTXXlUi+WiLcx8Oxeh/u2cKF5HWBf+Ehe3Vl5WEj4isw61NxAhp4H+S6o7rToHKQ1VRVQJCyI2DoQu1VIZAz9u82x71apLWid2SLOql2DSSMl3nnyA1alXtamtZ68oiZki/ZQdYPY9hqktia5Sa+cSwcMkcBW+2SxnRQwM8Qri/LOukSecL0fep0SsfgGM8YKw7+TMpYhIAHjzBqSuamOxT1TDaX8rf2C+T43SlRGQXDKpCt7vHfkNG8QZssbA0l4axvKTdbSALs7zPkPebr/bU8Ftti+AIQPomuuWxdUM5mw0zhLK/0DoQR8VvieWOE3GzOWgAJ4OyI0YDRknQg2aS35itqLAgI1GfFox1OIg1ELv6vNaC8UzTpZU+g6qVwTKcQiWA8NT3iQ64Fq93nyXBZ8pzr1/FVfP4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGI4eTI1WmNMSDJPUEVIVWFLU1F6VXFDemJST1RTNGhZY0RZdDJLd2hEa3M2?=
 =?utf-8?B?R1M1VW0wMk1sR0Mrakw4UFV6YVpVZ2J3a1RneU9Sc1ZJZ0FSUjNJaVRiOHoy?=
 =?utf-8?B?cnRkdjJ3aUlHSHBhODVsd0NtRmNEMER4ZTlndUpKditVWEV1by8wcGx6Lzhp?=
 =?utf-8?B?R2NYck5ZN3hFT0pwYkZ6Zjl3dk5oRmM3QlFxRHZCZEY5ZTRrWEJPenlQL3dZ?=
 =?utf-8?B?RlIvZjBTeXVxYmgxa2hzOFkrVVM5SElwVzltUWcrM1JvWndpVys0ME1uUGZj?=
 =?utf-8?B?bmtXejA4VWphU2ZxMzkzbk5HaUlUSmM3S3ZFNW1CK0ZBUnZrbzBZZjh2cjE5?=
 =?utf-8?B?WGlLcE1ONU42N09CZjZVWVZXZ29RK2YvQks1MGpPZWQ3UDRRUXo1cmZVcDdP?=
 =?utf-8?B?ellyd1ljMUdjZjhsbUpoM29yM25OWnlxSzBjQ3B0U1NCbUw3dWliN2t0NHoz?=
 =?utf-8?B?KzFFYnQxMnhJRHVaTlR2Y09YemdxbjFoczNOOFpNTFNrbmRMVHhtZm5UT294?=
 =?utf-8?B?d0l1YnU3ckRsRll6YURjYk84YlhIOUV4UVhZaGNTVkpGTVNXZERnNDJnMHlF?=
 =?utf-8?B?Z2tKVkpadExPcmtRK3VzcGZEVnNGdFV1K3I5RGJNWVVCUWx5cDV6MlRzakxK?=
 =?utf-8?B?YjFJYzBobTVCM3NONStmWE1HcVhGSFR5WE9XL1BTK2sxU2FYTkpJRm0xbi9J?=
 =?utf-8?B?T1YrNHozcW91TjJOTnZPYy9FczJJc0tERHY3SGZiSkh5amxQT3l5QW9EYTJZ?=
 =?utf-8?B?dzJRUnJUMEtMZjdWanJyb0RLQTd0bFA4b1VsRHpNUUFpZ2RNVGdTVDN1N2Js?=
 =?utf-8?B?VDVpMmd1elIwV2ZBR0J0WXhzejZRc1YyN0RSZFVTb1paVUdYU1g1d1lobnJy?=
 =?utf-8?B?WFZBQnRFNm9xQmk2U3pOUURuQ05NTlFmYUxEQ3g1eEN0KzJ3WlNzVXBEcml4?=
 =?utf-8?B?MGF4S3BiSG03SFNFY3NZTUJKUHJHdk9BbUU0SysrMWFlWU1ITGpISzRUbE10?=
 =?utf-8?B?OU5JTTNXYXV4N0NYQ0FOdnFGWGdHOTR0RFE5Y0tSOVlFSlBtQlF6U2NEUDRI?=
 =?utf-8?B?Z1d5RXBudURoV05vQzFiWnJBVzc0Zld6V3VIdlh1NUZjVm1EMnQzcVU5TVRI?=
 =?utf-8?B?RzcxdmhERHM4MWxST1hQYlBSUHdFbGVBSTdtVnMvcVFuVkRPU1hlZ3liOE05?=
 =?utf-8?B?OUxxZm8vUkhpQlBMVzVFblBHeS9WaGZBSkVJTzRydUhRYVNML2FteHlTZUla?=
 =?utf-8?B?eEkyeHRid3NGZ1ZnTEtKV29lQjJiTWViSStTQU13Y2FEeldlN1U1R3dSUFg4?=
 =?utf-8?B?Sjl3ODNrbUlxVFVMa0dqK09FU1dNRXFpaG51dUJROXp6MUdJOS9OOUZwVllx?=
 =?utf-8?B?Z2xEK0RXeVRCOHFpL1ErVTBGUnpMeDBDWCtoMkV0YkhLMExjcW9hY0dsZmE1?=
 =?utf-8?B?bGh5WVh0SXB5dWR3NUpBVlR5dGt2S2lDeVJ4NElxaXFTZkpKTjdCcEJkVE1l?=
 =?utf-8?B?UkdMTjZrTjRaMzduclJRS1MrM1l5WkV6ZXdYOTlaTEh2K0p2bUtjdXp2eXox?=
 =?utf-8?B?OTVUUUJrdmM0TjBZWERQbkZOZWNqM3ZKRjZVd3g5RG5wY0d4TUcxVk10bDlQ?=
 =?utf-8?B?NlZSbi94bDdPUDlOMFJPVHgwbFBVQWl1a1oyWGZiZzFyN052RTRNeEtQT0Vo?=
 =?utf-8?B?cUh3TmdNNUtPV292K0tJaTFQa0lIRzltSFl2YXB3NlVmZ3I1V0x1MHZnaTNh?=
 =?utf-8?B?bkZDOHZXa1lNZTFvZ3FPQUtQNks3SHRyTEh2eHJYYS93dklOV0JyMVVUUHFs?=
 =?utf-8?B?T204cjRWdFZydmdqZEdLeVA5VEpFWXFOZ2V3Umx1dzJXTEJjSzFpWTJKUnZx?=
 =?utf-8?B?VUdEWnY3UU5PT2NYKzAzaEZYTkdzSlpkZjR2VDhhQ0hQK1hSb1lUMzNsRk0y?=
 =?utf-8?B?SmtKRE9qbHJyUWt2Y3hWMDlBdkF0S0ZXV0dzODZJbjV0VFVHMHVMWG5wdFlI?=
 =?utf-8?B?c1hmRE83SU51cDBBa1g4SktjUHFMdm5VVEg5MTlJYUFkV01vNGVxOEpuVWlO?=
 =?utf-8?B?Tk81T0VVQ1VVbzdnQ1hyeGhDWE1MWVRVcnJEWkZqTDFPb29ic21LRWpPSmxp?=
 =?utf-8?B?Qmpta2F6ZUM2VnZMV1pKNGZ1aDNabklheTMxTG9SNFBjSFhETWNZTHZmTmxm?=
 =?utf-8?B?UndKYnFBOVBDUElSNXFadGd6Y2xNdzN3MlROR2MwTEdpNjhpMDBKTGZ2R0JB?=
 =?utf-8?B?ODBDcWh0MzIvcTAzR2RlbDMxT1ZNd2JoYUpxTCt6ZTNXZDNXUzk0dXNVYXdu?=
 =?utf-8?B?a2ZvL281My9NTUR3VkdlMEI5eXlTQmgrWStVdTR6UDFxVVMyU1NzallyNFNx?=
 =?utf-8?Q?LEHiF6wB3IUTvmEM=3D?=
X-Exchange-RoutingPolicyChecked: Ng1CG9V9tkQ+1BF+HOYXIkWI5R+fmQcUC1r0fDNOgDWeL9FpKpFkxRD5/LpRyjWeRqP41TCS+pQuI4YR3HWI14+J7sSD6SGATzLuGDalkowQpPlT9k3r45gb7ApkVIOivfoZFemNFYvDXWXqH8sK92jUmazN2mwB11CrptNZeQnitt+OEmA6NqVqzwfk1we3Trxbfwz8xw7uXiVsOn30k8Ys4DZK7rcdUNmWzbzBY+YwZlow9tU81KHhnwk8adDdRFkUF8E36A7UzKTf2MFIxRYIcqnZV+mCwq9VFiz8O5SccLN9vcrmq1dwrMWQYgm2/FsznzD5VsPDjr3EQx4XHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c7b36d96-6b29-49b1-5583-08df650beeba
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:56:43.7539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ONU7jSJExtPtyCeZiQwrIHNei8cVNdeuxBbWLyCDc4AyqG5u27qox7+ORJEl1YkKolyxC4O4ug+PlDYijMBS5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB5961
X-OriginatorOrg: intel.com

On 21/12/2026 23:11, Sam Agazaryan wrote:
> When DAA re-adds a device that is already on the bus, as on a Hot-Join
> after a target reset, __i3c_master_add_i3c_dev_locked() frees the old
> descriptor's IBI resources with the bus maintenance lock held.
Hi Sam

Thanks for working on this. Rather than making the teardown safe, could
we avoid it altogether by keeping olddev?

The idea is to keep olddev and free newdev instead. SETNEWDA moves the
device back to its old address as it does now, and then newdev is
detached and freed. olddev's i3c_device, IBI info, workqueue, pool and
controller state are never touched. If SETNEWDA fails, olddev is
reattached at the DAA-assigned address instead.

This just a suggestion. It looks simpler, except for the
SETNEWDA-failure error path.

AI made a list of the trade-offs:

Pros:

1. It removes the cause rather than the symptoms. Nothing is freed or
   re-requested inside DAA: no ->free_ibi(), no destroy_workqueue(),
   no kfree(dev->ibi). So neither the pool use-after-free nor the
   destroy_workqueue() deadlock can happen on this path, and queued IBIs
   are delivered as they are today, rather than cancelled.

2. It gets rid of a whole class of dangling pointers. Replacing olddev
   means every reference to it has to be found and cleared first. Today
   that is HCI ibi_devs[], dw devs[].ibi_dev, cdns/svc/adi ibi.slots[],
   svc descs[] and tbq_slot, the HCI PIO in-progress slot, slot->dev in
   every pool slot (rewritten per IBI by HCI DMA too), and the hub's
   parent_desc. Missing any one is a use-after-free, which is what
   happened here. Keeping olddev leaves them all valid.

3. There is no i3cdev->desc swap, so nothing (a running IBI handler, a
   sysfs reader) can see the descriptor change underneath it.

4. The core change is small, and the only controller changes needed are
   for the SETNEWDA error path (see con 1). In
   __i3c_master_add_i3c_dev_locked(), the IBI save/free/re-request/
   re-enable block, the i3cdev->desc swap and its error-path cleanup
   all go away, replaced by a small helper that sends SETNEWDA, detaches
   newdev and sends ENEC again if IBIs were enabled (needed because, for
   example, HCI auto-DISECs a Target whose IBI it rejects while it is at
   the DAA-assigned address). Overall it removes more code than it adds.
   There is no new controller API, and no change to how slots are
   recycled or to the ->recycle_ibi_slot() contract, and no new IBI
   state that every IBI op has to check.

5. Address slot accounting gets simpler. At the moment, detaching olddev
   also frees its static address and init_dyn_addr slots, even though
   the new descriptor still uses the same boardinfo.

6. With a stable descriptor, we could later tell drivers that their
   device was reset (the FIXME in the existing code), or have
   controllers report PID/BCR/DCR during DAA (the TODO in
   mipi-i3c-hci cmd_v1.c) and skip the temporary descriptor.

Cons and risks:

1. If SETNEWDA fails, the device stays at the DAA-assigned address.
   Today that needs no reattach: newdev is already attached there and
   its IBIs are set up afresh. Keeping olddev means it has to be
   reattached at the new address while its IBIs are live, which most
   controllers do not expect:
     - HCI, svc and adi look OK.
     - dw reattach rewrites the DAT entry with SIR_REJECT, may move
       data->index without moving devs[].ibi_dev, and sir_rej_mask is
       still keyed on the old address, so IBIs would stop working.
     - cdns reattach only updates DEV_ID_RR0, so SIR_MAP keeps the old
       address and IBIs are NACKed.
     - The hub refuses: i3c_hub_reattach_i3c_dev() does
       WARN_ON_ONCE(data->parent_desc.ibi) and returns -EBUSY. However,
       AI found this is not reachable today: hub DAA runs on the parent
       bus, so a rejoining downstream device is added there and its
       olddev on the hub bus is never matched. If that changes, the
       check could be relaxed to allow updating just
       parent_desc.info.dyn_addr.
   If the core disables IBIs at controller level before the reattach
   and re-enables them afterwards, cdns is covered, and so is dw apart
   from moving devs[].ibi_dev along with data->index. The spec requires
   SETNEWDA for any Target that supports ENTDAA, so this path should be
   rare.

2. olddev keeps the device information read when it was first added. A
   device whose BCR or DCR changes is treated as broken: the original
   values are kept, with a warning, and the device and its driver have
   to live with that. That also keeps the controller's IBI setup, which
   is derived from BCR, consistent with what is stored. The other
   fields (MRL, MWL, max IBI payload length and so on) should not change
   either, since nothing in the kernel sends SETMRL or SETMWL.

3. Whatever controller state olddev had is carried over, instead of
   starting again from scratch.

4. Some things are no better than today, though no worse either:
     - Device-side state lost in the reset is not restored: event
       enables (which default to on), SETMRL, and anything the driver
       configured.
     - Drivers are not told about the reset.
     - Values drivers cache go stale if the address does change.
       mctp-i3c caches the address and uses it to compute PEC.
     - A second device with the same PID would get SETNEWDA to an
       address that may still be in use. The current code does the same.

Regards
Adrian
