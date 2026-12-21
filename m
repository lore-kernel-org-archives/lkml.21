Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848927;
	b=bXJtzaYW2O4nTJtPHoWdlW/5hYPD3azhwSUM3U0plJSsIVIu7Rpw7YisrALllPH9KNC4
	 66YL0kQyr7IbgKAYgLHPgHeGzAU1h0wOqOfIoxVbm2C8t1EvCtjinCv4NVJqVGV2IC/2K
	 3umyCg6EOrZafmJyuLdlmziR5MHw0nPVf4rEW8VrgoPrSPuLaptSymuxTMvLyy2D0XPcW
	 Fag77cysdPwmFIC/TPnscFe1/MEqlZRJcenhoAP0+2HnS/vYLL1i2INI92gW3GxoO5VNy
	 TH/2LPCSmIQcXxdf1uyDGTiOOW2YEYFu8bGm40l8PjfOp+ab4t0YGDVzRqj6i6Q1qwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kMp//Q4AagIW+LXU9SFOPyA5Neaj9HCQgWnopvvKUW0=;
	b=hFoogA//OSUOrAPap72cm+FcN3pd0OWx7VrRMwDLpwj+wpXnUeU1vRsKKLQGUBGNQ0Rw
	 mycPuSoWWmUpiF84hH1ifOiGA9EnaYS7eN9sS69B7PSMWr7rHKh4aJsMWTmFdS+gTg35K
	 xX7cak7Ph9w9kdaSk/vwLyXraslJ3jC5aoc0yVoMDKykEC+XDB4Bp6YFLDpbzuwCF+8Ug
	 kXcMZOV0ncvNmtOc831stbjpFLmn+DbSwfKS6QcZeDCIIIge99oK8a0Wask2zf1Dn7g+X
	 2mULcr6bqbUt0R48ZOq6P1cgQmDnQKf+q9+Cjmh+qZ1TwMsYm912An2953EvnzWw6AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBidHPRg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XF7ONNQS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1E9606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1E9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBidHPRg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XF7ONNQS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9na1Z178556
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kMp//Q4AagIW+LXU9SFOPyA5Neaj9HCQgWnopvvKUW0=; b=RBidHPRgQnO6YCZz
	ugpT5IKd3R2Ro01XsFuLEg6aoAi/LhhHsfWUqlwq+0htT0Qti9eCLe4bggCUfhKy
	ESQeOJPQtdjhFzLSVq6fCXuNxj743zTRK5P/aGAOTMIFqx6S1l8LwGs6T6B6n7EO
	Fcxvc0SkGe3+GQgZLLDTCrymzWZc/YZRhz997kXHYqPXQvelHSbd9HwXqHhwIg8d
	65ekFuJNtT79OQs7rLds/Czu2JA7MgYts25nobHXtdbLIfmYgGSaPaRVksOgHKfd
	0GI/NOmLUv8GR2Je05YlnQeo48tA5erElbxMHQAtglpCvmwjJMCtc0LgHYC5QYbh
	4nkE5Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0nbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:28:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so37896185ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848924; x=1798453724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMp//Q4AagIW+LXU9SFOPyA5Neaj9HCQgWnopvvKUW0=;
        b=XF7ONNQSUkhtPnpD60qVmlOG4wRHOTAZKdjBAdKa+4KV9YUTu8qIMQWA7EJTfrl+uD
         1eWMac3Sz07HMjgW+QIM1kbWpX6u5TAOi77tOHjDQgQgJgl14w2VNysdqtuZ7a1Ipx/+
         Cp/OHVRW0N6r1ObaWwOtoPqij/FXPjOWxw+P5HdTdWvFFNWog3skVOUF6eYP84TCtWvd
         W2lOhUCyF5ELgAC6D66oyMgGjdObIybvN4RdylYH/nMDikDorHCQkbXh+fKxQgWOm5rT
         A5vEXDuVpE+1HtueNe+ICNGg5IT7EDMGoO4o5mTf4Uy3R6RmXX98aI3Ir3Wz0eucHqc/
         l8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848924; x=1798453724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMp//Q4AagIW+LXU9SFOPyA5Neaj9HCQgWnopvvKUW0=;
        b=cJPpwbFT8TUafadspn9Zp/iDxJu2TCsLzsrizQv847sA+s8cTtYJKso/0MZuUxu7mH
         LG/Z4r7tWZC73iFK4QcTerk+ijBouoFyZIBGxoe3QlZPElnucCFz+cScCm8oEak5QNe3
         HaEl/wz6BPAWrG4DF7tZOd88R249F2TqWqr4+2rFln5ustPBnqFnflAFEqizrSmDSW6a
         EsrtmtiAKnwdy1DcE6JIT4vOyfrQJe5QviU0P0mDJbEx564kGI93r4gKv5kvx2Kip0Sk
         fRqHyzru/IUTqNbpBJ6w9l6xscu2EFgyzmm7Z515R2KhRiBStCR8bNNPZmnZSKkQCfVe
         aeGg==
X-Forwarded-Encrypted: i=1; AL+hErEWuAvaFuPc4u5OujtaiaRs7sG41Kv7+5o3urO/kQMvNRkQ+SqdIIq5obmEXOSB+Hkv6y8B8CyKVbyvxjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4NK/xsvXfs+jujRjhZRgZWx/3ZpJLrU0X3hf1XVqVjuZpaUm9
	dgnXDV27YnY33ejEKTRnNRCQjANnySAP3RVfI8APVKXYlY0Ydg8wlnv5aSCEFDl8pMfqRtDX671
	kAhRPz6AqPOPmQolR4WiO8Wplbx041CqPxuD6pEIlhTqy+p+p35Bi1AOdrLsw/hDRfXs1qJVP4C
	c=
X-Gm-Gg: AZFdTZfSB6KSmPgg9BxHr5vDGWqPQA1tAaFMfujgj0CfkRdF1sURtF1gU/ypduNn0Bb
	kLTTVI01nSylzGUcHl6m0+6/7iBmi3QnfLNhx/c5KJoV46yqO6dz7GJKyEuR5nwZrvbZp3RDyN6
	p4iVd4E5GuZgbAKz7xyrepMpkOEiMlvyK0P+c9PKu9Kn05hr2RwbAAJbh5H1sI/kJmxkseJ24Qq
	5U+0lXgFn8383oAkVgI7EWjdWPEIZbLl+SMa2BED4nF/Bb3MhgByiHyCvfYR+SmhivQHSqiXLd3
	xTpQwrKQLsMe9EXpi9p+nQic+iosRzMcjtt9Ogvp7xDk3FRRsiGq5QfaoePsKOsOT+WBojM83AS
	Gpzi/fs89yH8Tk1W4Ad1CXhFw2Xgx3iDaoc9+TK0q08ioyzLrj3h0pc+jVYfe7Eat7dTRNDGKsI
	MQJIJD
X-Received: by 2002:a17:903:32c6:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f58cca1f45mr56539485ad.9.1797848924121;
        Mon, 21 Dec 2026 02:28:44 -0800 (PST)
X-Received: by 2002:a17:903:32c6:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f58cca1f45mr56539355ad.9.1797848923590;
        Mon, 21 Dec 2026 02:28:43 -0800 (PST)
Received: from [10.64.68.14] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm43493445ad.0.2026.12.21.02.28.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:28:43 -0800 (PST)
Message-ID: <f3adc1cc-da0a-4115-a60d-30d7a6f94446@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:28:37 +0800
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
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Lukasz Luba <lukasz.luba@arm.com>, Pavel Machek <pavel@kernel.org>,
        Len Brown <lenb@kernel.org>,
        Vincent Donnefort <vincent.donnefort@arm.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
 <8b5e4cea-b63d-4faf-bbed-32901ae0256d@oss.qualcomm.com>
Content-Language: en-US
From: Guo Chen <guo.chen@oss.qualcomm.com>
In-Reply-To: <8b5e4cea-b63d-4faf-bbed-32901ae0256d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28ff5d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=XzEAV5FOCm2auYUFlNEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX2e/yFKuMCWPQ
 iu6CL9JLY6Ht4ikXKRIKBkVJRA1hDfkpVRsDk0QUG7WEdfudptW/z50BXXDGC2pVuYCVgAJDHI/
 2aHPYqW+qLaSFkWwmNuJtwckxiyrtG2Kp5ANUdFKowrEIt1JwC8czo8Gk+TA5gDmykHcYI72/ME
 vPBwiSVhcJFtbiknCQj0GHdRHj7jGsHHPa/zAi9fdfrXcshkBzio2QY36OeDk23DalJHyn7rgaR
 vlSr5IBWhzB4flEIgKblxGMi439BWtRGHFiVKlmYKeIE5po5jVi4hzjbHBVvN5IBPkx9B0R3UuD
 VXz0LFECYLuVtuLB74hhuClJLveM6tmIWg4/27ReF8oBVBKtnMiJEJVnzUJTCSo0qBFLw6aLJ2H
 9ie3GlZobH2RHHSLjd2C8KH3WqF2nU5V5bn9VGKC5kwNsJUetqygsabEHBOVcRclidYoRb1dOF5
 ljQWudWthX05dgi+JUw==
X-Proofpoint-ORIG-GUID: B_2I5d7aGtQn0rnra-n_xwqLPSiDCVEa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXxK6LCazI3bRn
 BAJenHISAEWLIrhMROk5HM0vWkKoopB3/ZEzHm5sPEUKMum9Vpdjw+CQHfB4k9DC95bBHY+pHES
 I853QoQdBDfstBA1KshkT2S0u/UEb0A=
X-Proofpoint-GUID: B_2I5d7aGtQn0rnra-n_xwqLPSiDCVEa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027


On 12/18/2026 12:56 PM, Zhongqiu Han wrote:
> Hi Guo,
>
> On 12/17/2026 6:30 PM, Guo Chen wrote:
>> The energy model ranks the whole frequency table, boost frequencies
>> included, so a non-boost frequency can be reported inefficient only
>> because a faster boost frequency has a lower or equal cost, e.g.
>>
>>    3.9 GHz  4.0 GHz (cost C)  4.1 GHz (boost, cost C)
>>
>
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index d3d0d9d02aa4..5dcbf0ed403f 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -1131,28 +1131,42 @@ static inline int 
>> cpufreq_table_count_valid_entries(const struct cpufreq_policy
>>    *
>>    * The &struct cpufreq_policy must use a sorted frequency table
>>    *
>> - * Return:    %0 on success or a negative errno code
>> + * Return:    %0 on success, %-EOPNOTSUPP if the frequency is the 
>> highest
>> + *        non-boost one, which is never marked inefficient, or %-EINVAL
>> + *        otherwise
>>    */
>>     static inline int
>>   cpufreq_table_set_inefficient(struct cpufreq_policy *policy,
>>                     unsigned int frequency)
>>   {
>> -    struct cpufreq_frequency_table *pos;
>> +    struct cpufreq_frequency_table *pos, *target = NULL;
>> +    unsigned int max_nonboost = 0;
>>         /* Not supported */
>>       if (policy->freq_table_sorted == CPUFREQ_TABLE_UNSORTED)
>>           return -EINVAL;
>>         cpufreq_for_each_valid_entry(pos, policy->freq_table) {
>> -        if (pos->frequency == frequency) {
>> -            pos->flags |= CPUFREQ_INEFFICIENT_FREQ;
>> -            policy->efficiencies_available = true;
>> -            return 0;
>> -        }
>> +        if (!target && pos->frequency == frequency)
>> +            target = pos;
>> +
>> +        if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
>> +            pos->frequency > max_nonboost)
>> +            max_nonboost = pos->frequency;
>>       }
>>   -    return -EINVAL;
>> +    if (!target)
>> +        return -EINVAL;
>> +
>> +    if (!(target->flags & CPUFREQ_BOOST_FREQ) &&
>> +        target->frequency == max_nonboost)
>> +        return -EOPNOTSUPP;
>
> CPUFREQ_BOOST_FREQ is static and this is not re-evaluated when boost is
> toggled, so 4.0 GHz is exempted also while boost is enabled, when
> 4.1 GHz can be selected. With boost on, LE 4.0 GHz now selects 4.0 GHz
> instead of 4.1 GHz, which is faster at the same cost C.
>

Hi Zhongqiu, Thanks for the review.

You are right. CPUFREQ_BOOST_FREQ is static, so the highest non-boost
frequency is exempted regardless of the boost state. With boost on,
LE may therefore pick 4.0 GHz instead of the faster 4.1 GHz at the same 
cost.
This is a trade-off of marking it statically.

The case this patch fixes first is the opposite one: with boost off, the
highest non-boost frequency is marked inefficient only because of a boost
frequency, and then cannot be used. On our device this makes the highest
frequency reachable on the big cluster lower than on the little cluster,
because of the inefficient flag.

>> +
>> +    target->flags |= CPUFREQ_INEFFICIENT_FREQ;
>> +    policy->efficiencies_available = true;
>> +
>> +    return 0;
>>   }
>>     static inline int parse_perf_domain(int cpu, const char *list_name,
>> diff --git a/kernel/power/energy_model.c b/kernel/power/energy_model.c
>> index d19a65461ae8..ca4b369e3e07 100644
>> --- a/kernel/power/energy_model.c
>> +++ b/kernel/power/energy_model.c
>> @@ -510,11 +510,16 @@ em_cpufreq_update_efficiencies(struct device 
>> *dev, struct em_perf_state *table)
>>       }
>>         for (i = 0; i < pd->nr_perf_states; i++) {
>> +        int ret;
>> +
>>           if (!(table[i].flags & EM_PERF_STATE_INEFFICIENT))
>>               continue;
>>   -        if (!cpufreq_table_set_inefficient(policy, 
>> table[i].frequency))
>> +        ret = cpufreq_table_set_inefficient(policy, 
>> table[i].frequency);
>> +        if (!ret)
>>               found++;
>> +        else if (ret == -EOPNOTSUPP)
>> +            table[i].flags &= ~EM_PERF_STATE_INEFFICIENT;
>
> On the em_dev_update_perf_domain() path the table has already been
> published here, so this modifies it under RCU readers such as EAS,
> right?
>

Thanks for catching this, I missed it. I see two ways to fix it.

1) Update the flags before the table is published.

  In em_dev_update_perf_domain() this is just calling
em_cpufreq_update_efficiencies() before rcu_assign_pointer().

The registration path is more involved. em_create_pd() allocates the
table, computes the costs and publishes it, and dev->em_pd is only set
afterwards, while em_cpufreq_update_efficiencies() relies on it. To
update the flags before publishing, the function has to take the pd as
an argument and be called from inside em_create_pd(), which changes the
registration flow noticeably for a fairly small fix.

2) Do not clear EM_PERF_STATE_INEFFICIENT in the EM table.

Then nothing is written to a published table, so the race goes away.
This does not change what EAS computes today. When
em_pd_get_efficient_state() skips the inefficient state, it takes the
next efficient one, whose cost is lower than or equal to the skipped
one (that is why it was marked inefficient). It is also the behavior
without this patch. The downside is that the inefficiency view of the
CPUFreq driver and the one of the Energy Model are no longer
consistent for that frequency.

>
>>       }
>>         cpufreq_cpu_put(policy);
>>
>
> Also, this still does not fix the case mentioned in v2 where policy->max
> is capped by scaling_max_freq, thermal or QoS at an inefficient
> intermediate frequency.
>

I agree this is a good point. I would like to reproduce it locally and 
check the
effect, and I think it is better as a separate patch, since it will take 
more time.

>
>> ---
>> base-commit: f1ac44c32cba88ad65dcecd4a279661d14e93651
>> base-tree: 
>> git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
>> change-id: 20261029-em-rank-boost-separately-a7e7c7d78058
>>
>> Best regards,
>> -- 
>> Guo Chen <guo.chen@oss.qualcomm.com>
>>
>
> Sashiko also reported some issues. Please have a check.
>
> https://sashiko.dev/#/patchset/20261217-em-rank-boost-separately-v3-1-77890e92fa36%40oss.qualcomm.com 
>
>

Hi Rafael, Lukasz, could you please give some advice? I am stuck between
three approaches, and each has a drawback:

1) Keep the current patch, which directly fixes the case we can observe
and reproduce (the highest non-boost frequency), and handle the RCU
issue on top of it. In em_dev_update_perf_domain() this only means
updating the flags before rcu_assign_pointer(), but the registration
path needs a larger change, since em_create_pd() publishes the table
before dev->em_pd is set. Alternatively, do not clear the flag in the
EM table: there is no RCU issue then, at the cost of the CPUFreq and
EM views of inefficient frequencies being different.

2) Handle it in cpufreq, as Rafael suggested: refuse to mark boost
frequencies inefficient in cpufreq_table_set_inefficient(). The
downside is that cpufreq only sees the result of the EM ranking. It
cannot tell that a lower non-boost frequency was marked inefficient
only because a boost frequency shadowed it, since that was decided
earlier in em_compute_costs(). For example, with 3.8 GHz (cost 10),
3.9 GHz (cost 12), 4.0 GHz (cost 13, highest non-boost) and 4.1 GHz
(boost, cost 11), only 4.0 GHz is cleared, and 3.9 GHz stays
inefficient. Sashiko reports this one too. I have not seen it on a
real platform, but it is possible. If the EM flag is also cleared to
keep the EM view consistent, a published table is modified, so the
RCU issue has to be handled as well.

3) v2: rank the non-boost frequencies separately in the Energy Model.
This also handles the shadowed lower frequencies such as the 3.8 GHz
case, but it introduces the notion of boost frequencies into
energy_model.c.

Thanks,
Guo
