Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597769;
	b=sPr4LWGpWLsSfLmM9y2+GXJqofQHEq/s74vHU6eueLlqvK8mpnZOqfTJOMIkzPEyVUGL
	 4EGSZKLyft6HXNXAk1Auy+P7/fgI15an7eyg61fT7xSMSUi2rtXq9JqTYR+6z3w72Y6Ky
	 vAqpKvTB7cJxGwU5WhN0lfMeRzpdIz+bsPJqzGiylhtMj7nfgU8KTGDE3WcQO9i7v/t7c
	 7VHxGBYn1R3A+Ln06ZkN8zLLomX4UFasqwTBJ7RMHqbIpWVWNTLEZbhpZ7Fknv8hNmgIK
	 egcO6lgr5yuvLAjkXBGhRhVJMR7NHTutrVsGffTq3FtNmBnHxe+UeRjyZq9Ts4ZtQOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
	b=qv1DocEMsDaeHvEXc5Cf1RxAN/dVeSpm9bgaW4l5Bb3NDTAce1YbpQYQw6xk0JZ7aOiA
	 Lw0zWhXPy+ff+TEkARk49BydUYlG5daq5Ux+2c0+aOabInLbT0/zpwgmwFr/LMhsWLf1p
	 Lh1VrVxZzvkwAPMvVw7Q6DPcRubiV8zKMz9BP9l9z2hobp/lf14YXAFWH/9Ynomk1cTpr
	 AcHiuEtYTBrL2iRRQTdZSKidc0Ziuvh9VN7y4ynKlzFmZnhvcsW0N3nPnTj2QafUXqYWk
	 9NVl0muN3Bpd5xum2k+CgYjRNmzEHrqW13DbVdtcVDQASRIVJ3F5p4yMqYefLBA/feQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVXmG0XL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A62606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A62606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVXmG0XL
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so2337939c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:42:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797597767; cv=none;
        d=google.com; s=arc-20260327;
        b=I6BpvLqQxRfq/4N4zQWxRzUsxHGuIdriJlnTXTGcr92LTxSxFNsMLsvyrQjtsR4SBc
         UIAFWAghJuRB4yN/egOw72Y3l7MbUGRjXvP4bIKtAPY1zJNRZZHLRtj/7BmM7qxR4CIh
         To0gq9c2a1WO2Rk/jN3/ujyOWQfXTwlA6XkJARN588V1AUIj2fIyq/Z1hHJyZ+Q4ozxc
         jtv/F+Jcp6Ro3iHUu6PDgqYGpW+5HvhmEEdrCorK6NEOVn5asmBi5t0wphVIO4uf8c5c
         lMZNueb8w1M0w0xwfsCgntSbyvs1a76ZtsegQeGa5wbnLBVg6yp46j9S7bKhHAArqQoU
         FQjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        fh=DeBof+LyHBKeT953TmVr+iJphhZfh0wEXf7JySRUucY=;
        b=Wv/JQRG3gqIf7QjPqbC4EwuLSRnFmPl3+wRri2XRa7YWViFtNpsQfarML97aI5daQo
         m4HNVnxGKjvWRlkKhIECa+5C7zbsZ6KauvuoOPoOE+RyJwc0Xnim6sGLxIsKtlbjDfLk
         vcQ++MoSDGo8wMjLct73OqPlqvZSCbJxJbRh67/6mKysom4c2s9oVR6xwHeKfatvRH1C
         AlYN2SWJBqQVG63gY/PXV+kCNm5/pjj16IhBPkQbkgDr21lNJDuxS6QDAODxcfQHspFi
         udYAgpJm4wAczbXrLHtL3oCJuGUl0Wac8ZuUp/wDxLBk+MYuLRGy3scmEigJGpmJPiVW
         yBig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797597767; x=1798202567; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        b=gVXmG0XLDAR9p310gMU6Vutf5u/kDmrPjT0YSpcXSV9hHRXVTASUdGdjqb5NF1nZ4S
         GCYjpjanB1vaUIP2GBQF8WFkts9Nw9pKNxYhfpsFLKN3JpPx5rePmk3u7ZkPbqENUSUk
         TZVMXW/QS/DeX8wurijyfceutqPoD3PjTc4kSt2wCDgxgtHUT5zxlpVq5c46zyUj585F
         ckUfIURRoGmVLSEeAm6/fAqr2A1ykApIFyD74/dZ9a93+6OpXqMyTZQF9/YVSBcnPoCj
         gEMeoyApKV/O4v5KMIIU7hZAwy0fpPlEMnmdTNPLnweZ+QK8Da56K8hA85A+1PWNzIP+
         Wpvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597767; x=1798202567;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        b=sMgpo2ssCLG/Igxg4xg9SsM6jJJpatUXW7DEcdPKlVX476GF89RiokG1oSaqUBtGsY
         xCe6RUaXCuUibBuMPhbqDwZ617VL17GkzInh1Wqbqyi7kuXJe+hGZzWQ6eCJyQasmMVP
         vbwiTwAJntMHcVn3YEFXxdFElaLSR73dbc3zGddzvlcEWceP7U99q9z/gv9LAkEm4vdR
         kcf1Ii/+sTdLHOGK52pXLK+3ijNh0M+lwY/Fh02PuAwXHk+yEy1fxqtFfuDXdZPnYkQy
         esNK4GYnEZwuKiKf8x8CKw3GHb8sS7LW8P19iMjA3GgH+lRML7TK7W58cLf09ulOgJk1
         GpdA==
X-Forwarded-Encrypted: i=1; AL+hErFylXOZtlL/afXVbULRWb8ibY3Ol0l5oiJvPKNawJrN6mlmP+CATijK6w7HldhGZ463tKHqMZo2kpK70vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+2kGVKM+SU6HLvp+aPcwgPxe8VV9P2J1rUTYXRSYNBJvdRHJZ
	31XVSw5Bh4oF1gzCgWSKl83f43B1fsL48U4/hvfsyo9KwhHTvvwRK3p61OV+Qt5+gkcuOAL42mx
	fxcdKKqLYULUu3DAgdb4upc//voDE1APIPc6JpQCf
X-Gm-Gg: AZFdTZfaatTFtFp1MNE1uFxqzgQT7vtXGpe2CpOIB8+1KputwMhavlQJnaJDoikSisP
	ar1WSRoGswEEOsCIPyFojmBQB+j7HYquUG8mz0ZRinGlIbBgfQovN8qXdWW84IzhzGUohA/UIel
	9pd53QJ+TWgXu//gQ72cFzrEGYIyd0dKWmGwy1G3Y/D08Wp7MyQiV6+5EblGTT8a4YmTPf/F8Cn
	haXHeDf80RJezel7P5Q2AJxtpPQ6eCGgclg2SDz2pWKTbAt11BZA9oyuOluUpnmB3nMZNQEd0F8
	ksl/YMt0kjt4ZImuYZdc1VZB27WoCM661o2pJTgesNeVIBtGyDUITx2uq1cjGEO8oXPNrUGyFlL
	IdS2WQwdz0tCGRNsea8eCI3vR0pO6AJXXqUFu7rf4t8mQkH3pP6h68UMOV630PNyySpJIzE8kxj
	8xSvaJ078SGRIf
X-Received: by 2002:a05:701b:464e:20b0:1b7:fa6e:d8e8 with SMTP id
 a92af1059eb24-1bbfdb93218mr4932073c88.0.1797597766422; Fri, 18 Dec 2026
 04:42:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-3-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-3-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 13:42:09 +0100
X-Gm-Features: Aa3M54reyE9AWC0CPZytytgCIevTiSD2yohhK5ubvdOHojhL5uHxdQ1MJNaglbg
Message-ID: <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>
Subject: Re: [PATCH v5 2/6] kcov: Add a kcov_pause guard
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

>
> With CONFIG_KCOV=y, restoring a previously clear flag still writes
> kcov_mode even when task coverage is disabled; nested guards also take
> that path in this case.
>
> The helpers are __always_inline. Guard users must be built without KCOV
> instrumentation because inlining does not remove the caller's own coverage
> callbacks.
>
> Suggested-by: Alexander Potapenko <glider@google.com>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Looks good as it is, but see below if you end up resending v6.

Reviewed-by: Alexander Potapenko <glider@google.com>


> -#define kcov_finish_switch(t)                  \
> -do {                                           \
> -       (t)->kcov_mode &= ~KCOV_IN_CTXSW;       \
> -} while (0)
> +static __always_inline void
> +__kcov_restore_flag(struct task_struct *t, unsigned int flag,
> +                   unsigned int prev_flag)
> +{
> +       if (!prev_flag) {
> +               barrier();
> +               WRITE_ONCE(t->kcov_mode, READ_ONCE(t->kcov_mode) & ~flag);
> +       }
> +}
> +

This will write kcov_mode even if coverage is disabled (because
disabled tasks will also have prev_flag=0).
If we have __kcov_set_flag() return a bool indicating whether this
scope actually set the bit, we can avoid the extra writes.

__kcov_restore_flag() will then only need to clear the flag (dropping
the prev_flag parameter), so we can rename it to __kcov_clear_flag(
(and optionally check mode & flag inside for kcov_finish_switch()).

What do you think?
