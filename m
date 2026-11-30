Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055940;
	b=ceayjdwM7Mb2NOwsZgQhsgNZjrOWrw7dE1CatY1g4YXsNd+0hT74rpps290LCSfGGHFT
	 HdZYzA5EPvllANrQN8KV0Iu/eQRXZydxgYZb/dUFIpzr7whZDMLm0oJ/lE65ckuzenVqq
	 Iyx5RzZSkRg/EBn2bEwfUXv7ooNtbnPG+taMjh/xTJGBimIuT12EPv/fAJoHz44LaGGk6
	 byBxq52s15UqRDOEDYMffH56UOIe+uZ0rHVBtCUm16+FhUwaUOZBLb3inSXqZQmwBtAki
	 sslSCEm5amyzIBVAjYg2E+sJI01zE6qXwtHVwxgvlv1wL0mIEVmF3wXMyn/q9vagLeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/fk5LgFbe2VALFVhADhli8v8kX/ej4gSTWji9ngwBcU=;
	b=VTgg0uEHUiXFhenvude6URpu2K1fpThhQPezzFLnY9XpZiVEUsiyNApjV2poYuQhOUuF
	 4ZcBDLIrpR3AdhynHz+lKogDbxy96Dp+fXOAnskvkqbO8zvDwc5EUCCDCMJNwSgzG0Rzy
	 HHc6f97M/DiD7hxZDNPt6sA0aCozK9dCdyFvoxNCFT3XqpEVakbZGGHt1TfbHrKvN4gSo
	 6HSMxakfHLi07ujR4khkGN8OP1Igai1dKvphBNrISgdTtMjL9lCRQ+Jv0QlOHH3yBe5bI
	 ZhitysDv/8TC5zEnweuD2uN3JrPkrdDDa0MR3HdYhMeucP7shiLJwe2kri8UuCP+7oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=K9h4DLB0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF653606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF653606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=K9h4DLB0
Received: from pps.filterd (m0134425.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFixCl825356;
	Mon, 30 Nov 2026 16:25:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps0720; bh=/fk5LgFbe2VALFVhADhli8v8
	kX/ej4gSTWji9ngwBcU=; b=K9h4DLB0AJiOg3+HdwhlUTKlxCK+/nFD+vHHxDq0
	LCHpN+y3rKAHa+BOpfP9X3j76j5htBC5VArG3Jy8liHPgoQOJu/f2IoDOSg2FP3u
	1qY7zEApCdrr+sBrhkTUzmzUDIyoZQkwfQuFU8JiAHDuVsaPvkwgO3CQU1jY/1vc
	uif+szmmNc2R+ATGMNMaacVyzWg7WmRSv8fPSgrJpuuflCIA6uBwuMToGdKs0R32
	wOiltHaEsXyD7j0eU6uMYMQxFQEvZ3iSs620TVEAYXSJvkm/lJ6T35b6COZqffAW
	GMF++zWVDdzVbhobOWBLiskE99tZPvuaim/M2pRvMF49zQ==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4j9c2cgkkf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 16:25:07 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id D19FA1318A;
	Mon, 30 Nov 2026 16:25:04 +0000 (UTC)
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:25:04 -1200
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:25:04 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Mon, 30 Nov 2026 04:25:04 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Mon, 30 Nov
 2026 04:25:04 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ABmXT90r9v5y1GTNgjLWiped9T9MXsn0j6EyTWrDb7unK+aeFKr5kVZViENMXzQPyXHbeiHAONlKC+1/7g5CEUpuaGOVOKq8tgVvmG5+NJXx9j+8znjBQ2qrGkVawxpDAcAvUfflZ4dDEUI82ddi0+Xbh0YmoLnUWQDLnmGdltbI4yIhVupylV04xZv932oF4HspgbrISHjXqk5B0SoE26+VTOMljZVBHLhUlMGnPfOYpcnmRQcFFp1PeZTZqhrXODy/1K9hK/S19ZnnxNYlkEbni3SIhFrqlBUJImdvPgc5PoKalWSPH8WZ6vSfy+XVjGDTPV2VvKbv2Qq79sNOPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/fk5LgFbe2VALFVhADhli8v8kX/ej4gSTWji9ngwBcU=;
 b=lI5gFUmMuKc4Y1iA2Yt7uirj04GghCXGH4lqgE+2pG6+yEySvWqAxsList76Rp9fNDo6hUdy2niBa15Xw5btwiUDjvK0NY7uJSbQs7+Xa/foaWFEu+RPRyTmXzXrBhTnRK+I9xkwKyoHwYJ/eFkznmInFLrXt2U9cphDFuGvcMpjRjoPJ97iay+EZ85an5Z9fEB51Mc2aPOGeNSBmDV9bzRJYBrLIvj9uVqO8aYTKsxej8XKzAhOU0pjuEKJCDlcS4wxhZkX/DJ6AM6cMe4fN1wN7RrjRRlaWW9/Qgp4RYNj8OyEjEHpznttd5JSDHcVGioN0lKcn+0wgtIxqNSNwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by LV8PR84MB3769.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:1bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:25:02 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:25:02 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Srinivas Kandagatla <srini@kernel.org>, Orson Zhai <orsonzhai@gmail.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>
CC: Chunyan Zhang <zhang.lyra@gmail.com>,
        Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>,
        Freeman Liu <freeman.liu@unisoc.com>,
        "Maxime
 Ripard" <mripard@kernel.org>,
        James Hilliard <james.hilliard1@gmail.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Sanman Pradhan
	<psanman@juniper.net>
Subject: [PATCH v3 0/2] nvmem: validate access ranges and fix SPRD reads
Thread-Topic: [PATCH v3 0/2] nvmem: validate access ranges and fix SPRD reads
Thread-Index: AQHdgOdZVoL7YrIhzEuGgQINKwXD0w==
Date: Mon, 30 Nov 2026 16:25:01 +0000
Message-ID: <20261130162451.341453-1-sanman.pradhan@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|LV8PR84MB3769:EE_
x-ms-office365-filtering-correlation-id: f88488d1-85e4-443a-062c-08df4efe7c1b
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: aHlKsCh1eTTbzdhz7s9QClFB7LQDNLUrZpHTeBltb/sOheKJ3XEmU71KYVy+ffpyRnZcw/YQtOWJjlS8PLYTLeDlts937CIgrEwWc8TciBgHSRZ8Q734jAg5PojhkG2L88B6Lbp2+fTgLW4OlsYpyAyQ/vyWIf8aVkeIfgdTeNrDQaLtnIHTzWqGxFIg4Jp/xR5RLMoKFRqBWMohXew68bsBFDvmBDAiIrVVCmit3r+EyELXCPyjc28SOsKhGLhSNg7OthdmHXsy53jr+FuUrdJGw0isVnbQ90AZe5byX5IqqzA9NjnYatFXFT+9la23gVLxDOmY++zap9F98jPkMllTXc9RnWPxLF2gkPbbiZ8LrsnHMXQT33XJH7v0HltJtuUvJDNIOEsh4tkrRckvl2IyyA52DSOH1BB5o8hhxLEdgaWgROdCHZHdLgWHLSBQxdvR4x6R76k5VKPdl7MSLEsXkWFd4p7WmawbNKwxOfhlk+c6n64KsR81huF4/d0HcWQRtdp57bMreng3AM5LgGxr8Plyt8oqu9NknV6JHccxJVZ546fn9Fn7a/sd4LUsDt68PBGSVg5TBshvONn0XMS/zMB6KFYGmToTsiElAwcx1tqBQxKsXLCI7abBzlJDE7FHVZ1hDUSw7XlXWv1yyU2+GJLC6So+MUhkSQ98cKFzUhNEpkMVPzh01bqUgxKS
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VzNlZ2tDbVEyMTRMYlJnM3ZQNkdHWStEa0xXQmJzdmhyZFFkTWxlMi9KanFt?=
 =?utf-8?B?RWF6azExd2hoc3F1OWxpVkI3YkU0RnJJaXRaZ25PTUNMVHRNQnlWcmVINm45?=
 =?utf-8?B?ZDJjSGNmNHk1QUhCdkplS2ZOWVhzRmN2RXdZc3VRaGpPUXFuM0liZlRvVkxj?=
 =?utf-8?B?MXJ6ZDVmNjVCdFFId3JIcnRQWjdUWitPWTdYeDJ0TWVnMGRObHFVMENqS2Ix?=
 =?utf-8?B?VFJDMjc2U003Y2pWT3RpNHFsR2hJRWJ2bllzU3l4VzNaOWJvb1d6b1h2ei9V?=
 =?utf-8?B?T3c5eHppVUM2Qk80N2trMThTTEovaGxhYk5NeEZ6NlZDbDlUQnpKdDNqdWVo?=
 =?utf-8?B?Qi9ieFA1cFphVWIza0dCWko3YVZYTWlvdjBOajh0ZTVLb241UTlrVEN1VkJC?=
 =?utf-8?B?TUJVVitxV3JERzdDNjNNemVKMTJtL0RSdWN0VzNsUEY2K1hDNTBoMGU3WW1Z?=
 =?utf-8?B?QTgwK2xZSTJpbXlVTjhud25GYnhOdHlGWmJ5TWQyamN2Rnh0UUpLM21ZU2Q4?=
 =?utf-8?B?VThTMlZWbHQyL0YzV0h1WWlMVzNwUFV4VG9obHFremVYN0FkMzhCQ0U5ME5P?=
 =?utf-8?B?YWlFV0JGaFd6YlYvUStOMnl1YlBwWUZhT2VZRmpHVkg1ODkwbWNhWk9aWllT?=
 =?utf-8?B?WVFVQm1GRzdzbXRkWjVuT0JhZDR6Qit1bGdDM3NBU0h6V01iRmRCOWlrUklN?=
 =?utf-8?B?b1gyWHFjWXAvQjlCVTQ1ZkJzU25DTXp0akJhKzg0STBJU0hYY2JrOEtiZDNx?=
 =?utf-8?B?MWtHNGlGS2J3cURyeUVEdXAxNXJCV082MGZyd0NFY2pFRXRkWTRCUWRKbGNo?=
 =?utf-8?B?Sm5VN2t0eTVoakRJZUdqbGo5RDFHV2F5cFFYZnl5bkIydjJnWkhDVlR0Zm5B?=
 =?utf-8?B?US9jUnR5Y3czTWhHWGRQQnI4eWd2VlhqakJQMlRyVXk4Sk5Fd29HTkFhaFpN?=
 =?utf-8?B?M2pQRWtNRHFKdElkTVpDU0lJVXN5TjdmM0I1d1NXbnNYSGExYWpFbmNrOWhL?=
 =?utf-8?B?SmNVekt5UFNOY2tnbFpNN3ZsK1JZWUxadWxFdW9PYVRlZGo5MjRMYTIyMXYz?=
 =?utf-8?B?dkZ6WFNZdUhwamJ2eDJ2RWd4MWJpZW5wWWlzWnFsSzE2Y3dyMk00YWZzMmFN?=
 =?utf-8?B?bEp2bndmWkdqMFBwc2pUMkU0LzZhaGt2OTZMUWt4MVljMStrNnZjcDAwTSsw?=
 =?utf-8?B?N3VUalNvV1R5bTFKSnE3eHRhcThRUG1OMTRTWWdwVzQ5TWZuSENkSHF5NStK?=
 =?utf-8?B?azlyVUtlMHAzd096Y1N0SFJ5MldzSEh1T1JnQ0dkbG9Za0FQYzFydmFrSFc0?=
 =?utf-8?B?UmY5Z2lWSFFobDVUV2FCK1g1bHB3VEhFdU14bEhvMmZJcTZJMXNZV2h2bFZa?=
 =?utf-8?B?YnFRcGo3RThkenlJNDduMnZsakU4WFFwTGF3R3BIemFnYVFmKzQvNDc4TitE?=
 =?utf-8?B?c3A1eXQybVMzN0NrRlZnVlN2ZEw4ekJwSTd1ajAyYVhTMUdXbWRpeUx1Zk5V?=
 =?utf-8?B?S0NkdFlFR01LUWVsTktTR3N3Nm5LZU5CejZlZ0ZQUHVUWnVPdVNiNFo3YnNB?=
 =?utf-8?B?NlpNNFdmcFlXaUNidW55Tk5JRFlNYXVuRUVBUkhTWEtjRjhJQzFhYit5cEJ1?=
 =?utf-8?B?NE1iUmZWR1k5MUIwQnNrOXBPTVFWM3RTeVpwQmlibFdVZHd1cVl3azQwYk5D?=
 =?utf-8?B?dEdIeDVQNnRlOEtEOSt5cnhKM3IzYUs3TTdlVTYyWVlHWm5RSllDR1dsVWRw?=
 =?utf-8?B?cXMxWUE0K0FIdVA0NTVNUnd3MnVoQ2x1YWF6dXlpYmkzMi83cjRnSlRTMG5y?=
 =?utf-8?B?ckhxSkMyRXZGRFU2WmZkUmZOYzR0VS96U2ZJNGdGcmlTVVFmRnRtSUhCakpI?=
 =?utf-8?B?TnRZYkNHL1BnKzlNOEYwaDZwazc1eVVLM3FVY0s1VmF6L1NaQ0ZQdENsMmxi?=
 =?utf-8?B?MFpHWWtGU3hSNkMrTGhyV3RVMmNjd0xJZjhGWW85c0VmdmZWaE9vVU9mZTZW?=
 =?utf-8?B?UTAzNmxIaGp5bEhSOTYvd0dhdVYrT05uWmhqN09QWEllbm1hUDRSK2MwTi9t?=
 =?utf-8?B?YkdEVDIvQkZZeXV0emxBRjNPSGpDQmliQmFLZjlxNHRCZ2lIVkJSU1h5NVN6?=
 =?utf-8?B?a09WNkZ5NlJBRXV3MzhtR0JSUVhRTzRoL2NEaHI2VUVGQXJpRGc0TDdDVW0y?=
 =?utf-8?B?Q2RwdHlPRCtSME5CaU1DaEpBT2xNNVRDMnFFU1d1dUdyNGk0UFpXQzJBUUFF?=
 =?utf-8?B?SHU1TGxnLzRZWmhoakZ1eHhDZHBOTklpSkVMZ0VjTlVDTVpxNEJGQlM0NXZX?=
 =?utf-8?B?RWJYaXpabi81ekwyNFRCVSt4UXAwZGQrVkRHVE1lL2dYMGNnVUpkUT09?=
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
X-Exchange-RoutingPolicyChecked: MiJtJMlSSNgn3yW5mJ2oZvsIHbaQZL+P73+GnaHwCDcr1ZGCcP1wkGntCmEOO1eocUnJY3vfa+NwTtuC3B6tyKkSidfIhWlE59uqjfYZorWe7FuwiVc5bsba6r20Gpc9UeP2yFSARQ4FJMsnTaIM6K5O2M4XUVvFJ0lH5tESWfujdudvs16Sd8T36Gdtx5dlZvBVQu9NC5GcOQeYSWZU/klt5bmH1x22qVwY+/c+VllaoKNwa38Oec5ziADYnwy8U/AhF+ipHn9MPj1T3G6PThRLkCHRuqHobvuCg+69jrBm0xoyR3wrQN61+zHgpMM/WMke+iogmGAN4v0lrKesqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f88488d1-85e4-443a-062c-08df4efe7c1b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:25:01.9798
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kSfl8/n0IdvlbeITfptlMMQGCbSkHwDzMLBiL0er/sXY7xg8HxsrlT4xwBeYs7WpdQG2DOU6bPKvrrsH0B6LJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3769
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX6Pf0QFGbowNw
 HZU8PtwKwQOtLquDvbbIaPQON2yUvjwVMOL8AT9PJwwUhCh9w3ferV4+ZBlQvbonh99YKpm8BYV
 gOH/ybSVfKEk7OkjAwhep7/SGwxSdtU=
X-Proofpoint-GUID: 2knGjvrDMmCgKzm1zfrmqpjVk2sq5Kez
X-Authority-Analysis: v=2.4 cv=BoIIUoX5 c=1 sm=1 tr=0 ts=6b0da364 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ZSrvDirOKP4VPF05hnFf:22
 a=VwQbUJbxAAAA:8 a=MvuuwTCpAAAA:8 a=OUXY8nFuAAAA:8 a=22ScvVGtdhjZOS8ywrMA:9
 a=QEXdDO2ut3YA:10 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-ORIG-GUID: WXkGmxEWX_kRczld8Gjg3D0LO9y9VeZk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX4cJMHgzToskG
 Kbp1qA/rzbuI19AZ9UP8TU403RW7svhde9zpb0dSErf0uaHDjo/Dl/m5jlAQ9CQ7nWTO81necg+
 n7I7yA6eFNAQSUvPJfFwfJjYbqHmyAAwiO6MKVi4tVGZML49Ps0237Isq7E+KA7cwAwOpFg9Yh5
 6sz8dERnwGhoy5XmDs/iJPfW0FH54sOaFb+Hrrqs21QwKvytMeOtWGb7p+TddT2UUeU5tSO0CD+
 Z2Q5DG9jhgHw8s62vQCZ5w22J/zueM2jZJv3XzIZY5TB4Kie1lUMI/fYBqEtGOLuuhbKNrBctlP
 3HD+yTBo3gGoALjKEV4yWgBY8+HalPQiOZoj/9td7ebyg5QektGncEQQQw6nzyOVoLC3d7cNdDS
 sLTlLG5t5rhvtkbuUC3c60y/LKb0JbPJp3I9WuFWPpohUQxESIVhMNWeMOx1kufBuUeTlmNaZ4F
 hb5lPbWmG/nlCVNVnMw==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 clxscore=1011 adultscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300065

RnJvbTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+CgpQYXRjaCAxIGFkZHMg
YSBkZXZpY2Utc2l6ZSBib3VuZHMgY2hlY2sgdG8gdGhlIG52bWVtIGNvcmUsIHNvIGFuCm91dC1v
Zi1yYW5nZSByZXF1ZXN0IGlzIHJlamVjdGVkIGJlZm9yZSBpdCByZWFjaGVzIGEgcHJvdmlkZXIu
IHYxCm9wZW4tY29kZWQgdGhpcyBjaGVjayBpbiB0aGUgc3ByZCBkcml2ZXI7IHNpbmNlIHYyIGl0
IGlzIGluIHRoZSBjb3JlCmluc3RlYWQuCgpQYXRjaCAyIGZpeGVzIHNwcmRfZWZ1c2VfcmVhZCgp
LCB3aGljaCByZWFkcyBvbmUgZm91ci1ieXRlIGJsb2NrIGJ1dApjb3BpZXMgdGhlIGNhbGxlcidz
IGZ1bGwgbGVuZ3RoIGZyb20gdGhhdCBzdGFjayB2YXJpYWJsZSwgYW5kIG5ldmVyCmFkdmFuY2Vz
IHBhc3QgdGhlIGZpcnN0IGJsb2NrLiBJdHMgcHJvdmlkZXItc2lkZSByYW5nZSBjaGVjayBpcyBy
ZW1vdmVkCmluIGZhdm91ciBvZiBwYXRjaCAxLCBzbyBwYXRjaCAyIHNob3VsZCBiZSBhcHBsaWVk
IGFmdGVyIHBhdGNoIDE6CndpdGhvdXQgdGhlIGNvcmUgY2hlY2sgYW4gb3V0LW9mLXJhbmdlIGlu
LWtlcm5lbCByZXF1ZXN0IHdvdWxkIGxldCB0aGUKbmV3IGJsb2NrIGxvb3AgcmVhZCBwYXN0IHRo
ZSBlRnVzZSByZWdpb24uCgpCb3RoIHBhdGNoZXMgYXJlIGNvbXBpbGUtdGVzdGVkIG9ubHkuIE5v
IFNwcmVhZHRydW0gZUZ1c2UgaGFyZHdhcmUgd2FzCmF2YWlsYWJsZSBmb3IgcnVudGltZSB0ZXN0
aW5nLiBUaGUgYm91bmRzIGNoZWNrIGludGVudGlvbmFsbHkgcGVybWl0cyBhCnplcm8tbGVuZ3Ro
IGFjY2VzcyBhdCBvZmZzZXQgPT0gc2l6ZSBhbmQgcmVqZWN0cyBhbGwgcmFuZ2VzIGV4dGVuZGlu
ZwpwYXN0IHRoZSBkZXZpY2Ugc2l6ZS4KCkNoYW5nZXMgaW4gdjM6Ci0gUmViYXNlIG9udG8gbnZt
ZW0tbmV4dCAoZm9yLW5leHQpLCBhcyByZXF1ZXN0ZWQgYnkgU3Jpbml2YXMuCi0gUGF0Y2ggMTog
bnZtZW0tbmV4dCByZXdvcmtlZCB0aGUgYWNjZXNzIHBhdGhzLCBhbmQgY2VsbCByZWFkcyBhbmQK
ICB3cml0ZXMgbm8gbG9uZ2VyIGdvIHRocm91Z2ggbnZtZW1fcmVnX3JlYWQoKS9udm1lbV9yZWdf
d3JpdGUoKS4gTW92ZQogIHRoZSBjaGVjayBpbnRvIG52bWVtX2FjY2Vzc19sb2NrZWQoKSwgd2hp
Y2ggZXZlcnkgZGV2aWNlIGFuZCBjZWxsCiAgYWNjZXNzIG5vdyBwYXNzZXMgdGhyb3VnaCwgc28g
dGhlIGNvdmVyYWdlIGlzIHRoZSBzYW1lIGFzIGluIHYyLgotIFBhdGNoIDI6IG5vIGNoYW5nZS4K
CkNoYW5nZXMgaW4gdjI6Ci0gQWRkIHRoZSByYW5nZSBjaGVjayBpbiB0aGUgbnZtZW0gY29yZSBp
bnN0ZWFkIG9mIHRoZSBzcHJkIHByb3ZpZGVyCiAgKG5ldyBwYXRjaCAxKSwgYXMgc3VnZ2VzdGVk
IGJ5IFNyaW5pdmFzLgotIFBhdGNoIDI6IGRyb3AgdGhlIHByb3ZpZGVyLXNpZGUgcmFuZ2UgY2hl
Y2ssIHF1YWxpZnkgdGhlIHN5c2ZzIG5vdGUKICB3aXRoIENPTkZJR19OVk1FTV9TWVNGUywgYW5k
IHVzZSBtaW4oKSBpbnN0ZWFkIG9mIG1pbl90KCkuCgpMaW5rIHRvIHYyOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9hbGwvMjAyNjA5MjExNjUwNTUuNDIxOTMzLTEtc2FubWFuLnByYWRoYW5AaHBl
LmNvbS8KTGluayB0byB2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwOTA0MDAz
ODE1LjQ2MjM1Mi0xLXNhbm1hbi5wcmFkaGFuQGhwZS5jb20vCgpTYW5tYW4gUHJhZGhhbiAoMik6
CiAgbnZtZW06IGNvcmU6IHJlamVjdCByZWFkcyBhbmQgd3JpdGVzIGJleW9uZCB0aGUgZGV2aWNl
IHNpemUKICBudm1lbTogc3ByZDogZml4IG91dC1vZi1ib3VuZHMgcmVhZCBpbiBzcHJkX2VmdXNl
X3JlYWQoKQoKIGRyaXZlcnMvbnZtZW0vY29yZS5jICAgICAgIHwgIDMgKysrCiBkcml2ZXJzL252
bWVtL3NwcmQtZWZ1c2UuYyB8IDE3ICsrKysrKysrKysrKysrLS0tCiAyIGZpbGVzIGNoYW5nZWQs
IDE3IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDljOTM4Zjhh
YTgyNDQwMDljZWQ2YTg2MThiYWM4NTgzYWQ0OWIzOGEKLS0gCjIuMzQuMQoK
