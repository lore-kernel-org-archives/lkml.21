Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797924398;
	b=jWWP0picfQwxpsY2qHMJimVaIzbLouRVW2vU/AGERXjgGS2/UgRHTwX06nRJrPVArcJM
	 6GKUv6NnlGjOuhcx4b5UYC0EuwGFXB1GwcMKoeO/WoUytgbSOMeihZ5yuDu7cX5PU53dK
	 cvSgK3olZDFueOcDqVipALq4wnfoEJliVyFBjcFRsbg2l/tAK3/ml66C5DI3dAqiGU3kw
	 fu/yRcUM1oQfwmEYJVyC/dEVdfjDac9GiZEE35XJBWHid02spKs6JgkNyF3CU3NNFjO/0
	 zP0vcscvEkGcwM4aAXBVgxxJmYI1lbE4q5EtzxvgGuXKMhETtlQ5zEB1N/aMY4MGxtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924398;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=L1Pbdv1zii4+3nc2Pvxh/LukzQpS6i5/sbEWI/5ABAs=;
	b=nzdy2cmCKADsxNAtn6jITRvr9Qo3y6HTn/AxuiD3Ps1mRW6euBzPFm4Lw7/2L5GmJ3rS
	 DQLROEmzY/FNAQgtmBFc1Fmx2+XPo2XevUlfwdQq2q9PAgkCqNogov+30Q5h1tDDCve05
	 n6gsGp8+eZxhfXyjq2aJ6a56y5hRwbC9yjkRCJr2Djx6Buf8s3QCKfI2qL99XA54MGfeK
	 kYAEGDI8D4RIBMeQfg90DGlrrLAh95MIcOdQmarFWa2ux3awTUhUe6HpzR4ec28yxrPsf
	 W6NN6kRNtoaNNWSnoNNCAUGxZy9m2VCAZaJZSggoEopggPGXp8cgVHB6/nzE9ic96aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rJTRdUMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.2
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013002.outbound.protection.outlook.com [40.93.196.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693FB606A31A;
	Tue, 22 Dec 2026 07:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rJTRdUMx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mpUID9hOT+qppL7zy96MqKHETI3pgJh3Bg79GCUqdZQbkh+Od2wWtHN8217M3XYvUfmmb5jy8dyA/RvgyKCHsNbZbj0YxYTMDPKvpTwS4MttjXlijZ82eKK/kCEHkwyjYZXL90CWKOIUNDN2/PODaKpfFE7/iK3sgXMbHqVoKg055MVaOPwoiHCLvC52MZV1f16oSuUEzTkyq60EuM6Y9KbbSiht+7dmiiBcowKdhsZKC4yfogI0ohwaDTNTlYn5o4Gy+L5jF+BWKIKOrixWTNOOP8OOu7raJQy4s0bSoFGIafTxpSppn6xWkg8fhedBkaNOw4656YhYAzsNoFPtsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L1Pbdv1zii4+3nc2Pvxh/LukzQpS6i5/sbEWI/5ABAs=;
 b=Z11zurlSI67oulsyQt0/SUynCwTn4CpUgV7n6Tk6VBHNC+c7FX21imrmO5lE1pRdw85uKhld5GpfPGkyDfnnIIjEErV7+WEnan9tpe9atYDuRfo3suKEGq0GnGhC7W2n9pqz3Hn+V+gYbYjnd0hba5RKerCtF9NVC4sPjHA80Ry07biCyAvKxkOU0bmRcTTnP+rE5VSmFlnUY7ZStiIPyPUnxAATOjO/HnIWLeV0NgYrWBtFLr7lowvviK/GbgZeI/NZabd/g3zPGH4gdaJEE9KKsq5RoTXQHWcsffev4khTDBqZ+uglbJvabx5GsU2Gh0Mh2CbQZqMrlsS+qdcw6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L1Pbdv1zii4+3nc2Pvxh/LukzQpS6i5/sbEWI/5ABAs=;
 b=rJTRdUMxoiPuAsVx+l12pH64qHJLnci5InA4Ilp/rgXXgiOY78xvlIyq1ItNuae22dih/xoEzDrbgyuCO1uLjfm9R0B+5dQZDcoIXhFf32zgdgOJ7CqWyFBdBG8T525IQSr38CwS7UsEy98lY+pHSIoDXAn3TRsNOoJ8aCEPjMc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN9PR12MB5354.namprd12.prod.outlook.com (2603:10b6:408:103::22)
 by IA1PR12MB6163.namprd12.prod.outlook.com (2603:10b6:208:3e9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 22 Dec
 2026 07:26:34 +0000
Received: from BN9PR12MB5354.namprd12.prod.outlook.com
 ([fe80::7ae3:c4f2:733a:50bd]) by BN9PR12MB5354.namprd12.prod.outlook.com
 ([fe80::7ae3:c4f2:733a:50bd%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:26:33 +0000
Message-ID: <0d601c6f-9802-4a2f-a133-90a362cc6f89@amd.com>
Date: Tue, 22 Dec 2026 12:56:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/3] docs: amd-sbi: document TBAI trace-buffer ioctl
To: Greg KH <gregkh@linuxfoundation.org>, "L k, Prathima"
 <prathima.Lk@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, arnd@arndb.de,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 linux@roeck-us.net, naveenkrishna.chatradhi@amd.com, Anand.Umarji@amd.com,
 alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
 linux-i3c@lists.infradead.org
References: <20261111054034.2453874-1-Akshay.Gupta@amd.com>
 <20261111054034.2453874-4-Akshay.Gupta@amd.com>
 <a9862120-e5e3-4ddc-b281-5712a256ff4a@amd.com>
 <2026121803-thirsty-lecturer-7e31@gregkh>
Content-Language: en-US
From: "Gupta, Akshay" <Akshay.Gupta@amd.com>
In-Reply-To: <2026121803-thirsty-lecturer-7e31@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN5PR01CA0010.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:261::11) To BN9PR12MB5354.namprd12.prod.outlook.com
 (2603:10b6:408:103::22)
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
X-MS-TrafficTypeDiagnostic: BN9PR12MB5354:EE_|IA1PR12MB6163:EE_
X-MS-Office365-Filtering-Correlation-Id: 2db32c21-d88a-4a20-4ace-08df5ffce7de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261021123027099003|261022115727099003|261021130227099003|261022075727099003|261022113327099003|261021135927099003|261026130827099003|261028144727099003|261102123227099003|261022105027099003|6133799003|56012099006|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	lJe90byv4m4BT896aRB2GrMdOMUK/Wi6xi35dPyQTWnAN8G9B/1HYozPpjQ0rek1pF3V1GpX1a6ntO4/3ngs+pnF9U8dsc0E7QlhGh0Kvje1Hzm54hjWnvTxhuaLXwYPwIX435i1neDyZrQd8A9YlZaESX7h85MWGWJXSfYzwVkx4bxHGqkvriPwAAyfi/e13E0MDJN6WksEPk7XU6cStFkLLnbE2PSS3kE1JT9aFZj13lhPa9Tao0I12uz6edZ87BDPz+fPvd+/guWKt/d91D+NBHlPqpia/jKQPKopRjYR4nsQN/jGBCwhkNveqcAIPaFTeL0jVjig3F4GXOM5xJ7KTPXEbRIsFXX1p3QB+BRPQm18r1inztQpLW4fwQJFTKUaWH65gzlcX7IuWS+xvwBMYavaUTwZEaoCJcW+UApStD4LqG8aH0qB3hbSDYm7Ns5U13q/AKKJBU/3NaOJo6KC7uqcOtW951suQTML+gAw1XMFyMW/AmwNs+q/38Ils4B/jFnw6dPqNiXh200oabjNAJXPw9/aQtIDJ85TG589+MDCgWJmLXg8FcZawGMFxQD/vtVpfzz1RFZUR5ms2GTG4eIkx6WheM2Xyk57gzp3VuUOKC3CT2mVZKqhK0o6IkOTa2fEZtqg5lmy7Pp1FH+fbcrg6CcbypRtSqnvSSY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5354.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022115727099003)(261021130227099003)(261022075727099003)(261022113327099003)(261021135927099003)(261026130827099003)(261028144727099003)(261102123227099003)(261022105027099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1BSQ2xadFZCUFNDV1lyN3F6NjNnU3gwM3A2SHpoK21LMUdJcVlIMnp6RFU0?=
 =?utf-8?B?emdwMW9VQlh2RW03ZXYrckx2ZWFZWjBnT1FZaVlsMVVIUWpiYlhkcDRlK3JF?=
 =?utf-8?B?a3pYVzBlY25FNncwZURrSStFOWRPdnRoUjBNSURCd0N2Q0lQUzZqdjIrK09N?=
 =?utf-8?B?L3VyZU10R054U2xOYlBWMXZZVVRWUXlNREFMRm9mcDhHVnBRbGNFYVB5MHZ5?=
 =?utf-8?B?THBCSUExMkFacHllK21hUVJkNEZyK0hJa093VEpzaVphRElxd1NPcTBqZTFB?=
 =?utf-8?B?RDZ6N2dpRldLTW4yN1ptczBWSW1RS1V3ZkdRa0pNaTM3UWNqNllISEZSQUlt?=
 =?utf-8?B?MzhHK2k3bCs4MDZhbzBvVEVqcS83Z1VMWmQ2U2FMRTFlY2hWcTJUSEpnQUpV?=
 =?utf-8?B?UDZWMmJFV3EvRzBpMEx6SFlzR0lSYUhSd3VCODM2WU53OXBkdHArUUhONUlr?=
 =?utf-8?B?dyt6VnRLanhjS0pGZ2Y2RStUNjUySnB1cmRLdXlFMlFleC8yZkoySGdwRG9E?=
 =?utf-8?B?WkVDTEtGQTNZdGFTU3A5YmxqcTYxRXRsNmp1QVlLM3NGZTcrQk1NYmZUQlJk?=
 =?utf-8?B?bzAyWFhOdlRMV0VXd3NialhEVWZoUGJGZHZRSnBuZHpQMFQycXZMVFVPQTE4?=
 =?utf-8?B?UUE4OWpYWXFpbGtDT1poTEFtNHp4eHN4ZlVpYUZpekxuQ054R0hQNmlRb1R0?=
 =?utf-8?B?ZUNBUGVrbVE0WVpjR3lVL0NJOG4xaG1RTkcvVnNDOWJIYkptcGpXOVhXVEJT?=
 =?utf-8?B?dFBBdE9CcTJMM0k3ZGJuc0dsampJdDNScW9yMUhqb2F4UFg0R3E2bmxMRFoz?=
 =?utf-8?B?cnpoRHNYNVpyTGs4Z1RIbG1EL0VOQUFqSGpjeEZJWTl5cmpiamx3NFpuMlhY?=
 =?utf-8?B?bTdXYzRTTkpaVzR5TVp1czNTc0Y5RzNRRk1LV1dPL0hSRjRrSXlnQS9CelZN?=
 =?utf-8?B?RnhnYXZZWTMyeDZrYTVLTGo4U3lmaXUyWWRHWmgrVkVPNXZEYmdBVXVibU5y?=
 =?utf-8?B?TEp3eEszZW9HT2FJNndjSkFuODBkWlFvRWllOElsRmJwMDhxb2RrMFU1THV4?=
 =?utf-8?B?VmpYQU9UMDJ5WjJlY3BSeWJ5QkZqdldBRUdFVDJad0g1REpjVjV6K2JzQTNm?=
 =?utf-8?B?Z1p0TVNFbWZmUGc1TWp2cVhmc1E3YytHR1RaSXJxSDFqazV4dFR6N3llelJ1?=
 =?utf-8?B?VUh1SHV4eGc2MWxGZDhodnBHRHdiTFRlMGp3SDFnaFpPbHdBV3RrYXB0Ukgy?=
 =?utf-8?B?RkZGNXJkb2VHL0JOQTQ2bjcwTVp6UEI4SzhUYWNEMXh2VktoNzdTWVpONUhT?=
 =?utf-8?B?aFhsY285WHRGYTVNSjJJbW9rT2QvaDRqZ3UrdGRJVWUwL1RxMC9TS3JKSmVt?=
 =?utf-8?B?OTcrbTF2b3pURHpJdVZDbjRkM2pncndCVW9sQ3pHVHFjZHVkZE9Hak1XU1N3?=
 =?utf-8?B?OVh2a2ExeU5WQUh2K0VhU2gvN0loandRQnJQQzhQVEFRcmJvbW1QMEFQOWRy?=
 =?utf-8?B?U3hoUHZaTjRhUXpLY0FQVjFOWXVZZG00eVdFN2cxTnhZTnZMajVla0ZLRWYx?=
 =?utf-8?B?anFTMWZsbHZxczMzdHp2eWF1d3lxMURQSWcwR3U3bE5WbUJCTEFJdVE3cmRC?=
 =?utf-8?B?MzZtUHNHWDBiZHR3YUoxVzM2Nk1PNFk1RERpTThvSzU3dEQ0VXZLOSsrSk1D?=
 =?utf-8?B?TkdOdVlqM2xRUlFiRG1YcmF4d0pDcWUxbk1lYTFoRitzYzhoait0aWltbFFE?=
 =?utf-8?B?aVVaZDBoRDFqbWtwMnZEK0ZWaUxKMkI3WnRubSs2RHFiS2V5amMySnBhSVpB?=
 =?utf-8?B?S2NZMG9FNVJjdHlIcGZBK3BYOGQrMWlselBRSUg1YU5mTitMVjBmdG1TVlcx?=
 =?utf-8?B?TGk2RUdJYVZYWjBVWlpNUDluaGdxWjdjcFFPeHZnY3dIcmxRb0g2WDlPdFg1?=
 =?utf-8?B?RGovU3c0M3VXSkFJODlLc2Q4Y1ZKYmFXUzJXOUNUMWVnaVAyYTZmSU1nSzhS?=
 =?utf-8?B?bG5IUGg1UElTckl0K2V6WVcwYnJnQmlDa1RIdExncGMwek42RSs1T2pEeUEr?=
 =?utf-8?B?RGIxTXZlOUhzeVR0cXJEOEVqY2xKS3hzR2tERnVMeGFTdkxUcXFncDZZOHkv?=
 =?utf-8?B?SmN1cUMzRHRHSFZ0cmxvaWdxNytFRGpNVVBNblJ5Q0NaOGtTVjJZanFkcXpn?=
 =?utf-8?B?eHBoSk5ESkd0VmNsWnp0cVVPZ0ZOWmdsdjBLTlExYkZ1MGlscS9tenA4NmdR?=
 =?utf-8?B?bnBIQUxBRlZzRWtiWDllejNHeDduYjhWNk9tL05yWlJsRDBTWkQrRlJBaW91?=
 =?utf-8?Q?yz3z1CjogHmXtpAksO?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2db32c21-d88a-4a20-4ace-08df5ffce7de
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5354.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:26:33.7551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zjeDX2cCpT8xdT4ouwKARNI4kw6cXNy28aaUnelqJrBJnGh9fR5MUEXh7EQZ7Gzqmod0nBRlXUdL8dxkSYrPUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6163


On 12/18/2026 12:57 PM, Greg KH wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On Fri, Dec 18, 2026 at 11:40:58AM +0530, L k, Prathima wrote:
>> On 11-11-2026 11:10, Akshay Gupta wrote:
>>> From: Prathima Lk <Prathima.Lk@amd.com>
>>>
>>> This change documents the SB-TSI Trace Buffer Acquire Interface (TBAI)
>>> in the amd-sbi guide. It adds a prose section describing the shared
>>> /dev/sbtsi-* node, the I3C-only requirement, the acquire and flush
>>> operations, their return codes, and the serialization with register
>>> access under the device lock.
>>> It also adds the SBTBAI_IOCTL_CMD kernel-doc reference under Driver
>>> IOCTLs and lists the ioctl define in the user-space usage list.
>>> The documentation build was run locally to confirm the new section
>>> and kernel-doc references render without warnings or errors.
>>>
>>> Signed-off-by: Prathima Lk <Prathima.Lk@amd.com>
>>> Signed-off-by: Akshay Gupta <Akshay.Gupta@amd.com>
>>> ---
>>>    Documentation/misc-devices/amd-sbi.rst | 60 +++++++++++++++++++++++++-
>>>    1 file changed, 59 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/Documentation/misc-devices/amd-sbi.rst b/Documentation/misc-devices/amd-sbi.rst
>>> index 648d743903b7..9cf7c003d00c 100644
>>> --- a/Documentation/misc-devices/amd-sbi.rst
>>> +++ b/Documentation/misc-devices/amd-sbi.rst
>>> @@ -53,7 +53,7 @@ SBTSI device
>>>    sbtsi driver under the drivers/misc/amd-sbi creates miscdevice
>>>    /dev/sbtsi-* to let user space programs run APML TSI register transfer
>>> -commands.
>>> +and, on I3C targets, TBAI trace-buffer commands.
>>>    The driver supports both I2C and I3C transports for SB-TSI targets.
>>>    The transport is selected by the bus where the device is enumerated.
>>> @@ -68,10 +68,64 @@ Misc device:
>>>       crw-------    1 root     root       10, 116 Apr  2 05:22 /dev/sbtsi-4c
>>> +Characteristics of the dev node:
>>> + * Different xfer protocols are defined:
>>> +     * TSI register xfer (SBTSI_IOCTL_REG_XFER_CMD)
>>> +     * TBAI trace-buffer access (SBTBAI_IOCTL_CMD), I3C only
>>> + * Requests from both ioctls are serialized under the same device lock.
>>> +
>>>    Access restrictions:
>>>     * Only root user is allowed to open the file.
>>>     * APML TSI Register transfer access is read-write.
>>> +Trace Buffer Acquire Interface (TBAI)
>>> +===========================================
>>> +
>>> +Trace Buffer Acquire Interface (TBAI) is defined in the Thermal
>>> +Management (THM) block for the BMC(external controller) to access the
>>> +Microprocessor's (MP) trace data, and the interface abstracts away the
>>> +Trace buffer target address space for the trace buffer destination.
>>> +
>>> +Trace buffer target (TBT) refers to the on-die destination of a trace
>>> +buffer entry.
>>> +
>>> +The Distributed Trace Buffer feature is to have a common debug tracing
>>> +solution for all MPs, that is natively visible to the BMC (APML/MCTP).
>>> +Each MP (bootcode and off-chip FW) puts trace logs into its local buffer
>>> +and provides an interface called Debug Trace Buffer Acquire
>>> +Interface using SB-TSI registers for the BMC to fetch the debug
>>> +trace data through the THM out of band (OOB) I3C.
>>> +
>>> +TBAI is accessed with SBTBAI_IOCTL_CMD on the same /dev/sbtsi-* node
>>> +as SBTSI_IOCTL_REG_XFER_CMD. It is only supported when the SB-TSI
>>> +target is attached over I3C; on I2C the ioctl returns -EOPNOTSUPP.
>>> +TBAI requests and TSI register transfers share the device lock, so
>>> +they never interleave on the bus.
>>> +
>>> +Two operations are supported, selected by the command byte in the request:
>>> + * Trace Buffer Acquire (0x31): read 1 to 32 DWORDs of trace data from a
>>> +   given look-up-table (LUT) index and entry offset.
>>> + * Trace Buffer Flush (0x32): reset the TBAI internal logic when the trace
>>> +   buffer target does not respond. The 32-bit flush status (0xDEADBEEF)
>>> +   is returned in the first DWORD of data_out, low byte first;
>>> +   fw_ret_code is 0.
>>> +
>>> +The ioctl returns:
>>> + * 0: the request completed. All requested DWORDs are valid in the
>>> +   fixed data_out array of struct apml_tbai_msg.
>>> + * -EPROTOTYPE: the trace buffer target reported an error. fw_ret_code
>>> +   holds the AMD_SBI_TBAI_TBT_ERR* code and data_out is zeroed.
>>> + * -EMSGSIZE: the device returned less data than requested. Nothing is
>>> +   copied back to the message.
>>> + * -EOPNOTSUPP: if the SB-TSI device is attached over I2C.
>>> +
>>> +After -EPROTOTYPE or -EMSGSIZE, issue a Trace Buffer Flush before
>>> +retrying the acquire.
>>> +
>>> +reg_in[4] is the actual number of DWORDs to read, from 1 to
>>> +AMD_SBI_MAX_TBAI_DWORDS. The driver handles the hardware encoding and
>>> +splits requests larger than 8 DWORDs into multiple transactions.
>>> +
>>>    SBTSI hwmon interface
>>>    =====================
>>> @@ -126,6 +180,9 @@ Driver IOCTLs
>>>    .. c:macro:: SBTSI_IOCTL_REG_XFER_CMD
>>>    .. kernel-doc:: include/uapi/misc/amd-apml.h
>>>       :doc: SBTSI_IOCTL_REG_XFER_CMD
>>> +.. c:macro:: SBTBAI_IOCTL_CMD
>>> +.. kernel-doc:: include/uapi/misc/amd-apml.h
>>> +   :doc: SBTBAI_IOCTL_CMD
>>>    User-space usage
>>>    ================
>>> @@ -166,6 +223,7 @@ The following IOCTLs are defined:
>>>    ``#define SBRMI_IOCTL_MCAMSR_CMD  _IOWR(SB_BASE_IOCTL_NR, 2, struct apml_mcamsr_msg)``
>>>    ``#define SBRMI_IOCTL_REG_XFER_CMD        _IOWR(SB_BASE_IOCTL_NR, 3, struct apml_reg_xfer_msg)``
>>>    ``#define SBTSI_IOCTL_REG_XFER_CMD      _IOWR(SB_BASE_IOCTL_NR, 4, struct apml_tsi_xfer_msg)``
>>> +``#define SBTBAI_IOCTL_CMD             _IOWR(SB_BASE_IOCTL_NR, 5, struct apml_tbai_msg)``
>>>    User space C-APIs are made available by esmi_oob_library, hosted at
>> Hi Greg,
>>
>> Gentle ping on the series. Please let me know if any changes are needed.
> You are adding a new user/kernel api with no real user, going around the
> i3c api, right?  Why?  We would need the i3c maintainer's ack at the
> very least, don't you think?
>
> thanks,
>
> greg k-h

Hi Greg,

Thank you for review comment.

The intended userspace consumer is AMD's "amd-bmc-ras" used by Baseboard 
Management
Controller(BMC) applications for out-of-band processor management and 
diagnostics.

TBAI is an AMD-specific protocol implemented by the SB-TSI target. It 
allows the BMC to retrieve debug
trace data generated by the processor's internal microprocessors without 
having to manage their trace
buffer address spaces.

The implementation does not bypass the I3C subsystem. All transfers are 
performed using
i3c_device_do_xfers() in I3C_SDR mode, through the existing SB-TSI I3C 
device driver.
The proposed ioctl exposes only the TBAI acquire and flush operations, 
rather than providing
raw I3C bus access to userspace.

The existing SBTSI_IOCTL_REG_XFER_CMD supports single-byte register 
access and cannot express
the TBAI command and variable-length response sequence. The driver also 
handles splitting larger
requests into multiple transactions, updating the offsets and 
interpreting protocol specific error responses.

I will CC i3c maintainers and seek their review on the next revision.

