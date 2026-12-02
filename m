Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217176;
	b=M9TzdEse19FCoE1aIkKx79U7s9IRH01mbHFp+Pv4E6dGA6M4rKa0Obirerdd9v4yZsJY
	 /ExqUujGqO8BRYQcGOK8uBC32Qv5HwENlOPxNZKfKllg45RVY5Mt9WUl+Kz1EoBbhA4sS
	 /GwF4L2BiDyH1WlCe2NH84LdPkQ6ZYEes+ncV7kFvIAaGGaqP7t9vAAUblSuU1PmM7RsE
	 OhmUTC8Kn6gVoFCAZPZjgHnp1Gcnr762mXLB78T4KNnyormvUri6s+SRwWK+fzXFWdXgI
	 hpdg7Fn6PkugXonhZf7WRYaXNeJG/xGg+Mu2QNTaWERHw7J9m3wibHXVcXO+2qIrA3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
	b=ubLyOCZOFS4wb1vsXWexRAjsDVj8EHlnwK7RV8gXSGIlLjBaHlxIjrV3FsPfo2z8aZgi
	 TfZHBt9t/jiTUb1PlMN5P2YEWAL9lxz1fjPy3Vs0P87AKfK6pBclBvrjRvW5yNOwaJSXd
	 pfnEcdIM98c1DrmUQB72C/Y8ReYT8xELNDO94c8psxmJ+40q/S0+0crEIb2wuWJ0g4J7o
	 hh8bj8O15GTYWbk3foL448VHKxN3DWgY24CRoppCEbtM7fF/UiagljmXaskkE51vxH4HC
	 j/0J4pT5fIsTs9QLfHBFuaVXV/mEPs93alc5xmpH3k3QdHCWxUJZMdZD0qNRiJtZ/QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Je8fFDTV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B634F606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B634F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Je8fFDTV
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5c0d8a835so39714587b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796217175; cv=none;
        d=google.com; s=arc-20260327;
        b=PehCr+MwJ64v++SZA9sM8t91waHGm8SC+MqdPTdSc5XE01Ypzbemaj7VKeNwLiREWN
         go5VMqrKAzt2TlWXAOOgHG4PXUqtaPrrtgla+KuHrT/Oj+Ukn4ID4i5x6IN1v4ysZVc4
         mf7rqMjEXfRIF9oTKg908wvfrbJaLgTIrNOSYaqu6uKWa3WpOZRmm+zTSCNrGSA5lytu
         K26UMxCBARAIibIckaSqnM/+qAi/qBFM6Q1xJPGqcSVF/K/j81ZgtkJVkMNAUWnHO0YN
         Qc3/LBPtyuWTXTffCngwjgGoIi8GMuZV+rKnVGlOlYCMBiaaVSvs93u7RleIu3bZ7zFK
         ttBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        fh=iYTEPXv8yHt8Fs9K0Sy9rZc6iEfzsmG+LAULX2dcvI4=;
        b=aoqzlrNwgKQfj759MyMc2cBb4e6gwGnbqRtvTS4sm1DlYhMSejw6pDjFnH4h0NEOio
         a7XhGZiXbsR8Cb7+F3RRj0VLvq6aVn9olqu2IpYi3ZpYEXUF3/KuixaH0Fhe4gVESzq9
         uJ9DyI+GobCiixzEC8q6vJd0Hj6YqdDkK234QMMdnKvqjU9igl5EaKsKrxxN0/l5gz0K
         pBCoD7qKGt8lpYc7lsc2PzT2Fcr6vfgxgOaONvABg3CuH8igX428kZH8MXinWo8Ngjac
         IqqJiFLvrD3K4AyFBC3Tu+L70062E6vD+E8hoJusZF2I5DYA2DpOYPyKMvUF6Z1Fc1sF
         tgHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217175; x=1796821975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        b=Je8fFDTVaQ4zVRmzeP7O3jgXs1sZ3Cuj8kyo3b4cRHzNZABjiVGkfEbk85Y0jwvJFR
         2Dhj1ODdHoDFTYlTHYXpXbyrdYxLEc5N46l4DAqSs4g20n22pSdSW7rTqOTmUdSYoHAq
         9zUbqt3Dnn9ywkQwY6uiWVtagF4shp3DDA4nrv/pzYRF2vbfwdGxR1xsOIim4O5/K31J
         6p6RRKLOp8SR6jUvD9mILFWoiCAIBQbovpHXwyR2K+O4R4FLDuez6i4hwVxmLelSHuh8
         6d48Z0LTE5do/2QFEbgu67xQBK5rVX5DSEItz+v/O1aGWP/yGS06Wea1K7HSjsJ6ePqo
         r5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217175; x=1796821975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        b=a2picGYyn0OVp31iA3GD+iScquhv14nfCP6jRxUObYJZ0aBboKki+KXwFUdqn1TTNO
         um8glH+HCmJj/+ahIZTxRWQ3x5k6ho40vCFw8bxCDbZx+DA4Og+Y0Bs8jHxyZD9EWLJn
         2AnhlhuByZL8hL0Nwli3iLUWtL4SfRuzGmCK2Na1Y56m8AHXuLv5EWv0OTp+hLf/LLMb
         l3fZEleqCinDHEsn7V2o8Ia9MVprJLtnPatdOBpAj82l2rT0Qv9rQQS2Zi+CcUqWB02C
         MivUvUNH/xvjZG9aRCVPJkIVKuNAi3AWSCLLr0SOF1rQNO/OjDwublPg2ziTbVDtYArr
         Y8tg==
X-Forwarded-Encrypted: i=1; AL+hErFIJCPTA8rxFE5xiRW49nOSz27MtMolV/saO4xrD3MVBGV942l7V/BzOCH9/Ds/St3Z1UkXADQv+q17GCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ad4tCdEUCAUIk6ukuBE35tWBz4vLcIoKhwvAZJK1ohB0IoYaK
	FhiEzB1advRusif1b9UOojvbsLIzuicc8/5j/q2ws1AGiPeKaVaS8dAkwNKDmNsqqCsrzYa26GE
	Gq+Hj/kZWCg1cmiDvlbAvs4LSW8JmjvE=
X-Gm-Gg: AZFdTZf+es+aUFVMkUP3W3gT/IYpzDgctyU9gMgB1mXgOTeFmk8HramOi2luwjqUBJJ
	9yc0psYnrw6U+vbNmTmG+DtD2JkXh49h435IbwugpUwbEoXPrknqRjp0x5MNwThypavrwPeB3Ud
	VaBk7jhCs2upYCN7S6saa/rO1Q7LMqf5a2Sn46oGgq2SnqTzSWvJHEWBcKOfvDJGo8Epx2Px/Mw
	9b6rp5Lwxg9nrRX7bYlyNH+CP52E+x5f/D/0vJBM+jMmGEqlxhpLj39cAcUKJ1ClA0dT8UE7Y7R
	eY0Vre8EhGhZQlmjORk83zyWju6XYVhcgUiwT6ChqlS7i5ZRCrNYD7cv3Guq83xBaNDZj9kMEd1
	Vj7pmNKCNQmw9sGB90ZblkC6fPinaRsEMAr+mL9KvtCg28VH+KAMiETWk2cSQg0Jr/vO0mrnp3E
	DclSXyVxRivJwXFNZ+FiTljSWs+T++1Krpl/vcvDBGcHrazlFjTLCY4HkvnYBphPUdvC9L
X-Received: by 2002:a05:690c:e246:10b0:8b4:f24d:b6f1 with SMTP id
 00721157ae682-8b52043cdf7mr137152267b3.16.1796217174733; Wed, 02 Dec 2026
 05:12:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128124922.3900189-1-hanguidong02@gmail.com> <a576ab33-c2c6-4cf8-b5ad-fd99b2b9abff@bytedance.com>
In-Reply-To: <a576ab33-c2c6-4cf8-b5ad-fd99b2b9abff@bytedance.com>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Wed, 2 Dec 2026 21:12:41 +0800
X-Gm-Features: Aa3M54ojw2IY37vMdKL7bZ0vcWxTrZk2-WhNA3Vu9QycKbtWeuLyTa6O7SehrIA
Message-ID: <CALbr=LaOMuba+oQ6W7A93VBJB+wSaV7knhL2Axvgi-ao9n6QJw@mail.gmail.com>
Subject: Re: [PATCH] objpool: fix missing acquire when reading slot->last
To: "wuqiang.matt" <wuqiang.matt@bytedance.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:28=E2=80=AFPM wuqiang.matt <wuqiang.matt@bytedance=
.com> wrote:
>
> Indeed, 'obj =3D READ_ONCE()' could be re-ordered before the if-branch. A=
nd
> smp_load_acquire() can make sure the correct order.
>
> Has this issue been reproduced on real hardware? If you don=E2=80=99t min=
d sharing,
> what CPU/architecture is it?

Yes, I reproduced it on ARM64 (Apple M5 Pro via QEMU HVF with -cpu
host, running Ubuntu 26.04.1 LTS, kernel 7.0.0-43-generic).

Using a 2-CPU ping-pong test module (2 pre-allocated objects cycled
between CPU 0 push and CPU 1 pop, checking whether the popped pointer
matches the expected object for each round), the unpatched code
returned a stale object (2/5 runs failed within 200M iterations, 3/3
within 1B). With smp_load_acquire(), 1x200M + 2x1B runs all passed.

Thanks.

>
> Masami, please help review and include this patch into your patch set if
> it's appropriate to you. Thanks.
>
> Reviewed-by: Matt Wu <wuqiang.matt@bytedance.com>
>
> On 2026/11/28 20:49, Gui-Dong Han wrote:
> > __objpool_try_add_slot() writes slot->entries[idx] and publishes it wit=
h
> > smp_store_release(&slot->last, tail + 1). __objpool_try_get_slot()
> > checks slot->last with plain READ_ONCE() before loading
> > slot->entries[idx].
> >
> > Because idx is derived from head rather than slot->last, there is no
> > address dependency to order the entry load after the slot->last checks.
> > On weakly ordered architectures, the entry load can be reordered after
> > smp_load_acquire(&slot->head) but before the slot->last checks, reading
> > a stale entry from the previous ring cycle:
> >
> >    // Initially: head =3D=3D last =3D=3D k, entries[idx] holds old_obj
> >
> >    CPU 0                         CPU 1
> >    -----                         -----
> >    // __objpool_try_add_slot()   // __objpool_try_get_slot()
> >                                  head =3D smp_load_acquire(&slot->head)=
;
> >                                  // reordered before slot->last checks:
> >                                  obj =3D READ_ONCE(slot->entries[idx]);
> >                                    // reads old_obj
> >    WRITE_ONCE(slot->entries[idx], new_obj);
> >    smp_store_release(&slot->last, k + 1);
> >                                  while (head !=3D READ_ONCE(slot->last)=
)
> >                                    // sees k + 1
> >                                  if (READ_ONCE(slot->last) - head - 1
> >                                      >=3D pool->nr_objs)
> >                                    // sees k + 1
> >                                  try_cmpxchg_release(&slot->head,
> >                                                      &head, k + 1);
> >                                  return obj;
> >
> > CPU 1 then returns old_obj while new_obj is lost.
> >
> > Use smp_load_acquire(&slot->last) in the range check to pair with
> > smp_store_release(&slot->last, ...). The initial loop condition can
> > remain READ_ONCE().
> >
> > Fixes: b4edb8d2d464 ("lib: objpool added: ring-array based lockless MPM=
C")
> > Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
> > ---
> >   include/linux/objpool.h | 3 ++-
> >   1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/include/linux/objpool.h b/include/linux/objpool.h
> > index b713a1fe7521..8350302d6e15 100644
> > --- a/include/linux/objpool.h
> > +++ b/include/linux/objpool.h
> > @@ -144,7 +144,8 @@ static inline void *__objpool_try_get_slot(struct o=
bjpool_head *pool, int cpu)
> >                * that is equivalent to 'last - head - 1 < nr_objs' as
> >                * 'last' and 'head' are both unsigned int32
> >                */
> > -             if (READ_ONCE(slot->last) - head - 1 >=3D pool->nr_objs) =
{
> > +             /* pair with smp_store_release() in __objpool_try_add_slo=
t() */
> > +             if (smp_load_acquire(&slot->last) - head - 1 >=3D pool->n=
r_objs) {
> >                       head =3D READ_ONCE(slot->head);
> >                       continue;
> >               }
> >
> > base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
