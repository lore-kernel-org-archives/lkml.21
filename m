Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115360;
	b=m50mlZbkai69cKqn7HF8UZNvaUoLsKpWTcnBNDcb+6vjB9TQf9sJG+RIB5g/8clVy6iY
	 BPoFiIKwfWd8w6fqlBavfVkLS3k6GDuDC4DT7uHQw0lHC9N253rDsPbigrXH3sQppwMFe
	 3TvpM5uBfYUD81/qGhC35t7S3agiYsRSqgjbl8KUXyG2v8P8V9CtdJQA5wHWQD81msrEI
	 ezsoWOoyeTjAkfo2/BaKoWqqmiK83PnnliWqmf0Q42Jk6NA8frhmoyMps8cL+5IWRaqM4
	 6vtCMLhV7h/mZyyJZureBgdmtE9R7ue24Yqo3dgdelXRxt7Daj+kFvxOtiJqi0Y49Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=n2ahmv8x5goocU75Ktlk+BV9TouDZNot02QRYGklXiw=;
	b=S56XC47rhLzc4tb5QQjHYeMkZALIJTHfyv8QB/88iwnEdEb+VGac1FhHDTcV9xGGafQv
	 V+vtV+fUSHS5wZU+4Ww/EYnrEWc8d/gzcg8I1Kk3whhLYj/dBCUzAkH8cdiuMwFih6qjM
	 5MbC7VItFW0iFhQ9Psw+z/jeLW+5sS+mmfmKhnQ9cUA/Kvp1oCkouuuj1UwkrxWzmmle4
	 kMqFfFCCrXfnH99e4GJxP5NU6loHpOXG4+XuAYhmYzN/cfT27aXi+IbLYL40YcePFJi3l
	 pBU1be4tBk5tjbI/bWhBKPDvGxZ4/bmr8eV1JAR7kD7DrlPn3fl3qL9Pgc+CiGtQr+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLLgXtSP;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708FA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLLgXtSP
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc6fa7d7eso177917f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115358; x=1798720158; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2ahmv8x5goocU75Ktlk+BV9TouDZNot02QRYGklXiw=;
        b=pLLgXtSPx7J/s/40g73CKwteBSDl5sgbaC2TnSzlUGjWyFJSNc8k3o2vxrG+1VFTAh
         tZOFlDDHjbN1hQW/sMFT49fUP1oHfZC38uc7TfFTpH0YmHFlM60S3Usx5rwnByYPNSR7
         3gYBMsYk2NyDMpO9LFfsOAaw0MSIHnTh2U1IMoH5uf9dfqpl4aFlU2+/3j1i8kWpMeE2
         PSda6TvhOj2yiGKEXygXEt9+KeNKTrxgaRzdpbmjfXdg4DUKDVlOkWyQE+PH/QWg4F03
         NevteTwGx9s7DCFdILLH2KxNln+KoKjPnHY04NCjhti3zS2kT6gJvOdKF3YhE0QHZgm5
         ISsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115358; x=1798720158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2ahmv8x5goocU75Ktlk+BV9TouDZNot02QRYGklXiw=;
        b=OAFp3HdVoJXgYA64qJs/3VNBq4NTeYwUHZQjvBl3AKPKssWZ3j/ikql6QbL6AvhDvh
         7TsgjjVmw4xsIGW/7Pd3BIcE1DfxYIBh3mzoNMLButf+td2C6HwMY0F4ZAywaUh0k1Ct
         NWsPwx4R9T6IQKhI72wUXvKrfzMJycLkLC1yPNtY9YUxhJxzFrynzO5n5LboMeSFZ7PD
         yFurSDed+kHhxt15SlMWF35nr9np6yr1C4tOBO0yAJMCUrKCunW1RwP7okwQagGOpJZF
         D5M9Q7GyZ0cXI/SCNRqflgbiW0S53ZC8DAQztDu8twCMdS+zIGNpMks2JTbZHsZsgZZw
         7uCA==
X-Forwarded-Encrypted: i=1; AL+hErFkmMoNHuArjp//hd6bVRPwxOwc8RqcooHlfkKKdIoIRjT2hDB70RkUdBPvrsV4oKw8X+E+ebWjB+3kiMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQSx+vF3Sp4ZgNDEFsyx2dp5aW1sktVreKNSCuowK56OUUiF6T
	nlhLoC1JQPlF+7aqsUSaVUSoqMAfZvYQgr13GhntyeB6Jr1I5St+W605
X-Gm-Gg: AZFdTZdI7F3Aom8VP44AJrnyBniZz0qKj2HjA5cxYGt3S8zu/CErQZ76NjwYf7BviT4
	8ePicgV9581mSOhSf+rvFuGxh+SdsRR2AXCfyK0u7jZ7zW+lOzg2nUZJYwrBt65gOYTnIxuafrD
	Xpp428qXMl2mqlzixfxOtYYq2Ra0Fdm8PcB1p51aFJOLjMzEklPGMPVPgfFeQqDl64xnGkGP+Hw
	76J8ZvRNboopknjV0exLe0zG53aG+BH6vAPPjpoiTkNXHykHPTuTMwTxhiz5sCl149qh9Ku4gRc
	TvRZAGn8BMIuHHMuVaDSj5PyQbJuinnzeBclAN2HZ47aPK0KzZx04+0EW4V4jgm7iaCPYZ4DhN8
	EkTLwirHxgEdhsJMfpreLt0UrLdztaSotif2p1DGvMBImz8VDBlnEI47OVdVUBuQr7x1ClJRNvy
	YbyPhFf/N/YeWH+BQYzA4hxMZRb3UFIwtCW1wWY1MR4/hjcKw6zVGszRXb5nQ/mm8nz54jQhpE1
	6/MYfRNoHmiv2wEKYVROvWou/SUPXVWe/NBVOoPXddqdOPcXgmc7pBFbvUckNV1NY3WpR1u266d
	0JrI3tHQjbespe0xfYpNnu6JAlr22FFWHzA++Rdx82pvnDN/my0PpFC5pRZUCbEXdr/FxUho3DI
	y/g==
X-Received: by 2002:a05:6000:2913:b0:4f1:506a:d7fb with SMTP id ffacd0b85a97d-4f1506ad90amr2948369f8f.2.1798115358282;
        Thu, 24 Dec 2026 04:29:18 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm27725134f8f.42.2026.12.24.04.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:29:17 -0800 (PST)
Date: Thu, 24 Dec 2026 15:29:15 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Qing Wang <wangqing7171@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Qais Yousef <qyousef@layalina.io>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Initialize uclamp bounds for each CPU in EAS
Message-ID: <ayzrXlJGM7keMiLG@scheduler.schedules>
References: <20261222033806.217756-1-wangqing7171@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222033806.217756-1-wangqing7171@gmail.com>

On Tue, Dec 22, 2026 at 11:38:06AM +0800, Qing Wang wrote:
> Initialize util_min and util_max for each candidate CPU in
> find_energy_efficient_cpu(), rather than once per performance domain.
> 
> For a non-idle runqueue, the search aggregates the task's clamps with
> those of the runqueue. An idle runqueue skips that step, so it can
> inherit the clamps of a previously visited CPU in the same domain.
> For example, a busy CPU with a higher UCLAMP_MAX can cause
> util_fits_cpu() to reject an idle CPU that would fit the waking task
> under its own cap.
> 
> Fix it by moving the initialization of util_min/util_max from per-pd
> to per-cpu.

Yup.

> 
> Fixes: e26fd28db828 ("sched/uclamp: Fix a uninitialized variable warnings")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>
> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..cb184c5e62a4 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9761,7 +9761,6 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  	eenv_task_busy_time(&eenv, p, prev_cpu);
>  
>  	for (; pd; pd = pd->next) {
> -		unsigned long util_min = p_util_min, util_max = p_util_max;
>  		unsigned long cpu_cap, cpu_actual_cap, util;
>  		long prev_spare_cap = -1, max_spare_cap = -1;
>  		unsigned long rq_util_min, rq_util_max;
> @@ -9780,6 +9779,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  		eenv.pd_cap = 0;
>  
>  		for_each_cpu(cpu, cpus) {
> +			unsigned long util_min = p_util_min, util_max = p_util_max;
>  			struct rq *rq = cpu_rq(cpu);
>  
>  			eenv.pd_cap += cpu_actual_cap;
> -- 
> 2.34.1
> 

Oh well. When we have this UCLAMP_FLAG_IDLE thingie set, we inherit
util_min and util_max since we don't enter the if block and they don't
get overwritten.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Cheers,

Kayra
