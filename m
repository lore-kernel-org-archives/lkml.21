Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727504;
	b=HQc6ElXM9BveZYrRnYfIjffqHJ450hJnXtJmp0BPLaYBZQM9OTMk2+Wnl87gylTgXvCC
	 7Z+kejRS7+RnYiS9VLhEk4o+9FIUfH4857xu6Iqz0RIbU623cwL7iCw/wEozXsCV2bj11
	 4dqFxfV5FHdPr6lw36pVDXv7v79DU4DKYeHehpDkagjAgCo+fq4ISsbtFgK/wuFE/6eUG
	 fT2kn66ZufxgJzWswxPWReiZB8LQtjZDjxeC55ZrFLl8Gg56SxyjsLxOA86ouUwZt6wZI
	 mDATEcVOEOegPauF4/YMiM74gPHEpX0lcDefGnDi3AdwFByrhLTG/FHWP5UBDhKQa3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727504;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gOP6TS3rNVz9Vi/fc10LEAbTFdYQ4skweSZiu6VKgcE=;
	b=fWM/stvZ+ri1MXFcOrOxxtJeWmz7V17HlUmSB5rgsEjRaC+DYellK0fIk2RcOPMQ1y5z
	 QHZQgU/ON3gqUfD5dh9xjyahwKN9D0kU/clLJ8aZX0HQAqf2sGQy7Ba32D1qholzkH98F
	 CYN6odgXp2Z+JWTO9PZStZh7g/fakcEpQXqoJRlPW/oK2/9GR2dh7ivIVK+c1QT4XXgkZ
	 FGZEbJ8vv5UiShLGi1mNh5eNrzL6tKEJM2SLgYMVP3MVe+8Bbv87R+njXfc592+OUKDxj
	 HVfV22W33vdKUdE6QfLg0i5CmZT1h7fEpD1jwraEXPJTsfJFhIUxWPRgWyI48OcWPEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Fsy/1SDb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.1
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010001.outbound.protection.outlook.com [52.101.85.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903ED606A31D;
	Tue,  8 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Fsy/1SDb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UBjU5fteT5sj5kJM7UJSOeNvmpAkd2lMT814drJ50OU7XZ6Krq9cQTCeJ0j8UWXmheBpwi0ZkPSdg2QuhrP7gDrXnRv61/PPCsVDQ9uGPL6yO+mnm2PFI2weCta+DqnwXs0N/JX5eneYZViJDU6B+zMMtwH3cfUxgEAJjIUprwtWA0tKlr68OKavR5ZKyY2YJWapxnzAaXlF48IssoLmKOkKDl92j4OwYzMhYUM7Z9GWJ1+O7ZBvbLNXsbqKlP1sPAfTJIYE3Ul6KKEj+zper3RaEcPeWBqdTbl/5mNpfNY15IwRpO1gCQtxSnGlYzrzU9BiSQ8lt18a5nf4BgBxCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gOP6TS3rNVz9Vi/fc10LEAbTFdYQ4skweSZiu6VKgcE=;
 b=UqsWjuc2Fy1Ppjd90CHz9mVw3eZFvXJiu4YlkejQJCL6vx4kYA4w8eaWMQsV3m88zQG/OeirwSOhCgswq2NKXgJ+15FvyrHUS0RCnYlt8nHWCO9Tc6wAs1hLk2pKZKex2nl9KoZ/N1p8gNqSes+9GZEuoea7xGSjZdloPudvKPphF+47KAfSsH/7892CCsOp2vNEtwbINFe4nCrnABPBp9ixbtqfWR4Mh7m01bbY5uhBPNMFpVVQF8kIVI6yqtFtpPFKX0xf1D83DxMTdYn1WDd2hePwilSzhFddqafILYmxPQpq5sGrguIkkz48dKYwgeimtI2rtuio91v54iJ0Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gOP6TS3rNVz9Vi/fc10LEAbTFdYQ4skweSZiu6VKgcE=;
 b=Fsy/1SDbS9FaqHEP3LEn78opD3xouwdCUavF/GofzQ1X/1EZ6fZ2lgQKuP2iBw0WV3PCsv4ot9uG6TZwKeFPQYQc1Ac7ZPyt7TcVy/HmudcQklTcZD1lI/JRi33L1PG9wDz6NkpHjpRwuaJjfm4ebY8oco6MQEFAeWUg4brd9r+4EQv9r51zn8Cuq41wpuD2ZIyGh+kS7main2W1eKsnivwzs9PdxkunGgHKbrkVnbLx80u991atgYKWm51IQAUhh5ZXS3WDET3mP+wGuLFSwS4eatGKWobYTdJHwbpN4R0DtAlNvxL9MPE7JlA0lpVO116yUqr61ZlsPvgCr+WvmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB6640.namprd12.prod.outlook.com (2603:10b6:8:8f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:58:19 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:58:19 +0000
Date: Tue, 8 Dec 2026 12:58:10 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: ralf@mandelbit.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	linux-kernel@vger.kernel.org, antonio@mandelbit.com
Subject: Re: [PATCH net-next 1/2] ipv6: stamp the default route node with a
 fresh serial on link failure
Message-ID: <20261208105810.GC919883@shredder>
References: <9b0213020e4e2965acea95513181eba738a54a38.1796382778.git.ralf@mandelbit.com>
 <179647124270.3146.16244935232186723099@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179647124270.3146.16244935232186723099@kernel.org>
X-ClientProxiedBy: TL2P290CA0023.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::12) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB6640:EE_
X-MS-Office365-Filtering-Correlation-Id: 6734d1fc-4075-4c5f-8f72-08df551a2b19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	AoU8Zm9eRiWa6BaAyD1EqlEIkXhJ1WaoVti1rClhfxVdE7fQI70ZA+KoOL5Wa5OugsTAOFfOEitIO5LpRJyV24n21IR5Qery+s0Y9pdkeGI0TmOTOR2EYaWXl+By0BQRD+WkxROiMN8NFc8YsghPBOraw/dTRtW6Fvlm1stqLje4/H55IECwRwTRa3Hsm3RuM1dZ9aby6sXv1fwFRcfnVdu7kOJOkEXkFT93smeDu/SSyYR0ytfUFKkrR2+4dFhVPUhp/zxVDjwsOYVhCN/HtGRe1DhNw1d9ZmIiGaqy5BivgwyT4lVEIXSmhFuz+QqEf7uybfwCk8Qqmo9pM9PtgqCWd8NhLSW26k9iXcdm8X/dEfm5bZOg8SR8w2XEjToCl11/TR58FO4xC1nASEUyQ4H7TmArDtPSge2NTVRzNJ4eogHXh3t+phTwf0oqgkDVj4QEraArfLFlKy+2cJAcfSzcirN8IG87P+S4G5AHilT9c8iUSqiaUAxVNEYtabzv9h4f2toVpbbekdwj6paoRj/ItiOx9ZLHTqXk3voFsoUea2pEAyFmP3xOr8WE1NUijqto3GOufX42B3LUficOYdjknxx3Y7jGpFsPLIS0HWBRXGrSA9067ZliQSAOxdPSkfDpnBbsJta+aVNgTpBicRbiBjAYsdz7khM1A65mLg8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HiZdIXrYbqrfROZtg85WP30HeV3FJmHLbNvU50qPC0/Vkmg9rQszga7AAdct?=
 =?us-ascii?Q?Rj2Vgiq+HaID0INHEJ/hQAO4SO/CfUVspBpgz7l76tt0XONzhNxFNGipuIBH?=
 =?us-ascii?Q?x/oaXAqFoXYSYiBo1ZkK1WNNhsGWX1+K/J7PwTFgAqqx4DJDFdvWYwEAG5Nu?=
 =?us-ascii?Q?xQTWRx+wHfmu5Kf66OKskwuNU7Q9BsR6PrjzKn/u4EbHjmyGXhYYDIlCXcuK?=
 =?us-ascii?Q?Tvu79fQc9lqDSLOSTDNwYDmJl9pGxZZkpknsaNUMS6vGz8J70l6kYq4ITOVW?=
 =?us-ascii?Q?w4IaARQ9v14GMD90Fk9rkWgGMNz31G+nQCq8tb28od8AJy4eTvUbm5i+T3Zc?=
 =?us-ascii?Q?k5RpZAy2h0pKTLpuZRl/VpUf8qBLIwLAWs9KJBciQXUJYdOkCT4Vco2ON5Ka?=
 =?us-ascii?Q?Q8r8c1LTh0YroJ+Ce+TS7CRoXBJyr1OsWO47agQ+BbG9rqkskCE4lEZ9Kyoi?=
 =?us-ascii?Q?dGiS3evyLNZKbzoR4EwcVlOyUwcwqsRqWVM251XQgw4+fJXeepxlD9/XStEj?=
 =?us-ascii?Q?GvaQ7FjdhP8AgTAleJ+1WRF/HHjrkH/ArjoAjHqIJTTm7ulSRzmu+4fTN1nJ?=
 =?us-ascii?Q?VI6i778iMx98npHgFSG5WRHGGvKpUKm26dPlHtl90HJtLfLz2TM9sqZfukqy?=
 =?us-ascii?Q?N1NqC3xHdoGUPkgwjNA1OdGxvXTR28PAxBNrs8wVDHaQIGRSDr8smPIxmPHq?=
 =?us-ascii?Q?XgBXznL7yL5JhlIKr9o8P/bZ8p3RBJTc/1z+7VaYipkFUpsk9w1JI7XFZaL4?=
 =?us-ascii?Q?n55ypYWs4l0OBpmyM4YA3xZWTQZoMaEU897qIbkQYojQHN2R8W7e2suIz3l6?=
 =?us-ascii?Q?BS7NqPRRy5hvZxXJ2MmOKFIaNL1oEGzf1Gae4uk86/h1s3+3flaV1I+DL9sJ?=
 =?us-ascii?Q?XWrHnw9qqKY0Tg2xE9VRXSXR/3vGa8dRBhlSdKYyby6N1AiAdM8cEfk+Ae5/?=
 =?us-ascii?Q?WirKLO1brTm+iTur1e6y8N9hVAxMVV9NB7RmhkG1R1BSQRI9bw2VaZuZt/9z?=
 =?us-ascii?Q?j58hkYglLNjdaOMyzaSxsdvtWssalHdxf3xWhoqDO2hPqAAlKKsKwYVXEUPJ?=
 =?us-ascii?Q?0oEvDEUpVK5ZeEfjiYrz9KS+3JCdq17dUXzzpewsj7eu+ya7JMv1owrkiF9J?=
 =?us-ascii?Q?6JMSFRHvep69I/JwvliPslLxt4NeTsKOMIbXG/SKhgdVHi9L6wrRyjh+T3Q4?=
 =?us-ascii?Q?KIjEcJ7VeWM5xHtnbD1uOAmIfMcMd+3+J75oCfL6vx+CDrL//SjLlwF+yZio?=
 =?us-ascii?Q?EHRrHSz9I+Jrf7PllkcmnGi0rd5lP8Qr0XysOeHWEifN0MMuUquDMhLuxZT4?=
 =?us-ascii?Q?ivZcrnqzS+nf4k8ShbdhIsoiHYXzWeobAxrIaH+wz44KbWlonAZphgR8Qok8?=
 =?us-ascii?Q?HNaUifznwwPXjEi9fYjaidMYgX24qku6IU9HKFbg6+rFSbdIt/xOb6RYsh3J?=
 =?us-ascii?Q?F6U4C36dcxO8mJ+8cb/B+IdtuwErUC3Jl9lX6CiEVULw5pwmpZNNPgsNeen/?=
 =?us-ascii?Q?/aBKDFClBaE4KuT9LFb5sC2mQ1jLMqvJFei5rK6l287VpHT5pdUQpiB4ohYa?=
 =?us-ascii?Q?6rIwOW6G7mOcKNtOCaYLw3dOt+Ny2Em/ktQSz9Al7JXWbbChlf0B1hCDwPNE?=
 =?us-ascii?Q?eq1GM+Syy+MyPyLtig106HgVeOqJ3bVgTzdGr987zvzU2nZ1UM7B23/bbrwz?=
 =?us-ascii?Q?J1afQHTLwba5zuaeZkfa6d/0mTIEAia9EQmsUa5pGqK08xDz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6734d1fc-4075-4c5f-8f72-08df551a2b19
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:58:19.1605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DNj3wRFC4GcZHgKpGSNgd59+EqwxaEnjepq/Anrsgn8uUyUqaAWw0gUFd0+zBaqPYwMGCHBAccXFOCXFhJL7bA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6640

On Sat, Dec 05, 2026 at 11:47:22AM +0000, netdev-bot+sashiko@kernel.org wrote:
> There is also a possible side effect that I have not verified.
> fib6_new_sernum() wraps at INT_MAX and validation is by equality. At this
> rate the wrap comes much sooner, so could a stale dst briefly validate
> again after it?

The wraparound is not relevant for the current code base where we only
test for serial number equality. It will become relevant if the "main
series" uses the serial number as age. A dst that is not checked for
long enough could validate again.
