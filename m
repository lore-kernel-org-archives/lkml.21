Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673523;
	b=0UELus+kSFGgS+rAvsuR6VaYjEU2+qWIi07vqsoi+reuZ5EJDWHnOUJSdA2beFDTOyXo
	 eVfpElKaW5lYkCUjln9NpVsJQCCq+b3G7+Bug2qMA+FKfsFeBxydxgfFZZl0xR2ZXo9wi
	 TQM3T9GENMgdwy8rkLNqkR78oHusAZFsaYtjhh5FweMkJlL9DPFtxQaQyehbNIGe0tFvD
	 NqkboGeuoDRoIUJxw/8Hycjc5TgD6OXu+1JhnfQJthqAo9XY8HkqTB0Bb4twbBEU1S/lp
	 1fHcZfTMmOcPWi9AzSB+na+bTWnFtw55gZ9YnyvxlaliEKLxRRY/VQas6fph3EMdndQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673523;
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
	bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=;
	b=Vn6ExAXTGe4/NHjc/gR/i/HfsOFgK5GZ2WHcc15CrFkEpk1KdU+hFZ+iC5HnQvbVJETv
	 tBqPVuQgcClcxjWqOy0Rxd6KF2K9cH2A4JUbjwd0/oDDnrW3Ju1+yVFZErsmwRKhntJnB
	 kr8dZxtPkxTmURX7de1tWuo4xomVimgi7Y/blTATsP80ladQ2cu+mkswej25eb5sK9vKD
	 DlMxCPkZdpaRUfITvn+lKsWMvLWwcc1tfAOuseNDnqy0brXV7gxVSyT3RgS5a3csUfZC0
	 15iy++JBGD4FfrmGoNHSNM/S3+6FPYNmJzUt/OVG1cwBkJUaA7OV/Zpi0+aiPzDFOWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kSkLBShl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.33
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010033.outbound.protection.outlook.com [52.101.56.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE1606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFE1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kSkLBShl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zRXhbtU56++mmXAxwq6DG4Rv5wc9YGw7LFO6LbuhcbLGLdKvZCMg6Dm/qXVKpTj79bRyejILOE4JhrEpfWD0kxsMcJtN8iWd+ZGxkuKzsacevHELl/cfE27SbKDwAQ1d/Ex41zFT0pvJccS8bcj++3PUp/Zg84AqnX0kWWZvEqXKxo8wI1gDKjXYJYYOUx6nE8RHNJ/I5kLv852Tk70dKBsnmca2HvRswPLK1BbOfM1xzQmdNYPNen6SPAEJh7qNx1xWg2rZ4XLOkMGTotRmPdSKn7nSKmBdh0DVXNH9vbI+Twx96lhI7Q3xs8Jxf8OcDipdwQ/PVzRZiFpOi2XveA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=;
 b=jDTzaCCooN16GFecXW4IeFiGrjy+Ma094/UM+iblwgk9zgTr09rXCR51AHRxjduNAzS19WCzBv9xS9E1t6ppeNJTweaMphcN0nrtdBKJAynKHX8TqpdLTajWx77o4cQxJUwEah2W5jCWBk6qTlYfni3eeQrWhgIqlMvswzGX254O6YclzmRo/VsqUfq7jg/h7HmQNvEkk6vZQXekFo/mc/RkMoZMtjefREBQRghy58BAEiJ1P/HrwaF4u81D3NNhELeKODD7JBdIET+5sLHhmkOV/THg0eYxGbXjjhyaXJQT390qRAuuqMtCu8fDHeNMK5kiB5L8uYOLt5ukl1DzgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=;
 b=kSkLBShlFzh4JOs7dxShx6ksqYURovZs1aZ3+/ZmIaW+uQKDwrnuld8vDs10HtB1roHxCMoG1abAt963/PK04FWyzDPwlrNrr46n4wB71eMJrSNFPSe/D0WhkkpFe+55nclxpQrAS4k0xNk4fqPv8du8LODFaYLsqNVPymy0i/MNXzBO37fSo/1BX1lvzks4fak0o/7t2sv62wLAaOzm27LNSy6oMR5ffwDPdH7qvNLPjRhAZHD/JH2DwxSgIyOhGp6uUP4jRMMb2mKKXGXHOGW1Yjc3ZALYZCdbqVv0E2+zsrsN9WcAiaT5Nj2W8LN83n3FlwfLls7zUgfhBRA5aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by DS0PR12MB7533.namprd12.prod.outlook.com (2603:10b6:8:132::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:58:37 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:58:37 +0000
Message-ID: <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Date: Mon, 7 Dec 2026 11:58:35 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
 <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0381.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::26) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|DS0PR12MB7533:EE_
X-MS-Office365-Filtering-Correlation-Id: 1482f2e3-4847-4a25-e3ca-08df549c7b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	m4lhgEQu1OW8lMalXnl0LT9O0kL6ekswrE/oB1qYvpfBb3kjZ/nsmg1ctXSeaWBTDud4GUz7vLqux/8BSyeXKPMHyZ5PZh3xewYEqIxIqy4AbVHW3X31ddM8uEbdGc6fqGbPAXDKGIULsoK3Ojj4yYQ3kVP/0T+HeDvqCCxbXn1+tpj9juheP0AZn8HqKUtCg2a51hiwCE54fRKfmkNsJsI2ZZ74pnIY56FsoSo5dw6Oap6lSW5k0ASm8AwVmB3sB2xAvZYQZQKGciK20E133aVqmolvYwsUD/Q0XEl8FYrbyDxSxhflEOOA3113wo69UK6zKNH/H9fP+o6k96y9ODQwQtNI5pdxHzjH9JZU2SphxQs3ynkIZwwSPt+/WFj3JsG4dSvgnoMDj/Z4w4LXjQ8/q+tpDp33f7Sf1YJ94UlnFiaV5/P2U4H/WF+H9Sdd6i/QAPKxVp5yVlIDrzFAu+HwW8wj/hfq8yegfU10GHGrOYRg/F/h8LpqF+w69LtB/JqVl59ewHHbC91kt+mGnHdk9TjsF7XKKOLP9S0RL5VIqmhSShY5XMbQ7NGyPLpClJk6j/Y1NzJcrqCBqcfpQG7HxOi7btfWfAaRqvhcTAuOQ8JLx8vENefaBFsHCVrmHgctQ7oNIxNsVuKpHKl9TVcAaAr/BwpVcxqvs5+Weo8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2ZtcHlLdXYrc3hVWm1XSXA4aVNLOVJRaXB2R0tCU05TZDZuZmdFSVVSczZK?=
 =?utf-8?B?b0tnQkJCdDJuL0FxMklsWmZET2FTb2xqT2IwVjgzWWVZTHpEYU56cXlEOHlh?=
 =?utf-8?B?QVFLaURXUFY3bjRXR3EzblRaaWZONTBLcWF4K1l1enFiVlpIK3N6WjUvQUUz?=
 =?utf-8?B?eDlYRzYrQlVVNjFsbDhqMXAvYU0zRHRqR0xOTUlONXZTUGJlaXEvS0xFaWJr?=
 =?utf-8?B?NDQ0Z1hsSmNDeVNxaERTNCsxbFArRENLeUpTeVVMdnU1L0hZOTQ2aVlzQ3BD?=
 =?utf-8?B?d1VzM1VIVDRGcnZvUy9laExUN29sK0FHdlRwTHZQY1BVMmlKaDQwQTV3UktW?=
 =?utf-8?B?eUtHL01ZN2RRMmFNRnBINlRMY0FCOWJueHBQTXRkditteGdpQjRIaHpRWXRq?=
 =?utf-8?B?SzdPaUN2RXpBdmRXU0s5b1ZxR1loL3lLdTBIclpFY1UxV1JacEFOTTIrM0Vp?=
 =?utf-8?B?SCs0c0VUMjI5bUFUajlxN012UjVkYmt4eExJRlRkd3hhMVRrd2x0SC9xWnA4?=
 =?utf-8?B?WEZBYURaUk5pWXZQeklRRFdrK2R1eDQxRmsvTytFR3J0N2UvSXhod1czWWs5?=
 =?utf-8?B?VnhSRVREZ3ZZV29aeEk0Wkc3c0paK2lJZ3F1Uy9zcTRnNWVmbC9lOVdKckkx?=
 =?utf-8?B?aTc3OEoxSTRrZm04QVlha2RFRmxsS3ZTam9YK1Y4bHBCQ2NxRTZ2VG5WemtP?=
 =?utf-8?B?N0VwN0U4M2h3emI5b0JTalJ5YjRxa001dHZoWjFha0pxWkdrNFNENU1lcWZC?=
 =?utf-8?B?TGdUaVp2NG5SVnNWRmI2clJpdGVZbldGVDhtRWoycHBlMC93S1N6QTZMRnRi?=
 =?utf-8?B?Mk1WQlVtZDdJY1d6TnhldXViOTVyS1p0dElwZ1lYcERSTU1oZmpkNXZ2TGd3?=
 =?utf-8?B?T3ZqblZjVGs2OVVwckpSbzNLS1hybTlkaS9CUXJZbGUyMWl5aEdkVGlackM1?=
 =?utf-8?B?aW5QdEZZdGJFU2V6TFkrZW1GY1VwRGVNelZLOTBjK3Ard1hFSHZHamkwdEJS?=
 =?utf-8?B?M2hpYW5KK2oyME1FcHJSQnRqYzBJSFR3Qit2REhnNXptUFB1dkRmWFNUSWxi?=
 =?utf-8?B?NU1nSWtmRERGUzdUdkVjdFZ6c0NOQ0c1SjVPclQ0ZVBlSS9neTRQNHU0SEFE?=
 =?utf-8?B?TUprUElaZUtqd2NQZ3hkUHZZVE5LeGxxRWY0bWtWaWNQdXVrVU1na3FIWVNO?=
 =?utf-8?B?VmIvL1hBNy9YOFh2T2dJR3IvV2lJQ2pVcDFFV0V3eEhBN0ppOTJhRmdTWXhz?=
 =?utf-8?B?VHZNWHZkaE5HMzV4Z1Z6aGtQK20wMFpFOWhvZ0VCNXpwU3FPUkFoMFg1cDJ6?=
 =?utf-8?B?VWlDT0Nvemp4ay80MEt4d3B4YmRqZk4zUmk4dmxGUXNRWWU1dDU1L2Q1a2U2?=
 =?utf-8?B?RWprWEdnRk1XNldzN0FKcUgxM1JyeXBEYW1tRzVXZzhqdnpsbkxJWklHV0lL?=
 =?utf-8?B?OWVicFlxWG5jR1VLWUNyNi95aTBNUW5KajdPSEd0Z0Nsd2dYLzRuSG1MT2NF?=
 =?utf-8?B?Rm0vODNwR2FHN0llL3VQNHdicXJ5WlZYZFg1OGNPaXFsOERVTUpROHN2YVdj?=
 =?utf-8?B?QVdtdmNtKzBKNHN4SnlLeC9jSVZ3bS9QaUlqR05nN29mTERyWHRtbkx0S3N5?=
 =?utf-8?B?NmpZVityOU5JdXdnVWU4czc2emxyYVhaMUw4WUpGTzUvV1dkMEVWTWRBRTdr?=
 =?utf-8?B?eVl5VmtlaEd4TzRSNXRIRTJaa0tjd3JWcW5KYktObW5xRUprQUFjNTVrSVV6?=
 =?utf-8?B?ZllmOTZ3RDRWMGxzSXQ4cnpKeThEMGVvMDhEQkVOQUtxajBvWTVnNStGRFRz?=
 =?utf-8?B?bXpUc1MrY3o4WTR5ZDlmdlVNZHlMMkNkYzRjRjFVWkZtWkYrTG9WQUtMOC9V?=
 =?utf-8?B?aHdIdXFZdjZnQnk3SWt2QVFDbHpDbHUzdWxoWUZsRE5lZEhhMVIrWStMeldY?=
 =?utf-8?B?U3RKSlZIajZEdDBHWGlIMlRwaWxlczM5WTM0QjRCSmsxWlo1S2VaK2JMRFp4?=
 =?utf-8?B?U29QRDFsL0JzUXpYdmNZVGlzQkE4UmFpRUVLOWJGQ2NscGhqMjVCTVFJdDFY?=
 =?utf-8?B?alRBNlhzRXF5c0MrRUx3ei9hN2xRaWlSQXI5TEtZd2NINUhrNjBJdUFldDRj?=
 =?utf-8?B?bkJEK3pFb1l2WktpN0MyeTYxdjROT3pPQkE3ZGtSeTg0SFJBalRiQ1BTelBX?=
 =?utf-8?B?REhDV0d1aXlIZ2RUajh2VEl1WFROQTgyNGZUeHZoTjdHZVEvNXR6MGZvU1Ew?=
 =?utf-8?B?WXVMRjlKYlcxR2l3L3FvNVlGOUZOOFRQOTg4ZmxDQmVLc0lNbXQwd2Q1WmNq?=
 =?utf-8?B?MmJGQkdybCtzd3dJUDEyVmlUQWl5c0FQNE5LQjhYMURoRnJ6NG1KQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1482f2e3-4847-4a25-e3ca-08df549c7b35
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:58:36.9911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: itYcm2pcn8CWpvasKlOB7hjVnfTQn9F5s1PfAIREF4P7L9NVqdw59ZPApd1yeAJ6QQQU3sYzgov5Qq0TGrXb7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7533

Hi, Ben,

On 12/7/26 09:06, Ben Horgan wrote:
> Hi Fenghua,
> 
> On 07/12/2026 15:56, Fenghua Yu wrote:
>> The per-CPU default PARTID/PMG survives CPU offline, and
>> mpam_thread_switch() installs it for a default-group task. resctrl puts
>> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
>> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
>> limit comes back in the default group still applying the old group's
>> PARTID. A default-group task on it stays throttled until the CPU is
>> explicitly reassigned.
> 
> Oops
> 
>>
>> Reset the CPU to the default group's closid/rmid from the arch online
>> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
>> in resctrl_arch_online_cpu().
>>
>> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
>> ---
>>   drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>>   1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>> index 5468367776e2..63d3846b4e3a 100644
>> --- a/drivers/resctrl/mpam_resctrl.c
>> +++ b/drivers/resctrl/mpam_resctrl.c
>> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>>   		}
>>   	}
>>   
>> +	/*
>> +	 * The per-CPU default PARTID/PMG outlives CPU offline and is what
>> +	 * mpam_thread_switch() installs for a default-group task. resctrl
>> +	 * puts an onlined CPU in the default group, so give the CPU the
>> +	 * default group's values too. Otherwise it keeps the policy of the
>> +	 * group it was in when it went offline.
>> +	 */
>> +	resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
>> +						 RESCTRL_RESERVED_RMID);
> 
> Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
> specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
> concern that should be managed from resctrl. How about calling
> resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
> handling in x86?
> 
My previous patch is like what you are suggesting. Only concern was this 
way will change both x86 and generic resctrl. The current patch is much 
smaller.

I will change to the previous patch based on your suggestion.

Another thing is: do we need to add Fixes tag and back port this patch 
to stable? If yes, is this the fixed commit in 7.1?
9d2e1a99fae58ce992f147bdf83b5d9089f70b27    arm_mpam: resctrl: Add 
plumbing against arm64 task and cpu hooks

Thanks.

-Fenghua
