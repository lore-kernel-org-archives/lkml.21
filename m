Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435821;
	b=HlmTJNUfOjDWaQnw3FayqWMZHNF5Wc4HtbPnuk/xMmXS0O+d4ieMq0XeTxIOUN76EOUK
	 r3RVxDwQ2DcQpIh4aKSO0e59/dnescpDiWhbx28bM4oVgulxCmjjAcxVQfUIBSNj797Y/
	 hotUV0dOCzgq2z7vmZG26KHWWCoqCCctjBkXcRanBdHSYqoMe1H2KJEp154OY4J7Uz234
	 49XNT2SwC2fD2lTDe6tG/R/OubgJltOcyicZGnTaV1ukHhF0SC2HCCgwy5Yen9fPgK7Ao
	 jtcr7dS8nPz6IhB7GfeWOhfj9iCf0nGTFNKExO5o+U6/t2ocY3l1L6FN0+iQEzEoPIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
	b=c9D9RTOWn6MXB+nc68TUJxM47vSJn5mAR4bJleuaLSXh/HNh+5dIySDf7PxEJUdaxZVz
	 wLn4XxkWHFVHWyFryzE6jGejOsVzdGYjNwdM/CXVz6eTE3cDon5AyG00/7eWPNTsINSvW
	 K3m9mCsjBt0eG51JmS3BQywCOwfqAU6ZHD9lbPjvgynePG7JC4qOdpHqaRaadEZR3Z9hX
	 EoDOvUPqJktQmaBuwboKYxOj8AD9qhKyiLEJEaVu7xojHmhdJg8CUIFLJDcX+7bF2JOBc
	 tZ9+dBionSArc53bsF8ZNcoMgAt3bpYE4ZGBY8jfWIGsirNxNyt4CTkwmEr22ANrgAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B00A606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B00A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUa69mFZ
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c00c727a26so180757e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:43:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435819; cv=none;
        d=google.com; s=arc-20260327;
        b=gWhSnoE/Bkq5yN7/9+5/9e+gi00DNNnSllAsoFuaiYxIscbTFr4dryuL0kxZ/sOJyx
         hU9X5Qt03D+DkcL4yasia7KHwTV+o6HyaQINVgiRgoFjdoSRtUlC22lNg86HgtEPOEUO
         62KUf0zZW9jMCau9JZA1nk+oF7iEipSI3Ayh1MKrm/oOL0zCepeC6LYApw+cQiUJXbVY
         lDfX2TtuS7lX99/jpRPLgNo+ojtKVk2B3OqSnY7zlAxFJOC5hCdkWdiwoQkXcbLPVPaL
         nC7RlT9ncrFJjmazajbSSzOgqg4HR3DrNyRXMV5MqMLmJptbNgdBgll2iMLH8Fmib06O
         2FnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        fh=DJ1PzZR6yITUvRn4vXsib8offZO/NGa61UDALqiiaIc=;
        b=GMXLFJmpAXljR+MvCm5031MV5rx9fTgrjiHilv/+hbDUAsjdFwOXLyLW+8hoho1aAK
         kVK3IFa4nmCcNH2vfzIGdra7w7tAP6MTmLf3yuk4bpRq5Er+J8SR4qj40xAQKt3OAeFs
         w7tXWgSfoJGXqjsZ2+F1ewgfuUE6jng6u8c/00I1UFTDjPvQGx/vbbQG1IO/eN2/3hpr
         hPJCiHSmb1xX8ShWP7u9Zqw1l8kK/ZcQwU2pGdtvXwpfOSMnK5wJONP/t8oIw/uS8T8J
         FRgjqIAwzF687AzJS3UNGs4ViJsOFQXb+ckbANlq4OH3fj7uHyUhQunNDUNUL0k3AOCH
         NTAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435819; x=1798040619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=tUa69mFZzev9qxHLjLWyBrF099WhGHOcibzm+4J8mLSVFYLxDcXBMn7pFtdwK4UKSc
         /U5Y+y2vrdLt6JmQKp/bzPBQUyl84A3l9aS62ZyO6/HqAJO69GZuc0vuWVLh/VIBluVZ
         eXcGRvcuuRHJGVTwu6GAJfXPhGqE8tN5MKLN5eGw2/Sjl24UfUJUVQF0mMXi9ioMRTST
         mYlMSAS4D1xVPH0/Yqe3UdCi95NucgvXOn876O7D8WX6Y6uPqI3n/AqP7D/roy44q1Kk
         ang107t9MSIVzYCl9nyl/BypKsXcVOCE6ae3urFaIUAX1rKWojNsZYUioJNgWqc6U+nB
         WqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435819; x=1798040619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
        b=YwPKOzefy62qfjTgABBaUSPTAx7S51J9WFVTy9FK3LbwXHCI5kQCArAR+Awxommc8O
         VOPyidBsGavRpJNqE2NPfeegpmjfmbOg6J1IlIH3Ozszr1BhX1Q2zki07VJKcZzo9+Ji
         qHG2UtzMfjbHIuHhJUyDbWFxVVOmzhB++OSiJ1hmbO+E1C4doFqX+Zqa51bM/nIVsQZv
         AilHf7h0djb3IlMnKFsLxBc9xHzcdT7IgX0YrRUJhi0padrv2udYCpovKnwQoj9uKTJr
         nReOQPnkS+T0j2MPaMO6b8YDAuaTRMJe5mm1n1Pt7HUupW4sniBS/MAZKoJE1HI+wo1v
         MXew==
X-Forwarded-Encrypted: i=1; AL+hErEbB8Gw6rsTs+Lq7UI1TI3+SHG1V1jZcb+cbErN6vTCNYoR5qwXk+9ffdr2DhuekXfiUXOCLLWyO41VKIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCjXcBonrNYNCNOjrWCVgjLsFKO4oUq3fJ1t/dclsqEeGNkFS
	1zI5530VQc+0x90bdAu6pR8CZ2VRkRHIz7/Aahk5v0GTcmxWmIbYfHYjpOObeeSIKebeAZ7fw7z
	HWEPF3OZBLxoJaz3nzYHbg6A4cr99dzQ=
X-Gm-Gg: AZFdTZeFOpBtMgVFnJXJ/uBpdQmFiZGsuOxDMr0IiqoBrX6R+bUGlG/pVuYD8RiJsWo
	DlHcARp2n15juGHncFuwTh/ihInDtwf0yRWByae99DnsLSz4XIdOKGmoH11bR7RTu890tg3dttW
	6Nxv8PZ0DOQJ15ou0lPU07HKs78dTf9+/LLpf7QRZHAqQIDbO2zedRcVwWaA7XYa82u+sPfs9iu
	18YoB2qQmafHJTI+84CzHvH1U1XJ5W5IN4PSG3W0gMrZwCRZAQ2EfJ/gidKMuLjfwaFM0vIu7UZ
	seEAdLFAhdrcgg08jVpuPxgGPfxvA3jLIb3apXqAXqZh3eX51QOR7rYMbSzE08lT638DEq2EAPT
	YlVIdLuOOPUB+MIdpYmvJdwAOzgw4AiiGG35XrlEFn7nWeMHD0XzaRai8QQ1j+D+vK9m6xWV4sO
	ylcQKIMrAxoCbpjoUArrPFcqpjonnwlupQ6MGrT94ua46ygBr6WSnpzEwDI1jl7d6yL/3e/GzTF
	q91goROKDGw1Bx8s0sOBYlwRdabdVFYpNF0D/yVS3vv7l7hXaNm5vaIZqT5lK6HGds5GsN1+HES
	4uWBPM3J17Hy6wrSog==
X-Received: by 2002:a05:6512:10cf:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c54bee148amr1121892e87.3.1797435819122; Wed, 16 Dec 2026
 07:43:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com> <ayJVeOpTX4WHNHdR@houat>
In-Reply-To: <ayJVeOpTX4WHNHdR@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 16:43:25 +0100
X-Gm-Features: Aa3M54rFxdyWy5RrlbM3HSHqwoBC8Fg8fEVSjXz61lKPjqlFLrBYGymz9Gq9Buk
Message-ID: <CANiq72nAY5z=SJTVr3YQo_kxkV+Okrj7JVNE0hidBrjn9hENaA@mail.gmail.com>
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
To: Maxime Ripard <mripard@kernel.org>
Cc: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, rust-for-linux@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:17=E2=80=AFAM Maxime Ripard <mripard@kernel.org>=
 wrote:
>
> I'm a bit uneasy with duplicating these two enums. It's not a big deal
> because both are uapis and won't change, but they might be extended in
> the C code, and we forget to update them in Rust.
>
> Is it something bindgen can deal with?

The duplication is bad, yeah. We have been thinking about this for a
while (and better Rust <-> C `enum`s in general, including
auto-generating the fallible/panicking/unchecked conversions):

  https://rust-for-linux.zulipchat.com/#narrow/channel/288089-General/topic=
/Enum.20handling/near/392620696
  https://github.com/rust-lang/rust-bindgen/issues/2646

It will still take time, since it even it if lands, we need to wait
for the minimum version to get into Debian Stable.

Meanwhile, I had a workaround on the kernel side that catches new
variants at build time which we could revive, but it requires a second
`bindgen` pass which isn't great:

  https://lore.kernel.org/rust-for-linux/CANiq72mgeVrcGcHXo1xjaRL1ix3vUsGbt=
k179kpyJ6GAe9MMVg@mail.gmail.com/

We would need an actual C `enum` for that, though, i.e. not `#define`s.

In any case, I would use the constants from `bindings` here instead of
the literals.

Cheers,
Miguel
