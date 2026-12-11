Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993139;
	b=UJ9V+UPug2/dM42JWc41kxEzml+PewGCidoq6x603Q+Hy15XnrIGcRyYLqh3KjD7efYm
	 kr0hFTm3ANr9FRSndMwqVlUSW4o+VGgBYv2jtGLpvDORhehdOEGlsJ6kJ9dhiX4dB7bp1
	 /7W6txeZdCSeGvV3qP4KZdjWlsCKL5P+jJyPTdxNFZ1yx9ClCX21sQ87+J77hGdgtp1eI
	 fDPws/qeS4a09pgPw2cjr3Rw1ZmVJ+6MVJo1gLTlW0pR4QUZ/OKOb9Rcfgl5mhJCxv2i/
	 fLTFp0ppq5U4E7af0JOafsQiKkeOhSkXH8sKiP5V/RLPqyovtMcb9sv7BDEHNloHTUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
	b=Co9gPsJ6eMvOUGNQgA/Ae1KAJTgA5Sto47kiZ4TShbNpXF3ByyCpSqEta3/pNHTpAktT
	 Va/Vl9MBwRQuaCDju+HIHQbA2/+PwSyO1v4F2shF/Q6S3xt0XJXnvp4DWsRe472OfAHDj
	 UHE+GVtDx1ubvoIBWsWS6lPsywJSJF/IQJPMlZGsnrmS284tsE5lcffVdUNq4FJydQIyf
	 +tE5PjS9J/hV1cKVZPWrPrHfMfwCtM++39f+RxmXfoY3tEo6owvjd9y3oTOJlbDUAx0AP
	 OfoZWbBx7eSoX4XaDu71UuIqtIbj5aH+KeoXfj+hM5YS2mYUpciZEprRbQnq8k/8dBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETVGG8ju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBF0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETVGG8ju
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso913441fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:45:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993137; cv=none;
        d=google.com; s=arc-20260327;
        b=ExoVyEchH6sthxgcKJ9kvcQO8Nr7zAKm5JxkiOrD7H0Ry+z0SVt/vDUSLZI4ypKl0A
         c+6bBWVNe+dNkARyC+w73rqBGQPFi9KkCQRrmnYpXIvJ2chi9vmgVireqckVVRdNJBxu
         PzjmmYB1DhVyyr4fZbnPttTqahWDbvTAhl92xrWDJvIHu9eh34MbF4TqgyKfpioK6NBJ
         rh26+l69ULC/xYNTwFNph6ZNlD2jNvl/wUYxpn08l1qlQo+1UEmjWr8r7K5e7JcdU6go
         TKiIZtg+nYWwgXXellwh5qWdwzAPgtCvbotRrPa8igybwjcRd7EJs9nRmaIxfzqrBfec
         Z5qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        fh=npk+49BkC5/wF2VXMF1jlXg+Gw2fvI3iwYnug+6l3uk=;
        b=LO3HNbbpF+JnNoHDEZSuyfLkX03JX73E4xsZSv5mjqNLdb/cjzMhmZ5/NbJAKoZutU
         zMpreoBwvybjTBQ5hjljeZGVhYW3s8EHn229s2Eom/xBeqwG689J2AoGRR0Lq/bdm0Fq
         YDGKiSKGCT5WPL32C5ihhGcuFLPsWor3kdsnunV/hIz/zp7dxIxNBCmPAbxA0Q4B9rhu
         PHg2eHoQDPNKUi4hQ3ZcqALQ6Zu/1NtIufY27APETiojAQwEmCcGrnYUk+IW/qPY4fXv
         0hw0IuDLJ50Xta/r2hEv0rP6S9G+x4YNk1fN2Y4eoGX66AAOzZuZ3F2Q3KRT08tqgHqH
         cUPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993137; x=1797597937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        b=ETVGG8juzQzTF3+5cBV9zNueTQDt7/Xmg1BRCr6WFygVa59tiRyF/N6q1qUGPyLvtO
         BV437jnb0ExE/Xbu0MKml0nd/VK6t/46YIc5k3Fo1San2Sb4fAASXV/lRI/frLZBRMoh
         inrYmckI8RkZsomF2ogwMHGdQfPGXdW7ymmUACVBgFobvZOIwrDAYSvjLmC6I7iadorH
         qMP32LM2yKAS4l92jKwcu8xE0FsjTfQT7X8pH7cZOlewU4KknlfdO7nJyC7PSX4grCDX
         1IN7RneFx1UGPdZF0m10QdCnfjPER3bo/B6JFuyJZT7dhcmAHFADvrhHrzD9Xxn0RzTl
         oXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993137; x=1797597937;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWHpIwXlOZFzTOybCWJybRm57BhnTPMmM6ouPww24rw=;
        b=tSpnJBbKuzFVkZVulEhpFqpj7cKaN4LsKvjFX5S0Q5xqFlqn4sxecMA8e80U42jqdW
         fs/bY+06+q5rR6dl0Gv/+mAfWO1gqgDh5uUWOrrVssfN0Lj/6ii+orZHxzOOYuaIERI2
         zqsDFqjfDbSlANchLpZ9CLhFYR4MvO12KhiXoEDbm/u2aed5ANkJnjhHmFMIBwVb1fuA
         PsZZqag05t6wdJ+QeMsQrIcimTgO/Tu1U3vrxpy6YSE2QQY8SE2AAoEOLkRkkCU/t6Lg
         inap+bFtbqblmnxQ6XN7wwTlr/gyCJIPPtBy2eYLSGLAEbjqexOqR3qPcRg7nvcsCw+m
         SgRA==
X-Forwarded-Encrypted: i=1; AL+hErHQRbQPrfCmxu8jvij225VS5YMSwZIx2qjVBcrTAfjoEUcdJXBsk0c1VIXBtN4NlDSOmJZ0iq6/2+ekwAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpQJT936SM3kgqYumBxYy/IsgYSjxN4YsdU1lXPjpxMO+URJ0P
	0DhBiSk48UVrYv56MqVZu5U6sCNqy8K12b/c9wMq8UHJSUZbey0gAzuZQsshacOM5B/qzKgeZ+L
	LdDgG2XKFxiDhIlJWgnM2VVTyUrwlSIQ=
X-Gm-Gg: AZFdTZfzzCmuud9KcM/k7HZEAPQ0xDuwxDOfOnkP2rgFAJmGXa0dxMLKzbmoYjDsh49
	3ztw7w5Z8zri4mIB1Og2d76r56Jfgt0Fl81fkQ/poRYjdWfVEXQCMAqnGAafKIilZdOY7kb0Vbb
	oTK0GGQnamtsDUpcWA0m9rC4Lq+rmckqJ4+NyE7c9YneekRROzRELHCJp/j/uINXmcQKrzeZNDL
	smze2FeiT6aXalpGZ5+zF8Uv/QqXGDGSt2mHbi2rTYc1VYf15lrrWpoxjegzhMtt6EcsgFktgy5
	IbjyFl12tuRiMcq2YXEff4ob7TidPcDNP3djJGWKAtnFgBjIDeziRFf7GzE/ZesVHmuo1yEdCLP
	H/vQJ44+HutF2auRrcZziDCq+3A7Mhw0sXFcv2w7zHDSrFXNjFk9te0Av5SVb1tylzxur6Uu09N
	Iq3Zaj4p2RvIgIhE81iAZfNeuiZA3EQ839cwqUDr9v5OFJF1pu1+IPt3vnzuuJNDHY0adOber5+
	7dZbkGu8W+Wc75V/V13uJrvd6H9eqpL+/s1RVDBIJsZ0mKIOhBxzVmi4Z/Xv9axTN63o1h2
X-Received: by 2002:a05:6512:3052:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c5054d4d15mr724940e87.2.1796993136741; Fri, 11 Dec 2026
 04:45:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019105744.2943249-1-linkmauve@linkmauve.fr>
In-Reply-To: <20261019105744.2943249-1-linkmauve@linkmauve.fr>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:45:24 +0100
X-Gm-Features: Aa3M54rilAH5tlHS5lmmwkLxK4gx14PeEkigcoiR33FLQ1FlA4NwjV51t0auljo
Message-ID: <CANiq72mZSUniwq_pxkG2VSPaLnuCEwikiATqvyw3+3T_s+OJ6g@mail.gmail.com>
Subject: Re: [PATCH] rust: num: Add inline annotation to Bounded methods
To: Link Mauve <linkmauve@linkmauve.fr>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Yury Norov <yury.norov@gmail.com>, 
	rust-for-linux@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 19, 2026 at 12:57=E2=80=AFPM Link Mauve <linkmauve@linkmauve.fr=
> wrote:
>
> It was previously generating a ton of very short functions, such as
> <<kernel::num::bounded::Bounded<u32, 32>>::shr::<17, 15>> or
> <<kernel::num::bounded::Bounded<u16, 16>>::new::<16384>> on use.
>
> These are obviously better inlined, although I wasn=E2=80=99t completely =
sure
> between #[inline] and #[inline(always)], but the former worked fine in
> my setup so I went for it, we can always adjust it later.
>
> Signed-off-by: Link Mauve <linkmauve@linkmauve.fr>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
