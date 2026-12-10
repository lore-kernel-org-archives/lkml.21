Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903853;
	b=LVWbrmvXi3L4VweVrrUCF+tPKh8KQ4AtA1PWG9+36Lxt8NsZ2KZolifOtAvQaYRiTAte
	 4LD11cMm1SHUlcziKnPcdaHYhnndYWNZBlty5euz5CcEkYDUMtDIgHNP/0ltiodWLElBA
	 VmSnkvrqG7lb74Iylu9gL+Lf+wmZsKSjPAunTzme5DNodYdMYECqigkuqSNxqSHANKfxG
	 Qf9DMGAXL31qy/0LXM+lZsiCS1DwXqQ0gTO4gjuyb/fidrHlZNB6Bmrv86no2HZGhmCTj
	 EmFdYzseRniyrzG+RQh7lenDyCKmLQ510er2fOgznEW7tL+Yu44zYSI4NwwSARnuouQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
	b=ToU5KX7sI7AskYABQPlVs45KPaYAvDZ5+1sn3QjUl9R9VpdIEUpiuNFjTJ/DtZp526IW
	 DRwFSRdbYlgP37aLNu0KP2DpX4rdAug5C2LgBowylIMLy3XYd4G4L5teIJS7uUgZt9zgV
	 kf+eI+kdTid65dZJKLq05SbRzw+OxSYHUwGepUVhy6vWRnbCdUBahN7gBb0FXaxRLxaKC
	 wHaTIKGqOqXMRUZq5KZ9SSWq7fN1pPNS4nhr9/0BECzcxnMjNFyJJfrX0W4l/bwm9GbRe
	 F8zWh2/dPm1sC2FtLNOTPcWG/C8ZX1KdC6N1+JQyqmnfe2YzWdv9aoGs2tXT0DzBfzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/pxxmzR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DA9606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DA9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/pxxmzR
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a0387fc6so101465e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903852; cv=none;
        d=google.com; s=arc-20260327;
        b=h4ws3aVE9PfdzuW8oSC5ANIDC8dXAiT5+hujaCqv+IpAP/Zu8z1swamguawCI43/SU
         TiwuCxuomPhs5XxWVrkqnuwvRiyVXOrQQ5CNBkh7ReRED8oNJX1BNKkmG7XMhmV/HMcL
         hv8tiBADI8RfthDI0gSVEUHzKXWuB1c8VScIJ54HCtZp1NdR1UksbHZx6dYKHnLvT0vT
         k7tR//zSFyGBRYIot5WAqfrd9rzoEQVldn0jgGEGf6BwzOlm50NJBWsbNISWq29Cafrv
         KKb5FnOpaTrb5eZ35XS0gH1gGpKfgGomE0qAxygGYuKPxdlWpSN/laLXn10liEJpVSBa
         EgmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        fh=Qerc0tRzVgARzDwfPHtS/u+W5Bpkguar6LTnrShVUUI=;
        b=kTfBTD5m5nFD7Wh4zmb2xPzxZWbDrRHFOHQZdGlibwK0XPdG/GEwsTNxkgyyFwxD6X
         BJ5QDpFB73+U5b3ipQDYFYivnql2GZoCtzLabANsjFUvDPjqnYvMnSoYu9TkjOv0XQJO
         DZsU2mSAQxiuMddUN7zVWZmtZfv6pMBpN/g6oaRJvPle76t4vzg1KLo+iHfchs1lrgqt
         I4SsrK4mB1KRqDp5SaCznp5Sb0kswuSeED5F6GvsfT9mu86HkkaaVZ+VAAWEjdfUpnkK
         pUcRxnDikF4nBqZCC/51QLKqRgJPH35cKZHCMXDvUWaMuAiiWu6lyFrgcwfPHc82Lauf
         T0/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903852; x=1797508652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        b=y/pxxmzRbDFbnrJ5qQ+YeyfvaXcYXMtS730l8T+rVjExwCP3qOYInYZWErtXsqmwIK
         dN+SEwRCD4KMctl3hb1Guhy68jWeP5uF0EZcuaCpT7BjqtzbKN895TDTSP8+Gzd8h+em
         64RNBHhehCJgqb0TWf49q2AO0Qp758a7qzrRiHxdiUowIW+/xncdsSSn59IaXuUlQ+KD
         CCKtL37AEM1BgxCkS1W8XAA9AOf4WO/bjRMZn2Q0rIzcAmLksr83gv0LZ6Frr6Z2Aqym
         40iYMkFqIRTccWpCtRlVr0NZJxnD1Oe6HoBb865V/QD9BSMMIIG0TJscnnGcn6DchawN
         a9bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903852; x=1797508652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1vBqZCuEW4vKuxRr890mMaO6JUc7vprhHaOcfHjb8A=;
        b=XsaCQ5/NKfM1t2rQqRWKguUR1oYqxtRyua8HCMJk8qFM+BhJJBSXDwWuVJHPN1hpd9
         G5KKtbnlaslsGkmoe2W9mYw1q4o5fCVJ6gh7/V8Z3YiinOTXIC2KJoC3bYpS8WFDP2TD
         eC32hQkHzOokREd7m1MyJy8ILjx4nrVuK3PNKnQzHZaNpkRjaA2bPLTROY3xwX9XUeBT
         FmmZHaSdYv8D2LtN3FnOr8Qrpv7Tu+7C9stQbQ0/iPoyWp+K73gC2GAIvvyt5eJGl1kA
         gKzTsyKmF9dJhu79Opqyn9Ul32UD+bQ/KAYJc6heQd/aGmGDsTBhtL8UMNunLHnhK6p6
         zfgA==
X-Forwarded-Encrypted: i=1; AL+hErEpMQ68f4D9ZCI/S8c4bGT6YnBfrieYDEEsirfeP4DajTuz2+v+uhRsyWibIHkF3vYtwT2uaGiGonBmpwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT2OtKa/I2LjDnNIZ11jlftrhgDCJKdADJoTTLHHjUV7WWv8Wm
	Vl2KKJa3FtUHZf2F9RNcMS8mV81/lRObB65g470yebP9vpobo6uJ4RTrhIs3vDOL7B/XhRg2FAp
	tL33Vidpn+GcTYO4T6giiASxHqh9jDWI=
X-Gm-Gg: AZFdTZcnxcSWhgvMw3AYGgeSDuuusoF2Y80MThmaUegG4gW3a5lXXrMV1Y07I8oaErY
	bPvE+YZdBPxYbNb4s5UjEfgJZ7rUTWEQJRNPDGs28f+CW0OAjBRxcBOMfMW417Gzqb9VgltJ1w3
	odFiVXZg6IrP0WKK2xWFzBJudtdrlNCfUVC9QUd+vecFYct54rJm7ouOSBrFB7kyfdLbplZNAaK
	75SplGe7pdACiKOoizVDXoZrkVZTwmh+YEl3klMO5jcK7SI0lVgh803msGuYF6S4GzPvnzsA37t
	jWZ/IM1bMa9H2kYPX59wWrbzSZZ9EUSVzefVUJvhv8q1aCtO+UWNSf0CvL2EAqgb4OX9VfzvWWC
	GDbOU4c1qIGZXii80q0Q2qus74OAoD2YtbfyFWkL62IOyze9aVZV4oQ/vVmaOXQzuuGinRs8FHH
	cPElNflYh0hjkCW5ugzfQXtehPH9VIvHIUgnji5qRnCMct99a2zrDIXUthpjciOI826pgh5HIdR
	OFHomZzlyMZ9m48ZKe02z8OmxbmTfRWbrK2MqmSZ1N53H6EB3oC1Ds+b5Y48JglKZ33qDEnKg==
X-Received: by 2002:a05:6512:3e20:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c3b4f6112cmr1718554e87.2.1796903851343; Thu, 10 Dec 2026
 03:57:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNCXBAPHTATC.1TJAHOTP9ITJD@kernel.org>
In-Reply-To: <DNCXBAPHTATC.1TJAHOTP9ITJD@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 12:57:19 +0100
X-Gm-Features: Aa3M54pE9-TamB1wzXbkUg64eniesQTg9cFg5JoBrAiSkCDEgDiYoHmDJQv1msU
Message-ID: <CANiq72nabCy8dU_aruAm=yrWwMjTbFm=798k+PAUeW5kvyprNA@mail.gmail.com>
Subject: Re: [GIT PULL] Alloc changes for 7.5-rc1
To: Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:01=E2=80=AFPM Danilo Krummrich <dakr@kernel.org> w=
rote:
>
> Hi Miguel,
>
> The stable tag alloc-vec-7.5-rc1, containing ArrayVec and
> Vec::{try_}push_init(), has been shared with the DRM tree.
>
> Thanks,
> Danilo
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/Rust-for-Linux/linux.git tags/alloc-7.5-rc1
>
> for you to fetch changes up to 0af3f653e1559e651c0fe143791a3e125c7f6a29:
>
>   rust: alloc: add a ring buffer implementation (2026-12-02 20:55:51 +010=
0)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
