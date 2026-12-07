Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650694;
	b=YDRzUa4K3drDozuaIhNb4d+L8JneexX7DbIumUEci85/ZI4VwKkhZAYPR3n6qELNimUI
	 GeixSddUTPT7e11ClpJcUPFhlGb1cRSd//P/2Ix3F6kpb6aUfuIr0HFHHOe+YcdMO03sa
	 8o3bMr+/6MoLQtnUBqTu84j7Y4/F6UGjtBNa6DRAb7z7aUi61TGGcNbEQQB/5fSx+eFcK
	 0uCaVvA6chp+udyWysHZ7tcjxp5/PPPt2ZiaQtSIET3MAnMXNzHTSv7yyq2dW5dFgEcWC
	 NgsRz7nYKrjQWOFh1j77buS1gWV/JLHeIPmCLcfjU/MfdRoFhtP5nnvbKrD9DCLnLrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=8cOJxkKvlp5W80wC9UQKHRVaheS5aFFvWSdidVbr/WA=;
	b=q9WGx+47gATeF6S2Wmytb29oSazpjwiGHn0YsISW4DfBDDlRNx4/HeNajg76bcTmX3zn
	 c4lNjfuyhu92q0aH8nBcGjoJIP1oxIIX6EI4DQiMey175SHSsa3qsRCXTrG3F+UewEOMA
	 vX9dteA+jAOq1l6L/VB66E8QB72WMiGNQKXQwubl3ME7qSS+HWDqWwR9Fn+fUcAe4TbZG
	 uMtUFfwTIX0j4yDmtVANj3gXSFwE9SYuWi0LPRoZ4OS2vlpsDR3RoRE+4eIqMMojdIUJR
	 ZWZkHBwP0JOhMogyF4V2IowLALX6mTj329HfLlXALnJbTyX810eouyzlbNslYXtzhhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GC2HfJdR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.95
Received: from alln-iport-8.cisco.com (alln-iport-8.cisco.com [173.37.142.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC08F606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC08F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=GC2HfJdR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2002; q=dns/txt;
  s=iport01; t=1796650693; x=1797860293;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=8cOJxkKvlp5W80wC9UQKHRVaheS5aFFvWSdidVbr/WA=;
  b=GC2HfJdR5+S8V0Mys0sT11tg/taPoA6ewD8ViKr9QBaTVf6UoXIRPoGo
   qK6arWX0kJXrjNNSHc7ofBv0U8eDVF/szkwWDP/T2a300gOAwRnKc9x6d
   lLooZkeigPpojP1hVpIYKi/EOuruGvrMtkY+A3iVkQXvXIZr5AuY/o+Sa
   M/e46CdanknaDz63q9NdEagoZGGN2qtQo/iI7/VOAKY1B8gzDuVOTt9DA
   4CHLixH/0fGSeGpPBb5yhkvhEzcQkKNRaGu6QW1lSQ9Jl8WV7T6e1DAzI
   qOvSHVhkgP9WJCZDlhoHCDZoLtZDdf7u4pGa3vWVhlwYQmPqoZuWy6Sxx
   A==;
X-CSE-ConnectionGUID: d9QfomxNTsOVEXbXD18nDw==
X-CSE-MsgGUID: qEA1WRTHQHyzINQhxwyTwQ==
X-IPAS-Result: =?us-ascii?q?A0AOBQC+tRZr/5QQJK1agS6BK4FuU4EJgRMSSYglA4Uri?=
 =?us-ascii?q?HoDnj6Bag8BAQENAlEEAQGFBQKOJAImNwYOAQIEAwIDAQEBAQEBAQEBAQEBC?=
 =?us-ascii?q?gEBBQEBAQIBBwWBDhOGXJATAQEBAxJnEAIBCA4KLjElAgQKBAUIGoVVAwECr?=
 =?us-ascii?q?z1zAoodeIE0gQHgPRWBOIhiAYV8hH4nG4FJRIFXgmo+hA4BEgEhAoQUgjAEg?=
 =?us-ascii?q?iKBDJAviXJSeBwDWSwBVRMXCwcFgSVDA4EGIw88BS0dgSM7FxEeWBsGBRIgK?=
 =?us-ascii?q?kBDW4ESgQNbgSsmXQECH0QtFYF2AoJRgSNdAgFGQQ4HRVMJJT4FEkckIggSC?=
 =?us-ascii?q?QETGiwKgRo1PAkmPxUMWwwLGgUaRwgCCwIMcigREBMdHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC4ELGgUHZm09NxUZAwSBNQWVEIMeAnMkQoElDy8RZpJXEZFTo?=
 =?us-ascii?q?X0KhCOiFheEBJQaklWZCKNDMIUrAgQCBAUCEQEBBoF+JmlwcBWDIlMZD44uF?=
 =?us-ascii?q?tIaej0BAQcCBw4DC4FokAArgVUBAQ?=
IronPort-PHdr: A9a23:pWoPPxSsu/mecYyoduXUlickodpso47LVj580XJvo7tKdqLm+IztI
 wmEo/5sl1TOG47c7qEMh+nXtvX4UHcbqdaasX8EeYBRTRJNl8gMngIhDcLEQU32JfLndWo7S
 exJVURu+DewNk09JQ==
IronPort-Data: A9a23:ANOa/KiTxc78VVWihRrx7kvqX161KhEKZh0ujC45NGQN5FlHY01je
 htvCGzUP/qDM2anKtF1a9nioUMF7JTQz99mQQBp/30wQ3tjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfrc8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUUq995BmRe0
 8ADDw4gXhqzq7vmxp6kH7wEasQLdKEHPasWvnVmiDWcBvE8TNWaGuPB5MRT23E7gcUm8fT2P
 pVCL2ExKk2eJUQTaj/7C7pm9Ausrnr4bztVs3qepLE85C7YywkZPL3FYYCNJYfXH54O9qqej
 nvr1j3GOC06DfyO2xujy3K8mf7zghquDer+E5X9rJaGmma7wm0VFQ1TVlahp/S9olCxVsgZK
 EEO/Ccq668o+ySWosLVVhm8pjuA+xUbQdcVSrR84wCWwa2S6AGcboQZcgN8hBUdnJZebRQh1
 0SCmJXiAjkHjVFfYSv1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:LxPRGaoVMaH6Ta3InMqDd7QaV5stLNV00zEX/kB9WHVpm5Oj5q
 OTdaUgtSMc1gxxZJh5o6H/BEDhex/hHZ4c2/h2AV7QZniWhILOFvAt0WKC+UyuJ8SQzJ8m6U
 4NSdkbNDS0NykEsS+Y2nj4Lz9D+qj7zEnAv463pBkdL3AOV0gj1XYENu/xKDwOeOAyP+tDKH
 Pq3Ls+m9PPQwVxUu2LQlM+c6zoodrNmJj6YRgAKSIGxWC15w+A2frRKTTd+g0RfQ9u7N4ZnF
 TtokjU96+ju/a0xlvm0XPP75NZod3lytFSLs2BgMoYJ1zX+0aVjYJaNIGqjXQQmqWC+VwqmN
 7Dr1MLJMJo8U7ceWmzvF/ExxTg+CxG0Q6h9XaoxV/Y5eDpTjMzDMRMwahDdAHC1kYmtNZglI
 pWwmOisYZNBx+oplW52zGIbWAvqqOHmwtlrQchtQ0HbWLYUs4IkWUrxjITLH7HJlOg1GloKp
 g1MCiW3ocnTbrTVQGrgoAo+q3uYl0DWjGbX0MFpsuZlxJSnHx/0g8k4fZ3pAZcyHr4IKM0uN
 gt9c9T5e1zpsN6V9MOOM4RBcSwEWDDWhTKLSabJknmDrgOPzbXp4fw+6hd3pDhRHUk9up7pH
 36aiISiUciP0b1TcGe1pxC9R7ABG27QDT208lbo5x0oKf1SrbnOTCKDAlGqbrtn9wPRsnAH/
 qjMpNfBPHuaWPoBIZSxgX7H51fM2MXXsEZsssyH1iOvsXIIIv3sfGzSoefGJP9VTI/Hm/vCH
 oKWzb+YM1G80CwQ3f9xAPcXnv8E3aPtK6Y0JKqidT75LJ9QbGk6DJl/GhRzvv7XQF/jg==
X-Talos-CUID: =?us-ascii?q?9a23=3A5j4zR2sOGscj4JfV04GdDpwC6IspI0TTy3LABXO?=
 =?us-ascii?q?jLlhEeLelZQbA/o97xp8=3D?=
X-Talos-MUID: 9a23:PVSloAj/sHZ32e3kf9AoXcMpLepBupuUNGA0sYQUmu+9NTxvKguCtWHi
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-11.cisco.com ([173.36.16.148])
  by alln-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 13:38:06 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-11.cisco.com (Postfix) with ESMTPS id A9126180001C6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:06 +0000 (GMT)
X-CSE-ConnectionGUID: 1Ymm6/nwQSmJWdpcq8xoQg==
X-CSE-MsgGUID: gqKIOYvKSTCMyDGQWggE6w==
Authentication-Results: alln-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="73309376"
Received: from mail-southcentralusazon11012065.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.65])
  by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 13:38:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1nLf0S/ZuhkQYwpqPvR/lLJqR7xZIm6kbsYIXb7H1tyFRKw5gzF8jK1Blz8+SlRtAVQnUkL5awFTnHHPVWva4Perd5eR/tOxIJ5EThpv14XOlW3JD3yxZriedKXMwa//Ygl3Xs9ExW/vnyDxkpJA8b2J9fO/1O4aMlhrBLDP9+zTHzYN3SQngo6YSBEJsUQy2J9vByE6TAd0fGBTB9DtnhXMp5VGsLBGticWNRaMu2B4vXFsiDAAORnkrJy4n0KkpT4pgZCkXsNhROv6G2gMWfCOeOoMF30LEp/MHzxUAXn4GNJcEAko0IxlMtKj11sfbvd2pEswIJj51ytORIIGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8cOJxkKvlp5W80wC9UQKHRVaheS5aFFvWSdidVbr/WA=;
 b=OmfSj00ciUJvV9lmfC+ZrluLZN7hr4+OdFlqgE7gN1MiTrzYb0aQ+hcIzo0jFKOdnvP2vlBIsxFZxcNrrWmSn5xYROpmaJeG5gPBhwVyfWO5xZ1Ht/k16qxFN/vPinDv8Ln+n2fxa0bFmIrcfuwOFSLye2lvutft7ZXNymJ5y6KlTu/mmkBt+oBLJmgb+SMy8UzkoyunQyKqH0wLQDqPe4kRFRuoaoDvaE30/wBZ3HuB4ip1ESRYtXQWrqA8V/6uyUepcV+dQS5iOHuvpp77Ay+JFKTZak7sJLibv2lnC0WNkzOJlh78YRD1xGfvG9Yt2hsIWdy93k7kXS4NWWadXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5807.namprd11.prod.outlook.com (2603:10b6:510:140::14)
 by IA3PR11MB9326.namprd11.prod.outlook.com (2603:10b6:208:57d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:38:04 +0000
Received: from PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160]) by PH0PR11MB5807.namprd11.prod.outlook.com
 ([fe80::a304:1de4:8e58:b160%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:38:04 +0000
From: "Kristian Otnes (kotnes)" <kotnes@cisco.com>
To: Bartosz Golaszewski <brgl@kernel.org>
CC: "das@emlogic.no" <das@emlogic.no>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "srini@kernel.org" <srini@kernel.org>
Subject: Re: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Topic: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Thread-Index:
 AQHdfnm0m+B/Fb0hoUKdkgpjeAaWDLdCYEqAgAJdSQOAADzFgIAAG800gAxlHkWAAAiMAIAADldm
Date: Mon, 7 Dec 2026 13:38:03 +0000
Message-ID:
 <PH0PR11MB5807CFB5D4FA7ACD7F6A565DC8572@PH0PR11MB5807.namprd11.prod.outlook.com>
References:
 <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112959-enactment-catty-ef3b@gregkh>
 <PH0PR11MB58070C4E47E3E39EC5A341A7C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
 <PH0PR11MB5807434AA890270601309049C8572@PH0PR11MB5807.namprd11.prod.outlook.com>
 <qv5fkvps6gq2vuym6e7ojpdf34ahnieaeqjbdc4twviurkneso@cz2kul4ykwg3>
In-Reply-To: <qv5fkvps6gq2vuym6e7ojpdf34ahnieaeqjbdc4twviurkneso@cz2kul4ykwg3>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5807:EE_|IA3PR11MB9326:EE_
x-ms-office365-filtering-correlation-id: 12a0467e-34e9-48c4-1236-08df546751cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|366016|23010399003|376014|11063799006|4143699003|22082099003|18002099003|56012099006|261021123027099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 ZJE8Rt+yqY4fsROe5MUnBjOBuSE01OS1oUu2jQP0d6wIKhZlOLpLn6k5SwOkpz2k9TSN67Y3bU43t0tFu/e7i0Pi//7r9Yxx9H3lVNT+UgRKiJmVbzNYSDay7lpv/z1nyqKsa17q3I0RMs0CviMQMZHDyyAirMbewCBjaWpAV/RUay8Hc0uSXWNl9sCqxE9QQ0OXVg0Xrp1ZE/INhFZCVlyeSVhVOp0sLgabWYydnwtxKt29Sga9b0P1cxIAYLOWWFTSXBjfABV5iwsjJKFfc0mghh6apAwy3HCmZjuLta8jxbqIw17yto8mePUoHSkXyHesIc7vCfQwC+6zI3UtOLUrRuR03Wwn2ymXJdrLtvnFOWkVxVeA8Pw0VxLwdD3kIQfONoKooITmr2/I1y6qkpT9XmwAg9LPhusV5OSMkTEvDm4xNzfyrYlt+MB+xT0+vfJKe2nh0gJcYLHHOW2TechZf1iWBZFrDc2IW37FhjuMdtSv74edF4Psnnw7Iq1zgrPvfpIZl2CmSiZkQzpLf9S515EeimulqvgFVZxGsdPMoepxvRcb18xihNsNaSQL9ueELzi4jUsRBPjb5CbpIYe+ePLdztMdG3peNaAJ/nVioeds2AYMlDiEK6feTX3Gnyd0AejN1LbiaSycAT4RADlkeBAF5FILXIYb2wwOv6oGmd2gMfjOlZUTxpmQ3VzCkw6P7vFUEI6d2Fs7VOYsM+Q/TeYGtopO+2CGO4AzfaA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5807.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Hx5rnPrRiqWETdq5rkmxZwrwMNmrXqEWSDlbniBRCGLvL+TsuEiqdP7uJb?=
 =?iso-8859-1?Q?ZAY9ySmcKFVU/N/fp2JgQSGuZeU1Opv916a+GhBDTclp59A/HGQI3VDh0Y?=
 =?iso-8859-1?Q?poCRQlWm3GKECZ9A4KWXufONLGKRkZB3rPxpDI6g/JY4I9sz+Ay+4zCOiK?=
 =?iso-8859-1?Q?y/RDOzYKjpf6wWa4+uNcuLBYg/QPqW02wuY4SmoqvoJl94IxQIyXWvIVXk?=
 =?iso-8859-1?Q?XAuU3BYQYDMKjbpe1cHpr9dDqt6sexiyWSOGDapJ1ajvip3pyutnjYr3Ab?=
 =?iso-8859-1?Q?7L1tYKJUxd1OqPrf/zJ1nDEHQCdbf1oAoqCXBvqjLr9lcqxSK7GSK53AHF?=
 =?iso-8859-1?Q?fLDCiVnZdo3OloeZ731KlcoOGRPjm2ibVwG6KOsbIBglLUc+C/0vfJ5q+P?=
 =?iso-8859-1?Q?x7gTl53kLrfcQFfyY83VEbtTgjapEemG67+m0r127lmTtux9zzWW7qk7pA?=
 =?iso-8859-1?Q?YwuKIZD3WtWNP+giWg/z77ULvrf11xyIw6MGlRGbvJwhsorpadGN6wP/Se?=
 =?iso-8859-1?Q?12DVTCDxwdFpSKBA/PpgqCgA77p8xGFe9/GZo1/XC0j9sAM4Fh1nCMRadS?=
 =?iso-8859-1?Q?SadoWhwHgMgK669PJzy8Xx+hbpAuS4f+x9W4tAt8uZICbxOWvNQyPoj9im?=
 =?iso-8859-1?Q?rMFKHi6XAGxpokfkf6CzyF5888iZ+QP9feCPOaCrhaS53JyN4aZ1JnaZTj?=
 =?iso-8859-1?Q?wH3vXwcEPlst67hm/mVq3842OOu5PBIXig+0ypHb06LSnNOtegpBRnscpB?=
 =?iso-8859-1?Q?m9uD/kQJhZrKxY5iuZFH2jQ7Ezb4XnYZTA4WNZZf7YpSb4cDYamF/fjodz?=
 =?iso-8859-1?Q?Kg6JrUOJ921WLePOmDlWVImMPourxCSwv7YPPeZLTbb+3p45IDt6JsbEkI?=
 =?iso-8859-1?Q?Yre8mmwSL6F71qnxh+KkTvFUkWUvakqcCg/GJtHOiQDnFwo/vI5wFO20y7?=
 =?iso-8859-1?Q?ntTJfZ3b0aAUJz04IzuBE58tk4nMR6NJ4I3BSPt0EZ7bvmLVioS9gI65yv?=
 =?iso-8859-1?Q?l9KxsBmaJNGf5Bz/2Jg4hs/1o91WGKI9dLvLYSklgHAXl0Ilq1TkeKYU2e?=
 =?iso-8859-1?Q?GRCcygSIf6LsEF8L6rHKcl+yWbTkvpM7W+sg+GJ2t9pR09QzOElbhbjprA?=
 =?iso-8859-1?Q?JFj3fyPxA+7TRo93R+nAnPfiXn5RWFrJ1kWO3Rf+cHhGq9MV8ga1q6EnhV?=
 =?iso-8859-1?Q?5Db1pgEmMWIfuB4kbR1HV/PiQP8goQQjQvfs8Qa2BBEvh3ETh112t/Ek7p?=
 =?iso-8859-1?Q?OQLKBCOfHSoPPhZqO5Cv9xH97UyCN84xMm/W+JyXcI7TMyYD5HMY7iYF2g?=
 =?iso-8859-1?Q?HaXTt6tc2/wHzW8hej0/4dN5YH2l3ZlumWfcukNTF6JtbhLOkllLkpdJ46?=
 =?iso-8859-1?Q?2yN/VfBu4Urxr54KNS801Gu1cr2Dsff2NpuQ/YH1i3JDgarfhFq2JZFniM?=
 =?iso-8859-1?Q?S3EFowz0C22TLwpejjkU1OBpHlss/SCOSItD1E7pfl1iYtLRTNW5Tvedhi?=
 =?iso-8859-1?Q?OJx6H76kxeWhUfN1/89L4hVOrVuH0EVhj8uB3XfCP68zmda4cZSSK3tXdz?=
 =?iso-8859-1?Q?LtKnUEAGEYN8vRh01taz6HPDV85FJBf4k/viif+MVqoxmHP2Q+kGY56+Ak?=
 =?iso-8859-1?Q?8+yhCSdOgXq1H97ZxYzkobJwpBSzpCu3ZUV6Rambd6dNkv3s0PIAFOABhu?=
 =?iso-8859-1?Q?v2FFWOOO0pQj+rQczoWAv2uZnU8xI/eFp+tK2pDIch5sTGlat5WMTXgSUR?=
 =?iso-8859-1?Q?fWdxAbI7a1Ty0mA+5eWBnrT43uyAXJauNKQkX7hII7z9SV0bP1f1uJRWzS?=
 =?iso-8859-1?Q?XvObMu7U5gF9lSuxVm8O4LgAObIQFNIj5b3Vp/s5viz16S5tpFZv?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	pIBL4XOLjnPYSHZbnNCh+MimAnyhmHkObL/4412NdUlELFNT1ONCfRnpx/gyqtDcnI+xoHdqkHnZx3HbyQ8uDUN+Y0vHJ/ymL3Qd06sTrotheyKlJxByKXk3r40eEOT9jWiVkd1UD943gScdkD+01dPgxHIpcqcfEwrEtXzOErKZp5IRHZK1QQaC8JT8TtlKSC1g40M8tQcuSBM+bT9dbjeON05A+Jp6416sx4ArL0sJIEQ2NfJbnzcpSwOiIFV8+hXKgEuQBGEPEdfi6n7ZCV89XWLiMITUwbI1+N4c7aHQF8ZWT+D+1gNo2F7NBBqS2U8brCcsQm7PbQWRqjkkzw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5807.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12a0467e-34e9-48c4-1236-08df546751cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 13:38:04.0147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: peqJ2V9d3TN2Q6kds2JWDhc/kFTcWjWkGWWYzXjWeN4zMOzDnqwqlPL2zbTSvG0USomnGPiG4Eec3IFyarxXkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9326
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-3.cisco.com [173.37.147.251];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-11.cisco.com

=0A=
On Mon, 7 Dec 2026 12:44:56 +0100 Bartosz Golaszewski <brgl@kernel.org> wro=
te:=0A=
> I find this thread very confusing and the text looks like generated by=0A=
> an LLM. I don't really have an answer because I don't understand the=0A=
> problem.=0A=
=0A=
The problem might be that I was trying to figure out the kernel email conve=
ntions=0A=
along the way. I used AI to proof read my writing, the actual ask is my own=
. I have=0A=
used AI to check on details to understand autosuspend use, but not uncritic=
ally.=0A=
=0A=
This discussion was an ask/comment on Daniel's patch on Nov 26, reviewed by=
=0A=
you on the same day. However, I managed to make this same titled email thre=
ad=0A=
which was probably wrong. But my intended ask was whether the patch was the=
=0A=
right fix for this problem:=0A=
=0A=
1. It changes the at24 driver slightly with respect to always adding a retr=
y delay at the=0A=
end of a write transfer to ensure a runtime suspend on at24 device does not=
 happen=0A=
before the internal eeprom write is completed. Not necessarily bad, but a c=
hange to=0A=
a quite old driver behavior which did not require that delay. It will be ha=
ndled upon=0A=
another access to the EEPROM if occuring before the internal write was comp=
leted.=0A=
=0A=
2. It doesn't protect against a forced suspend (system sleep). Which is eve=
n more=0A=
unlikely to happen. But theoretically possible.=0A=
=0A=
My comment was that a more proper fix might be in the PM handling, which=0A=
introduced this problem with commit cd5676db0574 in 2020.=0A=
=0A=
Again, I think most EEPROMs are not under dynamic regulator control so this=
 is=0A=
a very rare problem. Which might be why it has gone unnoticed. But we=0A=
have had one such issue here. Sorted out without patching the driver.=0A=
=0A=
If you think this is not important, I will leave it with this. And sorry fo=
r handling=0A=
it in a confusing way.=0A=
=0A=
Regards,=0A=
Kristian=
