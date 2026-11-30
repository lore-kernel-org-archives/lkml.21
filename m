Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082281;
	b=v4s4gq2zlcMGDcOFJg7M/WeQY3G8ZezJvrPlMHYxwgijcdJPbksSgdyMrGcR4JcuU4Vz
	 QHIzfo7k8Z/S2HBZ66+4gM/mTUnoG2NAomaMjeseKRGuEe7Te5XLueYfrDP8yXOZQY/zu
	 S6aPJKVCLzlN8L9f5ruVK362s1gwhbv7cSHoT1g9Gjn3u70T5tpvhSFjqRFrzYtPptk05
	 H0J0DyVTLd7Zp4fA3uoGsfpteQpH3JoCYFOTxGYh8DaCLekKMcbxrxhgdSjaBZf/3hxAj
	 9GD1cPyvLxaq0iSY3m3zWDXm+vrTrVhN2U+0a9R7TOMkKPzP1J1j31TtnOxcZFsVVpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
	b=MSRXwLaru8nwdgj36O4N03OpVkfA0y2hHM9558AOUL2BIoFA3bEivfRKIK+goVyH/z6B
	 rzAjp8s+85yjdyfCNp6gfODOaxKdugomYrsDWc1jJIq6o/1eb9sjQaqJdgzdarbTBvAne
	 nsiou67AngBKkHSebUEQLFkGddgWqH7fReh8T4QDU+49uQgtA5SVZhYZ+SaCRt0uNdg8y
	 54mS2Q819oHmiPF4RGKOQQWZcKvTHLvjek/8oCtxWuuwD7nZnpFxAYwhzeglZ+NUXBz73
	 JCJPm9eQbgZpQMRrkzD2JBxuN+CtoZfGiixTdKRYUwM6SAIQLsfzPYB4d2EThyFUeFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJ3M0gkq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58305606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58305606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJ3M0gkq
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so2719221cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796082280; cv=none;
        d=google.com; s=arc-20260327;
        b=NEu07K9RPfwZh+axC3nZmOlLDiJTHQJzVoCOWcevq1dZQwqsVen4wcA4VYnjkz8n6f
         IpTbH5QpO2jlIq4iHR5Nqm6QnVrgcfr7x3uqYqn76WesnSKJLkaNgT4BbXka9WBK3uP+
         YbYK3y5+2kSWAh6eYk6HCF/FdpnsPcjqoWhp4ibtne9DHeOfMENk7uxH6sIYvEZcDO6R
         b48s5uoe59GWHi3voeDx2ZMaZJRjSvC6TDgmmwyJiPsD2DAzx5q2mp90T4xXAO/iYume
         v11ODz+Ot3YIA4l5nyZ4x/er7SLRpkZgiK8+JXDDn+vOc2dFwg5AvyoXkUWsEfMydpHn
         hZjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        fh=xjbnJ4kiTNg6glvP4vGJIo2dP6FhoNZ0kFiaj1zJ7m0=;
        b=IYkYkMQhnoTl2LD+c+7rktYQd1nxZFFI00rQY6KlSCOoh0ZfSzB6TyClxjL1lImO42
         GL95+uuxmSpHjDDzNGrYStFBfrqsNfh9FLcFN+m/9NY/XUm19fQ6UXmdfkDP7aZrBlnW
         dP6+YT2oVxebFK9j5KI3Sf2lMwBwo5pbgYz6wMZ/FWRnqkwZkjeALE4cHN6gmAxAAhwU
         HqotMHODQRAX2w36V3pBXoZBD+nznOwdUeG5omuTIPak/1vsYJJzSidmREzyO+lg+c7H
         5ijYqhySQAvGiYVE29flybHJ+gRSDhLDpJbRn1Leaxk/E8uDsZE9f40L5IJTYyx7TZTz
         K7Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796082280; x=1796687080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        b=QJ3M0gkqCjVEbZcKACMaxQtWHEEBOA/3Qttl74jaHYfMr24khVeAyI8xpwRYABj0TX
         hba9GAz6n8GS+FxgMwNLosO8BT2sHfHnZn/o4518tyQ6s3hgVXCPG+SJJcSQAitPBv5S
         vJBoGi7FVhb0NiJxKBntmkkk7WgeXK7nxjZETAZSQ/W1fmL0oT15r6wR6Bvon/o9NF9M
         Z/dUucCrh15KgDOkL8/XUZ2N+wWopa9MhXR8De1rcqvwMGbN9xIR9kj33SDDaerLtV1J
         UHulPdEFs2LMe3n3tYYQKMq0cUml8epn7mnq7YbSjJak8RZ52n+beoLRnpE7z0ZwU82S
         RwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082280; x=1796687080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        b=S24yVorqywVaoN04tN9ixWOpP50LEtaAzKuPtb+Da/1dIV8Y5qingQOf8MPBxo8ViG
         hRlaHjii2JgvCk6ZkVwM6iB3afSi8hEkjpBYkP/RMdSeR4W/NK/FuMmgGJoACDQCYDXi
         VUMUgiSUqtj03Wb3X2nVq6WqmYcuDFwpB5UIQF73QMqreSbDbc5t+pOdlF0xRdOScW4e
         bfICqaSKh8vWhA6AKSx1xmxFNRCR4NMpcC+pZhVGSE9OzawLGVcfpR6ffRr2X4cgHdR0
         rV1QvAuY2B1dFbVxM/+pfhlhAAggLzs0WXUmo/27Zbi719hbn5TcrRfhtQQoOwLBT+k/
         ObzQ==
X-Forwarded-Encrypted: i=1; AL+hErG4B1TsSViPaV1KTQFrEvQTn04hxFVQVG7hIomDQA80GCgm8DLqz4SICBX2XQANX2Cz+PLZJ2KVqZqOh1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z81JmQuVFDGYRtnSEGPQRewp7fFzlbydlzKrmyTzPHErqOOKMzV
	NE4TZsxlLu2yXRJWWd+y7IHXOcDrcyXYGZWF5PwMR+JZvoCh6jTbcMUNQeCHKw3qCl8Jx2x76QR
	9umXpDR92fwYm2l4lkznf7wYzGnckukul+M113s67
X-Gm-Gg: AZFdTZfEgx1HnuOVqNHTc3nvWeF+tWlPoR3Te7XaHr2+2JMJz1ljiqqVe+4ApU4qAuI
	MUpaBYaPUXOjdT4Co5dEeydSxoWyMj9wO9pQEjEzJjCyr0cILtIzrD9HkU4Zy2ssCR1Wlbnr1Xd
	PXC2ASfYo1fbbGM9WazRzFQCqj5/2tj30Wp3vwh2l6rP/Jy1EVFLZydnTkRtLutw4/tMNDWi+k7
	HuL6FxtuHSG/makrBAzD358dDghES55kpnRIcZuSol47do5nwVg8Hba0OHSfqu5gbP2qknbu0e+
	mQpKvc16IGQJbjLb0m2hbySHVMwxiIW+ThgnJJJxlH1bkG86nfnaVA0+NbpyQlKuuMPER3H9cwU
	OiR4Cj3igy1+FTmG2UdzIjI+nTdAgrPqsNL0v0Gu3kuxbhE+mfVWB/UDBd8J+eykH1esy2VB1tq
	qFABUzDggpJX2k
X-Received: by 2002:a05:622a:1e86:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55d88127bafmr168786401cf.4.1796082279645; Mon, 30 Nov 2026
 15:44:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006-dynamic-succinct-woodpecker-a36c7f-mkl@pengutronix.de>
 <2f6094ff-f585-4b8b-8c25-20c11d1bfc7d@app.fastmail.com> <CAP-5=fVt81pYz_EXj+QNG+hFGomb-xcpm-6=ZNzNm+c2sbP6UA@mail.gmail.com>
 <b2a50293-d6f7-41eb-854c-c43bc9874ffa@app.fastmail.com> <CAP-5=fW25k8uOeamGRhwbFUUZ8D0D1n5YK-NFF7_2JMJcGOsiw@mail.gmail.com>
 <20261019-rapid-loutish-porpoise-ac4efb-mkl@pengutronix.de>
 <20261117-refreshing-convivial-chupacabra-60bcc1-mkl@pengutronix.de>
 <CAP-5=fWKo4QwAc2Ozp4ScvDdF4eKj_J3Ba06Sd2af=TwyHJO4A@mail.gmail.com>
 <20261117-spry-slug-of-completion-0e6548-mkl@pengutronix.de>
 <CAP-5=fUKf7631fhmRLjVJXgKG1mm79vC5xSE3ZHm0XZMXo4=4g@mail.gmail.com> <20261117-slick-limpet-of-sympathy-854a75-mkl@pengutronix.de>
In-Reply-To: <20261117-slick-limpet-of-sympathy-854a75-mkl@pengutronix.de>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 15:44:28 -0800
X-Gm-Features: Aa3M54qPKjYeuuBWWZL_PCJ3yzcMRSoq6U6mLoTqhdRIfqzttWS5NJFMcCNtbeM
Message-ID: <CAP-5=fWTbxf--_o5gnZmujcf0CuysFXej6d3xRtB3H0wsFTQ_w@mail.gmail.com>
Subject: Re: [Regression] [PATCH v5 2/4] vdso: Switch get/put unaligned from
 packed struct to memcpy
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Arnd Bergmann <arnd@arndb.de>, Thomas Gleixner <tglx@linutronix.de>, 
	Stefan Kerkmann <s.kerkmann@pengutronix.de>, 
	"James E . J . Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Andy Lutomirski <luto@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Arnaldo Carvalho de Melo <acme@redhat.com>, linux-parisc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christophe Leroy <christophe.leroy@csgroup.eu>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 2:26=E2=80=AFPM Marc Kleine-Budde <mkl@pengutronix.=
de> wrote:
>
> On 17.11.2026 14:15:06, Ian Rogers wrote:
> > On Tue, Nov 17, 2026 at 12:27=E2=80=AFPM Marc Kleine-Budde <mkl@pengutr=
onix.de> wrote:
> > >
> > > On 17.11.2026 09:46:55, Ian Rogers wrote:
> > > > > There was discussion and I learned a lot about the nitty gritty d=
etails
> > > > > of compilers, optimization and UB. But the problem is still in th=
e
> > > > > mainline tree. What can we do about it? Is reverting an option?
> > > >
> > > > I see the config option was picked up here:
> > > > https://lore.kernel.org/lkml/179423891136.2093942.13129678709622655=
290.tip-bot2@tip-bot2/
> > >
> > > Doh! Thanks for the pointer.
> >
> > No worries, sorry for the regression. Have bugs been filed against GCC
> > and LLVM regarding this?
>
> Not from our side.

Hi Marc,

I looked into this further and filed a bug with GCC tracking the missed
optimization on targets with -mno-unaligned-access:

  https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D129182

On ARMv5TE (and other strict-alignment architectures), GCC spills scalars t=
o
the stack and generates out-of-line 'bl memcpy' library calls when taking
the address of local variables in put_unaligned(), whereas the packed struc=
t
approach lowers inline to ldrb/strb and register shifts.

Regarding LLVM / Clang: it turns out Clang already optimizes this properly.
On '--target=3Darmv5te-linux-gnueabi -mno-unaligned-access', Clang successf=
ully
folds constant-size scalar __builtin_memcpy() calls into inline byte access=
es
with zero stack spills and no libcalls, so no bug was needed there. The
I/O regression appears to have been strictly an issue with GCC's lowering.

Thanks,
Ian

> Marc
>
> --
> Pengutronix e.K.                 | Marc Kleine-Budde          |
> Embedded Linux                   | https://www.pengutronix.de |
> Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
> Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |
