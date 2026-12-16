Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438029;
	b=iNrYdxAkkE6jhz/bZorKi97OYo4VFTWLsRh3WrPnoNfVdzxaj48061Ziykb6le59eeKN
	 18lpntzjiMK5CI4Q0PSNiBjKok+GRz5AKiohG9xAyic7YNfNQOZAUCfHBQGpmoOsYeDdA
	 HcLTsAqqw+LgC84fclTzJpGgvMY9B9ftztl+CNzwlW9DtaHqNTj00VPvD2v8eGIryCFwz
	 0o1BjTIngtbR2aXfafX3bPLeCocHX/JZ35CM5SOsIGjOEsFAD6aBRh/27mWwPxTomk0OI
	 4sO9EAmx1bEx5epW7f6waPzw+6koEp0l+7o++hPnognxLdAWJHOXCwr/5fKZ36GyO3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
	b=FIMNycg5H/cZA85t0gKtCXaPrXFrsLNgI2Lfa2d2b/0X/OAlnoBK1K9tfmwLSB4RlsbP
	 YCj3L/B24w/kSqkEopVMl2W6Dh5xGlAOoiWhHGGwJScYlaNyjTTtfUQjSaJk/i0e0Bf0T
	 5jevJ1Ok1QxfSM90V8qF1GSq8FNtdv/5n8sW/lwxwOLP6W9yha0Ko9HvgKSasecBjd8/H
	 g8zJj+/xhA/fnQIpblr1p94ZSUu9NwWbHXrn7REXJISSoS4a5hE2LvD9Key2nrSrTdRT+
	 vcdulD/gGDeHsRUAJEmYD3R21G6+XUDUG6zc5hE9vMvZ54OMnVR3CXkAFjnDNA/YqhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRn9fs9V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3AD606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRn9fs9V
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c649bfeb0so191132185a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438028; cv=none;
        d=google.com; s=arc-20260327;
        b=jUaqugmY3zbkKbarNwQhCLbl9wLC4xhWX2U6VTkW/V4J60JY3yIFF9Df7UojWXJO9k
         DwAKqF9Nv1s4U2E0AX+bQTyMwvyxyqP2d/KrDiAMRo58OEXFw74WDjHzE0/LI79bQiS9
         1ch7kNki4hd+cTStwwXFTSwvwaPTxtLONTDY/OvpIjgAzZuJmHLDYE9Kf6eohVYHHscz
         ncP1TjAJ4jerZFDPsYKJwJx+eqpXg3VeY5B60aijn3tm6m9LyM/vn1nwzpDQnQOoBEEZ
         m8G8djAfPPCUSa27Gq8xuN01lqKZlNSqmGTlwcrOcfM4vWi+CqYs2ZFnVPjdIJwSxItm
         gVYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        fh=kQtmwja7yT3ISyG8DYp/qhOg2eLIlQS2N10S7Ax+k2E=;
        b=nxJErrppliCKGXXb6Ll+4+miKMyrATC3s1XaQNAW/E0ejGjZn3WREJtqV7sVkSzM6D
         8tjqPlP1z5cOY8s5XLMiE8WLsfDELbaTjsKytVBS3P5l+H8Hk5oqBbYhf5jtl/rmvI1M
         JEIwFmxd8+bxmCZy7FyNbaOPR/RFbMFEIkm7CMIBM9da3MiLDIGFiQDYIY7UAyiPUG2B
         SXVZSpyZF8G3rI/5hi4EOuoTJaDbz5iQisZ1611rjhgAVkE3Z7m3d61RBHPdbKlo/wJH
         /hZrWDC2WtNopOb6ArSVBVE094Om9JmgIoDvL63b4mR1NXQX0Uur5QpaikUtvQbal9yx
         s+jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438028; x=1798042828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        b=JRn9fs9V5kdf0P1TyC3W91NOPIM7TS+qz3Ha1hM9UOqhG7+mJqo4KgsSlJUFsr8v6H
         rV42oYPj5f3Kq/koKtIoZF9ockKCbLFigEKglo5cyrZlo9TjMBPWZU9lIGDUAd4vPIvx
         uzR/74X+S1vFiz7TMFlWIX0yej5kOsrjOmQb8a3D+9Af0QKS2VcMqQRlfg8zWRvMVR/s
         RV/IxCYukc5ZHlCwJOfvkDSPGR7xfN8i1ikaldJtGtytgv6NMtVsjPrFZ5kwh3OPQwXS
         fD5krWCccSWmDNtOfwSBdpkNiDFXwn7KmuZeay76+yeRGLwaUAKVQitPr+TDYAtVsRHf
         2Vbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438028; x=1798042828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        b=Il+aZFtOregZlssiQnVE9dJW1JEfnlDVNdJeh6h7omzMZW76RDWkBk6lGDeY7f6Z13
         rqDjGVEt+039aJFrLHucVaHZnZfFwkp6Yp413yZFmO16ZCdCcYbH5w9DDi6LzKZKNvNr
         2Scm+I3Kw4yRUDNb7JYSOzGlJ4DqvF4BD6cGGNNhE1BmMeirARu911yjx8JYYddcedbE
         +/c5YW8lG4BMy60L8+7T1PQShAgBb9M3lodoQwwrqEs8vb5yMb15PRkwJw0pdKO0JjSx
         pqIbPAxJGEZyrUL5t+2aK7AFEBlh6EPnGx7IPw1pPu43GIa5bkV7haJyOg6DxJNjENFB
         LpHQ==
X-Gm-Message-State: AB4q+uG1kmSmoj4+nMD4EM5vr/xb1IVRaO8xlUNd2WWoc8xW6aZroEr+
	sz1H7R/6oTKqC7mkGwH24I5LA0HIM0pjNGkkyy4rEorKbPs5DsEMyjGgfIbDRQa93bdRqJ6iAgd
	SeRFFdLEkaEeVnbvkU9UIERz/OCa2sSk=
X-Gm-Gg: AZFdTZeMHo105JGTqFR99LJ0a68iC9BoE07L73E3f4iuTliOdORpZ0myO4A7pCuWVsX
	9pGYBkrwXL0cZgT8h6F9ehrc2nsNY6cJkevC59bkz+RL30gfX+V9k8Ynpsfh8GD7m82xSvN/ki8
	0sN/CjnGpXDh5H5O4aIc6f/BFt6syCNdX/O+E+olYn+fYr3+qHHKf9PEKG5T9XdRdW5awdDXH64
	bRHNDiws5m+JwqO8QhMvug2gWgwgj5I69m3P/v0TZCqH90QfIjlihcEAiuyzAaw5qjxv1Dt8+4B
	5B4In92ZW1GbZXGQhhlVl++Y7VR/oJdh5d2XwX2w2VQJXNQQB0JucqQ/TcZPEnqbnNfRUPGjzQs
	jD6EbD0wtntKVaqtoaXX/bOBiZFK5fuSiVm5J5J9r4phKrfNsDKCu6/ZvCrutYItMQ6Jec1fZxP
	Fq1ER0Zb/D2SPcuB0OpVP7XgMbjj7IQv/xzyx6ZH6tj7r6VXjrDbStwxA+vLoPjIqjHHqPk6Y/o
	Inea2nLU7Ogcr2J7BOtBFveWpwx8ispwbE=
X-Received: by 2002:a05:620a:2801:b0:94c:9b36:73c6 with SMTP id
 af79cd13be357-94d80042f47mr436743585a.36.1797438027551; Wed, 16 Dec 2026
 08:20:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin> <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
In-Reply-To: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
From: Uros Bizjak <ubizjak@gmail.com>
Date: Wed, 16 Dec 2026 17:20:15 +0100
X-Gm-Features: Aa3M54qawisPBhlx4MbAJF0k4N5niMa1FK1Y9mvoqjc3Es-3KBtU73ddRj8B0ig
Message-ID: <CAFULd4byTQN-4HP1=6VnLt_ApUnY_qdM=VGQ0NWqeQf=MB0kpw@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:07=E2=80=AFPM Uros Bizjak <ubizjak@gmail.com> wro=
te:
>
> On Wed, Dec 16, 2026 at 4:29=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > The kernel contains many functions that access memory from inline asm.
> > A trivial example:
> > long f1(long *p)
> > {
> >         long v;
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > which generates the expected:
> > f1:
> >         mov (%rdi),%rax
> >         ret
> >
> > However if you stop gcc using the register that contains the pointer
> > rather than move the pointer to a different register it can spill
> > the value to the stack.
> > So:
> > long f2(long *p)
> > {
> >         register long v asm("rdi");
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > generates the unwanted:
> > f2:
> >         movq    (%rdi), %rax
> >         movq    %rax, -8(%rsp)
> >         mov -8(%rsp),%rdi
> >         movq    %rdi, %rax
> >         ret
>
> This is an LRA (register allocator) bug, and it is wrong-code rather
> than a missed optimization: when an earlyclobber hard-register output
> conflicts with the address of an "m" input, LRA reloads the memory's
> value into a stack slot instead of reloading its address.
>
> The workaround is to use a single-register constraint instead of a
> register asm variable:
>
> long v;
> asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));
>
> I will submit a GCC PR for the issue.

PR 129599 [1].

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D129599

Uros.
