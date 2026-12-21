Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862911;
	b=MSRZFFuEJmEWr9Z6dvN+iQavK7u4EZAu9fU9W56VErm58n5Ms/vM9W7HBboTMVfBSgJJ
	 oMfhBJ4fLa5UMh3ftIlZ41YB8HQCrePy6BLnkxXwD8Oths1F2ftpp107IzGf5t7SBiDkn
	 BPZxf866NRiqWOmIE+HetuugtUGNCUhbQDD+Aw0k/vm5EMhSw2MKJlRXtz8H5hi5bHnYX
	 5UGryMCfXrvgvr14PTScvKEdSRR8jlHjvgIkrKrNp2x3iqZfjrXDz3QUPxFmPgb3mFtoM
	 F8wUuJsolNpWDZcTz+BOynhr8TIxj5FvK6k0ISHdYaDN+MWFwo4YC/2MgXeHuKpt8CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
	b=tncJgeaCYdKHOipMGtVRtMmZbzMIH4VEMqLhPtkf9YSaTa/LAAYeGlQ1kPKNXYGKHqz3
	 su4WnP5S1oEBm/wXkism4W451eVufO2aYFw7/4oQFrS/Y8sXy5xp+MIF4qCDWQqIQO+ta
	 vYS5SOroTqeKs1e90p7j1j1O4TSkrtjJfKcPPF+P7owyMFsAiDFsgkBXtpkCV9lJitUFA
	 lb0oGG4rHoK0zD1+sfvb7fY+84Q6YMtbwSwPJBAnivhZSQU5B/rU3uRSvVAXi7u25+EPn
	 QD7m1bAScw2lEg7Q8T92++d+0lhvb4b1x99vxE5JNQttWu86o35Y/rucSfTQO50JekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LN50Vdhz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B6C606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B6C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LN50Vdhz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV4L93247615
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:21:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=; b=aXnLUm0YRs56LOyy
	mJKJRuHiAHqqM2Nz2sdyNEmicYXWxTjUm+eIsFk2T2pv6rnvCqh53PaEI/4Nub5l
	T1hinDofhui3Zi/EPjeBj94ZiSksQSoALxXoFrEA/dE9rpAQnDHEVJ+yhmgNPcc7
	+/hgO8wCeTv9AkdOwWSkNeRC1IP7jAtgnqox6l5w/KIUHQs+3IJiG6ErTKSZFsnl
	TqzrOqG6qRRALIWIvUT+VICt2UqNwmPdYIZtGXP5If3J5KZZ+n92A0lDnUpGkRJ+
	I0+tJT8hJMMYnpbOI2AcXktOeGLtzflc3h3Ip9wgMMY1J2ucur/Cu5y2v16Qy9rp
	obIbmw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189hrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:21:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so606298a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797862910; x=1798467710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=LN50VdhztZlTlMG1/RZxo2ml9bnya2L7uTEtRCDdYWg/bCXH1SXs4F95bCpRZMPIyJ
         g7iVXDjnum07ELGg/PwxIn33cctfCpZrXnRDzjKyhNTZq3NoX7LHfe1RNn8OT0knGmw6
         7EoFKOcjOQe/QZkTUt+c+Zo4OQigCFYmmEh3KbjxarpXCdtK1281CaDc3xeM6to0ROsN
         syTMWijHS23J0WB70YCIQjOoR25EFekJp9QoLBTjlWUxg6mbsh3iWRSKs/ihbx07diro
         uNBQB8cuAW8T9DKAEbrC9mrcSBWIvdxxCv+UV8IFQVRfd64iIGJX2HyPJLENBgD3hJID
         cj2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862910; x=1798467710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=byFVnchpUZnSBu8tKnoawBHVrP82IKkALcRh7Dbi/qPoZqi8dnn4Pl4wqGDyD6bVI0
         mMWUBXOvwNDcNqyqvN7ICjrvjmODEJL59kfkeQjqndpH/RJeaGnPms7pFDLU7tUmdqZe
         lBZWQ5fGhl7ZfBCzWaHmQDCOBnlKDO+GmPNcZnGHi5BQxv9q5xp/Nr7yqmKD3ToLkpiu
         Qnn8Cq0uPEwtpq2k+ZNG2w7T0jQGNOfDrQj5bNdO0DAFZizRY7OXXfcDgIbK5YD+BkJC
         VNf1xI6LJr8bOxiwqEez/QsGGZI3oLExSwsx1IsbMLtdi3xzjoHmQcEhdeom2P366b/l
         WGgA==
X-Forwarded-Encrypted: i=1; AL+hErGEPmvP65IIVu6V3rk+Rp+UlL47+IwZa90eas1ctdY8WJTkk/Sruhp/7a4mC2wGiSO+evvGBKW42XXkZ9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpTjplGSZj5mAL9e5hCmi17w1jJuKf1Q1oCrWWu36K8ds3DIVj
	cFqdaVz6ApYKpx9iZBxRDqjWvMTD8iOyFl7RaWpvbZ83L88xNr63n3mZV0PFmpoO2WhfKjMikNK
	l3RO6/bRr/r3Lfb1w/fClbbG4kUYzGgBwRjGXMKsxBUuYtPY5CpnB28K0rSRxfHSo4KE=
X-Gm-Gg: AZFdTZcKQEqgN4zuWKiScPuYKekj5GXBZnCXDq4AFQY7lRROIKRBwbC4ew0AfcBsthZ
	O0Jivf14X0MVatuFQ0kQGdxy6deA5nnK9VbaBQgjWoyGmbHi/Ar2zbBEmpCDR7EjBto910kjCGR
	1+xHWhIQRNrQ4LV7LXjNO0Sr7SYWrBceaMZk2wf/Jmo2M5EtU8GvQr+fjttRvuS5PiHDSHleSzc
	g3ekaMCXqdlA00g+Q5nWfLnlMWGDyMdbyUf/gPiBxRSJH4AuX9hZ0XNeSSJju1SmJY+8ouTFyAV
	neShEVzGXdsAEs+K3inDW20rSOS5tzRnUVNCeLuez2DkWVu5uRhUdGk8ZY8DhXmfrUVlZgB8rex
	gkQs4LEFhLWrsJHgsaudQPq70XtnZCQ4JZjbF4ZkW1z+/s87D2wkcHwFMID/1YoNI6H/4NNM7Ro
	d0RqqlNTqFw9AmJbiflSuwaphT4xmXwFj9eJkGVXXTxXg=
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906398a91.41.1797862909328;
        Mon, 21 Dec 2026 06:21:49 -0800 (PST)
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906382a91.41.1797862908772;
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm10560297a91.12.2026.12.21.06.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Message-ID: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:21:42 +0800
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
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zuZWzdeOO1nTyaJ6D2NmBYWn20-T2co6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX8rdqcW+GPusY
 rwA9s6IhtNrReDKa2YLnDhDtCwG8vuq7URsIGUQU6qI030kUmlf+674sjZfsFDPCz285N3QnBRZ
 Yzv1tQIC/qI8m90CbwqFEt8l6tBK1ek=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2935fe cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=iRaq9atocQxnE3erAewA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: zuZWzdeOO1nTyaJ6D2NmBYWn20-T2co6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXyq2ZqMmSDXoe
 2bQihhFYdw7zdjPUeE74dqKPOHO8fXwL5egCDdHkuSmswn1GVTYDTikkmhcgpVkNhtqTOlYzGqo
 ZfCYcl8viMamOIOs6IZLsFw+hDmLX+oev2MkQ5DbaDR2lHhUzQNUnmGsMkRGJlyLyYeAiJR4G9F
 QzAoAWHLYgDMXJHbu9Yi9Uv+0FfjAgrNFON8H9Wf8SCyRzUPKBGj9uZRzDOSW4WpfQKvVFYm6YK
 uDxrFPPGzDJSvIjRUWpmSBcmB6BLK0S4bPU1bQSsSbNY0OhkdzcVE9FbrqMPNpMV6Y08/F1TmCf
 7I8HC1eUE+rRp8asxvC4QNJWLOcdDnX+Ar9/U2nux/DS9L/O/vP/ZvA6k3reNP1huQu/27WysBk
 VY+Y7uxO3Se8F9iFhxIsLRRm+/Ou1B2YVOI2d7QkRdhUAS8C+LxfRam/JGmd9wVlXvAhZt2L4Mb
 enLyoSLYdmTpJBSZNOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035

Hi Ananthu,


On 12/18/2026 8:38 PM, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
request") instead?

My v2 test [1] only read scaling_max_freq right after disabling boost.
At 6e39ba4e5a82 that value is still written directly by
cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
value. On SM8850 with performance:

   # echo 1 > boost
   # echo performance > policy6/scaling_governor
   # echo 0 > boost
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   3916800
   4185600
   # echo performance > policy6/scaling_governor
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   4185600
   4185600

Could you double check on your side? Sorry for the confusion in v2.

[1] 
https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/


> ---
>   drivers/cpufreq/cpufreq.c    | 2 +-
>   drivers/cpufreq/freq_table.c | 6 +++---
>   include/linux/cpufreq.h      | 2 +-
>   3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..994888e16708 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>   	if (!policy->freq_table)
>   		return -ENXIO;
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, true);
>   	if (ret)
>   		pr_err("%s: Policy frequency update failed\n", __func__);
>   
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..2650fa98c263 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>   	return false;
>   }
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>   {
>   	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>   	unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>   	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>   	 * it as is.
>   	 */
> -	if (policy->cpuinfo.max_freq < max_freq)
> +	if (forced || policy->cpuinfo.max_freq < max_freq)
>   		policy->cpuinfo.max_freq = max_freq;
>   
>   	if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>   		return 0;
>   	}
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, false);
>   	if (ret)
>   		return ret;
>   
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>   		else
>   
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
>   
>   int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
