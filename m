Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304306;
	b=MBvrBf44ZgiNmm34kcDRyGhd5mSy8sj9knxLvpSzWZM2ZAXG888D77+pnjWj0fu3BMob
	 9MleKjQxIdX4SiObUFkEAHeE2vU6PM6uvf96bjcAMtTH+db1gObmfRolMzR6XKqKf8qde
	 OjxUP/Tw8vtesmKzEN+8cqqSviGO3qkpstvNkwHg/8l4r63k5pKJBAddNWEQlj/ZdI8hs
	 5AY7DLdlK+/Nie/QZfqca/yKS5JA/ZjfXdyjxH8n534Ih128PsbDoTNVxTcmqboS8h7Ci
	 eQKGPTI3ZnBupliyaDcWnzEuyd/jDw1yr2b4GtL98hVk2g2uyC0jvbW5cR7ApioxngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LRP0dtJE+w2rHQQJ0JmXZkp21zt2DN0UtQB7CESxEBY=;
	b=2Wj7Rc6Ih4s9XJgONegUCckGGq0GMeseF5s0phtFdRy9EDnAwL+moh6zX30PZalrUEcn
	 0s5MHKv6bM8AU1GC6bvFY2klvgbe4s78CGI0RgL0b0wITWwAk2JNhmc6gTViXiUtHv7da
	 HczTz6JjQcmSKFB10zqZvym74MMGjiy36ECMkFzdzlIdHkIudcm+ZlgOYO4irt9tPJMH1
	 8QtfYUvoiy4m1Hp1MgikGqOjEdRYeMEmdVbD1ocmRqCKq026U3/Xn4WZCEIGBSwu1tdcZ
	 p+9ctcq72xK+VfrZDON3bgzGNJdK1OIQ6X7tv0+KsmGt+1CuBrAVOHeWWViLqlC6uQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKLY9TJH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5IRriRg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A88606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKLY9TJH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5IRriRg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6uaO699736
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:11:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LRP0dtJE+w2rHQQJ0JmXZkp21zt2DN0UtQB7CESxEBY=; b=oKLY9TJHbmy3n0UW
	28aX+2t8l/hvnoD68nHRrMMyJqA/qsTshVBm2YNdnaxTBRDCse872naOTN85wmTK
	K6CYEHr4N66iKJ9ugMmhga1QBq7/ixbfuCcr7/MOszP2aIGethsDQJ907KA+b0Z0
	THGsELm2wunFW4jwrZhj0fo7u7wVMdRe3ato1EgmSF6FNMp+XNhkvyMY1V2fHQQ1
	Zkg2mTjXmAUwiROjPwAGl77wpOTsl/S8BIdHzTC6/Cu4JRLuFCvLVV4LC2KhVpZv
	PKEDijHKYHFx75n1oKwg6m/ih1tQgY71b1ag3MMOTOx/pG6IQfeRU4YcltAcm8to
	ajXE7Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9c13b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:11:45 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso219357b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304305; x=1797909105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRP0dtJE+w2rHQQJ0JmXZkp21zt2DN0UtQB7CESxEBY=;
        b=Z5IRriRgUtqa45SumgWSEm6tmmVASIhwPBlhM7VT6yd2mpTAKXFWS5fRj51gV/hy6Q
         9n53v5/7J3SQ+GUIHNDDhMl6UaPgoOejhtWQ+GcKDorxYpomYC0N1WibzwegwBdK42FB
         wZWUOs/82bZSSS7/yjV7e2Ckb99WqOp18cDbhOa4sIPjgXmCxwLX94xxGwZxOVU9dZgY
         H3+EA8UrxAnozKUFO8fFsgWUnXhn57IErSPBXp3Xd4ph8wAOBqmPU8aL2AHiyhWIi0e4
         RA9bBijiyayzVZJ2WXDrOcgnfJmNvb1rJyLM/AG1mMNJlDncMkQcZX89K/PDLtjWtcPo
         zllw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304305; x=1797909105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LRP0dtJE+w2rHQQJ0JmXZkp21zt2DN0UtQB7CESxEBY=;
        b=qTvFyTD2ZtMGEOJSFELdLDXHGfdTmeYBKZhpFDLyz81S6I3x479eSoPlNzz97TGKLl
         k2PTLm0vVRy2oCYdKVCX8z+WN4wMxwxFEPtk4bDOoqTUHbgU5caZNysa1GUCb+hW0Yd1
         p8mFTTILKdlt46A/XwspcTRM26UMrKxK1kqECcK4qiJfYyxmVerEWQn4rtGpz1mfEj5W
         ReWDiuQGCCl/xyBc3bd9rL9mZuqMD6btx1RWhhzFs8yEYaHTjChc3mTj1sfJXp+xj4cP
         kJ1S31nSvYZe23slwDzk+VTjEJFb7yljH1dTS35kmI3Vsaebn5Rrk6ufpJwp0jeBLgx4
         INfg==
X-Forwarded-Encrypted: i=1; AL+hErE7gfCCSCUsdCaVzwv85hrBBoGSPChG8e/ftgE5BS4vSCHq5KgQm7f2+qk0k89U2J5wAWBT9qJgVAGHR9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU/Unb/GEStkbiX/SoG/y3mzzbAy2wpwSq1CbT6Oeqqvm5OZhS
	tVkVYlKeeIhZH4TtM4ydEaxo211y6/pMqDAAnFn4M31YL/p+r7XIO1R7NOJviKglukeRtt96bWV
	vWIGf/5vY1K0ly/EiMsD6sOORPyjj/PyfZX/+j1m/vgrwGXxrySBYoYeja1MqNoj/q/8=
X-Gm-Gg: AZFdTZdY3wWGcWvqPPWPG6pWhJSozhJOMRA/THfGqWpSPzhqREFk2TzIxKuLyaMW5To
	blZ/DbxSQ4Jj2tOyQWfQUxjwt/sNWO0PDN/ojpcGL8NgBUYwYVWmlFHzMuIwLiXR02xgXWRvYl3
	4metMBcMNDFCIR4werdfXG0u08o0ahyk/5YIS5JXCw2TyLKm4slrqO5jAxZ0M46ZfCezYGwsBby
	uLJGahEJpSquoHwdb0sMVxaNiwjGCranAFh/bj857VdX6acW7wGEsWEQt48WvusBTE4Ml2sXJFS
	b3UUy7Cl/7ddJ/xLzeiwdS/z4fHrFzhp3y2yg2a4oNzKQtAul4dEqy/FhSK0GBflRUKt8TVu8De
	LLCGU1kHN7aXis+pfy+fXNigpoDi7RV2ZjH+IWnfZUwHcAtabb1L2PHDFRjuYh+NDSrP1t7aklM
	xYnkmyCRmUefnekWgeFKGjlg4=
X-Received: by 2002:a05:6a00:3d42:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8ef4b2ddb55mr759169b3a.1.1797304304697;
        Mon, 14 Dec 2026 19:11:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3d42:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8ef4b2ddb55mr759116b3a.1.1797304304063;
        Mon, 14 Dec 2026 19:11:44 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e399sm304648b3a.52.2026.12.14.19.11.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:11:43 -0800 (PST)
Message-ID: <e15f6454-cd12-429f-8d87-18b93a17db0a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:11:34 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/7] arm_mpam: Add device tree support for MSC probing
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-5-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204858@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204858@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20aff1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=ksrVa7T4A_5gCNfGVXcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: 4ScC8MuhqSV-lpnQFNBaA3k-VJHo_-Uc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfXzbkFdmXJ2hBZ
 Ur/K9kVFZjyHYzOL8EPHTEI9DopTfxueZl+Ew3ADAWvO+laR6bmGa7rqZ2q2Os6aQC9yGktztm2
 MYeTz2e1ZN3dvTTGfLXX1ZH9boPnUVsS4wYyY97elULMrcGH72bh3v7+tm5cutxBKVTd3ngyMEP
 +zUOMhCxe98aqYd9ICqMufAiLmyQTD9kmL7WvAGakDBt2p1ZG3UJ7ltHu+s1KZI7xD+iHf8BbR5
 KLuAbp4BCHpJw//UZpwdqoiMU77iwVfpPNrSbCqH3LfiGVmq1YoAfcSwSCLq4ZcGwCUC+8GRKt8
 mPy1vWXzIlZUGoCkWTqGPQNohsl2xBSnfj9eD+gvjZdV3hpVc0dFOxNJT6M5y7HJVj6sQjzHQdZ
 Qk0gboymaQIU2uyyy0wB1ZVdmEDv0cand/SmbxlaibjYFGXuHUjTpzPS1ReIEBzCXTgTCE+pvXj
 Ap4jE8C6HHpeHzzMWHQ==
X-Proofpoint-ORIG-GUID: 4ScC8MuhqSV-lpnQFNBaA3k-VJHo_-Uc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX0xTPO29uUv+q
 Nj4huthkcIbAqT9oTF0QD0nzJtDrxDFH1fwhXYmRGXVEW+2Rd0yf+Bmgce4JtRv3KPxy1ACyhol
 Ue7OszDFDB2q/XgbPs6EFghVXtOmnk4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012



On 11/9/2026 7:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] resctrl: mpam: DT MSCs all get id -1 and collide in
>    mpam_vmsc_find()
> - [Medium] resctrl: mpam: stale error returned by
>    mpam_dt_parse_resources()
> - [Medium] resctrl: mpam: uncleared cpumask in
>    mpam_get_cpumask_from_cache_id()
> - [Medium] arm_mpam: undocumented DT bindings and broken child handling
>    in MSC probe
> - [Medium] arm_mpam: broken DT parent and error checks in
>    update_msc_accessibility()
> --
> 

The v6 clears the DT affinity mask before walking the CPUs and removes 
the undocumented RIS child-node and phandle parsing. Removing that 
parsing also eliminates the stale return value and the incorrect parent 
lookup.

The MSC ID collision will not be addressed in this series.

Thanks,
Yin


> commit 6c78e8406d4a4b369efac7e14139c25fdb9faa61
> Author: James Morse <james.morse@arm.com>
> 
> arm_mpam: Add device tree support for MSC probing
> 
> This commit adds Device Tree probing support for MPAM MSCs, parsing MSC
> and cache nodes to determine cache IDs, CPU accessibility masks, and RIS
> entries.
> 
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index bea231dac7e66..78caa8ae13490 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
> [ ... ]
>> @@ -263,6 +266,171 @@ static void mpam_free_garbage(void)
> [ ... ]
>> +/*
>> + * The cacheinfo structures are only populated when CPUs are online.
>> + * This helper walks the device tree to include offline CPUs too.
>> + */
>> +int mpam_get_cpumask_from_cache_id(u32 cache_id, u32 cache_level,
>> +				   cpumask_t *affinity)
>> +{
>> +	int cpu;
>> +
>> +	if (!acpi_disabled)
>> +		return acpi_pptt_get_cpumask_from_cache_id(cache_id, affinity);
>> +
>> +	for_each_possible_cpu(cpu) {
>> +		struct device_node *cpu_node __free(device_node) = of_get_cpu_node(cpu, NULL);
>> +		if (!cpu_node) {
>> +			pr_err("Failed to find cpu%d device node\n", cpu);
>> +			return -ENOENT;
>> +		}
>> +
>> +		__mpam_get_cpumask_from_cache_id(cpu, cpu_node, cache_id,
>> +						 cache_level, affinity);
>> +	}
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Does the Device Tree path in mpam_get_cpumask_from_cache_id() leave stale or
> uninitialized bits in affinity by not calling cpumask_clear(affinity) before
> the loop?
> 
> Unlike acpi_pptt_get_cpumask_from_cache_id(), which clears the output mask on
> entry, __mpam_get_cpumask_from_cache_id() only sets matching bits with
> cpumask_set_cpu(). In traffic_matches_l3(), tmp_cpumask is allocated with
> alloc_cpumask_var() without __GFP_ZERO when CONFIG_CPUMASK_OFFSTACK=y and
> passed via find_l3_equivalent_bitmask() to mpam_get_cpumask_from_cache_id(),
> leaving uninitialized heap bits in the cpumask_equal() comparison.
> 
> [ ... ]
> 
>> +static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>> +				  u8 ris_idx)
>> +{
>> +	int err = 0;
>> +	u32 level = 0;
>> +	u32 cache_id;
>> +	struct device *dev = &msc->pdev->dev;
>> +	struct device_node *cache __free(device_node) = NULL;
>> +	struct device_node *parent __free(device_node) = of_get_parent(np);
>> +
>> +	if (of_device_is_compatible(np, "arm,mpam-cache")) {
>> +		cache = of_parse_phandle(np, "arm,mpam-device", 0);
>> +		if (!cache) {
>> +			dev_err_once(dev, "Failed to read phandle\n");
>> +			return -EINVAL;
>> +		}
>> +	} else if (of_device_is_compatible(parent, "cache")) {
>> +		cache = of_node_get(parent);
>> +	} else {
>> +		/* For now, only caches are supported */
>> +		cache = NULL;
>> +		return err;
>> +	}
>> +
>> +	err = of_property_read_u32(cache, "cache-level", &level);
>> +	if (err) {
>> +		dev_err_once(dev, "Failed to read cache-level\n");
>> +		return err;
>> +	}
>> +
>> +	cache_id = cache_of_calculate_id(cache);
>> +	if (cache_id == ~0U) {
>> +		dev_err_once(dev, "Failed to calculate cache-id\n");
>> +		return -ENOENT;
>> +	}
>> +
>> +	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +}
> 
> [Severity: Medium]
> Does mpam_dt_parse_resource() check the wrong parent node and rely on
> undocumented Device Tree properties when called for a child RIS node?
> 
> Commit "dt-bindings: arm: Add MPAM MSC binding" only defines compatible, reg,
> and arm,not-ready-us on the MSC node with additionalProperties: false,
> without child RIS nodes, arm,mpam-cache, or arm,mpam-device. Even if a child
> RIS node is passed as np from mpam_dt_parse_resources(), of_get_parent(np)
> returns the arm,mpam-msc node rather than the parent cache node, so
> of_device_is_compatible(parent, "cache") is false and the RIS is skipped.
> 
>> +
>> +static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>> +{
>> +	u64 ris_idx = 0;
>> +	int err, num_ris = 0;
>> +	struct device_node *np;
>> +
>> +	np = msc->pdev->dev.of_node;
>> +	for_each_available_child_of_node_scoped(np, iter) {
>> +		err = of_property_read_reg(iter, 0, &ris_idx, NULL);
>> +		if (!err) {
>> +			/*
>> +			 * ris_idx is read as u64 but indexes a 4-bit RIS selector
>> +			 * (0..MPAM_MSC_MAX_NUM_RIS). Reject out-of-range values here,
>> +			 * before it is narrowed to u8, so a large value cannot be
>> +			 * truncated into a valid-looking index.
>> +			 */
>> +			if (ris_idx >= MPAM_MSC_MAX_NUM_RIS)
>> +				return -EINVAL;
>> +			num_ris++;
>> +			err = mpam_dt_parse_resource(msc, iter, ris_idx);
>> +			if (err)
>> +				return err;
>> +		}
>> +	}
>> +
>> +	if (!num_ris)
>> +		err = mpam_dt_parse_resource(msc, np, 0);
>> +
>> +	return err;
>> +}
> 
> [Severity: Medium]
> Can mpam_dt_parse_resources() return a stale error from
> of_property_read_reg() and abort probing of an MSC with valid RIS children?
> 
> If an available child node with a valid reg property (incrementing num_ris)
> is followed by an available child node without reg, of_property_read_reg()
> sets err to a negative errno, the if (!num_ris) fallback is skipped because
> num_ris is non-zero, and mpam_dt_parse_resources() returns that negative
> errno to mpam_msc_drv_probe(), which tears down the MSC.
> 
> [ ... ]
> 
>> @@ -2392,15 +2550,34 @@ static int mpam_msc_setup_error_irq(struct mpam_msc *msc)
>>    */
>>   static void update_msc_accessibility(struct mpam_msc *msc)
>>   {
>> +	struct device *dev = &msc->pdev->dev;
>> +	struct device_node *parent;
>>   	u32 affinity_id;
>>   	int err;
>>   
>> -	err = device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
>> -				       &affinity_id);
>> -	if (err)
>> +	if (!acpi_disabled) {
>> +		err = device_property_read_u32(&msc->pdev->dev, "cpu_affinity",
>> +					       &affinity_id);
>> +		if (err)
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
>> +		else
>> +			acpi_pptt_get_cpus_from_container(affinity_id,
>> +							  &msc->accessibility);
>> +
>> +		return;
>> +	}
>> +
>> +	/* Where an MSC can be accessed from depends on the path to of_node. */
>> +	parent = of_get_parent(msc->pdev->dev.of_node);
>> +	if (parent == of_root) {
>>   		cpumask_copy(&msc->accessibility, cpu_possible_mask);
>> -	else
>> -		acpi_pptt_get_cpus_from_container(affinity_id, &msc->accessibility);
>> +	} else {
>> +		if (of_device_is_compatible(parent, "cache"))
>> +			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else
>> +			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>> +	}
>> +	of_node_put(parent);
>>   }
> 
> [Severity: Medium]
> Does update_msc_accessibility() leave msc->accessibility empty for standalone
> MSCs placed under a bus node such as /soc?
> 
> When an MSC node is under a simple-bus node rather than directly under
> of_root or a cache node, update_msc_accessibility() logs an error and leaves
> msc->accessibility empty, causing do_mpam_msc_drv_probe() to fail with
> -EINVAL and preventing mpam_num_msc from reaching fw_num_msc. In addition,
> the return value of get_cpumask_from_cache() is ignored, so if
> mpam_get_cpumask_from_cache_id() fails on a later CPU after setting earlier
> CPU bits, probing continues with a partial accessibility mask. Also, as noted
> earlier, mpam_dt_parse_resources() and mpam_dt_parse_resource() still contain
> broken parent and error handling for undocumented child RIS nodes.
> 
> [ ... ]
> 
>> @@ -2574,15 +2754,45 @@ static int mpam_msc_drv_probe(struct platform_device *pdev)
> [ ... ]
>> +static void mpam_dt_create_foundling_msc(void)
>> +{
>> +	for_each_compatible_node_scoped(cache, NULL, "cache") {
>> +		for_each_child_of_node_scoped(cache, child) {
>> +			if (!of_match_node(mpam_of_match, child))
>> +				continue;
>> +			if (!of_device_is_available(child))
>> +				continue;
>> +			if (of_node_check_flag(child, OF_POPULATED))
>> +				continue;
>> +			if (!of_platform_device_create(child, NULL, NULL))
>> +				pr_err("Failed to create MSC device for %pOF\n", child);
>> +		}
>> +	}
>> +}
> 
> [Severity: High]
> Do all Device Tree MSCs get msc->id == -1 and collide in mpam_vmsc_find()?
> 
> Platform devices created from Device Tree (both via
> of_platform_default_populate() and of_platform_device_create()) have
> pdev->id set to PLATFORM_DEVID_NONE (-1), which do_mpam_msc_drv_probe()
> copies into msc->id:
> 
> drivers/resctrl/mpam_devices.c:do_mpam_msc_drv_probe() {
> 	...
> 	msc->id = pdev->id;
> 	msc->pdev = pdev;
> 	...
> }
> 
> drivers/resctrl/mpam_devices.c:mpam_vmsc_find() {
> 	...
> 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
> 		if (vmsc->msc->id == msc->id)
> 			return vmsc;
> 	}
> 
> 	return mpam_vmsc_alloc(comp, msc);
> }
> 
> When two DT MSCs create a RIS in the same mpam_component (for example,
> multiple MSCs backing slices of the same cache, or undescribed RIS entries
> placed into the shared MPAM_CLASS_UNKNOWN component during
> mpam_msc_hw_probe()), mpam_vmsc_find() matches the first MSC's vmsc because
> both have id == -1. The second MSC's RIS is then linked to the first MSC's
> vmsc, so mpam_ris_hw_probe() and runtime configuration dereference
> ris->vmsc->msc and access the first MSC without holding its locks, and
> mpam_ris_destroy() later performs a use-after-free write in
> clear_bit(ris->ris_idx, &msc->ris_idxs) if the first MSC was freed first.
> 
> Comparing vmsc->msc == msc in mpam_vmsc_find() (or assigning unique IDs to
> DT MSCs) would avoid the collision.
> 

-- 
Thx and BRs,
Yin

