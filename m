Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501390;
	b=DXI7buPBiOBvL+FIcYK/Nb0PZl+AgQ8/YfhlfzDz4je/hIFqFIXz5lEV4YlOk9I/5EDo
	 uNGeQPoakF1ANuou9tS1X8TbQdWLwId8gMHlNVXiafmDI/vNW3wTN6qXTwBX8QxgXIwIs
	 hYfk5BJ3kMooZ8+V5VtqgOn/SjGfPDgHEDnKn7+ASRZvltxjukYAjTiLQLYivd/0N4Vaw
	 AB5MvyVUFdtgEkJgPkzNjf4BGLw+1J3XFHC4o56BKFG2kxWh2KTnIDlTmcnnA13fYbO5k
	 pfBRR88rorol4kjNKKhhN4pZn9shzCB63VcpXNA3ORJS9KL62BIMoNdtZM+/RfVxjBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
	b=Omd0D3CFr4Ktt5OMzo93a2z6O1ko9Caif/m8aYTLWZy7VS65CIS+MjdL30sHYA8fkgoW
	 93qNRw8K4AD0URhHyR7+GKt4zSZH00IIRc34PGdkPT4Cg5hCYkjQLziwGuNQfXKe5t8Je
	 hQ9RvnSdnni8HrMvQB5KbLlmlpSsXrw508eLtTd9n6FR5ddyXd3+gB3QYcZhw7M0WXpRN
	 RpYr81Bm8vNaBepn066y7uP0wZuzcXl1psbTc4FqCcjrcNicG3662+TDiJ/R8ztL21d1o
	 HyiiBpqnfJo6uaRI2GEsy2hpAgO8mhCqigLVR/4dvjv/6TKhP5eGq5ihYHHt4zauEFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="rFMR/Qu6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B56606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rFMR/Qu6
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so582770a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501388; cv=none;
        d=google.com; s=arc-20260327;
        b=epT8u1gtbw5tkA2WQiV+BbqlhJp+ml7P/8+17ROkgFxheEPKVUQu+lPzN8NgXJRUTQ
         FFyZK8CnZyqX6507ceqV6QiA0cT83GSXxSUKAxyh0W82gda7mc40rb4pFG3BZ4OspP2i
         oHqqoE2oUrkpLQp6GJPLhXDHARrpyuFn1AywZAhBikB9uNZ//we9/zsZCJDdNvMQVzsa
         +pezcD1y9ywav20D2l7s6ySs5bpg/+DKM5qOIkg7ceFDSEuUAFmjb3vx+TNJ4TFgFOOK
         E1eU1IOgdeCicqe/rdmQM8phkDJRbb4mwwb3jcwae7VDfFyzn+4Ehw3yyjJ7wRZRH5oD
         8iYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        fh=my8AZybd0EJzaanYjSwB+OTJuZYWJ4h1XhrIqE7tM7E=;
        b=J2KPKnaT2KQl/yaQ7/YkkFeMP9EYW5fHcAG/oABRelq2Y2IIcpygd98YB/le7TzWhK
         CSb/L1jCKXu/6Znlww02ex3GHFIvQCQbkdDRzUbBWzp4pB/jZ4bREV4UMJZ2beOgQvu6
         egLiKzz1/dO+ezlgmnSmuzFGhGqwp2YulLD9hkze/LTMiNvJ0JXZimek72/ay/InG/bj
         qBuqR2KHuSNW8of2W/1gq4TVxuW1ZhoXSDqDSnR5BP5K0EyQke2mXxCzf2eMFEb4x69x
         yxw8nOC09avnJFbeR9IfrkcfrLnRprYWqzMOq6AqKQMOBp4hgti9yfwwHwUw1TdRWdNU
         hbEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501388; x=1798106188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=rFMR/Qu6tU1ek183Gx7jqzhUCEuFs5RvU2xQRR8rt+Mc0PPB/KdYYLssR1IbGFGZtI
         ogbvoMymMsm3tSwS9bpyzJWIC8IDPKhr7aW87s2yDoyB8OlfD5YwQiLep+mUuO6w96vz
         G/SuLOUUbSk98eTwL1F9NcGTtZaGVdTGVnKXF21d4VeGLldEN0ds4VDwGfyAxCDNQoQC
         nnKw7pywnn1zTRe6HyrTYZ50gF5Z2GtiFXN5VcJj66ywLEY9ZnzrvU7y2V1T3O4TgWxn
         32MIm5cYNpPKtguR6WR0evLhtGE3wYx7tC/WEEatwNfusaXV0kz+UuS2TP5hMplroRWr
         LTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501388; x=1798106188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=M/78fMODSep6DWqXJINtTuezM/IO/jV3Nt37rvsbBpDrm4BJTB1XRDX4deW9tcSLuG
         kxYexRo65XdNxR6GznwHI8/OMSm8XVzd7bEygkRgEmd8rpbiIR/l3MakZzoesgfAfNj3
         SLBTEFDrh4NJ9/ObO/wGT2PwMHLpDfIcrWSqBt1+MelL5JVg3KjW/+LtZPDkqRLZqbXC
         7u8AwlpvEPzWGUxI3RCzAXgGZlUfmYoZrwbK+O9yj3fiVvXnk8jzq6bsP5aR1j4b3L2N
         Kk/LoSjxLPhFzb9xM7d7JHC6w7vSUZMCLBsoAZ48ssmxchhqy9Ihmgdk0A/tdPgcTfVO
         AOjg==
X-Forwarded-Encrypted: i=1; AL+hErHfIOLjyXT8nrnCpb0vPv7qSEHmNpWo3DvJPrhXKXKRf7uP5E42IjZJ3hypmpApn0PVWzZwM7EuSYOHJD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTdr1TUZx4tV0zzekuDKq8Z5haRnI7EJ+06CS6C4HJNMiuitKB
	I2OrZLEXB/WbOsLCLoH8Ld6aDY6UHS3FlOPkKywFq25LU9TfcmJqKmRsrpET7AsJ/X/Js21gU4I
	mIGaKFXSoCcWf6shmqqGwzVYcRFgOQNAKzJq2JbPbLg==
X-Gm-Gg: AZFdTZdTh3wj7tMMb9Ma8dP3Uv8s2k/u5rJ8Su1NjBA0+CX8Y8WIQo2WMUCHOD5VQyq
	sfEeC04WDl0GxI7UU852WeQl3tMwIMD+/eX2bxBeqi82i2HgvVWgXQ3fbdqh5qVJoGgDF4pCPG7
	pe2VUI2sUz+EDwI3KGZ710buoadWrWANTHK/TbqZs7mwuvIV8c8znqHgsJ6qn3nBMqjdHR3XcEL
	lnbhbZTajxLDXVbUwlVnJdcodpMoKyLwrDFnVVgtakbBRVCZ9Z9aXxHsyPZ/7k91S9xQ5nQ/wCQ
	0++kjjC/DpGTeCbZV3Y61YVuUrT2oL5HNrTWsBvP3G1XKS15I7M+4lhvEwt5jLC7r0SEjvaB7OK
	1zzX9yabU88B2NMAvU2tH0b4wQHjj7PhIfaRwtJQwxHVPzVF7cJJatyYXtlp8FxV77uj80cN/d3
	LWDIpxT1OOIwLXpDZDdJoabZ0E+IHBh/Nn4Cg=
X-Received: by 2002:a05:6402:42ca:b0:6ca:2927:b669 with SMTP id
 4fb4d7f45d1cf-6cb3633f757mr782902a12.43.1797501387706; Thu, 17 Dec 2026
 01:56:27 -0800 (PST)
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
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
In-Reply-To: <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 10:56:16 +0100
X-Gm-Features: Aa3M54rf3nt_qDeRf81_VSjTOxp0wlV9xoyaO5ic7qydEasSA5wgu03_iHO8xi8
Message-ID: <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Li kunyu <likunyu@open-hieco.net>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
>
> Hi Vincent,
>
> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> > @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >
> >       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >               if (has_idle_core) {
> > -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> > +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >                       if ((unsigned int)i < nr_cpumask_bits)
> >                               return i;
> >
> >               } else {
> >                       if (--nr <= 0)
> > -                             return -1;
> > -                     idle_cpu = __select_idle_cpu(cpu, p);
> > +                             goto abort_idle_cpu;
> > +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >                               break;
> >               }
> > @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >       if (has_idle_core)
> >               set_idle_cores(target, false);
> >
> > +abort_idle_cpu:
>
> I'd like to share my view. When we cannot select an idle CPU, we could try using
> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:

Accessing nohz.idle_cpus_mask is cureently costly (in particular on
large/numa system) that's why we don't update it at each and every
exit idle and why we don't use it here. Some proposals have tried to
split it per Numa node/LLC to reduce the overhead of accessing it. If
it were cheap, we would use it instead of looping through all CPUs in
the domain.

Your proposal below add one more for_each loop which we don't want

>
> +#ifdef CONFIG_NO_HZ_COMMON
> +       if (idle_cpu == -1) {
> +               int nohz_idle_cpu = 0;
> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> +               struct cpumask *nohz_cpumask;
> +               if (sd)
> +                       nohz_cpumask = sched_domain_span(sd);
> +               else
> +                       nohz_cpumask = nohz.idle_cpus_mask;
> +
> +               /* Look for idle CPUs within the LLC sched domain. */
> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> +                       if (!available_idle_cpu(nohz_idle_cpu))
> +                               continue;
> +
> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> +                               continue;
> +
> +                       idle_cpu = nohz_idle_cpu;
> +                       break;
> +               }
> +       }
> +#endif /* CONFIG_NO_HZ_COMMON */
>
> As mentioned above, if the code performs one final idle CPU lookup in
> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> necessary?
>
> > +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> > +             *best = slice_cpu;
> > +
> >       return idle_cpu;
> >  }
> >
>
> --
> thanks,
> kunyu
>
