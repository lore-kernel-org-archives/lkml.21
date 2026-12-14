Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212399;
	b=ANl2gVmL69yebpqgx7fZmiAt8TE2kTQx4Y4Vp+M5jP4MqjAAiG4whL1IuYuZl8JX6xHK
	 xcmilmppPuuAKjOrIqIXCiaoHSMMgnf8CESz6FO0b8ep/o8ii/XXg9Anys5x0dkzUxKcW
	 Q54t680GsiHoEoy5Y9eg+mPUG/8Pq2a1EVcEFGafJOJ/ZAmvbiK8dkNPn4bcZffKy7XqV
	 dvnzWak8tEKWH4Z917lzpCHXTOiAo+dOyPCJfk05bdbsBIfr10H843rLKu7otjYq6PbcH
	 xLAM9seQ0wjAuZNOXGGBEPkTsjzcO0RtzbLK6K1AHW92ZCrr0T1Y+0Juhjwg5IPoLCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212399;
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
	bh=BmfpwCXe9Z26rFXooU9OFF5d0d0thaxb9233Bm6TXgE=;
	b=sfj5twj+DTZfFx41YZTI21fuBUM99Fa7TKDWg8DvE/AzC096C25v6VnZynpgI2EExvge
	 y5Yt5cuKP5fb+lEWR/CUOHUN/biF5UqkYuh/Ur8dbdQs4lSmvS+rLC2aqkY3u1eCZX4+B
	 8SOtLPwyFRFDTzrHn9WsT3nGB6pMlJ3TUHdbAMS3d/BNQTjytEjsuQYuVOR3ryXYndAxS
	 WfG/LOYwgKus3VuoV7w2mhXpKAcbGeuZ/6xGDYGHLjI33z0d5n5AYV/ynLSlFSttLVHE2
	 7ek/ttf8IfYJy8tpDJvSdVdz3kttvJJfRaFXHMz6n0Oc0m+/v7JREYylaot0/4Vo6IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mUoTODdQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013071.outbound.protection.outlook.com [40.93.196.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B6606A327;
	Mon, 14 Dec 2026 01:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837B6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mUoTODdQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RXZv5cnWhY540gsWQRAmoShZTXa9/W5HEEZzAs1CKfOtYJPX0Cs2g3Hy3wl8rOoxvbbOeIEimWOgxHTc4cgVdjIvYbdojUMZTAQI2ypVGhx263xJO39exFDAeaD57HDd7AbuN6yYTPBJa2wvWFu+pIZ/C+JhtxA7YLHx9Q8NFjPuk+MOlGY4x2l1Tbc5ZcQdWAkVkJWXQogZvAfZ1AMSC4dKHiqtri6qDFWzd9nIMMhscXSGPFdHNF05Iva5TwHPnDePakdGGICD5S7erZqIP33qeFYp+b3K4h7cFTLVPCiu7k7sSNoPw98jvMKwvl/2XGZZudb7N+ONZqKjFN4VMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BmfpwCXe9Z26rFXooU9OFF5d0d0thaxb9233Bm6TXgE=;
 b=xXkcpbpZg1i15zKLhzN0slJ5Ji84nsQSbLr9CgWIfp4KirA1BIspkOhjT+za3110IaRd7eo6J9AkvCnyjta44xDSWA8RiSUi+hKtim78cAdwfTVtMfxlkDAg8A2s7y4yoBfq8Fu/lxX+CsXRX1ePYdn/+u3KW/Jo/0vis352IGaiui9xUNWuHAYMRvX4ecZu1rMmZeptqNS+7SoI/uczwhwZOQ7aWx4vC9/MSP3gMxNrgxTUoBNITIHLieDLm8Kw2fBTkJmtdw5S5kE6MvDpgjxkUXJmLD/R5w6agflMbybJJZ7CmA25kGwkzI1wBbVbgH9QH3iQJemJbAr151kV7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BmfpwCXe9Z26rFXooU9OFF5d0d0thaxb9233Bm6TXgE=;
 b=mUoTODdQR4e2cbKQJhvQJjIiN15pAoTO9K5fwBG8Ha1prcexliXVqOHk409ERIx3RkAImUzi+O2xvAmjQgjhjcnkKlxMtyMqotYVCVepRQaOXTrcK904idm35kV5vowm3i9kjLQGjeLJrvTF28ghRT+98jsER2PUEP7r12ne/auMb8Xw84S+fCG8ql2jIaJX6u8mrrs9gqxhuEC/aapN5dk5ttESlC0BOLF24HjaxBsitsQOdwcYqF8BQWhVyAdFYPftcjh3yDS/IFRsYm8wggFjezHS5QYWLVxIFtmW9crPvcStbZkHuEwPTk/oxOztgGvYWX5qIeiEYzgPHAkDhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by PH8PR12MB7207.namprd12.prod.outlook.com
 (2603:10b6:510:225::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 01:39:55 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:39:54 +0000
Message-ID: <721c120e-1c68-43e0-946d-df7e9fbed822@nvidia.com>
Date: Mon, 14 Dec 2026 09:39:46 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ipsec v2 2/2] xfrm: use cached offload ifindex when
 migrating an SA
To: Cen Zhang <zzzccc427@gmail.com>, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com
Cc: horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 antony.antony@secunet.com, baijiaju1990@gmail.com, jjzuming@gmail.com
References: <pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-0@gmail.com>
 <pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-2@gmail.com>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <pm-xfrm-core-objects-candidate-0050-v4-3c6b8c5369a802e9be0e-2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:4:297::14) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|PH8PR12MB7207:EE_
X-MS-Office365-Filtering-Correlation-Id: 550b3fa1-abe8-453d-bd89-08df59832766
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|6133799003|10067099003|261022113327099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	/9OwvAsC48gTwTeAfmLjm1i+h1nQC8M9bUjhO3z+7D0iffTn95aDgqiXHlbms3WftjuUMPOk1SKzY3y6WJe5hIaZGsIsbH6bLly6Dh3eqg5Uo7h6XSCpRUEiuaoIUly/mF41ZwxRiLp03SuCj1pEEdhS5zPVDOM32fjfMGEYSXJYYHqYsjiYE12NDStzwhc88CuqQq3ZG/sk64Gi24+rezLY0iQxRSo054Ifcq7KXJn7QSYQrP23Qe3NysDY+vNHa+B2iK04AZYt3OABi5kvTI5esuUWst7pYvJGgaItiqACH4JOS6eXfEwwN2rkLSSOhBusMPaVo/qPmBYiEcW0rq8fXpM70oOQz/6n0F6S3qtu9XILvo7p/2q54AN+9r4DSHMCDOAqFNCsRvdKbHfwP4PlXKQLZBKI2AL2NPtOyIXxZ+zIoTIoDS3YvIGtDBfN+Alf0Z6WWfFjzSuxzIq23cxwdJRCPkjIkEepwO1H9CuVL+C/Ja0VyFegv8EUmOewJ7oP9BwbcgjKMTm9lKkIwqYWbmWJXRp4gTvtMPLKpFHRUi60k4gYNPTncIDgdebnHJk48JAzgbJOLrGBZaPR6D2krylNasFbFejpzgUtf5TysHh8aU+y4zgPvNn1zTlu2i5GCHb1clZ7zSaWEBNcnexI7cwDAnN3Jpw6jJfTja4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YkVrR3Vmc1lQQ1JRald2dmkzUEN2RmxZL053aWRudk0xelhrb0IwUjF1M2pG?=
 =?utf-8?B?eS9JbkpWclpKSFAwbmtoRlNxeG04UlA1VGZ0V1ZYVStUdlI1bTVRYTlZOWtM?=
 =?utf-8?B?dkZSQXF1dXBPajRBN2NReW9iVTI4c0V2cjB6VmM2VVk0ekVpc3VBenIvdERR?=
 =?utf-8?B?cmlFM3NNNHVRbW1weStyRklzdzdpVmdEK3BiNEVUZzYvNHZHWXNNVElsZjcz?=
 =?utf-8?B?clg0NUNpR1FhVkloZGszMWptM2JkRXhmaWdMK01OUllNUFdNcGYvR0JvUWxk?=
 =?utf-8?B?dEQrL0UxTTdjREFCaEJCWFlFYjVUWExOZThXSGhnQzF6c0dENXNSYkk3TGt3?=
 =?utf-8?B?amsxZS9kSlZOczBYTWZzNGNUcVVYYk05alFKcjB5OHdmMEZPemQ4ZlloRHhT?=
 =?utf-8?B?L04zcldYR3JOK0gvZVRHYWhDWHFNczdHVG1xRUVJWklEWVpZRzdhNElzMXl1?=
 =?utf-8?B?bENlYzV3aEtoanQ1M3BsQ05NaGxPcXo5N2N0MzVHYUdPK0poWlp6VERiNXNI?=
 =?utf-8?B?ZTZKdTdlQ0dLUVJldVEzdWoxV09CbEJHTG1vMklOZ0ZTaCtsdi8zb215ZTNt?=
 =?utf-8?B?azBGQ1ZuQ3N4NjdRQXNtSHY1N0ZyR21qUXMvNGxPVDlrakxkei9hVWhtenNu?=
 =?utf-8?B?QlRiR2Z6bUM3czZuS0ZZWG5rVS83b2ZQVnlJeWtjbnhTVUZEQ1FkaXdWU0lX?=
 =?utf-8?B?WDhuY242ZjlhRER1WkFWZzBtVjNJZWVudnVoYXFTVFhJNGVxRWFPa2w5Tllu?=
 =?utf-8?B?UmJmQkdnYlRUeEgxakRkRFZGWTJ5eDFFZTVNZHU1aGFDcnFHWHVsM3oyZnlK?=
 =?utf-8?B?RElQciticGlab3Z6VXd3S1VxMFZubWo0U1ZaR2pIOG5lSHVudjl1cTQxNWU3?=
 =?utf-8?B?ckVDdXhPNWNheDkzYXJpS0YrbmwyT2duWWlSM1JKNGVVakpUcGtSQTBMRlY4?=
 =?utf-8?B?QlJkalQ1M3BmcGdSNjFwdmQvV0dIaldNaXlQdWUybDNnRUZRT2lycFptZ012?=
 =?utf-8?B?L0F1WHhMdmI5OGNMSkkrV09ZclJRV0l4L1RibEVzWTluM3lOZ0R3b2RFaUJt?=
 =?utf-8?B?cytyTHJNUWd3eXpqeEJ6TmFVK3c1aHRqaHY5Zkl3UUc3R1pUVG9oUzZJMzdu?=
 =?utf-8?B?QldoZEFNMDV5UVBRSG1KSDVSa01RZHovRlNoY3paakJFclpKK0NNZlljbThU?=
 =?utf-8?B?aU5vNUVJZ2NaTFg0UGthMXpCS1Zpd1JnZFdVYjJSOElZSXVKTjZ1QWtaemVC?=
 =?utf-8?B?MTlxM0dNZXIrcFU3VTVNakVWUHZzNFR2TCtOODdZWGRCdEJsTGdRMEw0TTdY?=
 =?utf-8?B?b2dhRGEvelZJQm4xRGtmVGozckJYR1ZMamZ4dUt3bWoxc2wrR1l6WkdoYUMv?=
 =?utf-8?B?Rk1YTjRZM0xRZlFMcStUalhYUWlZV0pBU0NjaWl6Q29vRnMybkRQWm5SMkMz?=
 =?utf-8?B?c3RpWFdJcVhSOGpCOHE2bVBWNGhBTVhRYWx1VWwwN2J4bElMSjFWVzZyMk1s?=
 =?utf-8?B?azdrdXVEYkdWSjhzaG5GNkh1eVg1WC92ZWdzeUptK2dDdkFVT296QmFqWW9I?=
 =?utf-8?B?MlE3R09WL0NmTkxNdmxDVi8xU0ppL0daU0RJZkRMUzlkeU9LYnQ1K09aR2dY?=
 =?utf-8?B?UWZJMUFLMGtSa05RaTZSNm1qWE92ZDg2NGVRcHBCSjRTRXNhemZNTVFqQWJp?=
 =?utf-8?B?ak5MMi9rSXJGb0hQeHgwcjF0ckpCOGMvZk82VU14dHBtTHNRbFBBMHUyaEI1?=
 =?utf-8?B?eFZRZW56OUN1VS9kelpnTmV2VU05Y01VcEEvRzBaZmxVZmx2M1YzWkliR09Z?=
 =?utf-8?B?UnlrWkFhRE9QSFFKRnI1U1lYUmtpeFVJM2ZCZ1pPRDdSVXhuRnVMbmttemY3?=
 =?utf-8?B?aUhieEFVdE9yTmdTTFBzTTZCZE5YOENpb05tSEZKd2ovd29wQzdMZDJOUkNl?=
 =?utf-8?B?NGc1ZlRId0pvSUVMZm41ZGJNbDJQTlFvRGNYTGlFT0Q1YXpLR2hyVnZITTB0?=
 =?utf-8?B?MGJxdy9kdkF6V1Rtc2hpVmw2ZS84S0hPT1YrbHd2dW9VTjBtNFZwd21nNG1V?=
 =?utf-8?B?SHJTa2N2dTdta3hYZ0ZMbVpKNlpCdytlUHU3eWZIQ3p6b3lvYytTc1k3OUlq?=
 =?utf-8?B?T29qSWN6QUpnK2ZmeVI4WmVJb1d4MFpXeE9DRnVzV0NqbDRpVVVIcWFVa2Nj?=
 =?utf-8?B?MEJzdUN1cVdRcW9JblZEYjZYbStwb0VYMko4N2t0QzJ4WldxYXZjNEN1Q1I2?=
 =?utf-8?B?cGUwLzgrWTRXeWNPajVOK1A3dStyL3I0Wmh3dk9IQVlTc00zVVIvM1BERStj?=
 =?utf-8?B?bzU5Nm93cVZqbU1kZG5JaVptT1JUVGtjMHpLSEhINE02UFJ1Rkg5dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 550b3fa1-abe8-453d-bd89-08df59832766
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:39:54.9128
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I5AKN5RpdQzY3JkAkDCBB0Yrgesax4eyDw8Yplt7oS3OCR7KV91IMzRpwcd/7s3Rd09ZFH+Rv151oIh13W7KOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7207



On 10/31/2026 11:28 AM, Cen Zhang wrote:
> An xfrm_state reference keeps its offload record alive, but does not
> prevent xfrm_dev_state_free() from clearing xso.dev and dropping the
> device reference. xfrm_do_migrate_state() checks xso.dev before
> xso_to_xuo() dereferences it to obtain the offload ifindex.
> 
> With XFRM offload and migration enabled, XFRM_MSG_MIGRATE_STATE inherits
> the old SA's offload configuration if the request omits
> XFRMA_OFFLOAD_DEV and does not set XFRM_MIGRATE_STATE_CLEAR_OFFLOAD.
> Device unregister can flush that SA between the check and the read.
> The supplied report used a scheduling probe to delay migration in this
> interval while in-tree netdevsim was removed through sysfs.
> 
>      Migration (xfrm_cfg_mutex)       Device unregister (RTNL)
>      xfrm_state_lookup(): hold x
>      test x->xso.dev != NULL
>                                      xfrm_dev_state_flush()
>                                        xfrm_state_delete(x)
>                                        xfrm_dev_state_free(x)
>                                          xso->dev = NULL
>                                          netdev_put(dev)
>      xso_to_xuo(&x->xso, &xuo)
>        xso->dev->ifindex: NULL deref
> 
> The netlink configuration mutex does not serialize with the notifier,
> and migration takes the state lock only after this read. The result is
> a NULL pointer dereference even though migration still holds the SA.
> 
> Use the ifindex cached in the offload record at attachment, as state
> dumps already do. The SA reference protects this snapshot throughout
> the read, so serialization no longer depends on the device lifetime.
> Annotate the binding check with READ_ONCE() to match the concurrent
> WRITE_ONCE() in xfrm_dev_state_free().
> 
> Oops report as below:
> 
>      Oops: general protection fault, probably for non-canonical address
>      0xdffffc000000001c: 0000 [#1] SMP KASAN NOPTI
>      KASAN: null-ptr-deref in range [0x00000000000000e0-0x00000000000000e7]
>      RIP: 0010:xfrm_do_migrate_state+0x1f06/0x2c50
>      Call Trace:
>       <TASK>
>       xfrm_user_rcv_msg+0x3b3/0xc20
>       netlink_rcv_skb+0x133/0x390
>       xfrm_netlink_rcv+0x76/0x90
>       netlink_unicast+0x504/0x840
>       netlink_sendmsg+0x7f7/0xcf0
>       __sys_sendto+0x425/0x470
>       __x64_sys_sendto+0xe5/0x1c0
>       do_syscall_64+0x115/0x6a0
>       entry_SYSCALL_64_after_hwframe+0x77/0x7f
>       </TASK>
> 
> Fixes: a9d155ea9b44 ("xfrm: add XFRM_MSG_MIGRATE_STATE for single SA migration")
> Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
> ---
> Assisted-by: LLM
> 
>   net/xfrm/xfrm_user.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
> index 781d4ec565aa..1cea24380797 100644
> --- a/net/xfrm/xfrm_user.c
> +++ b/net/xfrm/xfrm_user.c
> @@ -1240,7 +1240,7 @@ static void xso_to_xuo_ifindex(const struct xfrm_dev_offload *xso, int ifindex,
>   static void xso_to_xuo(const struct xfrm_dev_offload *xso,
>   		       struct xfrm_user_offload *xuo)
>   {
> -	xso_to_xuo_ifindex(xso, xso->dev->ifindex, xuo);
> +	xso_to_xuo_ifindex(xso, READ_ONCE(xso->ifindex), xuo);
>   }
>   #endif
>   
> @@ -3462,7 +3462,7 @@ static int xfrm_do_migrate_state(struct sk_buff *skb, struct nlmsghdr *nlh,
>   	} else {
>   		bool inherit_offload = !(um->flags & XFRM_MIGRATE_STATE_CLEAR_OFFLOAD);
>   
> -		if (inherit_offload && x->xso.dev) {
> +		if (inherit_offload && READ_ONCE(x->xso.dev)) {
>   			xso_to_xuo(&x->xso, &xuo);
>   			m.xuo = &xuo;
>   		}
> 

Hi Cen,

Patch 1/2 of this series is now covered by commit bb65a0da99bf ("xfrm: 
Serialize offload stats updates with x->lock"), while this patch 2/2 is 
still needed.

Do you plan to send a standalone v3 for this patch with Antony's cleanup 
suggestion? I can also help resend it if needed.

Thanks,
Jianbo
