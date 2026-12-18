Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587400;
	b=bfPv1WJKtPreyeC5nHOqI9sPVafcUKL3nE7ideMsQWHyJ65yI4DO/ImfygWm/37yXWXF
	 UiJogmvKLtUppI1AgotcNR2BrzLIkjZVG5BJ+CIzHlKdifJeXeAiN66MtJGq4ZE/1Xh6a
	 XxjhQ9xZLjsdw8wfXif6d25wFliTdKdFyHEnB4QXwYoDhFz6r92lCV4TpnKxs7EowEGqj
	 fih9K+1yGe4lMhh3B2phDLG3Ju1xibLyi/lF0eqFMs9d54jHo4t5oPGiUYmNBHlfp8f6e
	 rVCzmxCTqPTl1xm8N9U2+aryGY7i2QcxTyQpCe99x6Sytwb9Tc3HBD9Qe5ehOIkBLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bz5tD5Vu4nBcNPlVwlA/WOMY131wXUQG0mHxeGLUacM=;
	b=DX9n7KZqAKMDEClCpOheMo2XpvBe0rFyGSHZ3mHA+xGOytbZPAl2seBo2fV2icutTFO+
	 T3X3oVkjnkfGxX5XysL9Yil02CyPLESWmrFQoor5qjTANLWI3k+3FwBgWnpAoqr2UR4Ni
	 dP0HZKYnecOUkjxE/E9RLHH16Znms3w8NdbpbgT4dKwT63gCR97lkXu1HsjrVWHZrtNjz
	 0qvldMEX0qNHYbFbUCuTkMJus1w6ua+SbttltF7A7+tg70ZPh9y1VZFvcIEBF5Yd0FFfB
	 2uRecC8F31kR7b/EHo/JsiyaZn/cS+S2LfqyrKAItVBzWEH5Ej1Ksmv7dBbLbVVasWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTyN9X5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70DE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTyN9X5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C6E1F000D9;
	Fri, 18 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587399;
	bh=Bz5tD5Vu4nBcNPlVwlA/WOMY131wXUQG0mHxeGLUacM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=OTyN9X5BzSA+wTZN8x/T/HjiqweF4rqzlegjVe1Uh2hWcHPEmqTMRt/JsEO9HiekQ
	 Fvqw02N170DbReeG+/jEK/sZAnt9o829srzWC6KWlLMGu565+z86r86iL+3eVYVhlW
	 /sGiSiTCmqtY6jWBuvdFGihNux7m6qrddmfxLVi8YiLpYSKTkLjYeNwQGPhJO6zwHN
	 kY/lMfhGmFzQdmysJ7GD7mHgYo2SW6Z6pONtNNXkNoOVX+94TUA9IyPTBtr9t1PRRk
	 Szksd7u31q6ObLhcG9S/5PDTKO0zcNN3U3zQWy2l8m9ZON90Y40IgU4FI3WmASLQd2
	 hHSkqKy5mLMYg==
From: Thomas Gleixner <tglx@kernel.org>
To: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Hungyu Lin
 <dennylin0707@gmail.com>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>,
 Miroslav Lichvar <mlichvar@redhat.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] timekeeping: Force upper bound for auxiliary clock
 offset injection
In-Reply-To: <20261217140757-37bc33ef-11a2-42e1-87bf-9eb258d1e0de@linutronix.de>
References: <20261209222638.86697-1-dennylin0707@gmail.com>
 <20261217140757-37bc33ef-11a2-42e1-87bf-9eb258d1e0de@linutronix.de>
Date: Fri, 18 Dec 2026 10:49:56 +0100
Message-ID: <87cxqyex4r.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17 2026 at 14:13, Thomas Wei=C3=9Fschuh wrote:
> On Wed, Dec 09, 2026 at 10:26:38PM +0000, Hungyu Lin wrote:
>> __timekeeping_inject_offset() rejects an auxiliary clock offset only when
>> the resulting time becomes negative. The core timekeeper branch and
>> aux_clock_set() validate the new time with timespec64_valid_settod(), but
>> the auxiliary clock branch has no upper bound.
>>=20
>> So clock_adjtime(ADJ_SETOFFSET) can move an auxiliary clock close to
>> KTIME_MAX, which clock_settime() refuses. Once the clock advances past
>> KTIME_MAX, ktime_get_aux() overflows and clock_gettime() returns a
>> negative time, while the VDSO, which keeps the seconds separately,
>> returns a positive one.
>>=20
>> Validate the resulting time with timespec64_valid_settod() as
>> aux_clock_set() does, which also rejects a negative result.
>>=20
>> Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __time=
keeping_inject_offset()")
>> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
>> Cc: stable@vger.kernel.org
>> ---
>>  kernel/time/timekeeping.c | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
>> index c5fe88f32076..14110d04d73e 100644
>> --- a/kernel/time/timekeeping.c
>> +++ b/kernel/time/timekeeping.c
>> @@ -1865,8 +1865,9 @@ static int __timekeeping_inject_offset(struct tk_d=
ata *tkd, const struct timespe
>>  		/* Add the relative offset change */
>>  		offs =3D ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));
>
> There is an overflow bug here. ts.tv_sec < KTIME_SEC_MIN will overflow
> the multiplication in timespec64_to_ktime() -> ktime_set().
> The whole validation path should probably stick to timespec64 to avoid
> all these issues.
> It would avoid the need for this patch and also commit c1b96ba87e3c
> ("timekeeping: Refresh auxiliary base before offset validation"),
> currently in tip/timers/urgent.

Care to send a patch?
