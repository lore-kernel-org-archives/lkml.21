Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144589;
	b=2X7wYdysmDkDUwjaYjlntGzy/WTNrhQ0rdXEq6ICnny6p0OdeOblb0WcG1b56IQjW/mM
	 avRuR5EsftuBQb+5juuPTEX8AUjEGskJOVJI4TcWjE7coxbpXXXe2N1tHdGfm1ujFYso1
	 o3kLj49WrPXtoMmdT1J7Iq684pjw38kd3aOIujJ+6mUEPH/YbNYSRS731ZBv5ByPTqc9t
	 sluABowa1lHdarmLKgrlBAtO37SjjwWBVTvAHFxKsmwVc2gTwMIThgerthL1qru5CRoBO
	 Ss5afaJdipxiavxv/uNZGQMMn7E+GW4ogv/F7XAHD1+Y1BE6IBxyVigXeLF3QFf8ccA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
	b=wf4/Vso6Klc9yepqTX4wTVwxPvec8139pC8AOG4XzCl7pLVYQBml1aDmoRh/qd4mY/pT
	 HxHOKayOa0Z/jep1SnneXJV+yUd4g1nvZPdNUHLreBM+p+JP9/oWAVp36t6z+3zEpmVK8
	 qC2Lh2iVshgreg9KWXLqc4e8HfpL5rD36Zg5fXUE5OzHcSnNU9uls9mX5R9m8EI1LAdZR
	 U82I70FdaM847tmwx4WGuSGJQQ8OuGM+E4t5HadciqSidabGkgTcgM3cashBJrCx/i6n3
	 fA5IfD3G8qv1d2vWNr9eLkvE87z2S5yUCRo8oEcuYvPPVU77pBiPz1TLDTq7VE5xSVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtuloFyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7165A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7165A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtuloFyk
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae10409ceaso12087711fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144588; cv=none;
        d=google.com; s=arc-20260327;
        b=kEkOdTBl1mUMgFFiIpIfzrqQEysZmX6xK38PsK2LaH0fFHfPwGOYo5jY2FEUuUGCEV
         i20ayD+SyKjt36wbz0n7XSKCzA5Xqqd+pk1o0Wrh8tDqeoq3+OJTBTk3uE3P9QinJIsi
         h8ac09PyTtMrnRaspwOB6t3hBu/n3BG12dmdhuzskueR05C7HbM34pPXEK7iIq5eyFf9
         u+tpF6Bj+W+4bRgn+Ku75uoG5wsnHoJXvApFpUKAlqMT5OrS9ANSZM3EC3d1JnG4w3Xh
         mPMqCiuc3XJ8N188mE3UGoLBMIErTgyXx61yoHe9KDgh3fUQ+EIL5Nv/WnpNRBjFc5PL
         DsXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        fh=46Sm/nMNnuAktypTJBlBpyi9FF6nStwPp9Nem6igJwc=;
        b=ckGN8udo45ktTdDgRrgQ+kzYHenBxcr6pznW0IW6Txj4y4J7omoXk07t8t6REGdv08
         tXVVL3Efo262N7gJMWJDdApzB/qFqbOgjRJ0hL8tSu4kIa5NgtfNtq426nHQNHqq+rkI
         5gBs3wQxHtVHZJlFl869h89ms4pmrTglno0BYZZL83GD21zmkH4dsYzbeIGHz3vxya9r
         yPZehuxt2jWmM8B74/fCk++rqKgJhn24DR9N7dT5i82EwQx4X2W/O6ujY8j7BxS/N8kc
         n529jPtGw+BhgHNi3i2AgsnkfPXdFN3zvkOuBYqRse2cTjHXPEIXZjQylDZDN4QOjjHl
         DY/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144588; x=1796749388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        b=mtuloFykxwUbNQYjzijZIxMhHb74RUc4kUQkyUSkNteFeqJPanDnPW1O8ixopYfeRD
         sbOhOxh8JCj3/TuF60VcMVItob2ro1M7nCKms+4EYkc4VnQkh1QQr0enSfGs8GNp+i0b
         5B+ZNbcFrCyyNgCBK5fvwRhY35WcTA/ODoSZx0gchqwv2OFPyEvRn7sxslLqp3f2t4Y5
         U4F6MiuipaVLJVXkIrWzwzj+tRMLHYBRWFAM0QUfdQiLymi+YCrcRKTy7QQtZQ/0We9B
         RmDgSNrmBKGISuUPnad2DNkf1TiKFM+pJg6W2rptrB+CZlcUU9KGY3EPZZBW1MHNps6o
         ZY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144588; x=1796749388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VlXEBmHZ1NuHCH3uMVduwI49etGL0OZfr4Zfw1zuI8=;
        b=QCj9CHU1cHy3kbnUH9b+to2snl0z48YZ966XWM5mFtCqXIXu8aHwXlGwisQ8Tx/Xy6
         nuqGHIqk0Q7azEyQpCtjZ/S2zNFju3bZxojCISeOF/C8OuqGXFHN1zgkd538aH+oAJAD
         sF5SM+6Dn2Bh0mn0Hp1SFWP1A33VjgMA/GTfNJMBKfg3NW4AkS/Ff+YijIT+xZf0seEk
         7FaJBwSBvLPi+dF3Lt3nOzT3HFFTOisJwlS59L92OsPllUGCKqy6U34HlR0lKIjMhNYd
         XcjXnyWHN1OWGRQ4wLQKy+x1wH5/c/DaFVmpNjEz9kFQ+v3UnqX1dGxkv4pQ8h2siJSJ
         TdjQ==
X-Forwarded-Encrypted: i=1; AL+hErEuzt80MDY6j5rBV4XiNfuY1X1LPiyUEc9Pb2gta2NqZg173F0a1GcczQJYq2FlzbRKoi2BTRprGtV1vlk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LUTps8g0+Nus65TKOJA7+bcL0OHdN/SIsfaQX+gudZbge2NPV
	I+FMhV4jbmNTmf5azFN02tG43tqOy+owmkL8EDjYfBgFBfWLy01tFgoSuj1tuFPaNg276rY0e7e
	gPdD7Z1lkO4C5mYDjj315XJkpYEnEDQE=
X-Gm-Gg: AZFdTZeWio1Asmf/L5Iqt2LtsXxh/J+9Y/+hS7KhH7FtnVrQbmq8UsfS/i0YkE+ietq
	S5rSeIER0688smqn5bRrdEhjZYEYk5BRmPalnWLcoCTTWYAbtCEbieNlCdoDMp4IJJTTi0U0er2
	msoBsfsbQMAKvIz2hCpsyf3cSVFAo++Oe6NVz9df40JnUzMaNSn1vtVd03UOodVhtHCf30V9TPg
	06IVEHNbWmwvA5P3ndqVKqvINokxLzHAoNDNAY9hLEcly0KnEbuAM/vJUOfVJie8KuZbbj5PAmz
	NT3vYczogZLjBonBtTwPINwh0dAetDxdBmTTBD/5qEIHXEWdCbk2zI7rFxfcvBqLSBMgqhObS90
	Pst+jUwPpjigYQmBDhfI824kzNbXjA+UYexZC4MhfUrR3RrMyw015hp5eLMCRXW243ZRvuhTfeu
	U1gkyz9orXdajA0fQkuJovG6tKxQNajCy5ohwuAxX27uHPtAE5hQ60RVZQcZl1c+JorI0nJkx9x
	wkrh1FR5/g4TeCT2bMhm+3ik5Gf1tVyHgK5z08+XPhIbcu/cWwtBgUuXqkTUtG+c04jfWVV
X-Received: by 2002:a05:6512:12c7:b0:5bf:a48b:7827 with SMTP id
 2adb3069b0e04-5c1bc6bf385mr13252526e87.2.1796144586132; Tue, 01 Dec 2026
 09:03:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117233901.2212899-1-cmllamas@google.com>
In-Reply-To: <20261117233901.2212899-1-cmllamas@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 18:02:55 +0100
X-Gm-Features: Aa3M54pIDFZTMhGhDJGSORq3GGh2-ROb1KlOT02MNs_A9iUjxCeS5rGZdcS41Dk
Message-ID: <CANiq72muAdzV7tQsm852saQjuCOCR=GfAwjwLXnjg9qoaNMPOg@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add rust-for-linux list to binder
To: Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:39=E2=80=AFAM Carlos Llamas <cmllamas@google.com=
> wrote:
>
> Now that the legacy C binder driver has been dropped in commit
> fd2bc059ed46 ("binder: rm -f binder.c"), drivers/android/ consists
> of only the rust binder so add rust-for-linux@vger.kernel.org to the
> ANDROID DRIVERS entry.
>
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
