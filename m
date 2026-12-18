Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602287;
	b=CpTHIqXgJmqMgv1AU6dV7w0eOSnUmJEWCPPirRe2IXmChLUJdUUsczQMj/cktZPdomuo
	 FAfNp195WIzWmTx4ft4US7xVxIl/jzaAaTOU6QOXilq7cmIbVypa3u0q/i4GQYVH2gYRg
	 vqdG5rr+g05h7UFmZxAbMtuqwU7PlE9cV5nwvJ20V4LLfWVqOjzJEpu4IUUbvSe0XjFuk
	 r2zXZWYO0uDE1mRjV0gaygI6vqqQG61rRlP6GgriyWN65hqqnfkTihKfjmxuQm9xtPegC
	 C2UhyiLsIp7mwS5djfBkBqWtVoBkO7z+AInLDbAwpl4cexu3dvyN6UmdXPdP1OhQpqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
	b=D6xbv+J/2t6dBBZ9GuArrajPXGRZlDljgaqM+9YIjp3X23nfXPgR/yarvka31yxW51zY
	 Oj4avMd8NvM2Gdgo0oXwsk4xcbmPYyZT5mT/KRMNR5pvx/XlOvVVamNddLHPhm3CnZlNZ
	 5F2Tieh9yRHp4VcreCRS5bdiDEW4Wt5yC+6A7DYXWYpj1ZQAchZFtJj1RwBSicXvV+s1S
	 9/Nc+wdb49B4hlw0enaiIFAnK91Y0ZYtx0tFom9Y7qYlGGqclJIXM9VrexAhuyOt5LdwI
	 6q/B984psUD8yWJN+GxXJDuJzdk9vP6JHNXrs4tQOjbZTpFNYtd5DpO+Ja6+iZy5eOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a8++pHN9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABBE606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a8++pHN9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so4880388eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602286; cv=none;
        d=google.com; s=arc-20260327;
        b=kJItlmnf1S/k6UMtAvCeMKKVW6AgiE4cXYMwVBFX4WeCoZH8bgS9iykWMsnfC/iiDU
         z2l2iMm4luU/JQaY+OufuvPd+KSNJbEcSPbv4WD2wWPpY2aI1QJ9+1X3l+9pF9fKNNDc
         OVVdtE1MhJI+IFT9qybH2MTds4hRS2e8/edvb+kFnOi2WpyapatorBUXqHpN8I5z4znO
         StH8ag/VjIhHWUCgNnWjOkm3v0cc2M5zCCxMHdafOe0NAcKLiD+Ccta1uMUNHpBd7V7d
         FdxtSaIZHlrnao+xVi8wIK+ghYIPdWFfR5bzTrZ3+zhFCJTdO+liObz5tz3/V9xNNvGM
         TXuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        fh=DsVqFyFxW9iGyGJ0Gh/J7yjm2YsGHP3apQ+5xS4taIA=;
        b=MWWXAOlpEeAjq+LKjPis86lGH221/gO0MRBPUV6gJTFVBwLR06u0NXaKZ9LT6aoa9g
         JNMVqlwpUVZMa4rBxbuPJCJN18xWK/k+nlILBysz7WjFZE2hph+VJLRJmVIESV+M9XYX
         d8XxUuIfeQvROM09GBmdgANcJBwRlsVDL49WlZumrELvtpABuRKcumFuPzFfxk4yDQ1Q
         31OwNpqbaQAR6clN+LQoaoNFFqvCSLa9a+rwdDedZfQbVPeRXbBFPHnJbiFDeE1gD6da
         tm3FVDUHwXDwsUxbDchF9tF9Ac7L/8Ce7aUs3A2DRVvJ2rJVStEnTmCjI2CGu9DcOove
         HnJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797602286; x=1798207086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        b=a8++pHN9VgqDR6rhrmyAoa0os+za0q3xs2zIGCizTGtxrg+uwtGDhRQp9DufAoLr09
         3ke0B2jBcpnWI9w8QMjtznsN400z6cfi1X9RC0CXeRXHhSsw+vLvHoUlJX6878xu4Gl/
         TG8yUV84TQiQxsdZIf30RyIX9Y1RxnfqmKB4k+nySM+roOVhhscxrQ6x0GneXyHv4re5
         h09VnH531rKIwLoO5yf/26HS4ylVXlSZeblMJHgb/4w5MCZS6fMFt0XgCRtJxFN6kt8A
         tYZ6s3aSHKgMcGWXkb1WuGcdYEkJ25wfjNaL6KZm1Mh024ssrsASysawTFqNcsnUImdD
         6Vng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602286; x=1798207086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        b=r5egEyK1LfYpmidm3qQQOr+GTx++Vqr5/lNDKLkFhLuAftDyMi2KpvcAUeHi+O7xlE
         x/SuadHa8OluorxAkDz6zc9xv6SKb11RbSw9UGBB7uKNt+KXxqij5Sdl0oB5Ki+1heTW
         p3M1mOuf5NoxLrlHY3a03n4eR9a47ly8VYCscs58BqFyKMrpQGg6piWs3SVK5BeiSNxr
         2OXrTzfygTGh0CW78Qbvb8sM0N6id05An2lITnAe4x8D1oskCJDjkf87rsie3AMSJQ5Z
         XvIfRs3TrXcI6jMoEIwbwrcNy3HEFevOCfLmZe2Cd8dY9YwjTUfsd+WrmBuq2SgXnOUd
         TmaA==
X-Forwarded-Encrypted: i=1; AL+hErEN6GnX1occb9UOQUNWeBzPRQEva3LYjE/So7zNzhXDU5buYdMJrW/zMCWKNaMtvnB3BFGe8cXbzHbC6rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGip63HN6dswcf7fcfzto3cFEjf0T3T0cbeJ+A9ZCVVJFM1XINI
	eezK95FyZkmhH3tAlkLzul/V8kSvERQMR342f4VMuLbDFRqkg7UA9zd7rop7wJvh4tEtBKXDE6E
	Oooom1qPFr0DOEKMSinwSlIReGrVuSo9qrZiNkGUJ
X-Gm-Gg: AZFdTZcmlBM/NPuiFin5HQbFXFmaJOPiZlFudtyvUOFXD/3E0RVmiLhVL3FJib5n9Oe
	XclX11Q1uHETSDhBPkSELdjy7jLXVFmo0e7+ncy8Y3eATtL/kF3jGFv8pieKMnqWRpN3HYQLL0F
	2kuZ9f7ihXiZfxVkMeensZWFxUYTyjtHK8YjVfR8rRN8mmShGflDgzMGZmPhp1gbEudpGKSZ7bg
	ttQd9YlAW4OLPG6x0pKCJZYq1n9LQ4zOxnAFr4Wij0qFV95bxvQvZHzEGM/VeVyG40oipixjjqY
	mlJf7OrK6wzHPDh2U0q3JaXPQaPIf6ut55a+/9pZt768T+ZBMQmJIIase6qoteLVXbkDUSLOrO9
	ozNfZztKmqapvMaNb6lDTa+fbfCwxDj1RQabX6XNABGLCW+ht+iCsaEgb7cPWsUQzZIo+1+/WjY
	i5Y4pDam638pdZFA==
X-Received: by 2002:a05:7300:23cb:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38a7264e2bdmr7273106eec.30.1797602285241; Fri, 18 Dec 2026
 05:58:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-7-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-7-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:57:27 +0100
X-Gm-Features: Aa3M54qcPlXO2PIbu2Z3llPbD2gkQ6ROkvZX-IUnExGeAp5uO6dEDaRcOP1qaCE
Message-ID: <CAG_fn=W2MmM0f+nLxu4knsa_csqrG5ZV_PGTtvL_1zybtyNcbQ@mail.gmail.com>
Subject: Re: [PATCH v5 6/6] sched/core: Pause KCOV in wake_up_new_task()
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
> wake_up_new_task() is built without KCOV instrumentation, but CPU
> selection and enqueue call helpers instrumented with KCOV. During a
> KCOV-enabled fork, they can record scheduler, hrtimer and clockevent
> coverage into the parent.
>
> The paths depend on runqueue and CPU state, so coverage varies between
> identical forks. Pause KCOV for the whole function, extending the
> scheduler exclusion to new-task wakeups.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>

> ---
>  kernel/sched/core.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4bd0d5736ccf..a63bd78ce5d7 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -5019,6 +5019,9 @@ void wake_up_new_task(struct task_struct *p)
>         struct rq *rq;
>         int wake_flags =3D WF_FORK;

Note that there is a minor context conflict with the upstream code
here (no semantic change).

>
> +       /* Callees instrumented with KCOV would leak coverage into curren=
t. */
> +       kcov_pause_scope();
> +
