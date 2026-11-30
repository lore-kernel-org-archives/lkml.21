Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052326;
	b=dFvZMhKT59+ZmxCRFz8E/Yl5WLZQbB43aQtYtXQwBq6kPM4hHiYQxxBf9v6isisSnBW2
	 uqPRbiP8mzkGOqI2khZHo6IsTS3Gouelyz7pPSe28NtVnkBJtjN2MQBLIKd0c5LQDHXFt
	 8EnZLR4t+mjPfGMNTuKBu5iruflOsCbgYJ+d/17kwZLSGdGBcNxnA1Hu8Yask9xanFAEF
	 3jLRRqTohodTTyLrq4/ucQi/JEnwevwNxAaRWQV0SFaHFLZ9Slwq6OTFULdL/Mzz8Mk1u
	 x+QoVw5MeZ/UlpoetIbLUWWwRZehdH34jcNs8VuRNu0/n28DlTRPfPQOvu1HSYBUguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
	b=krHCvuYf+k1BC6n+Esy1XSzjVbmNMPqkMSXh4vfBuYhOyzQcz+uDuQO6tSLiPDj4o6ll
	 06Zew0tHWct5CYiMdaWiG7Vzmz2ZbQKVNYZ9vQeHCRdFCoTf+504vjsYRkAG52cASQv1e
	 72GmtlUUwKP1Fzi09A9bRhwIic4qOzLXVSEHGz+DmL06rqreSgck9KLmXgxLsQuP+sb9E
	 cRUqNUTkoibDC/S87rtTI+ajgg9N4JOwEu5tNF3h3eOYSEfT+p4+K0RMvvJeh5ZRMX+0r
	 Zayf7k3lLZEAubMn7J5OYnLgU7rvvwG6xcuVq5gYHL0Yc6fXAXcJdcHau6O7qDpoqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JIoOsr9g;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RArbJ2qY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14BB606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JIoOsr9g;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RArbJ2qY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796052324;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
	b=JIoOsr9givPCmfuiORS6C70uVgxujxCbuWgHxRh9X2D8C+hBv3TdosCr0SzLsbmT6JCDCK
	65Sqy1AE1xg+xk5yd4tlHhPcrBBeQXG3fHVWrzqizgs9zcvl/ABT3uLlhh9SpGJoDpRSmb
	AO/IMgu1lLs93aeDl6LYRenyrnTtfGw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-676OLQuOMsGCFu0L2Ltr2w-1; Mon, 30 Nov 2026 15:25:22 +0000
X-MC-Unique: 676OLQuOMsGCFu0L2Ltr2w-1
X-Mimecast-MFC-AGG-ID: 676OLQuOMsGCFu0L2Ltr2w_1796052322
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so6869539f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796052321; x=1796657121; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
        b=RArbJ2qY3wdRuShrVJKJTwVThUQ/nEXl94zR5xLLi+Y8+T7mHav6dLKNoifNbomt6M
         Nn1chqVOCQe3uw/fNT2SGTvV6U1BVuVrTrqUZH5hioSneFnNzfzviZohedrswwA7bZPp
         fOvXzkPehtBLDN/FsG+mjnYa2nqkNUAHC82IuLOEOVUfTQ7EwrIiPABvpgT7UPyE0A9e
         hfEI7hPYthWuMiarc7gfbGrQdx726nPt0dYy41XEjnuGD/ifoqKp8cSi7fTdjcLJbxxL
         2pKzoxWxPiM9nStYba7TRCCMriB+Gx5VfHK8Dt785Fr4SEgLerqWgZj7Q2t88/ceZlrp
         bLwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052321; x=1796657121;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
        b=yHbtxcLYdxNUWzlH0/dn44+Evf/izxvMkf0vj6ZyEiEJytlxhMNycxEPeTo6MmiM4b
         1WS/e0yqmPpPPbai8QL8yz6hom3mHVZdP6AelVO8p0keNx5ruIkaYihmNA8EExuSCQaL
         Apjj2nhIZsuCGZOwfXqWQ4GDb8TzOCv/Fc4pxqhyTkow9GI8w5C4/Jo60NiFJr8FGHso
         9QVZpxFUppIraAc7podaAq0XFDDoJgHn9uPNVfHvLu6BPI80jTPcB5CqveizNxdZdRp/
         XZPr5qrlLHpVTnEZhMCQuDnYjVfBxT8WqUdgpGnZlCw5Dw3kCw955GbyacFkXsWM/LaF
         5ozw==
X-Forwarded-Encrypted: i=1; AL+hErFr2nYQAQFNrwJq17wDxe461ykIXgRbx7ouHuJYO5LVng5nbOxm6+mAuYClV0COtIEenZ3CXPaIGTrAzP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z87qPoWRz6fx3f/iXL5mnCD2HUQnpH+50mn/r+ko2LKYyyyjcm1
	hcVUZyk7eqFrYrKd4R3vLvkEMuPZtC/M6YyFjZv8vs9TIyls1HLoXrgNQgU7d/29b4p1ih6riAF
	2AH/ShbGEhlsDB9RcqBdng6Gxq6SEeeuzXmKmuVzXxTSGCE0oFWv2FBo5M4IS1Dud/ANrN6IkDk
	CD
X-Gm-Gg: AZFdTZfLyiUmwBh09N4XEVcAKBLdnu0vbCaFn2rn6verl2LCs9yC7EaFAnQ74OcON6l
	PK/NmhlYTNn4QOJzDX9HenhnVClV8E0CwrDbGTump1zc7nzAEWRqZlcSY2X+7J3WaUeKET5Xd0e
	UqWp+8IwksQpNwmuy38xNBCfl3TK0ZacVVzqE8Nqf7Ei0KScXl+y/lXP3Mwk4GwnrP6asES/KGn
	skylgK6m3lMUQ+4IeLIuopkhJnnjwve/JTLTC+aAp98dKjB2hQw2dlGbGF23HxpCLMwpYWRSLH0
	Y0zTFjF3PTVOYfnu/M1uwWqephFg1OY2BZbdCJ9kQD0547S1fBcePrD4hlgccrdzuMxPtZRC/bY
	xAc3VfmUYvmS+odxmZWU96riByqTo33fZV/PYltLmEiwrsgGht89WR2JLkIkUSAU=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr49255100f8f.18.1796052321680;
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr49255060f8f.18.1796052321232;
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm64603890f8f.4.2026.11.30.07.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:20 -0800 (PST)
Message-ID: <02eb54b404e381c19e28f09f977e6c70a4935944.camel@redhat.com>
Subject: Re: [PATCH] rv: sts, nrp: Fix UP build with CONFIG_X86_LOCAL_APIC
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 16:25:18 +0100
In-Reply-To: <20261128200157.6496-1-kmehltretter@gmail.com>
References: <20261128200157.6496-1-kmehltretter@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-11-28 at 21:01 +0100, Karl Mehltretter wrote:
> Building sts.c or nrp.c on x86 with CONFIG_SMP=3Dn and
> CONFIG_X86_LOCAL_APIC=3Dy fails:
>=20
> =C2=A0 include/rv/instrumentation.h:18:17: error: implicit declaration of=
 function
> 'check_trace_callback_type_reschedule_entry'
> =C2=A0 include/rv/instrumentation.h:19:27: error: implicit declaration of=
 function
> 'register_trace_reschedule_entry'
>=20
> arch/x86/include/asm/trace/irq_vectors.h only declares reschedule_entry,
> call_function_entry, and call_function_single_entry when CONFIG_SMP is
> enabled (and irq_work_entry when CONFIG_IRQ_WORK is enabled), so
> if (IS_ENABLED(...)) still references undeclared helpers when disabled.
>=20
> Guard these probes with preprocessor conditionals in attach_vector_irq()
> and detach_vector_irq() to match the header.
>=20
> Fixes: d0096c2f9cfc ("rv: Replace tss and sncid monitors with more comple=
te
> sts")
> Fixes: e8440a88e56b ("rv: Add nrp and sssw per-task monitors")
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---

Makes sense, thanks.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

> =C2=A0kernel/trace/rv/monitors/nrp/nrp.c | 30 ++++++++++++++++-----------=
---
> =C2=A0kernel/trace/rv/monitors/sts/sts.c | 30 ++++++++++++++++-----------=
---
> =C2=A02 files changed, 32 insertions(+), 28 deletions(-)
>=20
> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c
> b/kernel/trace/rv/monitors/nrp/nrp.c
> index 4b5646a..48a268b 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -29,25 +29,27 @@ static void handle_vector_irq_entry(void *data, int
> vector)
> =C2=A0static void attach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_attach_trace_probe("nrp", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_attach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_attach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_attach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_attach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0static void detach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_detach_trace_probe("nrp", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_detach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_detach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_detach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_detach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0#else
> diff --git a/kernel/trace/rv/monitors/sts/sts.c
> b/kernel/trace/rv/monitors/sts/sts.c
> index 2a044cf..b5ff582 100644
> --- a/kernel/trace/rv/monitors/sts/sts.c
> +++ b/kernel/trace/rv/monitors/sts/sts.c
> @@ -30,25 +30,27 @@ static void handle_vector_irq_entry(void *data, int
> vector)
> =C2=A0static void attach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_attach_trace_probe("sts", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_attach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_attach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_attach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_attach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0static void detach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_detach_trace_probe("sts", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_detach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_detach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_detach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_detach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0#else
