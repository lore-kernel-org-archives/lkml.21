Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908204;
	b=VFtE3Pnw6zeFthazJARurU8Git8tf1IQsBV8+OXvnIDfiC4NnthU43cjST6hY6Zn5zAY
	 vYIHgtz2hXGhYdW0McMMwDkuD05v3o01Tk4X2nMn6x1Aas1tLRyGXJIauO4TV8m2U3Shm
	 uzNI9QJJUPRbzpA9996Vc1BU6aHkDsTEeoRaT0oE4DetRgpvD1RVp2++hUSM1loguPBtL
	 DUKwKqpL6X2kNwKZ+0Ymdo4uRFTth06QVfk8GwusIvDvhcP8Ui2WgjL7ciyq6j9toZ7EW
	 srJ8+B18grBq6Sz8g52hLrRQCj6zyThZCCYMmBZEneg0ppHn5BSZU7UQtiQ4Hb9b4Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908204;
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
	bh=C+7zF8iKjuWzHAyaUrbgjnOx+3Cg9ZyBBVgnbYhGEC4=;
	b=qLQE5snnYfxXRcQ6k46wZq5/tKmaUrWICsv9Db3TUrt6mcGQaontiLHm2uWqGIWpk3bD
	 AeMgISf//z1nKewxS/5/lXlQVI9k/VLPZA0v679d7A3G+SP9hnTEigfZzS0iGJlfg6JnD
	 pzijG5EtnZFGkSTZmSB1Sqpmm3iSjgoJmEQxX2/iR3ch75vZrhEyOcapp/ZLLNNEfRMoJ
	 SwZwcV/VG2OpHrFbe7lTFqAqH2M1ijn1lIqZyFzQVfpOEHtaOYYBaEVuageMXkqweamBg
	 YCkZCJa2NfxbN6o8K2Ts+ZWoyr1JU2wHB9DSXmdydGRgtSFQFg8BhRdm2NEqoQr/VGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VeDyjMt4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010051.outbound.protection.outlook.com [52.101.85.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3F2606A33F;
	Thu, 10 Dec 2026 13:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3F2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VeDyjMt4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qv/m58zJDYqZbQPMFaVlSCjUEY4bKe9or5gi43auYegWduuYiCtj3loYi7tK3iXL4+NazX0dq/xKp6vEAnylK9dZlYu+wEp1nlPJMIZDgGxir0jhAt3key21ZS4Qsp12po1hkiFPkQx7G9DfPgytaAXQBnPDpplGH634fk8nuHtRkOd94pQz10aSijiFO1nvC9T3ZpiDkEEiPKqc6iYPsHh+fdXcKGQw4sxnLcbc6QU3zBagXOeWIV3YAqaF5gKh7DUp4IdEt9BtH9wtqLweWr35PUceR4MiBSNqXyqj3Df/zcle0NmSCh/JMHW0a0+USIs/n9dpYU7JdItbNUyQlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C+7zF8iKjuWzHAyaUrbgjnOx+3Cg9ZyBBVgnbYhGEC4=;
 b=UOynjz001nbt11YdHIkgvgD3HLzUFpRCn/pHFfYBhexIKA96AclcXrhb6to7tpqDFaeRREIOLGmYJcTqJSWsk5hNikiDHLtMIMOQDtwN71OkLvVjJ498S2fr9hkkHbxMeqvkYdlb/9WuNizKeuj3z76nyI5xSRXRR5V38ZZP7lGZow0MS+9/9D37440DJrepRCyOtShTP0F7ujdsPafFnS1vgUgcUMp86VDtg29z2aLZN2iHJ33025NggIA+8H9jC3pP2qikYFL+ez/3t+xLyqzAMNlTEatzCUmj+THBe7oMIxUgMymCcwgJCW0WrCM1x6/m0BNQVyzER8kcBaCFLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C+7zF8iKjuWzHAyaUrbgjnOx+3Cg9ZyBBVgnbYhGEC4=;
 b=VeDyjMt4BSU3KgGtDU9jw4QXthXykcpCzfs1bU2C/vwHXHeVSMoZ/icwZ0BE3t2lsOAZsq4HNSeQew9Xu9/MubIzHmT8ssIVn5VCINZivQK2oTgAPdcBG60pdU569HSLXqpZNRLrjutLRd6rSOjLDoCNfXPqWKnMN/ido9dRRe0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by MW3PR12MB4426.namprd12.prod.outlook.com (2603:10b6:303:58::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 13:10:00 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 13:09:59 +0000
Message-ID: <ddabc134-9a73-4ccd-ae38-1850f4678078@amd.com>
Date: Thu, 10 Dec 2026 18:39:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] EDAC/versalnet: Wait for RPMsg endpoint
 initialization
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-7-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261208124624.460000-7-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0033.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::10) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|MW3PR12MB4426:EE_
X-MS-Office365-Filtering-Correlation-Id: 0303e5b2-a3d7-435f-4eba-08df56bee4c0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261022113327099003|261028144727099003|56012099006|261022075727099003|10067099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	OyuVD3N2L9hTZdnfvrF1PVbQN5IzXbr8hBkWaoOQJUVW98XBFM34dmRfHU8EuwvFebJInGZCRa7FGeJ7nfnRwPWFrDcSWGC08q4ilNIFYllyqwma/H/RQ4C6lpCUMyXLthjkB7ZHT6qO3UDEQuiABn22tIX14urszZcFCe1qXAQHPRUXZBbUjEGd8ZbxTxgdpQB83hqECuAHoYHq6RMcQFWWDt5O2vxzyu2e4HV7x3rJt5qCSk/AJueASuFPam2JL2EfWLpimUK5dIgMhEyMn/1bLiXQ/DtQXFVhvJ9xwPxXxo+5Vx/1NB1ctVRa26IBIsncpDDKIU60PzlquJaIJUwSOp1ZVX1NTLZ2yiqZBqDTtD1W6XtvP0syEkYPQC4/JVOToMPczt2zVb9AGNzkAi/2ScEmL46uAr9ABpqY410CayRTajjUBgPGH4Et2w5guHIWcTWd/anCCaAdQMBF4FjZwBc7yeYDBbtCNkPWdSXF2ja+DVisB4PcajdsCvdEDBg0HEp12sA93h+u9PxhkZQeFEyzZMOQ7m0+h2Byy3kfLLJsQf7V2GuTbIPW5N+5LWCI0EzHlKZcNc9XSug6ZE1JrOA0i4PgCPMWhafaxu7+53zRqnXGk5V4z0TzI21a4uZPBv/x3FPvOBt4P32PqbXepx5ktplx6862wQpdiDs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261022113327099003)(261028144727099003)(56012099006)(261022075727099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U1RyVXNqbE55SU5xVXYxbkpEendUOVdZNGs2VzlNTEJlWStmNTk1eE1FTzVO?=
 =?utf-8?B?aEYxa1F0UGY1eXFLVk5abjNMVEREQ2Z2L3ZlNk9XZ3BCNEEvYlRpcHIrOUhX?=
 =?utf-8?B?ZnRDUG5WSTVSWTQ4L1p5Q0pnT3pkV01PRld2MjFZVGJIQ0E5Z1puT1lpMGNr?=
 =?utf-8?B?TUo5bDAzTEs0RFJ4bVl1azRFalg5UzMrSWg1R1FxVU55RTJITXpOa0IyclI3?=
 =?utf-8?B?dlI5YTFBYktzZE5kYmE1RVh6SVdKZTBrWmhHTE1NTktqVjQrZDkzcmd3RzRZ?=
 =?utf-8?B?bnlMc1hqZlJBOGVYYW8xaEZvTklzcGt2dndxWUdnWDRadXN2bkNvcVY1cjlF?=
 =?utf-8?B?VGNid0RPNkRJNHJybXlHb3R2Vzd0NDc2bitKaEl0V2E3ZFl0ME9FbnRUb043?=
 =?utf-8?B?SlU3Q1g5ejFWQnl4YUlvRlRnK2RiKzViNTllR2o0US8vTzZ3NmpkcEtZTUt1?=
 =?utf-8?B?cXE0MEJpMWRaMFdud3JTUC9uOEt1ajZRNWZmNjFZRFNrTlZwSHBVTHRMeTFZ?=
 =?utf-8?B?MTVTSCtBdkVtblJINXZPYWRDU0k4RmNlQ0pNMkswaWtQNjRsZTZQZDNaUE9M?=
 =?utf-8?B?bzU3cCtMaXU2WEg2RnFJb3pSK0RoSnpJclJNWWszczRKUEMrd0cvY1VRaGlC?=
 =?utf-8?B?NHQxSFRzZGpjaWlLV3Y1bGdrTVRucHl5WHdJa1ZPdUdqdDFLNWFtUUM4RnVx?=
 =?utf-8?B?cFdhS0pTZ24vSXVhaXFxcXdBVnFPc0U2V0VkVGdyOFl1SjhFcDJTMXBMd2FQ?=
 =?utf-8?B?Z3dkNktuc1dteUJkUmRiV0dLdFN1Q1VST1R0cDNHWlVEYkdZbFJxdkxzWGR5?=
 =?utf-8?B?QzVhck1BZGgrcjFIWEtKM0xWNkxtMnY3QndrM2MrQmMydDFUcWR5UGRYMXZ2?=
 =?utf-8?B?eTk1VkxkZWgrQUgvUkc0NTRoVFMvVFFCWmF5YS80NkNQemxyZTRLdnRoaG4z?=
 =?utf-8?B?QVFRNEVIYU5wL0RHaFowM2RUYkFBS2JTQkZFQWU2dGxCUGdpbkJJb3lISWhL?=
 =?utf-8?B?M0ljcUk0VDI0L0ZkSW9nWEZUMmVNOXhIOFlydDZmNlBqRnR5ckppZkNvM0VY?=
 =?utf-8?B?bDZDazFTUVpxbVhPTWdiVUdHV2hMTHdoMkhCSlN0WTZuZWVuWDE3Mll0cDhr?=
 =?utf-8?B?UmtRaCsrMUJscjJ5Q1hvTmU1cGdCQU5uY3VQcU8yc28rVUwwZ1dJT0xPWnR3?=
 =?utf-8?B?OGl6NGM5cXNUa05QV2hHTHZZR0lqbnF3UmFNTGxrMGFLNlBrVXhCWXVSc2JB?=
 =?utf-8?B?eXV0MnEydGY2a2tuMUdSalA2U1pQeGNmc1RUbTYrU3krdWd4dWFmdWpZdDVo?=
 =?utf-8?B?VmVJS0psMjV5Z2hNeUdaSjA3OE9xZ3ljZWFzd1g3UnA4Q3VvK3hUQ1pMUlgw?=
 =?utf-8?B?VzlldDRWbGF0Y0hLelhyLzlRTHRoQ3NYcmV6SUt1cytYYzFLZGFQZE5GOGMz?=
 =?utf-8?B?bE1JNmF6MnorVmxZQi9zSzhuRFhIeGNsaG1Sc2FRcExuanFPVlRsL0FpTTVs?=
 =?utf-8?B?UkVXYm5aeVlYa0NpUTk1TXJkMy9yVlRxY0xUK00rWExDWmpqVGZJK1A2MFl0?=
 =?utf-8?B?VVdPN3lpbDdCS05pNVBIblpYSVhpY040UkFPbmRyeUZFemJtQS9CTVdtT3hj?=
 =?utf-8?B?SVJUNUV3Wk9lMlRyaVFrRXVEU3krYlBtM3dJaTd1b0R5UVh2aVUxMzdhclVO?=
 =?utf-8?B?elZHakhnT24vQ0xQT05kQkRHY1R0VkYwZFRUQXUweG9yTFNIZmJpYS9EemxW?=
 =?utf-8?B?akpvT2NLRkVlVmVCY1lqN01TMFhTenlRcndXSUxoYmZ6UVVJd29HVGdKWTJ0?=
 =?utf-8?B?Q2t2MHM3S3YvRnQ2emJPSW9EMHdxbmJqOUNYSFB5UlFiTHVjRUpGQ1NveTVa?=
 =?utf-8?B?WGF6RXdHczZaN3JzcjdJc29ZTzQrc2RjTFFGaUZ5UVhzam9VblhpdnRQbksr?=
 =?utf-8?B?OGVnN2RCL2pwaEZGNkZMVDkzMGVVNGMzSWExNEJPeGlJK0daMW41N1FldHlG?=
 =?utf-8?B?cGFuTU9Qd1dlL2Y2aU9RcVhQNnpTem03b1QzM3B4OWtOMHFOLzAwcGtOSnNO?=
 =?utf-8?B?ZmM3VGlmbzU5Q01TcmZhd3MrOHlYSHlSekJrdUo5MGFWKzVXVGh3ZVFQZURT?=
 =?utf-8?B?STNtVHJIVFhsT2g3c3d6bUNUL3FxN1k1WGVnR2d6Q01uZlFDeTYzVWdURVAr?=
 =?utf-8?B?dkhQZXlOSXFjMlFTbGRhTkFFZ1JReGVCazJhNzIya2VVZk5mM1B2eHNjaG9P?=
 =?utf-8?B?SFJtallVMGhrT0JBWmhVbkNJRkJCZWw4Y0Rjd3REMzgwRlVwSXhiR2lrTWtM?=
 =?utf-8?B?K3dtMno2YU12VkdDai8wajdVWXpQemdvdDRPRVhmcjZYS0ltZXMrUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0303e5b2-a3d7-435f-4eba-08df56bee4c0
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:09:59.3348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 67JNoOHEgaHigmPdX+dmdI8BIoGKZp7PITkYWJqvTTxk2XjxxvNFrfgPMZ1NWfnK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4426

On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
> From: Hayden Rinn <haydenrinn@microsoft.com>
> 
> The rpmsg endpoint can be used before rpmsg_probe() completes, and
> can race with asynchronous rpmsg_remove() teardown (e.g. R5 crash
> or shutdown), both leading to use of an uninitialized or freed
> endpoint.
> 
> Add a completion so mc_probe() waits for the endpoint, and a
> "ready" flag so rpmsg_cb() drops events until mci/adec are
> set up. Add ept_lock to serialize priv->ept and priv->mcdi->ept
> across mcdi_request(), rpmsg_probe(), and rpmsg_remove(), clearing
> them on removal if the channel is down.
> 
> Split setup_mcdi() so that only MCDI allocation and initialization are
> performed before RPMsg registration. Update the error paths to match

Better to add:
and wait for the endpoint before issuing any MCDI request. This fixes a 
kernel crash where mc_probe() would send on an endpoint that 
rpmsg_probe() had not yet created.


> the new initialization order, ensuring resources are released in
> reverse order of acquisition.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
> Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!
> ---
> 
> Changes in v4:
> Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
> Shorten kernel-doc for @ept_lock and @rpmsg_ready
> 
> Changes in v3:
> Update the kfree sequence
> Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"
> 
> Changes in v2:
> Patch addition for the rpmsg endpoint race
> 
>   drivers/edac/versalnet_edac.c | 136 ++++++++++++++++++++++++++--------
>   1 file changed, 106 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index d11bb91e9b87..c61cdaa612c0 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -5,8 +5,10 @@
>    */
>   
>   #include <linux/cdx/edac_cdx_pcol.h>
> +#include <linux/completion.h>
>   #include <linux/edac.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
>   #include <linux/of_device.h>
>   #include <linux/ras.h>
>   #include <linux/remoteproc.h>
> @@ -149,7 +151,11 @@ struct ecc_status {
>    * @adec:		Address decode registers.
>    * @mci:		Memory controller interface.
>    * @ept:		rpmsg endpoint.
> + * @ept_lock:		Protects concurrent endpoint access.
> + * @rpmsg_ready:	Completion signaled once rpmsg_probe() has completed successfully.
>    * @mcdi:		The mcdi handle.
> + * @dev:		Platform device backing this driver instance.
> + * @ready:		Flag set once VersalNet edac is initialised.
>    */
>   struct mc_priv {
>   	char message[256];
> @@ -163,7 +169,11 @@ struct mc_priv {
>   	u32 adec[ADEC_MAX];
>   	struct mem_ctl_info *mci[NUM_CONTROLLERS];
>   	struct rpmsg_endpoint *ept;
> +	struct mutex ept_lock; /* Protects endpoint */
> +	struct completion rpmsg_ready;
>   	struct cdx_mcdi *mcdi;
> +	struct device *dev;
> +	bool ready;
>   };
>   
>   /*
> @@ -512,6 +522,12 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev,
>   
>   #define to_mci(k) container_of(k, struct mem_ctl_info, dev)
>   
> +static struct rpmsg_device_id amd_rpmsg_id_table[] = {
> +	{ .name = RPMSG_CHAN_NAME },
> +	{ },
> +};
> +MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
> +
>   static unsigned int mcdi_rpc_timeout(struct cdx_mcdi *cdx, unsigned int cmd)
>   {
>   	return MCDI_RPC_TIMEOUT;
> @@ -521,9 +537,27 @@ static void mcdi_request(struct cdx_mcdi *cdx,
>   			 const struct cdx_dword *hdr, size_t hdr_len,
>   			 const struct cdx_dword *sdu, size_t sdu_len)
>   {
> +	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
>   	void *send_buf;
>   	int ret;
>   
> +	guard(mutex)(&mc_priv->ept_lock);
> +
> +	/*
> +	 * The rpmsg channel can be torn down asynchronously (e.g. the R5
> +	 * remote processor crashing or being shut down) by rpmsg_remove(),
> +	 * which clears both @cdx->ept and @mc_priv->ept under this same
> +	 * lock. Bail out instead of sending on a destroyed endpoint.
> +	 *
> +	 * @cdx->rpdev is cleared by rpmsg_remove() together with @cdx->ept,
> +	 * so it cannot be used for logging here; use the stable platform
> +	 * device instead.
> +	 */
> +	if (!cdx->ept) {
> +		dev_err(mc_priv->dev, "Dropping rpmsg send, channel is down\n");
> +		return;
> +	}
> +
>   	send_buf = kzalloc(hdr_len + sdu_len, GFP_KERNEL);
>   	if (!send_buf)
>   		return;
> @@ -569,7 +603,7 @@ static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   static int setup_mcdi(struct mc_priv *mc_priv)
>   {
>   	struct cdx_mcdi *amd_mcdi;
> -	int ret, i;
> +	int ret;
>   
>   	amd_mcdi = kzalloc_obj(*amd_mcdi);
>   	if (!amd_mcdi)
> @@ -582,18 +616,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
>   		return ret;
>   	}
>   
> -	amd_mcdi->ept = mc_priv->ept;
>   	mc_priv->mcdi = amd_mcdi;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++) {
> -		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
> -		if (ret) {
> -			kfree(amd_mcdi);
> -			mc_priv->mcdi = NULL;
> -			return ret;
> -		}
> -	}
> -
>   	return 0;
>   }
>   
> @@ -605,6 +629,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
>   			 const u32 *result, int len)
>   {
>   	u32 total, length, offset, error_id, expected;
> +	bool ready;
>   
>   	if (len < ERROR_DATA * sizeof(u32)) {
>   		dev_warn_ratelimited(&rpdev->dev,
> @@ -632,6 +657,15 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
>   	}
>   
>   	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
> +		/* Wait for memory controller initialization before handling CE/UE errors. */
> +		ready = smp_load_acquire(&mc_priv->ready);
> +		if (!ready) {
> +			dev_warn_ratelimited(&rpdev->dev,
> +					     "Rejecting error ID %u: memory controllers not initialized yet\n",
> +					     error_id);
> +			return false;
> +		}
> +
>   		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
>   		if (total < expected) {
>   			dev_warn_ratelimited(&rpdev->dev,
> @@ -790,12 +824,6 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	return 0;
>   }
>   
> -static struct rpmsg_device_id amd_rpmsg_id_table[] = {
> -	{ .name = RPMSG_CHAN_NAME },
> -	{ },
> -};
> -MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
> -
>   static int rpmsg_probe(struct rpmsg_device *rpdev)
>   {
>   	struct rpmsg_channel_info chinfo = {
> @@ -803,25 +831,56 @@ static int rpmsg_probe(struct rpmsg_device *rpdev)
>   		.dst	= rpdev->dst,
>   		.name	= RPMSG_CHAN_NAME,
>   	};
> +	struct rpmsg_endpoint *ept;
>   	struct mc_priv *pg;
>   
>   	pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
>   
> -	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
> -	if (!pg->ept)
> -		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
> -				     chinfo.name);
> -
>   	dev_set_drvdata(&rpdev->dev, pg);
>   
> +	ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
> +	if (!ept) {
> +		return dev_err_probe(&rpdev->dev, -ENXIO,
> +				      "Failed to create ept for channel %s\n",
> +				      chinfo.name);
> +	}
> +
> +	/*
> +	 * Link the new endpoint in under the lock. This also re-syncs
> +	 * mcdi->ept on reconnection after the remote processor recovers
> +	 * from a crash/shutdown, which previously only happened once,
> +	 * during the initial mc_probe().
> +	 */
> +	scoped_guard(mutex, &pg->ept_lock) {
> +		pg->ept = ept;
> +		pg->mcdi->ept = ept;
> +		pg->mcdi->rpdev = rpdev;
> +	}
> +
> +	complete_all(&pg->rpmsg_ready);
> +
>   	return 0;
>   }
>   
>   static void rpmsg_remove(struct rpmsg_device *rpdev)
>   {
>   	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
> +	struct rpmsg_endpoint *ept;
>   
> -	rpmsg_destroy_ept(mc_priv->ept);
> +	/*
> +	 * Clear the shared endpoint pointers before destroying the
> +	 * endpoint, so that mcdi_request() (serialised on the same lock)
> +	 * cannot observe or send on a stale/freed endpoint if the remote
> +	 * processor goes down concurrently.
> +	 */
> +	scoped_guard(mutex, &mc_priv->ept_lock) {
> +		ept = mc_priv->ept;
> +		mc_priv->ept = NULL;
> +		mc_priv->mcdi->ept = NULL;
> +		mc_priv->mcdi->rpdev = NULL;
> +	}
> +
> +	rpmsg_destroy_ept(ept);
>   	dev_set_drvdata(&rpdev->dev, NULL);
>   }
>   
> @@ -999,21 +1058,35 @@ static int mc_probe(struct platform_device *pdev)
>   		goto err_alloc;
>   	}
>   
> +	priv->dev = &pdev->dev;
> +	mutex_init(&priv->ept_lock);
> +	init_completion(&priv->rpmsg_ready);
>   	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
>   
> +	rc = setup_mcdi(priv);
> +	if (rc)
> +		goto err_alloc;
> +
>   	rc = register_rpmsg_driver(&amd_rpmsg_driver);
>   	if (rc) {
>   		edac_printk(KERN_ERR, EDAC_MC, "Failed to register RPMsg driver: %d\n", rc);
> -		goto err_alloc;
> +		goto err_reg;
>   	}
>   
> -	rc = setup_mcdi(priv);
> -	if (rc)
> -		goto err_unreg;
> +	if (!wait_for_completion_timeout(&priv->rpmsg_ready, MCDI_RPC_TIMEOUT)) {
> +		dev_err(&pdev->dev, "Timed out waiting for RPMsg endpoint\n");
> +		rc = -ENODEV;
> +		goto err_init;
> +	}
>   
>   	priv->mcdi->r5_rproc = rp;
>   
>   	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		rc = get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
> +		if (rc) {
> +			dev_err(&pdev->dev, "Failed to get DDR configuration\n");
> +			goto err_init;
> +		}
>   		dt = get_dtype(priv, i);
>   		if (dt != DEV_UNKNOWN)
>   			priv->num_ctrl++;
> @@ -1029,15 +1102,18 @@ static int mc_probe(struct platform_device *pdev)
>   	if (rc)
>   		goto err_init;
>   
> +	/* Flag the driver is initialised and ready to process DDR events */
> +	smp_store_release(&priv->ready, true);
> +
>   	return 0;
>   
>   err_init:
> +	unregister_rpmsg_driver(&amd_rpmsg_driver);
> +
> +err_reg:
>   	cdx_mcdi_finish(priv->mcdi);
>   	kfree(priv->mcdi);
>   
> -err_unreg:
> -	unregister_rpmsg_driver(&amd_rpmsg_driver);
> -
>   err_alloc:
>   	rproc_shutdown(rp);
>   

