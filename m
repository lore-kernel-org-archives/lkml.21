Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817878;
	b=QK3mipJHAVwqPk682oHJiZAA0i9XjI0X2l73XBUJI0p8H7EPgIjfQiyLZEMcoa3XL49n
	 L6d78z3RvXEB5Z1diT7+Z8MCMhFndeCDMZMtpw/X56UyG/+YBxkSlYWCQGK5BTOjY4p8g
	 MxywWL8ACvO3KIssH+Hi0WpQOFaszjkJZO+QIiLyd9gHYbTRzB/2RbdpleILkf/gH9TSm
	 Xo8XAgE0cvfbXlWOq0UExpAlE/rfqqemKZga4reBZID6bLCnQjoUP09dm8ZCSFNUx0SZd
	 PjmWeLbvzPhAbnwQ+EnUjRUDxrqVgRAXL0gGu1GEn6jzROqcvXvTXjeOhtTiZ5KzUwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=KRcnsqJZxWkrCu6AhIgjzG9gQ46jo46QMUYyjTy2TS6QcvVpB7ul1uWjeFbIpLCgeexX
	 UnlGDEGISi+x8yutyf5W6tEwws/vlVydtAvQInqsrji/PawRDltp0ZQOkmf0YOHtXsxtG
	 th0XlLdA/lhudoR0XBNTLBfYmU5rfQjSDzbfuyB694PMPy7ysFiooY/CV65SvdYUUW+0L
	 YpI6Fel7Zm1HvCznJrEJtJjgRZYZFgJMnVmLIeFTw0db+05n4+TijW1ZsgmfEItq7Q/SB
	 r0C6HBiqDOS0bOHCw+wd6m7cO4fYOFqG29N6tlyHAAmiDYsC7Z002wOpbL5J7s9uM5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B73A606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B73A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4546545e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=AUxBFA/3Mnb5i86+hTjLXkC/NPUG+nDlL7/2VjS0w+bwW9ny6GYXJaxEHvaAjkjeZA
         9P9lmueIqyuB+Ws1+pqOSxbo4cvV8I+Z2A60CMRnY7RDiIZ5J9kwnS1DWy2G5DipwlLn
         6w5GIWkSWdAuZdLPm6UBoME0/XOX1liuVI81bfiJWKa6jfbDIMt5jR6HvM8hd+8uQJKV
         v5FYhDEivrwbmDzGEMcJyS3MjfyRD39aAgjn/r2TF9V7HuRyZUVQ/7b6TA71/lBLcnZF
         zroHEw5xSr2b1B5AekqlaShnewcmigZVGG4Vr+6XEcFytngWnN5OehX3VZ7ZubCDzfmq
         x0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=j74w/5msptldydrXJc66Wt8Zxz7eMIlEaytCfFoJ+eM=;
        b=aRRwNSNXE1QDYWoZtIzvm9hOPw9tk1j9vECdbJ+vlfc9FWafL7AEiVDZYQJCUIBsvR
         bjKWVL1d/PiUFElWcwzpC7d44q3QNU+Le58EfWoItahZ3yrNi2qwS4c5aCV/dMvCh+SR
         J0W+wRBZNtwga62lGdU8jD45p1iT4hhRLCM8qg78PNIU1qPru4Du/ieJ2x9nhmHzTNlZ
         K3+mxFyqopm6z6Oy3Qb50RqyEPE3rNv+QlIVDoWRb39MlphQ1uzeXpORBOS2DCLtNkJ5
         B7qiYuO6WOiVMv2yujvyIy7RalyErakFHyRdfna9XSN/iR5DIEpSHC9nLapjQyFywySU
         HZCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=PFINi8bA/0jDwEAh8Yad0LRDriYZqyD17vjaqDB/QKW6AVBdxMwOBsDwgyTEGCMbCa
         /+Xm/zepzxZloaJX+OtbBh6dBCkl3TaxEfPqsF5xOJeBBbs5bDWyRvKFu49tu3mdqkoC
         LImSPT7NXgrHL9IkCc+FCFQzHRQUTZByvKyUfIsOlB+8VMNqUc1LOWeCM38xVM+/xVGJ
         92zN8Px9lBRlVxEwRn951/3RtAzV3oICb1NNB+rplb1/9anvfAwLixmrpAhA77O3Uq+Q
         akf1djD0xSR14VQSLxbWmzSV3oPYo1hC/4C/1A142Unt5zyM+UwhYXHrXv8M4HGZicmY
         WYxg==
X-Forwarded-Encrypted: i=1; AL+hErFjo3UX8AOyoMaQJ7CjTMYNojn2TLUNIh7kdignVbkniVzgVrk24nLqGfGLicsnI4xgEiDMMcSDH0LcKBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZCcqXCGyVHLWTkvvqs4GAbj8IYKHIQY5cN9iUsc+D29JBluxl
	5OYaQ3Sp/x6kNQcKgZrpxD8pTQSdUrb5Wna0d6I66xdXQmw4Q2aWcilEKl+pr0AS4PfGYlkFms0
	8w6rF2A1GxtBSp9hCmfyNxy/d5E1jg4+Kak7DzNXdZg==
X-Gm-Gg: AZFdTZecokWoZsan3QcUryqAydciB2s7g6UwpHtdGdZTW3zQRh8JnvqX7xa+VAvhTH8
	a1cZMMAR3pA3zoDzn3YI8BcOjB4Ssc7UIemDgm8QNtUElew/DHhGYwVyJiCFkkA9OiwLBXdRj8/
	Dg2xLD1Apa79M8oYZki/SxQ7vEuh55RTCFJPfd0J3jXzPvdzweFlfihZXTYBoInWibx/KVBrr5A
	54S4iYPLhuv90BuARM5w2taTXl0qamUh3jZCNDG9mY1Zs/ZN+9pdNOdydkxPpRl8frDxcXPzBu3
	Wa4ajAuKzrjJtlwk2G6ilGuTqYCZ7ZidAakINETmAqQA3/IKV1KQfc9cgF9i86QI60fnEdK+C4y
	hQWYaX/HhoZSpHY4BimfQm4pDghju286IqR7HnuF03WKKi2as3ZY/Mwe9MMv2BLHSpTcE4ylSMK
	Q9uv9Wwy8vGEJJRlvC9n1S3MkoiewIxPK+tLLxmzwOR+LA4/zBnhlDTGuPztr7uL4BOR+U5UpCg
	ESgKw==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
