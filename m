Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797022590;
	b=OpKs1sZHoOK5a32Z4G723wvaatxxj072tS0RXvESXNITS/JJgNzO4HcFkZswKWHmoECv
	 5HRWubgdBbNUHyITU81JwBxxbcDbmOYZZ5hRiigs8i6slK6NoiOy6IAq/zPF3im63otN9
	 QUENplcB3q5vlKkSHlmlxGBl34XVyuAwtQhyZOz6viYFBJ7VCs4XJ2oxDQ8vA527Fx81S
	 g+AllbRxjUV0U/MffYKJE5/oG2LWW/28Um98ZbgCFF79y7x3UvKg5UdqeFXVxwD//jwv9
	 +zsxc0ByL07NLBlu1vwmYF3bJDryIYkjH/MkT78X6jOdQv4e/fsLdWdkjE4BL609kjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022590;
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
	bh=ym7BpQBXVHPdAmA0XS6isgtubM5X2zk36oGKhSPOESg=;
	b=apdKw9wOkkPSSlnQRym07g/WNK+qegJl0w6aG3TqIWi7DKdVFyy3SYuEX1rXweH6mx2h
	 /TtO1OtQ8ZfAMDcC7sqsEF89nhy9i2k6ai60zlxdpAbaoii1XM1f8752Wv2/guXYVpazb
	 iYlmvqAicJX273c7zvioDv9aTlvlBHEASse+AJd6wwYLlQnKhixkC4bornZKBmy1/Fjhh
	 +KYb5t6T4S2h5xZtKYGSJI6ARDERk47W8MzUcVQjWXsRzvtyGwDUYaGspqBDpsQXwT17g
	 FNMm6wuWEqcRfsFlT8VpDwHf6qLpdfh4uEcc1Py577jE9pyChVKUhojkzPteXPMQ/pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXt7VtFx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D2E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXt7VtFx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797022590; x=1828558590;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ym7BpQBXVHPdAmA0XS6isgtubM5X2zk36oGKhSPOESg=;
  b=XXt7VtFxG1hclq0V1UBN+PdIJZBP8kKq76mYWIFTL8YaSlgwRQmRVK0t
   nqC4725WYc6b7Y8tvshgos/8obNELvcswvUqtuLNw0miCporSSg9sMfdG
   dMHUXG4TcBt0qztKYZxLkTcSB2Yk14/LCKn8mS1DEc+z69JSCJi6owCXd
   QPdObz77gKaGfLnI4qt1ln0pyCskW3X40F8Q8QikUmAJsSs2NwWkpJixI
   d6/KC/86tCNUTxplFPLpaW7HrbQPl2AZPzycWmCJAoC6XL5sL18uR9oeo
   cbX8QFndNjOolAIf3StecOyjyOnZY3YIf10OLt164LXjjWWYIOm6KQUL9
   g==;
X-CSE-ConnectionGUID: O29So0hnRoKFsiP+2K8qsw==
X-CSE-MsgGUID: H8f5Cq2JTPiW7UrxzFHz9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6069842"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6069842"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:56:29 -0800
X-CSE-ConnectionGUID: uPTaFu2CQQ2ffq9o8eZqVA==
X-CSE-MsgGUID: hyX4esf9RBCS2BYcv7Jzcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17680950"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:56:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:56:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:56:28 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.49)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:56:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IUznYylO+9hjEdR90XtVQ3921ffBbKmtsUGuaFkxFhICS3HNAxjb3JBXKachdWkMq6vByMmLXdo7iYI1auIJpONIsMzR2NXo1p3pgVTHm9mJqQQ9y3tRB8rNZiX2gQs2syy2FDoAhhexjZx12EVsXKAWtaRkNbMC59v1gBfWOpm4PyFVO30qFNfHKw1TykGO25AlZ8gAo5PLZag6wRhfxluUO2iLJmDYY0Tcf3PG1vAhCFYSGx1Cd+UGxLqfiDI9jycWg09lmqbpqfcPQZg0YX0diYMu9qTuhgEQU1yz8LY6ZvtMiCVSo3kPWwm8XhPb329sM8Nk9L8p1CViZy9mYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ym7BpQBXVHPdAmA0XS6isgtubM5X2zk36oGKhSPOESg=;
 b=T58Issa5XVyIH5SMkmncIU81aO3kRw1TjSTwEzrMcmUbKVfXc68mXtnz942oDokdXPH/3UTqAfyUasBbR5EjK+aXaV1jxmfHJhwjiZEq0ue6zYqDdJu/MYVb1hYzuIDfXLx+qIanYc30bBR7UIe8PaUP8wdwi3zgIyXLozp5JXoWaAV5P3FGOwS9Bsay8qi3ZXGmrUI3WDmaUkm8S4arEaZTicXIDbSxXTFYF3/4tLdsoymi+CPXtv4S+twB9IpI1e+xTHTlwt+GuJ80Q90C5UvU3BrEWXvAeGEJIQGnImhLxLF6Ao9/9KzChnguSFq/tSH6xiAOlAcKmdfZAApAFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY8PR11MB6962.namprd11.prod.outlook.com (2603:10b6:930:59::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 20:56:23 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:56:20 +0000
Date: Fri, 11 Dec 2026 12:56:18 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
	<dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
	<thomas.hellstrom@linux.intel.com>, <matthew.auld@intel.com>,
	<rodrigo.vivi@intel.com>, <himal.prasad.ghimiray@intel.com>,
	<honghuan@amd.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>
Subject: Re: [PATCH 4/4] drm/xe: Fix notifier_lock assert when unbinding a
 never bound userptr
Message-ID: <axxjcnQ+O1sCDweM@gsse-cloud1.jf.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
 <20261211032536.115470-5-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211032536.115470-5-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW4PR03CA0008.namprd03.prod.outlook.com
 (2603:10b6:303:8f::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY8PR11MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: 167a9262-273f-4be3-debf-08df57c93532
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|11063799006|4143699003|5023799004|261009223027099003|18002099003|22082099003|261021121427099003|56012099006|261021123027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: P5rWLwoHrlhhnU3uaWWaq1YtEN9v9rmpP1Z9lA6RnyvB1u5OCnZ4hWyTMK9VaGMAa6tOUygQCiARfDrhV22I/todAxVtu7CKPyl88/a2W0/zeM9IPrhFztiQVKEik2ndT11RpE49IkVb+olnji68tryJxvX2HmyMsuLD7w+dgevzY9tQBlYDgzXD5swMsavDErBMLwqCBdDtxGNsjj3PjplHIamJ0ybgmBhmdM0uyTmzFwJb6ZykCLXCXvaib8xrVyaZLqGOTLB96AQm+PdPJPqeZGfc2ECluVwAQ6og2S/IMwZmXW7oQx7i3EImVLFwF5zOorIwQaZuRGcDYQ5UyI2UplsrEAJpa/tBaFZV+7ew+JI6OaZLwd0qYkBxU9EHlI/l450Rdum9lnokrsF8XiywE7WW33II5B6H1Pk9l93aBcjKZxHL6GZiPKOapCL8MlgO+u7xCbWVSvsU4N60puL987HU+UaEDphjGNWFOKJYQm8GHcBAqaLaiJfisA5aAq6EdqqpPGbggKHI+Ub8WJAlcpDtCizkEnEa+CgFpe+SvqfFdhdLEZz8TYcKcIcd2Nh1Ek6uZyKjXwQGAIqozkarpZ6FsjoVwA5Fo0NM6FVW7OlIZxL9+/SoU8UlrC2lDL388S8GOdmkyLSb2Weaikns0186RYNunK3GfcT1yWg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(11063799006)(4143699003)(5023799004)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RxbCFZ3F3K66XQUpxCb82MM1qryBPI35HlJM2V1qSltOq0Kpoxb+LG0K9i8q?=
 =?us-ascii?Q?Bpi+7urXzemqtMIdTxd+x7kio53BpwN7HSpjsAOhx8lDSnCyQWjonCZp5ePA?=
 =?us-ascii?Q?OAPYbNsG7g24j81sLSAz0kObzL7hMvXdFZB+c6R968+M2pHAX0bOZg21U+Gd?=
 =?us-ascii?Q?3lASi8FKXu7GP6spCVX/y+uT6mgpHWytAV3VxPiyQyCgJF0rgkXukN99TO+k?=
 =?us-ascii?Q?goib9mJjO7feNDsi+hVKvFoR8TIoZFDw2y5X59GFXDIT583ymOSQfX5SndKF?=
 =?us-ascii?Q?ruhNbR07RwNOvSJR2ILaryqXv1sxWe3ysv/5QLoFmKw9D1uqQw9IP3/tXdMW?=
 =?us-ascii?Q?8/3Vv+Btse+++VdsP2vWQx3yYOgUH/YyS+ewAaSurH0zBN2OD0QHR+om7Si2?=
 =?us-ascii?Q?ZNBTmZE7o4c8/D2BqiqgvKc2fHfZm0yTMPal1tJwV+tq4UwMXJu84+R+ApvZ?=
 =?us-ascii?Q?itAEY2HZSJIFXZRykrFIiIg+b6wEGYkqUVTUIMVxUQNC18ysge+WcNvWUlMC?=
 =?us-ascii?Q?cn89rWjGj4ePB1nlFlHpwpQY40IrhXWik7Gm1mcedeyz03mgU5QVtKIhY9TJ?=
 =?us-ascii?Q?QBRDBd5FjetABaA8pjD8OgVsNswA4H7yPZPo/4Kjr/sVGgbhZp1SEbIc/Zbk?=
 =?us-ascii?Q?8BkQ2erbyU/QCEXx9aTmP8xXp8QUatsd4wLNdT1QDM0D0y6XNlNAnzw5J9mA?=
 =?us-ascii?Q?IkyMGiLnXAL8XQoDqUME9v55FRoQJAk5CyyZAtZ+jzTJ492ULMFgstcDFMSE?=
 =?us-ascii?Q?SDFBselJ8Ng0iOMwGGd7SqrozVt428B24rZN6950lmytAA+ceqpIYj6zuAFO?=
 =?us-ascii?Q?EFlB/8fMsm06HRk9mFNEtS+1RFmwmf1YfaKNRRVGUUA6jmroSfAOPhNqWNeY?=
 =?us-ascii?Q?DFc6yZx7dG0RkP90d2f6DZcpSAvMFmg0WumPTRpsK6Wd5IXZM0St99Tr01Ac?=
 =?us-ascii?Q?dDAffeGMY37Q1mpaYaEKGJfGhuXoAFK4N8gD3YitaeNtlUsV9D+2P3ahiy/2?=
 =?us-ascii?Q?bKQNok3sdkrZYRVf0r03wbJsDThLb+7dqkd4R/Hh2IPBGi8PTBdqqOGsqn4x?=
 =?us-ascii?Q?xTSYif4xUFPWRu6a9P40+FYgN3xMGTzinddWsLM6ugFJvqUV9CmeF/VAkRhh?=
 =?us-ascii?Q?KgeH6BUO7vMr8qNUz8SB8MgjusKdDDD6aMm6x3FtM2Om0G97Zm3Qj+06NAZM?=
 =?us-ascii?Q?i08EOWxPDgdiiP/e7yAhMMGph+i3YtPT7HG3cNynAmoLiXxacTVPzweVMHAz?=
 =?us-ascii?Q?E24UbeZ6DK058/H8AoQlHQwuQ8Esk2R3Rk/LlatLgNApSpe2oFmLJbe8woXG?=
 =?us-ascii?Q?1nZB4PKwzKHX1m3qAjRaAp5BeNI7Z9Q5rY+qkXIqyofDCBfE/FHshfqboD2D?=
 =?us-ascii?Q?YHz8VK3seewwtu4dTfVEc32pYC65JGaZZjZ3A8oWzm2s1PtMOsby4niQCB0r?=
 =?us-ascii?Q?QXDX0vsc67Ihgo5On1DIOPkH8K4a49ZQ7ZlooY8X7/sPqpXvVev2zo3qhjsf?=
 =?us-ascii?Q?BPNFq1TylcFBaxtWYcrjdraFzSAkujPwhPVESsOgR1IyeU+lh/7ZU5HyvR4o?=
 =?us-ascii?Q?D2C1SS6ShsUO4jHpZbl/h55O6JrfBkhlD8tLMyADD4v4Ax8xWqGr8aGCNCyu?=
 =?us-ascii?Q?GVl1ThPPu4Oh1Fod8xTispfsVHuZwdhLrIx1kxHY6v8s3QcoTLK4suK3gydV?=
 =?us-ascii?Q?kbGWqOeesw8T6DPmUGqESBHMdFyYQ8w26Od8kMCqcMf8M7Pb9tU69GV1N9tf?=
 =?us-ascii?Q?pGqgJcbdZPiROr59v7OHOBv8l8ntSBY=3D?=
X-Exchange-RoutingPolicyChecked: DeDbGOOwRCXePr6JADYEoYthy1de56pYZTHkKnUtU7QObo7TyXglnpbsfWTKjRBMet47SPqo7z+4vzPpTv1b/Eb3Sl3RlhvRIbMplI8mRyqr0c2+pSomSULWnTxADHqLdx34KRYT6v78GuVgR7fB6wrnzxHCkpunFKSB7SWXNX5UHMG/aBp0zT7RUwBz8V2Rux0yKm6M9gDh3O4XnyEMOc18hxGKv/UEXCGx6QZe97Gfmm/GLzW31ensbBecIm7ObCJeAHshKZxUequsLNCDXzmHs+adhiELlIYyRohJgVD60N5b0w9eqB6YUZK5cGQrQYKKCUN74ugPQrJNWKdm5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 167a9262-273f-4be3-debf-08df57c93532
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:56:20.4378
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P0GcKs8Dp3K0MrYaFfi+It0diC7DC4tjuLNV5+5dfem00EpMuaDn1c2VvrddGMBblaIG4sDxcRb1hbCj1NyDMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6962
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 11:25:36AM +0800, Baoli Zhang wrote:
> Syzkaller hit a lockdep assertion on a kernel with CONFIG_PROVE_LOCKING:
> 
>   WARNING: drivers/gpu/drm/xe/xe_pt.c:2570 at unbind_op_commit+0x5bc/0x6d0 drivers/gpu/drm/xe/xe_pt.c:2570 [xe], CPU#8: syz.3.6/2788
>   ...
>    op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2630 [xe]
>    xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2841 [xe]
>    ...
>    xe_vm_bind_ioctl+0x1e81/0x2440 drivers/gpu/drm/xe/xe_vm.c:4105 [xe]
> 
> unbind_op_prepare() skips a VMA that isn't bound on the tile, so for a
> userptr it doesn't set needs_svm_lock, and the svm notifier_lock may not
> be taken. But op_commit() calls unbind_op_commit() for the VMA anyway.
> tile_present is already zero there, so it goes on to remove the userptr
> from the invalidated list and asserts that the notifier_lock is held.
> This can happen, for example, when a userptr in a fault mode VM is
> bound without DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the
> GPU faults it in, in the same bind ioctl as an operation that does
> update the page tables.
> 
> Fix this by touching the userptr state only if the VMA was bound on one
> of the tiles being unbound, which is when unbind_op_prepare() asked for
> the lock. A userptr is only put on the invalidated list in non-fault
> mode, where it is always bound, and xe_userptr_destroy() removes it from
> that list anyway.
> 
> Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pt.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index 0e0bf428df0f7..b35c4901d77e0 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -2625,6 +2625,8 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
>  			     struct dma_fence **fences, int fence_count,
>  			     enum dma_resv_usage usage, u8 tile_mask)
>  {
> +	bool was_present = vma->tile_present & tile_mask;
> +
>  	xe_assert(vm->xe, !xe_vma_is_cpu_addr_mirror(vma));
>  
>  	vma_add_fences(vma, fences, fence_count, usage);
> @@ -2632,7 +2634,13 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
>  	vma->tile_present &= ~tile_mask;
>  	if (!vma->tile_present) {
>  		list_del_init(&vma->combined_links.rebind);
> -		if (xe_vma_is_userptr(vma)) {
> +		/*
> +		 * If the VMA wasn't bound on any of these tiles,
> +		 * unbind_op_prepare() skipped it and the svm notifier_lock may
> +		 * not be held. A userptr that isn't bound has nothing to
> +		 * remove here.
> +		 */
> +		if (was_present && xe_vma_is_userptr(vma)) {
>  			xe_svm_assert_held_read_or_inject_write(vm);
>  
>  			spin_lock(&vm->userptr.invalidated_lock);
> -- 
> 2.43.0
> 
