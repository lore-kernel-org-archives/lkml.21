Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292179;
	b=SnHMC9ZFjRk18zwnoafe5yw9SP67TzaigXqtVU/Ws+1szqiemu8tAQoIEIIgm7FNg/oM
	 8p7mlaF16zuqvuSvvCFKd/AdsXcTBm2QMapTZpvfBhEnOpThTm3j7KvGSWGM9vIQ+OUUY
	 hVfBUTXSZ5Tk8bIZaTZ1Zq/A1FwoOFRjlVPGmPliXi7wbqr/yAt/KBPF7mMmprC7tKOm/
	 vPdZrNliKEn+H71EaR1vu1JcErc/otfjS799oL1HQxWDddlQMJ8Xvz6V2IHWt2X9khfkS
	 LGCIszt/jfhXhr/y7BjrH7gaipf2LY9LU8bUxWbIcsX+JMmSI89yLibd1EgcgOCT+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
	b=ZhbbkBeat90CilrZ6iI+4W7HGS8HP43MdSeCAYCCvek1/cDGxOTZKJLrnupDhghKU+bn
	 huMucGHJyvREmbsqqI3TNnW8JsS5KmC0bPvQ2elRBzE1KzY7wGfjRqyup7K9ijt6aGfI3
	 OZhsp1Nx9LQlg1n77rIxvnZ3V5/rna2PcBCaueOHrslamrMl2k0Z2GfQTLmpxLCQd6dur
	 23tTba1U8RWC6EfYABLsFcY82xXTF7UguLrP9s/Yr40aChdwnSBnbUOWz51q4MzU95zBl
	 9DXFsIMtu1oK04agjUxcqub/muSyOreK+LF/9eobcbTZz/w5xEwZryShRhArj8PkT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2PtEkPv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45B5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2PtEkPv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD74qn2419696
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=; b=Lo20ZicUOe5FqcfH
	Pjf8z8/FRyyqGWnBAkEd53c/umS5JfIHQPLbV3CQDuFteHlmwjQnjnOUx+eMcKJ1
	34tStNM5K9TVlnl1jsc42nmyZmcDGKe8ufnhZIu8Pa8CjeNCkyag67JL30r5ckoe
	XHxs2ud4654BXuBtiU0N2MOmZQiDEhHHbOuHyzPgyRkNMk7vm7GH04eukYs9ziB3
	C3bIMTFk/IIoLSu46S+Ddmr1MZ1D5OxJii7E7tmWD1n33L43xyZjEEU5uzM+4PmK
	RHM9dxTDo9RGe/r6f6FlqhQO0G0XtCfLfh1EO/L1INm/UCMlPy9BupAOlEHX0M0r
	9mfYRw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k68u91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:36:17 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso3077198b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798292176; x=1798896976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=C2PtEkPv2ypmTRn/Yp+lKsuIhYgZ4vLDn/PYEd/wVA30JPyg6MGUGhYThVM5IUeCho
         usmMKWVGBMFWTI8ncOdwz5KCDOhRfxsOAIGlj+5pOjA1VNz1QHb/3YdnAT+vWpOqpHUT
         4m+WGy+6d0C5dSSpbgkZ3ifQfNV0DQ9guACR/v+LP7cXabggGakQhdUiqCMi9EHOEv4d
         dUP9RHYAED+4HCo0l0t/CNu82w7wHQloJuuGj2HoX3HRdvNWKIoeZaCkFDUjkPtm5CQx
         YlJsoPA4w6W/wpbvUVwt63vgzTayu2QRN5TWauFqUoIaZW7+Fm0nB7kkJ2JxbKMkQocZ
         kLAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292176; x=1798896976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=bgplubIYwfN8cuWpJqHLTKv+TrbjXTmlnwj+Lv3VLZbLApo8tNJ4bqJPmlzGwsEtbE
         Sx1Bgz9xiF3DBye8xvHKfiThVzf2WCRzlbPQUSYNrXtmfPquYCx1S0V4rogAR1RJm7it
         5RsEfIFYAdheXZQn85pDszKLdn5dmdNaKx71dQolgRm4NmyHXgZk7BMqgdCYczlhLLfA
         XGtBfbwNF3nQnAM2rfcOzaXOjqO3qqFb1WgFlCCmJ+Qxh0IGH75tMt0q1hw0qfa5+UG1
         ZEzTXWUPvf7a9YH0HhBw/mhCpYsFKO3sHbU5DMkNjp20mKbtfw8+/UF5nOGFexu/lB1e
         Uhyg==
X-Forwarded-Encrypted: i=1; AL+hErFT6adG4GGMHPSmNFG0zL0UqJPOAGpOF1ntl7JaGO8muUn8dfskwX05NNTdZpv3OBkuxlNWhuCea0R3cT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2/eiJy3NJXVeZi/dn5HX28g26SlSvGTXDzQlv8ijeFuJj9Zhb
	7TLvjn8WwUe4yblKyeDuHyX/Y55JDrzxfZKv0DrRlgWe+qsZiI065Ts5DuGz39wtRQgbgZQxfPy
	tJ8EYwk0sHnYBkQ+uEGM44sL65H/Sx+K61G22DFR/hT/o0NiDNwPFFhKUxpU/b/yrdvQ=
X-Gm-Gg: AZFdTZcdH4nNevYuwTkbWnigsRYLLTIOw4Ipx+Djty/4MmKCRvhREx4hmPy8i73Ck0E
	Suyz/IlIoQwZZ80AhXkmJXUkB63QAfy3kqXDUUlbDPXuWDcezi6eWro5QMUEeGt6Mdehzgr1si6
	LTC12t5yuUOnOHahJgtjyZPr8moyuZnzdpaOtGFxbx0MO606z1vX5LrxHQr7jrEwGEQitwLcs07
	qFwFKm/DPslugOcmKlh40I4hd328K4D9+RgWOuan1qUzqM29gIiLG+wmPMLtcxP/W2SvbZp7TiR
	nXyV+deltEKIwjWfTuaJvhXLJIwbh358EB4noN1zATZ4pQ5P39v33i/JnlNt0l0TQaDFSah6Xyq
	8MICLnx9hw6/1szFbaJtrdZjLAA/h5fg/rRyQ8N18E4EFpF2Kf4pYm0GrW6Fyopx8HvwgftW7qr
	SRcE4Z4b3Zu7dkHAyaFiXDNgFOp/bipVcqbp/CiE+5
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752244b3a.32.1798292176279;
        Sat, 26 Dec 2026 05:36:16 -0800 (PST)
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752218b3a.32.1798292175746;
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16514500b3a.53.2026.12.26.05.36.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Message-ID: <9d389bdd-73d3-4091-9765-59e75f4557be@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:36:08 +0800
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
Subject: Re: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
To: Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
 <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eOUqPEsqNBS8-f9rVgg2Ni1DJ98ukrXo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfXze8ciILmTNM1
 p8JK/+NL2i1oxNGpePD809LLCXw+cSJw9/YbW0JEpJUpW9idACU/8/qakk+vWOG6V1t8t57sDhj
 iWzFy/mT/PG39YQD2Z1y+LMtj0U0d8w=
X-Proofpoint-GUID: eOUqPEsqNBS8-f9rVgg2Ni1DJ98ukrXo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfXx35NwIJPoapd
 ArjdAKi+vOEyQkqjOGAPGKGrLOOohD9NIrByFJPeqyIiyY2p41iAqEVMuBm8LLBMRRP3PSxusl+
 mOQO199av5h/ntuH/Cd5hZInqm4BAwCQoFWtFvheF+nIem5dUbwZvAPzTSCcwqo5NGyLmkWiERA
 un8EPCYbAp/SUyIgvblNDAjs9CIYI0BWkBiY80KOVYvn+dlSYAolXrdNS0AhaydqyVqKKYaG6v2
 hMdwLWihFTWoIQl2uVTqIepiIBRI4N18ITqdR9AdJ+4qi1mXpqMgvbXZeg7sOT8XAJcY3Vi7f27
 7iQAvVUBV7n5C4c2JygIFOnVkhKdx7Trpktnwi3Qee4q5qi10X8eClAuw7oBI6lcxrzR0eYtrAw
 9yc+OzRvLjJ/TyX/LTtkAL6745ZpmVA/IsOikqW0x3JXFbtWeyCXoiN0Gbi+5uRMFtoGQMLM+zF
 anuGdKMhljs085gKX4g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b2fc2d1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=lb8xluMMaiPwykRkg34A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260054

On 12/24/2026 8:20 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> capacity_freq_ref, the per-CPU frequency-invariance reference used by
>> schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
>> If boost isn't enabled yet at boot, max_freq reflects only the
>> non-boost ceiling, so capacity_freq_ref never learns about boost
>> frequencies for the policy's lifetime. Enabling boost later raises
>> policy->max, but capacity_freq_ref stays stale, leaving schedutil
>> unable to scale utilization or target a frequency above the non-boost
>> maximum.
>>
>> Seed capacity_freq_ref with the highest available frequency regardless
>> of whether boost is enabled. Runtime enforcement, still handled by
>> policy->max, is unaffected.
> 
> 
> I think this deserves a small addition to
> Documentation/scheduler/sched-capacity.rst
> 
> This also changes the original CPU capacities on systems where
> the relative boost headroom differs between clusters, even if
> boost is never enabled (as discussed).)
> 
> Maybe something like
> "The reference frequency includes boost frequencies present in the
> frequency table, regardless of whether boost is enabled at boot.
> This ensures that CPU capacity, frequency invariance and schedutil
> use a consistent reference across changes to the boost state."
> 
> When boost is disabled, the resulting reduction in available CPU
> capacity is accounted for through cpufreq pressure. The original
> CPU capacity remains unchanged."
> 
> Documentation/devicetree/bindings/cpu/cpu-capacity.txt
> already implies what this patch is doing
> "At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
> Although arguably even that could be clarified now.
> 
>>
>> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  3 ++-
>>   include/linux/cpufreq.h      | 14 ++++++++++++++
>>   2 files changed, 16 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index e51fc9f5e976..dd5bd1b73c43 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
>>   	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
>>   
>>   	for_each_cpu(cpu, policy->related_cpus) {
>> -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
>> +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
> 
> nit: I don't see why this needs to be in the for_each_cpu()?
> 
>> +						      cpufreq_frequency_table_max(policy));
>>   		freq_inv_set_max_ratio(cpu,
>>   				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
>>   	}
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 17beab6eac69..67629bcab646 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
>>   	return idx;
>>   }
>>   
>> +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
>> +{
>> +	struct cpufreq_frequency_table *pos;
>> +	unsigned int max_freq = 0;
>> +
>> +	if (!policy->freq_table)
>> +		return 0;
>> +
>> +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
>> +		max_freq = max(max_freq, pos->frequency);
>> +
>> +	return max_freq;
>> +}
>> +
>>   static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
>>   {
>>   	struct cpufreq_frequency_table *pos;
>>
> 
> Another nit, given this is the big behaviour change, I would've swapped it with 3/3.

+1. Besides the big behaviour change, there is also a bisect reason to
swap them: this patch is what makes the stale pressure Dietmar reported
on Juno (102 instead of 79 [1]) visible, and 3/3 fixes it, so with 3/3
first no commit in the series should be left with the stale value.

[1] 
https://lore.kernel.org/all/2f7f671e-eace-4a6b-8a0b-20151f81d34d@arm.com/



> Arguably we could also add:
> Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")
> 
> Most of my comments are nits, the actual change is the right direction FWIW,
> so even if we will add the rest later on:
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> 
> There's also an almost philosophical question about what to do with PELT values
> (at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
> to the 'old scale' indefinitely now).
> Let's leave that for another time/patch though.


-- 
Thx and BRs,
Zhongqiu Han
