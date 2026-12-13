Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188343;
	b=dWE5SNKTo924mJTUm+X5rVwQVOqUfsJQb+by511K+rp8gC2TU0PMVdq61fYWFdqtxd/H
	 ursqzxwZQtHk7ydhkCu66Xwsu098vQz4eK/s4m22/dH8suuH7Y3p5eQg0MGA2Sk621XZV
	 I1hvhRaWlOLvlwufJV6GClAXwWBYD874AlMTbgSFCF8lN+tuUF8nzoSx/KqxFcl3+7uxI
	 gX8qbjhu7Lr/mhvfNCU1SNyWxD4mCe3aYt3htFpkwkbBU6uCCKXd7Ao4EloxO0qWAaBTI
	 zZg33Of3sjUjERLp9DtmNQixu0BemYC2LGnBeyf9isdnjiHrq/OgyG+f6N65l1aZt0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188343;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yu4rMkHv2JRW9CJBRxogUvMmTYXe1h3TKB2I3PzJDBQ=;
	b=u/faUnSSg8K2jLhcRLwGeytLF/C1CY2ZzonCbSv44fuWUmtmnR7/s6tB1jeJJOyxyptV
	 M+bKupAqm0Rsgw3Y5ttX+EvRrDi+s9rKm4GrTFasQYlljDuZ2p6By0ZmQyH16XWsg98DJ
	 jLz0JBw4vRkilpjN1RgWPAdXXTtR4Hjt2iDgJez/xKSm0Kr0r2aW3fT1OlKBoTn+6J1ku
	 JMEQ66Vps14VaaEuBjI4O0Kuz98ByKz/PntV7CR2hcBJcyogpXtfVZnfjcpoVowuoItyB
	 VLWC35qENn6aZ7rG84LewhWeSMOim+cBKJO65wudYI1HQL2YcDIJPoZnzhJ3Dm4poxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tnXtyIRR;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xygjDSUI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5EF606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=tnXtyIRR;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=xygjDSUI
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDD8ojb1117123;
	Sun, 13 Dec 2026 13:58:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=yu4rMkHv2JRW9CJBRxogUvMmTYXe1h3TKB2I3PzJDBQ=; b=tnXtyIR
	RixOGjUqlzsTMGvKIsB3a8C6lZU3JjurcuNaJVcG+cnX3C6XfVWHX9+8e45AOUrF
	fMQPSVncaKEnjomCjL2e6ZLMCsXYZ9B3TQr8hw98jx6mvm2Bs4GERrVWTPTmiblh
	MYUhS+dAR4Xx1fo8Y0i4B1ywqYf+MbI/4jSNZGS6j4HwugzntjuMKQEepB09uLS2
	X+zxifqqqbMW5vWgFOExPumhnrSo131NeeK6AkQtkGuQGLmgZsPQ7KCW1SUl8sZB
	MhwxBq9sR+yWZN8T9TBqkxzq0wlimZOcIYl87jGruoRDEZqY5dGHZNHS5mCfKkOH
	bZFnVBJom0Hs0Jg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=yu4rM
	kHv2JRW9CJBRxogUvMmTYXe1h3TKB2I3PzJDBQ=; b=xygjDSUIqGPd67t62YMBl
	b6W+XC8R25VFRd36w/JgqthFz4zeo6myhEIQm27ZgW7Cmn5TIQWTAxRMYfQ10f6I
	mcfJizqwf9/IbA6xuw8xbp2nWrs3ILscQ2xxPCzlL2cOPpYvH9pMpd6MjH3UCyxU
	u1b0Wr/hz8MwtUI1unrESZP4HepGFhYSvzrD5+NR9AXMIJYeJIb1NVDbLzQRfSCC
	D4xp+ecB/YR4v/TZBFd2tD5qnFbKdAqU4nbMvB5y5mKy++w5UpT+kM9gjQs91/WH
	oQeZP5IFrgygwoNL9NLPGvcql1gr+la5o4lUYGEMT6LtWG2dLMxdP/AmhaGzDvCs
	A==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010040.outbound.protection.outlook.com [52.101.201.40])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jh103d2d7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 13:58:39 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FsdvlZzZwb+wxat2aTLbQBkN5XQyzuMcZw/XUwn4AEg7WGkwpMGUnRh9N0C9DVIoaiZnqzq9Q789zjHti+0r+XQadPGPT8nOCGMGdq+ts3KrVL65smZxcJL6J7UTnpnXKJLgylrpjcGswSA8oDSnu/NCxQsTae/7mRI5Fc3Fkob4u5wPkZWT8xg7+cf8cGnLGcc52Kfg/w7YRmiXPotxd01vdlT+TmPLJgnQUxdH8+G5kX2tFRvu6dC87ujCQNNLxiDkSsvEA5KYvmeHUGiyq81i0kh9tiYnv9gVgcWd+MDk1K1vlUqbgstWyH0fPzUKRIWXNrcUQnqNuNE392ruXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yu4rMkHv2JRW9CJBRxogUvMmTYXe1h3TKB2I3PzJDBQ=;
 b=OcF5DEnSUR7HNYUMRie/Qs8kbyvkanVGIIQpcaupoch7OMKGZW8jtUNq7q9oDDJyx3U9b17Pw9bHfrhOtD+h90IufNBAqhIbDk+fwbQ8AO2a5j/3CMGLryTNgQTk//L8pzTM+SC0PJfMdgQ4t6e4dbPX454egMPuRxJ8KV6wBjjTRf2CBsV4vQSjK9Lx9yXCuadSwvuiDT0uKhlUQkSBYb94NqWZ+RZpIDaOxbSjY/sLpfMqoi1GMa5uzvuFoeYUX1P768FXoLTvWdPyOdbkLx+LHsuzvlREmcC+qD/47zdBuYXL9QVF3gM1iBnk7egCf3slvDE6+fwP7VSCrXFCpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA3PR03MB773734.namprd03.prod.outlook.com (2603:10b6:806:536::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sun, 13 Dec
 2026 18:58:38 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 18:58:38 +0000
Date: Sun, 13 Dec 2026 19:58:34 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Linus Walleij <linusw@kernel.org>, Fabio Forni <development@redaril.me>
Cc: Peter Rosin <peda@lysator.liu.se>, Frank Li <Frank.Li@nxp.com>,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mux: consumer: define stub for
 devm_mux_state_get_from_np()
Message-ID: <ax7nkn6SiEsz9P5W@analog.com>
References: <20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com>
 <CAD++jLmhkx_n2bnuVwUDtW4ZyiXc_5GZRbup3juZ52uFNh8Zgw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmhkx_n2bnuVwUDtW4ZyiXc_5GZRbup3juZ52uFNh8Zgw@mail.gmail.com>
X-ClientProxiedBy: FR0P281CA0180.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b4::10) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA3PR03MB773734:EE_
X-MS-Office365-Filtering-Correlation-Id: 0310f379-a14e-4fe6-c70d-08df594b18b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cCpyxcGhvtXzHu2gnYKQblWO9eEkzjb6z5iUD+i7FIE32LJdTuki3xYnW7uEF+2lyFwrhLjUowXvgwVYyGVglw2m4Jj/6lmPfWCzeQj1yQkJRFcdeCiKYOfkgqtDlrqigij+EdKHiO3/Wgr6D2asAKUwJdrZqd1BoR48JaoAn9Jai4H8LSvE2v1pY7U2MrMCoZ1oh7wo0CeagVnqoY9Vexte7eg5KPdwIsaKbonEP0Hee/bnLwiRlE8YJkLBzHb9Wqzi+77Bt52Ooj6nUbhDcTs3yhQDK6YGzWpmKLkdv/14Anveha+NeSaiUZyvBe/ZnEN8b934yC3trU2AKPcXFC6t6qlk5H1GKqWHYiP5R7wKeFWL5BUcGS2z1lRHcJqKPHviMUGCGu/18xD2H71UvzSEJNZswYw86bdXyS45Cthsqzn+GqPX9Ht3weffknIa46xybkAdky4ATOdzwpw5cMjcwaSo+GAMy2UUcbwp1KgaacoWwoxPVeD0oNWHq9VoqY5SAiKM9G2z9zsvotqyhAFf+MJYheuP0a5g+pz3VuPlfrUrxzxtD0QgwAsr18yMuBNxmzcLOe2x95UQtISS6247S19OCmRDILrQTmuF9y+GQdRLJtCJl01iGt9v2hUT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dGdRZEVKUm9aK09zaWFlSjdtVkZ6WmdqQjh6UWd3Q3d2eWdqT0prY0hUVW1M?=
 =?utf-8?B?ZG5QSlJMaFMzaGVxMFptU3hOSlc5ME1JQ25JY1VlUGprQnFRV2h0ekpiNkVY?=
 =?utf-8?B?TEx3ejFhQ2FaRklwR3Y0dUxvbjNsZ2plS0lQRGozN2l4Uld0Q0tBdUUyazgz?=
 =?utf-8?B?Q29TdDRTMGlZRngrRFN6eXdrQi84aVl0VHJheFlBWEt0UE9WL1Y0VjRsb3d2?=
 =?utf-8?B?L3NDM09BTmpDY25VTjdMcGhMWTYyNFlmaVhYejRDditGWlJSbTFMbEI1VTk4?=
 =?utf-8?B?aGVuZEJBeURkd01lMVVFamZ2d1U1di91aDd4Sk5Hb0xsa3dYbmRpUXdOdnVz?=
 =?utf-8?B?cWZFenlaWGtPUUkyUW43ZHI3cTIyQnNkV0RKNzlxMGQyOWluUTFSVyswM2Vt?=
 =?utf-8?B?YVorSC9GM3BXZHJ6ek9INzdIQ1V4aGhtWFFTTjhQWWlyNWdpNlNLanZ0TFdM?=
 =?utf-8?B?QnNrdXBtUEp5WERjbVZvbUVNcjB6UDZBblNFQVJ3Y21uSDNvc0w5cmcvaHEr?=
 =?utf-8?B?Uk5xZWhkS2l6NzdqVDhiY3p3bWJpNkxLODJ6cXBvZDNLdC9GcnZhMkhUSlJm?=
 =?utf-8?B?R0krNVJZZnFzSldkUTZZcXd0b0VmU09GM0p3dk5zZnNsQ2VWVFdWZy9yRnJB?=
 =?utf-8?B?ZlZRRjZzc3dCL0FyZ3I2ZnhuOCtmckNFc1Nud0VPQ2JDVkR5cHc2QkN6NEtL?=
 =?utf-8?B?Z0NJaHlBOENRdTNXOUZrNG84aGRNNFB3VytoUSthT2FjTG5hcWtjcWUxWGJS?=
 =?utf-8?B?Vnl2Yi9uK3lPSUJFU25pN3ZkU09yZXZ0bnVsSDRiSGF6bGE1c01EWnBJQlNH?=
 =?utf-8?B?d2IzNkZmdXNxSENMMUduU0dzdTlCRVpJaWxSTkRQeVFOVXFGYzFEREJNUm04?=
 =?utf-8?B?Q2w4VkRMNWZtSHp1ZkpWQTZrVjJ3SVBUSitDNW5PRzZuSUpkUkdlZlA4SWl5?=
 =?utf-8?B?anprZFVaMnljckp2eGtLZGdKYkJUYmxWUjhUN3V2MG1BMUYyVThCMkVUdFlr?=
 =?utf-8?B?b1h3NVF4K1AxMUJER3dPNFZqbGhNZVFKcml2RHA0TkJYd3dlbUdNNE9kcy9J?=
 =?utf-8?B?RWVwVEx5VGVDQkVDNVRLckNoa3dmRjdYdE01QmdQTHVRaWZCKzdOSEE4UW5I?=
 =?utf-8?B?WW1iR1VrTjMvTU8wajJmRkduN3NsUXdPSmFvY1VCbk9JOXpTYU5HTkdkekpa?=
 =?utf-8?B?Lzdpck9QWlVKSVJKZE5vOXlpWFdCa3VWWHpDSmhaTXRtZ1lSaFhrOEtKKytj?=
 =?utf-8?B?c3BSUEdSY2ZUWHpibGJmb2x2Y0MyUlJKclJWUlBMd0EzT3dHOUR4Ym1UMmtK?=
 =?utf-8?B?ZUh4QVZHM1dSRUhIU2UwZzhkMTZkSHBBb0UwQjE4US9MVFh4d0ltRk91R04r?=
 =?utf-8?B?U1ROdit0WnlFd2xNSFJzakxuckdaMkxaVlNBM3BXa095S1dCcXE0L0NOOVF0?=
 =?utf-8?B?T3cwbU9NRmJRd1BBYXZ6VVFsSXE2dGY4NTlUcmdVUTBLRERmWE5UUVZYNXNu?=
 =?utf-8?B?MmNXbGlnU3ZGOWQxa2hLOEVIZjhwQUdKUlZDRDFRdlNYbGw5NnJIcDdHeVZ4?=
 =?utf-8?B?Vm5wV3NyOUxBVUZaQzdyL3h5NVh6Z0VhWWtxSVlOZmpDTGxCNHFvUnNFZFhr?=
 =?utf-8?B?QjZIMSswUU56emVNSGx1ZUJRRHlHWVltZjIxcFV2U3A5SVQ2VjA2Nnd1VC9j?=
 =?utf-8?B?RUZMVWFyaWdIOHNOQTcrMGJJaU8wNis5L1NwMGYxMlpubGdOZEhaOGRtL0ZG?=
 =?utf-8?B?Umo4NG5MTnVSTWJPTTB1cTF4ZUNnOXR2RzZPVUJBS1hkMzJTcHEwcmxLbmh6?=
 =?utf-8?B?UmFMVlRTM29pVnEwTDFoMVM3WDZkR2RhSERlQ3VEdkhNWUl5aXo2ZkJmZ3VU?=
 =?utf-8?B?QUZpTFl1U1NuQlhjcWptQyt0ZnRIdm5yTmtmc3RlajZWanZTbks5U0ZRY256?=
 =?utf-8?B?cE1vOGFJUWlneWh6U2NWY0djL2hyRFF4TjVCSVNiZllGZFV1LzBENEJjeTlu?=
 =?utf-8?B?V1EwSXplbm54a0VzMjZUTFliNGsyRk95anJPcnJvMlVGTGJweWJnamcvbSs5?=
 =?utf-8?B?NEdvd25jdEpGU1BjOG5iT2FYMEUzVmR1bDZZQkpLRHNBRnV2YkhEYmVhN013?=
 =?utf-8?B?SHZ1N1dqWG5ENkh3SG91K1E5eXZuMTNuaFJTby9xeTlQR1RLM0pqUjlkYzVL?=
 =?utf-8?B?SXphNTlIVWJ6WWhQeWJUVFlYeE9Gc29GVWg3V1M5OC9jczRrdVV0WXRSUWUz?=
 =?utf-8?B?M3NsVUtBREMzNm1vTjJvbGx2MnhRL0RLVTBqSE9ZdFJlYTdPMU9rVjlLbUFU?=
 =?utf-8?B?dmN0Q1F4UnErVXIva1VLRGN1RElRY0pMWkVLUlFpTWNmWkEyWkdMUT09?=
X-Exchange-RoutingPolicyChecked:
	ERYgyy3J5X+o9H0kM9AVZIYQAIuJUKmUpJQK0fWkdvCtlwNuq+65Wr7PYsOKKu5A/f7UCTGWX9Ai54h7d1CWHp4mIT0435rf3cJjf6+U/aGxNMrOOxW4fgXUGc04HuBOn1F+7becTAzymi8wy4/KUkThu0GH3lbUGtwF1U2ZywfP0Cdwd8fuMjGoOduYv8y6sMWXYOUWWm3szkC1CUli2Z/v/FTGdlYT0l3CMTSM2S0LBTip9d4wRZKKsE4z0NlyzH11jcaZ40a9HbuqaCRLWgHqeL/TiRT6/q94ay64AD4B3RA+XrWE2obxrRYMaxkOet3FucUxI65ziGcyDcbKaw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0310f379-a14e-4fe6-c70d-08df594b18b3
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:58:38.2679
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L8XXj+gEIYfPzTxLqTVZ3Ne4X5JrXxCYDmNy7ljXVY/NPMzXTneOyWbvThaP0Yncc0ExjJlPU/dQRGLrkMjP6SL/pr6ofspRmhsJ7sD/2c8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB773734
X-Proofpoint-GUID: sDd6kYSIRM2sGZjuqxYspHpFrlkL6et7
X-Proofpoint-ORIG-GUID: sDd6kYSIRM2sGZjuqxYspHpFrlkL6et7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfXw8NqGaCGXjbA
 g/LXHTOUA28D7y4Ien/lLfg4E26Zd8wDW1ZxOU6uVETgDAxqGEqX8RKG6Wr0Kj0Sqrxz1yBboPh
 LRGAMfMTb+96oUzqQlu0sfImreVN37VCQbG4ns+KGzKx8pkKJrUkFb+87ZhWgOs5/uUj7cybJbj
 eAjiuO+9tGoitI++NosicYrPryoM15+bGTXyxoTPa3Dmmg4LkCmcL4DVRtlZFfNxBywmsccD9XJ
 H7S6i4XuvcG03PQ/qSBL5tRhcDo1m8BE9ISZ81paOsPa0sSbT6pUtxKYqTSM70Rv1n7WNHplUFY
 wlnbvBe6VXiNp2jE4dCb6KVMBIzTYSZIw6lCfWEPd7b66dUANEazlqwTzo/JHpwV379tXkhU5p8
 xD2ra+8yfwlI3gcPO1orqyja6JmINB0Fxrb/5bH8GenaO4It6WYDNo3Z2D5hd6yeWDfbzyW48Ww
 nkmRsH8m5R5kP5xwspg==
X-Authority-Analysis: v=2.4 cv=Wpm+otfv c=1 sm=1 tr=0 ts=6b1eeadf cx=c_pps
 a=TO2QspbEOyvqwnNCDF3LgQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=_6IrBItTarpgtED9tOEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX/m/h/eY9asBl
 nXmdIvHD4FDq1av37pN2s1H6Jq+6Dm4wntLnB+/FKBmxbrb4Tpr/hXbqOBzH5mOsoo6RwrvdNDU
 2s/siqAeUQ5cSuczLTBu3XnDn4V4OceqGl+biop9H09FgTo1JEUD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130074

Hi Linus,

On Sun, Dec 13, 2026 at 07:01:11PM +0100, Linus Walleij wrote:
> Hi Alvin,
> 
> thanks for your patch!
> 
> On Sat, Dec 12, 2026 at 4:26 PM Alvin Šipraga <alvin.sipraga@analog.com> wrote:
> 
> > diff --git a/include/linux/mux/consumer.h b/include/linux/mux/consumer.h
> > index 449e38e6e2c5..3921601fc394 100644
> > --- a/include/linux/mux/consumer.h
> > +++ b/include/linux/mux/consumer.h
> > @@ -142,7 +142,8 @@ static inline struct mux_control *devm_mux_control_get(struct device *dev, const
> >  {
> >         return ERR_PTR(-EOPNOTSUPP);
> >  }
> > -static inline struct mux_state *devm_mux_state_get(struct device *dev, const char *mux_name)
> > +static inline struct mux_state *
> > +devm_mux_state_get_from_np(struct device *dev, const char *mux_name, struct device_node *np)
> 
> This is problematic because struct device_node is defined in <linux/of.h>
> so at a minimum you need to include this and use
> something like #if IS_ENABLED(OF) around the code.

Ahh yes, then this is also no good!

> 
> If you want something that is neutral and works also on ACPI
> systems you need to use fwnode from <linux/fwnode.h>
> which will fall back to whatever hw description is used
> on the target system.

Yes, and Fabio has a longstanding series which converts the mux API to
use fwnode:

https://lore.kernel.org/all/20261128-mux_fwnode-v5-0-6689b52f3800@redaril.me/

I just checked it again and it seems good to go.

I'll wait for Fabio's changes to land and then resend this patch. Or
Fabio can roll it into his series if he wants to do that, fine with me.

That said, it seems Peter is not too active in accepting mux changes
these days, so it could take some time. But this is a very minor issue
so it can certainly wait.

> 
> But I'm confused because that seemed to be what the
> blamed patch set was using... so now I don't know what
> this is.

Did you mix up the Fixes commit with Fabio's (unmerged) series I linked
below-the-line? Otherwise I'm not sure what confused you.

Anyways thx for the quick review!

Kind regards,
Alvin
