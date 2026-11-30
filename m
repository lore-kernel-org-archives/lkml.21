Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796042038;
	b=Id2iOJMgu+9t/IzPcqiFp75XOPOxD/glJNejeE1gnr4xfq7TEfvftB0C4jzOUuIbf808
	 rwr4Sh3TUGhKFg3dvCYh+CX1Y6cnvozeuy4mnqXuwEvz6L0C9IFZji6gicBUvXJ/34BpF
	 U9Fq9COHF9PairsIUvgmjAlFow2mM7laDWZjVkxbqN8UN6DWYjJYnyqZ+IT5jn8PjtHep
	 qb8PnmDq0lMUfZomMP2XyoMrd2pMrshTJXLt9AwY4kKPiC3BKqOEY7mD+KDVQ7f0dq8st
	 hwUgipnSjEoO73ak4yPHLG11ylfdSMToY5iYd2bLHfxwdajddERH2u5NriCFcF/YmgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
	b=0phdssR3lqXQUjBfQHL/IeTEpDsWag+FFFtcwn4xYSx2I6TRIv2OF1dlLCuU+0NpB1mY
	 EHjTM9RJxeXuJJR8CSzN8wAUPR6VCUy5PhZS/CnTc2MC2G95lKutXAsP4pE6nvm96aoWm
	 /yZkB1JIsIp40nBN27r/CY3rGFiCeFPdoMeKeqTOysEBbSUZoRH5X12KHb9mf0IaIHwPr
	 tBCpo1osW27/PfkTBsKH++P57WvP3EgbNChw0jYWlRnl838TVApbnqNTEWkhLkc+3Pfyb
	 SP71Pzc94jQn1UHIenczGqSzMS2HG5jasUa+lrF3Z0VOVTZXyyQ3RBCemdMTk9+yEIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FnpcgiM4;
	arc=fail smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6AA606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FnpcgiM4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so99266555e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042036; cv=none;
        d=google.com; s=arc-20260327;
        b=ZOK+ugYdDR7OSrtS0Hd1G9HquiE5/5Qw3ewstRz1RHBv/nJY1ca9FU+TIki1zRKQWH
         XMTnGBrutp4bUUh1RSOhTNIs3BE84N7gIJbp38hjb5Ubs8YhH4aEs+88IqS1/4lesJuG
         VHEkDDupgTURNXOmjqPTTYErYNGleTXPlvHFcQR0WG/W9Avg/MA5pb167VewE82HK7Rw
         lTHuvbk/AonPniQ0BbM75ijdKZM/n+P0KLUco17Vmcp9GXeZO32IiIYW/AZCOuEPWsyN
         RbfNvCEybUZF6Be2UNP2UvvKNI42P4xgn6P0S+eshi8Uts71k44qaQNWKLAFbn+gD7Pa
         5a+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        fh=xc5VGS1FrOLZKgPAXn0xShBuwcIcdYMWQqK8fw9thuI=;
        b=BYWnEC114iv5d++8tgwk5CBYSrYz6tZyZg80X8zOJ0rHJAke9FMQAJ+AB6EWr8MnU3
         PA3NW7P6qYSePwevwSdGNam4fjv8aJzu7DbBwhaw4Yl+rJ41rR0ZhKx+2g0jnGzY8v5i
         PMiEcA2gdRQ5eCSf55Ifohhtkg6p4iEvCJUkegH/8vCWEFEofVA1P0x1ugMnZH2DjIfa
         T/AP2UTpjn/FRJnFEwu95nuEONwosGlqlTREmH5P5F/HxHAced0YIcfOj97f7KAnCNpS
         DmzAGL4Gmc9/HR8YNLGjB0ybgWiB7K5I1W1V23MVPMpodDknrnHoZ0kDbt4HAyf+/EX5
         EH4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796042036; x=1796646836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=FnpcgiM4Q2GquGdHC2JuNs88CQG4OSIt56JC69DPdNixo2sfMEYPebwlDnoaYchOuA
         71EyQH3CtOVs3gX7944ZwtSTaYd0/FXCzNKyIkXqmNXFZIPWD/pdqcl0o1f6ZHAsDzJ5
         67JSJt8ipPkUr6u8cGZyZxHDm+++Gn801ZnNBaaN4zjBxmCmf3Ot3zmHytjS3AytJtkJ
         URQP4s70e/D5j0dHG+v3L8iRYkihJho1va7cBoN/FnOJRs7WWI6Kwdxw3R/4d55X9lAj
         NBZQsYAZ1RYdJ/mqc5ZPgkt8XFYdoUcLuQNiUQ3vQJOoydQxah8Ns2Dd9DzxeFNsEStC
         A4YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042036; x=1796646836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=1ua+YUkcL21FYdBqVtGrM6dS/I8YkPQoTsdR3CcA61WxEHMEzRXOdNTaJVnM9nTPBd
         i5+PvSL/5SFaZkGHJ0/1GYEhRbZwtfxDbu0G2Tid9OBHXxfKO+aVhT6FpU7rHEp03+L9
         9b4VxuBK6+wfc9wAyJI9Iw7//hjK2d9k3SyFVbEp9jGCifHuoz9KAeprIRUCdDadB7/R
         pBmB8L2LoDLWaYHhRCZ6HHdiWkYs2V/zJRcVDgdPHo6f/Ax6t4+gNf5rGYEuQk23oILf
         RDVF9i/LZ6tJm4eMObnYTdbeKoVwQ58ckdZfuLGBVVTVJ2lJjUXm49/yVY/fjGSvlaT6
         Dldg==
X-Forwarded-Encrypted: i=1; AL+hErHvz8+ehSmvVafzUqU18SMLsdH2jViFguLQSOMzj4X2cQ5FxNWi2k0Onhfw8JBwkgOQ5QhbXuZauAfeajY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/62cl0BBRARyG8xPWl8eDf/vph5bbDmCV1VQBHcXrvgzVM4I16
	nD+a8l92/qlmMnGJ/V8ZYC6YwxHjnqLMt75+TCXTp1AUjX+JxULegYqkYN/eJn+ACmhuliAlHmq
	jbgmb4EGtpOij7WuP9oEJdXS7NyXPNetP8yvtGBcP
X-Gm-Gg: AZFdTZe9gnlnpv2HHdx01BwqrYS3+rnxn4wbAnWMmf4VMW+t0oPSnbHrT84gkeri6KB
	wTCI9irKWaIfUIXP9eNs9zEf08Z74Az6BjVpEUBRAjzZZRlmvONQGVPhAw7QvcfM+lZHe2EaGFE
	AlOu7xlexfKHEcqC9oUyclYoCgZI6+p9ADSJDS39ktJpyOStdc4Wf0a63g2dDlH4uMVpXdZCEhD
	icJS0xOdOesqAJOy/D2S5a8Pvx5PBz02NxXlYOQEivD22ZUISJEFvu95ue6cub+vw+FRA1PuL5c
	8l8Pukcrvr2T+DP7ML+taotHsePZ+OWIIY3CWySkCbaaD69WPHBjSHuAYJoVVbJ3L+lBeuq3J9H
	W6llDAbPp9pjGHUi6j+1Z8Ui1G7/LoeHaowNOV/Gqomc5mlb4sAs3OjnKW6FlSbbpGvWusWW/G5
	ndKJjIMZX5u/YURnziZMTbW7wLNTW4V0TJ0g8BSMa3lQmf
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id
 5b1f17b1804b1-4bb88938a62mr676919975e9.28.1796042036067; Mon, 30 Nov 2026
 04:33:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <20261130114313.GA41778@robin.jannau.net>
In-Reply-To: <20261130114313.GA41778@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:33:43 +0100
X-Gm-Features: Aa3M54p0Izt7lOhV8gqaNu8XvTZkmer9kHRxe9COyxEWLhGaKz46bHkeC1qR9tA
Message-ID: <CAH5fLgjHcJX1iOEYC4_7nnvxe=cMHhas_CpFq7D9RGTrYcqX5A@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:43=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Mon, Nov 30, 2026 at 10:17:44AM +0000, Alice Ryhl wrote:
> > Currently drm ioctl handlers return a Result<u32> where errors are
> > translated to negative numbers and values are converted to a
> > non-negative i32. The values above i32::MAX are considered erroronous
> > and mapped to -ERANGE.
> >
> > While teaching the Rust for Linux course, we ended up discussing the
> > above after a student found it confusing and asked about this return
> > value. Of course, the students knew that the C side returns a signed
> > integer, so it's not clear what values about i32::MAX would mean.
> >
> > Based on this discussion, I'm suggesting here that we change the return
> > value to Result<i32>. This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> I'd argue that userspace is not the main problem but allowing more
> sutle variants of `Ok(EINVAL.to_errno())` in the driver may hide bugs.
> I'm not sure what happens if the the ioctl returns a random negative
> number and not a defined error. If that ends up in userspace's errno it
> is probably confusing as well.
>
> Would be using `Bounded::<u32, 31>` as return value an option? Do we
> even have DRM ioctls that return a different value than `0` on success?
> If not and we don't foresee ever adding them we could simplify the
> return value to a plain Result.

I don't think that's a good idea. Too inconvenient for the common case.

Alice
