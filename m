Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776193;
	b=bTPgdhbCLUXjJnl9yZOos+kD+hOoaDlkVWDuK6BkOmxruzfe6E85AdT/JJOFogX6dXfH
	 E3rBOq9MDEd/kw3/aJiDFrVJ9990jJRSMx6LGYD6yOXHMvMON6LJ8NT1Cf7HB0pn2mXmB
	 p2XZCiGT3gy/l3N/vsLorFS67AETPxRmceY+zHv6jrwGrXXbbJuDNZdk08gDkqcXVljD5
	 e7+snD2f52UF6x9CR0sindlDlQT0P4/cS8BGy16oQR2Q8bfihx1ixU7UIkWBA+dvL/FRX
	 zADCTf/B5zmcfcMjoz1HQv5Bngy51gDv9Okayb2PNQlbnZaHVxRTK5fSJqDpYpCFVKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776193;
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
	bh=HpAFGHcnXKOZSlwc08ZWR7qzQXUGhi01NSH+8r05bJo=;
	b=yOeGRB8PcerihaTsiPHqpAsqLLV5Dr7dHxyUw2ekD/qfjHv4PAVJt1j6BWto0+RwfKFz
	 XOWJUEKRYqu23r61Obi0S50xDQL4n0adMY7oaqSYReGHU08KVKxJ71awKvCrhphbqsY3J
	 WoR1U9wwHlxBIecZGq6PXljN6iAUdTzcH/Bji2hwU6CExLgLzlp8B3jWVmYotsT6gR/rR
	 bITXywP3bBwwMjSZSQJGnHYLCQ/PB2BE6TaPCIsY59c1cKItPeMKLoJQEhoDpkaKriBzC
	 7DJXSW+ZqyeDfPewViME/ms678bueE/HzrNJnJUCNiybkXBBwxGDdJ5bmrh78SD4JGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZNiZVE6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.48
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012048.outbound.protection.outlook.com [40.93.195.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD6D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZNiZVE6V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w6Yep3Ia5FPFG1hUwvpdYMFaHYRSrOC1tzV4Nnq/6bZfuV+wxmYWBKYsXKF+JWvRufXN2fJftRCpji+JQjLU1azeGt1PEKSv3UbaUjx27qaOao004VxYirZqTQoFJhUqsY+u2MPst5xxbKKqCOHbB96TcI6OkkLySRQVy7fIA8RON2Bq9sA4r7Kf/xl02uEvBwUbU0c2anvLmlyWQBtmB7f77IHv2AXQ8jeG9zlyVhMiqjce/fQpowdLI16ERlm1JflBKPFpVrMhoqkr8z1PPxBAFHyekEKnf18NjuAuZ82z2GI/XgS5LeiSnuXcb8+VMfLLXmR+KWCvjsrp/ADpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HpAFGHcnXKOZSlwc08ZWR7qzQXUGhi01NSH+8r05bJo=;
 b=aC5HelQjbNkOZnqod9++3HkTl0pKldwANaK8jk0a3OJhFBX0qrov+QGJkTxO0sj0xQcAF2A2sBWkOgtrFPt7EnSvfGeg+1i88jEvdraOM5fHdelOYCI6vJ3Ewon9YYSeLs+RyFlq7/cOaw1Tweqhky1Uptd7CSLXzPw7Gf2PECQK7ZOwi1aZZiHjCvsOASMBK2VrNhxh73tgV5VF/MbA0ZsJryoebFMKbTHdjgnpqp2YuaTAUpPtBySFzq0zoAInmDtm2xZBUBiQQw/zHngvhxU+aNxtRrUxGBwT/xC4vqQn/M6IyzSoZ3P2oMIvD2oYUn6iErax6o93S4mil1bpeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpAFGHcnXKOZSlwc08ZWR7qzQXUGhi01NSH+8r05bJo=;
 b=ZNiZVE6VrlCds/n7NsWi/tkxIe1t1MnQqo6VqdaP4iuMY7gGaQ5RJCKQCV4KVKd4cqfOi9cIIHD06oeua/jpthNxOc4E8U0uZT/FQq3fJUOO7ZX/B5uP0l1TiD9looGcKZ/CFBoSPad6rNJrTsfLo5eybXbG7Ped8y5H/vRPjJgDvsU/jsiaMfURtX+fW6jR3CO6bs5aaAr6KedU1LPIK+cruVWg/ZflRYS4jW3BTHJb2uaSreQRte8qtb5HLVGzVldxpCRThfT4ZhVIAgTfNUuNcVU4ZRsGr9KYWLYIHFj5OS3/bNHRFkinenrFuGyEmJgvr/9pbt/BD8kVV1/3Tw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by DS6PR12MB803008.namprd12.prod.outlook.com (2603:10b6:8:417::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:29:48 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 00:29:48 +0000
Message-ID: <f9fd7a4c-392f-41ae-b4ee-def859f4ab86@nvidia.com>
Date: Tue, 8 Dec 2026 16:29:45 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v1 0/6] arm_mpam,resctrl: expose MPAM MBW_MAX hard
 limit
To: Ben Horgan <ben.horgan@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Tony Luck
 <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Will Deacon <will@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Chen Yu <yu.c.chen@intel.com>,
 Babu Moger <babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>,
 Vikram Sethi <vsethi@nvidia.com>, Shanker Donthineni
 <sdonthineni@nvidia.com>, Newton Liu <newtonl@nvidia.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261109212937.1409570-1-fenghuay@nvidia.com>
 <10d97df6-ccfc-4025-9773-0ebe7421cbaf@arm.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <10d97df6-ccfc-4025-9773-0ebe7421cbaf@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:303:8f::33) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|DS6PR12MB803008:EE_
X-MS-Office365-Filtering-Correlation-Id: 33c2f1fe-46ef-41dc-8605-08df558b87d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|921020|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	jINGbpdMelPliScDAp/cZtadwEw4j9rTX0FHfipMvquPyAgWcRHGQ9AeOuuCBGI2IdfE25wp/t9XJ530MkOidaia291uYOmU2lzwCsMO1iZRdXLHOcNDoMEZSXL4uvOwoWO7XOgjmNTPHvPD0+oSqnCbxLCXh4ZSPUYiSlKma1MQOXooqTw58spmrtLcOs4a4URerYCaONsLFI+dEKPDPGiRiTWuIG/BJnjJBClvjVOCMmc3aBY4NoOfwEdrWSUYvwwH+RDVRpRSs4fE/HVsuvpe4Wie9jgZFXwqYW7iDyDO/NCG1eFLj+kuTtK8KLstVHhjw1PzaCjBZbQPdcIVKraSYqncKot5Ha8+eUCZehXj7kkKK94n/QIWs0xKpJNPnxXhUaDYyNZB7lifOxiQ6k6BxovUyRsFQL1aWeGnA4ZWCk8vt/4FwsTAZSAuogP9rJT6Cc+e/mdmO/7Kk5uw5GopzTRbR6Y7nujB1RXAqd/0a5PsLRFFtkghEywWg/6dNx2r312KVOgPbczAsD35Il4f6XLaYmGdWbRaK8eRkxSHZxmDbLUO7pvN7z3Taesxz3Uc6rnmQDVujt5Tx6/f+RN8S0xGykc4dmnfCg3KbJvnpvsgq7ghHLjHAUA5eCGaxEjx9w+QDkFO2z9GpjzZSFIRnr7tnMHjNEDEKKZDyFUS74WFqO2+pZpkpOIv6mi0Mxo2DMCobPHrjeqnPVLCGQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(921020)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N3dVRUJCc2RFTDdoYlQwTG9EVU8ydDFUOVc4TkVpYzdXUmlnRVNaUy9CQzFF?=
 =?utf-8?B?aTRZdDR3ZXkzVk4zU1ZFenJQc0czeHJ2ZisyNEVWQyttM095MWxvUjBEeC9y?=
 =?utf-8?B?ZWdVUEJyUGE2V1VuZHpocm9FSHdzZVdNbFZTQWpkczh3Z21KVGpXdFNSTEZF?=
 =?utf-8?B?VGg0MGZIbW1peWo0SVFOQ05HN3ByRDdMRUU1Nm5ocGloeVZKZ1VmWEZwNGRK?=
 =?utf-8?B?UEVMOFVPMnB5WTNHV04wbStZdHZDYlpQRWlpcTFuS0Z1QmZpZU1Waml3T0Fl?=
 =?utf-8?B?cFRBeDRUdXo4Z2VMMTdON0djRURlSDU4MFNRaThWaEMxNk5BVng3OENLRXFD?=
 =?utf-8?B?dEEzTkZ0VmlxWGUxWnpmWWdCbnltQnNrMUhQUVc0VVJxVVAyVm5RQ2hlU0ov?=
 =?utf-8?B?dXBnNm5xdURHa1RnQ3RQZlBGcXZwVXZZNGFMVWNyRjNOWUw3UG50Z0d1R2dm?=
 =?utf-8?B?L1A1ZmRYUnVLYUlPKzJJZTVVc0RmZ2ZNY3N6UkdUbDRLSkpOVXQwd3I1VmRm?=
 =?utf-8?B?QmhlMWJGMkJhUlRyMWR3NEY2VE1TekRMQ0RXdjIwc1Y3ZU1QVXV1NUNWejJS?=
 =?utf-8?B?Tng5MzNxUHprL04zTXZCNnFmNTdQZHBxRUg4OHA4NVZMWlhLSlRjc1kzdzFQ?=
 =?utf-8?B?bEdLRE5hTmo4YWg4b1JiRGVOVHVZMEZja0o1dExCT2lBYmdyNzJOQk1Ia0dt?=
 =?utf-8?B?NWlZVXBXVG9BaDkzK2hkdmV2Qm5zU1l5ZkZXYnlBUXR5NXJQcUhXL0VHWXB3?=
 =?utf-8?B?Rml3dVROd3FLcTV4alA4ekkxUFBQUHduUEVrYkFnY1BNNmVxWEEyOHlENE5q?=
 =?utf-8?B?b0Y3WVIyR0pXYnlLNXdLOXptUkZrUFR3TzVDck9iei9KK1oyZm9DVjBUZEk1?=
 =?utf-8?B?WjAxbm5odktVa0s3bUptd2JGamp0RGMveWp1MHZqZWtSZkFQL3pPb1FoQVQ2?=
 =?utf-8?B?WEpTNGdybkRSSWRnTHMycW45VzR5bk1lN0xucWVHWDJZdUZHK1BPZktZbnlk?=
 =?utf-8?B?ZWhmSyswK1dCVGorcExFdFkwQTdNU0JicE1sOHVCcGNSckhkY3V1cHpibVVo?=
 =?utf-8?B?aDlDL0tpLzY2S0hRZGtTbG90WGRneDBFbVRleFFjQzVhcW4xUDd3SlpYbTNv?=
 =?utf-8?B?VDhlT2pRQmZXMUwrTUdQLzdFOW9WWUlmeWxrZ2d3UEFSM0E3ZWdyNXJGSzY3?=
 =?utf-8?B?by9vUkh2SGN6RkNRa0NOclVOVmpHZGpqb2FaYnFIUzVmaTMyNmR0c1laUS9m?=
 =?utf-8?B?VU5NVTFCQjMzMGlPYXRTN1UxUE4xWEJ2QXYxUEQvWG5BNzRtb3pma3ZOd1JZ?=
 =?utf-8?B?UFBPbTQzY25xdzBmNzQrY2VCNGl0bEpBWDJwcDVoTUlSbHVnVUZWVDI5ckpn?=
 =?utf-8?B?eXhtRXJoUUp6ZXFXTFlDOG02aStnUXRUNEVGWlVYdGx2eDlTZW55aVl5bnZM?=
 =?utf-8?B?S1I2US90OHFpUWNmV2VqV2FRRXoyblVrWVhLakhKK21FdXY3QXFSRUNzR2VG?=
 =?utf-8?B?VEJ6cVlnS2RLVkk1SmdnVmN6bWYwcmI4NGo4L0JuWndkMVBQZ1F2TlJKWW04?=
 =?utf-8?B?ZTFnT1ZYcmZJblBHanM0OXFuek1sUVV5WkI4TFV6SkFZVmp0VEdOamhQL29Z?=
 =?utf-8?B?dXRWY3lEWG94TXJLYW5nL0pEN3RQZlpXWStFb1YvV1FnYkpLVlMzYXhMN2xn?=
 =?utf-8?B?WTd6cWt0MFM4d2VjVG1JMTc3dVpaQ1FMcWVuRytWZUcwdGZjclZHeXNEYVp2?=
 =?utf-8?B?WU10cnoyUjYveHhReCsvMWNZdXVGdUkwa2plYkppMkVnSE9ndjN2aHBwUCtJ?=
 =?utf-8?B?STM4d2MreUROUk5HMDI2YlVUalNYZ0hXc2EwUjRRVkhWRURid0ZNL2tVOFpW?=
 =?utf-8?B?SHU1am1temluMEN1Y0o2RkJzTjErMzVkQzdHKzRtTnZTc1BHYXRXZ2grOWhx?=
 =?utf-8?B?WmNyYnlGbkRaWTRMbXczOUtlN0l2eHA2REx5Q3dUMGhxOHg5Vi9RVVh4OVZx?=
 =?utf-8?B?d0lNNG44dTBkTXN4S2E2MGFrcFhvSlJ0eUhEeFhrOXVwOHQ2SkJKNldJdUd4?=
 =?utf-8?B?eGNOOU44TnEyRVhGeUlrakJ3TWpXSjNmZlczRThIOXlVSlJGenRMYk5Md2w5?=
 =?utf-8?B?WmFOb3ZpV3hQbjRXUGgxTUtXcEZ1WUJjelRGTnFqcXhnMXp3VzdYaGROa0Ey?=
 =?utf-8?B?L1pUNTdJNk4wWVF1QkcrYkFtN0V1MDJUTm04dSsraXRjdlRXMnk3Rk1CVXJT?=
 =?utf-8?B?Z2FxT0s1MG1uM21rRHNLY21Uc3JsWHVwMkRYM3hBbSt1Q1lhNzM2aXFDUEFT?=
 =?utf-8?B?amcvZEFxTXozWWpib2I1L09yWUVuekUvQ1VuSUVmOHlRR0dEWmlwUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33c2f1fe-46ef-41dc-8605-08df558b87d6
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:29:47.9219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WSDKVRypDeAPJMk8W2QyoXDhy5gJeM7kL7xH1NFZY/3xPBXSLvnsbe5jlhEWXQpNCJ1Sbx5FWnFK3qzeHnd62w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB803008

Hi, Ben,

On 11/17/26 05:43, Ben Horgan wrote:
> Hi Fenghua,
> 
> On 09/11/2026 21:29, Fenghua Yu wrote:
>> This series exposes the ARM MPAM MBW_MAX HARDLIM bit through resctrl.
>> The MBA schemata line sets the maximum bandwidth. HARDLIM selects
>> whether that maximum is a hard limit. It is a per-domain 0/1 value, not
>> another percentage, so it is a separate control on the MBA resource
>> rather than a second bandwidth percentage.
>>
>> MPAMF_MBW_IDR.MAX_LIM reports how the implementation encodes that limit.
>> When the probed value is 0, this kernel treats HARDLIM as read/write.
>> When MAX_LIM is nonzero, or the platform has no hard-limit control, the
>> schemata line is omitted.
>>
>> The line follows the MSC, the same way the bandwidth line does. A cache
>> MSC uses cache ids:
>>
>> 	       MB:1=100;2=100
>> 	MB_MAXHLM:1=0;2=0
>>
>> A memory-level MSC uses NUMA node ids:
>>
>> 	       MB_NODE:0=100;1=100
>> 	MB_MAXHLM_NODE:0=0;1=0
>>
>> Please advise if "MB_MAXHLM" on cache ids and "MB_MAXHLM_NODE" on
>> NUMA ids meet the new naming conventions.
> 
> It doesn't look to match the naming convention to me.
> 
> I was expecting: <resource_type>_<scope>_<control>_<control_param>.
> 

So is hardlimit name on numa node "MB_NODE_MAXHLM" OK for you?

> Reinette asked you your view on this here:
> https://lore.kernel.org/all/e13cf2e7-3956-4069-ac43-c65e874c6109@intel.com/
> 
I will add boolean type for hardlimit in RFC v2.

[SNIP]

Thanks.

-Fenghua
