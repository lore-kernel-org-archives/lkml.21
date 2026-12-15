Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301428;
	b=eMDZRkXy744AtvRQ3Bsv5JAlIBQM95nv027HMbGypAt0eEtfUYhA0SZ7vM9pcvDqDSi/
	 5LsS9cpeyExvT0BoUcaWupvqEMaGZj8MOfx1Uey6fy9nMzdE7j2BCyjxfj6crGU00RnzX
	 xiQlHmdi9k3YTg4aihhjSZltpiAYrHeGSdZ5rplP3u3HnPSwPBIygBbeFqFaafW+KEn8f
	 HrGnxeGPdO9xheX1VMfkNZX0nBZM4/783p3QMcD6C0g92mFYT6CcZVr4vrbAr/8PaL1ot
	 ZlTzwanHp4g+2v1+dQFTVw/W6CC1aYnKHe5b8ULdWN2b2BX8eaegbYvGauBoWZtAa2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
	b=cEv+t42MFZGy+p0PljSsw+K9Z1nFtWI3oll9mpmBL93EAZ8CJp172yNRzbYHrpQdMHmm
	 Qf4y6H9efkd1hoTPYfv9LjGxMSgApMaRj+OVILp/qjdbnXsv+VebHw61p8d06UXncodbx
	 8NvecviFyL6nLH8DUu/g2JqdMXnDZLpALzwIjg3r+PTpgUsixrpcmd2Lse1LEzxkGry4+
	 Kp1Hlfz1gs0JwJSf04+JNd86MMeGgRmq/M+n+pYZYbA+K648ZG1uSTYJgVAN/rHfVatLP
	 fTo13yZQ0zR2ZJEZKUySddHAaRS3UG3vctWBQuHb9LbBJ00jtA59esHHoccxwkAiNTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C719606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C719606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5OAUf5e
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b028238edfso415591fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301426; cv=none;
        d=google.com; s=arc-20260327;
        b=qQ26ZvknVnfTQKzgYXj9JcySU1VGjXGN3FbaBKAKJt06egUDk7F/FtqqwIxhKSb8Kc
         Y3IwBZvs/9tcCEg2FZdUwT1vY9qY7J8tJwRICAV+thuooyW4pSb9nh6Ytej/WwjE3Tsa
         uobMGQ0n2o/TKiEx4cd97SSSeB8xT25pnHR/3CP5E6LMBtfP/Tl8LZmBAZdeo9HG45rd
         VFI9EEabbYJbX45hkh7n8NAP+IIG+pPGXcFZfrEl4m7WulH8wblUOC3pZvPH5Q1K4FBq
         gYP9ABN+Ec6/mdLAqau5QWZFahZkd0jyF6W78SGUOfpmmgmPACv87QZbwJlbJsds3GJr
         e0pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        fh=FFhnENFo04/DlDQshf0zHpyZrUoTL3NZK4Moqa4l6Pw=;
        b=lbcqMCt62Xa/hVWSDYW2ZtW1rHJIgfpnnIt8sZlnuoUMPTRRIw5Hby3k0EFu6qu4I0
         WzSL6ArTCUOxpUPwpz2GUEoN2mcZNtJqwJlg212YFK1WXItefXJPv4ZJJ8iAAdlrDkW1
         6gRWO+V91nUBxPztNGtvckd0v6oNMtLNGDyNeiz+p2kMeM0503P7/0vnB6rn5TJbG+4t
         /V8nl04afrwgw982qsRIXv4S/wJ7br2eeCQvh9XyYcvi7WWtz7PgE4Vzq/6gXrcnXP6g
         HJdgGZpKzPAf3UPaCcouaA5GZUyLXUGHJX/0chzM23d18GI6S5YkbDF9u0qTSYZiAycE
         ya9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301426; x=1797906226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=L5OAUf5eVLDnmLr0CO2fEMQEDtG3YYTsQUuQUg+ft8gVBeWqk/PeqC87WgKPXrL1UP
         wE018eUNJ1gv+Da5XlDWPB5X8orDroXBvaI7nlVuAU3Aby/aeuReZbrnpe+uATGgcerO
         pGziBZIEPE+o4xMaOzEScCnyg2LT0VGx4ejnf3aBDdhpjA21hXYHg9mCpk9dpC0TNjtw
         wZ86kWodN+FJ/9AH6yARqgPSbd1/XYMRMKnywmDRego8Hf+E8iiBMTcN+ThIdybvuMKi
         NDVhhHDwFj20phbRhK9G+WzPMdUSL+j2TMi3SWG8eDfsHaCK6pxHve+063TDoumProGZ
         HH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301426; x=1797906226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDUBsNtcTk+iwx4WBXTCI77v7XxyR6Ixflx/9I7OhPw=;
        b=LNdu3eZjcMtLlGB+Yma+LU0kDM8kUJb5XOjRT29GIfydXG6Xpv2QikcrlultdO/jWN
         IFCxuP2uGDpiM3I8HdSQcv3sb6fdOyqi9yudeM4lFlka8cMlw0UvcgIUf+EqeBJ8wp75
         qI/3mHoDdX3va6oeFatRSAiaKQA6JOc8zZRKbBDtDViIRfNV4B/IMwRl1wR/R1Z9HlDr
         mSunWhvHdGPnI88/YTF3NnSa2YTNHkkhu1EGyrkcX6uRjZedynUE2TbJJOsIkSsmkdID
         vvDXcppEA9WD5KTJX4BRJ2Ph+fpW22qPVH6Hqw0oVtcsR+yIM2S8vtQhboEHTlEofOz0
         b/5w==
X-Forwarded-Encrypted: i=1; AL+hErEPSFhr6xeFEsq10DFe9Wwy03OAORGcX/CvxZM7MVlmzFzPAHgYeD3/C6ERDDizxoFjHbyGqwqojTBoBzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpHGvAl67GadbOkkTEzA841h9UQmWUsPF63V7up56Tk/V+Gmt
	RBBerhy3FcljDwQXMf46ijecjXXTCc7zkp2Y4jiWjyE0goagHxymMb1O59aJAuX0z80XuPfhhJ2
	YhGfI8/M6C3EOh/+ozUBFLqISmSdl9X0=
X-Gm-Gg: AZFdTZfT5LErl1C/3IGxVupEvNUWNsEjN3SNKtVh27c62dpx/4qTG3O3JtfLClhYj9h
	67cgjEU28XuRD/nZ1E1fkI28+KvU0RW+3gjqG0H5EsQjMQ75GQV13ryxUg4EywOONC1t1/7NIVl
	+VAO4iC0y2gxGfkpEjCGllxJ7hSIdtYjOhI0iJJCSiVv7rptuDmhy0Agkf2ja4q9G2RbMc2biSd
	3iSrlZMJ3PFCBHujwvLHiFfgJF7vCbkf86F2nfJ94EWzjhP/ueAIF7c7P7GeF8HOrwZciEltUEW
	LfzfVQNbFklC2HUIjpTUyFINxlcYcWNzWM0o+nWYfn3cs/7I9Pb6clDgaRQVxvQEyeK998ILvy/
	1NmKtHwbH/psNnlhsmg1h/OPcr4SmAqg7uXqtLQVxyd6aqL0rD6EoXgYgfyJNecFup/4t4uH0ry
	2fBotliE7wT/9rJ1GkIw3E0zl6DvRbDhLw+SVq7xm2CTsPgI7D0IQGkaJp8004QE1dZFIfJ47X+
	PDJ3YPMcnOAK76/xiaqtDyEjqo2qGgEbvs+lKdvC4/7EnxUsYVGKMxxIHc5bz6vEWbM3+ou
X-Received: by 2002:a05:6512:ba1:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c53ef9ea6cmr284354e87.3.1797301425896; Mon, 14 Dec 2026
 18:23:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca> <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 03:23:34 +0100
X-Gm-Features: Aa3M54ozmGFXyGNNvzMBkBYdbxp2OF-n9oUNeH-CY_EI64TmBoqra8Of9XNAwd8
Message-ID: <CANiq72n4ja2UunPrM7z8W7PGozNGHe5=MNWyxNJOoKNu=yoqaw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:25=E2=80=AFPM Andreas Hindborg <a.hindborg@kerne=
l.org> wrote:
>
> I agree with the naming. We probably should rename the types in this PR
> from XArray to RXArray to avoid confusion.

Alright, so I am understanding this as happening in a future cycle,
and that overall we are all OK with having this added to experiment
with it.

I will pick it up.

Cheers,
Miguel
