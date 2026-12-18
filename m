Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569793;
	b=jviUqG2EVpD8L9jPE6STC7fxsJpLhy+eDO9k0WD+NKhLZV3cmb0ZMyzgy8fIwueJAGvO
	 9dHNf2ga6mFowtO1XN9mpbB8VydZeuGWx5DMsrl2oV2hcb0kkFv91YEe44UbDs6TQ4UN0
	 dDrqJqKM7JQPky8ZHzcY8msdhofVjiZBdrdoup4m5jW1CEwlmfqxDVq+U2z37kD0ZGY4x
	 +DbI7hXaRuc+zeX43d2Vr1R9G2MkWyTuNBBT+LZE+icA7PE+SM63geFX8rdtGPEohOmoT
	 3uuryL6V86jgcb+6sgqwmQCx84jdEwxfUUKHSCR89b351l+T5IwWEDwZ7twzyUU8Rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
	b=IbCiTdixDucsh5xeB49Z7wL9WrNo9/Z/OX5l0fGzTRmj6Z1Q5pLQ9N9LkkMmSGFziZbQ
	 gPNhapjDoToBSA1RDiCkzZx07af9fhOe4Bjv/U6Y0tlZgPkgQ8GIAEOiCOWjaCq189F6Y
	 mwjbc3o5pPPij9V4CGjZq/baCTA5z96p4jXV/3q9srkbR4HLQwSqK+6199PnwSUJ4ZhdP
	 qv9/Kq8UmTQj9AHm/NewOKjI3kK+h0ZSKj1nWrgQtZbphobTJtGEfMdiaLXwakYlEaJQm
	 dPIUwqED968vxOzIAVLgWIfH49+O2r8KryjqcnyMI3k6DV116EO3/Y06ObxCSKvNTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3RMZp33;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kj/3x30i";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07D4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3RMZp33;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj/3x30i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJIt1313416
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=; b=n3RMZp33cZaaDkqc
	oWN+8m12baw93/E6c2821BkCMglPM1LNeNFnLfEcnsWYIeSipYJ21wnBL6kUTK0t
	FCpVyk2FAWIDfiqAOgoZr+CT57dPYqumXWAsNmVODIT10xLFzVi6NJ2BE4ojoMmf
	toPIPlArnaf0gB4zfH3O/Uq8Xpluw3B7RZ/Wt3B4EA1zgwKs+zfhG0BC48PaN3JP
	nZ4Pl12ZYZTmVLnA24F2Z8nBLk1MXpsWPQPqSPJBZfAh3erY452L4wIXkmNiAGV8
	IBCx4fMSOi3k9Z5NvaJVYnD+4nTd20E0ZM8R6A4HMGTOvtRTeevKOqCnUvWg90eU
	5KY41Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6b5cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:56:31 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1169109b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569791; x=1798174591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
        b=Kj/3x30i2XgCqo6+AQ6tTgSaGEDEop0ouElh+a6/HCyq7e1XX6tmTsBgkBAqM+iJLV
         KZPjd7WbYs3mSowCWgW30S5CM507n77hNDN4nzhiG8V7rpSDMmoBk8up5qKy/OCIHwbi
         q/uWCnqLNVIgk3ca8nhTL5bqKhjbM+SuzxeuTkPextOA/Qsj7nWRHjedYjGkkieHgqMO
         3nvJY2QdVF+7eiWK9vbGJ2FzQ5RAe2OVh0x+q0E5R5qSOj2DSbZX5cLRMhFSfSjYLCQH
         8H+3S566ZA4SV12VeL6DD7+34+EaxS/zN25NlPBc/BhQYtoDm04iaAAxygD463c9gGXP
         vWPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569791; x=1798174591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
        b=CmjlIhDfNKpZ3kYy26/dEoVYQoDiXYgWzyWdD2tkGReFn2wzjxESQxf8N6+efZo2Pa
         fgXcCO2cYUmPItic6Q36I24NGe0L52pUI78BrfyZ81HXTd7hyLlMRI8OVqgYGNclxEQA
         vR9+6M+lg9MA1dUPDXnQ/LbnMrBhvCEYpkerxK4x5aRmuI3vzXYXmoY8Zgjd3w3ely2x
         DeCSy4MqS0y0m+u6TuGOQvgtV2rBU7ohWeXa034nZGit6jOzniNznBLt3WpZdALnImz6
         Li+gXXEeWECkncinFvIuDTnOqvhqAUviBFlx7ox7rdbK4eiTlYoOfrfWOMTy2nNx/wfV
         UuhQ==
X-Forwarded-Encrypted: i=1; AL+hErES40cUjFVMZtJF58V23f/rgfmsfE7MZ5vn0J+2eR5I+TxvCmovxeCx+CCQFEqbAnfdn5sDIhp4V+485Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXYGpNgcRiAiqGu+gz/BhXawpzTAEswbc2blartxuSGJ24xSsY
	lPRZyRWaPqhaGVBp7zGlxxV89d1TURq+wvUxLNBJPmVTTnYeNbBJlvLNzvkJH8Byjrd1xHOhb36
	Z3K+zC5vLl9Wb+8M3KZ5ffsRvjk/9EZ1CEmgROkNizt0Vso23vSp+Mj7LIsDdit9USpI=
X-Gm-Gg: AZFdTZedYOhkVjPFiSmBVoKZVpgdcQLvCA2bmN5gecs9dexOGh6qnDTl7xluDoGivxp
	3Ha1hFGTlmZ6WyHpc5HzlnEKbZIOI5phXFEtx3sFyP+jODfzOd0q/giRy1oDUj3jtWMnSq2UOIQ
	YuQGqf9AfSs7Vbg4K8B6l3/5Z3vxV7igr7dY5WdASq0CO6zknPEaaCiHxYrFGVkpLbrbAlMPPtJ
	zVBj1AhlH+20zAJg63MDnLrmYPnLgmg96XoQ3m/rAi/REIN2TACy5NTqwdRfv5D86whuSbRPI8z
	TGa2zmRpF3xA7Se2/slRF5x5l7YyMDvJGkcvJXzxz+odRwCff6AD0yAWK9T5cE8G4Toe4rmT3Vs
	PQTLDH9C+RHTJ62vceKYAAME+h5xVAMmJ4klQ2hly5T1n+s8Xs/5uwfP+4neWcIJtTef+DwsqIt
	pjer9X6O4zdrt5lA==
X-Received: by 2002:a05:6a21:918f:b0:425:b82d:8138 with SMTP id adf61e73a8af0-429e2b06feemr3970116637.0.1797569790618;
        Thu, 17 Dec 2026 20:56:30 -0800 (PST)
X-Received: by 2002:a05:6a21:918f:b0:425:b82d:8138 with SMTP id adf61e73a8af0-429e2b06feemr3970094637.0.1797569790135;
        Thu, 17 Dec 2026 20:56:30 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf9a00esm7816553a12.30.2026.12.17.20.56.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:56:29 -0800 (PST)
Message-ID: <8b5e4cea-b63d-4faf-bbed-32901ae0256d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:56:24 +0800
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
Subject: Re: [PATCH v3] cpufreq: Do not mark the highest non-boost frequency
 inefficient
To: Guo Chen <guo.chen@oss.qualcomm.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Lukasz Luba <lukasz.luba@arm.com>, Pavel Machek <pavel@kernel.org>,
        Len Brown <lenb@kernel.org>,
        Vincent Donnefort <vincent.donnefort@arm.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfXx9ByANYb1D7B
 sHQIaHUN0mfeR76MUzj3zyk0kSQK7wX4Pz1io8X4d3wP4bGx4LkJHSSuYdHVdtl7KWjw19VGOpf
 rg0hVHML3nbp62c4gwzsoJ4b+7PZZOJytuX2vrRF5Co5gz/WMV3OrcCXzTp+msHofK64yjj8CAy
 pDsCdZofRTM9YUu4KkYMCuEna5gfbfeODirRmeSeYSvtmcOVXkSVbOs7zq7edyqG94c2iGSTv6b
 B3k993VFHL15zLEmvrNSFPAAyKcpRb4h94kbZmOp1YcLhResrLWoGStICkdpfUR5rfzfayAIF3u
 WGX1rrCJHxucxAZ5n/4baqKO0pXw61yzz3AHinjYQ0uLU/LCwQst0IRWf0ufI+W4xL1mJv1yyUL
 9mx5X2Os3DmbdR3xoTNN3E7kogaxQXR6epNA8BQYIcL4GPQ6hHKiC6iNMPxlw6V4nEx7ArbcP6X
 s+IDm1D606E50b6n5BQ==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24bcff cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=XX4ZYp9WcqkVbk9HTz0A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX3kaUHnGg/xw4
 WrRjx592iLOPEd/NM0oFOYMMamCNnnwGplQKhw9IOqk/SoVQJVoG7tApWsO/3Yq1PP8bwnj/jZu
 JBvmx+6DO6oW3quiUDvF4kE8SISmZY0=
X-Proofpoint-ORIG-GUID: qZYjeVoSR4LPambgWMxnoGjt6eH_AwhJ
X-Proofpoint-GUID: qZYjeVoSR4LPambgWMxnoGjt6eH_AwhJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019

Hi Guo,

On 12/17/2026 6:30 PM, Guo Chen wrote:
> The energy model ranks the whole frequency table, boost frequencies
> included, so a non-boost frequency can be reported inefficient only
> because a faster boost frequency has a lower or equal cost, e.g.
> 
>    3.9 GHz  4.0 GHz (cost C)  4.1 GHz (boost, cost C)
> 

> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index d3d0d9d02aa4..5dcbf0ed403f 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -1131,28 +1131,42 @@ static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy
>    *
>    * The &struct cpufreq_policy must use a sorted frequency table
>    *
> - * Return:	%0 on success or a negative errno code
> + * Return:	%0 on success, %-EOPNOTSUPP if the frequency is the highest
> + *		non-boost one, which is never marked inefficient, or %-EINVAL
> + *		otherwise
>    */
>   
>   static inline int
>   cpufreq_table_set_inefficient(struct cpufreq_policy *policy,
>   			      unsigned int frequency)
>   {
> -	struct cpufreq_frequency_table *pos;
> +	struct cpufreq_frequency_table *pos, *target = NULL;
> +	unsigned int max_nonboost = 0;
>   
>   	/* Not supported */
>   	if (policy->freq_table_sorted == CPUFREQ_TABLE_UNSORTED)
>   		return -EINVAL;
>   
>   	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
> -		if (pos->frequency == frequency) {
> -			pos->flags |= CPUFREQ_INEFFICIENT_FREQ;
> -			policy->efficiencies_available = true;
> -			return 0;
> -		}
> +		if (!target && pos->frequency == frequency)
> +			target = pos;
> +
> +		if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
> +		    pos->frequency > max_nonboost)
> +			max_nonboost = pos->frequency;
>   	}
>   
> -	return -EINVAL;
> +	if (!target)
> +		return -EINVAL;
> +
> +	if (!(target->flags & CPUFREQ_BOOST_FREQ) &&
> +	    target->frequency == max_nonboost)
> +		return -EOPNOTSUPP;

CPUFREQ_BOOST_FREQ is static and this is not re-evaluated when boost is
toggled, so 4.0 GHz is exempted also while boost is enabled, when
4.1 GHz can be selected. With boost on, LE 4.0 GHz now selects 4.0 GHz
instead of 4.1 GHz, which is faster at the same cost C.

> +
> +	target->flags |= CPUFREQ_INEFFICIENT_FREQ;
> +	policy->efficiencies_available = true;
> +
> +	return 0;
>   }
>   
>   static inline int parse_perf_domain(int cpu, const char *list_name,
> diff --git a/kernel/power/energy_model.c b/kernel/power/energy_model.c
> index d19a65461ae8..ca4b369e3e07 100644
> --- a/kernel/power/energy_model.c
> +++ b/kernel/power/energy_model.c
> @@ -510,11 +510,16 @@ em_cpufreq_update_efficiencies(struct device *dev, struct em_perf_state *table)
>   	}
>   
>   	for (i = 0; i < pd->nr_perf_states; i++) {
> +		int ret;
> +
>   		if (!(table[i].flags & EM_PERF_STATE_INEFFICIENT))
>   			continue;
>   
> -		if (!cpufreq_table_set_inefficient(policy, table[i].frequency))
> +		ret = cpufreq_table_set_inefficient(policy, table[i].frequency);
> +		if (!ret)
>   			found++;
> +		else if (ret == -EOPNOTSUPP)
> +			table[i].flags &= ~EM_PERF_STATE_INEFFICIENT;

On the em_dev_update_perf_domain() path the table has already been
published here, so this modifies it under RCU readers such as EAS,
right?


>   	}
>   
>   	cpufreq_cpu_put(policy);
> 

Also, this still does not fix the case mentioned in v2 where policy->max
is capped by scaling_max_freq, thermal or QoS at an inefficient
intermediate frequency.


> ---
> base-commit: f1ac44c32cba88ad65dcecd4a279661d14e93651
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> change-id: 20261029-em-rank-boost-separately-a7e7c7d78058
> 
> Best regards,
> --
> Guo Chen <guo.chen@oss.qualcomm.com>
> 

Sashiko also reported some issues. Please have a check.

https://sashiko.dev/#/patchset/20261217-em-rank-boost-separately-v3-1-77890e92fa36%40oss.qualcomm.com



-- 
Thx and BRs,
Zhongqiu Han
