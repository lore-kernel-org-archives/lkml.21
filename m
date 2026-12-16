Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439594;
	b=MoIiefMTBx2TChynp4nt+d4ajt5V+Zz45PwQnUDZ6H0P0z/BugFm4szm/xKPQKLgUa2N
	 LYh5IFHpRACXeftVoA6ZC8PPHj9MdVf/NFIaDyLms4BTRt8lWfmYCUsmUTtsS+C55rNfg
	 TVlUkQMSejeX2j5/WmfqVRbD9k1wVryzIVlaNTL9bkorlNrcXnZnjmXPJDLdSym/Sga2d
	 Hw9oBvHrIWTAcmWvkvNRbF1ndkIXxUkZVe7dPlHFT728v8Dt+pJivD6GXpFE9pqiY1HZt
	 wzWqBrbJFM5CGCx8pP9iCigl8+BhlfD5AqtLMv0vko6LMpYNy/tJJgmHudIN3GFQSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
	b=UEnsH+TpYFXW8vWAajWNoLVxX/09wg1iZP5QsRTjjAj1EJPRua488k99fvndQLpNsHXi
	 M0btK9yGM5oW8bbDcbd2PjYgMlGRCGL+zU8Foyd4OgZv+mTvHGGVaEC2ZZmh/5SG33105
	 3SILsJrGoAFFl7jFojz1uvVv7JBaEWXAX+icU+h9DY7f84IM44hQbMVL43alpuppNDfYE
	 1YWl2NodVStXulcncJG3Eb3cjIA2fC1qdz5SCtuzcsgwlciZrHND18VB7rY1/lkogq+br
	 F5f6bp21lgftGgkNKztZCx3g+VDZT12hmko29QonijZQzPSZH/2Lfp54uj4XJagTGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noHbdKyh;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7C0606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noHbdKyh
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so15461375e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439593; x=1798044393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
        b=noHbdKyhA4skq6vdsOs4vIegjjBk+XMZI/wVWiCcq/erA53pyU2JVqGX8EBoXSgy8F
         grSgAHkS9LxcfJY8SDsFpDYO2XNXbbEsp9Q0KE5q5UT0jPjas5Sp4Qi9xe/7hw5gXlFz
         vhZzyXvZ8BDvfo9ThMffzP5iQYwd1U4jN9MuwJCjWv1nqF6A0CZUz4UVLoNzHSFf6L6m
         5koSM0uR/Md+MY6aNHVp+yIdOIurR9Uq3UJTtkiNvgqAWbB87FcvRvbUigxKSsLfa8c2
         YuEdcaEYsuk2nAQI8ADFK0DfTJ7QswICuHHGDtSsrQBu703C1XlLUbVps6GPOIM7XemE
         +J+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439593; x=1798044393;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
        b=MtkLRPmn6qa2VsrTan0Yn+k5kyW7TXBwC664R5Cl8MYu2v1kqATxplbDEALHDLU5EM
         V88EB1vebLQQYqIJuG6LEtg19RH7PGMGXMhX1Rj+WI4UwN6YrkSDnUtEAmnVwS2OIjNK
         Puh89XlHnQcj5YRbdIoFDsGhYZYtFoACpZXPQS7kzy0tqqsO5d6eW7gm2SJ9upl2CZyR
         7ArIyA737EfA2z7Wh+vp6PN32bkfzOjBd8dIZV0Pg39kSCr+rPqbMHkyrAq5r4NNkmv+
         EB92kTv7r2aFbD1SbMTVUhIhsSo7CybLMnTflNSj4og8Lz2Edpg/a+4oEcuXfgFAaJPd
         FLkQ==
X-Gm-Message-State: AB4q+uE8jjeNZxRJngxU7zrNY0XMT9JjnL/eUIiq84APCGQmksuVJmoe
	eAseZ84TKPV4dC26CTj78uHc95/qKhmAtIVo0Z7R0I8AzxzLhSAAnNGc
X-Gm-Gg: AZFdTZekeW5rBJvi4X5Iwv+H166QD8MDRYBwF8haSwV2NhXc/aZjeHJ9BbHRBeMGOWW
	/JvDsQSEJq3JG3ZzaOGOylzIDDS3MSGq+fydjIQEyYP70TbiGqIVkcjtAejtNp9uiGuRY/wCvvl
	Hnnl5shbMLqoxryGyvS7dmcy1MjAoYCkjecCu/i3C33be8iqEjPwCqY+f9oYmImprsWPIS3Mtl5
	shQ5MYcPfrZWP4PacQN/d8WNzurwZz8G5ed/vDR9P4Fld8EXE4uWuod1+Ki4dTNqcELoJr0cbNW
	yz7LaioiTTEt9aWPIMUltJXWHfrVnE7I2TckyR+Dl+6exMFHU5uvxM3FlFqLMZ6Y615W5K2bWPA
	6xh39iCYawX0l2KaY+rC5R40vi06s8z8Dl4W6SLmrK61TpaL7lEWM8j6sBey+MX/wqO9XSpg57d
	y/3fsfITkvi7kl5nJESeFuvRoXf06y4XGBlcSb9IwsWEwQ15TZwGeUQJeARV6RqJE4QCuRfYRca
	a+hEQ+l8VNrh4GCoodTpjByLMaggS0z/ZEAmr69QNP5By7kLsh+UxJKwp6iJ5+aQDArWJ84KIXz
	0/8YaasSj5UsVVhAGqtL7vI3g7qhMsCM1Rt3tUeDGcy1+WewcSi/0oZ2FjZFC3t7FH92a80DF/n
	N14q5sAxmxVQ=
X-Received: by 2002:a05:600c:4f50:b0:4bc:549a:d5c with SMTP id 5b1f17b1804b1-4bd936c6cacmr64233715e9.12.1797439592661;
        Wed, 16 Dec 2026 08:46:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm899985f8f.34.2026.12.16.08.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:46:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:46:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Uros Bizjak <ubizjak@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Nathan Chancellor
 <nathan@kernel.org>, Bill Wendling <morbo@google.com>, Justin Stitt
 <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, Alexander
 Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry
 Vyukov <dvyukov@google.com>, Nick Desaulniers <ndesaulniers@google.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments
 to stack
Message-ID: <20261216164631.49f6b255@pumpkin>
In-Reply-To: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
References: <20261216152913.51fb22c6@pumpkin>
	<CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 17:07:15 +0100
Uros Bizjak <ubizjak@gmail.com> wrote:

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
> >         ret =20
>=20
> This is an LRA (register allocator) bug, and it is wrong-code rather
> than a missed optimization: when an earlyclobber hard-register output
> conflicts with the address of an "m" input, LRA reloads the memory's
> value into a stack slot instead of reloading its address.

Does that mean it can only affect input parameters?
And requires the 'register...asm' variable.
I failed to find any register...asm near "m" constraints
(but that doesn't actually mean there aren't any).

> The workaround is to use a single-register constraint instead of a
> register asm variable:
>=20
> long v;
> asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));

That doesn't work for s390 when you need (say) r8 and r9 for a
128bit read.

>=20
> I will submit a GCC PR for the issue.

Thanks.
I looked at doing that but would need to create an account.
You'll make a better job of it :-)

David

>=20
> Uros.

