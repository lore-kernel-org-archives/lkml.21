Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123290;
	b=RoFQI6ns7Jgoi+n3JfIKA0RsRmAF1rZ4h4BMQJpnhUhDyHxbwSrSnjZhAZ6fba69BGYI
	 CnbxOHcMJQOOdOgp3GCWNjwW3BZdLTw75+C1PfHROhc5vSW9x+JZN/jAzZ1aaW9MEIwbw
	 SpsSAt3RYhm9WFHQfUD1Ck8dac+v1Ny5jmY7h8A1sERxA4+BdjI/in9CodieJNQWZsOTr
	 cP9Eswz0OtJf7us/mfR5voD7Df2MYMKRslDtCR97g48HV+Nb63DLjbCxFltZJ9afIMFaY
	 AGhHfeE1imzK3ICfadLZg9kwOnLcoY+F0qj+DRdfdEP2dV60LMd4BC4HhYSnacnXSSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123290;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=sRuUUb10z4E+g8W5sszFm2Cs8ekxWMjxvziEHK3D1HVkFptqfaEEsJfF7GMwlmFyDesi
	 blAL57bSKMXaGJ6fqWB3Z6hppKC6MYFAvUGNj+LZfKT3dChkZ7GFZTCWNkxBGiuyxaEVz
	 zxAiMK5HwK44IHCcc4wLY7HCbgWw9EJM0HFtiTPpjdbgG+VNX4mzc4PUUEGsbz8fQTUYC
	 9a8ip+M5S0vLeq7OzvLC8Ezsh/I8g06rVIZ2zGWnRsVwi/i/1qLRGvt1r4cPtCVPkJAwg
	 9xhcR//TChgok1dZH5MJlkwJXBeYGAtSa8exb1Vr7gmX28aow/A11Oyv+SoAJVocGLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZtZxAV9u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CA9606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZtZxAV9u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=aXcO50Jo9H1pj4Vjs3h8gCT/jCCOM0HzeLVMX0kmpj/U7O8AErHl/ZtpxqTHhNLazYE/8Z
	aFiQ1MwWKxeZdtUnPZgqJjrOwIKbDSi0kRpBRTneYF5isyxy5IAOxzRcd09YAN/YKth6wX
	fhFgA6nwlrkmCMn8JBLK7zgv84E2BjM=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-494-rriNj8miPHuS4rTqaMMTbQ-1; Tue, 1 Dec 2026 11:08:06 +0000
X-MC-Unique: rriNj8miPHuS4rTqaMMTbQ-1
X-Mimecast-MFC-AGG-ID: rriNj8miPHuS4rTqaMMTbQ_1796123286
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8c5408e418bso8474570b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123286; cv=none;
        d=google.com; s=arc-20260327;
        b=AAP6d6gdNt9uT/xQfEZydd6NwoEgjo4eyAeyiRdncb6o+S7fgG15sU6jw6yusxT/Iy
         za0t3BnbXpRbxmefyocwraI+NoxXvFEl7fnT1shCXUP22WKKoCZhTEX6F88JAKq4mbPJ
         q1ROO4i55oR0OBqs3vW4DIPIAMvRzMCyDy3mp4SMbNYKCDQspXmylyjjIWYkr15GpHm1
         IPsswoKImfMO5dAVA8j9VAJV270dOSNgmnoMjpqWIv/kJUwWNGWcT/G13lkNbWA6J8Ej
         7hGnrxHjQCuU7+Nl8uWyjntzD4MOOOIgEU6nmaEw5Uatqa2y0VVXWNiWpXV8AoisO9Zj
         aSHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        fh=V3wg0gdfOt76m6AfGzMhTPDgyNjoVTiZJ4eN9nQuHrw=;
        b=Fqx5K1mRL1PqX8zpOVPsjB6xvp00iigQfLNjFYRIWAPn0/YIR28eWET/5gdwCvJmjz
         hOnLb5449e72EaBsImzt4DbRDevmi+aMpsvF+nOPTO94Rq5XhmJp+UpjdSvdQnPMxdtY
         2BVNqU+iTCzmje/V0y2wUhqeyPJ4hcC7MhiuQQuuMeLILeZvn6QuobuhDjrHcm8rR4sc
         IgarTSSxT7IeUHaS5IMUpaWQVic1JEtkVVTsob67szKEpAVXUoRFP8RcpSF2fhAxbAEV
         1Tifw3LZx59Vp3dynh9/Gn1slPwLH2J6T60ruVpt40yNqTzO2whZlpCldDEw+M+rFWZI
         ImxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796123286; x=1796728086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        b=ZtZxAV9uD3/PGI3CmVpO0nQLN0seKEpglSaaYi+18srIgLoLaAiggGZ0V3CKChNXgA
         lecFtgnY2P/GirE41VIql/jvWmb7AjLUXhfCUul0Pch2Dt/HlV++1twLm5Lg8qFwlipF
         EREs7lrdBclAk57xMuu2jsv8Y6Az+dIYRSkZ9CVdxYpZ77761o36U3K+P63d9Q78Unsm
         ZrXMVz2VbRAR2i2LcR2OZAVqjK2xj3KQFi1SBk4wp43bWz7a0Y/rXGlkVDbzpHbRBC4R
         yVIZBDD1fxo41ZJYy41yI31cbHxRgUuHixnBfZhsci5lJP4Jy5+m8Kq0gWbbe5WYwFnv
         gMZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123286; x=1796728086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        b=rhJFkddqWXG7unudxVUSgirDBVdNMAqnyktnLse/fJ/2/OV72ONjUpqvpjaG0d1iNP
         qIdq1YscbWGwNg5Xi1F8VmfifZWbFNeANwzW4JfZS0DaxPcLo/Enafu/eS7BzMTYiZX9
         zPf5KRthNIueG6fOlFt8G2rEUNoOoMbYwVDYOp6/C/Yw+ejtJxBBb6YRakM9tShawqRm
         L4y771f5QvWwqeY8ohf2n4uWHJki+Xdpf+U190MdFopFvcjFN3TjjC4+n/28E88oSEU0
         2p8jc2zKKBE6Ocj/6HRvs5l/ZX7o1uqtdVYlTtAg2La0HpJ7yFVs9/ZbLL5RB5aTXCa+
         mMsw==
X-Forwarded-Encrypted: i=1; AL+hErGV6ZIV8bcHmGjPMXzczcCWykVP+3gSgEIEI7OMvhBesmcIJDtqThUH4AaOWNCJnLFxsl6laMbJ0e/e+jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g9JwZNW7Eu93CVNBhNnzosATGNriYEYB4jdEMijdygXRPaIvN
	LENpq5Llv7T7sjLugmdt/7QdaW5BJRRaTDMMne8NsvzP/rCUTuD98RipIfhXR61F1IOnY6veTAy
	BnXC9qrZYj6XEtEN3IxQWrG+LlWU7Q66fUPRJ8aqDHagvged0y72mYzdpaX4k7HETi8Pi5wTP9m
	8DTT2P6aUbM0in38hHQsk3fOMw0h36tBjGGvlAB/1y
X-Gm-Gg: AZFdTZfX9wWdHxEkMMdQHgvLuS80IKGvWVppN/5M9yAYcvVp+CH7ti5wcgTf7Wrqg71
	NfJ6SytLGOMnpJJUii9z+oMbh/NlAR4a7zGfiG82o2R72qygArWmQMUfQ4hzpqKHWyvclkBJwEb
	YWxuTMGtA/t/eFxNGXSFRjTnZ02T8FC5KoTJc2RUVOcqFrEQCW38Mh7vNm
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8c87d51edf1mr36696882b3a.59.1796123285724;
        Tue, 01 Dec 2026 03:08:05 -0800 (PST)
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id
 d2e1a72fcca58-8c87d51edf1mr36696853b3a.59.1796123285221; Tue, 01 Dec 2026
 03:08:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Tue, 1 Dec 2026 12:07:54 +0100
X-Gm-Features: Aa3M54rh_LP3bQ7v8d3l2W2bC5u4yOVEnNxzzzBqyNS1M-_hSyIFYPXmA6sBaJM
Message-ID: <CAP4=nvRWBc+YfzEPDYAvcTkyRq5nLbNGfs1dkq0e=UfiDDdwFA@mail.gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, 
	Tobias Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:06=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wro=
te:
> > Especially the events channel has the potential to flood other bpf_prin=
tk
> > readers, I'm not sure whether that's acceptable.
> >
> > We can apply filters for rv, but then any other user interested in bpf_=
printk
> > would need to filter rv out.
>
> Well, yes, but one filter drops them for all trace_pipe readers:
>
>   cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
>   echo '!(bpf_string ~ "rv: *")' > filter
>
> trivial thing, so I really don't get the idea of introducing extra kfuncs
> to behave like printk-s.
>

ftrace filters are instance-local, non-global instances are unaffected by t=
hat:

    [root@cs9 tracing]# echo 'pid > 1000' > events/sched/sched_wakeup/filte=
r
    [root@cs9 tracing]# echo 1 > events/sched/sched_wakeup/enable;
sleep 5; echo 0 > events/sched/sched_wakeup/enable; head -n20 trace
                htop-54386   [000] d.L.4.. 358269.229286:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229291: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229304:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229340:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229341: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229344:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
    [root@cs9 tracing]# mkdir instances/new
    [root@cs9 tracing]# echo 1 >
instances/new/events/sched/sched_wakeup/enable; sleep 5; echo 0 >
instances/new/events/sched/sched_wakeup/enable; head -n20
instances/new/trace
   ...
                bash-54314   [000] dn.h6.. 358299.447640:
sched_wakeup: comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000
        irq_work/0-24      [000] d...311 358299.447646: sched_wakeup:
comm=3Dtuned pid=3D1447 prio=3D120 target_cpu=3D000
                sudo-54311   [000] d.L.4.. 358299.447699:
sched_wakeup: comm=3Dkworker/u16:0 pid=3D54147 prio=3D120 target_cpu=3D000
    kworker/u16:0-54147   [000] d...311 358299.447700: sched_wakeup:
comm=3Dsshd-session pid=3D5726 prio=3D120 target_cpu=3D000
            sleep-54433   [000] dn.h3.. 358299.447932: sched_wakeup:
comm=3Dirq/54-virtio1- pid=3D474 prio=3D49 target_cpu=3D000
            sleep-54433   [000] dn.h6.. 358299.448000: sched_wakeup:
comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000

So this works only for trace_pipe readers on the same instance; if we
want to filter bpf_trace_printk globally, rv has to set the filter in
all instances, including watching newly created ones during the
monitoring, as instances do not inherit filters from the global
instance. I don't think that would be practically feasible: it would
be racy, and the user of the instance might want its own
bpf_trace_printk filter, conflicting with the one needed to filter out
rv.

> [cut]


Tomas
