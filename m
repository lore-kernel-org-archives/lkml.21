Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532286;
	b=xTrVX5QV/vuQRlCQ0YVmKQbU9OT+c9BlJ4o5N2bFeyLImuVZTYTTCGGlyudnxnvYUBPb
	 w8IhjZEoYuK6EqxZrXQ6BebJlYCqqT0rXt9jPnabogRpa7tsmsBJC93fUXhca6+ixvi8l
	 0XJXnLMXSwDFyKxkKjo5EtApnr+F7zysFVyM+6tj0eUGfYGjO5m2+W6XfrOCHWZdBvsjZ
	 d3uKUzTEFvkD50yBWlHYLRhQw1uVxaol3KDORmHWDANgCuAkj21cPI30RxAn0dHOrPfdS
	 xTZuktok4Te1yw3NHcdTor0ba1FVVZZCGBEhcMfC9LA50Vt7lt0dB2HkWiej31HZL0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532286;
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
	bh=G8xVYSxF4UZq3PY78oG9FpqIykMYeDgtZ99i15ghUXA=;
	b=GfmsON/LFsO68yf9rIDaqODvW+Rd1L547C6ydr21ouiTr7A8z/euUmOHEzPomHclZRgx
	 06s2YRN9GJIBM8/hFiwSIXr06SoQsBpoOM+ncS5YB0cls9Pi+59lWXyoWFFubyTtVw+4a
	 Iffp+5a17bChvNxHuwf4BCfbOVNFLQTJ9HMmd4NBLU75ncdj4xC5BCKf+UQCMW0Jb2zVs
	 1mSd72iqqBcjqW2PUcLtLPtuflZxgezztFpXFRCVoWfdgUhjF1gxoJeTO22zkD6jNxqIx
	 qtuSAjgDMHWoucT2Pk0+3u0kiJ/feuV5MFq3jBc27KtymhY5AOigu83TGRtJHh9kWQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tLb6UUIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.42
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBB0606A31D;
	Thu, 17 Dec 2026 18:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tLb6UUIK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DyTuINq+9x2nycCq4usjaWOk6ynrJb/CIGyp+GnCYI+6Nzo5TCytMhHjtx00Wk0ECUc4QBXDHiTyqx2IDuulJbE8XvPmyj1iejvbU/DQj9dyCTQODFsaAK2EySOlK8qc26KA3+iyQlEVU9gaBuouVvqZtr52m3IQcgErHucK8c5j7tqjtU0uNZauNRKyuG3NUkc4KYB3eaVylsj0h2sIshtI/J6RR9c56FWyv5YdPcKn1kL0fBkmVIoGrzS91XxYDvgLp3BjcOeVJ17qMaO1q0p0GfASB544v4tXMatHCcUDUQkizs9ck43M3SGylOZbACkSSfL5QuvIBZkNlF4RAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G8xVYSxF4UZq3PY78oG9FpqIykMYeDgtZ99i15ghUXA=;
 b=zGSnIjr2lgcwcVuivXWMxaSPgXBBDoGBq+p5DhJ6EvLXblY02SeNlhVUpj5kSrTAbRadtAME2PZePtzijF2AdvzuYpxuYq5OFmzyOomlAhsS81aHry5s0dnFCmRmUQoloRKO8RkmzAI7s68yzKcaXYvO5TRAJn3xTmQQoFJsfaWDAqWpxIOVaIr1YJbD7KQRDVd/Yr8iVDIdfQD1tf2VuLdY0AxwBjQPBpcO8nd0wArB6VVXI0EX1CA5bnz+R5/Ezq+eWDoSx3/hb5tp77erpmmZb020PiJPKtn+xfVrVvQXxp1Hm6NeQD+7EJMFzCneQI9yb43dl18nHAMS7Wkt9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G8xVYSxF4UZq3PY78oG9FpqIykMYeDgtZ99i15ghUXA=;
 b=tLb6UUIKNyXXpMK/kAX/TZIKJ8+zwXS6UpLy93BGEXxs+nIfsPOErUlTpulWjmjD+ItoRDOu3eusIpfh0VO19+ivgPZqdcCTqsSMkEcyWALT4noGtLJIf/O6abqkuhUEMFUcQoWubhcCP29js2dRzLTf2MhsKS9/Ss9rZxexTcQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by CH3PR12MB9314.namprd12.prod.outlook.com (2603:10b6:610:1c5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 18:31:13 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 18:31:13 +0000
Message-ID: <b4eb1615-acd9-47a0-8916-75031916e404@amd.com>
Date: Fri, 18 Dec 2026 00:01:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 2/5] dt-bindings: net: xlnx,xxv-ethernet: Add
 Xilinx XXV 10G/25G Ethernet
To: Rob Herring <robh@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-3-suraj.gupta2@amd.com>
 <20261217142621.GA4026176-robh@kernel.org>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <20261217142621.GA4026176-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0297.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::12) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|CH3PR12MB9314:EE_
X-MS-Office365-Filtering-Correlation-Id: 5992085e-4992-4329-d198-08df5c6beda7
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ixALYIkKyFRqHX8XrRkwuphPmnrMjlcH5lIPD+Rws7N+eVmB3ReuzjLdHoUxfwj4sQdX4MwEcyweBTE+/bPzyrNXN8yVbjsMUhH9gSmw8vtcZTf4RL7EQZKEaex33UE8S+K3m7hDotYliQNj32hx8B8h0ninlud/D7hZws03bgNC4b8HbombUKiOMoTgMMnfcYBJuRHgIRAOcDo4hNW1pbYQ8ykNipxeUf8Yd9Jz4f2RAqasCp3y5oYBDkwEo493MLk1u7Fe+Yuaa1DhdZSRnjdDbgv1T+PMuq+Wj+LehdFfZPDdMHTZMm/MQReIEGEPKTk6DVbvSBHRNIp+d0sWGvWmcaK4JBrs7tYd6UL9vyj3JOQ4YLdeCYt8Fm4Q2sbti1iCre00+O2LMvZyciilqkez9ovsC8KewG/X68FA+YCUBpWP/l3AN4HT4ptWNW3IM8Vq6RbqYIU9j8fwitxef5dpDnzX/xf1NhvscdAGzVuQNCnfJWmVxbKG44f4B+LtRsJQlU/u3jO6mLvbljG1y57qhZ6vdQxXdqOZZyBWwA/OYqNejgebiIssKl7Vu3bBhtFa7BZLL0F7eW1bpr67zU+yRiGBhIz5Fo9eGMFhaI+hw5NpwIUnh4O91gVJJgIe
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aFdOalRpS2VaTnVXWFNHMW9VVFRvM3FndkpCNVFwdWxaRmFEcVpmd1RIWXJB?=
 =?utf-8?B?ZEh4RGw5NkxtanpvNjBxa3FzK1FBNkNKc2p0OWtHM1lyOXFOODYzS1M0L2pu?=
 =?utf-8?B?MERHRDNoUVVXd2xjR3I3ejYxL1dodnd5ODhhaFBHYk4xTUZTVzhhYVJUb2FK?=
 =?utf-8?B?dmJxdFdhS2pJelpVaVFSSFVkTGNBWGZZQVlvR0VCcUhycXJaVEhMZUcvMTdr?=
 =?utf-8?B?QUV6ejk1UUJHVTlxVllEM2hpU1ZiLzRZcmNMakxSRlcwNlE5Skk4RHZCRE4x?=
 =?utf-8?B?dnhDODZtcXVhR3g1dDFTSzc4M1U3a3hwb0Uxa1JHWmdia2xFMFNnSVY5T0Ft?=
 =?utf-8?B?eWhldjN2YzJZSGMxSVVMWFZpR1F3Vmtuek4rZTZjNkR0VE5yZkRXVStvbEZO?=
 =?utf-8?B?cFk1VjJ1c1Zibk9nQnh1OWxtL1JsTkhyUDJ3dTFDWmlLN2tiOE9BZGhwWTFN?=
 =?utf-8?B?Rml3TXRDSFRsTXBKdXVxSXpHZEVTV3lOdWdleFhXYWZRZjIycE1pTnV0VkZP?=
 =?utf-8?B?bnlHcFVmQWJPYkJoREJ4cXkzdXFEU0RhODdDeTdveldMQmY0LzgzS2ZQa3Fq?=
 =?utf-8?B?L25xc1U1My9UWUxIOURTTVdoLzlManNQYUhKekYxK0tSVHp4QXAvWHZJSlcw?=
 =?utf-8?B?dzl4NXU1WG83eCtDNmo0NVpSTWR0UUxCZUllWVJ3QmxMZ2o1dStjVWFnbll3?=
 =?utf-8?B?Mkh5NEdRWk9XUFJjSnRleTRhaXpQak14RjJKd1pZa0pJbGNXWEJvejVSbHN2?=
 =?utf-8?B?ZVdDOHdhUTNMN1RFc3l0TWU2ZWdob3AxK2hhMExZS2JkOXNxMUhRUFl2QU16?=
 =?utf-8?B?ejV0Zm52a2x4YjlpUExuQXFDN2RFOXdZTFV2NThabk9WR3ZXVTRVODRoejgw?=
 =?utf-8?B?T0lTYk1ZcVJ2K2J3YWNwYmYvbFIzVjJDZ0djQ093RVJmam8vQlN0UHg4UkY0?=
 =?utf-8?B?QWFVbG1NMU4wSUlNQWRNeHRXcGJzTXB2UHV5Q1czV0xxTFQrYUZ4MkhzelA2?=
 =?utf-8?B?alJ2Yy9vZ1BIK21pNXpOY0NsMVN0RGQ5Z2tlZWJRTC9IWDNWQXYxeXJIU2ZD?=
 =?utf-8?B?bmF6Z0RYNndvQzRodXRUVHFCVHRzMGpxYWN4djJlODhkUEN5QnVCMUFKUHh6?=
 =?utf-8?B?UWtQUE1BZ3c2VlhNTlRpaVhqUU9zeW5Cb0hTZGxJQVZYNWdKaENIMjV3ODRz?=
 =?utf-8?B?RFRNTzhWK1k4cDZYV2lsckNOSFQyaFRzdHU3aVN6V0JvQm96cXdkNzJoTmVt?=
 =?utf-8?B?cklPdFZHQTQzeitLWFljUWV0Rkh6em51YWprdkdKTXN3dk8rMzdyK01lQWNM?=
 =?utf-8?B?VjJrMk5pWXArOUdNNld0TmJZMGNHRFprQlFudy83UE02TGlncFVCNHJBamZs?=
 =?utf-8?B?dTNDdmpFTWwreGd5ZTRCQm1nNlV1dzVydkFibEltMU90QXdpaU13Mzl2SzFh?=
 =?utf-8?B?cXpodDRRN0tPY29tNXBaUzJFSVl2U1I3TVgrdzB2T0gxcWNZMksxeGdwYXJm?=
 =?utf-8?B?V1F6NmljcjN2TWpEN2dKTVVyVmgrNVRmVlFHOVlGbEMwNTdVb2pJRnFWY0Ni?=
 =?utf-8?B?ZVFnMlN0aFNYOVZxQ1kxdHFJMkh0N21jSXpwd2p4WWxVcUZEelFYOVUwOFNa?=
 =?utf-8?B?RXZMZHhBR1A1WE84OGRvZVczWmphUXRaT285amRlRG5NMXNtaFRaNkFHOHBG?=
 =?utf-8?B?T2hNcW1WUkdYd0pEdWlrUmFLbGFXZlN6WE4yVlVLd0V1STU1US9FcWhtcTVE?=
 =?utf-8?B?dFd4Um1Mek4yQ3F2RGg5Rm9QMW0zVGhGeVJGUkYyT1dHKytpUVVEZWJrUjQx?=
 =?utf-8?B?ZTg4L3FpMkUxSnN1SmRCSDZYSmxXZjE3RnFFRTB0RmFFdy9XNWJUUWg3Ull3?=
 =?utf-8?B?anFiSGZkRW51LzJ3cDc4VnlJK24yeE9MellGaFo3RnNVRDdMNGFXVEZuUGkw?=
 =?utf-8?B?YjBhbW5yYmZlREhQdURITUdnKzBrWEQ4RUlXQ1hmc21tRG1ycGE2bFJ2emkx?=
 =?utf-8?B?WEZRMVhNdjQ3OEwvSzV6YiswWmxLR2ZJei9CNzlHamtpN0k0Mk5qS3RSazl0?=
 =?utf-8?B?Y3dCeVNLdlhjdWJJamZDUktZMDdxVWtHNld4a05oRkF1MVNCYzN4WnJJaVBC?=
 =?utf-8?B?QWwxSDJKYzhlY0d2NXhzbU9zd3cySU5UQnlMWDVUcFNjTTRVblJ4YnY3RmZm?=
 =?utf-8?B?cWEzelJkelRBVUhZUnFPMGxHWDMySXlYTmloMW1Hc3NOcXJPcXNWdHljRWUv?=
 =?utf-8?B?cWxBRmtQcXRFSmw1UmgreU5iNFlVcmUvS1dHRHdFdnVseUtnOHdncmZ1akxx?=
 =?utf-8?B?b3NnV05JMnpqYURLVXczZ3M1ZE1jV3JQSUpmTUlmSlNmeUtmck5Ndz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5992085e-4992-4329-d198-08df5c6beda7
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:31:12.9765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HRjRm363SWaHpCQT46sVqDCBxnkdJBo0RKs6iAs/0AYyq5BsELt0OhxmxL5Md+cxKPyFQKHkrbdfNXJKrwMzZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9314



On 12/17/2026 7:56 PM, Rob Herring wrote:
> On Thu, Dec 17, 2026 at 12:51:11PM +0530, Suraj Gupta wrote:
>> The XXV Ethernet IP integrates a 10G/25G Ethernet MAC with an in-core
>> PCS/PMA driving a high-speed serial transceiver. Its data is moved by an
>> external AXI DMA or MCDMA controller referenced through dmas/dma-names.
>>
>> Add the "xlnx,xxv-ethernet-1.0" compatible with the 10gbase-r and
>> 25gbase-r phy-modes, the rx_core/drp/s_axi clocks and an optional "ref"
>> clock for the GT reference, for boards where Linux manages it.
>>
>> The statistics counters are an optional build option of the IP and,
>> unlike the 1G MAC, no register reports whether they are present, so add
>> "xlnx,has-statistics-counters". Require "xlnx,rxmem", which the driver
>> needs to bound the MTU.
>>
>> The subsystem has no MDIO bus and its PCS is in-core, so disallow
>> phy-handle (and its deprecated spellings), pcs-handle and fixed-link,
>> and constrain managed to in-band-status.
>>
>> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
>> ---
>>   .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++++++++++++++++
>>   MAINTAINERS                                   |   1 +
>>   2 files changed, 149 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
>> new file mode 100644
>> index 000000000000..0f969f480f63
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
>> @@ -0,0 +1,148 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/xlnx,xxv-ethernet.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Xilinx XXV 10G/25G Ethernet Subsystem
>> +
>> +maintainers:
>> +  - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
>> +  - Suraj Gupta <suraj.gupta2@amd.com>
>> +
>> +description:
>> +  The Xilinx XXV Ethernet Subsystem implements a 10G/25G Ethernet MAC with an
>> +  in-core PCS/PMA driving a high-speed serial transceiver. It supports the
>> +  10GBASE-R and 25GBASE-R line rates, with 25G operation following the 25G
>> +  Ethernet Consortium specification. Because the PCS/PMA is integrated into
>> +  the IP, the subsystem has no MDIO bus master and is not managed through an
>> +  external MDIO PHY; link state is read from the MAC's own status registers.
>> +  As there is no PHY to manage, the link is always managed in-band.
>> +  Any SFP module management (e.g. I2C) is handled by separate IP outside this
>> +  binding. Its payload is moved by an external AXI DMA (or multichannel DMA)
>> +  controller referenced through the "dmas" property.
>> +
>> +properties:
>> +  compatible:
>> +    const: xlnx,xxv-ethernet-1.0
> 
> Where does 1.0 come from?
> 
> Maybe I asked, but I'll keep asking if this patch doesn't answer the
> question.
> 

1.0 is the initial release of the IP (PG210 v1.0). Later releases are
identified at runtime from CONFIGURATION_REVISION_REG, which the driver
uses to gate the GT status register and STAT_RX_STATUS bit 0 added in
v3.2.
I answered this on v5 but did not put it in the commit message, will do.

Thanks!
Suraj

>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: MAC control and status register space.
>> +
>> +  clocks:
>> +    minItems: 3
>> +    items:
>> +      - description: RX AXI4-Stream clock.
>> +      - description: GT helper (dclk) stable clock.
>> +      - description: AXI4-Lite register clock.
>> +      - description: GT transceiver reference clock (refclk).
>> +
>> +  clock-names:
>> +    minItems: 3
>> +    items:
>> +      - const: rx_core
>> +      - const: drp
>> +      - const: s_axi
>> +      - const: ref
>> +
>> +  phy-mode:
>> +    enum:
>> +      - 10gbase-r
>> +      - 25gbase-r
>> +
>> +  # The subsystem has no MDIO bus master and its PCS is in-core, so neither
>> +  # an external PHY nor an external PCS can be attached. phy and phy-device
>> +  # are the deprecated spellings of phy-handle. The link state always comes
>> +  # from the in-core PCS, so a fixed link cannot be described either.
>> +  phy-handle: false
>> +  phy: false
>> +  phy-device: false
>> +  pcs-handle: false
>> +  fixed-link: false
>> +
>> +  managed:
>> +    const: in-band-status
>> +
>> +  xlnx,rxmem:
>> +    description:
>> +      Size in bytes of the Rx/Tx packet buffer memory built into the IP. It is
>> +      fixed by the hardware design and bounds the largest frame (jumbo MTU) the
>> +      device can accept.
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +
>> +  xlnx,has-statistics-counters:
>> +    description:
>> +      The statistics counters are an optional part of the IP, selected by the
>> +      "Include Statistics Counters" build option, and the subsystem does not
>> +      advertise whether they were included. Present when the design was built
>> +      with them, in which case the driver reports the MAC counters through
>> +      ethtool and ndo_get_stats64.
>> +    type: boolean
> 
> vendor properties go after common properties.
> 
>> +
>> +  dmas:
>> +    minItems: 2
>> +    maxItems: 32
>> +    description:
>> +      TX and RX DMA channel phandles, one per entry in "dma-names".
>> +
>> +  dma-names:
>> +    minItems: 2
>> +    maxItems: 32
>> +    items:
>> +      pattern: "^[tr]x_chan([0-9]|1[0-5])$"
>> +    allOf:
>> +      - contains:
>> +          const: tx_chan0
>> +      - contains:
>> +          const: rx_chan0
>> +    description:
>> +      Should be "tx_chan0", "tx_chan1" ... "tx_chan15" for DMA Tx channel and
>> +      "rx_chan0", "rx_chan1" ... "rx_chan15" for DMA Rx channel. The first
>> +      Tx/Rx channel pair ("tx_chan0" and "rx_chan0") is always required. There
>> +      is one name per entry in "dmas", in the same order.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - phy-mode
>> +  - xlnx,rxmem
>> +  - dmas
>> +  - dma-names
>> +
>> +allOf:
>> +  - $ref: /schemas/net/ethernet-controller.yaml#
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  # Single AXI DMA channel pair
>> +  - |
>> +    ethernet@80000000 {
>> +        compatible = "xlnx,xxv-ethernet-1.0";
>> +        reg = <0x80000000 0x10000>;
>> +        clock-names = "rx_core", "drp", "s_axi";
>> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
>> +        dma-names = "tx_chan0", "rx_chan0";
>> +        dmas = <&axi_dma 0>, <&axi_dma 1>;
>> +        phy-mode = "25gbase-r";
>> +        managed = "in-band-status";
>> +        xlnx,rxmem = <0x8000>;
>> +        xlnx,has-statistics-counters;
>> +    };
>> +  # Multichannel DMA (MCDMA) with multiple Tx/Rx channels
>> +  - |
>> +    ethernet@80010000 {
>> +        compatible = "xlnx,xxv-ethernet-1.0";
>> +        reg = <0x80010000 0x10000>;
>> +        clock-names = "rx_core", "drp", "s_axi";
>> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
>> +        dma-names = "tx_chan0", "tx_chan1", "rx_chan0", "rx_chan1";
>> +        dmas = <&axi_mcdma 0>, <&axi_mcdma 1>,
>> +               <&axi_mcdma 16>, <&axi_mcdma 17>;
>> +        phy-mode = "10gbase-r";
>> +        managed = "in-band-status";
>> +        xlnx,rxmem = <0x8000>;
>> +    };
> 
> One example is enough.
> 
> Rob

