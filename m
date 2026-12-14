Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264874;
	b=24+TSa/7LiSId1ME39Nt1yde/9y1jcWlEDVU+AqLofcKyyk0VEbIpUsFd1hfuATuPz1A
	 UQtw6Ect5XgFvKeFtqbdpvc31ZSjyRW6nd8UUMx+cnf3FLZXcOnTboIspopX0HAhpnpaq
	 Zk2ZomD2xBlzs6/rkHEkwu202gY0l1bueR9f/3GZIENn76dVb1ovw+o4q1pMcPSdT0SVm
	 wHM5y+RzCm5bMVDJVQKIDg++dYsv1uuVHyYfd5m7hQI+quCk2dWsLU7Radu+hucVmCg8W
	 zw7qjjU44lwEbPIR3kagXfvHsGFmgwUkps2Bn038y21pwS65QTXGK40tpF7ILw30KVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264874;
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
	bh=1y+P/HNnVcAW161L1wQtdk6Jwn8KzOMDaWAaGSTozEI=;
	b=WH6pbjVkeuRUtcqIT25V/xp8M0BYjfr57ZkAJdDb4EtOWntxr0byKDju9m0HXuQLsk8t
	 LfQrEyf4yU50w4NAJKw+tLyBQ+f1Y/EEouBWLzcf5Mc2eODOuxeH2TxNWZtBCXp/01doF
	 DCZDVUeGKV3VxnHrZMkQnUemijJALY26g1sbpUf7OJjgQAOSkOIBnBYUypUMlaAPD7ESM
	 AkHnCZq9Sxl4hBOWtRb5s3VDHolftWPzonifNzwRqkl+v94Je+1KoVxqFhj2MpCSs4OOc
	 LhjJTIPsa0M2Ahe42phl6NYVjZLnhnYYg3BB65QkACik7RBPjoRCexf5stal2o7u9yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ruhuewds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.22
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012022.outbound.protection.outlook.com [40.93.195.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA82D606A681;
	Mon, 14 Dec 2026 16:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA82D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ruhuewds
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XTz2qYW4bgxSokEXwwq+Ted1RjFH7E6MDKb9+yT9Q2Z9aUPgBKRe3j1xOXCM+vU4zMhZq2xpyV+bdMn4z//axB1hnLk/OCr1bWEsX2SBqkpy6Voch9T4tBbvF03xVwC8ykBYin3Eu4Qpi7AlI7DxOj0tInU+le7frvP19nW7ZCXjYvStFE+MthfFfafdTwjeZxXjX0egoPqK1HgW7pMp3LcGYW/1Z0giRAkJGCT2APQ0A74VgQYoIAYv6aD3MVxawkV5hWv3JUF9/yxnZ0y2OObbq6kg24eYdkt3t++wuj2yOU9O2AbJRLj2++MCldfe7J0mr0H0bgxg/Aen1JeUKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1y+P/HNnVcAW161L1wQtdk6Jwn8KzOMDaWAaGSTozEI=;
 b=CBI2g8bjwyu34VhJMBqTg6Mhzl3DpP80vm/IizZwU/Y3lVIvTczCNS7ZaRyK2Oh74G6iv7D2PqVUNBGDRua5IPVCtY3buYz4OdfhJJswtswBoKgK3w4LNsJqxFT/CYZwzObvegrls48IW7asr9uwvSDx+6QW/gHfTjctxUPt9pq0CR74T1vaa/6HE9dt9DGypu4RdjQPrQzsD3BO1XetGGwnhrL/1X+V/J386VBbUR7MY1YFtX88KKpK1MRdGp32z6O1IzuVFlSX1CLH7yuVLreUMjCZgP9XigEnycqpm3KCBKrJWYIevVMVccATaoZtFfdmIcQsCHRvOjfF59OR4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1y+P/HNnVcAW161L1wQtdk6Jwn8KzOMDaWAaGSTozEI=;
 b=RuhuewdsISmySEvlR1ofyg8+nAZ52m9i0KI00C4zrFNILj/fBDtF1nssAqJSP4GeVRooAa+tLpa1Ehq/QJomNUJDWHUsS6ACAjsdJGTVnJU7kzBFjaqsfmLRl8ZCTwDO9q8kcJLe5X7obp9MlW4zVRRP3aKlTXdRP68OR+/vFhI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB740486.namprd12.prod.outlook.com (2603:10b6:8:4be::21)
 by PH7PR12MB7020.namprd12.prod.outlook.com (2603:10b6:510:1ba::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:14:25 +0000
Received: from DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543]) by DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543%2]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:14:25 +0000
Message-ID: <abe2dc7e-ae47-4fb0-8f6c-1fd6eeaea103@amd.com>
Date: Mon, 14 Dec 2026 21:44:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
To: netdev-bot+sinfo@kernel.org, Srinivas Neeli <srinivas.neeli@amd.com>
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 michal.simek@amd.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
References: <20261214144754.501532-1-srinivas.neeli@amd.com>
 <179725993010.3294.10975552717332215223@kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <179725993010.3294.10975552717332215223@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0066.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::11) To DS4PR12MB740486.namprd12.prod.outlook.com
 (2603:10b6:8:4be::21)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB740486:EE_|PH7PR12MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: 96428ca6-e110-432f-b473-08df59fd5252
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|56012099006|11063799006|4143699003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dvuzTvXCpR3+VAj2viB3LXZ5BZpdMoHBm+IioLGf8F3UR9NDHrW4shWonD7xTn7BHvauRj+siTVuAamxXcDqjhPleAHcAdOlSBjGApVg7qh56FBpVEa1FaNBUGIr0FV1rSknM4uOOSRwU1A5J4Pqmo8cCqcetFL/Drs8KcjDmr18u+3d+cf/BGRKQN/A5bv2Ux1XKR/1qG28LnFe6onDgkFy4Pm5MgqKSOAc+u5sufeT2GsiT3/VeRM10VfzxjQobC7KpeV12SUg3LwVB/gHIuHq7Z8ZfI0msF24d3ghEflXLpcp85JaZM9+NaCGs4ktt9uo65rZi5uuEgqsEhPtq8QmpQy2DhVKLsSHNdbUW4jhRGQu+VU6YoXpGP3kvjVHhY3K8xMmcxz27VtLj2JFChHXgirpiS501V4Nqfmoz7HwSR5YJLoZoKgoTgqMiO4QSnsFGoyi+rFakqhs4p0y7LDXNtGMV3PC1b/GUoKeFGAur7Dc0WLXhVpF9UlMePBYy4k6ISqoK2x00mPkX0vlkiesULXfD8rUZAzeiJbC546ZOo7+l6Bissn2kJOpXHNWh4YCPFde4K79EF8tLTu+bs/Pv7xvk6y/pb6DZFHgnOvSiR7YDCbrY7LkBWhqadQx
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB740486.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(56012099006)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MlpJRjRUdjRMbWROMjNFT2N5eGw5YThra2pXTmlHRmZiSzBaUGNtMnJUSENQ?=
 =?utf-8?B?cTZjT2F3VHcyclA3TjBRS3dWRnFFY0hyL2RmMTZsY1BHZDYvVWFTN295U1dC?=
 =?utf-8?B?L3U0UjRqVTBXQzl1aStuektscERUUFUyNXVuakx6ZVRrY1RtbTNUOHdFSTBy?=
 =?utf-8?B?dVl0RWYreFlGdldGbmc5ZkZpcE1CUDlzcUVTTzVHdWJkaDQ4K3V5MGQ5RmxY?=
 =?utf-8?B?eTk0UUJHbTR6NWNxWjROZ0NaMnZOM2l5dElldUJDOHJyYjNOSllmYUdNNUVY?=
 =?utf-8?B?c1g5RU90MVNPWkszQmFGRGZuZXV2ZWdJYXg5MDg1bms3UGliMEp4M1E4UGJQ?=
 =?utf-8?B?WkVvNTh5VU00czdPekJTS2lvRzhuV0xTczVxYkhjbzF0UVowaUlFWXJPOTJ0?=
 =?utf-8?B?d2o0bnNqZzF5OXZKbE51TEg0dmRydC9XUU5SMytpRmVFS1FRdkVteDVvODJr?=
 =?utf-8?B?NE9zNGx6M0JrenBTUkVLUE1aQ1E4WHZuRkJIdDJQL0hKRjFjZys2VitpMHhF?=
 =?utf-8?B?MnIvNEE5Y29aMWpidWdHSDU2U2ZsUEpDcnpYQjlnVzNuTW02WU4vYm10dVNv?=
 =?utf-8?B?bks5dXR6bjdKSU5DYWJEbDNrR0Jjc1VvREd1KzMwWUVBN3JGQXVaUDNJMlVp?=
 =?utf-8?B?L2VUVERtNThNbTBTNHZlOFlQZ2FNNFFJWHh6UU5TV2xHdEpyTXJXeFZLa2Yv?=
 =?utf-8?B?SENpVys2d3dHdkRFanRiNTVSK0Q1MWY3Tkc3L3hnMW83SjBlWUNMaEFDeEUr?=
 =?utf-8?B?R3A5WmdVTUVmdzZxYTJDb2pHMlJ3SGJtMXNib2JnSXdTczdmUW8xMi9DRjVa?=
 =?utf-8?B?SnVTSGMrenJITU16aUhqT2QzWFgzejlleCtYQ3Q5azFIZVhEOE5vYkwvWG5l?=
 =?utf-8?B?RGVzRHNVK2l3cVJzR2Yvakdsa21HVGwwOUZKTHg4RGFpaElSUlVnaGtreHZz?=
 =?utf-8?B?N1FDL0R4RWt4NXlDQ2RhZGtNalpvQzhEcmFWYjhqYUdGNTVLWXRBL0ltSVNQ?=
 =?utf-8?B?VGJnT3pTbTEwaDFNNlljMHpQUzRHQ0w1cC9lNzlEV0VXTk41TDRvYmV4Yjht?=
 =?utf-8?B?WFNraXpiVU0vNGp3SzR2cm5SakJVNFFHQVNhMmZmYzlEdC9XNUV4K1k2VlNP?=
 =?utf-8?B?OEdXcmlzM0ZEZTF1UmEydC91WFY2OGpQUTZHUEFic3RTVFZwV2ZSV3czeEFK?=
 =?utf-8?B?Y2dDbFFLR0QwaGFwYVJRYmVYeW0yTGxWVk1mOVZZYWlTMnh5VmMrQ0EyN0lQ?=
 =?utf-8?B?Y1V4bG1FMlB1cWJzaGZtVFovRmNVRHFwQmZiS1h2OHFZRjJJTmZRNnFpMmFi?=
 =?utf-8?B?a2o4Q3E0L1gxNkkyQy9BaDhXWWdBNFgyNU1XNFZmaWpiTU4yVjJOb2R6RTB3?=
 =?utf-8?B?Nk1vSlFybVNQVzBaWmZ2cndiM0tPSlBPVFViTUdEWk16RTdFMXgwbnpGdjJF?=
 =?utf-8?B?TVlRQ0gzb0R1WEJBWVRONlFWNEUrdnE4dTgzWlNjT3psN0pwVWV5OW95TXBS?=
 =?utf-8?B?dTZlT3dUcDU4QllEVWhWaW5sZ3Z4ekNEVVVUY2pySm80ZGxYbThQYk5XYVk4?=
 =?utf-8?B?cEowWXUrd2JNTnVsNHNXWUVBbk5WSjByYlZmS3ZMOC9ST21oY29McGRKbmRs?=
 =?utf-8?B?Rld2VWxZRWN1NXFsazVEcG9yMnNWdy94U0NqdzF5cldsL2xGS210WFZZM2J1?=
 =?utf-8?B?aEM0YVBrMWY3NEVjSHpjWHdZMDRjZVgyZ21hQ1AzOSs3MjUzR0lxR3FxeVZM?=
 =?utf-8?B?azE2MUIycjJ6L2tlVmFaNTZ2VUhjWkN0YU45VnErNzlJWEc2YWwwZ3BkMXpQ?=
 =?utf-8?B?Z1dOeGkzY3UxaHlQQkR1RUxRYThFOVdBSlhFSytSVXJTazVjdTJQZitzc3du?=
 =?utf-8?B?YzFtbGRQd09ySnBsRUE5eldUbVc4MkZWbVpISDJlL2NCQ1pwL200K3doWXdU?=
 =?utf-8?B?dG5jWEh5STRnTGJLK2xiRXExbnVRTHVQNm5CQVExbXo3cVlzOFVwRVpDbk5h?=
 =?utf-8?B?d3lOaWlCYWdtWnJtNTRlN2szRzNwcHVFZDNqTVV2bVFPaFFpU3NSQnBFemhB?=
 =?utf-8?B?SHo5WnJLZmYyK2dHaHRBTHFPM0FKRjhxWUd1blhNQ1UzemVvd1l6ZGVOZHRM?=
 =?utf-8?B?bnF3bGw0WEUzRDBqZEh2ZGJTbWxBdU8xVXcvUDJtY1hoY3M3VEZhZC9QUm9J?=
 =?utf-8?B?Wk9SbEZkb21TOFpPMmZPbThVSW1nOGZOUCs5d09XSXhaanpnT0lBdnhHd1Zy?=
 =?utf-8?B?VXpKb25jc0RKSktxRUZtRXZqZjRIYXlSK3o4ZVBXL3ZNT3ltMklucHVZaEZE?=
 =?utf-8?B?aXNFUWppK2tkbjNmOWpGeVlwdHJRYkpYdVNuYTdidGpKVTcvbVVpZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96428ca6-e110-432f-b473-08df59fd5252
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB740486.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:14:25.4106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pzpxfxxLd5phy78QsTW9qMPEzYaMDii94d+wp40wGZpLCHVPkYl6DmJq/LKuCelE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7020

Hi,

On 12/14/2026 8:22 PM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
>
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
>
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
  The issue was found during hardware testing of the AXI MCDMA series:
https://lore.kernel.org/lkml/20260818174151.1608971-4-srinivas.neeli@amd.com/ 


   It was triggered at runtime when the AXI4-Stream status/control
   interface was disabled. In that configuration, the RX APP words are not
   populated, so the RX frame length derived from app[4] was invalid.

   Tested on ZCU102 with AXI Ethernet using AXI DMA, and with the TSN
   design using AXI MCDMA.

   Thanks,
   Srinivas Neeli


