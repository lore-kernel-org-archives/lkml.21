Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899807;
	b=KVkBTSKs/UIv3GLLnIjLWXniMgNRiakNbQT3fDTW/oi1jSEdG4hqPHnoyO5E2R/LeLSk
	 CpckO2/ep31yg2LHcyZfes9jBNIGa9bUjrzm8ND292yrLv/bRN3t7dh6EC0JOrzLvMhOp
	 xIwtycdEEqwZMQQ0T/jmkp0C82PpYjsli29SCAStUPqGnkjSQaorg9a8wUb4PkHVgryOX
	 93M3UmV1jAnNnNILO5O6zARFxdF8q5A+G4Sef5rtdVYgzDK9HEySv9VOtpRABO9BqEF0v
	 olIsOFuKnHF6kp/jtqNiZFyMMka4d1k6CmrlGF4/UY6Mz06qY0rdGUScXQEMO7UvR3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899807;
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
	bh=u8ExhsiY2askC4uo+UR52RqyX5r9VcC83fDifYa0MuA=;
	b=sNJEOsmnhCnd781faKY71tUt8UCneJFvuyaYmKqMBufNUNSwhaHW3leoTs/XRMxk3fkL
	 VpCrmP48vSbCkjzGE4T5m+8itcoGI3RGKCtUydfh+MTqBXpzAqUEX5WI8gliv52onKIxw
	 AIUc9Y1uZZk9Uw+Cbkrff34lteEWSQKIpGrEVqFCz04ED824G/G4Jz3QZmdoGFHwQjAmT
	 0IwryFpIgdd4C2Y3AXPYK5OdFakvZDN0rHmdVLxp0eEmqgNl9/KPm3KvM42kMMgmYiv1w
	 2qNtNqLSDY1MY1ZlUup6xeyGYM0WpybXIiXm8EqlH+2V2gGy0BuHfiwv1+LZR8lH7tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z37U63FV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010018.outbound.protection.outlook.com [52.101.56.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B9D606A31A;
	Thu, 10 Dec 2026 10:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z37U63FV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wHovKjM+oqw789oG0EiX+AkfpVtjP6wHyCxTF/JXGAgjoa2p89970UQxXB7ZGjXVIJpcXpFXNcc/Dj8EsxhPv3UmaCjeVylBS7gSb+t3gqdl5hyg5++wmMx+vsHXpB6kC9S3gyEhvivz3WcX+fVxfXxdo/N8Gi5RFSe1iDLB0Z7+8oCeiGJwJmK215iMwqgKrfyTzb2QJSVMGkN1q/olEpSlj9J6ZitiRwviPfpH2dVqG4kPP3tK/TGyAPmDbCMqMsgtX3gnEhnK1RJ2pHvGkrihwz7sg32+FfFyHw+0NQ15GDlRypPA/p7PHLq/aq1StPTuxLCPBnLhKmb3ctBQlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u8ExhsiY2askC4uo+UR52RqyX5r9VcC83fDifYa0MuA=;
 b=La3i3JklpGdW0wOfRA2p1MMHQwqMppcFBc0znfO+8Nt4OzPHh1iBPnB2XSk1aeR+3Ier4yg4bE1G0R2X9MKCKSHCNv1DYonRg8CXZ7+yIP3um3kP8CiZLzllw8IATbsEiJ/J+nJsSkX+6PkLzWAxuqQ+TvyXzCJVyRrDJhN8/f5Exb62e8+n6EZr1loZ6E+vkyZu5gAWu+zjqtDDW7vjSp2yv/57RgBuBPclmLrcJyi+dXB/IcDlOZTWGZbPsIJfBdL4fSO3ILtoswXXaV/t666XxNHKWztnlT4dJQDp+S9/kdDXObRo8oEx3cfJaVCNALCQgS2B5W+l+WY7HCu+Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u8ExhsiY2askC4uo+UR52RqyX5r9VcC83fDifYa0MuA=;
 b=Z37U63FVCoXIEgCpJ7aowbUraSyqYlzL1P0GzQJ+f5K45huLHjPmVFwNqoK7vTXIxCTkLzSJVwwNtlbyynG0ST8GsceKRpK6jHJnKlgqaylMRA70qla0nXrx+gQdp4kJC2tfJ1QdApkyXit70q1QkrfC25Z8NHyXtn7uqLNSaaE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by IA1PR12MB8080.namprd12.prod.outlook.com (2603:10b6:208:3fd::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:50:04 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:50:04 +0000
Message-ID: <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
Date: Thu, 10 Dec 2026 11:49:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, open list <linux-kernel@vger.kernel.org>
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BLAPR03CA0137.namprd03.prod.outlook.com
 (2603:10b6:208:32e::22) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|IA1PR12MB8080:EE_
X-MS-Office365-Filtering-Correlation-Id: 511479ba-c1a0-4a59-35d4-08df56ab58cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022115727099003|261026121527099003|261021121427099003|261021135927099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	K6YDr+MssPV/ePlkzmGi1dCPY+0JYTLqfrMAdpCX0NcofnyyvWJ5Oz3UQVkYzHA1fOqW3DgodfUFsiupq/AAeEggn00sUQmzWOzMFpAojRdExNPW5PK5wcF3tnFgoUelWfgfrfuJokISB0Zo1zkFO7o5zpv9T2XdOKw8696nFQElfQI/Lo5V8CpK5uPilkQ9I7wozpcVU8QAqK6c9oRmmdNiNFCs4Ph25ZQgYfP8AJyv4R7iv0baY+bjKoPJVKLG4IITQE/KLiYWdFv9gcIiqtSSNvEy8Jn3fRkCiDewIGdmTxtFXzRZZRPHnx287vzY0y21x42nWUsKXiF/2G6pW9gJ/eZH4VFmORAGxWy5KKLL1wSzISXnQ0/WcXsU6lwZnrhnU86BLYHGlFZ7+1k8NL2n6kLo3wC46wqDFHrZXNld9mKEMs3VpvATbGXivLO0tqmxJiOiaPgUFodTk1I2+pZvbdWmRRoiuGb4WRih7Yr4vJ7RF7ZIdaF7+UBgq8BVWQw+0dyWduOj24d/JnqZU4tMjZrMnidCqPhUMWx9omFIZS/UEil43bprdSZPMDGrTjQkFgPhbgNLciIuBR4E5QZPDjELhvQ5Sce3/cll7l1ra23TGVSwM1uqHJ0lGjZX9qs1VbxVag0V3z5daqDswOPGWcHR3mxHqo+3XR4K6Cc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB5673.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022115727099003)(261026121527099003)(261021121427099003)(261021135927099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFZxNVdyQUJJaWVZaDdkcG53SzltMS9pb1M1WFhSdnZnQ1U4RWpndkpvYm5I?=
 =?utf-8?B?RzJDMkg3QWk5UjR2dkNpUXpvZHhKaTJhMlJPZC9pZmN1MTllSkFyWTZVbzZI?=
 =?utf-8?B?TEhrRmFVUnd5cUZ0R3YwUHdrRThQcGZNNnhpRUZCQi9hbG9GTEZiV3ZTMkNU?=
 =?utf-8?B?OE1IbWdBMC9OU2ZTYllVa01sNGdDWDdqbUxJRzVwcENwYU4xRk92UHlTc1ll?=
 =?utf-8?B?WE1pSGtYYW1pRnlFZHJoQ3ZnQlpRMlZvTVE3VEZaMVBvNmh6NDM0SUFwT0M5?=
 =?utf-8?B?NjZwR3pPNTNEWE9wUEQxSXdBd2RCd0k1bDhISGNIUWJCZGQvdVpOSFJObytm?=
 =?utf-8?B?dDRXVTZmOEpyczZLT0Vzc0lsWVoySVNIWEptUnUweXlKK1dneDZTRFllV0J0?=
 =?utf-8?B?ci9Hd3JSZGNCcFRxMEl5eEk3K2RkL3Y3dlJsbHcwTlVPNml0U09qVE5HK1JH?=
 =?utf-8?B?dEFLVSs1cTIzeGdWZnZkU2dxWnk5TTBsWXFOMGxrbm1vaXM3RGtXUTEvWDVP?=
 =?utf-8?B?VlFWRUphUU93WThPc2pXY25Sc0ZUcTNzTWNXQ3RiVE9TYlFFamFjTHJNMUNZ?=
 =?utf-8?B?bnk1VUpORFFYYUxFU2w0Mkk4a3U0Mk00VzlPaE9pQnZrb3V4bjUvNnlsK3E4?=
 =?utf-8?B?NDJGRkh4QlU4ZzlZNGpLdlpIdjFUTjJxajdmT3h1QmZ2cU1na0xxL3ZyQnpZ?=
 =?utf-8?B?OWliZXlTRWhXU0lWM2VVcmdDSU9aQ3FOU252VC9ROEowVVJuOEFaMTNNcURL?=
 =?utf-8?B?czZVblc1VWh4WXJicGVOTk9vT2REYXQvS0JRaHpZSWRBRGt2eUhNRGJoenlo?=
 =?utf-8?B?d1hWdmpsbnZKclNNVERJMHdqL2d0NTVaUjZKV3oxVGVIMUd0THVuNjkvQzhL?=
 =?utf-8?B?cGpZbndMSXZlSnk4SDNJaVlXQWR2cDJqTjQ2d1h5MFVEZTBmSHR3TWNmaU4v?=
 =?utf-8?B?ck5CMmoxZERTcVowUk1PYUJDazNiVi8vWGpsbHJlbGFVemswS3k1elExQ29x?=
 =?utf-8?B?Q0M3cUI4M0E2TXRvSDR2ZjJKVndDUXFUb3FKWnkrSWQyZFhRdmIxUjVZVmtl?=
 =?utf-8?B?bkFRUE5CSTB2K3ZpWUNsb1FYbUNlVkZpR0pZS1ZhKzJLTmU2QjkrUDVJVWYz?=
 =?utf-8?B?WWFEdU0rK2RqSkNrVnRJaGdRRVB6YTZRMUF1dGYyWEZZY01DK2N0b2pZOXlD?=
 =?utf-8?B?TUZUNzdaVm5Oc3ZNRkwyTk9KRVBHdTdjSTExZHVzQ1VjTnlMYXNSWnhoNEpK?=
 =?utf-8?B?ajY3WkYrbkNEWUVHZ1h1Q2dwOEFkZUhWUFF3TmZzcWVjQzNTYUI4MnU1UDR2?=
 =?utf-8?B?UUFKT1Q3OGRuVEE1bWk5cTVEY2l1UW5hOG16S3hIci9udWtsb1QrWG53NEVn?=
 =?utf-8?B?SjBJS3BiMjBmU2pFRmRNREVja2hJcmdaNGx6OXRJOEwvNjNYL3E0WGRTN2o4?=
 =?utf-8?B?QWNhYW9xeUJnZnVEK3g2L2xid2pXMEhGQlY4RGk3YkRwaWIzNUZKcGVOa3ZT?=
 =?utf-8?B?c0ErYXJBZUlGdlJtNmE3bGFhVlBsYWkzeXdob29jK1daQml4eGRDTDhuU2h2?=
 =?utf-8?B?YVREZ29yclhTK3NDekxtMk5FcUFnT2JWbCs5dUVuV2ZvSGkxcWhNUTd2bnJE?=
 =?utf-8?B?UGZZZVVYMXgyWHRyQk1uT093THNVMzIwOU9MRVZ3bHZ6M1BkNWFzdHFUSnUx?=
 =?utf-8?B?MXdYV1Vvb2hBSjhXRTdqMnhYb1lyZXAwVHJKRG9tWmMwSno2a1U4cTk4Nks3?=
 =?utf-8?B?K3NVSDRhWXVGWDBpS1dseDNpUlhEeExDS3BtUFVoY3VMOWhyelkvaGwyTnRp?=
 =?utf-8?B?NnZsRG14dk1yZ0UwYWdzZ09Vem1xbmEreXdrTzRFQU4yRHdRQWNHOW9Ra3E1?=
 =?utf-8?B?aXc3eDl1bC9ZNm9oWVRheE1SVHNjRkJKaXBTRmlYdEtqdUxYL1ppQnN6S3M0?=
 =?utf-8?B?SG1yTC9qS29FTmdHUjVXVzRXQWhGenIxZDkzUnlTOGdIeDNqZnFmZ0trb3Zi?=
 =?utf-8?B?TkdNZis5d0EvNHV6TWFtdjJMSHQ1TW11U2VFeGFNMlpzTldFQjF6Q1RkVy9T?=
 =?utf-8?B?d0VBdUxsdzYwK0xBUFRBOHVENmdpV01YdnYvTTZPV2xrdEM1cStkbUZrWVov?=
 =?utf-8?B?c0N1SHBFN0JvMlQ5WjJqZ1NYUGZTNjFLYjVubnlaanBmRkE5KzRNWU0yNUZK?=
 =?utf-8?B?cnoxTU4yaGZSTlVFaFduaERsYzdCSkJJaEtsZlFXVGk3YURiZUdFdDBRMWZL?=
 =?utf-8?B?bStkeUFDOXFhYWRhL3FEcS9JQ2lRSVZ4Ty9MWXo4SDd5NFJNdWVlV2ZHdXpo?=
 =?utf-8?Q?RfgczyhVStLyToLifP?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 511479ba-c1a0-4a59-35d4-08df56ab58cb
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:50:04.0837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DPNTP7lcsCxqZlVkDtVTWslUEas63pbk2zYQ2ohFVlJ4y4Emb7vS6TdR+cLsSCe1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8080

On 12/9/26 23:28, Rob Clark wrote:
> This lets you do things like:
> 
> 	struct drm_gem_object *obj __free(gem_put) =
> 		drm_gem_object_lookup(file, handle);
> 
> or:
> 
> 	guard(gem_ref)(obj);
> 
> And get automagic drm_gem_object_put()s, to simplify error unwinding,
> and such.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
>  include/drm/drm_gem.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> index ed329408acbe..93da7144d158 100644
> --- a/include/drm/drm_gem.h
> +++ b/include/drm/drm_gem.h
> @@ -34,6 +34,7 @@
>   * OTHER DEALINGS IN THE SOFTWARE.
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/kref.h>
>  #include <linux/dma-buf.h>
>  #include <linux/dma-resv.h>
> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
>  		__drm_gem_object_put(obj);
>  }
>  
> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put(_T))

The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.

Apart from that a few uses in the DRM subsystem code base together with the next macros would be nice to have I think.

Regards,
Christian.

> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
> +
>  int drm_gem_handle_create(struct drm_file *file_priv,
>  			  struct drm_gem_object *obj,
>  			  u32 *handlep);

