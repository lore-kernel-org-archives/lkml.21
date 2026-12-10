Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925879;
	b=Zv8/290+n11qm6Jxf9wCIHUhsl4Y70xtn3UZXM1nA36tp7c83+W4H1DG9piDABdoRpXz
	 75sCzc58RXphLruVpPdFwFc/mIT1CUWl1fI4r+zyiLxhWFBrrl58fJIb4x09QgmsPQic7
	 2AP46KiBD07moNqzQiWrsiYPF/GS8xhcUm5SI9/0n1OJTkNrsjASsEcCiGra0OTeHHail
	 bNwixWDOPqmJc6MKGYcN+fy0nvX3X0SRRDafhDsaytwb0N5omIgZsk3G9AnePtvE060Xf
	 wNFcSQI97Hw2MaGcdFXvNj0EtGTzz6dn/O2bM6fFGsdqUN5H7+vkA486g40SIoBkKlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
	b=VjKrWrnMJ5jA1ciivDd/lJmb42FggbTjNkpVpLvwjE3TPZhYlWexMdRxNEsvjl+f+EM9
	 /u+qrqdH5CLdtcdGWTpeqNS20rDoHBSlD7z3uEKwddz8P6HZCbSoRK4bkyro1V4jPvlyz
	 LAlSmFLkpW9ZV6kf6n+4Y/oqd2KfpX/o7rAqV0GM5dBzUe8JAnNpFQkX+Gjopwy1p/fN9
	 Qsx/sGtZ9kM/tTCi2Vo2SipWazicBrKbKVHblk0zJBRqRCtkvEPR5fOw30XFMiNmk/TBO
	 NRja/PeVMKAlR8WsZFbW37gi6q7zrPqXE2Mf/zfQHyzgcmoGlx0ZKyXCEs9df4bvgXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEYi6bpL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CCA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CCA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEYi6bpL
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1569a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:04:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925878; cv=none;
        d=google.com; s=arc-20260327;
        b=e8Odjwqz+AFyhkZ06jsQx+a5ANYXYVXmXGYtAoQDDPTpHZUFX+q9mUFEQMVvH7K7kD
         OJOlRmdZDvV8calbkcMf6SfkDl7w1XKhyxY/avg071FN8m7uzm8PdeJNVE58oB6XBiBC
         HF0NjxuBXxbDUYc6fI4vlW5X1/8S3Iu6nER2YHMSqNJMTn2u3QocGjfLDpvGtXLOvkrd
         UUrAU7H+pFw65opRwwILbuLQjTKN+4MMv6Ve8Nv+UQiSX8Hae4qxylcT9lF261hJjnrI
         4yIuZbrfuuXKKsyBeLX2We/mkuFXHbsVobsMZXtDdVXoSFHkxNb+hh4ZEQ4xvA1B29/3
         a3eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        fh=hN0yDrdeybH/25NWHj/LhgiTAyHZy8f2gMzIw36Sh3w=;
        b=oPl7SY5ZCQ6P5TyHFw7hGgusGAqqjhxHiKtJtMsxdOhxs1UYUIQpBy5EPvH+MHMgnJ
         +hnQqpsRx9TQ6+pvBORcs6psx4M18wdMr6+9tmb5Pve1+h31VaWk1h6G+stPQYwZy2Xr
         SseQEmad8gyP43xOEOf6qowQuKEu8OZDmX3HNqbsuAAHW/dL7Muo1AZoDfSe36ueOaX1
         Rwn3BTaE+hqQBrTP8qXe2e95zdKqpdb8DSb7FA27MIADeRCE9jm/jKwAELaNaga02y60
         EeSPhM/wDV5akrVKGIC0Da15oIQLno8xkkBBGeBFI9LrjMHar9ymtjNJeP434Kz5X5Yz
         uTqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925878; x=1797530678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=nEYi6bpLD/Y/Nnur2ATuseP1uHyIl7Sd4Qi4xQXq0hq5UculyGf85yTBAoa2xinfoB
         6sjCw248WQS+8EdYUdBcURbKSCzoE1Ch/wwugjBkurDt6o+wKYTDJXGqRLHWIXw91/bV
         Lq2sU2fgJ5i1oNEtBOcPumedQ3zHOQ1bTBMpZ8Hir7+jOsFvlu5EDn6b4J3E6vDBGsvP
         YFGealuyLLmoSd1G1f2HqkaHlkePInlcAKXTKspJUdD3z7HYI8xYl3Cr+xdULb2hxs2D
         qd2tNP/1Y8CHXoY0T1uWcQLdNY/YpLpsUCN3ztXoP+hoCEsj/SjEclnywkZ3O3SJaZMK
         acFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925878; x=1797530678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+ajya9b4qIrJ5lkaqLFUZCxgvgZezzozubEFWUwaVI=;
        b=h8iYZWRMIzU8jrbh6Lg2hfHsJbXAveWslhkmhWd8hmb6PudXm9TLSfHJYcnahj27MC
         fl/8JQNaehFz3GuJ4BA3RrAMmLJEhjrRoOf2Tph6Ysk04/mlDBEH1hqEltGOiKqi7/dj
         rtWRq/qukogT8q13rBvy51C2pDQpKnfNAeFBvfYGcuQeZzHR0DLFfonEHXQwm+tk4zsJ
         0h4YISiuTuS3HegtPmbjS1reTBca9r8Iw24y/d96woVsiP0JRqfP056MN8SdrcOijQMn
         CYOzsIQ8Zmp2YRSdKmKvkjYQzQ7Uc/oYe4uZqlz5kV99LcY6NSYWcBJab0lCAwSmsOVZ
         7/ng==
X-Forwarded-Encrypted: i=1; AL+hErFyjWdzgNuQ2FegaSlb1hQ2Ag0EyB7cuyhsHWuXOhRdcRif9wKiZFo7DiGfPPFWKc0RXYuY+WK9bRSfLXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQDbcJEz6q0kRBOe65+3C4ZKzyd8xvdo0DVIxlFehpdTB/mJE
	5p1VXDvUQnWJeZrSRhmkvIdmF6ikCEp3U9M29+tM4TLFp4y63hvc3cJgB9AmhKGE8Q1/Z/fivjM
	4pfr1HUTP9wC3hkWSDp5qT2P75IM2Ymk=
X-Gm-Gg: AZFdTZdMYkv9leV98Cs7kQlJj5SHFVoaf2MsX3PRJ+T8sC3yKG15gs2CDXcz4NZNBTf
	Bce9Bxrq90DM2w1fnvvW7Av7PV7LhuNbvsX5pwBeatgna0KpB9wc0Idu+MrqaHPsy0aWpIzGffw
	cqnaH/nvGLwNuvRHYupXIvxhLrmMXxvrgd/owF2C23VmprTTSZyihkNHSqSizuL0diF226RKqy8
	bJsQ10tKpspJ+UUUPuEDO/x8+tPUgMGNEmGzjz2dHtr6YMm+qsYUTR6ivfyZiEGFRjWiH+6/C7Z
	5HEHvZUP9CupwVexMH4PmgMgndWn3F5rSa4E9zDp/gxm8V0hvd8p46wyL570p1NaWFkpLEGhYcW
	uBPehF/zCf4dpgqLa3uVhFOlK0eeeLXsMgmrh9uyPq43Mc0nN2xWrNh0Nwx4GWK9lqKnn
X-Received: by 2002:a05:6402:2807:b0:6ba:d1e3:17a9 with SMTP id
 4fb4d7f45d1cf-6c16be0c614mr103430a12.22.1796925877234; Thu, 10 Dec 2026
 10:04:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209162423.843454-1-bradley.morgan@linux.dev> <20261209162423.843454-3-bradley.morgan@linux.dev>
In-Reply-To: <20261209162423.843454-3-bradley.morgan@linux.dev>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Fri, 11 Dec 2026 02:04:24 +0800
X-Gm-Features: Aa3M54pCNHlbljC3uwqj5PG_thEG_bBuQZuWG2c9z13gJ62Yb3JX32Ncqjf2s-s
Message-ID: <CAD_b0521Dp_xP1rPrFU0TixGWf2qzOOdtLa=Vi-jM+HdkHKbng@mail.gmail.com>
Subject: Re: [RFC PATCH 2/3] taskstats: fill missing fields in TGID accounting
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, balbirs@nvidia.com, 
	bsingharora@gmail.com, oleg@redhat.com, thomas.orgis@uni-hamburg.de, 
	shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bradley,

Thanks for picking this up! I've also been wanting to unify the
accounting fields between the PID and TGID paths, just haven't found
the time to work on it.

On Thu, Dec 10, 2026 at 12:24=E2=80=AFAM Bradley Morgan
<bradley.morgan@linux.dev> wrote:
>
> The TGID record is still thin. tgid_stats_add_task() only
> accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
> nvcsw and nivcsw, and everything else in the record stays zero.
> Thomas has to count every thread himself to get the rest, which
> is the exact overhead he wanted rid of.
>
> You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
> assign instead of adding, and bacct sets per task identity fields
> that make no sense summed across a group. So this adds an accumulate
> version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
> and does the rest in tgid_stats_add_task() itself.
>
> Sums across the group, ac_minflt, ac_majflt, the scaled times,
> coremem, virtmem and the read and write stats. Max, not sum, for
> hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
> in ac_tgetime, set from the group leader, not summed. Exe dev and
> inode from the group leader only, every thread in the group shares
> the same exe. Well, the counter bit is a edge case within itself,
> dead threads counted once at exit, live threads counted on each
> query, the live scan is never written back so a thread is never
> counted twice..
>
> The highwater and exe reads happen at exit time too, before
> exit_mm() runs in do_exit(), so the mm is still there to read.
> Whether get_task_mm() and get_task_exe_file() are safe under the
> siglock there and under the sighand lock on the query path is an
> open question, see the cover letter.
>
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  include/linux/tsacct_kern.h |  3 +++
>  kernel/taskstats.c          | 24 +++++++++++++++++++++++-
>  kernel/tsacct.c             | 35 +++++++++++++++++++++++++++++++++++
>  3 files changed, 61 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
> index 000000000000..000000000000 100644
> --- a/include/linux/tsacct_kern.h
> +++ b/include/linux/tsacct_kern.h
> @@ -21,6 +21,7 @@ extern void bacct_add_tsk(struct user_namespace *user_n=
s,
>
>  #ifdef CONFIG_TASK_XACCT
>  extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p=
);
> +extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_stru=
ct *p);
>  extern void acct_update_integrals(struct task_struct *tsk);
>  extern void acct_account_cputime(struct task_struct *tsk);
>  extern void acct_clear_integrals(struct task_struct *tsk);
> @@ -28,5 +29,7 @@ extern void acct_clear_integrals(struct task_struct *ts=
k);
>  static inline void xacct_add_tsk(struct taskstats *stats, struct task_st=
ruct *p)
>  {}
> +static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct ta=
sk_struct *p)
> +{}
>  static inline void acct_update_integrals(struct task_struct *tsk)
>  {}
>  static inline void acct_account_cputime(struct task_struct *tsk)
> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index 000000000000..000000000000 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -209,10 +209,10 @@ static int fill_stats_for_pid(pid_t pid, struct tas=
kstats *stats)
>         return 0;
>  }
>
>  static void tgid_stats_add_task(struct taskstats *stats,
>                                 struct task_struct *tsk, u64 now_ns)
>  {
> -       u64 delta, utime, stime;
> +       u64 delta, utime, stime, utimescaled, stimescaled;
>
>         /*
>          * Each accounting subsystem calls its functions here to
> @@ -226,15 +226,37 @@ static void tgid_stats_add_task(struct taskstats *s=
tats,
>         /* calculate task elapsed time in nsec */
>         delta =3D now_ns - tsk->start_time;
>         /* Convert to micro seconds */
>         do_div(delta, NSEC_PER_USEC);
>         stats->ac_etime +=3D delta;
>
> +       /* group walltime, same for every thread, set not summed */
> +       delta =3D now_ns - tsk->group_leader->start_time;
> +       do_div(delta, NSEC_PER_USEC);
> +       stats->ac_tgetime =3D delta;
> +
>         task_cputime(tsk, &utime, &stime);
>         stats->ac_utime +=3D div_u64(utime, NSEC_PER_USEC);
>         stats->ac_stime +=3D div_u64(stime, NSEC_PER_USEC);
>
> +       task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +       stats->ac_utimescaled +=3D div_u64(utimescaled, NSEC_PER_USEC);
> +       stats->ac_stimescaled +=3D div_u64(stimescaled, NSEC_PER_USEC);
> +
>         stats->nvcsw +=3D tsk->nvcsw;
>         stats->nivcsw +=3D tsk->nivcsw;
> +
> +       stats->ac_minflt +=3D tsk->min_flt;
> +       stats->ac_majflt +=3D tsk->maj_flt;
> +
> +       /* total tasks over the group lifetime, one per thread */
> +       stats->ac_tgid_tasks++;
> +
> +       /* extended accounting, summed except highwater which is a max */
> +       xacct_add_tgid_tsk(stats, tsk);
> +
> +       /* exe info comes from the leader only, every thread shares it */
> +       if (tsk =3D=3D tsk->group_leader)
> +               exe_add_tsk(stats, tsk);
>  }
>
>  static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 000000000000..000000000000 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -113,6 +113,41 @@ void xacct_add_tsk(struct taskstats *stats, struct t=
ask_struct *p)
>         stats->cancelled_write_bytes =3D 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed, highwater is a max. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +       struct mm_struct *mm;
> +       u64 coremem, virtmem, hiwater_rss, hiwater_vm;
> +
> +       /* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integ=
rals */
> +       coremem =3D p->acct_rss_mem1 * PAGE_SIZE;
> +       do_div(coremem, 1000 * KB);
> +       stats->coremem +=3D coremem;
> +       virtmem =3D p->acct_vm_mem1 * PAGE_SIZE;
> +       do_div(virtmem, 1000 * KB);
> +       stats->virtmem +=3D virtmem;
> +       mm =3D get_task_mm(p);
> +       if (mm) {
> +               /* adjust to KB unit */
> +               hiwater_rss =3D get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
> +               hiwater_vm =3D get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
> +               if (hiwater_rss > stats->hiwater_rss)
> +                       stats->hiwater_rss =3D hiwater_rss;
> +               if (hiwater_vm > stats->hiwater_vm)
> +                       stats->hiwater_vm =3D hiwater_vm;
> +               mmput(mm);
> +       }

All threads in a thread group share the same mm_struct, so
hiwater_rss and hiwater_vm are process-wide rather than per-thread
stats. Reading mm inside xacct_add_tgid_tsk() means
fill_stats_for_tgid() repeatedly acquires/releases alloc_lock and
mm_users on the exact same mm for every live thread in the
for_each_thread() loop.

Since mm is shared across the group, sampling hiwater_rss, hiwater_vm,
and exe_file once outside sighand->siglock avoids both the redundant per-ta=
sk
reads and the locking issues.

> +       stats->read_char +=3D p->ioac.rchar & KB_MASK;
> +       stats->write_char +=3D p->ioac.wchar & KB_MASK;
> +       stats->read_syscalls +=3D p->ioac.syscr & KB_MASK;
> +       stats->write_syscalls +=3D p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +       stats->read_bytes +=3D p->ioac.read_bytes & KB_MASK;
> +       stats->write_bytes +=3D p->ioac.write_bytes & KB_MASK;
> +       stats->cancelled_write_bytes +=3D p->ioac.cancelled_write_bytes &=
 KB_MASK;
> +#endif
> +}
>  #undef KB
>  #undef MB
>
> --
> 2.43.0

Thanks,
Yiyang Chen
