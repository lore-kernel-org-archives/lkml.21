Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797110968;
	b=HycALC/RxW/G9254JmBDqrP3XNqGjorHjmPPPxrCbFKWMwMa78ppPIX+QBuBjQJtSM2E
	 oL89zUyHXmGYk4cA6STo4BymyTx8LotTg1x4HuJdHZjR83mHVSWU9Gfmdtsx7IieDxQwP
	 kLJejgvuKb5ZWdZkWnk3OUQ+DWjKsoFygUfdheb0mlutrfQUuEi0k+ySWo+20j0bAbXlx
	 58eFQqcRAHv+Ij/yhkPvlsSohpzOZITap6Tlu+NFV3UUKXUobKx3GHjgvfQzCOEA1qIZ1
	 7qQCdGIW+w3RgMHTp4xuISs0/TfFR+KgYKIoZQgdIDZvInSQRhUAppWYUhmKxcXAXCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
	b=ytPqPwTGnVSiIiF1XRTGdm3KdInBl31AAjXiK8IVOwpf1t2lyuzPimNjXnjchd2D/B1Q
	 SaEnmtoc6bftbjXYz+loOJt3tGnDO51Zec9NibfTrzpX3QwFIIrflOPY2iLQavNGQXtJF
	 n9nEEJpul9fWQxFwba+r9TcMKpiYVDB+/60O3Ny1r2MainSQRCrdVfr5Im1UaedEJxtJt
	 HiF96KLqKCG1mjyVCRagUtRhtQuMvs0yfO98V19SYYsEUF4LRYAQVYdI0ReJQDe29ib+6
	 FPqJ/IHQb6xx9prHfDLjU0Wcq83YVyqiZ8mlZ1hXumJU+xhpH/PuCF2sUtZC0HFE8oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8BC606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y44kpbGY
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso180638166b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797110967; cv=none;
        d=google.com; s=arc-20260327;
        b=KYFqGD+wji0stwCiTiRpfELT1iVWNWGhLkXXDFUbjnuqxkohODX+XdlgDPtB7qPCO3
         vqP5VD41PzGHuX5nO0MrrGaeicGHdkHepGCJb3UY4JpWjkkpxmLqoLR4nQtsxqUsaN5N
         ySgyxvVupZBc4wx8rwrYusTL0cZz4L1qirjEbNW2I86VksNHqbHRPxkylAKj1kfMed88
         cBsxxRp+V1QR0FKFfCBNmO5YlXveAiAQFEd7zkRgmQ+/nMmFe5AcW2cLSyadfKzHu4EN
         iPU5RHL8tValr0MyeNRHhcy0p7bASiaoziTZdUCpCnSn/Y1URxW7Q7xsLSO9zlRKVWxp
         lyYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        fh=XYrbZMx/CrUhUnd2hVT5yoW+UIuwbmO4bvezpZdJjYA=;
        b=LzD3KTkorzP6Rt/WBSCwEE/UMx6eAdQIkYmVsl9ySuM0iEhh3KJmrMnr9CAWHVBjRy
         hSQeA7ep5wfsstFw2eD+2gYpkc6BXHOAfceX7TQClNmkB6hLtFrvAjYfHYaYU+Ttkjwk
         eNr3XIvRjNRJ/4LQIArUOS6K5+1G9KLGPar3gWT6AggOVGM54IQs2l5hPIMOic8+uA45
         z99ZdlLp7LkWcKBxSlr/KayuRyg0mAoK5SKCDzZsCyqXymgqqsSyvioQumiwM90+zOHN
         IQZ4BNxxaAIK3Cd3z+2RdoSQkzYGetni0aoGbAXHBHXCBQarj1dHTInczfBWZYT5W150
         S+vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110967; x=1797715767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=Y44kpbGY+xNYrdYOJxpqxfpWaDIm46bqzmmNxT0DgoQMxDZWbMIT+Q9h19gDTl7+lo
         /7yfojtly2PX+kjZj8vslujnG6Y4DzsXiDbxHREt/3+5nn0szWrocbqdGR+HV7MIkYX4
         1wb5hmTs+yu2BZ4Tmz6m2ZP+UH/cYY6/eC8TpSJTmLGOyeMxKIVWqBPAUobD0gI27eeE
         WchIp2SupST1g5136HxLHXWN28xcu31hg3QE7vL3nGVGk3fcwXuh3dMP2z5TVEgLX+lf
         Acr8xygVeCEys0rl6UDLtzIeDO5dFFUwm2LGsPsFv2IdIrN2xjLqSaQagNLwv8mNSoZA
         pZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110967; x=1797715767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hzy5DRNk/ecSMcI0qKxfqv/Q+pZHjczcWWfmjz1a6uw=;
        b=fRZiA1obtTqll1BgLcHMqk4NQukRk9QrNxd4FWMITVsm+L0azWt8e0FPMMj2DNDxoB
         Mll6KnjOTemZG5vxk0pXqzIMxT0wYBdEaNYkAJ10kQJPAonlOVbSZQTZncPRlQb4O95r
         Z+k6dsAwqgTvyq6FB/eiLedJ4cZ40WpXNAP09ToFHiTAGSxppEnYo7Y+CcFSFXj1OLsM
         rY0Mzb8YhYOIs/Vgm/iedZPHyWLLVHkV6LwRtK5J0zoDTksOirNspFdnV/yqhyJx6n0c
         BCtGcjHPlWel1+i4vQtLhmIGspk+tMBuU4OmQf1IK8eBzJrRWJspdv3viSj1NXqo17pC
         Ix1Q==
X-Forwarded-Encrypted: i=1; AL+hErFBRDZOsG3UjSDYfFmOUdQTFf5wIW9K/9nhM/COoiwALubyXGcxVEX0MhF+nSshRdKFjYKv0JjpM7/5LjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8mr4/l4m3T45QyplHcXUEFwVtOI4QNTGhFbm593NBj59+7N7T
	UKiLSmZw7hwC0XAFNosAu42q1s99AGmxNxZbCZ+0Nlw/+v3D5LLGX2mIxHszHfJ5mpHwWCTB9q4
	2jGBFIuHoWlQHy+PduneUBaO0vIgZS48=
X-Gm-Gg: AZFdTZdczLW6BRaxDk6XVRC4k0X3t+QRoExLmD302/Tie7SMo87ZjQvBXK6IUh0SIUa
	+wNhANG7y2AILfHfoTaH28DDw38zlx+v/t5khQHFgRfTt7L+m9vhn38vbgd3ob0Z6GHwXOoHZEy
	0qsgW7yCWpW0wjaM6cq2DMfK8REbTbmfaJ7e3rDVZfBiiteGiQNDFHuJ3aHxEjOD8Y9kuxSCg8L
	Bqygog7MboPXJEwfcd0K7tBZ9tMeulDRxCMC3DPm0/ohlisEvgmn2vIDoGMm921uqErAbb9and7
	aeDKDrKfv7D4ven8ztO5hFas18wMr8mXbOUckOXwCZFIv61JCvb27eriBr/N/Ubl2V6i1Di42Yx
	yUTxk82kLxkJByhzcW3TScW9Syic0tjdpnMz6fSXZSoP0K6dFtIG9Bj4K8mt+IPXfXcB822WNO5
	FemHD1Hu8hMjH7zM/EKCgL/+eI9g9HR5D1ZKtdQ9t78Owd8FThU1tKe6V8gEcUc5h8G3vMAdDQQ
	Zvi/ERs5W0iXBbPaxyWmnuKepPJ+0L2ZkpnPuwj
X-Received: by 2002:a17:906:c116:b0:c55:4633:c206 with SMTP id
 a640c23a62f3a-c55f39b3fb9mr123410766b.31.1797110966379; Sat, 12 Dec 2026
 13:29:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209221145.1259129-1-jarkko@kernel.org>
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 21:29:14 +0000
X-Gm-Features: Aa3M54qHEkclCMtaybo7awQOeSNQhBigqTpGdlfDiNVyROXEt7DL5oe4mX2Vm7A
Message-ID: <CAJwJo6YVnuhgxevCZ9zZJOKf2vs7xkCw2Mx0Q2FMnkZ2UzQ1uA@mail.gmail.com>
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar initialization
To: Jarkko Sakkinen <jarkko@kernel.org>, linux-kernel@vger.kernel.org
Cc: Andy Lutomirski <luto@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Andrei Vagin <avagin@gmail.com>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 22:11, Jarkko Sakkinen <jarkko@kernel.org> wrote:
>
> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().
>
> Cc: Andrei Vagin <avagin@gmail.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Cc: stable@vger.kernel.org # v5.10+
> Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

acquire/release seem optional to me as it's covered by mutex (yet nice
for static analysis, so why no).
Yet, moving frozen_offsets assignment to the end of
timens_set_vvar_page() seems of more importance to me as it in theory
prevents observing partly initialised time namespace.

Reviewed-by: Dmitry Safonov <0x7f454c46@gmail.com>

> ---
> I found this while working on multi-threaded stategraph driven randomized
> and artificial container runs for runfd's kselftests. There was no failing
> case but out of interest I recorded syscall graphs, and was skimming the
> functions around the near proximity of CLONE_INTO_RUNFD, and spotted
> this.
>
> It's alien code to me i.e., false positive risk is high. I merely
> putting this out as "just in case". Be free to nack.
>  kernel/time/namespace_vdso.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
> index 5ac7b6a6d3a8..a61e5cb63e41 100644
> --- a/kernel/time/namespace_vdso.c
> +++ b/kernel/time/namespace_vdso.c
> @@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns == &init_time_ns)
>                 return;
>
> -       /* Fast-path, taken by every task in namespace except the first. */
> -       if (likely(ns->frozen_offsets))
> +       /* Pairs with the release store below. */
> +       if (likely(smp_load_acquire(&ns->frozen_offsets)))
>                 return;
>
>         guard(mutex)(&timens_offset_lock);
> @@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
>         if (ns->frozen_offsets)
>                 return;
>
> -       ns->frozen_offsets = true;
>         vdata = page_address(ns->vvar_page);
>         vc = vdata->clock_data;
>
> @@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
>                 for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
>                         timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
>         }
> +
> +       /* Publish the initialized vvar page to fast-path readers. */
> +       smp_store_release(&ns->frozen_offsets, true);
>  }
>
>  /*
> --
> 2.47.3
>

Thanks,
             Dmitry
