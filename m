Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796943616;
	b=4ix+M+zlTB+LTaqMwl/8wOVq2zbGJYVOO3XA5e6GLJ+tfx8bSDZGbSMWFi8cbdXdc6mU
	 TazYNY7+om/I2FuXxHg4IT/VGon4RwK7CvmHLamRd8IfLdpdHmoD05bu3gA0+UFlMvExr
	 KNWlZkHCd6i+knR2SX3gykIzcBYXA8BKKKAZaMz4lDksWuZ/RbYbUhJkCZrkTS+TaVw2x
	 3cu0UtXO5L0AirgBbzpOniQ3/Uzm0VD11js9pxgqsUGQm22SSIoLe/nmia9ClP1Y/S78F
	 sYTmQmLDQltZJcG5rtrHKSJ/JimxhpJ/3sxc/72WREp98eJYA7WgVBPDnPDS2/wNjBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G5lK/s1kT9Qhj+FLSvxGIVjagpBx9thUVzBDt69X2Iw=;
	b=IUKBexm7ttQo8FRxNBP3sPpNcJKLwEbpuv6q0o53r7iMTs1FB+QfERh4blstRnMklNVl
	 eDMl6ucyTmybZHXWmNd4nuWm/dDgGMtWHo81DGl01aKtk2OMg/qfiMVh4sfdk9xdbUaRL
	 Jc3Ocd2q26PXo5UFqCgT7hj0Wdq/YrA0zE9NLBESZudvARvCwlN0oYtho3WJxHy9AgzD/
	 ZfEbWJ5+WQ8vedtoM89IVFmbNDq6Wg4XRKC9jP4VC1oV/eGyrCGkr57fr9IfikREYyGbn
	 okhio53NFk1HtQ/0cZa5eOvwjkOdc9kbrAQrx9sZsp0hWj+UuOmLBJN/RDw8cyIKf6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=015rqdh0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17D6606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17D6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=015rqdh0
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55b2b09e44so59049566b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796943614; cv=none;
        d=google.com; s=arc-20260327;
        b=bVnidArFuvMwWLh73HnGQbnpPUnm2LDqCYvO2IcblB2cKtPbGfxV8bXD+V+Ng4wWSU
         GEOcaP7Ye9NINhUwHlNAz1cyyHdQ0mbue4wiq39JD7TI2Ab5TvBuL4Uq9xD2vsdsxyiT
         jkq11Wh0Pxzx1/tmTOdPM05h1xoMRNGqb5zQeaNpkJ+IetVu8Ls+OSnAuLdYCayn7MK6
         lZ9K1Y0YMZHnhSeO13USoWUklvQ3QUzohXTHHedt407BJSJI3yCSmSAnDE+1kqsIVM8U
         VBXiDWUmdFqnLuk4lLSaHMpm00IeRDzPY7HZHigXToMMyA1u8+AHHN3FnrGs4PJDuWCJ
         tbAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G5lK/s1kT9Qhj+FLSvxGIVjagpBx9thUVzBDt69X2Iw=;
        fh=Gl6Fho+2iJH2uFEW+9zq+WcKLSBEvL0Sse8ipnswCS0=;
        b=QHIfR/fAGZt/3jtum5fuKwJK4R108Vlo55z24iFGy4erbeU85DbKni/MnaQXJPVv4b
         XX34i4ucqy540GTOOKD2Q3xO05rBKxfhBKKOwgy/m3eH+yX0YcUSfYguikXq5+/dYhX5
         IINFXgLjyCccUABpud5wV0U3vSIhui3GD7QGUDBh3G+7gV/fvZWYKjtcksCb4TAgl4fE
         rR/5m+XKq+GK1aV0HvBGGMaunIzZAgIKxpaWxPwbEa9WLvPh2I2CMGg1pKJrFBSYIK2x
         xAVqkoatt/H+99WZ5qT3umaVXEzEklJEJHqd6ve5cMQngQ0/GKdS3vXlhjVkhE6G5t2e
         jiQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796943614; x=1797548414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G5lK/s1kT9Qhj+FLSvxGIVjagpBx9thUVzBDt69X2Iw=;
        b=015rqdh0oZtfrIaZT9u5J+Aospv+h/VNFZ5uWzDwAbZE+tB9r5yVFr/cxAgB+bK5N/
         3cV65+IhQ1NC43N9MarykYfNUL0IMnVAKPtJN4VYROOhq5/Aqj4AtlyJhDl7nJgQEyM4
         zpwkcPI28xiBpns2v5Sf9Ma6fHRFMsCJd/MODPhHdycY6PJOue6aygjXxOeJ54ih6Ae5
         oAOmDTkrja4X600JkeLr3fMQep3UayFsM/1V3Vy/BQ6oDCb/aicltzrRKQ8pWT3R5o2q
         qA74AkdYkkiLuh4Vf8C3OYw4FaZrkRcR8n0kJkUb29CKJAlf2GJa1gWxTT++td8blsDt
         Nbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943614; x=1797548414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5lK/s1kT9Qhj+FLSvxGIVjagpBx9thUVzBDt69X2Iw=;
        b=nOLpXWalvSzvsuyKQhFkrMkznXiikhpaHa5S71o90pnVxDIbDjSzljoQHLc33+ZfxX
         hmkBW21UaP1o+LAbj8bzpo5FVnq2TrKFHSj3k7/cjqSnN9YlwwbAGxCOM4v/8yqHZRb/
         NikwDNyWWdt6wOeSjYcdueCd5pm2BSu9hJLLzKnR3NtpEB+XKxMdoMFvjekDWWA18mus
         GuYuvqHVowPEM9ZWd58AXxUUZtyd+2Op1o/adSQNuN6dfaTiSW3nV8Ukun3jKkZ0sEZY
         R0POKiETH8tyF807MZXJqFEKj43tCuDp02h0iN9A5ES/JSr1DPpWmW6aDd+H4jmHcfpp
         Cm8w==
X-Forwarded-Encrypted: i=1; AL+hErEtG2khVIrc89aLP3WiWfhKOG/MeD47DcRrBdRwpZbwEXHN7zuSrQps87nZgVvgecICplo20ZMmXCoW0wU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+glLxXnahV/Rka0YH0G44emrVq8iICMCYwVLLCmItk22eYF6Q4
	OQVriIVWyuUbJ2vVHbJshZBfDVxtmdMTC8XR8DcLjn9X58exVNanGzITQEla3FUG8elpfPKtldW
	Sd3c1Oq4DhDucfaMFDu9NMlrtATOcceQ=
X-Gm-Gg: AZFdTZcL9iXLhY9OuDk+X+TvKIsdYEvfN1MrGY89bu8qJAsLuNbq3kVNS4IP0dfyDDj
	3hH8Qzg/ByjW45XKHTiMZkYwQm6sAh5UlkxQeHr3Jkuy0fgvBvW0GASwOLJKWggUo/lK+Dp8tYi
	Tt++bWyhzcvrlxGKvHjfLm9Y8Ws0Cg7v+HKFQ1yuK+IVvOMzil6Bvdrbi+DwzirXeuWpVw2WCVs
	Spu9sYb1LtrevfyyTMWF9ovlzKWMsbZYfNtmKgUDrhLXLa8GNhcpXaBai/x50VgsKENbsTMV11k
	pkemOArGb5m6hvPeD3PuuDiJRpQjKc2W4q9UJuVwpaUjJhw40tTWat4c/z0gGOpWmgXcDc66nAE
	zzEV3s4fXJbFjvaN+GgFlScuTpSAkqS2gBfEfhX8cPVGAtQsrWIS4nPPTaPhZ6KwKvWtKycaH4b
	bCXS3mogRTDv1g4mz7VZgKB1M=
X-Received: by 2002:a17:907:6096:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c55d0965ad5mr45633866b.0.1796943613812; Thu, 10 Dec 2026
 15:00:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
 <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com> <CA+=Fv5Sy3n4V5efb9sO32gWvsgRr36rAQP6tiyfeQUH4pEtjVg@mail.gmail.com>
In-Reply-To: <CA+=Fv5Sy3n4V5efb9sO32gWvsgRr36rAQP6tiyfeQUH4pEtjVg@mail.gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Fri, 11 Dec 2026 00:00:02 +0100
X-Gm-Features: Aa3M54oA95c8IWttbl7TJ_LbQMiYTwCDyIEp1E6TCqObQUMWpJggCCtWlEe9Czg
Message-ID: <CA+=Fv5SLzjoDs239H5K1fRE262W5WX2FptkZdzQvZwPNXrWw2Q@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] alpha: Synchronize rpcc across CPUs on SMP
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 8:40=E2=80=AFAM Magnus Lindholm <linmag7@gmail.com> =
wrote:
>
> Hi Matt,
>
> On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> w=
rote:
> >
> > The rpcc clocksource is registered only when the HWRPB lists a single
> > processor, because the CPUs' cycle counters are not synchronized. SMP
> > machines therefore fall back to the jiffies clocksource, with a
> > resolution of one tick.
> >
> > The counters cannot be synchronized directly. Firmware zeroes each CPU'=
s
> > counter separately, in PALcode reset initialization when that CPU start=
s,
> > and only PALcode can write CC_CTL. The Marvel firmware's Tru64 PALcode
> > never writes it and offers no CSERVE function that does; Tru64 itself
> > never corrects the counters, because it does not use them to keep time.
> > On an ES47 with two 1.3 GHz EV7s the counters differ by about half a
> > second.
> >
> > Instead, keep a per-CPU offset that the clocksource read adds to the
> > counter, the way the parisc cr16 patch under review does, and measure
> > each CPU's offset against a reference CPU before the clocksource is
> > registered. The measurement is a ping-pong over a shared cache line wit=
h
> > interrupts disabled on both CPUs: the target CPU reads its counter, ask=
s
> > the reference CPU for a timestamp, and reads its counter again when the
> > reply arrives. The reply is assumed to have been taken halfway through
> > the round trip, and the round with the shortest round trip out of 64
> > wins. The counters are 32 bits wide, so all of this is modulo 2^32.
> >
> > A counter read that must follow a flag passes the flag as RPCC's Rb
> > operand: RPCC waits for that operand and nothing else, so a memory
> > barrier would not keep it from running ahead of the load.
> >
> > Measure once, at boot. On the ES47, measurements repeated every minute
> > for 20 minutes differed by at most 275 cycles with no trend, so the
> > counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
> > measuring later.
> >
> > An offset cannot correct counters that run at different rates. From
> > revision 13 of the HWRPB, each CPU's slot can give its own cycle counte=
r
> > frequency (Tru64 reads it there), or zero to defer to the frequency in
> > the HWRPB header; keep the jiffies clocksource if any two CPUs' effecti=
ve
> > frequencies differ.
> >
> > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > ---
> >  arch/alpha/include/asm/hwrpb.h |   1 +
> >  arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++=
++++++--
> >  2 files changed, 226 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/alpha/include/asm/hwrpb.h b/arch/alpha/include/asm/hw=
rpb.h
> > index db831cf8de10..5469c97b9733 100644
> > --- a/arch/alpha/include/asm/hwrpb.h
> > +++ b/arch/alpha/include/asm/hwrpb.h
> > @@ -114,6 +114,7 @@ struct percpu_struct {
> >         unsigned long console_data_log_pa;
> >         unsigned long console_data_log_length;
> >         unsigned long bcache_info;
> > +       unsigned long cycle_freq;       /* HWRPB revision > 12 */
> >  };
> >
> >  struct procdesc_struct {
> > diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
> > index 7a5aa0ce5ac5..f0f1e632efad 100644
> > --- a/arch/alpha/kernel/time.c
> > +++ b/arch/alpha/kernel/time.c
> > @@ -44,6 +44,8 @@
> >  #include <linux/timex.h>
> >  #include <linux/clocksource.h>
> >  #include <linux/clockchips.h>
> > +#include <linux/percpu.h>
> > +#include <linux/smp.h>
> >
> >  #include "proto.h"
> >  #include "irq_impl.h"
> > @@ -249,20 +251,232 @@ common_init_rtc(void)
> >  /*
> >   * The RPCC as a clocksource primitive.
> >   *
> > - * While we have free-running timecounters running on all CPUs, and we=
 make
> > - * a half-hearted attempt in init_rtc_rpcc_info to sync the timecounte=
r
> > - * with the wall clock, that initialization isn't kept up-to-date acro=
ss
> > - * different time counters in SMP mode.  Therefore we can only use thi=
s
> > - * method when there's only one CPU enabled.
> > + * Firmware zeroes each CPU's cycle counter separately, when the CPU s=
tarts,
> > + * and only PALcode can write it, so on SMP the counters of different =
CPUs
> > + * disagree. Keep a per-CPU offset that aligns each CPU's counter with=
 a
> > + * reference CPU's, measured once before the clocksource is registered=
.
> > + * Only the clocksource applies it.
> >   *
> >   * When using the WTINT PALcall, the RPCC may shift to a lower frequen=
cy,
> >   * or stop altogether, while waiting for the interrupt.  Therefore we =
cannot
> >   * use this method when the PALcode implements WTINT.
> >   */
> >
> > +#ifdef CONFIG_SMP
> > +static DEFINE_PER_CPU(u32, rpcc_offset);
> > +
> > +static inline u32 rpcc_this_cpu_offset(void)
> > +{
> > +       return __this_cpu_read(rpcc_offset);
> > +}
> > +
> > +#define RPCC_SYNC_ROUNDS       64
> > +
> > +/*
> > + * Read the counter no earlier than @dep is available. RPCC waits only=
 for
> > + * its Rb operand (Alpha Architecture Reference Manual, section 4.11.8=
);
> > + * MB orders memory accesses and does not hold it back.
> > + */
> > +static inline u32 rpcc_after(unsigned long dep)
> > +{
> > +       unsigned long ret;
> > +
> > +       __asm__ __volatile__("rpcc %0,%1" : "=3Dr"(ret) : "r"(dep));
>
> One question about EV5. Appendix E.1.4 of the Alpha Architecture
> Reference Manual says the 21164 family waits for the instruction
> producing Rb to issue, but its result can still be pending. Both
> polling loops test the loaded flag before RPCC. Is that test enough
> to give us the ordering we need on those CPUs?
>

I checked again, the EV5 waiver in Appendix E.1.4 against the generated
SMP Rawhide code. Both polling loops consume the loaded flag before
RPCC can issue, so the ordering looks good to me.


> > +       return ret;
> > +}
> > +
> > +/*
> > + * The target CPU asks for a timestamp by setting @go, and the referen=
ce CPU
> > + * replies with its adjusted counter in @ref_time (never 0). The targe=
t takes
> > + * the reply as having been read halfway through its round trip and ke=
eps the
> > + * round with the shortest round trip.
> > + *
> > + * Each flag is set with a release store and polled with an acquire lo=
ad, so
> > + * that a CPU clearing @go or @ref_time for the next round, or writing=
 its
> > + * new offset before @done, is seen to do so before the flag it then s=
ets.
> > + * A counter read that must follow a flag takes the flag as its operan=
d.
> > + *
> > + * The counters are 32 bits wide; all arithmetic on them is modulo 2^3=
2.
> > + */
> > +static struct {
> > +       unsigned long go;
> > +       unsigned long ref_time;
> > +       unsigned long done;
> > +       unsigned long rtt;
> > +} rpcc_sync ____cacheline_aligned_in_smp;
> > +
> > +static void __init rpcc_sync_target(void *unused)
> > +{
> > +       u32 t0, t1, tm, rtt;
> > +       u32 best_rtt =3D U32_MAX, best_mid =3D 0, best_tm =3D 0;
> > +       int i;
> > +
> > +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> > +               t0 =3D rpcc();
> > +               /* Orders the clearing of @ref_time before the request.=
 */
> > +               smp_store_release(&rpcc_sync.go, 1);
> > +               /* Pairs with the release of @ref_time in rpcc_sync_cpu=
(). */
> > +               while (!(tm =3D smp_load_acquire(&rpcc_sync.ref_time)))
> > +                       cpu_relax();
> > +               t1 =3D rpcc_after(tm);
> > +               WRITE_ONCE(rpcc_sync.ref_time, 0);
> > +
> > +               rtt =3D t1 - t0;
> > +               if (rtt < best_rtt) {
> > +                       best_rtt =3D rtt;
> > +                       best_mid =3D t0 + rtt / 2;
> > +                       best_tm =3D tm;
> > +               }
> > +       }
> > +
> > +       rpcc_sync.rtt =3D best_rtt;
> > +       __this_cpu_write(rpcc_offset, best_tm - best_mid);
> > +
> > +       /* Publishes the results above; pairs with rpcc_sync_cpu(). */
> > +       smp_store_release(&rpcc_sync.done, 1);
> > +}
> > +
> > +static unsigned long __init rpcc_sync_wait(unsigned long *flag)
> > +{
> > +       unsigned long val;
> > +
> > +       /* Pairs with the release of @flag in rpcc_sync_target(). */
> > +       while (!(val =3D smp_load_acquire(flag)))
> > +               cpu_relax();
> > +
> > +       return val;
> > +}
> > +
> > +/*
> > + * Align @cpu's counter with this CPU's. Called with migration disable=
d.
> > + * Returns false if @cpu could not be measured.
> > + */
> > +static bool __init rpcc_sync_cpu(unsigned int cpu)
> > +{
> > +       unsigned long flags, go;
> > +       u32 tm;
> > +       int i;
> > +
> > +       rpcc_sync.go =3D 0;
> > +       rpcc_sync.ref_time =3D 0;
> > +       rpcc_sync.done =3D 0;
> > +
> > +       preempt_disable();
> > +       if (smp_call_function_single(cpu, rpcc_sync_target, NULL, 0)) {
> > +               preempt_enable();
> > +               return false;
> > +       }
> > +
> > +       /*
> > +        * Wait for the first request with interrupts enabled: the targ=
et CPU
> > +        * may be waiting for this one to answer an IPI before it can r=
un
> > +        * rpcc_sync_target(). That only lengthens the first round trip=
.
> > +        */
> > +       go =3D rpcc_sync_wait(&rpcc_sync.go);
> > +       local_irq_save(flags);
> > +       for (i =3D 0; i < RPCC_SYNC_ROUNDS; i++) {
> > +               if (i)
> > +                       go =3D rpcc_sync_wait(&rpcc_sync.go);
> > +               WRITE_ONCE(rpcc_sync.go, 0);
> > +               tm =3D rpcc_after(go) + rpcc_this_cpu_offset();
> > +               /* Orders the clearing of @go before the reply. */
> > +               smp_store_release(&rpcc_sync.ref_time, tm ?: 1);
> > +       }
> > +       local_irq_restore(flags);
> > +
> > +       rpcc_sync_wait(&rpcc_sync.done);
> > +       preempt_enable();
> > +
> > +       pr_info("rpcc: CPU%u offset %d cycles (reference CPU%u, round t=
rip %lu cycles)\n",
>
> One question about EV5. Appendix E.1.4 of the Alpha Architecture
> Reference Manual says the 21164 family waits for the instruction
> > +               cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id()=
,
> > +               rpcc_sync.rtt);
> > +
> > +       return true;
> > +}
> > +
> > +/*
> > + * An offset corrects only counters that run at the same rate. From HW=
RPB
> > + * revision 13 on, each CPU's slot may give its own cycle counter freq=
uency;
> > + * zero there means the frequency in the HWRPB header applies.
> > + *
> > + * The clocksource itself is registered at the header's frequency, or =
at
> > + * the estimate time_init() made if the header is too far from it, so =
the
> > + * per-CPU values serve only to check that the CPUs agree.
> > + */
> > +static unsigned long __init rpcc_cpu_freq(unsigned int cpu)
> > +{
> > +       struct percpu_struct *slot =3D (struct percpu_struct *)
> > +               ((char *)hwrpb + hwrpb->processor_offset
> > +                + cpu * hwrpb->processor_size);
> > +
> > +       return slot->cycle_freq ?: hwrpb->cycle_freq;
> > +}
> > +
> > +static bool __init rpcc_same_freq(void)
> > +{
> > +       unsigned int cpu, first =3D cpumask_first(cpu_online_mask);
> > +       unsigned long freq;
> > +
> > +       if (hwrpb->revision <=3D 12)
> > +               return true;
> > +
> > +       freq =3D rpcc_cpu_freq(first);
> > +       for_each_online_cpu(cpu) {
> > +               if (rpcc_cpu_freq(cpu) !=3D freq) {
> > +                       pr_info("rpcc: CPU%u counts at %lu Hz, CPU%u at=
 %lu Hz\n",
> > +                               cpu, rpcc_cpu_freq(cpu), first, freq);
> > +                       return false;
> > +               }
> > +       }
> > +
> > +       return true;
> > +}
> > +
> > +static bool __init rpcc_sync_init(void)
> > +{
> > +       unsigned int cpu;
> > +       bool ret =3D true;
> > +
> > +       if (num_online_cpus() =3D=3D 1)
> > +               return true;
> > +
> > +       if (!rpcc_same_freq())
> > +               return false;
> > +
> > +       migrate_disable();
> > +       for_each_online_cpu(cpu) {
> > +               if (cpu !=3D smp_processor_id() && !rpcc_sync_cpu(cpu))=
 {
> > +                       pr_warn("rpcc: could not measure CPU%u, not usi=
ng rpcc\n",
> > +                               cpu);
> > +                       ret =3D false;
> > +                       break;
> > +               }
> > +       }
> > +       migrate_enable();
> > +
> > +       return ret;
> > +}
> > +#else
> > +static inline u32 rpcc_this_cpu_offset(void)
> > +{
> > +       return 0;
> > +}
> > +
> > +static inline bool rpcc_sync_init(void)
> > +{
> > +       return true;
> > +}
> > +#endif /* CONFIG_SMP */
> > +
> >  static u64 read_rpcc(struct clocksource *cs)
> >  {
> > -       return rpcc();
> > +       u32 now;
> > +
> > +       preempt_disable_notrace();
> > +       now =3D rpcc() + rpcc_this_cpu_offset();
> > +       preempt_enable_notrace();
> > +
> > +       return now;
> >  }
> >
> >  static struct clocksource clocksource_rpcc =3D {
> > @@ -444,7 +658,8 @@ time_init(void)
> >
> >  /*
> >   * Registered from an initcall rather than time_init(), which runs wit=
h
> > - * interrupts disabled, too early to probe for WTINT.
> > + * interrupts disabled, too early to probe for WTINT, and before the
> > + * secondary CPUs are up to have their counters measured.
> >   */
> >  static int __init init_rpcc_clocksource(void)
> >  {
> > @@ -453,9 +668,6 @@ static int __init init_rpcc_clocksource(void)
> >                 return 0;
> >
> >         /* See above for restrictions on using clocksource_rpcc.  */
> > -       if (hwrpb->nr_processors !=3D 1)
> > -               return 0;
> > -
> >         if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
> >                 /* Returns at the next interrupt, or traps if unimpleme=
nted. */
> >                 wtint(0);
> > @@ -463,6 +675,9 @@ static int __init init_rpcc_clocksource(void)
> >                         return 0;
> >         }
> >
> > +       if (!rpcc_sync_init())
> > +               return 0;
> > +
> >         clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
> >
> >         return 0;
> >
> > --
> > 2.56.1
> >
>
> I tested this on my three-CPU EV67 ES40. With rpcc selected, two
> pinned threads passed CLOCK_MONOTONIC timestamps back and forth for
> one million round trips on each CPU pair (0-1, 0-2 and 1-2). I saw
> no backward steps on any pair.
>
> Tested-by: Magnus Lindholm <linmag7@gmail.com>

On my three-CPU EV67 ES40, with rpcc as the clocksource, I saw no
backward CLOCK_MONOTONIC steps in one million round trips per CPU
pair, testing all three pairs, so my Tested-by tag stands, also for this pa=
tch:

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
