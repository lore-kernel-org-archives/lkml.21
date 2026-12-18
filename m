Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583362;
	b=xQJZgAezJYX2pZlZpFQcgzpof8NhrImULOh7rib2zhTRJ5E29WoF1FMKCorHe/jO5rWA
	 C6i83AKgJAvVY8OEbil//U5xkX4ODvqDsO1SQ/oVW8ubF7ohEBhz3vGw+hmHlBU8yE5KW
	 TQsmFN+NEsEO06K09VaOmDZjJHO86yz7dO8QTYgXtMAXTUsaxfctO4IsTMb15RIEa1BaO
	 Zn23xAlretE2CdcHSHsGeW7TdFTRjwzP/gtNPybhYtLbB5PmlggCebfSgmli4USR0CovE
	 qEyS8yvNu15u9P8n8E34M5tQXqr8TrYDi1YK/WfYQY5kwIF0+0iv2MWbbBNng1OV71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8ZlS5z4CbGlSNSgpjVgaDHX3+H20LqxCEpXABdyjrg=;
	b=HDEO6pwDTsE0YwhT33FQv7vX5FLiWzJM9KtUpvuGoNrHxQO/e07mudOYsZq5LzgOCb+o
	 hxOqJfFMDprk9ffmXFxMC4CrBEV5lgTpx58/Za2ZwtfXizVYaZXX/1YIbLivJSOTk77l0
	 yp7SDgWm7OYe7TopcpxGQiqqnSiEVZVHLTONjvWhfkE6cXjBY97CeqqjbzvmH5zto+t9g
	 RLLHniyLp+kwuzrOcTFZ4JN29NZ/n+fWQtjtAjEZznFHYRm9UjdTeXoBHJSb6bwEBi0px
	 2PFljpCk52P7cM4UFyK5YBKOVgodMxHIN3RtPIMjKqJPaMssKYO8KuTD3xtekQHPabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cu8tHuMU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJxUqwVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB12606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB12606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cu8tHuMU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJxUqwVa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0cE1844612
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=O8ZlS5z4CbGlSNSgpjVgaDHX
	3+H20LqxCEpXABdyjrg=; b=Cu8tHuMU8pwKiu7EyyW/uAZr9cD0S7zxkkeqp39m
	HJKmDywnNY7p4bY+QZfg4abdkO8B+vB1tfiyOHdRevckTtTqDHhh2PgO+NtcNk35
	SQ11fVMXWJKLtpLOAsHoMWm5mzWL5A9gKEseyIz2carnMGZXoVZF+R+15KN7WVeI
	d/QnS/kMZQI+H0hnf4k3Y7+TvGf4LelaxntWeCJCTnJbLBugtjaOGS66v5nGMM1R
	Zd3gCkEgCsm5GLhKdttpfR66nLMgEuT/m9CDU6GWW3kpDPvusT37sP1wyuyLnpLy
	ggHSogGTMWLqknoxmKjcQ1EGPEnktgBUlGdIeoTXS0B7rg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0ju7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:42:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so335031b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583360; x=1798188160; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8ZlS5z4CbGlSNSgpjVgaDHX3+H20LqxCEpXABdyjrg=;
        b=OJxUqwVaV0L+8c+Cs4CZGzVMgv4vHJV/41pK59SrgNhFbZEhvnnnkrRorofmuyP59p
         DMGWhmL+9dII03QmKOpTB/7MoyF58Qxl7qcY9GAS3kvWmhMuy/HHEkAIhIriDA1yHG8q
         bDNmZkjhtF/+f1u+Fz7CoW83NvraBfYKdOE1HYTLLhKKxKn142i8uhM68qO5k5sUqH4a
         Ik0SZCJyt1a2HvItumuP9SaeSQKGBQFOHNejvvdy1NLyaeQ++9Dg7rHMkJRdDvf9f2fD
         HUWMIYwZD0vmx9y5MGkEoMHwjBtj5trDRtJc+Jv4/gVGmywMMtLWhMCB1vHOAnpppPqB
         NGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583360; x=1798188160;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8ZlS5z4CbGlSNSgpjVgaDHX3+H20LqxCEpXABdyjrg=;
        b=p3hGSnfwEZePnA1ZUjTJpsnvmJU4tpgA2MQ1GJ3KXNNeN/wfqcGhDd6Y8hODd+z4qX
         Nac8z70xUpkyRlGnJ+9yslJlTafvKsfY0AqaoxzYXuCoisecirE+FBB6I39qYGywySrq
         VVaGvLxgbS1O+yLpjomkckIF5XiYOVBG+V23vkDo5fpMDgGMFhj7p18JI05gmMs9qKlR
         KIG6y466y3/33qTnqxOrRW3TQ/dOdszkvWUHdLOmBPrkBEGUSzBD3IVGaB738ocvwAVK
         FcSSDbGZ12/y3WCTnnbszBgSv5XC8FYcFaeu7zJTxpkfFk/Wam4/OUkClbr8CsV7t5Bx
         VMUQ==
X-Forwarded-Encrypted: i=1; AL+hErE27w67kI4KUgcuvJktIsSDROrhuNgkje6E5UJ8xzG4rrJvYkJ3s5wwLPTgg4961MJ8pLptYQuUBcV5+/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpm/qkOFzRjn8OT9ipqETtn6kXU7BYvBEzAco3AagRi8IQCceI
	tXubOwR9/9qXkY4jz/klQwcNMZCfA51ZLfL27GUgu2oEmPvktRMw/3gF2FXmGkx+oJJFtFxHO7u
	su1oKqFj1iIqs8fbsynXd/3sCANMtIvNNZDw6CQ7JBFzPm40Xheh7z6JbbU4iud/d6e7/RwlyAH
	4=
X-Gm-Gg: AZFdTZe6mP5Yxom82+/uo8iHRlhEXtc054z5cH1uyMpKai4yz4idj2S27v9adB7s8HP
	gzTdw5+2px6ouTwhpNu4h17xSO5PVl5z3rMXfY2XmcRpz5XfFPS2p0Pt3X5OeZ7zfmzCOW+Ts2C
	h0fmjkJSy4DHtWRHD7ZsHLMd1/QCOqApHK7gBIshO4VGyzml0LtklZH5wMycH2/yfd4FC8YRtLX
	wmB6iYp9NY8ztlTJt1k/8Bghmb2KGieWAPVbzPRmxFTV18COYHA0hz7RdmYrw6x8Owk/cdpAtF1
	u4rd1HKELKJGwDNRyCtOj1ZcB5Iz1LzLYL1cMlaMGqCFORU36qbgik5TsQZ6S81fDX8s7Rc7ZdN
	R2VL4GGffnfxVSfERqgRCMkNZ/08MxymoXONoRZm+hD+5QOHMoyw3nQbsNoekDYX3E7biIanBgW
	Tmd8teIOLrd9o5oxGu9aF6yP6X0J4AS8Ycn/f3jJGmc6chccT0PqGtyiGbwSk8u3uuYoIL+EPKg
	JE=
X-Received: by 2002:a05:6a00:1aca:b0:8f2:37b4:246e with SMTP id d2e1a72fcca58-8f237b42538mr473601b3a.12.1797583359546;
        Fri, 18 Dec 2026 00:42:39 -0800 (PST)
X-Received: by 2002:a05:6a00:1aca:b0:8f2:37b4:246e with SMTP id d2e1a72fcca58-8f237b42538mr473582b3a.12.1797583358957;
        Fri, 18 Dec 2026 00:42:38 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm10245292b3a.14.2026.12.18.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:42:38 -0800 (PST)
Date: Fri, 18 Dec 2026 14:12:34 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Message-ID: <ayTx-tEB9jgh-2YD@hu-anancv-blr.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>
X-Proofpoint-GUID: nM_XsMH12Rjmr8OwccNXstwtUEqHVhaR
X-Proofpoint-ORIG-GUID: nM_XsMH12Rjmr8OwccNXstwtUEqHVhaR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX4+AVv1iXzw+r
 tvpL9ZGHgQUUgEY/Id4rJe6Xfs/w5VB7wLaaGVzGFN+eRCuP1eAhSTYVvC8uWk4GauH9OP02UDn
 BeOWQMZ4eknsEBcquIIEJlExCOQ+8fCFzSdrd8lvtDsGxEMafVbMmRY2BNGouqImQGY4dGAMGz+
 HvmP27OHDZFDWNTHqa/0++slrXeXTpSQHb6QBvEI8d1YM7NC5BwCTCa6G+OKmYO4PNVVQUHMWdi
 APrxVONrmVTgReam5f9MfXveMSkB8LOjPGsv3l4GAEQITzY1DooAs3REK2a2Ed4o7dRzf/7bLeP
 2QumXiMR8EFbLNpTe8B8rcdmXHHAfh0ic2urXYYYbbwB/Repauwmk42Bei2CCRwg1zysliK066R
 ovndrHDzyfQImBwdINl1HkHQdzdMXLNqVM7OiHo5X957n7FXM01hfOpxwK+n2YTMovY/pJCSJ+5
 6GpTb9rpVqwJ4K9baXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXwiNrefZQgRIU
 Uj885WfiRSHDQRkTxWps1FQu6a4OZHvt9WdE2HppIEQbs0PwfKcTF3Np0ok2UZ7x3j4ftA6UOyU
 63ylbyKgK+4UwopQVBXqxsFyHmGe0Og=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f200 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=SRrdq9N9AAAA:8 a=-jaFzxgx8vdM-4oWbjIA:9
 a=CjuIK1q_8ugA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On Fri, Dec 18, 2026 at 10:08:03AM +0800, Jiangtian Feng wrote:
> cpufreq_frequency_table_cpuinfo() skips boost entries when boost is
> disabled.  If every valid entry is a boost frequency, min_freq remains ~0,
> max_freq remains 0 and the helper returns -EINVAL.
> 
> A fresh policy starts with its local boost flag clear and validates the
> table before the final boost synchronization.  Normal fresh online of an
> all-boost table therefore fails before QoS initialization even when global
> boost is enabled.
> 
> If an enabled all-boost policy is nevertheless constructed, a dynamic
> disable also exposes inconsistent rollback: policy_set_boost() restores
> policy->boost_enabled after the error, but the cpuinfo range written by the
> failed helper is not restored.  The policy can therefore remain
> boost-enabled with cpuinfo.min_freq set to ~0.  This dynamic state issue
> currently has synthetic-state evidence; normal fresh online fails earlier.
> 
> Track the minimum and maximum across all valid entries and use them only if
> boost filtering removed every valid entry.  Empty and all-invalid tables
> still fail, and mixed tables do not use the fallback.
> 
> This is an RFC because the disable semantics for an all-boost table need
> confirmation.  Keeping the full range makes disable succeed, but does not
> impose a lower non-boost QoS ceiling when no such entry exists.  If such a
> table should instead be rejected, the error path must preserve the previous
> cpuinfo/policy/QoS state rather than adopting this fallback.
> 
> The pending boost series linked below independently uses the full-table
> maximum for its all-boost QoS fallback.  That fallback is after set_boost
> and therefore does not itself avoid the earlier generic SW helper error.
> This patch does not implement the series' separate max_base_freq handling
> for mixed tables.
> 
> The OPP DT binding does not require a non-turbo entry, and SCMI marks OPPs
> above the reported sustained frequency as turbo, so this input is
> constructible through production code.  No specific real platform with an
> all-boost table has been confirmed.
> 
> A real fake-driver A/B confirmed that base fresh online fails for both
> global boost settings, while this patch lets it succeed.  Local/global
> disable and re-enable also succeeded, but disable left the QoS ceiling and
> an actual 4000000 kHz target unchanged.  The original fresh-online failure
> left no active policy or QoS request behind.
> 
> The v3-only arm still returned -ENODEV for fresh all-boost online, while
> the combined arm passed all 39 checks.  Both v3-containing arms lowered
> mixed-table QoS/policy/target from 3000000 to 2000000 kHz on disable and
> restored them directly on re-enable; cpuinfo.max_freq remained 3000000 kHz.
> No real hardware frequency, power or headroom effect is claimed.
> 
> Link: https://lore.kernel.org/all/20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com/
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/cpufreq/freq_table.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..33d8f596852c 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -32,12 +32,19 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>  {
>  	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>  	unsigned int min_freq = ~0;
> +	unsigned int min_table_freq = ~0;
> +	unsigned int max_table_freq = 0;
>  	unsigned int max_freq = 0;
>  	unsigned int freq, i;
>  
>  	cpufreq_for_each_valid_entry_idx(pos, table, i) {
>  		freq = pos->frequency;
>  
> +		if (freq < min_table_freq)
> +			min_table_freq = freq;
> +		if (freq > max_table_freq)
> +			max_table_freq = freq;
> +
>  		if ((!cpufreq_boost_enabled() || !policy->boost_enabled)
>  		    && (pos->flags & CPUFREQ_BOOST_FREQ))
>  			continue;
> @@ -49,6 +56,12 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>  			max_freq = freq;
>  	}
>  
> +	/* A disabled all-boost table still needs a valid frequency range. */
> +	if (min_freq == ~0) {
> +		min_freq = min_table_freq;
> +		max_freq = max_table_freq;
> +	}
> +
>  	policy->cpuinfo.min_freq = min_freq;
>  	/*
>  	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
> -- 
> 2.47.3
> 

I do already account for a potential 'boost frequencies only' table in terms of
policy_set_boost, both here in v3 as well as v4. Although, it will still cause
initialization problems in case of such a table, if the init happens with boost
disabled. That said, I am not sure if such systems should even start with boost
disabled or ever go into a boost disabled state, because it simply does not make
any sense. So the right solution is perhaps to make sure that the device always
stays in boost state instead, but in either case this is not the right place to
discuss all that; a new patch should get its own thread.

Best,
Ananthu
