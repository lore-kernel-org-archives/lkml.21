Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700503;
	b=ieltSwXAjgAd617G/0KH6WLTg8ZX083BrR7RQ+OroE8nXZE8UdkRW0Jp7ccTI9TAcaBd
	 GsISuP7jnorIMsDOf4oUa5d0i1SczG4m4HC0LNhwg9Znk9KGjk5PFP1BuAnHKLwyx4puh
	 Un7ynT5CzfACytb+NgBG5ckdWTQnhbC6y4m5+Jzj71TOGUzebVGuJUA48xCR8ys4ic4G8
	 SCxcDIzEatK64gkW8SJ9/Vv77mO+Sg+ZdH5WRC7NK/cTOKFfZTO8bq0Dg8bBNhix3wE4M
	 tzwmlmPeuSfT4cS/miKHjbfG9bghhLLyMCAENKT9a1UJlybsVIwLive4E2jaRrBt6OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700503;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
	b=x1e3bEsBj1ttL1A/hsct5+YrQm//4LQzUlXfZ92aZWuRl7tu1U6K7jFwXpHAFJwS65oE
	 a3kqP6c5NKmEJZ01hPzoIRWbnoTBVdEEoF7UwuHUuYPCC2c0G+WxCk8eGsqT9+8Etip+2
	 FddW1iFHwrWsx09Jv5cP1dhShvwWhuIdrZsetkkpHjN8dkV5CcWZ3SenxhSiyx6hYcacs
	 Q2OYE8JRMcq1Kl1X1XvK3g/EIZp7+5yqflk+l/+Hsr6lQYLifK9LXz0++ounlEbiRSN19
	 Nncotm1G1WXrVz2EzujyzLs+NcFyL06QhlGjyvt6awB0jyavRGHQMjw0Z/x5uZDJCSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DyRTLEWI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iKFMGOsI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FB4606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DyRTLEWI;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iKFMGOsI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796700501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
	b=DyRTLEWIv2XPHSg1y7hZQvbQC4h1tINMQwLTNaF1L4Xyrzby3y8RKoac6Tirsp/jA0OPkx
	JI1uPXFswYqdDIEwEI6Lz1JinqJr0xV4gzSWSzoACXZ4mGbvpJO9RGRVUNM3BmBhS1AClX
	Wfa9wQl81ef+A3Qu6f5wfRdTzGBtTP4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385--O_CRjIsNFGy9C5Yl2mj7Q-1; Tue, 8 Dec 2026 03:28:19 +0000
X-MC-Unique: -O_CRjIsNFGy9C5Yl2mj7Q-1
X-Mimecast-MFC-AGG-ID: -O_CRjIsNFGy9C5Yl2mj7Q_1796700498
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso2606110f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:28:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700498; cv=none;
        d=google.com; s=arc-20260327;
        b=TZ4we8wcPt4Bb4u0WeH9uYN4DYgc7cvma3l9+5fv1PieiGg69cdb3pI0diOlY73nxq
         Om9svUJbRBLadlJGQDGRnDGnRj0j4RTmJa6fKwMior7Lum9GXkfEKYy0tvRje7MjW0XJ
         S38EnCAXwcgmD4WBSiwdpF+4dFHlP9GR4M0FHDdjYFTJrpCFTRYf6TyQmQGktNGnMGRc
         kreO3rZjoIK9P6Wv/9gRxshCGR+GOT+pk0VGC7zoQlDgRzMqrfDuXKw99z0HBWtZY5LE
         LiDG2U5hsBsNrBcXVhPhkPTWiE0y6JSdv9+n/qAFRPBCL9djm1w8GKJbnhw/hZsyEvyR
         v0iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
        fh=M/CvQiHKTApTQuBQOrTC6AAyQuEYQgwh+OLeiyRO8eo=;
        b=s4PDU+cKS/6OCn8cafmpn2U4DX+mQggl+XEB648tKYTn1UcHc6YvZpfoOrKbW6Xgxj
         e6q44vs6f7Mp6VQxtilu3GoXqa+IV2RB7NC5Bavw87fogxF8+VfPGluO30+AjGO5ZfIQ
         Vv3OBQTSbynI2AbAQ0RvT2idKFrnmMlQv30YVg7MAOX0dRIGneJ2WRIVp7n5/tQ/nVz1
         DAww+YBmTZkvIdkCaVof43vI+7dbFsREKgmgDoVK4GfCaR3XjUBibNVBHyIVZLsxVbiZ
         wmuJjknt6uXDnqcJEZIdVXdaW1KHGdib3E0jVCECEAvHSyM/lG+WFlUrpsWpRAiFpm9r
         jRaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796700498; x=1797305298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
        b=iKFMGOsIUM9mhe25sYxdOuBlLElta1tapIsl4TmP+JZwcXlvUHWgu9bCPJyIg5IEnC
         MEpQSChxRbJhvCUh0xDEzrzIHhDcaQU+T2x5oeVNSSzd+LeHUJg54eaYtncbz468VmRc
         +gZB/qyZHwGfPqjoNpmZkDr8bYOIcrDiukodx9aeprc2mkEmA+cFqabTPHV2imZ0+frg
         +Wu9J41EPVlKNnMTGHDrYMcHXs94nnNLfFwojeokcmSmPcVUb4u8Z1iNJ4+8pvetdetw
         MZRJSqxf//qwawwqdtOdvQkjTsETRZe3cQi/TQjhbWWIemuCvW1KksuHy5Ms6w6P4OOH
         +0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700498; x=1797305298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8cB+ZfB4zVg+5YLUytX7rq0Mf9gH8dW6FRpDL0bpnw=;
        b=DlcgTyRZ2nko9gDAKjjaD6GREixsgoHD2Rm4n2GN+Pav4jTAnifeV0XFWMN9mv5wRY
         ittGO5JnNXt+0KWcJljBoFCdB5LIFNp9PohfZM0wH388v1zkcSCfvIFEgeTo4WpCRuCn
         Ir5kqiXhFfgmYzClUdsPwZJutEgbHsuRct5TJcY3bFMjx93adoAHEShAyl49RglRAeSx
         uOm/s3yqpwNUDppJF8PBEd0TzmHDz5yYnkgX3a8x8nhC9ce7H/DzXXxU59ejUruNtlOq
         IEgqPTDl/KGEWGCnhN+0H+JeLpNH+bEcCayazJqIS2W6D2fwyrWV08ShmIMk312Fqf7X
         c7aQ==
X-Forwarded-Encrypted: i=1; AL+hErGO8Emi4TMHrhdNUNpBB3dXPDezV4GYbutBj+nacNKTtIdu8M+lnoDbTu9Stk9FyKS908nDvx0nu5mpBn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOyirO+FvL0asqyEDUmWi8qBqcuvRd5FOD2nF+KrerWSM257xT
	WhcKPKg4Qr/wW+wcs8v2YwlDp1sq382gesiCcLdWSBMesSOB2/c5lCbyvXFqNeIULF+cg2YJ3yk
	LUmoq5GR5OIdUMqgtyPwdgUDO/Cy7MV4K56P2+UCTM5ZIUVOHS443HFJYXv0amLpvanF1qSRXgM
	4spkNjhmSHF3tl3+ZRgfBU0PY6BDT3C+gyPy5EWzhS6T6CzCqNeiY=
X-Gm-Gg: AZFdTZc18YuVxa8yGdn9vKu/t0poySazmLFaQ/9UTfXYQGf8dBJoGXVYf5vT/SCJDdP
	luXaOBV3hnHNnVTRKZqjdmZCuFXEZPnol6LCJ12xnPcjFXCRGwRtrYgvAwit9/gasXcOJHyzLiE
	mryRnqAN+MarbnbLDLly/oY+xS4sxcVRWCvH1IE5wqzftyFRiIXgQ3W0p4c7/xE1gCVuZj8ARH4
	QHnxfn9OrdCWzrOvA==
X-Received: by 2002:a05:6000:4716:b0:4ab:7c3:105 with SMTP id ffacd0b85a97d-4d1e974e017mr26703261f8f.22.1796700498080;
        Mon, 07 Dec 2026 19:28:18 -0800 (PST)
X-Received: by 2002:a05:6000:4716:b0:4ab:7c3:105 with SMTP id
 ffacd0b85a97d-4d1e974e017mr26703238f8f.22.1796700497727; Mon, 07 Dec 2026
 19:28:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125233020.1380594-9-vitorhg20080@gmail.com> <20261127161823.131126-1-vitorhg20080@gmail.com>
In-Reply-To: <20261127161823.131126-1-vitorhg20080@gmail.com>
From: Jesse Taube <jtaubepe@redhat.com>
Date: Mon, 7 Dec 2026 22:28:06 -0500
X-Gm-Features: Aa3M54pIxzyiJFO4-bDlZcEE8ttmr5reSnl0Yv1bbSMjZ5rUnrXJLURJbvweltE
Message-ID: <CADRr4bdLsu0QWGNzW3XNToY0N4zZT=gp-Ru+zs2Wmi1vOPuFJw@mail.gmail.com>
Subject: Re: [PATCH RFC v2] clocksource/drivers/timer-clint: Add Espressif
 ESP32-P4 support
To: =?UTF-8?Q?V=C3=ADtor_Hugo_Silva?= <vitorhg20080@gmail.com>
Cc: linux-riscv@lists.infradead.org, daniel.lezcano@kernel.org, 
	tglx@kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:19=E2=80=AFAM V=C3=ADtor Hugo Silva
<vitorhg20080@gmail.com> wrote:
>
> The ESP32-P4 delivers machine-mode timer interrupts through the CLIC.
> Select the ESP32-P4 handling by compatible string, parse the two-cell
> interrupt specifier and clear the timer interrupt through mtimecmp.
>
> Program mtimecmp with three 32-bit writes to prevent an intermediate
> compare value from triggering an early interrupt on RV32.
>
> Enable the ESP32-P4 mtime counter before registering the clocksource
> so it can be used even if firmware stopped it.
>
> Require CONFIG_RISCV_ESP32P4_CLIC for the ESP32-P4 compatible. The CLIC
> driver in this series supports a single hart, so this path leaves the
> software interrupt masked. Other CLINT compatibles retain their
> existing IPI setup.
>
> Tested on a Waveshare ESP32-P4-Module-DEV-KIT. Verified CLINT
> clocksource selection and delivery of timer interrupts.
>
> AI assisted with driver development.
>
> Signed-off-by: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>
> ---
> Changes in v2:

When sending a V2 you need to send the whole set again, and it is
recommended to wait at
least a week before another  version unless you messed up in the
sending process.
I'm working on using csrs for the clocksource; I recommend continuing
ontop of that.
Here is the link:
https://patchwork.kernel.org/project/linux-riscv/patch/20260625134752.31079=
59-1-jtaubepe@redhat.com/

I'm interested in this project and would also like it to be merged.
You will need someone to test it
I can do that, but there is no bootloader shared. Some direction on
how to get the kernel booted would be nice.
I would also recommend making a buildroot external package.
Something like this
https://github.com/Mr-Bossman/dbtr-buildroot
or this one
https://github.com/Mr-Bossman/pi-pico2-linux

Some of these patches are rather large and touch core RISC-V code
anything that touches boot
Code that touches boot code, particularly patches 1, 2 and 15 should be cha=
nged.
For [RFC,10/19] serial: esp32: Restore the ESP32 UART driver use the
git revert command
to generate a revert or in this case a restore commit.

The series should also have a cover letter.

Looking forward to V3

Thanks,
Jesse Taube

> - Require the ESP32-P4 CLIC configuration before probing the ESP32-P4 CLI=
NT.
> - Explain why the single-hart CLIC path leaves the software IRQ masked.
> - Compile-tested with RV32 NOMMU, both with ESP32-P4 CLIC and with
>   generic M-mode SMP.
>
> This replaces patch 8/19 from v1 and uses the CLIC support introduced
> earlier in that series.
> v1: https://lore.kernel.org/all/20261125233020.1380594-9-vitorhg20080@gma=
il.com/
>
>  drivers/clocksource/timer-clint.c | 61 +++++++++++++++++++++++++++++--
>  1 file changed, 57 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/clocksource/timer-clint.c b/drivers/clocksource/time=
r-clint.c
> index e56eee7..fa525e2 100644
> --- a/drivers/clocksource/timer-clint.c
> +++ b/drivers/clocksource/timer-clint.c
> @@ -20,6 +20,7 @@
>  #include <linux/irq.h>
>  #include <linux/irqchip/chained_irq.h>
>  #include <linux/irqdomain.h>
> +#include <linux/limits.h>
>  #include <linux/of_irq.h>
>  #include <linux/smp.h>
>  #include <linux/timex.h>
> @@ -31,6 +32,8 @@
>  #define CLINT_IPI_OFF          0
>  #define CLINT_TIMER_CMP_OFF    0x4000
>  #define CLINT_TIMER_VAL_OFF    0xbff8
> +#define ESP32P4_CLINT_MTIME_CTL_OFF    0x4010
> +#define ESP32P4_CLINT_MTIME_EN         BIT(0)
>
>  /* CLINT manages IPI and Timer for RISC-V M-mode  */
>  static u32 __iomem *clint_ipi_base;
> @@ -39,6 +42,7 @@ static u64 __iomem *clint_timer_cmp;
>  static u64 __iomem *clint_timer_val;
>  static unsigned long clint_timer_freq;
>  static unsigned int clint_timer_irq;
> +static bool clint_uses_clic __ro_after_init;
>
>  #ifdef CONFIG_RISCV_M_MODE
>  u64 __iomem *clint_time_val;
> @@ -119,6 +123,29 @@ static int clint_clock_next_event(unsigned long delt=
a,
>         return 0;
>  }
>
> +static void esp32p4_clint_write_cmp(u64 value)
> +{
> +       u32 __iomem *cmp =3D (u32 __iomem *)clint_timer_cmp;
> +
> +       /* Keep the intermediate RV32 compare values from expiring early.=
 */
> +       writel_relaxed(U32_MAX, cmp);
> +       writel_relaxed((u32)(value >> 32), cmp + 1);
> +       writel_relaxed((u32)value, cmp);
> +}
> +
> +static int esp32p4_clint_next_event(unsigned long delta,
> +                                   struct clock_event_device *ce)
> +{
> +       esp32p4_clint_write_cmp(clint_get_cycles64() + delta);
> +       return 0;
> +}
> +
> +static int esp32p4_clint_shutdown(struct clock_event_device *ce)
> +{
> +       esp32p4_clint_write_cmp(U64_MAX);
> +       return 0;
> +}
> +
>  static DEFINE_PER_CPU(struct clock_event_device, clint_clock_event) =3D =
{
>         .name           =3D "clint_clockevent",
>         .features       =3D CLOCK_EVT_FEAT_ONESHOT,
> @@ -130,13 +157,23 @@ static int clint_timer_starting_cpu(unsigned int cp=
u)
>  {
>         struct clock_event_device *ce =3D per_cpu_ptr(&clint_clock_event,=
 cpu);
>
> +       if (clint_uses_clic) {
> +               ce->set_next_event =3D esp32p4_clint_next_event;
> +               ce->set_state_shutdown =3D esp32p4_clint_shutdown;
> +               ce->set_state_oneshot_stopped =3D esp32p4_clint_shutdown;
> +               esp32p4_clint_shutdown(ce);
> +       }
> +
>         ce->cpumask =3D cpumask_of(cpu);
>         clockevents_config_and_register(ce, clint_timer_freq, 100, ULONG_=
MAX);
>
>         enable_percpu_irq(clint_timer_irq,
>                           irq_get_trigger_type(clint_timer_irq));
> -       enable_percpu_irq(clint_ipi_irq,
> -                         irq_get_trigger_type(clint_ipi_irq));
> +       /* The ESP32-P4 CLIC path runs on a single hart and needs no IPIs=
. */
> +       if (!clint_uses_clic)
> +               enable_percpu_irq(clint_ipi_irq,
> +                                 irq_get_trigger_type(clint_ipi_irq));
> +
>         return 0;
>  }
>
> @@ -155,7 +192,10 @@ static irqreturn_t clint_timer_interrupt(int irq, vo=
id *dev_id)
>  {
>         struct clock_event_device *evdev =3D this_cpu_ptr(&clint_clock_ev=
ent);
>
> -       csr_clear(CSR_IE, IE_TIE);
> +       if (clint_uses_clic)
> +               esp32p4_clint_shutdown(evdev);
> +       else
> +               csr_clear(CSR_IE, IE_TIE);
>         evdev->event_handler(evdev);
>
>         return IRQ_HANDLED;
> @@ -163,11 +203,15 @@ static irqreturn_t clint_timer_interrupt(int irq, v=
oid *dev_id)
>
>  static int __init clint_timer_init_dt(struct device_node *np)
>  {
> +       bool esp32p4 =3D of_device_is_compatible(np, "esp,esp32p4-clint")=
;
>         int rc;
>         u32 i, nr_irqs;
>         void __iomem *base;
>         struct of_phandle_args oirq;
>
> +       if (esp32p4 && !IS_ENABLED(CONFIG_RISCV_ESP32P4_CLIC))
> +               return -ENODEV;
> +
>         /*
>          * Ensure that CLINT device interrupts are either RV_IRQ_TIMER or
>          * RV_IRQ_SOFT. If it's anything else then we ignore the device.
> @@ -179,7 +223,7 @@ static int __init clint_timer_init_dt(struct device_n=
ode *np)
>                         continue;
>                 }
>
> -               if ((oirq.args_count !=3D 1) ||
> +               if (oirq.args_count !=3D (esp32p4 ? 2 : 1) ||
>                     (oirq.args[0] !=3D RV_IRQ_TIMER &&
>                      oirq.args[0] !=3D RV_IRQ_SOFT)) {
>                         pr_err("%pOFP: invalid irq %d (hwirq %d)\n",
> @@ -212,10 +256,18 @@ static int __init clint_timer_init_dt(struct device=
_node *np)
>                 return -ENODEV;
>         }
>
> +       if (esp32p4) {
> +               void __iomem *ctl =3D base + ESP32P4_CLINT_MTIME_CTL_OFF;
> +               u32 val =3D readl(ctl);
> +
> +               writel(val | ESP32P4_CLINT_MTIME_EN, ctl);
> +       }
> +
>         clint_ipi_base =3D base + CLINT_IPI_OFF;
>         clint_timer_cmp =3D base + CLINT_TIMER_CMP_OFF;
>         clint_timer_val =3D base + CLINT_TIMER_VAL_OFF;
>         clint_timer_freq =3D riscv_timebase;
> +       clint_uses_clic =3D esp32p4;
>
>  #ifdef CONFIG_RISCV_M_MODE
>         /*
> @@ -275,3 +327,4 @@ fail_iounmap:
>
>  TIMER_OF_DECLARE(clint_timer, "riscv,clint0", clint_timer_init_dt);
>  TIMER_OF_DECLARE(clint_timer1, "sifive,clint0", clint_timer_init_dt);
> +TIMER_OF_DECLARE(esp32p4_clint, "esp,esp32p4-clint", clint_timer_init_dt=
);
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
>
