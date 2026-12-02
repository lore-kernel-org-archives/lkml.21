Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=Lf1KRSHbH/DPQSm2KowFEVgvi9LfOCh+tdJudKRe2vx9ZFQsG2f0hjnzSZcPAKfmmtWQ
	 T8zM95QZmA3Q6zWmDQXnJekqcw/2C1arbBKyuPvjXsACRldW7d8kiOm1B0t30h7ZlNV9d
	 xKBas3/mli7VJS2c9TCSYoXh5XLBFI8y+i0cLsrGcOePEX0LWFKwzuvwafUq4mHzPEX5Y
	 fssg3VO0UbV+7WDOo3mW4YT1RRZGTLwiwP8bkyn1lVBqAPFeXEW7682/ISMJwiYOZ5Wyy
	 ECN8SUyFBV9xHF78L+wiuf4W3eP80G3l/ywI4Mf2qmHcKJ3MCHCufsuTWL68puL1wSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=wLs7i+ZmuEPFp44yO6a8wOu7GYqOpGT/hrDlMRGGxPsm/mlDy4DM78GBSZ2AVT7/3Y43
	 2S6nQQF26AC/fFNWScpwTNsflX1wdxsMkRmUhrcg6M3JvgaTTp2l7UA83EtrjjGNeAxhV
	 gDMa4HM7c5YLbz/R6tuSWLlTuy451gwAV9qBQQp0pzfmhFAtpEUFHabbLdqR2DvBO/SA4
	 PHdzPuqBoyPlPpHLiDxpn2jNs+iHzV4ewrUZTyJl/+VS4y5FDZj9xaKsoLrkdGJ52+SSR
	 N2Ke14L3gXjIyMX0o6D4+b61GK00MXL30BIP4LlVzME5mgrxfSMy/9Eb9tdQGJ4OlqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DE0606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DE0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51d158acc6so911416466b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=dj9gzIMgVF761+QQzHi9vbVHXvwlW10nSlsOoiPnK9x/59mSS8NI+Wy3TTc6vm4E/u
         GRDEbvpsSv5YJjQtlMyB7/1DrRzgPL3VZhxWFhajoyL0OH6tWhUL+SAlRZaHLKFTt0+/
         XYzt+ldct/T0Xo11dU6BGjqyIdgW+EPB1MOZf8pZjR25L5otM861lCe5YzuVp1yzV6pc
         QOJMhFws4rpREfqT6Her0gubhWG8YSuqdP5n5YdeE9U2RRf8zAsMCESQqh9mmw8/RtJj
         fX9dr4jR1vHfowYObnLgyLKpj+r98xSHsWDIeKn+uHE85B/iR0lxxfYqyDZ5HPkpVvX2
         au5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=KMO9olli+KckCG+CklyMlf+T1ae+CgmZDNRsFoJd2Nc=;
        b=pSzuK+T+9kPusFUXbONBSnJ2Q0SAMdfUC9QjHLVbD3IEPJuj0K104C46HlxxmKhDDs
         jcSTTnxF7qfvqOnWZBl4HhM8DjfRHdJT2MVrcc9SkalpaxN4Ific6xCyCzTmzKP8JhwX
         sJY+qaaaoWNKpr0+czbmxxSs7TbretTsHCV720bG9RDwq7qUET2xNrVmiywrL3s839+x
         pbcRwqhnjAuMiKJJ1tHloJTEUYy8Q7jiZuVNExCKhYUs6VC+jVuXrOBrcVhXl8sg/PF2
         g7SvVQiheKB89/JGKw9+NsyMOQWu8d3MZp4ByOxxFshxhbAt28b7eSB+uL4sqG0H57wR
         iiTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=WEpInt9hNH/5DPWHapsEFGg6qsI4BQxz17454KRcSf+SVli4RXJ0XvQdlZ0+zodzxZ
         zoriUHjXooiNyH4SIlnyfZO5htXVHNiyd9xZuLBBYts3ty8+lINN4yMNFOaOrwqozHk/
         /2QdFHR0RNXZlgC7FSjsk50N8hzyfmL3cy/BgvEAJBim1stWT5kF1v+3P+h20YEwATrp
         FfGKQawgMQMO+dXBDtyehYg4I7fTF7IxkT67mxCEYHPxgI51A/yrkIfK4O6Mk+c7pMOm
         yYso83ebaV8mXd8qZtATULwAS6E1iQO9wkKQto4hjdaxaBtYPZhTJaHv6LGrQAeT2boK
         RIsQ==
X-Forwarded-Encrypted: i=1; AL+hErFwvyN+4Nd1ru8gDy4ekbLk/T+M+L1+EyMvp0Svxpq9IGGAW6neq9bU4ZaWIZcrveEtnjuNliimZuRtBRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eePwBPu6K/mqzcja1oN/et42xdp99guCPdbnCkxv0VzgPS15V
	OxPPSBCidrK6ixHO0lo0evLlXyb5i7YVoDRRb8Istf4P2+5M23O6igzjckkUKnUMd+BCOYvTvje
	xOOZbvKyAZGiRZhbbART5j+cn2liL4Fa/GJc2AeQl
X-Gm-Gg: AZFdTZe8D2nzj+0PoigKAp1j25wOtxnMiv5ltvWLfr+9Wg5kY4lrjKqkDZdkV3fhDWZ
	KNMZCIf1/LQjbzCRPNcO/0SuvTWTppBcBH+1ZmCBS7TsmgW3DO3jZuH6oqnS7EdhMGNw1YWYfXQ
	+sPo2S6jAD8CwEfisGcXCFztwGlH8DelAJ/uZ+9bKjw9vr8YWzFep5nZOHb4VVrJfQNf5Rft9Bt
	mra6e1ffZmNTAY2McRsErWSHqhDWnAgo0yPNhdpH+giYE/7dxKLEe12rpq8TXQgjwwqFGGf2OBs
	wumX9xml9+PUHeAEBSpgDLnZVYgz9uHoqibSVjPjj3P85qIJHtpfC/Tetlu9Q3T9Kk5gFyM8CvQ
	dGpZCcuPXdpefm1XWQxqmiywqilxhJmBzF5sHXlZpXHBZZVASgz25eF04FtE08P+EbheRpbswSo
	6n6Q0MdY4LVJtCJeElUO2UPOzrKJj7K7YUae2y88GeJDUZQuYTOMh66IFBgI0Ul9g2RZJg4bcM/
	BbDsJSs
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
