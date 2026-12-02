Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235286;
	b=PBEiXrPxDTkl+YdWJ7Zk38RXAfttyQT/gGdJ6hvL2U1a9j/BIjTbqTVNJcTk/a7/1XX6
	 h+FQNNgc1QWpPCKiZc+VFHThyJUmgummnaJ8Icg3Sq6C+TBkFGF+s4EGi1jv5CFeXidP5
	 07sdDZdRT0m9pNzsriJcsMvbRRdESchk9k+eF3s6TCQ8VlFx52NLcYAWnbqV6cniVth2h
	 9xPQSFBSY6qpBzqbuk0MyQkRYQyk7T3DHmdSoBpfEAtiBmeKIrGcaZsi8KbM7bwUbeMKl
	 lwAxZvyuGXlW+p+HcQgn+Hkg8n2u80u75TFK1TQ8q5XA5vSGmN2jDLuTurc/LyQoEug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=Lr7+5vZjZ4MOgZxGLm2ww83NXVx0v80BeUhdgxLqBPGMudw8/JS1KWIkJ8eI7N9aQgKn
	 HI6LOclRP8q3ijY4yw8zS0wv3lmOb2G+xhb1iKPhnM2n0Zt9bFsLGA4XXdRf0rzTMphZS
	 26YMjO649PeujkCUP+GLAdGTJjTC24nILfjEfcbHe8/OpDoPvIcMf/PUdAL5awrOzZNwQ
	 El7ykOaOMqKcX7vuHcSHdLRvN3jzkf4VAYq1PZO91iP1CeKPtHQd0kn0415ZxJXCUtHuL
	 wFStiZLr0PgZXFq9cuJbz68CAPeeWvyXIjj3/mCwZi6NzZrv/5FNf0c7PCheT23vpAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE93606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE93606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c515369b627so1533505866b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=Kz+Z8pC2twnPTjSfj2sMftIeW9ujB8uoPPEErMe2Io3wD+n1f0qb/XBroCSbX/x3HY
         mMJjtEg/9vNuBRv+hIKsfT6D3BtgWoxyYsy2ANEeJxF9KyGqVZ4BryiFW59vVvymKSiE
         PeUEf0//ek/X2WXJ5Ydpn02zKvcr39sewFIBKmgYzzpQ+N6Gz5TQQZwJ6PI22qPDu5EF
         +FWZaRG5IqQgMZFhU7LUEel5D3T8Aia6A382fdymFWVas7RczioeyZaYIB51/0q8LSmM
         NGrr1SFr1LPwLLsrYiazoX10igVb1SnyaL5d7YtK4nZjYlylztg2ahgQk/0dPrMi/k5Z
         PP4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=l2DzaVLZaejH5OeqlahzIatuhQepDGbcjX9sX1Y4tLo=;
        b=HY9liiEIZCJvkJElaYlV0PO9McFrB/Ffltb6cf8UJrQddhtTLcB9biOUYvid2vzAok
         PDUIbfGapz3z3QmlYJg5bGcPl6CKQ5KN7mvPyEyAW7kTZM/58tTotmQmScgQXrax7lrO
         YwlqSSFnev6wNSolJ5MlM7p5G0I/Oyt8lI5ouki3n5/GWhmro07docfSsftTQVxTcESC
         FU1UtdSqee3mkHJRT5f2goMnzAQ6wdldB+PVGLcVH9QfluH/Zcdvsy+SWMQQRNdiLuWg
         fmfTzbw+AyGK+GsMaMsWqm23kshfWBJV7wjN9PBMvOIhhbYlRtM2+eV3ZSzpxDcUxJFk
         vWgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=Yj8r0Ygk+kY+N1vETsabTYebJzO6zcjlgAEWftyCeebRSGA0B7i0wVQLITwjVaVlql
         a2ELUJhkG48zQGwwOeketleDiBLuzf02REJA+qs5ptVJwQAiSUPQgkPymhUINW/SHCsN
         yf2HTgAWVMZGVBHFeeTGjn/6YVRMcrXCE5fmdGGDdGuId4nD/iY0C6PeCfW4Mjyrh7hV
         itXNow7KNkegsnHuLUIxC8bfbWsG46oYzwqP3JqURGaHKTtmfsuSMHDfYT/YXIs/3SpD
         NPMdwydlU3mtozezJBoxdT8THHlk6ZfXycMj61gmOHShLWjGrj295YQ72dC78QM46hQL
         CdXA==
X-Forwarded-Encrypted: i=1; AL+hErHGyR6a6Yei7qquhlbGMYizXjlNlGcpY4nEKXVWjO///KLAr/aosaia8NHnSfVUBpoC7jNTNETmjnfXVws=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oiFDwxvLWUeTpNXcDBIRFzJBcE6uqiu4WOveQ/dIqodwlf+ra
	2rxx3j+kWLvIFKV0NLFNg7+heukKkSLki6NFudUjDhIrtJ3Cqnrun/Wxd2Jv58Tln8p/43Rb7lL
	hFKbAiNBF97FnRcdvotFxXfXMyzgDTKavoHcV0cVq
X-Gm-Gg: AZFdTZed2B3VaGeMY9XlyekitsmJZuswVOECyVUhHxXUciiC/vC1FRm4ZZ3fqx2F/dn
	HlNOO91EKIjhKRwYvoG2ERjQB9E3tiAzprgUt3PcNyVNm+1gy2HG3mjhSJFmPQSTPZjHpxiTbiM
	XTyctaZCKzsQAAhmHrqGc1g6Ve61CkynsjBCzvVMdMj4JFInvt8QUXFTQHoT+Ffyh2bSTGeXzZU
	+7YJPK+9u3iDiy76Qj8cQqpFKVu4yoSGtEmrbDY4IrL5s3bAhB6HTGvhv6HaGw3SwxrKjgHVFb5
	mWwcmRKOzBwhXEK/OJq3yQk0WfxBLTvpHdqH8uHIR1XBDwwxUEJrzAK0aVyMiJzDWPx0KY3uZwS
	YLK1/wvfUPnAGnP/NfHDvXOB9zdYrxieP0ZGSCeVM4kmPv9wOg8DiO81vY1XKsAMOEdAmGXq394
	4MYN/YcoQ+RPXRN+2n/4S++zjSQKCBpVXSh+0tNKQK2GFC7fKOQrxYga5B/N85DyD5Yvp0BtULy
	F3PfWlC
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
