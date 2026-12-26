Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293535;
	b=kRSHzzjqncTOT/NUyfD/nWmGq/4lDgD+zI3MXmAVmgSJ6kzG8OE+aT/gXtOPvlNX4myh
	 TjM2rSbFj68Q0Pn161LC5vGvaL9CCeU0d9K7FakTweNsrUmcRqVRb8pTvvkRXpPezd3dJ
	 TmWgyQOttMYlbhXXfb4v2C/I93bkyCnk6iY4na8SqEfbDbXMj23gv8O/24u02PK8pZOHt
	 +WYinJ316Gz7KZkf9Iq6h4PUAhIsoTi+UwekESsDzI359EckjIazp0TEJ+EXrgP8BaqhK
	 USkcKrjIaKXn1N5aORsaSaxBbfOtyz9vqbKBd/jCXXUdF86pgGYlFbOLIBbNAdUSdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
	b=B4d/pWvFhD/p4Tht/yvBCemoH8NXWOjzb0pQrTcyuU56u2NjeiKgL00lo9KURbkDwmG2
	 rclL6C78PLQRz6SZLG1Dq4yXga3BX7R6ICVaowgKQZr5iMJyL4qOD3clrLayhptUPIYQG
	 Vs3u+VqYj2bOAzIUgnurZtTjCwvAGRTlIL8sEF88roryJ8RydC6vkZfchI67TvTD1pLq2
	 7ILKpeBDNNhMaO7SYAUFJUOKpQvRJywF4FyY5M59HNV/0Q1O4ZXi60jwhsNzwz6z/PwR/
	 CuOfE/ZtJ1PAgsVKAAw7SMew7qiczZekIfvrDsu3pOOy6qteMyVfj57sV6XYD6LqmAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nQ/cSHVZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqaftYwk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F5A606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ/cSHVZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqaftYwk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6DR2370209
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=; b=nQ/cSHVZRxwnea4f
	JYhUYtfHK7nDKWbQcEXkWFlTsNnbddoyOAV23C7MbYWmoeoaZ9Vdz/UM017sXmxA
	b49JLeKAlHaMoIMDfgwyOUcT2A2J9HEEaAIXVzMyWMkhNInCtqtburZnt03LHs5f
	z6UNdd0fGxX9i4RliT5mHrUwoZsnQszZ+DeTM2YIdJTx+zzsw2lu8WnIW5irh4E2
	7dRo0Oz5NnFrIbEVUr0zduppmmQaWha4rabFaivg9rjkzMeBeQ9CKkB29ZJoDd4l
	SuVCj5kahfwCH2PuVqMmPJ1RY9y3fA2XWRIwmQoBCfuE8L/IJt+JlaglQbPMHgOJ
	pT2Ndw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9rp47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:58:53 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso3303590b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798293533; x=1798898333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=kqaftYwkT4Nre1IUODb50BP6PRvZreyzCiAPTJU3uduZLCSaa6IueyJLLmgx2LU3+j
         a2TbkysCGtI9kVOZXUW2oLDKu2brZS5lKok+Opl9PTW6C5aG4hAk6xZ5lq3HxFqt52LH
         8BTtvHvuJsa2VoDvYKUrNJknu7aHlwuww+liJSBGmyqnzUP9jEiFrTabKcEiyCwrFLDn
         m2ylQJCCGEtChgIlsF9F3y9Jpuz5fcA62v8Jtngwhe5L5ugfR7JLtnj3ZWdX3WWxhyOB
         TTa66g/K+hMlM+/msDS9j68WopnELYGRpjipMcr/mjWqqS/hr2UJO7NSRy6fkwj0Kfhx
         Gqig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293533; x=1798898333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=GSVK9CJTq1z8wLFHgB2okI1K2R5ZqVtrWYa24Ar5yNgkumGQ809tvRVRd+hLy8fWtp
         epALBbT9qqz5XmHtSms/a89CxK8am17bgSr9lCMx5YDXfeRGhYI0O9cppTDEvTzqqCDf
         wgQ/QG9gyhkpVJwbZdluibHY4PnvwbtvYLjGrbef3Wf2m8at9mJk4xHg0858Q1jhSV3Y
         +3Ce7SJzUzJcwtOzOymCav/LwGI5Ni5XCyl55CfK6v1hk1Bw03XdqtHxT3kCCx4mnCTC
         MTfpB6tdmqmdFDW7ZdBqwY4o8Xd1Km3baKzfPyWbeHxZTfFBsx6Sgns6yS1DjKZqpmAf
         s4/w==
X-Forwarded-Encrypted: i=1; AL+hErFk0K9WxEzedII2ctTd4/AJieyQCgt6fGJ7Qvy3DFA0M7JR8DH7Y6i001YwiG0+B5uX2KI2wUsVsl6367s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPzkcCcy5LmtcokoR6FcjncbJ6FbGIemBOA/WYdHg/fT90AKuz
	sy4Bl5gWGuT4DKP/FuTAr6dc8/W/Fbq34RTqmVvPXTpL5TBPc6DScu43BCjiVQoK/Td++7RN0JP
	B6yJLc/j9jAU83GeSczbhAv+gWawvhJzbsWPCgEHTsQcEir+uormtQdLK2btGPvSxWVo=
X-Gm-Gg: AZFdTZefMYlexuo5nQ6XrdO0iKhIqR22wdim64qZL1vNNoRRaUDdWxjOrkxCQSo4VLi
	hk6ABvLVERcMe1Xns/tGdOM7HmFzZy5/1Z24IhSxx3PivKPARd8x+Nkzy9WlkZq8xnRK7VvBNiL
	1Wji7nkqHMLUIimxU945uzJ78y1KigQj2oLLNvyTeEgn3K2S3z3UyO4xtpsi2Q5IIDWbkSMusqY
	luo1gFYighbng5iyRCGDOlqVy2E0+wrmSYBAf/rDVwT6Pf2DcgjociF7ASJ0Lidi/11ReRXUl5m
	hJ55uDZhXu7rr1lcYOxb22h0jQoAAH4vSNwqNKeTXUsN1lxR5CrkF51RsSdhIAiZZ0foYBuGl3H
	yKhlNRE2ttWEMd/7HYQLqC9u4U3Tpj4cg/5YCrtFhot4wh19zjJMgPzgcvoHfeQjXpeXfDiTRJj
	70lH7mwNNF/wYbGwfTOlivw/+dRErctloTI6zv7JmO
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986625b3a.36.1798293533220;
        Sat, 26 Dec 2026 05:58:53 -0800 (PST)
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986614b3a.36.1798293532702;
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm16882126b3a.38.2026.12.26.05.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Message-ID: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:58:45 +0800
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
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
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
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b2fc81d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=S2wFCqsRhvfug851AXUA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: xaOe_nQtTfIHks3lh6Df3hBM6RU21XiL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX9qVLgIESkVSX
 QGk3KVLSrWvit3jbL7VdST6dSXub2qtShwO6geVEBpC8ops+ZRw7a5FdUOhurP86+9JJAOegpu6
 TvjwgUPnv17MXN4ZGoVUt9nJ2HCDn9CBAlWLsGi1030uMnJxVTBnsNxMhdRKaBqRDrIOUg7xLpn
 NM33e33Y4iq9iLKDv8w9PR+Iaqm5GF7YZdH9yKkd2EQ/CdKH9fJ3i4i6DCHyObh51pZEEBWg+qG
 01pf8pfcOH/BSFKomKI1f72x3pDZ+abnBZJdSa3XLa0gD64SsiA4rdwqAdGPhSqRTAQFg3IHqDZ
 1FGI1SitttzIvrszW5FkfFtAxZK2JjDESxtnib0EuiGDMwptAqc3QZsXpgpok9rvdNQNOGhTFU4
 3OC/e+5UTXULs9UM7q1dCZ3Ft9Vn3gALMMPareKS8A7rC8++oBKP8UnMv9pwiQFPPeUZLewy7RK
 mZPcz8Wum0ejZ7DVS1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX5MLvMDMCinIZ
 Wnkkk422W10OrRPVQi2w9YMVkhiNqcsVHXH/NZV513zbOI4eMhLjWJh0gC1j8F5rMBGbfu3rndf
 iRHVikPxoTmm1iaowBmS9Sf0q0dDv0Y=
X-Proofpoint-GUID: xaOe_nQtTfIHks3lh6Df3hBM6RU21XiL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055

On 12/24/2026 8:23 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> On DT systems, CPU capacities are normalized again once all cpufreq
>> policies have supplied their frequency references. Policies initialized
>> before this final normalization have already computed their cpufreq
>> pressure using the previous CPU capacities. Normalizing the capacities
>> does not refresh that pressure, so the scheduler can continue to see a
>> capacity reduction calculated with stale values until policy limits are
>> updated.
>>
>> This matters when a policy's maximum frequency is below its frequency
>> reference, for example when the reference includes boost frequencies but
>> boost is disabled. The resulting nonzero pressure depends on the CPU
>> capacity and must be recomputed after normalization.
>>
>> Update cpufreq pressure for all active CPUs after CPU capacity
>> normalization so that it reflects the final normalized capacities.
>>
>> Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  7 +++++++
>>   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
>>   include/linux/cpufreq.h      |  1 +
>>   3 files changed, 32 insertions(+)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index dd5bd1b73c43..d88f00943ebd 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
>>   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
>>   					 CPUFREQ_POLICY_NOTIFIER);
>>   	free_cpumask_var(cpus_to_visit);
>> +
>> +	/*
>> +	 * The cpufreq pressure of all policies but the last one has been
>> +	 * computed before topology_normalize_cpu_scale(), so update it now
>> +	 * that cpu_scale is final.
>> +	 */
>> +	cpufreq_refresh_pressure_all();
>>   }
>>   
>>   #else
>> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
>> index 994888e16708..fd565b7b8fef 100644
>> --- a/drivers/cpufreq/cpufreq.c
>> +++ b/drivers/cpufreq/cpufreq.c
>> @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
>>   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
>>   }
>>   
>> +/**
>> + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
>> + *
>> + * To be called when arch_scale_cpu_capacity() has changed while the limits of
>> + * the policies have not.
>> + */
>> +void cpufreq_refresh_pressure_all(void)
>> +{
>> +	unsigned int cpu;
>> +
>> +	for_each_possible_cpu(cpu) {
>> +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
>> +			cpufreq_cpu_get(cpu);
>> +
>> +		if (!policy)
>> +			continue;
>> +
>> +		guard(cpufreq_policy_write)(policy);
>> +
>> +		if (!policy_is_inactive(policy))
>> +			cpufreq_update_pressure(policy);
> 
> Nit:
> Doing this more than once for the same policy is redundant, right?

Hi Ananthu,

This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
skip I suggested in the v3 sketch [1] avoids that. Could you consider
it?

Also, it might be worth holding cpus_read_lock() around the loop, like
cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
move policy->cpu behind the loop and that policy would be missed.

[1] 
https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

> 
>> +	}
>> +}
>> +
>>   /**
>>    * cpufreq_set_policy - Modify cpufreq policy parameters.
>>    * @policy: Policy object to modify.
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 67629bcab646..62b446daaa3d 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
>>   void refresh_frequency_limits(struct cpufreq_policy *policy);
>>   void cpufreq_update_policy(unsigned int cpu);
>>   void cpufreq_update_limits(unsigned int cpu);
>> +void cpufreq_refresh_pressure_all(void);
>>   bool have_governor_per_policy(void);
>>   bool cpufreq_supports_freq_invariance(void);
>>   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
>>
> 
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>


-- 
Thx and BRs,
Zhongqiu Han
