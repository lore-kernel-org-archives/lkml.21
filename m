Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450394;
	b=Ki9db5ftgf7X0AxOAot+OgCwVrFOCSUmsJrDUzFwQhwe5A0mawI/B6n5oxPNXV/dhPVL
	 FbVZL2/8uA/PN2rGCxWdKgz9bwI3w6UHbGTD9uHC79jOk5HefiKEm6N37rccthMR2O81f
	 JpKC/1cJC9uboyEGIDqR2Ln/1oN/Vzx3lTNZ0Ihvf1Qg4NFpXWwGCcyI741huwrt70VMg
	 ZMNlAV909rLwIJkx8n304S/VnW6tEzLD9yg4uC49bzxbpXh44PDduD1iv93cAW6EbaVnK
	 x2WvIwtk6M6/HO2r3TxGTQFjYjIN7zFhV98JN3fKiXysMqckw2p5Lq4Yo7iA7poQU+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=OenC8HLJUISq/XpgU3vSylruYDuVFbdVcaYqQyYTmVnbvUCmoG1iCMIoFeLKDUHUszw+
	 MsBdrwMjRSG054NQMp37+0dlUdHdKoRtW0wE/eyM5Q2Aabn+AmBUaYsEfaMjHSTPAldgC
	 Wmp5ro1tE6vXrKL3XRcljuHBPzdj2ZYTWCE2b6oqIJM5HGwV7KZz8KpjWLQFhFU+Umfsf
	 Ro92DWr0zSS544+HjYYZ9uYCTIr2NRvRXgWDgv3I3r1XVLNhFc/TJpFo7LFwxRAiz0i2G
	 YhjbNf/JgXSqO4aStxzkHXOT9biBR+dwQipftMuzX2WxPrGzVkZdsomJX/II0LZWVLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA20606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA20606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjO4U7xk
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681d866374cso4796315d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=Mjkhzfmy3+ugIlpWUpAQYspdOLKNFwGyyZcQF2kCCbR4i2tjEOUOQi0/yWzvNWKbi1
         lTDoByACjQ//w0YEZ34nND0Qnd1aPjzuaQ8rVs+fQEyRNdulXzXSYvNY0bzWW6tznDhS
         iLaFM/kcO1U9/SKnQ7fctmNtpMwH07CytQaNzfLb1xPvVg/NKFSoMNV6lrm5ffJyXQ6v
         7feBZLUwD3fQWl3pWzwnzES7O+OxP+n30Aee2usc+9xeTYvMSISuTXwCf/0UgnGB19xY
         5kFB5LDYCKxyQ/8ngpAad8WIEvuAz9z/m3MMj0WmtwInE9OE4NPbT7MeKNyeO9W47CHl
         FXQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=mkrTbC7ovqe2SdHoRbe+/NFaSeduVb7ljZg3S7qZRNs=;
        b=Tjby9V08pw3W1H62FQo1iiYgVD8EtPT234/nc5Nt5lYX3DaKPJNaRx1inkI/LbAidf
         bO0kw1TsgowpZIMhYP9PiIjsZ1ijMiVGlLrWbWYo+Q2UieVTzEj+C8wqyyqzJ4IKSuFE
         RLQyw9uQJFb1/cpwl7/N1r2GEuXAbeKuFxkM3+2Ky/hcMD7AgPiKwXuDDmy/8+ZC6yvU
         vinxDfRLy/+7l00POlLcLjyJVV96XMWAYHLa0PQzCJvGB3R++dtU94W79xPUy/WB0ipV
         DWM5ijUX7tZKfAlO6dTImbYENeYEgndvqDyS5wsPhFXkhdU6mrqlMCkrCSGQu1Zc2sZ0
         fKcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=fjO4U7xkC2x29GFfdQCq/vsIwG+tNzEidXrp45Cr0lsZR39QhJXzbhxgVboxo0coPd
         gUtP3vLh+UXQ57IsUVNzoSz4vJU5dyeWLPyhuCAf8YLTjZ9HrGwE+ihdSxRxU15NzFnw
         /IqfC7uW4hPDE2r4EHJNR3nU+MOU+QOBDKmmvujsbeGlROoPzd56+E+tRdKPWDzeBw/s
         yUoEpOzFFpgZaR/vre+K36mXrSADp2z4SP8ohK/fIP47q836og0Su3GVSfBNBisu3fe3
         cyr2aJ0QmtX6u7nQm3tsp6hLkOCq32je7dzlQJyJPtEZixcUaLfzXJlWRMrWGQhf7gRG
         Efrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=2gSUKuAQotYuDpdl3qloFZ34KP9/qhZ3fTt7ce5E5QTUzuCl+HcwxgsCHhUrEG24np
         tH4xK/IWSYX0BjwI10yxwqlWSOkUMEALPRc6NtnOYaagBtIruYqKm39JBOvYe9EYBfYM
         QPDlN3VC8gsPG6DZtX1fZAxeh/icMyLnk8t1A2gg7HlGriVks4wKUmqprjcKjUzRcHdv
         GplGtCWzrpab08y3T+IsHTnArcZcIt8cpmutpo2ZusidqwLexzjWREXQxZpuRE3Y0jI9
         lcA7vXWcrWllZ2oxd+vRXMXcaFlO+kyUuxdWYFLEEaruvi/L+Z0/Pkqv+vPF6hcI2MU5
         ULXg==
X-Forwarded-Encrypted: i=1; AL+hErFShV8Rl7KdPQteLqfaPOyojLZdhUbfmmnFFTiXIAN3H92rk9zMtTYK/PBWYiCXHR+5m3sXgRNkE2e9pAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDLm5EdJ1LIvKSm51Dn5GVHiNRwTdr4kBIDEvhM+ygX7AjKoF0
	pq/xDnDMfrW6eunlsrplZ7i1dwFjj4chFP0HQT6QhPpzBwBkWX922ls+ivPwFVndYzubmtpiz0o
	aPdIw8V764O9LV+wAFkcIkaYm3osxeDc=
X-Gm-Gg: AZFdTZeyV6q4xxobR+6VBy+y2HkYbZD2usAjcIILUyggy8l7Omejp+Ik3GTuWfyD9eP
	XRFTQu9wNMqo7KtrOSTIj0NYsKVN0kGXihu4tCKkExHWF/Z2jGQVGK51IflmrEjHb8tHNeW6rX8
	TYCGmWsm+X/5DthZFecajK824W3vkxnEZeY5wdqJ7nEMAQFCShhIZIPSzeoxcesWncwc6n/+6pP
	3DLeS8vMpDL70fnvcW9BlXpBmoOnoZFoPwXJwLxao4LCEYTRUHnTDjFXksCS6DYGa/VNa5E3/Rq
	dbiBVOZzTtdjA82q1lCpFE9IRaFGXbw3hWK56yBmAhE6S+nIZxSjXhd/sxDfjEJvgxydzAjIhTn
	MI8Ihi+5UMn3i1ukTgZG7DQtzlMTk0ULgIvWSZgAnKyXzImIGAEv+XP6jN8KG7T5vGzCT0F3lVx
	DBty/OdaRY2PP3e6PIcQij2UCRKluJ35THhCahYXGhOYNc8VyNtm6ACkIstYxhqGYE3RRJvl36m
	OiOtlrHbdUR0gprO4cbSskAYb+c2v7DF344W4oQOU5rYsH7yqXWZho5+2Cj2w==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
