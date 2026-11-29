Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795985274;
	b=Iy5dGu6PgKG4aSCqI1OepoIL8wTSeduuv4eFfIXZTUNXxEUbH76u0BLjzX2497gtgNEp
	 jCTUMuRYsTVdsHriN7MV6VFg0LT/7ygJ2WYLmft9bF9KDldxMyRfQj9hyFAnmtnFZga14
	 0pfS5lt7wl98quuX31u5Bc8P1+ITK4IBG8JRMl379xJAy0diwKeKIeN0CCyK4vTPGRrP2
	 PAPIZEZ/8WY8CyUS1vMAheghWUr63luHKYoeaTLU1XXzy6l8MBrkqhA7bc9s/BkP1g6/D
	 OIrVUclGgLSayCx+MdBrZoge2MqFUMIIoMN3By20b7DqWXvNs7D3J55qYWKJLKcZC/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
	b=BqJXmEYdJDLNnYNSPj1k6k3Pjw6ZVpQCYEuDcTsBRE/EkgwlEF5Id+nb1dIZwrn6ctaP
	 UcJe8XJ2tOp8jwBkf3Kewo/mt0nIysvbagRPxuarpG8eMsjJF60y6JOAe+vsDUJnO9wru
	 KPXvMx6v96WDCeqItIdQr9LtFclIV8+2xcv1ApJtQk/7fZamWCOF9FYob9EE8KuMrmuJg
	 +2Q9ZHCMEQmragwuxqyHse+myoMm/VgXpmotdW+bFzuVoNq+8YnMUwBOtxMaSnBalCqyk
	 wP2XiHfZVxgo1qhSXTKB4NcfJtyJSs7SVW94h/RZ64/ozgsKdWFof0vtwfdnd7I/mLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHDA3we5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E36606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E36606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHDA3we5
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5eafaeb8684so2902071e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795985273; cv=none;
        d=google.com; s=arc-20260327;
        b=iH1yrxA1FRbNjt4IrjWroXk3dmBRUC8YkGJ9OPrb89sW38uqBbBppsE09IastitahZ
         FZRJOB2EsIk9GJ9Ib83z000HTU8L7/ood1gkW+U0nOpILLrLC4SbWAKXf3tP0D+OCVXH
         D2pElPp3EXvrjEJ2awNkz594WGYHniJji3oCn5QpVoCJc1OEPwOj1EEiNiOl7Um3orr1
         2CEsTvIrEYyZF8/qxjCtYkPDG7ahpWtHujCJdL7K6kDU7xH5dW73tq72kVq7UQShGh8u
         3N4wnGlp4UsOlWxspkWD7E2U7bNzs0FW3AkXmgMzsjs0Nxfe06EqUxvGJcFJ0tGeU5lH
         afgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        fh=uR7X+0EDRNR51ft/EbaSzg36x59EvdGQ0kbNGue7cvE=;
        b=JE7wfzxEF3PUTwsU8y6msTY4wSyGiySTYYQiyaXnwHN5PyxD0jIeI0ROx4VJwGiQjB
         iPN1bxk6tZ/uo6OcfhOqMvqZifh3sWheVqEpsI7TdWCN7HiiNv82wtf3dBZek317mBT5
         aD5he7waR6Ht1Q2cU9pd1RtVPaZCYticx1O6hu1QueJ7BJq+IO5hDqbrTLmV1B/GAxx1
         OUby1oLN2plT7byY4uR90n4033lTyJks6shAvjkfxmSWRcKcyo2Vfy5czlaN8fO7vbQB
         a9XnnkWlFoRwxBqn0AejXTwA+hljQ0rxHIFLbo7LdpXCxFukJASS4GY1vEqsKo7l+N3k
         h0rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985273; x=1796590073; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        b=GHDA3we56qmUNwiK4W8G3TZ8/29s2u3N/RaW39HZjHqLsiVhpxrcOwpiQe6uwpBNd5
         NwtCP1EsYj9fabAjaaCL9G3U4EJ7xS+RnwdQRXJSLkm8gEFuA7Cr1YGpHKa+3muiLwf9
         145xNLRzxhqRJWkNMMgl1ONJ9G8P2uPS70JK0PYfv7JB8rDUiaSHPNSHgBwrDYxi8cVZ
         QD/wFbV8t2eG3k1gCnzUPn2cIePA5BrgPunMALehPa5lpYRC6NjrzflLjamhbBWAZ4L/
         4qlkZ3qfs7Fg4Yf0ValDVDIHq/prF45hKg9w37ikWnOayEKTsiipycBUiUuCauKR50ex
         sZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985273; x=1796590073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RMQXWsRPmpsE7gFgPXuL1Ql1/yGU055GY56e0Hvfqj0=;
        b=Qd9vlml75Uj5d/6QfyYysQ4As9pdYDZpduK2jsEV+Nd5zx2YBtzbicPr0of7q5ndYE
         Ab7XWrzRKZkbwHHMWbDbro7t1Jv9DOF6wZlv4fi4vV53VtiHCKBtA069Rh9skhyLj77W
         f7IJxvRACYTM8aaeYgf964bDhaaU6g/t3hbEGYipNlo9HCf8nmF0wgUjZupCtmlX4MV5
         M81vVGL6FSTIeTGfVcU+cHmwa/C023kGmucNRE843XP6yXZi6aLWyfq0bXER7knaQ1GZ
         etjytyf0Z/9Jd+Xe4i55fnek87Dk7mIStth+lMogz6jfF/a2IJ5q8XCBOyPAaCSNui8y
         04ng==
X-Forwarded-Encrypted: i=1; AL+hErG1tx2cg4n9BBOpgWzR8a3qGEm+ORERVICZhjAVYqmpWzuEbhe1ZmsGfyJVFnqC/c3GHSAi5XUa/oOPPz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Eua/1pz3FiPlngkgjxI+OcLJgKWcYIx0eyPI/whZ2cG38JW3J
	VJwmi2AU3V9B7TFu+QD9PLB+8ZB9KYKhCF5nybbO5pi7Gn8g7nAqvjNHW+MiKFbH3mkchejZfYS
	Ue0t0/XVSLnpxwxlnhqF6Vx+rsKFdC8w=
X-Gm-Gg: AZFdTZf0AqGiW+33loENz1mid+hg0sv87CsHm2sfwONO96NgEZf+AdhgE/QiPXVZT7w
	GtzzMdDUIoHEybVEd0J9CA0lFu8HEHBAzNNJsKMbkCwJ/O+PA7Fnmr+Qqkwf4tXrxRcNfiJJh6G
	EwvPa98vjss/BbCTf+Vw0C+pmig+egasfACUaBoExWEQncjcWYW/8gp0m9zAR3xXhLlsZK//Uho
	xFXKo2wnjKG2ITb3hYJGMumETRqHVNjRExF/Y+c3KByjAAS0MtcfIv3dxCYk/0C8VoHgUSPinfy
	NXXeu74C9+YUhaKZ7j2H4sEpHYT0KZp5WRN3PgymPrOlyr5OFig/Io4pVevWxaB/d7sO3RDzXDn
	YWk4nqYN92b862bAvYeRC6h+Gk6s2711eZzVPjUIaju8ZEjVefZE3lEtf5aYL9Y4A2Wl9SwIE+s
	/LalG9SZEhtmPzP8tXUidHHY8QJsPCOJ09DcdrXmXlCO4b3ypJ5YEtINef9oRnz921F8LKz9q7+
	vtOb6IU4LK/DntpJwlUlt0qz/arGg==
X-Received: by 2002:a05:6122:3d11:b0:5c9:a60b:e5d6 with SMTP id
 71dfb90a1353d-5ee8af30e79mr19443244e0c.16.1795985272473; Sun, 29 Nov 2026
 12:47:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <20261129173816.1e27aa56@pumpkin>
In-Reply-To: <20261129173816.1e27aa56@pumpkin>
From: Jack Wallner <jackwallner@gmail.com>
Date: Sun, 29 Nov 2026 12:47:41 -0800
X-Gm-Features: Aa3M54ooj8u2QubHtcfqvsHHRHPxQtyHaONJFyRElL3X3osHf2Xgij7ZQIB-0xw
Message-ID: <CAPtfcKhoDEWA=xXQEQEkPJY3Fo-bfy6La0TD8NC9Rhs4k3ZNtQ@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: David Laight <david.laight.linux@gmail.com>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi David,

On Sun, 29 Nov 2026 17:38:16 +0000 David Laight wrote:
> scripts/bloat-o-meter will tell you exactly where the changes are.
> It might be that the code is actually larger in a few places.

You're right, it is. I rebuilt every C file that calls PTR_ALIGN() for
the seven compiler and architecture pairs in the changelog (allmodconfig
with KASAN, UBSAN and KCOV off), once on the base tree and once with the
series applied, and compared each object. Function text, leaving out the
new test:

  x86-64 GCC     +1394 bytes  (+0.07%)
  i386 GCC        +980 bytes  (+0.05%)
  x86-64 Clang    +758 bytes  (+0.04%)
  arm64 Clang     +536 bytes  (+0.02%)
  powerpc Clang  +1524 bytes  (+0.06%)
  arm Clang      +7860 bytes  (+0.38%)
  riscv Clang    +7496 bytes  (+0.39%)

Every architecture gets 12 to 18 new __fortify_panic() call sites (153
to 166 on x86-64 GCC). Those are the checks the patch is meant to
enable, and on x86, arm64 and powerpc the functions that gained one
account for most of the growth; ovpn_aead_decrypt() gains two, for
example. The two largest growths on x86-64 GCC have no new check,
though: ath12k_dp_reoq_lut_setup() grows by 416 bytes and ismt_access()
by 256.

On 32-bit arm and riscv the checks are a small part of it. There the
growth is spread over hundreds of functions (834 grow on arm, 351 on
riscv), and on arm 7360 of the 7860 bytes are in functions that gained
no check; gf128mul_lle() is the largest, at 184 bytes. So the changelog
is wrong to put the growth down to the object size. I don't know the
cause yet and will find out before v2.

> How did that happen?
> Why isn't it just ((x) & ~((a) - 1))

It is older than this series. ed067d4a859f ("linux/kernel.h: Add
ALIGN_DOWN macro", 2017) replaced three local versions, the metag one
being the mask form, and kept the udl form, ALIGN(x - (a - 1), a).

The mask form would need a cast to typeof(x), or an unsigned 32-bit a
clears the top half of a 64-bit x:

        ((x) & ~((typeof(x))(a) - 1))

I'd rather keep that out of this series, but I can send it as a
separate patch if you think it is worth doing.

> Too long.

Cut down to:

/*
 * Add the padding to @p instead of casting an integer back to a pointer,
 * so the compiler still knows the size of the object @p points into.
 * Use ALIGN() for integers.
 */

> Doesn't belong here at all.

Dropped. That reasoning stays in the changelog only.

Both will be in v2.

Thanks,
Jack
