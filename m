Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204604;
	b=grbB3U03TNK0tik/XX0ov0KGrqkvS9rf3ENW4MAj1ofasvfDjVtV+8wC2M2fDPhKlUsO
	 r3iqQfZUAyXqIkylPJoKa5MjgoJqeHDqfdeXiUKZ1aXgOhj0dXG9DcOBh9ofAHW8EAGK2
	 4rgGpUYrmVqTYmpz6OhixQonrwziN4tWadikCe2gq8LQX5LJziky91Q8fIOs1QRuyPQ7q
	 ckO81IjZtaB2Bh8cgXAsNlpuluMNYaVdoY/sYZt6rtX7kvH0Tjh+cI2Ne57utPZ0X+3hb
	 BoDGMeEvnDygQNq0+m925Bz4TAfqyn6NO4nVxk4qXhghQm0VDFHLA4kc56h/qHyLxrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
	b=EC5gAFMfziCQse/tjtzZPNC4kj6qmkTIh7khnew74nXBM5TjSefO42Cac2tJ550ylNmj
	 7DbluQpz53zP6YPiFt4ZzK2VqXA87PcTRa3vhJto24RXdEmA5U1KUNlb3Xb/mbT358V0y
	 TX3Npm8KSMa2+3r5/9ekaDm7LjiO85gEYIG9646pJ/x9sVtm4x0xoAzeeIkQCCE/YbNx+
	 KWrXpAWfxQogg0/6P4HXq6ElFfCuAy+WcWRb2f4+6CSSM29CpDxHSIIKqsEqD3yz4e4b/
	 WGoWpxsYr81McirZwXaWxREb9RMqrGdKXNr5neCfhIxOz1FPnu9vYC+ABDT7IU0Z+gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMhYJLU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FBC606A692
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FBC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WRMhYJLU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so105733885e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:43:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204601; cv=none;
        d=google.com; s=arc-20260327;
        b=AJB/byLWrupzO9ifhL8+OXlvOFXQUs6HymoQlxwyEXosFJYB7c+fup2v+mPv2ap/31
         Jag4rlcztjhTRcEt4V9l0flV7ZZrq98MOgSewwH8YM3V7WnTZvAAIP6AQMU7km3GByfb
         Pn8Km/QJAv2ARtAIVLlq3ODwJDjQZ593wEOpxysZrNzfAiBhyAO+LLqJOJ4z6w/KOEc3
         m5XP1pXN/ilIoLzmlmroyL/wqJkQU5fYJNrENuvbp5efnHbclyAGO0IDv/8wcyXxXQai
         jeQkoOi8hV3Fqv68Pw1Jb6mlQBcbLEIJ042FFZZqdabSVe7h5hlXvEQZGKf+DRXZBYod
         m18g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        fh=UMa2T0Ahx7kkC2CFnmjOCwHanM2AdGIPIbriIg8D220=;
        b=MLkhEY424xn7C0xFt2TfvZrgN5j0D3Gvo7bUC6AV0filw+WAKuPUCzH0zo7cGjI+Qu
         zEb4WamfVmMTZkja0GVWfk3Jbfyra2sxOmL3E6CvtX8DMdEVfyAwW40XOWE8xyI0YTjA
         Ik1+XflX6DRvb8O7cO60D1rCc5xhSaZY5AvI2130Hkzglfm5BNcoD4rZldOiMhKZ2KSe
         +kCFQthZ6bB6m9KT4pyBTKOScUEQOEa+RQR2dG+Lyf9C+TLCMNodynHARpuKEplBotFn
         G0GgkMXTbJgBW5uWLuZnJ5G5SJXYVoTAKGUMdfKAb6kJteH7ad+jdGhCJ5rSQoViIRev
         BqXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204601; x=1796809401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        b=WRMhYJLUPtaj4hc+uHjZV/TYTzn4SaH0rGCgfATlemRPKeyKchExkrWg9d3ZyDGHyO
         bXi8LtTOHtN4veFdg0jjIZGmJhJmyPpbXnYmXYck1I9Oeme/GHS/3byrwdm7M6OpZNJr
         ZiZY3iAWEyLYY2n7KXLSje6SoM6seqUuG2fITbC+/jaji5Dflb5MzCBdu7yC9VW+uH/O
         kXB4WWOU5Z6MwkkHrybVH+wCdxI1811OugyTvvsQflJGCSvWz7KYj4/pHv9LYXuKMAUJ
         BOa5CZqR6GO/EIJaNyr8gAB0QneHoWgmoutap5GCA2cAdXnRjP1540+Jggbdw319781G
         DWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204601; x=1796809401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ir+0bHnBurjXONPdlJilDajkJAWo3QDuYXFOfTZe0Y=;
        b=uhSAl2T2tM6mtVsg1mVS/o2CWqOTpB40K7IAuWY17eI4uqbUFEjbCFqYU/5qMdy+NJ
         UN3UNvQvnJr+b2xwvwNeVZ3ke3ZP3lwHb6dj1FWWr8P8s/uwmSZCAgtH1/Mjpard9Nvx
         8IlBey009HXLMJrHSHNlMlrB/fbFkfGOXgnG3fYOvf84BDKRe18xfVYxy97Vy7N8LPLB
         WnxMKWIZHwk+6hfxEUUDe8U7rEGFXUvpEM9uBpNSBv6gf4WNWeUi/wU9mABf+efBn9KS
         vU29ef7qk6djla/aegk73k7jeU2TydfdLLLmLZjSGHGd1cneRar4VKk+2krQk4GEYKcG
         QMHQ==
X-Forwarded-Encrypted: i=1; AL+hErFbDEtAazzIdeX3bMp4d+GTbPqwu6re4dlCA7FI/6eMdKBHHxBlZtDkq3adM+PQWvkIUz+ZDjVAK1n21ho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z/v/cDkb+yxriq6AX44aVYjm+lQkSZvkJm+allpLU6Fo7YvU5
	NN7gOP9XQMr+gd5SRmXQQvzCFBczNUzjIuxR3SH8+W2bmbuAA/G8PI0eXOm7cM+wlCgGro1Up5Z
	J6gdi8Md02bCXyPk+ZTBv7Pmvw2NNtno=
X-Gm-Gg: AZFdTZe9oWuNhm1p/rEtC5DrknG4CHosSAhnG5ZyIchTLQ2Sq05VSrfHBCnNt3AEEVW
	8Nz0xLsDhnU+f0O6uXtrb9lYblQHq4ZcZoHEaEIh4FUs6tJKKTeQKzlsaC3Dq/INB+TLqCAs/8q
	CvsyTaXjTPjR16HWTQC4gkXA1TMra39Z7hYjMvFMb4L5ZEpPVyx+vea+9JnR3de+qPjtghn0Zne
	CAR2FmdQEs2Cn5isAmJhjcRef9Nb1el7HxMffiuua2Tv1fe5kEjP4ahwS8TY78/hcPhyIVByLs0
	f2VpaUcPG6DJJmtw/SJxa1kusE+SRVV9+9TizkKxrAE1F7Qmfliwpb2wS5ot15UbBwh2qqXwaMp
	dHyNaub70mG6DPIDiI5RN+kublfEQ54/OH515IAb+Pm0oFOktzZp5RlhsEsSky+x+N/YE4pxU5t
	CeMRiTJ3HBBJbRjPEQYQ==
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ec99 with SMTP id
 5b1f17b1804b1-4bbc483edcfmr182948635e9.4.1796204600864; Wed, 02 Dec 2026
 01:43:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127130850.3343364-1-elver@google.com>
In-Reply-To: <20261127130850.3343364-1-elver@google.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 2 Dec 2026 17:43:09 +0800
X-Gm-Features: Aa3M54oeCDagdXP6xWL2WcPTx0hnZasp3SZlOGApnuOteXic67MmR_qRD_njfak
Message-ID: <CAN_Opa9r8jMWuSqsY5N+CeCjZwLF1OEsSW3+E8B6ooAYUEmciQ@mail.gmail.com>
Subject: Re: [PATCH v2] kcsan: Detect cross-CPU races on {READ,WRITE}_ONCE_THIS_CPU()
To: Marco Elver <elver@google.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, Alexander Potapenko <glider@google.com>, 
	Boqun Feng <boqun.feng@gmail.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	Dmitry Vyukov <dvyukov@google.com>, linux-arch@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 9:08=E2=80=AFPM Marco Elver <elver@google.com> wrot=
e:
>
> READ_ONCE_THIS_CPU() and WRITE_ONCE_THIS_CPU() identify accesses to
> per-CPU data that are intended to race only with other contexts on the
> same CPU. So far they are plain READ_ONCE() and WRITE_ONCE(): no marked
> accesses involving them are reported, incl. from other CPUs.
>
> Make the new accessors assert exclusivity but ignore same-CPU accesses:
> READ_ONCE_THIS_CPU() asserts no concurrent writers,
> WRITE_ONCE_THIS_CPU() asserts no concurrent accesses.
>
> For KCSAN to ignore racing accesses from other contexts on the same CPU,
> introduce KCSAN_ACCESS_THIS_CPU, which makes KCSAN keep interrupts
> disabled while the watchpoint is set up. A value change without a racing
> access is not reported for these accesses, since it may be due to a
> permitted write from an NMI on the same CPU.
>
> With that, any racing accesses (incl. marked ones) from other CPUs
> involving READ_ONCE_THIS_CPU() and WRITE_ONCE_THIS_CPU() will be
> reported as "KCSAN: assert: race ...".
>
> Suggested-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Kunwu Chan <kunwu.chan@gmail.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Paul E. McKenney <paulmck@kernel.org>
> Signed-off-by: Marco Elver <elver@google.com>
> ---
> v2:
> * Avoid unknown-origin reports from NMI (Kunwu).
> * Fix flaky test (remote_read) (Kunwu).
> ---
>  include/asm-generic/rwonce.h | 22 ++++++--
>  include/linux/kcsan-checks.h |  1 +
>  kernel/kcsan/core.c          | 10 +++-
>  kernel/kcsan/kcsan_test.c    | 99 ++++++++++++++++++++++++++++++++++++
>  4 files changed, 126 insertions(+), 6 deletions(-)
>
> diff --git a/include/asm-generic/rwonce.h b/include/asm-generic/rwonce.h
> index 3dc65a3310fb..e2d563096738 100644
> --- a/include/asm-generic/rwonce.h
> +++ b/include/asm-generic/rwonce.h
> @@ -66,11 +66,25 @@ do {                                                 =
                       \
>   * which are intended to race only with accesses from other execution
>   * contexts on the same CPU, e.g. task and interrupt context.
>   *
> - * For now, these are simple wrappers around READ_ONCE() and
> - * WRITE_ONCE().
> + * With KCSAN, concurrent writes (for READ_ONCE_THIS_CPU()) or any concu=
rrent
> + * accesses (for WRITE_ONCE_THIS_CPU()) from other CPUs are reported.
>   */
> -#define READ_ONCE_THIS_CPU(x)          READ_ONCE(x)
> -#define WRITE_ONCE_THIS_CPU(x, val)    WRITE_ONCE(x, val)
> +#define READ_ONCE_THIS_CPU(x)                                          \
> +({                                                                     \
> +       auto __tc_p =3D &(x);                                            =
 \
> +       kcsan_check_access(__tc_p, sizeof(*__tc_p),                     \
> +                          KCSAN_ACCESS_ASSERT | KCSAN_ACCESS_THIS_CPU);\
> +       READ_ONCE(*__tc_p);                                             \
> +})
> +
> +#define WRITE_ONCE_THIS_CPU(x, val)                                    \
> +do {                                                                   \
> +       auto __tc_p =3D &(x);                                            =
 \
> +       kcsan_check_access(__tc_p, sizeof(*__tc_p),                     \
> +                          KCSAN_ACCESS_ASSERT | KCSAN_ACCESS_WRITE |   \
> +                          KCSAN_ACCESS_THIS_CPU);                      \
> +       WRITE_ONCE(*__tc_p, val);                                       \
> +} while (0)
>
>  static __no_sanitize_or_inline
>  unsigned long __read_once_word_nocheck(const void *addr)
> diff --git a/include/linux/kcsan-checks.h b/include/linux/kcsan-checks.h
> index e135dacaa90f..afe50fe351fa 100644
> --- a/include/linux/kcsan-checks.h
> +++ b/include/linux/kcsan-checks.h
> @@ -20,6 +20,7 @@
>  /* The following are special, and never due to compiler instrumentation.=
 */
>  #define KCSAN_ACCESS_ASSERT    (1 << 3) /* Access is an assertion. */
>  #define KCSAN_ACCESS_SCOPED    (1 << 4) /* Access is a scoped access. */
> +#define KCSAN_ACCESS_THIS_CPU  (1 << 5) /* Ignore races from same-CPU ac=
cesses. */
>
>  /*
>   * __kcsan_*: Always calls into the runtime when KCSAN is enabled. This =
may be used
> diff --git a/kernel/kcsan/core.c b/kernel/kcsan/core.c
> index 26755add7cdb..b3e0c2627712 100644
> --- a/kernel/kcsan/core.c
> +++ b/kernel/kcsan/core.c
> @@ -567,9 +567,13 @@ kcsan_setup_watchpoint(const volatile void *ptr, siz=
e_t size, int type, unsigned
>          *      1. Races of the reordered access with interrupts. To avoi=
d, if
>          *         the current access is reorder_access, disable interrup=
ts.
>          *      2. Avoid races of scoped accesses from nested interrupts =
(below).
> +        *
> +        * Similarly, KCSAN_ACCESS_THIS_CPU accesses may only race with
> +        * interrupts on the same CPU: disable interrupts, so that only r=
aces
> +        * with other CPUs are detected.
>          */
>         is_reorder_access =3D find_reorder_access(ctx, ptr, size, type, i=
p);
> -       if (is_reorder_access)
> +       if (is_reorder_access || (type & KCSAN_ACCESS_THIS_CPU))
>                 interrupt_watcher =3D false;
>         /*
>          * Avoid races of scoped accesses from nested interrupts (or sche=
duler).
> @@ -685,7 +689,9 @@ kcsan_setup_watchpoint(const volatile void *ptr, size=
_t size, int type, unsigned
>                 kcsan_report_known_origin(ptr, size, type, ip,
>                                           value_change, watchpoint - watc=
hpoints,
>                                           old, new, access_mask);
> -       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE) {
> +       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE &&
> +                  /* May be due to a permitted write from NMI on this CP=
U. */
> +                  !(type & KCSAN_ACCESS_THIS_CPU)) {
>                 /* Inferring a race, since the value should not have chan=
ged. */
>
>                 atomic_long_inc(&kcsan_counters[KCSAN_COUNTER_RACES_UNKNO=
WN_ORIGIN]);
> diff --git a/kernel/kcsan/kcsan_test.c b/kernel/kcsan/kcsan_test.c
> index 1c8853f14dae..1edf9f3539d4 100644
> --- a/kernel/kcsan/kcsan_test.c
> +++ b/kernel/kcsan/kcsan_test.c
> @@ -22,6 +22,7 @@
>  #include <linux/kcsan-checks.h>
>  #include <linux/kernel.h>
>  #include <linux/mutex.h>
> +#include <linux/percpu.h>
>  #include <linux/sched.h>
>  #include <linux/seqlock.h>
>  #include <linux/spinlock.h>
> @@ -337,6 +338,7 @@ static struct {
>         long val[8];
>  } test_struct;
>  static long __data_racy test_data_racy;
> +static DEFINE_PER_CPU(long, test_pcpu_var);
>  static DEFINE_SEQLOCK(test_seqlock);
>  static DEFINE_SPINLOCK(test_spinlock);
>  static DEFINE_MUTEX(test_mutex);
> @@ -403,6 +405,42 @@ static noinline void test_kernel_assert_access(void)
>         ASSERT_EXCLUSIVE_ACCESS(test_var);
>  }
>
> +static noinline void test_kernel_read_this_cpu(void)
> +{
> +       sink_value(READ_ONCE_THIS_CPU(test_var));
> +}
> +
> +static noinline void test_kernel_write_this_cpu(void)
> +{
> +       preempt_disable();
> +       WRITE_ONCE_THIS_CPU(*this_cpu_ptr(&test_pcpu_var), 42);
> +       preempt_enable();
> +}
> +
> +/* Plain reads of other CPUs' instances. */
> +static noinline void test_kernel_read_remote_cpus(void)
> +{
> +       int this_cpu =3D get_cpu();
> +       int cpu;
> +
> +       for_each_online_cpu(cpu) {
> +               if (cpu !=3D this_cpu)
> +                       sink_value(per_cpu(test_pcpu_var, cpu));
> +       }
> +       put_cpu();
> +}
> +
> +static noinline void test_kernel_reset_this_cpu(void)
> +{
> +       long *p;
> +
> +       preempt_disable();
> +       p =3D this_cpu_ptr(&test_pcpu_var);
> +       if (READ_ONCE_THIS_CPU(*p))
> +               WRITE_ONCE_THIS_CPU(*p, 0);
> +       preempt_enable();
> +}
> +
>  #define TEST_CHANGE_BITS 0xff00ff00
>
>  static noinline void test_kernel_change_bits(void)
> @@ -1223,6 +1261,64 @@ static void test_assert_exclusive_access_scoped(st=
ruct kunit *test)
>         KUNIT_EXPECT_FALSE(test, match_expect_inscope);
>  }
>
> +/* Test that remote writes racing with READ_ONCE_THIS_CPU() are reported=
. */
> +__no_kcsan
> +static void test_this_cpu_remote_write(struct kunit *test)
> +{
> +       struct expect_report expect =3D {
> +               .access =3D {
> +                       { test_kernel_read_this_cpu, &test_var, sizeof(te=
st_var), KCSAN_ACCESS_ASSERT },
> +                       { test_kernel_write_atomic, &test_var, sizeof(tes=
t_var), KCSAN_ACCESS_WRITE | KCSAN_ACCESS_ATOMIC },
> +               },
> +       };
> +       bool match_expect =3D false;
> +
> +       KCSAN_TEST_REQUIRES(test, !IS_ENABLED(CONFIG_KCSAN_IGNORE_ATOMICS=
));
> +
> +       begin_test_checks(test_kernel_read_this_cpu, test_kernel_write_at=
omic);
> +       do {
> +               match_expect =3D report_matches(&expect);
> +       } while (!end_test_checks(match_expect));
> +       KUNIT_EXPECT_TRUE(test, match_expect);
> +}
> +
> +/* Test that remote reads racing with WRITE_ONCE_THIS_CPU() are reported=
. */
> +__no_kcsan
> +static void test_this_cpu_remote_read(struct kunit *test)
> +{
> +       struct expect_report expect =3D {
> +               .access =3D {
> +                       /* Address unchecked: may be any CPU's instance. =
*/
> +                       { test_kernel_write_this_cpu, NULL, 0, KCSAN_ACCE=
SS_ASSERT | KCSAN_ACCESS_WRITE },
> +                       { test_kernel_read_remote_cpus, NULL, 0, 0 },
> +               },
> +       };
> +       bool match_expect =3D false;
> +
> +       begin_test_checks(test_kernel_write_this_cpu, test_kernel_read_re=
mote_cpus);
> +       do {
> +               match_expect =3D report_matches(&expect);
> +       } while (!end_test_checks(match_expect));
> +       KUNIT_EXPECT_TRUE(test, match_expect);
> +}
> +
> +/*
> + * Test that races between task and interrupt on the same CPU's instance=
 are not
> + * reported; the test threads' timers access the same per-CPU instance a=
s the
> + * interrupted thread. Only meaningful with CONFIG_KCSAN_INTERRUPT_WATCH=
ER=3Dy.
> + */
> +__no_kcsan
> +static void test_this_cpu_local_noreport(struct kunit *test)
> +{
> +       bool match_never =3D false;
> +
> +       begin_test_checks(test_kernel_write_this_cpu, test_kernel_reset_t=
his_cpu);
> +       do {
> +               match_never =3D report_available();
> +       } while (!end_test_checks(match_never));
> +       KUNIT_EXPECT_FALSE(test, match_never);
> +}
> +
>  /*
>   * jiffies is special (declared to be volatile) and its accesses are typ=
ically
>   * not marked; this test ensures that the compiler nor KCSAN gets confus=
ed about
> @@ -1485,6 +1581,9 @@ static struct kunit_case kcsan_test_cases[] =3D {
>         KCSAN_KUNIT_CASE(test_assert_exclusive_bits_nochange),
>         KCSAN_KUNIT_CASE(test_assert_exclusive_writer_scoped),
>         KCSAN_KUNIT_CASE(test_assert_exclusive_access_scoped),
> +       KCSAN_KUNIT_CASE(test_this_cpu_remote_write),
> +       KCSAN_KUNIT_CASE(test_this_cpu_remote_read),
> +       KCSAN_KUNIT_CASE(test_this_cpu_local_noreport),
>         KCSAN_KUNIT_CASE(test_jiffies_noreport),
>         KCSAN_KUNIT_CASE(test_seqlock_noreport),
>         KCSAN_KUNIT_CASE(test_atomic_builtins),
> --
> 2.56.1.839.g22a8290db9-goog
>

Hi Marco,

I posted my v2 test results in the original thread [1].
My Tested-by applies to this version.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/CAN_Opa8chz9BJS7zDAWkfFvqVLesSYS8zTzUpP6rtJ=
rQa2nLQQ@mail.gmail.com/
