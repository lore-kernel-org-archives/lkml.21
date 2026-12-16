Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437248;
	b=jyhHkjEOP5I+ah20AJIO+jT9iPWgR8JkXO19LPZIcih58VwWUiWxmPmX8pieeNkAP5LF
	 unQCMsq6xOjpXS0cr9kNh5JWLZyxyvaT0WincNk7T4NGNItfjeUjGmCvW5q1wolxZ3cXx
	 rclVSoffUb0WbuwtBn9zjG0mcYnPz+pqVS879C4YdlGsFTvhbpHHCzGnM5z2upuXMBQx6
	 v66JZdTtWZmG37IgGqeYcOK/jyxsEj6EWekqwfhauFuw7eantan2K+rypjlclgftN6FnR
	 FmhKxOu/OG/b7cHumT2T39qqrDGqVv/O31ftOkaK/D9kCNnKGA2qBgJyDIvnKfmABAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
	b=WSxoWB5dtxLJyAYCd4Ewq8FT9+t5sQ+n91F8FNPoF+Fz21ZjBL1AeYPqgmD7dgL37iag
	 XItMBiPecK3Wf9pmSVlKVTe8bMWHVOdTe1uecduSmE+ZnfZkMpJ3eFsbHddlOe49i0XZ9
	 oVLa/zl2bxh9b7xV9cdmeJU9RAKaOB0QUgAoul7pZpOEuJTtjAcf/kgkdB3gKJDG2ULI+
	 WxoodTemFo8MJfPlPevV5oLFxbBXHoWMIdQGsH4HFKbHUCfx63tQ8xj2zWuylc79enVhq
	 MsRXFc1QModbwhLBp8lnfw7Xot9sZI76WhdWwLH/iaQpOLUDqUkeGD8UlUw13YUUADA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV6mcQuE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3E860A2623
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3E860A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV6mcQuE
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91e7fc8265aso20933136d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:07:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437246; cv=none;
        d=google.com; s=arc-20260327;
        b=nBYrtRZ+56ArGZCRmSS6GoAxcUTxfLBtFJdvtr3ArJr9JodZhlC/tRhlNRQPUXCvbR
         4aTMCCwomHAL8Y71pnEVeKG7RnwqvRfrCneOT3LnB5kcY6Xv6+B8EqBALf2PnVaHKkpf
         IqPt8LyAb8E2SYI/Of69i6LvsVw0CqIpvvLuHThTxKFbbfF1iydao0YaaQV1LA27DHMo
         VZ+kCxvr2L6GCMFG4ovhb6tNa86JjLLmYv9JxJJWyqVpyUnHwsUiOr85XxNYC7WDwpaZ
         Y9HKmagaFeaBH577CVdri1WHkC5GrG6c7Vn39I3T4JjEtXwYLL6nUP5jRqNLdH395cYw
         kQug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        fh=kQtmwja7yT3ISyG8DYp/qhOg2eLIlQS2N10S7Ax+k2E=;
        b=YgWTxeUq6xtzcwvQXVJW4nrPke4JPsLN9xu8+dE8DjM4hIk2Y+Io/rz9zXOGwZaImF
         eELR+q0F2YMrCsT5S7vcWEvMaW+pnnKGKw0NJgtK2+D8i4AQwik41bynKUiEwARTCqOe
         SwaWbpG7/4h5+g6yp4sVt+4zcbn+UNpQ/12CnS1LlLHMHL3z1/68utORDPEh9enBrhrA
         vHgMjEtSWzTCkjBIttgAZmpuQYI4lDh3bgebmfGVqiauCxgAmM8ojsam5vGyH5KP3VGs
         xnPlX1G9JnLL7w9+bk8NL9qWhU/jYBSo26O3BiqnhtliPvDa/uzMXKT5qQ2qhE6bwDe/
         NdKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437246; x=1798042046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        b=ZV6mcQuE8nFWb43rxjgBNP7Dxq6J8qvR3ueL0CC+Z3Zepxl/WNLDfMRvcgGFqB/ub0
         LtoqAY3xpVeN7QmhCwYD2gZxvQTOE3DXkEqyiWbfD7d9ehf+I1rGSkSf6Dq1EnlrAySQ
         1T20KyziI3PnbjK8GIMgtl8P9roKewbmmNR7IwStFQJt6/uft0urdZBIRxf+H1idbx3a
         cj9UC0lrLx/0LtVyJiSTG8O31yNURuFdKonloCfK4vqoc+QOrI4u/3mXn9eOGyqlbVZ1
         tWGPEE5XZoTYYLwq1EHyiGiSpyZn8eO1wBP1AvMfNocS3f2e5UvHHbIBT40ociepGiG8
         R+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437246; x=1798042046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        b=RRXSSVnirQXo3g1SRsV38GCP6N6AFj0f0IsaReTcD23+dXQPwmU22irlWRNEXv9IPh
         pqqRCkt851NjNvIHCcIoD3lsUGxUUUpPDZeD2h0b81KXsIW0I4pabL5t9FI/H22yHeLR
         5roWXc+mgRJyDnCPNyRBp9FD2LGlktYNYHl9XyAAIz2srUTSFf9aJZB4wDXAMajp6PAB
         uW1LX5HMmlZNghE93rLQd+QlAFEHir0KdRNIwOP/ui+6rJDN4sHAxEeeWCpIxTyNl1QI
         /7OQ2nZNDwnmkm6HoMla2ptsa6xHvVDxemi3oBl79IuWOC5j32xNu91wN1pqGriMrkY1
         r+HQ==
X-Gm-Message-State: AB4q+uGhTFNOn3XPA5P4qDtYi4DnlM8XSeZcEMsFAD01bMb+3QnW4hXU
	ixqkHcwaITsZJ5ZXaastKZ/Xg/VpRGe35+Wvev8NHDnigEcFzo7y0WIDAvGqApW1Yi9oP1yOhfu
	efgciU1mYM6//gCuT0fjMNsIhb6P9BP0=
X-Gm-Gg: AZFdTZfmQ/TxF6pKp58rMQO083YqKTd4/UjvphB2WcmzySJL8RH+kOgD09nHaj6Yf/l
	V3Mr8LIInwb2ANLIhTXKM2BtWF4hMAU/aaifey6eikx0QRT1ao7YRoamxVd00OCW4Eu+Sx3cYDm
	g2MOLdhcp4NmZt9DVjEY5ywm6hT8/qD65p9SfhmaBGQOXl1DcRfZBFFCIilDgv65llc+frOgLYR
	xJB0fj0SUHakag4vklw4hAGb26ePYE3fmm0S30/IczTMnuRWIOrVOdcFtaq9Tf+O/YvxkMWlloS
	olnVbzrbAJxCDh2aVDa3mU61wE8oAcAbCF9hJrgM3rv7SZUdNmbjq07CZV8gaSDM0qgnOkfvEQC
	xq7dibTf7+8cLxMZkwvdtL8z+fJ5+kbxT0jjGuLJ2j6tmFjTFAXdF6kucw0FQlaqepuJ6TGmIZ7
	X3rL5VZMjJeDYpBLyUObYZ6vi/IiS1QNcK7XemJexONSTMaFLYIknNwboKpiYm4pqFJxUqaGeFx
	k3DxIs+pnSKN772dUS9aquIyv24qG/D3haf
X-Received: by 2002:a05:6214:20ed:b0:923:c8f8:b7f4 with SMTP id
 6a1803df08f44-9243581e7camr58455066d6.17.1797437246383; Wed, 16 Dec 2026
 08:07:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin>
In-Reply-To: <20261216152913.51fb22c6@pumpkin>
From: Uros Bizjak <ubizjak@gmail.com>
Date: Wed, 16 Dec 2026 17:07:15 +0100
X-Gm-Features: Aa3M54qjlujR-SxuF0spW8QFK5NsOPVWgVLursrKo5I1tdVxX5eJrp7vSSh9kD4
Message-ID: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 4:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> The kernel contains many functions that access memory from inline asm.
> A trivial example:
> long f1(long *p)
> {
>         long v;
>         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
>         return v;
> }
> which generates the expected:
> f1:
>         mov (%rdi),%rax
>         ret
>
> However if you stop gcc using the register that contains the pointer
> rather than move the pointer to a different register it can spill
> the value to the stack.
> So:
> long f2(long *p)
> {
>         register long v asm("rdi");
>         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
>         return v;
> }
> generates the unwanted:
> f2:
>         movq    (%rdi), %rax
>         movq    %rax, -8(%rsp)
>         mov -8(%rsp),%rdi
>         movq    %rdi, %rax
>         ret

This is an LRA (register allocator) bug, and it is wrong-code rather
than a missed optimization: when an earlyclobber hard-register output
conflicts with the address of an "m" input, LRA reloads the memory's
value into a stack slot instead of reloading its address.

The workaround is to use a single-register constraint instead of a
register asm variable:

long v;
asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));

I will submit a GCC PR for the issue.

Uros.
