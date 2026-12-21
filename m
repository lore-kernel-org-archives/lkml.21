Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869681;
	b=iSMH00LA+2IvAu7v7l7O8fVgNxT/ZXzS0Zd9Giw8VZQ3iud3La8zIGZ+wQwewpesTf4P
	 /JtCY3hLgCLFEmuX5wyQtx6FUaLfkqp29IFbIwOOx7AhCyePXqrcyLdmAGRe9h4vwCD/r
	 K6j0rEfRPTsk1fOrb+78UjQqkz3+PXCqw8an7WC6CGp/y4Cp1n6Bsrr+FD5ckKFSwM460
	 P1kahql42WKUPikZsuE7eR8FOroVcOj18GBh1Qzw3+FG7r9Q2bjusLmJkJtTmQpw31Xtj
	 0WLETsrygIqZfLHfZTRFdquUxOnD3UUBB/IYhwoDC2vVdeYg4bD3JlSRA/l6nuZNRXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869681;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wFiVEgXpyHLwNrFbP6+wR9MK1kmV6OYMNFtbJXTigh4=;
	b=2Cd0nEz5gAax4+dIq3+Ve1SOy/d7nNEQWVmmODWF1dP+klQgk680gLgF42W4uMX4kQdW
	 85luQ+TSocfYvBHYpMkwLrNqwyRjzVFjzqdFZi9Gxzl87roZW47A91Q/lKGMQ8VskYaWo
	 A9iBDVbYu+fqhmjQNx1M8w6vJN8jcDyferUQIE2Ee4yvNSM56d26H8MH4Lh8EMFsF5pfM
	 LrCVLyhGcVpPv5JZgIE/E6ceZjWKtL3DbklzlBMzHNXQoE4qolRBJpvC1dr6qdWga/+cs
	 aBV8OU/7hv9eA2eV9j93SiKJFEnBNKnGVjm9zsF0fQEjpH/xpqd1OmluD6q8zx5s3oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=e6Rwm4tc;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=oVgOxcok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E931B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E931B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=e6Rwm4tc;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=oVgOxcok
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFP2WO2898674;
	Mon, 21 Dec 2026 11:14:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=wFiVEgXpyHLwNrFb
	P6+wR9MK1kmV6OYMNFtbJXTigh4=; b=e6Rwm4tccxHOOg+JB3f2Rnjbbcoc7Apb
	3f1bRgsKjewFNHWzx3UI32oIGpj5YeVxW+IVnANw5aNfbdu+jA9V0GiUyNfCrvuq
	xbadQkvFtNdiEVx0fFSBLUw6ld/9A3SHLmJSH4md8Np/dE5yCbHaldtktC0KAHj5
	MBOY30p8q72Tp/Tpj7jfoESq6dMzWFbgGhweY8VaRjKgOf1cEb5jxftcpp4o19jQ
	1tOBVidcj5m/+gh3ZTrnaFotwH3hXwfiVQ/4aJWT5QEzL9ErMNH4IP5iz/aV3YDH
	8qVsjfVIcAo5ZSvQVwkeM0hJDd+sK+enusl3AefnMRFTUSzeDOO/nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=wFiVEgXpyHLwNrFbP6+wR9MK1km
	V6OYMNFtbJXTigh4=; b=oVgOxcokI4DKd6g/uIKGglPgz3LTh+7AcpyqUZMkFrE
	OH3S/tgqRu+Gx61wxONHJbfuFL5jrzg9CkudnmOnNNftWK20l5PWyGHhh92EEW2G
	EfclT4X8cEx8O1SPBc8CKHLz7cf8KWK5OjwZrQYKmI0A5BVxPaJvlOwN8S0DInVM
	ODKzfWW234iYXu/8oTZ7HppNtTD5Eny62Zs/wloZY2vkk9LV87Z9h9OC1kQ3ZhEQ
	mp5gJu7qyIT8+2K/pADvtjUAyp2fe95nEqnoDqo5C/a0zZk54VNyClq613HsKval
	kyvSTIQY5Y6L3Wc5bM6tBj0PD4sTWcot+jhdUMhum5Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jpcukw1ew-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:14:13 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rhfmn7rM8QXibOUZ6DFlXKn4xxQDMHTy5CXKOAQR4WElZa4rDFJ7IlPbdIyLIwIpM4FNaH/9a7Zs7Vl5sbBggSA2uY29v8j/TVnwLlTmbldLo4rxA80wzmqdIqDABCYb7O4IMQWmjLsPjC2KshEYbtu5Wx+nh2/WQ+y8qWBERrps2SGt0OU0ZMKq3HxR84/OoN09TtSjICyjsX1Dak7YcOjzmISO2WTqvSZMh+Vtuw8dALMQkqVySA4DRkz51bUTN7J4/H5/jh42/gMu3zUudK7wkdz1eSYbNl6wuAKeA768NOwq1RfZVDc6g7WnbuCVF8AVWRIo4X0wrx9U85hkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wFiVEgXpyHLwNrFbP6+wR9MK1kmV6OYMNFtbJXTigh4=;
 b=CVZ4ECKp5u8LnsTPUDkjCguH1sBrihR1hC3xIyvmLUblydt+EIijpdeaxrV1jJ2Bk/iEVX2+knW+wR8gt7gL/W12IAXpETLXOi+ZarJviB7gorJG10PqJsjyC77cMILklaLTc9yiv13zbJmi55VFbBMnjz+SKvZttggMZJJf+hcch9CVBlsoGPl3kLnRTVgVUm0Vv+Ff/7qffmx0yaZrNOYxTjW3Lj/JIp/s6YiPGyrLK2qIcNb0UTJVqAzvEdC7T0E3Be0MiV/ZpYUQkbCoEOM97cb86n2pPN0LzHktSdgY+NbhuuB356R3ID1n5EyYsCZbiT6llGMv9XedWdsiuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by PH0PR03MB6383.namprd03.prod.outlook.com (2603:10b6:510:a9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:14:11 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:14:10 +0000
From: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Date: Mon, 21 Dec 2026 17:14:01 +0100
Subject: [PATCH] reset: k210: fix assert of resets with a nonzero ID
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXJvanbDyKnKxGAyFdpGSd7e4/
 E6d/wLPTthDEV3g+BAvyxyg4wiawc49o7TBQIoyTaRxIq2wlg07OVElhjObGJPmFsJldRzmL1d
 Wv/1ej9xsbwPu+wHqOY6ZcAAAAA==
X-Change-ID: 20261221-k210-bit-fix-047e6a47758a
To: Damien Le Moal <dlemoal@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Palmer Dabbelt <palmerdabbelt@google.com>
Cc: Damien Le Moal <damien.lemoal@wdc.com>, alvin@pqrs.dk,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: AM0PR02CA0136.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c::33) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|PH0PR03MB6383:EE_
X-MS-Office365-Filtering-Correlation-Id: 4400b0e6-b470-4cf5-f289-08df5f7d7286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|11063799006|5023799004|56012099006|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	rbNC1N6kBIJ7hI6j89Ve90TiO8vGn3KlknLXXjlItIKzC1AB/ydGL0SO+rhob89cOS/feGNanHM02loqBWnhdx1B9lVPznkxq7PvfsdGGKL3XYbVrszE7NEudpDoG51F5IeoGRy7K107Leualz4zn4Ml/5aGOpLnYPb5y7QwY58esTgP+8v9SV1ojGDCdb2y8UYWmEgivINIQmfwGgIc7UhC0WwDO778sJXb51kSGgTQE3t0E8dJCigZvhenwL8tSW3l0XsEOD4YzGTkQVpuv9bjBROVGLK2PLZ9D4R/zxxc6IRXLgGpvVHyh6E3A72sxlWHWHemWmN1M69cXg2+te8+yI2s8IItqZBzPHN4OAX8UDrW++l9BX37xJkFXesJG6pqrgpOtguYOwhoDVjKp3gzy+J22UMlp72FbXv508QML/IeGMEXZyzmyU3bmAjIMyVVqt5bj4YDnd3cajkVk4LXWHQ6y7g7gsLN5NUiC4HeQgcpNsBWccUXjTCGgcl7XTWqRLky6xzpwN0iilcdqr/pz7FjnnbQn+TtJNzqYetadQpKJL55zu9v9qu/LAO3qpLGG9GeMazq2MQIkFTRJKwGOfXaAuZRTWn/5f7E12wy/aTZvV4+o4+nqF8OmrYRz0HgLpkIuxBFix4kC3tIPGHkb67x0GeuVqpL22+H6V4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bjJORlpnTWptWUE4dk1LY0FaWWxGVGVJTncxRS84S2lBMFdHSGx3UGIrZnVh?=
 =?utf-8?B?cnZZMzNDS1Y0M0dXdHdzSFB4MzBxbDh3dE1UdlI3SmVKQTh1WmRmdHhTS1pn?=
 =?utf-8?B?VldDRjlIemR0MnJQUnJZNDQvbS92ZHFMUjRGMmNCY0FlMjZVV1l5M1Npc3I0?=
 =?utf-8?B?bmJpbk5wMk9hM1VqSk1Nb1dtR081anJyQ1FxcjVaSitrcmtmU2ZhSFlBTWpS?=
 =?utf-8?B?WkZPU3FYczB2MDJkMFdDNytYbkt6N1YreHFHeFU4R2FVZXFpbEZyTzVadW9o?=
 =?utf-8?B?K1pWaUcrRmxwdVE0OGd5elEzdlp1SFozSEU5c2o2anY3Q1NVM0VTRVBvclV5?=
 =?utf-8?B?VzZrbGNEZktZM0h0cERsR2hZWTdFN3pMdjdsZmpnd1lkUWx4dnFuRFd5MDhv?=
 =?utf-8?B?SGlWL3lQaUdaWTIyMUo0b2l1RC9JVWNybzZFZk01Q2wxZzB2M3BpSzVLRk0x?=
 =?utf-8?B?RzEweG91M1A2bnBJZm94N2xpNmNFaWMrczE5VWorRjdqMDhDbGhoR1c0Tkw4?=
 =?utf-8?B?amhiTVZYOHMrb01VS2pRMldoZXJPR05LTFEwaWw4UG9hcnZURHUvM1pNUit6?=
 =?utf-8?B?Q1ZDWFNoZkNTbG50djYrZjFzSEVDV2c0VVdYeUhJck5ITE1vbzFOWDRhK3Yv?=
 =?utf-8?B?dmU0WWtBbm9HTTFybklsdWZnelo3US9nVXh4TXlSVi9oWlBJQ3lFaEVRa0Vr?=
 =?utf-8?B?c0w1V09lam1aNlJPSDRmc1ZkMWwzNzJIVng5RTNuVTE4TS8vakRpMy9saXRE?=
 =?utf-8?B?VmpJRWNnVXlzcW9TNkxlS1NHWUNXRk1IRmlGMWZYQjNXZ3VCYTBlN2JpVXlq?=
 =?utf-8?B?OEk2dVVsbXloRzVNQnVMYStMdmcyVUVVK1B6d3FqM0hXQkV2YTk2NnhQUzNw?=
 =?utf-8?B?UlBZUmc3cDFDbEsvS2hPK01ZOXhOS1hJSTZTNXFERktiYnU5MGd2MDBVTHpB?=
 =?utf-8?B?WjcrRlpRSlNnR3FZTUwwdS8vUkdmWVM5MkwrYmtLRmprMmVjMG1Ha1hRUHZT?=
 =?utf-8?B?MGtvSEJJSXJPaTFFZld2YXpsSE5mSDlXdmNJSU1qTXNzLzg2MVB5Y3ZyMHpB?=
 =?utf-8?B?ZE0xWGRpdXFVTHROWWVMTG5MZG5EZUhFVUpjVzByZzI3bGx4TEVwTml6VXRn?=
 =?utf-8?B?bVYyVVdCQnNIQUhWaG1DdjQyU21QRlN0dmVZcXZ5Q0h4clNCc3Nra01YTENP?=
 =?utf-8?B?ZzN5TDMvK1V4dlBGTGxrcDJZY0RQZU1MUzV0NndvZGgvNEt3RkRsbWhHSlpO?=
 =?utf-8?B?U0xZSFdnVmJwamlQZXhVMGMreVpPcGxVanJGMUlIcEViNVBSQ2l0ZG12dFFs?=
 =?utf-8?B?ZmhITUF5bEJ5QkRDSWtaY2lrazhEVTdYaWkveDJEV2RDemJ4M2xIU2Q1SjIv?=
 =?utf-8?B?RGFwNVBKeElVOHh0TUdOQmVweEhWTGM0Ky9PcHRIZjZVUmJENHRBMUx1YVc3?=
 =?utf-8?B?OStrNU1nbyt2d1NERW9YcGNKVk9PQ2VtMVkvYUFtaHIrNDNkSW52SWtIV3dY?=
 =?utf-8?B?MTVJMExvR3JiZjFOYmNwMnlsZXVkMDVhM0lWUk5zeEI1NTNqWUkvU0Nxa2pu?=
 =?utf-8?B?amI5VTkyVHdMb3Y1MHkzZGpvaTA5ajdjT3k0WDFRUmxYQjZKc0p4cmtJS2ty?=
 =?utf-8?B?a0tCRm1mYXVRNjBwQTA3d2Q0Vnl6cDVyNHZzUzUvNEVxQ1ZIK0JHalNCUWFJ?=
 =?utf-8?B?bE1GeTdpdks0TkxEQTNkUy9lZE5VbDJtSGhIYzNtUWRNcXU2bm9VNG1obGNR?=
 =?utf-8?B?aFdsZkVUT0NqVzFoVVgxQXU4TmNrWHI1MlNsSXJiWjJMM2hPa3Q0Tmc1aU81?=
 =?utf-8?B?czhXWHFhcTlpWHV3VmpkQlhQaURyUWRqZ0kwOGJWZ1dPZ09Ha2NJTy9DbE5v?=
 =?utf-8?B?MnBWTE5hWXNscFJNZ1krVHlkSW83V0hOMWU5VWRMMzhVYWVJdDVxTmgzZGo5?=
 =?utf-8?B?TkJMaUpJdXdBYjdHNjQwN3RLakppZlhkWmh2SXN4U3k2UlBPR1kwWDBpdzVp?=
 =?utf-8?B?UXNJVzJlWHlLRlptN3JIajFMQmptOWVFT3Fpb0M5d28wWURYSFF1TW9oOFZH?=
 =?utf-8?B?bUN6Sy9zQ3gxanY4RWE4S0tNak1ib1RJTmo2Y2RBL0MwR3FuSXo1UndpK0Nx?=
 =?utf-8?B?ZlBSeEYxNUIrWmliTkZES3FsVVVVRmpmeTRVQk5OcDBjSndSWTBqZHBjWlZ0?=
 =?utf-8?B?cXgwNTV5bVFTOFVLVzdYZ2RTeHFiTnRZQzFCVHNkZXcyUFlvTnpreURHUmJK?=
 =?utf-8?B?QkR1QUQ4N1J4Nm5WeWZEaE9YMFVBRHZmTHpzZ3R2VFlMcGJPQmoxekJlNE5I?=
 =?utf-8?B?T0w2OTM4VGR0Mld3N2ZNZE1pak1TWGV1bXM0bkdjREM3MWJpbmRoUT09?=
X-Exchange-RoutingPolicyChecked:
	jobNZP+4z/j3XjiCBnGjBQ1RL+s0va/TYG0OYVCbP+JTBnZu+q/O0ill3hcHNicb6dVQh4iB4ZaA13whQIOwgTvp5H0fPaJ1het3iy/ccXrd/zekPOtODA3wAzgNfat21XZmXy2LmR/96u0kAeFuoRbBCBmTtmxzTpTaq6vZydSJ25X1S1JGopiMTpxHX1A0fSMkej7JgmUV2cK7TQzJv5Tn9MSk6DchkxTbQthw6r0iZHSN98w26TWH1mbJXJ/W0cWcPOnVLQ8PLcaQsUM/+lZCZEbvjPWL+FPnIgCiTSP1D0tT6IKl6QNYa/PZv1NAualYQ1f3C6OJUWsjsi9Hcw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4400b0e6-b470-4cf5-f289-08df5f7d7286
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:14:10.9389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SNS4dPK2jMpJshO8cTMUj0Fb2MdrDDccXAtbU1W0ktvj4ge/LFAmnGnN8o7wh/MVIB5Gok3WMq3BzKkHW5MAf+lslJSzEDedgQYRYSMKTm4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6383
X-Authority-Analysis: v=2.4 cv=frhJ914f c=1 sm=1 tr=0 ts=6b295055 cx=c_pps
 a=miQpwXaPIJxEFudIojRT/A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=R0L79je-F45-frS5coYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX8MaPoTqHRhUM
 +emFmDvmeckqtZKMwLg522nh8KK1BPdo1c7X2cDAUwfsG8ofB/XHMaWjwOhj3OyZ9xC9Q4T7yC+
 AjNtgp2SDFluJegHu0RZ8dlJvuZ9MbrjgRYLxZ7Ozkh9cjiIkpCxEuufJHdTMtDmfIdF7Z10jfy
 PDE7Mn15yCG661yHebrO7ycbDDbi8o67NJg4bfNK+2lwplVeulkxhTFCU8At0e9oSwEaARDCO+f
 mF4f7nVqv4GCmhmyGOen+og3mMXbMmoQkhe5kZlsyn+hyhNfJAnOVSt1tNtgv5y823iTXetRuKC
 zCO9SZLqirKGaQ/z3ouvnVcRFtd8TDwbqgNYUqHew5M8ODEsN2lUWlOi+0cSq/CkT093vX/v4qx
 flvSHrmNW4T/OB9Qs8FF7ScmsW9YVvUVE7+e+K+ybR7re4iv6tac6fHP3t4g66by35ZLh2ToDyd
 Kewo2frE8PMNFJZRyRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX3Ap3989Qxf/W
 ROmNyScLjaDXyk/3BahVpghXcxA+OMugqb/llXEEWOuKwpug7VcuqEJUNT3zQcLmZBVQ6Uy9DLJ
 i6uOOAIy2tr8WUOdnm7jwtBiksnenbC/hcoMp3KHkcM1wu6g+9DE
X-Proofpoint-GUID: 3EzO72BKWcYUgQSTTEciMDLi976DiRIZ
X-Proofpoint-ORIG-GUID: 3EzO72BKWcYUgQSTTEciMDLi976DiRIZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039

k210_rst_assert() calls regmap_update_bits() on K210_SYSCTL_PERI_RESET
with mask=BIT(id) and val=1. But regmap_update_bits() only writes the
value bits that are set in the mask, so for any ID other than 0 it
clears the reset bit instead of setting it. For such IDs,
k210_rst_assert() does the same as k210_rst_deassert() and nothing
actually gets reset.

k210_rst_reset() calls into k210_rst_assert() itself, so the logic is
the same there.

Fix this by using the more explicit regmap_set_bits() which will set
only the bit specified in the mask. And for balance, change
k210_rst_deassert() to use regmap_clear_bits() in the same manner.

Fixes: 5a2308da9f60 ("riscv: Add Canaan Kendryte K210 reset controller")
Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
---
An LLM flagged this to me while I was doing some unrelated auditing of
reset controller drivers. The fix seems obvious to me, but without any
hardware I can't actually test.

If somebody has the hardware though, try this:

1. k210.dtsi has a watchdog using this reset controller:

   wdt0: watchdog@50400000 {
   	compatible = "snps,dw-wdt";
   	reg = <0x50400000 0x100>;
   	interrupts = <21>;
   	clocks = <&sysclk K210_CLK_WDT0>,
   		 <&sysclk K210_CLK_APB1>;
   	clock-names = "tclk", "pclk";
   	resets = <&sysrst K210_RST_WDT0>;
   };

   and K210_RST_WDT is 24, not 0.

2. Per commit 1bfe88893808 ("watchdog: dw_wdt: add stop watchdog
   operation"), dw_wdt.c can only stop the watchdog by resetting it,
   which it does like this in its .stop op:

   static int dw_wdt_stop(struct watchdog_device *wdd)
   {
   	...

   	reset_control_assert(dw_wdt->rst);
   	reset_control_deassert(dw_wdt->rst);

   	return 0;
   }

3. So without this patch I think you can make the system get
   inadvertently reset by the watchdog even after disabling it from
   userspace. And with this patch that should not happen.

If the above holds, I guess this patch is correct. Or if somebody knows
the hardware better, perhaps a devmem check is good enough.
---
 drivers/reset/reset-k210.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-k210.c b/drivers/reset/reset-k210.c
index 7ad462711af8..1b2253659869 100644
--- a/drivers/reset/reset-k210.c
+++ b/drivers/reset/reset-k210.c
@@ -30,7 +30,7 @@ static inline int k210_rst_assert(struct reset_controller_dev *rcdev,
 {
 	struct k210_rst *ksr = to_k210_rst(rcdev);
 
-	return regmap_update_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id), 1);
+	return regmap_set_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id));
 }
 
 static inline int k210_rst_deassert(struct reset_controller_dev *rcdev,
@@ -38,7 +38,7 @@ static inline int k210_rst_deassert(struct reset_controller_dev *rcdev,
 {
 	struct k210_rst *ksr = to_k210_rst(rcdev);
 
-	return regmap_update_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id), 0);
+	return regmap_clear_bits(ksr->map, K210_SYSCTL_PERI_RESET, BIT(id));
 }
 
 static int k210_rst_reset(struct reset_controller_dev *rcdev,

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261221-k210-bit-fix-047e6a47758a

Best regards,
--  
Alvin Šipraga <alvin.sipraga@analog.com>

