Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517034;
	b=pvzuOLnPr/wRnMI4wolAJapvvk/xY6+xbSTXfj36cnSZdh8hyFj8NYufDSd/uWmrPwgh
	 mU30kIs3Dwol11vkm2up9LXP07zPpNEFTZgpPn6q2Dd1KCfPrQ4zYj1iKbwAhOhj/AEwn
	 +yNin3YN2ynPvW9lHYoQewRksriWGTH7sMkrWLBnn4eo02/TwxE6HPMB0QYZwWwT7720p
	 8TOyviXXJWd3n2pWIPCWWQ20iZGpvMv1R2LlgUMERkjxZ0cHCm/UpcolfhANkoT/3C6tl
	 b0JkAMo3V1QiRlOSUoq9uAelO4E/D/k/8DuRElX9rP9OBR9auQ3vXMqDm0HIOplnfzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AFUYR8NIZ8c/3KasACmnP/eCGTQHgHKaNQGaPtEh5tU=;
	b=rdEZloywgoGmF6NShngEBcZg5/1wh/LmyIbBI638jP2uT86jRdWWoCXFImqcgopazK5X
	 0tcz18f9GNDTPcyXDnSPUBoVPGP5JiGdXO+H75+Ht7IXLINL0+LqULSFKT5/tAZTXBx/h
	 uGoYs2SUI3JBmwL6DrUwgOLJ3MuuffNz2KkAc8phYAIft+zzWj5HNMp+7FsDnel8HAK7w
	 muXWY3+BzuS1b7/VMjjtHaRjzIZtFQ72/XNhJ8gi+CHLJKBS6nU6k7RjRJCCXYCEgqoBe
	 YhwBuXAx1141xe4lxpdR2CYNjedK5bQP8fr073XbmzkK/9kVcAaMbIoAoZJxuSr6Iuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FP10Nz/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13714606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13714606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP10Nz/b
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5127c7abd5so372649966b.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:30:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796517032; cv=none;
        d=google.com; s=arc-20260327;
        b=haqdJQojLDSlm16C+coexgmTc5hArwg0tHXHi3vgJIyqFWFEH43F7T8ZBtlbzEW24t
         pcIViD2C8XeHg+/ktpgf/yfHistPfU+djCZzGqAzj+NeRuoJbPD0jp7TJh38GUSrAfCb
         Cn6CqfAYM7MScjil/6OxQhdJ9UtPuKjaisfQ5KuUkWj2Y2Zk4awfKME91Uuu7WI091Fo
         pCkhrFa25q0ag9rnKObe7epb6h8dqPWUV006wq5yvLrL4oX8BCaiFtw+x6tN2v1XEr9O
         Q9WDVRpxqLSEDQNASa2jgytg908JLGlGDtrkhoMcmSu+8G3nya3QMmuHoY1o60aPa+Ro
         ReZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AFUYR8NIZ8c/3KasACmnP/eCGTQHgHKaNQGaPtEh5tU=;
        fh=EK5gmGrhricNTrFZcd4cyzFMG9EGjBjNZeyCCa46Xkc=;
        b=E6kc7w9lFZ+rwVT5U/G5boXrW9lASxRwl8XHi8DoBN2M1lVZg00mN6SvI/dOwGjAuh
         FKwH+7nj52whvt8O3OCy6gStBPo7V82KEOHsZipEeqaA5T+U3ViDEOUwU1uc93e9glTj
         TEtFLL3Ta/YpntB57Jfl6uyYtkhDGAmPKKEcCtoj1HzKDSbvYXtkuQbuWC0ERal2wMll
         5pmOd9DCLbHa+OR06bRa2/mu/YgiXlSywazlyqk/T8ZR7S+yBRlEj61kCUuryZQHVV/A
         bbGNCSqYZikcWQjgGzGnBokn563hmwBNhf/Vo3zgPI0tKGxEnUFcVKU514eLUWJXUCdG
         hqwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517032; x=1797121832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFUYR8NIZ8c/3KasACmnP/eCGTQHgHKaNQGaPtEh5tU=;
        b=FP10Nz/bM3M5YkwOlDmp3V8dXgFbQqSrgfQHmvYARMTwEDaSaGCw0SW2mU533xa4oO
         EyT7p072qgc37NpYtiT6wplYaRyrP87BLJj0PzqrGubQRrQsNpSDnpqw5LGrecpORSgf
         RPN4KKz/PBDOQr7EfpHrOe2rXy/r8q7kaoHPYkM8f3mplR9H7j46dH6pUNG3KhJW/ugs
         2ps7vhCRHb22jkUtTpmWixMmIQ1gpt8QLDcSYzG3JeJ2c4i+qX1k9CjPCmpeX0Ub7qsf
         bqO/jrZ7EwpXXxwpeZwgAalPZQNmIB+C9yojXErS2bh6RZ22md2A3eek/40fhbCCmiMS
         mFoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517032; x=1797121832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFUYR8NIZ8c/3KasACmnP/eCGTQHgHKaNQGaPtEh5tU=;
        b=J+bVFHTI79vaorcn4NGJgdyBM1tCn0n1jkZYtCBNKHCWWduV3lVpKTa+aW46HTLRQF
         f6CCPpSBak/XZEjjFCE8zywWf/pfoY1+3s0bs1d5IwHAO2vrbWbIXxYNgMpZOjhHGd2y
         f+g8bAtEXE0o7ciyvkhlb7UCmNPidm9F0OVDyBBRHf7zsfdaSBnTi3dpF2LdMxKKRYIH
         clI0rIRc7JXok0JV67ZzdNnLsWZICL94vIrUlFaU62WhqOyJW9AdyM7vUF49LwaMRLly
         Y5z5AkEtDdrSWnjqWmO5l6//BftBRK6JHvh213vLMdomjjlo37uYSAtBADDCAMgtBddv
         1AvQ==
X-Forwarded-Encrypted: i=1; AL+hErFclXHvUlVxlfsRQV9ktPOTBX/7wYSmnL41xzpEDA+1CCthUlF/upPgWzeWSneJe/72/Ybp9ndIB08sfeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL++2uLZj6WCkdXzyQrusJuY9nBg6w94W4Qj/MI3pjvN6VJYGY
	YDK+8vt+FWz5IGM2uO+Zt+PD4hGbL/I1+CvPp72l4nbgkNfDyx7BjKh15hDasioxy+TLHcR1zuZ
	BSgHRw/FPV9NEwB9hh9clcGwHG0Gg7HHqP93lSRM=
X-Gm-Gg: AZFdTZc9Vj2/esorp+vWy7gRPSJ90u4RAu/TbA83+QdbPMfgvakzSvuXV//H+MtlfrO
	pj4w6e1lMoVxqKMTDzqVPZBBNgQ7/NiLlicB/gT0Z9JXRdJYJOAwI/kfilonVRolxCiXxktOLP0
	xPOTHq8YdkEpWQdIGLPKE7D7J+qwJf1gevZdLHOfSFX7wwQ+J263XOuWFyhuTBh5gvp26G1VuJE
	apN1LNspbug54GifNTQQkEQDG0tdPpSDTxdgAyx6JEj31PKyoezfZCFrALeIsT2gEYfBmw5ZbxP
	s2mTZaVeGb9UrZDO1f9A145fVHIKVvjsC3QuvQkY26smU/Wu+6QZ74DAa7LT6uYaVVS3DcrWeHL
	i6xZlniA2XLS8gV5IWckQuKKzmNDKR1srU/kxjpywDiVqM5b5S2quYYSk/0LSinkBW3i5/Kebx2
	TiGPt0+y4NyJ2mVWKo7PM6uYI=
X-Received: by 2002:a17:907:3ea1:b0:c2d:c800:d797 with SMTP id
 a640c23a62f3a-c5262002f3bmr378953566b.6.1796517032056; Sat, 05 Dec 2026
 16:30:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com> <20261205-alpha-rpcc-smp-v1-2-aae5b79e7bac@gmail.com>
In-Reply-To: <20261205-alpha-rpcc-smp-v1-2-aae5b79e7bac@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 6 Dec 2026 01:30:21 +0100
X-Gm-Features: Aa3M54q592k6fU1mwlCNdUJWEcPmkqBk3FveJ_c3p9E5acnb_mjUBckkZ_zEhQI
Message-ID: <CA+=Fv5SwokyvNbDeKKDAH1BQgKhts8akSoC8BtNY1n-OgnRR9A@mail.gmail.com>
Subject: Re: [PATCH 2/2] alpha: Synchronize rpcc across CPUs on SMP
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sat, Dec 5, 2026 at 9:38=E2=80=AFPM Matt Turner <mattst88@gmail.com> wro=
te:
>
> The rpcc clocksource is registered only when the HWRPB lists a single
> processor, because the CPUs' cycle counters are not synchronized. SMP
> machines therefore fall back to the jiffies clocksource, with a
> resolution of one tick.
>
> The counters cannot be synchronized directly. Firmware zeroes each CPU's
> counter separately, in PALcode reset initialization when that CPU starts,
> and only PALcode can write CC_CTL. The Marvel firmware's Tru64 PALcode
> never writes it and offers no CSERVE function that does; Tru64 itself
> never corrects the counters, because it does not use them to keep time.
> On an ES47 with two 1.3 GHz EV7s the counters differ by about half a
> second.
>
> Instead, keep a per-CPU offset that the clocksource read adds to the
> counter, the way the parisc cr16 patch under review does, and measure
> each CPU's offset against a reference CPU before the clocksource is
> registered. The measurement is a ping-pong over a shared cache line with
> interrupts disabled on both CPUs: the target CPU reads its counter, asks
> the reference CPU for a timestamp, and reads its counter again when the
> reply arrives. The reply is assumed to have been taken halfway through
> the round trip, and the round with the shortest round trip out of 64
> wins. The counters are 32 bits wide, so all of this is modulo 2^32.
>
> Measure once, at boot. On the ES47, measurements repeated every minute
> for 20 minutes differed by at most 275 cycles with no trend, so the
> counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
> measuring later.
>
> An offset cannot correct counters that run at different rates. From
> revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
> frequency (Tru64 reads it there); keep the jiffies clocksource if any two
> differ.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/include/asm/hwrpb.h |   1 +
>  arch/alpha/kernel/time.c       | 203 +++++++++++++++++++++++++++++++++++=
++++--
>  2 files changed, 194 insertions(+), 10 deletions(-)
>
> diff --git a/arch/alpha/include/asm/hwrpb.h b/arch/alpha/include/asm/hwrp=
b.h
> index db831cf8de10..5469c97b9733 100644
> --- a/arch/alpha/include/asm/hwrpb.h
> +++ b/arch/alpha/include/asm/hwrpb.h
> @@ -114,6 +114,7 @@ struct percpu_struct {
>         unsigned long console_data_log_pa;
>         unsigned long console_data_log_length;
>         unsigned long bcache_info;
> +       unsigned long cycle_freq;       /* HWRPB revision > 12 */
>  };
>
>  struct procdesc_struct {
> diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
> index 7a5aa0ce5ac5..fd797e42d243 100644
> --- a/arch/alpha/kernel/time.c
> +++ b/arch/alpha/kernel/time.c
> @@ -44,6 +44,8 @@
>  #include <linux/timex.h>
>  #include <linux/clocksource.h>
>  #include <linux/clockchips.h>
> +#include <linux/percpu.h>
> +#include <linux/smp.h>
>
>  #include "proto.h"
>  #include "irq_impl.h"
> @@ -249,20 +251,200 @@ common_init_rtc(void)
>  /*
>   * The RPCC as a clocksource primitive.
>   *
> - * While we have free-running timecounters running on all CPUs, and we m=
ake
> - * a half-hearted attempt in init_rtc_rpcc_info to sync the timecounter
> - * with the wall clock, that initialization isn't kept up-to-date across
> - * different time counters in SMP mode.  Therefore we can only use this
> - * method when there's only one CPU enabled.
> + * Firmware zeroes each CPU's cycle counter separately, when the CPU sta=
rts,
> + * and only PALcode can write it, so on SMP the counters of different CP=
Us
> + * disagree. Keep a per-CPU offset that aligns each CPU's counter with a
> + * reference CPU's, measured once before the clocksource is registered.
> + * Only the clocksource applies it.
>   *
>   * When using the WTINT PALcall, the RPCC may shift to a lower frequency=
,
>   * or stop altogether, while waiting for the interrupt.  Therefore we ca=
nnot
>   * use this method when the PALcode implements WTINT.
>   */
>
> +#ifdef CONFIG_SMP
> +static DEFINE_PER_CPU(u32, rpcc_offset);
> +
> +static inline u32 rpcc_this_cpu_offset(void)
> +{
> +       return __this_cpu_read(rpcc_offset);
> +}
> +
> +#define RPCC_SYNC_ROUNDS       64
> +
> +/*
> + * The target CPU asks for a timestamp by setting @go, and the reference=
 CPU
> + * replies with its adjusted counter in @ref_time (never 0). The target =
takes
> + * the reply as having been read halfway through its round trip and keep=
s the
> + * round with the shortest round trip.
> + *
> + * Each flag is set with a release store and polled with an acquire load=
, so
> + * that a CPU clearing @go or @ref_time for the next round, or writing i=
ts
> + * new offset before @done, is seen to do so before the flag it then set=
s.
> + *
> + * The counters are 32 bits wide; all arithmetic on them is modulo 2^32.
> + */
> +static struct {
> +       unsigned long go;
> +       unsigned long ref_time;
> +       unsigned long done;
> +       unsigned long rtt;
> +} rpcc_sync ____cacheline_aligned_in_smp;
> +
> +static void __init rpcc_sync_target(void *unused)
> +{
> +       u32 t0, t1, tm, rtt;
> +       u32 best_rtt =3D U32_MAX, best_mid =3D 0, best_tm =3D 0;
> +       int i;
> +
> +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> +               t0 =3D rpcc();
> +               /* Orders the clearing of @ref_time before the request. *=
/
> +               smp_store_release(&rpcc_sync.go, 1);
> +               /* Pairs with the release of @ref_time in rpcc_sync_cpu()=
. */
> +               while (!(tm =3D smp_load_acquire(&rpcc_sync.ref_time)))
> +                       cpu_relax();
> +               /* Do not let the read of the counter pass the load above=
. */
> +               mb();
> +               t1 =3D rpcc();
> +               WRITE_ONCE(rpcc_sync.ref_time, 0);
> +
> +               rtt =3D t1 - t0;
> +               if (rtt < best_rtt) {
> +                       best_rtt =3D rtt;
> +                       best_mid =3D t0 + rtt / 2;
> +                       best_tm =3D tm;
> +               }
> +       }
> +
> +       rpcc_sync.rtt =3D best_rtt;
> +       __this_cpu_write(rpcc_offset, best_tm - best_mid);
> +
> +       /* Publishes the results above; pairs with rpcc_sync_cpu(). */
> +       smp_store_release(&rpcc_sync.done, 1);
> +}
> +
> +static void __init rpcc_sync_wait(unsigned long *flag)
> +{
> +       /* Pairs with the release of @flag in rpcc_sync_target(). */
> +       while (!smp_load_acquire(flag))
> +               cpu_relax();
> +}
> +
> +/* Align @cpu's counter with this CPU's. Called with migration disabled.=
 */
> +static void __init rpcc_sync_cpu(unsigned int cpu)
> +{
> +       unsigned long flags;
> +       u32 tm;
> +       int i;
> +
> +       rpcc_sync.go =3D 0;
> +       rpcc_sync.ref_time =3D 0;
> +       rpcc_sync.done =3D 0;
> +
> +       preempt_disable();
> +       if (smp_call_function_single(cpu, rpcc_sync_target, NULL, 0)) {
> +               preempt_enable();
> +               return;
> +       }
> +
> +       /*
> +        * Wait for the first request with interrupts enabled: the target=
 CPU
> +        * may be waiting for this one to answer an IPI before it can run
> +        * rpcc_sync_target(). That only lengthens the first round trip.
> +        */
> +       rpcc_sync_wait(&rpcc_sync.go);
> +       local_irq_save(flags);
> +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> +               if (i)
> +                       rpcc_sync_wait(&rpcc_sync.go);
> +               WRITE_ONCE(rpcc_sync.go, 0);
> +               /* Do not let the read of the counter pass the load above=
. */
> +               mb();
> +               tm =3D rpcc() + rpcc_this_cpu_offset();
> +               /* Orders the clearing of @go before the reply. */
> +               smp_store_release(&rpcc_sync.ref_time, tm ?: 1);
> +       }
> +       local_irq_restore(flags);
> +
> +       rpcc_sync_wait(&rpcc_sync.done);
> +       preempt_enable();
> +
> +       pr_info("rpcc: CPU%u offset %d cycles (reference CPU%u, round tri=
p %lu cycles)\n",
> +               cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id(),
> +               rpcc_sync.rtt);
> +}
> +
> +/*
> + * An offset corrects only counters that run at the same rate. From HWRP=
B
> + * revision 13 on, each CPU's slot may give its own cycle counter freque=
ncy.
> + */
> +static bool __init rpcc_same_freq(void)
> +{
> +       unsigned long freq =3D 0;
> +       unsigned int cpu;
> +
> +       if (hwrpb->revision <=3D 12)
> +               return true;
> +
> +       for_each_online_cpu(cpu) {
> +               struct percpu_struct *slot =3D (struct percpu_struct *)
> +                       ((char *)hwrpb + hwrpb->processor_offset
> +                        + cpu * hwrpb->processor_size);
> +
> +               if (!slot->cycle_freq)
> +                       continue;

Table 26-4 of the Alpha Architecture Reference Manual says a zero
per-CPU frequency means to use HWRPB+112. If one CPU inherits that
frequency and another reports a different one explicitly, skipping
the zero entry makes rpcc_same_freq() accept the pair.

Could we compare slot->cycle_freq ?: hwrpb->cycle_freq for each
online CPU instead? A fixed offset can't correct that rate difference.

Thanks,
Magnus


> +               if (freq && slot->cycle_freq !=3D freq) {
> +                       pr_info("rpcc: CPU%u counts at %lu Hz, not %lu Hz=
\n",
> +                               cpu, slot->cycle_freq, freq);
> +                       return false;
> +               }
> +               freq =3D slot->cycle_freq;
> +       }
> +
> +       return true;
> +}
> +
> +static bool __init rpcc_sync_init(void)
> +{
> +       unsigned int cpu;
> +
> +       if (num_online_cpus() =3D=3D 1)
> +               return true;
> +
> +       if (!rpcc_same_freq())
> +               return false;
> +
> +       migrate_disable();
> +       for_each_online_cpu(cpu) {
> +               if (cpu !=3D smp_processor_id())
> +                       rpcc_sync_cpu(cpu);
> +       }
> +       migrate_enable();
> +
> +       return true;
> +}
> +#else
> +static inline u32 rpcc_this_cpu_offset(void)
> +{
> +       return 0;
> +}
> +
> +static inline bool rpcc_sync_init(void)
> +{
> +       return true;
> +}
> +#endif /* CONFIG_SMP */
> +
>  static u64 read_rpcc(struct clocksource *cs)
>  {
> -       return rpcc();
> +       u32 now;
> +
> +       preempt_disable_notrace();
> +       now =3D rpcc() + rpcc_this_cpu_offset();
> +       preempt_enable_notrace();
> +
> +       return now;
>  }
>
>  static struct clocksource clocksource_rpcc =3D {
> @@ -444,7 +626,8 @@ time_init(void)
>
>  /*
>   * Registered from an initcall rather than time_init(), which runs with
> - * interrupts disabled, too early to probe for WTINT.
> + * interrupts disabled, too early to probe for WTINT, and before the
> + * secondary CPUs are up to have their counters measured.
>   */
>  static int __init init_rpcc_clocksource(void)
>  {
> @@ -453,9 +636,6 @@ static int __init init_rpcc_clocksource(void)
>                 return 0;
>
>         /* See above for restrictions on using clocksource_rpcc.  */
> -       if (hwrpb->nr_processors !=3D 1)
> -               return 0;
> -
>         if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
>                 /* Returns at the next interrupt, or traps if unimplement=
ed. */
>                 wtint(0);
> @@ -463,6 +643,9 @@ static int __init init_rpcc_clocksource(void)
>                         return 0;
>         }
>
> +       if (!rpcc_sync_init())
> +               return 0;
> +
>         clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
>
>         return 0;
>
> --
> 2.56.1
>
