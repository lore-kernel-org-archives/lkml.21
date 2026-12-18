Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603732;
	b=cia17dlGwSZczT22IMIl0CP6WCYSex+P4WouOXCOzINwDwvubA2xOvSJp/YKo51mzZ+A
	 5MWKEo4sxfiKOoR/o/rR5pbM9LK5o45clwnzXdX6f7fWXFDnR0F8rMJyF6y924IkH+xiN
	 aetVhQ0HnqBTI2YgokHDDIYzlJPvW5UddEYsE8IgGnlKzP0gXto332/GqplN2xI8fRKS+
	 JDweN9EXKDGFgFtCxuhwAQI2gDmip1Ew06VnzcKFkcBD5cPMF5VKdTN0MAPhatSWjtzzP
	 5v28xEIhsALrdNV274t/96auprwh5rdY6WNuj7cBZ8683THTxHPFhUsB7G20H6YkYuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
	b=b7K69zRT0yDPIULTpaHRi1aLsWdJpcWrVdCGSzWxX6W0GSrbY+5tSOOHY0NCw+O8oaBG
	 zZd3snWhmUb4X6PWgZrA1ybiwuqX+zCypy4VZ3ont3AcqwcqmLLqU5DYjrqd4tY9SP6c6
	 NS0Jckv9sHCHi33cisMGcxOwiNX58MwvMv2AvKO8zrPv/jw91HqK4WcmNNSNHlzbvV1Av
	 nA2v3CkSnj+iVIefdGuQbVNTfTprOEKwLbrSRpTcs2H1XXP6a2FgpRVcOQgmfdwA8FJ65
	 CCF0nKaUIcN2Z9ULFFiURnTgtqkqmDrFmj0EkHCj0QYKpGdTLHrXb0vcnL5/CDmsapQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DABE606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DABE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso473354c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603731; cv=none;
        d=google.com; s=arc-20260327;
        b=IgeZBe1nX81mm7ETghKI+Pr0qixZ3HAbuRGj5jfodYwqEx7KL/nBMFYk/mGSJpkOVU
         feiEQ5et1VHyOUUlQOlSY5eoBVQZDq23wrqPLt3/N0GM155Z1jeOMxuNArAuA0nDaWRX
         8beioQ5+u0utecun04o+MAJ62TgWNKzsK+1qSauldZvR3KfCjOPCaiZKu+KCvDzwHENc
         hdc93kKcNW4/B/wAZZFB+0C2fCXAAJhdJXNB1prQa/yK1xPMHmswjfgBEnyAMJR0d+a/
         Lls7f/MfrJRdKBuOSKLXT8+uoo6sEjn8R0Dyf72XYQzYmxGVwhC1Qj0TclsnUbxdkGLR
         x8WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        fh=wyMpKAq7F8XMfKUQyQ+5Y0A5YeJQ/NDg3axud4u7Q04=;
        b=Szi1fZ/DB8ae2UmFD36Mzpo1Il5FMu3n3hYGhere0uWAiYrqaS+gJy8RnccHTdRZDV
         Mg13auRp/pYZ3jkDmS70543KsXWA7FjINcnM0/SsFjN/VoisVMGvdpeQFFmdCm16RneX
         uP/v/Ll7OHRAQY/9aP6U8Vm1HpulDRqVaEwzbu294cpRB/lfTYSXsQxlg/GLr0S3Lh2C
         E9ytkkN94/r3hJP8CEk//L7Y+6or9Z6xKjClJL6MWLI0Q9FO74QKEkYuUIwOo3Jh9OLb
         PbgfUuo0fuK7zlysmEMJWAFnqpZjYEoXpoymnfNZJL7sLc2yvBb9sdJfK+ilHp0WLxRp
         3+GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603731; x=1798208531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=sHw9DvOjgnE8kRWMyXGbSwUhe1Bzvp0Db5iHt5wE+CZM+ZaH9jifuRx5hpp0LUCDk4
         XIF4KI8gNsZ+Ny3Xhx+OKpML3HTnAbLw5wYfFRAG8DBvhe+dJaoCSFuT16fQkXhNbN0g
         C9f+qxvP8A64cIqeubvCZoAShDWLi/ccKX5P1JRF+Zucva4LrtQAjwmBPFFqfqZDs4Oq
         n2QVMf71TPEnAEqpI5ZiRnyU80hohUJV3aQrFRbEJq8L9kH5vOciL8zTeGWzBAfIpDIL
         LyDzb6gZUr1Nwa4GI4cq5PzMzfBP/VSlXhwNIJCBp3D59Frn4qrv6tO0+R4RPp+C0Ldb
         P9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603731; x=1798208531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=yaybwqreNZJyVEy0g3NqaZ0YLckop2nE9sgDMM114UJio595gMLf6UBKztaGaCyrMb
         IMipgjizihtHwCbZyQqFjZ/kFdS0nTdu2snEeWuR6MJzc9tSRvf67dvtmU+vIhfbKuf8
         jCKM+ehn2wZKiFeCv3980B/86x0jWLjcKpEx9FpnkUUMEQ/6RvKoYxiQzGyehCdvNNg/
         Gk7KGAvmpWbspWw2E71UJh9fFXaqQf99IHJLUBaBAbAVvPcrCAJMpELaxDDq7gxzjOi+
         AAp+dJTJpr50VJZ/87lj5eYumTaqb1L4KFDW6PXvxCv/rhJZwThXsCtOvdvepbZTEpDn
         7REw==
X-Forwarded-Encrypted: i=1; AL+hErGu3PEYz0bN2r2gdcRzNi8NXKn62QtfV4TiIo/sLjHxXsjkQSATfd+Cq/wucEkvS48xleuivoXQ7gXF/Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMSNIC6xdY1pZSZ9s0Crsj2ahDUe6SIkgpaRAdeE3u5UOrs8i+
	d/dLtumOOI1E9EigaFeMDdAwTIzTcT7oIKgFaTnUJnZUc90UNXuimL2Zz5MNf4IITugtnH+EID1
	SxA37PltTH9Dp9bNTEdhScR4KjjmkvL42BQ==
X-Gm-Gg: AZFdTZflkezppE01sducwlA2RkmHcVIUl7fwHqxCPbV/ywyrcQEYC5l20Ni9908b2gs
	4KtFGGWYEMetF5+lUp4VaBeiU6aCgqt/vihTqNjUry1eRMM1xUxUggwE+WMypOw+72MD6SpSgH+
	CxLQ2IQ/zCloN4oTwWz0q4BogOtdiiVdEb+sR5Pne/DgaOrVKK7MOQ1pOARUZK1mr11YPWir23L
	bLoiCY5Z5DCmEp12l6zs6zkiAAw9a/FrfpA2HSZ7HDxWYmDPWGUW5qa/QWR4WolRWCIxQ9xpOZb
	3vAb56bFkQJpYRcdoAQ3jxm3JzebReUHxxRQ5dn7mRY3ATEm7o7t9+yOsntT5dJbSh6ZmKZfi4y
	eeNM7jfG25sEkXFuaVsByTkjcW/psWdMDnhNK4Anp+EJ/y4Y2H9MsdXaAC+oGPONuVEMQy4dSxy
	OLWnUQI3M1fb/plurvzPS/kIT0nkHecXaNyna3XSRX+cFrIM8BNg==
X-Received: by 2002:a05:7023:c9db:20b0:1b6:f9b:bdf9 with SMTP id
 a92af1059eb24-1c0731d28bbmr20037c88.11.1797603730476; Fri, 18 Dec 2026
 06:22:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner> <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk> <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com> <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
In-Reply-To: <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 18 Dec 2026 15:21:58 +0100
X-Gm-Features: Aa3M54q4-XJorMw3JhlCNhZANNFk3zUz4QUtDtp5OS7uFZpya292q2CYhKEjlMM
Message-ID: <CAGudoHFsQgyw=_o8pgm7PgW9d7Gx-5S05LYyWZVZmPNdOm5gNQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:10=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/18/26 6:59 AM, Mateusz Guzik wrote:
> >>> Promising idea imho, I'll take a look at that.
> >>
> >> OK, so I did that, and ran some testing too. One interesting fallout i=
s
> >> that the mutex of the percpu allocator in mm_init() is the limiting
> >> factor for a plain fork(). That's kind of sad, honestly. Taking a look
> >> at that separately, not included in the below, just worked around it
> >> with vfork()/exec
> >>
> >
> > That's a known problem I ranted about at length. It has some
> > experimental solutions, but the work has stalled.
> >
> > See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=3DP=
p3V0Zq-EKGBs5A@mail.gmail.com/
> >
> > You can probably add this to get rid of the bottleneck for the
> > benchmark purposes.
>
> Didn't care too much about it, just worked around it with vfork()
> instead. Separate topic, and didn't want to nerd snipe myself on that
> front.
>
> >> Find the mix of patches here:
> >>
> >> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=
=3Dio_uring-waitid-ms
> >>
> >> A wait takes tasklist_lock for reading to look at its children. Each
> >> fork, exit and reap takes it for writing. With many CPUs, a workload
> >> that makes and reaps tasks spends most of its time on that one lock.
> >>
> >> This series has two parts. The first part removes tasklist_lock from
> >> the wait path. The second part lets io_uring reap many children at a
> >> time.
> >>
> >
> > The seqcount idea did not work out?
>
> It did, but it only helps to answer the "is there anything to report"
> side of it, reaping still needs the lock. Did try it and tested it,
> didn't gain anything on top for my testing. Hence I didn't include it in
> the series.
>
> If we want to reap without the tasklist_lock we'd need to exclude the
> write sections that do a basic EXIT_ZOMBIE check followed by an
> EXIT_DEAD store (eg reparent_leader(), __ptrace_detach(), the leader zap
> in release_task(), de_thread()) to avoid a  double release_task().
> That'd either be a cmpxcgh swap of all of those, or a lock. And the per
> process lock was a much smaller change.
>
> With that lock in place, the seqcount look on top of it benchmarkred the
> same here. In a 128 cpu vm, vfork+waitpid at 128 procs runs at 289k/sec
> on master, 379k with the series referenced above, and 378k with the
> seqcount added. With the per-process lock, it's entirely uncontended and
> hence there's nothing that the lockless path saves on top of that.
>

Oh, ok. you went further than I thought. I was merely eye-ing getting
rid of read locking in the scan thing and still needing the write lock
for reaping.

Not going to protest that. :)
