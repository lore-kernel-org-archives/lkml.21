Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856156;
	b=nlO0NT8FpTxO5dFpGKzqn2B1Dcs7x9VBRLEh3dRbkxwj8Okm4zd+8OiscCR+P+GyubpT
	 9P/7m5E4tcLZL97E6gCGYkeUJiSbBHg3S/zMKCozcd7jWXF9iErUOW5SzJQpnPxSBdDyR
	 dUsMYRJ1RNxFsQKdj6Y0aWIKuGpDEb2A2KisEAalcDfyJR0Vk9tP8FJkHNv6u5T3Z6QRd
	 TXxIwCfhYjxCukFM572RQl6dtz1VfjhY96+R4+5F0qpxOHxodmCVYwCYvOHTF81nVJU5x
	 J0GBUUAukZhZ9UzBl1qDkYL5S6Ab6ObvuK/h65gL4Yy2Q3eBU0Hm+azsosisXnfA1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
	b=2Hgcm6xxMvnuvLXpiRKeFnNQegp6/U67glh2JJNTuf0qbRcwNd34gF5TNFEkVhBbjjQi
	 zzXSQ47P8XQC0lOdjShW/qwTchw1A+DssTSm+O++GIgEC7IDSWB9jN2yMumEQy3EQj/Kw
	 58ISiV+KsfeUcgfxiLGRX5hMDgD7asEd3uYWUbyqA88DxaAyavpeO2BaFs8jIKatxSHJF
	 Z1wVCc1fa8GWXzD01stJmIxDHF7bMz/NxXf4gpaACMKKwKzMAbJRXrsWBw2dN7dlVaLUv
	 h9GivIEtlzxYMEbqZNFCw6eqNWgX4X8KQ8OimlFZ1cx5g6GIpwAA9EtkJ1QJOZPRh7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX+kFQkU;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC37A606A685
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC37A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bX+kFQkU
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92651848f35so60178546d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 18:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798856155; x=1799460955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=bX+kFQkUeinp5Gc8A61QkY5rSn0rAd6lRgSiwoIxu21SRy/TtncL7oX4+UpnwfDcs3
         spXHp+6eoMo+vcGSDY7/oMCWw+qL7I7eCsIHw9LMiChv0QCqzqZJIJkTv/+c5+pBqAVY
         +A7JYpbqGZ4fReVkWS4T3s8xWJfltT82ix5ad7J0IY/3K5/qvWxwFulucY7A1wYx62/F
         W9RnoCY6Fsw984C1oroS/dQwUk60b/+NPbNOb5Ltl4j1SFebQ3XwL936GRPhgYIZycom
         bxsEF4dbcu93zLxHM09RzwbFI1xRTQ4kdDGEjvDD4vYH0hNiEJhyuNdbtaReBWILCGgX
         P+uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856155; x=1799460955;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUxvvbpC7Rmm/tLHiYk2tXYSb3qB/IaJl96yLfako7M=;
        b=YGzO7SV27IrstQC9kdu+k2YebUITMuNODH7xSgam+HH9KB3nEc8c1ploRlvTS1mLJ4
         Pyi9lNrAQhMPyIWjx0QPzYGKptAKNJKmFsn74HCMZVJXrtk8ldUHku8ETOayCJpnCcsO
         BpR/FyE4qDxhD1xOICLCjDrHVfhi96MFO3C9WS6apIoZU1ngxOPji5BbI9cFsPMwjOvR
         ZZt72V3TO3qMiY/0/HMRFCDpduO0JkxVjBRumhHIGHg3bqvCAh6xbq54WE+rm+2aPYsJ
         h2CI91qEJYlPzBBgzMWkjtbL07W1+fownSBy4fQJ9PHkxEDBho2xtk/q0ZW/AhuZ1NyY
         7S+g==
X-Forwarded-Encrypted: i=1; AL+hErHj5qYpBZPoH4kSN9hxniO2xJzv+DciAJOIQwN3MwRUsGTRzEvlF/2lnXfYEsPU4y9NlQ30qZVTOX2+2gI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhyooI/ZaIE7yqW/H/OILVZ656bQ3w22GyrqnDMD4AkRhM3a8I
	850ru6o4m2+ld1gsjygH/F/Smrlic38WqKqeFxPLm1cpgHtEDH/MOVqY
X-Gm-Gg: AZFdTZdWkOMzkxlCOMA//VZu7cFa9fvWVn9Qs111h4ZmgphASCkfdAJvOBsqeduOoQV
	OJoAzkb5fS1xxPwUzoTBx2evlr3h9auVYsOFcx5kB2m5Bp0UR1pjbm8GJ5IxtnKx+b9DGG+DeMq
	xoXDVlvOSXyLl33v7k0Eol0YaetgwAKX9kHq28/4dszK4dxvbfuHKk9/jkemwy/hgfFxLUMUjAd
	1S2KPpd700JPXFhXrt8lf9zTKZgPX+hdrQfmGL34JrHAs6YYiJlMIeBKrqesBLEsvbamh4D0uId
	BfY3z88dd12RQYMN+qdJz7orZ6YKDFdepTs2b2fB5su+/nTjNjpaF8LW8K3Kiulfk6cijOULHTk
	bgQaJy8RdLn4aERKkoiBbch7cKhucLFwvpLYzwQoz5cJK4xDjcp4D2iVxXuZk8VGjB1tpyLiPml
	qYoJB/4e92SQbbEc4rLu1pDTjcBzON39Vu4hC95QtpJneAidnWwOKGB1rZ0i6dFeBJQaJu693x5
	SQvE3+gcS+o4KyQ3FdHiG5vUgNcfbWp6+KZK0d2qQtoZAcYh+1AeVHBmc4RcYH1zRGeSe5oce1g
	skUU8PCtBEC4HLgvRfCQO/xAl+Ii3rniJ+1C+XWqnLg=
X-Received: by 2002:a05:6214:1bca:b0:926:a73b:e885 with SMTP id 6a1803df08f44-926a73becc8mr158869186d6.48.1798856154620;
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm285001246d6.1.2027.01.01.18.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:15:54 -0800 (PST)
Message-ID: <6b385dda.b315ee9e.286b9a.3065@mx.google.com>
Date: Fri, 01 Jan 2027 21:15:40 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ALSA: docs: Fix the resolution formula for snd-aloop utimers
In-Reply-To: <sashiko-outbox-295131@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com> <sashiko-outbox-295131@kernel.org>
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
Content-Transfer-Encoding: 8bit

> Does this formula match runtime->timer_resolution on 32-bit kernels?

Not always. I ran the arithmetic of snd_pcm_timer_resolution_change() with
32-bit and 64-bit longs (a calculation, not a test on a 32-bit kernel),
for periods of 16 to 8192 frames:

- 64-bit: the same as the formula at every rate I tried.
- 32-bit: the same at 8, 16, 32, 48, 96 and 192 kHz. At 11.025 kHz and
  its multiples up to 176.4 kHz many periods come out too low, by up to
  127 ns. 512 frames at 44100 Hz give 11609976, as you say.

> Should this note the 32-bit divergence, or should
> snd_pcm_timer_resolution_change() be changed to 64-bit arithmetic?

I would change the arithmetic. The low value is a rounding error in the
kernel, and user space should not have to reproduce it.

It matters for patch 2 as well. For a few odd periods, such as the one
below, the 32-bit value falls into the microsecond below the true period
time. A program on a 32-bit kernel that passes exactly that value works
today, and patch 2 would refuse its period:

  3565 frames at 44100 Hz: 80838992 ns on 32-bit, 80839002 ns exact

With 64-bit arithmetic both sides agree and that case is gone.

Takashi, Jaroslav, unless you prefer otherwise I will put a patch for
snd_pcm_timer_resolution_change() in front of these two in a v2, and wait
for your comments on the rest before I send it.

Chase
