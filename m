Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797631392;
	b=qJ1+8YMH8io7BW6fhrBmQctAl2SCPsYQINjbSfnDJfFoFZ3e7/X24s7YIsIrRdDkEsSU
	 YjxjVYV+FEEkRrz6F1ObQkE1Dj4BlqjdRV7MLFKNZGf/r9m3R5hjLlb8sEFJ7afSRp7fa
	 mZfvCBbJ0TLIGMHGlZDkxD5yZ2LIf0KxyAVJGu5ZzrMjZTKU3/TuEFVTAiTNIz/nfw7HG
	 3YraUG0oZkYHrV6NK4hNS/bBdSscLX2xVxT6ddj31Ek43animHqIJBo3khKrzW88ZlTwJ
	 GGLhmcWiVUaebMRfQYe944+tsadG6yGGnj37UH0X0yN6uEGkanagzPoewkDMFCON5Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
	b=dkiUw+7+dQGORvrCEbewy+pzJwrrOZZApxVwiZvfIjCD4rurNfxsFkz5SRukCg9ko+zI
	 yuQXFSsnuerrQ1PtS91mCQJSjlWRRUXuKsN3q6Vk2IU3aWdXCmOcyECIfPRjKyzd4XOUI
	 8m2TEpvZBvdpOnTR/t6AOUOUAo6yt3eB6bGgE/KRwF6WlBrCKIl4TIUNkk2YX7qPh+pjG
	 WHpArQcw+0/6DIQIOi16nYldKacvIFSiQxXivCNp53KRX0iVvvNqGGCw3ke40XDhGGudY
	 ssxPawfMhUqx6kbyQAM+51Ihsk6eH3DnFVDp1Rq74lSVNNbOzmu7qkAPTzYhFnKDAPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IigRpEcV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE49D606A32D;
	Fri, 18 Dec 2026 22:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE49D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IigRpEcV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797631391; x=1829167391;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
  b=IigRpEcVgbsOQKj5RJOHho3C9X4/PlI71P4Fr/IrcEHoOvoEyZtlRJ5X
   zn11DWTYc2PoqGq1C39OL6RbdCx7QJo/6iM2X0ph/x8cBd+EO/OBqz9pJ
   qYVh1sNlJpy095A+B0TR1jWUWTHvvx/v4BO7XRklnaw9bX8RmuJILTX6p
   5wTKmmbva6SU9XBmllKJoLpf5wN07qnafj/s+IazEUEuOytEYiGi/hl/g
   JT8kZkiZyUaCB72lzkDUGqxe7ZRRW3/ElSVqDavcsS1BZN9FAuggV+4+L
   jeOf5gaFP9vneqrOkwFvs6tRaKJVfmn9VSk48QtcrwH5Y5VMAWc6jHDwZ
   A==;
X-CSE-ConnectionGUID: o4OXqY+gTLKRvBnHs6TBgA==
X-CSE-MsgGUID: Gr0Ymr4fSsqPlMdvABFYzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6810556"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6810556"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:03:10 -0800
X-CSE-ConnectionGUID: 8GVNHpsiSmGHPi7hrU7D6w==
X-CSE-MsgGUID: ihVhZ6RhR4+Dz0EaUlag3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19840028"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:03:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:03:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:03:09 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:03:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qFTQvlQobGAemOHcPjp8pvirNl0PeXlUt5qxVp7Jzu2p/m8gj9W7Ems5vHm75RyVqAYs4kWNUdkDVuCd3y5oOF7P1zuUk2xkHzmEOdqlP3dSpEtFtgBW148gvPU2QY9VUtDd14rGCN+mhU/JdtoP8oPRLZrYt9AI+7jtDqUi3jBYo2Jk8oU3ABEytmTKMv0yIWdRpgYKMfv3TbTPadLOpIfvktQwl8OEHh4RKGvNPUUoZ2ggEbuUPhCq4K8MqtJLbq9LPcnnlSsO9ctUUkc5VcpzYo5Kqd/Rz5+gnujNskKT66psN1WYtWFWzhgGZKvKB9iNzdystX49yF6yNSm0gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yZMXZwnRWb1jYuiZY3Av071fVEy1eJNB+i+GRPQDuaU=;
 b=DYgELYlcwhMZLObL5AclwvykMWeHB/lO5Avc3uPxXI6PUt79KiwJBZ94avcKP2EUhAePJu9zwoOSTPBVLMba+M/AyR2B80bP3BdLxYkxEEJkVJpKx3uZyOYNDiT1q8sjgbn8lDm8rVVTXnu55pWFuUHYyCyrvTMpSthuMJldA9rRDEMiiLXv5Y5Nz1amRkZNwWO2/egzSdosOMetQDde3FI4Vsvy/SOTL/5ozj2XQ4f34TIuhpOUXtTR0tex04djcE9BwlbCUVJUpjPM09KjsXajJHFJdymtOFYz2pOT7EsQP+JoSrVIJQm+y0C/XKwcdQ3bxqxugf5FV0vbS3R97g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by CH9PR11MB9903.namprd11.prod.outlook.com (2603:10b6:610:341::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 22:03:01 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:03:01 +0000
Message-ID: <8d066969-599b-4ede-b195-0615b833691d@intel.com>
Date: Fri, 18 Dec 2026 14:02:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Jakub Kicinski <kuba@kernel.org>
CC: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
 <20261218114849.7e7887f8@kernel.org>
 <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
 <20261218131717.198a0fe3@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261218131717.198a0fe3@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0372.namprd04.prod.outlook.com
 (2603:10b6:303:81::17) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|CH9PR11MB9903:EE_
X-MS-Office365-Filtering-Correlation-Id: 650df769-4040-475d-28c4-08df5d52aec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|10067099003|261026121527099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: M7tzG8Jakdn5nP6xPO1/uarn+x/1lY7n/IuH93zanOstZIdPre/rF1l5/BgekVPURzztJZg7M1GDe5TRRx73DZco4+30VZ7hsrKNO5QfytKJ0kUnksQ7cLzPbvQEZ0tcCn5v51MVBZkOna3p9qUHVPO598cFfIG2LsrOHwNi6PnaRi8JBJRNka49E4RsGPUBat2qjJ5G4lM3i/HvsOsu2xTS7PJ/epmy3jz0Gl0zITNCBhiggTHo2FAGidLKC3n4igJcR2YU/pqUfxyxzqURPDteMGqS72sBK+oUX4WfbFISdrsKa4ncJTGX++iGSO/rLZvSTCpS4qAzJQfUiPk7wVBW6DGrR4G6EPnPTHtLVCj7MgDXzUSIM5g0TVH6KAwNhTvd4jIleuoQwCPJx2guKMJcF7Y5ep7iJ6rdKjw0ZDJmfFmampbfif3cjWCalBoNWnqYcBryn+mpRyyoDcO85ST0RHfvp9mw5TZpoOJaDdJJeStn9TZ9TcJ8CBU2CnrwVZF3mcih96NLEgj3fKm09ek64dgPIQP02V73y+wb/pXlXNDQypNEla0jQssvF7HQ1giumqvA3prZ9CdKxIgxqE2mpK2Mh6+G+AyX3YS5jVs2eZuYC39O/Lym7h9woV/R2Y9AltQK9Ujz8pOaY8ubif4Dog8r/U4Zwrc9zRxdOQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VllybDliWVhQMjhlc0d6OE9DM1E5a0RrRHpjSkdEd1B4eDhwaGdMUytWNnF2?=
 =?utf-8?B?dkhGcGpYMm4zZHppank1cXJCRC9WL01oRHN0eGd5b0hHOW9GTjJOVlI2bVFq?=
 =?utf-8?B?TXF0aEtQMlZ4emxaMXo0MHdrVTBycC9RNURMa2d2QjlLSVkzcnM4aVc3blpP?=
 =?utf-8?B?eGp0RitBSTdKYWgzSVgwcmVrWGRhSjl2RWFFMlk3YTEvRnhzNlgyTGVWQTNO?=
 =?utf-8?B?MXB4aTk4aHFMS2E0NExNY0xXK0IreUpQWlQ4cTRNWjNCeFdSQlFRekJ2OU5Q?=
 =?utf-8?B?VHRGcGQ5NlVINjU5YXo0Y2c3aDJxQ3dyTlMxbWdwWGMrQ0wrN0xoSmhvVjBa?=
 =?utf-8?B?ejVoRXhubDNPdkI2ZmFaZi9aTnNsVVE5WDltcjVTVjUvWGQycHdVaWFKYmdO?=
 =?utf-8?B?QjFmMmtTUW44QjhvSWpMSndWbzl6a0FXVE1HMXJEZUUyVFEyS20zcjVPZEky?=
 =?utf-8?B?NmhMaXl3c3VUNEhMRkpvbFRYZVdndERsbHgzaWZneWM1NEVwYXJFUkt6VG81?=
 =?utf-8?B?d0ltaGc2R3N0VEFZSmUrdVZocFlURkpQU2Y0NnRoSitxWkttTktBcStMWEsv?=
 =?utf-8?B?TUJSNm1NRUgyTlR3VldUKzNYcGFYN3Z2YWNBUmlrdmtJNjJGOXM3N1hjYnNK?=
 =?utf-8?B?NnJnYWtwR0ZQYlA2dExHK0lvVW4rV1l0WGNxQ1Z2SnRRdG5xV2lmbmpQVXQv?=
 =?utf-8?B?UTNnS3NneTRMMjNiRjJvbE9GSlUzbDd4a0g5NitoVVkxTmhGSjZPaWFOaXBl?=
 =?utf-8?B?SVVCMG91UHp1VEpXalE3T2VjUGx2ZHZ5Qm5Id3ZsYVdQcm9SZURFTlppV3Z2?=
 =?utf-8?B?Qnd3QzNuYVlTZDZUelVSRUhYQ2thWGlybG5md0ZoN3RjM0RHOE43N2xycXRB?=
 =?utf-8?B?YnhHYmc3MFE0LzdSb0tNeWdXOTNQdkd6UmVRMWlvck1WeXBlYjhUc3d6ZmNq?=
 =?utf-8?B?OHNoWm9zaFJidWVGQkFWYUNhUm91cHUyajNXZG5DNFZtSWwrOXBHeHBrcFNn?=
 =?utf-8?B?ZTdGM2dvWDQxeHFsMkRQZW1oVDJlWlhQK3l2enJQajBCL1Frc2ZaODZ4endz?=
 =?utf-8?B?YUs2RUdSMmhXZUlLWFJRWmFaVUY2YXd6aVZLWUxoWlhENzJ6R3QvanNGSnRD?=
 =?utf-8?B?SGsrNGNvWGROZ2N6Zng4ZWdHdjBPSWZJV1FhQzNJemFvcVpOVEFpdXd0QUJh?=
 =?utf-8?B?SXhqUitUTnpiWFlmZjIzcTNmY2g3VTA0OHZCa3h3R1FYQjRBbTlZYlUyR3FZ?=
 =?utf-8?B?eU5NMTBDZEV1OEVaaUVTNTV3bDBRbkFLN01OZDN3bFZFK2M4ZHB5cjJaTGFq?=
 =?utf-8?B?TmhKemlkZWF6NlBNcDJKamRCV1JONXNaRlV5dm1aazJTQzE1WCs3T2xEUTNy?=
 =?utf-8?B?aWtmMlI0LzZCTkxFZXRzVUpFVkpqbWRoZnkxODJwaW1JWUhnZ29vbkRRRERX?=
 =?utf-8?B?Ly95MlBnTFBwVzFRbTZKdk1IMVp1TmxjL2JxLzN1QjZpMldET1crZ1FwMWVC?=
 =?utf-8?B?NS9IRVBRSWRtQlhTMmV2S0Zmb0pHMHMyTm92YVZKMTVWOVNxSXNiNEx2RXRP?=
 =?utf-8?B?Q0t2b05TSDRUMWR4d1J1KzcrT3k1Tk50RS9CRmYwbE1UK1lXblRXZ2FGdTY3?=
 =?utf-8?B?MDJEOFo3QmxUYVFidTJscG95S3EydUFqREZaVmdJVmdacDMzaFlhSmtlQ0h1?=
 =?utf-8?B?MUNEaVVzSzl4ckxXVHRUcFllT1Y5K2VrTGxSdmVkMm43QlRxang1VVdzWXNV?=
 =?utf-8?B?YWc1WTRrZ0R2RWlXTTBSWGYwT1JWb0lzSi9zNFlVZGdKa3gyd04vcG5xRG1P?=
 =?utf-8?B?SGlES0pwcmVTZFRmYmlOYitrVTVyTlFWNm1mb2V1dWhER0hRazhrUHlkQ2FU?=
 =?utf-8?B?RXV0b0tSV1drekVJSmVKb2NJanBxUWRuMzBjcmN4UDh5NEtES3lvUHdmZDIz?=
 =?utf-8?B?bktGYk5PMzlFcWcyeGFYSHlsb2l4R3djT0FQcjlzdzdkQis0dzliN3BSbHJm?=
 =?utf-8?B?RWgrTnVjOGRnYlpXbVJVRjlvSXJTeGF4dWVIOFJYVUJFcCs1YlJVM2I4SCsz?=
 =?utf-8?B?ZTlCaTN2ODZKQ1JPa3ZZRi83eW9RbzczZ2pIM3NGQTFCMXB3U0ZuUHZGR2dz?=
 =?utf-8?B?TFZNL2RwV2xTcDFlVE1nY1BrTWlaOUxsK0pCc3I4ZXlHNUJFN3JGR2phOVVo?=
 =?utf-8?B?eUpKQWxwTHZUZHNZdm40S2l3VHJLUzArUURSakM2T2hGdXBHZ0FXQXZDMnIy?=
 =?utf-8?B?Uk9ObzlyNTBBcXZ4T1A2NzBYQnU4ZDB1WmkxY2U2aTNFUXJJWS9RTFI2b3BQ?=
 =?utf-8?B?WXorM1UvZHo0VDFaSjRzQkJXaGs1b3pZK1Y1VFQ4Q2xHdTZob2NLZz09?=
X-Exchange-RoutingPolicyChecked: hxQJTIc4pxwBsJvjnj4yFHOFz9tJvACtw6AyJmVqZ+JimH/Vm13cGNhYx7yCAYTMLinUTBjT01bAOTyefcvnRsC/J/IADaiOBTjLnNqMRxGdBvYFOh4xuLFeRouZoRkE3SC8fD+ASpOpBVIeJmDv6GhhriYisgwWF+t6yEJhMha3CaqEmG2g86fGyudRv6Afc05zO0prIu+HKzoGRXuRD0yH9T9g54JFIcO4H5HDBMi6W21pHH7MVy622WEaWc0VGSDdRy5DpllC4P2+fwqpQuV5fsngqKDMRGhYD5ApMrcsMcOnxcPNFRnXiw3bFElCPlePFIibbd7hyRYsm1dqhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 650df769-4040-475d-28c4-08df5d52aec2
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:03:01.2988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /wZbVgGj0OTBLaANldbgDka6Hw3X1xityO57XojxBBzv9X+cTmwURjn1KNMCoDMY5Uvy3QZ46+Paj2vZYzB8FuLprVCIBXpArBDmrFGmJI0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9903
X-OriginatorOrg: intel.com



On 12/18/2026 1:17 PM, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 13:08:55 -0800 Tony Nguyen wrote:
>>> To be clear - I don't think we will directly take patches tagged
>>> with iwl-* Please take this one to your queue
>>
>> Would you be okay with us asking the submitters to resend acked patches
>> targeting net?
> 
> Yes, that should be fine.

Ok, thanks.

Alex, could you resend the iwl-net fixes that have received acks, 
targeting net instead?

Thanks,
Tony
