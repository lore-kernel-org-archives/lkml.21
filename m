Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775728;
	b=FmT7YFFOxpUkSDjvEVisU/GcLstTNgo9i5oQ+nRQwTKbH6NTSWdwyr4f+D/p/5Tn5s39
	 HqgfCGVgIpPpIJSY12C4Diky4ffDju3bHGrOZa0EUPws8XfkfFAkmWTEFx2cebIrfXmth
	 XAypS5m/SY60cZMXYODEZSYgYg1yC2jOA1g1jhG1TcIjn6edvG9/6EepYKprQcb4reYtK
	 Ik3xPSjK6jJMgcCQvgRi6l1tVSb7L/rKCHVkJwj39G8fTzFJr64qkO7hZXju9jeR23xC8
	 U6WbqQJed8ijzTO8QxBOj+cN4bQ4xSkuVbVwu60f612s5H6cBkVazSd+wROltBrZUTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775728;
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
	bh=tfHolM8O9zjSc25Z0n58rWaeVp+W3cuKQYJ6J2l9xRU=;
	b=hhUzPnFN0JR/Pt9BzrHqmaeS52j7EHTSPsPCO7nnYGvrQAouSPaOQWhHDsdFzQhPc1EB
	 7APEx15sNkJZR5A7ICmm93PxivAqhey8utU3DRvMaAePaVZ01BQBwLhN7FGg3GfhuwyEc
	 GBj2jHaLPprkINXuwluqe9qCQ6GuCOOP8Jx3UXFlzEVT1eBiOrhF5Pr3U11y8cg0GsOJ4
	 AjNsyrig9GMyMBX702UXngDK1cFW7i0VJZrJdCP0i7U1nxCEPDiHkud2Eds+BSQp+niQk
	 LmmEBAgcL9nq+28HRgvw6kGjW2EcwTmTZuT0l5hoqrgYTg7Z5USsybJt7ePyY38FCSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cxRLSO1s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.70
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011070.outbound.protection.outlook.com [52.101.57.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1B5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cxRLSO1s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rjinJLiQZgcMLKm2M1aopuekg3XdaRJrXbvlo1LlrI8sSygrVmbWTQiO19GcY3WBKVVQ65nPSZVuTU9ngl7q/1mxNjzf6p6pokeusRX57fOWrqZuLk6IgIJnJZuWCl0dJug8MxRvQ21NyA8YWE8049tAN16H5/DMPNhFicdP6LdJ4GB53ba54dZsZHfT18W5wWbUdQn4knNBJGEUrdsj6cqGoVnO1HeNybY8USBLJUsd3MnDcCx/ooglzhTBU0aMj0bsjoyH8a8RqNNANMKWPLEmxXDxxCoMxd2+ZzvVNSC7Y0l3/XudvPpJV5UvpZzac4MdM5vxOTCGK0GDX0ooVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tfHolM8O9zjSc25Z0n58rWaeVp+W3cuKQYJ6J2l9xRU=;
 b=o79sAIueFA62rJF+QWPSnGOs0bKumcGgoMjUD3fPpyCHx+hA7L/wQU6mTQzdVQEiunHnhDlz3nagtrtQlsingaDv22ouVkcGXCQYYxRldgTpiCI23D9nwm3smIhQ3mgwDrQKIz9NQ5SqpyeN4y6ou7SlYBH9wE3ZRgj/bEuvzWkSjTzgCMe7LU52HMH6s0SK/QeS/n7BOCD52dcaKjODvRWpG1jbBEbf8H+nCIHt/Y36QwamosmLLyp1VdtzPR+q9yleSyLWAC/eAUHeDLv2iJifo0cQEQpRwACgDmoCOulI3pnC0PdVIZlq5LXAKCNN3tQAiGJypZhD1qi7Zw2sPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tfHolM8O9zjSc25Z0n58rWaeVp+W3cuKQYJ6J2l9xRU=;
 b=cxRLSO1sGFWutNwQ7DVRBTkB0GC6gAA9qHwEb9BQRyctSjkm0iVz+eugVJ90yCmd++kTQEaOQQNqaEfZ+VbVXgHqxHfoTNvOYs7wYHghWDmIvqWyLNrVXDWnyRoakKb1xaFa7DTBDwCHmKErATjsoV5Sh53THDpFkYFhiptUQRMjMOMbUmgpjaVKWwRffGDN1KtWrQwVUO87cduGGLbkOciz/TJvvST6SAhZTlVt5NqwywaOFRhobafribLcqJ28l+oB1TCahArSez+YmWxtDLVdj79oAURaTvT7veoo7pahikSouPWih+h4Dgq4tWx07ez26qjLikfWq2cv8SrWBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by CH2PR12MB9541.namprd12.prod.outlook.com (2603:10b6:610:27e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 00:22:01 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 00:22:01 +0000
Message-ID: <81856347-a0f6-4c50-833e-af411027a562@nvidia.com>
Date: Tue, 8 Dec 2026 16:21:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] mpam,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Reinette Chatre <reinette.chatre@intel.com>,
 Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>,
 James Morse <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>,
 Babu Moger <babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>,
 Chen Yu <yu.c.chen@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <aab804b9-e8b5-40ad-a85b-af7033391243@intel.com>
 <d0f84cef-58f5-4b84-8171-a0dfe8fa6829@nvidia.com>
 <5ee87762-1898-4b62-94da-85b3e9917ecc@intel.com>
 <62701203-c4a3-4ec2-a9af-602e1fc15863@nvidia.com>
 <cd96bda7-675d-451e-b6d9-9fe4a405edbe@intel.com>
 <8f9f78dd-e3f5-4b35-bc72-0eb5dafdcedf@nvidia.com>
 <36163a81-9737-49e3-93ef-6c392f7272f0@intel.com>
 <9425e9fc-36cf-44cd-b6fd-88b76d106eea@nvidia.com>
 <917ef5ed-c720-4afe-aee6-3ec201e565e0@intel.com>
 <e235c970-d3fd-44de-be09-facb9fc465ff@nvidia.com>
 <e13cf2e7-3956-4069-ac43-c65e874c6109@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <e13cf2e7-3956-4069-ac43-c65e874c6109@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:303:8f::8) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|CH2PR12MB9541:EE_
X-MS-Office365-Filtering-Correlation-Id: 621b4b5b-3c76-4422-0baf-08df558a71d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|22082099003|18002099003|261026121527099003|56012099006|10067099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261102123227099003|261028144727099003|4143699003|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	jmV7MNGvju7r2WKZSs1zFzd/HKY+CVsBgg2RJUveKc1DXxhdnK2JOYFBNMhBxxqwDRzEsIQxzEBSDifsA2mXyPI53ixL1ufKofWTY9Wo4vyPS5PgwXKZnqDbqApBH81Q8wumQ/j2AiWljyg2bt7x9Uk/lA6SpT+fwDgomo75VVRvWL/WgNbACjD3FA2dpDe7YQDESV0xuzHYQaC+MeOnzY7WAkmBuQkLHbFWVNeykMxXATTR0+CgokvL9lJKeX814cSVbBOCdDFxDCBApEnPiqICZbSv22r/3XmF4HymMwz1HFF+brQcO7v3wgwYrePbQgo/6iQ/Zmkewiq/T/Yh9e04hgtNvKwJ8g/pDBLgTAd7aLy0vPnfRo56biPniNctsWaQKN0fOidJRbLYBmlgCN8wxJsmovVtscBGHtP2q+VBFmy4bHGCwfFVHTz+kNkLARnhfE70QDWxRtxbggVqImgdxZsjQvRMmG0iGZYzDCr+jtMDJnGVne6KAd9AuZEMM0CS58s+x58AhflbBpiru1FSDx1vNBWO53BFNIFGvJf7sG/vy2mV/H5rC3F4WqPoKrCrA0pRQi0Tq+3GixZXvoMidgcujLAvLZzy5hZ3D9VmGHXaUl+lnRCd9me/VwZIWZL2krCACnDz5jDctumVnlbLdn6nFXe97EDv9iexp8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(22082099003)(18002099003)(261026121527099003)(56012099006)(10067099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yk51ZEh2ZGluU0RLRjAxdy80Si93RWE5RndYRThJeUlCb05ibDFCUGd1NUlK?=
 =?utf-8?B?MG9ueEEyamVhajlTY0p5UWxCVG5RK1pvOVpLMytIdG5CV3FlQ2tqL3VDOXZl?=
 =?utf-8?B?eHpmekoxUThRN09GN0pIWWJTWThwWmY1dkFJZmRLTUhCQzlQMWFXMnBVZHlW?=
 =?utf-8?B?QlA1RVl3VVVYYUJJUG16VlBlUXRVUHA4a2k0TldDNHp6ZzlZVlpHWi92YXRC?=
 =?utf-8?B?TlhtWFMybENsU2JxVFZlbloyUStJeGxIQWpGMlNESnJLT0ZCb1dQZTRUMnVU?=
 =?utf-8?B?L1ZpNGJLb2lFSUZlOHk0dXRzVUxER0hNVHk4d2JXMW9zSk1yU0tvdlc5SkN1?=
 =?utf-8?B?Y3E4ckxWMXpVaHVqb2ljZzF6RTRkU1dCSGExLzU3Zm0vS0Z3VTczVDYzQ3Ay?=
 =?utf-8?B?MG8zU0lrcHdMV1BoS2ZHT1pPZ0QxN1QyMXBsZlN6aGJCTTdKT1dyY1VaYllP?=
 =?utf-8?B?MEV3bzlSc0MycUZqbmp5bUhJcHQ2TmV3bkpQcGxZbVdCWHNpaEFRcnF3TUE5?=
 =?utf-8?B?bnNkWlBSckRscGRCNk9Cb2hwOE9ucmF1OFpRMitsQTZOR0JjSGxwemVSSGFh?=
 =?utf-8?B?V05XU1hUcWZHUzhYbWYxeWV3QU9iTUMra29qeGxuWlh4aFJ1Z0trSnU5dzlw?=
 =?utf-8?B?MEhiRDF5ZHpjR1ZYN2grK2Y5L3dmOGV6Tk1Wa01NSTA5RlhmS2FjL3ZHckxF?=
 =?utf-8?B?L2hDMHZJQk5FZktoQWcvYUgzeE9HUG9aT0ZUNE1pYTFPT2l5S1o2d2YxVHdS?=
 =?utf-8?B?UGJjaGs1anFManoxNkcvYlZYWXY1cGlHeDlVdHkrY0tXY3l2czNXQVJ6cGgy?=
 =?utf-8?B?Vkh5djNkREhVb3lWMXMyN09VM3QrTEFqT2Y0ZERuTE1tNzh6ZUNWbFc4dU1o?=
 =?utf-8?B?MS9sN1JsNXRMUlhLRUV1WHpweVNQV0l5b3UveWN5c3N3QVR6NGY5bk1uOXpN?=
 =?utf-8?B?MHhjZ3gxZXkwRDQxVFdHZXJDV1hhUGk3MGtXdmRaUGhXWFJhQzV3RVFGaTZP?=
 =?utf-8?B?MFdKMWcxWWNEUG54eGJoUlU0dURaQTRRWkhjbStyVE9wZi9aVDl5NTZkS1VB?=
 =?utf-8?B?ekFjMG90MldQRTNCbGtvNnRYanJIS1V4S2dmS3lTWElUK3NlSk5yVHlJUlZi?=
 =?utf-8?B?YkM5SVJuN0lQRXg4NDAwdFY0K3FzM1J4Tk50ZkFpZ0w0MmoydENLaHduYWgy?=
 =?utf-8?B?TUNYMzJKbjJMdnNSVlRzcU0zTndpcGk4djNzejk0TkNrSGVoNE9QaGw4N3VJ?=
 =?utf-8?B?WC9ZWGR5ZFBBZ0s3TmhSK2JKNFFEQ3ptaDM2QXpiNjU4Z3pUczRETUU5WVJM?=
 =?utf-8?B?Vmk5WlgwM21Wcyt3dm5FQzZlbDFuVjZ2M3FoM1M3cEVxRzlaTzQwcEl3Z3Bh?=
 =?utf-8?B?SkFWV1VWM3hyKzduVWlUUzNEbTRnVHRqTnFFTFdGYXByZ2hZb3RMQkZROW1S?=
 =?utf-8?B?QTZ0dElYb29menRwNVVKelRYNm5sYXMySVo0KzJBb25YOE9ZemRwQTYyVWQx?=
 =?utf-8?B?eTRaUUVEZGxsaW9LUE9BdkFkZTBVYkh1REhud0xDa2xNQ1pLM1kzVWh4THEx?=
 =?utf-8?B?bVlrb2hsWU9ZeStIVytRdmhiQ0E1cWllbVU5V1I5Qks2K295UEdOTWtrQ2Jh?=
 =?utf-8?B?dDgzell1dTNVVDBtSThWbFdnOVNUMnd5N1NVY0dXSHc1NWNrZmpkb21DcWdu?=
 =?utf-8?B?WUNzMWE3MDdJdXR2akh0QVpqRTZxc0E3QzFSWVhRVVY5OVpIbTJ4M3RWSjFp?=
 =?utf-8?B?VmJMbjBZK0tDR2JLWVVCSXdzMjM4VzRZbFFqS3A0cWdVeS84T3BEQkFYeDhz?=
 =?utf-8?B?bkhrZWMrY1dWVjlIZGRFQXZ3bENDZTZ2eUZ5eHNwcld3dUFPSUhpaDNQQWhW?=
 =?utf-8?B?WVZPczIvYkxsVE9yYmgvOG5SY2dsbzE4Z21iZTladDhjM0VRdE1QS0lGWmxJ?=
 =?utf-8?B?a2dSQ2NXbHdKNC9NSVdYdkpLUmxuT2p5dzh4QTZpQzhlQ3JoOVB3d3A2djkw?=
 =?utf-8?B?ejZFU1FLaVMvQ2JuelAwbUhLSXpJcWM5SDV2MHVTNVdQOXJjOXQ0UmE4aG1m?=
 =?utf-8?B?TkdNakxlaWFla3Y2d0FYU3ZGczBhN0ROdjMxTEVMSnJRTHZoZHFLYy90aWR5?=
 =?utf-8?B?SFM3ZWwrMk10Y2ZvOHpRWGFhWEhJQTBDd2hzYUE3YWFIaTBtQVM4K080SFBn?=
 =?utf-8?B?M05MUXlOK0kwODNNTjExdGhaTEdqejRJUzVwM2ZQNExpU0RTUTBWaUQ3ejJx?=
 =?utf-8?B?UXU4YzBteW16Y2tZT01yeENiRlB5c3ZLWDMvS0JBdzI5Q2hwNWNvWVJLSTE0?=
 =?utf-8?B?ampMNVZxOGZDaWxRR3BkREpqbzdkUkl5VGUyNGFhTm1VRTFVM2JUUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 621b4b5b-3c76-4422-0baf-08df558a71d5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:22:01.4785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /tqybKj2cIO1avtBBT6dM1AfbQt2qEgHX8sZXlF9bUIIXa5cz+UoI6/V/jyxtIiTHLH6FiTICayxZVLAMJUGFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9541

Hi, Reinette,

On 7/23/26 16:31, Reinette Chatre wrote:
> Hi Fenghua,
> 
> On 7/23/26 3:27 PM, Fenghua Yu wrote:
>> On 7/23/26 09:18, Reinette Chatre wrote:
>>> On 7/22/26 5:17 PM, Fenghua Yu wrote:
>>>> On 7/14/26 15:06, Reinette Chatre wrote:
>>>>> On 7/10/26 1:59 PM, Fenghua Yu wrote:
>>>>>> On 6/25/26 08:43, Reinette Chatre wrote:
>>>>>>> On 6/24/26 6:26 PM, Fenghua Yu wrote:
>>>>>>>> On 6/24/26 15:22, Reinette Chatre wrote:
>>>>>>>>> On 6/24/26 12:08 PM, Fenghua Yu wrote:
>>>>>>>>>> On 5/29/26 11:06, Reinette Chatre wrote:
>>>
>>> ...
>>>
>>>>>>>>>> 2. /sys/fs/resctrl/info/MB/max_lim
>>>>>>>>>> It shows number 0-3 for MPAM MBW max limit behaviors: 0 for supporting both softlimit and hardlimit, etc.
>>>>>>>>>
>>>>>>>>> Again this adds another *global* property to the MB resource but then above you
>>>>>>>>> describe the new "MB_HLIM" schemata file entry that implies that it is a new control
>>>>>>>>> for the MB resource. Having it be a new control for the MB resource matches earlier
>>>>>>>>> discussions. To support this I thus expect it to be exposed as a new control with
>>>>>>>>> potentially a new type if any of the existing planned types do not suffice.
>>>>>>>>>
>>>>>>>>
>>>>>>>> How about adding these MB_HLIM dir and files in info?
>>>>>>>>
>>>>>>>> /sys/fs/resctrl/info/MB_HLIM/resource_schemata/MB_HLIM/type: boolean
>>>>>>>> /sys/fs/resctrl/info/MB_HLIM/resource_schemata/MB_HLIM/max_lim: 0
>>>>>>>
>>>>>>> This presents "MB_HLIM" as a *resource* to user space. It is not a resource
>>>>>>> but a *control* of a resource, no? I thus expect it to instead look something like
>>>>>>> below that makes it clear that MB_HARDMAX is a control of the MB resource.
>>>>>>>
>>>>>>> info
>>>>>>> └── MB
>>>>>>>         └── resource_schemata
>>>>>>>             ├── MB
>>>>>>>             └── MB_HARDMAX
>>>>>>
>>>>>> Yes, this makes sense. I have changed to this hierarchy.
>>>>>
>>>>> Thank you very much for considering this approach.
>>>>
>>>> [ MB_MAXHLIM: I use this name for MBW_MAX hard limit feature as Dave Martin suggested before. He also suggested MB_HARDMAX. Either name is good for me. I use MB_MAXHLIM to explain MBW_MAX hard limit for now.]
>>>>
>>>> Some implementation thoughts:
>>>>
>>>> MBW_MAX hard limit itself is not a MB control. Rather, it configures
>>>> MB control, i.e. turn on MB control's hard limit or turn off its
>>>> hard limit. So MBW_MAX hard limit doesn't have properties like
>>>> bandwidth_gran, delay_linear, etc. MBW_MAX hard limit's property is
>>>> only a boolean type.
>>>
>>> "MB" is becoming more and more a software concept that represents memory
>>> bandwidth allocation and in that sense I agree that the "hard limit" is not
>>> a "MB" control. Even so, since "hard limit" needs to be exposed via
>>> schemata file it is *a* control. This is because as part of exposing it via
>>> the schemata file it requires the following:
>>> - a "scope" that specifies what the "domain ID" associated with this control in schemata file means
>>> - "domains" to be the list of domains, one per "domain ID" from "scope", to contain the
>>>     staged values that user space provides when making changes to this control
>>> - a "name" that is presented in schemata file
>>> - resctrl needs a way to pass the user provided values to the architecture for
>>>     programming, the API for this is to pass struct resctrl_ctrl.
>>>
>>> You are correct that none of the current control types are a good fit for this
>>> new boolean type. resctrl would need to support a new boolean control type.
>>> Ben and I recently exchanged a few ideas around this. Please see the thread
>>> that starts with the message below (search for HARDLIM in the message):
>>> https://lore.kernel.org/lkml/34b95afb-8b60-4680-9ad1-90c5b24e8fb7@arm.com/
>>
>> Yes, I had some input in the thread.
>>
>>>
>>>
>>>>
>>>> So I would think it maybe a configuration inside a control.
>>>>
>>>> Similar configurations could be hard limit for cache capacity in MPAM.
>>>>
>>>> Maybe can add "configs" inside resctrl_ctrl. Schemata and info/MB/
>>>> resource_schemata/MB will show/write the configurations per control?
>>>>
>>>> For this configuration or future configurations, add "configs" list in:
>>>> struct resctrl_ctrl {
>>>>           struct list_head        entry;
>>>>           enum resctrl_scope      scope;
>>>>           struct list_head        domains;
>>>>           enum resctrl_ctrl_type  type;
>>>>           enum resctrl_ctrl_name  name;
>>>>           struct resctrl_ctrl     *emulated_by;
>>>>           struct list_head        configs; <--- Add configs for this control
>>>>           union {
>>>>                   struct resctrl_cache    cache;
>>>>                   struct resctrl_membw    membw;
>>>>           };
>>>> };
>>>
>>> As I understand the idea is that configs is a list of struct resctrl_ctrl?
>>
>> Yes, it's a list. A control may have a few configurations. Currently
>> there is only MB_MAXHLIM configuration in the list in MB control. A
>> list may be expanded to future multiple configurations in one
>> control.
> 
> My question was actually what the list members would look like. This is not
> clear from your proposal. I expect them to, in turn, be another list of
> struct resctrl_ctrl. This list thus introduces an additional layer of
> abstraction that I do not currently see the need for.
> 
>>> At first glance it is not clear to me why the additional layer of abstraction is
>>> needed. What do you think of Ben's suggestion in thread I mentioned earlier to
>>> instead name the control:
>>> "<resource_type>_<scope>_<control>_<control_param> where <control_param> is HARDLIM"
>>> (nit: While I understand HARDLIM matches more closely to MPAM spec I do find
>>>    "HARDMAX" easier to understand)
>>
>> Yes, add the name HARDLIM is fine too.
>>
>> But the arguments for adding this configurations in a control are:
>>
>> A "configurations" is different from a "control" in that:
>> 1. The configuration configures the control, e.g. toggle hard limit on
>> MB control.
> 
> I think it can be argued that "hard limit" is a control since a "control"
> is something exposed to user via schemata file that is used by user space
> to control how a resource is allocated.
> 
>> 2. The configuration doesn't have the control's properties (e.g. gran).
> 
> This is because "hard limit" is not a control of scalar type. "hard limit" is
> a boolean control that still needs to be introduced to resctrl. I am in process of
> refining the PoC based on feedback so far and adjusted the struct resctrl_ctrl
> naming that I hope will make this clear.
> 
> struct resctrl_ctrl needs to be changed to support "hard limit".
> 
> Currently struct resctrl_ctrl looks like:
> 	struct resctrl_ctrl {
> 		struct list_head	entry;
> 		enum resctrl_scope	scope;
> 		struct list_head	domains;
> 		enum resctrl_ctrl_type	type;
> 		enum resctrl_ctrl_name	name;
> 		union {
> 			struct resctrl_ctrl_bitmap	bitmap;
> 			struct resctrl_ctrl_scalar	scalar;
> 		};
> 	};
> 
> To support "hard limit" resctrl needs changes like:
> 
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index 6ca7474680b7..6eb7ce831830 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -323,6 +323,10 @@ struct resctrl_ctrl_scalar {
>          u32                             reset_val;
>   };
>   
> +struct resctrl_ctrl_boolean {
> +       /* to be completed */
> +};
> +
>   enum resctrl_scope {
>          RESCTRL_L2_CACHE = 2,
>          RESCTRL_L3_CACHE = 3,
> @@ -334,6 +338,7 @@ enum resctrl_scope {
>    * enum resctrl_ctrl_type - The control type
>    * @RESCTRL_CTRL_BITMAP:       The control is a bitmap in hex.
>    * @RESCTRL_CTRL_SCALAR:       The control is a decimal number.
> + * @RESCTRL_CTRL_BOOLEAN:      The control is a boolean.
>    *
>    * Used in struct resctrl_ctrl to identify the member struct that contains the
>    * properties of the control.
> @@ -345,6 +350,7 @@ enum resctrl_scope {
>   enum resctrl_ctrl_type {
>          RESCTRL_CTRL_BITMAP,
>          RESCTRL_CTRL_SCALAR,
> +       RESCTRL_CTRL_BOOLEAN,
>   };
>   
>   /**
> @@ -400,6 +406,7 @@ enum resctrl_ctrl_name {
>    * @bitmap:    Bitmap control properties. Used by cache allocation.
>    * @scalar:    Scalar control properties. Valid when @type == RESCTRL_CTRL_SCALAR.
>    *             Used by memory bandwidth allocation.
> + * @boolean:   Boolean control properties. Valid when @type == RESCTRL_CTRL_BOOLEAN.
>    */
>   struct resctrl_ctrl {
>          struct list_head        entry;
> @@ -410,6 +417,7 @@ struct resctrl_ctrl {
>          union {
>                  struct resctrl_ctrl_bitmap      bitmap;
>                  struct resctrl_ctrl_scalar      scalar;
> +               struct resctrl_ctrl_boolean     boolean;
>          };
>   };
> 

Adding this boolean type is good for hardlimit to be defined as a 
resource control. I will add this boolean type in next hardlimit series.

[SNIP]

Thanks.

-Fenghua
