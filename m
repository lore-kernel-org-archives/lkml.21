Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599614;
	b=kZ0hzPx3VLGGXcj8qMKmKIumflbj0O13XFze3hlj4D3inbgNP84oWcdZkMzwnHkNtupb
	 4aHFJ1bhymceYigLHEL6pMTmm65FesrRkt6jrMJ5kOMfEmvRyDQAbJi/ei4Vo5hJvtKxU
	 zjS679wO2Lc1ZnL2PBx/UUjVOYyGZ2BB6/u8OmHbRccd3IjQLpOtA29CkM4ll4/ZYDNss
	 MUeK5ZO5+DFPL1wOJvv5IBhDCJxsUhrrh9XK+h5ab8H6J/qeMF2muA7Qc5OnUUGRETADN
	 KTqsVuc7U5MI5Da9Aq14BkFrWMGRtRdNaXLYRQwdVGmThj3ol85rDMWnVUHZ2TbTXtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
	b=Dr/s383n/sY4jpFbwsBfV868laKGGXBe3vll0x6Im/ifEUF/1J4QGQoWXdZa8GoNzU3Y
	 AdF1+kyNHsI/AW3dQGmZruxNhlTPoez0uRbZ4r4yQFCWkkLP/Ls90cWYWNhtZjfTLe/Tt
	 rHOTQehQFoM2FIVR1Ni7cg/qoCTpiNge0PUWXMxn4DQ7LYgrN0A9pRLtVbXDyx2RqL/Gc
	 zZkuboMtDAkLZT5HbjO2N4LfNsT0VTbnyuh48AnuYFZ0+vrWDAwSYnk8w15olDnWZP/ed
	 0bIOmhHCO7SGfQqQ2E4FRNeUjGEkOUA9hsUnpIswuwi0orXXNqmcVzXQzDCWTnnBzqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wrec7V8b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D90606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D90606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wrec7V8b
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so4644516c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797599613; cv=none;
        d=google.com; s=arc-20260327;
        b=iXcEuwPYUnkHMcLmrlrhO14BoTFDIojWylxVmV0CBSEpX75aImVdpcMSAhzCTbvYnS
         kizyWg1VWoN3ieKCRue2DO1u3XTyuNVh+vCnzRulQfDUMMCOEIUwBXWmc4F5T95qsr8W
         fR7T6pqL9EGuEOUvJiuSCAA3TkOye4UAiF23CvaR4ej2yR+qSH/gQvYcz49bbqvbyL+s
         Z62YvJ4q9CakI5fRjw5eyqCdZQe5ueKXAAzr7mxUyJrDw59Xy257eiJM0z5zxxhxMemW
         Px1upwI+3aILAIB/C9C7sPIoRMB7lSOcSsdX0BZfPcjMru0SyPP6CeHxAvWM/xqnlpCX
         HT0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        fh=aCWtRCgZrRsnhQR4e6u4GS05pgU+vPg52pB+CMDhQJI=;
        b=WtfRgO5S+amQiMwYip87PoQtyFN0fP/GJAFKpr9ESYX8O7WodG9pXK17PMVTZFKwx6
         uF0oKv+qZZ8i/kv++UPPlNeR04hCuajR5j53IOZjBgBzqs8s0DhJsIolMqA/ZZR06159
         rkuUMxMtNNTqjnM18xAxXrGuFZoImlAhjGbkRJY+6BwQ0Xbh7FvApjrJiXjDeJVLrzNO
         DJHmiv+EpTL+qfUOmwmxGZRAmAqArBjO3rO0t3WG3WP4IDY+6DLBtlJtnoR0Ev1j8rT5
         aUqBUNg06ShdvanRj1dl5b4un4UyXU9+4sQ2bEFF2Uo5TprODKZkyAt+GTIKGsF5G4tm
         GlJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797599613; x=1798204413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        b=Wrec7V8b/xNresKpl9intJabAFoBBLzUVJYxgsBglV9LBZDCrQeq5al/Yahp8Y9XLV
         dEQrfoTPjbjbRWRnOJfJQa/3bA+jkgK87pldaEZujwwY0haZWA3WwWIpfDNbnHwRnZm/
         lq3N3rOR8auEcsaA6a/5e0UgvxMr2e6crgORljpMcoiVc3+q+Qw/uCNHZbHfSDUXJV0o
         PcM3lyqwI1rY6HuZ1hcHIvy+lVrehkGJx1wWx/SuEu5LTwDXVP0zX6YvPSQ72Qdxkdu4
         D4no1jg8/mfyhERs5EHzgLE2pBHH4ztXnSZULMV88AmfbmN/RTQTqIVytyim3l4HBbSo
         YqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599613; x=1798204413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        b=BqqABJC9I4CFAzwmqmJthMD5ivbAmPj75UNZXXaPRp147idss59n3V5nwS18IG0TYZ
         djiJokX7E1htJfnadr1dl+HPQH/+VSwRBwWJNFbta6Jl3aZXqL5nixbZH0rAM3Bc+vmI
         vo/1MObz9BOhWaK0mzXZft/XL3yT7JEzk8Mbwc+JJ5AfQII0+xYSNJGfaQK9l7I4rZUZ
         wkSELp8+YG9Dlun1bUfb1gG6BLVQL2R6f4VzQz833OAU+F4ywY7ngi18TeaqGFBoOf1a
         Z1seS8fiZwn7ryLDDOmJFowWuNgdWJG+WWP78SYZY63Wwg2jzPSQuKz5pDlG97ETMg4k
         Kxow==
X-Forwarded-Encrypted: i=1; AL+hErGDfmhi9K/GzqkwES3q2WQGWnOECkAz7Kc6S27eXPlEd3GohIdqxjvTwurYr5RvZfl+6r3FvOwWpILzvfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUxyuR9IvLQukoHUi2DC1u0XunT7mUFNJRZxW49rAiyPcu2M6c
	WajZ+eiaXMMNyYykj+TkG67ze3X8EoP6jOmDFfNy7ypLGCsjV8xUG+n2TRintOlUS/NnuxdLh7v
	SIOx9c7xRjV7Hhl8WAbJtgiqSt7anJBc9RS4hCTf6
X-Gm-Gg: AZFdTZdbxdjxwOU77IrkroUoLZ5yUAXnkJIkPxsZDMTxPHXxfH8jwQzPFT/8HqEAkpm
	0fr51Irm3844LvtpLH1x6wjRdSqudB7NQv2RejyXEijrsBJhU7XsMTdNjoPGLK/u7Ktn5gWwrYs
	dDlxHyBzSjeHrkf2BVbkUFBEI8gb5mPhKS0NzDTR0itASys/SQ4TULOqq8ww13Bx1I9qQ4WiOxx
	TouSk1TrS7v/tuRnBfTBkYzNR7D3NrzA0ZY58X4vkrNJqfLCXmnS4dyb7tuRxJ93sn7Gu/dEgYt
	bV3Xgx1/dYTa2whhh6aG+pCko/UXJQWzH2Se+7gaERZF7kU9u9OlDzH5/gob7O28ugufWdDAfzg
	d9F5xD9kONfpeFMbSf+OrV/OO8mnIDiwI9Q+nt8bBoQGrMlEOfPLJcf2UCibChfc00iln/zwvWa
	CrL+WfYMHORgrJ
X-Received: by 2002:a05:701b:418f:20b0:1b5:c1c7:6a41 with SMTP id
 a92af1059eb24-1bc0b674213mr5547638c88.23.1797599606803; Fri, 18 Dec 2026
 05:13:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-4-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-4-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:12:49 +0100
X-Gm-Features: Aa3M54qWPAlu1XItab6ZK51nQlJqU1MqvO89_XErG5TiLsZ2YipgDebU0wFbqWk
Message-ID: <CAG_fn=XMLzt3nFKpBNTspwqQhSDPsSsdsTs2vhAVYotyBq5Mrw@mail.gmail.com>
Subject: Re: [PATCH v5 3/6] hrtimer: Pause KCOV during deferred rearm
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
> Deferred hrtimer rearm can run after HARDIRQ_OFFSET is dropped. in_task()
> is then true, so KCOV attributes the instrumented timer-reprogramming
> subtree to current.
>
> With CONFIG_KCOV_SELFTEST added to x86_64 defconfig, the interrupt
> selftest fails under QEMU, detecting spurious coverage in
> __hrtimer_rearm_deferred(). The same happens on s390, RISC-V and LoongArc=
h,
> which also enable HRTIMER_REARM_DEFERRED.
>
> Excluding the involved files instead would cost their coverage on real
> task-context paths, e.g. the hrtimer and timekeeping syscalls.
>
> Pause KCOV with kcov_pause_scope() in an __always_inline wrapper around
> __hrtimer_rearm_deferred(), and map the wrapper directly to
> __hrtimer_rearm_deferred() when CONFIG_KCOV=3Dn. Use it at all call sites=
,
> including hrtick_schedule_exit(). Callers that may run with KCOV enabled
> for current are built without KCOV instrumentation or marked noinstr.
> HAVE_NOINSTR_HACK covers pre-GCC-12 x86. The other affected architectures
> restrict KCOV to GCC 12 or Clang through ARCH_WANTS_NO_INSTR. This avoids
> relying on __no_sanitize_coverage, which is empty before GCC 12. Tested
> with GCC 8.1 and 15 on x86_64.
>
> A later patch also pauses __schedule(); keeping hrtick_schedule_exit()
> guarded here makes the deferred-rearm fix independent of that scheduler
> change.
>
> Fixes: 15dd3a948855 ("hrtimer: Push reprogramming timers into the interru=
pt return path")
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Looks good from the KCOV side.

Reviewed-by: Alexander Potapenko <glider@google.com>
