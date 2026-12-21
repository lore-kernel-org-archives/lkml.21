Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842400;
	b=BqWiwOEu3nyS76yRIAb1iQriQtraS1k/yOtndN+VQlm+Ok+vdFuoIP/1BCMW0bmNXz5l
	 6fdhYzbBfJQxL7Jca+qRb4IgP/yG6sDIiWx7tD3KwGnXiRtrSgECLXRoAFf9FcFqB1Uym
	 YSIJlwAM4sXNcZ7/i+LnmNfA4ASUWScPhIks1v+0kc3NpDMqIkNo23+o8dQ59JfIbf88r
	 jWDJfjCfcVfSN1zl5EksitquODK/RotN2y7acWhOcj6lHD+vsrJuh8/Y4Mtp5UxYY1udi
	 G7lqVyEnQPAGslDbRpv91a9TaMD+0w5Q+V16atQy3Hi+B161Gpt4yk+dhVOK6K6eC0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842400;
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
	bh=T2zQ/ZV1hfVOMx2qygX4+aN6p4PEHKJlMkeftMHHd/g=;
	b=ymX8NflFX2Sc7vmleqZR1JnkywpxTPXWGOrPOI3VXQQBVy9fBMiokE8WTAepB0vYSOfe
	 f1z1ByYqQv+fuACq1KxP6EjNDizdu7kpdio9IQlKxLCWlvX+WOKLSOTp9XqcqmwWhM/xp
	 PaSiuximCbj7PXp96llo757sNRYiDipxyADi9SKyyB/Z8pfXM6p+q/yssiUtnZeNIYRez
	 ikDF96/4PsirqAGEvcnSF2+jp4s/p45yRJEtuD2KsPz8/Oe7/JLvJ6IS/tY/pdt2srjPE
	 a5lem2/hKqfp52A9xU8HQyR6OgeD3BD90TLSXS6VwzRNZueCNXixoMTUpJefqzEs3sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDyFfWjP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83978606A31A;
	Mon, 21 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83978606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDyFfWjP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797842399; x=1829378399;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=T2zQ/ZV1hfVOMx2qygX4+aN6p4PEHKJlMkeftMHHd/g=;
  b=XDyFfWjPjtDoLZUhMvBPTtuz1ZX3pJWwpKp3urI64YKq6d7EjbS2DMCz
   19UHJDw79Mx0+7qUxbdlNIfDnvzhPqeZSeDWhjwWxCEej3zhndRo8NfRm
   EMjNutqdbtD0goqKsmuPJcM/5ppKFLSOsNEbNKBCLUYrLUTv7qKmzs7EI
   k/ThllzVin40ACR1oQ1BCM4Ph46MOaiwbRiQs4DHyZ2qieYVIW7s+WCXW
   DrBkAWk94ItmhrSlKcxHszwlDe+NF4W/X2zyhszHrKLPY22qoMl+Os/eg
   GXeJrcbpLb5fzOsxsKq27GqXPs+D5ZeH31bQzKryxx4cRlSU42GxZqI/M
   g==;
X-CSE-ConnectionGUID: GGIipUY7T6inhVS9GjQ/gg==
X-CSE-MsgGUID: TiQb5GxVTiWOy3dAX2MTRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6925729"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6925729"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:39:58 -0800
X-CSE-ConnectionGUID: y+N9B98xTYC58iGE9udJLQ==
X-CSE-MsgGUID: xD3kPvjWSKaSrrtQy0+oLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18762257"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:39:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:39:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:39:58 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:39:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kl8YzUX7QlqnGToB30MVIwfXH5sI+EvAH2Me8K9KB8A7FmOVNl6eY79QNB67PHSE4i+pt8DCU2m7nZAgiQtNQ8UqhT1CLtszsPm/yd/WEwp4tBVNtj0TOfgJXiCHm4R4CY9hyc/5u9ciX6dXK/yGA8JI81kBTWIL1Jua4kzv7X17+lVewoO06cRVTsbzgKpNeWq/aKrSPzsLxSIuOfWQgG4wGgGmpibqYF/AjQ+2KSsTAQ64SdjEA/ti+p61nHnLUjTKgCmPNsxDOV9PSKOyrnEJW6hQ2X+NmZ5I2mQzocJhtdr/prKUMozg7qvlKsNxkeRhz2uL0XCWzyZSScyJ4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T2zQ/ZV1hfVOMx2qygX4+aN6p4PEHKJlMkeftMHHd/g=;
 b=EI5iPN/xk8XSV8c5s8qOPPKQ6BQTlFhb+XqKwgL6ULOu+XNTGWjvIWONbfGaHY5+1WJqHFoZvLvxDv+ob9BoDlSckqaNyFA555xdci51NK1BgGO139Kq7TuHrGlNbP9l0jwgnVhY/5SrFEJoZsCROEwXyDTizO4+vsGBrfXGkVcQhtFtcUSyicnNIzjfCfk72sQNjqaFSzKbppQXcfm1tQ2T/nRz2H0lqDY9//slgOz7UVuIlabCRG6NBNO4HZpwSAqVsYUPnTn0H2NYs7L35gtZ/3Gb3go5H350fFPmhFzfc++uNfduGw4pELAv18Jr2n0wbu3HH3aQXIgpSUhXBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by MW5PR11MB5884.namprd11.prod.outlook.com (2603:10b6:303:1a0::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 08:39:48 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 08:39:48 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, Francois Romieu
	<romieu@fr.zoreil.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic() in sis190_start_xmit()
Thread-Topic: [PATCH] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic() in sis190_start_xmit()
Thread-Index: AQHdkQjbMtB1R6WapEGM0tZ7CzTIwLdnJ6kw
Date: Mon, 21 Dec 2026 08:39:48 +0000
Message-ID: <PH0PR11MB59027BCD57E54E92FE0BBDD1F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
In-Reply-To: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|MW5PR11MB5884:EE_
x-ms-office365-filtering-correlation-id: 82607136-b11b-4953-3fbb-08df5f3df8de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: wv1Br1yyw7yRKLnwwm0k8JyEi0mX8WCiLtS8Q1I8JUFs5gucktmtS5Om6yTpTwqG9JuBK3sdQsNgTibvTsr5qJhU2sL+f23N0l3X50VJ0kyAfdWiUMtzsDe9nFEZHi9kfl6N1Kh1GNkY1e4EgSVrlP44oyVVT9wa8l8sdOpJLKsFHvc6fEDeYXedxGGRCt3ECXE/GBoEoq+Nhj2qTuXuv3WHfNFncQGODUSaW/FxWXYqWeq3Pw3PZ1loDdYZ88Lq/jkpkrUIbdkmJJMuwok8/byWtIFPVrgPIhVp6UowfQ51cVaofuPKt9eo12Rshabc9M4Hx/UtkWh5J/tn3Jwlw0kpQx/+QineSwBD4jZ12ZUPyUCI72OIZri2n9NFLo33YTTI0rcZnwegD5yZmQ/pbH7fDEL4udAa07y9fn6XbaTI42QaSR6h/13J/xreEzlX4yj1w6WgXRE/YoXdNb9IPXrzvfpTa70GKuuY9qTheiWABd9DQeZ7bV9BLVRSw+yR3OjtxX9VXoaLpsWbf2rK8X3n84+N1D9/QlQ4Ma4kdSa99bm7zkwHuoSz7TpG6WO76u3ZOQpGxcaOVCbyYXkIXl+5MIjlEUo/GLmmpD7KxV4qdUvir+EWl122+/CMU32mm83fxll1Q7Vb37ReY+u63G3FWkBP2wCTkQzVlWEUz1Y=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d2lFWTR2TGJFTUpwRHg0QWM5b2hrN0N3R080NTBCdVVtTUhKMkdNQnBrQ2Jn?=
 =?utf-8?B?bXRwNkVSNFFJZndJaGJBNDdsMVczb0swNmtYWEl3ZzFFVG9vTDd5Qlpwbmlu?=
 =?utf-8?B?bU1Ia3RkMVBqVHdqQTE5ZVBxaDFqajBKcEZJa01KRnBQaTA2NFZ1WC9KM3Bt?=
 =?utf-8?B?cFQwdVNOcUJWYkdFeFdCUTlWNjVOZUpmNDNtWUxHQ2dOUU5ocm00T0YyWUxo?=
 =?utf-8?B?TS9YQUtFQmw2bVlMYzJteW9rK2hBQ3VQalBXRXc1TDhSNm5XSjB1VVJ3TDZD?=
 =?utf-8?B?YW9aWGNUQUJsdjA4cWlPbGo5N3RCU2t0ejBCNEFGSzNET0s2TW9ESnZuK2lh?=
 =?utf-8?B?d251L0VmS0lJOXMzRXJ4WHhMTW5CKzFNRmxVZnd5NkhyQnQwb0VJY1BUWnc3?=
 =?utf-8?B?L2EwRTVmTUNIMGQ3Z3d4d25NWTg3NFFvTDBzbStwNjFkdmNvVnJGU3VjUk5F?=
 =?utf-8?B?N0pISnVkM0gvY3dGRjZKeENURDZCbHhiVVhsV3dheDFFWTFONSsxeFpJVXMx?=
 =?utf-8?B?dThCa01TS3l6d1AwTkVNaFVzSFM1RVhMRG40V0pGVEp4Vy9qR2pFdzVocERS?=
 =?utf-8?B?c2R1ZUlIdGJwc216NnpNT0VTTHd1RFYyL3cycDBreGowaHM3M3UxNnhMT0lW?=
 =?utf-8?B?ckZlVW9JZlVkSnlWSXQ1YlhVMjM2RE1kdzhMbHQvSUhkNVNwOHRlRlJnaHhs?=
 =?utf-8?B?VThrcE9BaTlCa2lwV0owbzNnbzh0RTVDV1BTMkRHekpzaDhxQjBOUENvOHRM?=
 =?utf-8?B?OGo1SnpjL0Q5WlBuS1hCL1N0dUpFU05SdVZzUGRxT3I5N3NlSHh2c3NodmNS?=
 =?utf-8?B?dkdkWERpMlM4MkpyNDJXeUVIMFNVQTMrNk1yQkVVNFhxVVVoQmkrZTlwOHJl?=
 =?utf-8?B?Q1g5SnlRZ1UwNEpLcHFzdEsxSHd5b01GS1hFMUxtVHVIREQ5Ymtyb2xaWHhQ?=
 =?utf-8?B?bmt2azFCTlpINVRaaEVKTHhIeFVFNGhlUVBJZVhCVkdkZGtaZlFQemo0YS9E?=
 =?utf-8?B?VURrK1VoVnNMSnVtamxmZFBUdElFZHBYakFSRHlLK3ZSbjhGZjZPeE90MDM3?=
 =?utf-8?B?clBXWjVHQzVVczRhTDN2aU9STkJoVWdka29XbFZORk80N1VLTWFMQzhQaFVk?=
 =?utf-8?B?OTBHU29PazQ1TVRiMFBiR2ZCUkk4TzdFTXBxc01jUWh3bER6RVJKaWkyUm1Q?=
 =?utf-8?B?QmV3TzRsQjhWNmpoVjdqd25BRTlRbDU4eHMrSGszRWtHc0pDVkpMVXJiaUVm?=
 =?utf-8?B?N1pVOFNvWmFmZllXTzAxRUYxOWVRUzFtWUQwb0U5U3ZiL28rWG1xQ1RTTWJt?=
 =?utf-8?B?c1Zya3gvaGRnL0c4c1lDQzkzV3JZN0dadW1udVBGMlRrbTAwbTVYVW8vMzd5?=
 =?utf-8?B?d1oxa1FRS3lOdTl3QzVUNTJzaWxrcEgvMUJkaGp4VzNXTzMrYjFWR1QrSzBz?=
 =?utf-8?B?TVVyNGR4cVV4NGIxb09GVm9iOGxldVVxS3dQcGRJeGxrZkFBQ3VSVkhHTUFI?=
 =?utf-8?B?V0E1Y3hXcVVVc0VOZFNPZllaN20wK2h2THJjRGdTUUUvcmg1ZXBvZThyZEVv?=
 =?utf-8?B?TlVCTGpta2FmbXlJNHczb2l0UlBnZXpSQ2crZm1GUjZiR0xxMWhoVEJkTmNT?=
 =?utf-8?B?a2E5bm4yUHhlNUUwQzAwbWZINXR5bnRWWUd5S3JzRTc0SlZTU1J5V2RZcUNJ?=
 =?utf-8?B?UXhEQnM2ZEtvVkNEbWRUdEwvSTNDRjlleW9vTHU2WUllQ01NMlFkek93Tkg3?=
 =?utf-8?B?ckdXM2RoS0FlSDFSc3pJNnIxcmlZQkh4aVJTNjZjbHJ2R0JBR09hQVl5bW1G?=
 =?utf-8?B?Y3pIT1FWcHExb05vL0EyVE1OKzM1a0pPY2pxRlE4bWhJamVyeWxGV1dwRGNE?=
 =?utf-8?B?eHF3dGR4dTJtc2d1VFc0eWRsVVFVSnU4cW42ajZORkdzZFZIZXBOQklidC9H?=
 =?utf-8?B?bjl0dlFtVTJMcTVraFJINGpGcGxmbVZ5bGZvRlcxcitlWGxaeGlRTnNKUTcy?=
 =?utf-8?B?TkJYSjVIOGpnbkFjVGViQVJUd3ZOM2NpWlRsUDhNVVdiTSs2WjZ5czlqYVBL?=
 =?utf-8?B?dTBteTVkY2Y0WHhyU1VUbzRlZFF5Smo0VE9QS1VhTkRnQWxXclErSndEdysz?=
 =?utf-8?B?ZGRpeEc4QjE1b0lSR1hLbEVGOWtxT1hSUjA5c2xmenpIZkFmdFhkRnRUMmpZ?=
 =?utf-8?B?bUhQNlRWdWlIU2QyTnJhZDVrcU1tQ2c0T3U4YW5rY0NJWW93QWdSekZxVkR4?=
 =?utf-8?B?aE4xdXRXMElrbUExSzNpTnFzeTNZVEd3dDZNOWNGb2FGOXRQZUVBQUZuYTBN?=
 =?utf-8?B?TElrbUV4clp3SHNyN1JjMjdRb0lsQ0toamlOblNHZG5BQkZoMGFMdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oAAPMXnXlqa7Swyk8nBgFoD1o+C5d0CGNjHcfqaigPBRjM+JUrGvAA55+SFDrAxNEjAGMB3lPEzB4oifuEKIcISlQd+xFA5EyoShxtOarcX6iX7llVBhOfvNmhFA8k3B/yz9BLth570SH9CfT0JAAKcxL4EX1KIk6PmzZFlGkuLeHV6xKuCBqJI/rpQxOZiG1CO8piQKrNcEQDrYpo+JkQzENgdZonKS0JnHHtM95YU1zvubULajJnaq39U/Pg4142owME0C7jKGtjE6euVCZXcyLtbgdp8LEUpHUUVBuDPhQyDsBJCgKv4LRov98P/uERICUi37/LVA3HTeTkg2qA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82607136-b11b-4953-3fbb-08df5f3df8de
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:39:48.2790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PXViKEp47uEVrykWeBOqbTLyyEwgGmpRspkf6KNoa0iEMSbJIoSYzUbyMKZqvOtmf1xDu2o/hhZdkWl+WRiCyfhDJZSarAhQLdqC7r0SNTg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5884
X-OriginatorOrg: intel.com

DQpGcm9tOiB3YW5neWFuZyA8d2FuZ3lhbmcyNUBvdGNhaXguaXNjYXMuYWMuY24+IA0KU2VudDog
TW9uZGF5LCBEZWNlbWJlciAyMSwgMjAyNiA2OjA0IEFNDQoNCj5SZXBsYWNlIGBzbXBfcm1iKClg
IHdpdGggYHNtcF9tYl9fYWZ0ZXJfYXRvbWljKClgIGFmdGVyIGBuZXRpZl9zdG9wX3F1ZXVlKGRl
dilgIGluIGBzaXMxOTBfc3RhcnRfeG1pdCgpYCAoYGRyaXZlcnMvbmV0L2V0aGVybmV0L3Npcy9z
aXMxOTAuY2ApLg0KPg0KPkFmZmVjdGVkIExvY2F0aW9uOg0KPi0gUmVwb3NpdG9yeTogYGh0dHBz
Oi8vZ2l0aHViLmNvbS90b3J2YWxkcy9saW51eGAgKGBsaW51eC12Ny4zLXJjN2ApDQo+LSBGaWxl
OiBgZHJpdmVycy9uZXQvZXRoZXJuZXQvc2lzL3NpczE5MC5jOjEyNDRgDQo+DQo+YGBgYw0KPglz
bXBfd21iKCk7DQo+DQo+CVNJU19XMzIoVHhDb250cm9sLCAweDFhMDAgfCBDbWRSZXNldCB8IENt
ZFR4RW5iKTsNCj4NCj4JZGlydHlfdHggPSB0cC0+ZGlydHlfdHg7DQo+CWlmICgodHAtPmN1cl90
eCAtIE5VTV9UWF9ERVNDKSA9PSBkaXJ0eV90eCkgew0KPgkJbmV0aWZfc3RvcF9xdWV1ZShkZXYp
Ow0KPgkJc21wX3JtYigpOw0KPgkJaWYgKGRpcnR5X3R4ICE9IHRwLT5kaXJ0eV90eCkNCj4JCQlu
ZXRpZl93YWtlX3F1ZXVlKGRldik7DQo+CX0NCj5vdXQ6DQo+CXJldHVybiBORVRERVZfVFhfT0s7
DQo+YGBgDQo+DQo+QW5hbHlzaXM6DQo+RGVra2VyIFRYLXF1ZXVlIHdha2V1cCBkZWZlY3QgaW4g
YGRyaXZlcnMvbmV0L2V0aGVybmV0L3Npcy9zaXMxOTAuYzoxMjQ0LTEyNDZgIChgc21wX3JtYigp
YCBhZnRlciBgbmV0aWZfc3RvcF9xdWV1ZSgpYCkuDQo+DQo+VmVyaWZpY2F0aW9uOg0KPmBoZXJk
NyA3LjU4YCBBQXJjaDY0IGxpdG11cyB2ZXJpZmljYXRpb246IGJvdGggYERNQiBJU0hTVGAgKGBz
bXBfd21iYCkgYW5kIGBETUIgSVNITERgIChgc21wX3JtYmApIGFsbG93IERla2tlciBzdG9yZS1s
b2FkIHJlb3JkZXJpbmcgKGBTb21ldGltZXMgMSAzYCk7IHJlcGxhY2luZyB3aXRoIGBETUIgSVNI
YCAoYHNtcF9tYl9fYWZ0ZXJfYXRvbWljYCkgeWllbGRzIGBOZXZlciAwIDNgLg0KPg0KPlNpZ25l
ZC1vZmYtYnk6IHdhbmd5YW5nIDx3YW5neWFuZzI1QG90Y2FpeC5pc2Nhcy5hYy5jbj4NCg0KSGkg
DQoNClRoZXJlIGlzIGEgbGltaXQgb2YgNzUgY2hhcnMgcGVyIGxpbmUgZm9yIGNvbW1pdCBtc2dz
Lg0KVGhlcmUgaXMgYWxzbyBubyBuZWVkIHRvIHNwbGl0IHRoZSBjb21taXQgbXNnIGludG8gc2Vj
dGlvbnMgbGlrZSBBbmFseXNpcywNClZlcmlmaWNhdGlvbiBldGMuIEp1c3QgZGVzY3JpYmUgdGhl
IHByb2JsZW0sIG1vdGl2YXRpb24gYmVoaW5kIGFkZHJlc3NpbmcNCkl0IGFuZCBob3cgaXQncyBz
b2x2ZWQuDQoNCkFzIHRoZSBwYXRjaCBsb29rcyBsaWtlIGZpeCwgcGxlYXNlIGFkZCBGaXhlcyB0
YWcgYW5kIGFkZCBwcm9wZXINCnRhcmdldCB0cmVlIHRvIHRoZSB0aXRsZQ0KDQpwbGVhc2UgcmVm
ZXIgdG8NCmh0dHBzOi8vZG9jcy5rZXJuZWwub3JnL3Byb2Nlc3MvbWFpbnRhaW5lci1uZXRkZXYu
aHRtbA0KaHR0cHM6Ly93d3cua2VybmVsLm9yZy9kb2MvaHRtbC92Ny4zL3Byb2Nlc3Mvc3VibWl0
dGluZy1wYXRjaGVzLmh0bWwNCg0KPi0tLQ0KPmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhl
cm5ldC9zaXMvc2lzMTkwLmMgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9zaXMvc2lzMTkwLmMNCj4t
LS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9zaXMvc2lzMTkwLmMNCj4rKysgYi9kcml2ZXJzL25l
dC9ldGhlcm5ldC9zaXMvc2lzMTkwLmMNCj5AQCAtMTI0Miw3ICsxMjQyLDcgQEANCj4gCWRpcnR5
X3R4ID0gdHAtPmRpcnR5X3R4Ow0KPiAJaWYgKCh0cC0+Y3VyX3R4IC0gTlVNX1RYX0RFU0MpID09
IGRpcnR5X3R4KSB7DQo+IAkJbmV0aWZfc3RvcF9xdWV1ZShkZXYpOw0KPi0JCXNtcF9ybWIoKTsN
Cj4rCQlzbXBfbWJfX2FmdGVyX2F0b21pYygpOw0KPiAJCWlmIChkaXJ0eV90eCAhPSB0cC0+ZGly
dHlfdHgpDQo+IAkJCW5ldGlmX3dha2VfcXVldWUoZGV2KTsNCj4gCX0NCj4NCj4NCj4NCg==
