Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129600;
	b=vNowQ/ccEAx3m2iFdXKAGrB91Bl99TyAM1d5v/DsIaRYqzhWs18Gi6Xa0sK4uvay6zjV
	 oc/7+QVV204o+pGIyR6iNZx/TBf2ykcdFMPoudeA6jAVek62jmA6KhhioJRclb1vUBCRY
	 uxXY0P4GMc83jxIvD+r0w3WsIK105cY1rNa4QPfH87T7I2lRha/u8m4dFBjj6i4b5+tgu
	 rWoFysfHLYCwzLijrsWzLLkYDq0532DO8QoA/uRAOs2YlY9Im77aEKDjHruyxlLPW3kZy
	 Kd9DRPOp6e1N36cR9wOhoSGxeoXfIyz4Rt5rsfVSCAybgefXs4baPyMG4n15VEa3XDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129600;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=qKnSFZpVR1AnRVx16srZHERqF9oMDFAbVcJs3tnhreo=;
	b=sBIhsQY+Jg5Ppv5iAM2KeTeWQ6ELFFaoe/mPYssGPY437rT1VSbRc+Sg6NFJbpI853o2
	 DeF/GhdSruDJ3i35hPQrsImXEm8kuqFgZ8LPLC2xbzNpRXQwnGGWbf1ieGB0kAV5+Rryj
	 B05TM7/myRE75FA7GkgqIzqaYDujDBll80EXBhCG8yf75GfMZDFx7CGQFcIBDegEh9+h9
	 kBn1uwFQxdwOgOEKxePRZT6RAorU+GR8WF7veg4H+J7eLkol2Ml4FECDPrYRQ0Z8hnhQY
	 SpMa6dvi2/3uVyRi0DdFzqjAqk25vyVciHnURRGTf6z8lXRMup8ymmdiSsrU0pHAYwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iP0q1M8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013016.outbound.protection.outlook.com [40.93.201.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23B8606A334;
	Tue,  1 Dec 2026 12:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iP0q1M8C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kvehQCtaFfWDs4QslqkWRRL4glcLb3RAkyZeIOQGTlctEc34Yv/yO1hiPI9hdcFOcv/lQcWRolVI7rdHhRfIKAaVytVvWHTe99OOUjShI2TS9OYoiC+tlZbRn1AxTn8eOBzskNFgGrj9bxOr/t51ZIrAbSqHq9x4M7VBSbL94DJlI98JhzQ0ftyFRdDiKNB1RJvlgMiVLLwaTme/iEb3LlSbtWxa3HN6tDxqKhC6JXenqTjJ0zKKdV+wHLm2t2J5ypVL7jEmLeiTWlM9Di7FMCSOtKtc8Nha/pm+fcCxlqxLS+/H04xNlaKkmB6EfitGDCatolSaV38I9ZSkEc4BsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qKnSFZpVR1AnRVx16srZHERqF9oMDFAbVcJs3tnhreo=;
 b=uMrY1gw22WpfoqNSxMFdoO4iw2BUXCP909lRLuA6hZCgNbXXG6Mk1CLBeqKyDUBnfFtrMb2I1pgmH1QrviiXjlVI90nl1EPO6b1Ga9mdC2kNruV85j1A42AMdf6Isyr5uPdxh8ZETc+AuDRiVGO++nWR0l+yfZ77DIVDKpKAxWPuPtFfSmUin53uOotrdfhFXbJwWGJpgrHdrggPBrXc1L5g6Sc/hhwfleKGYNCsGgRdSlBfKAzV8uyFmYPH3JWdna3Tfe12bisXof2l1P4KoUKkmmqWxdUuMnyih5AVGQzryYKuHYpKeDxs6bxTO5CEwtm5wj7GIgCj7eJ3DphFWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qKnSFZpVR1AnRVx16srZHERqF9oMDFAbVcJs3tnhreo=;
 b=iP0q1M8Cf7lZynTg9QmLvT1rQW8iQRubUy9X10rIgsm2WsLmKagTBbsRjBeyBInpwXjG7ilILxVoh6Vh5mNUlY9aOQkY52j2EhEFXnP/5axaKUA06MrfsFMoWHYJivfkgFfjhw42d1TkZLuART4h7HBj2jxZFxfSRJNOI2Fj+sU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 (2603:10b6:207:12a::5) by PH0PR12MB8822.namprd12.prod.outlook.com
 (2603:10b6:510:28d::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 12:53:14 +0000
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f]) by IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:53:13 +0000
Message-ID: <e4e42ed8-8176-4431-86a0-05cfe05524ae@amd.com>
Date: Tue, 1 Dec 2026 13:52:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] char: xilinx_hwicap: remove the driver
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, arnd@arndb.de,
 gregkh@linuxfoundation.org, Aravind.Thokala@amd.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0165.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::8) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB996427:EE_|PH0PR12MB8822:EE_
X-MS-Office365-Filtering-Correlation-Id: 73a021d7-cf7e-4fae-291a-08df4faa06d4
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	VoXGS1DPjqLXuFYQwdcdJtIxCgFC28NaZQvka3/FF2oco/dOOkr0Q9/aPvNGbTeYyj0j7IejE8MYy+EZfNtiuu1osUKzWCGnvykRXKQG44nnbr97ohy+Y67xhrjYtmNBzAtooTTnKU8WF6DyDVFkPOcuiXX9V5/AtAgbpwKSx4RfKYEb3rLZUNWvBlufldLlaNxlutbjc7C5YOLZF6QO0f+XYtpSh3uFOMEEYNp4CTrEreAPMeRpRDoMjDZ41EmbWUdhf3iDjWicFPznKDYp0PUWAmu05zCKBJwF44lkxb8Qn+LZB0WbpPxnP9RJxui53/I6oa00K4/oDMwDiMCJnAbtokiEEIPOsbLx77LDSDwrvW6lR8gmvidZNyV/dE5atuVkeqrqHHpGoaolfg866tyt4Pu2X/5cZHaY+c3OZ6ps5u0QqeXNXw4Uwb570cwZwN69/TlQseUvSAxO41IPdAEPuRnQQlbDyutMC9pXnN3k/3G6FZmS/8oz1n0LN05UthMHGBDk4tm4G+UZ33qm7ZcuH9sJbaDgE0U58kcXlBrQavmfxFxob+/Wc1Y8OFMdWURFyvGB0Cd3xDb7Kju+Rlxxu6TXs4BuCEXSOuYsyfy6Y+tr1EDT0psQgrSkeZiSqANw1avfC1AS19IffHwcRbPcuSVpcmjvApUTuWLf46c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB996427.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cEF2MFpRU204ZnNZeGhXTTYzWFhTZWRGblpzVVQ0TEpiYVhtd0g4a0xBMjgv?=
 =?utf-8?B?NGFPN3cwbjNOQTJGTm5iamgxRVFEbUFpWDZUUEFOSjRxaFhMVTJ4QWVXK3A3?=
 =?utf-8?B?cnJWSEpJR2l5TkhaQ1FFQjFaYlZKczdybUFBUjkxWlVHZmprN3R5MXBpckYv?=
 =?utf-8?B?NGZvZjhmK1lKU3c0OGJKQ3FIdGJuS2tvSzZHMzhpTnlhSFZGZWM1VmlBV2ZQ?=
 =?utf-8?B?VVZVd2o2ZmNhSVExSnFhNVNHQVJsMnRLK0pmaTh3VTRsaFg3SFp2YnNMR2o4?=
 =?utf-8?B?TE02Z2hhanFSaGlGNlZLUGpwQkx2dXg2TllCbzI0M25YSVBSaFVBbUJCbXVt?=
 =?utf-8?B?K2tKQ0RocHBGSEx2MWtRZG4yKzRoamZvZ1h1YVVUcXF2bnZ5a1kyRDh4MWZL?=
 =?utf-8?B?VVhsdkIzdHBNYmR2NzNLT2dVbWZ5eW1ZcG1jdUZPU0dhRlVhTmRRTm9WVU5r?=
 =?utf-8?B?M2FFUWtTQU53VHlaeGdSSnBhb2hXdG0rMzU4K0Q1YXNDRzJ4eCtYMFo5Yk5I?=
 =?utf-8?B?NmhrZUZQbWlPcU8xeXAzbVVSMXJDNEZIR0kvM3pGbklJNm4vNGtEcTIyeG1o?=
 =?utf-8?B?dnRtb2pQNlhyRENyUDN4WlZiNERnOEp3TFNndVd0QjBzZUtFbEhZeFczTTRR?=
 =?utf-8?B?Zk43TTA1TXJXU080MkliSGlzRE9YN0sydHJYb0NURnhmcnNaWkdIWDFMMmFG?=
 =?utf-8?B?dFpNaTYxVFV2TU94L1dhejY2TWpSL0hISWxzUlV5ZVR3a2w0clFScVR0anpZ?=
 =?utf-8?B?OG5ZNzBhVmhqbXM3Y2RoZURMTENoWVI5NlNxVThtREtwWS9ZTXNNTjZ6M3kr?=
 =?utf-8?B?U3ZWWlNlOS9NazV5UW9BSTJBdU1jYkdJQVREVzB1QlEvRGwzcDErT3ZSYWg1?=
 =?utf-8?B?VUVGSVE0NmI3Z0gvakpnYi95aGN5ZmZ4MEx6d1FFM0ZvTzVQdm1XV0hVM0o0?=
 =?utf-8?B?aDl6ckQ1ZXR5RDJFc0VyNURQTTdXSlM4M0RjNnFUZVpKbXA1RVpXRlRyUGlD?=
 =?utf-8?B?NmhDZ0wyQ08xbTB6RFBoQ2N2eExpaWM5SnVKUFJEc2J3cUh2UTdwN0NKeWdt?=
 =?utf-8?B?SFdaZkcyZlViK0RGOE9mZWczOENJZ2RaakdjbGtmRHN2VDg5Q0w0MUJ2Z2c0?=
 =?utf-8?B?eUd2aG1NR283bC90V2I4dWJxU2tobGxRSWN3d2ZjTnNuUG9nQ1ZoZmErdHlQ?=
 =?utf-8?B?WVNCc0k3MGlGaHpIenRXLy96ZEZucW1PbHpHT2RVa1JDVzRwSXNNZ08vcFRp?=
 =?utf-8?B?emVjQ1pBd0hhTUU0UDZac0Ivb3Z5LzBiVi9BUEI5alR4U2ZxUElDV2xVK29p?=
 =?utf-8?B?cXZLSU8vMlIwZ3FiNWJCYnE5STZaRytrWWZ4UHVoZGNHcEZPT2Z4a1d4Vlly?=
 =?utf-8?B?UVNIVE01Sys1YWo4UVYyVTlWdk11OW9ySkEyZkVSMmxFZ25LZGU4TFNlcS93?=
 =?utf-8?B?dmRCeUpKTW5ydnl4cXJ1cmJmRW5FTVRWTDVFOHhFdlFHRnRmSC8rZDFjdUxx?=
 =?utf-8?B?ZHdRVmExRng1aXZvOC9uWmxhbVZybVoyYkllbkNrY3p0d2pJcE1QMW13WFNQ?=
 =?utf-8?B?Y2pWZVVZWjdvVHREL3VRVThwblY3SUwvSVVCQmpDdmxqUWJ4R25QczgvOEJo?=
 =?utf-8?B?V1R0Q0ErMnRtV0k3K2FPYTR1TmladGNYZTNsbUVabEJVN0hEUE5uRnFndTB6?=
 =?utf-8?B?WFNuZWtDT0U2WE5sekZqbVN1aFBwTWF2R2tsYm1NSVhFa01EZnNBbFJ2aUs0?=
 =?utf-8?B?Um9yWHU2bXM0UTdVZndQcGZhMFZIKzg2b1k5SXBNNEY3YjQ4YlcwTFNaY1Mw?=
 =?utf-8?B?cDQzdVVsNThSQU5WV0JXQlg4MVg2TnRpbU5lVE5oUE5FdUg2ZDZtV29aRTZN?=
 =?utf-8?B?b3UrdXJMbGtmUzFidGI4T1ZiMjJhK3lvNUg4Nm53dTFGZGF6UC9TYUkwRVBa?=
 =?utf-8?B?Z3dmZWFJa1lDMlF1SUdsZllhVmhqZ3FobkFSVFZYemRlNTExS2lhcDZicTBV?=
 =?utf-8?B?dEtmdHZGNU9TWnhKZnVEVzAzTktMSng3L3kyMjcwY2IzdERnQmcwcjZ4RkFu?=
 =?utf-8?B?SEhpdTFrdG80UDdIUmlyTGJQdWJKdFZIdlFLZVZEWHg5Mnc3eG9Ib1lmaVgx?=
 =?utf-8?B?NWp3K0ZSZHRFbHZTdXRTWUtMajdBdXpXVjdhNmxOanNlUjR4Qno3eDBNWmI2?=
 =?utf-8?B?YXdRY1JDMUFvMVd0b1oyKzMzUy85NjFEWjVVRnczSEk5alh0bldZZUh6ckdJ?=
 =?utf-8?B?L0FMK291VmdpSGdPUTRyOEVXU1V4YisycTlFYXVsS2ZwQk5WSThOQ1FpNlFu?=
 =?utf-8?B?RDdRSzV6Zmp2MWJmNU1adHlQcHdWT0s4dlBXb3hhNEt3R1c2SlJKQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73a021d7-cf7e-4fae-291a-08df4faa06d4
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:53:13.5350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: liyrgNpH04EkPTJDmp1/Bf5y9LOjEAHX1M7AHNRppxiZ+EMq/9yi0ZWY+AHniSbb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8822



On 12/1/26 11:10, Radhey Shyam Pandey wrote:
> The Xilinx HWICAP driver drives the opb_hwicap and xps_hwicap soft IP
> cores, which give access to the Internal Configuration Access Port of
> Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs. Both cores require Xilinx
> Platform Studio and the ISE Design Suite, discontinued years ago, and
> the modern Vivado and Vitis toolchains support neither the OPB nor the
> PLB bus these cores sit on, so no new design can instantiate them.
> 
> No in-tree device tree carries the "xlnx,opb-hwicap-1.00.b" or
> "xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
> MICROBLAZE.
> 
> Patch 1 removes the driver. Patch 2 removes the matching description
> from the legacy xilinx.txt binding; with the framebuffer and USB host
> controller descriptions already gone, hwicap was the last entry left
> in that file, so the file is removed along with it.
> 
> The CONFIG_XILINX_HWICAP=y removal from the MicroBlaze mmu_defconfig will
> be handled as a separate patch through Michal's tree.
> 
> Radhey Shyam Pandey (2):
>    char: xilinx_hwicap: remove the driver
>    dt-bindings: xilinx: Remove description for hwicap IP
> 
>   Documentation/devicetree/bindings/xilinx.txt |  18 -
>   drivers/char/Kconfig                         |  10 -
>   drivers/char/Makefile                        |   1 -
>   drivers/char/xilinx_hwicap/Makefile          |   8 -
>   drivers/char/xilinx_hwicap/buffer_icap.c     | 361 ---------
>   drivers/char/xilinx_hwicap/buffer_icap.h     |  54 --
>   drivers/char/xilinx_hwicap/fifo_icap.c       | 404 ----------
>   drivers/char/xilinx_hwicap/fifo_icap.h       |  59 --
>   drivers/char/xilinx_hwicap/xilinx_hwicap.c   | 796 -------------------
>   drivers/char/xilinx_hwicap/xilinx_hwicap.h   | 224 ------
>   10 files changed, 1935 deletions(-)
>   delete mode 100644 Documentation/devicetree/bindings/xilinx.txt
>   delete mode 100644 drivers/char/xilinx_hwicap/Makefile
>   delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.c
>   delete mode 100644 drivers/char/xilinx_hwicap/buffer_icap.h
>   delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.c
>   delete mode 100644 drivers/char/xilinx_hwicap/fifo_icap.h
>   delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.c
>   delete mode 100644 drivers/char/xilinx_hwicap/xilinx_hwicap.h
> 
> 
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> --
> 2.44.4
> 

I can't see any value to have this driver in the tree. None is likely validating 
this driver for quite a long time.

Acked-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal
