Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797195568;
	b=kouP+azk9bSm5GtL6UnUdCxmR69H2EwAMyOh1BYIBtv/WHPC/kPEBJjD1+koTzeuvHOn
	 xCKnL2BnuMuU8CDYkQ6TwRDN+ZhOd7+PvMJH8zkiLm8lp6fuPn+AJEm1CksPSJk16UZb4
	 D2eWALDn7W2ii7Hn+PSv7d1Rlf9MNvwNG6trvENUQ8qLqjoUy7b1WhdWu7LiZxUyMZ7lM
	 6RTasM94Ztb/jCUMwBikeM9vX8sNtmlpL25voVhIwO5Jxo+rb9H5kgdyc5gMRdh/LYqQn
	 CWnU7GbckMV6LYkYBi2FP9bRqk6/XjejxtkHhjrnnR4d+3e7HrwQhqxyIiL4nxZaEJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
	b=RqTTAJOXP3lLiSKQo+Zwoi96yzuhmg+8nkXltvSSAdigCdHp+JCAWdDF0zwJ4l0FuAP5
	 wKarf6denSGTVwev9J4bru3tDfq7+3wFc9cMNFct1VMRo4DMD4xWMOcJUxSoJuC3A8iHK
	 te8c5oCa2HU2wC4uLUG+RHVQLf56f/m22hfywG022b4oy2b5H+QXaEAC6aL+N0m4JYKok
	 ZM+Ppnd2eP+mZx6SoC/ZJ2+uEhFasZWhjfrH/qd+BNN+U1sGbsMk/lv73rzED/17XC0+6
	 1htaKtNajnCisN2Uj2s8HgUZThSnsqK4JQoepBcSholQjW8CJzxSgSdxW5jxJstQZ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PG0aL/2T";
	arc=fail smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2B2606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG0aL/2T
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b02bf2d335so2354481fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797195566; cv=none;
        d=google.com; s=arc-20260327;
        b=DOo2WUFbewC5OoHhx0APFPA5MtHDtfVV2eC5LCQeiX+SqtCjceOB9FaEa1ZcwV3Otv
         uaVqRmERNlvmCXAPXTP1gQBCwGLedMbTzDdz+CFdjCtDDXZWiaUBF1iA4v3Ei7TstuIv
         7rv7M0R8zvUsRyuO6mJwpqm+69CANEzw2WxS1SDT+z59f8RQfXyCA5n0YtlRTMs2wgNF
         Co/kxlemS4jsjLPfCH/mIlZJWjC3gtOfiHvGVyhIbY3MqzAEVyUEgWNc28SZmXDu1EdZ
         3zfEeS6s9PUejXn9hG7Cr0cg5f8tk6kR/iyrznhZBc5Mpkn+y8g14hjeKwRcuBUsHxP4
         VIZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        fh=Qe3UZN8aAcPNoqbSL0iR7CHKI4s4IHilsD+6BEl8iTo=;
        b=NiSAQD0bJsJj/OMmxt7+VURHKnBlAR7/RkJ3LwO96HeONxcNg+7sk+WGzVEuGH6k9J
         a9wjYemJbLuY4PAHrrw8hKnrwyjI3pfGkyKFUoz0lEFohTtrjgjHfhQGJBSsxvADdH+X
         BJae4RbdYpKOGIieuqDrNB9S3bXqG7BaG/D8H4j7iE51DFxgy8YdewrHogvcQPVZEK0f
         SGukKUO+b21xSxcyZ1ehVGi4vFD0hqlOVJZTrRfvpmOtALlXbD3YfGJlqfYUgAyR2Fbs
         9J7334qkzGwrERSAe9C8H9IAUH0dpEmu97JGxl9x1v/lQ67Q55NgxpktumJE+0GxTbBd
         hovQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797195566; x=1797800366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        b=PG0aL/2TX+vqf3jwljC2xdReztnDbbgZL5qcdWekmAlVlnVAj0vRWSIJdazsNhbA3n
         k1VI2LU2iwtdTfN1c9vUS95p4R2Jfr4zXXMcnhOto8+C7GJduH5KKlmG2+h5jPXinomI
         y2bzgPsSXVpbjwBizMMfaueE/P7UqSiAT+y1iX9peRvuUtk+0jUi5qhpJI9m1h1aBe+u
         R3SiXAzIJopeJyGhDc7pkV1jwJclVfm13BGfTJUudEzLzomE3JPwcl3bJnzXlnOrfNqS
         frnEtcv3YjE51JZpIVildeSNpiaOUREv9bc+Ll8E+LuNrx/MJYrcNi7fOROdqqgsWOzj
         uWIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797195566; x=1797800366;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJp7ADZfOnkil8p7ckN4zAYeKQf8PxfOuAZcYAzFE1k=;
        b=x+vSd5+U6VmypP8Okn5KYYdXB79KiYKzkdZJPh+WW0oZ9v5m0/VhfHo1zI7fRkdrT1
         ZmV54o8V/aNYV+lORWxVdeaL8qYCzqBNb3raU0BmurA1U749X45H8lXdueU+0Qpkjwn4
         f5VDdhhp1gGeiSmdNpb4GLzSPH6iGr63D6tzJ5U/Paj0l3x0AU6LsCnKj80gnLuAnWRx
         8idcF/9h85Tsh6ylwW3Yd4hrGwZ49IDhPYWke36WfoQW6ukW0VfwyeDz3Hf+CfbS5TFE
         LykpzJ9BhCe/tWmOQ/dgVcaJWpyNBeQXGUqzfzPM0Ec3WNvX5kRSrctMdGYXTH1xZ5MJ
         pV7g==
X-Forwarded-Encrypted: i=1; AL+hErHOO3QCD3yXk7woPlwSWMOHirFqpDvODSrm95Je94tehZTNaEKmWFiGCpKwulCLmRXgMp+EWbVEZWTvMMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs5rSdrJsy7JuUds65CVV7jqH1zErRD8sXbiAii2wSdHgKFfxY
	KHYkVXVfTpZx0ItQdbZfV5PQpUo16VLGPTIqNDF2PwuEDiq1ThXeqe8zRjVdrkTXTfNPFvVl7bH
	Jd4pQASMfqsmywRISxG4stcekd1tLj/U=
X-Gm-Gg: AZFdTZfdpmuMq7TtTG2/pcYooj3tnCn+2y0KJdlSikRbKtwdj3LLKeskBMEjr6r1MGN
	3+2QgkxSUfC48OOPfy9BJL+H6ya13rG93Vcw4nLDJJayvaS5FZC0hZaOatU0M6wxcjY8sJGvRw6
	B6JDgjK25I05mUbyLwaociYQVp8/bB0XU6U1u6wZpJ1De+CZpfEjpaPFkIeQCFF+JsKygfOhHc0
	mNRtPncLLZioWmBF+DGV1gutrE8NDreAmmF74H9+39BGQcv8hIGkJQ5L1Mo/9jHVNhnC6JMf80J
	mLt0B0vDY5E6ZLoDioxkCp/iBoe+MtX2Ti6v5fNl75JHYsgK2fK0CcQSdS6QnzTBwUmBNa2tZU6
	oWIWhuul5XMlfhM4cX77WZIKLAibx+4LaVhTzpqDtkgAVnyzIlyPf87kAN6b5UKrWRLnZZRvS84
	fwIxdOMYpxDfMBUsXG9Z6pyugs3xTfeim46zmdjY8970FnZGjEHhL5YDpQ7VfkVZiZhBJBb6snb
	/BwsTkllOdHiKakUuA8tUITBt6NdhGW7GbT9H30qT9aC7C/+yREqPoe9jU9+CPn8q6taQNwGMzw
	4Xi0GWBw2dj/NSnK
X-Received: by 2002:a05:6512:31cf:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c5120068d0mr1504712e87.0.1797195565679; Sun, 13 Dec 2026
 12:59:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213155501.1014-1-kerem300yt@gmail.com>
In-Reply-To: <20261213155501.1014-1-kerem300yt@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 13 Dec 2026 21:59:11 +0100
X-Gm-Features: Aa3M54ot5mgrjSOg8siPf290Y-ZODG9MksHBq1wbW6_knUtDznuSJS_ukjhzW0Y
Message-ID: <CANiq72mFThdPxutM64Ga+=u7nkMKCQbCk732pR4m-yhJwrB83g@mail.gmail.com>
Subject: Re: [PATCH] rust: cpu: use unsafe_precondition_assert!() in CpuId
To: Kerem KIRMACI <kerem300yt@gmail.com>, Ritvik Gupta <ritvikfoss@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Viresh Kumar <vireshk@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 4:55=E2=80=AFPM Kerem KIRMACI <kerem300yt@gmail.com=
> wrote:
>
>          // Ensure the `id` fits in an [`i32`] as it's also representable=
 that way.
> -        debug_assert!(id <=3D i32::MAX as u32);
> +        unsafe_precondition_assert!(id <=3D i32::MAX as u32);

Thanks for the patch! This one I quote above isn't a precondition (it
is a sanity check, really), so I wouldn't convert it.

By the way, Ritvik (Cc'd) sent essentially the same change some months
ago, waiting for feedback:

  https://lore.kernel.org/rust-for-linux/20260518230125.476165-1-ritvikfoss=
@gmail.com/

Ritvik: are you still planning to send a v3?

Cheers,
Miguel
