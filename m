Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232650;
	b=YMks1G/4lfKZk3gxe44zZJXpmhsr9Svhg3iL3iOTRC4k95DKXTfGd16KnWFTDemnf/0K
	 uJXKTpoGK9vDVZUoSMcJWT56iEhvDGGXYECsCVFOD7rqEsgJ/wYnfHAXDgKTsV/rQ/q2r
	 IcmvUrHCdXbOuQ2HIeXBMmOQRaUInDiHDfSICUh07CPszbkiiV8dL5hQQw6EXW8wkCQHX
	 SowtgXO8tXD5GwAVkLTfkQqZmgYFm1Hi+PEdnyHyYydEUa9kpXL7biIDx1x8tP7qkKyFp
	 oYo4hiucgKADdaFc9pQIvmFcYAl/VY2Y9EtrTlhC99J7efG3wtaPHEYydHiihOp0DqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232650;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Obel1ovBeSDiLdaCQVwejPsOeNQ5v6BuvTipRtw8TTE=;
	b=oeyf/W4Q0RMSbSqMj0gMn8gWtm8UKKnRMFfIQGQb0MnuXq3PgeuX3V+Dejp6NSt+ZJkP
	 7DB7jm44wZocpYVJme088fzYMRU3oPUhzqOyYqwRbuvSaBqi34EXlhvqAzSopReHuW2L2
	 o4KXwuvVzp0trYszDTV+MR4+a7XWrF2gnZTLTbAsS2eJXmJ8PGKdoMb7PLLGsZiwE2be9
	 gWmZX+a1uyiv+4HBvBbABqNu8NPGLTmY9qjDThKPw07U50CdjQZjuXNbixdP2vqbRNdnw
	 22YYb2g7aVkLW2eNQ51MxuO8mYCf3+vqP04VE6fHTnuwJyFZSab+02Fb8XOUkVaYBjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=zQF3jC68;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.115
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023115.outbound.protection.outlook.com [52.101.72.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF47606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=zQF3jC68
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dShqy58olt+OvQ1KTPByRp9Ek0RObL/HZkaPI+iNSS7FjnxoauOzIKiKRQS3c61GoRbsnGLmXBT/h2R5W/OTQaYbaBCoCfhtfdECe9kDO6yhKxn2jKGgF6q81AK0xpBfCsEJ7J8+I6frMHnwFq+dWHKvDA+3YmR6hvaQBOUDD22RbXBC3rUvP2C2lFrgK/IWeHTAQ8H6ub7Pjw6hBY4cTk4QI7OxODqvwktO56EeXBcVQb2yUoXfXPK+sbklTJIHln+9f38aeTGn5v8i+tUAHSLAupDY6sX8v7xH2vmv25ZJK3etQY4wygnZNFEQ6NDoSIKcy26GntVV8xaZb82zOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Obel1ovBeSDiLdaCQVwejPsOeNQ5v6BuvTipRtw8TTE=;
 b=FHVQt87vvoj/kGB/aPpx8SDxSEIpupO35sgUb2XbZhUDZ9nkqQORbp/s4HcakJ4CTG0kUTEybByktMFlU9QEVZfbYT0LLwNu2oDdMK4XziMgbTmZM8Y4DHH1+EUS5JMHlZZM07m2XE+zQjQbEySRaXvUZ/oy91Mn3V1NbyNkNzJPbMIykfpkO73MikN0ONQoEgiiIV+Mr2dLHT2a3o4Qqe4XPPcZ3Tddz82mQsQ573Pc/bN2sFkkKHDSgiemz7nrKeSKJUfvxAyVhrClTsuMmUvD7W4CQ+uFK8DGc6JBuWjSjMX1dTG5jAzV1YcDnSia+wmZQ88m7KixxrSnkejnUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Obel1ovBeSDiLdaCQVwejPsOeNQ5v6BuvTipRtw8TTE=;
 b=zQF3jC68VARCCgPVWC27cHe4lRjo8CkP96ZrrjNyySVp5wteDrEOnAjQSiTjHWgcYzbWjJCpoB6FAyhh07OYV+pbdwKNuatfeR6k/AffFkz203eQ894y5qDdz42ddg3/M1u2mPQad8LMuld0Q9bxj5g8f1lDb85XUz+xg/M7gl0zKQ75HTDKoFcQjf6CMTcOsqCuNXrEV6KeHO87j/pLPq8erEmj6EDtPWZAa7UZ0gYIy3MK3TxHQjCMW89xAPlLf1/6gyHK4+GRG/r9c6U9+CAjN0tPIg/Ly0DOAk5fzONIYy2nktfz8je/4XyWaRDIHkcg5DQ2DWyWyimHQgFHsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14) by PAWPR08MB10042.eurprd08.prod.outlook.com
 (2603:10a6:102:34e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 17:30:46 +0000
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a]) by AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:30:46 +0000
Message-ID: <1dfacede-609a-48c3-b3be-c97b343260dc@virtuozzo.com>
Date: Wed, 2 Dec 2026 18:30:45 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] MAINTAINERS: a few fixes and updates
To: Christian Brauner <brauner@kernel.org>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org
References: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
Content-Language: en-US
From: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
In-Reply-To: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0214.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::10) To AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14)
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
X-MS-TrafficTypeDiagnostic: AM0PR08MB11804:EE_|PAWPR08MB10042:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fc22f08-562b-4b17-f528-08df5099ff92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|366016|1800799024|23010399003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	1zr9qht8E10MWsCRPxjUej5RLo3AJ34/uG8RdVjtgSIFlOqtBo0/BuPdMmE0iFF5MX43G345PZjz51TF+DG8Pg8Ye4V+6rfC1dMaTaKnDKRP1rZSADRAR5NBstx4zy8dhJw4etbhHyw4qx0xbkgbg1eQgOKv4ydGZnbyOBout4N5XLGe+jsoES/oPh/6XruBwpFyR/uX6qwyhnGizb1+i+s1dJD/cmySwIgSpn2UqgM8U9V2KqxsawHzkfpOFkXrljyNddrxF/+SiN/7AwltiOBbFLaaV1Ze918MBIPvGOkRa+7rCeyWrZ9KeOKKzMYpArQBsTUB2PU81RnaCCGDh69+HI4tuAEoPeISci0jqtf7J1xJv1Bw3Bj3s512JURTG68kskORULJTsQxe22/VjxMXWvowbsn4vohHLI2o81AUQKQ16q5uQ6+UYM6nvfmnMbkqVseZAcXPbZwVohCkRROpuddIDqqmuCEjS1j4WvdUj6wztJMb/IDjZRrG/qp5r76wECqEjiF3E+blAusla29pRC4CJ5PAPZm3lFJxbX7NKKTr+Wt0lN2m2fMtMDfLLJLGLiLynTWHtqP0n9eUzLby7LV3ocPGH0NG5KLysoD9H8Z9GKKfYAfeKAAOBhofkTfr1IEHBichj9fmwu/JeDSO3LfojOtpyzqBtsOFgVs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM0PR08MB11804.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1I4bGNBa28wN1BuaWZkemxUa2R1NXpEVEFTdXpEVDIzdURMa1FWNTFQZ3Rj?=
 =?utf-8?B?WUpaejRGMzJoeVdNSUxSQVFVUmdNL09RTHhyaU51dFd1cmFUZ2JZNHowb0Y3?=
 =?utf-8?B?VmdXUkRqdDJtRVVLVi8zSjZwdENuNEpONDJSbjZ4RyszU1lXdmZROVRTTEhE?=
 =?utf-8?B?WndEeUE0cElKV2ZtZkNGKy9MZ3Fkb1g1NHdOWkhUeWprY2Vza1l4ODBESk1a?=
 =?utf-8?B?eHJEdDV5dDBOWmpRZWFOai9pWkRYM0t0aElGVTlIanZ6SjVMTm8rZTFsSis3?=
 =?utf-8?B?VTBzK3VWRUVBN004WlV3VUpwcFVPVHk0YWdlekk5dUJJbW5pLzMvS3pabTZi?=
 =?utf-8?B?NVVPdjArZTZzT1AvUkk1OTVya0JlMWRSNWgyYm1lZmFGWlVxcWRrTmJoYnN0?=
 =?utf-8?B?amR5ajgwaVM4NG9kSTJpcGw0ZzZUdmNUcTZMQ0RGK001Q0JvZEdhODREWUht?=
 =?utf-8?B?MnoxNjdnMkR0VGxkS1R0aHdaVUhaaVdHdWlVTitiY0NwRWthU0NENGdaK2RF?=
 =?utf-8?B?Sm5yTnpWVjN5eTlIczRXYlJRanlsSGJBS2dPeGZ6U0FocXpoSEFRV1M4WDdE?=
 =?utf-8?B?Vk9aMGc4VlgzZnJkaGJia2RqRHFpL0s0azhRWEhIK2JyYkd1ZU9IMTEzTXpz?=
 =?utf-8?B?RXlvTUNGQ1hZWEJWWldQUUJoS1g0RzQwdFRvak91Q0x1TXFqOWFQbHNrYzl1?=
 =?utf-8?B?OVUwb25zYXZXbVBxOVRpd1RqeFJnRnd6YndQc21vc3cvUGdYNjU4dmhucmlC?=
 =?utf-8?B?SWZhREhaejg1bk0rMHVaV3liRU5qQis5OHMycHdxMU1RZlRCcXZJaG5CVjlI?=
 =?utf-8?B?NFFXVUNua2Q0NFVEb3BaaklZWHcvK0JPTkJUS2N4SkNpM0N6NkxjWVkvZlZi?=
 =?utf-8?B?NUI0dGRjczJkeFJJdWI5Y1Bvd210OWFJbTJIcEZSSGhJeDd4cGtSRU9oSjlw?=
 =?utf-8?B?Ky9UcFhPQ3RYMDU4ZC8vS0VlZmhJRU1kTDdmUDFXTU92cFBHZU4rWEd0VGh0?=
 =?utf-8?B?R0tWZG5vZE4zZzRnWE1NOFROWEF4MW9ZMFpqaS9MS1RBYk0zRnZpV0NhaVBu?=
 =?utf-8?B?MnJ1cEJ1VGRWSzA1UWU4RlhXOWtZTHlYYjE4UDJyeG95dW5xTUZna2xTdS9q?=
 =?utf-8?B?dE9xSnNTc3JseWRaclhoWWhZWGwzNE5aR1AvWWh1L0k2Qmg0VkFmTmt2VHRj?=
 =?utf-8?B?by84Y1lyYkltZFR6MEFLUkJYcU56dW1Rdmd6cjVUaVhndGFLQlZ1VENOaTRG?=
 =?utf-8?B?VHNJRkM1dnR3elhQREZ4MTRLSGE2eVV0M3RKOWFINlE1RFNNVTh3Yi9QVWl6?=
 =?utf-8?B?NnYvbWs5WEdIN1RLVHFIYmNqeXFyZHJjT3JUR1NiR2ZzbFVUYmNlYWdRb2Rw?=
 =?utf-8?B?UmwzWkVWOCsyNS9ub09LazhMWXRFSk94UFgvZzUyY0o2RENPTUdwK01jOUhn?=
 =?utf-8?B?MXJPLzZlbzk0Qm5pMVMzbGZyVzlSVHZyUHd5WGJQaU91UmQ1dzlSMWU4aDVX?=
 =?utf-8?B?clkwc1ZCbEo1c3p2MWdsaVQ3ZjBXTGtlai9JM0ZySDhmV2RSemlJaStBZ2Ur?=
 =?utf-8?B?cEFDb0RJMDNlbDdyemxpaFMwQ0NORThLSGlZNENoVldoTHc0UXZaTkxJWnlE?=
 =?utf-8?B?QisyTDlDdE9uTG9lcHpzcU0za3dMc0wxM0ViK3ljSCt0eHVRNmZCYXFyMk91?=
 =?utf-8?B?SHNocmFzdVhaQWNJZUkweVBXTExvU3g3b0tsbjhNdVRaWno5d1V5UElQQThi?=
 =?utf-8?B?TjliSXlFS1NGbDQ2WGdEOTh1UmhNVDl5VGw3b0RmNXNPVlNNenBJR0E5emlx?=
 =?utf-8?B?TnkzclhOTXBhYVZEOHpidkdQOHFiMGhPdWJ3ZmhpTWpRbURtSFFzRG5GV1hO?=
 =?utf-8?B?dktwQXRsbmgwZ3Y3SjNITUdTb285ZU5yOVRrWE5McjJ6a3Bva0xnYzJwOEFl?=
 =?utf-8?B?bE5vWlljRUt0MlFjYncxWWg2dTlKcDIxc2V0NVZrbGhreEdLa00vV1dQbUJ5?=
 =?utf-8?B?eDhvd0RwTmI0OExoOWNEa3czaGgrdEZEM0dwR1cxNlFITy8zbldKQlh6L1Rq?=
 =?utf-8?B?aXVuM2MzdU9ZYmtLbXdKdmZrUDIzSmJKajh2Zml4Y3dENGhoVThQd0o0VkIz?=
 =?utf-8?B?WWhDemJWa05QUXFBMmVBUGFtYzFmL0xTR0s4d1NRNFUyWlVYSGVkeTBSdks2?=
 =?utf-8?B?NjZNTlZqdnBZOHdyLzd5NDdITU5lUmFUazM2UGRyU1J6T0Z1THBCQnR1OFpi?=
 =?utf-8?B?SXhxeUMzWnNLdVhRdkw3RjY1anFkZTJ2TkpPekc2aVVNUENlWEtrVXRobklp?=
 =?utf-8?B?dEZkOCtNaHNpUXFJanBESzN6TTh0dmwrNCtzOEd0TGhFbVJ1czJLbGZkS1pP?=
 =?utf-8?Q?tcSgnG5uk7fMpPh8kgwnS0H7uvoqiE8dl4RXhwK2/wv8F?=
X-MS-Exchange-AntiSpam-MessageData-1: 5wCRSe6u7FHCLA==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fc22f08-562b-4b17-f528-08df5099ff92
X-MS-Exchange-CrossTenant-AuthSource: AM0PR08MB11804.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:30:45.8715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v9mPy8UoOf5A8xVNUPjFOGoNuMOwfKjAAx27+u9Ijo9ZgSqmH9bMf5+qZXahhBLYg2D2hTk9IWHsA86cwmMNPpkWSVN0rdE5pofclXGN9B0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB10042

Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>

On 12/2/26 10:20, Christian Brauner wrote:
> The namespace entry was misplaced and it didn't cover everything that
> goes trough our trees. Fix that up.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (2):
>       MAINTAINERS: sort the namespaces entry
>       MAINTAINERS: extend the namespaces entry
> 
>  MAINTAINERS | 39 ++++++++++++++++++++++++++++++---------
>  1 file changed, 30 insertions(+), 9 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-work-maintainers-namespaces-8da71e387da7

-- 
Best regards, Pavel Tikhomirov
Senior Software Developer, Virtuozzo.

