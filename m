Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331308;
	b=om4ODbktDyLpnTcBd/c84guFmIEaMGnFnaFVDzLMHimWuvcuWK8WIEn3fD0O2nH/+N+B
	 NFsm/7Rz7bB0fpcYxPld8Q/Z0TCseQszfnTOEsKcsXqAB3y9P0HNCJbd/SDJu+u8hBtr5
	 Y+PBMw0VpXa06gMMOKG/NN/Cm4QELy/ZItZ75tVHxtmTKOVpK8WYLHVE2cgZdKW5EIgTs
	 N5xnf9Y/PkJj50n7Scp32gjjDEInmhFncu+GFXabgHHyh+53r9MDck+gglfd5807lt12a
	 ATRhUuwIqalMQ6bsp+azWobIcJmbTyBPg9If/UWpb78YFPktKtOEMe3bBM2PwHO9oHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331308;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=MDj35tdlcxmqRigmNwt7JLbmvbXD9FDBZ2TzBYGJTY4=;
	b=JEEjL1/5BA/nTP5Uw2tjU2fUkl/60E21rJygv8g/V+xjLsFcNhoW5wdWRrJ4BsD/O6EM
	 savTxOKfAemFPaerBu16CXJKeGDUDg6mJsmfaRRqqBNDqgjQb1tE9cN56bk52kUlfew6o
	 szpDlHnBce8DW3NShGzaXFpPp38svgNOP3JJYZuZZ88fgF5YQ5oT3hdFvCtrDpQ80jUEL
	 ID3IwGyr39MJnYompevDJGQnPrH+Rd4CFdOxyrdrk7rPNAhHTQShb6XSKBI3KJhpxlurq
	 5UIP3GUraOUyqo9MGAR7ioVPUIWTrAvCL89/TcfZ6xAQnFTWO8ShN5dqQDN3x7KAR/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gMFSbS1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012012.outbound.protection.outlook.com [40.93.195.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E048606A32C;
	Thu,  3 Dec 2026 20:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E048606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gMFSbS1n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CD1jtDB2RClmNGQYGDbaQL41oSHhc3kPB6TQIduBhPsZA1dYoIX38r6yqefabRmh/kUWMebeuKjxFZtkCXRUjpB3sPlhcCCYrK8UUHzMtWciVFe/2fvYePqsNqIrv083P1LPexVZnlAQYhARbybn7GZLyTwNsXXvJze0UiIU+Q7fV5bFrO8oi626boQ6KT/2e8UQSpDD3yxCKFPpvxsvAg6+G+ztPxQRR1C7lJab1/qBlftdG5v5cCnDxH+CVpoFaC6I2+MfzEtQXZaqQXQ+7NkCSMuMJlvM/0vJJpBrnNakak9lC6ulZ/BLSysA/FLlTpm2aoMAdUJcqLxVYJb7zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MDj35tdlcxmqRigmNwt7JLbmvbXD9FDBZ2TzBYGJTY4=;
 b=BfwTHya5YcWxUgmYiUWZ5/d6SdbWp0vWO5fzivbvgQUGvoMPCC7L5QtJVUiOpuwrXyxMz5NnTZB6ALbWR0CX9feEuKlpyTCkaQuAyMb1Bk3YoSbXAqehW3DwWdgoO2NYM7oEKCKKQOLTWjta9TMNQW+/TU3OnExAy23NOQ3f9WK7G0w8wipBlisGXs9sQo6liRLoS+XzZaEBFs5bx0FO0dyv7g2bvparcyzxXmgnBpCA9UoinNLfDFYBJSiSbwciZkg56n/4USTCHcHM3UwXZJFzcWsi2MUd8jxlRC5lCG1j2BNM/qq9kkN1MRbxzfaGU2g78jg2rwXhpwONlQGi1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MDj35tdlcxmqRigmNwt7JLbmvbXD9FDBZ2TzBYGJTY4=;
 b=gMFSbS1n54yV4scDRnqA0ucevxfXH2jMd2skWnVcBb6dmp7X7D9Mu6lQJiLHpG+zbRd5ig2JDgFUsWjXP3t6fmWxJpMt9HXABJjsF7jYNvQaYC2NIF2/woL6V9PpJsQDWYFYbtp94fyG+oQ4HFCVTu+pztffFdOaRfC0dB/HeAQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by MW4PR12MB6708.namprd12.prod.outlook.com (2603:10b6:303:1ed::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:54:59 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:54:59 +0000
Message-ID: <0b68105e-5c15-48c8-b615-905d6643d52d@amd.com>
Date: Thu, 3 Dec 2026 14:54:56 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 05/19] arm,x86,fs/resctrl: Introduce arch hook to
 program global per-CPU kernel mode
From: Babu Moger <babu.moger@amd.com>
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <f8cde88cf957622d50fc6c17c8b4c1c3cff50af5.1794437052.git.babu.moger@amd.com>
 <c8d2af9b-59f5-4ffd-9c8a-5afae394fed7@intel.com>
 <8b4025f1-2256-40cd-b053-d8870ef45f29@amd.com>
Content-Language: en-US
In-Reply-To: <8b4025f1-2256-40cd-b053-d8870ef45f29@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR03CA0275.namprd03.prod.outlook.com
 (2603:10b6:610:e6::10) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|MW4PR12MB6708:EE_
X-MS-Office365-Filtering-Correlation-Id: ebc0f22d-e109-4594-1757-08df517fb1cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|4143699003|11063799006|261009223027099003|261009221227099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	VabAhvHOmMAm0Ulb92i3vXzsemy/JCd0nU+CqrWq+ECOu87xXhf+INjaerDyUzK11FE/OZYh+4RZYJqeajLH/QKNnSaQiIJQ6fLkNkvrWo3bpbtHvMIgQ/0OSsw63e7YXrr6fvq3sPk+HSvCVWBttlD9WtIuRKNb/6XOzo7bdMF8JK1QQ8Bu/i4hNUlj++Jiehj0hn0uivI78Mk7z8hu7q8fTa9QHEUNQEiScc4Fxx/ycwS8vrB9q4HO/9VwNYIC5Zm8lbW/3i+xkzSViQxekjV453QxLg/78Z/QceMYJkQTYxEwgqXAsrts+WgYizL9i7by9dvb6KkRQEhaYTV+CEhMeh2U77Hq22yD1aMMFDYOef/w2r76btRs6jTMzBF+awGIouvNFTfe1XHx9tMWz5AqBd6EOAxwg5MzLzdvVIHWpGey5JGAmyqWpMoblCKnTRSdbeIev4TqyG84kNpOanmCuKJS/dks4za+1bSWT1aSOrMrBrhzlWaj9BjRNGdTEBBla5eoBLXSRQRU48hK+j56baNXmnds1W4kRhpG70NU0AnlLqBjCzm+IeaYm0YMD02syZFVbZdKuRzmU4aWA0E2f9M6sEkgPPUGU2x+pyDfWhJAGHRT7GizskfU/gw/SxHWtjuiKFjqBPKDetPpbkqYk6GaXnMOOMHnLm8bzsc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(4143699003)(11063799006)(261009223027099003)(261009221227099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVdmeUtVeHBQeGd6c0tzaTFjb0JHdmluZm9aT1pYS1Nya0NpVktYYVdPOUpZ?=
 =?utf-8?B?NjdJaXV5eWtHbGZUQi8xVnFMQkozZytZOTJRN29uQTkwNWVZNjRibjN5eDM4?=
 =?utf-8?B?dEdnWFFZWk05MnpxYWt4aVltcHNwdVBnd1VtRXBxNzBrYlpyblNFUHZGVTlH?=
 =?utf-8?B?VlQ3akI0andTemNQSWNxNEFuQXlWN09tMDluWEJ5bjdXMWJwSzdHWlFDSmg1?=
 =?utf-8?B?dnpnNUNiOWZwUGVjTHphQzdnVThiYlNsSnlDTnprb1MyNjJTek4vdm9SLzdw?=
 =?utf-8?B?QzlnYlA4dm5GTWFEbDBldVVrZW5hcFRvSDdOS29tMFNMTVZENk9PaDgraFJR?=
 =?utf-8?B?L21wUjA5L1gwbDNnQjU4Nk9vaXhyTUVSNTZmM25ZMDIwM0hvMmdlUWpRcGFy?=
 =?utf-8?B?YVJhOVNBU05NWjNhaVVOUXE2eWRvM3RFSUVOUzZQRnlwSFJEM1B6VUhESVpL?=
 =?utf-8?B?d2tsOGRBRFlPWDEybE15TmNSNXRBTGJzZWE4UjBOemdQbHYzVmovUW8rK1cx?=
 =?utf-8?B?dURScDQxcHRUWm5kb0lQZFp0SGg4TzhIWno4cmNjdGJzZWFiU25tTW4wcDEv?=
 =?utf-8?B?KzkxNFNRdWlCaEgwOXdTR1NBMTZXbHBJQWFTaS8weUk1NWNUZ0pqUTUzaXg2?=
 =?utf-8?B?UHd5eFpyOENpZGg0cW9pWGgvSG1NVEdEODhYeFhRYkhkcmxlUHNqNXhuVmp6?=
 =?utf-8?B?NjBFdUwvd3Rra0ZlS0IybGNVSGU3SFVYRTcvTTZtaHJQSVJ4YUZyZlQ3dFpC?=
 =?utf-8?B?d3dxZVN0ZWZ0djRRS1RnbDA2bEsyZktDUlBYNVJnK1JsajRIWkJITXBGZlJZ?=
 =?utf-8?B?bnAwa1VVejlxNC9wZ3daMHpreFVLbHBueEZuOEg0dG1DbWJvTVdFUUtqRHVk?=
 =?utf-8?B?cmVKWWR4TEo4UTNqS3ozd1p6NXZ6N2Fya2J3Q2dkc3ZVT3JUQUQwMnpMTGpt?=
 =?utf-8?B?ZG0yTmhwa3N1WlNndVY4YmUxUFovMnJMREZ6Mzd4MTJJY3YydmlnNUE3SFBm?=
 =?utf-8?B?dDI1cXV0RGFRQUlJME1Jb3BSaXMrOWtET1RiRUc3b2NMV2NwTnRmbzVCM3J5?=
 =?utf-8?B?YlpRUnpoYWd2OXluMGZJd3U5dUpURjgrY2syNVU4TGZ0UWI1bWloSkJWdkQx?=
 =?utf-8?B?d3pLOFRGR2lWbFVQWmE5OXBqZXdMQVpHdzR0d2liQ2JnbmRORGhIRGk4eXBz?=
 =?utf-8?B?WlhEbDBBd2x6dFh4VTJsUlFjdHpyTFdDdDNsbXB2ZVpFUU1oMXZXSlZ0V3VY?=
 =?utf-8?B?VG9tREYvLzU3RnZndHQweWNtWXY4SjV6aTNROEhYcDZPY2dBT0duSmZPSzBp?=
 =?utf-8?B?dXhvTUhlY3NkZU1OOVBUdDd6NHl3blpBYmtXc3g5QUx0VjJDcW81UDBHQWpx?=
 =?utf-8?B?b2hRVXVheSsxOG5UNldrRE5BcHFBR2UwVnI2R2dUeVlYajZVSDRwS3pPRGRM?=
 =?utf-8?B?R1ZLUjRqMmljNGJQYVFzaVR2bE9QMnVPQXRLTXNtVFB3bXp6eGc5SGNGQjdt?=
 =?utf-8?B?WGx1SFU1NVpZVG5sUnd2Tzkyd2hxUUgrQ3JRbDNMN1JSdTNENGN5THMvTFc0?=
 =?utf-8?B?N1pRNFRMUXJtVndFdFdiUExqV1lEeElETmhubkwxbHBhNmNLS2k3Qy8wdTNE?=
 =?utf-8?B?VjNiNHJkRzZyQ0xyWXRsbTk2UGxCUlREcWg2TTIwWTlFYlhXa093MzdFQ3Zj?=
 =?utf-8?B?T0YzaFZiSHZVR0ZKWkJLSXo0d00ydVBFUUJrR1pyTFFUb1VjS2tRYW5tbElG?=
 =?utf-8?B?TXBGQWt3WFREY3N3ejZ3YlpPdXN6L0dKbm02U2dZb1BmTTdRWGxxMHNFU1RF?=
 =?utf-8?B?Uk5oUGVYME9UbFU3VFlXcUFmbUlnYnI1SmowaWNzMDZvMUxQRDJxb2gxMmww?=
 =?utf-8?B?d2JUamFMQmtJL3Z5QWp2cDRhbVlKTWRrdmJSVC9vV0t5bW5qS2NEK29ZWnhv?=
 =?utf-8?B?ZmJXMlRSYUtCMml6TUZVT3Bab3ZKTUFFd2NLTHczQXFMMGdEWVZ6eEZ1aU1F?=
 =?utf-8?B?a2xENlFKR1lTRDBzNlFFWHB5bThhSlZuelk4MjV5T1VLUE1LaTZtaHd0SlZZ?=
 =?utf-8?B?bUp6cTAybU42ZWNCaXJCMVAyWG5HSXVkMGkzNjMxWjltelYrSWl0aXRUa2Zq?=
 =?utf-8?B?bEwvRXpiM3pEVy94b2RZMmhjcG01RU5WNm1LU0tXQ0NRaVdodnpmZzJ5OVhH?=
 =?utf-8?B?UVFxV0N6STAvSkZEVnFjNnFnd05QY3pqZDBmVXFsTCsyVHVmM1lmekQzakpL?=
 =?utf-8?B?YnArZU8wcWZBSWZzWnhUSk5EUnIyTkZPaVdkVjVJQS92dWhGOEh6ZTNWeFIw?=
 =?utf-8?Q?/lD5k+7uIoR2AH2tOz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebc0f22d-e109-4594-1757-08df517fb1cf
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:54:59.7435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iHFMsT9OeB2kvELTrK0xfrQwG+tLVE8AuplSaToknG22LSPGoBNC1loEPhmY6JK4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6708

Hi Reinette,

On 12/3/26 14:51, Babu Moger wrote:
> Hi Reinette,
> 
> On 12/1/26 22:48, Reinette Chatre wrote:
>> Hi Babu,
>>
>> On 11/11/26 2:43 PM, Babu Moger wrote:
>>> RESCTRL_GLOBAL_ENABLE_PER_CPU enables a CPU to use a different CLOSID
>>
>> "RESCTRL_GLOBAL_ENABLE_PER_CPU" -> "RESCTRL_GLOBAL_ENABLE_PER_CPU 
>> kernel mode"?
> 
> Sure.
> 
>>
>>> and/or RMID association when executing in kernel mode than those used in
>>
>> Please drop "association".
>>
> 
> Sure.
> 
>>> user mode. On x86, this mode corresponds to PLZA (Privilege Level Zero
>>> Association).
>>>
>>> PLZA is programmed per-CPU through MSR_IA32_PQR_PLZA_ASSOC, which 
>>> contains
>>> the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
>>> enables PLZA on the CPU. All fields except the PLZA enable bit must be
>>> programmed identically on every CPU in a domain.
>>
>> Above just duplicates part of patch #3 changelog?
>>
> 
> Removed it.
> 
>>>
>>> The mode is enabled independently on each CPU, so the filesystem must
>>> program hardware when the mode is activated, when CPUs are added or
>>> removed, and when it is deactivated. CLOSID and RMID can be programmed
>>> independently, so the architecture callback provides separate enable
>>> options for each.
>>>
>>> Add resctrl_arch_configure_kmode_global() with an x86 PLZA 
>>> implementation
>>> and an empty MPAM stub for ARM systems that do not support this mode.
>>
>> There seems to be an ordering issue above, above paragraph introduces the
>> arch helper but the paragraph before it already refers to what it 
>> provides.
>>
>> How about something like:
>>    The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work 
>> on the
>>    CPUs where it is enabled with the CLOSID and/or RMID of a single 
>> resource
>>    group. Whether kernel work uses the group's CLOSID, its RMID, or 
>> both is
>>    selected separately.
>>
>>    resctrl fs decides when the mode is activated and deactivated, and 
>> on which
>>    CPUs it is enabled, but programming the hardware is architecture 
>> specific.
>>
>>    Add resctrl_arch_configure_kmode_global() for resctrl fs to request 
>> enabling
>>    or disabling the mode on a set of CPUs with the CLOSID and RMID of the
>>    backing resource group, and whether each of them is used. Implement 
>> it on
>>    x86 by programming PLZA on each of the CPUs. Provide an empty stub for
>>    MPAM, which does not support this mode.
>>
> 
> Sure. Looks good.
> 
>>>
>>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>>> ---
>> ...
>>
>>> ---
>>>   arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 38 +++++++++++++++++++++++
>>>   drivers/resctrl/mpam_resctrl.c            |  7 +++++
>>>   include/linux/resctrl.h                   | 28 +++++++++++++++++
>>>   3 files changed, 73 insertions(+)
>>>
>>> diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/ 
>>> kernel/cpu/resctrl/ctrlmondata.c
>>> index 62044489b052..79b6fdcbc553 100644
>>> --- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
>>> +++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
>>> @@ -137,3 +137,41 @@ int resctrl_arch_io_alloc_enable(struct 
>>> rdt_resource *r, bool enable)
>>>       return 0;
>>>   }
>>> +
>>> +static void resctrl_kmode_set_one_amd(void *arg)
>>> +{
>>> +    union msr_pqr_plza_assoc *plza = arg;
>>> +
>>> +    wrmsrq(MSR_IA32_PQR_PLZA_ASSOC, plza->full);
>>> +}
>>> +
>>> +/*
>>> + * resctrl_arch_configure_kmode_global - Program Privilege Level Zero
>>> + *                     Association (PLZA).
>>> + * @cpu_mask:    CPUs whose MSR_IA32_PQR_PLZA_ASSOC should be updated.
>>> + * @closid:    CLOSID programmed into MSR_IA32_PQR_PLZA_ASSOC. Always
>>> + *        written; required even when @assign_ctrl is false.
>>> + * @assign_ctrl: Whether PLZA should program the kernel mode CLOSID.
>>> + * @rmid:    RMID programmed into MSR_IA32_PQR_PLZA_ASSOC. Always
>>> + *        written; required even when @assign_mon is false.
>>> + * @assign_mon:    Whether PLZA should program the kernel mode RMID.
>>> + * @enable:    Whether PLZA should program the kernel mode.
>>
>> arch should always do programming whether @enable is true or false, no?
> 
> Yes. Changed it to:
> 
Forgot this:

* @enable:    true to enable PLZA or false to disable PLZA.


Thanks
Babu

