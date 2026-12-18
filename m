Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588197;
	b=mkwlQrI6553MvAanzi24T/rhiUAIxfj8fKShW/yvLHM6C67EkugoiTHAHV0YSs9DbYQv
	 uDd2/qyILlGJc8zh8aak7LO3YryPd9XE4UHi2ICQQ8/QT5E8fsF+ggqTothrHbybRnDvI
	 GIo9rOy/WZXcv5qVYHgOgVbemnOOilqsneiKd86zBIJH7k+RkDIUt+9dSEH7w+DIOKU7Q
	 kS372H1LlDrBF6LxC2SQ3wslSdY9YfWL4kqe+Tx4E98aNx5o82LGSMtgXftQ4qE0Tntic
	 7Hfjtctn0m9wovw45bmexSYP+9gVx6+PW0IXjSUexKthlORPhRZQAZS2LQu76EYTAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
	b=GMHCARnGiBjVkbVn76a9Ip0dlmTLQVD1Y+mhFg/BkAHIgS1sjEzU1bibwSQnQP/H1UvR
	 jIZpIHi4XILMssyWiEaKlZhl797eDIjqAWr2+exjuC/nGDnTRQyly/iFzj6NEVDYef9Y+
	 +CPiXrKI/Iw02/igbZ3dITaUR5q2IELeOUKh+JYmn6J4sCS3T+xN2YKFnm0wvRSIH38LV
	 aY8baWNHOFSetU6rnprvh4ypnnZOgfAgt0WIXCZK+dpVF47ABU146ISCV5bPyFbEBF9kS
	 DRcic2JCWMk0GSmBU3ZO8uXPGY86wEItOm4jz43UVO2LRCdxvIS0Z8j4TxjXqGzj7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="frnQ2g/v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmQ6sZRa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454E1606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=frnQ2g/v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmQ6sZRa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pt5R3125116
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qwnbec4KoK3eOax7NrQgeMhW
	zVSl47KlkKBN2I6NGF4=; b=frnQ2g/vxIVu65jTAT5Qc5fT/hgt7jS0DYZFZyeC
	dYiF5wxNbhlLC2xJZAG0amgZ3DJhWsUwqQNkrasymPxMykiomPQWhFCtPq3n+MNw
	PJjglBGYrdD2G7PX5nUyusemUaQZJCvtsWV8X2QJxYbkNf5ZLiawAY1r/DZfMVt8
	nLizoAn2NOCNWR7WhMuWCnZ00yFIT+ihmiAe3nJ76mo152yx2wlxVsLhnb7jM/ve
	njVpuwAZK0+MRaheCNYfh/XH1LYOc+9BNeV8IYMFY/OWQKfkutBJyI8vCdskzBSG
	+Kmx6fFBPpKvXiJnkCmliiV5Kii+xzd9OHh+zeFCY4av9A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8v32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1395630b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588194; x=1798192994; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=CmQ6sZRazUMuhn8EFSEtew4Uyp+Wc66FlSgWMPH5TWR3PQp8O7X8d1KbdJy84x2m/M
         hA35xYErmyeVn3VEmQ95iV2Snh1YOa3hF8ZB3MDsehlqlCfATLMofIQ8PS7DKmIHFMKg
         k2uiAdGFWINeUBZjMYnJlriotkucqRL9skR++iuJ0NlmzoBFMpf3Bst1JQa62UqKdjo0
         B9EvF0u23vkj+oHNorUgkifr9EjaaicNMR1lozqw7/xE62E5w8MzC07QNVKO9xtdOreF
         zVha7zOPA50JnGMU8B4ePVys2dWDeRdfh6SQmZPOt+jeYRbxnjXdedLIceMv9ToRUVOp
         LrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588194; x=1798192994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=pX95Ld/SbAsZw84qrAntk+qgnUvIi04CaA4QI1ZBCUvVCWY0+kmeGYhVVO7jA11G3Z
         oUfowKj1VSoevYYSizjQkU4syA/RIEEk9XhOwE1zAESTFVX8ALV14TnTt5tN+WA+MHbJ
         Bq4wENUVAsEbNxrriWbxxh5ByFskZ8C1NWPG0vFp64lGRPOoxM8YhwtMCloDPBF35nQq
         gsFD0TNyZ1edT/n3l+p+KnQCsWfg5qEuj5EJdBByvPvZZvvCbRGCTbl52T8BpFxG7Q7y
         AmR7niBy3SuLpaXdIVflzYsg8di+iXYyVgX3mpzIaFMKE4rMEkwrj6W30ZGzP+NvkqRe
         wXSg==
X-Forwarded-Encrypted: i=1; AL+hErHvIn54RK8p2duiLk0PRHvOOtLpNtmRPWY7IYVJf72acefihml+0a1vEldMsWXF0CT56y8omWjWtEqqVNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfMeNMlqm28b8g5JRxPbAlEjzbIev2D8LPXLerXOfjEzCxB2vr
	v7nKYCAXUP96p67w9p+MkfU2nsD25A+Rl9LiPf5L8yie2RtYw+V+bRQAuME3sGKEAgGKzEQPQ1b
	ajRZUNQKYjToKvA6PuYqmGE1qJBq8E1gx/1TLx9qh1ugjkjNIq8VWLGs/zVtRbn4W2s0=
X-Gm-Gg: AZFdTZfrkN6ixe0zkyvAtLaJ5beIZrlYgmJR4AyQ/miPsGOXswd8pU4Ebie9q3C/Kn5
	fpW8CNI4OmvHL23DUZl26VYrpsPW1/swgsoE8ub6wKeN6JbGc0Lpm0pNxwCAXAFbZ1IsFEalhVZ
	cf4FVNLjDYIkeMeAXqsrvcobtEsacAyN7ck4zXwXKgWa8+CDadfbppx2nOxqJZ8GKUJjfbdugnb
	UhqEt2B6nQSMjJMhwxVwfiq1nMKHyqzg9990OcACwp4YyVn54l3J3uvhYjtoL0bMfvl2HZ+HbrD
	c/l+O3uSwy4UpPkF3037nalFbdgtBjur+C6FcPRyJJO6C7rq58egmz6SYpIugXvM+61qKk0HReP
	yIr7cTrgMJiy5M5iGF0gxWKZWh0HzXTwfKzy9zQjWZSMXkyYj/btxVGP5fUTQKVE6Gc6n3ll3Pw
	Or64qEC7mreWDP0IR0LO1VjkD9nH5T32H4OwuefJ/gRSXs6sGZbR24+eDpe0GWaksyiWy4EZQwe
	w==
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197217b3a.42.1797588194432;
        Fri, 18 Dec 2026 02:03:14 -0800 (PST)
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197160b3a.42.1797588193834;
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm10280502b3a.4.2026.12.18.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Date: Fri, 18 Dec 2026 15:33:07 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v4 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayUE2z1t8bXOmmRQ@hu-anancv-blr.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
 <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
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
In-Reply-To: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1q+z7RrMxE/F
 wuZ2HiHV90QnPyx1yKEN+X2G8hE/iXpSV+NEzYkXdImK7n+EpmS+wx45kXzGY1eKOD1RwoKCTdV
 uTOLKh2iEy4FfobAZyz324u5xgGiwOyG7ZwIm8fje9T5Xg0RPHLiTAgU5ezBkf5If4jO6XRCkAw
 fdEDDXsR5DksEAsXmX/082vOug/+111XosS4u3PTaXlcAMypBrmoDhtmGTMtbkrpnKW7x16dSz/
 XtwlLhmrOTotP3BV9lSzClQ3SAmVP+5NzxPTqAtHgMl6l/OWJTdEyFdeSzX8rLFniuTMaoPt9HJ
 3V6Q4mHRokKOWRUDtyg4iwWub6TUzEM3c7GM9jC87JnsoHMrVuLazgbk+IyEgY74QAsX153WN0V
 qpLJM+ONjf73HfhdyHp1WXt2pb4uhCmYcyiIz1yGpzCNRLVcN80Gg+M6jzMw/og/i8z3BOFClco
 o5Po1CnFn8ipqo5j+EA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2504e3 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=8MUfo8Or5xbBY2s0UGoA:9 a=CjuIK1q_8ugA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: KvaUOW7LiifTkMQDvROdLXyG3H9DZZvY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyboPX0ocGaU9
 BSEnU3V1q5WzOVL9fsN3Kq0DbeDPUw39N2x25KUD94M6Sw5n11osIf9TeQPS+fWpEUg1SDF2sdo
 7PLocZAel6xi0P+LQa7oYYK4hLmGmOM=
X-Proofpoint-GUID: KvaUOW7LiifTkMQDvROdLXyG3H9DZZvY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Hi Viresh,

On Thu, Dec 17, 2026 at 12:06:25PM +0530, Viresh Kumar wrote:
> Hi Ananthu,
> 
> On 15-12-26, 14:11, Ananthu C V wrote:
> > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> > --- a/drivers/cpufreq/cpufreq.c
> > +++ b/drivers/cpufreq/cpufreq.c
> > @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
> >  
> >  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  {
> > +	unsigned int max_freq;
> >  	int ret;
> >  
> >  	lockdep_assert_held_write(&policy->rwsem);
> > @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  		return ret;
> >  	}
> >  
> > -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> > +	max_freq = policy->cpuinfo.max_freq;
> > +
> > +	if (policy->cpuinfo.max_boost_freq) {
> > +		max_freq = max(policy->cpuinfo.max_base_freq,
> > +			       policy->cpuinfo.max_boost_freq);
> > +		if (!enable && policy->cpuinfo.max_base_freq)
> > +			max_freq = policy->cpuinfo.max_base_freq;
> > +	}
> > +
> > +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
> 
> I think I get the problem now. I think the problem is only related to
> software boost, where cpufreq_boost_set_sw() is called.

You are correct about that. This particular set of changes at least would only be
affecting those cases.

> What about this ?
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb114070..40f0456d025b 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>         if (!policy->freq_table)
>                 return -ENXIO;
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, true);
>         if (ret)
>                 pr_err("%s: Policy frequency update failed\n", __func__);
> 
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..1ee30d3d7ddd 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>         return false;
>  }
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>  {
>         struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>         unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>          * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>          * it as is.
>          */
> -       if (policy->cpuinfo.max_freq < max_freq)
> +       if (!forced && policy->cpuinfo.max_freq < max_freq)
>                 policy->cpuinfo.max_freq = max_freq;
> 
>         if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>                 return 0;
>         }
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, false);
>         if (ret)
>                 return ret;
> 
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>                 else
> 
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
> 
>  int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

This is really nice! It's a lot simpler, and does fix the problem. A small change
is needed;

'if (!forced && policy->cpuinfo.max_freq < max_freq)' would not work because this
will cause cpuinfo.max_freq to be never updated on boost enable or disable,
because the value of forced is always true. But we can simply change this to
'if (forced || policy->cpuinfo.max_freq < max_freq)' to solve that. This will
allow the cpufreq_boost_set_sw() calls to update the max, and others will be still
be able to keep their driver max. And additionally, this will now also allow the
value of cpuinfo.max_freq itself to come down and reflect the present state, which
was not possible before even with the extra stuff.

The other two patches will still be needed, but with this we can eliminate the need
of additional fields to track freq limits. So for patch two I'll fall back to the
implementation that uses a function to retrieve the boost max, and spin up a revision
with all these changes.

I tried running sashiko and it talks about potential boost only freq tables, but
given how currently their init itself would fail, I'd guess they are not in the
scope of this.

With this changes and my fix added:

# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400
# echo 1 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
1
4723200
4723200
# echo 0 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400

> 
> -- 
> viresh
