Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188022;
	b=CxyljOp1Zxho0W+ICm5Yszm7vw4H+w6bqK+YIJzpxaf30qG2ScJJMPh1A44+JRZPMoNr
	 UzrHkn+iij0vuX7c2KvLuGrsJ+0bWqzP7+R/Rj1bebY9gIKZFCqHGpC40TqZKQCxM2ZHv
	 feHKD//ZTIHHsO3I1cK+H4p5rwmXpjOQYRfnOE68hkGfPy1ak2QJs0IbAIhTAaO7JZ7oF
	 dwgHDVmSd6RFa6l0AjTl6URAHCscbjUL0RX2GRWdyVwDMh1mWDgqIvSrW5Wd1DK4xYiXf
	 Z1wIOGZprVi7uYLGJtAUbo1lhRsev2K1AtEe7Xla48/6oxNwCi9/lqjI6Gm1XEEdO1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188022;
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
	bh=xsdtIgF4Y+twpAqioiT5DfyWBy7M57+RLAEVek6S/TM=;
	b=g7yMVml7S+D+nNsHUh2SCDPu1NJCGl5JCt0fW9RDezGonANUAHtTvieRwv17/stvH93x
	 XYvHTj9lJUqDOCJm+qJAQxag31o4gmB7eO/1N33G0VupLhdiMisvFFX2kIDwq2YnQQ/vb
	 XCNdbddo4pgLKqxCBwiKtpgkVFB5qTlY1O5tfGYWtpZa+yjAnf6dfBXlstFaxHjp+xqpJ
	 d8E2hVPtSXxU+DcwbGjQTUchn7K1eAZxBzZlyfmP9rH6xuyCJRZe37QlszBhFAhOjMP00
	 R3wRVDJEcO7ZNWpwhzkXb9XbLdXGG8RD0DCJfjuA65yG+GOerPFbCxmrBj9GsBtSGxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L9k7o1Sl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1094606A322;
	Wed,  2 Dec 2026 05:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1094606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L9k7o1Sl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188022; x=1827724022;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xsdtIgF4Y+twpAqioiT5DfyWBy7M57+RLAEVek6S/TM=;
  b=L9k7o1SluWvKsiw+ZH0VfbbkTV6s3fvtA4LQy+sh9KNaZYB9pSCiSaRi
   ftVcEk6hZl2weS+o7Eor+5nB7y8m+mj16eS+swqqSEwBH66CcTw8G9n9k
   cZEWz8VhDKZe7jw0eaFkORJpLw7YyPYVIWn7O4vvM1hsAvCoWHWyZAnGJ
   cBBYWZthh0d/A0EYBJAMJ8O9fVPZeU/4Il1J8eDKSLXN9N72wDZuI5Q4R
   tHhjF8m7o16qlhmDD56Y5Cijw0h7OcEmy0XyMU+9AH07vWJNzP+dfeFO/
   Ey168QhtHcLBzc6icjFPgwpzVP0pgyG/4nE1WhWslInE8PVAAggaKHhNP
   Q==;
X-CSE-ConnectionGUID: Ub1zALU1SxWFCkYfxu2zVA==
X-CSE-MsgGUID: p7Nf6UuXSfWVmexX43Ghlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5164231"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5164231"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:01 -0800
X-CSE-ConnectionGUID: Ene1vPdhSFqHv8cnslpdew==
X-CSE-MsgGUID: ME1v7wtQQzWV3axfWV2OJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13417934"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:07:00 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.59) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sldvkH2bcxn8akzFULI7LgRTmhVFR42s4qkMdJzJzQ6e7bhnbJ7cVLzuMIl8lKYDkwd1QdtJHaUqtfqYvMBazorClxE8t0/lggttEbdsHhtTYCDb+M9PPxKmJQbVY4jtDULDk1HZhazaxvxacOGscAx6lWj6l9nXtf1qCY3/b6U5aEtPKHjF02Rfqo3MEmQ5y5CqPlCKISfE1xiFzujJ0ikeSH1CWVAuByWOioqPJylzRmzttI+UddMp48eccAXvYqigL/OzOWDcsL2RaobBvA4xkyJlDM7+BVIZ5bkptP+XUKRqaTo1KfMYNo3nZEd11PeomovK5W10MSbYCxJdtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xsdtIgF4Y+twpAqioiT5DfyWBy7M57+RLAEVek6S/TM=;
 b=ufia2kJuhxMaWu1E0ZxAt2I95h6ywb7D0dJol3ORGK+B7W2cgdN1veQqVaQvBeQgKyXXDiSpNyhkLZfmrNaKp334RiWopPBnF7i5vM951xPzYmLPmQuqo9B12+IClbh7/kb7tXqRKxGRW7eeor/AfWg/sJevMhLk+XtJqD/2IG/KkrwllM7vE352MBsU4RMOGPdAWpK73ynBqW8iRgs2XPlBSf3oV81KiY/n2RWqc4fOkxvOcmhbYmeX5ewH4tglAJlHFFOmaQIJyEfQT93t9K9mY0hVGuuI8DlU+wZA1ScgDt61xiIE2sZztb+9Ggu4xy/9wZFsuXDTDkvpQmlR7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:06:58 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:06:57 +0000
Message-ID: <9bf5ee61-b2f4-4557-883d-dfff7fa534e2@intel.com>
Date: Tue, 1 Dec 2026 21:06:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 15/19] fs/resctrl: Extend info/kernel_mode to configure
 the kernel mode
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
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
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <f2ad1989facce953f3ffe1b8687ae4fcf8629a26.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0313.namprd03.prod.outlook.com
 (2603:10b6:303:dd::18) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: d8579e1a-7390-4041-fe4c-08df50321705
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261022113327099003|261026140227099003|261009223027099003|5023799004|11063799006|4143699003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KTsBC1qxSkKnnh9pIQnupSdJ67thX2ccUIA2jvEuCH6WEirebq6mLEIzCgCDeGqZtbnAzvPk856yFHu4emdUOYzy43RXh6eD7F58o31BRL2gi5nYbdwi5ykKMElVGtvOgOSwBqyFQVJJBOIrAcTN22hGQRI6C75qt0jX/46IaUSABnzOQEVBceav6VDjpP2jiJ02GL37ZYNlNjPXIKKSyZuzM3tEf+iNXQ/fNMnDCMdaIAnKct0PNyh1YdSImGAcMV+46IrhXfdAOApIzAj/GiMZoaGMcbP6niY95Z8U+vyMVXf/NKFE26MEAmPi+ed5p+sn0G2i7V/8anGNMuY2ETZ1EwLrvPeiEGxPbkECxnr0L42WbBDxXfggjQRgpRvximvuhGbL1S6Z3eg6QTB77KhCLx+6bW+ZLbPE94Y5gydZPT4Y+HG3QeQg8qx8nZDdhxx3dBtVw/PRaeToc/KGnG7NvTG9l0VGJ7bHrD6Frn7eLMtYSNMYLDfsc2gYQ9l4hwHnbVLRlvm+GOjzEIeoZ7Bbxe4ma80V146ZI7llbDWbwgld1ejf9tVQnXpIicE+4OOUpXPzUSLr/7RNrktGnHqcA/ZS0ULxAypIyQkE8hHkk+rrOUwls+l4SOfH/SjrlMLwHucYS5U08i25nmL12L/vr6Ib7/OTY45BhFij0ZM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmRlQjFMeEV1VXcxRlN5R081NWNRQ2JQN3lkbjRybWdFYXF3L05TZ2hQejNz?=
 =?utf-8?B?cVJyeDRCNDFzQmNUVE9LV0RFL05naml0aDVXSjgxQmJJU3dpSEo2U3Uxd1d5?=
 =?utf-8?B?VjQ4a25pby9RZ2RmNXIrTFVqdmJkSHlGR3hxOTQySVJnMVljZ0xNZ2VSYXEr?=
 =?utf-8?B?eFVvcmRIZlVmZ3FFeEVxQjdEbXdWU1ZYd1dkSGozWHdDeVQ5TTFyVEVyeTBK?=
 =?utf-8?B?dDQzcndoSXIyK0FUVTBzdUZtY0daZ2tqeWw4NmIwTC9QRU9PYnBJaXI3T0M0?=
 =?utf-8?B?WUM1UDBTUnRkVzNXQ3EvdVJ6VVoyYVB3Z28wdjhaVEJURDFOUW5KR2pCeS9h?=
 =?utf-8?B?Ukg3QnY4b2pFb0pnOHRiRG5hRDlFNW42T2pkQUhkOFBaOFJUMFhscTNGUlZH?=
 =?utf-8?B?RW90V1lRbnR6S1ZEMGpQT0g2V2JGTzFybk1YRWFQcHVYYWpaYzhWR3ZNUzJW?=
 =?utf-8?B?VXovZFFJMWpud2tKRmdMWTUxeWM3ZS9nMlUxT0MxOUhSdmUrNFV2bDFUVmVz?=
 =?utf-8?B?Y29WMjlnZmRwSTRoZlNxZ2RUaWFhNlFuU1lrRVR0NTY1eUlyVHZDeHRiaE5E?=
 =?utf-8?B?eVJwekRiYW9BNXdQSUtpYXJvd0NlVnUzOEMvRVhkTXQ4dW9SUXYvd3IxOUYz?=
 =?utf-8?B?eXhkT0RpNkJtVU1DbTlOWTNuM2R2VmJXdGRySklENEFyaTA5SkZjcFAreTdl?=
 =?utf-8?B?NU8rSTFneFM2djVaNkZWa28xejV5SzlkRUx1UzlZY0JQTDZmdklZVG00c1NT?=
 =?utf-8?B?VGptMWw0SU9aZEVUbWtJQVJSU05ub1piMzUzaHFWMWxYMmYvdVl1bXlGZ3A3?=
 =?utf-8?B?bWEybFh5NTRxdU53MDFjUElmclBXL2NqYmRVYm5VN2NlaXVWRWJ6MEFVbUk3?=
 =?utf-8?B?c1ZqRTU3RXBFRXJER1lrdlJiRjRab0tBMjFwL3hWQm03Sy8wRE9vaXpRWThR?=
 =?utf-8?B?Um90S1gyUlYwZEVBUjF5d01KeitVSnBWRUp1N3RabTF0T3dPcWFBc3FrUGhq?=
 =?utf-8?B?QzRHMm84VE1VaFFyOGwwd2hUeWVMUFZ2aEdyYURhenZWOFQxTDd1RW93d1Ev?=
 =?utf-8?B?VW8xOUtsVEFnVzRzZTV3eERKTmhZTDJlN1RDMlpCOS82N1VzSEx2QkpFb1U3?=
 =?utf-8?B?M0czSEZrVmJRTGhuZnNNdEM2Um5MV0FjZ25tWExiQ25vdVBIZ0RhQmRiaG41?=
 =?utf-8?B?N3N6SlUxbm1lOWpaQkxJY0h4c0hCQVBiMk41M1QzS1hQQ2gwVGY1ZjB2eXhs?=
 =?utf-8?B?TFBiczRKaER3alVzZVVUU1M4TnJVa0RPSW0zZkdYRHR3dWU4OS82NXVtdmYy?=
 =?utf-8?B?bzVDTUt0Y1lySUhKeEd6WFJWbWF0N2RlYVJoQkViTGF4TnFqK1IvZm9kS2Zq?=
 =?utf-8?B?NUN2SUNWTUMwVUluMXB1M1N5eVhMVmJIaWxJM1A5UGJQSXFyUXBmVGo1YW8w?=
 =?utf-8?B?WXJZa1dLUmRhUTF5dVNtN0s4MVdpVEljV05GWVBiZVhldVhkSUczMW1sSGpp?=
 =?utf-8?B?OHJHVHNQZWhOR1lOVVFqZWdqVkIxSk13WE9teW5WRnhMQ1U5UzczRGd3OVcx?=
 =?utf-8?B?M3FPS3g2dHlvWFBEMEovTUFmRGh4ZEhKV2dDK3lRNTRENHNJMTR6Sm1iR29P?=
 =?utf-8?B?RWJEWHd6R0d0THRPR3lENXNJcEJmbnhoOW4xQzlyaUtrbTFoQTFBTkxEYURm?=
 =?utf-8?B?djFNQ2h2VjNKSnlyRlhNR0NHbE5ubHdmNHVuc1orYjVESEJpVzFsWFBnUTVL?=
 =?utf-8?B?c1ovNGFwZjJXQkZOb09hTVZiaTBWTkdQMGFVa3dPUjVpdXp5S2o1SE4rNzVI?=
 =?utf-8?B?Q1JWeDNOTlEwNjNmeVUweXdEWjgzbCtiNnhqNlRONjlUSG9jVy9FS0lBdzl3?=
 =?utf-8?B?RWl2eEFtZnNEcmV4WEd1dnRXcXFFM3czd2RncUc5emVCQjFNZzZyYnFjenhZ?=
 =?utf-8?B?TzFxQjV2aG1kdEh5SmNJZUZoRDVMWmtDRE5zUXk4UWhXSXB2WVk1c1oxNk54?=
 =?utf-8?B?Y0tTZ3dTWXZ2V0dZQmtySkExaFRhYkhxNWxaYkthWWxkN09zZG5vNW0zcHNt?=
 =?utf-8?B?YXBMZXFpaXZBQ25jM3JBQnNxeWtBbWxYYjNzOFBhUkJ1ZjZxY3lyL1dIeUNl?=
 =?utf-8?B?WGZLRWhzRm5UWVZJWUpYZDF5OUY0aUk4MDYyMzRGMkhXVFpoOVVha3NqaENF?=
 =?utf-8?B?R3BESGdaRkg3eFR2ZlJMeG1zQzIyVHdaaEhYMDdSMkhVeGxDWFVXODkxODB1?=
 =?utf-8?B?aVVJVEpYV2RydkZTUFhLQUtubFE4ZUpFd1FaSHFmeU5SeGJ2NGNDS0o2OGhK?=
 =?utf-8?B?VHd1WXlPc2gxdGhPZ3ZVajVsNTA0LzAxVC80QzNTdEs1QlI0dVQwK0w5bDB0?=
 =?utf-8?Q?faXG9jUIfy+ZJZsU=3D?=
X-Exchange-RoutingPolicyChecked: aDFiB9821IIV/dS6S0dcooJl2ahjhM8/ibPx6wmu86YX7apV3Ps/mr33QiYTnrx4P78qCMTnr6g2Ibbkl7kPSSGabKpV9vr73vrTsWsiHoH0/rvARPlZR1fp5pdBr445JHkmFdZyoL1Y5NLU7o9IHf11fQJMNcv39+pOaNChfUnWAiJv4qWrak4FmyrM+28wemqSmeUOyheaMvSC1qy6wvcdkh7uYUGlv0OtFPwvG+KgBrDMvSy0X7R7mPhDC5m5kmANMkQvUbalT3IqpTE7NZCnMuGXWx96JJXZYW3HeyA7u19QTNPAZq8+T/gUKpIcmmXD2a5u0ymuZjVgJcxIRA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d8579e1a-7390-4041-fe4c-08df50321705
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:06:57.6310
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UJqVK08e6uMS7bCaC8GwnXsPoA/QLh/hyQNjKlOOmiMtFOLWytFlMK/0l79GQ0V5+qEvzN9i6tucFN6+nXXuvcT0XjTI4CW09ZoaQVrpk9Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> Kernel mode support allows the CPU's CLOSID and/or RMID associations to
> change during the transition from user mode to kernel mode. The resctrl

The first sentence is a repetative copy&paste.

> file info/kernel_mode lists the current kernel mode configuration.
> 
> Extend info/kernel_mode with write support so user space can configure the
> active kernel mode. Validate kernel mode configuration before activation.
> Restrict backing groups to shareable mode so the kernel can use the group's
> CLOSID and/or RMID, which are shared with the group's tasks.

The "mode" of a resource group is only applicable to control groups. Is the
restriction still required if user provides "ctrl=inherit"?

> 
> Document the interface in Documentation/filesystems/resctrl.rst.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

> ---
>  Documentation/filesystems/resctrl.rst |  40 ++++
>  fs/resctrl/rdtgroup.c                 | 274 +++++++++++++++++++++++++-
>  2 files changed, 313 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index e57361dd342e..1a1877222624 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -608,6 +608,46 @@ The top level of the "info" directory contains the following file(s):
>  		[inherit_user]
>  		global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>  
> +	Writes use the same line format as reads, without square brackets and
> +	with a trailing newline. Errors are reported in "info/last_cmd_status".
> +
> +	"inherit_user":
> +		Written without parameters.
> +
> +	"global_enable_per_cpu":
> +		"ctrl=", "mon=", and "group=" are optional.
> +
> +		An omitted "ctrl=", "mon=" and "group=" keeps the default values.

If "global_enable_per_cpu" is active with something that is not a typical default, for
example, "ctrl=inherit" and user writes "global_enable_per_cpu" without any parameters, 
what is the new configuration?

> +
> +		If "mon=inherit", or monitoring is unsupported, "group=" must
> +		reference a CTRL_MON group.
> +
> +		The "ctrl=inherit" together with "mon=inherit" is rejected.
> +
> +		A MON group requires "mon=assign".
> +
> +		"group=" must be the last parameter. The group must be in shareable mode.
> +
> +		Selecting a new kernel mode, parameter, or group replaces the active
> +		mode and updates "kmode_cpus" to include all online CPUs.
> +
> +		Empty values are rejected.
> +
> +		Example::
> +
> +			# mkdir ctrl1
> +			# echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
> +				> info/kernel_mode
> +
> +			# cat info/kernel_mode
> +			inherit_user
> +			[global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//]
> +
> +			# echo "inherit_user" > info/kernel_mode
> +			# cat info/kernel_mode
> +			[inherit_user]
> +			global_enable_per_cpu:ctrl=assign;mon=assign;group=//
> +
>  Resource alloc and monitor groups
>  =================================
>  
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 97d99406de00..872755532fb4 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1201,6 +1201,277 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
>  	resctrl_kmode.mon = KMODE_ASSIGN;
>  }
>  
> +/* Program @rdtgrp on every online CPU and show its kmode_cpus files. */

"show its kmode_cpus files" does not match code.

> +static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
> +					   enum resctrl_kernel_mode mode,
> +					   enum kmode_state ctrl,
> +					   enum kmode_state mon)

This signature does not look symmetrical to rdtgroup_kmode_global_deactivate().
rdtgroup_kmode_global_activate() and rdtgroup_kmode_global_deactivate() both
have "global" in their name since they only apply to the RESCTRL_GLOBAL_ENABLE_PER_CPU
mode. rdtgroup_kmode_global_deactivate() emphasises this by hardcoding
RESCTRL_GLOBAL_ENABLE_PER_CPU within. rdtgroup_kmode_global_activate() is
only ever called with mode=RESCTRL_GLOBAL_ENABLE_PER_CPU so that parameter does
not seem necessary and it could instead hardcode the expectation just like
rdtgroup_kmode_global_deactivate():

	resctrl_kmode.active = RESCTRL_GLOBAL_ENABLE_PER_CPU;


> +{
> +	resctrl_kmode.active = mode;
> +	resctrl_kmode.ctrl = ctrl;
> +	resctrl_kmode.mon = mon;
> +	resctrl_kmode.rdtgrp = rdtgrp;
> +
> +	cpumask_copy(&rdtgrp->kmode_cpu_mask, cpu_online_mask);
> +	resctrl_configure_kmode_global(&rdtgrp->kmode_cpu_mask, rdtgrp, true);
> +}
> +
> +static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)
> +{
> +	if (!strcmp(val, "assign")) {
> +		*state = KMODE_ASSIGN;
> +		return 0;
> +	}
> +	if (!strcmp(val, "inherit")) {
> +		*state = KMODE_INHERIT;
> +		return 0;
> +	}
> +	return -EINVAL;
> +}
> +
> +/*
> + * group is "<CTRL_MON>/" or "<CTRL_MON>/<MON>/". The MON component is
> + * optional: mon=inherit and systems without monitoring do not require it.
> + * An empty name selects the default CTRL_MON group. Names are not trimmed;
> + * "/" cannot appear in a resource group name.

I am not sure what to make of above comments.

> + */
> +static int resctrl_kmode_parse_group(char *group, struct rdtgroup **rdtgrp)
> +{
> +	struct rdtgroup *rdtg, *parent = &rdtgroup_default;
> +	char *mon = NULL, *slash;
> +	size_t len;
> +
> +	len = strlen(group);
> +	if (!len || group[len - 1] != '/') {
> +		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
> +		return -EINVAL;
> +	}
> +	group[len - 1] = '\0';
> +
> +	slash = strchr(group, '/');
> +	if (slash) {
> +		*slash = '\0';
> +		mon = slash + 1;

This still just open codes strsep() ?

> +		if (strchr(mon, '/')) {
> +			rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (group[0] != '\0') {
> +		parent = NULL;
> +		list_for_each_entry(rdtg, &rdt_all_groups, rdtgroup_list) {
> +			if (!strcmp(rdt_kn_name(rdtg->kn), group)) {
> +				parent = rdtg;
> +				break;
> +			}
> +		}
> +	}
> +	if (!parent)
> +		goto not_found;
> +
> +	if (!mon || mon[0] == '\0') {
> +		*rdtgrp = parent;
> +		return 0;
> +	}
> +
> +	list_for_each_entry(rdtg, &parent->mon.crdtgrp_list, mon.crdtgrp_list) {
> +		if (!strcmp(rdt_kn_name(rdtg->kn), mon)) {
> +			*rdtgrp = rdtg;
> +			return 0;
> +		}
> +	}
> +
> +not_found:
> +	rdt_last_cmd_puts("Group not found\n");
> +	return -EINVAL;
> +}
> +
> +static int resctrl_kmode_parse_parameters(char *params, enum kmode_state *ctrl,
> +					  enum kmode_state *mon,
> +					  struct rdtgroup **rdtgrp)
> +{
> +	char *key, *tok;
> +
> +	while ((tok = strsep(&params, ";"))) {
> +		key = strsep(&tok, "=");
> +		if (!tok) {
> +			if (strim(key)[0] == '\0')
> +				continue;
> +			rdt_last_cmd_puts("Missing '=' in kernel mode parameter\n");
> +			return -EINVAL;
> +		}
> +		key = strim(key);
> +		if (key[0] == '\0') {

Doesn't this just duplicate the trim and empty check based on whether a "=" is
present or not?

> +			rdt_last_cmd_puts("Empty kernel mode parameters\n");
> +			return -EINVAL;
> +		}
> +
> +		/*
> +		 * group= is the last parameter and may contain ';'.
> +		 * Restore it if stripped.
> +		 */
> +		if (!strcmp(key, "group") && params)
> +			params[-1] = ';';

This may be safe but is unexpected and relies on a subtle detail of strsep().
Splitting a token and then undoing the split is harder to follow than not
splitting it in the first place.

Could this perhaps be simplified with something like:
	while (params) {
		params = skip_spaces(params);
		if (str_has_prefix(params, "group=")) {
			tok = params;
			params = NULL;
		} else {
			tok = strsep(&params, ";");
		}
		...


> +
> +		tok = strim(tok);

(sashiko report)

> +		if (tok[0] == '\0') {
> +			rdt_last_cmd_puts("Empty kernel mode parameters\n");
> +			return -EINVAL;
> +		}
> +
> +		if (!strcmp(key, "group"))
> +			return resctrl_kmode_parse_group(tok, rdtgrp);
> +
> +		if (!strcmp(key, "ctrl")) {
> +			if (!resctrl_arch_alloc_capable()) {
> +				rdt_last_cmd_puts("ctrl= is not supported\n");
> +				return -EINVAL;
> +			}
> +			if (resctrl_kmode_parse_state(tok, ctrl)) {
> +				rdt_last_cmd_puts("Invalid ctrl= parameter\n");
> +				return -EINVAL;
> +			}
> +		} else if (!strcmp(key, "mon")) {
> +			if (!resctrl_arch_mon_capable()) {
> +				rdt_last_cmd_puts("mon= is not supported\n");
> +				return -EINVAL;
> +			}
> +			if (resctrl_kmode_parse_state(tok, mon)) {
> +				rdt_last_cmd_puts("Invalid mon= parameter\n");
> +				return -EINVAL;
> +			}
> +		} else {
> +			rdt_last_cmd_puts("Unsupported kernel mode parameter\n");
> +			return -EINVAL;
> +		}
> +	}
> +	return 0;
> +}
> +
> +static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
> +					 enum kmode_state ctrl,
> +					 enum kmode_state mon)
> +{
> +	if (ctrl == KMODE_ASSIGN && !resctrl_arch_alloc_capable()) {
> +		rdt_last_cmd_puts("ctrl=assign is not supported\n");
> +		return -EINVAL;
> +	}
> +	if (mon == KMODE_ASSIGN && !resctrl_arch_mon_capable()) {
> +		rdt_last_cmd_puts("mon=assign is not supported\n");
> +		return -EINVAL;
> +	}
> +	if (mon == KMODE_INHERIT && rdtgrp->type == RDTMON_GROUP) {
> +		rdt_last_cmd_puts("A monitor group requires mon=assign parameter\n");
> +		return -EINVAL;
> +	}
> +	if (rdtgrp->mode != RDT_MODE_SHAREABLE) {
> +		rdt_last_cmd_puts("The group is not in shareable mode\n");
> +		return -EINVAL;
> +	}
> +	if (rdtgrp->type == RDTMON_GROUP &&
> +	    rdtgrp->mon.parent->mode != RDT_MODE_SHAREABLE) {
> +		rdt_last_cmd_puts("The parent group is not in shareable mode\n");
> +		return -EINVAL;
> +	}
> +	if (ctrl == KMODE_INHERIT && mon == KMODE_INHERIT) {

Would this handle scenario where user provides "ctrl=inherit" on a system that
does not support monitoring? I think there needs to be a requirement like:
	"At least one of the supported "ctrl=" and "mon=" must be "assign"."

> +		rdt_last_cmd_puts("ctrl=inherit and mon=inherit is not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * resctrl_kernel_mode_write() - Set the active kernel mode
> + * @of:		kernfs open file
> + * @buf:	Kernel mode line written by user space
> + * @nbytes:	length of @buf
> + * @off:	unused
> + *
> + * Return: @nbytes on success, negative errno on error.
> + */
> +static ssize_t resctrl_kernel_mode_write(struct kernfs_open_file *of,
> +					 char *buf, size_t nbytes, loff_t off)
> +{
> +	enum resctrl_kernel_mode mode;
> +	enum kmode_state ctrl, mon;
> +	char *mode_str, *params;
> +	struct rdtgroup *rdtgrp;
> +	int ret = 0;
> +
> +	if (!info_kn_lock(of->kn))
> +		return -ENOENT;
> +
> +	rdt_last_cmd_clear();
> +
> +	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
> +		rdt_last_cmd_puts("kernel_mode: Invalid input\n");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +	buf[nbytes - 1] = '\0';
> +
> +	mode_str = strsep(&buf, ":");
> +	mode_str = strim(mode_str);
> +	params = buf;
> +
> +	for (mode = 0; mode < RESCTRL_NUM_KERNEL_MODES; mode++) {
> +		if (!strcmp(mode_str, resctrl_kmode_str[mode]))
> +			break;
> +	}
> +	if (mode == RESCTRL_NUM_KERNEL_MODES) {
> +		rdt_last_cmd_puts("Unknown kernel mode\n");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +	if (!test_bit(mode, resctrl_kmode.supported)) {
> +		rdt_last_cmd_puts("Kernel mode not available\n");
> +		ret = -EINVAL;

Should this perhaps be -EOPNOTSUPP?

> +		goto out_unlock;
> +	}
> +
> +	if (mode == RESCTRL_INHERIT_USER) {
> +		/* "inherit_user" does not support parameters */
> +		if (params && strim(params)[0] != '\0') {
> +			rdt_last_cmd_puts("Unsupported parameter\n");
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
> +		if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
> +			rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
> +		goto out_unlock;
> +	}
> +
> +	/* Initialize the default values */
> +	ctrl = resctrl_arch_alloc_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
> +	mon = resctrl_arch_mon_capable() ? KMODE_ASSIGN : KMODE_INHERIT;

This does not look right. Why should ctrl and mon have a default when it is
not relevant at all? This looks to be done to appease some parser quirks. Could
this be simplified by, for example, ctrl be set to NULL if system is not
capable of allocation, mon be set to NULL if system is not capable of monitoring?

In this flow resctrl_kmode_global_validate() needs to repeat system capability
checks since this fakes a user provided value. This can be avoided by just setting
the pointer to NULL for the features not supported by the system, no?

Something would still need to tell the arch not to apply a configuration for
an unsupported feature so perhaps resctrl_configure_kmode_global() should instead call:

resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
				    resctrl_arch_alloc_capable() &&
				    resctrl_kmode.ctrl == KMODE_ASSIGN,
				    rdtgrp->mon.rmid,
				    resctrl_arch_mon_capable() &&
				    resctrl_kmode.mon == KMODE_ASSIGN,
				    enable);


> +	rdtgrp = &rdtgroup_default;
> +
> +	if (params) {
> +		ret = resctrl_kmode_parse_parameters(params, &ctrl, &mon, &rdtgrp);
> +		if (ret)
> +			goto out_unlock;
> +	}
> +
> +	ret = resctrl_kmode_global_validate(rdtgrp, ctrl, mon);
> +	if (ret)
> +		goto out_unlock;
> +
> +	if (resctrl_kmode.active == mode && resctrl_kmode.rdtgrp == rdtgrp &&
> +	    resctrl_kmode.ctrl == ctrl && resctrl_kmode.mon == mon)
> +		goto out_unlock;
> +
> +	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
> +		rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
> +
> +	rdtgroup_kmode_global_activate(rdtgrp, mode, ctrl, mon);
> +
> +out_unlock:
> +	info_kn_unlock(of->kn);
> +	return ret ?: nbytes;
> +}
> +
>  void *rdt_kn_parent_priv(struct kernfs_node *kn)
>  {
>  	/*
> @@ -2188,9 +2459,10 @@ static struct rftype res_common_files[] = {
>  	},
>  	{
>  		.name		= "kernel_mode",
> -		.mode		= 0444,
> +		.mode		= 0644,
>  		.kf_ops		= &rdtgroup_kf_single_ops,
>  		.seq_show	= resctrl_kernel_mode_show,
> +		.write		= resctrl_kernel_mode_write,
>  		.fflags		= RFTYPE_TOP_INFO,
>  	},
>  	{

Reinette
