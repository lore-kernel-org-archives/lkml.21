Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424349;
	b=qJyJL7IaKhvggnsDCRGOAzpbRFhzbUnPefFteQeSSmZP/j9SkZkxPvcy8/UNK8mSd6gh
	 qcvrvBiAlCSBSrqcE0adCDetSMKBhBcYqIh0Ho/IbW7L7PAfS6L5l7CCZZuNt/D8Trii4
	 DCHA6WBs4YIwP+PDmH4er3bH0n4GFnvw3dNATTMaE+m385aiLTiIhP/b8DJE03UW+vMyC
	 wnne1M7bmAcVg8acg/74RoJ+BJMe+OPqyJs8AlbZQTdwJt4kiOefToudr+MrW+uD3w9kO
	 TVeFaT8XL0RxIUZPBW71u9SaSy5qIoOpmKj6s5PckVN2L8SHNvX9ZCE6leJe2l3fDcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424349;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=GsGn1ny5zogo0nCzt/ccjKpxUqXXxyHqcad4FFqHUoo=;
	b=WZc78nzfKSrdZyp09czIhpkiFDDkV5yN59OjCbjwq8WZ4PyLaEkSEAFMCjyfXoXTwHC5
	 IUB6C5/uqNPosvkdEPsf1eV0DNpY+L2rNcZXqrYOaIEM7LO6twZuIQFGQsc0dDSZmMsWa
	 JEhOHrXmNi+Gdz8y5v6tAZJzCWz3Cgen2KsZM+ZbuKhWAO48JwkuuEOc+Xat2AF2BWgSh
	 k9L7KSQ4VIQzh8Fpcidi9wvPkYTWH9xRpJSSliqk4i8lmC3HVoMN2+k4bIbWcvyn7hEo+
	 ehg3viHEFjyWBpmx+rDg+k9jNBkvfzL14+o369DMMO2T69QCjlrlswj8owM5ft+wjFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PNOvHn5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA11606A31D;
	Wed, 16 Dec 2026 12:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PNOvHn5A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F7oMDWrotS9NzgdLFlUlk0DZwVDbbSVRV1jE0zytkhkhd8r7rnlbe3uUA0uiy1CRnQMNlreJH4kuW5fIJPeigpmkgx1suHbydfpUXHfhVblGIQERhr7DWHJM9ylBc2K2AhXBko9TFlld4zP11b6+jB2Ls4QjV9YipRIVJVpNCDmv8bd+X+8Ho9X7UTv244LAqZkn4Z1Jn63oGgRwzpn1E396Pl8m1VvLnNla838KzDU4y8x7QiV5H3KrIOHWp80vHn5QiNuhNhTgNZeCnHsnbVIGpncyoCU3FWEdtiEK1P1ebilaouCz1l7SatFRHh8f/NI9hljTkJk7EoqrxXKIcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GsGn1ny5zogo0nCzt/ccjKpxUqXXxyHqcad4FFqHUoo=;
 b=ewsrbiycJni1PyEMnide2gnBQ+GJ2LHVruZDSpB2VW4SuGbasIDJJsZjp5pEOMGS2JSzWuEWhb69DrNPR20PrqVmdFJDPqbTVYHcutupMC3+E1/Q0vOUTN2dTatDgEnulIwZewH0YCJ+3y8Dv8tyJRm6Cytnpb/ZSPPCPjkMTMhjqhJKkDK/B7oIGJyG/MoU0pi49wYEBL8ISROchYHXbFIQie7viu5R7qJNm0e95QCNVuMAHsCX7dPSECAYdJrNAmzeAjuOwKZ6VQZRp/codVP02Vo9eYjsc15kHZnChG06Z/YPnwccM5MlO47QxtNERVocJ3aaMqk1pSf/2TzuVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GsGn1ny5zogo0nCzt/ccjKpxUqXXxyHqcad4FFqHUoo=;
 b=PNOvHn5A+c+Uag99SiEc0U7t/zXSW/24H1Xy5r4/RZhETJX+EZ98TQDPvj7mT1rdqoi4GMR0Kknd1G0/JmyOLz62C+BpRtGuDs11Qvz075a4WY00J3HDHAGXNbIdq4j/d7G83jcGyWexWJX+csaiFLcl/mzIN2DbDQOB8TeLWHs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 (2603:10b6:806:541::5) by SN7PR12MB8059.namprd12.prod.outlook.com
 (2603:10b6:806:32b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:32:23 +0000
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42]) by SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:32:23 +0000
Message-ID: <9dc6805a-88ed-46d9-90b2-9b04fd46ca62@amd.com>
Date: Wed, 16 Dec 2026 18:02:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/3] Add IEEE 802.3 pause frame support and
 ethtool pause control for GEM
To: Andrew Lunn <andrew@lunn.ch>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <9b7aeada-7158-4b0a-8675-de8add7cf558@lunn.ch>
Content-Language: en-US
From: "Maddipatla Venkata Sai Krishna, Tarun"
 <tarun.maddipatlavenkatasaikrishna@amd.com>
In-Reply-To: <9b7aeada-7158-4b0a-8675-de8add7cf558@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0078.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26b::16) To SACPR12MB069464.namprd12.prod.outlook.com
 (2603:10b6:806:541::5)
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
X-MS-TrafficTypeDiagnostic: SACPR12MB069464:EE_|SN7PR12MB8059:EE_
X-MS-Office365-Filtering-Correlation-Id: 5242112c-c15b-415d-e8a7-08df5b70a243
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|56012099006|4143699003|11063799006|22082099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iEalP5eeRQn/hiFHblUadbdjq6c+l6tk17htHstyciAf+gjIPgtUTUuGfKYsHp5TLfQZ2srA1+S1Xb3iC8iYa9JZPIwTvPKqbT1P6v1/KZX1lqfMuENTHGQgnUHe7F8OQ8Mu6X+Zou9qSr9N/k0cAP4eV5TI+rpGISX68agJ0lsRV8anpzMDypSJBbhzXB7aeqQjeWZa50pbBAslqvr5j/CTO9HNGBxd8DH1G5bRmS9Mr59MBpHIPc3XjuRYImKG8aYPfQC4j5XH0yTCNpDpqY4LMnAhN9hKtEb4TM2eWeIGohxR/GAglZfQr3PymB2UsEgs1tAGxXXbRLUbsiCor6V60ttEueR3lgvHmYoubza5zFkbnaCQFsQkAmq1o/eyj5Vh8OplKjxGVWEPXjLlEb8h0+WlDVvpil3anFZk0rbn9crrhlyyER/g4FvQfUonNbykdE4lbjd7XGBjj4Mtue2MS+hXT7nI6vJncDuRkV9jltfJtV/XONcgiVeBzSd68wbTKYPKAk8MqxGwuyWoubNYQpxtxLJ+0cIpewONmk0GyhRHEinSk9aSIS7UNOpUNGB3uZxmbe/2ykv2KwK9Wrhwipx5kDUopSg3r9Wu7VIc0ZIzUD6gK4ovQps0Zo51unIvqLJ2zcfsDuMUMSCercu2RhyCcuqoFXyyLHaFzbI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SACPR12MB069464.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bkYwUlN0bFJqNkF2RDBadk9DNFpDM1dwWTRsQzRoNVpEN2NTVysyeHFmQUtF?=
 =?utf-8?B?bTd5QlMxeU1qTmtMazVCaS9sdFRFYWl0ZXYrK3BKOHBXRzg0WnJaNGJvLy9B?=
 =?utf-8?B?eEw1M2lEcE1ucW16U1liODVVcThsOUpmRkJGYm5PVDFDaWVuQVRiUHZNTm44?=
 =?utf-8?B?MHI1N29leCtMUXc4UlZTcjFsRW0vaU4xTFlDQVRsZ2duWmNoQlZYM3VJdkFP?=
 =?utf-8?B?d0FPR0N2b09jSDhWR2lIY2NBUkk1bUt6cWhHbjk0WTdkZVA5dDk5Q2VTQnpz?=
 =?utf-8?B?S1U5UGhneGFYWkFmY0lST2k5bGcrMkZwRUZBanJFTUpyRm9EOEZsRHZ3K2hV?=
 =?utf-8?B?TUVhblhVVGVLZjNMaTFoQ1htMjBPQmpjRzUxUFVsWWIwMWdldWIyclZRbFZS?=
 =?utf-8?B?V05ESzFzOEtSY3JYa1BtU1RsTzdRNEdDU1lKVEZreU1OdXYwMkRVbHFYcGJL?=
 =?utf-8?B?N3ZYRTgrdS9qdjlva3g0SGgwQ05sUTczckhxL2FRWXNGL0pHWUp1NzF3ZGRX?=
 =?utf-8?B?eW9rRURMMHFFRSs0RGlFYXpwUWRxRXZHNkdlUzdUdVNTZjBPS0ZGL1pDTWZH?=
 =?utf-8?B?aUoyQW8xVnM2RXRrYmttenBWL09HNmpkM243bWNYelowUUgzZzlSTC90Mi8r?=
 =?utf-8?B?aWRjb0gvYnA5b1d2TWJEMDZraWF6M25DbW0vUzVIWHM1N2N4SmovWjZOMFpL?=
 =?utf-8?B?UkxxdGQ1RjArSk9SSUsveHpBdmZxQnNDZXVhcEEwc1d3Y3ZYY3NPMUF6ZkdW?=
 =?utf-8?B?WHAyTWJjTFZTaEY5V0RpOVFRVUc5SGNRTU1rRmhrQ0dVTEprVk44UURGQktt?=
 =?utf-8?B?dXB4N2FKWUJlbm5hazVuMVR0YmVwUDN6ZGU5aXdHNkZLdXV0K3Iwa0dHNWJS?=
 =?utf-8?B?UEhCUTVKWHVkNnQ5dTI2THpZbWNyQktoN1ByQlQ0UlMrTzBhWXhOcDZ2TGNU?=
 =?utf-8?B?R2J4TnlTTFV5TEFUZjRYRXdiQ3pHWVkza0s2YVB3WG1SODlVVkt2eFFWMXVx?=
 =?utf-8?B?NkZiMHg5VVBrOVNkc3dvUlJkckJtMEdYQXlFazVYRFJhZEp1MHc1U01FcSto?=
 =?utf-8?B?UG9PVk9xOHFKekRmZTBXZTQwKzVMQ0tQbjFUb3F3NmNmS3RtWFIxckZWcGl4?=
 =?utf-8?B?LzBVTjFGWFJmc1FDNXVXSWJEcHJSMHU1ZTdpOEZDb3FvRmdkZC9pMlgxZHNt?=
 =?utf-8?B?bkJvZHhMQUJFZUQ0UE5vVXc5UC9CN0plUzdGYis1bUtLLzBJdmcwL2wvNmZt?=
 =?utf-8?B?WGIvbUNzc0lLTjZDUlU2ZGxFb1o3QTg4VzEvM21CeEdXS1RsNXc3eDFnaFUy?=
 =?utf-8?B?bDdkdWxZMFo1QUE4bkFtcXNLcVVrai93dzZoZnJlTGpTSUkzWVJtNFE4Tnl2?=
 =?utf-8?B?ZkRGSDRQYmhmUGgzeXhZUWRpdGpnV3RGZTgvc1RvSkRMd2Z3VUMweGdpYVlK?=
 =?utf-8?B?aVZOTnIyTDJXQXMvdlU2cUJLT3R0dVhrS2NacW1LeHlZL0E0aElIS3dXS0hm?=
 =?utf-8?B?VXpuWitWbFZUVUQyalpPOHFvTStGdjMvR0tsaEo0RjJ4RlZJSjZ4WGFUYkdX?=
 =?utf-8?B?WmpKbmVhSVdaamg3OUFsSUpRbmwrNjVVYnBIYmRZQmFmQ1V1TlA1THRpR0NQ?=
 =?utf-8?B?R2g4T20zQ2diZUFQbEVoS1FKbm5vbStOUFVNL1IrZFpmQlRIZ0lwam9JRVdj?=
 =?utf-8?B?azBITzF1OWdtTnB3VEUvM1QyT3dQYURJc2h1ZlFkUW55VTkvckZETktjdHdX?=
 =?utf-8?B?TjBkeGs3cHQvcmFrdDFGeUl0ZXdLN2NTaFRVWlJUZ3J0empyUmVOTzBER1Qw?=
 =?utf-8?B?dG1KVzY4bHBuKy9heWt5Wk5LWVdueVNiRmh1SlpRT1FpVkpFbTFicVZpRjFn?=
 =?utf-8?B?V3Qwc3NkMW1iVU9qMTY3MmNLWTQxNU8rNFNaWkZPVWVWKzhjUFpUOUMvVkZm?=
 =?utf-8?B?OTNvQmRKYjBROUhRdmEzODE4YWtuZjVJWFdvd3lVT0pIbHFQZEF2Q2lSUXAv?=
 =?utf-8?B?UDY0SjBKNjFtb2dheGJjWlI1KzYyNGtnWEZ0OFIrM3JmVVNWMjdzcWNMeEJE?=
 =?utf-8?B?ZHN6cm8wd2ZFeWh0UjNucXZ2ZGZtSmlzRUpMYlBveGxJWmtLSXR2NnRwQ2FU?=
 =?utf-8?B?R1dWTEdBRVovVCtiUkYzOHY2aGh3RVV2V3FUNHAwb3B6R0FUaWtSd1VCUGFY?=
 =?utf-8?B?NzFkc05tWk02Rk9hTXdyYWIvOVdvKzNtSVAwMVpqT2k2cXJ3bWRJQm1Hcko0?=
 =?utf-8?B?MnkxNjdLRlBOdkhFYVdTaHN1SC9rdkVROEpGUjRuVG43b1ZoM2VNSUJyUGRq?=
 =?utf-8?B?bWp4WGhQVEFITTNRMXhsSWlJbEZDdjhqaTNkZGJQdGQyRytPaEhjQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5242112c-c15b-415d-e8a7-08df5b70a243
X-MS-Exchange-CrossTenant-AuthSource: SACPR12MB069464.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:32:22.9844
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jJMVpL7csOf12Nqk+z8b84/zb5h2WYjimKaFs2/0bsXWSrpcGp3Z7b1GC07adHiSLwxQHvqxpR8e+ZTvwcGQrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8059

Hi Andrew,

On 12/15/2026 8:11 PM, Andrew Lunn wrote:
> On Tue, Dec 15, 2026 at 04:01:12PM +0530, Tarun Maddipatla wrote:
>> This series adds IEEE 802.3 pause frame support for Cadence GEM
>> in three parts:
>>
>> 1. Add ethtool pause parameter support via phylink
>>     - Route ethtool pause parameter operations through phylink.
>>     - Advertise symmetric pause capability for GEM.
>>     - Allow pause settings to be configured and queried
>>       via ethtool.
> 
> Since phylink is doing all the real kAPI work, it probably is not an
> issue. But please could you run the recently added self tests Maxime
> added for flow control/pause and make sure they pass.
>
Okay I will run the self tests and share the results.

Thanks,
>        Andrew

Tarun
