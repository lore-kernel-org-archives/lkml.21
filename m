Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089199;
	b=BUcmm8ofzsyz/SbXSaglguNCGIsvM6CYOhSLHnUT4Z9+HQoHtwu3rXRTE/MOJzcQX88x
	 98zqoMjaoFDtSQOYX15SJKDWdoCLOkSrvn1H+vbuxYo17ckajo5KZBtaTNGXAPEApZ8Ei
	 5HCDpDVC13MexNEpP7gCj11ZhwosCHP+Z6XdzmnSeH1C/NtSDFj9HFzIEoN+AKWC9vMe4
	 yZXfETED7tEyE6aXuA3MkiLjP/uZY9b3XdMAQ49BD2mCnhq6seYlaBa7NMc1/OUBzfmQe
	 VQ4E7ZW0c++wgH9s6H6dZ3sRK6h1d485ahshoFqWn80HLqYmsAy0M1RqnCvzOn64+QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089199;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Vkv76ClgZeM64i+aUFXv8legWZK8YPOR2h057aU7NU=;
	b=T/VcIRto1i/rKrDxgwPOXlRZx7lOuQlaDwsahrMvN1U6pwV0FjjBiAl2HvZzSQL3Yyv2
	 0FaTLsRSO6M4NdXbKAn08xvpshZxdsl227nvwZ1AvYNCy648ga7CixqAHeKRm8d28fryA
	 Yt2tgw0ioVm6sD11t850B52zK7ysD7Ho6yu2OgDCFigAa8375S2y6o7/qffsjfLpaikRf
	 0JvMCc1i3/WtsYGqjRcaoz777ZFXhCbUDJCRdWayQ5m8o/GTZ5qyP1YkYjMSoYmyaD2lR
	 6+GoJjmzYopV+6Nbh6M3c5Kv2pytq03js91q+zvRp/SiKrqBpF9SUDMZ7VVoqQVagmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=n4MeR7gj;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=I94cSrFp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFE3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=n4MeR7gj;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=I94cSrFp
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCDG4hE2884453;
	Sat, 12 Dec 2026 10:26:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=8Vkv76ClgZeM64i+
	aUFXv8legWZK8YPOR2h057aU7NU=; b=n4MeR7gjfZlVdF3x9PRhtW163ZSp3rt1
	ZMaray5zcclFtgeLerPLw9dOPEvHjD9hgeRxtHJROYhzhOoZnvKz8BK0DaQWw2gI
	vAUufjVKdMfOv3O9fKxwge0PEeZsjM4R6qGHxxFCOF3/oowq3EKusC928/2nClwk
	QOA/IJC36uD85JL3/iLUvlVQrVl93zmMzyg06su0A8JmfJo8apO8WHydq778VmQW
	DQ7Blux1ssduvz8Y2DqmqxkgcFz1KTCsIaRUaKWkeTo0MfAbRv7153EXiC5iYPgU
	0wniOoY8Fb8TEQ6UZ0JxLYG/EohHZpa/5ArgL7ltmqy72jkkKTuUDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=8Vkv76ClgZeM64i+aUFXv8legWZ
	K8YPOR2h057aU7NU=; b=I94cSrFpvWqB4mqQ4jJUjRN5NhFFDk1WXZKIayav6tL
	Y4ceV+OkH6toBn2cONPL2MinVwXKKSU+eNDQsi5hfd2YJf1UrvqKPyKoR/ycvQK5
	+uJqBOVRQk6h/HJeMf/hQ2aAgli4A/U6q38unjpf6ddOqZtw8no2ilIVmcBRYtE7
	pRJNm25nfsYneb6w+mi5thXOgYgRJplq4V0U59/vzyZfSufe07BPsdmpfZ6KWb9P
	4eN4yA8hIANSdFRbvjqsxEofI/bx+ZVN54SOSy1iutux2V4fLSw38x0b/DHBM51i
	C0++/F0KlBbPXadBiDJK2bkeklj2RG+YBVSTOnE71zA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012067.outbound.protection.outlook.com [40.107.209.67])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jh0w9h738-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 10:26:27 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dz3PP9b97Qzyp6MYebK+pt8/nyPJ7A5BmU7hrSPjUPxd6Fn5062ImKzEP6tSNfjwdGwko4S6PBvCg5LboPLmPRAK0AM7WLfMwDOrh1KZQkeQQ2N617Tf2YftCSiEX++4wPKkJAN97e2SYee4AM4pZw/c+tNcX6RObqK4zzozc74GR0lTWDY5nRLpaIW4u/CW52Q6bWtOkFPKilifMy7aXTms77LGp4e/2RZkgvF7lxEp04P8MVAWV+Vq+AavrKmibqBfriIzjxR+qif3wCrEuZTiYzEktx+UFz8q9Db7JhL+797H6G/8Nf57bgJCZNxi+bS53QeAkNCNJiYvEThNmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Vkv76ClgZeM64i+aUFXv8legWZK8YPOR2h057aU7NU=;
 b=R3D0TVZfkVc+b/7xGnyKz99IJnvo+XDWBgIwy0DxjGoBhpx74JG9Q228Zi378CBP12kRtKMzYEqcWW+wl8w2EDScK3rTy1zTD+3YFA1BYUKSVHBC+gzS27CNXgwh3J8FAOuU7hDHrB6+3jh1SvaCXfexaYgzYbeUf8ydZoGd8b2HqIMe6Nqo1M301S+tZdYdgEmvrtyMt5cgJ4R1JBCIQA3UR1Ou2B/TEe1zioVbOhLW43Nj44lRKjs4nTw3L4tmXzumaUz73IQDF5EOPD5BXUJ5peQXFjS8OMYp2He1RiV9RWFgt7X0thQKRJ7Pl+dpSYGYdvWNig2I95NOqT/+QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DS0PR03MB080271.namprd03.prod.outlook.com (2603:10b6:8:428::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 15:26:25 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 15:26:25 +0000
From: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Date: Sat, 12 Dec 2026 16:26:17 +0100
Subject: [PATCH] mux: consumer: define stub for
 devm_mux_state_get_from_np()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-stub-devm_mux_state_get_from_np-v1-1-3e85df1e4b49@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNTQrCMBBA4auUWRtoAhb0KiJDfiZ1hKQlk5RC6
 d2Nuvw27x0gVJgE7sMBhTYWXnKHvgzgXzbPpDh0gxnNpI02SmpzKtCWMLUdpdpKOFPFWJaEeVV
 jtJbc7WrD5KFX1kKR99/h8fxbmnuTr98snOcHacU+r4MAAAA=
X-Change-ID: 20261212-stub-devm_mux_state_get_from_np-0faaeb95ad6c
To: Peter Rosin <peda@lysator.liu.se>, Frank Li <Frank.Li@nxp.com>,
        Linus Walleij <linusw@kernel.org>,
        Fabio Forni <development@redaril.me>
Cc: linux-kernel@vger.kernel.org,
        =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DS0PR03MB080271:EE_
X-MS-Office365-Filtering-Correlation-Id: f54a935f-9379-484a-4e4b-08df5864489b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	NpJIix73G/Lv0X7SqLnIzK4SOq2V4rjVbV21tIFvKY4J6n3KFYH/TQbi8weWb9UAM2t2OiInR+GZsHsyqg5nVH5plhqUvRrhmY5Le9JZChZSR1ezD070/rYrXnGooOVX/dvmmN/PqDhYekucMmf9CQHahzledzP1cg6siA9luPFpbxTKA/wkYu1qALO/qqcALDyT811RY6ZAA8h/fnYJAHdtREb5IRxTTzXGohdOciR8Ov/Lcg+d5o++Dv3A+e6rsbMMoz7y862wFJcf+H6f3iLBwwWx2Ti/waPATlLSfokTi5nsn8bolnyuZI57gfG4gRLAU2Rr+NFfywiON70zzVd9Ea3dqO0aACxpX9V+YvjFQxnPastwPrSn/9fF9yfDuuuUuBhp2mU5qUt5Kxk8D4rMFvJBkeEtVMJhCe+G5yQ2qvMM+9Fdw+S74T+ZxVvAelzSDki9YsWtuOAGNO27kw+KTu5lVDsN3t/1rJKa1gLyv1qmOD/PDsrveImL7ETeIhPiapjrf/Eq58+npLi+F5DZh+BkEGtTTtL7HSi+FVVNNwcxERdpFFKqV1kp9AJY92+iXgUd1FFr3b5MxpDVd+QxEPZTUpwWg/qq4sQp625jmBUqU+avMIZNhkPUTAKE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Um96VVF5WWJ1MFBQVkR1SXFNRGVoMlBYdTB2eGsvV2xsb3JnK1V5aVY3cEtp?=
 =?utf-8?B?dmh6TCs5THkwbU9HM3RKWkJoNkZYSkZZTDY5OWpGbm5jVktZOUtPTVNLWWF1?=
 =?utf-8?B?L0lKWmNwS1hNNDBpMVExKzRPOC9weUtnUzVNTFYyTGFaUU84MkZZYTJCWjBU?=
 =?utf-8?B?c0JWWVd5b0ZWcFl2YmFMZzFXWjlocmVRanVBY2UyTDI5WkVoYlF1VVk1OWFI?=
 =?utf-8?B?Z3dUN3NsSmNTekNkaWJwOTFwV1FxWFQxTHJyTWcwMlJXZ0RBRitORVJPZTg0?=
 =?utf-8?B?R1ZhUDNXLy96OVIrRlZKZlFNZy9YV0JBM2E5R1A4Lys3dWgyeXRGTFl0TWNj?=
 =?utf-8?B?UUw0UWdyZjN5cXk4UXJiU1czT2I5cVlaUXhLc0tLQ24rTnA3RlhNeVJEREMx?=
 =?utf-8?B?a00yM0VjbTYzV3J5QS8yR0lwT01jejU0K091eUZseHI4SGhBSytkRTBhUHhl?=
 =?utf-8?B?QVVmMW53K0lvR2VSUFBYeDhhY1dVUHhzbVlwakF2dEtLbDIrTDNGVVpvN01N?=
 =?utf-8?B?UWZmWWVjQ1psRmF5NG5LT04wM0FydktUSkdaVWJLeEE3VjIyK3N1blFHeFZB?=
 =?utf-8?B?TGRsUVRhWlNyVVkyR3NIeDN3YkxlWW9NeGhKOTNiaGhrTytwQ0Z4S2JMaDdr?=
 =?utf-8?B?QkdpWnYvNFMrenRoZU9FWUVKYjI5ZGZpMEYxb1RpWU9rcGI1RGp5MlBMTTlP?=
 =?utf-8?B?b2FJNmUzNjNhM01RSWMvMjJDWWc3UUpVNDZIZ1FkcjlIaDZNd0dNZEZEVEVT?=
 =?utf-8?B?QWo3QjAvK0JEQUptN040QUxqb2EzbXRaQ3FSNFgrUVBHNjVLWW5ocnVuRnZG?=
 =?utf-8?B?aDVPQzZCVXZFMnZDWTZNc05LWFdwTW9xcU1ZMHFZYml3WFlSTms5TE9wbm1H?=
 =?utf-8?B?VTZZODA0Ly9oN01oZzVqUGpqbndUN0xwb2Y4cFBBWUQ4QXQ2UXEwaVorQkp5?=
 =?utf-8?B?M3llU29MUkFCMjQzak1hZ2VyQk5jSDByT3JFT2ozS29xeXNabEd5SklsTDNF?=
 =?utf-8?B?azc5d2E0Q0ZGMWU1b29LVVBXdThBTEZTK0Y4bTBIdmtLTnhUYkhZOThhQW9j?=
 =?utf-8?B?T2hqYnhJeDBvM0hVVUtibkoyQmhaVHpTTml1YnVkczBmeTVvNlFDTldzTnVl?=
 =?utf-8?B?UUIwN2lHUmVLUUt6YmFqZUsrWnM2WWtSaWxpa2dxWFJxUmtNVy9qRUV6K0NV?=
 =?utf-8?B?THNSTHI2Z1NBQWdJZkk4RU5jSHdZeFhrcjEzSFlzSFgvcC9PZHJ4disxdjhj?=
 =?utf-8?B?Qnl0REhua1BsTkF0aEZsbzcvSVBqc3JmWXNzUlJmbVE2WDhaTjhBUXU4MWpJ?=
 =?utf-8?B?SzB1eGpGZUk5blNhZyt6Nk51eXB5OG5VK003TFp1U0F2N0p1ajJMNENOZmxG?=
 =?utf-8?B?T2ZpWEQzM0pIYVVGQlhaVTY1REdodnlDWStUMkxNbk1qWGpmVm05RmVLTDhG?=
 =?utf-8?B?dmdFR2RlSTgrZzNqWElOVmE4NFNsMGpiSHUxN3RJclRsZDNnK1hJZnh1cFVS?=
 =?utf-8?B?cHVIaWZxWHkvVlIzNC9Vcml5NWZPelp4ek01UHFtWW1mdDJTeWpDVXoxQ1Ix?=
 =?utf-8?B?T3o4OE1XWDQ4UHArbmZHMG9MVUZia3c4SW5Ub1poWGp1cU13RHRjQndrUUlY?=
 =?utf-8?B?Z2VHdzJkL2JjUlJ3UUp4K3ltejJoK0xGMXpYVC9RVkRCSWgrWWtIUHdYd0pV?=
 =?utf-8?B?ZG9ob09VTzJMV1hrRjl0VnR2OTZJVW1pV0xiOXpscUNhOTJBTnpvZkhzV0Z1?=
 =?utf-8?B?TWJnTGx1cnY2NDRRUjlTdUxaT2d4cDdVYk5Kako1TlFJL09wRS9ZeEhXR1Uz?=
 =?utf-8?B?bXhtdUZibkgxUHFUUDFHcVN5ZHA1QzJzRGh6empJOCtOVWV0Nm1TYjdUTm1i?=
 =?utf-8?B?K3lSTitZRGRha2R6UTZIUisrN3FrTElFNDVtNERwU2NBSmo5cnpWZWREQThW?=
 =?utf-8?B?RWZVTjRXWGxkQmpxSWZxSHNkRG4zbDUvdDh1eXNRcWV1bTUvdFVCd0FxZWNT?=
 =?utf-8?B?OXBzSitBdE10aFF3S21aYXJxQnp5Y1hON01MNEg3MTAwWWREUE9ucHd5VC9l?=
 =?utf-8?B?c2h1UGFwQzBuZ05GRjVIdHZpTGc0SkNncjZ4Yk5VeWFGOFFadkt4ZGpLL1A1?=
 =?utf-8?B?OEdUb0lOc05zYWxJREdBVEVQeVVoTi9iMUtoOStGU1V6a2VKbHRiUjJDWVFU?=
 =?utf-8?B?TnkvL2xFaTh6TUFHb3lDRHVEaVoraUIvcDVtZFhXS3NuRFFScnk1TThvRzc4?=
 =?utf-8?B?eHhaaDg1bDBhU2hYbHJmM29KZnR1cVNFaFNuQURtV1YyVGJLQjNIRTkwdWV0?=
 =?utf-8?B?SjE0NFIyMkhRUDIxaEVweklQT1dEaGdYbi9nbWl1Qkxma2tzcE9GZjFsSXlQ?=
 =?utf-8?Q?9d93UO7yNQ/69c5Y=3D?=
X-Exchange-RoutingPolicyChecked:
	aiauoOolSMs+/kSs5hXoXi/Whmm+1U9etCbdEXJWiOMAk6eWmaXd7f686F9/mie1E4HXo/pxvTeSQI5lVLRcaEraQXoBuA+gY7DUQa3lWsvLoeNSFGPj/Tnv/Mb7jWXQQkQ+owPoaEOZM1oQAVaFqG4yGQ3klMVKvAclqE/OO1e60j51Wb1qwN09eYAHSEaWdrlNn3DNUUf+NJKcyE4kbI0sA9rzWwUHZcWe5+cSlidH8zu0HHiXX0u61uJPC7JOrAOnOVv14msWto07odlQtRzkOIU6PpwhZK1HYCB6eBenhBxrDeFI6vFJZ5lGsfcCnF33TMD/xXnHiyj2qT5CQQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f54a935f-9379-484a-4e4b-08df5864489b
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 15:26:24.9786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ng1QYcVae6ZQb61jSr4k90cpSlm8hU3CaVxUrNz9CoHzTyTQJOslEMoPOzoDaKGPCc6qEbW32x+miRVFMW/oO+ist3PpEE8wxBYMocqcpzY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB080271
X-Proofpoint-ORIG-GUID: ZoYL6IfwUFcpfwqcbeExqWDnGd3MLSCU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfXxxHEQEYrAA8X
 TTc60xoG2mpa0HrRMzZf4g5Ko2eXTWI7yOwIlEwfdyG5Ua8FmAYOi74PXqJA/eJBW0w7rMpQR15
 TS9FpV+qrT6eXK27qwanGETEbOak9aUz2Whqp44hGmJJfWg6/Jb2
X-Proofpoint-GUID: ZoYL6IfwUFcpfwqcbeExqWDnGd3MLSCU
X-Authority-Analysis: v=2.4 cv=O9KsLx9W c=1 sm=1 tr=0 ts=6b1d67a3 cx=c_pps
 a=nfJ3K52CLbhVQgIdADXVOg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=IOwaaozxzF6-yD38usYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfXy1ZCiJVoWOAi
 TThHXo8+1NsIpJRVVYH0Ye3SdxO5lK2B8/wxnSkE9cNmAb9o6dcXLhRRwevm0TkntYd2WMs1REm
 PzSlf2nmM9V1CpIzcvWyNVDU6uCVJEUTzgBNpnQvuDIDEUVgj0Fhgir0SxdWilmrrZAnCOtL+74
 HHXX6pxg5WGjy+6hBCJqD32Q40k6u490mlUHa2T3ycBwC523KLZKSFXnEvFyPI0ev1ZEFpFn/Ik
 MLWuxjHtU9dU7lW5bcZkPj6GLgqj+eNUo/DOaX6yHkHuiLObP45Icz411uXJHrWMLc2Yihi+Ooi
 PU+Vmbg2zwm0q6qhrkbmWGTyvYrxNAaWBUuKAe47PA8/DLXizPrNYfYLhNhBwMcvVYHiE4EcZZ3
 V8SmPmKbsas1UV13HIQdI7+0zqb53soKtWWfmwQB8uXIXMhkJ+AqJOQTB2wRAoJi1x3WfY6FTTd
 eDeEEq5d3u/NsU8uaCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 clxscore=1011 spamscore=0 malwarescore=0 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120061

The blamed commit turned devm_mux_state_get() into a macro that calls
devm_mux_state_get_from_np(), but when CONFIG_MULTIPLEXER=n, no such
function exists. That's because the original devm_mux_state_get()
function was renamed to devm_mux_state_get_from_np() with an extra
argument, but only #if IS_ENABLED(CONFIG_MULTIPLEXER). In the #else
branch, the old form still exists, and no _from_np() variant exists,
resulting in build errors if devm_mux_state_get() is called.

Do the same in the #else branch for the mux API stubs and rename/rewrite
the signature of devm_mux_state_get() to devm_mux_state_get_from_np(),
still returning -EOPNOTSUPP.

Nothing in the tree actually hits this right now because there are no
direct callers of devm_mux_state_get(), but I found it while working on
a new driver.

Fixes: 05e58da46d8e ("mux: add devm_mux_state_get_from_np() to get mux from child node")
Signed-off-by: Alvin Šipraga <alvin.sipraga@analog.com>
---
Fabio, your series [1], if you resend, should also make sure to do the
fixup of the stub like we're doing here again.

[1] https://lore.kernel.org/all/20261128-mux_fwnode-v5-0-6689b52f3800@redaril.me/
---
 include/linux/mux/consumer.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/mux/consumer.h b/include/linux/mux/consumer.h
index 449e38e6e2c5..3921601fc394 100644
--- a/include/linux/mux/consumer.h
+++ b/include/linux/mux/consumer.h
@@ -142,7 +142,8 @@ static inline struct mux_control *devm_mux_control_get(struct device *dev, const
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }
-static inline struct mux_state *devm_mux_state_get(struct device *dev, const char *mux_name)
+static inline struct mux_state *
+devm_mux_state_get_from_np(struct device *dev, const char *mux_name, struct device_node *np)
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261212-stub-devm_mux_state_get_from_np-0faaeb95ad6c

Best regards,
--  
Alvin Šipraga <alvin.sipraga@analog.com>

