Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039312;
	b=xRc9lfRP8Va+qv2OFelk+dOo05yT51gjRuu3FBoxEafINNgLFB2tHKsiItE/691LbnZ5
	 BhuvF7R9UGrolMtINW8GUXx6fi1qpCpnfeL054I0otJLQADzo+B0NpeGNOtlA1ZoM1wOv
	 Cf5vZLVDwYf1dQuh4iM3PVHP62i1LzPWPVNpt3EfM/kM0R/PhF8NGrJCsAuWSQg1l86h0
	 Sg041TyGcon3/U/iFt0hKX0T4a3nNZ09idZ5hhkAso8Ad6V0QJuV2uN0gOxQOXKLbiqun
	 daie0XGVMue5jS89Z4315NFsr4DafxvU5+5YGiNuQ235hLpFlRK2vh7/PXx0IWXPX9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
	b=UbuENwNxxbjpwsn2INglCExnZD0jbGQJ21BgoV1j+l8fztxvGuuP+cinvNIrdwjRfVY+
	 Jng1wRiq3m8GyQmWcUe/cHqensE1NGytQozT1l6R13oSQ8Kvn0lXzHsGIZmYsF5czqMIL
	 T4IfgsF77IWh6sDfckDNnHka+pgoadoinbaNAoVjLluvbfMgswKRo8qqchIw/ZrnABRte
	 sW/SHhmT/CVmWwN6stpKY8NJgxwVwN0eM3hr/xm3R1U4ghYkDiQ0fu+JjbQCMC4I/SkvQ
	 HvQuKaI+64deedFY2y5LvQEOI9eCuQ6CnnJVLIvyelDiZQPMCzBNdXVBseFAt1rz1hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAK+CJiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A1E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A1E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VAK+CJiR
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso7825851fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796039310; cv=none;
        d=google.com; s=arc-20260327;
        b=kmMAONHFOUZq66tY6nswzR7T1Q/5fqbtpxSY7gDx7fYFIV+uhy91sRCjiCRa8vveIc
         csCLIi4+8udevTKEJvAqE7WS1AAjZdA3ghvBdDZIgUL79NH32FALJxVMzFosisxSBKOO
         y3qFzeKKwViFie/mxu+aoa4ys/yVJyEX56hklzS1DdPqkKGOU20DZdv4wHMRwy431EFj
         j1LrH/fJ4CmPsdKM9JuizHCXNevOJ2KWbf/ViTpDQAvwHZK4CdxIsoT0WfwCMAa3WhZY
         tW+TFU7neFW6Y/iLQfniigjCi2j6nBj5kTjs1gvBB2I1EndUAIoHcI+5dvPVQoLuCDK4
         TKUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        fh=4H+nLiqfyTnt9goGBwOm8cnZrrDyrW5vHTDiAADzLP8=;
        b=sUGZxqFOqvIQ+u1X+rNTfywcsqBUxlO3UPYm4dkhR6wJbxyNVYo2u+f9J66vhtU4Ft
         GuMwJld588nEmqrPGZEJIJN01qsg6zL6aQPV5PnNgwtoko8228wBflE7gaA+SOXl0j3c
         O9x7C0lrfnrm6IWtX10suUDXqKHKUzkpedQgc9Qvjd/1UB/GHHqdN4qu6jKjdrYhklbs
         SUT0b+VKhdKf4f0f5ruPQt1WYktg0vjFu3VKP5gp8k69ZCAeXhpeOu9W5accRyXrVyGG
         u+1i0ttjxJGnxuQXy9aWFBteMHg0m7ozjEMsO6XHY6rXlYNyOTrlVdvK9+RFAqEefBVm
         kGxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039310; x=1796644110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=VAK+CJiRv/oowDvG+8UTVhD5aTdNKfgVkGFDkI+iqiO7aH7QRhRNYyGwyFCbayD1kl
         eUQn0nUI4FA4Y870fQx5fUc5qR2OP06yJ8GI/czfc9hWqJWc8srPEEvebFtqX0n979D+
         q5c428miDwKhkST3URU7kU+phfAzr+xcdUrjTl5LCTDoLZx06ExrTnGbmBES3Mym51md
         ey6Yc6HXFoJh9oA4RRZJZ0OaIp/wPZb0u/mzucNMIryfg6sMM2EKEzcBAX0x3Cdrk0+6
         dOdC9D8Wcfjc3zMAYj31Ypa0d7CCQAcX1Ytpd9lOKJyrHP9lx5UriISxiV8asXozyMnU
         ijrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039310; x=1796644110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
        b=xaZ+yhSvW+fEzA0Rau0jgdbzXuz27RrHAiQygIhQMewjSoZbVMWhU9yG3LqpeAX8bO
         oDCpoKkaPydfQc/kuFgEBmbou8ko9N8mNLqiNsu8VW5TyuaE1110plzFbp1d5iz0oqwy
         sOSQ4cD4jxBBSA/qtkvlq6lnjJRN84tkZAoQeK8Q6KbedTFPuAq8JLpu4PM2MSdVomTs
         93mbPIhX4UGF0xqmMikA4Wx4YGv1WXLS6ue/zqDAFJOEj7bBMZZTJUBe0L+t8WAREmb9
         TwcwK4lr5YDOrZlBwxukQiLPktjVtN0jzHkphUj2UVHM4SjLN3+dhAfk1fWfAZbn7TZu
         AW6w==
X-Forwarded-Encrypted: i=1; AL+hErGwA0eZUJDpxW+wMPNaMPvRXw9PQoxrSU1tWs0xR593I2ITwa5QAQMeyfTrXlX+ez7Q/pLGHbSu8oRpKkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eQF8NJfOuUq7Vi8yPVcpv4TeOc/eL3I/+dN2L6eWLOjhABZKd
	2YSFYxPMdcYwnWxwvF6S7rbkQAOnCQNzFmxwPw3blV87UO863s1Qb4NkxCFqs/6JAWxoixdQ0OB
	XVf0zGcjHGqzlOfLqgHh7UAw6Z33P/og=
X-Gm-Gg: AZFdTZfvDGeDrNFGfFTbkn/hAsmNc2MET1f6mh8YxilDR9gOJikU7G3gKI4id0GuTI5
	M0Xa1M6U1XRvrgX5ZQWCbwpm5gzWPmWIgmJWHQv4/ToH3EwT+NSRZRAqLmoxW1klySNnhTez9WT
	w4YCOt10WuNIIjOTCh0Y2TmCiJHVncAd5L458t9Q5L+nr9eqWvZMVAVKOO7HDdF7Y5eeKT0Rk2n
	CVz2EfsJHErsSbj+xMuZvJArzoBUO5/ycdtqfpgwuyfCnjNV96BoDTLw6L3Ep/29lfDXNbXSmhb
	DXiKI2pEEa1NJQtqT3cCdwgzaEAlDS8o49cWSV5CmgYh08Z6gCgb//OXY8AJgq0SMJCpbJ1iVWH
	IZvIzRSJey8A+ugzscExZw3mPo+lIBX2LXIfT/kNoiNEzVgZkV7gpyADFeOqeVAoByZ6fbK7NWA
	QI9nLVjFpJttZ9zal1weLbYv1DKFxJUDyYQw9SQilNARjNv9gf7YRiLinkNIsw6i8XoAoJLglon
	GkCjVe6Z0W1q8n+KkkBtt0RoodGKKbNsbZZ5yO1mOoG0/8U/J52m5Eafv1UfOVs1GvtZjuxCouE
	+B7ofAxbGKK7MHw8oA==
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr11832180e87.5.1796039309393; Mon, 30 Nov 2026
 03:48:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com> <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 12:48:17 +0100
X-Gm-Features: Aa3M54o_04P1HL7ochbPYVpMsqTmcuFR3q59XmrYMV23jp-Sk3rNt0RznUX1BLk
Message-ID: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Alice Ryhl <aliceryhl@google.com>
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

On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com> =
wrote:
>
> While teaching the Rust for Linux course,

Without context, people will not know what course it means. Maybe add
the company name?

> integer, so it's not clear what values about i32::MAX would mean.

"above"

> This means that there are two ways of returning a
> negative value to userspace (either Err(err) or Ok(-x)), and that
> userspace cannot distinguish whether the driver did one or the other.

Yeah, I am not thrilled about having two ways that look different but
do the same.

Cheers,
Miguel
