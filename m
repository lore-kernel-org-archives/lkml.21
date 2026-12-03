Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308167;
	b=XcQF8Oxn4xP7ujRVfW1QkoRpyutj5/nvmKTXY5cjdLb6WNivHlPF0Wvtoxf6E9iIJadW
	 akQuv/nePLx88t3A1IDB5MrkBCemErOm90mq5fsN+H/Gqxou5YITXcS6im2LNT8cxpRxJ
	 Jjs6h4uc4VjU5wRuAyiHduXVmiif1ayWx/AKAeUWM7Y7OZdzigIJOIzUW6vVwV/oA3svK
	 sHhnGyZCY2axyoBFmBSriUWZwNquEAlPQ1WsVn+uVhMwd8yj2iMJ5AM+sNtHIPrpBsGe4
	 15wC1rtwiJMHfhkaMD4PStP7cEVZHj0mFzb8k0ucQvdMalXIqdWGR+Yf+9WaKXFWIfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308167;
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
	bh=+BYfELVipj7vWtmXXRRDoIUs82uSfEoeOz5qwKOKqfc=;
	b=wsHZgkfZGNYa1WKzPseFpLmfXtmBGQntSGFZxZRDY3XTKZHWiIiS9qvA6aNuT4GqwDNO
	 x536m1gubF/GdcCH9y7mknE5qLPSkCpzJ+0rsorih4NFtA3rKdbdB5xN/KTo/0PZGZ6Ca
	 aHLxIiDa+Wigfjv88YUp33WazeTs3NAkOQbklhwdafaP12iDf8VfRNgTquyod/xEOm1li
	 ieb3JUU3AOVXGr364ltXg0CeTPPTCb3Ly7mb/HP2x6yduioXnsuL15gK6K53yDMPRrayD
	 g21EPyIShq4ynFt88JZrDARV6A9RV5ruwZBJXu1WNclfvCxnKiDb5SQUJUVIMUHZuhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=XTZxLmGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.65
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012065.outbound.protection.outlook.com [52.101.66.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD8F606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=XTZxLmGW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OymaDEoG1lBgaPT3sS7Eq7nMqTYWu7pf+fDXeDlJx5WwJo7H+T7IANxvepBSFlOYbFWZ2gGy1iw/GUYJmRoLf9QUJX8W0xyUmIwO84EBmEDNAbRx9FWhIZrJtdo+dWW/iXrWxv9gHP07VPhURW4ERRD7G673JJWg2Nw8xTGNperDz8T6gEdbNt0nYDjGVthXn3GTK5cZHWFp1fi90LyQue5hxV/QTuxz3mTqLIE9iVwlZji3sDisLsbVtPAW5TXEWk62e/RVXFYZ6XGk86RJlUy6WILDUwLSNIBxMcZXLCTvRKozRSpDf/rtgPo3bNTo1Zw7u7iBniRSqtjhFM9sKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+BYfELVipj7vWtmXXRRDoIUs82uSfEoeOz5qwKOKqfc=;
 b=Nq44nGpBuvcHW2bV3qQbYirYT8AT7sfNaV0coS8r9ryTuUO19keb3rvkiM6vq06gqn0w9zLPPBRPpU0i/56iYcDe7l1G0J6O8Aw14Pss7URxKHma5AofPJXU+5IPCJOHKFR0dhGEkqwZR2U9vwJ4XmJJiM2GKwtQoSCdnET5nmhaviPoLePR9/5S2QZvztNhQTJaNsyq1d/t9bcI2U3TYtQpt1InJmQZrMH2vGD2K7J8PgzQmPoM8BNm5zyEdK0uVwTRMpiDl6r3IuiBTFHLUinMOdrBHP40zsITAcCE1RkJCxCCyO/w0vus2TFM25/cq4kpEMRRWUCd6SEoCWYfeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+BYfELVipj7vWtmXXRRDoIUs82uSfEoeOz5qwKOKqfc=;
 b=XTZxLmGWBmJx93/WcEYxKNdcwlC6bYgM5bzst3FclRRGgtIpLdfBE9+ht85dqOFiV6RKDuss+Zp5GhVVXhFD56l50awvJIXL3KjH3QJ6CrfPkMWw3FjEGmOyGl3bASkdGoHkJM2w/4eDW0yUXw4bdtLvd1IbfuE3m4DfbaBV9kkkiEC7vb4cUn2Dd7DLEtHMEyZVowqfu1K1RoP/ndF3OnUZzpI9rDIwb9thVL5eyT341GDAQGsiXbeLl4ZkKGmfZjjO9WjeFuLqfl/XiHiJbMIes/fgZCMWlsts1qLYugFqrcZ25tFRyQ9RaOxhT3fmAy1rKnT5buGtwnnaKQHvZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com (2603:10a6:803:57::26)
 by VI2PR04MB10641.eurprd04.prod.outlook.com (2603:10a6:800:272::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:29:16 +0000
Received: from VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012]) by VI1PR04MB5310.eurprd04.prod.outlook.com
 ([fe80::3b8e:ff4c:76b4:a012%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 14:29:16 +0000
Message-ID: <4b338256-e3e9-4be6-be0b-1c3284a0195e@criteo.com>
Date: Thu, 3 Dec 2026 15:29:14 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/microcode/AMD: Warn when a patch is skipped because
 of the Entrysign cutoff
To: Borislav Petkov <bp@alien8.de>, Erwan Velu <erwanaliasr1@gmail.com>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H . Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org
References: <20261125175203.1003294-1-e.velu@criteo.com>
 <20261126004429.GCaweA7XoIaa5k_ZBh@fat_crate.local>
 <CAL2JzuyqD-2Ka-D4hhURtn892tDvHacz2C6V7a-wFMxQkEe_qg@mail.gmail.com>
 <20261127013138.GAawjdekyHPeTYi5_C@fat_crate.local>
Content-Language: en-US
From: Erwan Velu <e.velu@criteo.com>
In-Reply-To: <20261127013138.GAawjdekyHPeTYi5_C@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR3P250CA0016.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:102:57::21) To VI1PR04MB5310.eurprd04.prod.outlook.com
 (2603:10a6:803:57::26)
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
X-MS-TrafficTypeDiagnostic: VI1PR04MB5310:EE_|VI2PR04MB10641:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ec13353-2d36-4ac8-a1a8-08df5149cf12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	oLcWfUwKELlb3SCDErFkmqVdROIg+3Vawb8xIxpweJxeIq3vpMeMox5arwEtQDTc2gJhgstAlcbyJtF+IwFYIulcD3pM2JoJTWqzwQEj7WxWyR9m6/FFwuf2qFaMuPWFUVtwVfnNPwChbwcIt11EPCcCSJPGlYEiiur6zHQrdYEbyUdesJee2FoIzXRQlZBRZP3C8ma94sTs1BJpvGjw6e8jposVghWNETKpDHzsut8E5ir5gNszX6VYV93CMkrZ3bI+Dp2sVZWnfQFodGCQ6jYav2GhvjPKHIJf4Af8VE1FHDin0VHIgDlcCUobYesettKFe/WzX5IoNj6Pafudm9H1VIecMWoWa7TgLdLS92+sq7oQFgoMfdQ41d/B4LvzfglJj4KplEVs2q+VNJkEky+F6So0ng06jWWZ6085Ue62xhcjSCBHwHJcHSqv47UUi9HVwFiWjBdMozsv/3p9oX0x4zwmIYgq4JiF2aeK1yIxU4F1XZKHpKzkeMiipKEEGLmfKYo3+E43MXrpVE/U584KzY1e/oLY1nXAAY5b5g6vIwmgtj7N3fVjW/w11zrXGcculBsZw3rQWzA7Zu7tYBEfL0ME4EjSnWDbI3oNCV5iCjRjc64ahCpy5tGFxjjgPGilebzHsqaVlL03lUY+Vqj9zVgmBVENgq0ygrUVMDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI1PR04MB5310.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zm5yZnFhdGY0VGI2c1RFZzN4R1VwOE1TTlh2MlZvQTJZbWR5UHFkRWZaRGRk?=
 =?utf-8?B?VGtsTDlRaVNuSzVoc0tzQTQyYWgrVTlwa1VTakJLNTBoSlY4YWxGZlNnemNF?=
 =?utf-8?B?RWlNbmRheU44aWN1UGo3SUFIOUxCeFBmemIxOHR2US95R2xkYUxFNG5PUWNu?=
 =?utf-8?B?S3ZnODFJNS9LUkg3N0gremUyRVZtUElxYlBRbFFKK2JzQ3J6ZXJRT3pmK3M0?=
 =?utf-8?B?Vjhab0F2bHdicEdkWkszN2pseDBRWVhHOEh2QmF4Qi9MWTRjUVJuVEZSTyti?=
 =?utf-8?B?QldQd2p1N1FDMEVoc1dTc1pUUkdRZDRDNnhmMXAxUHc2Y2tNTHRrWkxsSVBG?=
 =?utf-8?B?MUpFVXpKU0pJSFhZekl2MktDNi9JYjNSQ2dGTHFyMHlxYTdxN25mWmp6SkJr?=
 =?utf-8?B?SGZKNFZub3F6M0lhN0ZEeS9iYXVDTUE5M1VqaDNNVE9WeGt2MFFzM0xQRTNE?=
 =?utf-8?B?dXp1anR0NXduN2NBR3R0UDNOTGhzQ3B3YjB0elVPZTBBSG1IK2hZRjdtamVo?=
 =?utf-8?B?dHhuQ2JraEVYRlVUaDlzOXBoMGFVUThVSXhTcEw3d3NneHpybUcyWlFObmVU?=
 =?utf-8?B?REZxKzdSdjNIL1RKekFUS2VZdlEzaENsdHI3dzBObXpmOFFESDFCMFZQUE1W?=
 =?utf-8?B?U29jK3NuTGdDYW1neUVjSm44NHRmZHpMclc1MGkwbkxRcFh0RFNid3JXQnpm?=
 =?utf-8?B?SkRESnBpbVZRYU5HOU5CVFBIemVobkxmdDViYm45aWM1Vlc4VERjeFBGcEhU?=
 =?utf-8?B?bjBBdWpwcTRhRG05OHFqaFg2U3c0M2xYRFRQWUlXaHViYi9rcXhZM0E3VW14?=
 =?utf-8?B?M3RXT01ldnpyc3hlcGZxV3lpV0lsSVUrOWQ5WWliRlRQeVR2VEJzellNRDdF?=
 =?utf-8?B?aWU0MEhyb3VKUVRVVERFSUR0djFLS201YVZWSzlxejdHaVk4TTM3NFBmelM4?=
 =?utf-8?B?ZDJaREFwSC9lQ1BBRjg5ZDRMN0JBbmpqcVdkcjNuVGpYYzZpcWJzRzBoUE55?=
 =?utf-8?B?N1I4cURudHErQ0JzdlhiK1V6WnRGVW9KYVBBOWJDWTg4YmtIUjc0VHdWdmpN?=
 =?utf-8?B?YUUwYVA0SEdDdys4L3Q2Y1hSWVJlZ2hNWHlINGcrR0dLVUJsU2h1eFoxQWRZ?=
 =?utf-8?B?OHEySlNJWFBTdC83b1Z6TjdVNk8wbDdnWm5nc1FLTkg1aTdhK3Zac2hRdEZZ?=
 =?utf-8?B?Mk1pYVRXNWUrb0FXRENpKzNiWUp6QjhFcy9nWGJlTTNCSENYZHBSbmdvcnVL?=
 =?utf-8?B?Vkw5QTZ6eUFELzR5MjBLa3ZxNjdka2M2YTlaUjBJQTV6ckNKVFFHQkFsS1BB?=
 =?utf-8?B?RkZqVW9Ld2EralNoRkQ1YnlNY3JaN20ySFVZLzdYT0Juc00xZm1iM2JZZnk4?=
 =?utf-8?B?Tm5nVnpUYVdmT2ozcDA2ckF2RVZFWHpKMWxrRS8vaGhDRndUWUE1V3NpVjc4?=
 =?utf-8?B?Y3o2SjFiZjFpUk5rdzZoRXdFN3NCS0RJVFhKNTZGQ0RwWlZ4alZhSlc5cXZi?=
 =?utf-8?B?V09EN3VlRTVZSFMveFFCcEk1cHlmVU5nY1RsVmNabWJSSmRSZTc3eTlnOVpq?=
 =?utf-8?B?ZENSM1JuWGExZzlHYzlWQzhKVHlDc25UNFdUZ3d6TGZ2T0tNMlcrVGhGTUdo?=
 =?utf-8?B?Yk8vZE9pM3d1VlJ3Lzg5d1J5Y096ZGdSVHRMTWZyQTFwUjEvQ0RMS1NKRlJn?=
 =?utf-8?B?OHkzY3JCWXRMYys2U2t6K2J1d3dackZUcmdhelBqSWVUWTRMdDdxS1hab29Q?=
 =?utf-8?B?eTlLaTAvNnBtVzFVSGRqVW5MQThDUFg2N21KWUhxNmZhbklGWFFHVTY1Vkx4?=
 =?utf-8?B?MGhNRXUvd1ZSZEtPa3pBTWRvQlo0VVlkWkFqQXVPSEJnS3NqZmNGTmQxRXZv?=
 =?utf-8?B?NHAvSE05a0hKODh2Zi9ZTHJ4K1JlMVhkKzFCN2pXaEdjLzVURW0yMDJ1S2Rz?=
 =?utf-8?B?TUg2eHpNKzZ6dGtjdWtzWlh1UFlQT1pacjd1QXBPbVV5Q1RLZ0FLZjdZQm4y?=
 =?utf-8?B?dVFxdW5WNXcvR3JPS1piN1dXREkzTHdOdXQ1L2NyV2ExNVg2UkVqL0l6SXN2?=
 =?utf-8?B?dElRR3RMQzJ2V1BDelUveUhoWlR3TEg4bFhUeFh6UnFDTnh3TTdjU0Y3eW1y?=
 =?utf-8?B?bFpIeDZWbFJKZWxtbHI0NWJzbjhIUnZVUXp1dmJ5NDVTZktTY3R4bGJ3TVJO?=
 =?utf-8?B?TnVpZFZKQXlQK3BkcFUwMXNXQnBaNU9YL3pFWjFXK3M5MkFSeDMzMy8vTmtL?=
 =?utf-8?B?YjJTS3FrNExDRmx1RzNPTWNOMm1CUmpIK3B6a2ZMR1ZuV1J6Y2VYQk9oYzNF?=
 =?utf-8?B?bnNHN3ArKzhZNFpJL0M5Q0tXNzZMSzJ6SVIzZjFqTkVBUWpOV2ZLUT09?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec13353-2d36-4ac8-a1a8-08df5149cf12
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5310.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:29:16.4754
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xp3lpbd4y2yf2o95SPtQu21rrDA89aH+KVO4n7s4mQjrKM24Dpe/NoTlkybLfzPyJP7DDdFexM+EGthmOGSXlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10641


On 11/27/26 02:31, Borislav Petkov wrote:
> [Vous ne recevez pas souvent de courriers de bp@alien8.de. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
>
> On Thu, Nov 26, 2026 at 11:00:59AM +0100, Erwan Velu wrote:
>> We can adjust the wording, but it's important for the user to understand
>> that the non microcode loading was done intentionally because of this trust
>> issue, and the only way to avoid it is a BIOS update.
> I know what you wanna do. What will end up happening is something else, I'm
> afraid.
>
> Because a single line in dmesg doesn't explain the situation but raises more
> questions. Now guess who will answer those? It won't be you... :)
>
> And good luck explaining some poor folks that there'll be no more BIOS for
> them. "But but, my kernel just told me to update my BIOS. There is no more
> BIOS updates for my board... :-("
>
> So, pls send me dmesg from that machine you're poking at so that I can take
> a look. Privately is fine too.

I'm not sure what you want me to show here since the current code isn't 
showing anything.

You're right it's probably a bit complex to list all cases in a single 
dmesg line.

But one thing is sure, we cannot silence the fact the microcode is not 
loaded on purpose.

WDYT of having a single line reporting the microcode isn't loaded 
because of the cutoff and point to a document where we expose in detail 
the _why_ ?



