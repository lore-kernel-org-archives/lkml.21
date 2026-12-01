Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796167920;
	b=FEpPISXLsAnbfJTSJs+cf4MAKMYPr6FVuA4uw8GGiYNYCww4lEQyKmeU2BTTeZsE8u1n
	 MBkKOQr8utacKuhhFNBAkb9AnKdpGe4D28xiNTKnF3N9uimR5T9WT0RKRELxmq0R1ii6K
	 iperAlnqqLr7hiiBosev0W/Ain4VDCEsZb7hUkTcFf6HWUA2WHEculBjxuNc3WyZ/JEYa
	 plNL4J3uK+/w0PqthCrgnxC8OeQfWDc5fWrcqG73J3C1QCZrNecfwE+9MErEUzOaiVrp5
	 bnvk9QhnIRy2kosPnywyBJzKl4Ua7wfrbILzLGQkHvN3UMerxSwxd+9ZjZvSX+3PkNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
	b=5ZL5JfLiQ2TMvLThm9nbnDQ3PL7Cw5McdiLYTpB7SyqKiBZQlDgTm9nF7bO9Z7qSMimc
	 PxE3ZGKHgcTAHQVIiXl1b79YRC62IJghihEbRYVdOIrx2ydh8h+dkdSg0PHwGi9+99a9l
	 rQy1gYKVa6SH91CtylRdQzZUIJrvoErn2b5MYjcbtVUfQRZzi85hCit6COqunDad9ZxZC
	 WLa6Zq+C9Ld80+Yb3sf1gUOgTgsibjf67I45cllfTd4ZAAQSFLx8vpynCy78l6xxwtPSm
	 ARMgF61L9O2vbzELdJ1nIyIwNVMQg7WOGyKZZ1zgjlmGB8iyLJ6ghdVWULTodZ7rrlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F4uPyywn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DED4606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DED4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F4uPyywn
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so52321cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796167919; cv=none;
        d=google.com; s=arc-20260327;
        b=DcR9MraMu5n83L+1bLe65ON41A4zFuAsRltSK2SZfYCam6kGxW5juaVFK6wUKkyJo6
         k1QHEsl6pbwOyqp13OuTEpPkCohc2SANsWut1xqKejYs6O16ODxkNGon4l1Pxww2kLtJ
         Rjx9q7cH831NCdvbZaVjfOxh0MAZPbYt70ePcilMvuqtPJFEqxgMfe8qxE8SxbUkAeW8
         PHm1yax/YXXol2CkmqoGhL63BFGLIaoSfjDlaARup70937yaqt4ABVSXzjrKO9vtkfcH
         Dt2XoRjoX2duAwm3qo+j09//jpcWqp+IgmvwQ4mDFWo9Qt27g/wOqh05wGmGD4TnXkB2
         Q87A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        fh=L+U1UJbTnrh+cDN01qFxFrNH8bgVQAyfi2/iHlipWP8=;
        b=kjn8Dm6Rc63ImSBmUzBDLdnEmcIu8csKVCh6On7VE5Q/eW2eASNMLx59MfSBrsDjts
         WrapVBWFOcIBD4+hSi3K0vBOhTKEcFrVP1xXBQUz5ntK7b4BZg4Y8UOMf5Rjcm6hY/pE
         otzSp0TFZmIQqFTnG27IM1koGMD5K6E9gXIIeb6Lcl/Kw/Zg0aRPiT1T7MM89uA/GPwZ
         9OPO4nWLz0eaZbFdmVQUMT1YjOIGo9AwBi4agjzeu2Mt8c5txu2iSf/7hU4KP5GrOtde
         8JDKk8FEpABw9RpLbZx4c8QWaU2uPCVFIQVD3GuRItQ3t6rWyhU674Zpa4q8rQQiPwq9
         TUJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167919; x=1796772719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        b=F4uPyywnEvfp4ea35AaSb6qS3QWUmNkG9gBm24ef4b9KpC5AoIR6qtA9yE3jhdfReo
         EjZAaxNX+5XH5OKuaI/FyO6l6bXHL7BOhOWKfD0/DVkw7dlQnlrrRAjek0KaX7LjutAh
         LXDLz1z9E1hL6wKlus/0qau44wRiHwoWzrSOnBIBdil65fC/EtgjVloYM0dFqVPBbuqw
         go8MRWZmmW1RchJ/7UgUqprBL0ZUOXTHHomPoFS1fA9CR6yqalA+8WkS67gHqzibN27z
         1BpwuHDAkJBEPeI61pS260Vq8B4pPJJQMbn2Ec3XJniIE68F7buDBj7l/pOSirQKh9Ff
         Ly2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167919; x=1796772719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        b=PQDSnldKNTuQ25ZQLn+vspPEs0g55RWrczx3ibtY6HGAFpDekVOkkTY3W1jqLXLFXN
         /e/VgOQvl1w3tNyPZdJfpPNW5hb783t2ufGvETEfqxUyKBHzf+6M3/ZfLfR4+6oHL/9y
         gatMXuWRAToxvKQdsVa+07Gj274tr7tW5tAH8439uIQiqqwCcZlSdA6vQNGFiUVMf4kF
         XY//q22Am86kvxggFzQy7NjvxHpg+5QoRVPBNvMfkGk1qyCfDEUZ49211AO6GZENGuKu
         YVU1acC32qgEcdXvCa8bhfsTVt1Ihl1hyWCHLtw/+wOqohPbIrfYOfnYhkHMxk0725JF
         hpMw==
X-Forwarded-Encrypted: i=1; AL+hErEvtRZAFsJe2F0ZTbMk4uW0Q7RZ7wJcjyO2vujPjStHEZFdVGvTiymIwicU7H6PSVGHUKhEWsKL5EmXeoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UWrmLxQUW55I7cpgLlOOEMZP9sz3DxQu+pZRWl9lA3IQeOGKn
	i6cYU9T7Aof4ynIEAXtYHH75KSoZBxJHrOQeoHqVia0P5sSHx6pUZAZTYzfHHB5FziaByNvRA4j
	x3o+7/bC1t0JIj7chA2zPNgS6hSlIU4ribpVVQe8+
X-Gm-Gg: AZFdTZfOCCuVJDFFLSX5PRJsI8b0SMCZPI0a/0Lh1RvcQTR0Eat3dVJfkWFQlIk/C1C
	A5C014aMmKJ+mH7eZxGAMF9+5e2iYQN5xgYb9t018xsalkc7w0vLAG+kSmHftbfkhNqpLofQl8F
	rbht+tXHwo7JpTDUyhNuR5zYQU6kFiL3vA7HdAgftK3iEyxlmevLQeG9i3031Sdr9kU66pRi7CP
	Jnc5XDBPpK2n5Qtjxq7dVgTgn2Jb9sbMVPOnDKn9SEthjxCb/lrImAXhZggeIlYPGJj0zWdxf57
	JCWHiMmQmaKFcCFBn0A9T0+6czhg7ZHJxPi0zZV1jV3c5WmnCtyNQD3Jlv7TjZUG5YCIu91mVDU
	2EW9xbDlK1qnzrjJsdkloj0eUQWD6Vbq6xchUeZQgskKiEmDk6ZWQqdT3Uwg7o5sH1fw=
X-Received: by 2002:a05:622a:1247:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55e1aebf22cmr616111cf.8.1796167918363; Tue, 01 Dec 2026
 15:31:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xm26se1ihlqb.fsf@google.com>
In-Reply-To: <xm26se1ihlqb.fsf@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 15:31:45 -0800
X-Gm-Features: Aa3M54oa3DsZ-OnCGWcblhtuDXBpEMh-5HSOS_Zqexe0eG6DS-4VJDl0DNGL9FM
Message-ID: <CAP-5=fXX1mzDdWNBfYb42NT7aKQrcV2xO_trj=ro5zidjgE4hQ@mail.gmail.com>
Subject: Re: [PATCH] perf: fix racy update of cpc->hrtimer_interval
To: Benjamin Segall <bsegall@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 3:12=E2=80=AFPM Benjamin Segall <bsegall@google.com>=
 wrote:
>
> Updates to cpc->hrtimer_interval can race with reads either in the
> hrtimer itself, or other calls to perf_mux_hrtimer_restart. This is not
> exactly expected to be a common config change, but it's easy enough to
> fix.
>
> Since there's already an IPI to each cpu to restart the timer, and all
> reads are with irqs disabled, just move the update onto the target cpu.
>
> Fixes: 62b856397927 ("perf: Add sysfs entry to adjust multiplexing interv=
al per PMU")
> Signed-off-by: Ben Segall <bsegall@google.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/xm265wykhyrv.fsf%40google.com

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>  kernel/events/core.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 457d75ea71420..3415e4e3c26db 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -1330,20 +1330,25 @@ static int perf_mux_hrtimer_restart(struct perf_c=
pu_pmu_context *cpc)
>         raw_spin_unlock_irqrestore(&cpc->hrtimer_lock, flags);
>
>         return 0;
>  }
>
> -static int perf_mux_hrtimer_restart_ipi(void *arg)
> -{
> -       return perf_mux_hrtimer_restart(arg);
> -}
> -
>  static __always_inline struct perf_cpu_pmu_context *this_cpc(struct pmu =
*pmu)
>  {
>         return *this_cpu_ptr(pmu->cpu_pmu_context);
>  }
>
> +static int perf_mux_hrtimer_interval_ipi(void *arg)
> +{
> +       struct pmu *pmu =3D arg;
> +       struct perf_cpu_pmu_context *cpc =3D this_cpc(pmu);
> +       int ms =3D pmu->hrtimer_interval_ms;
> +
> +       cpc->hrtimer_interval =3D ns_to_ktime(NSEC_PER_MSEC * ms);
> +       return perf_mux_hrtimer_restart(cpc);
> +}
> +
>  void perf_pmu_disable(struct pmu *pmu)
>  {
>         int *count =3D &this_cpc(pmu)->pmu_disable_count;
>         if (!(*count)++)
>                 pmu->pmu_disable(pmu);
> @@ -12763,17 +12768,12 @@ perf_event_mux_interval_ms_store(struct device =
*dev,
>         mutex_lock(&mux_interval_mutex);
>         pmu->hrtimer_interval_ms =3D timer;
>
>         /* update all cpuctx for this PMU */
>         cpus_read_lock();
> -       for_each_online_cpu(cpu) {
> -               struct perf_cpu_pmu_context *cpc;
> -               cpc =3D *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
> -               cpc->hrtimer_interval =3D ns_to_ktime(NSEC_PER_MSEC * tim=
er);
> -
> -               cpu_function_call(cpu, perf_mux_hrtimer_restart_ipi, cpc)=
;
> -       }
> +       for_each_online_cpu(cpu)
> +               cpu_function_call(cpu, perf_mux_hrtimer_interval_ipi, pmu=
);
>         cpus_read_unlock();
>         mutex_unlock(&mux_interval_mutex);
>
>         return count;
>  }
> --
> 2.56.0.385.gac671c819a-goog
>
