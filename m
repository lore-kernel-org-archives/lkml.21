Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715657;
	b=uuNDv3R5emTG0pWtOgdG0OSFCNSQ/1X5sTkBpNk7O4gIHLheu0WrSHCjMCS5XinFzrWV
	 cf59qFPU17h8rFjuseuTqZgiW9vhX0XMD3UOm6xdmQXb7OkUTMNWNv8qAYC/qyjZ2cTV2
	 C4uzJB2Rmhmy3M4mqTtEhdjLaJZjMFcVTMBwgFHkpFfI53+9p2LiC53V6gXhIIRszuDF3
	 nSnfP8loaD6k7iIRknqtsUY7AptAEHnRLzZt+oEPcMm3FvYU3fyvCSvHXK5Q8TO7HwfEl
	 88OcOCp+QTcAwYW6XYMdcMNRfDq2RulKCcUyQqVJUPJLD9KfRib0woB9p94TwxNx8dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
	b=YoQUyDohQuFxqZ+NhdwSIzwY7QKvyBCssrZ6Jxgz+u7K8D5WUlMRmLyyzuIBk2dnJ56X
	 bk2a3atH9JmJPaKBrS+rl/plNzn/7YgrmxTT5zeefhZdFedJlyg2TGpJe2K/+7EdD4bqQ
	 PWO2E9kh+Vhe77akTSHbrDNlriKNy9x/f2pCI00Trtx8kOd1RPFhxxGxzfMXnbPEFJ5SG
	 CzgZnTFzNfeucjz+3C/huflDVKtbaHAlLjcNHbypxJJLhBE2sprAC4xP7BF+aVvFNWiPR
	 mO/H29oOIJbG19k+sbbExVaF9UkKHlasuWVXP3QLB6ECS2EDfGHT7QgqFm+QZhaGynQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeHWJknJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86177606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86177606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeHWJknJ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554de631e7so342035066b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715655; cv=none;
        d=google.com; s=arc-20260327;
        b=jWzXee9wmbwqhiXFU7CispXy2NwGyVIH2nP7muxqQ95BNnCOId4rKn/c6WHlPApRED
         kmZ56UMt0Bm4Zf25QU/S1fo348dieYfI5Y+/C0ONR7VTUWT67i1srmaLFQ/ft0aciuvF
         25gwlkDaY0jSG8dr35I9uO2HRenQYl7tnXgj0ODXJu+1lH4zI4I3oiiLSkqwjjVpnkg6
         yz1+G3Vl2Kh9/6jhyM9pf0f2u/zGx7knqprJjKoXvUPZz/WKLMnhsQIT8JzuOGjA6uE5
         PaByvPmNzfN5Jn5QFPx1ObKFePCEazV5qJAfr1KvQEjAs4NKFcZFaFAp1hcfnS30MSA3
         odfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        fh=L7OMac9ty1tc7YX4ZQCaHlnG421dkkdxdnVGwmDBhqk=;
        b=S1uNUEVloCH3R0/98jaoy907SyTyd0XcglxWbywRiryP0uZR5f5rr8lYtWmSrB5bhg
         r0moyLo6j9a9zZvOsK8bgUAuPu/Bpy7sLukEDwswmJYPDIhA9EwrR3zpGEljTN/WSJtA
         Ycx9HOESlVCX2dtmQT9l3YCQZHlNS3FLEXLToKYkRTCAofyDmt5vHNuRzskSQOBakMyu
         YsZEQOvAd2uy5TjDpHclfL6WewP+QD092GY7UwiHcDPbPukktivi2L7Ptk580Nwr9zEC
         wio80cFwCCj4rVMdYVlz8/pQDZSBq0Ld7eYIVvjxC/Y2/5BCP6o0uohcXe2wi95JNYf7
         1SvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715655; x=1797320455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        b=ZeHWJknJY6Frf1FYTERqNSvf1NN9kyRcdmB6077dbaj+JpLrCsOU4+7c/MudCLf2g5
         xq3M1057tjQsWuXcG0dB6j8qZDrVoMt3WR1l0JNaYHeg7Kmo8g4bB94oq5rhEHOy7K8A
         MpTU3/kebKtjWH9WHyVLQIv2g0Q4ZKIxDVMnlMG15QMbNx0+Yj5jlM+No6ZgKEvTiWGY
         0iijmHBsqJdilkw2FLXJYT5wNcAo9OZ+0GodDvg/VRlj1V0LCe/E5VwMwIEUVDqzEXBZ
         zpoMHI8Br0NnS71dDWrZDkCaJ5hkOBd0lw4RyyrgeiiWnAdRtfrmYS1uhCqwt7wLufP4
         eXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715655; x=1797320455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmzxBAFM+x/3hZhJFkykUGkPvinrx6mv3QIlGZfxM/k=;
        b=KvOpjUp1YQz2Qbu5UZah21BNR6Ka/bkcVCntAQFP2nfiZN59DdNltAM9lEMZrlLSEG
         0r7JEEzNqhGPVC8TsBrVu02xbo39ZRzh95WRSjix00tjjSUUZp8ldYLdkVg8HNkR9Ezf
         0fBFkO+5DdgNdu1hFVxWjpDyumqEfjkcHeMDZ80gLHH7+LrzJFxT7wBe//TbWWOrbggV
         WmAp+XDYV5ugt8iSygeQmCc6Pb1zsJbBxB87lBv+c1REHA88lT4nAjarhtI/iOYoViNA
         YaBsfve16f5Lo6NYAh9TdUsG8CxgfQ4t2oAiiigaG2F4OXMV0425gZCgPN9m0kayujVd
         CTuw==
X-Forwarded-Encrypted: i=1; AL+hErF6/CHdec3hPd108mokRmDGUHNKi5e73fXamLnQaqzXe34CYxEIRzvAzBSM403uXNuFvNOGtrnG02gFWeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LnwbGYiUbal7HryCLlEZgUCSGaqOu4j4ErUDNrKY44P4akp8S
	rVk79ICWanf+oo2AM3NU/BLpPbfWSbpotFe3PtmxbQw+LhwemTlPjJEhNj8RV43vXhHoZpj2Srb
	+qR/jmRt9xVS/CdyxfJHbMCMCtp8HC+0=
X-Gm-Gg: AZFdTZe6jrPUwcTWLr6GUUjmK+iQhyF52KNvhFK4wrh1NXnv6CB1bHspsgR/Nz8SO4t
	Htj6yWcARzyRDmsB3QJ3pATd3qMDe3wpgOPXAyh7Qg78ccRRH0WDxQoUyBtViJWfJVNjtOKZgNr
	REQ1FfQtAiFFw37Sxh3I2H1SJDgS+0EVGdWsYlQTXsaYd8usfpjyJtkYcecsrMujhhKkuirRPuv
	OVofndn+V3GfPb8aBUaGAo82qegANE5OapGuCU6R9wz3uiLFmKO4swl544wOUd0kgO4U8gVFFAJ
	11a97n+tASzbXWoqDdWeFjBAAmS2YMan9451iNy/tqSkWQ6MRdF9PvheHnkTF7H1z9eJCbk5sxz
	aZotOkIQzJE2ZU0f+1JRj8jTv9dJMGw1VDjMMx+v23rCl7BAPIxUJ1gNThEtcCqo9UAV5yOuQv8
	bNdndwwi1yo7u378kCDy9Q5zU=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id
 a640c23a62f3a-c5276ec9e81mr756955966b.34.1796715654609; Mon, 07 Dec 2026
 23:40:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:40:42 +0100
X-Gm-Features: Aa3M54pHf6t1-gMl1wyY4wxPZtpneBfJqQq6Qxnm_fWAUo4eANY5XkTijR9zz1w
Message-ID: <CA+=Fv5Sy3n4V5efb9sO32gWvsgRr36rAQP6tiyfeQUH4pEtjVg@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] alpha: Synchronize rpcc across CPUs on SMP
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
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
> A counter read that must follow a flag passes the flag as RPCC's Rb
> operand: RPCC waits for that operand and nothing else, so a memory
> barrier would not keep it from running ahead of the load.
>
> Measure once, at boot. On the ES47, measurements repeated every minute
> for 20 minutes differed by at most 275 cycles with no trend, so the
> counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
> measuring later.
>
> An offset cannot correct counters that run at different rates. From
> revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
> frequency (Tru64 reads it there), or zero to defer to the frequency in
> the HWRPB header; keep the jiffies clocksource if any two CPUs' effective
> frequencies differ.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/include/asm/hwrpb.h |   1 +
>  arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++=
++++--
>  2 files changed, 226 insertions(+), 10 deletions(-)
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
> index 7a5aa0ce5ac5..f0f1e632efad 100644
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
> @@ -249,20 +251,232 @@ common_init_rtc(void)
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
> + * Read the counter no earlier than @dep is available. RPCC waits only f=
or
> + * its Rb operand (Alpha Architecture Reference Manual, section 4.11.8);
> + * MB orders memory accesses and does not hold it back.
> + */
> +static inline u32 rpcc_after(unsigned long dep)
> +{
> +       unsigned long ret;
> +
> +       __asm__ __volatile__("rpcc %0,%1" : "=3Dr"(ret) : "r"(dep));

One question about EV5. Appendix E.1.4 of the Alpha Architecture
Reference Manual says the 21164 family waits for the instruction
producing Rb to issue, but its result can still be pending. Both
polling loops test the loaded flag before RPCC. Is that test enough
to give us the ordering we need on those CPUs?

> +       return ret;
> +}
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
> + * A counter read that must follow a flag takes the flag as its operand.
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
> +               t1 =3D rpcc_after(tm);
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
> +static unsigned long __init rpcc_sync_wait(unsigned long *flag)
> +{
> +       unsigned long val;
> +
> +       /* Pairs with the release of @flag in rpcc_sync_target(). */
> +       while (!(val =3D smp_load_acquire(flag)))
> +               cpu_relax();
> +
> +       return val;
> +}
> +
> +/*
> + * Align @cpu's counter with this CPU's. Called with migration disabled.
> + * Returns false if @cpu could not be measured.
> + */
> +static bool __init rpcc_sync_cpu(unsigned int cpu)
> +{
> +       unsigned long flags, go;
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
> +               return false;
> +       }
> +
> +       /*
> +        * Wait for the first request with interrupts enabled: the target=
 CPU
> +        * may be waiting for this one to answer an IPI before it can run
> +        * rpcc_sync_target(). That only lengthens the first round trip.
> +        */
> +       go =3D rpcc_sync_wait(&rpcc_sync.go);
> +       local_irq_save(flags);
> +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> +               if (i)
> +                       go =3D rpcc_sync_wait(&rpcc_sync.go);
> +               WRITE_ONCE(rpcc_sync.go, 0);
> +               tm =3D rpcc_after(go) + rpcc_this_cpu_offset();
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

One question about EV5. Appendix E.1.4 of the Alpha Architecture
Reference Manual says the 21164 family waits for the instruction
> +               cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id(),
> +               rpcc_sync.rtt);
> +
> +       return true;
> +}
> +
> +/*
> + * An offset corrects only counters that run at the same rate. From HWRP=
B
> + * revision 13 on, each CPU's slot may give its own cycle counter freque=
ncy;
> + * zero there means the frequency in the HWRPB header applies.
> + *
> + * The clocksource itself is registered at the header's frequency, or at
> + * the estimate time_init() made if the header is too far from it, so th=
e
> + * per-CPU values serve only to check that the CPUs agree.
> + */
> +static unsigned long __init rpcc_cpu_freq(unsigned int cpu)
> +{
> +       struct percpu_struct *slot =3D (struct percpu_struct *)
> +               ((char *)hwrpb + hwrpb->processor_offset
> +                + cpu * hwrpb->processor_size);
> +
> +       return slot->cycle_freq ?: hwrpb->cycle_freq;
> +}
> +
> +static bool __init rpcc_same_freq(void)
> +{
> +       unsigned int cpu, first =3D cpumask_first(cpu_online_mask);
> +       unsigned long freq;
> +
> +       if (hwrpb->revision <=3D 12)
> +               return true;
> +
> +       freq =3D rpcc_cpu_freq(first);
> +       for_each_online_cpu(cpu) {
> +               if (rpcc_cpu_freq(cpu) !=3D freq) {
> +                       pr_info("rpcc: CPU%u counts at %lu Hz, CPU%u at %=
lu Hz\n",
> +                               cpu, rpcc_cpu_freq(cpu), first, freq);
> +                       return false;
> +               }
> +       }
> +
> +       return true;
> +}
> +
> +static bool __init rpcc_sync_init(void)
> +{
> +       unsigned int cpu;
> +       bool ret =3D true;
> +
> +       if (num_online_cpus() =3D=3D 1)
> +               return true;
> +
> +       if (!rpcc_same_freq())
> +               return false;
> +
> +       migrate_disable();
> +       for_each_online_cpu(cpu) {
> +               if (cpu !=3D smp_processor_id() && !rpcc_sync_cpu(cpu)) {
> +                       pr_warn("rpcc: could not measure CPU%u, not using=
 rpcc\n",
> +                               cpu);
> +                       ret =3D false;
> +                       break;
> +               }
> +       }
> +       migrate_enable();
> +
> +       return ret;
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
> @@ -444,7 +658,8 @@ time_init(void)
>
>  /*
>   * Registered from an initcall rather than time_init(), which runs with
> - * interrupts disabled, too early to probe for WTINT.
> + * interrupts disabled, too early to probe for WTINT, and before the
> + * secondary CPUs are up to have their counters measured.
>   */
>  static int __init init_rpcc_clocksource(void)
>  {
> @@ -453,9 +668,6 @@ static int __init init_rpcc_clocksource(void)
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
> @@ -463,6 +675,9 @@ static int __init init_rpcc_clocksource(void)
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

I tested this on my three-CPU EV67 ES40. With rpcc selected, two
pinned threads passed CLOCK_MONOTONIC timestamps back and forth for
one million round trips on each CPU pair (0-1, 0-2 and 1-2). I saw
no backward steps on any pair.

Tested-by: Magnus Lindholm <linmag7@gmail.com>
