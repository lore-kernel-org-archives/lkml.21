Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046269;
	b=K70oBP+0TrP5+zM4ZBXYPwksjTjdd5yVz31JNHzIMnSzWXAnJg8oUJ3MbxJNF+oZb9sE
	 oAH5B+RaK9lh284H6wquGneFkpHOPOpQPEunZU5mOF0IZZvbiaz4Td7CiPD9zgusmtigc
	 qabQP/yA4WgC11bR4jZMXpkteFcqO7EBpIOg7yeTg8nyrdipk/p6M52WNPgEfBTCNI1oX
	 2m8lpCDob6ZNqJYah+JI9fO0q00/81emtCw4wUzmNXOXNT+1fmLwGQJP5XvdnV8tjWpn5
	 deIhaGJhBie2LZn/1DMCds8nYm2zt45TbNO0q+pA8rQgBUW8t7AMYPylnHeuBl519NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcOd06rw1VJ9DXieOAUcuugWoD5BFmH1snODNPn8kvQ=;
	b=hs9xLaF7IffAE7SaM0nuFkiYJFj9NydYr+koImbW3QNymS7msoswoho7FuwX5HUMH4cw
	 Q0zwnrT1IfsAkLUoqLazjF2+1UGGsN0izKZrwmfi2LQTrSz2J0gFKNlBiNH8/7luDE94R
	 TkhOYhwaxkdqAAOqoBee/0BWEXkPmRmwtHA7vP8e4HIVfu5YuhM1mWW/+4ipK4N3GPc3k
	 YiosxtfRl3mWEKGc8bgxKspq5YoBUN2tS6hDVIZn1HHgKPpY8WdeR5NJUA8qjsPCLAHZu
	 SMBB+6HYqSwbHTCBEuV1TymZGiPFn+gYTaf9PQG9a0DVRp8dIlYYIz1Sb9q9uijYczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IusO3LBV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpFXaa5O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1343606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1343606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IusO3LBV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpFXaa5O
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86K71841609
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcOd06rw1VJ9DXieOAUcuugWoD5BFmH1snODNPn8kvQ=; b=IusO3LBVtXPLLA5D
	XR+afbyzHNNpHKJnXJq4LZsa4pLRotHDXcnSBmY9hqm7Z5qPRr5+l7pekwrDWBGW
	c0NecjJ+kyKtLHu7lUw9aOErRwd6QtTYq1UDfZzdsrxYNbRlpUeIlhOU+n4JPr5B
	UOE1gyBhrxYDXtH475AcKUww62LnWn+eIn2734AoPfamUsK2YEXU0vDWfUrB6iTG
	WWLSKHy6tgvPWu6/sZ8fGBf9K/gTgbKoxQLzVBfEYKujgdr6sTkGe/VX8hOo5vIP
	Lu9coiJM0dAcY7T0KeIqqTxYIj1hYJ4mdpcX+OgD9BWRrJWRqx4ygUQHRbyO/G/Z
	SWUrlw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drtm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:44:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so7120310b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046267; x=1796651067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcOd06rw1VJ9DXieOAUcuugWoD5BFmH1snODNPn8kvQ=;
        b=dpFXaa5OAEiZO+zSiTr1Kx9UnZJJaDW0r2amj+onDPPA6jZkr5DKNOVV2jZdxGYElt
         2JzCq2SL9lMICHQzKt8J1XUlwNKhHClS8UTKCoztca8Gy0qAQ9JZCBD+QffsEbzSTR59
         CygHpKjEj6sXewk2ZGkVhSRQ1GIMf8YeTSZqh4ZptWU7dT36tJ1nUpKgCDu3g1ARD0GP
         E9B6TkdmK9cdGxs0Ez6ugTImYhbJRJHtCESxqSFpHD8i8L7cDYTSFGBgp5T6crl8dH9O
         i8EMCrXeDKGSQr4QzOEpHSLCQBQjF+nN7wWRt289AL5+A5FzsYREIC9F1Eu5M12abr5F
         Kkaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046267; x=1796651067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcOd06rw1VJ9DXieOAUcuugWoD5BFmH1snODNPn8kvQ=;
        b=SFYT+n+3khCtBxTMV4YY5TUMv0ZzED6bzj8XIfIfGZNxplCovi5MS0Szay80ed3jiU
         AgXYxS8JyHsdFruqDoqVB6JVJvvSip96nuid+jPaEpYPx9fwy2qBCw9HGVff21VscvVk
         P/E5izPNpCXQosjc9RxeKEiVUDNY9g77ILHsVwSgfMLaO2ZvkkcoQXxtuFJu7M0gR1ym
         FYmv49KXKLDhRF9OnQPFqqEF0yjzMyLJ6X8v4/nyG1p9D1+17PxFCYIrYQNddzaBHdLv
         TKpyqewmjJUBopaet4dpSTJmnFJ+DvjPHa6GzZrGfH+yJYVRJgxtrkvow29EJJRZqPAG
         QVyA==
X-Forwarded-Encrypted: i=1; AL+hErH+24m0QsUBj7/RnTwjD+cGO/X9y0sU3wIEiXYUU0Qp8xxnbn5pLAJCPzFjHgpTgLTyz2kM0iZSpfdN7lc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1O0AGfwTlBU03hvCIjMDyMa4H6uVphQYMj1vVeAanBHdyuiMi
	i4SFbTsUEnBK0+NHJi9jJT8EwGCQt7vFB5m/HdPrCEYF1yFXIORWzGM1rAhzcNQxQTa7hTK5L3l
	l4hp2YcD0C2E2mjIel4xk2uMYBMJwNUkDCNWbTyVV60xkWQ89xZQieyQMawgeYlq7i0o=
X-Gm-Gg: AZFdTZd50vyXxeVrGojeUfDYExsQE62ox5Kh5ZIETEzm1rVM5ux2Lo0UFqX+bsemhjt
	t9LRKouYiF0R8HDCbeec4L/h/BDYCxvT+Pdk7YUr8XmuiXyhNklrw1xH12b73JKcTpPgOsUi5Pc
	OzFU09Hd4yN6wxDXMQzb6ZxrRff6Osjg/t+Ex8I0tF45iE1joM0lMWV/Nt/ruLBUL2OFv3iCuaF
	sd/9/GoCfKoN18v/N+X7Mcnx54uFYSsPJuuN7wCqgTYoFbbBzsk+Y+ddODWLYdkWfpfpTIFp8UL
	DHzqfKxKbdXR0GamPOtVweHfSNQUl/643MLaPFPa1aBy9v7Q3x+vbxWyyJ9Nhx5vy4MWBi7l33N
	6Qv+QDRsxEAh8gWeOXnwWWAQEik0OxihflwWKyVWbn1SkctKF939oS/dOUU4sUGPtQlNL8uESPc
	CFGgzmez5jz4Tf5TR5Cdt4FBavFbJZx5ANV4o9RwJ51PNU
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr32433195b3a.14.1796046267131;
        Mon, 30 Nov 2026 05:44:27 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr32433149b3a.14.1796046266601;
        Mon, 30 Nov 2026 05:44:26 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm17978213b3a.47.2026.11.30.05.44.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:44:26 -0800 (PST)
Message-ID: <80895dfb-a8d0-4ac5-af0d-8641ff8d3a93@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:44:20 +0800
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
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: Christian Loehle <christian.loehle@arm.com>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        "open list:CPU FREQUENCY SCALING FRAMEWORK" <linux-pm@vger.kernel.org>
References: <20261129201053.80590-1-christian.loehle@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261129201053.80590-1-christian.loehle@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eGXBERY5ltcQSP4PdtDjIgwAf_ZnyHi_
X-Proofpoint-GUID: eGXBERY5ltcQSP4PdtDjIgwAf_ZnyHi_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX8fLoigZqAdFL
 zjP0IVapU29i9cSfVr/Q+sslWxFYyl66dfFK+P/gb226hx2zyv9/2kwB6dGCrT3Urf0HG3wO4Bz
 xEqojGszgh90MZLkqlW4EwX7FtckW1DUNykHONNo5CzH1Xv/NTWP+Y33G7ynWL3FXhbKt6+vg9o
 12JQ3HhxQNJoQ8RVKyw/NhgXaPG7H8B+EnVGyfhMt927BCnQ/alY3+4eD1JMrDzeWv6Bvl4fXMH
 HIxzdFwcBJbdsHG9nBIgVXAixE7OtM1OSpv9TwJ56p2Gs9N50IaCWmlVzENYdcR7K+hXI1R3Svv
 KdmO517K1XSvimxc50t1KbJKKk/lBrisiQT/x7wO8JQ3eR6cz8VIq/fpc6rGvBUDfLHJa6qqgdH
 Fld+dXjiJTz1zYuJ0t0pdeO0h6fwpSb0myG4UPix2+zRT4fZUSrPU2DsRiyOo8x5Mxk2SE7//J/
 4lb+V2zj6DeEsLX8F/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX7M9/PwPKQVsq
 s//IJe8u0sSrCuNTtmJnz2yc76XM6PXAHGrPtaTcCaqzObc4elFeuVRkT3fhrDFo2dEEOksCKfZ
 P8Yb/FhfEA4dxPkslhdByPu74nWabsM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d7dbb cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7CQSdrXTAAAA:8 a=vhx2kk2zp3GypYUHfHwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054

Hi Christian,

Thanks for the patch.

On 11/30/2026 4:10 AM, Christian Loehle wrote:
> Schedutil was restricted to SMP when the scheduler did not provide
> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> restrictions remained.

[Adding Rafael, Viresh and linux-pm]

The Kconfig change looks fine, but one thing may be worth discussing:
on a single CPU rq->sd is NULL, so the blocked load update never runs
and rq->avg_rt/avg_dl don't decay until another RT/DL task runs.
Couldn't that leave the frequency stuck high? Should NULL-domain CPUs
decay these from the tick, like scx_tick() does?

> 
> Allow UP kernels to build and select schedutil, including as their
> default governor. Keep the existing performance default for ARM UP by
> selecting schedutil automatically only on SMP.
> 
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>
> ---
>   drivers/cpufreq/Kconfig | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/cpufreq/Kconfig b/drivers/cpufreq/Kconfig
> index edc1299098d4..da6dd2acb3ce 100644
> --- a/drivers/cpufreq/Kconfig
> +++ b/drivers/cpufreq/Kconfig
> @@ -37,7 +37,7 @@ config CPU_FREQ_STAT
>   choice
>   	prompt "Default CPUFreq governor"
>   	default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1110_CPUFREQ
> -	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
> +	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (ARM64 || ARM) && SMP
>   	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (X86_INTEL_PSTATE || X86_AMD_PSTATE) && SMP
>   	default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
>   	help
> @@ -97,7 +97,6 @@ config CPU_FREQ_DEFAULT_GOV_CONSERVATIVE
>   
>   config CPU_FREQ_DEFAULT_GOV_SCHEDUTIL
>   	bool "schedutil"
> -	depends on SMP
>   	select CPU_FREQ_GOV_SCHEDUTIL
>   	select CPU_FREQ_GOV_PERFORMANCE
>   	help
> @@ -187,7 +186,6 @@ config CPU_FREQ_GOV_CONSERVATIVE
>   
>   config CPU_FREQ_GOV_SCHEDUTIL
>   	bool "'schedutil' cpufreq policy governor"
> -	depends on SMP
>   	select CPU_FREQ_GOV_ATTR_SET
>   	select IRQ_WORK
>   	help


-- 
Thx and BRs,
Zhongqiu Han
