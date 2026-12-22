Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970425;
	b=jwgZiGNNbmkYdqRLwS+rZV830vzWEvLf1a9emoIOLzJ49iTiZO5+2FRUiIP4X1P74Dr7
	 eMvCPmKrYelGLa6ZO2GDHxoF61GIc+ZBVCb6IggCTApGTQPcx3r7R8kG0crTzhmLo77Gx
	 wCVDEWF+1B3u2w2EAuzWsaJ0K2ZZFYF0BgQiMRWzcsQ+XVsSp9rUPfU0NObinIifAr4Nl
	 d+mW7m0L/YN2/YtJdRxpy87C6bW5dnHghdOVWDOM5Ahs3kjmcQMmNVCk71rOqsxWryCga
	 wJAXUMhqL81GSLFBAGp8f9KLjMXsNYC2i4dqKBSQv719O+O28gjJAKn0MQUN6QK0gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zXQNzVwidUPu7kHqpdTfMGt23wNOS8see3jAZUvcNBc=;
	b=VSZkhdASEjP01C//5N1u4GPnNX8P8RU2bYeqjvNS2Asg6gF1MfFXHJWG3v16lpQi28BK
	 7FzCFI+x2VClQ/+lA2v/y9GnKCaULTGw4EyYK/KDMiRv/HzZIFJjzW/VCun2ZH7kP11N0
	 IaIddtcukZye2NRiZKuQ1hb3tmyzWVIxSp2LTlWQ8Q5+mbwxaJueJSsiK7mWZCw6D0uM5
	 9AIRxF3oTbxmD4iAvLIQlhOnicNWnMFIvgE8UT+/z468EzDsEEFiiUolxnB26a2TI3cap
	 HBLSl01lV4N9DBPPVxlhE+F2n+/PYGJDjbzLJUe3rS9c78efiUbKq3zE/E6dO8Iz3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fLDPFZ1u;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9598D606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9598D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fLDPFZ1u
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso668773f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797970423; x=1798575223; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zXQNzVwidUPu7kHqpdTfMGt23wNOS8see3jAZUvcNBc=;
        b=fLDPFZ1ue8euW1BisJRCntSqV7C6BiFf1IgPsHZUnssRjlNtSW1i1u5cH+MjhH2afY
         P1PNp7Ujhcwtq0d9SFx4jyboPxfKsWRpTIagKOdB62hMMgEPLn71S+bSWko9UttduzkZ
         IL9rDBIdiH56n1nLG2HlnzwMyYku0IEjkfou3otGwZciXwv7QK8+/Bp7A8jczHF3ibu6
         sno+D5VrL+xKo0hidOoMjLQtmOJnuCZh+o3QhVm5VqkJY2iFaRIKE5PwzccTeiTEHZ+W
         Hwbfxte1XBd2L3HjT3Po9YPu4+W4GAGcyEqT4BUTym7w0wZ0BH6YrKOoXZefQOKHpVKl
         alUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970423; x=1798575223;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXQNzVwidUPu7kHqpdTfMGt23wNOS8see3jAZUvcNBc=;
        b=Imx9wRLAgRzjioBHak7snTcsKOFehn7FwymoXpcsvt4+KQrwpvWPGlErV7L1+sns6B
         ebDzBBPyZd+MENMyoooPwbLRnLxMH/fjiusyS5mV5nEkltFsm5iFpf9FEEGuOyy1UEgv
         Es4dOwiVhVAtEsE+Z+oGGRFecZfoJ448OQj/5F9ioemJDB0Dkt01W9nqdBPrjQ4t6XHM
         3sNx7m4APRb/H1OR4c0j78OJZcFwJcIjXB+SJSpbcGGwfgh205LOkCYdFu19cCa9gJx2
         +vaBv2vjdPVXu/WRVON4runZ7Z8t2JOFaV4sN8RRzm1X8LfkYAQgZiadK+n+mK9ZJVX4
         wECg==
X-Forwarded-Encrypted: i=1; AL+hErExA9DySEtfcstOwYMAwxmf6p7S0RlrDPycngDO+zvpjTuXnCSOgrrM61EiNf5PHdJLcjYXOOHXfz3gozE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH2vLTl3XU6d9S2zOabYyrBdKzMgl96QjyrKGN1m7c5+Ca+4ea
	XXvCuPx2VZybADx4m0xZXUTuC2J/0v5kVYl+3zoDVqcDlKaY6uaSzsowwfRLwE5DpFE=
X-Gm-Gg: AZFdTZdVYc9EKAD/sGbmdBWnn72Zn5reEGBrpLId/hPb+Ghlo2QqyT/PRqawoGaSkU1
	mn+oq4E1YPPWtHCh2PDVJOK9c/MI5lQuv84dLRuoj9a9Jn0y7/PZ2lT4XHZB+xVFZ7WhT+tPNUE
	M/En09jqaSoD8dO/XukvsB2U5+O7kZN84+chYQscq1HL2BjK67ODhcvNfAEYc5VJfUzdTv4B69X
	QQqqUPr9zIBjcnHC9BaQTOQ3E8XDj1HjwmXrsXQ8oS7a0H9T9E3DlBu1vplDsJzPFcfi8ZB76A+
	sFt7jzfjGDyWoCAbiqmpGV5PrHio5ZAaYvSZRAkYjp/6W3wHoM7AnimlUNrdu1SOl9xVvOUG4Go
	sAMcw8DEc6ALVEGelU+HPAZJPTLdzm+uAYoCyvj1Dp/0PQ9wIxLaMlsfzT9YmVzwALaw9TWJPPw
	mtwyGWxaG7pSyPH3qN2vIoIdTTFxGDxFhQB25BS0gXdNRCpcYovP3dTgQNDXrPJoKjQQyT01cN4
	hKlEI492caqt2A8Z45qUE31/VoHnHbe2R3lgJPpeSACJVKUPRvB0Ab5WJep/nPQ16xMlzuDjhz/
	/H9/VdJ50I0HpG2NckN6pb9bl5JP9+hXG2R3gM8I6lI=
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id ffacd0b85a97d-4f1384ab018mr3065339f8f.31.1797970422711;
        Tue, 22 Dec 2026 12:13:42 -0800 (PST)
Received: from aerith ([37.38.115.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26466962f8f.59.2026.12.22.12.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:13:41 -0800 (PST)
Date: Tue, 22 Dec 2026 20:13:32 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Qing Wang <wangqing7171@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Initialize uclamp bounds for each CPU in EAS
Message-ID: <ayrZdpw9CiqkIoG-@aerith>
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

On 12/22/26 11:38, Qing Wang wrote:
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
> 
> Fixes: e26fd28db828 ("sched/uclamp: Fix a uninitialized variable warnings")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Reviewed-by: Qais Yousef <qyousef@layalina.io>

Thanks for the fix.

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
