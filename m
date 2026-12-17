Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521701;
	b=ASv2eu7gSTyM1Sum+EFgbpeKUY8dcPpqRapjowE5UV/xEu75cxiG3dOj6eDJBq559EIG
	 1c/YtNuWXdlct5T7IV+5TDLTPql+QxUWWB0QHkJiXgppLUnMHFXVhdncHTesM+ZM1VrDw
	 0u6/9zgUedgwE5u+INZfU/R8MRGLgth/V9ZB2K+HDVkZ9TPbfMlRnvzBGxYN9gqiT5iOq
	 nhcUCA8asQh1iOCzFHga7KPvf00TBPGfEBu04eGjMaLZRhKr8K310n6NPLyXJ1EJPnXly
	 Y2DbghXDzcGrjyquFWMbIznYhAgYllgtWOGpFXxMFLhEHuKBYppIAaIIS1X5Aaon7Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
	b=xly/MQZASOTnIA5xLzWv3KxWaGxzwE1Fp3UKdRMRtxVb7SwJsHWQ3yPtp5w8cJVOz7lP
	 Kd1wylZNdetYo3AvhKdQKpN2sqNdWSJ1ytzgQS6nzZXCDGdB0K/eObgzSMkdReh08qH/Q
	 fWXQFr+02UHFSmHJvqud5c581cEX5I4AZ/4+UkQQgs2e/d2KqSfzJ6A6s6l4xKoSi3PEn
	 ix9UPn6xpMS8gEZPngQPbAgbSorr9NJ/KYIBpAuPnsR354sqntXqoEqtVT9DmV8pfvhHZ
	 5yKQgJ73NcwoJF/AV6ba2Aj+WaeitlM6+af/ZzIIi6DM+PbZuoHQzTfKkCwYNAi05vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDP6s5gU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C22606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C22606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDP6s5gU
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b6202bd026so510689c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521700; cv=none;
        d=google.com; s=arc-20260327;
        b=B79TvEHvixxNNrDgDk/4Cs26jtn/CvuAszyDPU8g2lYBoMr2QfyGP7/9QYeKPnfqWE
         08SqCQFx5Ta5CEK/+1ZEHe1bfkiNePbACnIo3WMI+MJc3nqIF50QzhIN5dpYldUk0hpR
         hUMP5kwcAOglHJWvgybQfYLSqRWw/hz0z7ciOZb924QRu5kmUcp1zMxS86KF8MoB3K35
         q4xZNUSXX7d0awy+m1pJC/cPHuFvrPGpSebuXlejhRR/Q6zELvnwBWwPs7P3ILLnOAeP
         rNwVNv3SyF9qWmyA1QvUoOHZ/tNO9nBSJ/WajrBv+Kf41e4ZDsr5YUtbSH6EaipZM8wC
         dWWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        fh=q6P88Iovm9t8nXfCwq6Bwwd+CpQTmIMDiCj77DllA80=;
        b=bm5A4x0yL/z87u6PXVqnPu7I9EqEfsD3LvRcog0Lft77fX8sgL6Z/sKbKJBEdyLrX+
         lapYHOQ1n0HYdFKcKnMb0yp+IQj+MjwZUuWyWqcUqS4fRjmBKjgOBNiSAs+Le6k6/p1t
         x/WAM/B52TWfrl3iTq6l1Wuh+U1nlFJ6CZdEH4RbkQKUvlT32ao9WnxWvm1hBwjLSeKt
         8Lc+u8KD2ueNSGtdT5XmI4SAuwglDX57z9Hs76USEQFIH0C1HyUqZ2mi0hCnihELXEhd
         dUCt9+S/+/tsn2i4AaUBsxjxohiCbrJomGlq5yaQNpMmh52quNHyq3lcxh/ru07rkUla
         WT8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521700; x=1798126500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=CDP6s5gUGXcH9CNADfrjSKaNwlJRyrtfEM7PswelvhR7TZ6HYiAR6MLRUzozCEQMpc
         eC52kqafo29Q1w51fHj7Hqu3VxRhNwx59xAvblGlgAwHdUsFqiTTsp6GbZhwfuuW/K2a
         gc5BOCerbfxoCDlXkWCj6L0zMI5ZWLY/rJH/UA8nIToH4yJd2NVFzfZpF6v+DSjrZJqp
         qBzseDlZDh25vVesPJGonaVJHOegqR0kShuQq3cA8EhIkKoNZmv9nRg8Y/1pXxicL7R7
         hLZLLYIbXi24u1sGnuj7Aal/T7Vk8HnMuBzAQCluO8+/I9fheoxppqgNl7MoCCw0IMtL
         0Lfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521700; x=1798126500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=u60//1um18YiT2Q/ApneDC1WGF3D8Ld8td1QsX+/3EeJf5V42WMtd6ErGmQweWMC5x
         CXfxY244lWiQo5gm+6QRcEb9nk5+SZSKo3BQ7vNlIyS4NtPMDqX6gT5BobvBVELrOgVe
         02IVg0AzKXLRBaJbTfSVzoMPvs9Cwl9VIzA+EjNwLDbrNTbdj5uOY0orCs/EcEbUgAC4
         BBJpOx1qN4GmgFTLRuU6LF9KqJ+xrLF2HC/hMk1XJKJf5xYbUPUFnnueCywnH7OALwrO
         sVjE0n9k8m6QdEckYE57+E0Nse4aDV8a5Yhd2tEWXcGIUg1/vqyJkW+Iv7G4O7gAsfw4
         FQrA==
X-Forwarded-Encrypted: i=1; AL+hErE6z1Jn8RGc5DZrRvpUXLOfrww4xWcfsy0GQefmjVHDIdEUXl+R5t/wHcKuXFpLvK9+8hR1KdzOs9sc+B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPVhKQxfJuJnkq4R/qzr6m9YA77penPzkaaf9iSFue7xuM1JMw
	Mkr6Cie0eMunEodNomXPZFBr3tOOM9pYzfuhlRAcob7wnDoK//b/cxefP546POhPod2y8TRRv1D
	9MM9We7pVUpFtk5B5BmKX8v48m4ZmGTE=
X-Gm-Gg: AZFdTZfZNZfAQI02ZYScVZP5XjYMh7kt6GQYivt4XELJYOnTTvlOLDUHdf7NWu6h5NL
	YMZ/QDc0PScFFtJM/itPXK6kaAr721FYIhlUWk4hziv0LVBPfRfOIwkQgD4v55iJbcMzQo00GPc
	ZDq3o28CGOZ/+UV+kvTRWSuiDZhzv4ltB4O+YW9Jj8SdUHZZ6vPaD3EgKqmVmgiA3kGJ17OBlFE
	S8OPWzSn/tJbglA6vyGZwU8CYcDx2Qvf89RXNXlPkJycDuB2gide2znBKSqqUCtG/TZQwEM1wCG
	fRYtiKv4fOATblAD/oIhDUzCH2HkfgfjZAxTo871QmjoCFcPEzagTW/2G2HaL/tpeUkAyKxGHzT
	Ho64b5ul6QnPmh47pgs8kzQU6JVhP2ZLPkND9r1Deit9oUGIeFCS9i1g79fN/QCb6Wr0pnC0gir
	C76Pb5GC/+fxqgklomLCpjStM1E+Kub+4LD5tqXA/0isRzPXFcbPnYp3l0oJQen3DznOmEwp0=
X-Received: by 2002:a05:701b:4518:10b0:1b2:6d4d:9d8a with SMTP id
 a92af1059eb24-1bacae93399mr3490074c88.2.1797521700012; Thu, 17 Dec 2026
 07:35:00 -0800 (PST)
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
 <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
In-Reply-To: <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Thu, 17 Dec 2026 16:34:47 +0100
X-Gm-Features: Aa3M54rg06Jkswx75vnZ9Xt6Cf2ZzY-c3ULOwkqjpCpkJQ0jy3F9_xRIGbNoOLc
Message-ID: <CAGudoHHpO9N9UyX54sZq0B7qdreOLLm08kwHdPgonBU8x+f8zw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>, Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:27=E2=80=AFPM Bradley Morgan <bradley.morgan@linu=
x.dev> wrote:
>
> On 16 December 2026 14:48:41 GMT, Mateusz Guzik <mjguzik@gmail.com> wrote=
:
> >On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> >> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> >> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote=
:
> >> > >So yes, I do think io_uring is the right interface for this, and yo=
ur
> >> > >refactoring is certainly useful for the last few io_uring
> >optimizations.
> >> > >Not strictly needed, but they do get us further.
> >>
> >> I don't think it has to be one or the other. Multishot waitid makes a
> >> lot of sense for anything that already runs a ring.
> >>
> >> So I'm fine with having both. Both can easily sit on top of the same
> >> code and report the same thing. IOW, the claim/finish split goes in on=
ce
> >> and the system call and multishot waitid are just two ways to get at i=
t.
> >> That's how sys_waitid() and IORING_OP_WAITID work today.
> >>
> >> > Thank you, so so so sooo much for trying my series and deciding
> >io_uring
> >> > should be the home, I have one short question tho, what about rusage=
?
> >Have
> >> > you tested/accounted for that? Since it seems you've got a better
> >rig(s)
> >> > then me :)
> >>
> >> waitid_batch() always collects rusage for every child and there's no w=
ay
> >> to turn it off. Rusage needs to be opt-in in both.
> >>
> >> For the system call it can just follow the model where the array size =
is
> >> determined by userspace and we have a reasonable cap in the kernel.
> >
> >I don't know if there are real programs where this helps and I'm not
> >going to argue otherwise.
> >
> >I'm going to argue that the first order of business is removal of read
> >locking in the waitpid path and whatever further work should build on
> >top of it. Note this would also help the new machinery. Worst case,
> >whatever new code must make sure to not get in the way of removing said
> >lock acquire.
> >
> >Everyone's favourite workload of building stuff does have the following
> >characteristic: first call to waitid & co after fork finds there is
> >nothing to reap. If the call is blocking, the wakeup finds someone to
> >reap. This can happen on all CPUs in parallel leading to quite a bit of
> >contention on tasklist_lock when paired with fork and exit paths.
> >
> >The first iteration which typically does not find eligible processes
> >justifies taking tasklist_lock for reading. Even then, actual reaping
> >requires a write lock.
> >
> >While the fact that the lock is global puts a ceiling in scalability,
> >the read -> write usage pattern exacerbates the problem.
> >
> >I have not seriously looked into this in the Linux kernel and it may be
> >there is nasty stuff making it complicated.
> >
> >However, chances are decent this is solvable with a per-process (not
> >task!) sequence counter updated on every reaping, reparenting and
> >whatnot in lists the caller would look at. The fast path should be able
> >to reliably walk the list and "consider" all threads without resorting
> >to taking the tasklist_lock at all as long as the counter did not
> >change.
> >
> >This is my $0,03. I am not signing up to doing any work here.
> >
>
> I dont think this series gets in the way of that tho. Claim
> and finish are split out, so a sequence counter fast path
> would replace how claim finds children, finish stays as is.
> Batch also takes the read lock once per call instead of once
> per child, so it cuts acquisitions today rather than adding
> new ones.
>
> The empty first call still takes it, same as waitid today.
> If the counter idea works that path gets fixed for both.
>
> Is your objection to the syscall itself, or just that the
> locking work should come first?
>

I explicitly said getting rid of read locking is of known real-world
benefit and should be done first. While I question whether the
proposed mechanism is all that useful, I was not protesting it.
