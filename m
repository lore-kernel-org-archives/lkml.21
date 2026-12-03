Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796331647;
	b=ULb2UJPWx4chWsiLpH/pO/tXkyZ7vAdg+HrMWtJ8P1goezqcVYa85daTc+0l+ShE0jI5
	 80XHE2gDSBMTKMUrPoFGQt2rBKf5OZ+QE88Zs5RFb+Ktf5aZ4PK+aboGVonb430vWMqoX
	 HSeVBC4bNeykC5uZGOnE8TBKTl2qPmTM0DZgi6cOlB7ANCNE1U//bGPmZo+0O2VGp+VCx
	 S1smY8JsPjf7M57u5gBz81Cj4aCS4P9gJ32IoKG5zQQ0g6XkrzCC/1+5wXu5beihDB1Ri
	 ItKcy/wjLdaVHc9x/pVSqofKBJcMA+jEuLowyFIifA0VaAl2Tm9h6DUA16G2sebEl4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331647;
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
	bh=VikIuwQDb7WsdHGP58SqOoeoBspt/ZkfQUz4RK2JC/M=;
	b=VOJc9sLxMlQopMVh/yLtQZiTZyCXo4sLxycOdfAGjKP6h2IyA7wvduvyEmQ6bmV9NuOU
	 tmkiuQxIEZ4lxsVmdnLHf9bRGjdPqX1abMh268qiHyY/YGk8ypxScHoHzRFO+p7zsJP7C
	 2DdITX9+4FW6Wjxnr0T4zzsAKVnHmpsLVi3C8zdsVu3em6NZhs1Gp5qJvlzFjUBxzSmWj
	 fnY49fGldbm+57m09koidfz9eH1b6qE9q2AbiQ8+EEAT+PzT3rv1IarIETrE3RvYP8HWq
	 BkE2itCJ4iC7DfbVfVusJmUcmB/VqYwQXCM0J4lBbciXFvWL07AaZoOmrIDyoDmH+yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVi9vPT5;
	arc=fail smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC59606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jVi9vPT5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331648; x=1827867648;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=VikIuwQDb7WsdHGP58SqOoeoBspt/ZkfQUz4RK2JC/M=;
  b=jVi9vPT59B0QMS245kYvlnLDXyIodn1q5n9LyTqPa543UY7Sx6E8AsyX
   7gcmcPwu+qN0RPdxXM2jcRRS/Wlla1ZJMFqZJhm+v5UWfEB39575ShCla
   vjeMbugwmvaYznL1RD59P3hJW3FNXiPHwZ+Y8/hNqOLtM2jz8aPBajC0Q
   9oypZ4OoGYPEjvVAzqdHITljCO/jk2/0Fz4SqDvr9bEi0K5n5qTlsh6Yj
   M+PCFEq1ns96KvnysaFrs0AORsplDf8vFaiOjBc6MTVNGf/OHSTbkE0yE
   JTGP0AHnEcFkZPtw3sgIjJTLMmu+yoJKU3xW0iOKfr6nV55R59vGRRKJ3
   Q==;
X-CSE-ConnectionGUID: TPldL2e9RL2yYg3Snm/o0w==
X-CSE-MsgGUID: p92Rjn3cQNmX9jtcmVCHQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5323759"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5323759"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:00:47 -0800
X-CSE-ConnectionGUID: i83QXd3IQpWza9Kqq63Zpw==
X-CSE-MsgGUID: PWEyo3BlRfW9r/FoHBwQMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13946924"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:00:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:00:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:00:45 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.58) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:00:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+A3DVUjPrhwe9PbbMaxIyC8JgE4Ciryxjh7PSksdMLP9UyPr+P9jk9wu7YW+sqm8FqA/6BRcsCKH+mkeXqirXXOfdl03IKRZH73Ff8OoWQnu09EEVCB++2RzGtMKhntIxhU+5OZ06nSGcX6DikoQavv4oonAl6PV8OFDxVxHuS1plB6MUWJVKnyHgVwQQ6to+y9T0vyZZoDsJSYkWHIW8cgpoTijjBY7d3jwmSHnzCjYPiJ6tGg6/qSiwxWzltMPuWoMJZa632Q5m8ccHWyN/VBIVEHyD7jK4yjmUGrbPAv8ajETLBRONgw27VGWTdBrmFFxbrn95q3Q8AlPCJP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EAGUB4B/OZySSSz2qr85/46XH3TM+QmdJre+46H2WZo=;
 b=ZvcQ8IPrnDiPa9wnpn9BG2jy3YYOK8Y8CiwGVY23+II3c+5xkis6Z5NF6zZ8F76UTAkRG4cGLuS5r1dajp+B5+RTODv262ScRxDipEEwu8X4TSQCMnTsKHypySB3VdGixBzjRvkqzMc4ZOcXiPlucVl71ZThpNpdPIG5ddQYrWaEYniuhrwKVGhoo6kur9iZbMCrcc7Pre4msjUkyHftrW7O6gYGSDI7L7P+/4utBiIMax5dfcH4CjhNvsl/7fdInJQMmgT/ULr5YzpLaatA0wpDt1y275y8VDcQauZQVfr6V6Kv1RlcOUkI6VSIk5/grq5oH9lbVDj9L8G0qQinbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by CH3PR11MB7275.namprd11.prod.outlook.com (2603:10b6:610:14c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:00:41 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:00:38 +0000
Date: Thu, 3 Dec 2026 13:00:36 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
	Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
	<arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	<linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
	<thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v6 07/35] drm/ttm/pool: Keep chunks self-aligned when
 resuming an interrupted restore
Message-ID: <axHYdPhldrBQ1Saz@nvishwa1-desk>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-8-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203202352.4153159-8-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR13CA0198.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::23) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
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
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|CH3PR11MB7275:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e301a9c-7e63-49aa-35e4-08df51807b74
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|18002099003|22082099003|261021123027099003|261022105027099003|10067099003|261102123227099003|56012099006|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: QmtNp8AsbqDQKl2V71Q3B8US/TdOjdk7PeJNaVwd8rbUj/7BoxxCBXddejhj6P580PAMUBlg9Z8+p22mJC439hnf2OOpt1GRR/ZfZyuAwjAgZN6zOGAkTEcJ37Lhk4sE0SA3aYC1NeITpWFv8GbJAxwTP9XuMELmLlgEQpVJSRBJ7HGV2/pFFF8vt0UmEN5CANG+rPFF2S4xTA32a3aPQ4V9A6FTuqKH64oeUkGTJCRh0BHeIboWgT137BrwAJt7JvPfT7Eezcby90YAj86iDXaToG5m6Hh9yDBvUVleqCdZrf6l7Dk+F++rysiysMJyDPccfH4p55wwh6+Dz4LJ3cG9N/oDIalzxxnk8BBoiT+YXZDYZfSvZd2ANqUASFy0jy2VCjLzAZ9hXgHFdk1p7gUaIT0urmfMTSr/9Ks/gJK83cuiB7vumEHjQRIOfsNOswQwWNkc/u4CXtMvMo9sv6+kcZFiKt8QUzh8gJFZMAlUhPfI99vy4+xuJIm/etC948Fs+mKANSzoNGV/IME7u94WmJfwl//jMhtk6N8d3u6dtlmrAvKHonQOn5j9Y06pZAEmfxDFkxOBcVubiUx50cD0Y/H9U9wkG8Fwqn7WyqjyDkyn2Srrpb/ehQnuhZwRRd1sramPDpbQIpuNyhAs9yAOE+pLMA0EcgQBFs5F8XU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW3PR11MB4684.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ZvP6DzGI0OKZpKMMlpXwj7Q//1jbC7lSdY8mR+Admt9p+qq9ULHaJJ1Nrx?=
 =?iso-8859-1?Q?RaVeyde6xQO+BAU1hV/Y54y0zJ7Hs4rH6O4JlQWfgk7nbRoKshr1UFK71p?=
 =?iso-8859-1?Q?aOr27LmIH5pfgwOlf6EI10aheIvskIvNFbtskajMWCjKBNIsoAMg1G2tZs?=
 =?iso-8859-1?Q?QRX8cst4w5/3QSH7z4mAoM7D0wSB/oCtHvqJ22dfMwQhQ+JBiR3/B7wra8?=
 =?iso-8859-1?Q?ZjewnWITXKREP1zIZ+pC0EVdzdqaDafCh11RxCeGy8/45OD7xiHJqJuc5h?=
 =?iso-8859-1?Q?XMQE9yxKW1n63evtpRC85/ESsRlUdypuJM62BZYPVFlz2L1zIu3HdwIhD8?=
 =?iso-8859-1?Q?aIVEeZyawHWOtPRlan5OjyF159WbV7SScE4XWpVTsmmVL/mEPjsP/P4zYS?=
 =?iso-8859-1?Q?gm/oPmbvtyFKh+ZLSQVFW79Hx+JwMID+fvvlSUokWVfqm/yzr9aEMs+Yxb?=
 =?iso-8859-1?Q?6vmPqJ+2unmWOnVPnMJBgFT49G1SSYSr9XgHpVslpFJuFERH7Wvv24Kxgq?=
 =?iso-8859-1?Q?ouMXSsjgd9xfL/ZBfDavTnAdP/GJfhmB7BMK8tt4ELhmS4GHakOp7X9nbi?=
 =?iso-8859-1?Q?OQij4ZWEsmttLR/lV0TOvfm3HxM9XWh0bJeC7TMc49SFBoOxDVMuHMXBQX?=
 =?iso-8859-1?Q?ERowCy5jw+v/Eu5PW0wJ8YG7XCGLwU1+KOmMPhdLSTaF4wAAOxUsKebF2L?=
 =?iso-8859-1?Q?J0nBe27Xyc2e3iIFWUg4/9vXnDPWkAbbm88u8zGJeDw6NKAL9PJvJc+HmJ?=
 =?iso-8859-1?Q?YZecS9LfNvAgT5M+65pqXUuW8YBYucNSnOPvS83jDs50+uGGwy+we2EYnF?=
 =?iso-8859-1?Q?2412Obx2zSBcKzAlTAWGkwSODqwOlGcji7ca9Af307j9pA7VWK6WP4gwzx?=
 =?iso-8859-1?Q?okcGDUinq43plJqKeiJK8bRZTIeyJZ1zIyh+th7IPkiLaoSl2zc/vlc5vU?=
 =?iso-8859-1?Q?qvfmemNNbKWtWCgrWEEuddgTzD480kvXxyHtTUfBc0nmJjYeqIxMV7a54+?=
 =?iso-8859-1?Q?VDuSUCTm8xOuAtNaPWItc7ZSQkKnFovcEVSAUuIzv02H2WxwaMjHlMq6DB?=
 =?iso-8859-1?Q?Fwci4yJgO9UDFWA4Zd9GjG7ca0nraAMnsclTC0/AvesPWOZEEUbi8l6F0S?=
 =?iso-8859-1?Q?uvhNxDfxXOGAostcMH/eoU7/0RMqlGXnlvGF6B/rI8/VSX8quyCIqIo9DC?=
 =?iso-8859-1?Q?lB9vgHOEZ3XmLbpVj6JFuXSaB9R/V6YzJfDp6k9KmjoQgZI9WMYzxYLCOP?=
 =?iso-8859-1?Q?oCVjlHCvUUl/VNa0oTlUgWc3suRg/0pFJbd23g0NcxQj6QZXJyzfA/JrGZ?=
 =?iso-8859-1?Q?1mQhvTdGQBzm5aF/jkXAfNni1LPWWd/cMbjANcua9Bd0agVcEGEWxyUS9i?=
 =?iso-8859-1?Q?TXKLEUCnYNiRHIeod/ARj73GkdcC4Mjt04QZ/8uwr+Rk3NIIxyTB1gJm1l?=
 =?iso-8859-1?Q?ECbd+d4snFSD34q4ZYzY6JmmNcj9nDDDw/ePXBirnUvdJiEhUAZJbnV5FD?=
 =?iso-8859-1?Q?sMkVUoJ1FMf2oielfwF4USNeGwqrPcNbUq3byL+Kb0E4H3RgUxSFCs8dZN?=
 =?iso-8859-1?Q?Q2jkzlzMJYfccJwFg0quAW3BBmLD24r/X42AvKcLgQMOCZl7GPobrAFc4/?=
 =?iso-8859-1?Q?t4wkGFVHoraZ8RN6jrvJrp7yM4fjhayfgEKxGRcY/lgF5vHLMM9iha+aWl?=
 =?iso-8859-1?Q?4oEE84rSXkWr4WQ+bNSOr+VUP5eZV+cJilXTBcmW/WLq0rAO2Ed/eF5nrK?=
 =?iso-8859-1?Q?kxlgirtPqXJGvI51wpbpqU9ahLMwm1NOjlRxYgEHP/S88jbhXG1kW98u9A?=
 =?iso-8859-1?Q?CXZdIXRmy/VFvmjAmSDXmsPlkaQ5S0yJZpzAiYBheKnTzIatwqZ7?=
X-Exchange-RoutingPolicyChecked: TuSjGcdmsKwsLtVuPSIElAMEp92oSHSioWa85I+gBDuM/oN/XTfDZmX6vIDyuvElcFvM4XU1szFHOixNb+JLI3K7iQEFPwOfoiq2mdVzffacrck1Df6YAvBJaf2Ag2lQ+Oj6cw/icSZlFmgsWe0HnYh39lTBc4/+LcM4Gzf1nzWn8rE6se9F4twg3SRh6NVRSe6X5aXYAOz3PFo51770lUzwkAHjNzs7P/VpGGtgaYEYqi00+gHW3GNJwrjpfvEcKgsKydMK6lTXVa9Y0lfhqIQQmFrYDYo8si1bTKSLqh/rmHc1Csk9MIMNMvCaBZj9d3ieWd4l8QCWNpWsUTEd2g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e301a9c-7e63-49aa-35e4-08df51807b74
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:00:38.0097
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZRaZRos66PVLIFTXx7Z6LIu4M6dCf6suOvA24m45RK0JHkO+JgcpPwINUSGytbh/nKfRqe24pPIXwuR7CBW+CkcbJwuIGWKYK7tnuIFqVnLfrWNTqzXfCebUUYPyunG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7275
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 12:23:24PM -0800, Matthew Brost wrote:
>__ttm_pool_alloc() fills a tt with a non-increasing order walk starting
>at MAX_PAGE_ORDER, so every order-k chunk lands at a 2^k-aligned offset
>in the tt. ttm_pool_restore_and_alloc() however may be interrupted
>(e.g. -EINTR from ttm_pool_restore_commit()) and later resume
>__ttm_pool_alloc() at a non-zero offset. The walk then restarts at
>MAX_PAGE_ORDER, bounded only by the number of remaining pages, and can
>place a large chunk at an unaligned offset (e.g. an order-9 chunk at
>offset 256 after an order-8 fallback).
>
>That is harmless today, but upcoming defragmentation support relies on
>chunks being self-aligned to borrow whole chunks from an old tt at the
>same offset. Cap the starting order by the alignment of the offset being
>resumed at, which keeps the invariant at negligible cost: at worst an
>interrupted restore misses a single larger order.
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>---
> drivers/gpu/drm/ttm/ttm_pool.c | 14 +++++++++++++-
> 1 file changed, 13 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index 4e146798848a..5c7fec62aa30 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -927,6 +927,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 		.page_caching = tt->caching,
> 		.allow_pools = true,
> 	};
>+	pgoff_t off = tt->num_pages - alloc->remaining_pages;
>+	unsigned int start_order = MAX_PAGE_ORDER;
> 	gfp_t gfp_flags = GFP_USER;
> 	pgoff_t caching_divide;
> 	int r;
>@@ -947,7 +949,17 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
>
> 	it.gfp_flags = gfp_flags;
>
>-	for (it.order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
>+	/*
>+	 * Keep chunks self-aligned (an order-k chunk at a 2^k-aligned offset):
>+	 * the order walk below is non-increasing, so that holds as long as it
>+	 * starts at an order @off is aligned to. @off is only non-zero when
>+	 * resuming an interrupted restore, which would otherwise restart at
>+	 * MAX_PAGE_ORDER and could place a large chunk at an unaligned offset.
>+	 */
>+	if (off)
>+		start_order = min_t(unsigned int, start_order, __ffs(off));
>+
>+	for (it.order = ttm_pool_alloc_find_order(start_order, alloc);
> 	     alloc->remaining_pages;
> 	     it.order = ttm_pool_alloc_find_order(it.order, alloc)) {
> 		/* Acquire a page (pool / system) for this order. */

LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>-- 
>2.34.1
>
