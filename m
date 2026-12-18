Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600049;
	b=a8Vilg/x2R0bieaDoFNnsyBLlykQlS1HrRidxYNoiL0S9NDhhTSjkhPN1go11RY/e5EF
	 kEoqdnBkG/objg8/0ByjzLSURuNSFwQaL99ajCcfCOxd21+e8ee/jaCO9JpCS1VkzaPgI
	 uKuojGi4gdZk83vRdDqvEzra+KnTYBFczOYUAL/AzWtxaHv2p3dQON0T+90nBRCmLKwP4
	 DPFqD91VqyBeMRgpFC3/yFMC1od7gim3aGsx0uS2++/CvHuq41CaJmCZfzHQvsJchmAXs
	 hfykryzBHT7O0gak5FLgCplRzoxQFZtG/Zf8gHvgpxhVHJScsO6bJPKbNr6tL5xez9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
	b=1ZDYE0vFCZN+Me70MNTzlVjORLgBs8MjHxpW/SwFxtOnHURnrNTgVNeruOQxqJr0d1M3
	 Fqe+JYpNkRAabO0hS16u/0JywtwMSShSvYP8ozdZFykFKvnYPR7IRI8SPmUH4se/gcd+A
	 czBJ2BuwTQMqsSyzyY8zmNJjPy/yy3anECsuKgM16LxKmqiyZwUlMpUEbK9uzKbxEvs6P
	 d21c6T//FP4Zd6Kb5Iu4Hz2oXgeo+R/AXZ+OTBnbohcUnTW5LDjvktvaFzbweMlXFyDEd
	 8VNnfwV2xCXLtCFOAwnNHJFZMuE6OVGLw7RWdmahwySlC4uSIHukBdWJCK79abD3spQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoiLQGKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CA9606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AoiLQGKm
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b6202bd026so393557c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600048; cv=none;
        d=google.com; s=arc-20260327;
        b=RwV840ZOsOAtSRa6kLOL8gc9OVav7abmrIWlbsoCiLPlGKDhELu4/LZZUU1JjsgZFm
         +dO69FHumyXHX+EoiXvdbgov1FvpMGbQJMHhlPeXxcvDeh24rzzq2H/Teld6/NJnhqD/
         Z4IWlHoi2zOefeUCGO0LfftokPiQNTxs2eEsS9mdj6Gt3Xz/IT6mUT/d3Jk1G+EUrHWe
         GdkWeVzvHwIwTmi6Rb58AsMEDu158VmsQoNc5zlN+jiuMNMe1KTkPtSd4MhZoxXcdVRU
         kBWLxRmvLxB+ySWu8XGht+PAq5IUQBByriNsZq2FdGMBKd521bRUu3GNyrERSJtLRKU5
         R5vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        fh=UHnIxK7jhgwsj9aYDLBjGrLgUewqk66/OsylGCWitvU=;
        b=I9G0qTGeqL0Vm/WRdO+tJcsn+0TECFKYlFTEjAOoSvYjDfcI8MoBx2Sc13V7XpCtaI
         AnKen51qMvMc3qIcecSWE+Q3CzXQghkyemDPJUxiBx5xUtg1vS3NhWYjYKUz2rvJgJ45
         GjOfazi4P1TEVNGQpX8fMQt4w4oUrpGAMex7jYM405puhISDq2QqiK4uLP/+KigxLsV5
         sQLHU4hZBdXWRxbjEj9pH2lXKHvgYPm+Ly7AIqofYMwy/nTawJyzRkefR3aDmKdU9DYb
         6KjwgmPsikZ7IS33kNctEuixMTI0WY4wA/yDttJmkgLfl+uwPQgZR4yceGQ0qpnGS01X
         uUTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600048; x=1798204848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        b=AoiLQGKmZGRgc5xlXSMAP2qbvvpOWjF+K6mJ69vLttAkseUbmBNZoOhV2OSR7J3Luq
         XRv+IHLI1AcTutLH1Z2IleBd5T0qi/Rd5XUz263JSoxbHdPLaXRChmaE0CG+YX7WUJVR
         0RqYQAoTF4/MRdnG72JxWWd7QX4KGwYdzl7dyy7OgwFAecMvt5Wv+iOID0vfekjXdwxJ
         Jz467iU1YhKK8DY+f5fwvmks/GyU8Nkbe5y4SS5WnaATdFwYXmdEPnc+csxrfQ/KdbOU
         gtYKn8tl2tDWC7wTmVmIxOlY1hLSVuqKaGqSMSIhW9/BsbBalcuXeyg2d1r8wz3YlPDl
         Mf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600048; x=1798204848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        b=SYNYMzwB05OmD/ej4PviQuIJmMhGG/UTqZf501QsZjQ/zlSZVZH2h4vJ8aQbKpJQkz
         DJYniQLhQAKaKoVXRAb5wYF4+6607hy/mWsiUYBXvzxbBi3P8vblbqOwdEzOgiD7Rwy0
         8F/KoTHcJlMK23NjK5EqqFxe4IfpIjyJ0POjul3RSylEdZjmCZ96BxVeokCxOAPBFIKe
         9llDdCCy/9DxkZQV+txoqc2AFA0/rO4rnj5KRcFNcAUXXXd12lMuPeAaNzrgdt9nTRLP
         t2U06MQWxsLIoti6CDV4AUb7KmWikEferwWHGKZdWZe972eJLZdDaWybqONNzputcMpl
         kk+g==
X-Forwarded-Encrypted: i=1; AL+hErGBaLMmHbzW5FTXbV+PK63voMJvgBsiLnHcmh0P4lc5IzOQjY5dmbD1a7xNMpi8FGVosbBE99lK18C52HM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/7yCfjFjbgZOqXCpsZrFFVu8LcScgyPNkDZxy5pHUdKm+ha9y
	FLge3uxm665dK/rkOeQWwTdZuPpNlG7IZhNJTOn5cHKMutuqrQ4JsLUbh2h576FxeqOsH0FIqTB
	5q6mGst+89tOG1q6AFL2eCLOz5aL5YyNmEsCKxgQJ
X-Gm-Gg: AZFdTZfD2Jk9pRhdLCvVY9UrMzbOB0HP0DDt8zZzpW2LkJ8K621jUIwMvvV0MFH+FdA
	m9MBV9og48Dv0F23xmWEI4KxI+jc+0xXm8CSymZGY8VxT42ty0IAAv77+tMvQPSY67JUtU7+U3B
	X57VSXJ9j6SesJGwksst+9lUddoobdzvFV7xnkqGCYL0UyKs+B3wkBq8JHLlsWd1P/RxgHJ2Duf
	R9hD+MUb7AttMqO3qe61JAvJYj5dgRWPeQylhWkj4IcqoYiEKAegiHzXDA1u7QTLUdO497XDjJk
	4XErOezW/5JLrrsW/4JEraHz8pOlEE2MoIHwCl6CGjE6R0h091gKDzHw/XJaomdifKkcapRlUz2
	3RAK242tuUB+k3SoZ3XKI01wM1Vvx/7wurqcq5H97w82DvDBEdM8sJlFM2h9eMmymVEhRrYC5C/
	gWVTXWJ+8aeL7ofd9K862E58oU3ikgCFcxqeE=
X-Received: by 2002:a05:701a:6946:20b0:182:d0a8:d1a9 with SMTP id
 a92af1059eb24-1bac540780emr6455691c88.0.1797600047284; Fri, 18 Dec 2026
 05:20:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-5-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-5-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:20:10 +0100
X-Gm-Features: Aa3M54rftEQasDMzqRu33nv9MUjLs1G2R5adNVgnRwZMa8sHwdJCQZjnMVP-6X0
Message-ID: <CAG_fn=Wn0yLabTvEisYEiEYUUxN95jMA7F5oZjMeTUOnXwHw4g@mail.gmail.com>
Subject: Re: [PATCH v5 4/6] sched/core: Pause KCOV in __schedule()
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> kernel/sched/ is built without KCOV instrumentation, but it calls code
> that is instrumented with KCOV, such as sched_clock(), architecture
> CPU-capacity helpers and profile_hits().
>
> During preemption and schedule() calls, these callees can add
> nondeterministic scheduler coverage to current.
>
> With CONFIG_KCOV_SELFTEST added to x86_64 defconfig, the interrupt
> selftest fails under QEMU, detecting spurious coverage in
> arch_scale_cpu_capacity().
>
> Annotating each callee would spread exclusions across architectures.
> Pause across __schedule() instead, extending the scheduler exclusion to
> its callees.
>
> KCOV_PAUSED remains set while a task is switched out. The guard in its
> resumed __schedule() frame restores the prior state.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>
