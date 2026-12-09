Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802343;
	b=IlxXL/tD5Yq+AAZTESnOrUXT9eWw+2nod5L9/vDVjsDnNiE/BF0FZD9XfisrITHrIzQA
	 D6vmG62t41VIaiMJb1ZgwyHVdvmFMRijY01EGMMIGtvgejrY4P/T/vBJ7pnZBF0WX5C/I
	 q6qXCfuy4Yw45kZ7YJ2dgje25IRU4u0wxrLa0O0osMg5P5wpSUfGb88mkgnaNjMqCc5Fz
	 2ErUvLB6tXGvJ2Z8FOLv1/mmkU1oY4RbNiBrXvQiHdusPM+aGshvkQJ4pgTAyPoHOrugO
	 xYmotB/ib1C71Lcn9fkIvPCytVPL4kT214lxO4pXtPT5c4zIwyAZnYxOLy/OrIwyVow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802343;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=7ERI39HZQhP0CnRh2/3Fp++jy3++thtFzqdg0pBI3Eg=;
	b=bR9oA0+RTq5jqW758PdlnwxN8pYLn2KoQgjYwjVBj4EsmIXFhKmtb9VC9ZlkW9Ew6DBS
	 6ryqqqd56bvSAU7s8wO+k0RiRfeXVddOyoH0sxT4xHgqHOgu0fL76LjveE+Up8hi7zfkD
	 3g4uAUHHFsPqaHKxOreAoMKuFvKE7VtunekDZZzw9FezqLJiHENicLSrmIdYlbFQB/zQa
	 /aEjJ4Sa8Y5kPk/OyUWYTp9fL219fl5hfumF/XN5hdU8epH8tIDsVZdf0aZlOVQdPyfqc
	 9HrcjrbtRd/60F54TcQ6xnSI29YQ8aYd69bW//L4vxRUmtVd2imgaq2NShGjbgqsfMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=niadI7hF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.0
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010000.outbound.protection.outlook.com [52.101.85.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAB4606A31D;
	Wed,  9 Dec 2026 07:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=niadI7hF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tl9txxU/8oN3FR5mc8ficXMsgj+3nF+C2OeYBCedjH0ZsWeBpuMi824CX9qbLokuyDIoj/WZVW6V/gzOdimbMcE0RZpu488/eJfLAriTo4o7YlI9/QuxvhAZ3RDTYfbm6nMomI0aShzGrhxdyfsSNwXnOHRnbgmxlc6to8Xa94Tor4zTjfMEXrfM7sz/gu/3IsR7NG/FfNbMWdG6BnyRPR6Zdq3Wav520NRS3d90HjcIxhpSgv2OXG9C/oCPsr3bOyCic31pPbZ3wjLUjn2/gXM3NJzKwKAypiwChHg3ekZn7wvijTb4shTUIlrDhZm8TOvWe5xUkKp3NonVsBHSvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ERI39HZQhP0CnRh2/3Fp++jy3++thtFzqdg0pBI3Eg=;
 b=Y/T9z6coOnGq5GzOAd6NFeFQAl8GdzpumEeUTfR1ZhgdqkqwvRZhDlQnANHngQQZyPQpcD+msMn8jZafr3CTh59u+TRV2vkSTR5niiIVW6LxEiLzGJSa/iFTKPw0KixK9opDt1M2+BvZ0JizRlXceX0+tnOz/1PqwdqiFKFbB5YfiyetQUQkGmoB7fDcXFdgGH7MqtBEwI9OoamtKuh3r2AL/hPOXfly9+XxeU7eNi90gHup8yxRx4dIK3uNnitlzlxKMmZkngZaLMTXOJjQfTqemY3et3nXqf06SQv68WSqBQlcP4KTLhVHv+olLDlcvkwmjVDOujuURkpPXcgBRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ERI39HZQhP0CnRh2/3Fp++jy3++thtFzqdg0pBI3Eg=;
 b=niadI7hFdmkqhlVfbQ8snlc9+FvSxH93J8OZzcgwMoVe+iYpvY4DVDJT34rTT8/rzPcWPiPkFP7q13dZDYcEXYcUVhoqITiUp0zPhH1yq+2c91X/KBfGvXVJJ0Dz+2PSJIcbfaA7ejGyBuzcEYakjuXPnF8ojAZtRh6W26hvR8E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by CH3PR12MB9080.namprd12.prod.outlook.com (2603:10b6:610:1a7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:45:36 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:45:36 +0000
Message-ID: <01933fe6-d2a9-4cd0-910b-3e0f93a7769e@amd.com>
Date: Wed, 9 Dec 2026 08:45:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: zynqmp: Disable DP for Kria SOM
To: Rob Herring <robh@kernel.org>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/ZYNQ ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
References: <ef31d389e963485d19ea5837d442ab0b1ac39b6a.1794574131.git.michal.simek@amd.com>
 <20261208211859.GA2561624-robh@kernel.org>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261208211859.GA2561624-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0027.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::32) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|CH3PR12MB9080:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f726d8c-a5b3-4eb4-de4f-08df55c86978
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|18002099003|22082099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	AVLwsl2wZcbR85z3z0Go1VVlcnupM8h0kePYjpDYLOabAPu4LrdCbg7nYcwAi7qdB4BBd6Sr+WhgWdMakM56tNTxwEj8tCdDgsLEjQZK99eXvDqVvjgihDKyBTckVrdBxg0gAwTmfY/ionUCOr4fxQDqIRIULNG4Y4FjBLVaGyUjcgiSJDOY2Vk+0IrbwU1XmfdBOqTpSc9YqdmHeRflxfbsiJbizDAHhTJK/G9uRSGXaycK2FKWVk4NFY9Xh8iHSuHAvgtltzRXQrQF+P7FhMECnIwsEabhycJ2TCL6yA+vPCotxIo2XNRCs6UHNxIonbXFRtt0lZUih32v4nzoFOKJw4BFZqfh64QnG04PGm5O7p3cWSl56IXePSKllkTjYkKnR0gaEQF6g3MNhz5xxV3sBGBSJHWq+fZ+QeL7AY5EmlV02v7HhGEG5VPeeFtYQZbOEwFfsi171qa7/QFvvjb1Jw7Ri224xbAo2mPuaMZ706uUqBdG4mXMPyaXksgSxCSfrf0lNan8bKc4gHbXsQc+ID9CKti7PnRGZtFBASffqq/S7FY/QnXatDj8oFYYQFL87z3VTyb/v2gqWNfqHefxIOt8jix2C3uDur1vm+6WXwKyjJ5D8yh6W/BYmEYP68HWUyZHJUbUEoQlfJQo6Tju1C6hcNJHwdLA+Ak8Cj8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(18002099003)(22082099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RmJlM0QrYlBYdzA3WUYyS20zMVM5ekl5Zll1RWFtek1UK2E3cTN1NlV0NWpm?=
 =?utf-8?B?emtQVWs5Si83OWdFdUtSM25iUXF3QThMVVNnd3RrZ1R3dTM1YXlYYStLNUdv?=
 =?utf-8?B?ajljejNybHJvcmtlUi9PMXlub09SMnpMZVJQL3pkUHRIcWNNdXMrR3F6NXl6?=
 =?utf-8?B?QzczRDlVUm8wU2lITGNJTWdZbitaWExmUGxFSThEWUZxdWtFTjNNVklaTlJW?=
 =?utf-8?B?K0N1MTJZMVNPSFEva21vVzhiL21kQzhqNDRORHhqYnZxdm1DTy9qc3FZUksv?=
 =?utf-8?B?WTB3MUdQbnFleVh3cS9YcHJUSlMyeUFoV3REbkJlU0lzakNZYUVERCtRQ09j?=
 =?utf-8?B?U2pTZ21OcWV0K2taK1J2Qk1FcXN6ZDYyKy9sT3M5Um5rcnFXY2dpUkl5SVFz?=
 =?utf-8?B?dWxoRUFoMmZtcUg5bDdqZTZGY3gwMHFTY1BCc2l4Vm84VHNTd2JIR1JMRVZ6?=
 =?utf-8?B?ZUEvaVhQa21GZWZBZFR4djNNcTZCenNzb1liZ2NORjdnYmxJbjNhSDYyQmJL?=
 =?utf-8?B?eGp2M1V0NVVoVlhoRGZwN09JbVdTdHpxTWtPRzVuLzBieGhMSGlOQVl3ZEZH?=
 =?utf-8?B?SDcrY1JKVmFVd1lFZXBVcjhIK01qN0U4RUVvSDJmdWdVQWZxMGx1LzY1cU5Q?=
 =?utf-8?B?YWdFbXJCSncxRGIrZUNWaWJKYVlCQUNqOTdIa3hNZFdyVUpyQXdpbDhOZlhY?=
 =?utf-8?B?S29SMjJoSUtXN0xjQVVrdk04KytLNHpCa21aQnRDVHg4NWdPQVBNVHBSam5C?=
 =?utf-8?B?RndEdGdkb2MzTVBYQWd6WW8xSDZoNXA0Qk9zYjhaVmoyZkVjZ0hWWjMwekJi?=
 =?utf-8?B?elhndVR2TnZBZExubVZKTUFVWE9aMlJYdm4yb3lDUnd1cGdLT2pwWW55N0dJ?=
 =?utf-8?B?WmREdmhCMkVqSktidVMrRDdyTmU5UlVYS0w3aWx2VTBnOGV6SDFPWXR1L0ZO?=
 =?utf-8?B?VVhEOU53NDRkM1JuR01VQ1JRcjNBbkRZdU1GczJPOHlYZlNOTTNnc0VGRlk3?=
 =?utf-8?B?YzBIQ014ZUJPRXpidHNVUHlVdU93cjFlWVJhQ0xtbHpybVJLb0lzV2d0MFZ5?=
 =?utf-8?B?WllhQ2ZuMEhlNHVYUHNSeTFkZkdUUkY3MTIyNFhhdXRIS21mRk5qM2xKNzZ5?=
 =?utf-8?B?M0x4VEVrejU1ZWlmYzlDWHdPN1dRcUVFanVSMUJYb1lacWNNQ3VkUDJ6OHg3?=
 =?utf-8?B?eVBZMEdSSUVWclN1dmcyQUV2RW1PdGxLOWJ6RFpadm90QlQreXB1UENrWktt?=
 =?utf-8?B?bzBnUHZXTVhNendrWElhdkF4NDU0ZWs1ckJsSkJzU00xWk5FYkZwMFZzbkhw?=
 =?utf-8?B?RmNBTWVhRVRTZnRXOTBhSUtwUHdCTjdmS3FBbUZ4YldxRTl2UThiRWhjSUFZ?=
 =?utf-8?B?aWU5cWx4a2lzUXBWS2Izc01mSlVaMjQvRWNIVkk3RG5Za1dzZkRKb1N2SzRr?=
 =?utf-8?B?TTh2cEZINEw4azkrNFJSL3Fhc3Z2VlFQcGJPeGwvbUNVY1RZMXBQYnhIYXpi?=
 =?utf-8?B?VDBiL3ZXS05VOVNEN0VEZkkwYUhYc0NTcXRqM3pZTE5ZZHE2eFh5aWQwQnpB?=
 =?utf-8?B?Zy9LNG1VQk9xUW5UT05VMDArRGVHZjJBbkZMclAyeEZENjYzK2hWMUptcWpM?=
 =?utf-8?B?M2J3a05lWjZZWlFpY2NnRklSUHhVRnNRd05lWmtSMUY2ajQ5b1R0aG5ZbU1E?=
 =?utf-8?B?Syswd2ZRQ20yNXpiOUFXMWNlaEV1NXk4SFM2RGlSdDU4eE1VeElaVnJ4L2p2?=
 =?utf-8?B?RHZFZmNZVUZoR2dQM1l3TEhBeFVaWkRGRGJlWElVdklNb3JZQVlGbktjSi8v?=
 =?utf-8?B?NnZCVno5bkkwaVB5cUhJSmpuL1NydFc4VWNIZkxTQWtQcDA0WkFGekNGci84?=
 =?utf-8?B?ODU5cHZlbjZjaUtxL3NQbUJJVm1sRkl3ejdBdmozSE1SMnVUdXVsWkNkK2Ru?=
 =?utf-8?B?WSs0ei9zTCtWY215ak9HdlBlTkdJR3g2eEVvZndoYTUxNHVNN3FMeG0wdTA5?=
 =?utf-8?B?Q0VGa21ham91bi8yL2tYOTFNdzUxWUROc3o0R0ZmYUJzcjc0RzIrM25Db3Nz?=
 =?utf-8?B?QTVaclcyam5qdE13QXVONUlKTU81TUEvR3JONkJCRHlENDdKM0p0UERrMDhi?=
 =?utf-8?B?TEpKSEhldG5MRTJRMkRUcVRTNG5ZOUpnd2pyYk5tOGYxcTRtUHhqSnhpMXY4?=
 =?utf-8?B?dW9sQ00xN1d6N1lJOS9GZU9mOWZ2NGE4NkRJeTNxMUlNRjRhMlBycndKSEdF?=
 =?utf-8?B?S2pld2Z5K3BVRDUwUk5VdmlSb1MzQnhhTDZYRm9DWklqZUpaRUlsUThtRzJK?=
 =?utf-8?B?NXZQR2Z0SXlMcUdpaTBKWFhXK1JiMi92cm8vT21paHhEM2o3WVRpZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f726d8c-a5b3-4eb4-de4f-08df55c86978
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:45:36.2522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0EjFu7RgHA5tEv1xEb1wfe5T1uQSpNN3NgYyEZg3ndrQ02Fc6uj4RGL9halXpKxB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9080



On 12/8/26 22:18, Rob Herring wrote:
> On Fri, Nov 13, 2026 at 01:48:53PM +0100, Michal Simek wrote:
>> DP is enabled via DT overlays and there is no need to have it enabled for
>> SOM only. Schema validation also reports that phys/phy-names are required
>> property which is not valid for SOM only DTs.
> 
> What about the ZC1751 DC4 which has the same warning?
The same warning but fix should be different which is to define missing 
properties instead of removing it. Will look.

Thanks,
Michal
