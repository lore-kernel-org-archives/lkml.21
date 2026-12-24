Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101317;
	b=C3vM/85TIaiUFMGUaP1/G8mQeiCfz3hVz9+/WIl0tsuxKywFqr6RBlQ+9fsgeabSM2bI
	 BPEUlUoCq8Uk7GMZANMCVP1z4+RH4QfkmRPGqCwm/QNEwEXpSTVWgExIgeEFqwE9Pq3E5
	 2bbJ7h+5Of3DIiFl+K+IByfutyOl1vEDj6SeLjVsHy4AxfJ6nT4+oUyY3p4ADOy10Ay8J
	 BV27qtPWz7LuHF/hB3FDmordd2j0YmniTKAClhEDqzulqMyj5P9Z1E5VD/axnskq87srq
	 1fg0xFaH715q+mZ3VRNHChAjU4wiVT2C9mv6OrQDxzWGg9y3iONFnTY1Hu0i6vtBolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
	b=brHY9imR+nSoxiIvjMv1Acarsp50RHuX43/nRg//O2/Q8f34A6Scry5R+REWpoAuCtTX
	 25cRkYASqYhXnNgLfuWIEczKvcILS4Ci0has/1nl2FZ6VWSHwI4/+PgN3nAXuJdofz1wl
	 ygSo+eLFOEw+1TyqVZDobn1eOI5Ni3I8tEjIkI6GAUtM2ehW9HRiYVtITDFWyNojwZDmq
	 O5lb6vnpzP8kd32d8X4FKOnnTMyV8lGEpmcHcCBZXsVE0CmbYrBuTAzoOwbKiUrdx6YKt
	 iGO9DQQ9ab1k38pE1w5zKXB+jwX6fk+BO5Mbv55V/+10PuaY0iPG+4YOhj975SADQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQ7Qsl8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C2B606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C2B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQ7Qsl8V
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SM7b3660403
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VY+1cgEKH5nryJAzoiJOSz1n
	heAB0pQOzvakpopaPk8=; b=O5LePXCDomTPNCrFjbQz+Sghnxm9BByqr7gb/bPx
	SlTaJSdj+Y7E9qTpKYIKNj/YC06GwMLKi9b4TSHHqPXctA0ZMoj88JsikaRJdS4X
	xo2+/HtTwSpQqbzre+kKfCZyaPG3GJ+sMKvGaSY/AO01MZ3TUZWOrBK8zm+L+NpC
	PDZcF4jq16Y8975Z1eX+r/aCDBDl4PL+y4hfQmguBZYnY18gLS6zkuSLpA9AJx9B
	6EH5voREvwC9z6ZwTr+WKPsfpQlJKAiAN8U7wZniufCw6Qz7XiMj/Z87yeoj6vqK
	k51DH2XKuu0CCAZ+cIRfvXolxiUtjH9KqW/wsJL/ypVxRg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekxg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so2301642a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798101314; x=1798706114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=GQ7Qsl8VYqpJ9/Yy4w3MVx/IncOHArkoCjLS5hAg81hd++Kzboo+3Qs6owAwnPMaTh
         cCR22jPHdbVNBj1sscbkOuHN5Fzh97ywXUrMZIUefAbUbBOflyQYOollMmMKQvdvLOcR
         jEXlcZ4xA/eFnHygYJnSlU2M7SgLSYOvXFRP8IY5fYUclbk+FfM+7pb/fmB/PcuNrf4f
         KLpGyhsuBbF+v2Pc2gsDcrpgMRHBOySx/qzwigTCBzciY9ax6BpZUvcfjeKEvqQ3moze
         GcSDZJanjlx+NosWMtBAdbuhIF5pOFfHhlQ7Oo53iWmTEqtX0F9LfBOiLgXHZ/ZhKrHO
         qKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101314; x=1798706114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=YHcEkq97rGLticObD4jA2/SlC99s1mMAJngDteZeWsRP6tGWiqHrNlBspzU96q634w
         Ov5S0e2bq+Qo8a4ZUqOOQON+hIX90ZkuPS6/nGGC5Cua+Uv9bKIG1usFYcfZ52DiNJGm
         Ykhh6ZggEpUl9Ck6Syf5vmu9dxW9BlVUBvZYymAKjYIX0aor0pMf2Zs7duAM7X9ik1P1
         I0kixRDx9eEP/1JpzOoNwT/RiKNZjvOGchCnpi92oj/NcR92Ro5YHirbhbOOTcsTV0ao
         CC/lLKkv3/CkA/fMxPfrGwzV9IqKOEKqKwBFsBPalxnQ1XwhfhyhDVDHD7CIGslDXa2v
         5+IA==
X-Forwarded-Encrypted: i=1; AL+hErHIy72C773oyCcYTsIjx5OiEAokJwWlzJxRcQJfgDR5BY8s1h1SBimrWEzKZAgCBzMLN70A1zRYPjtVlOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6mSwCkqyYr9+ipXSP4svHzopOXuauJlJlyv7pM1hToA8dkRLI
	ZfvoxHbaPqI7xoR+74AZXdc5CbW8j63jEjrsMOu0i71h4kFmR3lEwsPNonlbNMAh7HXW6LghI7Z
	D7zdOkg6Och6AVoEBnBa9Ad+8RLO+ftsmOXdkpNSjBYhSRWm89hYDU5pIrO5rNDx8CN8=
X-Gm-Gg: AZFdTZdA5hb9V6l09LJbm79Cuy9QJY00f8sYPKLjqFvA85aRjFNPTEx0D8SvL/yrdHC
	adwafPUS62RZkvalQLy9Dfdu47jIQ0QR2fVzGzNQI/5QckketCx5sn8K94qQGhAL7DjJt1OPp4r
	N4k5BuPLiOdwuImDAG0bEF6KSCJh9kHFEbg2N+GIqdlErujIwHwPGsihCimx5bdvxUUKBPlaZcT
	jiGN4cF2r2+3rymKm/wCVskRU7r2nSYmlHaVCKdsDe9EsurlRiGPIPSB1mH7BdgqUC5h9xYeyFZ
	7+QrR8/VFZKxumeF/waDWSLfZuxnmitV1C09tEm/fc19zmYU+91lPxm0cmVViMMlIuxArHhWSS1
	cIBusxlu0GcLUWbIgtt+uMZtBcySUTY6VpwYMucmb0QKe9X3Zvk0Ad1jIMEF9K+Uco242vB9xs8
	NvwKzdL53mK/27veteqsi+niVAVLptKluL7MFIa7WN7BSJ7qv3OU4nfftaBaA5FMdvqO3Dzwkl4
	BQ=
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393053a91.48.1798101314411;
        Thu, 24 Dec 2026 00:35:14 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393030a91.48.1798101313834;
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26534904a91.1.2026.12.24.00.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Date: Thu, 24 Dec 2026 14:05:06 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Christian Loehle <christian.loehle@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayzZOnHR4KLfeRwp@hu-anancv-blr.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
 <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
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
In-Reply-To: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cd943 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=F2RlXp15rQ03n__1GQwA:9
 a=CjuIK1q_8ugA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: gIros5XF6j1kgzqofxKPabbbIxEA1gBB
X-Proofpoint-GUID: gIros5XF6j1kgzqofxKPabbbIxEA1gBB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX6sdrCVxnqKaA
 gunyA9uCLWppr7hU5xjTAqxEXvBdxNIp6b5/QC00moutvz7rv2RFxva1G8Q8YS/rmHdWnO+uYQh
 22ttY11CO6KWsoy5myktW+mgvv/wCpg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX8nJAgCJvEVX/
 REY9uZQU9rXUNuzJ5KXViMskmvQG7VYetJhkZA6tvzdX6Jg5W8tfXCB01bpvHnDCRA+Wi1fGFH5
 +iVKRVLcQ0E3b8Z28uBdztVQZR/B5lCwU/25mc7HFw9y18CrGxPmKrMpUq5nVCxLYATELBS7SAm
 2NG6wEd0FAl1mVvTT+iIbtA5J6H93hoYPPTs4CTTP4fst9VgpxFJV1nuHMTw4Qull7eVEZ/SFLc
 qBxFH67CWYCbkmQ4JC4JGYy8S1jiPqUC/XJBPoL+DuHnH0OUqug0rKC+K12uH0PUkL3I2xJ9jYC
 BGLsh7rT6ZbobwQ0nEkO+VN2rcHgKoo78B6nC1pzIdsfpRYfaR3hxKVoEyD3WMST0exvpnR9xt0
 CTMwtm1quJjHR7eEdrJgfi7dyieNkdT65Y8du8tYnOx7KLs2Ja2r10MQEzTUjS4f1CkxQ25rfha
 RZ9+hk75fj+3PGn0i4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240033

Hi Zhongqiu and Christian,

On Mon, Dec 21, 2026 at 10:21:42PM +0800, Zhongqiu Han wrote:
> On 12/18/2026 8:38 PM, Ananthu C V wrote:
> > Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> > max boost is known") introduced a guard for cpuinfo max updates to only
> > increase, to preserve driver-set values above the freq table maximum.
> > Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> > init") dropped the 'policy->max = max_freq' assignment from
> > cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> > path for cpuinfo max and consequently policy max to be updated, causing
> > both values to be stuck at boost frequency even when boost is disabled.
> > 
> > Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> > use it when changing the software boost state. This allows
> > cpuinfo.max_freq to decrease to the highest non-boost table frequency
> > when boost is disabled. Keep the existing guard during frequency table
> > validation to preserve driver-provided maximum frequencies.
> > 
> > Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> > Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> 
> Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
> request") instead?
> 
> My v2 test [1] only read scaling_max_freq right after disabling boost.
> At 6e39ba4e5a82 that value is still written directly by
> cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
> value. On SM8850 with performance:
> 
>   # echo 1 > boost
>   # echo performance > policy6/scaling_governor
>   # echo 0 > boost
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   3916800
>   4185600
>   # echo performance > policy6/scaling_governor
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   4185600
>   4185600
> 
> Could you double check on your side? Sorry for the confusion in v2.
> 
> [1] https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/ 
>

Both of you (Christian later in the thread) are correct here. The commit
6e39ba4e5a82 itself seems to be actually documenting this, albeit with
different intentions;
from the commit message of 6e39ba4e5a82 -
$ ## With the patches:
$ echo 0 > ../boost
scaling_max_freq:800000
cpuinfo_max_freq:1000000

I will update the fixes tag, thanks for the review.

> -- 
> Thx and BRs,
> Zhongqiu Han

Best,
Ananthu
