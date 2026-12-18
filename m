Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592461;
	b=xsckvVhR8eCO2PjMyhDeIiT4p0TB3z4erjW5yX5mLHfXAQ+OQ+p0m03sN7VULWf/4gKp
	 PfcA92GRTZDifCVmZSOH28bMARTFv2DtEfCPTrwAZOpd5yl5I4k4h1Ge/p9INh5rFvElO
	 471ples/C/mA00lL/WDOZgM93NeGbWSAykBv3qTRZrIHgBWGEmPOGGq+HoQXeh5iu3grv
	 sJmuQ/LEW//6kzp1EJYWTZ4W+NVAq46cD5ujSDhFmG5UFdxcUkLPhisr/iEV+I9rxioYz
	 nsF4lWzJUuc3TYnzD/LymbTSpZ5ivQx/05n5WCcfDB1F2N7qCGMGOIioLYzBCNHfPZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
	b=oOlKs9drx3kpAAgnykCqMMDjJCrwQN0V46eZrKptPaRz9/QQgmRyuXuk2/KROnQvOD50
	 He/cNEEfz3DDROs+w7ccYzzRIEyZSsxdHWBGfMHggBr/wdYQvicaV6Yavii71+huQDLtF
	 p0Rfw80jxQ2AW3oOr5chFrk1lYA6SfRSqWEYeWmlHpJcLgN0nh4hUApTod8Qv9r7pbIU+
	 ysc6sZRkBZFyqK0/ont6hV9N01dBgCG3kP0rGWr8XGoaBEjGaaUyRP+rm1z3C0HCXBzlA
	 ZswNdqWmOmEgCCTScvoowhNAN2zz05aeYMEtSxgP/yHMy790uMJlBvxEGqTvoZCBedA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xKHkuTk5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972C2606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972C2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xKHkuTk5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2606400a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592460; cv=none;
        d=google.com; s=arc-20260327;
        b=iWdYqQRL0IE2zewglWmjggwAjyxShqC9ybBILE6x2AAIq92WJ16hThN98Oq1zcHiAe
         GvBgl5amdV+oXbOVseXuTrPvoH25wTvJg2XjFf/3Cw2Wg7nflRG5OHnk/LUVRtIUJYdG
         PNprO5IryVnuQ6glOXp+KL1++eGo36VLMuefxYGb9LtURNvuleSMCaB0UhCazpwwuO8K
         +3ex/aib/vyVeBcX4jFc5ETYPwdZo9UneKCfwBoF+abBSzoXwHHZgXzI/xMVcpqNw7/N
         0YUPGUNdmAsGjQAR1ABFoB7FvIX2GYp2jPQSpp9zmgSe180k0niSX9W+1jCIf+2DyqRL
         nKBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        fh=qCgFLid9yXnR22gSGRy5KgnxR5HjUv4xGed+D9NapsQ=;
        b=sX5qbsCUd/VY9RL9Ax7QY8Ef3e7eJEFMF3TnfYzuAu11x10rBjRwqSTLTqwlxgatlT
         zDNUtmWFOy2vF6E2ucKfeoYnNnHpndWaBil+lgrsuwn6uU+dKkglWuQvyEAaOWE4k4bP
         98VkSWag2SpnNKWbK6H6bhbYhqWMCkOTOF+58o4iwKA4Y7WsstMeEoG/P1FMLB69XRa5
         SfQFV3qti+jdmCu6yNGYIGOH8meDJc17HVMYEwyd8NlDYyWSxuduKXuvwvu30nW6y+RL
         ha9XN81EdEPCaRYEmcpq0dfuvOjrrKZdfcJ+a0uBotdSYlSacj8OUa2FEt32mieykbAB
         dD9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592460; x=1798197260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        b=xKHkuTk5gWU8Mw2v44N9Icgymr02oWV3pnucQPSrQRnaPOFsQiLi7G9u1jW58iH2fr
         RRVs3m3z+Dt9aXn4xJvI7i8yucVegxRu0Yyym9XTV8OwAe6HbpNx6xzWIEPM8Fj5lE0R
         Q1+0AU9WXuieJ9Z7DUKpGXRMb1HywEwbaQHe07rBD+Q7bz7wAoudFDcJC5egXC0QOVjf
         RBDflx4UQVW1t2CRYgs44V/ZSc0fu/UjdQamyCFTNF2S6w8DQZDxaFVMzi/Sjjd36Dub
         M1MofXYU/lMQueMPi62V6BNo99vTRcr2WLiBXIFx8VC4wrQBRfgfBlqg1iOm6NGPd9qb
         Ou9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592460; x=1798197260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        b=LCnXMWadkXk93tfj+JJJYHqxI0b+yj2DT5qXd4d9DBXiItcmdeUQW4bsolXF4GU+Wt
         9i0M3/W3D4JTjSMCP38qPWqYyf8jcaY1zG8/tl0W1unkBdI5T9OMicUmvbFq7/J/ZPIV
         Yq8mmfaUfKd8d3A33dzWkTFV504jqh0B/+0Us+ZnG++EMntqV5x8aHumUH7wtEOF7JFZ
         ZZboGxWkHQafOmthqUgC0LfpicM2OahXOygmig7vrjH5ZAHTIHH34Hy2fgGw10FSm7Ks
         GNSJSgETNbh773eUW49MXHWURdpIDUzpvIajIYoJT65i/oVgIf+ZlELBwv8i3+0otRyL
         P+SQ==
X-Forwarded-Encrypted: i=1; AL+hErH6oBDKzMsFQLKBArlD4/KqAT6afXP1F+FbGhF3uyQqDHfSQ/Dq12jRjW7KWBfQCDjOmY9lDaH8fK36Oxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh0fd75REC5/IRKYMq0/95cfW8kcMiFjdNV41ht81RDkBHkyjO
	RG5NsfXkjzryw7a1Z/7L8PwbLlnAsFz8IszVzK9XGx/nk3DqdmBV8WPfQQdZnHIEKGUZSlTTtji
	uK9SxYroYPSKXo8zktbmYMkMr8HmZe0ZZDUiNi9whVA==
X-Gm-Gg: AZFdTZcBVDQ8hgM63Kb0PYQ24RddGL3fGgOPq3xpWSHxwzmfgJcim1CbnTIENxBUzhK
	j+22r62zcezjNBkpbXn6TnQ0rzetcpMFa1Zv7F2wZTQMxTN3iOkq2lTDFpGNjOLBCrTTit5kSQw
	G9fRz95SzCkjB8jODHltaTYKIXqPR7e2Abjwx2hrC6bA3XK1B4gJ5FBy13bem6fo08vDMeIGP4G
	ns7HyN10bIjcSFRLKT2FlHjfNlnd119/wIlD/NX9+lOe+YrExDa06jXLDDxC1AMDvbQwmK+TJ1l
	cDQb0/erz207LAsFA/4XDSauk4sDSyP8eWAwePuoutrFgWGJM2Pea5oyQGU3LYbhfX6pQXYMXVJ
	sDYowvInZRV6qATYUWrCeYOAPQxGfKYgHxpSwKeXv80EcTozPoYVTfv6s2VW0kx1shcNbYWlahC
	a5tanRdpbdYH99r/8=
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6cb3576d1a2mr3048640a12.28.1797592459805; Fri, 18 Dec 2026
 03:14:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261217153818.762639-2-soolaugust@gmail.com>
In-Reply-To: <20261217153818.762639-2-soolaugust@gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 12:14:07 +0100
X-Gm-Features: Aa3M54ppd-F3yjcPJcgythkP8xdn1q_wWMj2j0V1f0o0xhBml0Ql8Y-rWVa6YOc
Message-ID: <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, qyousef@layalina.io, 
	christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, 
	kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 16:38, zhidao su (Xiaomi) <soolaugust@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:05PM +0100, Vincent Guittot wrote:
> > Add a new level for selecting CPU when select_task_rq_fair() fails to find
> > an idle CPU. This last level compares the min slice to select a CPU where
> > the task could run 1st.
>
> Looking at the new rank, the busy-CPU case is still rebased into the core
> tier:
>
>         } else if (fits > 0 && task_slice < get_rq_min_slice(cpu_rq(cpu))) {
>                 fits = ASYM_BUSY_THREAD_FITS;           /* -2 */
>         ...
>         if (preferred_core)
>                 fits += ASYM_IDLE_CORE_BIAS;            /* -4 -> ASYM_BUSY_FITS -6 */
>
> An idle sibling on the same partially-busy core ranks
> ASYM_IDLE_THREAD_FITS (-3): choose_idle_cpu() is true for it, fits > 0,
> and preferred_core is false because its sibling is busy.
>
> So with has_idle_cores set, a CPU that is busy running a longer slice can
> outrank its own idle SMT sibling (-6 < -3). The wakee then preempts the
> long-slice task while the sibling stays idle, which reads backwards next
> to the comment above the rebase ("an idle core is always given priority
> over (partially) busy core") and to the commit text that this level is
> used when no idle CPU was found.
>
> The case I can build is has_idle_cores set for the LLC domain while the
> fully idle core is outside the task's cpus_ptr (or does not fit), and the
> partially-busy core in the mask has a fitting CPU running a longer slice.
> There the idle sibling is never ranked best. I might be missing a guard
> that rules this out, but choose_idle_cpu() is the only gate and it is
> false for the busy CPU.
>
> Would keeping ASYM_BUSY_THREAD_FITS out of the rebase (thread tier, no
> BIAS) be closer to the intent? It would still beat ASYM_IDLE_THREAD_MISFIT
> but lose to a real idle CPU.

For the core case, we have the following ordering:
1- Fully idle core that fully fits
2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
single CPU mode and no reduced compute capacity because of other CPUs
runnig on the core
3- Fully idle core that doesn't fit uclamp
4- Fully idle core that doesn't fit at all

All idle thread cases come after all idle core cases including misfit
cores which come after Busy CPUs with other CPUs of the core idle.
