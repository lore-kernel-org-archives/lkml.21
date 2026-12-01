Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137539;
	b=iR0EAGnHGa6HxTqzrezxigWSae3qAG0P7Dn9yO43PsFnfLvDQMl+bdUJdonlJgMkUv8v
	 NPenPVrw4n5eMI5Wt+WL4hr2Nl6bGdc4IZqxLHhO/8u+JlsS6QZjVo+9MzElwhU/xn+94
	 sGKyKK1+KTwfmWD93Z4VuQU9pd/EHSOKo8/tmbSZhMUoGxRPLACAz1WbNMnI0qkV61MrL
	 8hGGtiwKlu20cqTUZShkf3ayJG+578lQ9vQ0l/1cKnE2Ly9e/k1PUi/tHsR23JzN9ySsz
	 fvkr9h53HBK96qI95Y5c/ViwBgkQCnW4ZT3jiXoZ4LgaAQtTBJOApuCsOiV7f5RNmpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=9wXzAJ+ZIZ5Ek2MxTp1futumRqvC5PUosZ3zvQ7j5hs=;
	b=Cc1Hvt6O7JtjYnOpSF1yuK8VdQuaE5wB0Rk32QYTITXFV3Fyc7fNL8tt29br5kIJS/Q8
	 x/OIzQ9blS1BONZEdaxYIsq8jzyXlNyxeku/977zp1U6/j5b8lsk97T/FlTgWCWKITvHs
	 rbgWerToQtqPw34OTpNS3sHbfscGAwJro3ONY5qGZbzAu8HDKvqOeY2ScX9Yir1OVM8WL
	 SgQFnf8OtunYX5yC3tW9Cc98ouEwPqHvWZFc7q/Q3C4//YN4iJwcyaS0gZagibB8gmajb
	 peUgyL7GilcPEdjUfARwEDoORbK+1VULd5GfCqw9HLoFw5rMecIoeASnAKYmghGE7vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ptSVbn3r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.15
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013015.outbound.protection.outlook.com [40.93.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7265606A31A;
	Tue,  1 Dec 2026 15:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7265606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ptSVbn3r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U1x4oYbY0YQXAUw6oob3DRPKx/y0qfocTPV8ImZ/xDzOYC3qhAcZu9x6scElykYZ96srO5aSM/IUvkf+q+C8JdQI7/kbhtfLqHFEczHu6ryfiSTXuTjgsUNmdwXruQGbRD4YP35HNBZX0NLOLLznl+4Jpr5LIOM9fDaQUHVDhmP3/iSsx/n0+eHMrCzZgjirFa9V8WTh//xwApR66S4GwKjqhQADUd1NkxtoBx1VYca1UZgdBHFod+IgzYXz2lQiwVKH3P7rSnrKjuY1yLFx6TQwaNFoKbFXjDRmUa7GsW4orxhvNjr2cMEzeJ0XT5kg3bBOj1aKKuJf0GZtHKnang==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9wXzAJ+ZIZ5Ek2MxTp1futumRqvC5PUosZ3zvQ7j5hs=;
 b=mLo5rU6lFl2j/1d9oFfK89HvosoqtWh9kK5KOwYhdk3XKXYF3JbeWZMvep+KWAaBft35SxiTBfr3LUdCYo0kW3myWs0C/EJIhXVtMiCbmhI+RHkRuCgEcI0TTkK6lrKaA8a2YsbQxOAU2ImsguRy9YONENBYbAzuPn4UDd2AFI05i9CTzJS4wP+I3OgvnwpYnO1b1lQRqzuAXUNTAvvsby45qq5Sh3ytfsd26NGvYTkbUykZfzzSsnvY693mO71/JeQ5zySyDnJoGDpSGfoVJB6U0UcMhfnPJj6s222ABhqamtRee2p17Uzt4BizefHleIbqtP1MG5oksoNO0byHiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9wXzAJ+ZIZ5Ek2MxTp1futumRqvC5PUosZ3zvQ7j5hs=;
 b=ptSVbn3rdVXXgetpfXI7OdX8FkMGgtPaEvr+VZyc+d1CPasgZF8jnyTx1m7dEgCyBw4OXgUNDEiUC95Pe6RAinGK1JyV30ImsM8988kfbabtaTz2EILJlmgy1l3bwq90GQ/dT7ebSvrsPz8n4wPsADfR8e19vpgCTKmol0hMMrs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by MW4PR12MB6997.namprd12.prod.outlook.com (2603:10b6:303:20a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:05:34 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:05:33 +0000
Message-ID: <f19e20ad-8726-438d-b087-0f7f04aa5076@amd.com>
Date: Tue, 1 Dec 2026 09:05:31 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: amd-debugging: update amd-debug-tools URL
Content-Language: en-US
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261118-superm1-amd-debug-tools-url-v1-1-102516e88a0a@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261118-superm1-amd-debug-tools-url-v1-1-102516e88a0a@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM6PR18CA0008.namprd18.prod.outlook.com
 (2603:10b6:5:15b::40) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|MW4PR12MB6997:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e1be02f-43a4-4f82-dfef-08df4fbc8c45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|56012099006|10067099003|261026140227099003|261026121527099003|261026130827099003|261022075727099003|261026135527099003|261022115727099003|261028144727099003|261021135927099003|261021123027099003|261021130227099003|261102123227099003|261021121427099003|261022105027099003|261021133027099003|261022113327099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	TFU65H61MzsoO1uRG2CcFagYpL6X37AWwzXbc83RttvKpkHQoYT7kaADWY7xU2uzyEhCqwlxqSMuOlnSSxbtKIU29pgNIhXD1WYAUBGUGsKNTxKxDnwfKbghD9jmAzNYE7gbf/E1UN3THtMr61B+Cp/w4JobrIYrYIk7QIDO6zmg4rxABFY6v/I0foQHnXUeA3714xZ/KQsLo4tcVRwpOGTCY0a+bg4TY+FfWrsuMRlPVxJFZBu5EGy0UGzrsync3GaGLqRIuXndrXz6z/x6yB+92UXZ+fCgyGyMdHB6/Zh7BKFLyNgShhqhlbJao0+p51iLVvD1Ox+Zn754gswpBTPG5CqY4qn1EIL4DGh5sYiVnau4jXliWdV60/Rfrk/xjxuLz0U/7vnn82nATvSj+gy8m366dVDuvqRSPWskpCahpDmzd0xni590GhkXckVBHwARKJDishTfQBubwhaGD0J/anxqY3MfWegAgiXQP4s65GLrbc7xbjynPj0dp49YgewPuhfZ5Zdb2av8aexbyZ11prgpyIdPpSM3hwMfXulqnLvXDT9A9HT+XGJ9S3VxI5d5+Sgl87uQK4bUOUN2oqW7QnoZ0O2T2pyPyYLo9e/ny/htsSDoOWGOOp8daIt7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261026130827099003)(261022075727099003)(261026135527099003)(261022115727099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021130227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021133027099003)(261022113327099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZlFUV0lYcU01Z0Z2b3g4WW5mc0tXR1F5emMxL2dxcWxLcDlJRWNnWkRKdWdw?=
 =?utf-8?B?RmMvenpXcGlLbStNMC9FYUNPRXBsekoyVzZFNHFNZy9kdmZ0TDczMzZrVlVO?=
 =?utf-8?B?MzRiaUQ5My9DMHRXQTVZVTJ2ZTgwREl6WVNTRzVTRm8wWEl3LzJiTkVHa2th?=
 =?utf-8?B?STYvUy9uM2lHMSt0NEY3M2ZQV1NWS2dJWkFTeXlldW5DQnRuQmpkZEJTOWNw?=
 =?utf-8?B?R05XUVVhR2xHM0p5elQzOWV6YVd0RElNdGJhbGJnNHJiU1pNRTUrMkJ0MG54?=
 =?utf-8?B?cWJhRTEyMEsvM1NjVW0rbGh4MGo4aG5UckFJeGk5SGVDcXFYbFJmNWtjRVd0?=
 =?utf-8?B?ZDFSeFBCSU9vYzk0Y3pwSk4xa1p3dXFLZE9aQ2RJemxkOEgrTVJ3SmZKVThN?=
 =?utf-8?B?bE1rWHFUWUpHeTRPSXRrc0x0YTRyTTJjcnpEdnVKalZSbnREZUdRdDRWVVFl?=
 =?utf-8?B?QnRwVDdMTElGVEg0cEVpcGxmRFcvekhaekNLWU9vcHFyeTJIZk9CZXFpdk5T?=
 =?utf-8?B?Nk90QTJtenZFdjhWR3E1aEEzamtvQUt6dFhiODRVejk0YVg4R2RYMTNRYkk1?=
 =?utf-8?B?ZDZNVWQxU1hHbXU3NEhjcnlFdGZEK0dKbW1UNjQzWFNqWjUyRHhZNlZCdHE5?=
 =?utf-8?B?TnMydjI2ak0zS0d5dE9oYWM4NDNXM3RzYVpmZDBMb3Vsc2EzRnVWaWJIcmZ3?=
 =?utf-8?B?VHBmOEloVWJHczgvU09Sc0F2N25xTjdQYmczV3dtT2ZNMkk2S2JybVN6R0pa?=
 =?utf-8?B?cmVGVTA1eDB5ekFqLytuUS91V0lMVzFyREQzYnpuU0ZqcDZHbXpuVkNjV1po?=
 =?utf-8?B?ajJYRnBRc1NjRC8vbkVBbTFNbXlPS1JsUDN5N2JYK1J0MGdMMTJwUnN5NVJG?=
 =?utf-8?B?RDB1d21PNlJocFFTV0NrN25PazZOS2lKYXRwTGZPREloMGwvVFJYZjFXVnJx?=
 =?utf-8?B?Vld4ejMyYWlyZHZyVHRtS1EycWNYTkU3RStIQWtaei9VOGVMdTF0VHhKSmFw?=
 =?utf-8?B?MUVKd09uQXB4MDZCRGlUZGJBRlVnYlFuNmdBUjdWNGd2TW81OWw3TVRTV1Ir?=
 =?utf-8?B?b3FTSVJiMDFsaXM1TzEzSFplRjlyTlJ1UStWakJoRmUrM0lFNnZKMjhvUXJW?=
 =?utf-8?B?Sm9aK2V2TDBNUUZqY25MMFU2SHpka3RSY0JpUGJaTE55bmRRa05KOVhRbm9X?=
 =?utf-8?B?V1ZaTUVOYm42NU1SeitQbzF5dXRGcUR5anRUYmtRbTNZMjBZTkl1U1Y0SStY?=
 =?utf-8?B?ZGsyM0V3ZzJEMjBrNTFmOGtHbW9ySEZEYjBMb3NGMnVxd1N1ZS9xc3ppMHR1?=
 =?utf-8?B?RUVqTS9JeGxxZE5rajNzUlk1b0VaaHh3SFhGeDhFc2dmbGtmeEtGRG53Z2FG?=
 =?utf-8?B?a0ZWWmhSVkd2UzNkU0s5RGJhMUV1blJBNG5nZ3R5Z25TbjVTeDVMcEs1Y1k1?=
 =?utf-8?B?US83U3BkTmgwKytwZDkxNk9sVUNaaG1uSFNIcW9TTG1idlJNQTdncGp5ekxj?=
 =?utf-8?B?QmFXZkFuTTJFaVRxTWxDL01namlTZzFhMzU2R2NPaG0xSUliUVVoSWdzRjRU?=
 =?utf-8?B?SUpDQTRJOUR0TVdPRzd4SGZTM210RnFFRXlRNWlReEdJR2RTWXF5eGgxOHVj?=
 =?utf-8?B?MDNrUXkwdkNXMEpsUVN2K21EU3NSRVBVTjJINkdDN3NXbEVPOGlQMS9uZXJj?=
 =?utf-8?B?dzVqSm94dkR2TWs1cVpDNnQyQUQxQzVkMFpTbUV3QnV1UHoxNzZ4MTZWMzA4?=
 =?utf-8?B?VnhiOUlkMjZIS0p0cWRJSUExa1JLMW53SXpVQTFsSVoxV1FaTElnY3A5TWpr?=
 =?utf-8?B?TmVUd2lGd2VrRG1YQ2tsOFdTckc2R2U0Q0MrOWc3a0ZpRjZyZ3daakVoMlVU?=
 =?utf-8?B?aDBJOGlMdkhvWlNmVUdZSW9aSGpIOU5xRGNVUGp0SzhYYWdGRTEzM3FhNEI5?=
 =?utf-8?B?cjBodEdzTGZobGNUdzkxK3NEVHVzLzZUMy9hclFFcG5UUEI2Yi95a2lQTTBT?=
 =?utf-8?B?bTBES3dWZHdPWVppOWZXRmtwYWpIMHBUNHNSM0pGVUY0QVlwUkFYYmt0Tm9M?=
 =?utf-8?B?eklvbHpFUzloUC80MGpjT2dwbUcyZ3poWjFqanZrSnRVWWoxRTJ5eHU0bDdD?=
 =?utf-8?B?RjdXZ1Zka1VBMzAzMDhGdTJQUVljZUI2SXdiZ3F5Y2JJWi8wREN0N1I2Ynor?=
 =?utf-8?B?b1pZM3BqLzA2RTdMdzJHV3RZaHdqaHdnQzNIZ29rcG8wdy9oVC9LL3RvTk5C?=
 =?utf-8?B?aFlzbDNESnQrVXBpUWdFT20rNnA3THZ3bGg2aEJxWmFYL2szRFA1MU9icENy?=
 =?utf-8?B?NWZCNVBVbWVzNXRCOWlmQVJmM1FyNjFFek5QMDA2TzVQSmNpTlNLUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e1be02f-43a4-4f82-dfef-08df4fbc8c45
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:05:33.7888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EKNtzPI0RE6rcjt29CbxnhfTRs/OlsYhCB1XQcLY85Nh3j3q4sCWlMhCnRmkrPwz1PDaefQMJ41oJ5kC+cYuLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6997



On 11/18/26 12:16, Mario Limonciello wrote:
> The amd-debug-tools project has moved development from git.kernel.org
> to GitHub so that it can take advantage of forge flows that don't
> exist at git.kernel.org.
> 
> * pull requests
> * CI
> * automated PyPi releases
> 
> Update the link in the s2idle debugging tool section to point at the new
> location.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
>   Documentation/arch/x86/amd-debugging.rst | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/arch/x86/amd-debugging.rst b/Documentation/arch/x86/amd-debugging.rst
> index 3176a1240feeb..f5f1e02131882 100644
> --- a/Documentation/arch/x86/amd-debugging.rst
> +++ b/Documentation/arch/x86/amd-debugging.rst
> @@ -42,7 +42,7 @@ s2idle debugging tool
>   
>   As there are a lot of places that problems can occur, a debugging tool has been
>   created at
> -`amd-debug-tools <https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/about/>`_
> +`amd-debug-tools <https://github.com/rocm/amd-debug-tools>`_
>   that can help test for common problems and offer suggestions.
>   
>   If you have an s2idle issue, it's best to start with this and follow instructions
> 
> ---
> base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
> change-id: 20261118-superm1-amd-debug-tools-url-0ce547e55d40
> 
> Best regards,
> --
> Mario Limonciello <mario.limonciello@amd.com>

Ping?  This should be a trivial patch, can someone pick it up?
