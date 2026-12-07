Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664877;
	b=f3O4+wTYxYtbgn+vYs8VGcc7ZLCihqgaSyUAHzatB6WvcoyYyDctLUpMlYTal0SUhISR
	 M5rnz3wu/U5DxLPpSeFFJQ5bBZl1djuvdYf9cqJ6/cF1XUssQBfGWMepgrpVtwo/miCKD
	 7O4Vx1Wd5mDkkG/uU3FUMYedaIOojd2GNpnUJTugb8riO6OTaxEbMMM6tW2CcvFq+Is5d
	 StEABW+yWU/YWQDVz5u61VazAiv+4/MHDTLWIN9d+ebNlfw8m6u+sL/Cm/pJOAD/jZCcQ
	 pt1WODUSMup9uSaWFSMwHstRLSx21vn8N+SJLqrleKVM/3ZtykkbH6BgpLk24OOGeLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664877;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
	b=nsfcFDLI+24IrFBfb+hqMYH0tnw4LlF7PENu8S34nmXcFuw4iiBGGXLULnoKg3uqg4w2
	 T/e74hWsIgznOM+9Qkaz9KPFTejwiVleIEYf9UWHT+oSDHtjwe1VtGkEUPYAZkiF/uWT4
	 QwO4tJQHD9ADUuGhvAgYnMdKH/AilbJbW4mFdZRA81E2Cgd4M/qVIW+FlzXe5lYiwECyU
	 igBLkK8vj8l45M81LCSTj25CMHLqpmekgd7uTdx62/3LtVDCgitP28TzZ9Wvvcp5M8Tqw
	 5LR5sAoEw8cVR4pOEAURJPNRBT2nHXNVGj7GKc73InDxFEChh+wzIPkCKn49SCgXxqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ONvZmHe/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012006.outbound.protection.outlook.com [40.107.209.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C32B606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C32B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ONvZmHe/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wqHy7xDn4BcOK/opoi4qLJRBZC32gVP6kl5mPBnXtUbGz9PZZ48bqkZ3804GYKxo14IeuGzzdkyWDckWJuNmAFt5nz90M8G289O8pY11vuGIgw+2IQCSYysrIwjn+03rCFBFYrXrcdrjaS4sOg5IGaukKeBm5cmcNFciJHk/SRmwQyIPLZGRV/KbzEKAEWyHq3QqwvrhgBjU9P2dHGoUO4coA9dVvNTU15g00vOyc+iLZsqWkoQ9pdgXwabrxaRojc0eGCosfKdVIpFOGzefx73MRBtjwpleR4u+ddrnDVaiTWTQBGFaPDcGmfPTt6N/TOqXGfQUjEwVAyUuNf9hSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
 b=ZzA0NcnwCAMwoJbTIPsWS97hgpBk0/vzNLcO4IHyrsBTRUUlFTiSu4rdFJ8lXpC6Bf8CnfzJiHZNIhdgBOQtKWjxcXhrSsBcg6xuzl7+v9EauNw6UiC21XwhKS2Qw4AIvB7yoebxhwbO8rBq6ep1WFo2NRIFZcr4fwQxCOYAl8Zp3PClFQ/K5JYb+1Ume9ONxgYXJwiA78VQkrLmb2cFkAHbNDIVVoXfBcijr49zImC6y6Oz7DK9hPuZ1fqVqX6yzoQUA2SgjMqcZBDfT/RPaXCMQnmUsohD5IIci8niePqMFoS5OZ3nG6itvXnoa6zy2ozBoVzeC87DH4qc0Y8UFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
 b=ONvZmHe/VNGFv6BJMEDnAgY5B+Mo2BK+LcYHQI6mTgduPIgO8PxqnYtod9MaVcE1asaqYNeL5TNEBwgHOSFQJ2b6VI12sHAX3z9zN/xTAWwkvNvViUve9qdOFQOW0DSdaIq5/PiSvTQRuEG/A5CPKJhBXA7bycghKX0QQ+dmUhPOeIfVVssKWWpfJ0PbJrtFriUltVD/lCTe167NzWU6u4UZ9CHeSv8rb1+RRyTOWs0KoEsgYOTQkBKqk9N6QwM671qfAq/KlUssUpst9wUYP0kZpq/05XF+8TUUwIzImTq1J0Djb7PNauZCTHGF5suK0PYXZWa8RKaUII0L70pPAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS2PR12MB9709.namprd12.prod.outlook.com (2603:10b6:8:276::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:34:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:34:17 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Valentin Schneider <vschneid@redhat.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
Date: Mon, 07 Dec 2026 12:34:14 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
In-Reply-To: <179666043235.2841792.13416252302668729373.b4-reply@b4>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
 <179666043235.2841792.13416252302668729373.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0257.namprd03.prod.outlook.com
 (2603:10b6:408:ff::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS2PR12MB9709:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c21ee9a-461b-41ea-a256-08df5488515c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|10067099003|22082099003|18002099003|261028144727099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	FYuE56cXxhqU/PR9Z2V29IlSTWN9f3B+P7kF9UvTojcKX99nTvs2qVydlm2lXfreNKafldc6kusquH94tXmQmKiFTpUpETdu7ZJOb/4LohL6JGmYhUbCtB8rGqVvycFuZaSVpqvDdUFBmyp4Vh5JMI60M9EGmcU8I4h+DYnxVNFcmqAa9QGWTSDJfrhcDpjJxkNIF2+dprJUv5AftM7bHD2tUhqn0hDJhSxvDLcqdsMXvOUsOqqyAGKHDe+c465sT4Dxr9ifHyTCEaGWwk/Z9GJ+bJvArqZhQMVcTNQLhxHNulskLgbOD1k7Dl6e6os/RwHocBgIbz6UBFzN0Ln7bK1Ecw7QXSVTnELNeB4/mJvy2ZQF4xlxY0XWj44pfWT6Fgup5pVOiZOxz8Q905xXuRpE8OgCAQItgzw10J4/iTZC/bkbEgq73lbFAJO0ydQLTDLJdmYx2o3cxcibyFIcfhdGZLyFQ3VAfGohLiqelu5+bP81hneN6EEcyCmcU6lK6OzguAbABohBv6kpamy0sH7Ncma7zFRxsaMx6Vl8DjujShLFTrwtORR4GFdFtqUH6iOunyJDMpzLYfIUXP4lSI/qCH6EHRz47Lmfjl0fZSC0rVK4qelSyich9cOoaTdLEMCVP3No0MoguYUDz2gHz2+oRcypMj/+l1VSs7GH5Ik=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZE92a0w2bUp3U2tkdndzbThTZ2x5S3RySkpHVVJwWE5KYUVMbkY0YVNPWVhV?=
 =?utf-8?B?RE5CdnNMNHVaVzYrQ1dvSk1ERjluenNvaFc0a0VsT01wZDJSMUkxVUZNc0JV?=
 =?utf-8?B?KzZ4RE82TVRqUG9EVDFsOURkd0hVUGdXUDZOTGg1WDY5MXlmeVJzdG9ZZUhn?=
 =?utf-8?B?WENvN2wwTFZkRE1SeW9jcTB2TG9JZ0RqcFpURnYxWVY4cGoydmtRbjZpUm16?=
 =?utf-8?B?OUtSREp3L0JBSHNuL1lubmI4elN2Skw4eW9WQ3dWZEE4U3FWNFc4cnkzYm9j?=
 =?utf-8?B?K1ExVDhGZ3pXVys0cCtha0lEY2llbE5zNU1pdnRMbUZkWCtqK0F4MWZhdEdI?=
 =?utf-8?B?U2Jtby9ORStDK2xmREpZWHZjYjAxdTdVWS9lYkY1bmhiczNHOXhiUnYzUHFn?=
 =?utf-8?B?Z3RHekZwUXZyNzNkcjV3L0xHd1BlYThGc05FS3FpOXhOZjZybkc1aWptbCtE?=
 =?utf-8?B?WS9RNllQeHA0K3FxTFl6MUtJWHVmYTl3dldLUVNRdWJaaWg5MDJzRTZmVDV2?=
 =?utf-8?B?bldFeFBTZ0pwa1FhczMxTnY4SWdMM2VER29yZndPaTYyMEt6SklSbHNuend5?=
 =?utf-8?B?dVJoKysrYnhVY2loK2Q3bG5CbUNNZGlXNlgrMWhEaG9md1FJUVBSNlAwbERX?=
 =?utf-8?B?S0Y5UGI4UytPMHFuVkxONGh1Wjdya1JjYUx3T0MvQk9HV0RRTkkvMFNpMDhB?=
 =?utf-8?B?cEhtbS9vYUtsek9TS3JOSjNHeS8yWlExMkhVb2VLYnV2WldEbUE3ZXZuZXpm?=
 =?utf-8?B?S2MvZFZ1WnNpSmNsSkZ3cW16cnNweVVNYmE1VUNIQ2c4di9wOUFyckRmVWZN?=
 =?utf-8?B?M012TWEzSGpsSmwzc0M5d1lQQlBkN09xeGpaU0xVY0pHYlBPMnlZZ3dJakVE?=
 =?utf-8?B?ODdtcFpjcnUvY2gyd01ndkZUcFpGYk5NL09PbEs1OWxqUUluNUNrbWF4a0Vl?=
 =?utf-8?B?VmRMSFZnRmtHMjJ5T0RBOEg5R1lUc0o2S0FrOVVJZFhqOXJueEk1a08rbXU0?=
 =?utf-8?B?T2JNY1U3b1lYSzhKR3R4L1ZuN3J1Zkp2eUpaQmE3ZnRJa2JrTGI3QWtrT1hw?=
 =?utf-8?B?ZnNPc2toMy9udEVTU3E4QWJpMkZmbXgrN1lOcWg1OThJanNFckRkVFNSTG42?=
 =?utf-8?B?SU1TVDlGTVFDcWo4cHE0d1M1V3NNa3g2TUl2dmV1YndEVWUwbWtJRk85QlA3?=
 =?utf-8?B?SDBscFBNZkNIYVlsc0lxL3NWVFNaWTFIbUduN3dIN051UisyYUw0OWRxc3RK?=
 =?utf-8?B?ekZpTEhkVFp1a2lmalNwZ2NkdXVqODNpeDRGZUcxRi8rMnlkcGtBcTJHWSt2?=
 =?utf-8?B?YmdQWHl0NkxEMzRYb2dLOVNPd2QyTGk4bTVWbXdVYS9PbGJXa1ovbzZQb3lQ?=
 =?utf-8?B?Tit6ZVZyWkZwRUx4aTNRbTUvSWV0eTVWUTRVVGdtd0FOclRCUit4UE9mMjJq?=
 =?utf-8?B?NzZ2LzlWRzRGVmlRd0VCWnYzYWY4alk5UXdqNXEwcEpmL2ZoNUM3OTVsWDRh?=
 =?utf-8?B?aDVYRDR3UEIvMUdRZVc4UXRLV1FpMlNOZ0NPc2pxbmZLeGRqZkNycEZhZG9V?=
 =?utf-8?B?d3F1SW1zS3JyNUJ5Tm9zckJmZ0lpK2RNTGRmU0RZTWNUaHMyUi83dmk4R0pK?=
 =?utf-8?B?di8rcEtCYWFPZ0JqKy9kenBvcnk3WU9iUWhyR1JPa25nTE9mSGphSlpwS1l1?=
 =?utf-8?B?bUFEQlA5ZWYzb1BTU1BDK1ROU2dzaVBGcjFXdWpxMzZHSXVCMUw1ZXhNY1VH?=
 =?utf-8?B?bi94ejREUnNaaVBjVmh6d2RjNmRMMytrZDZlU0dJQ1g4Z1Qvem1qU21WYmlq?=
 =?utf-8?B?NjBxMlFocU5MUVMyOXdkOVMxZUtlemNBbHVkbVhsL0pDcHo3UjhuZUJTQmVu?=
 =?utf-8?B?YkpyaHN4WUpjZWRjUmFNMDJxblI0Y1RpUVYySldFeWtmVVBqdExiRTcxa2NZ?=
 =?utf-8?B?cUthZlNKeXpvZktBM0MxK0tzMmVZWDRvS1JIMDhHYW1pSTlJUUVsaE8zcE4y?=
 =?utf-8?B?QUNZdmoydmJNWThGdXRSM01aNlRYeDZpcys5VGVleVNuK2l5WXhPUmZkWXE3?=
 =?utf-8?B?Ym12N2JMdkxVZkozRUJ4OTRoVW9hcVVtQUg2OFErR1dXa0daTHRRUHBRT0lH?=
 =?utf-8?B?YTZMbVU2bjRiR0JBbjNCRWJYZnZtVE9jekJrZVV3cVpjSEtNRFJCTGFvTnBr?=
 =?utf-8?B?RlNaK3BWOStoSFM4eS9lYWNidk9QQzNBS29WMXRSc3dpTkQ4aFBkeEVCMVYw?=
 =?utf-8?B?em1lajBLWUk0WkJPS2dwVnB1c2hyUXlsWCtBZFY4cnBEUzNSM01zMGszYmhM?=
 =?utf-8?Q?YQ3jtFFFSqwdDzAYx1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c21ee9a-461b-41ea-a256-08df5488515c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:34:16.9608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: msPmJBMruvLa08jGvDoVb1ljfMPiFvWCTVViqzzj4U1Y6cFJkbnnljptRGVgmxbP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9709

On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:

> On 2026-12-07 10:13 -0500, Zi Yan wrote:
>> On 6 Dec 2026, at 6:38, Qiliang Yuan wrote:
>>> hit memory that cannot move, and keep such tasks inside the lowest NUMA
>>> domain around their preferred node, in NUMA placement and in load
>>> balancing alike; within that domain they are still spread as usual.
>>> Patch 8 shares the samples between the threads of a process, so that all
>>> of them get the signal and the protection, not only the one that ran the
>>> scan.
>>>
>>
>> It is unclear to me how these “counted as faults” accesses can guide NUMA
>> placement. It sounds to me that these accesses are used to identify
>> tasks for your NUMA placement policy. Basically, you are trying to
>> 1) identify which tasks are accessing DMA pinned memory, and
>> 2) place these tasks based on their preferred node. Am I getting it right?
>>
>
> My read of this is that since these pages are ignored, the preferred
> node becomes the default placement for the task.  If these pages had
> incurred faults, it would have migrated the tasks because the accesses
> are highly concentrated there.

OK, it matches my understanding.

>
> this seems... reasonable.  Though a lot of the sashiko feedback is
> essentially "this is a highly inefficient way of doing this", which
> a brief look at the code seems to reinforce.

Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
DMA pinned memory and use the faults only for task placement.

Best Regards,
Yan, Zi
