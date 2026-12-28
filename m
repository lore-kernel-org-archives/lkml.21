Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440181;
	b=ku+qPsALqfmqHn3qXc2QmwHAdl3AXBC8tQWo3wsJvGb0UGyV+HeJTnUm8/bFHP/BbvqT
	 ybuwIEjEnyHr2qbmAUOdnydk5Htvxt8BUkUmr9YBh6DY0AgkibQ0/f9p/yCRFlfF6EEJh
	 tyx25qhs0RY1d5ICYRmRh7/KTkiUxC+7K1t7Pn14leNMNrME4yMWFkEKyqX5fN/VOKBma
	 nYAsnDbNUWQYHkAeRly3Blj3H49BWAXaI/yNkwZPhoDh22bomN4VF9eMMKL6OWr6Wb4yH
	 f8HjXn5J7tCcFCQhxp9mesCL6q7BblWEr1REtMNWhBbh3Me+065MnxolT/OIOGQsx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440181;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
	b=hZ5BrR29JWTFST8h7JoLgsIdpk7uEcwnjFU82PEUyu955E8GjdYu3738Odjyn0o7JYx4
	 yyCc9CKY/0rZIIPcS6ZF9p0MiRTraLzcY+SBYHI7J2VVYY8ZG/WWa9u6plsqTKlnwIcfX
	 ct5Yhpwl9O7KI/CDelwcLFs/XZzEiJI0wHNYEdJh3sWrvpQlZ7xnF2Ke9gh/W2Xwp/x0j
	 Uie+iRKYngJYqfm4k8V06JLSEWJTgqUU+DOeHr8pLbbkuSvAfT5vJIijnBGg2RzLwfCe+
	 mNThpEuFCBeCE9EZV70Kmgh/nCn74qOaDpfpN/9Zpjm3XPlghQhZbojPcsqAIXyp1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOf80uw1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA3B606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA3B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cOf80uw1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7v73223482
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=xWHRpqVChOYVvDG9qV6enBkJ
	3tNEOkddcBCedxEciQM=; b=PquWaUXADT4sLNhOckk3+ahjjAk94Rx1pRGusjtE
	u4GZ1V34jTcJeoQESL4hoAU+uifpv9ME0YUecUOdR3UfsrOOyZ+zSxAm1KpuhR0S
	C8GVxAXh+BDlVEWYP17cMc+pXzkkMEDql+PStGBT4wEGbxpNdpNulf+JbKzXZRPi
	HkK2tkxZ3YeYcQwe2Z00VtgzY2q5vxnYeOfUokY1h3iEdz0NiXhalmqtFbAfqvC0
	jqklmy8o4kPmmTJoaNsPp6mVdXdeMUcgjsRB1h54l5DYndmGIovEnas5o4xk0FmX
	muFs06WVd00AEyP+Sh3O/gUdehWf1ZcMarpWyqViTPMVtA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4827-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:42:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71d93650aso57065025ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440178; x=1799044978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=cOf80uw1+hIXI7Y4vHYrVEMad8swpWC5w/xU9bvBD3rvgWKh7gRPk/7n8GtYbta+7/
         9Z3mYeKy78zc1WVg9zlWfz9HDMezLl9Ex4EI9D6F86nOTf6ZOjHd+UXfR9Z/EjDo9TvM
         hhYms7bkNjIST9iTH3B2FRfGIm6rnlFHYQ/B+3IbNfT74i8ZjV8syddms9oqoLnAlDeO
         0eolScQuo2UeznAgqqXUzeFkv9pW2wGxS9U4NNAGgIzCmZ9m5nfVtqrgqBSIgERetzBW
         iuWt6jt/oK49sTVU3Rke2botaxMMSi7UjAWaGa3iGGN6Az+JCQVjTolnAkM3QrwRi3Ji
         T2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440178; x=1799044978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=XADPsqiIHgvhulkee2+OsJRbG4GmMb0u2+ROtWVGYkB9gp2fAvu1+R5K0h44Kw1Htv
         zcX14I4xAbI4TTYy1brjQyxQXhYheVeeIxOdueWW/dFGmM3Orx0RhQS3bhLpDmJ0UdLC
         kTg1lQn0scoVxoMNzTjAUMMkU8r28OZkYH1SGKabtz6+4XX4UHnbjpp+x0eYIrVwBX85
         zEJvzpnG3f7GyxY51MUC7l0F0Tj8+oPy1warmF6vF7DBnLN75nPDsOoVQQyXkYddedqh
         RqRIHlVpDT52Re1Sie3SmRqfqs95FS0VdcEVgADClUZDjMNAxgy+BXe14lRjY0PU7X3f
         S8tg==
X-Forwarded-Encrypted: i=1; AL+hErE1+vl4OzgaMdIHvfg4173CyaBfQw4l4I/b8FDtCVGggNEMUrvrzzOnTRR46PMDYI3M/60M3tbqS6WPNlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi/gT88haLEOG/4nZyV8AGLTA/2Ylpg2/tQGH6pevW3Yno/Mu4
	XvfNi05CAKDbVts1EBuddvARqxantnY9tWyHx0iE4iD4zO0QPZrz442OqVzxAZCTUX5zLglOD1t
	t3MfIh4kHO07VQBIB6diX+oRDJG4GbR5/xSoAejHJoXQMULe136bRN4H4K6z/tHs7ueY=
X-Gm-Gg: AZFdTZecRscRxGyOom+owCYIgtvMzyvAAGHKvJfQoU9iHUM/QtSIj1QfaawnSIGsoNO
	jNiTy5+L+UaWo7rj8cqziiLjdGMEx7u1zUdedrVhmsqiSE8VoWYLCc98e+qR551w1QigDKUeHER
	8K5qdIl5T7yuhzpUgsi1jLNtm+3kiu7qbvMUwvExhuSQft5XcU6KCKZ8v4OlEOEC2X0LwFQhkDu
	jyzc0jh51gTELGBE0YNwjAcEr4GrOK9ecWWx0KrNkwD9oXzQgVlrmny4VaK8c6NbZCQN9kdyI70
	2VJU/+I8Geu6HYp2mh6ydkcYIDBqA6EJ7fOSM5v6zuZrVi8RxGcg5yUGbAHXh1aKa2OmlX7EU8t
	vUH9ZwJzpJf/8u4+5xrMbtkKuPr/FPpo9UC0Cu9Kb82/JBehxByUZSMLNYq9eDYRqLKD4KtG6mg
	Vd/aitIKBv8e0lDIvYinb6IeND4s6i8ETTyO+qtws3G9GWGm5pcBzZC1n9McpCvLN8w+0L2SwhN
	A==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003265ad.16.1798440178112;
        Sun, 27 Dec 2026 22:42:58 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003035ad.16.1798440177610;
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm140926595ad.20.2026.12.27.22.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Date: Mon, 28 Dec 2026 12:12:50 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Christian Loehle <christian.loehle@arm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
Message-ID: <azIE6jf65uFXO923@hu-anancv-blr.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
 <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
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
In-Reply-To: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX0mMKupGzhLnX
 iiadinopsq4+7MBT7L12uUqRFy6za0K8FW1vyUGYhgzw6Aw0+RllsMpSHf9Mt5xosUm3kXTLL0M
 BHpXTE8fA3/yWvoX8mQkfAZVWfbsvoNY5OXZAcg3kNtRp8RdeUShvqq5f9ihI1MZCnvoxH2+qOe
 5KYP1oUzA3ou6manhIV5LtBvneTyfnmkrjWt969CC4bxRgZTCwcE7WTl6dTp7UXgbB0pp9cGqWx
 TLxyRW+02G+BOkbLKYkeCHiDuSnES1jpz1ABkWgFPZBtyTIyMgGm9XWOKblqnkW3eTmG7qoIsvV
 R3QUwRuNvHwxEsl4WmowLWC5pwjR4ooxqmIDPwjUy4irJg+OOSIAWce4bl7oz+4bXRyqPM4sq1r
 0q653X21lhyd1dIfSOuh47kepdxKdm+ucxeZqgSMslF7Kua0QdFtWjNamlWSpIlCv0Oo4kfu8au
 DNqxAdk5grTkSskI/XQ==
X-Proofpoint-ORIG-GUID: EcBlX5en0Oa4p5_lmvd4kpUSEV-qjp8A
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b3204f3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=Uj37M8ybHeN1t948rDIA:9
 a=CjuIK1q_8ugA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX5RPwZX24FpoC
 YhqrYfAlzHDsdIZQI3ymkgSoNhcZBJ0z3LzZ/D/kcTbO0KKbGgxfw+xlUsGil+zx8G/1N6Y+ZNI
 IQgZ+3ZfjcgO1VCG82+YgHfTSmouAjs=
X-Proofpoint-GUID: EcBlX5en0Oa4p5_lmvd4kpUSEV-qjp8A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Hi Zhongqiu and Christian,

On Sat, Dec 26, 2026 at 09:58:45PM +0800, Zhongqiu Han wrote:
> On 12/24/2026 8:23 PM, Christian Loehle wrote:
> > On 12/24/26 09:03, Ananthu C V wrote:
> > > On DT systems, CPU capacities are normalized again once all cpufreq
> > > policies have supplied their frequency references. Policies initialized
> > > before this final normalization have already computed their cpufreq
> > > pressure using the previous CPU capacities. Normalizing the capacities
> > > does not refresh that pressure, so the scheduler can continue to see a
> > > capacity reduction calculated with stale values until policy limits are
> > > updated.
> > > 
> > > This matters when a policy's maximum frequency is below its frequency
> > > reference, for example when the reference includes boost frequencies but
> > > boost is disabled. The resulting nonzero pressure depends on the CPU
> > > capacity and must be recomputed after normalization.
> > > 
> > > Update cpufreq pressure for all active CPUs after CPU capacity
> > > normalization so that it reflects the final normalized capacities.
> > > 
> > > Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> > > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> > > ---
> > >   drivers/base/arch_topology.c |  7 +++++++
> > >   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
> > >   include/linux/cpufreq.h      |  1 +
> > >   3 files changed, 32 insertions(+)
> > > 
> > > diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> > > index dd5bd1b73c43..d88f00943ebd 100644
> > > --- a/drivers/base/arch_topology.c
> > > +++ b/drivers/base/arch_topology.c
> > > @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
> > >   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
> > >   					 CPUFREQ_POLICY_NOTIFIER);
> > >   	free_cpumask_var(cpus_to_visit);
> > > +
> > > +	/*
> > > +	 * The cpufreq pressure of all policies but the last one has been
> > > +	 * computed before topology_normalize_cpu_scale(), so update it now
> > > +	 * that cpu_scale is final.
> > > +	 */
> > > +	cpufreq_refresh_pressure_all();
> > >   }
> > >   #else
> > > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > > index 994888e16708..fd565b7b8fef 100644
> > > --- a/drivers/cpufreq/cpufreq.c
> > > +++ b/drivers/cpufreq/cpufreq.c
> > > @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
> > >   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
> > >   }
> > > +/**
> > > + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
> > > + *
> > > + * To be called when arch_scale_cpu_capacity() has changed while the limits of
> > > + * the policies have not.
> > > + */
> > > +void cpufreq_refresh_pressure_all(void)
> > > +{
> > > +	unsigned int cpu;
> > > +
> > > +	for_each_possible_cpu(cpu) {
> > > +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
> > > +			cpufreq_cpu_get(cpu);
> > > +
> > > +		if (!policy)
> > > +			continue;
> > > +
> > > +		guard(cpufreq_policy_write)(policy);
> > > +
> > > +		if (!policy_is_inactive(policy))
> > > +			cpufreq_update_pressure(policy);
> > 
> > Nit:
> > Doing this more than once for the same policy is redundant, right?
> 
> Hi Ananthu,
> 
> This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
> skip I suggested in the v3 sketch [1] avoids that. Could you consider
> it?
> 
> Also, it might be worth holding cpus_read_lock() around the loop, like
> cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
> move policy->cpu behind the loop and that policy would be missed.
> 
> [1] https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

I will add something along the lines of that (or that ;p). Thanks for
the reviews and suggestions :)

> > > +	}
> > > +}
> > > +
> > >   /**
> > >    * cpufreq_set_policy - Modify cpufreq policy parameters.
> > >    * @policy: Policy object to modify.
> > > diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> > > index 67629bcab646..62b446daaa3d 100644
> > > --- a/include/linux/cpufreq.h
> > > +++ b/include/linux/cpufreq.h
> > > @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
> > >   void refresh_frequency_limits(struct cpufreq_policy *policy);
> > >   void cpufreq_update_policy(unsigned int cpu);
> > >   void cpufreq_update_limits(unsigned int cpu);
> > > +void cpufreq_refresh_pressure_all(void);
> > >   bool have_governor_per_policy(void);
> > >   bool cpufreq_supports_freq_invariance(void);
> > >   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
> > > 
> > 
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>

I suppose I won't be picking this one up, since there will be (some) changes.
But thanks nonetheless, Christian :)

> -- 
> Thx and BRs,
> Zhongqiu Han


Best,
Ananthu
