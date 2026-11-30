Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027011;
	b=fakP98BS0asSNlMCknoVARVa7s2ti30M3kIQqmWYjL6k6Rjvyw8zb5NBUX43srL4w8mK
	 Pi9s2RKQPvlqjPt1mNdPhm8pdbAsRo3dJooX+bF+BiNBQ6WiVHGwKaPXNJ08ZRSjojMMd
	 VhYPgGiNKe1/mkdxcFxAn5oVyveukqeHlmkgGozP9CTi0fRMWbAXQvm7LVZ8+kq60Gytc
	 taaxxHpcjC7AOGPnUkpKPrPFDWKf7DFEy4osgLqtrSUP1p0e6uVRMWk1Y0rK4F4PIEhgZ
	 owRBVvIKRqPYUpaulH+zcgO2zjw6l5UOH6NgsZz3qjiJc9Y5tbWQ3JA68un7OvLTtAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
	b=BFwwKHfgrbmDq2RgOkG8S4v8TMLfb+t0avjEGCfsJeg2r7ykvkgIp2BVAqd+jwXBh83V
	 6/IEd1b/mV6BqJCmPRLMcUJE3V8/ttn0ZYrRiaqonPZTB9XbgwqlM4cIepybuzlxlYcvt
	 rcB5XDcLLGCJSH+5Z1tFeug/AXx8p1QnGgOFRObNUdLaYBY+LpE2kFW5SZkXzNwm/Il4b
	 ILKqX/UdZWg8p+il0aLifhzOXRo9fipR9FAKQcOgY8F01BLB4+uiWE9PAnyakVQfOiUhA
	 FU+B24OwIpzqZ5nZpOVnL6qfMHapwLZ9B9aJho0+PY575Z6WuX6XZzWw9/0dwkw8pgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367E1606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367E1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6nEG01640802
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=; b=DUFUtm8lUnPDm3wJ
	yB1pJ53flkc2m6v1AUL5GoGIkPFIF6V7HdSyjtyo7aivHfYFLo6Zdf1sc7rwMr5/
	t4yzTrR6k++VouvCfgi0gaPn18uZ9ePrbuGFcRJpOkSV+6jjF0bu/1WGEj8jQTJ5
	vAqd0PplUXRM+oNaXWUqWI+fOmbkfVMbYigQxh1JSsgDPQVR/7eqWsK4yF819LCD
	KZ5QZWXUp7O6nA+MkxlHMuCUM8xh+rAbrxMmer9AUMy1Eb3i6kJK5sozRIII/I0C
	j/aUZj7LG8xeQo9lQxcobi9PULBIBaLbafVYeVmssWhWfV7dqQvjAe12viM3HvRu
	qHgk/Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gaxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:23:30 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so4738741a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027009; x=1796631809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=h51puMR1bym+dxgZe1md/CNFTL8gNinQ/4aV5Er9OeN7nSvZvnh3/QKbi2u4LoMACU
         s00SVGhxv9mkwuryDY3A7NChqhrXmXtgKBxHRqrPghx/msR5jpfZ3l7h4WqUIMwVLanC
         CAVHop6D9OxF7ihoV5pRFZ5tR7bimBwPxJ42gAPKQXItEo/ynYBSqeu0Yo40Ed2QKduo
         /30Gmm3u52CLN0NRcNay/2uPe6H3khMrDATn9dEQ/2jpwU3OI6D2BUSzEbrEeEYyJ1ln
         rfDO2TCOaF7Q7zUCDKj2zxVEYhAyPDjIVXYMs0vIIraLhHOdFt8HOVhEkKy6c0GzkAzr
         zktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027009; x=1796631809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=CeLYJHluN8hMJOKHK/UaWFKPhCBLlHUEqGNleQH0eEoE2KOh4g6Mdsr0Pr6rT5Ean8
         YwAJRDjlZXnPNknv8okK8+ESL1kUHYQV9chLVQWiNUu0ml5xLTWiZs8ZQi0LLMeJQlYv
         IFyZn1zdGlDR5HJgEDPWJOpGCgp/JjgWS26lUe0JafXR3eH72fQC83TGfqKFBPJrZeCd
         JdfDDwRcC/MPGRAcXKuG5qSq00W473WwY5gNuVP8/q2eNvkGd+3fGVxSZTYhe4EVNIe2
         wC+Z4W8yO2OsLM4x0csiRmw+NaOtdA/CJKmMS5EvacjJ/cEcEsm9EUhrhzbGYAFIWv9q
         O+TQ==
X-Forwarded-Encrypted: i=1; AL+hErEwgp2LWVIz4/dirT+VMU4DKwIiYa92YYInW/DH7czGvz8Bt7d8wmgomd6n+LuA8IblrcBv1Q0m3RELZPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UipPO++TNYmYawfFUUPn7y4i943u5fWMebvsRORjMuG3xco/I
	bmxYaszRugYmzeQgQFm+bhYBT9ekAf/SVcTjU7wt4+ZllSXisEVza0/Q6nos2N+OhwpEzxSupyQ
	EIY9ECJRZeXSIn+L9ZEy5cfiGE58GjZH+uOQ+oaehwXng0LRc8UtDEHFTKKEGo0rZmV0=
X-Gm-Gg: AZFdTZeiMslqlzstQLJqDVZCLH6r4hHQycO0xjPyzYF+rnWujKjE3Mu+TmS06wWLipt
	0sI3STogxwtj0xWf+FXoGiXg7fJsJODPLoUP5LjRMd+1xd+Ye/EumiHRj+643S8I2C21QawXIT5
	smWo/ixbxNDj+p6ES+80Mfe0B/eJ1A8TBIvvniiZ0ByEn9x80W0+lDFGe2Z6o8lRrycZOfvo3Vp
	1UbtdxYxtKQ8v581KU9FPlOP22v6IeN+Xi9oNA+8hq3TzNIYTLCPqotn7Y1G/kQnTrLXdXU4730
	EDrZYRdD1Aau9x0BAiotx+WopQtsYHlb3+ey31ORNLWZAfzYDoTXzzO3z58LhWBLj5549ot6zLp
	+KqQLAAWHL7xbRCInFEVnBT4ac1VJES162KDEL1IolEzVBGawiKjpUi4IHkuCl8Hu78ibD/z9RS
	XX8AJrheyQu00uSAOlMNzWlWU7fd/tCbTLlrsejJQIh5Bd
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280468637.36.1796027008933;
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280448637.36.1796027008468;
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm16640183a12.24.2026.11.30.00.23.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Message-ID: <e3b35f70-bfee-4308-8794-6f23a1a2f460@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:23:24 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: avoid dangling policy->freq_table
 on init error
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127124018.972-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127124018.972-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: B3DPsQ-6dHi7XKQkAchdkMOPh1m3qN1w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX77ermu9tyIuv
 HHodeCDIDxXskfuHckTbcnvAUGKbrNPvOQt5fGXupcCwc7sNSnV+/SDENtmFtusVqbpe8Zz24Zp
 ufrWzepC3Hr9a18ToQtcgwLo4wkuOUM=
X-Proofpoint-GUID: B3DPsQ-6dHi7XKQkAchdkMOPh1m3qN1w
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3282 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gnbuhwpKAAAA:8 a=9PHvzMhqFhntmdE_RmMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXzslf7wmS0fST
 9cR82IxvTAREsJ8mj1TFmQX/c0TWNFBfo1yWX1D4f2LJsHPBfPLAnxEEuL4rVYvkoX1zlGw3rF0
 cR/Kl3DylS8foNs7v3Jp8+icWgCPT5RpS35VdE4qa4Azlu2lIwXVB+3Nwaz4enz9NdzpoohGZmv
 tJoTZOIfuKkud4nLTEKt6C9mCgs8BX0QNvPXAiKqVev3w8uyfZzm095M5tlH9UIUf0FqL5KoFFK
 Wxw74xZKnGJIwiBmg9jFWs4LH/olpypIXAVAh8jzlkLiXnWeeMFf0bGLmNrT9VcLPr2EIh/5CHO
 750CYQ57f3pf9y52uv79+O2EWfFNhWF5IEqLiw9ArBum9vbXAeuyqbjusJJTZKfwfsCYSDwFfmA
 9pT6Y+QU3PTPiddWwQGOZpcObKx3txzsccTSPyct1iHY85ajwTB32AD47DTzk/jXuj6nfQZc08y
 OVJ95jS6T94Gx+S5gkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/27/2026 8:40 PM, Bilal Hashim wrote:
> In CPUFreqDTDriver::init(), policy.set_freq_table(&freq_table) stores a
> raw pointer to `freq_table` inside `policy->freq_table` before
> policy.set_clk() and Arc::new() are called.
> 
> If either policy.set_clk() or Arc::new() fails, Rust drops `freq_table`
> (freeing it via dev_pm_opp_free_cpufreq_table()), while the C cpufreq
> core's `out_clear_policy:` error path in cpufreq_online() only clears
> `policy->cpus` and does not reset `policy->freq_table`. When a policy is
> reused on subsequent CPU online attempts, `policy->freq_table` retains a

This should not be a real issue: a policy whose ->init() fails is freed
by cpufreq_online() right away and is never reused, so nothing
dereferences the stale policy->freq_table.

If kept as a cleanup, please reword the commit message, drop the "reused
policy" claim, and consider handling policy->clk in a similar way.


> dangling pointer to freed memory.
> 
> Allocate the `Arc<CPUFreqDTDevice>` before installing `freq_table` into
> `policy` so that `policy->freq_table` is only set once `init()` cannot
> fail.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -134,15 +134,13 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>               .set_transition_latency_ns(transition_latency);
>   
>           let freq_table = opp_table.cpufreq_table()?;
> -        // SAFETY: The `freq_table` is not dropped while it is getting used by the C code.
> -        unsafe { policy.set_freq_table(&freq_table) };
>   
>           // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
>           let clk = unsafe { policy.set_clk(dev, None)? };
>   
>           mask.copy(policy.cpus());
>   
> -        Ok(Arc::new(
> +        let data = Arc::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> @@ -151,7 +149,12 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>                   _clk: clk,
>               },
>               GFP_KERNEL,
> -        )?)
> +        )?;
> +
> +        // SAFETY: `data` owns `freq_table` and will not be dropped while in use by the C code.
> +        unsafe { policy.set_freq_table(&data.freq_table) };
> +
> +        Ok(data)
>       }
>   
>       fn exit(_policy: &mut cpufreq::Policy, _data: Option<Self::PData>) -> Result {
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
