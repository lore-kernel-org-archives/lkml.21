Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632931;
	b=Z/kUxqrh9vZTkenjRo61iRxaiK7zEF2sfhqPIVjd0bRKuiR8ArcVP1T/hcQDyVEknVXK
	 PTflHci6dGnvyMzqow1PB/SyoldqO/OuLrWjymkOsTJXEwyhYA+EtBEczlvR2YD/gku8d
	 ZpKl0CqzWtNp1nsVFYAuJWm/kzjr7hv8cb0jR9c6iDDxwUstA+QUSUgtzE+VLIpYs+opJ
	 6tNeZhOpHFO+BBF40apx7TUVoed6lwqcXTQfAXmh3gf1LG2Y55Y9Ae8ib/T8BQ+qKyWB/
	 pNNAZC8uCPqzT6IxNOyAKkl++hACx0Zbh1aPtdpdmGzdvoAZh0Tue+f9cKrI+3odkQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632931;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=tWFEnF1awbFI9YftJmWdipPStbqvjM23/ja8zvvrvZY=;
	b=VzsEuPRscF1deYxTCR4P64UcJE5vEX3tmuMQ6jEYqADoHuq2krAes0iUnUd/5c0um+7u
	 ZFds6lxyeIWc13wXHBzIyQafOYk+tAYlxSlTTZLiEw4eOMh3UTdmbnN3evukmJLZ/W6Am
	 SpXCReCn2XejhN/swzMbxSCZFlQjQBg0hjV9pqUOG81NXyvQErMNOo9db0CIRHSqZsDjx
	 UQKAmQKq9hGf1/a2Peq2vWv/tUS0s+fSUlgU3WUUrcLJBE5ccNJuQbdBBAce6OF699Wjk
	 QpzrdpPwbrh7gZU/zaTEHWAL3mUPyM4RlbqRd9uA6x6JwsTcOHBMoj3OwaGeSpfNTfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2nsHLWi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7814606A31D;
	Mon,  7 Dec 2026 08:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7814606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2nsHLWi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796632931; x=1828168931;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=SjnPqsDZH6l80br1bJTQHRTleBov40FYlrESD+pcmRA=;
  b=Y2nsHLWiLe9JXP/eS6mqmpsW1FCPQ0KQOfpVB90/m5OaloqWOUW/5SlA
   ZBg/51o4KY4GxmgJdlMEHiqoNVGiWP1L2EeI2WqTKRFB2JkJVbzm1DOwu
   RVP3dhJce9BKEQ1FGJg4uWrTYBKgG6PyiI8pCXTlIQdxgMPhh1+VVGud6
   oehZus7ci+DmTkBAR+o8uwcnX/CUrrP+OnvWcO/Mk3Y+l4iqCEklqWQz/
   ojtEql6sA3pPWLild2HLGLchhcPXTKzNZPh7e34nkW9HLveDaKsk/NQ6V
   ZYq36wkCjpe67aM3O9LUYFm07UBut9+gyJpg10BIr+TQOec5G7BmvNIyn
   g==;
X-CSE-ConnectionGUID: VsIuRQc8QR6e+4r3WJC/vw==
X-CSE-MsgGUID: sIQle+W/Sau0V1CQjMEqOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="166375"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="166375"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:42:10 -0800
X-CSE-ConnectionGUID: PwjahuymQUSgeFTi2Dyz5A==
X-CSE-MsgGUID: gvfTymsgRCaY5HKBo9c9nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14988705"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:42:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:42:09 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 00:42:09 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.32) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:42:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nv+838hcpVN527i7qLzBosBsSO/stGgS9TLFklEAc6qmaXm4+RqWQ3wrJlPnelYxG7DArgbuNG3VzOpt7E7q9BI9IVBOaTc4PJ8DkIcBzcEat+ddktzSrp+ob0QKk3iFzDOKiGmiFjuXAJyP5wyX/93OR3ZqpvvigFkweu6Fc267ttu9CKNVAZuPHnJbP30Um+mfR/gk8epfK7MzPB7hX/CR+TmvdRJRHZS4C2uMX/sbjlI+Yfi5T3TszR5Z1VcJ0blwEMQlNSVRQpZWe3jYVDSkj+rtvbBcpBSRR8AmxUmNvSUdW+qzYMoWGNsfBDUMILabJvwG+u/mDHaHez8qsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tWFEnF1awbFI9YftJmWdipPStbqvjM23/ja8zvvrvZY=;
 b=CfTr+MDuX4SnHsEjIviVfmPC1Z9G3EIKEhF3ts9cfBG851TEr/vK2jUSnnZ7EUW+PaGMYOfbADs/9nfzuuYbsWeH2L5Ih6r2jSWks4HP6MSlNTK1GT4rpU/xXFnYhVTDcfWyxjABj6tdR27nQZZ/0pk0oppjaXhcgvGv9FVmGKKqOBoq42koJRPsEAkcEkW9eXBlReIYClNW68k4hAPETddh/y1j6/q8Q8yzcXdoYAE+5VLNr3n2JVin3LQmZqXH1VKQXWAHXLJeB9+LIVNntfBuM9WEHQfDj88gRD/AK+UFSJ6l4CpMn6ilbagA0G6Nt22BYOpGAaNwuTWdn6b5jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by LV2PR11MB9597.namprd11.prod.outlook.com (2603:10b6:408:379::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:42:07 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:42:07 +0000
From: "Voon, Weifeng" <weifeng.voon@intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, KhaiWenTan
	<khai.wen.tan@linux.intel.com>
CC: Rodolfo Giometti <giometti@enneenne.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>, "Thomas
 Gleixner" <tglx@kernel.org>, "Zage, David" <david.zage@intel.com>, "Looi,
 Hong Aun" <hong.aun.looi@intel.com>, "Hall, Christopher S"
	<christopher.s.hall@intel.com>, "Tan, Khai Wen" <khai.wen.tan@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Thread-Topic: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Thread-Index: AQHdgjzCd2mJFbGB90erOC/+AccTPbdLKloAgAYe1+A=
Date: Mon, 7 Dec 2026 08:42:07 +0000
Message-ID: <LVWPR11MB988355BF56204AA2B432DBFB88572@LVWPR11MB9883.namprd11.prod.outlook.com>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <axFPAHmejQCRPzcu@ashevche-desk.local>
In-Reply-To: <axFPAHmejQCRPzcu@ashevche-desk.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|LV2PR11MB9597:EE_
x-ms-office365-filtering-correlation-id: 9500f5cf-326c-4f4d-5207-08df543df9e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: /Uk1VlsIXB35dyOStD1bbX9ZZoRoLJrxmNruS1bJFmD35iFuGkCAjyhrarB8GFE71GMHnfX7/s7g0bc9AhF9pbyErcJZHYUfKnhLIGevEseqb6oPwcTw5NOYC9o2VCUNSbWNTpUwCkyH8p0skuI1j8gCU07/PjbGP2MoXdEkG0ax5htlQ6EvxYAlrfAgn2exMwmq1U7fcVOlOQlifEWQ3EJdNXfDJfFgXcJrvrUHNg4thktt9st2RUE1QR1riMcmq3dbgrhv7lOpPbi9rkqeTFgwKMJ594jhAaWiSsV/5FIAGJCvmHWwNiOyD6JJsYpo/+I9M/NWov+0fK/IHXzEnWoUL0DIYJTyvnspwZBv5RZIZTxKL6gj7w/wXKqUVzJDdmRBN/FuZsybgZTEKHkwC5HAj4VgnYZGDSXNgWEUolY12OGsegvHFdlIRZH8V+4Zx6L4MYpve/Q6yFoQ9SmMMQA1Ir0bNBXrI3tXMBlEcderQX0T3LjfEETxUFHZiePtT90JhERUMNW0uFE6LqPOlig8Iiru8CjUezKV8Oq2S9P7THEF1EebzpiMMnkpIlroE42t66PGhOuC/X6G7bKFnktRUkSQ4F8uSJ7aGtNrKF84t9chC/tgxdRD6mTQ4oqHxE4A//0/fyGWEQ2EzN+6dCUaeWaJrUjv62friAUkfVLMhF/7eafwZccAkzW3Mx0KaxXArFcYnJOes4TWJlAEZ1nS7JlvlvFGEF0YRhaGjI8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR11MB9883.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?S27gQv+fBGrqegXu1kc76z5PU6Adtm9J2/bp4AXalee88FGJNkn4N/59LPBE?=
 =?us-ascii?Q?50ICf+c54xKu1jH7/6n9n06Tphju/T+nDLHWIIK5hrlVwk0BBXYzFvw1R9XQ?=
 =?us-ascii?Q?SqJh0f0Dc/56Zp7qsB7oDSvi1Y61nq6mC6BCSpc9IJXUgLETJ+xKqvAuIi7d?=
 =?us-ascii?Q?5d48BwPu4bY4J0LKUBfhv60ambVO4+MILgU5fzsuY6T8MJvGDUrXkWyXTtOH?=
 =?us-ascii?Q?8qusLXs0ocjvOfFqub4ep+1J8iKi0Ks5freTlL7OCK3GIhoSs3n4tzemOnvl?=
 =?us-ascii?Q?kWuDRh2fgItDN4IrSKmYU0QftnTzqkoeQ1FiCfRJxfuQRAbJB5hPKaNxhkuK?=
 =?us-ascii?Q?LDlvHk4xn0IQyuvpZxCGwTUBAQ/8Ir8ivS8d7rnpy0mWgvhLC3V0CNBm/VEZ?=
 =?us-ascii?Q?LhzGuTXWFr+7/oiYLdLCies6KpFyxjHvYZd6jxZRvGwyfJuhKQ87kLcvQtgc?=
 =?us-ascii?Q?CVpQRzpS4vCjBFMeaP7iVoVR/U4GJtXPAnJV1UXtfP95WWe2/h1E/Gwwgso2?=
 =?us-ascii?Q?1b7CBA6fRCu0/vw+UNP7rxPEAcj5Or84DfpXBTUmBWuPTReTFEaDrxh3M9BQ?=
 =?us-ascii?Q?HF5ZPUrlyic7xqKNWjtONtsZMjhikfjXnkJpVGtoMsuAX/uCzw+pEbsurwjY?=
 =?us-ascii?Q?89jS7372Ceag2CzfR0VgJrs4oEY6UJ8epuo1L8uCwNDg6vnNN1P1CdyjvDJ8?=
 =?us-ascii?Q?hjpxGfW7vbZO5jYLDNuDLUYlWV0uCV3CBx6vpgQLMHzRu3K5UgwGoHWnnCb+?=
 =?us-ascii?Q?nbNgu37pEu5ad0xtRM0OVKM16Q0rmna0Qr89wBKlNyVkoKOSFU6p/C1o6+UB?=
 =?us-ascii?Q?gr9+GcsVnhlY6KkwqVjVJXXcI108rKxv3tqp7w2vRoGjSsLlXw49g8wYsGY8?=
 =?us-ascii?Q?eW/wkUKGDBiIQwmHD28NXgzHRSyV8vnZXFPdWSsj1xWNPGG9+qE7CSElYoUW?=
 =?us-ascii?Q?+uRgO9zxau0XlPzy3WMbuxQ3PpyRFX6bNaFjTVhc/vodKKCgLixgVyEGoUda?=
 =?us-ascii?Q?nFrxNKRC6Xmb1/ePYXAgsN6eiX5PClIt16FyehK/s8BiWEA3EkxbL+skWAoM?=
 =?us-ascii?Q?ZuIJab3C79vrlAoToytc47KDVIKLEy0wktCqtJLtWjv/hfK/d7hsBZSl5vMk?=
 =?us-ascii?Q?fSfCZ6Qp0aNCkJW3CSyC7AtJ8CW/I0kq3eXBTzA8R5EzvOTF6CAulLg77J1u?=
 =?us-ascii?Q?vMd1/rSUDrgHnntv/8xLrJc9ZZyPLg4p7zdTfrb4mXjuGzwNzAKOHR4QeXlq?=
 =?us-ascii?Q?BPq1sV50kpsGMXOGa1eyY1I9i3/evnI4MY84FF2lncux7Bb5IW1Wu49h+HYx?=
 =?us-ascii?Q?F5rfuGse7+aFEoXTHauEtEBOB7kcYqqFf3wKTktaoTd60zArTx7ixr6ioIJg?=
 =?us-ascii?Q?I5tcgiLw/qxHcMYuHqpBfAlAG+m4vIDa4OBem+zA1QcMnu2TojmIA3Heo67R?=
 =?us-ascii?Q?Zl0n6h5CHF0fTnuIQBcR9WcdMhZDQ51ZCQchQzaT72Z2vR1GgT4IKx5BaBVi?=
 =?us-ascii?Q?Qnqn0WOLJ3K2y+NT+vogjM0Pi1nK3Qyc/zDkvK+nHb0SqX6kTRS6YCVetUO9?=
 =?us-ascii?Q?yJpVKVqryikjjOEGqLfdNBUMj/dvFOFDEVY0nzyA243lbIx+0RmIGTB57/tS?=
 =?us-ascii?Q?1nRM7++XWAphQxohXIqpz9uN6n5iloNELH5e7nCaYYQCYpFhdT0v2ERYba/Y?=
 =?us-ascii?Q?wUoanR8wKgTFnvTs5TZxBvf7d7jxOOB9oYe+hiHhlAgubjy3jpSnLc0zAD4r?=
 =?us-ascii?Q?CaQiK/14EQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OoUUfD1FRmnHLE2uWXKSrsOlrQe6ce+lrBCQzLfWcy7WTJMcAfvCURUicip9RNdJxDZXmq1zwpKXmDghUFF1O4V2vSf/DXbMpiCGnm8X4mMxXFkzVsCHM+qtBgEwwZOv4KF9OApGY418gtTSHDY8+c7PX5DGFGfNiqIsWecsoElz/0bQ84A33Ahpv3D5/RiRCFqI9bWrf6KXD2DksMtLMmqRk+/BDvSiDBY2q3z35w2Ahb/3pmJjABsZyqxeyFjxcZ3ICVrTzOTedTcLaqbpjvn5xyuyiW36LzRf5l++ktgEoS63Ze3m/odNXaBj27kEpSdXiObY7gGkh7oRi9w/Og==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9500f5cf-326c-4f4d-5207-08df543df9e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 08:42:07.1980
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ShXr9SFOBp/epMkROqmSjvWNWCJCm9x8SrHUiB9QvZKNU8o78MXDJvyxD26B83bK9rZ48jQlS/P+r/8gq8Mskw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB9597
X-OriginatorOrg: intel.com

> On Thu, Dec 03, 2026 at 01:21:54AM +0800, KhaiWenTan wrote:
> > Intel Timed I/O (TIO) pins can either generate output edges at a
> > programmed time or capture input edges, both timestamped in the ART
> > clock domain. The existing pps_gen_tio driver supports generation only.
> > This series adds capture support as a PPS client, so an external PPS
> > signal on a TIO pin can be used as a regular /dev/ppsN source.
> >
> > Patches 1-2 prepare the existing generator code:
> >
> >  - Patch 1 serializes the PPS generator sysfs callbacks with source
> >    removal using the existing info lock, rejects opens and reports a
> >    hangup after removal, and cleans up when cdev_device_add() fails.
> >
> >  - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocked
> >    section, since the timer callback takes the same lock, and serialize=
s
> >    enable, disable and removal with a mutex.
> >
> > Patch 3 moves ACPI enumeration and register ownership into a new
> > shared pps_tio platform driver. It creates "generator" and "client"
> > auxiliary devices, and pps_gen_tio becomes an auxiliary driver. The
> > platform driver name and the generator's user-visible behavior are
> > unchanged. A new driver_manages_enabled flag in struct
> > pps_gen_source_info lets the driver own the enabled state so the
> > generator core cannot overwrite an asynchronous missed-pulse failure.
> >
> > Patch 4 adds the pps_tio_client driver. It registers a PPS source per
> > TIO device, polls the latched timestamp and event counter, converts
> > the ART timestamp to system time with get_device_system_crosststamp()
> > and reports the edge as a PPS assert or clear event. Capture is
> > disabled by default and is controlled per device through two new sysfs
> > attributes, capture_enable and capture_edge, documented in
> > Documentation/ABI/testing/sysfs-platform-intel-tio and in
> > Documentation/driver-api/pps.rst.
> >
> > Generation and capture are mutually exclusive on a pin. Enabling one
> > while the other is active fails with -EBUSY. The hardware retains only
> > the most recent captured edge, so edges arriving between polls are
> > lost; the driver warns when the event counter shows this has happened.
>=20
> We need some synchronisation between teems internally, please hold on on =
this
> series.
>=20
> --
> With Best Regards,
> Andy Shevchenko
>=20

We have synced internally and are now aligned.
The conflict arose because there was an internal review of patches targetin=
g the=20
same TIO IP. Those internal patches cover the TIO generator, while this ser=
ies adds
 support for TIO input. The two series address different aspects of the TIO=
 IP.
Going forward, I will be the primary point of contact for driving TIO suppo=
rt upstream.
Hence, we can continue this series.=20

