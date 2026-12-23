Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798016872;
	b=t1Kx+8tpejI+ePej6EfwWDZGaXSpK0YziLMgM7NSdJB1wrzG1RwG0Y7+8XRXu1tV7omy
	 PaMvNCWPnCG4itTH3WRWUgApU8eYHsMS4b2obhUeCmEFlz2oMeCRV8CPR/Cv1po41Rivt
	 rXU7S3wKBI1c9Q5YS41srqKs1zD4l+pa4Rq7AFAhkUvh0fDv2KzQt+qKlQuPP2Kz8sEaR
	 DL+blYs2N3vhWHW4zskZSUoQE2A/KcHsoBzEFOvGQVx7LBindjsmJZugdyQu4VaTHGiOS
	 9BGKyIZOLgwJqRlJLIA5KHOBFVp4oQYalh0ws5WBlOyr4BDV5urIgMyJZ0UQ61uF56g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sYL1isNBbE2cUo4/xfRdMMRJPzjBv0bGyEpY/GHwEbE=;
	b=YKe/X5d6QIjuE0N4GU5U5A6aynsW1JT8HrvcW5S0S8VsGK/sjT1Odui1LSlm2wyoPDu/
	 cgnROB5HnY3uAy/Iqt4FS7t7gZVzkzm/SIHhNkDv1gCJIUl6dutl70TKnjDPeO+/bXTd7
	 vlINnlf6dVzFsLzjM0gEEu90RJRK7+EOAQ18Kuxh7XJTuGcZG4vPqiVuc0M6246YkEuX8
	 CZcvHbhWypDYV8abVtnW4JSgzGYPaRNTLRZQdmW/tBEynV10RV5aOO3jiewtxEWaQkoGw
	 /iqyYhmJ3izw7dLZOLc9I1qYsWS2vHWdgC+DBT7JdN5qO3X/P8tKu+cbR/p2LFU++Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6xN7wyA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1AE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6xN7wyA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so2595030a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:07:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798016871; cv=none;
        d=google.com; s=arc-20260327;
        b=i3E1E27TH3HLn9cbl+AwqD1IJwCKJ6qUz3PyvZXRKfvOgodxn7J5GDM261UQwsvho/
         PqgnfC7CtQywEAHV/em5dkeg1woPz6/3oSbDimT5ssv5kCbo1T3nKe7VoLbDali54LvU
         KlAA+nUG3iCfX9nU1zTBOmjysYxvsSIA4KHhFmJUJ0Z8KTCBluXAIHIaONp7d8ZgjUKN
         2HQdIqczOR5GzErc1pMFz3uiD26BeRjffp49sC34+uMBu9rup5RuzYZ37h9WMxOqfE9/
         SFYimLShAFX3fQOBBnyLHWqYxZzSW0zAYPBy8KB+TTZU69PYXBI/M71dRD0FggtS7FUf
         tf8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sYL1isNBbE2cUo4/xfRdMMRJPzjBv0bGyEpY/GHwEbE=;
        fh=m59iEkvYTd8lpuS55/s+79R0ZDvKXqxeJQih05mnYHk=;
        b=hCc7F4R0HdmTolvCb/TQQ62WIKJo9TtDCRXJ9y0y9H+uxKoxLQ9zN6J4o5Xy2ZElYs
         qzpb05sbOGto9thcTvofkHbaoYVR12eGmLdV5IOlOV2dSb41WvHebH11D0bTC0XHSQv/
         d999UCtT5qFeVHKwgnQiwGL4LaeEKY8yErRJFFrSc8yW/d/9Q3556roUFzl8FCo6iaxH
         4cJyHmGF3OOuNFYDao2f4fVhe0bhr4iIZWtgINeA4PS/pavhDO0wjHLX3xss0+cmX8yq
         EmJtT4XVvMpoUJ2CiKVQNxFRl+iYAh9hNtbrGlOLUAtXNNTDVxa7tvMK3mkuw6cKEoDP
         0CsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798016870; x=1798621670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYL1isNBbE2cUo4/xfRdMMRJPzjBv0bGyEpY/GHwEbE=;
        b=Q6xN7wyABPfh52gwDac7L+y482a4IBb7FcfBl55Z3BUJNSCG0HZH/s6fIGl5yTXgLP
         p5QQ0Lvzf3ztevVVFNJzA+plooB9JOC3HR34fjgj0KK1PR35TrqVjtdQaEY+CAW9St/W
         jPpj/phX9uvNwl5ozwsm8XLv4i3j3v8+6wLoE0wC79Nm4KAt9EqzLhI8rimRr8iqizbL
         mbrHxA5c6Dnwh3U7py6G5f8lh3EIq6j/wDazoEGA1tUfB63d5udLyyBvJCotcxjz0LnF
         WTTAP337Z4V4WTu1pFptBY+og0HIhHtHV/DZo8hsdDnalIVb1bwRSzVnCDH10Lq1+cib
         CBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016871; x=1798621671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYL1isNBbE2cUo4/xfRdMMRJPzjBv0bGyEpY/GHwEbE=;
        b=u2+517N0fDbDd2L5AOr9My1FGQBL7pb/ltih41TtSQGTY2UU1i/SyqDOCc7flC0xjl
         BL4YgQYNtF9revIC1MauG1A56Gh8lwtcG5GjsWZx1AVXLXw4TXYz9EVpJKmbdOE+OywY
         3V64XHVT/nITxa4IPtV605U4sPF2vWfNpT5qPVpgcc0TPi6ImHmX3rP/yS/H/BftQhhS
         mANaLYFjDoaZlgDxnEA/bITP1Sm+X4VR0e3CHBW+K4GD4aANxBs67UEpJZxrqkMbarzz
         fhLeFgoLvhrnRRLJQMuqHAA61tgemoZ8P//VKzrHIWsMGbarAm/Aiwun/9Rj916G2l+g
         dD7w==
X-Forwarded-Encrypted: i=1; AL+hErEscttR1eTACO3Q+7X6/BStXSjdNT6KutKEatq197vwHJVgjIiY/y0gMpkai2ma9/2IXVQ0yRJGtyAfQWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEl3X30pUKto/S4syfjFU/DIop4cW1E5cu8oQQpNqNzdQPc1Y7
	eZNUkC5vbuviuUA6Da4zquBsEC533EMmi2DBCefDMEsA0t9TkonL9AGOy5lrl+Cs9cGOi5IzSWu
	3LN/QKNK3F1elEDHyCKaWbc3KRAN3IoWwRv5y4Jx3SQ==
X-Gm-Gg: AZFdTZcLQiFnqXzNNfGALkyaO1PzXU0qtX6OaGBYObkyyIWJ+zjUf+5H3RkfJoXX/za
	SC9fnmzvlOsVVaaHUOC4wjOuiZjlC69/j+W+mnGmNYkgg8YBI/nt9nlZIeZIk+TDDZiJBr39omu
	jCzrHOnbQLTyfHTJ6Se05NWPo9LLDbhAa6Bcuo+uGhfRlrm/ksDTTD3wxWoBEvWZqhnx5ieZXD/
	1VUNW9BRVH9E3GPeJvD9FGZKH1bA85FZKCBmhVHldAXQm8lFTH9joYFp4fd3Y2tZ6oweucxohxV
	0dlarfDmthINFRSCPo6TEQYOcr/vWdFRTMiJH+9njKWk7Dy7IAI7XTN/dcO72vr0/q0ltkNWyfd
	2Z+84azhIpDyvhATrWYtwJCnyE3bHFiFmSaS79+OqR4E8ztp0nC7L4YmeboopHC3df/EqKVEPNf
	n9Vr16PGlWa9eirUSx8MxFtljf3NmDynU2ddq0
X-Received: by 2002:a05:6402:2353:b0:6d1:c40a:d196 with SMTP id
 4fb4d7f45d1cf-6d300d12fb1mr2933206a12.42.1798016870479; Wed, 23 Dec 2026
 01:07:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222033806.217756-1-wangqing7171@gmail.com>
In-Reply-To: <20261222033806.217756-1-wangqing7171@gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Wed, 23 Dec 2026 10:07:38 +0100
X-Gm-Features: Aa3M54rUwGJ6irU4y2rBmw61ISYrwvcOcni2BlFwMEBmjdwJmn0P224JCG-NuTY
Message-ID: <CAKfTPtDE8f+Qu9=K7bfSHPX6-Tu3mF-nsieBamzaknGiLs=Xzg@mail.gmail.com>
Subject: Re: [PATCH] sched/fair: Initialize uclamp bounds for each CPU in EAS
To: Qing Wang <wangqing7171@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Qais Yousef <qyousef@layalina.io>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 04:38, Qing Wang <wangqing7171@gmail.com> wrote:
>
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

Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>

> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..cb184c5e62a4 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9761,7 +9761,6 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>         eenv_task_busy_time(&eenv, p, prev_cpu);
>
>         for (; pd; pd = pd->next) {
> -               unsigned long util_min = p_util_min, util_max = p_util_max;
>                 unsigned long cpu_cap, cpu_actual_cap, util;
>                 long prev_spare_cap = -1, max_spare_cap = -1;
>                 unsigned long rq_util_min, rq_util_max;
> @@ -9780,6 +9779,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>                 eenv.pd_cap = 0;
>
>                 for_each_cpu(cpu, cpus) {
> +                       unsigned long util_min = p_util_min, util_max = p_util_max;
>                         struct rq *rq = cpu_rq(cpu);
>
>                         eenv.pd_cap += cpu_actual_cap;
> --
> 2.34.1
>
