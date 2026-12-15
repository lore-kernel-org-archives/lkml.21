Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323707;
	b=PPHqxdGFgtUdsQJFwX9esHH2XU3VjJO8T0w96z6S8UYpS8TRuddpOV9JKmKvXeu5J6/p
	 U8E/R9rPzkP3I5ahwWAmhGb+NynJg4qPWwfcp7Dw6HuuGlLozO645dt1DfHax0NTuc+yl
	 LgpqJepdPwunZS+1vuF5LnF/jNiTnDyIvfp6mNvqTzVuhBYEVbSflNGlFHGfJOUuUrWo/
	 ayDSG1MpEaEl/NwQ6ZwiFbdT3TL6HUtjaVgzwVI9mDolIsolT+5+cJ+goP6C6QTbWvlMQ
	 UkRz7udWKd+HX+AB7uOpcxn9V6zC4rn1lkvEidZzqYm3ETdjEDzUtuBCbAAQifU7CDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
	b=K8NUSaf20c8/3ZGNKrfA2fshL3/1o/NIUKjryynqKfVHp5jfN4LaFAqFsRzZZUbAm2ms
	 UP5BY66bhghcEIOeJT3Xutz6n5Rc3rtL55DU5sMzh64KVnLaKxzjC0pQVs7PWeXKMrvi/
	 JrdcK/vIIzoV4Ul9ajBkZSGkHrQgEYjwI0Vw/OmFYcBE2H/TNATVyqAegvpBzyjXXgEYh
	 hRuKIFyNi4wyQXpAWMEJqNmQ+dYe/cCNErVm0bRfuG56Ys0MTWu4FlE8dKxtnapXPgMeY
	 PoC6RXf5kBi1ldEO49cEPaBCzVaCk4EutIZlH61xc4OGYUcIsDncPri7hcth/w63w/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtcqDVTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA8C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtcqDVTi
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4c685c751so4266457b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:35:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323706; cv=none;
        d=google.com; s=arc-20260327;
        b=mSr3lZNMf9mSHK+8BAARvdNnMBE6MJZfAoMZDotasIl4YEaTwVo9iXwzQijDanATwr
         mSOj7L0rrV7A4Ug3PncfPhTRY+nNhvGdbnYZv0+NtHvgOm5pDqNQJOGvp7dgJ3Xd+ag5
         E77lcJlYbZnaFVzVf384mqH2gz0EcnMFSkpCWY5Cb3MMK3MpwNG/TMsv4tIl4FDrF2Qn
         LaS97KI7xoyZoTjgaef+8RjVFB71MGhp2oGtG3f5Ufpl4Id+U0v8iChy6Vv+oMQF/I3/
         GvFUl4CnfL1jpSz05ytRE7YoVFvT1AOoKHDrQ0Ggt99+zHfdqRUd7tRBTMh+2QYJSMbt
         OFnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        fh=y+A2qAfFl9w1+eLK/6PclKLPUmFyrgtxAv1d0Eh6rNs=;
        b=AckKBEt5pnlD79rjoGG7yDQsVPfQ/WfWWLX3DWHLkV0czNdnZeTiCw4hBf9u2hky/2
         f9V9PzqZvUdV4A3yU+lTCe3wWDujmYBxLTTtPdPfyBwkj4AdkNXGRkNcd4AKADH5Odqc
         OIa9cydavNaG7SoMantAcsU7F0jDkg32l5j5YAf+CJ2Mh6RZSwmnqs06XlKeG597f9wP
         ZvaDXnPhMm8lNcspnYiygsWxSCVtTuBM6fTEKufxeyAR/Lne87egMgcGMA9pnZqOSi2R
         fzf3m2yVRCqgCRfxWmuNEjnwKNHsCmgZ0NjVK2AtZmm2E+w2VlPyMDb1gf6TsfyTRn6l
         SVKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323706; x=1797928506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        b=XtcqDVTi3JHS0ztcCwsSOOiJpWSPHvi5jVioTzkT7MvpSH9k24IZT3a7TrNkxQVJl5
         ShMN+mpHduYKNZZhDFOiGL6VdhaIb16Zx63WsQwGIqisInk00C92qbDHXw/ipDkDzIwU
         E19Zj5LIBLNrW04nrkbA9wEF7s86F4EcvXyk/fnqxzl1x11lo4qmA86va9NNFk20viLj
         WvZTwFxMS2jbsZrEykUlq2vqPPSQhidMutnHzPdbxWPS+Nj/8gGwNtiWPMqdWSkQ34/T
         N8Zl4UIT9LXHcJ9bXnyj0NhAYrxY7OwPRuqB4Hb4DQXancGB1IkWU4WYjjHByrUrFPxd
         y2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323706; x=1797928506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQ9PuOMmUob1h0c+8Y/TWdck3KHyBQPgo2X2dkOE5jo=;
        b=dDdmW1y3p/LgZl1MEyGUJjEcBI5SahxSoF7yadVX03FbLG7GGjCZ8TnbInk9YXwt7N
         2Aa6eCo8r7Ahww29ySrpemFtEwcro8HUoFO4YaLDaNHGSfOrhiZj66eX0wifQiSxI7dx
         QMEQvZefNWyT68UXJeGhXfXwhW2s4ix6yhGj+RfCbDI1/jgBW5NqbC0eQF3ICBzJpsK6
         +JsIHgpFa0FVau0pEGPMwHuSjWEv7TT/Y46kPAlEVE8Kfvz4wnZ186U9SNedLInx5nyh
         NnXItiEZyayrkfGtgQ2wcVV4jgZgD0yV1CVyyu4tM4SVrV/ZcpVpCS/nV+HgeQlPjVjB
         SHZQ==
X-Forwarded-Encrypted: i=1; AL+hErEiBxcAN8n6XsztW0g4O5tdK8fi3UuKS6REN2Jc/Pe2fXa1jp+UhuB+azsWXnIn1tm8NZs+/lMJodVbs3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKs58TKnycGz6ULz72jX6t4fA93qgscSgRh0JUE65F/y+pUjnX
	AUiknMi7ykfDd4PqrBj1K6TJxxj2qYUgxlTxxScJAckFuZU4hogmqegGfMn5tMqlLAHc3cnUmpH
	90PFNrD+r+YycKMI5k5jM2Z13dSxLvTA=
X-Gm-Gg: AZFdTZc5k4n1jlrywiow70e2Nr37CtX+Z3WXawiu1BSwVOIGYpF8MiY6YqGtwvO6Sag
	FP55MoKbtbOpHMhtf9FGVL4YcZWxI/fArPX8KvQp2Sj4iNOuWc4w771ygRRsihfxiIFv7/BRE4k
	z22gEdIodTDcNnJDJkcP+sOizm9Wikqgr2RW5lUtkl0sP3eUjzK/jmMpefaaHQWbuIIbb44ZCqk
	3tcPFheRbMqKBdT/DwOhIlaANR7sw0re1kipKl5VyMUgh+1COkgcbuIuStt1er7ch4j1wxQ9xFg
	tCxQVxoVhUk+Ncm84Aq4Pjq5Y1ifI35G0VXantODs4qSiggqrFHUc3lCfZCSvhT4hYYvhZMAy8W
	mByOHfoMNZ/+/F5QQarB/B2Yzzg8tA/yTlP6UocU7KmgaCxApwadKo65poQ==
X-Received: by 2002:a05:690c:dc7:b0:8b3:47ec:b20a with SMTP id
 00721157ae682-8b77767425emr43038427b3.43.1797323706510; Tue, 15 Dec 2026
 00:35:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com>
 <axPJa1vWTn0MDFPd@google.com> <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
 <axkBxY4hKwrm6-TQ@google.com> <CAL57YxYsV+23Fw6vOZ+XXWv34z0c_pgqwGO4x4KD5V41Ma6KPQ@mail.gmail.com>
 <ax8pu90R-gKlIFhX@google.com>
In-Reply-To: <ax8pu90R-gKlIFhX@google.com>
From: Tabby <nyanpasu256@gmail.com>
Date: Tue, 15 Dec 2026 00:34:54 -0800
X-Gm-Features: Aa3M54rehtYx_-XQeo6xtFfy8tLhKIaWNeD-FbktTe8Ow7cUuqnKTG68A-2tSyE
Message-ID: <CAL57Yxb=qgbNEGP=okBdcPa90eRu5aTeafzYvPQcZLXxV63EDQ@mail.gmail.com>
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf report/script`?
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:26=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
> > I just tried `samply import` and Firefox Profiler, took a closer look
> > at the "Call Tree" tab instead of "Stack Chart", and found that Samply
> > resolves not only symbols, but *filenames* (eg.
> > `/usr/src/debug/ncurses/ncurses/ncurses/../ncurses/./base/lib_getch.c`,
> > including the rather messy path operators). I'm not sure how it
> > achieves this.
>
> You can use `perf script -F +srcline`.

It seems to error out when not using `--call-graph dwarf`:

    Display of source line number requested but sample IP is not
    selected. Hence, no address to lookup the source line number.

In DWARF mode it *works* but Firefox Profiler doesn't properly parse
filenames in the script .txt file. Oh well.

> I think we can try the retaddr - 1 for inlining.  Can you please test
> the below patch on top of the perf-tools-next?
>
> Thanks,
> Namhyung

It appears to fix the specific case of htop's false stack frames, but
does not fix [unknown]. I do not know if it's generally correct. Also
is `retaddr - 1` actually correct in cases of, say, {multi-byte
function call instructions, fake stack frames below main with return
address eg. exit+0, where exit-1 isn't the right function}? (Perhaps
multi-byte call instruction tearing is acceptable if you just aim to
be within *range* of a function, not at a legal instruction.)

Not sure how Samply and friends unwind the stack in this case.
